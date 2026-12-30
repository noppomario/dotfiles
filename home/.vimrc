" ~/.vimrc

" ----- Basics -----
syntax enable
set number
"set relativenumber
"set cursorline
set expandtab
set tabstop=4
set shiftwidth=4
set autoindent
set smartindent
set ignorecase
set smartcase
set hlsearch
set incsearch
set showmatch
set history=500
set clipboard=unnamedplus       " Share the system clipboard
set backspace=indent,eol,start
"set mouse=a
set encoding=utf-8
set fileformats=unix,dos,mac

" ----- Display -----
set wrap
set linebreak
set showcmd
set wildmenu
set ruler
"set colorcolumn=80

" ----- Bell -----
set noerrorbells
"set visualbell

" ----- Color scheme -----
"colorscheme desert

" ----- File types -----
filetype plugin indent on

" ----- Visible whitespace -----
set list
set listchars=tab:»-,trail:·,extends:>,precedes:<

" ----- No backup or swap files -----
set nobackup
set noswapfile
set nowritebackup

" ----- Shortcuts -----
inoremap jj <ESC>

nnoremap <C-s> :w<CR>
inoremap <C-s> <ESC>:w<CR>a

" Clear the search highlight
nnoremap <ESC><ESC> :nohlsearch<CR>

nnoremap <C-J> <C-W>j
nnoremap <C-K> <C-W>k
nnoremap <C-H> <C-W>h
nnoremap <C-L> <C-W>l

nnoremap <C-p> :Files<CR>

nnoremap <C-b> :Buffers<CR>

" Netrw: open files in the previous window
let g:netrw_browse_split=4
let g:netrw_banner=0

" ----- Plugins -----
call plug#begin('~/.vim/plugged')

Plug 'preservim/nerdtree'

Plug 'vim-airline/vim-airline'

Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'

Plug 'tomasiser/vim-code-dark'

call plug#end()

nnoremap <silent><C-n> :NERDTreeToggle<CR>

colorscheme codedark
"set background=dark
"highlight Normal ctermbg=NONE guibg=NONE

