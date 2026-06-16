# gruvsimple

A standalone dark Emacs theme with Gruvbox-ish colors.

## Installation

### straight.el

```elisp
(use-package gruvsimple-theme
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

## License

GPL-3.0-or-later.
