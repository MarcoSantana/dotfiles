;; -*- lexical-binding: t; -*-

(use-package org
  :ensure nil
  :demand t
  :config
  (setq org-directory "/extra/Dropbox/Documents/org")
  (make-directory org-directory t)
  (setq org-default-notes-file (concat org-directory "/notes.org"))
  (setq org-agenda-files (list org-directory))
  (setq org-todo-keywords
        '((sequence "TODO(t)" "NEXT(n)" "IN-PROGRESS(i)" "WAITING(w@/!)"
                    "|" "DONE(d!)" "CANCELLED(c@)")))
  (setq org-ellipsis " ▾"
        org-hide-emphasis-markers t
        org-pretty-entities t
        org-log-done 'time
        org-log-into-drawer t
        org-src-fontify-natively t
        org-src-tab-acts-natively t)
  (setq org-capture-templates
        '(("t" "Task" entry (file+headline org-default-notes-file "Tasks")
           "* TODO %?\n  %i\n  %a")
          ("n" "Note" entry (file+headline org-default-notes-file "Notes")
           "* %?\n  %i\n  %U")
          ("j" "Journal" entry (file+datetree (concat org-directory "/journal.org"))
           "* %?\nEntered on %U\n")))
  (add-hook 'org-mode-hook #'org-indent-mode)
  (when (fboundp 'org-sticky-header-mode)
    (add-hook 'org-mode-hook #'org-sticky-header-mode)))

(use-package org-modern
  :ensure t
  :after org
  :hook (org-mode . org-modern-mode)
  :config
  (setq org-modern-star 'replace
        org-modern-replace-stars '("◉" "○" "◈" "◇" "✳")
        org-modern-list '((?+ . "•") (?- . "–") (?* . "•"))
        org-modern-table t
        org-modern-block-fringe 2))

(use-package mixed-pitch
  :ensure t
  :after org
  :hook (org-mode . mixed-pitch-mode)
  :config
  (set-face-attribute 'variable-pitch nil
                      :family "CaskaydiaCove Nerd Font Propo" :height 1.0)
  (setq mixed-pitch-set-height t))

(defun my/org-table-update ()
  "Recalculate all formulas and align the table at point."
  (interactive)
  (org-table-recalculate t)
  (org-table-align))

(provide 'org)
