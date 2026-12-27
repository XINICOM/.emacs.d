;; -*- lexical-binding: t; -*-

(defconst one-half-dark-black       "#282c34")
(defconst one-half-dark-red         "#e06c75")
(defconst one-half-dark-green       "#98c379")
(defconst one-half-dark-yellow      "#e5c07b")
(defconst one-half-dark-blue        "#61afef")
(defconst one-half-dark-purple      "#c678dd")
(defconst one-half-dark-cyan        "#56b6c2")
(defconst one-half-dark-white       "#dcdfe4")
(defconst one-half-dark-comment     "#5c6370")
(defconst one-half-dark-selection   "#3e4451")
(defconst one-half-dark-cursor-line "#2c313a")
(defconst one-half-dark-line-number "#5c6370")

(deftheme one-half-dark "One Half Dark colors for Emacs")
(custom-theme-set-faces 'one-half-dark
                        `(default ((t (:foreground ,one-half-dark-white
                                                   :background ,one-half-dark-black))))
                        `(cursor ((t (:background ,one-half-dark-blue ))))
                        `(fringe ((t (:background ,one-half-dark-black ))))
                        `(mode-line ((t (:foreground ,one-half-dark-white
                                                     :background ,one-half-dark-comment ))))
                        `(region ((t (:background ,one-half-dark-selection ))))
                        `(font-lock-builtin-face ((t (:foreground ,one-half-dark-blue ))))
                        `(font-lock-comment-face ((t (:foreground ,one-half-dark-comment ))))
                        `(font-lock-function-name-face ((t (:foreground ,one-half-dark-blue ))))
                        `(font-lock-keyword-face ((t (:foreground ,one-half-dark-purple ))))
                        `(font-lock-string-face ((t (:foreground ,one-half-dark-green ))))
                        `(font-lock-type-face ((t (:foreground ,one-half-dark-yellow ))))
                        `(font-lock-constant-face ((t (:foreground ,one-half-dark-cyan ))))
                        `(font-lock-variable-name-face ((t (:foreground ,one-half-dark-red ))))
                        `(font-lock-warning-face ((t (:foreground ,one-half-dark-red :bold t ))))
                        `(hl-line ((t (:background ,one-half-dark-cursor-line))))
                        `(show-paren-match ((t (:background ,one-half-dark-selection))))
                        `(isearch ((t (:foreground ,one-half-dark-black
                                                   :background ,one-half-dark-yellow))))
                        `(lazy-highlight ((t (:foreground ,one-half-dark-black
                                                          :background ,one-half-dark-yellow))))
                        `(line-number ((t (:foreground ,one-half-dark-line-number))))
                        `(line-number-current-line ((t (:foreground ,one-half-dark-white))))
                        )

(provide-theme 'one-half-dark)
