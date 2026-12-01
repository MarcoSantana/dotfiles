;; -*- lexical-binding: t; -*-

(require 'subr-x)
(require 'cl-lib)

(defun emma--current-line ()
  (buffer-substring-no-properties
   (line-beginning-position)
   (line-end-position)))

(defun emma--replace-current-line (new)
  (delete-region (line-beginning-position)
                 (line-end-position))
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


(provide 'emma)
;; emma.el ends here
