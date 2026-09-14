vim9script noclear

set regexpengine=1
syntax enable # シンタックスハイライト
colorscheme night-owl

# plugin
packadd vim-jetpack
jetpack#begin()
Jetpack 'tani/vim-jetpack', {'opt': 1}
Jetpack 'neoclide/coc.nvim', {'branch': 'release'}
Jetpack 'vim-airline/vim-airline', {'branch': 'vim9script'}
Jetpack 'vim-airline/vim-airline-themes'
Jetpack 'ryanoasis/vim-devicons'
jetpack#end()
# coc.nvim
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm() : "\<CR>"
nmap <silent> gd <Plug>(coc-definition)
# airline
g:airline#extensions#disable_rtp_load = 1
g:airline#extensions#tabline#enabled = 1
g:airline#extensions#tabline#fnamemod = ':t'
g:airline#extensions#tabline#left_sep = ''
g:airline#extensions#tabline#left_alt_sep = ''
g:airline#extensions#tabline#show_splits = 0
g:airline#extensions#tabline#show_tab_count = 0
g:airline_powerline_fonts = 1
g:airline_right_sep = ''
g:airline_right_alt_sep = ''
g:airline_section_error = ''
g:airline_section_warning = ''
g:airline_section_y = ''
g:airline_section_z = airline#section#create(['%l:%c'])
g:airline_theme = 'deus'

# Tex compile
g:tex_status = ""
var tex_job: job

def OnExit(job: job, status: number)
    if status == 0
        g:tex_status = "✓ Success "
    else
        g:tex_status = "✗ Failed "
    endif
    redrawstatus

    timer_start(3000, (_) => {
        g:tex_status = ""
        redrawstatus
    })
enddef

def TexCompile()
    if &filetype != 'tex'
        return
    endif
    update
    g:tex_status = "↻ Compiling... "
    redrawstatus
    
    var filename = shellescape(expand('%'))
    var cmd = 'latexmk -pv -interaction=nonstopmode ' .. filename .. ' && latexmk -c ' .. filename

    tex_job = job_start([&shell, &shellcmdflag, cmd], {
        exit_cb: OnExit,
    })
enddef

nnoremap <silent> <Space>r <ScriptCmd>TexCompile()<CR>

g:airline_section_x = airline#section#create(['%{g:tex_status}', 'filetype'])

# options
set autoindent # 改行時インデント保持
set smartindent
set expandtab # タブで空白挿入
set shiftwidth=4
set softtabstop=4
set tabstop=4

set autoread # 外部変更を自動読み込み
set noswapfile
set ttimeoutlen=50 # ノーマルモード切り替え時の遅延低減
set viminfo=

set backspace=indent,eol,start # バックスペースの働く対象
set clipboard=exclude:.*
set hidden # バッファ切り替え時の警告を無効化

set cursorline # 現在の行をハイライト
set nowrap # 折り返し表示をしない
set number # 行番号表示
set relativenumber
set showcmd # コマンド表示
set title # ファイル名表示

set hlsearch # 検索結果を強調表示
set incsearch # 検索リアルタイム表示
set smartcase # 検索で大文字小文字を区別しない

set mouse=a # マウス有効化
set scrolloff=8 # スクロール時余分に行表示
set whichwrap=b,s,h,l,<,>,[,] # 行を跨いだ移動

set splitright
set splitbelow

if has('vim_starting')
    &t_SI = "\e[6 q" # 挿入モード時に縦棒タイプのカーソル
    &t_EI = "\e[2 q" # ノーマルモード時にブロックタイプのカーソル
    &t_SR = "\e[4 q" # 置換モード時に下線タイプのカーソル
endif

# background color
highlight EndOfBuffer ctermbg=none
highlight Folded ctermbg=none
highlight LineNr ctermbg=none
highlight Normal ctermbg=none
highlight NonText ctermbg=none

# key map
nnoremap <silent> <C-j> :bprev<CR>
nnoremap <silent> <C-k> :bnext<CR>
