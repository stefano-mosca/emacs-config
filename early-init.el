;; -*- lexical-binding: t; -*-

(setq gc-cons-threshold (* 1024 1024 100))
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 1024 1024 16))))

(setq read-process-output-max (* 1024 1024))
(setq frame-inhibit-implied-resize t)
(setq native-comp-async-report-warnings-errors 'silent)
(setq inhibit-startup-screen t)
(setq warning-suppress-types '((files missing-lexbind-cookie)))
(setq warning-suppress-log-types '((files missing-lexbind-cookie)))
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)
