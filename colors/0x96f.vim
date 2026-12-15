" 0x96f: matches the 0x96f macOS Terminal profile.
set background=dark
highlight clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = '0x96f'

let s:colors = {
      \ 'bg':       ['#262425', 235],
      \ 'fg':       ['#FCFCFA', 15],
      \ 'bright':   ['#FCFCFA', 15],
      \ 'selection':['#323847', 237],
      \ 'muted':    ['#545452', 240],
      \ 'subtle':   ['#858581', 241],
      \ 'blue':     ['#00CDE8', 44],
      \ 'lightblue':['#9DEAEF', 153],
      \ 'cyan':     ['#9DEAEF', 153],
      \ 'green':    ['#B3E03A', 149],
      \ 'purple':   ['#AE92E8', 140],
      \ 'lavender': ['#B0A3EB', 146],
      \ 'red':      ['#FF666D', 203],
      \ 'pink':     ['#FF7E83', 210],
      \ 'yellow':   ['#FFC738', 221],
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
