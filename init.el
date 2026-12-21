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

;; dired use C-x M-o to hide hidden files and dirs
(with-eval-after-load 'dired
  (require 'dired-x))
(with-eval-after-load 'dired-x
  (setq dired-omit-files
	    (concat dired-omit-files "\\|^\\..+$")))

;; compilation mode
(setq compilation-scroll-output nil)
(require 'ansi-color)
(add-hook 'compilation-filter-hook 'ansi-color-compilation-filter)

(with-eval-after-load 'compile
  ;; (push 'rg-line compilation-error-regexp-alist)
  ;; (push '(rg-line "^\\([0-9]+\\):" nil 1) compilation-error-regexp-alist-alist)
  ;; (push 'rg-file-line compilation-error-regexp-alist)
  ;; (push '(rg-file-line "^\\([a-zA-Z0-9\\./_-]+\\)\n\\([0-9]+\\):" 1 2) compilation-error-regexp-alist-alist)
  (add-to-list 'compilation-error-regexp-alist
               'rg-file-line t)
  (add-to-list 'compilation-error-regexp-alist-alist
               '(rg-file-line "^\\([a-zA-Z0-9\\./_-]+\\)\n\\([0-9]+\\):" 1 2) t)
  (add-to-list 'compilation-error-regexp-alist
               'rg-line t)
  (add-to-list 'compilation-error-regexp-alist-alist
               '(rg-line "^\\([0-9]+\\):" nil 1) t))



(require 'init-funcs)

(require 'init-keymap)


(require 'init-ui)


(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load-file custom-file))
