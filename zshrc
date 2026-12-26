# シンボリックリンクの先（リポジトリ）にある zsh/ を読み込む
zshrc_dir=${${(%):-%x}:A:h}/zsh

source $zshrc_dir/completion.zsh
source $zshrc_dir/prompt.zsh

HISTFILE=$ZDOTDIR/.zsh_history
HISTSIZE=1000000
SAVEHIST=1000000
setopt hist_ignore_space
setopt hist_verify
setopt hist_reduce_blanks  
setopt hist_save_no_dups
setopt hist_no_store
setopt hist_expand
setopt share_history
setopt auto_cd
setopt auto_pushd
setopt pushd_ignore_dups
setopt correct
setopt list_packed
setopt ignoreeof
setopt no_flow_control

# キー割り当てより先に emacs モードにする（EDITOR に vi を含むと vi モードで始まるため）
bindkey -e

autoload history-search-end
zle -N history-beginning-search-backward-end history-search-end
zle -N history-beginning-search-forward-end history-search-end
bindkey "^P" history-beginning-search-backward-end
bindkey "^N" history-beginning-search-forward-end

if [ "$TERM" = "screen" ]; then
  preexec() {
    emulate -L zsh
    local -a cmd; cmd=(${(z)2})
    echo -n "\ek$cmd[1]:t\e\\"
  }

  precmd() { echo -n "\ek[`basename $PWD`]\e\\" }
fi

function chpwd() { ls }

source $zshrc_dir/aliases.zsh

export EDITOR=nvim
export CC=cc

# PATH
export PATH="/opt/homebrew/bin:/usr/local/bin:$HOME/.local/bin:$PATH"

# golang
export GOPATH=$HOME/go
export GOBIN=$GOPATH/bin
export PATH="$GOBIN:$PATH"

source $zshrc_dir/peco.zsh
unset zshrc_dir

eval "$(mise activate zsh)"
eval "$(direnv hook zsh)"

# 秘密情報（リポジトリ管理外）
[[ -r $ZDOTDIR/secrets.zsh ]] && source $ZDOTDIR/secrets.zsh

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
