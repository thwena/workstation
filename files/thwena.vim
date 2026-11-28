" =============================================================================
" Thwena Vim Theme
" =============================================================================

hi clear

if exists("syntax_on")
    syntax reset
endif

let g:colors_name = "thwena"

" =============================================================================
" Editor
" =============================================================================

hi Normal         guifg=#D8DEE9 guibg=#171B22 ctermfg=252 ctermbg=234
hi NormalNC       guifg=#D8DEE9 guibg=#171B22

hi CursorLine     guibg=#1F2632
hi CursorColumn   guibg=#1F2632

hi ColorColumn    guibg=#202833

hi LineNr         guifg=#5A6575
hi CursorLineNr   guifg=#8BE9FD gui=bold

hi SignColumn     guibg=#171B22

hi VertSplit      guifg=#2B3442 guibg=#171B22

hi StatusLine     guifg=#D8DEE9 guibg=#242D3B gui=bold
hi StatusLineNC   guifg=#6B778C guibg=#171B22

hi Visual         guibg=#2C3645

hi Search         guifg=#171B22 guibg=#FFD166
hi IncSearch      guifg=#171B22 guibg=#FFB454 gui=bold

hi MatchParen     guifg=#FF6B6B gui=bold

" =============================================================================
" Syntax
" =============================================================================

hi Comment        guifg=#6B778C gui=italic

hi Constant       guifg=#FFB454
hi String         guifg=#8CE99A
hi Character      guifg=#8CE99A
hi Number         guifg=#FFB454
hi Boolean        guifg=#FFB454
hi Float          guifg=#FFB454

hi Identifier     guifg=#6BCBFF
hi Function       guifg=#6BCBFF gui=bold

hi Statement      guifg=#C792EA gui=bold
hi Conditional    guifg=#C792EA gui=bold
hi Repeat         guifg=#C792EA gui=bold
hi Label          guifg=#C792EA
hi Keyword        guifg=#C792EA gui=bold
hi Exception      guifg=#C792EA

hi PreProc        guifg=#82AAFF
hi Include        guifg=#82AAFF
hi Define         guifg=#82AAFF
hi Macro          guifg=#82AAFF

hi Type           guifg=#63E6BE gui=bold
hi StorageClass   guifg=#63E6BE
hi Structure      guifg=#63E6BE
hi Typedef        guifg=#63E6BE

hi Special        guifg=#FFD166
hi SpecialChar    guifg=#FFD166

hi Todo           guifg=#171B22 guibg=#FFD166 gui=bold

hi Error          guifg=#FF6B6B gui=bold
hi ErrorMsg       guifg=#FF6B6B gui=bold

hi Directory      guifg=#6BCBFF
hi Title          guifg=#C792EA gui=bold

hi Pmenu          guifg=#D8DEE9 guibg=#242D3B
hi PmenuSel       guifg=#171B22 guibg=#6BCBFF gui=bold

hi Folded         guifg=#7F8A9A guibg=#202833
hi FoldColumn     guifg=#5A6575 guibg=#171B22

hi DiffAdd        guibg=#16351F
hi DiffChange     guibg=#2D2B17
hi DiffDelete     guibg=#3B1D1D
hi DiffText       guibg=#2B4C70

hi NonText        guifg=#3E4755
hi Whitespace     guifg=#3E4755
