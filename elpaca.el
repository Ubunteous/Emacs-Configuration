;; -*- lexical-binding: t; -*-
;;; straight-package --- Summary
;;; Code:
;;; Commentary:

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;           LOAD USER FILES          ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Load source (.el) or the compiled (.elc or .eln) file whichever is newest
(setq load-prefer-newer t)

;; (defun load-user-file (file)
;;   "Add FILE to configuration (located in directory: packages)."
;;   ;; (interactive "f")
;;   "Load a file from the packages ~/.emacs/directory"
;;   (load-file (expand-file-name (concat "~/.emacs.d/packages/" file ".el"))))

;; ;; use like this => (load-user-files "passive-utils" '("evil" "rainbow"))
;; (defun load-user-files (dir list)
;;   "Load a LIST of files located in the corresponding DIR."
;;   (dolist (file list)
;;     (load-user-file (concat dir "/" file))))

(defun load-user-files (dir list)
  "Load a LIST of files located in the corresponding DIR."
  (dolist (file list)
	(load-file
	 (expand-file-name
	  ;; make this usable in any dir (not just ~/.emacs.d/ with:
	  ;; (file-name-directory buffer-file-name)
	  (concat "~/.emacs.d/packages/" dir "/" file ".el")))))

(defun load-user-files-per-system (dir windows linux both)
  "Load config files depending on the operating system."
  ;; (fset #'partial-load-user-files `(lambda (_list) (load-user-files ,dir _list)))

  ;; (if windows-system-p
  ;;     (mapcar 'partial-load-user-files `(,windows ,both))
  ;;   (mapcar 'partial-load-user-files `(,linux ,both)))

  (if windows-system-p
	  (load-user-files dir windows)
	(load-user-files dir linux))

  (load-user-files dir both))

;; (setq omit-heavy nil)
;; ;; not that great. it barely saves me .1 or .2 seconds
;; (defun do-omit-heavy (omit-heavy function)
;;   "Do not execute a functiuon if OMIT-HEAVY is true.
;; Useful to reload quickly a configuration when testing new changes"
;;   (if omit-heavy
;;       ()
;;     'function))

;; (defun load-user-files-per-os (dir &rest args)
;;   (let (os
;;		(windows-p (eq system-type 'windows-nt))
;;		;; use copy-tree as '() are mutable literals which keep there value between function calls
;;		;; (list ...) could also be used but is less clean because of the sublists
;;		(groups (copy-tree '((:windows) (:linux) (:any)))))

;;	(dolist (x args)
;;	  (if (keywordp x)
;;		  (setq os x)
;;		(push x (cdr (assoc os groups)))))

;;	(let ((file-group (mapcar (lambda (x) (nreverse (cdr x))) groups)))
;;	  (load-user-files dir (append
;;							(if windows-p (nth 0 file-group) (nth 1 file-group))
;;							(nth 2 file-group))))))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;               PACKAGES             ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;
;;   built-in   ;;
;;;;;;;;;;;;;;;;;;

(load-user-files-per-system "built-in"
							'()

							'("treesit"
							  ;; "smtpmail"
							  ;; "hexl"
							  "eglot")

							'("auto-insert"
							  "abbrev"
							  ;; "message"
							  "outline"
							  "completion"
							  "dired" ;; => add git compatibility
							  "fly"
							  "ibuffer"
							  ;; "icomplete" ;; competes with vertico
							  "preferences"
							  "recentf"
							  "hide-show" ;; check ts-fold
							  "repeat"
							  "which-key"
							  ;; "eglot-booster"
							  "isearch"
							  "windows"
							  "eshell"
							  "help"
							  ;; "newsticker" ;; alt: elfeed
							  "pulse"))

;;;;;;;;;;;;;;;
;;   perso   ;;
;;;;;;;;;;;;;;;

(load-user-files "perso" '("align"
						   "auto-close-compilation"
						   "case"
						   "fix-encoding"
						   "highlight-changes"
						   "keep-duplicate-lines"
						   "netmate"
						   "org-ctrl-c-plus"
						   "org-properties-to-csv"
						   "org-tables-to-json"
						   "replace-in-buffer"
						   "smart-insert"
						   ;; "ws"
						   ;; "unadvise"
						   "calendar" ;; year-calendar function
						   ))

;; (load-user-file "perso/break-time")
;; (load-user-file "perso/cursor-color") ;; cool but I still do not know why I made it
;; (breaktime-start (* 22 60)) ;; 22 minutes

;;;;;;;;;;;;;;;;;;;;;;
;;   experimental   ;;
;;;;;;;;;;;;;;;;;;;;;;

(load-user-files "experimental"
				 '("nodejs-repl-dwim"))

;;;;;;;;;;;;;;;;;;;;
;;   appearance   ;;
;;;;;;;;;;;;;;;;;;;;

(load-user-files "appearance"
				 '("monokaolin"
				   "all-the-icons"
				   "dashboard"
				   "centaur-tabs"
				   "fira"
				   ;; "nova"
				   "moody"
				   "spacious-padding"
				   "kind-icon"))

;; (load-user-file "appearance/nerd-icons")

;;;;;;;;;;;;;;;;;;
;;   workflow   ;;
;;;;;;;;;;;;;;;;;;

(load-user-files-per-system "workflow"
							'()
							'(
							  ;; "notmuch"
							  ;; "hyperbole"
							  "vterm" ;; must be installed via NixOS configuration
							  ;; "ghostel" ;; must be installed via NixOS configuration
							  "dape")
							'("ace-window" ;; add rotate/transpose frame
							  ;; "forge" ;; bring back later
							  "magit"
							  ;; "activities"
							  ;; "perspective"
							  ;; font is transparent. e.g.: ls /path/to/file is hard to see
							  ;; "eat" ;; slower than vterm but written in elisp
							  )) ;; requires notmuch package from outside emacs

;; lsp / debug alternatives:
;; (load-user-file "workflow/lsp-mode")
;; (load-user-file "workflow/realgud")
;; (load-user-file "workflow/mu4e") ;; requires mu package from outside emacs and must be installed from Nix rather than straight
;; (load-user-file "workflow/elfeed") ;; alt: newsticker built-in
;; (load-user-file "workflow/hydra")
;; (load-user-file "workflow/mu4e-alert") ;; slightly slow startup. maybe use a hook

;;;;;;;;;;;;;
;;   org   ;;
;;;;;;;;;;;;;

(elpaca-wait)

(load-user-files-per-system "org"
							'(;; "htmlize"
							  )

							'("jupyter" ;; convert org -> ipynb with ox-ipynb
							  ;; "org-fragtog"
							  ;; "org-fancy-priorities"
							  ;; zettelkasten
							  ;; "delve" ;; bring back later

							  "org-roam"
							  "org-roam-ui"
							  "deft"
							  "notdeft")

							'("org"
							  "org-agenda"
							  "org-modern"
							  ;; "ord-modern-indent"
							  "org-appear"

							  ;; "ob/ob-rust"
							  "ob/ob-lilypond"
							  ;; "ob/ob-janet"
							  ;; "ob/ob-restclient"
							  "ob/ob-csharp" ; native c# support in emacs 31
							  ;; "ob/ob-go"
							  "ob/ob-typescript"
							  "ob/ob-powershell"
							  ;; "ob/ob-html"
							  "ob/ob-sql"
							  ;; "ob/ob-sql-mode"
							  ;; "ob/ob-async"
							  "ob/ob-nix"
							  "ob/ob-elixir"
							  ;; "ob/ob-custom"
							  ))

;; Ready
;; (load-user-file "org/org-cliplink")
;; (load-user-file "org/org-contrib")
;; (load-user-file "org/org-download")

;; (load-user-file "org/org-ql") ;; check git documentation
;; (load-user-file "org/org-transclusion")

;;;;;;;;;;;;;;;;;;;
;;   composite   ;;
;;;;;;;;;;;;;;;;;;;

(load-user-files-per-system "composite"
							'("flyspell-correct")

							'("jinx")

							'("cape" ;; surprisingly useful!
							  "corfu"

							  "embark" ;; use it with consult
							  "marginalia"
							  "orderless"
							  "consult"
							  "prescient" ;; alternative to orderless
							  "vertico"
							  "tempel"

							  "minimal-swiper"))

;;;;;;;;;;;;;
;;   AI    ;;
;;;;;;;;;;;;;

;; most promising package (2026):
;; Aideremacs, Claude-code, Ellama, Minuet
(load-user-files-per-system "ai"
							'()

							'(
							  ;; "chatgpt-shell"
							  ;; "agent-shell"

							  ;; "claude-code"
							  ;; "claude-ide"
							  ;; "ellama"
							  ;; "aidermacs"
							  ;; "minuet"
							  )

							'("gptel"))

;;;;;;;;;;;;;;;;;;;
;;   utilities   ;;
;;;;;;;;;;;;;;;;;;;

(load-user-files-per-system "utilities"
							'()

							'("expreg"
							  "gnuplot"
							  ;; "expand-region" ;; superseded by expreg
							  ;; "devdocs" ;; missing mathjax lib
							  "minions"
							  "ovpn"
							  "multiple-cursors"
							  ;; "powerthesaurus"
							  ;; "outli"
							  "symbol-overlay-mc" ;; includes symbol-overlay
							  "docker"
							  "combobulate"
							  ;; "suggest"
							  ;; "restclient"
							  ;; "casual"
							  "wgrep")

							'("crux"
							  "avy"
							  ;; "popper" ;; missing popup width configuration
							  ;; "consult-dir" ;; cool but similar to consult-buffer
							  ;; "outline-indent" ;; compare to outline
							  "evil-nerd-commenter"
							  "helpful"

							  ;; Note: occur-mode e can already edit occur-mode buffer
							  "iedit" ;; => multi-occur edit

							  "move-text"
							  "visual-regexp"
							  "vundo"

							  ;; choose one paredit superset to replace electric (pair) mode
							  ;; "smartparens" ;; currently missing electric-pairs smart predicate
							  ;; "lispy" ;; vi-like bindings conflicting with meow without lispy-cat

							  ;; "xkcd"
							  ;; "disproject"
							  ))

;; (load-user-file "utilities/dumb-jump") ;; very cool but xref is broken in python
;; (load-user-file "utilities/esup") ;; performances

;; (load-user-file "utilities/quickrun")

;;;;;;;;;;;;;;;;;;;;;;;
;;   passive-utils   ;;
;;;;;;;;;;;;;;;;;;;;;;;

(load-user-files-per-system "passive-utils"
							'()

							'("apheleia"
							  ;; "direnv"
							  "hl-todo"
							  "flyover")

							'("meow"
							  "diff-hl"
							  ;; "which-key" ;; now built-in
							  "rainbow-delimiters"
							  ;; "adaptive-wrap"
							  ;; "ultra-scroll"
							  "aggressive-indent" ;; check dont-indent-if/stop-here-hook
							  "auto-capitalize" ;; => LaTeX/org mode only
							  ;; "browse-kill-ring"
							  ;; "compile-angel"
							  ;; "dimmer" ;; DONE
							  "undo-hl" ;; => not in melpa yet. maybe use hook+pulse to replace it
							  "no-littering"
							  "writeroom"
							  ))

;; (load-user-file "passive-utils/evil")
;; (load-user-file "passive-utils/rainbow") ;; colorize color names (like css mode). alt: colorful-mode

;;;;;;;;;;;;;;;;;;;;;
;;   programming   ;;
;;;;;;;;;;;;;;;;;;;;;

(load-user-files-per-system "programming"
							'("c#"
							  "ahk"
							  "powershell")

							'("godot"
							  "python/python"
							  "python/anaconda"
							  ;; "python/elpy"
							  "python/highlight-indent-guides"

							  "go"
							  "elixir"

							  "sh"
							  "rust"

							  ;; "guile"
							  "janet"
							  "clojure"

							  "javascript"
							  "../experimental/nodejs-repl-dwim"

							  ;; "kotlin"
							  "typescript"
							  "caddyfile"
							  "yaml"
							  "markdown"
							  "scss"
							  "css"
							  "sql/sql"

							  ;; "sql/pgmacs"
							  ;; "sql/ejc"

							  "c"
							  "nix"
							  "lua"
							  "just"
							  ;; "yuck"
							  ;; "typst"
							  "haskell"
							  ;; "lilypond"
							  "latex")

							'("elisp"

							  "common-lisp/common-lisp"
							  ;; "common-lisp/log4slime" ; currently broken

							  "web-utils"
							  "csv"
							  "xml"))

;; (load-user-file "programming/fountain") ;; use with wrap
;; (load-user-file "programming/lisp") ;; for yuck
;; (load-user-file "programming/json")
;; (load-user-file "built-in/java")
;; (load-user-file "programming/meghanada")

;; replaced by eglot
;; also maybe get poetry at some point
;; (load-user-file "programming/python/black")
;; (load-user-file "programming/python/isort")
;; (load-user-file "programming/python/pytest") ;; does not work right now

;;;;;;;;;;;;;;;;;;;;;
;;   elpaca-init   ;;
;;;;;;;;;;;;;;;;;;;;;

;; You can add the following to the end of your init file
;; if you must rely on after-init-hook or emacs-startup-hook
;; could be bad but makes startup very fast and solves recentf problem
;; (setq elpaca-after-init-time (current-time)) ;; prevents `elpaca-after-init-hook` from running later.
;; (elpaca-wait)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;               LATER                ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; most of these packages are ready to use but will need some practice
;; before full integration. I will add one at a time to my configuration

;; (load-user-file "emacs-refactor")
;; (load-user-file "poetry")
;; (load-user-file "purpose")
;; (load-user-file "prism")
;; (load-user-file "polymode")
;; (load-user-file "imenu-list")
;; (load-user-file "dirvish")
;; (load-user-file "bookmark+")
;; (load-user-file "anzu")
;; (load-user-file "unfill")
;; (load-user-file "zzz-to-char")
;; (load-user-file "easy-kill")
;; (load-user-file "deadgrep")

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;             DISCARDED              ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; perso
;; (load-user-file "perso/header") ;; moved to auto-insert
;; (load-user-file "perso/cursor")
;; (load-user-file "perso/countdown-timer") ;; where did it go?
;; (load-user-file "perso/modeline-timer") ;; where did it go?
;; (load-user-file "perso/work-timer")

;; workflow
;; (load-user-file "workflow/company")
;; (load-user-file "workflow/god-mode") ;; pretty good. might give it another chance later or use an hydra...
;; (load-user-file "workflow/projectile") ;; project.el does the job 90% of the time
;; (load-user-file "workflow/bufler") ;; cool but may slow down emacs startup like super-agenda
;; (load-user-file "workflow/lsp-bridge") ;; broken: (missing acm-frame). alt: lspce

;; org
;; (load-user-file "org/org-brain")
;; (load-user-file "org/org-bullets")
;; (load-user-file "org/org-make-toc")
;; (load-user-file "org/org-pomodoro")
;; (load-user-file "org/org-ref") ;; citar is a better alternative
;; (load-user-file "org/org-sidebar")
;; (load-user-file "org/org-super-agenda") ;; very slow startup
;; (load-user-file "org/org-superstar")
;; (load-user-file "org/svg-tag")
;; (load-user-file "org/toc-org")

;; appearance
;; (load-user-file "appearance/solarized")
;; (load-user-file "appearance/poet")
;; (load-user-file "appearance/cascadia")
;; (load-user-file "appearance/fira-code-mode") ;; works a bit too well. remove from latex/org
;; (load-user-file "appearance/doom-modeline")
;; (load-user-file "appearance/powerline")
;; (load-user-file "appearance/minimap")
;; (load-user-file "appearance/solaire") ;; few themes support it

;; composite
;; (load-user-file "composite/ivy") ;; => needs prescient, counsel
;; (load-user-file "composite/counsel")
;; (load-user-file "composite/swiper"))
;; (load-user-file "composite/amx")

;; utilities
;; (load-user-file "discarded/utilities/yasnippet") ;; replaced by tempel
;; (load-user-file "fix-word")

;; passive-utils
;; "languagetool" ;; service broken on nixos
;; (load-user-file "passive-utils/reformatter")
;; (load-user-file "passive-utils/format-all") ;; great but not easily extendable
;; (load-user-file "utilities/olivetti")
;; (load-user-file "passive-utils/magit-todos") ;; cool but slow startup DONE
;; (load-user-file "utilities/recursion-indicator") ;; interesting but not as useful as minibuffer-depth-indicate-mode
;; (load-user-file "utilities/auto-compile")
;; (load-user-file "utilities/clippy") ;; what a nightmare
;; (load-user-file "passive-utils/indent-bars")
;; "beacon" ;; replaced by pulse
;; "git-gutter" ;; like diff-hl but unmaintained and more invasive

;; (load-user-files "discarded/passive-utils" '("happy-margins"))

;; programming
;; (load-user-file "programming/kbd")
;; (load-user-file "programming/python/ein")
;; (load-user-file "programming/python/highlight-indentation")

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;               DEBUG                ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; debugging: find missing files
;; (defun load-user-file (file)
;;   "Add FILE to configuration (located in directory: packages)."
;;   (interactive "f")
;;   "Load a file in current user's configuration directory"
;;   ;; if the configuration is not in ~/.emacs.d, use (s-replace OLD NEW S)

;; (setq file-dir (expand-file-name (concat file ".el") "~/.emacs.d/packages/"))
;; (setq file-subdir (expand-file-name (concat file ".el") "~/.emacs.d/packages/later/"))

;; (if (not (file-exists-p file-dir))
;;     (message (concat "Package not found in main dir: " file-dir))))
;; (if (not (file-exists-p file-subdir))
;;   (message (concat "Package not found in sub dir: " file-subdir)))))

;;; straight-package.el ends here
