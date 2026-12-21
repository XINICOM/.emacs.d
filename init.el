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



(require 'init-funcs)

(require 'init-keymap)


(require 'init-ui)


(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load-file custom-file))
