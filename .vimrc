colorscheme habamax

set undofile
let m_undodir=expand('$HOME/.vim/undodir/')

syntax enable
set relativenumber
set autoindent
set cursorline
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
filetype plugin on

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
