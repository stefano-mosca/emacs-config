;; -*- lexical-binding: t; -*-

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(load custom-file 'noerror)

(set-language-environment "UTF-8")
(prefer-coding-system 'utf-8)
(set-default-coding-systems 'utf-8)
(set-terminal-coding-system 'utf-8)
(set-keyboard-coding-system 'utf-8)

(setq inhibit-startup-screen t)
(setq ring-bell-function 'ignore)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(menu-bar-mode -1)

(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)

(global-hl-line-mode 1)

(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)
(setq backward-delete-char-untabify-method 'hungry)
(setq c-default-style "k&r")
(setq c-basic-offset 4)
(setq c-ts-mode-indent-offset 4)

(add-hook 'c-mode-common-hook
          (lambda ()
            (c-set-offset 'substatement-open 0)
            (c-set-offset 'defun-open 0)
            (c-set-offset 'block-open 0)))

(electric-pair-mode 1)

(setq make-backup-files nil)
(setq auto-save-default nil)

(global-auto-revert-mode 1)

(require 'package)
(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                         ("gnu"   . "https://elpa.gnu.org/packages/")))
(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(require 'use-package)
(setq use-package-always-ensure t)

(use-package evil
  :init
  (setq evil-want-integration t)
  (setq evil-want-keybinding nil)
  (setq evil-undo-system 'undo-redo)
  :config
  (evil-mode 1)
  (evil-set-leader 'normal (kbd "SPC"))
  (define-key evil-insert-state-map (kbd "C-c") #'evil-normal-state)
  (define-key evil-visual-state-map (kbd "C-c") #'evil-normal-state)
  (define-key evil-replace-state-map (kbd "C-c") #'evil-normal-state))

(use-package evil-collection
  :after evil
  :config
  (evil-collection-init))

(use-package gruvbox-theme
  :config
  (load-theme 'gruvbox-dark-medium t)
  (set-face-attribute 'help-key-binding nil :foreground "#fabd2f" :background 'unspecified :weight 'bold))

(add-to-list 'display-buffer-alist
             '("\\*\\(devdocs\\|Man .*\\)\\*"
               (display-buffer-in-side-window)
               (side . right)
               (window-width . 0.5)))

(if (eq system-type 'windows-nt)
    (use-package devdocs
      :config
      (add-hook 'c-mode-common-hook
                (lambda ()
                  (setq-local devdocs-current-docs '("c" "cpp"))
                  (evil-local-set-key 'normal (kbd "K")
                                      (lambda ()
                                        (interactive)
                                        (devdocs-lookup nil (thing-at-point 'symbol t))
                                        (when-let* ((win (get-buffer-window "*devdocs*")))
                                          (select-window win)))))))
  (progn
    (setq Man-notify-method 'aggressive)
    (add-hook 'c-mode-common-hook
              (lambda ()
                (evil-local-set-key 'normal (kbd "K") #'evil-lookup)))))

(use-package markdown-mode
  :mode ("\\.md\\'" . markdown-mode)
  :init
  (setq markdown-fontify-code-blocks-natively t))

(use-package vertico
  :init
  (vertico-mode 1))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles basic partial-completion)))))

(use-package marginalia
  :init
  (marginalia-mode 1))

(use-package treemacs
  :config
  (setq treemacs-width 32)
  (evil-define-key 'normal 'global (kbd "<leader>e") #'treemacs))

(use-package treemacs-evil
  :after (treemacs evil))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(devdocs evil-collection gruvbox-theme marginalia markdown-mode
             orderless treemacs treemacs-evil vertico)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
