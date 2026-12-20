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
            (c-set-offset 'block-open 0)
            (c-set-offset 'case-label '+)
            (c-set-offset 'statement-case-open '+)))

(electric-pair-mode 1)

(setq make-backup-files nil)
(setq auto-save-default nil)
(setq create-lockfiles nil)

(setq use-short-answers t)
(setq window-combination-resize t)
(setq scroll-conservatively 101)

(global-auto-revert-mode 1)
(savehist-mode 1)
(recentf-mode 1)
(save-place-mode 1)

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

(use-package catppuccin-theme
  :config
  (setq catppuccin-flavor 'mocha)
  (load-theme 'catppuccin t)
  (set-face-attribute 'help-key-binding nil :foreground "#f9e2af" :background 'unspecified :weight 'bold))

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

(use-package olivetti
  :custom
  (olivetti-body-width 90))

(use-package mixed-pitch
  :hook ((org-mode markdown-mode gfm-mode) . mixed-pitch-mode))

(use-package org
  :ensure nil
  :init
  (setq org-startup-indented t
        org-hide-emphasis-markers t
        org-pretty-entities t
        org-auto-align-tags nil
        org-tags-column 0
        org-catch-invisible-edits 'show-and-error
        org-special-ctrl-a/e t
        org-insert-heading-respect-content t
        org-ellipsis " ▾"
        org-src-fontify-natively t
        org-src-tab-acts-natively t)
  :hook
  (org-mode . (lambda ()
                (visual-line-mode 1)
                (display-line-numbers-mode -1)
                (olivetti-mode 1))))

(use-package org-modern
  :after org
  :hook (org-mode . org-modern-mode)
  :custom
  (org-modern-star 'replace)
  (org-modern-replace-stars "◉○✸✿"))

(use-package org-appear
  :after org
  :hook (org-mode . org-appear-mode)
  :custom
  (org-appear-autolinks t)
  (org-appear-autosubmarkers t)
  (org-appear-autoentities t))

(use-package markdown-mode
  :mode (("\\.md\\'" . gfm-mode)
         ("\\.markdown\\'" . gfm-mode))
  :init
  (setq markdown-fontify-code-blocks-natively t
        markdown-header-scaling t
        markdown-hide-urls t)
  :config
  (evil-define-key 'normal markdown-mode-map (kbd "<leader>m") #'markdown-toggle-markup-hiding)
  (evil-define-key 'normal gfm-mode-map (kbd "<leader>m") #'markdown-toggle-markup-hiding)
  :hook
  ((markdown-mode gfm-mode) . (lambda ()
                                (visual-line-mode 1)
                                (display-line-numbers-mode -1)
                                (olivetti-mode 1))))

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

(use-package which-key
  :init
  (which-key-mode 1)
  :custom
  (which-key-idle-delay 0.4))

(use-package treemacs
  :config
  (setq treemacs-width 32)
  (setq treemacs-project-follow-into-home t)
  (treemacs-follow-mode 1)
  (treemacs-project-follow-mode 1)
  (evil-define-key 'normal 'global (kbd "<leader>e") #'treemacs)
  (add-hook 'emacs-startup-hook
            (lambda ()
              (when (derived-mode-p 'dired-mode)
                (let ((dired-buf (current-buffer)))
                  (treemacs-add-and-display-current-project-exclusively)
                  (when (buffer-live-p dired-buf)
                    (kill-buffer dired-buf))
                  (treemacs-select-window))))))

(use-package treemacs-evil
  :after (treemacs evil))

(use-package diff-hl
  :config
  (global-diff-hl-mode 1)
  (diff-hl-flydiff-mode 1))

(require 'project)
(defun my/project-root-dir ()
  (or (when-let* ((proj (project-current nil)))
        (project-root proj))
      (locate-dominating-file default-directory "CMakeLists.txt")
      (locate-dominating-file default-directory "Makefile")
      default-directory))

(defun my/compile-from-project-root (orig-fun &rest args)
  (let ((default-directory (my/project-root-dir)))
    (apply orig-fun args)))

(advice-add 'compile :around #'my/compile-from-project-root)

(add-hook 'find-file-hook
          (lambda ()
            (let ((root (my/project-root-dir)))
              (when (and (file-exists-p (expand-file-name "CMakeLists.txt" root))
                         (not (file-exists-p (expand-file-name "Makefile" root))))
                (setq-local compile-command
                            (if (file-directory-p (expand-file-name "build" root))
                                "cmake --build build"
                              "cmake -S . -B build && cmake --build build"))))))
