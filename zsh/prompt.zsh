autoload -Uz colors
colors

function git-current-branch {
  local name st color

  if [[ "$PWD" =~ '/\.git(/.*)?$' ]]; then
    return
  fi
  name=$(basename "`git symbolic-ref HEAD 2> /dev/null`")
  if [[ -z $name ]]; then
    return
  fi
  # 表示言語に左右されないよう --porcelain で判定する
  if ! st=$(git status --porcelain 2> /dev/null); then
    color='196'
  elif [[ -z $st ]]; then
    color='46'  # 変更なし
  elif [[ -z $(echo "$st" | grep -v '^??') ]]; then
    color='226' # 未追跡ファイルのみ
  else
    color='196' # 変更あり
  fi

  # %{...%} は囲まれた文字列がエスケープシーケンスであることを明示する
  echo " %F{243}[%F{$color}$name%F{243}]"
}

# enable escape sequence (\e = )
setopt prompt_subst
PREVOK="%F{243}%%"
PREVOUT="%F{196}%%"
PROMPT=$'%F{45}%n%F{243}@%F{104}%m`git-current-branch` %(?,${PREVOK},${PREVOUT})%F{255} '
# for server
#PROMPT=$'%{\e[33m%}%n@%M %%%{\e[m%} '
# for root
#PROMPT=$'%{\e[31m%}%n@%M %#%{\e[m%} '
RPROMPT=$'%F{243}%/%{$reset_color%}'
PROMPT2="%_%% "
SPROMPT="%r is correct? [n,y,a,e]: "
