# Short wrappers for mise dotfiles tasks
alias update_tools='mise run update'
alias update_dotfiles='mise run dotfiles:update'
alias apply_dotfiles='mise run dotfiles:apply'
alias save_dotfiles='mise run dotfiles:save'

# General aliases
alias ls='ls --color' # list with color
alias ll='ls -ltraF'  # list all
alias update_os='sudo apt dist-upgrade && sudo do-release-upgrade -d'
alias src="source ~/.zshrc"
