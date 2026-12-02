;; -*- lexical-binding: t; -*-

(setq package-enable-at-startup nil)

(setq gc-cons-threshold most-positive-fixnum)

(setq native-comp-async-report-warnings-errors nil)

(let ((compat-dir nil))
  (dolist (dir (file-expand-wildcards
                (expand-file-name "elpa/compat-[0-9]*" user-emacs-directory)))
    (when (and (file-exists-p (expand-file-name "compat.el" dir))
               (or (null compat-dir) (string< compat-dir dir)))
      (setq compat-dir dir)))
  (when compat-dir
    (add-to-list 'load-path compat-dir)))
