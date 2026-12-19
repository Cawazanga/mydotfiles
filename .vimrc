syntax on
set hidden 
 

call plug#begin('~/.vim/plugged')

Plug 'Airbus5717/c3.vim'
Plug 'bmeneg/coc-perl'
Plug 'mg979/vim-visual-multi', {'branch': 'master'}
Plug 'preservim/nerdtree'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'morhetz/gruvbox'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'jiangmiao/auto-pairs'
Plug 'yggdroot/indentline'
Plug 'preservim/nerdcommenter'
Plug 'ryanoasis/vim-devicons'
Plug 'jistr/vim-nerdtree-tabs'
Plug 'lluchs/vim-wren'
Plug 'sheerun/vim-polyglot'
Plug 'ziglang/zig.vim'

call plug#end()
" Use F2 to toggle NERDTree
nnoremap <F2> :NERDTreeToggle<CR>

" OR use Ctrl+n to toggle NERDTree
nnoremap <C-n> :NERDTreeToggle<CR>
" Use Ctrl+f to locate the current file in the file tree
nnoremap <C-f> :NERDTreeFind<CR>
let g:NERDTreeCustomOpenArgs = {'file': {'where': 'p', 'keepwindow': 1}}
set termguicolors
set background=light
let g:gruvbox_contrast_light='hard'
let g:gruvbox_material_background = 'material'

" let g:airline_powerline_fonts = 1

" let g:airline_left_sep = ''
" let g:airline_right_sep = ''
" let g:airline_left_sep = ''
" let g:airline_right_sep = ''

if 0

let g:indentLine_setColors = 1
let g:indentLine_defaultGroup = 'SpecialKey'
autocmd ColorScheme * highlight IndentGuidesEven ctermfg=239 guifg=#3a3a3a
autocmd ColorScheme * highlight IndentGuidesOdd ctermfg=239 guifg=#3a3a3a

set conceallevel=2
let g:indentLine_concealcursor = 'inc'
let g:indentLine_conceallevel = 2
let g:indentLine_char = '.'

endif


inoremap <expr> <TAB> coc#pum#visible() ? coc#pum#next(1) : "\<TAB>"
inoremap <expr> <S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"

inoremap <expr> <cr> coc#pum#visible() ? coc#pum#confirm() : "\<CR>"


syntax on
filetype plugin indent on
set tabstop=4
set shiftwidth=4
set expandtab
set guioptions-=m
set guioptions-=T
"set noesckeys
set relativenumber
set number
set ignorecase
set smartcase
set incsearch
set cinoptions=l1
set modeline
set iminsert=0
set imsearch=0
set autoindent
"set autochdir
"colorscheme gruvbox

set background=dark
colorscheme slate

let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#show_buffers = 1
let g:airline#extensions#tabline#show_tabs = 0
let g:airline#extensions#tabline#buffer_nr_show = 1
let g:airline#extensions#tabline#formatter = 'unique_tail'

set keyprotocol=ghostty:kitty
set showtabline=2

nnoremap <silent> <M-1> :b1<CR>
nnoremap <silent> <M-2> :b2<CR>
nnoremap <silent> <M-3> :b3<CR>
nnoremap <silent> <M-4> :b4<CR>
nnoremap <silent> <M-5> :b5<CR>
nnoremap <silent> <M-6> :b6<CR>
nnoremap <silent> <M-7> :b7<CR>
nnoremap <silent> <M-8> :b8<CR>
nnoremap <silent> <M-9> :b9<CR>

nnoremap <Tab> :bnext<CR>
nnoremap <S-Tab> :bprevious<CR>

inoremap <A-D> <Esc>

autocmd BufEnter * if &filetype == "go" | setlocal noexpandtab
autocmd BufNewFile,BufRead ?\+.c3 setf c

map gf :e <cfile><CR>
"map <leader>D :execute 'normal! a' . strftime('(%Y%m%d-%H%M%S)')<CR>
map <leader>D :execute 'normal! a' . system('date -u "+(%Y%m%d-%H%M%S)"')<CR>

"my functions
function! Gb(args) abort

	let l:parts = split(a:args)
	let l:arg1 = l:parts[0]
	let l:arg2 = l:parts[1]

	if l:arg1 ==# 'ct'
 
		if l:arg2 ==# 'hw'
			let l:lines = [
			\ '#include <stdio.h>',
			\ 'int main() {',
			\ '    printf("Hello, world");',
			\ '}',
			\ ]
		elseif l:arg2 ==# 'bp'
			let l:lines = [
			\ 'int main() {',
			\ '    return 0;',
			\ '}',
			\ ]
		elseif l:arg2 ==# 'ep' 
			let l:lines = [
			\ '#include <stdio.h>',
			\ '#include <stdlib.h>',
			\ '#include <stdbool.h>',
			\ ' ',
			\ 'int main() {',
			\ '    return 0;',
			\ '}',
			\ ]
		else
			echo 'err gb: not found template' . a:arg2 . '.'
			let l:lines = [' ']
			return
		endif
	elseif l:arg1 ==# 'jt'
		if l:arg2 ==# 'bp'
			let l:lines = [
			\ 'public class Main {',
			\ '    static public void main(String[] args) {',
			\ '		   \\ Your program',
			\ '    }',
			\ '}',
			\ ]
        endif
    elseif l:arg1 ==# 'nt'
        if l:arg2 ==# 'bp'
            let l:lines = [
            \ 'import std/os',
            \ '',
            \ 'proc',
            \ '    main() =',
            \ '',
            \ 'when isMainModule: main()',
            \ ]
        endif
    else
		echo 'err gb: not found template pack' . a:arg2 . '.'
		let l:lines = [' ']
		return
	endif
	

	call append(line('.'), l:lines)
endfunction

function! ToggleAirlineTabline() abort
  if &showtabline == 2
	set showtabline=0
	echo "Airline tabline hidden"
  else
	set showtabline=2
	echo "Airline tabline shown"
  endif
endfunction

function! TestForAlt() abort
	echo "Alt work!!!"
endfunction

function! TerminalCommand(args) abort
	let r = system(a:args)
	echo r
endfunction

function! TerminalCommandForShorcut() abort
	let b = input('==>')
	let r = system(b)
	echo r
endfunction

function! OpenTabFromName() abort
    execute "edit " .. input('==>')
endfunction

function! HelpOwnCommand() abort
    echo 'Helpc'
    echo 'Tab: '
    echo 'C-t.C-q === :bd! express exit from tab'
    echo 'C-t.C-d === :bd exit from tab'
    echo 'C-t.C-s === :w.:bd save and exit from tab'
    echo 'C-t.C-e === open empty tab'
    echo 'Shell: '
    echo 'M-c === input command shell'
    echo 'M-z === Test for alt'
    echo 'M-w === exit to normal mode in terminal'
    echo 'M-t === input name file for open new tab'
    
endfunction

function! RCThemeMode () abort

" my config syn .. begin
syntax enable

highlight clear
if exists("syntax_on")
  syntax reset
endif

highlight Normal ctermfg=NONE ctermbg=NONE guifg=NONE guibg=NONE

highlight Comment ctermfg=1 cterm=NONE guifg=#8f8f8f gui=NONE

highlight Keyword     ctermfg=2 guifg=#ffbf00
highlight Statement   ctermfg=2 guifg=#ffbf00
highlight Conditional ctermfg=2 guifg=#ffbf00
highlight Repeat      ctermfg=2 guifg=#ffbf00

highlight Constant ctermfg=3 guifg=#ffbf00
highlight Type     ctermfg=3 guifg=#ffbf00
highlight Boolean  ctermfg=3 guifg=#ffbf00
highlight Number   ctermfg=3 guifg=#0000bb
highlight Function ctermfg=9 guifg=#bfbfbf
highlight Operator ctermfg=9 guifg=#a00911

highlight link Identifier Normal
highlight link PreProc    Normal
highlight link Special    Normal
"my config syn .. end

endfunction

"my commands
command! Q q!
command! -nargs=* Gb call Gb(<q-args>)

command! -nargs=* CC call TerminalCommand(<q-args>)
command! CCfc call TerminalCommandForShorcut()
command! HOC call HelpOwnCommand()

command! TFA call TestForAlt()
command! -nargs=* OTFN call OpenTabFromName()
command! ATT call ToggleAirlineTabline()

command! RCTM call RCThemeMode()
" inoremap <expr> ? col('.') == 1 <bar><bar> getline('.')[col('.')-2] =~ '\s' ? "\<Esc>" : "?"
" vnoremap ? <Esc>
" nnoremap <C-h><Esc> :ATT<CR>
nnoremap <C-t><C-d> :bd<CR>
nnoremap <C-t><C-q> :bd!<CR>
nnoremap <C-t><C-e> :tabnew<CR>
nnoremap <silent> <C-t><C-s> :w <Bar> bd<CR>
nnoremap <M-z> :TFA<CR>
nnoremap <M-c> :CCfc<CR>
nnoremap <M-t> :OTFN<CR>
nnoremap <M-h> :HOC<CR>
tnoremap <M-w> <C-\><C-n>

nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)
