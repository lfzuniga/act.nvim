" ACT syntax highlighting

if exists("b:current_syntax")
  finish
endif

" Declarations
syntax keyword actKeyword defproc defchan deftype defcell
syntax keyword actKeyword namespace template function macro interface refine

" Language constructs
syntax keyword actImport import export open
syntax keyword actSublanguage chp prs hse dataflow sizing spec
syntax keyword actKeyword methods
syntax keyword actKeyword else skip

" Built-in types
syntax keyword actType int bool chan enum
syntax keyword actType pint pbool preal ptype

" Boolean constants
syntax keyword actBoolean true false

" Numbers
syntax match actNumber /\<0[xX]\x\+\>/
syntax match actNumber /\<\d\+\>/
syntax match actFloat /\<\d\+\.\d\+\%([eE][+-]\?\d\+\)\?\>/

" Strings
syntax region actString start=/"/ skip=/\\./ end=/"/

" Comments
syntax keyword actTodo TODO FIXME XXX contained
syntax match actComment /\/\/.*/ contains=actTodo
syntax region actComment start=/\/\*/ end=/\*\// contains=actTodo

syntax match actDelimiter /:/
syntax match actDelimiter /->/
syntax match actDelimiter /=>/
syntax match actDelimiter /#>/

" Existing colorscheme groups
highlight default link actKeyword Keyword
highlight default link actType Type
highlight default link actBoolean Boolean
highlight default link actNumber Number
highlight default link actFloat Float
highlight default link actString String
highlight default link actComment Comment
highlight default link actTodo Todo
highlight default link actImport Include
highlight default link actSublanguage Structure
highlight default link actDelimiter Delimiter

let b:current_syntax = "act"
