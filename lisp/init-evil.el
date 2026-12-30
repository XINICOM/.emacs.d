;; -*- lexical-binding: t; -*-

(use-package evil
  :init
  ;; (setq evil-overriding-maps nil)
  ;; (setq evil-want-keybinding nil)
  (setq evil-undo-system 'undo-redo)
  (setq evil-want-C-u-scroll t)
  (with-eval-after-load 'evil-maps
    (define-key evil-motion-state-map (kbd "RET") nil)))
  :config
  (evil-mode)

;; undifine some keymap in origin emacs
(global-set-key (kbd "M-n") nil)
(global-set-key (kbd "M-p") nil)

(defun my-open-line-above ()
  "在当前行上方插入空行"
  (interactive)
  (move-beginning-of-line nil)
  (newline-and-indent)
  (forward-line -1))
(with-eval-after-load 'evil
  (evil-set-initial-state 'image-mode 'emacs)

  (define-key evil-normal-state-map [remap yank-pop] nil)
  (define-key evil-visual-state-map [remap yank-pop] nil)
  (define-key evil-insert-state-map [remap yank-pop] nil)
  (define-key evil-motion-state-map [remap yank-pop] nil)

  ;; reset some key I setted in emacs
  (evil-define-key '(normal visual insert motion) 'global
    (kbd "C-f") 'forward-char
    (kbd "C-b") 'backward-char
    (kbd "C-n") 'next-line
    (kbd "C-p") 'previous-line
    (kbd "C-e") 'move-end-of-line
    (kbd "C-a") 'crux-move-beginning-of-line
    (kbd "C-k") 'crux-smart-kill-line
    ;; (kbd "C-j") 'newline-and-indent
    (kbd "C-o") 'my-open-line-above
    (kbd "C-y") 'yank
    (kbd "M-y") 'yank-pop

    (kbd "C-M-j") 'mc/mark-next-like-this
    (kbd "C-M-k") 'mc/mark-previous-like-this
  )

  (evil-define-key '(normal visual) 'company-mode-map
    (kbd "<tab>") 'company-indent-for-tab-command)

  ;; evil key map
  (evil-define-key 'normal 'flymake-mode
    (kbd "]e") 'flymake-goto-next-error
    (kbd "[e") 'flymake-goto-prev-error
  )

  (with-eval-after-load 'compile
    (evil-define-key 'motion compilation-mode-map
      (kbd "n") 'next-error-no-select
      (kbd "p") 'previous-error-no-select
      (kbd "g") 'recompile))

  (with-eval-after-load 'ibuffer
    (evil-define-key 'emacs ibuffer-mode-map
      (kbd "j")   'ibuffer-forward-line
      (kbd "k")   'ibuffer-backward-line
      (kbd "J")   'ibuffer-jump-to-buffer
      (kbd "K")   'ibuffer-do-kill-lines
      (kbd "M-o") 'ace-window))


  (advice-add 'save-buffer :after
              (lambda (&rest _)
              (when (evil-insert-state-p)
                (evil-normal-state))))

  ;; drag-stuff
  (global-set-key (kbd "M-j") 'drag-stuff-down)
  (global-set-key (kbd "M-k") 'drag-stuff-up)
)


;; (defun my/evil-delete-no-kill (orig-fn beg end &optional type _ &rest args)
;;     "强制 evil-delete 使用黑洞寄存器，不保存被删除内容。"
;;     (apply orig-fn beg end type ?_ args))
;; (advice-add 'evil-delete :around #'my/evil-delete-no-kill)


(defun my/evil-change-cursor-in-terminal (shape)
  (unless (display-graphic-p)
    (send-string-to-terminal (format "\e[%d q" shape))))
(add-hook 'evil-insert-state-entry-hook
          (lambda () (my/evil-change-cursor-in-terminal 5)))
(add-hook 'evil-insert-state-exit-hook
          (lambda () (my/evil-change-cursor-in-terminal 1)))
(add-hook 'evil-replace-state-entry-hook
          (lambda () (my/evil-change-cursor-in-terminal 3)))
(add-hook 'evil-replace-state-exit-hook
          (lambda () (my/evil-change-cursor-in-terminal 1)))

(provide 'init-evil)
