# Omarchy-style shell setup (sourced from ~/.zshrc)

export PATH="$HOME/.local/bin:$PATH"

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

if command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh)
fi

alias ls='eza --icons'
alias ll='eza -la --icons --git'
alias la='eza -la --icons --git'
alias lt='eza --tree --icons'
alias cat='bat --paging=never'
alias top='btop'
alias vim='nvim'

export EDITOR=nvim
export VISUAL=nvim
