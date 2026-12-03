#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return
eval "$(starship init bash)"
fastfetch
alias vim='nvim'
alias vi='nvim'
export PATH="/home/deck/.local/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.bun/bin:$HOME/.local/bin:$PATH"

# Secrets live outside the dotfiles repo
[ -f ~/.secrets ] && source ~/.secrets
