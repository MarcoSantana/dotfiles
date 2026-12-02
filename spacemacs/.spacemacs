;; -*- mode: emacs-lisp; lexical-binding: t -*-
;; This file is loaded by Spacemacs at startup.
;; It must be stored in your home directory.

(defun dotspacemacs/layers ()
  "Layer configuration:
This function should only modify configuration layer settings."
  (setq-default
   ;; Base distribution to use. This is a layer contained in the directory
   ;; `+distribution'. For now available distributions are `spacemacs-base'
   ;; or `spacemacs'. (default 'spacemacs)
   dotspacemacs-distribution 'spacemacs

   ;; Lazy installation of layers (i.e. layers are installed only when a file
   ;; with a supported type is opened). Possible values are `all', `unused'
   ;; and `nil'. `unused' will lazy install only unused layers (i.e. layers
   ;; not listed in variable `dotspacemacs-configuration-layers'), `all' will
   ;; lazy install any layer that support lazy installation even the layers
   ;; listed in `dotspacemacs-configuration-layers'. `nil' disable the lazy
   ;; installation feature and you have to explicitly list a layer in the
   ;; variable `dotspacemacs-configuration-layers' to install it.
   ;; (default 'unused)
   dotspacemacs-enable-lazy-installation 'unused

   ;; If non-nil then Spacemacs will ask for confirmation before installing
   ;; a layer lazily. (default t)
   dotspacemacs-ask-for-lazy-installation t

   ;; List of additional paths where to look for configuration layers.
   ;; Paths must have a trailing slash (i.e. "~/.mycontribs/")
   dotspacemacs-configuration-layer-path '()

   ;; List of configuration layers to load.
   dotspacemacs-configuration-layers
   '(sql
     markdown
     ;; ----------------------------------------------------------------
     ;; Example of useful layers you may want to use right away.
     ;; Uncomment some layer names and press `SPC f e R' (Vim style) or
     ;; `M-m f e R' (Emacs style) to install them.
     ;; ----------------------------------------------------------------
     (auto-completion :variables
                      auto-completion-enable-snippets-in-popup t)
     better-defaults
     emacs-lisp
     git
     helm
     lsp
     tree-sitter
     markdown
     multiple-cursors
     org
     toml
     sql
     (shell :variables
            shell-default-height 30
            shell-default-position 'bottom)
     spell-checking
     syntax-checking
     version-control
     (html :variables html-enable-lsp t)
     (javascript :variables javascript-enable-lsp t)
     ;; ROLLBACK NOTE (2026-05-12): If rolling back, change markdown layer back to just 'markdown'
     (markdown :variables
               markdown-live-preview-engine 'grip
               markdown-fontify-code-blocks-natively t)
     (llm-client :variables
                 llm-client-enable-gptel t
                 llm-client-enable-ellama t)

     (vue :variables
          vue-backend 'lsp
          vue-vls-enabled nil)
     typescript
     react
     pdf
     treemacs
      yaml
      docker
      (gleam :variables gleam-format-on-save t gleam-target 'javascript)
      (restclient :variables restclient-prettify-response t))


   ;; List of additional packages that will be installed without being wrapped
   ;; in a layer (generally the packages are installed only and should still be
   ;; loaded using load/require/use-package in the user-config section below in
   ;; this file). If you need some configuration for these packages, then
   ;; consider creating a layer. You can also put the configuration in
   ;; `dotspacemacs/user-config'. To use a local version of a package, use the
   ;; `:location' property: '(your-package :location "~/path/to/your-package/")
   ;; Also include the dependencies as they will not be resolved automatically.
   ;; ROLLBACK NOTE (2026-05-12): If rolling back, remove: markdown, grip-mode,
   ;; markdownlint, markdown-toc from additional-packages and remove the
   ;; markdown enhancements section in user-config.
   dotspacemacs-additional-packages '(doom-themes
                                      catppuccin-theme
                                      tokyo-night
                                      lsp-tailwindcss
                                      markdown-mode
                                      grip-mode
                                      markdownlint
                                      markdown-toc
                                      restclient
                                      yaml-mode
                                      dockerfile-mode
                                      typst-ts-mode
                                      typst-preview
                                      websocket
                                      ob-gleam)

   ;; A list of packages that cannot be updated.
   dotspacemacs-frozen-packages '()

   ;; A list of packages that will not be installed and loaded.
   dotspacemacs-excluded-packages '()

   ;; Defines the behaviour of Spacemacs when installing packages.
   ;; Possible values are `used-only', `used-but-keep-unused' and `all'.
   ;; `used-only' installs only explicitly used packages and deletes any unused
   ;; packages as well as their unused dependencies. `used-but-keep-unused'
   ;; installs only the used packages but won't delete unused ones. `all'
   ;; installs *all* packages supported by Spacemacs and never uninstalls them.
   ;; (default is `used-only')
   dotspacemacs-install-packages 'used-only))

(defun dotspacemacs/init ()
  "Initialization:
This function is called at the very beginning of Spacemacs startup,
before layer configuration.
It should only modify the values of Spacemacs settings."
  ;; This setq-default sexp is an exhaustive list of all the supported
  ;; spacemacs settings.
  (setq-default
   ;; Maximum allowed time in seconds to contact an ELPA repository.
   ;; (default 5)
   dotspacemacs-elpa-timeout 5

   ;; Set `gc-cons-threshold' and `gc-cons-percentage' when startup finishes.
   ;; This is an advanced option and should not be changed unless you suspect
   ;; performance issues due to garbage collection operations.
   ;; (default '(100000000 0.1))
   dotspacemacs-gc-cons '(100000000 0.1)

   ;; Set `read-process-output-max' when startup finishes.
   ;; This defines how much data is read from a foreign process.
   ;; Setting this >= 1 MB should increase performance for lsp servers
   ;; in emacs 27.
   ;; (default (* 1024 1024))
   dotspacemacs-read-process-output-max (* 1024 1024)

   ;; If non-nil then Spacelpa repository is the primary source to install
   ;; a locked version of packages. If nil then Spacemacs will install the
   ;; latest version of packages from MELPA. Spacelpa is currently in
   ;; experimental state please use only for testing purposes.
   ;; (default nil)
   dotspacemacs-use-spacelpa nil

   ;; If non-nil then verify the signature for downloaded Spacelpa archives.
   ;; (default t)
   dotspacemacs-verify-spacelpa-archives t

   ;; If non-nil then spacemacs will check for updates at startup
   ;; when the current branch is not `develop'. Note that checking for
   ;; new versions works via git commands, thus it calls GitHub services
   ;; whenever you start Emacs. (default nil)
   dotspacemacs-check-for-update nil

   ;; If non-nil, a form that evaluates to a package directory. For example, to
   ;; use different package directories for different Emacs versions, set this
   ;; to `emacs-version'. (default 'emacs-version)
   dotspacemacs-elpa-subdirectory 'emacs-version

   ;; One of `vim', `emacs' or `hybrid'.
   ;; `hybrid' is like `vim' except that `insert state' is replaced by the
   ;; `hybrid state' with `emacs' key bindings. The value can also be a list
   ;; with `:variables' keyword (similar to layers). Check the editing styles
   ;; section of the documentation for details on available variables.
   ;; (default 'vim)
   dotspacemacs-editing-style 'vim

   ;; If non-nil show the version string in the Spacemacs buffer. It will
   ;; appear as (spacemacs version)@(emacs version)
   ;; (default t)
   dotspacemacs-startup-buffer-show-version t

   ;; Specify the startup banner. Default value is `official', it displays
   ;; the official spacemacs logo. An integer value is the index of text
   ;; banner, `random' chooses a random text banner in `core/banners'
   ;; directory. A string value must be a path to an image format supported
   ;; by your Emacs build.
   ;; If the value is nil then no banner is displayed. (default 'official)
   dotspacemacs-startup-banner 'official

   ;; Scale factor controls the scaling (size) of the startup banner. Default
   ;; value is `auto' for scaling the logo automatically to fit all buffer
   ;; contents, to a maximum of the full image height and a minimum of 3 line
   ;; heights. If set to a number (int or float) it is used as a constant
   ;; scaling factor for the default logo size.
   dotspacemacs-startup-banner-scale 'auto

   ;; List of items to show in startup buffer or an association list of
   ;; the form `(list-type . list-size)`. If nil then it is disabled.
   ;; Possible values for list-type are:
   ;; `recents' `recents-by-project' `bookmarks' `projects' `agenda' `todos'.
   ;; List sizes may be nil, in which case
   ;; `spacemacs-buffer-startup-lists-length' takes effect.
   ;; The exceptional case is `recents-by-project', where list-type must be a
   ;; pair of numbers, e.g. `(recents-by-project . (7 .  5))', where the first
   ;; number is the project limit and the second the limit on the recent files
   ;; within a project.
   dotspacemacs-startup-lists '((recents . 5)
                                (projects . 7))

   ;; True if the home buffer should respond to resize events. (default t)
   dotspacemacs-startup-buffer-responsive t

   ;; Show numbers before the startup list lines. (default t)
   dotspacemacs-show-startup-list-numbers t

   ;; The minimum delay in seconds between number key presses. (default 0.4)
   dotspacemacs-startup-buffer-multi-digit-delay 0.4

   ;; If non-nil, show file icons for entries and headings on Spacemacs home buffer.
   ;; This has no effect in terminal or if "nerd-icons" package or the font
   ;; is not installed. (default nil)
   dotspacemacs-startup-buffer-show-icons t

   ;; Default major mode for a new empty buffer. Possible values are mode
   ;; names such as `text-mode'; and `nil' to use Fundamental mode.
   ;; (default `text-mode')
   dotspacemacs-new-empty-buffer-major-mode 'text-mode

   ;; Default major mode of the scratch buffer (default `text-mode')
   dotspacemacs-scratch-mode 'text-mode

   ;; If non-nil, *scratch* buffer will be persistent. Things you write down in
   ;; *scratch* buffer will be saved and restored automatically.
   dotspacemacs-scratch-buffer-persistent nil

   ;; If non-nil, `kill-buffer' on *scratch* buffer
   ;; will bury it instead of killing.
   dotspacemacs-scratch-buffer-unkillable nil

   ;; Initial message in the scratch buffer, such as "Welcome to Spacemacs!"
   ;; (default nil)
   dotspacemacs-initial-scratch-message nil

   ;; List of themes, the first of the list is loaded when spacemacs starts.
   ;; Press `SPC T n' to cycle to the next theme in the list (works great
   ;; with 2 themes variants, one dark and one light). A theme from external
   ;; package can be defined with `:package', or a theme can be defined with
   ;; `:location' to download the theme package, refer the themes section in
   ;; DOCUMENTATION.org for the full theme specifications.
    dotspacemacs-themes '(tokyo-night
                         gruvbox-dark-hard
                         doom-gruvbox
                         catppuccin
                         spacemacs-dark)
   ;; Set the theme for the Spaceline. Supported themes are `spacemacs',
   ;; `all-the-icons', `custom', `doom', `vim-powerline' and `vanilla'. The
   ;; first three are spaceline themes. `doom' is the doom-emacs mode-line.
   ;; `vanilla' is default Emacs mode-line. `custom' is a user defined themes,
   ;; refer to the DOCUMENTATION.org for more info on how to create your own
   ;; spaceline theme. Value can be a symbol or list with additional properties.
   ;; (default '(spacemacs :separator wave :separator-scale 1.5))
   dotspacemacs-mode-line-theme '(spacemacs :separator wave :separator-scale 1.5)

   ;; If non-nil the cursor color matches the state color in GUI Emacs.
   ;; (default t)
   dotspacemacs-colorize-cursor-according-to-state t

   ;; Default font or prioritized list of fonts. This setting has no effect when
   ;; running Emacs in terminal. The font set here will be used for default and
   ;; fixed-pitch faces. The `:size' can be specified as
   ;; a non-negative integer (pixel size), or a floating-point (point size).
   ;; Point size is recommended, because it's device independent. (default 10.0)
   dotspacemacs-default-font '("FiraCode Nerd Font"
                               :size 13.0
                               :weight 'normal
                               :width 'normal)

   ;; Default icons font, it can be `all-the-icons' or `nerd-icons'.
   dotspacemacs-default-icons-font 'nerd-icons

   ;; The leader key (default "SPC")
   dotspacemacs-leader-key "SPC"

   ;; The key used for Emacs commands `M-x' (after pressing on the leader key).
   ;; (default "SPC")
   dotspacemacs-emacs-command-key "SPC"

   ;; The key used for Vim Ex commands (default ":")
   dotspacemacs-ex-command-key ":"

   ;; The leader key accessible in `emacs state' and `insert state'
   ;; (default "M-m")
   dotspacemacs-emacs-leader-key "M-m"

   ;; Major mode leader key is a shortcut key which is the equivalent of
   ;; pressing `<leader> m`. Set it to `nil` to disable it. (default ",")
   dotspacemacs-major-mode-leader-key ","

   ;; Major mode leader key accessible in `emacs state' and `insert state'.
   ;; (default "C-M-m" for terminal mode, "M-<return>" for GUI mode).
   ;; Thus M-RET should work as leader key in both GUI and terminal modes.
   ;; C-M-m also should work in terminal mode, but not in GUI mode.
   dotspacemacs-major-mode-emacs-leader-key (if window-system "M-<return>" "C-M-m")

   ;; These variables control whether separate commands are bound in the GUI to
   ;; the key pairs `C-i', `TAB' and `C-m', `RET'.
   ;; Setting it to a non-nil value, allows for separate commands under `C-i'
   ;; and TAB or `C-m' and `RET'.
   ;; In the terminal, these pairs are generally indistinguishable, so this only
   ;; works in the GUI. (default nil)
   dotspacemacs-distinguish-gui-tab nil

   ;; Name of the default layout (default "Default")
   dotspacemacs-default-layout-name "Default"

   ;; If non-nil the default layout name is displayed in the mode-line.
   ;; (default nil)
   dotspacemacs-display-default-layout nil

   ;; If non-nil then the last auto saved layouts are resumed automatically upon
   ;; start. (default nil)
   dotspacemacs-auto-resume-layouts nil

   ;; If non-nil, auto-generate layout name when creating new layouts. Only has
   ;; effect when using the "jump to layout by number" commands. (default nil)
   dotspacemacs-auto-generate-layout-names nil

   ;; Size (in MB) above which spacemacs will prompt to open the large file
   ;; literally to avoid performance issues. Opening a file literally means that
   ;; no major mode or minor modes are active. (default is 1)
   dotspacemacs-large-file-size 1

   ;; Location where to auto-save files. Possible values are `original' to
   ;; auto-save the file in-place, `cache' to auto-save the file to another
   ;; file stored in the cache directory and `nil' to disable auto-saving.
   ;; (default 'cache)
   dotspacemacs-auto-save-file-location 'cache

   ;; Maximum number of rollback slots to keep in the cache. (default 5)
   dotspacemacs-max-rollback-slots 5

   ;; If non-nil, the paste transient-state is enabled. While enabled, after you
   ;; paste something, pressing `C-j' and `C-k' several times cycles through the
   ;; elements in the `kill-ring'. (default nil)
   dotspacemacs-enable-paste-transient-state nil

   ;; Which-key delay in seconds. The which-key buffer is the popup listing
   ;; the commands bound to the current keystroke sequence. (default 0.4)
   dotspacemacs-which-key-delay 0.4

   ;; Which-key frame position. Possible values are `right', `bottom' and
   ;; `right-then-bottom'. right-then-bottom tries to display the frame to the
   ;; right; if there is insufficient space it displays it at the bottom.
   ;; It is also possible to use a posframe with the following cons cell
   ;; `(posframe . position)' where position can be one of `center',
   ;; `top-center', `bottom-center', `top-left-corner', `top-right-corner',
   ;; `top-right-corner', `bottom-left-corner' or `bottom-right-corner'
   ;; (default 'bottom)
   dotspacemacs-which-key-position 'bottom

   ;; Control where `switch-to-buffer' displays the buffer. If nil,
   ;; `switch-to-buffer' displays the buffer in the current window even if
   ;; another same-purpose window is available. If non-nil, `switch-to-buffer'
   ;; displays the buffer in a same-purpose window even if the buffer can be
   ;; displayed in the current window. (default nil)
   dotspacemacs-switch-to-buffer-prefers-purpose nil

   ;; Make consecutive tab key presses after commands such as
   ;; `spacemacs/alternate-buffer' (SPC TAB) cycle through previous
   ;; buffers/windows/etc. Please see the option's docstring for more information.
   ;; Set the option to t in order to enable cycling for all current and
   ;; future cycling commands. Alternatively, choose a subset of the currently
   ;; supported commands: '(alternate-buffer alternate-window). (default nil)
   dotspacemacs-enable-cycling nil

   ;; Whether side windows (such as those created by treemacs or neotree)
   ;; are kept or minimized by `spacemacs/toggle-maximize-window' (SPC w m).
   ;; (default t)
   dotspacemacs-maximize-window-keep-side-windows t

   ;; If nil, no load-hints enabled. If t, enable the `load-hints' which will
   ;; put the most likely path on the top of `load-path' to reduce walking
   ;; through the whole `load-path'. It's an experimental feature to speedup
   ;; Spacemacs on Windows. Refer the FAQ.org "load-hints" session for details.
   dotspacemacs-enable-load-hints nil

   ;; If t, enable the `package-quickstart' feature to avoid full package
   ;; loading, otherwise no `package-quickstart' attemption (default nil).
   ;; Refer the FAQ.org "package-quickstart" section for details.
   dotspacemacs-enable-package-quickstart nil

   ;; If non-nil a progress bar is displayed when spacemacs is loading. This
   ;; may increase the boot time on some systems and emacs builds, set it to
   ;; nil to boost the loading time. (default t)
   dotspacemacs-loading-progress-bar t

   ;; If non-nil the frame is fullscreen when Emacs starts up. (default nil)
   ;; (Emacs 24.4+ only)
   dotspacemacs-fullscreen-at-startup nil

   ;; If non-nil `spacemacs/toggle-fullscreen' will not use native fullscreen.
   ;; Use to disable fullscreen animations in OSX. (default nil)
   dotspacemacs-fullscreen-use-non-native nil

   ;; If non-nil the frame is maximized when Emacs starts up.
   ;; Takes effect only if `dotspacemacs-fullscreen-at-startup' is nil.
   ;; (default t) (Emacs 24.4+ only)
   dotspacemacs-maximized-at-startup nil

   ;; If non-nil the frame is undecorated when Emacs starts up. Combine this
   ;; variable with `dotspacemacs-maximized-at-startup' to obtain fullscreen
   ;; without external boxes. Also disables the internal border. (default nil)
   dotspacemacs-undecorated-at-startup nil

   ;; A value from the range (0..100), in increasing opacity, which describes
   ;; the transparency level of a frame when it's active or selected.
   ;; Transparency can be toggled through `toggle-transparency'. (default 90)
   dotspacemacs-active-transparency 90

   ;; A value from the range (0..100), in increasing opacity, which describes
   ;; the transparency level of a frame when it's inactive or deselected.
   ;; Transparency can be toggled through `toggle-transparency'. (default 90)
   dotspacemacs-inactive-transparency 90

   ;; A value from the range (0..100), in increasing opacity, which describes the
   ;; transparency level of a frame background when it's active or selected. Transparency
   ;; can be toggled through `toggle-background-transparency'. (default 90)
   dotspacemacs-background-transparency 90

   ;; If non-nil show the titles of transient states. (default t)
   dotspacemacs-show-transient-state-title t

   ;; If non-nil show the color guide hint for transient state keys. (default t)
   dotspacemacs-show-transient-state-color-guide t

   ;; If non-nil unicode symbols are displayed in the mode line.
   ;; If you use Emacs as a daemon and wants unicode characters only in GUI set
   ;; the value to quoted `display-graphic-p'. (default t)
   dotspacemacs-mode-line-unicode-symbols t

   ;; If non-nil smooth scrolling (native-scrolling) is enabled. Smooth
   ;; scrolling overrides the default behavior of Emacs which recenters point
   ;; when it reaches the top or bottom of the screen. (default t)
   dotspacemacs-smooth-scrolling t

   ;; Show the scroll bar while scrolling. The auto hide time can be configured
   ;; by setting this variable to a number. (default t)
   dotspacemacs-scroll-bar-while-scrolling t

   ;; Control line numbers activation.
   ;; If set to `t', `relative' or `visual' then line numbers are enabled in all
   ;; `prog-mode' and `text-mode' derivatives. If set to `relative', line
   ;; numbers are relative. If set to `visual', line numbers are also relative,
   ;; but only visual lines are counted. For example, folded lines will not be
   ;; counted and wrapped lines are counted as multiple lines.
   ;; This variable can also be set to a property list for finer control:
   ;; '(:relative nil
   ;;   :visual nil
   ;;   :disabled-for-modes dired-mode
   ;;                       doc-view-mode
   ;;                       markdown-mode
   ;;                       org-mode
   ;;                       pdf-view-mode
   ;;                       text-mode
   ;;   :size-limit-kb 1000)
   ;; When used in a plist, `visual' takes precedence over `relative'.
   ;; (default nil)
   dotspacemacs-line-numbers '(:relative t
                                         :disabled-for-modes '(org-mode text-mode))

   ;; Code folding method. Possible values are `evil', `origami' and `vimish'.
   ;; (default 'evil)
   dotspacemacs-folding-method 'evil

   ;; If non-nil and `dotspacemacs-activate-smartparens-mode' is also non-nil,
   ;; `smartparens-strict-mode' will be enabled in programming modes.
   ;; (default nil)
   dotspacemacs-smartparens-strict-mode nil

   ;; If non-nil smartparens-mode will be enabled in programming modes.
   ;; (default t)
   dotspacemacs-activate-smartparens-mode t

   ;; If non-nil pressing the closing parenthesis `)' key in insert mode passes
   ;; over any automatically added closing parenthesis, bracket, quote, etc...
   ;; This can be temporary disabled by pressing `C-q' before `)'. (default nil)
   dotspacemacs-smart-closing-parenthesis nil

   ;; Select a scope to highlight delimiters. Possible values are `any',
   ;; `current', `all' or `nil'. Default is `all' (highlight any scope and
   ;; emphasis the current one). (default 'all)
   dotspacemacs-highlight-delimiters 'all

   ;; If non-nil, start an Emacs server if one is not already running.
   ;; (default nil)
   dotspacemacs-enable-server nil

   ;; Set the emacs server socket location.
   ;; If nil, uses whatever the Emacs default is, otherwise a directory path
   ;; like \"~/.emacs.d/server\". It has no effect if
   ;; `dotspacemacs-enable-server' is nil.
   ;; (default nil)
   dotspacemacs-server-socket-dir nil

   ;; If non-nil, advise quit functions to keep server open when quitting.
   ;; (default nil)
   dotspacemacs-persistent-server nil

   ;; List of search tool executable names. Spacemacs uses the first installed
   ;; tool of the list. Supported tools are `rg', `ag', `ack' and `grep'.
   ;; (default '("rg" "ag" "ack" "grep"))
   dotspacemacs-search-tools '("rg" "ag" "ack" "grep")

   ;; The backend used for undo/redo functionality. Possible values are
   ;; `undo-redo', `undo-fu' and `undo-tree' see also `evil-undo-system'.
   ;; Note that saved undo history does not get transferred when changing
   ;; your undo system from or to undo-tree. (default `undo-redo')
   dotspacemacs-undo-system 'undo-redo

   ;; Format specification for setting the frame title.
   ;; %a - the `abbreviated-file-name', or `buffer-name'
   ;; %t - `projectile-project-name'
   ;; %I - `invocation-name'
   ;; %S - `system-name'
   ;; %U - contents of $USER
   ;; %b - buffer name
   ;; %f - visited file name
   ;; %F - frame name
   ;; %s - process status
   ;; %p - percent of buffer above top of window, or Top, Bot or All
   ;; %P - percent of buffer above bottom of window, perhaps plus Top, or Bot or All
   ;; %m - mode name
   ;; %n - Narrow if appropriate
   ;; %z - mnemonics of buffer, terminal, and keyboard coding systems
   ;; %Z - like %z, but including the end-of-line format
   ;; If nil then Spacemacs uses default `frame-title-format' to avoid
   ;; performance issues, instead of calculating the frame title by
   ;; `spacemacs/title-prepare' all the time.
   ;; (default "%I@%S")
   dotspacemacs-frame-title-format "%I@%S"

   ;; Format specification for setting the icon title format
   ;; (default nil - same as frame-title-format)
   dotspacemacs-icon-title-format nil

   ;; Color highlight trailing whitespace in all prog-mode and text-mode derived
   ;; modes such as c++-mode, python-mode, emacs-lisp, html-mode, rst-mode etc.
   ;; (default t)
   dotspacemacs-show-trailing-whitespace t

   ;; Delete whitespace while saving buffer. Possible values are `all'
   ;; to aggressively delete empty line and long sequences of whitespace,
   ;; `trailing' to delete only the whitespace at end of lines, `changed' to
   ;; delete only whitespace for changed lines or `nil' to disable cleanup.
   ;; The variable `global-spacemacs-whitespace-cleanup-modes' controls
   ;; which major modes have whitespace cleanup enabled or disabled
   ;; by default.
   ;; (default nil)
   dotspacemacs-whitespace-cleanup nil

   ;; If non-nil activate `clean-aindent-mode' which tries to correct
   ;; virtual indentation of simple modes. This can interfere with mode specific
   ;; indent handling like has been reported for `go-mode'.
   ;; If it does deactivate it here.
   ;; (default t)
   dotspacemacs-use-clean-aindent-mode t

   ;; Accept SPC as y for prompts if non-nil. (default nil)
   dotspacemacs-use-SPC-as-y nil

   ;; If non-nil shift your number row to match the entered keyboard layout
   ;; (only in insert state). Currently supported keyboard layouts are:
   ;; `qwerty-us', `qwertz-de' and `querty-ca-fr'.
   ;; New layouts can be added in `spacemacs-editing' layer.
   ;; (default nil)
   dotspacemacs-swap-number-row nil

   ;; Either nil or a number of seconds. If non-nil zone out after the specified
   ;; number of seconds. (default nil)
   dotspacemacs-zone-out-when-idle nil

   ;; Run `spacemacs/prettify-org-buffer' when
   ;; visiting README.org files of Spacemacs.
   ;; (default nil)
   dotspacemacs-pretty-docs nil

   ;; If nil the home buffer shows the full path of agenda items
   ;; and todos. If non-nil only the file name is shown.
   dotspacemacs-home-shorten-agenda-source nil

   ;; If non-nil then byte-compile some of Spacemacs files.
   dotspacemacs-byte-compile nil))

(defun dotspacemacs/user-env ()
  "Environment variables setup.
This function defines the environment variables for your Emacs session. By
default it calls `spacemacs/load-spacemacs-env' which loads the environment
variables declared in `~/.spacemacs.env' or `~/.spacemacs.d/.spacemacs.env'.
See the header of this file for more information."
  (spacemacs/load-spacemacs-env)
  )

(defun dotspacemacs/user-init ()
  "Initialization for user code:
This function is called immediately after `dotspacemacs/init', before layer
configuration.
It is mostly for variables that should be set before packages are loaded.
If you are unsure, try setting them in `dotspacemacs/user-config' first."
  (setq-default
   ;; Prevent the built-in Org from being loaded

   load-path (append (directory-files (concat spacemacs-start-directory "elpa/29.3/develop/org-9.8") t) load-path))

  )
(defun dotspacemacs/user-config ()
  "Configuration for user code:
This function is called at the very end of Spacemacs startup, after layer
configuration.
Put your configuration code here, except for variables that should be set
before packages are loaded."
  (doom-themes-org-config)

  ;; Ollama (local).  The layer's llm-client-lmstudio-* variables are not
  ;; defined by Spacemacs, so the backends are configured here instead.
  (with-eval-after-load 'gptel
    (setq gptel-use-context 'system
          gptel-context-restrict-to-project-files nil
          gptel-track-media t
          gptel-expert-commands t
          gptel--system-message
          "You are a local writing assistant inside Emacs. The request may include a 'Request context:' section containing file contents. Treat that context as directly visible to you. Never claim that you cannot access local files when context is present. Use and quote the context when asked."
          gptel-backend
          (gptel-make-ollama "Ollama"
            :host "localhost:11434"
            :stream t
            :request-params '(:options (:num_ctx 8192))
            :models '(qwen2.5-coder:3b))
          gptel-model 'qwen2.5-coder:3b)
    (setf (alist-get 'default gptel-directives) gptel--system-message))

  (with-eval-after-load 'ellama
    (require 'llm-ollama)
    (setopt ellama-provider
            (make-llm-ollama
             :chat-model "qwen2.5-coder:3b"
             :embedding-model "qwen2.5-coder:3b")))

  ;; LSP completion/documentation defaults
  (setq lsp-enable-snippet t
        lsp-ui-doc-enable nil            ; Disable all popups/overlays
        lsp-ui-sideline-enable nil       ; Disable sideline information
        lsp-eldoc-render-all t)          ; Keep only minibuffer documentation

  ;; lsp-tailwindcss configuration
  (use-package lsp-tailwindcss
    :init
    (setq lsp-tailwindcss-server-path "/home/msantana/.nvm/versions/node/v24.14.0/bin/tailwindcss-language-server")
    :config
    (add-to-list 'lsp-tailwindcss-major-modes 'vue-mode)
    (add-to-list 'lsp-tailwindcss-major-modes 'web-mode)
    (add-to-list 'lsp-tailwindcss-major-modes 'typescript-mode)
    (add-to-list 'lsp-tailwindcss-major-modes 'typescript-ts-mode)
    (add-to-list 'lsp-tailwindcss-major-modes 'tsx-ts-mode)
    (add-to-list 'lsp-tailwindcss-major-modes 'javascript-mode)
    (add-to-list 'lsp-tailwindcss-major-modes 'js-ts-mode)
    (add-to-list 'lsp-tailwindcss-major-modes 'html-mode)
    (add-to-list 'lsp-tailwindcss-major-modes 'css-mode)
    (setq lsp-tailwindcss-add-on-mode t))

  ;; UI Themes
  (if (display-graphic-p)
      (spacemacs/load-theme 'tokyo-night)
    (spacemacs/load-theme 'tokyo-night))

  ;; ROLLBACK NOTE (2026-05-12): If rolling back, remove everything from here to END MARKDOWN ENHANCEMENTS
  ;; Markdown enhancements - START
  (require 'markdown-mode)
  (require 'grip-mode)

  ;; Grip configuration (GitHub-flavored markdown preview)
  (setq grip-preview-use-github-changelog nil)

  ;; Bind grip-toggle to SPC m p in markdown mode
  (spacemacs/set-leader-keys-for-major-mode 'markdown-mode
    "p" 'grip-mode-toggle)

  ;; Better markdown heading navigation
  (spacemacs/set-leader-keys-for-major-mode 'markdown-mode
    "h" 'outline-up-heading
    "n" 'outline-next-heading
    "p" 'outline-previous-heading)

  ;; Insert markdown link with helm
  (spacemacs/set-leader-keys-for-major-mode 'markdown-mode
    "i l" 'markdown-insert-link)

  ;; Use orgtbl for markdown tables
  (add-hook 'markdown-mode-hook 'turn-on-orgtbl)
  ;; Markdown enhancements - END

  ;; Emma exam markup helpers
  (require 'subr-x)
  (require 'cl-lib)
  (defun emma--current-line ()
    (buffer-substring-no-properties (line-beginning-position) (line-end-position)))

  (defun emma--replace-current-line (new)
    (delete-region (line-beginning-position) (line-end-position))
    (insert new))

  (defun emma--goto-line-safe (n)
    (goto-char (point-min))
    (forward-line (min (1- n) (1- (count-lines (point-min) (point-max))))))

  (defun emma-set-tsv-block ()
    (interactive)
    (let ((letters '("t" "s" "v")))
      (dotimes (i 3)
        (let* ((line (emma--current-line))
               (new (replace-regexp-in-string
                     "^\\*\\w?\\s-*"
                     (format "*%s " (nth i letters))
                     line)))
          (emma--replace-current-line new))
        (forward-line 1))))

  (defun emma-mark-question (&optional distractors)
    (interactive
     (list (or (when current-prefix-arg
                 (prefix-numeric-value current-prefix-arg))
               (read-number "Distractors: " 5))))
    (let* ((line (emma--current-line))
           (new (replace-regexp-in-string "^\\*\\w?\\s-*" "*q " line)))
       (emma--replace-current-line new)
       (forward-line (1+ distractors))
       t))

   (defun emma-mark-study-block (&optional count)
     (interactive
      (list (if current-prefix-arg
                (prefix-numeric-value current-prefix-arg)
              (read-number "Questions to mark: " 5))))
     (let ((marked 0))
       (dotimes (_ count)
         (when (emma-mark-question 5)
           (setq marked (1+ marked))))
       (message "Marked %d question(s)" marked)))

  (defun emma-remove-trailing-spaces ()
    (interactive)
    (delete-trailing-whitespace)
    (message "Trailing spaces removed"))

  (defvar emma-char-map
    '(("—" . "-")
      ("–" . "-")
      ("“" . "\"")
      ("”" . "\"")
      ("‘" . "'")
      ("’" . "'")
      ("…" . "...")
      ("\u00A0" . " ")))

  (defun emma-normalize-chars ()
    (interactive)
    (let ((maps emma-char-map))
      (save-excursion
        (goto-char (point-min))
        (dolist (pair maps)
          (goto-char (point-min))
          (while (search-forward (car pair) nil t)
            (replace-match (cdr pair) nil t)))))
    (message "Characters normalized"))

  (defun emma-clean-extra-lines ()
    (interactive)
    (save-excursion
      (goto-char (point-min))
      (while (re-search-forward "\n\\{3,\\}" nil t)
        (replace-match "\n\n")))
    (message "Extra lines cleaned"))

  (defun emma-locate-position ()
    (interactive)
    (let ((row (line-number-at-pos))
          (tags '(("^\\*v" . "Case")
                  ("^\\*s" . "Subtopic")
                  ("^\\*t" . "Topic"))))
      (dolist (tag tags)
        (save-excursion
          (goto-char (point-min))
          (forward-line (1- row))
          (when (re-search-backward (car tag) nil t)
            (message "%s: %s (Line %d)"
                     (cdr tag)
                     (string-trim
                     (replace-regexp-in-string "^\\*\\w\\s-*" ""
                                               (emma--current-line)))
                     (line-number-at-pos)))))))

  (defface emma-topic-face
    '((t :inherit (bold font-lock-function-name-face)))
    "Face for *t topic lines.")
  (defface emma-subtopic-face
    '((t :inherit font-lock-variable-name-face))
    "Face for *s subtopic lines.")
  (defface emma-case-face
    '((t :inherit (italic font-lock-doc-face)))
    "Face for *v case lines.")
  (defface emma-question-face
    '((t :inherit (bold font-lock-keyword-face)))
    "Face for *q question lines.")
  (defface emma-correct-face
    '((t :inherit (bold font-lock-string-face)))
    "Face for *+ correct answer lines.")
  (defface emma-distractor-face
    '((t :inherit shadow))
    "Face for * distractor lines.")
  (defvar emma-font-lock-keywords
    '(("^\\*t\\s-.*$" . 'emma-topic-face)
      ("^\\*s\\s-.*$" . 'emma-subtopic-face)
      ("^\\*v\\s-.*$" . 'emma-case-face)
      ("^\\*q\\s-.*$" . 'emma-question-face)
      ("^\\*\\+.*$" . 'emma-correct-face)
       ("^\\* .*$" . 'emma-distractor-face))
     "Font-lock keywords for `emma-mode'.")

   (defvar-local emma-entity-overlays nil)
   (defvar-local emma-entity-at-point-overlay nil)
   (defface emma-entity-code-face
     '((t :inherit font-lock-comment-face))
     "Face for an entity's raw code when point is on it.")
   (defun emma-entities--clear ()
     (dolist (ov emma-entity-overlays)
       (delete-overlay ov))
     (setq emma-entity-overlays nil
           emma-entity-at-point-overlay nil))
   (defun emma-entities--scan ()
     (emma-entities--clear)
     (save-excursion
       (goto-char (point-min))
       (while (re-search-forward "&#\\([0-9]+\\);" nil t)
         (let ((code (string-to-number (match-string 1))))
           (when (> code 0)
             (let ((ov (make-overlay (match-beginning 0) (match-end 0)))
                   (char (string code)))
               (overlay-put ov 'emma-entity t)
               (overlay-put ov 'emma-entity-display char)
               (overlay-put ov 'display char)
               (overlay-put ov 'face 'default)
               (push ov emma-entity-overlays)))))))
   (defun emma-entities--reveal-at-point ()
     (when (and emma-entity-at-point-overlay
                (overlay-buffer emma-entity-at-point-overlay))
       (overlay-put emma-entity-at-point-overlay 'display
                    (overlay-get emma-entity-at-point-overlay 'emma-entity-display))
       (overlay-put emma-entity-at-point-overlay 'face 'default)
       (setq emma-entity-at-point-overlay nil))
     (let (found)
       (dolist (ov (overlays-at (point)))
         (when (and (not found) (overlay-get ov 'emma-entity))
           (setq found ov)))
       (when found
         (overlay-put found 'display nil)
         (overlay-put found 'face 'emma-entity-code-face)
         (setq emma-entity-at-point-overlay found))))
   (defun emma-entities--after-change (&rest _)
     (emma-entities--scan)
     (emma-entities--reveal-at-point))

   ;;;; Reportes

  (defcustom emma-report-similarity-probable 0.90
    "Umbral de similitud para considerar dos temas un duplicado probable."
    :type 'number :group 'emma)

  (defcustom emma-report-similarity-review 0.70
    "Umbral de similitud para listar dos temas como dignos de revisión."
    :type 'number :group 'emma)

  (defun emma-report--decode-entities (s)
    "Decodificar entidades HTML numéricas en S."
    (with-temp-buffer
      (insert s)
      (goto-char (point-min))
      (while (re-search-forward "&#\\([0-9]+\\);" nil t)
        (let ((code (string-to-number (match-string 1))))
          (condition-case nil
              (replace-match (string code) t t)
            (error nil))))
      (goto-char (point-min))
      (dolist (pair emma-char-map)
        (while (search-forward (car pair) nil t)
          (replace-match (cdr pair) t t)))
      (buffer-string)))

  (defun emma-report--normalize (s)
    "Clave canónica de S: entidades decodificadas, minúsculas y espacios colapsados."
    (replace-regexp-in-string
     "[[:space:]]+" " "
     (downcase (string-trim (emma-report--decode-entities s)))))

  (defun emma-report--question-number (s)
    "Número de pregunta de una línea *q, o 0 si no tiene."
    (if (string-match "\\`\\*q\\s-*\\([0-9]+\\)" s)
        (string-to-number (match-string 1 s))
      0))

  (defun emma-report--collect ()
    "Recopilar temas, casos y preguntas del búfer actual."
    (let (lines)
      (save-excursion
        (goto-char (point-min))
        (while (not (eobp))
          (push (buffer-substring-no-properties
                 (line-beginning-position) (line-end-position))
                lines)
          (forward-line 1)))
      (setq lines (vconcat (nreverse lines)))
      (let ((topics nil) (cases nil) (questions nil)
            (topic nil) (case nil) (case-n 0) (q-n 0)
            (len (length lines)))
        (dotimes (idx len)
          (let ((line (aref lines idx))
                (ln (1+ idx)))
            (cond
             ((string-match "\\`\\*t[[:space:]]*\\(.*\\)" line)
              (let ((raw (string-trim (match-string 1 line))))
                (setq topic (list :line ln :raw raw :key (emma-report--normalize raw)))
                (push topic topics)))
             ((string-match "\\`\\*v[[:space:]]*" line)
              (setq case-n (1+ case-n))
              (setq case (list :line ln :index case-n :topic topic :questions nil))
              (push case cases))
             ((string-match "\\`\\*q[[:space:]]*" line)
              (setq q-n (1+ q-n))
              (let ((num (emma-report--question-number line))
                    (keys 0)
                    (j (1+ idx)))
                (while (and (< j len)
                            (not (string-match
                                  "\\`\\*[qtsv]\\([[:space:]]\\|\\'\\)"
                                  (aref lines j))))
                  (when (string-match "\\`\\*\\+" (aref lines j))
                    (setq keys (1+ keys)))
                  (setq j (1+ j)))
                (let ((q (list :line ln
                               :number (if (> num 0) num q-n)
                               :topic topic :case case :keys keys)))
                  (push q questions)
                  (when case
                    (setf (plist-get case :questions)
                          (cons q (plist-get case :questions))))))))))
        (list :topics (nreverse topics)
              :cases (nreverse cases)
              :questions (nreverse questions)))))

  (defun emma-report--label (key groups)
    "Texto a mostrar para la clave KEY a partir de GROUPS."
    (let ((g (cl-find key groups :key (lambda (x) (plist-get x :key)) :test #'equal)))
      (if g
          (emma-report--decode-entities (car (car (plist-get g :raws))))
        key)))

  ;;;###autoload
  (defun emma-report ()
    "Generar un reporte EMMA en español en el búfer *EMMA Report*."
    (interactive)
    (let* ((data (emma-report--collect))
           (topics (plist-get data :topics))
           (cases (plist-get data :cases))
           (questions (plist-get data :questions))
           (groups (make-hash-table :test 'equal))
           (buf (get-buffer-create "*EMMA Report*")))
      (dolist (tp topics)
        (let* ((key (plist-get tp :key))
               (g (or (gethash key groups)
                      (setf (gethash key groups)
                            (list :key key :count 0 :raws nil))))
               (raw (plist-get tp :raw))
               (entry (assoc raw (plist-get g :raws))))
          (setf (plist-get g :count) (1+ (plist-get g :count)))
          (if entry
              (setf (cdr entry) (1+ (cdr entry)))
            (setf (plist-get g :raws) (cons (cons raw 1) (plist-get g :raws))))))
      (let ((glist (cl-loop for v being the hash-values of groups collect v)))
        (setq glist (sort glist (lambda (a b)
                                  (> (plist-get a :count) (plist-get b :count)))))
        (with-current-buffer buf
          (let ((inhibit-read-only t))
            (erase-buffer)
            (insert "--- REPORTE EMMA ---\n\n")
            (insert "RESUMEN\n")
            (insert (format "  Temas (únicos): %d\n" (length glist)))
            (insert (format "  Temas (líneas *t): %d\n" (length topics)))
            (insert (format "  Casos (*v): %d\n" (length cases)))
            (insert (format "  Preguntas (*q): %d\n\n" (length questions)))
            (insert "TEMAS\n")
            (dolist (g glist)
              (let ((raws (sort (copy-sequence (plist-get g :raws))
                                (lambda (a b) (> (cdr a) (cdr b))))))
                (insert (format "  - [%d] %s\n"
                                (plist-get g :count)
                                (emma-report--decode-entities (car (car raws)))))
                (when (> (length raws) 1)
                  (insert (format "      variantes: %s\n"
                                  (mapconcat
                                   (lambda (r)
                                     (format "%s (%d)"
                                             (emma-report--decode-entities (car r))
                                             (cdr r)))
                                   raws ", "))))))
            (insert "\nRELACIÓN TEMA → CASO → PREGUNTAS\n")
            (dolist (g glist)
              (let ((key (plist-get g :key))
                    (label (emma-report--label (plist-get g :key) glist))
                    (tcases nil))
                (dolist (c cases)
                  (when (equal (plist-get (plist-get c :topic) :key) key)
                    (push c tcases)))
                (insert (format "  %s\n" label))
                (dolist (c (reverse tcases))
                  (let ((qs (reverse (plist-get c :questions))))
                    (insert
                     (format "    Caso %d (línea %d): %s\n"
                             (plist-get c :index) (plist-get c :line)
                             (if qs
                                 (mapconcat
                                  (lambda (q) (number-to-string (plist-get q :number)))
                                  qs ", ")
                               "sin preguntas")))))))
            (insert "\nPOSIBLES TIPOS / DUPLICADOS\n")
            (let ((keys (mapcar (lambda (g) (plist-get g :key)) glist))
                  (prob nil) (rev nil))
              (while keys
                (let ((a (pop keys)))
                  (dolist (b keys)
                    (let* ((d (string-distance a b))
                           (sim (- 1.0 (/ (float d)
                                          (max (length a) (length b) 1)))))
                      (when (>= sim emma-report-similarity-probable)
                        (push (list a b sim) prob))
                      (when (and (>= sim emma-report-similarity-review)
                                 (< sim emma-report-similarity-probable))
                        (push (list a b sim) rev))))))
              (insert "  Probables:\n")
              (if prob
                  (dolist (p (sort prob (lambda (a b) (> (nth 2 a) (nth 2 b)))))
                    (insert (format "    \"%s\" ≈ \"%s\" (%.2f)\n"
                                    (emma-report--label (nth 0 p) glist)
                                    (emma-report--label (nth 1 p) glist)
                                    (nth 2 p))))
                (insert "    (ninguno)\n"))
              (insert "  A revisar:\n")
              (if rev
                  (dolist (p (sort rev (lambda (a b) (> (nth 2 a) (nth 2 b)))))
                    (insert (format "    \"%s\" ≈ \"%s\" (%.2f)\n"
                                    (emma-report--label (nth 0 p) glist)
                                    (emma-report--label (nth 1 p) glist)
                                    (nth 2 p))))
                (insert "    (ninguno)\n")))
            (insert "\nALERTAS\n")
            (let ((alerts 0))
              (dolist (c cases)
                (let ((n (length (plist-get c :questions))))
                  (when (and (> n 0) (/= n 5))
                    (setq alerts (1+ alerts))
                    (insert (format "  Caso %d (línea %d): %d preguntas (esperado 5)\n"
                                    (plist-get c :index) (plist-get c :line) n)))))
              (dolist (q questions)
                (unless (= (plist-get q :keys) 1)
                  (setq alerts (1+ alerts))
                  (insert (format "  Pregunta %d (línea %d): %d claves (*+)\n"
                                  (plist-get q :number) (plist-get q :line)
                                  (plist-get q :keys)))))
              (dolist (tp topics)
                (let ((raw (plist-get tp :raw)))
                  (when (or (not (string= raw (string-trim raw)))
                            (string-match-p "[[:space:]]\\{2,\\}" raw)
                            (string-match-p "\\`.*\\(revisar\\|ver\\|tmp\\)[[:space:]]*\\'" raw))
                    (setq alerts (1+ alerts))
                    (insert (format "  Tema sucio (línea %d): %S\n"
                                    (plist-get tp :line) raw)))))
              (when (= alerts 0)
                (insert "  Sin alertas\n")))
            (special-mode)
            (goto-char (point-min))))
        (display-buffer buf '(display-buffer-in-direction
                              (direction . right)
                              (window-width . 0.5)))
        (message "Reporte EMMA generado"))))

  ;;;; Menú rápido SPC ,

  (defvar emma-tools-map (make-sparse-keymap))
  (define-key emma-tools-map (kbd "t") #'emma-set-tsv-block)
  (define-key emma-tools-map (kbd "q") #'emma-mark-question)
  (define-key emma-tools-map (kbd "b") #'emma-mark-study-block)
  (define-key emma-tools-map (kbd "l") #'emma-locate-position)
  (define-key emma-tools-map (kbd "d") #'emma-clean-extra-lines)
  (define-key emma-tools-map (kbd "n") #'emma-normalize-chars)
  (define-key emma-tools-map (kbd "s") #'emma-remove-trailing-spaces)
  (define-key emma-tools-map (kbd "r") #'emma-report)

  (defvar-local emma-comma-enabled nil)
  (defvar emma-comma-map
    (let ((map (make-sparse-keymap)))
      (define-key map (kbd "SPC ,") emma-tools-map)
      map))
  (defvar emma--comma-map-alist (list (cons 'emma-comma-enabled emma-comma-map)))
  (add-to-list 'emulation-mode-map-alists 'emma--comma-map-alist)
  (define-derived-mode emma-mode text-mode "Emma"
    "Major mode for Emma exam markup (*t/*s/*v/*q/*+/... lines)."
    (setq font-lock-defaults '(emma-font-lock-keywords))
    (setq-local emma-comma-enabled t)
    ;; Keep the SPC , menu out of insert state so SPC inserts normally.
    (add-hook 'evil-insert-state-entry-hook
              (lambda () (setq-local emma-comma-enabled nil)) nil t)
    (add-hook 'evil-insert-state-exit-hook
              (lambda () (setq-local emma-comma-enabled t)) nil t)
    (add-hook 'post-command-hook #'emma-entities--reveal-at-point nil t)
    (add-hook 'after-change-functions #'emma-entities--after-change nil t)
    (add-hook 'change-major-mode-hook #'emma-entities--clear nil t)
    (emma-entities--scan)
    (emma-entities--reveal-at-point))

  (spacemacs/declare-prefix "T" "emma exam tools")
  (spacemacs/set-leader-keys
    "T t" 'emma-set-tsv-block
    "T q" 'emma-mark-question
    "T b" 'emma-mark-study-block
    "T l" 'emma-locate-position
    "T d" 'emma-clean-extra-lines
    "T n" 'emma-normalize-chars
    "T s" 'emma-remove-trailing-spaces
    "T e" 'emma-mode
    "T r" 'emma-report)

  (spacemacs/declare-prefix-for-mode 'emma-mode "e" "emma")
  (spacemacs/set-leader-keys-for-major-mode 'emma-mode
    "e t" 'emma-set-tsv-block
    "e q" 'emma-mark-question
    "e b" 'emma-mark-study-block
    "e l" 'emma-locate-position
    "e d" 'emma-clean-extra-lines
    "e n" 'emma-normalize-chars
    "e s" 'emma-remove-trailing-spaces
    "e r" 'emma-report)

  (require 'which-key)
  (which-key-add-key-based-replacements
    "SPC ," "emma tools"
    "SPC , t" "set TSV block"
    "SPC , q" "mark question"
    "SPC , b" "mark study block"
    "SPC , l" "locate position"
    "SPC , d" "clean extra lines"
    "SPC , n" "normalize chars"
    "SPC , s" "remove trailing spaces"
    "SPC , r" "reporte emma"
    "SPC T" "emma exam tools"
    "SPC T t" "set TSV block"
    "SPC T q" "mark question"
    "SPC T b" "mark study block"
    "SPC T l" "locate position"
    "SPC T d" "clean extra lines"
    "SPC T n" "normalize chars"
    "SPC T s" "remove trailing spaces"
    "SPC T e" "toggle emma mode"
    "SPC T r" "reporte emma")
  (which-key-add-major-mode-key-based-replacements 'emma-mode
    ", e" "emma"
    ", e t" "set TSV block"
    ", e q" "mark question"
    ", e b" "mark study block"
    ", e l" "locate position"
    ", e d" "clean extra lines"
    ", e n" "normalize chars"
    ", e s" "remove trailing spaces"
    ", e r" "reporte emma")

    ;; Distraction-free markdown
  (defun my/markdown-distraction-free-init ()
    (writeroom-mode 1)
    (add-hook 'evil-insert-state-entry-hook 'my/markdown-insert-mode-ui nil t)
    (add-hook 'evil-insert-state-exit-hook 'my/markdown-normal-mode-ui nil t))

  (defun my/markdown-insert-mode-ui ()
    (display-line-numbers-mode 1)
    (flyspell-mode 1))

  (defun my/markdown-normal-mode-ui ()
    (display-line-numbers-mode -1)
    (flyspell-mode -1))

  (add-hook 'markdown-mode-hook 'my/markdown-distraction-free-init)

  ;; Restclient for Supabase API testing
  (require 'restclient)
  (spacemacs/set-leader-keys-for-major-mode 'restclient-mode
    "r" 'restclient
    "s" 'restclient-send-current)

  ;; --- Gleam / Lustre Powerhouse ---
  (with-eval-after-load 'gleam-ts-mode
    ;; ── Format on save (already enabled via layer variable) ──
    (setq gleam-ts-indent-offset 2)

    ;; ── Additional gleam commands ──
    (defun my/gleam-check ()
      "Run `gleam check'."
      (interactive)
      (shell-command "gleam check" "*gleam-check*"))

    (defun my/gleam-docs ()
      "Run `gleam docs'."
      (interactive)
      (shell-command "gleam docs" "*gleam-docs*"))

    (defun my/gleam-docs-build ()
      "Run `gleam docs build'."
      (interactive)
      (shell-command "gleam docs build" "*gleam-docs*"))

    (defun my/gleam-format-project ()
      "Run `gleam format' on whole project."
      (interactive)
      (let ((root (or (projectile-project-root)
                      (locate-dominating-file default-directory "gleam.toml")
                      (user-error "Not in a gleam project"))))
        (async-shell-command
         (format "cd %s && gleam format" (shell-quote-argument root))
         "*gleam-format*")
        (message "Formatting gleam project…")))

    (defun my/gleam-toggle-test-file ()
      "Switch between src/foo.gleam and test/foo_test.gleam."
      (interactive)
      (let* ((file (or (buffer-file-name) (user-error "Not visiting a file")))
             (dir (file-name-directory file))
             (name (file-name-base file)))
        (cond
         ((string-match-p "\\btest/" dir)
          (let* ((src (replace-regexp-in-string "\\btest/" "src/" file))
                 (src (if (string-suffix-p "_test" name)
                          (replace-regexp-in-string "_test\\.gleam$" ".gleam" src)
                        src)))
            (if (file-exists-p src) (find-file src)
              (user-error "Source not found: %s" src))))
         ((string-match-p "\\bsrc/" dir)
          (let ((test (replace-regexp-in-string "\\.gleam$" "_test.gleam"
                       (replace-regexp-in-string "\\bsrc/" "test/" file))))
            (if (file-exists-p test) (find-file test)
              (user-error "Test not found: %s" test))))
         (t (user-error "Not in src/ or test/ directory")))))

    (defun my/gleam-new-project (name)
      "Create a new Gleam project."
      (interactive "sProject name: ")
      (let ((dir (expand-file-name name "~/projects/gleam")))
        (if (file-exists-p dir)
            (user-error "Project %s already exists" name)
          (async-shell-command
           (format "cd ~/projects && gleam new %s" (shell-quote-argument name))
           "*gleam-new*")
          (message "Creating gleam project %s…" name))))

    (defun my/gleam-add-dependency (pkg)
      "Add a gleam dependency."
      (interactive "sPackage: ")
      (let ((root (or (projectile-project-root)
                      (locate-dominating-file default-directory "gleam.toml")
                      (user-error "Not in a gleam project"))))
        (async-shell-command
         (format "cd %s && gleam add %s" (shell-quote-argument root)
                 (shell-quote-argument pkg))
         "*gleam-add*")
        (message "Adding %s…" pkg)))

    ;; ── Lustre dev server ──
    (defvar my/gleam-lustre-process nil "Lustre dev server process.")

    (defun my/gleam-lustre-dev ()
      "Start Lustre dev server."
      (interactive)
      (let ((root (or (projectile-project-root)
                      (locate-dominating-file default-directory "gleam.toml")
                      (user-error "Not in a gleam project"))))
        (when (and my/gleam-lustre-process
                   (process-live-p my/gleam-lustre-process))
          (delete-process my/gleam-lustre-process))
        (setq my/gleam-lustre-process
              (start-process "lustre-dev" "*lustre-dev*"
                             "gleam" "run" "lustre_dev_tools" "dev"))
        (set-process-sentinel
         my/gleam-lustre-process
         (lambda (proc event)
           (when (string-match-p "finished\\|exited" event)
             (setq my/gleam-lustre-process nil))))
        (display-buffer "*lustre-dev*")
        (message "Lustre dev server starting…")))

    (defun my/gleam-lustre-dev-stop ()
      "Stop Lustre dev server."
      (interactive)
      (when (and my/gleam-lustre-process
                 (process-live-p my/gleam-lustre-process))
        (kill-process my/gleam-lustre-process)
        (setq my/gleam-lustre-process nil)
        (message "Lustre dev server stopped.")))

    (defun my/gleam-lustre-build ()
      "Build Lustre app for production."
      (interactive)
      (let ((root (or (projectile-project-root)
                      (locate-dominating-file default-directory "gleam.toml")
                      (user-error "Not in a gleam project"))))
        (shell-command
         (format "cd %s && gleam run lustre_dev_tools build"
                 (shell-quote-argument root))
         "*lustre-build*")))

    ;; ── Extra keybindings (major-mode leader is `,`) ──
    ;; NOTE: The gleam layer already binds `cb` (build), `cc` (run),
    ;;       `ta` (test all), `==` (format), `T=` (toggle format-on-save).
    ;;       We add extras below.  Use `==` for format (not `=` alone,
    ;;       because `=` is declared as a prefix key by the layer).
    (spacemacs/set-leader-keys-for-major-mode 'gleam-ts-mode
      "ck"  'my/gleam-check
      "cd"  'my/gleam-docs
      "cD"  'my/gleam-docs-build
      "tf"  'my/gleam-toggle-test-file
      "=p"  'my/gleam-format-project
      "np"  'my/gleam-new-project
      "ad"  'my/gleam-add-dependency
      "ld"  'my/gleam-lustre-dev
      "ls"  'my/gleam-lustre-dev-stop
      "lb"  'my/gleam-lustre-build))

  ;; ── Org-babel Gleam ──
  (use-package ob-gleam
    :ensure t
    :after org
    :config
    (add-to-list 'org-babel-load-languages '(gleam . t)))

  ;; ── Gleam compilation error regex ──
  (with-eval-after-load 'compile
    (add-to-list 'compilation-error-regexp-alist-alist
                 '(gleam
                   "^[[:space:]]*┌─ \\([^:]+?\\):\\([0-9]+\\):\\([0-9]+\\)"
                   1 2 3))
    (add-to-list 'compilation-error-regexp-alist 'gleam))

  ;; --- Typst Powerhouse Configuration ---
  (use-package typst-ts-mode
    :defer t
    :mode "\\.typ\\'"
    :hook ((typst-ts-mode . spacemacs/load-yasnippet)
           (typst-ts-mode . lsp-deferred))
    :config
    (setq typst-ts-mode-indent-offset 2)
    (spacemacs|add-company-backends
      :backends company-capf
      :modes typst-ts-mode))

  (with-eval-after-load 'lsp-mode
    (add-to-list 'lsp-language-id-configuration '(typst-ts-mode . "typst"))
    ;; Use the built-in lsp-typst client with the absolute path for tinymist
    (setq lsp-typst-server-command '("/home/msantana/.local/bin/tinymist"))
    ;; Explicitly enable snippets for tinymist
    (setq lsp-completion-enable-snippets t))

  (use-package typst-preview
    :defer t
    :config
    (setq typst-preview-browser "xwidget")
    (setq typst-preview-executable "/home/msantana/.local/bin/tinymist")
    (spacemacs/set-leader-keys-for-major-mode 'typst-ts-mode
      "pp" 'typst-preview-start
      "pm" 'typst-preview-mode
      "ps" 'typst-preview-stop
      "pc" 'typst-ts-compile
      "pw" 'typst-ts-watch-mode))

  ;; Fix tree-sitter grammars
  (setq treesit-language-source-alist
        '((typst "https://github.com/uben0/tree-sitter-typst")
          (typescript "https://github.com/tree-sitter/tree-sitter-typescript" "master" "typescript/src")
          (tsx "https://github.com/tree-sitter/tree-sitter-typescript" "master" "tsx/src")))

  ;; Install grammars manually with `treesit-install-language-grammar' if missing.
  )

;; Do not write anything past this comment. This is where Emacs will
;; auto-generate custom variable definitions.
(defun dotspacemacs/emacs-custom-settings ()
  "Emacs custom settings.
This is an auto-generated function, do not modify its content directly, use
Emacs customize menu instead.
This function is called at the very end of Spacemacs initialization."
  (custom-set-variables
   ;; custom-set-variables was added by Custom.
   ;; If you edit it by hand, you could mess it up, so be careful.
   ;; Your init file should contain only one such instance.
   ;; If there is more than one, they won't work right.
   '(package-selected-packages
     '(olivetti typst-ts-mode markdown-preview-mode yasnippet-snippets yaml-mode ws-butler writeroom-mode winum which-key wgrep web-mode web-beautify vundo volatile-highlights vi-tilde-fringe unfill undo-fu-session typescript-mode treemacs-projectile treemacs-persp treemacs-magit treemacs-icons-dired treemacs-evil toml-mode tokyo-night toc-org terminal-here term-cursor tagedit symon symbol-overlay string-inflection string-edit-at-point sql-indent spacemacs-whitespace-cleanup spacemacs-purpose-popwin spaceline space-doc smeargle slim-mode shell-pop scss-mode sass-mode rjsx-mode restclient-helm restart-emacs rainbow-delimiters quickrun pug-mode prettier-js popwin pdf-view-restore pcre2el password-generator paradox page-break-lines overseer orgit-forge org-superstar org-rich-yank org-projectile org-present org-pomodoro org-mime org-download org-contrib org-cliplink open-junk-file ob-restclient ob-http npm-mode nodejs-repl nerd-icons nameless mwim multi-vterm multi-term multi-line markdown-toc macrostep lsp-ui lsp-treemacs lsp-tailwindcss lsp-origami lorem-ipsum livid-mode link-hint json-reformat json-navigator json-mode js2-refactor js-doc inspector info+ indent-guide impatient-mode hybrid-mode hungry-delete holy-mode hl-todo highlight-parentheses highlight-numbers highlight-indentation hide-comnt helm-xref helm-swoop helm-purpose helm-projectile helm-org-rifle helm-org helm-mode-manager helm-make helm-lsp helm-ls-git helm-descbinds helm-css-scss helm-company helm-comint helm-c-yasnippet helm-ag grip-mode gptel google-translate golden-ratio gnuplot gitignore-templates git-timemachine git-modes git-messenger git-link gh-md flyspell-correct-helm flycheck-pos-tip flycheck-package flycheck-elsa fancy-battery eyebrowse expand-region evil-visualstar evil-visual-mark-mode evil-unimpaired evil-tutor evil-textobj-line evil-surround evil-org evil-numbers evil-nerd-commenter evil-mc evil-matchit evil-lisp-state evil-lion evil-indent-plus evil-iedit-state evil-goggles evil-exchange evil-evilified-state evil-escape evil-easymotion evil-collection evil-cleverparens evil-args evil-anzu eval-sexp-fu eshell-z eshell-prompt-extras esh-help emr emmet-mode ellama elisp-slime-nav elisp-demos elisp-def editorconfig edit-indirect eat dumb-jump drag-stuff dotenv-mode doom-themes dockerfile-mode docker disable-mouse dired-quick-sort diminish diff-hl devdocs define-word company-web company-restclient column-enforce-mode code-review clean-aindent-mode centered-cursor-mode catppuccin-theme browse-at-remote avy-jump-helm-line auto-yasnippet auto-highlight-symbol auto-compile all-the-icons aggressive-indent ace-link)))
  (custom-set-faces
   ;; custom-set-faces was added by Custom.
   ;; If you edit it by hand, you could mess it up, so be careful.
   ;; Your init file should contain only one such instance.
   ;; If there is more than one, they won't work right.
   )
  )
