scriptencoding utf-8

" 文字コード、改行コード {{{
set encoding=utf-8
set fileformats=unix,dos,mac
" }}} / 文字コード、改行コード

" dein.vim {{{
if &compatible
  set nocompatible
endif

" dein.vim のパス
let s:dein_dir = expand('~/.vim/dein')
let s:dein_repo_dir = s:dein_dir . '/repos/github.com/Shougo/dein.vim'

" dein.vim がなければ git clone
if !isdirectory(s:dein_repo_dir)
  execute '!git clone https://github.com/Shougo/dein.vim' s:dein_repo_dir
endif
set runtimepath+=~/.vim/dein/repos/github.com/Shougo/dein.vim

if dein#load_state(s:dein_dir)
  call dein#begin(s:dein_dir)

  " dein.vim 自体を管理
  call dein#add('Shougo/dein.vim')

  " color schema
  call dein#add('chriskempson/vim-tomorrow-theme')
  call dein#add('tomasr/molokai')
  call dein#add('w0ng/vim-hybrid')

  call dein#add('vim-scripts/Align')
  call dein#add('Lokaltog/vim-powerline')
  call dein#add('scrooloose/nerdcommenter')
  call dein#add('Shougo/neosnippet')
  call dein#add('Shougo/neosnippet-snippets')
  call dein#add('tpope/vim-endwise')
  call dein#add('tpope/vim-surround')
  call dein#add('vim-scripts/AnsiEsc.vim')

  call dein#add('Shougo/neocomplete')
  call dein#add('godlygeek/tabular')
  call dein#add('scrooloose/nerdtree')
  call dein#add('kana/vim-smartchr')

  call dein#end()
  call dein#save_state()
endif

filetype plugin indent on
syntax enable

" 未インストールのプラグインがあればインストール
if dein#check_install()
  call dein#install()
endif
" }}} / dein.vim

" augroup init (from tyru's vimrc)
augroup vimrc
  autocmd!
augroup END
command!
\ -bang -nargs=*
\ MyAutocmd
\ autocmd<bang> vimrc <args>


" neocomplete {{{
" 起動時に有効化
let g:neocomplete#enable_at_startup = 1
" 大文字が入力されるまで大文字小文字の区別を無視する
let g:neocomplete#enable_smart_case = 1
" _(アンダースコア)区切りの補完を有効化
let g:neocomplete#enable_underbar_completion = 1
let g:neocomplete#enable_camel_case_completion  =  1
" ポップアップメニューで表示される候補の数
let g:neocomplete#max_list = 20
" シンタックスをキャッシュするときの最小文字長
let g:neocomplete#sources#syntax#min_keyword_length = 3
" 補完を表示する最小文字数
let g:neocomplete#auto_completion_start_length = 2
" preview window を閉じない
let g:neocomplete#enable_auto_close_preview = 0
autocmd InsertLeave * silent! pclose!

let g:neocomplete#max_keyword_width = 10000

if !exists('g:neocomplete#delimiter_patterns')
  let g:neocomplete#delimiter_patterns= {}
endif
let g:neocomplete#delimiter_patterns.ruby = ['::']

if !exists('g:neocomplete#same_filetypes')
  let g:neocomplete#same_filetypes = {}
endif
let g:neocomplete#same_filetypes.ruby = 'eruby'


if !exists('g:neocomplete#force_omni_input_patterns')
  let g:neocomplete#force_omni_input_patterns = {}
endif

let g:neocomplete#force_omni_input_patterns.cpp = '[^.[:digit:] *\t]\%(\.\|->\)\w*\|\h\w*::\w*'
let g:neocomplete#force_omni_input_patterns.typescript = '[^. \t]\.\%(\h\w*\)\?' " Same as JavaScript
let g:neocomplete#force_omni_input_patterns.go = '[^. \t]\.\%(\h\w*\)\?'         " Same as JavaScript

let s:neco_dicts_dir = $HOME . '/dicts'
if isdirectory(s:neco_dicts_dir)
  let g:neocomplete#sources#dictionary#dictionaries = {
  \   'ruby': s:neco_dicts_dir . '/ruby.dict',
  \   'javascript': s:neco_dicts_dir . '/jquery.dict',
  \ }
endif
let g:neocomplete#data_directory = $HOME . '/.vim/cache/neocomplete'
" }}} / neocomplete

" Load Settings {{{
if &t_Co > 1
  syntax enable
endif

colorscheme hybrid
" colorscheme molokai
" colorscheme Tomorrow-Night
" }}} / Color Settings

" Settings {{{
let mapleader = ","
set autoindent
set autoread                                                                                      " 自動読み直し
set backspace=indent,eol,start                                                                    " バックスペースキーで削除できるものを指定
set clipboard=unnamed                                                                             " コピーしたものがレジスタにも入るようにする
set hidden                                                                                        " 複数ファイルの編集を可能にする
set history=100                                                                                   " コマンド・検索パターン履歴数
set laststatus=2                                                                                  " 常にステータラスラインを表示
set list                                                                                          " 不可視文字表示
set listchars=tab:>-,trail:-,extends:>,precedes:<
set modelines=0                                                                                   " モードラインは無効
set nobackup
set noswapfile
set number                                                                                        " 行番号表示
set ruler                                                                                         " ルーラーを表示
set scrolloff=5                                                                                   " スクロール時の余白確保
set showcmd                                                                                       " コマンドをステータス行に表示
set showmatch                                                                                     " 対応する括弧をハイライト
set showmode                                                                                      " 現在のモードを表示
set smartindent
set suffixes=.bak,~,.swp,.o,.info,.aux,.log,.dvi,.bbl,.blg,.brf,.cb,.ind,.idx,.ilg,.inx,.out,.toc " ワイルドカードで表示するときに優先度を低くする拡張子
set textwidth=0                                                                                   " 自動で折り返しをしない
set title                                                                                         " タイトルを表示する
set ttyfast                                                                                       " ターミナル接続を高速にする
set vb t_vb=                                                                                      " ビープ音を鳴らさない
set wildchar=<tab>                                                                                " コマンド補完開始キー
set wildmenu                                                                                      " コマンド補完を強化
set noshowmode
set cmdheight=2
set wildmode=list:full

set ambiwidth=double
set display=uhex            " 表示できない文字を16進数で表示
set scrolloff=5             " 常にカーソル位置から5行余裕を取る
set virtualedit=block       " 矩形選択でカーソル位置の制限を解除
set viminfo=%,'100,<500,h
" }}} / Settings

" Search Settings {{{
set incsearch " インクリメンタルサーチ
set ignorecase " 大文字小文字無視
set hlsearch " 検索文字をハイライト
set smartcase " 大文字は区別する
set wrapscan
nohlsearch "reset highlight
nnoremap <silent> [space]/ :noh<CR>
map * <Plug>(visualstar-*)N
map # <Plug>(visualstar-#)N

" }}} / Search Settings

" FileType Settings {{{
" 1 tab == 2 spaces
set tabstop=2
set shiftwidth=2
set softtabstop=0

set expandtab
set smarttab

if has("autocmd")
  augroup MyAutoCmd
    autocmd!

    autocmd FileType * set formatoptions-=ro " 改行時にコメントしない
  augroup END
endif
" }}} / FileType Settings

nnoremap <C-j> <ESC><C-w>j
nnoremap <C-k> <ESC><C-w>k
nnoremap <C-l> <ESC><C-w>l
nnoremap <C-h> <ESC><C-w>h

" }}} / Window Settings


" Tab Settings {{{
set showtabline=2
nnoremap T :tabnew<CR>
nnoremap s <Nop>
nnoremap <silent> <S-Right> :<C-U>tabnext<CR>
nnoremap <silent> <S-Left> :<C-U>tabprevious<CR>
nnoremap <silent> L :<C-U>tabnext<CR>
nnoremap <silent> H :<C-U>tabprevious<CR>
nnoremap <silent> T :<C-u>tabnew<CR>
" }}} / Tab Settings


" Other Settings {{{
nnoremap <ESC><ESC> :nohlsearch<CR> " 検索結果ハイライトをリセットする

"検索ワードが画面の真ん中に来るようにする
nmap n nzz
nmap N Nzz
nmap * *zz
nmap # #zz
nmap g* g*zz
nmap g# g#zz

" ビジュアルモード時vで行末まで選択
xnoremap v $h

function! s:remove_dust()
  let cursor = getpos(".")
  %s/\s\+$//ge " 保存時に行末の空白を除去する
  call setpos(".", cursor)
  unlet cursor
endfunction
augroup RemoveDust
  autocmd BufWritePre * call <SID>remove_dust()
augroup END

" 全角スペースの表示
function! ZenkakuSpace()
    highlight ZenkakuSpace cterm=underline ctermfg=red guibg=darkgray
endfunction

if has('syntax')
  augroup ZenkakuSpace
    autocmd!
    autocmd ColorScheme * call ZenkakuSpace()
    autocmd VimEnter,WinEnter,BufRead * let w:m1=matchadd('ZenkakuSpace', '　')
  augroup END
  call ZenkakuSpace()
endif
" / 全角スペースの表示

" Space prefix
nnoremap [space] <Nop>
nmap <Space> [space]
xmap <Space> [space]

" 通常コマンド

" コロン、セミコロン入れ替え(英字キーボード用設定)
noremap ; :
noremap : ;

" クリップボード設定
set clipboard=unnamed

" <Space>h or <Space>lで行頭か行末に移動する
noremap [space]h ^
noremap [space]l $
map <C-d> <HOME>
map <C-f> <END>

" set paste
nnoremap <silent> ,p :<C-U>set paste!<CR>:<C-U>echo("Toggle PasteMode => " . (&paste == 0 ? "Off" : "On"))<CR>
" }}} / Other Settings

" Plugin Settings {{{

" Align {{{
let g:Align_xstrlen = 3 " Alignを日本語環境で使用するための設定
" }}} / Align


" Shougo/neosnippet {{{
" Plugin key-mappings.
inoremap <expr><TAB>  pumvisible() ? "\<C-n>" : "\<TAB>"
inoremap <expr><S-TAB>  pumvisible() ? "\<C-p>" : "\<S-TAB>"

imap <C-t> <Plug>(neosnippet_expand_or_jump)
smap <C-t> <Plug>(neosnippet_expand_or_jump)
xmap <C-t> <Plug>(neosnippet_expand_target)

" SuperTab like snippets behavior.
imap <expr><TAB> neosnippet#expandable() ? "\<Plug>(neosnippet_expand_or_jump)" : pumvisible() ? "\<C-n>" : "\<TAB>"
smap <expr><TAB> neosnippet#expandable() ? "\<Plug>(neosnippet_expand_or_jump)" : "\<TAB>"

" For snippet_complete marker.
if has('conceal')
  set conceallevel=2 concealcursor=i
endif
" }}} / Shougo/neosnippet

" tpope/vim-surround {{{
let g:surround_{char2nr('-')} = "<% \r %>"
let g:surround_{char2nr('=')} = "<%= \r %>"
" }}} / tpope/vim-surround

" }}} / Plugin Settings


" 編集中の行に下線を引く
MyAutocmd InsertLeave * setlocal nocursorline
MyAutocmd InsertEnter * setlocal cursorline
MyAutocmd InsertLeave * highlight StatusLine ctermfg=145 guifg=#c2bfa5 guibg=#000000
MyAutocmd InsertEnter * highlight StatusLine ctermfg=12 guifg=#1E90FF
" 最後に編集した場所にカーソルを移動する
MyAutocmd BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g`\"" | endif
" colorscheme
" 全角スペースをハイライト
MyAutocmd ColorScheme * highlight ZenkakuSpace ctermbg=239 guibg=#405060
MyAutocmd VimEnter,WinEnter * call matchadd('ZenkakuSpace', '　')

" smartchr {{{
function! s:EnableSmartchrBasic()
  inoremap <buffer><expr> + smartchr#one_of(' + ', '+', '++')
  inoremap <buffer><expr> & smartchr#one_of(' & ', ' && ', '&')
  inoremap <buffer><expr> , smartchr#one_of(', ', ',')
  inoremap <buffer><expr> <Bar> smartchr#one_of('<Bar>', ' <Bar><Bar> ', '<Bar><Bar>')
  inoremap <buffer><expr> = search('\(&\<bar><bar>\<bar>+\<bar>-\<bar>/\<bar>>\<bar><\) \%#', 'bcn')? '<bs>= ' : search('\(\*\<bar>!\)\%#')? '= ' : smartchr#one_of(' = ', ' == ', '=')
endfunction

function! s:EnableSmartchrRegExp()
  inoremap <buffer><expr> ~ search('\(!\<bar>=\) \%#', 'bcn')? '<bs>~ ' : '~'
endfunction

MyAutocmd FileType c,cpp,vim call s:EnableSmartchrBasic()
MyAutocmd FileType vim call s:EnableSmartchrRegExp()
" }}}

" 256色モード
if stridx($TERM, "xterm-256color") >= 0
  set t_Co=256
else
  set t_Co=16
endif

" Tabular
" Tabularize /,
nnoremap <Leader>a, :Tabularize /,<CR>
vnoremap <Leader>a, :Tabularize /,<CR>
nnoremap <Leader>a= :Tabularize /=<CR>
vnoremap <Leader>a= :Tabularize /=<CR>
nnoremap <Leader>a> :Tabularize /=><CR>
vnoremap <Leader>a> :Tabularize /=><CR>
nnoremap <Leader>a: :Tabularize /:\zs<CR>
vnoremap <Leader>a: :Tabularize /:\zs<CR>
nnoremap <Leader>a<Bar> :Tabularize /<Bar><CR>
vnoremap <Leader>a<Bar> :Tabularize /<Bar><CR>

autocmd BufWritePre * :%s/\s\+$//e

let mapleader = ", " " <Leader>キー

" NERDTree {{{
" 隠しファイルをデフォルトで表示させる
let NERDTreeShowHidden = 1

nmap <Leader>e :NERDTreeToggle<CR>
nnoremap <silent><C-e> :NERDTreeToggle<CR>
" }}} / NERDTree

" scrooloose/nerdcommenter {{{
let NERDSpaceDelims = 1
nmap ,, <Plug>NERDCommenterToggle
vmap ,, <Plug>NERDCommenterToggle
" }}} / scrooloose/nerdcommenter

au FileType vim setlocal foldmethod=marker
