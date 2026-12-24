syntax enable
//set number
set relativenumber
"set cursorline
"set showmatch
set smartcase
set autoindent
set tabstop=4
set shiftwidth=4
colo desert
set laststatus=2
"set mouse=enable

set foldenable
set foldmethod=indent
set foldlevel=99      " 打开文件时默认全部展开，避免一进来满屏折叠
set foldcolumn=2      " 左侧显示折叠栏宽度（0-12）

augroup remember_folds
  autocmd!
  autocmd BufWinLeave *.* silent! mkview
  autocmd BufWinEnter *.* silent! loadview
augroup END

" 只保存折叠和光标位置，避免把局部选项和映射一并写死进 view 文件
set viewoptions=folds,cursor



set termguicolors
set background=dark
colorscheme gruvbox



call plug#begin()

Plug 'preservim/nerdtree'
Plug 'vim-airline/vim-airline'
Plug 'tpope/vim-surround'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
call plug#end()


" toggle NerdTree
nnoremap <C-\> :NERDTreeToggle<CR>

" airline config
let g:airline_powerline_fonts = 1
let g:airline#extensions#tabline#enabled = 1

" cocvim --------------------------
" Tab 选择补全项
inoremap <silent><expr> <TAB>
    \ pumvisible() ? "\<C-n>" : "\<TAB>"

inoremap <silent><expr> <S-TAB>
    \ pumvisible() ? "\<C-p>" : "\<C-h>"

" 回车确认补全
inoremap <silent><expr> <CR>
    \ pumvisible() ? coc#_select_confirm() : "\<CR>"

" 跳转定义
nmap gd <Plug>(coc-definition)

" 查看文档
nnoremap K :call CocActionAsync('doHover')<CR>

" 查找引用
nmap gr <Plug>(coc-references)

" ----------------------------------


