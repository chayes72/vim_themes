" GitHub Soft Dark: matches the GitHub Soft Dark terminal profile.
set background=dark
highlight clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'github-soft-dark'

let s:colors = {
      \ 'bg':       ['#22272E', 235],
      \ 'fg':       ['#ADBAC7', 250],
      \ 'bright':   ['#CDD9E5', 253],
      \ 'selection':['#444C56', 239],
      \ 'muted':    ['#636E7B', 242],
      \ 'subtle':   ['#909DAB', 247],
      \ 'blue':     ['#539BF5', 69],
      \ 'lightblue':['#6CB6FF', 75],
      \ 'cyan':     ['#56D4DD', 80],
      \ 'green':    ['#6BC46D', 77],
      \ 'purple':   ['#B083F0', 141],
      \ 'lavender': ['#DCBDFB', 183],
      \ 'red':      ['#F47067', 203],
      \ 'pink':     ['#FF938A', 210],
      \ 'yellow':   ['#DAAA3F', 179],
      \ 'none':     ['NONE', 'NONE']
      \ }

function! s:hi(group, fg, bg, style) abort
  let l:fg = s:colors[a:fg]
  let l:bg = s:colors[a:bg]
  execute printf('highlight %s guifg=%s guibg=%s gui=%s ctermfg=%s ctermbg=%s cterm=%s',
        \ a:group, l:fg[0], l:bg[0], a:style, l:fg[1], l:bg[1], a:style)
endfunction

call s:hi('Normal',       'fg',        'bg',        'NONE')
call s:hi('NormalFloat',  'fg',        'selection', 'NONE')
call s:hi('Cursor',       'bg',        'fg',        'NONE')
call s:hi('CursorLine',   'none',      'selection', 'NONE')
call s:hi('CursorColumn', 'none',      'selection', 'NONE')
call s:hi('ColorColumn',  'none',      'selection', 'NONE')
call s:hi('LineNr',       'muted',     'bg',        'NONE')
call s:hi('CursorLineNr', 'lightblue', 'selection', 'bold')
call s:hi('SignColumn',   'muted',     'bg',        'NONE')
call s:hi('FoldColumn',   'subtle',    'bg',        'NONE')
call s:hi('Folded',       'subtle',    'selection', 'NONE')
call s:hi('VertSplit',    'muted',     'bg',        'NONE')
call s:hi('WinSeparator', 'muted',     'bg',        'NONE')
call s:hi('StatusLine',   'bright',    'selection', 'bold')
call s:hi('StatusLineNC', 'subtle',    'selection', 'NONE')
call s:hi('TabLine',      'subtle',    'selection', 'NONE')
call s:hi('TabLineFill',  'subtle',    'selection', 'NONE')
call s:hi('TabLineSel',   'bright',    'bg',        'bold')
call s:hi('Pmenu',        'fg',        'selection', 'NONE')
call s:hi('PmenuSel',     'bg',        'lightblue', 'NONE')
call s:hi('PmenuSbar',    'none',      'selection', 'NONE')
call s:hi('PmenuThumb',   'none',      'subtle',    'NONE')
call s:hi('Visual',       'none',      'selection', 'NONE')
call s:hi('Search',       'bg',        'yellow',    'NONE')
call s:hi('IncSearch',    'bg',        'lightblue', 'bold')
call s:hi('CurSearch',    'bg',        'lightblue', 'bold')
call s:hi('MatchParen',   'bright',    'selection', 'bold')
call s:hi('NonText',      'muted',     'bg',        'NONE')
call s:hi('SpecialKey',   'muted',     'bg',        'NONE')
call s:hi('EndOfBuffer',  'muted',     'bg',        'NONE')
call s:hi('Directory',    'lightblue', 'none',      'bold')
call s:hi('Title',        'bright',    'none',      'bold')
call s:hi('Question',     'green',     'none',      'bold')
call s:hi('MoreMsg',      'green',     'none',      'NONE')
call s:hi('ModeMsg',      'bright',    'none',      'bold')
call s:hi('WarningMsg',   'yellow',    'none',      'bold')
call s:hi('ErrorMsg',     'pink',      'none',      'bold')
call s:hi('WildMenu',     'bg',        'lightblue', 'NONE')

call s:hi('Comment',      'subtle',    'none',      'italic')
call s:hi('Constant',     'lightblue', 'none',      'NONE')
call s:hi('String',       'green',     'none',      'NONE')
call s:hi('Character',    'green',     'none',      'NONE')
call s:hi('Number',       'lightblue', 'none',      'NONE')
call s:hi('Boolean',      'lightblue', 'none',      'NONE')
call s:hi('Float',        'lightblue', 'none',      'NONE')
call s:hi('Identifier',   'fg',        'none',      'NONE')
call s:hi('Function',     'lavender',  'none',      'NONE')
call s:hi('Statement',    'red',       'none',      'NONE')
call s:hi('Operator',     'red',       'none',      'NONE')
call s:hi('PreProc',      'purple',    'none',      'NONE')
call s:hi('Type',         'yellow',    'none',      'NONE')
call s:hi('Special',      'cyan',      'none',      'NONE')
call s:hi('Underlined',   'lightblue', 'none',      'underline')
call s:hi('Ignore',       'muted',     'none',      'NONE')
call s:hi('Error',        'pink',      'none',      'bold')
call s:hi('Todo',         'yellow',    'selection', 'bold')

call s:hi('DiffAdd',      'green',     'selection', 'NONE')
call s:hi('DiffChange',   'lightblue', 'selection', 'NONE')
call s:hi('DiffDelete',   'red',       'selection', 'NONE')
call s:hi('DiffText',     'bright',    'selection', 'bold')
call s:hi('SpellBad',     'red',       'none',      'underline')
call s:hi('SpellCap',     'yellow',    'none',      'underline')
call s:hi('SpellLocal',   'cyan',      'none',      'underline')
call s:hi('SpellRare',    'lavender',  'none',      'underline')

highlight! link DiagnosticError Error
highlight! link DiagnosticWarn WarningMsg
highlight! link DiagnosticInfo Directory
highlight! link DiagnosticHint Special

delfunction s:hi
unlet s:colors
