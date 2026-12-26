# aliases
case "$OSTYPE" in
  darwin*)
    alias ls='ls -G'
    alias ll='ls -ahl -G'
    alias vi='nvim'
    alias vim='nvim'
    ;;
  linux*)
    alias ls='ls --color=auto'
    alias ll='ls -ahl --color=auto'
    ;;
esac
alias psa='ps axu'
alias mkdir='mkdir -p'
alias gd='dirs -v; echo -n "select number: "; read newdir; cd -"$newdir"'
alias bd='popd'
alias lv='lv -c'
alias reload='exec zsh'
alias clip_timestamp='date +"%Y%m%d%I%M%S" | tr -d '\''\n'\'' | pbcopy'
alias diff='colordiff -u'
