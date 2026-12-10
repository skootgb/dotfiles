# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

setopt interactivecomments
source ~/zsh_plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source ~/zsh_plugins/powerlevel10k/powerlevel10k.zsh-theme
source ~/.p10k.zsh

alias rebuild='sudo nixos-rebuild switch --flake .#NOSC2'
alias hypr='start-hyprland'

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
