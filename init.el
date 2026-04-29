
(require 'package)

(setq package-archives
      '(("gnu"   . "https://elpa.gnu.org/packages/")
        ("melpa" . "https://melpa.org/packages/")))

(package-initialize)

;(package-refresh-contents)

(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure t)

;; NOW packages work reliably
(use-package ef-themes
  :config
  (load-theme 'ef-day t))

(use-package evil
  :init
  (setq evil-want-integration t)
  (setq evil-want-keybinding nil)
  (setq evil-want-C-u-scroll t)
  :config
  (evil-mode 1))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

(with-eval-after-load 'evil
  (define-key evil-insert-state-map (kbd "C-c") #'evil-normal-state)
  (define-key evil-visual-state-map (kbd "C-c") #'evil-normal-state)
  (define-key evil-replace-state-map (kbd "C-c") #'evil-normal-state))

(setq tool-bar-mode     0    ;; Remove toolbar
      scroll-bar-mode   0    ;; Remove scollbars
      menu-bar-mode     0    ;; Remove menu bar
      blink-cursor-mode 0)   ;; Solid cursor, not blinking

;; Line spacing
(setq-default line-spacing 0.25)

(setq-default mode-line-format nil)
(setq ring-bell-function 'ignore)
(fset 'display-startup-echo-area-message #'ignore)


(setq command-error-function
      (lambda (data context caller)
        (unless (memq (car data) '(beginning-of-buffer end-of-buffer))
          (command-error-default-function data context caller))))

;; Margins
(setq-default left-margin-width 20
              right-margin-width 20)

; Line wrapping
(global-visual-line-mode 1)
(use-package visual-fill-column
  :hook (visual-line-mode . visual-fill-column-mode)
  :config
  (setq visual-fill-column-width 80
        visual-fill-column-center-text t))


(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

(setq inhibit-startup-screen t)
(setq inhibit-startup-message t)
(setq initial-scratch-message nil)

(defun my/blend-header-line ()
  (set-face-attribute 'header-line nil
                      :height 200
                      :background (face-background 'default nil t)
                      :foreground (face-background 'default nil t)
                      :box nil
                      :underline nil
                      :overline nil))

(add-hook 'after-load-theme-hook #'my/blend-header-line)
(my/blend-header-line)

;(setq display-line-numbers-type 'relative)
;(global-display-line-numbers-mode 1)

(evil-define-key 'motion 'global
  (kbd "j") #'evil-next-visual-line
  (kbd "k") #'evil-previous-visual-line)

;; Disable in some modes
(dolist (mode '(org-mode term-mode shell-mode eshell-mode))
  (add-hook (intern (format "%s-hook" mode))
            (lambda () (display-line-numbers-mode 0))))

(setq-default display-line-numbers-width 8)

(setq-default line-spacing 0.35)
(setq-default header-line-format " ") ;; fake top padding

(setq select-enable-clipboard t
      select-enable-primary t)
(setq save-interprogram-paste-before-kill t)

