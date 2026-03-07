set undofile
let m_undodir=expand('$HOME/.vim/undodir/')

syntax on

set nojoinspaces
set ruler
set relativenumber
set autoread
set display=lastline 
set autoindent
set nocursorline
set shiftwidth=2
set tabstop=2
set softtabstop=2
set smarttab
set smartcase
set nohlsearch
set termguicolors
set incsearch
set nu
set scrolloff=10
set clipboard=unnamedplus
set nocompatible
set timeoutlen=300
set noswapfile
set splitright
set showcmd
set nostartofline
set history=10000
set mouse=a
set noshowmode
set breakindent
set updatetime=250
set nolist

filetype plugin on
filetype on

" fuzzy finding
set path+=**

" show path for multiple same files
set wildmenu

set laststatus=2
set statusline+=BUFF:\ %n\ %F\ %h%w%m%r\ %=\ FT:\ %Y\ \ \ %l,%c\ \ %p%%\ 

if !isdirectory(m_undodir)
  call mkdir(m_undodir, "p")
endif

let &undodir=m_undodir

let g:mapleader = " "
let maplocalleader = " "

nnoremap <leader>ff :find<space>
nnoremap <leader>pv :Ex<CR>
nnoremap <leader>jj :wq<CR>
nnoremap <leader>bs :buffers<CR>
nnoremap <leader>sp :%s/

" window creation management
nnoremap <leader>wl <C-w>v
nnoremap <leader>wb <C-w>s
nnoremap <leader>wo <C-w>o

" window movement
nnoremap <leader>l <C-w>l
nnoremap <leader>h <C-w>h
nnoremap <leader>k <C-w>k
nnoremap <leader>j <C-w>j

vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

" When searching for terms, keep cursor in the middle of the editor
nnoremap <n> nzzzv
nnoremap <N> Nzzzv

nnoremap <Esc> :nohlsearch<CR>

" Disable arrow keys in normal mode
nnoremap <left> :echo "Use h to move!!"<CR>
nnoremap <right> :echo "Use l to move!!"<CR>
nnoremap <up> :echo "Use k to move!!"<CR>
nnoremap <down> :echo "Use j to move!!"<CR>

" custom colorscheme
colorscheme habamax
