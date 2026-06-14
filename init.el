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

;; Theme stuff
(setq modus-themes-common-palette-overrides
  '(
    ;; Line numbers
    (bg-line-number-inactive unspecified)
    (bg-line-number-active unspecified)

    ;; The edge
    (fringe unspecified)

    ;; Code stuff
    (preprocessor yellow-cooler)
    (builtin indigo)
    (fnname indigo)
    (type blue-warmer)
    (name blue-warmer)
    (string green-faint)
    (constant red-faint)
    (keyword cyan-faint)
    (variable fg-main)

    ;; Mode line
    (bg-mode-line-active bg-hl-line)

    ;; Minibuffer
    (fg-prompt blue-warmer)
    (fg-completion-match-0 blue-faint)
    (fg-completion-match-1 green-faint)
    (fg-completion-match-2 yellow-faint)
    (fg-completion-match-3 red-faint)

    ;; Other emacs stuff
    (docstring blue-warmer)
    (keybind blue-warmer)
    (bg-hover bg-blue-subtle)
    (accent-0 blue-warmer)
    (accent-1 magenta-warmer)
    (accent-2 green-faint)
    (accent-3 yellow-warmer)

    (bg-paren-match indigo)

    (err red)
    (warning yellow)
    (info green)
    (modeline-err red)
    (modeline-warning yellow)
    (modeline-info green)
    ;(bg-main bg-dim)
  ))

(load-theme 'modus-vivendi t)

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
 '(company-template-field ((t (:background "dim gray" :foreground "white")))))
