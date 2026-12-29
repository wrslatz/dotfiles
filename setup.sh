#!/bin/sh
# setup.sh: Setup script to initialize a new system with mise, gh, git, and wrslatz's dotfiles.
# To download this script, run:
#   curl -fL# https://raw.githubusercontent.com/wrslatz/dotfiles/main/setup.sh -o setup.sh
# Then, review the script to ensure you trust it, and then execute it with:
#   sh setup.sh
# You can remove the script after setup completes, if desired:
#   rm setup.sh

set -eu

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

# 1. Check required prerequisite commands before running
for cmd in curl git; do
	if ! command -v "$cmd" >/dev/null 2>&1; then
		printf "Error: '%s' is required but not installed.\n" "$cmd" >&2
		exit 1
	fi
done

# 2. Check if mise is installed, if not, install it
if command -v mise >/dev/null 2>&1; then
	printf "mise is already installed (%s).\n" "$(mise --version)"
else
	printf "Installing mise...\n"
	curl -fsSL https://mise.run | sh
	export PATH="$HOME/.local/bin:$PATH"
	if ! command -v mise >/dev/null 2>&1; then
		printf "Error: mise installation failed or is not on PATH.\n" >&2
		exit 1
	fi
fi

# 3. Authenticate gh and git (skip login if already authenticated)
if mise exec gh@latest -- gh auth status --hostname github.com >/dev/null 2>&1; then
	printf "gh is already authenticated with github.com.\n"
else
	printf "Authenticating gh and git...\n"
	mise exec gh@latest -- gh auth login --hostname github.com --git-protocol https --web
fi
mise exec gh@latest -- gh auth setup-git --hostname github.com

# 4. Adopt wrslatz's dotfiles (handle already-adopted / conflict exit cleanly)
printf "Adopting wrslatz's dotfiles and bootstrapping...\n"
mkdir -p "$HOME/dev/wrslatz"
if ! mise bootstrap --from https://github.com/wrslatz/dotfiles.git --from-dir "$HOME/dev/wrslatz/dotfiles"; then
	printf "mise bootstrap stopped (likely due to existing dotfiles or conflicts).\n"
	printf "Review and apply changes with:\n"
	printf "    mise dot status\n"
	printf "    mise dot pull --take-remote-all\n"
	printf "or choose per file:\n"
	printf "    mise dot pull --keep-local <file>\n"
	printf "    mise dot pull --take-remote <file>\n"
	exit 1
fi

# 5. Lock, status, and doctor checks (don't abort the summary on doctor warnings)
mise lock --global
if ! mise dot status; then
	printf "\nWarning: mise dot status reported issues above. Review them before continuing.\n"
fi

if ! mise doctor; then
	printf "\nWarning: mise doctor reported issues above. Review them before continuing.\n"
fi

printf "Finished adopting wrslatz's dotfiles and bootstrapping.\n"
printf "Setup complete! Please restart your terminal to apply all changes.\n"
