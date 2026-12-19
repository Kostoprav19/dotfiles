# Setup fzf
# ---------
if [[ ! "$PATH" == */home/daniels/.fzf/bin* ]]; then
  PATH="${PATH:+${PATH}:}/home/daniels/.fzf/bin"
fi

eval "$(fzf --bash)"
