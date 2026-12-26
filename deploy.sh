#!/bin/sh
#
# 設定ファイルのシンボリックリンクをホームディレクトリに作る
# リンク先に別のファイルやリンクがあれば、削除して作り直す
#
set -eu

base=$(cd "$(dirname "$0")" && pwd)

# link <リポジトリ内のパス> <リンクを作る場所>
link() {
  src="$base/$1"
  dest="$2"

  if [ ! -e "$src" ]; then
    echo "error: $src does not exist" >&2
    return 1
  fi

  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "$dest is valid"
    return
  fi

  # ディレクトリの実体は rm が失敗するので、削除されずにここで止まる
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    rm -f "$dest"
    echo "deleted $dest"
  fi

  mkdir -p "$(dirname "$dest")"
  ln -s "$src" "$dest"
  echo "created $dest -> $src"
}

for file in ideavimrc masqconfig tigrc tmux.conf; do
  link "$file" "$HOME/.$file"
done

# zshenv が ZDOTDIR を ~/.config/zsh にするので、残りはそちらに置く
link zsh/zshenv "$HOME/.zshenv"
for file in zprofile zshrc; do
  link "zsh/$file" "$HOME/.config/zsh/.$file"
done

for dir in git karabiner mise nvim peco; do
  link "$dir" "$HOME/.config/$dir"
done
