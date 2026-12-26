# JetBrains Toolbox が作る IDE の起動コマンド（Toolbox がない Mac では何もしない）
toolbox_scripts="$HOME/Library/Application Support/JetBrains/Toolbox/scripts"
[[ -d $toolbox_scripts ]] && export PATH="$PATH:$toolbox_scripts"
unset toolbox_scripts
