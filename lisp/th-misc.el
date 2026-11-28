;;; -*- lexical-binding: t; -*-
;;; Commentary:
;;; Misc config I dont know where else to place
;;; Code:

;; Show what key to press
(use-package which-key
  :ensure nil
  :config
  (which-key-mode))

;; Better undo/redo
(use-package vundo
  :ensure t
  :bind
  ("C-x u" . vundo))

;; Multiple cursors is fun
(use-package multiple-cursors
  :ensure t
  :bind
  (("C-S-c C-S-c" . mc/edit-lines)
   ("C->" . mc/mark-next-like-this)
   ("C-<" . mc/mark-previous-like-this)
   ("C-c C-<" . mc/mark-all-like-this)
   ("C-c s" . mc/mark-all-like-this-dwim)))

(defun th/change-dictionary ()
  "Change dictionary and recheck the buffer."
  (interactive)
  (call-interactively #'ispell-change-dictionary)
  (when (bound-and-true-p flyspell-mode) (flyspell-buffer)))

;; Use hunspell for spell checking
(use-package ispell
  :ensure nil
  :custom
  (ispell-program-name "hunspell")
  (ispell-dictionary "en_GB")
  :bind
  (("C-c d" . th/change-dictionary))
  :config
  (ispell-set-spellchecker-params)
  (ispell-hunspell-add-multi-dic "en_GB,nb_NO"))

;; Make sure you spell correctly
(use-package flyspell
  :ensure nil
  :hook
  ((text-mode . flyspell-mode)
   (prog-mode . flyspell-prog-mode))
  :custom-face
  (flyspell-incorrect ((t (:underline (:style wave :color "red"))))))

;; Make it easier to correct words
(use-package flyspell-correct
  :ensure t
  :after flyspell
  :bind (:map flyspell-mode-map
              ("C-;" . flyspell-correct-wrapper)
              ("C-c $" . flyspell-correct-at-point)))

;; Deal with trailing white space
(add-hook 'before-save-hook 'delete-trailing-whitespace)
(setq-default show-trailing-whitespace t)

;; Use pandoc for preview in emacs. C-c C-c l for preview in emacs.
(use-package markdown-mode
  :ensure t)

(provide 'th-misc)
;;; th-misc.el ends here
