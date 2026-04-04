"==========================================
" Mini Vimrc
" Based on wklken/vim-for-server
"==========================================

" --- 基础设置 ---
let mapleader = ','
let g:mapleader = ','
set encoding=utf-8
set fileencodings=ucs-bom,utf-8,cp936,gb18030,big5,euc-jp,euc-kr,latin1
set fileformats=unix,dos,mac
set nocompatible
set history=2000
set backspace=indent,eol,start  " 确保退格键在所有模式下都能正常使用
set autoread                    " 文件在外部被修改时自动读取
set mouse=a                     " 启用鼠标支持
set hidden                      " 允许在未保存时切换 buffer
set ttyfast                     " 平滑滚动
set lazyredraw                  " 优化宏执行速度
set shortmess=atI
set magic
set title
set tm=500

" --- 视觉与反馈 ---
syntax on
set number
set cursorline
set ruler
set nowrap
set showcmd
set showmode
set showmatch
set matchtime=2
set visualbell t_vb=            " 关闭响铃
set scrolloff=7
set signcolumn=yes              " 固定侧边栏，防止界面左右抖动

if has('termguicolors')
    set termguicolors           " 开启真彩色支持
endif

colorscheme desert              " 设置 desert 主题

" --- 现代/高级设置 ---
if has('patch-9.0.0640')
    set smoothscroll            " 平滑滚动长行 (Vim 9.0+)
endif

set undofile                    " 开启持久化撤销
set undodir=~/.vim/undo         " 统一存放撤销文件，不乱放
set splitright                  " vsplit 向右开
set splitbelow                  " split 向下开
set virtualedit=block           " 视觉块模式下光标可以移动到无文字区域
set diffopt+=vertical           " vimdiff 默认垂直对比
set formatoptions-=cro          " 敲回车时不自动延续注释符号 (c: 自动换行 o: o/O 插入)

" --- 搜索设置 ---
set hlsearch
set incsearch
set ignorecase
set smartcase

" --- 缩进与排版 ---
filetype plugin indent on
set expandtab
set smarttab
set shiftwidth=4
set tabstop=4
set softtabstop=4
set autoindent
" smartindent 在粘贴时容易导致错乱，建议由 filetype indent 代替
" set smartindent
set shiftround

" --- 自动识别粘贴模式 (Bracketed Paste) ---
" 确保在 Vim 9 中粘贴时不会出现阶梯式缩进
if &term =~ "xterm" || &term =~ "screen" || &term =~ "tmux" || &term =~ "iterm"
    let &t_BE = "\<Esc>[?2004h"
    let &t_BD = "\<Esc>[?2004l"
    let &t_PS = "\<Esc>[200~"
    let &t_PE = "\<Esc>[201~"
endif

" --- 折叠设置 ---
set foldenable
set foldmethod=indent
set foldlevel=99
nnoremap <leader>zz zi          " 使用原生快捷键切换折叠

" --- 补全与列表显示 ---
set selection=inclusive
set selectmode=mouse,key
set completeopt=longest,menu
set wildmenu
set wildmode=longest,list,full
set wildignore=*.o,*.obj,*~,*.pyc,*.git,*.svn,*.class
set listchars=tab:»·,trail:·    " 配合 F3 使用

" --- 状态栏 ---
set laststatus=2
set statusline=%<%f\ %h%m%r%=%k[%{(&fenc==\"\")?&enc:&fenc}]\ %-14.(%l,%c%V%)\ %P

" --- 快捷键映射 ---
" 移动增强
nnoremap k gk
nnoremap gk k
nnoremap j gj
nnoremap gj j
nnoremap H ^
nnoremap L $

" 窗口导航
nnoremap <C-j> <C-W>j
nnoremap <C-k> <C-W>k
nnoremap <C-h> <C-W>h
nnoremap <C-l> <C-W>l

" 功能切换
nnoremap <F2> :set nu! nu?<CR>
nnoremap <F3> :set list! list?<CR>
nnoremap <F4> :set wrap! wrap?<CR>
nnoremap <F6> :exec exists('syntax_on') ? 'syn off' : 'syn on'<CR>

" 快速操作
inoremap kj <Esc>
nnoremap <space> /
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>/ :nohls<CR>
nnoremap ; :
nnoremap U <C-r>
nnoremap <Leader>sa ggVG

" 搜索结果居中
nnoremap <silent> n nzz
nnoremap <silent> N Nzz
nnoremap <silent> * *zz
nnoremap <silent> # #zz
nnoremap <silent> g* g*zz

" 交换 ` 和 ' (跳至标记)
nnoremap ' `
nnoremap ` '

" 视觉模式缩进后保持选中
vnoremap < <gv
vnoremap > >gv

" Y 行为统一
nnoremap Y y$

" 命令模式下的快捷键 (Shell 风格)
cnoremap <C-a> <Home>
cnoremap <C-e> <End>
