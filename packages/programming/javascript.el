;; -*- lexical-binding: t; -*-

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;             JAVASCRIPT             ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; currently using skewer for live preview and tools => vite replaced it
;; see later indium for an alternative

(use-package js2-mode
  :defer t
  :bind
  (:map js2-minor-mode-map
		("C-c C-c" . node-run)
		("M-;" . js2-jump-to-definition)
		("RET" . smart-insert-semicolon))

  ;; :mode ("\\.js\\'" . js2-mode) ;; major mode
  ;; :mode (("\\.js\\'" . js2-mode)
  ;;	 ("\\.jsx?\\'" . js2-jsx-mode))
  ;; as minor mode with js-mode for react
  ;; :interpreter (("node" . js2-mode)
  ;;		("node" . js2-jsx-mode))
  :config
  (setq org-babel-js-cmd "node")

  (defun node-run ()
	"Run Node on DIRECTORY (defaults to project root)."
	(interactive)
	(let* ((project-p (project-current nil))
		   (default-file (if project-p
							 (concat (project-root project-p) "src/index.js")
						   (buffer-file-name)))
		   (default-directory (if project-p
								  (project-root project-p)
								(file-name-directory default-file))))

	  (save-buffer)
	  (compilation-start (concat "node " (shell-quote-argument (expand-file-name default-file t))))))

  (add-to-list 'compilation-error-regexp-alist 'node)

  ;; 1-file, 2-line, 3-column (groups delimited by \\(...\\))
  (add-to-list 'compilation-error-regexp-alist-alist
			   '(node "\\(/[[:alpha:]/\s]+.js\\):\\([[:digit:]]+\\)" 1 2))
  :hook (((js-mode js-ts-mode typescript-ts-mode) . js2-minor-mode)))

(use-package nodejs-repl
  :defer t
  :config
  (defun nodejs-repl--get-or-create-process ()
	(let ((original-buffer (current-buffer))
		  (proc (get-process nodejs-repl-process-name)))
	  (unless (processp proc)
		(save-selected-window
		  (save-excursion
			(nodejs-repl)))
		(setq proc (get-process nodejs-repl-process-name)))
	  proc))

  (defun nodejs-repl-send-region (start end)
	"Send the current region from START to END to the `nodejs-repl-process'."
	(interactive "r")
	(let ((proc-p (get-process nodejs-repl-process-name))
		  (proc (nodejs-repl--get-or-create-process)))
	  ;; alternative: write command to temp file/buffer and input at once
	  (comint-send-string proc ".editor\n")
	  (comint-send-region proc start end)
	  (comint-send-string proc "\n\x04")

	  ;; on first repl opening .editor does not confirm the prompt
	  (unless proc-p
		(sleep-for .2)
		(comint-send-string (nodejs-repl--get-or-create-process) "\n\x04")
		(accept-process-output (nodejs-repl--get-or-create-process) 0.2)
		(with-current-buffer (process-buffer (nodejs-repl--get-or-create-process))
		  (comint-send-input)))
	  ))
  :hook (js-ts-mode . nodejs-repl-minor-mode))

;; ;; cannot be lazy loaded easily
;; (use-package js-comint
;;   :defer t
;;   ;; :config
;;   ;; (setq js-comint-program-command "node")
;;   ;; (setq js-comint-program-arguments '("--interactive"))
;;   )

;; (use-package flymake-jsts
;;   :defer t
;;   :ensure (flymake-jsts :type git :host github :repo "orzechowskid/flymake-jsts")
;;   :hook eglot-managed-mode-hook . (flymake-jsts-eslint-enable))
