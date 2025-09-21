#!/usr/bin/env bash
set -euo pipefail

# === リポジトリ内の設定ファイル ===
SOURCE_DIR="$(pwd)"  # クローンしたリポジトリ直下
SRC_SETTINGS="${SOURCE_DIR}/settings.json"
SRC_KEYS="${SOURCE_DIR}/keybindings.json"

# === プラットフォーム判定 ===
OS_NAME="$(uname -s)"
case "${OS_NAME}" in
  Darwin*)
    TARGET_DIR="$HOME/Library/Application Support/Code/User"
    ;;
  Linux*)
    TARGET_DIR="$HOME/.config/Code/User"
    ;;
  MINGW*|MSYS*|CYGWIN*)
    # Git Bash (Windows)
    TARGET_DIR="$(cygpath "$APPDATA")/Code/User"
    ;;
  *)
    echo "未対応のプラットフォーム: ${OS_NAME}"
    exit 1
    ;;
esac

# === コピー処理（上書き） ===
cp -f "$SRC_SETTINGS" "$TARGET_DIR/settings.json"
cp -f "$SRC_KEYS" "$TARGET_DIR/keybindings.json"

echo "VS Code 設定ファイルをコピーしました: $TARGET_DIR"
