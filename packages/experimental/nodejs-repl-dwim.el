;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;        NODEJS-REPL-DWIM        ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Experimental addon for nodejs-repl package
(with-eval-after-load 'nodejs-repl
  (require 'treesit)
  (require 'pulse)
  (require 'comint)

  (defface highlight-send-repl
	'((t :background "blue"))
	"Basic face for highlighting."
	:group 'basic-faces)

  (defconst nodejs-repl-eval--block-types
	'("if_statement" "for_statement" "for_in_statement" "while_statement"
	  "do_statement" "switch_statement" "try_statement"
	  "function_declaration" "generator_function_declaration"
	  "class_declaration" "method_definition" "arrow_function"
	  "function_expression")
	"Node types treated as blocks.")

  (defconst nodejs-repl-eval--wrapper-types
	'("variable_declarator" "lexical_declaration" "export_statement")
	"Wrappers included so `const f = () => {}' selects the whole declaration.")

  (defun nodejs-repl-eval--promote (node)
	"Climb from NODE through wrapper nodes."
	(let (parent)
	  (while (and (setq parent (treesit-node-parent node))
				  (member (treesit-node-type parent) nodejs-repl-eval--wrapper-types))
		(setq node parent))
	  node))

  (defun nodejs-repl-eval--find-block (pos pred)
	"Nearest block at POS whose promoted node satisfies PRED, or nil."
	(when-let* ((node (treesit-node-at pos))
				(block (treesit-parent-until
						node
						(lambda (n)
						  (and (member (treesit-node-type n) nodejs-repl-eval--block-types)
							   (funcall pred (nodejs-repl-eval--promote n))))
						t)))
	  (nodejs-repl-eval--promote block)))

  (defun nodejs-repl-eval--block-at-point ()
	"Block containing point, else block ending right before point, else nil."
	(let* ((pt (point))
		   (back (save-excursion (skip-chars-backward " \t\n") (point))))
	  (or (nodejs-repl-eval--find-block
		   pt (lambda (n) (< (treesit-node-start n) pt (treesit-node-end n))))
		  (and (> back (point-min))
			   (nodejs-repl-eval--find-block
				(1- back) (lambda (n) (= (treesit-node-end n) back)))))))

  (defun nodejs-repl-eval-selection-bounds ()
	"Return (BEG . END): active region, else block, else current line."
	(cond ((use-region-p)
		   (cons (region-beginning) (region-end)))
		  ((nodejs-repl-eval--block-at-point)
		   (let ((block (nodejs-repl-eval--block-at-point)))
			 (cons (treesit-node-start block) (treesit-node-end block))))
		  (t (cons (line-beginning-position) (line-end-position)))))

  (defun nodejs-repl-eval-selection-dwim ()
	"Send the region, block, or line at point to the Node.js REPL.
The sent text is briefly flashed."
	(interactive)
	(let* ((region-active-p (use-region-p))
		   (bounds (unless region-active-p (nodejs-repl-eval-selection-bounds)))
		   (beg (if region-active-p (region-beginning) (car bounds)))
		   (end (if region-active-p (region-end) (cdr bounds)))
		   (code (buffer-substring-no-properties beg end))
		   (proc (nodejs-repl--get-or-create-process)))

	  (let ((pulse-iterations 10))
		(pulse-momentary-highlight-region beg end 'highlight-send-repl))
	  ;; (pulse-momentary-highlight-region beg end 'pulse-highlight-start-face))

	  (comint-send-string proc (concat code "\n"))
	  (deactivate-mark)))

  ;; :bind (:map nodejs-repl-minor-mode-map
  ;;			  "C-x C-e" . nodejs-repl-eval-send-selection)

  (define-key nodejs-repl-minor-mode-map (kbd "C-x C-e") #'nodejs-repl-eval-selection-dwim))
