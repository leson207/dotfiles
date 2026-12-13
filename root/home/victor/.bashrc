#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'

export NVIM_APPNAME = lazyvim
export HISTCONTROL = ignoredups:erasedups

eval "$(zoxide init bash)"
eval "$(starship init bash)"

# # ┌────────────────────────────────────────────────────────────┐
# # │ User PATH setup                                            │
# # └────────────────────────────────────────────────────────────┘
# if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
#     export PATH="$HOME/.local/bin:$HOME/bin:$PATH"
# fi
# export PATH=/usr/lib64/openmpi/bin:$PATH
# export FONTCONFIG_PATH=/etc/fonts
