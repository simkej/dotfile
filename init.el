;; App settings
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(global-display-line-numbers-mode 1)
(electric-pair-mode 1)
(setq auto-save-default nil)
(setq make-backup-files nil)

;; Fido mode
(fido-mode 1)

;; C stuff
(setq c-default-style "bsd")
(setq c-basic-offset 4)
(setq-default indent-tabs-mode nil)

(require 'use-package)
(setq use-package-always-ensure t)

;; Company
(use-package company
  :hook (prog-mode . company-mode))

;; Yasnippet
(use-package yasnippet
  :hook (prog-mode . yas-minor-mode))

;; Magit
(use-package magit)

;; Theme
(load-theme 'wombat t)

(add-hook 'compilation-filter-hook 'ansi-color-compilation-filter)
(setq compilation-scroll-output t)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(eglot-ignored-server-capabilities '(:documentOnTypeFormattingProvider :inlayHintProvider))
 '(inhibit-startup-screen t))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:family "JetBrainsMono Nerd Font" :foundry "JB" :slant normal :weight regular :height 120 :width normal))))
 '(company-template-field ((t (:background "dim gray" :foreground "white"))))
 '(error ((t (:foreground "#e5786d"))))
 '(warning ((t (:foreground "#edc4a3"))))
 '(success ((t (:foreground "#95e454"))))
 '(compilation-mode-line-fail ((t (:inherit compilation-error :weight bold))))
 '(compilation-mode-line-run ((t (:inherit compilation-warning :weight bold))))
 '(compilation-mode-line-exit ((t (:inherit compilation-info :weight bold)))))