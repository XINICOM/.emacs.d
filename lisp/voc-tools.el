;; -*- lexical-binding: t; -*-

;; VOC tools

;;; vertico
(use-package vertico
  :custom
  (vertico-scroll-margin 1) ; Different scroll margin
  (vertico-cycle t)         ; Enable cycling for `vertico-next/previous'
  (vertico-resize nil)      ; Grow and shrink the Vertico minibuffer
  ;; (vertico-count 15)     ; Show more candidates
  :init (vertico-mode))
(use-package vertico-directory
  :after vertico
  :ensure nil
  :bind (:map vertico-map
              ("DEL" . vertico-directory-delete-char)
              ("M-DEL" . vertico-directory-delete-word)))

;; vertico visual effect
(set-face-attribute 'vertico-current nil
                    :underline nil
                    :foreground "#FFFFFF"
                    :background "#264F78"
                    :extend t)

;; Persist history over Emacs restarts. Vertico sorts by history position.
(use-package savehist
  :init (savehist-mode))

;; Emacs minibuffer configurations.
(use-package emacs
  :custom
  (context-menu-mode t)
  (enable-recursive-minibuffers t)
  ;; Hide commands in M-x which do not work in the current mode.
  (read-extended-command-predicate #'command-completion-default-include-p)
  ;; Do not allow the cursor in the minibuffer prompt
  (minibuffer-prompt-properties
   '(read-only t cursor-intangible t face minibuffer-prompt)))


;;; orderless
(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-pcm-leading-wildcard t)
  (orderless-smart-case t)
  (read-file-name-completion-ignore-case t)
  (orderless-matching-styles '(orderless-flex))
)


;;; consult
(use-package consult
  :custom (completion-in-region-function #'consult-completion-in-region)
  :bind ("C-M-y" . consult-yank-from-kill-ring))


(provide 'voc-tools)

