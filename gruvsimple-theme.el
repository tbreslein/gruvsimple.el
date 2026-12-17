;;; gruvsimple-theme.el --- Gruvbox-ish dark theme -*- lexical-binding: t; -*-
;; Copyright (C) 2026  Tommy Breslein
;; Author: Tommy Breslein <https://codeberg.org/tbreslein>
;; Maintainer: Tommy Breslein <https://codeberg.org/tbreslein>
;; Version: 0.1.0
;; Package-Requires: ((emacs "24.1"))
;; Keywords: faces, themes
;; URL: https://codeberg.org/tbreslein/gruvsimple
;; SPDX-License-Identifier: GPL-3.0-or-later
;; This file is not part of GNU Emacs.
;;
;; This program is free software: you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.
;;
;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.
;;
;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:

;; `gruvsimple-theme' is a standalone dark theme with Gruvbox-ish colors.
;; Load it with `load-theme' after the package is on your `load-path'.

;;; Code:

(let ((dir (file-name-directory (or load-file-name buffer-file-name))))
  (when dir
    (add-to-list 'custom-theme-load-path dir)))

;;;###autoload
(deftheme gruvsimple "Gruvbox-ish dark theme.")

(defvar ansi-color-names-vector)

(let* ((black "#32302f")
        (red "#ea6962")
        (green "#a9b665")
        (yellow "#d8a657")
        (blue "#7daea3")
        (magenta "#d3869b")
        (cyan "#89b482")
        (white "#ddc7a1")
        (fg-0 "#d4be98")
        (bg-0 "#1d2021")
        (bg-1 black)
        (bg-2 "#5a524c")
        (bg-3 "#7c6f64")
        (accent "#e78a4e")
        (faces
          `((default ((t (:foreground ,fg-0 :background ,bg-0))))
             (cursor ((t (:background ,accent))))
             (fringe ((t (:background ,bg-0))))
             (region ((t (:background ,bg-2))))
             (secondary-selection ((t (:background ,bg-1))))
             (highlight ((t (:background ,bg-1))))
             (hl-line ((t (:background ,bg-1))))
             (vertical-border ((t (:foreground ,bg-3))))
             (window-divider ((t (:foreground ,bg-3))))
             (window-divider-first-pixel ((t (:foreground ,bg-3))))
             (window-divider-last-pixel ((t (:foreground ,bg-3))))
             (line-number ((t (:foreground ,bg-3 :weight bold))))
             (line-number-current-line ((t (:foreground ,yellow :weight bold))))
             (fill-column-indicator ((t (:foreground ,bg-2))))
             (show-paren-match ((t (:background ,bg-2 :weight bold))))
             (match ((t (:background ,yellow :foreground ,bg-0 :weight bold))))
             (isearch ((t (:background ,yellow :foreground ,bg-0 :weight bold))))
             (lazy-highlight ((t (:background ,bg-2 :foreground ,fg-0))))
             (link ((t (:foreground ,blue :underline t))))
             (button ((t (:foreground ,blue :underline t))))
             (link-visited ((t (:foreground ,magenta :underline t))))
             (mode-line ((t (:foreground ,fg-0 :background ,bg-1 :box (:line-width 1 :color ,bg-3)))))
             (mode-line-inactive ((t (:foreground ,bg-3 :background ,bg-0 :box (:line-width 1 :color ,bg-3)))))
             (header-line ((t (:foreground ,fg-0 :background ,bg-0 :box nil))))
             (success ((t (:foreground ,green :weight bold))))
             (warning ((t (:foreground ,yellow :weight bold))))
             (error ((t (:foreground ,red :weight bold))))
             (shadow ((t (:foreground ,accent :slant italic))))
             (minibuffer-prompt ((t (:foreground ,blue :weight bold))))
             (tooltip ((t (:foreground ,fg-0 :background ,bg-1))))
             (trailing-whitespace ((t (:background ,red))))
             (font-lock-comment-face ((t (:foreground ,accent :slant italic))))
             (font-lock-keyword-face ((t (:foreground ,cyan :weight bold))))
             (font-lock-function-name-face ((t (:foreground ,blue))))
             (font-lock-variable-name-face ((t (:foreground ,fg-0))))
             (font-lock-builtin-face ((t (:foreground ,blue :weight bold))))
             (font-lock-constant-face ((t (:foreground ,yellow))))
             (font-lock-string-face ((t (:foreground ,yellow))))
             (font-lock-type-face ((t (:foreground ,yellow))))
             (font-lock-preprocessor-face ((t (:foreground ,blue :weight bold))))
             (font-lock-doc-face ((t (:foreground ,accent :slant italic))))
             (org-level-1 ((t (:foreground ,red :background ,bg-1 :weight bold))))
             (org-level-2 ((t (:foreground ,accent :weight bold))))
             (org-level-3 ((t (:foreground ,yellow :weight bold))))
             (org-level-4 ((t (:foreground ,green :weight bold))))
             (org-level-5 ((t (:foreground ,cyan :weight bold))))
             (org-level-6 ((t (:foreground ,blue :weight bold))))
             (org-block ((t (:foreground ,fg-0 :background ,bg-1))))
             (org-code ((t (:foreground ,fg-0 :background ,bg-1))))
             (org-table ((t (:foreground ,blue))))
             (org-verbatim ((t (:foreground ,fg-0 :background ,bg-1))))
             (markdown-header-face-1 ((t (:foreground ,red :background ,bg-1 :weight bold))))
             (markdown-header-face-2 ((t (:foreground ,accent :weight bold))))
             (markdown-header-face-3 ((t (:foreground ,yellow :weight bold))))
             (markdown-header-face-4 ((t (:foreground ,green :weight bold))))
             (markdown-header-face-5 ((t (:foreground ,cyan :weight bold))))
             (markdown-header-face-6 ((t (:foreground ,blue :weight bold))))
             (markdown-header-delimiter-face ((t (:inherit shadow))))
             (markdown-link-face ((t (:foreground ,green :underline t))))
             (markdown-url-face ((t (:foreground ,blue :underline t))))
             (markdown-inline-code-face ((t (:foreground ,fg-0 :background ,bg-1 :slant italic))))
             (diff-added ((t (:foreground ,green))))
             (diff-removed ((t (:foreground ,red))))
             (diff-changed ((t (:foreground ,blue))))
             (diff-refine-added ((t (:background ,bg-1))))
             (diff-refine-removed ((t (:background ,bg-1))))
             (diff-refine-changed ((t (:background ,bg-1))))
             (flymake-error ((t (:underline (:style wave :color ,red)))))
             (flymake-warning ((t (:underline (:style wave :color ,yellow)))))
             (flymake-note ((t (:underline (:style wave :color ,green)))))
             (flycheck-error ((t (:underline (:style wave :color ,red)))))
             (flycheck-warning ((t (:underline (:style wave :color ,yellow)))))
             (flycheck-info ((t (:underline (:style wave :color ,green)))))
             (eglot-highlight-symbol-face ((t (:background ,bg-1))))
             (corfu-default ((t (:background ,bg-1 :foreground ,fg-0))))
             (corfu-current ((t (:background ,bg-2 :foreground ,white :weight bold))))
             (vertico-current ((t (:background ,bg-2 :foreground ,white :weight bold))))
             (consult-preview-line ((t (:background ,bg-1))))
             (completions-common-part ((t (:foreground ,blue :weight bold))))
             (orderless-match-face-0 ((t (:inherit completions-common-part))))
             (orderless-match-face-1 ((t (:inherit completions-common-part))))
             (orderless-match-face-2 ((t (:inherit completions-common-part))))
             (orderless-match-face-3 ((t (:inherit completions-common-part))))
             (marginalia-date ((t (:foreground ,fg-0 :weight bold))))
             (marginalia-file-owner ((t (:foreground ,blue :weight bold))))
             (marginalia-size ((t (:foreground ,yellow :weight bold))))
             (marginalia-file-priv-no ((t (:foreground ,bg-3))))
             (marginalia-file-priv-dir ((t (:foreground ,blue :weight bold))))
             (marginalia-file-priv-link ((t (:foreground ,magenta :weight bold))))
             (marginalia-file-priv-read ((t (:foreground ,yellow :weight bold))))
             (marginalia-file-priv-write ((t (:foreground ,green :weight bold))))
             (marginalia-file-priv-exec ((t (:foreground ,cyan :weight bold))))
             (marginalia-file-priv-other ((t (:foreground ,fg-0 :weight bold))))
             (marginalia-file-priv-rare ((t (:foreground ,accent :weight bold))))
             (marginalia-keybinding ((t (:foreground ,white :weight bold :slant italic))))
             (marginalia-key ((t (:foreground ,white :weight bold))))
             (completions-annotations ((t (:foreground ,accent :slant italic))))
             (font-lock-negation-char-face ((t (:foreground ,red :weight bold))))
             (marginalia-archive ((t (:foreground ,accent :weight bold))))
             (marginalia-char ((t (:foreground ,cyan :weight bold))))
             (marginalia-documentation ((t (:foreground ,accent :slant italic))))
             (marginalia-file-name ((t (:foreground ,fg-0 :slant italic))))
             (marginalia-function ((t (:foreground ,blue))))
             (marginalia-installed ((t (:foreground ,green :weight bold))))
             (marginalia-lighter ((t (:foreground ,bg-3))))
             (marginalia-list ((t (:foreground ,yellow))))
             (marginalia-mode ((t (:foreground ,white :weight bold))))
             (marginalia-modified ((t (:foreground ,red :weight bold))))
             (marginalia-null ((t (:foreground ,bg-3))))
             (marginalia-number ((t (:foreground ,cyan :weight bold))))
             (marginalia-off ((t (:foreground ,red :weight bold))))
             (marginalia-on ((t (:foreground ,green :weight bold))))
             (marginalia-string ((t (:foreground ,yellow))))
             (marginalia-symbol ((t (:foreground ,yellow))))
             (marginalia-true ((t (:foreground ,green :weight bold))))
             (marginalia-type ((t (:foreground ,yellow :weight bold))))
             (marginalia-value ((t (:foreground ,white))))
             (marginalia-version ((t (:foreground ,green :weight bold))))
             (tab-bar ((t (:background ,bg-0 :foreground ,bg-3))))
             (tab-bar-tab ((t (:background ,bg-1 :foreground ,fg-0 :weight bold))))
             (tab-bar-tab-inactive ((t (:background ,bg-0 :foreground ,bg-3))))
             (tab-bar-tab-group-current ((t (:background ,bg-1))))
             (tab-bar-tab-group-inactive ((t (:background ,bg-0))))
             (ansi-color-black ((t (:foreground ,black :background ,black))))
             (ansi-color-red ((t (:foreground ,red :background ,red))))
             (ansi-color-green ((t (:foreground ,green :background ,green))))
             (ansi-color-yellow ((t (:foreground ,yellow :background ,yellow))))
             (ansi-color-blue ((t (:foreground ,blue :background ,blue))))
             (ansi-color-magenta ((t (:foreground ,magenta :background ,magenta))))
             (ansi-color-cyan ((t (:foreground ,cyan :background ,cyan))))
             (ansi-color-white ((t (:foreground ,white :background ,white))))
             (ansi-color-bright-black ((t (:foreground ,bg-2 :background ,bg-2))))
             (ansi-color-bright-red ((t (:foreground ,red :background ,red))))
             (ansi-color-bright-green ((t (:foreground ,green :background ,green))))
             (ansi-color-bright-yellow ((t (:foreground ,yellow :background ,yellow))))
             (ansi-color-bright-blue ((t (:foreground ,blue :background ,blue))))
             (ansi-color-bright-magenta ((t (:foreground ,magenta :background ,magenta))))
             (ansi-color-bright-cyan ((t (:foreground ,cyan :background ,cyan))))
             (ansi-color-bright-white ((t (:foreground ,white :background ,white)))))))
  (setq ansi-color-names-vector
    (vector black red green yellow blue magenta cyan white))
  (apply #'custom-theme-set-faces 'gruvsimple faces))

(provide-theme 'gruvsimple)

(provide 'gruvsimple-theme)
;;; gruvsimple-theme.el ends here
