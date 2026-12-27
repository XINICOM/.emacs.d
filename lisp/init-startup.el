;; -*- lexical-binding: t; -*-

(setq ring-bell-function 'ignore)
(xterm-mouse-mode 1)

;; encoding
(prefer-coding-system 'utf-8)
(set-default-coding-systems 'utf-8)
(set-terminal-coding-system 'utf-8)
(set-keyboard-coding-system 'utf-8)
(setq default-buffer-file-coding-system 'utf-8)

;; gc
(setq gc-cons-threshold most-positive-fixnum)

;; no startup page
(setq inhibit-startup-screen t)

;; scratch buffer
(setq initial-scratch-message ";; This is *SCRATCH* buffer\n;; Remember to save after edited.\n\n")

;; customize
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(column-number-mode 1)
(electric-pair-mode 1)

;; default for typing
(setq-default tab-width 4
              indent-tabs-mode nil)

;; remember recent file
(recentf-mode 1)

(provide 'init-startup)
