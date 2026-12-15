# vim_themes

Custom Vim color schemes.

## Available color schemes

- `0x96f` matches the 0x96f macOS Terminal profile.
- `dark-2026` matches the Dark 2026 macOS Terminal profile.
- `github-soft-dark` matches the GitHub Soft Dark macOS Terminal profile.

All schemes support true color and 256-color terminals.

Copy the colorscheme into Vim's colors directory:

```sh
mkdir -p ~/.vim/colors
cp colors/github-soft-dark.vim ~/.vim/colors/
```

Copy the matching file for another scheme, such as `colors/0x96f.vim` or
`colors/dark-2026.vim`, if you want to use that one instead.

Add the following to `~/.vimrc`, replacing `github-soft-dark` with the scheme
you installed:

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
