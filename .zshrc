# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
# Run fastfetch when an interactive Zsh session starts
if [[ -o interactive ]] && command -v fastfetch &>/dev/null; then
    fastfetch
fi



# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/zed/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

#Autocompletion
    # History-based completion
    bindkey '^[[A' history-search-backward
    bindkey '^[[B' history-search-forward

    # Better Tab behavior
    bindkey '^I' expand-or-complete

    # Completion menu navigation
    autoload -Uz compinit
    compinit

    zstyle ':completion:*' menu select

    zstyle ':completion:*' matcher-list \
      'm:{a-zA-Z}={A-Za-z}' \
      'r:|[._-]=* r:|=*'

    zstyle ':completion:*' verbose yes
    zstyle ':completion:*:descriptions' format '%B%d%b'
    zstyle ':completion:*:warnings' format '%F{red}No matches%f'

    source ~/.zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
    source ~/.zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

    source ~/.zsh/plugins/fzf-tab/fzf-tab.plugin.zsh

    # Lines configured by zsh-newuser-install
    HISTFILE=~/.histfile
    HISTSIZE=5000
    SAVEHIST=5000
    setopt autocd nomatch
    bindkey -v


alias ls='eza --icons'
alias la='eza -A --icons'
alias ll='eza -l --icons'
alias lla='eza -lA --icons'
#alias cat='bat'
alias gs='git status'
alias gl='git log'
alias ga='git add'
alias gc='git commit'
alias gp='git push'

mkcd() {
  mkdir -p "$1" && cd "$1"
}

eval "$(zoxide init zsh --no-cmd)"
z() {
    __zoxide_z "$@" && ls
}

zi() {
    __zoxide_zi "$@" && ls
}
