;; -*- lexical-binding: t; -*-

(use-package grove
  :ensure t
  :demand t
  :bind-keymap ("C-c v" . grove-command-map)
  :config
  (setq grove-directory "/extra/Dropbox/Notes"
        grove-default-format 'org
        grove-file-extensions '("org" "md")
        grove-daily-directory "journal"
        grove-daily-format "%Y-%m-%d"
        grove-inbox-directory "inbox"
        grove-tree-icons t)
  (global-grove-mode 1))

(defvar my/grove-module-dir
  (file-name-directory (or load-file-name buffer-file-name))
  "Directory containing the grove config module.")

(defun my/grove-manual ()
  "Open the firemacs grove manual in a read-only buffer."
  (interactive)
  (let ((manual (expand-file-name "GROVE.org" my/grove-module-dir)))
    (unless (file-exists-p manual)
      (user-error "Grove manual not found: %s" manual))
    (find-file manual)
    (view-mode 1)
    (message "Grove manual: %s (q to close)" manual)))

(defvar my/grove-daily-template
  "/extra/Dropbox/Notes/Templates/diario.org"
  "Org template used by `my/grove-daily'.")

(defvar my/grove-day-names
  ["domingo" "lunes" "martes" "miércoles" "jueves" "viernes" "sábado"]
  "Spanish weekday names indexed by the `%w' time format.")

(defun my/grove-daily (&optional time)
  "Open the daily note for TIME as Org from `my/grove-daily-template'."
  (interactive)
  (grove--ensure-directory)
  (let* ((time (or time (current-time)))
         (date (format-time-string "%Y-%m-%d" time))
         (path (expand-file-name (concat date ".org") (grove--daily-path))))
    (unless (file-exists-p path)
      (unless (file-exists-p my/grove-daily-template)
        (user-error "Grove daily template not found: %s" my/grove-daily-template))
      (let ((content (with-temp-buffer
                       (insert-file-contents my/grove-daily-template)
                       (buffer-string))))
        (setq content (replace-regexp-in-string
                       (regexp-quote "{{date}}") date content t t))
        (setq content (replace-regexp-in-string
                       (regexp-quote "{{day}}")
                       (aref my/grove-day-names
                             (string-to-number (format-time-string "%w" time)))
                       content t t))
        (with-temp-file path
          (insert content))))
    (find-file path)))

(provide 'grove-config)
