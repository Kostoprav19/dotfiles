# Setup fzf
# ---------
if [[ ! "$PATH" == */home/daniels/.fzf/bin* ]]; then
  PATH="${PATH:+${PATH}:}/home/daniels/.fzf/bin"
fi

source <(fzf --zsh)
