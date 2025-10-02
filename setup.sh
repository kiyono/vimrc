#!/bin/bash
# Vim 環境セットアップスクリプト

set -e

# 色付き出力
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== Vim 環境セットアップ ===${NC}"
echo ""

# 1. 必要なコマンドの確認
echo -e "${YELLOW}[1/5] 必要なコマンドの確認${NC}"
MISSING_COMMANDS=()

if ! command -v vim &> /dev/null; then
    MISSING_COMMANDS+=("vim")
fi

if ! command -v git &> /dev/null; then
    MISSING_COMMANDS+=("git")
fi

if ! command -v uv &> /dev/null; then
    MISSING_COMMANDS+=("uv")
fi

if [ ${#MISSING_COMMANDS[@]} -ne 0 ]; then
    echo -e "${RED}エラー: 以下のコマンドが見つかりません:${NC}"
    for cmd in "${MISSING_COMMANDS[@]}"; do
        echo "  - $cmd"
    done
    echo ""
    echo "インストール方法:"
    echo "  brew install vim git"
    echo "  curl -LsSf https://astral.sh/uv/install.sh | sh"
    exit 1
fi

echo -e "${GREEN}✓ すべての必要なコマンドが見つかりました${NC}"
echo ""

# 2. Vim の機能確認
echo -e "${YELLOW}[2/5] Vim の機能確認${NC}"
VIM_FEATURES=$(vim --version)

if ! echo "$VIM_FEATURES" | grep -q "+python3"; then
    echo -e "${RED}警告: Vim が Python3 サポートでコンパイルされていません${NC}"
fi

if ! echo "$VIM_FEATURES" | grep -q "+lua"; then
    echo -e "${RED}警告: Vim が Lua サポートでコンパイルされていません (neocomplete に必要)${NC}"
fi

if ! echo "$VIM_FEATURES" | grep -q "+clipboard"; then
    echo -e "${YELLOW}警告: Vim がクリップボードサポートでコンパイルされていません${NC}"
fi

echo -e "${GREEN}✓ Vim の機能確認完了${NC}"
echo ""

# 3. Python パッケージのインストール
echo -e "${YELLOW}[3/5] Python パッケージのインストール${NC}"
echo "uv を使用して msgpack と pynvim をインストールします..."

if uv pip install --python $(which python3) --break-system-packages msgpack pynvim; then
    echo -e "${GREEN}✓ Python パッケージのインストール完了${NC}"
else
    echo -e "${RED}エラー: Python パッケージのインストールに失敗しました${NC}"
    exit 1
fi

# インストール確認
if python3 -c "import msgpack; import pynvim" 2>/dev/null; then
    echo -e "${GREEN}✓ msgpack と pynvim が正常にインポートできます${NC}"
else
    echo -e "${RED}エラー: パッケージのインポートに失敗しました${NC}"
    exit 1
fi
echo ""

# 4. dein.vim のインストール
echo -e "${YELLOW}[4/5] dein.vim のインストール${NC}"
DEIN_DIR="$HOME/.vim/dein"
DEIN_REPO_DIR="$DEIN_DIR/repos/github.com/Shougo/dein.vim"

if [ -d "$DEIN_REPO_DIR" ]; then
    echo "dein.vim は既にインストールされています"
    echo "アップデート中..."
    cd "$DEIN_REPO_DIR"
    git pull
else
    echo "dein.vim をクローンしています..."
    mkdir -p "$DEIN_DIR/repos/github.com/Shougo"
    git clone https://github.com/Shougo/dein.vim "$DEIN_REPO_DIR"
fi

echo -e "${GREEN}✓ dein.vim のセットアップ完了${NC}"
echo ""

# 5. Vim プラグインのインストール
echo -e "${YELLOW}[5/5] Vim プラグインのインストール${NC}"
echo "Vim を起動してプラグインをインストールします..."

vim -N -u "$HOME/.vimrc" -c "try | call dein#install() | finally | qall! | endtry" -U NONE -i NONE -V1 -e -s

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ プラグインのインストール完了${NC}"
else
    echo -e "${YELLOW}警告: プラグインのインストール中にエラーが発生した可能性があります${NC}"
fi
echo ""

# 完了メッセージ
echo -e "${GREEN}=== セットアップ完了 ===${NC}"
echo ""
echo "次のステップ:"
echo "  1. Vim を起動: vim"
echo "  2. プラグインの状態確認: :call dein#check_install()"
echo ""
echo "トラブルシューティング:"
echo "  - プラグインが読み込まれない場合:"
echo "    :call dein#clear_state()"
echo "    :call dein#update()"
echo ""
