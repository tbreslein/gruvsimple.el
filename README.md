# gruvsimple

A standalone dark Emacs theme with Gruvbox-ish colors.

## Installation

### straight.el

```elisp
(use-package gruvsimple
  :straight (:host codeberg :repo "tbreslein/gruvsimple"
             :files ("gruvsimple-theme.el"))
  :demand t
  :config
  (load-theme 'gruvsimple t))
```

### Manual

```elisp
(add-to-list 'custom-theme-load-path "/path/to/gruvsimple")
(load-theme 'gruvsimple t)
```

## Notes

- This theme is standalone; it does not depend on `modus-themes`.
- Loading a theme disables other active themes automatically.

## License

GPL-3.0-or-later.
