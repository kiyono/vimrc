# Vim Configuration

dein.vim を使用した Vim 設定ファイル

## 必要要件

- Vim 8.0 以上
  - 必須オプション:
    - `+python3`
    - `+lua`
    - `+clipboard`
- Git
- [uv](https://github.com/astral-sh/uv) (Python パッケージマネージャー)

```bash
# Vim のバージョンと機能を確認
vim --version | grep -E "Vi IMproved|python3|lua|clipboard"

# uv のインストール (未インストールの場合)
curl -LsSf https://astral.sh/uv/install.sh | sh
```

## インストール手順

### 自動インストール（推奨）

```bash
# リポジトリをクローン
cd ~
git clone <your-repo-url> .vim

# .vimrc のシンボリックリンク作成
ln -s ~/.vim/.vimrc ~/.vimrc

# セットアップスクリプトを実行
~/.vim/setup.sh
```

セットアップスクリプトが以下を自動的に実行します：
- 必要なコマンドの確認（vim, git, uv）
- Vim の機能確認（python3, lua, clipboard）
- Python パッケージのインストール（msgpack, pynvim）
- dein.vim のインストール
- Vim プラグインのインストール

### 手動インストール

#### 1. リポジトリのクローン

```bash
cd ~
git clone <your-repo-url> .vim
```

#### 2. .vimrc のシンボリックリンク作成

```bash
ln -s ~/.vim/.vimrc ~/.vimrc
```

#### 3. Python 依存パッケージのインストール

```bash
uv pip install --python $(which python3) --break-system-packages msgpack pynvim
```

**注意**: Homebrew の Python は externally managed のため `--break-system-packages` フラグが必要です。

#### 4. Vim の起動

初回起動時に dein.vim が自動的にインストールされ、その後プラグインも自動インストールされます。

```bash
vim
```

## プラグイン一覧

### プラグイン管理

- [Shougo/dein.vim](https://github.com/Shougo/dein.vim) - プラグインマネージャー

### カラースキーム

- [chriskempson/vim-tomorrow-theme](https://github.com/chriskempson/vim-tomorrow-theme)
- [tomasr/molokai](https://github.com/tomasr/molokai)
- [w0ng/vim-hybrid](https://github.com/w0ng/vim-hybrid) - デフォルト使用中

### 補完・スニペット

- [Shougo/neocomplete](https://github.com/Shougo/neocomplete) - 自動補完
- [Shougo/neosnippet](https://github.com/Shougo/neosnippet) - スニペット
- [Shougo/neosnippet-snippets](https://github.com/Shougo/neosnippet-snippets) - スニペット集

### ファイル検索・ナビゲーション

- [scrooloose/nerdtree](https://github.com/scrooloose/nerdtree) - ファイルツリー

### コーディング支援

- [scrooloose/nerdcommenter](https://github.com/scrooloose/nerdcommenter) - コメントアウト
- [tpope/vim-surround](https://github.com/tpope/vim-surround) - 括弧やクォートの操作
- [tpope/vim-endwise](https://github.com/tpope/vim-endwise) - end の自動挿入
- [kana/vim-smartchr](https://github.com/kana/vim-smartchr) - スマートな文字入力
- [godlygeek/tabular](https://github.com/godlygeek/tabular) - テキスト整形
- [vim-scripts/Align](https://github.com/vim-scripts/Align) - テキスト整列


### その他

- [Lokaltog/vim-powerline](https://github.com/Lokaltog/vim-powerline) - ステータスライン
- [vim-scripts/AnsiEsc.vim](https://github.com/vim-scripts/AnsiEsc.vim) - ANSI エスケープシーケンス

## 主要な設定内容

### 基本設定

- 文字コード: UTF-8
- タブ幅: 2 スペース
- 行番号表示: 有効
- クリップボード連携: 有効
- スワップファイル: 無効
- バックアップファイル: 無効
- 256 色モード対応

### 検索設定

- インクリメンタルサーチ: 有効
- 大文字小文字を区別しない（スマートケース）
- 検索結果のハイライト: 有効

### 自動処理

- 保存時に行末の空白を自動削除
- 全角スペースをハイライト表示
- 前回編集位置にカーソルを自動移動

## キーマッピング

### Leader キー

Leader キーは `,` に設定されています。

### ウィンドウ操作

- `<C-h>` - 左のウィンドウへ移動
- `<C-j>` - 下のウィンドウへ移動
- `<C-k>` - 上のウィンドウへ移動
- `<C-l>` - 右のウィンドウへ移動

### タブ操作

- `T` - 新しいタブを開く
- `L` - 次のタブへ移動
- `H` - 前のタブへ移動
- `<S-Right>` - 次のタブへ移動
- `<S-Left>` - 前のタブへ移動

### 検索

- `<ESC><ESC>` - 検索ハイライトをクリア
- `n` - 次の検索結果へ移動（画面中央に表示）
- `N` - 前の検索結果へ移動（画面中央に表示）

### コマンドライン

- `;` - コマンドモードへ（`:` と入れ替え）
- `:` - `;` として機能（次の検索へ）

### カーソル移動

- `<Space>h` - 行頭へ移動
- `<Space>l` - 行末へ移動
- `<C-d>` - 行頭へ移動
- `<C-f>` - 行末へ移動

### ファイル操作

- `<Leader>e` または `<C-e>` - NERDTree トグル

### コメント

- `,,` - コメントアウト/解除（ノーマル・ビジュアルモード）

### テキスト整形（Tabular）

- `<Leader>a,` - カンマで整列
- `<Leader>a=` - イコールで整列
- `<Leader>a>` - `=>` で整列
- `<Leader>a:` - コロンで整列
- `<Leader>a|` - パイプで整列

### その他

- `,p` - ペーストモードトグル

### 補完（neocomplete）

- `<TAB>` - 次の補完候補へ / スニペット展開
- `<S-TAB>` - 前の補完候補へ
- `<C-t>` - スニペット展開

## カスタマイズ方法

### カラースキームの変更

`~/.vimrc` の 151 行目付近を編集:

```vim
colorscheme hybrid
" colorscheme molokai
" colorscheme Tomorrow-Night
```

### プラグインの追加

`~/.vimrc` の dein.vim セクション（23-76 行目）に追加:

```vim
call dein#add('username/plugin-name')
```

保存後、Vim で以下を実行:

```vim
:call dein#install()
```

### プラグインの削除

1. `~/.vimrc` から該当の `call dein#add()` 行を削除
2. Vim を再起動
3. 以下のコマンドで未使用プラグインを削除:

```bash
rm -rf ~/.vim/dein/repos/github.com/username/plugin-name
```

## トラブルシューティング

### プラグインが読み込まれない

```vim
" Vim 内で実行
:call dein#clear_state()
:call dein#update()
```

### neocomplete が動作しない

Vim が Lua サポート付きでコンパイルされているか確認:

```bash
vim --version | grep lua
```

## 重いプラグインについて

以下のプラグインはパフォーマンスに影響する可能性があります。必要に応じて削除を検討してください：

### 重い
- **neocomplete** - 自動補完エンジン、メモリ使用量大（Vim 8+ の標準補完で代替可能）
- **nerdtree** - ファイルツリー、大量ファイルで遅い（netrw で代替可能）
- **vim-powerline** - ステータスライン、描画が重い（lightline.vim で代替可能）

## 更新履歴

- 2025-10-02: setup.sh を追加（自動セットアップスクリプト）
- 2025-10-02: unite.vim, vimproc.vim を削除してさらに軽量化
- 2025-10-02: 言語固有プラグインを削除し軽量化
- 2025-10-02: neobundle から dein.vim へ移行

## ライセンス

MIT License
