# AGENTS.md — Agent Context for this Repo

## Identity

Ubuntu/Debian dotfiles + bootstrap for a full Hyprland desktop with system-wide
theme switching. All configs managed via GNU Stow in `~/dotfiles`.

## Project structure

```
.
├── bootstrap.sh          # Main TUI installer (gum). Flags: --full, --minimal, --virt, --list, --dry-run
├── scripts/              # Standalone helpers (theme-switch, dotfiles CLI, emacs-daemons, vm-quick, etc.)
├── themes/               # 6 shell palette files sourced by theme-switch.sh
├── <pkg>/                # Stow packages — each is a GNU Stow directory
├── AGENTS.md             # This file
├── .editorconfig         # Repo-root indent rules
├── .githooks/pre-commit  # bash -n on staged .sh files
└── README.md
```

## Stow convention

Each stow package contains a `$HOME`-relative path tree. For example:

```
git/                     → stow -R git
├── .gitconfig
└── .config/git/
    ├── ignore           # Global gitignore
    └── attributes       # Global gitattributes

hypr/
├── .config/hypr/
│   ├── hyprland.conf
│   ├── hyprpaper.conf
│   ├── hyprlock.conf
│   └── hypridle.conf
└── .local/share/wayland-sessions/
    └── hyprland.desktop  # DM detection session file
```

The `libvirt/` package contains `~/.config/libvirt/libvirt.conf` (default URI
`qemu:///system`) and storage pool XMLs for `/extra/vms/{iso,images}`. The
`autostart/` symlinks let virt-manager discover the pools automatically.

Top-level dotfiles (`.bashrc`, `.bash_profile`, `.vimrc`, `.kakrc`) live at repo
root and are symlinked manually (not stowed), see `bootstrap.sh:614-620` for the
loop. They are not stow packages.

## Theme system

`scripts/theme-switch.sh` writes generated color files **outside stow** into
`~/.config/<app>/`. Stow owns only the template/import statements.

Files overwritten by theme-switch:

| App | File written |
|---|---|
| hyprland | `~/.config/hypr/colors.conf` (sourced by hyprland.conf) |
| waybar | `~/.config/waybar/colors.css` (imported by style.css, created if missing) |
| swaync | `~/.config/swaync/colors.css` (imported by style.css, created if missing) |
| kitty | `~/.config/kitty/current-theme.conf` (overwrites stow symlink — dirties git) |
| rofi | `~/.config/rofi/colors.rasi` (imported by config.rasi after `* {}` block) |
| GTK | `~/.local/share/themes/` (Catppuccin official release, downloaded if missing) |

Theme-switch writes **through stow symlinks** — `--dry-run` flag exists for previews.
Kitty's `current-theme.conf` is stow-managed, so switching themes dirties git.

## Palette files (`themes/*.sh`)

Each exports `TH_BG`, `TH_FG`, `TH_ACCENT`, `TH_BLACK`, `TH_RED`, `TH_GREEN`,
`TH_YELLOW`, `TH_BLUE`, `TH_MAGENTA`, `TH_CYAN`, `TH_WHITE`, `TH_BLACK_BRIGHT`,
`TH_RED_BRIGHT`, `TH_GREEN_BRIGHT`, `TH_YELLOW_BRIGHT`, `TH_BLUE_BRIGHT`,
`TH_MAGENTA_BRIGHT`, `TH_CYAN_BRIGHT`, `TH_WHITE_BRIGHT` (all hex colors).

## Key gotchas

- `gum spin` silently fails without a TTY (used in `--full` mode). Fixed via
  `spinner()` fallback: prints title + `eval "$2"` directly.
- Kitty's `current-theme.conf` is a stow symlink — theme-switch overwrites
  through it, which shows in `git status` (accepted behavior).
- `rofi/config.rasi` has `@import "colors.rasi"` after `* {}` — the import file
  must exist (created by theme-switch on first run).
- `ppa:cppiber/hyprland` (cpiber PPA) for Ubuntu 24.04 Noble. Old
  `ppa:hyprland/ppa` no longer exists.
- swaync not in any repos — installed from GitHub release
  (`ErikReider/SwayNotificationCenter`).
- swappy, nwg-look not in Pop repos — manual install or build.
- Pre-stow backup: `install-hyprland-stack.sh` backs up real files
  (`.zshrc`, `.bashrc`, etc.) before `stow -R` to avoid conflicts.
- NVIDIA env vars (`WLR_NO_HARDWARE_CURSORS`, `WLR_DRM_NO_MODIFIERS`,
  `LIBVA_DRIVER_NAME`, `GBM_BACKEND`, `__GLX_VENDOR_LIBRARY_NAME`) and
  `nvidia_drm.modeset=1` kernel param in `hyprland.conf` for GTX 1650.
- Stow "BUG" messages about `/extra/` and nix profiles are harmless (cross-fs
  symlink resolution).
- Only 3 Emacs flavors actively supported: doom, firemacs, spacemacs (centaur
  and crafted are legacy — kept for compatibility but not recommended).
- Neomacs (GPU Emacs in Rust) runs as `emacs-neomacs.service` (stow-managed under
  `firemacs/`) and **shares** the firemacs config dir `~/.emacs.d.firemacs` — no
  separate config. Launch via `emacs-manager` (neomacs entry) or directly
  `neomacs --init-directory ~/.emacs.d.firemacs` / `neomacs -nw …`.
  `neomacsclient` 0.0.20 has no `-c`/`-t` frame flags yet, so GUI/TTY use direct
  launch, not the daemon client.
- Spelling/grammar lives in `firemacs/.emacs.d.firemacs/spell.el`: flyspell +
  `aspell` (es/en, `aspell-en`/`aspell-es`) and `langtool` + LanguageTool 6.6 at
  `/extra/languagetool/LanguageTool-6.6/languagetool-commandline.jar` (needs
  Java 21). Prose modes also get hard auto-fill at column 80 plus a dim ruler
  (`fill-column-indicator` face). Interactive correction uses `flyspell-correct`
  with Vertico: `SPC t i` (next misspelling), `SPC t b` (whole buffer via
  `ispell-buffer`). Toggles: `SPC t s` (spell), `SPC t g` (grammar), `SPC t f`
  (auto-fill), `SPC t L` (language).
- Premium org support lives in `firemacs/.emacs.d.firemacs/org.el`: org-modern
  stars/tables, mixed-pitch prose font, org-indent and sticky headers (when
  available). Notes live in `/extra/Dropbox/Documents/org` (Dropbox-synced,
  created on launch). Table/formula helpers are under `SPC n T` (edit/apply
  formulas, align, insert/delete rows & columns, sort, transpose, coordinate
  overlays); `SPC n c` capture, `SPC n a` agenda, `SPC n l` store link.
- Obsidian-style notes use the `grove` MELPA package via
  `firemacs/.emacs.d.firemacs/grove.el` (loaded next to `org.el`). Vault is
  `/extra/Dropbox/Notes` (real path, not `~/Notes` — `find-file-visit-truename`
  is on); new notes are Org, captures go to `inbox/`. `SPC n G d` uses
  `my/grove-daily` (not grove's own command): daily notes are always
  `journal/YYYY-MM-DD.org`, built from `Templates/diario.org` with `{{date}}`
  and `{{day}}` substituted; existing `.md` dailies are left untouched.
  Commands live under `SPC n G` (and the parallel `C-c v` map); `SPC n G h`
  opens the full workflow manual at `firemacs/.emacs.d.firemacs/GROVE.org`
  (`~/.emacs.d.firemacs/GROVE.org` in the live config). Grove needs `rg` for
  backlinks; graph view needs Graphviz (not installed). It indexes the legacy
  `org-roam/` folder but never converts or deletes notes. `grove-mode` binds
  `C-c C-l` to wikilink insertion inside vault files.
- Zen prose writing lives in `firemacs/.emacs.d.firemacs/writing.el`: buffer-local
  centering, hidden UI, word count/session timer and typewriter scroll, all
  built from Emacs built-ins so it
  works in terminal, GUI and neomacs. Notes go in `/extra/Dropbox/Documents/escritos/`
  (auto-zen on open). Catecismo adultos is Org-first: mirror at
  `escritos/catecismo-adultos/org/` is the writing source; Typst project
  `/extra/Dropbox/Documents/catecismo_adultos/` is edited manually by the user,
  no Org→Typst export. `catecismoAntioquia.txt` = bibliography only, never
  converted. Keys: `SPC z z` zen, `SPC z c` typewriter
  scroll, `SPC z s` timer, `SPC z e m` export Org to Markdown (ox-md),
  `SPC z h` manual at `firemacs/.emacs.d.firemacs/WRITING.org`. Terminal serif
  prose requires `scripts/writing-emacs --terminal` (kitty font override); GUI
  gets the serif face directly.
- Par clon: `emacs-daemons.sh` `clone-only` action for parallel clones.
- `hypridle.conf` uses `idle-guard.sh` which checks `playerctl --all-players
  status` before DPMS/lock.

## NVIDIA

HP OMEN 15-dc1xxx — Intel UHD 630 + NVIDIA GTX 1650 Mobile (4GB, driver 590.48.01).
Kernel param `nvidia_drm.modeset=1` added via `sudo kernelstub --add-options "nvidia_drm.modeset=1"`.

## Conventions

- All scripts are `set -euo pipefail` bash.
- `DOTFILES="${DOTFILES:-$HOME/dotfiles}"` for path flexibility.
- `DRY_RUN` bool checked by all write functions.
- `FAILURES` array in bootstrap.sh tracks per-step failures, printed at end.
- `spinner()` for progress, `header()`/`subheader()`/`ok()`/`warn()`/`fail()` for TUI.

## Commands

```bash
./bootstrap.sh --full       # walk-away install (skip all prompts)
./bootstrap.sh --minimal    # core + terminal + stow
./bootstrap.sh              # interactive TUI
./bootstrap.sh --virt       # include virtualization stack (qemu, virt-manager)
./bootstrap.sh --list       # show installable categories
./bootstrap.sh --dry-run    # preview without changes

theme-switch                        # gum TUI
theme-switch catppuccin mocha       # direct
theme-switch next                   # cycle
theme-switch --list                 # list themes
theme-switch --dry-run              # preview

dotfiles pull
dotfiles status
dotfiles diff [--cached] [--stat] [path]
dotfiles doctor

vm-quick create <distro>   # new VM with disk on /extra/vms/images/
vm-quick remove <distro>   # undefine VM + delete disk
vm-quick iso <url|name>    # download distro ISO to /extra/vms/iso/
vm-quick list              # all VMs
```
