;;; my-tty.el --- My Tty Config -*- no-byte-compile: t; lexical-binding: t; -*-

(use-package ghostel
  :ensure t
  :hook (elpaca-after-init . ghostel-status-indicator-mode)
  :bind (("C-x m" . ghostel))
  :config
  (when (eq system-type 'windows-nt)
    (setq ghostel-shell '("pwsh"        ; better than powershell.exe
                          ;; "-NoLogo"
                          "-ExecutionPolicy" "Bypass")))

  (add-to-list 'ghostel-eval-cmds '("magit-status-setup-buffer" magit-status-setup-buffer)))

(use-package ghostel-project
  :ensure nil
  :bind (:map project-prefix-map
              ("m" . ghostel-project)
              ("M" . ghostel-project-list-buffers))
  :config
  (add-to-list 'project-switch-commands '(ghostel-project "Ghostel") t)
  (add-to-list 'project-switch-commands '(ghostel-project-list-buffers "Ghostel buffers") t)
  ;; Have `project-kill-buffers' (C-x p k) kill the project's terminals too
  (add-to-list 'project-kill-buffer-conditions '(derived-mode . ghostel-mode)))

(use-package ghostel-eshell
  :ensure nil
  :hook (eshell-load . ghostel-eshell-visual-command-mode))

(use-package ghostel-compile
  :ensure nil
  :hook (elpaca-after-init . ghostel-compile-global-mode))

(use-package ghostel-comint
  :ensure nil
  :hook (elpaca-after-init . ghostel-comint-global-mode))

(use-package ghostel-org
  :ensure nil
  :after org)


(provide 'my-tty)
