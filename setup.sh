#!/bin/sh
# setup.sh: Setup script to initialize a new system with zsh, Homebrew, oh-my-zsh, and wrslatz's dotfiles managed by chezmoi.
# To download this script, run:
#   curl -fsSL https://raw.githubusercontent.com/wrslatz/dotfiles/main/setup.sh -o setup.sh
# Then, review the script to ensure you trust it, and then execute it with:
#   sh setup.sh
# You can remove the script after setup completes, if desired:
#   rm setup.sh

# Explain what the script does and prompt for confirmation
printf "This script will set up your system with the following:\n"
printf "1. Install mise\n"
printf "2. Install gh, git, and authenticate\n"
printf "3. Bootstrap (apply wrslatz's dotfiles, system bootstrapping, global tools)\n"
printf "Do you want to proceed? (y/n) "
read -r PROCEED_REPLY
printf "\n"
if [ "$PROCEED_REPLY" = "y" ] || [ "$PROCEED_REPLY" = "Y" ]; then
	printf "Proceeding with setup...\n"
else
	printf "Setup aborted.\n"
	exit 1
fi

# Check if mise is installed, if not, install it
if command -v mise >/dev/null 2>&1; then
	printf "mise is already installed.\n"
else
	printf "Installing mise...\n"
	curl -fsSL https://mise.run | sh
	export PATH="$HOME/.local/bin:$PATH"
fi

# Authenticate gh and git
printf "Authenticating gh and git...\n"
mise exec gh@latest -- gh auth login --hostname github.com --git-protocol https --web
mise exec gh@latest -- gh auth setup-git --hostname github.com

# Adopt wrslatz's dotfiles
printf "Adopting wrslatz's dotfiles and bootstrapping...\n"
printf "If any of the dotfiles already exist, mise will stop to review them.\n"
printf "Run the following commands to review and apply the changes:\n"
printf "    mise dot status\n"
printf "    mise dot pull --take-remote-all\n"
printf "or choose per file:\n"
printf "    mise dot pull --keep-local <file>\n"
printf "    mise dot pull --take-remote <file>\n"
mise bootstrap --adopt you/setup
# TODO: preview conflicts ahead of time and prompt to accept
# mise bootstrap --adopt you/setup --dry-run --json | jq -r '.paths[] | select(.conflict) | .path'
mise lock --global
mise dot status
mise doctor
printf "Finished adopting wrslatz's dotfiles and bootstrapping.\n"
printf "Setup complete! Please restart your terminal to apply all changes.\n"
