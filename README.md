# vim_themes

Custom Vim color schemes.

## GitHub Soft Dark

This dark colorscheme matches the GitHub Soft Dark macOS Terminal profile. It
supports true color and 256-color terminals.

Copy the colorscheme into Vim's colors directory:

```sh
mkdir -p ~/.vim/colors
cp colors/github-soft-dark.vim ~/.vim/colors/
```

Add the following to `~/.vimrc`:

```vim
syntax on
if exists('+termguicolors')
  set termguicolors
endif
colorscheme github-soft-dark
highlight Normal guibg=NONE ctermbg=NONE
```

Enable `termguicolors` only if your terminal supports true color. Without it,
the colorscheme uses its 256-color fallback.
