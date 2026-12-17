;; -*- lexical-binding: nil; -*-
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(setq use-short-answers t)
(setq inhibit-startup-screen t)
(setq-default indent-tabs-mode nil)

(defun duplicate-region-after (beg end add-cr)
  "Insert a newline and duplicate after selection"
  (let ((dupstr (buffer-substring-no-properties beg end)))
    (goto-char end)
    (when add-cr (insert "\n"))
    (insert dupstr)))

(defun duplicate-line-or-region (arg)
  "Duplicate the region or the line when nothing is selected"
  (interactive "p")
  (save-excursion
    (let ((b (if mark-active (region-beginning)
 	       (line-beginning-position)))
 	  (e (if mark-active (region-end)
 	       (line-end-position)))
 	  _ign)
      (dotimes (_ign arg)
 	(duplicate-region-after b e (not mark-active)))
      )))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes '(modus-vivendi))
 '(package-selected-packages
   '(ace-window ack activities adaptive-wrap dumb-jump highlight-symbol
                iedit magit multi-term multiple-cursors neotree
                shrink-whitespace transpose-frame visual-regexp
                visual-regexp-steroids which-key zoom-window))
 '(tool-bar-mode nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
(put 'dired-find-alternate-file 'disabled nil)

(use-package emacs
  :bind
  ("<escape>" . keyboard-escape-quit)
  ("C-f" . isearch-forward)
  ("C-b" . ibuffer)
  ("C-<f3>" . project-search)
  ;([f3] . fileloop-continue)
  ([f12] . project-find-regexp)
  ("C-/" . comment-region)
  ;;("C-o" . other-window)
  ("C-d" . duplicate-line-or-region)
  ("C-t" . transpose-frame)
  ("C-x C-d" . dired)

  :custom
  ;; (cua-mode t)
  ;; Code display options (highlight parens)
  (show-paren-mode 1)
  ;; Three options for paren-style: 'expression, 'parenthesis, and
  ;; 'mixed The first one highlights the complete region between
  ;; parens, the second only highlights the matching paren, the third
  ;; does 'expression when the matching paren is not visible.
  (show-paren-style 'expression))

(use-package which-key
  :ensure t
  :custom
  ;; Set the time delay (in seconds) for the which-key popup to
  ;; appear. A value of zero might cause issues so a non-zero value is
  ;; recommended.
  (which-key-idle-delay 1.0)
  :hook
  (after-init . which-key-mode)
  )

(use-package ace-window
  :bind
  ("C-o" . ace-window)
  ;;("C-O" . ace-delete-window)
  :custom
  ;; Don't cycle through other frames, stick to the current one.
  (aw-scope 'frame)
  ;; Don't use numbers to label the windows, but the keys on home row.
  ;;(aw-keys '(?a ?s ?d ?f ?g ?h ?j ?k ?l))
  :config
  ;; Set the colour and size of the font used to display the selection
  ;; characters
  (set-face-attribute 'aw-leading-char-face nil
                      :foreground "deep sky blue"
                      :weight 'bold
                      :height 3.0)
  )

(use-package neotree
  :ensure t
  :bind* (([f1] . neotree-toggle))
  :init
  (setq neo-smart-open t))

(use-package zoom-window
  :ensure t
  :bind* (("C-z" . zoom-window-zoom)))

(use-package transpose-frame
  :ensure t
  :bind* (("C-t" . transpose-frame)))

(use-package multi-term
  :ensure t
  :commands (multi-term)
  :init
  (setq multi-term-program "/usr/bin/bash")
  (setq multi-term-dedicated-select-after-open-p t)
  (setq term-unbind-key-list '("C-z" "C-c" "C-x" "C-h" "C-y" "<ESC>" "C-o" "C-b" "M-x"))

  :bind* (([f2] . multi-term-dedicated-toggle)))

(use-package magit
  :ensure t
  :bind* (([f8] . magit-status)))

(use-package visual-regexp
  :ensure t
  :commands (vr/query-replace)
  :bind* (([f4] . vr/query-replace))
  :config
  (use-package visual-regexp-steroids
    :ensure t
    :commands (vr/select-query-replace)))

(use-package shrink-whitespace
  :ensure t
  :bind* (
          ("M-SPC" . shrink-whitespace)
          ;("C-<delete>" . shrink-whitespace)
          ;("C-<backspace>" . shrink-whitespace)
          ))

(use-package multiple-cursors
  :ensure t
  :bind* (([f10] . mc/edit-lines)))


(use-package iedit
  :ensure t
  :commands (iedit-mode)
  :bind* (([f9] . iedit-mode)))

(use-package dumb-jump
  :ensure t
  :bind (([f3] . dumb-jump-go))
  :config
  (add-hook 'xref-backend-functions #'dumb-jump-xref-activate)
  (dumb-jump-mode))

(use-package highlight-symbol
  :ensure t
  :bind (("M-<up>" . highlight-symbol-prev)
         ("M-<down>" . highlight-symbol-next))
  :config
  (highlight-symbol-mode))

;; (use-package treesit-auto
;;   :config
;;   (global-treesit-auto-mode))
