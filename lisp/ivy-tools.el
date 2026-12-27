;; -*- lexical-binding: t; -*-

;;; Ivy Tools

(use-package ivy
  :ensure t
  :hook   (after-init . ivy-mode)
  :custom (ivy-use-virtual-buffers t)      
          (enable-recursive-minibuffers t))

(use-package counsel
  :ensure t
  :after  ivy
  :bind   (("M-x"   . counsel-M-x)
           ("C-c f" . counsel-recentf)
           ("C-c g" . counsel-git)))

(use-package swiper
  :ensure t
  :after  ivy
  :bind   ("C-c s" . swiper))

(use-package ivy-posframe
  :ensure t
  :after  ivy 
  :config (setq ivy-posframe-display-functions-alist
                '((swiper . ivy-display-function-fallback)
                  (complete-symbol . ivy-posframe-display-at-point)
	          (ivy-completion-in-region . ivy-display-function-overlay)
                  (t . ivy-posframe-display-at-frame-center)))
  :hook   ivy-mode)


(provide 'ivy-tools)
