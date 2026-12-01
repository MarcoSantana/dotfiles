#!/usr/bin/env bash
#
# firemacs-open.sh — Launch Firemacs (real GNU Emacs, terminal mode) after
# asking which file or directory to open.
#
# Used by the "Firemacs (Terminal)" .desktop entry, which runs this script
# inside a terminal emulator (kitty). Can also be run directly from a shell.
#
# Firemacs = the Firebat config living in ~/.emacs.d.firemacs. We deliberately
# invoke `emacs -nw` (NOT `neomacs`) so this is plain terminal Emacs.
#
# Flow:
#   1. gum file --file --directory  -> interactive picker (TUI, needs a TTY)
#   2. Enter selects; Esc / Ctrl-C cancels (empty result -> open empty Emacs)
#   3. exec emacs -nw --init-directory ~/.emacs.d.firemacs [target]
#
set -euo pipefail

EMACS_INIT_DIR="$HOME/.emacs.d.firemacs"

# Where the picker starts: first CLI arg, else $HOME.
START_DIR="${1:-$HOME}"

# Ask for a target. `gum file` returns the chosen path on stdout.
# `--file --directory` lets the user pick either a file or a whole directory
# (a directory opens in Emacs' dired). On cancel, gum exits non-zero and we
# fall back to an empty target so Emacs still opens.
target="$(gum file --file --directory "$START_DIR")" || target=""

if [ -n "$target" ]; then
    exec emacs -nw --init-directory "$EMACS_INIT_DIR" "$target"
else
    exec emacs -nw --init-directory "$EMACS_INIT_DIR"
fi
