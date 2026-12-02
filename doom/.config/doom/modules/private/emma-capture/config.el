;;; private/emma-capture/config.el -*- lexical-binding: t; -*-

(map! :leader
      (:prefix ("m" . "emma")
       :desc "Set TSV block"       "s" #'emma-set-tsv-block
       :desc "Mark question"       "q" #'emma-mark-question
       :desc "Mark study block"    "b" #'emma-mark-study-block
       :desc "Locate position"     "l" #'emma-locate-position
       :desc "Report"              "r" #'emma-report))

(map! :leader
      (:prefix ("T" . "tools")
       :desc "Clean extra lines"      "d" #'emma-clean-extra-lines
       :desc "Normalize characters"   "n" #'emma-normalize-chars
       :desc "Remove trailing spaces" "s" #'emma-remove-trailing-spaces
       :desc "Emma mode"              "e" #'emma-mode
       :desc "Report"                 "r" #'emma-report))

(which-key-add-key-based-replacements
  "SPC ," "emma tools"
  "SPC , t" "set TSV block"
  "SPC , q" "mark question"
  "SPC , b" "mark study block"
  "SPC , l" "locate position"
  "SPC , d" "clean extra lines"
  "SPC , n" "normalize chars"
  "SPC , s" "remove trailing spaces"
  "SPC , r" "reporte emma")
