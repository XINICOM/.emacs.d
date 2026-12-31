;; -*- lexical-binding: t; -*-

;;; Package Debug
(use-package restart-emacs)

;; (setq use-package-compute-statistics t)

;; (use-package benchmark-init
;;   :init (benchmark-init/activate)
;;   :hook (after-init . benchmark-init/deactivate))


;;; Interaction
(use-package ace-window
  :bind (("C-x o" . ace-window)
         ("M-o"   . ace-window)))

(use-package crux
  :bind (("C-k"   . crux-smart-kill-line)
         ("C-a"   . crux-move-beginning-of-line)
         ("C-x ," . crux-find-user-init-file)
         ("C-c d" . crux-duplicate-current-line-or-region)))

(use-package which-key
  :config (which-key-mode t))


;;; Editing Tools
(use-package drag-stuff
  :bind (("M-p" . drag-stuff-up)
         ("M-n" . drag-stuff-down)))

(use-package multiple-cursors
  :bind (("C-M-n" . mc/mark-next-like-this)
         ("C-M-p" . mc/mark-previous-like-this)))


;;; Comp
;; choose `company' or `consult' ===============================================

(use-package company
  :ensure t
  :custom
  (company-global-modes '(not gud-mode))
  (company-global-minibuffer nil)
  (company-idle-delay nil)
  :hook   (after-init . global-company-mode)
  :config (setq company-case-sensitive nil)
          (setq company-minimum-prefix-length 1
                company-show-quick-access t
                company-backends '((company-capf company-yasnippet)
                                   company-files
                                   (company-keywords :with company-yasnippet)
                                   company-dabbrev-code
                                   company-dabbrev)))
(setq tab-always-indent 'complete)
(add-hook 'shell-mode-hook
          (lambda ()
            (setq-local company-backends '(company-capf))))

;; < `company' | `consult' > ===================================================

;; (setq tab-always-indent 'complete
;;       c-tab-always-indent 'complete)
;; (add-hook 'c-mode-hook
;;           (lambda ()
;;             (local-set-key (kbd "TAB") 'indent-for-tab-command)))

;; =============================================================================


;;; LSP
(use-package lsp-mode
  :init     (setq lsp-keymap-prefix "C-c l"
                  lsp-completion-provider :none)
  :hook     ((c-mode . lsp-deferred)
             (c++-mode . lsp-deferred)
             (lsp-mode . lsp-enable-which-key-integration))
  :commands (lsp lsp-deferred)
  ;; :custom   (lsp-format-buffer-on-save t)
)
(add-to-list 'auto-mode-alist '("\\.cu\\'" . c++-mode))
(use-package yaml-mode
  :mode ("\\.clangd\\'" . yaml-mode))
(use-package lua-mode
  :mode ("\\.lua\\'" . lua-mode))


;;; Template Manager
(use-package yasnippet
  :ensure t
  :hook   (after-init . yas-global-mode))

(use-package yasnippet-snippets
  :ensure t
  :after  yasnippet)


;;; Visual Effect
(use-package indent-bars
  :hook ((lsp-mode . indent-bars-mode)
         (sh-mode . indent-bars-mode)))
(setq indent-bars-color '("#d4d4d4" :blend 0.2)
      indent-bars-pattern "."
      indent-bars-width-frac 0.1
      indent-bars-pad-frac 0.1
      indent-bars-zigzag nil
      indent-bars-color-by-depth nil
      indent-bars-highlight-current-depth nil
      indent-bars-display-on-blank-lines t
      indent-bars-starting-column 0)
(add-hook 'c++-mode-hook
          (lambda ()
            (setq-local indent-bars-spacing-override 4
                        indent-bars-no-descend-lists nil
                        indent-bars-no-descend-string nil
                        c-basic-offset 4)))
(add-hook 'c-mode-hook
          (lambda ()
            (setq-local indent-bars-spacing-override 4
                        indent-bars-no-descend-lists 'skip
                        indent-bars-no-descend-string nil
                        c-basic-offset 4)))


;;; Version Manager
(use-package magit
  :demand t
  :config (global-git-commit-mode t))

(defun my/magit-disable-global-hl-line ()
  (when (derived-mode-p 'magit-mode)
    (make-local-variable 'global-hl-line-mode)
    (setq global-hl-line-mode nil)))
(add-hook 'after-change-major-mode-hook #'my/magit-disable-global-hl-line)


(provide 'init-packages)
