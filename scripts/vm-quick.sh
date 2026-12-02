#!/usr/bin/env bash
# vm-quick.sh — CLI helper for distro-hopping VMs on /extra
set -euo pipefail

VM_DIR="/extra/vms"
ISO_DIR="$VM_DIR/iso"
IMG_DIR="$VM_DIR/images"
DRY_RUN=false

RAM_MB=4096
DISK_GB=20
VCPUS=2

for arg in "$@"; do
  [ "$arg" = "--dry-run" ] && DRY_RUN=true
done

usage() {
  cat <<EOF
Usage: vm-quick.sh <action> [args]

Actions:
  create  <distro> [--iso <path>]   Create + boot new VM on /extra
  remove  <distro>                  Undefine VM + delete disk
  start   <distro>                  Start existing VM
  stop    <distro>                  Force shutdown
  list                              List all VMs
  iso     <url|name>                Download ISO to /extra/vms/iso/
  console <distro>                  virsh console

Known names for iso: arch, ubuntu, fedora, debian, linuxmint, pop

All VMs store disks in /extra/vms/images/.
EOF
}

ensure_dirs() {
  if [ ! -d "$VM_DIR" ]; then
    echo "Error: $VM_DIR does not exist. Run bootstrap --virt or create it:"
    echo "  sudo mkdir -p $VM_DIR/{iso,images} && sudo chown \$USER: \$VM_DIR"
    exit 1
  fi
}

cmd_create() {
  ensure_dirs
  local distro iso_path
  distro="${1:-}"; shift || true
  [ -z "$distro" ] && { echo "Usage: vm-quick.sh create <distro> [--iso <path>]"; exit 1; }

  while [ $# -gt 0 ]; do
    case "$1" in
      --iso) iso_path="$2"; shift 2 ;;
      *) echo "Unknown: $1"; exit 1 ;;
    esac
  done

  # Find ISO if not given
  if [ -z "${iso_path:-}" ]; then
    iso_path=$(find "$ISO_DIR" -maxdepth 1 -type f -iname "*${distro}*.iso" 2>/dev/null | head -1)
    if [ -z "$iso_path" ]; then
      echo "No ISO for '$distro' in $ISO_DIR. Download:"
      echo "  vm-quick.sh iso $distro"
      echo "  vm-quick.sh iso <url>"
      exit 1
    fi
  elif [ ! -f "$iso_path" ]; then
    echo "ISO not found: $iso_path"
    exit 1
  fi

  # Check VM doesn't exist
  if virsh dominfo "$distro" &>/dev/null; then
    echo "VM '$distro' already exists. Remove first: vm-quick.sh remove $distro"
    exit 1
  fi

  local disk_path="$IMG_DIR/$distro.qcow2"
  if [ -f "$disk_path" ]; then
    echo "Disk exists: $disk_path"
    echo "Remove it first or use a different distro name."
    exit 1
  fi

  echo "Creating VM: $distro"
  echo "  Disk:  $disk_path (${DISK_GB}G qcow2)"
  echo "  RAM:   ${RAM_MB}M"
  echo "  VCPUS: $VCPUS"
  echo "  ISO:   $iso_path"

  if $DRY_RUN; then
    echo "[DRY-RUN] virt-install --name $distro --ram $RAM_MB --vcpus $VCPUS \\"
    echo "  --disk path=$disk_path,size=$DISK_GB,format=qcow2 \\"
    echo "  --cdrom $iso_path --network default --graphics spice --noautoconsole"
    return 0
  fi

  virt-install \
    --name "$distro" \
    --ram "$RAM_MB" \
    --vcpus "$VCPUS" \
    --disk "path=$disk_path,size=$DISK_GB,format=qcow2" \
    --cdrom "$iso_path" \
    --os-variant detect=on,name=generic \
    --network network=default \
    --graphics spice \
    --video qxl \
    --noautoconsole

  echo "✓ VM '$distro' created."
  echo "  Connect: virt-viewer $distro"
  echo "  Or:      vm-quick.sh console $distro"
}

cmd_remove() {
  local distro="${1:-}"
  [ -z "$distro" ] && { echo "Usage: vm-quick.sh remove <distro>"; exit 1; }

  if ! virsh dominfo "$distro" &>/dev/null; then
    echo "VM '$distro' does not exist"
    exit 1
  fi

  local disk_path="$IMG_DIR/$distro.qcow2"

  echo "VM:  $distro"
  echo "Disk: $disk_path"
  echo -n "Remove? [y/N] "
  read -r confirm
  [ "$confirm" != "y" ] && [ "$confirm" != "Y" ] && { echo "Aborted."; exit 1; }

  if $DRY_RUN; then
    echo "[DRY-RUN] virsh destroy $distro; virsh undefine $distro; rm -f $disk_path"
    return 0
  fi

  virsh destroy "$distro" 2>/dev/null || true
  virsh undefine "$distro" --nvram 2>/dev/null || virsh undefine "$distro"
  rm -f "$disk_path"
  echo "✓ '$distro' removed."
}

cmd_start() {
  local distro="${1:-}"
  [ -z "$distro" ] && { echo "Usage: vm-quick.sh start <distro>"; exit 1; }

  if $DRY_RUN; then
    echo "[DRY-RUN] virsh start $distro"
    return 0
  fi

  virsh start "$distro"
  echo "Started. Connect: virt-viewer $distro"
}

cmd_stop() {
  local distro="${1:-}"
  [ -z "$distro" ] && { echo "Usage: vm-quick.sh stop <distro>"; exit 1; }

  if $DRY_RUN; then
    echo "[DRY-RUN] virsh destroy $distro"
    return 0
  fi

  virsh destroy "$distro"
  echo "✓ '$distro' stopped."
}

cmd_list() {
  virsh list --all
}

cmd_iso() {
  local input="${1:-}"
  [ -z "$input" ] && { echo "Usage: vm-quick.sh iso <url|name>"; exit 1; }

  local url=""
  case "$input" in
    arch)      url="https://archlinux.org/releng/releases/latest/torrent/" ;;
    ubuntu)    url="https://releases.ubuntu.com/24.04/ubuntu-24.04.1-desktop-amd64.iso" ;;
    fedora)    url="https://download.fedoraproject.org/pub/fedora/linux/releases/40/Workstation/x86_64/iso/Fedora-Workstation-Live-x86_64-40-1.14.iso" ;;
    debian)    url="https://cdimage.debian.org/debian-cd/current/amd64/iso-cd/debian-12.8.0-amd64-netinst.iso" ;;
    linuxmint) url="https://mirrors.edge.kernel.org/linuxmint/stable/22.1/linuxmint-22.1-cinnamon-64bit.iso" ;;
    pop)       url="https://pop-iso.sfo3.cdn.digitaloceanspaces.com/24.04/pop-os_24.04_amd64_intel_57.iso" ;;
    *)
      url="$input"
      ;;
  esac

  local fname
  fname=$(basename "$url" | sed 's/?.*//')
  local dest="$ISO_DIR/$fname"

  mkdir -p "$ISO_DIR"

  if $DRY_RUN; then
    echo "[DRY-RUN] wget -O $dest $url"
    return 0
  fi

  echo "Downloading → $dest"
  wget -O "$dest" "$url"
  echo "✓ ISO saved: $dest"
}

cmd_console() {
  local distro="${1:-}"
  [ -z "$distro" ] && { echo "Usage: vm-quick.sh console <distro>"; exit 1; }

  if $DRY_RUN; then
    echo "[DRY-RUN] virsh console $distro"
    return 0
  fi

  virsh console "$distro"
}

case "${1:-help}" in
  create)  shift; cmd_create "$@" ;;
  remove)  shift; cmd_remove "$@" ;;
  start)   shift; cmd_start "$@" ;;
  stop)    shift; cmd_stop "$@" ;;
  list)    cmd_list ;;
  iso)     shift; cmd_iso "$@" ;;
  console) shift; cmd_console "$@" ;;
  help|--help|-h|*) usage ;;
esac
