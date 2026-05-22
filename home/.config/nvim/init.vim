" ~/.config/nvim/init.vim

" --- General ---
set number relativenumber
set cursorline
set scrolloff=8
set sidescrolloff=8
set wrap
set linebreak
set showmatch
set hidden
set updatetime=300
set timeoutlen=500
set signcolumn=yes

" --- Indentation ---
set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set smartindent
set autoindent

" --- Search ---
set ignorecase
set smartcase
set incsearch
set hlsearch
nnoremap <Esc> :noh<CR><Esc>

" --- Clipboard ---
set clipboard=unnamedplus

" --- Mouse ---
set mouse=a

" --- Colors ---
set termguicolors
try
  colorscheme desert
catch
  colorscheme default
endtry

" --- Key mappings ---
let mapleader = " "

" Window navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Buffer navigation
nnoremap <Leader>bn :bnext<CR>
nnoremap <Leader>bp :bprev<CR>
nnoremap <Leader>bd :bdelete<CR>

" Quick save / quit
nnoremap <Leader>w :w<CR>
nnoremap <Leader>q :q<CR>
nnoremap <Leader>Q :qa!<CR>

" --- File type settings ---
autocmd FileType yaml setlocal ts=2 sw=2 sts=2 expandtab
autocmd FileType json setlocal ts=2 sw=2 sts=2 expandtab
autocmd FileType sh   setlocal ts=2 sw=2 sts=2 expandtab

" --- Backup / swap ---
set backupdir=~/.local/share/nvim/backup//
set directory=~/.local/share/nvim/swap//
set undodir=~/.local/share/nvim/undo//
set undofile
