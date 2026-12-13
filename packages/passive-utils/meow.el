;; -*- lexical-binding: t; -*-

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;                MEOW                ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package meow
  :defer t
  :init
  (require 'meow)
  (meow-global-mode 1)
  :config
  ;; C-d now refers to a keymap and delete-char is on C-d d
  (setq meow--kbd-delete-char "C-d d") ; does not work well on init

  (setq meow-cheatsheet-layout meow-cheatsheet-layout-colemak-dh)

  ;; fix incorrect kill ring order
  (setq meow-use-clipboard t)

  ;; (setq meow-word-thing 'word) ;; word, symbol and sexp
  ;; (setq meow-symbol-thing 'symbol) ;; word, symbol and sexp
  ;; (setq meow-goto-line-function nil) ;; func
  ;; (setq meow-replace nil) ;; func

  ;;;;;;;;;;;;;;;;;;;;;;;
  ;; meow replace mode ;;
  ;;;;;;;;;;;;;;;;;;;;;;;

  (setq meow-vimreplace-keymap (make-keymap))
  (meow-define-state vimreplace
	"meow state quick insertion"
	:lighter " [R]"
	:keymap meow-vimreplace-keymap
	:face meow-vimreplace-cursor)

  (defface meow-vimreplace-cursor
	'((((class color) (background dark))
	   (:inherit cursor))
	  (((class color) (background light))
	   (:inherit cursor)))
	"Insert replace cursor."
	:group 'meow)

  ;; meow-define-state creates the variable
  (setq meow-cursor-type-vimreplace 'box)

  (meow-define-keys 'vimreplace
	'("<escape>" . meow-normal-mode)
	'("RET" . meow-normal-mode))

  ;;;;;;;;;;;;;;;;;;;;;;;;;
  ;; meow org speed keys ;;
  ;;;;;;;;;;;;;;;;;;;;;;;;;

  ;; (defface meow-org-motion-cursor
  ;;   '((((class color) (background dark))
  ;;      (:background "medium spring green"))
  ;;     ;; (((class color) (background light))
  ;;     ;; (:background "medium spring green"))
  ;;     )
  ;;   "Insert org motion cursor."
  ;;   :group 'meow)

  ;; (setq meow-org-motion-keymap (make-keymap))
  ;; (meow-define-state org-motion
  ;;   "Org-mode structural motion"
  ;;   :lighter "[O]"
  ;;   :face meow-org-motion-cursor
  ;;   :keymap meow-org-motion-keymap)

  ;; (meow-define-keys 'org-motion
  ;;   '("<escape>" . meow-normal-mode)
  ;;   '("i" . meow-insert-mode)
  ;;   '("g" . meow-normal-mode)
  ;;   '("u" .  meow-undo)
  ;;   ;; Moving between headlines
  ;;   '("k" .  org-previous-visible-heading)
  ;;   '("j" .  org-next-visible-heading)
  ;;   ;; Moving between headings at the same level
  ;;   '("p" .  org-backward-heading-same-level)
  ;;   '("n" .  org-forward-heading-same-level)
  ;;   ;; Moving subtrees themselves
  ;;   '("K" .  org-subtree-up)
  ;;   '("J" .  org-subtree-down)
  ;;   ;; Subtree de/promotion
  ;;   '("L" .  org-demote-subtree)
  ;;   '("H" .  org-promote-subtree)
  ;;   ;; Completion-style search of headings
  ;;   '("v" .  consult-org-heading)
  ;;   ;; Setting subtree metadata
  ;;   '("l" .  org-set-property)
  ;;   '("t" .  org-todo)
  ;;   '("d" .  org-deadline)
  ;;   '("s" .  org-schedule)
  ;;   '("e" .  org-set-effort)
  ;;   ;; Block navigation
  ;;   '("b" .  org-previous-block)
  ;;   '("f" .  org-next-block)
  ;;   ;; Narrowing/widening
  ;;   '("N" .  org-narrow-to-subtree)
  ;;   '("W" .  widen))

  ;;;;;;;;;;;;;;;;;
  ;; buffer mode ;;
  ;;;;;;;;;;;;;;;;;

  ;; magit text-mode only needs insert mode
  (setf (alist-get 'text-mode meow-mode-state-list) 'insert)
  (setf (alist-get 'Custom-mode meow-mode-state-list) 'insert)
  (setf (alist-get 'slime-description-mode meow-mode-state-list) 'insert)
  ;; (setf (alist-get 'org-mode meow-mode-state-list) 'org-motion)
  (setf (alist-get 'nxml-mode meow-mode-state-list) 'normal)
  (setf (alist-get 'org-mode meow-mode-state-list) 'normal)
  (setf (alist-get 'latex-mode meow-mode-state-list) 'normal)
  (setf (alist-get 'LaTeX-mode meow-mode-state-list) 'normal)
  (setf (alist-get 'markdown-mode meow-mode-state-list) 'normal)

  ;;;;;;;;;;;;;;
  ;; bindings ;;
  ;;;;;;;;;;;;;;

  (meow-motion-overwrite-define-key
   ;; Use e to move up, n to move down.
   ;; Since special modes usually use n to move down, we only overwrite e here.
   '("e" . meow-prev)
   '("<escape>" . ignore))

  (meow-leader-define-key
   '("?" . meow-cheatsheet)
   ;; To execute the originally e in MOTION state, use SPC e.
   ;; '("e" . "H-e") ;; => shadows iedit-replace
   '("1" . meow-digit-argument)
   '("2" . meow-digit-argument)
   '("3" . meow-digit-argument)
   '("4" . meow-digit-argument)
   '("5" . meow-digit-argument)
   '("6" . meow-digit-argument)
   '("7" . meow-digit-argument)
   '("8" . meow-digit-argument)
   '("9" . meow-digit-argument)
   '("0" . meow-digit-argument))

  (meow-normal-define-key
   ;; '("0" . meow-expand-0)
   ;; '("1" . meow-expand-1)
   ;; '("2" . meow-expand-2)
   ;; '("3" . meow-expand-3)
   ;; '("4" . meow-expand-4)
   ;; '("5" . meow-expand-5)
   ;; '("6" . meow-expand-6)
   ;; '("7" . meow-expand-7)
   ;; '("8" . meow-expand-8)
   ;; '("9" . meow-expand-9)
   ;; '("0" . meow-expand-0)

   ;; '("-" . negative-argument)
   ;; '("'" . repeat)

   '("&" . meow-expand-1)
   '("é" . meow-expand-2)
   '("\"" . meow-expand-3)
   '("'" . meow-expand-4)
   '("(" . meow-expand-5)
   '("-" . meow-expand-6)
   '("è" . meow-expand-7)
   '("_" . meow-expand-8)
   '("ç" . meow-expand-9)
   '("à" . meow-expand-0)

   '("4" . repeat)
   '("6" . negative-argument)

   '(";" . meow-reverse)
   '("," . meow-inner-of-thing)
   '("." . meow-bounds-of-thing)
   '("[" . meow-beginning-of-thing)
   '("]" . meow-end-of-thing)
   '("/" . meow-visit)

   '("$" . meow-select-until-eol)
   '("^" . meow-select-until-bol)

   '("a" . meow-append)
   '("A" . meow-block)
   ;; '("A" . meow-open-below)
   ;; '("A" . meow-append-at-end)
   '("b" . meow-back-word)
   '("B" . meow-back-symbol)
   '("c" . meow-change)
   '("d" . remapped-meow-delete-dwim) ;; meow--kbd-delete-char is now set to C-d d
   '("e" . meow-prev)
   '("E" . meow-prev-expand)
   ;; '("f" . meow-find)
   '("f" . meow-find-repeatidly)
   '("F" . nt-negative-find-repeatidly)
   '("g" . meow-cancel-selection)
   '("G" . meow-grab)
   ;; '("h" . meow-left)
   ;; '("H" . meow-left-expand)
   '("h" . meow-mark-word)
   '("H" . meow-mark-symbol)
   '("i" . meow-right)
   '("I" . meow-right-expand)
   '("j" . meow-join)
   '("k" . meow-kill)
   '("l" . meow-line)
   '("L" . meow-goto-line)
   ;; '("m" . meow-mark-word)
   ;; '("M" . meow-mark-symbol)
   '("m" . meow-left)
   '("M" . meow-left-expand)
   '("n" . meow-next)
   '("N" . meow-next-expand)
   ;; vim style open above/below
   '("o" . meow-open-below)
   '("O" . meow-open-above)
   ;; '("o" . meow-block)
   ;; '("O" . meow-to-block)
   ;; '("p" . meow-yank)
   '("p" . meow-yank-delete-selection)
   '("P" . yank-after)
   ;; '("q" . meow-quit)
   '("q" . kill-buffer-and-window)
   '("r" . meow-vimreplace)
   '("R" . meow-replace)
   ;; '("R" . meow-org-motion-mode) ;; custom mode
   '("s" . meow-insert)
   '("S" . meow-to-block)
   ;; '("S" . meow-open-above)
   ;; '("S" . meow-insert-at-begin)
   '("t" . meow-till-repeatidly)
   '("T" . nt-negative-till-repeatidly)
   '("u" . meow-undo-dwim)
   '("U" . meow-pop-selection)
   '("v" . meow-search)
   '("w" . meow-next-word)
   '("W" . meow-next-symbol)
   '("x" . remapped-meow-delete-dwim)
   '("X" . meow-backward-delete)
   '("y" . meow-save)
   '("Y" . meow-comment-and-duplicate)
   ;; '("z" . meow-pop-selection)
   '("z" . vim-transient)

   '("<escape>" . ignore))

  ;; SPACE will be bound to C-x rather than C-c in normal mode
  ;; (setq meow-keypad-leader-dispatch "C-x") ;; Dispatch to the keymap at C-x
  ;; (setq meow-keypad-leader-dispatch ctl-x-map) ;; Dispatch to the ctl-x-map
  ;; :config
  ;; (setq meow-cheatsheet-physical-layout meow-cheatsheet-physical-layout-iso)

  ;;;;;;;;;;;;;;;;
  ;; appearance ;;
  ;;;;;;;;;;;;;;;;

  (setq meow-cursor-type-insert 'box) ;; box, hollow, bar
  (custom-set-faces
   '(meow-insert-cursor ((t (:background "light sea green"))))
   '(meow-vimreplace-cursor ((t (:background "#ffff00"))))
   '(meow-normal-cursor ((t (:background "#fefff8")))))
  ;; :custom-face
  ;; does not work because of inherit
  ;; (meow-insert-cursor ((t (:background "light sea green"))))
  ;; (meow-normal-cursor ((t (:background "#fefff8"))))
  :bind (:map meow-insert-state-keymap ("<DEL>" . meow-backward-char)))

(use-package key-chord
  :defer t
  :config
  ;;Exit insert mode by pressing j and then j quickly
  (setq key-chord-two-keys-delay 0.5)

  (key-chord-define meow-insert-state-keymap "nn" 'meow-normal-mode)
  :hook meow-mode)

;;;;;;;;;;;;
;; Repeat ;;
;;;;;;;;;;;;

;; MEOW BLOCK repeat
(defvar meow-block-repeat-map
  (let ((map (make-sparse-keymap)))
	(define-key map (kbd "s") #'meow-to-block)
	(define-key map (kbd "a") #'meow-block)
	map))

(map-keymap
 (lambda (_key cmd)
   (when (symbolp cmd)
	 (put cmd 'repeat-map 'meow-block-repeat-map)))
 meow-block-repeat-map)

;;;;;;;;;;;;;;;
;; Functions ;;
;;;;;;;;;;;;;;;

(defun meow-undo-dwim ()
  (interactive)
  (if (region-active-p)
	  (meow-undo-in-selection)
	(meow-undo)))

(defun meow-vimreplace ()
  (interactive)
  (when (region-active-p)
	(kill-region (region-beginning) (region-end)))
  (meow-vimreplace-mode))

(defun meow-backward-char ()
  "Backward should go for the kill if a selection is active."
  (interactive)

  (if (use-region-p)
	  (delete-active-region)
	(backward-delete-char-untabify 1)))

(defun meow-yank-delete-selection ()
  "Yank and delete selection if it exists."
  (interactive)
  (when (use-region-p)
	(delete-region (region-end) (region-beginning)))
  (meow-yank))

(defun yank-after ()
  "Reinsert the last stretch of killed text after point."
  (interactive)
  (save-excursion
	(yank)))

;; (defun yank-after-in-context ()
;;   "Reinsert the last stretch of killed text after point in context."
;;   (interactive)
;;   (save-excursion
;;	(yank-in-context))
;;   (forward-whitespace))

(defun meow-comment-and-duplicate ()
  "Save > Comment > Yank"
  (interactive)
  (when (not (region-active-p))
	;; (thing-at-point 'line t)
	(meow-line 1))

  (let ((beg (region-beginning))
		(end (region-end)))

	(newline)
	(copy-region-as-kill beg end)
	(comment-region beg end)
	(yank)

	(if (eq (count-lines (point-min) (point-max))
			(line-number-at-pos))
		(newline)
	  (previous-line))

	(next-line)
	(end-of-line)))

;; SELECT UNTIL ;;

(defun meow-select-until-eol (arg)
  (interactive "P")
  (set-mark-command arg)
  (end-of-visual-line))

(defun meow-select-until-bol (arg)
  (interactive "P")
  (set-mark-command arg)
  (crux-move-beginning-of-line arg))

;; FIND/TILL

(defun meow-find-repeatidly ()
  "Like meow-find but keeps reaching for the next sensible match on further invocation."
  (interactive)
  (if (region-active-p)
	  (let ((point (point)))
		(cond ((eq (region-end) point) (meow--find-continue-forward))
			  ((eq (region-beginning) point) (meow--find-continue-backward))
			  (call-interactively 'meow-find)))
	(call-interactively 'meow-find)))

(defun meow-till-repeatidly ()
  "Like meow-till but keeps reaching for the next sensible match on further invocation."
  (interactive)
  (if (region-active-p)
	  (let ((point (point)))
		(cond ((eq (region-end) point) (meow--till-continue-forward))
			  ((eq (region-beginning) point) (meow--till-continue-backward))
			  (call-interactively 'meow-till)))
	(call-interactively 'meow-till)))

(defmacro nt--call-negative (form)
  "Imitate vim's FORM (F/T) backward search."
  `(let ((current-prefix-arg -1))
	 (call-interactively ,form)))

(defun nt-negative-find-repeatidly ()
  "Imitate vim's F backward search."
  (interactive)
  (nt--call-negative 'meow-find-repeatidly))

(defun nt-negative-till-repeatidly ()
  "Imitate vim's T backward search."
  (interactive)
  (nt--call-negative 'meow-till-repeatidly))

(defun remapped-meow-delete-dwim ()
  "Call delete-char from its new position (more reliable than meow--kbd-delete-char)."
  (interactive)
  (if (region-active-p)
	  (kill-region (region-beginning) (region-end))
	(meow--execute-kbd-macro 'delete-char)))
