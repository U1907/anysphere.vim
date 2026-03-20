" anysphere.vim
" A simple Vim port of the Neovim anysphere colorscheme for personal use
" source: https://github.com/dapovich/anysphere.nvim

if has("termguicolors")
  set termguicolors
endif

set background=dark
highlight clear

if exists("syntax_on")
  syntax reset
endif

let g:colors_name = "anysphere"

" Color palette
let s:fg = "#d6d6dd"
let s:bg = "#181818"
let s:white = "#eeeeee"
let s:gray = "#b3b3b3"
let s:gray2 = "#5b5b5b"
let s:gray3 = "#6d6d6d"
let s:darkblue = "#163761"
let s:yellow = "#ebc88d"
let s:magenta = "#e394dc"
let s:softblue = "#94c1fa"
let s:softblue2 = "#81a2be"
let s:orange = "#efb080"
let s:cyan = "#83d6c5"
let s:purple = "#aaa0fa"
let s:red = "#f75f5f"
let s:pink = "#ffc0cb"
let s:darkpink = "#ff008c"
let s:softpink = "#ce95b8"
let s:peanut = "#f5d5a4"
let s:darkgray = "#4b5261"
let s:palevioletred2 = "#ee799f"
let s:lightgray = "#9ca3b2"
let s:lightgray2 = "#939393"
let s:dawnblue = "#26292f"
let s:green = "#98c379"
let s:aqua = "#61afef"

function! s:hi(group, guifg, guibg, attr)
  let cmd = "hi " . a:group

  if a:guifg != ""
    let cmd .= " guifg=" . a:guifg
  endif

  if a:guibg != ""
    let cmd .= " guibg=" . a:guibg
  endif

  if a:attr != ""
    let cmd .= " gui=" . a:attr . " cterm=" . a:attr
  else
    let cmd .= " gui=NONE cterm=NONE"
  endif

  exec cmd
endfunction

" Basic groups
call s:hi("Normal", s:fg, s:bg, "")
call s:hi("NonText", s:darkgray, "NONE", "")
call s:hi("Comment", s:lightgray2, "NONE", "italic")
call s:hi("Constant", s:yellow, "NONE", "")
call s:hi("String", s:magenta, "NONE", "")
call s:hi("Character", s:fg, "NONE", "")
call s:hi("Number", s:yellow, "NONE", "")
call s:hi("Boolean", s:yellow, "NONE", "")
call s:hi("Float", s:yellow, "NONE", "")

call s:hi("Identifier", s:purple, "NONE", "")
call s:hi("Function", s:softblue, "NONE", "")

call s:hi("Statement", s:cyan, "NONE", "")
call s:hi("Conditional", s:cyan, "NONE", "")
call s:hi("Repeat", s:cyan, "NONE", "")
call s:hi("Label", s:orange, "NONE", "")
call s:hi("Operator", s:cyan, "NONE", "")
call s:hi("Keyword", s:cyan, "NONE", "")
call s:hi("Exception", s:cyan, "NONE", "")

call s:hi("PreProc", s:cyan, "NONE", "")
call s:hi("Include", s:cyan, "NONE", "")
call s:hi("Define", s:cyan, "NONE", "")
call s:hi("Macro", s:cyan, "NONE", "")
call s:hi("PreCondit", s:cyan, "NONE", "")

call s:hi("Type", s:orange, "NONE", "")
call s:hi("StorageClass", s:yellow, "NONE", "")
call s:hi("Structure", s:orange, "NONE", "")
call s:hi("Typedef", s:orange, "NONE", "")

call s:hi("Special", s:yellow, "NONE", "")
call s:hi("SpecialChar", s:yellow, "NONE", "")
call s:hi("Tag", s:cyan, "NONE", "")
call s:hi("Delimiter", s:fg, "NONE", "")
call s:hi("SpecialComment", s:yellow, "NONE", "")
call s:hi("Debug", s:fg, "NONE", "")

call s:hi("Underlined", s:green, "NONE", "underline")
call s:hi("Ignore", s:fg, "NONE", "")
call s:hi("Error", s:red, "NONE", "")
call s:hi("Todo", s:bg, s:yellow, "bold")

" UI
call s:hi("LineNr", s:gray2, "NONE", "")
call s:hi("Cursor", s:bg, s:fg, "")
call s:hi("CursorLine", "NONE", s:dawnblue, "")
call s:hi("CursorLineNr", s:fg, "NONE", "")
call s:hi("ColorColumn", "NONE", s:dawnblue, "")
call s:hi("ErrorMsg", s:red, "NONE", "")
call s:hi("ModeMsg", s:peanut, "NONE", "")
call s:hi("MoreMsg", s:peanut, "NONE", "")
call s:hi("Question", s:peanut, "NONE", "")
call s:hi("WarningMsg", s:peanut, "NONE", "")

call s:hi("CurSearch", s:bg, s:palevioletred2, "")
call s:hi("IncSearch", s:bg, s:palevioletred2, "")
call s:hi("Search", s:bg, s:palevioletred2, "")

call s:hi("SignColumn", "NONE", "NONE", "")
call s:hi("StatusLine", s:bg, s:softblue2, "bold")
call s:hi("StatusLineNC", s:lightgray, s:darkblue, "")
call s:hi("TabLine", s:fg, s:dawnblue, "NONE")
call s:hi("TabLineSel", s:bg, s:softblue2, "bold")
call s:hi("TabLineFill", "NONE", s:bg, "NONE")
call s:hi("VertSplit", s:darkgray, s:bg, "NONE")
call s:hi("Visual", "NONE", s:darkblue, "")

call s:hi("MatchParen", s:cyan, s:darkblue, "bold")
call s:hi("Directory", s:softpink, "NONE", "")
call s:hi("SpecialKey", s:pink, "NONE", "")
call s:hi("Title", s:yellow, "NONE", "bold")

" --- Standard Language Links (bridges Vim's regex syntax towards Tree-Sitter styles) ---

" C / C++
hi! link cFormat SpecialChar
hi! link cType Type
hi! link cppType Type
hi! link cStorageClass StorageClass
hi! link cStructure Structure
hi! link cConditional Conditional
hi! link cRepeat Repeat
hi! link cStatement Statement
hi! link cOperator Operator
hi! link cConstant Constant
hi! link cLabel Label
hi! link cPreProc PreProc
hi! link cInclude Include
hi! link cDefine Define
hi! link cFunction Function
hi! link cppModifier Keyword
hi! link cppAccess Keyword

" Go
hi! link goDeclaration Keyword
hi! link goBuiltins Function
hi! link goType Type
hi! link goSignedInts Type
hi! link goUnsignedInts Type
hi! link goFloats Type
hi! link goComplexes Type
hi! link goFunctionCall Function
hi! link goMethodCall Function
hi! link goOperator Operator
hi! link goVarDefs Identifier
hi! link goVarAssign Identifier
hi! link goStruct StorageClass
hi! link goStructDef StorageClass

" Python
hi! link pythonStatement Statement
hi! link pythonFunction Function
hi! link pythonInclude Include
hi! link pythonConditional Conditional
hi! link pythonRepeat Repeat
hi! link pythonOperator Operator
hi! link pythonException Exception
hi! link pythonDecorator Define
hi! link pythonDecoratorName Function
hi! link pythonString String
hi! link pythonNumber Number
hi! link pythonBoolean Boolean
hi! link pythonBuiltin Function

" Typescript & TSX Specific tweaks 
hi! link typescriptImport Include
hi! link typescriptExport Include
hi! link typescriptVariable StorageClass
hi! link typescriptType Type
hi! link typescriptNull Constant
hi! link typescriptBoolean Boolean
hi! link typescriptFuncCall Function
hi! link typescriptIdentifier Identifier

hi! link tsxTagName Keyword        
hi! link tsxComponentName Type    
hi! link tsxCloseComponentName Type
hi! link tsxCloseString Delimiter
hi! link tsxCloseTag Delimiter
hi! link tsxAttributeBraces Delimiter
hi! link tsxEqual Operator
hi! link tsxAttrib Identifier

" Clean up functions
delfunction s:hi
