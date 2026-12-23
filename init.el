; -*- lexical-binding: t; -*-

(add-to-list 'load-path
             (expand-file-name (concat user-emacs-directory "lisp")))

(require 'init-backup)

(require 'init-const)


(require 'init-startup)
(require 'init-elpa) ; init the elpa package config, did not announce any package


;; maybe I don't need vim mode
(require 'init-evil)


(require 'ivy-tools)
(require 'init-packages)

;; Help buffer
(defun my/display-help-select (buffer alist)
  (when-let ((win (display-buffer-pop-up-window buffer alist)))
    (when win
      (select-window win))))

(add-to-list 'display-buffer-alist
             '("\\*Help\\*" . (my/display-help-select)))


;; dired use C-x M-o to hide hidden files and dirs
(with-eval-after-load 'dired
  (require 'dired-x))
(with-eval-after-load 'dired-x
  (setq dired-omit-files
	    (concat dired-omit-files "\\|^\\..+$")))

;; compilation mode
(setq compilation-scroll-output nil)
(setq compilation-auto-jump-to-first-error nil)

(require 'ansi-color)
(add-hook 'compilation-filter-hook 'ansi-color-compilation-filter)

(add-hook 'compilation-mode-hook
          (lambda ()
            (run-with-timer 0.05 nil
                            (lambda ()
                              (when-let ((win (get-buffer-window "*compilation*")))
                                (select-window win))))))

(with-eval-after-load 'compile
  (add-to-list 'compilation-error-regexp-alist
               'rg-file-line t)
  (add-to-list 'compilation-error-regexp-alist-alist
               '(rg-file-line "^\\([a-zA-Z0-9\\./_-]+\\)\n\\([0-9]+\\):" 1 2) t)
  (add-to-list 'compilation-error-regexp-alist
               'rg-line t)
  (add-to-list 'compilation-error-regexp-alist-alist
               '(rg-line "^\\([0-9]+\\):" nil 1) t))


;; shell
(setq explicit-bash-args '("--rcfile" "~/.bashrc-for-emacs-shell.sh" "-i"))


;; tree-sitter
(add-to-list 'treesit-extra-load-path "~/.local/share/tree-sitter/grammars/")
;; (setq treesit--install-language-grammar-full-clone t)
;; (setq treesit-language-source-alist
;;       '((elisp "https://github.com/Wilfred/tree-sitter-elisp" nil nil nil nil
;;                "d7f9ae238b4e0e085e95b7206578f84124864f15"))

(require 'init-funcs)

(require 'init-keymap)


(require 'init-ui)


(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load-file custom-file))
