" ACT syntax highlighting

if exists("b:current_syntax")
  finish
endif

" Definitions
syntax keyword actKeyword defproc defchan deftype defcell

" Built-in types
syntax keyword actType int bool chan enum
syntax keyword actType pint pbool preal ptype

" Numbers
syntax match actNumber /\<\d\+\>/

" Comments
syntax match actComment "//.*"
syntax region actComment start="/\*" end="\*/"

" Inherit colors from the active colorscheme
highlight default link actKeyword Keyword
highlight default link actType Type
highlight default link actNumber Number
highlight default link actComment Comment

let b:current_syntax = "act"
