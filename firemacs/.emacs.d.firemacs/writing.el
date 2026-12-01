;; -*- lexical-binding: t; -*-

(defvar my/writing-directory "/extra/Dropbox/Documents/escritos/")
(defvar my/writing-width 82)
(defvar my/writing-session-start nil)
(defvar my/writing-module-dir
  (file-name-directory (or load-file-name buffer-file-name))
  "Directory containing the writing config module.")

(defun my/writing-manual ()
  "Open the writing manual in a read-only buffer."
  (interactive)
  (let ((manual (expand-file-name "WRITING.org" my/writing-module-dir)))
    (unless (file-exists-p manual)
      (user-error "Writing manual not found: %s" manual))
    (find-file manual)
    (view-mode 1)
    (message "Writing manual: %s (q to close)" manual)))

(when (display-graphic-p)
  (set-face-attribute 'variable-pitch nil :family "Noto Serif" :height 1.15))

(defun my/writing-stats ()
  "Return the word count and optional session time for the header line."
  (let ((words (count-words (point-min) (point-max)))
        (elapsed (when my/writing-session-start
                   (floor (float-time
                           (time-subtract (current-time)
                                          my/writing-session-start))))))
    (format " Words: %d%s"
            words
            (if elapsed
                (format "  ·  Session: %d:%02d" (/ elapsed 60) (% elapsed 60))
              ""))))

(defun my/writing--margins ()
  "Center the current window's text area at `my/writing-width'."
  (when (and my/writing-zen-mode
             (window-live-p (get-buffer-window)))
    (let* ((window (get-buffer-window))
           (margin (max 0 (/ (- (window-width window) my/writing-width) 2))))
      (set-window-margins window margin margin))))

(defun my/writing--recenter ()
  "Keep the typed line vertically centered."
  (when (and my/writing-typewriter-scroll-mode
             (memq this-command
                   '(self-insert-command newline electric-newline-and-maybe-indent))
             (window-live-p (get-buffer-window)))
    (recenter (/ (1- (window-height (get-buffer-window))) 2))))

(define-minor-mode my/writing-typewriter-scroll-mode
  "Center the current line while typing."
  :lighter " Type"
  (if my/writing-typewriter-scroll-mode
      (add-hook 'post-command-hook #'my/writing--recenter nil t)
    (remove-hook 'post-command-hook #'my/writing--recenter t)))

(define-minor-mode my/writing-zen-mode
  "Distraction-free prose writing in the current buffer."
  :lighter " Zen"
  (if my/writing-zen-mode
      (progn
        (setq-local mode-line-format nil)
        (setq-local header-line-format '(:eval (my/writing-stats)))
        (setq-local display-line-numbers nil)
        (when (fboundp 'display-fill-column-indicator-mode)
          (display-fill-column-indicator-mode -1))
        (when (fboundp 'variable-pitch-mode)
          (variable-pitch-mode 1))
        (add-hook 'window-configuration-change-hook #'my/writing--margins nil t)
        (my/writing--margins))
    (kill-local-variable 'mode-line-format)
    (kill-local-variable 'header-line-format)
    (when (fboundp 'variable-pitch-mode)
      (variable-pitch-mode -1))
    (remove-hook 'window-configuration-change-hook #'my/writing--margins t)
    (when (window-live-p (get-buffer-window))
      (set-window-margins (get-buffer-window) nil nil))))

(defun my/writing-session-toggle ()
  "Start or stop the writing session timer."
  (interactive)
  (if my/writing-session-start
      (let ((elapsed (floor (float-time
                             (time-subtract (current-time)
                                            my/writing-session-start)))))
        (setq my/writing-session-start nil)
        (message "Writing session: %d:%02d" (/ elapsed 60) (% elapsed 60)))
    (setq my/writing-session-start (current-time))
    (message "Writing session started")))

(defun my/writing-adjust-width (delta)
  "Adjust the zen text width by DELTA columns."
  (interactive "p")
  (setq my/writing-width (max 50 (+ my/writing-width delta)))
  (my/writing--margins)
  (message "Writing width: %d" my/writing-width))

(defun my/org-export-md ()
  "Export the current Org buffer to Markdown."
  (interactive)
  (let ((file (buffer-file-name)))
    (unless file (user-error "Not visiting a file"))
    (require 'ox-md)
    (if (fboundp 'org-md-export-to-markdown)
        (progn
          (org-md-export-to-markdown)
          (message "Exported %s" (concat (file-name-sans-extension file) ".md")))
      (shell-command
       (format "pandoc -f org -t markdown -o %s %s"
               (shell-quote-argument (concat (file-name-sans-extension file) ".md"))
               (shell-quote-argument file))))))

(defun my/writing-narrow ()
  "Narrow the zen text column."
  (interactive)
  (my/writing-adjust-width -2))

(defun my/writing-widen ()
  "Widen the zen text column."
  (interactive)
  (my/writing-adjust-width 2))

(defun my/writing-open-workspace ()
  "Open the writing workspace index."
  (interactive)
  (find-file (expand-file-name "index.org" my/writing-directory)))

(defun my/writing--maybe-enable ()
  "Enable zen mode automatically for notes in the writing directory."
  (when (and buffer-file-name
             (string-prefix-p (expand-file-name my/writing-directory)
                              (expand-file-name buffer-file-name)))
    (my/writing-zen-mode 1)))

(add-hook 'org-mode-hook #'my/writing--maybe-enable)

(provide 'writing)
