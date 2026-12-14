" General settings
"

colorscheme slate
filetype on
filetype plugin on
highlight Comment ctermfg=5
highlight Search ctermfg=0
highlight StatusLine ctermfg=59
" let g:limelight_conceal_ctermfg=8
let mapleader=' '
set colorcolumn=80
set encoding=utf-8
set ignorecase
set mouse=a
set number relativenumber
set scrolloff=8
set smartcase
set splitbelow splitright
syntax on

"
" Functions
"

function CountWords()
	!wc "%"
endfunction
function MarkdownMakeHeader()
	map ,qMarkdownMakeHeader I#<Esc>
	norm ,qMarkdownMakeHeader
endfunction

"
" Commands
"

" command! Addressbook n ~/.local/share/abook/addressbook
command! Q q
" command! Vf Vifm
" command! Vifmrc n ~/Downloads/Code/MyFiles/.config/vifm/vifmrc
" command! Vimrc n ~/Downloads/Code/MyFiles/.config/nvim/init.vim
command! W w
command! WQ wq
command! Wq wq
" command! Zprofile n ~/Downloads/Code/MyFiles/.zprofile
" command! Zshrc n ~/Downloads/Code/MyFiles/.zshrc
command! WC call CountWords()
command! P !pdflatex "%"
command! M !cd ..&&make

"
" Mappings
"

nnoremap <C-p> :GFiles<CR>
nnoremap <C-w><C-h> :vertical resize -2<CR>
nnoremap <C-w><C-j> :resize -2<CR>
nnoremap <C-w><C-k> :resize +2<CR>
nnoremap <C-w><C-l> :vertical resize +2<CR>
nnoremap <C-w>t :tabedit %<CR>
nnoremap <Leader>a :n ~/Downloads/Code/MyFiles/.config/nvim/init.vim<CR>:cd ~/Downloads/Code/MyFiles/.config<CR>
" nnoremap <Leader>c :cd ~/Downloads/Code/MyFiles/.config<CR>
nnoremap <Leader>d :setlocal spell! spelllang=de_de<CR>
nnoremap <Leader>e :setlocal spell! spelllang=en_us<CR>
" nnoremap <Leader>f :setlocal spell! spelllang=fr<CR>
" nnoremap <Leader>h :cd ~/.<CR>
nnoremap <Leader>p :Files<CR>
" nnoremap <Leader>s :cd /<CR>
" nnoremap <Leader>t :Tags<CR>
nnoremap Y y$
nnoremap gn :nohlsearch<CR>
noremap <C-h> <C-w>h
noremap <C-j> <C-w>j
noremap <C-k> <C-w>k
noremap <C-l> <C-w>l
vnoremap < <gv
vnoremap > >gv
" vnoremap S :sort<CR>gv
xnoremap J :move '<+1<CR>gv-gv
xnoremap K :move '<-2<CR>gv-gv

"
" Auto commands
"

" autocmd Filetype vimwiki !pandoc -t ms -o %.pdf %
" autocmd BufWritePost *.ms !groff -t -m ms % -T pdf > %.pdf
" autocmd BufWritePost *gv !dot -Tpdf % -o %.pdf
" autocmd BufWritePost *init.vim source ~/.config/nvim/init.vim
" autocmd BufWritePost *sh !shellcheck %
autocmd BufWritePre * %s/\s\+$//e
" autocmd Filetype markdown !pandoc -t ms -o %.pdf %
" autocmd Filetype sh !shellcheck %
autocmd InsertEnter * norm zz

"
" Status Line
"

highlight StatusLine ctermfg=59
set statusline+=%=
set statusline+=\ %F
set statusline+=\ %M
set statusline+=\ %l/%L:%c
set statusline+=\ %p%%
set statusline+=\ %r
set statusline+=\ %y
set statusline+=\ [%n]
set statusline=

"
" Plugging
"

call plug#begin()
"
"
" " Plug 'jremmen/vim-ripgrep'
" " Plug 'kovetskiy/sxhkd-vim'
" " Plug 'preservim/nerdtree'
" " Plug 'scrooloose/syntastic'
" " Plug 'vim/killersheep'
" " Plug 'ThePrimeagen/vim-be-good', {'do': './install.sh'}
" " Plug 'mattn/emmet-vim'
" Plug 'vifm/vifm.vim'
" Plug 'alvan/vim-closetag'
" -- I know these are usefull, but I don't use them.
" Plug 'easymotion/vim-easymotion'
" Plug 'junegunn/goyo.vim'
" Plug 'junegunn/limelight.vim'
" Plug 'mattn/calendar-vim'
" -- this destroyes everything
" Plug 'neoclide/coc.nvim', {'branch': 'release'}



Plug 'airblade/vim-gitgutter'
Plug 'dhruvasagar/vim-table-mode'
Plug 'junegunn/fzf.vim',
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-surround'
Plug 'vimwiki/vimwiki'
Plug 'rust-lang/rust.vim'

call plug#end()

"
" Plugging settings
"

" coc

" set nocompatible

" use TAB to navigate between etries in Competion Tables
" inoremap <silent><expr> <TAB>
"       \ pumvisible() ? coc#pum#confirm() :
"       \ "\<TAB>"
" inoremap <expr><S-TAB> pumvisible() ? "\<C-p>" : "\<C-h>"

" Goyo/limelight

" autocmd User GoyoEnter nested call <SID>goyo_enter()
" autocmd User GoyoLeave nested call <SID>goyo_leave()

" function! s:goyo_enter()
"   	set noshowmode
"   	set noshowcmd
"   	set scrolloff=999
"   	highlight Comment ctermfg=4
"   	Limelight
" endfunction

" function! s:goyo_leave()
"   	set showmode
"   	set showcmd
"   	set scrolloff=5
"   	Limelight!
"   	highlight Comment ctermfg=5
" endfunction

" Easymotion

" map <Leader><Leader> <Plug>(easymotion-prefix)

" Vimwiki

let wiki_1 = {}
let wiki_1.path = '~/Downloads/Studium/vimwiki'
let wiki_1.index = 'main'
let g:vimwiki_list = [wiki_1]
nnoremap <Leader>ww :VimwikiIndex<CR>:cd ~/Downloads/vimwiki<CR>

"
" Second Settings
"

highlight Comment ctermfg=5
highlight Search ctermfg=0
