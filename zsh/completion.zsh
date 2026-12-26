#for zsh-completions
fpath=(/opt/homebrew/share/zsh-completions /opt/homebrew/share/zsh/site-functions $fpath)

autoload -Uz compinit
compinit -u

# 補完
zstyle ':completion:*' menu select                        # 候補を矢印キーで選択
zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}' # 一致しなければ大文字小文字を区別しない
zstyle ':completion:*' list-colors ''                     # 候補をファイル種別で色分け
zstyle ':completion:*' group-name ''                      # 候補を種類ごとにまとめる
zstyle ':completion:*:descriptions' format '%F{243}-- %d --%f'
