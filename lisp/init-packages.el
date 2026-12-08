;; -*- lexical-binding: t; -*-


(use-package restart-emacs)


(use-package drag-stuff
  :bind (("M-p" . drag-stuff-up)
	 ("M-n" . drag-stuff-down)))


(use-package crux
  :bind (("C-k" . crux-smart-kill-line)
     	 ("C-a" . crux-move-beginning-of-line)
         ("C-x ," . crux-find-user-init-file)
	 ("C-S-d" . crux-duplicate-current-line-or-region)))


;; 1. 配置基础库 Ivy
(use-package ivy
  :ensure t
  :config
  (ivy-mode 1)
  :custom
  (ivy-use-virtual-buffers t)      ; 可选，将 recentf/书签纳入虚拟缓冲区
  (enable-recursive-minibuffers t) ; 可选，允许在 minibuffer 中再次触发 minibuffer
  )

;; 2. 配置 Counsel（对 Emacs 命令的增强）
(use-package counsel
  :ensure t
  :after ivy                       ; 关键：确保在 Ivy 加载后配置
  :config
  (counsel-mode 1)                 ; 启用 counsel-mode（会自动绑定部分常用键，如 M-x, C-x C-f）
  )

;; 3. 配置 Swiper（对搜索的增强）
;; (use-package swiper
;;   :ensure t
;;   :after ivy                       ; 关键：确保在 Ivy 加载后配置
;;   :bind
;;   ("C-s" . swiper))


(use-package company
  :ensure t
  :hook (after-init . global-company-mode)
  :config
  (setq company-case-sensitive nil)
  (setq lsp-completion-provider :none)
  (setq company-minimum-prefix-length 1
        company-show-quick-access t
        company-backends '((company-capf :with company-yasnippet)
			   company-files
                           (company-keywords :with company-yasnippet) 
			   company-dabbrev-code
			   company-dabbrev)))


(setq lsp-format-buffer-on-save t)


;; posframe
(use-package ivy-posframe
  :ensure t
  :after (ivy counsel)
  :config
  (setq ivy-posframe-display-functions-alist
        '(
	  ;; (swiper . ivy-posframe-display-at-frame-center)
          (complete-symbol . ivy-posframe-display-at-point)
          (counsel-M-x . ivy-posframe-display-at-frame-center)
          (counsel-find-file . ivy-posframe-display-at-frame-center)
          (ivy-switch-buffer . ivy-posframe-display-at-frame-center)
          (t . ivy-posframe-display-at-frame-center))))
(add-hook 'after-init-hook
          (lambda ()
		(require 'ivy-posframe)
		(ivy-posframe-mode 1)))


(use-package ace-window
  :bind (("C-x o" . 'ace-window)
	 ("M-o" . 'ace-window)))


(use-package kotlin-mode)

(use-package lsp-pyright
  :custom (lsp-pyright-langserver-command "pyright"))


(use-package csharp-mode)

;; 让 .cu 文件默认使用 c++-mode
(add-to-list 'auto-mode-alist '("\\.cu\\'" . c++-mode))
;; https://emacs-lsp.github.io/lsp-mode/page/installation/
(use-package lsp-mode
  :init
  (setq lsp-keymap-prefix "C-c l")
  :hook ((c-mode . lsp-deferred)
         (c++-mode . lsp-deferred)
         (kotlin-mode . lsp-deferred)
         (python-mode . lsp-deferred)
         (csharp-mode . lsp-deferred)
         (js-mode . lsp-deferred)
         (lsp-mode . lsp-enable-which-key-integration))
  :commands (lsp lsp-deferred)
  :custom (lsp-format-buffer-on-save nil)
)


(use-package blacken
  :ensure t
  :hook (python-mode . blacken-mode)
  :bind (:map python-mode-map
              ("C-c l = =" . blacken-buffer))
  :config (setq blacken-only-if-project-is-black-enabled nil))

(with-eval-after-load 'lsp-mode
    ;; 定义 kotlin-lsp 的启动命令
    (defun lsp-kotlin-jb-start (port)
	"启动官方 Kotlin LSP 并连接到指定端口。"
	(list "D:/kotlin-server-263.6379.0.win/bin/intellij-server.exe"
	      "--socket" (number-to-string port)))
    ;; 注册自定义 LSP 客户端
    (lsp-register-client
	(make-lsp-client
	    :new-connection (lsp-tcp-connection 'lsp-kotlin-jb-start)  ; 使用 TCP 连接模式
	    :activation-fn (lsp-activate-on "kotlin")                  ; 在 Kotlin 文件中激活
	    :priority 10                                               ; 优先级，高于默认服务器
	    :server-id 'kotlin-jb-lsp)))                               ; 服务器唯一标识
;; (use-package lsp-ui :commands lsp-ui-mode)
;; (use-package lsp-ivy :commands lsp-ivy-workspace-symbol)
;; (use-package lsp-treemacs :commands lsp-treemacs-errors-list)
;; (use-package dap-mode)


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
			indent-bars-no-descend-lists nil
			indent-bars-no-descend-string nil
			c-basic-offset 4)))

(use-package yasnippet
  :ensure t
  :hook (after-init . yas-global-mode))


(use-package yasnippet-snippets
  :ensure t
  :after yasnippet)


(use-package magit)
(require 'git-commit)
(unless (server-running-p)
  (server-start))

(use-package multiple-cursors
  :bind (("C-M-n" . mc/mark-next-like-this)            ; 添加下一个匹配项
         ("C-M-p" . mc/mark-previous-like-this)        ; 添加上一个匹配项
         ;; ("C-c C-<" . mc/mark-all-like-this)           
         ;; ("C-S-c C-S-c" . mc/edit-lines)               
         ;; ("C-S-<mouse-1>" . mc/add-cursor-on-click)))  
))


(use-package which-key
    :config
    (which-key-mode))


;; (use-package benchmark-init
;;   :init (benchmark-init/activate)
;;   :hook (after-init . benchmark-init/deactivate))


(provide 'init-packages)

