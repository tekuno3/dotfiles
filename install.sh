#!/bin/bash

# Ensure the script is run from the dotfiles directory
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DOTFILES_DIR"

# Function to check if a command exists
command_exists() {
  command -v "$1" >/dev/null 2>&1
}

# Check for stow
if ! command_exists "stow"; then
  echo "Error: 'stow' is not installed. Please install it to manage your dotfiles."
  exit 1
fi

# List of directories to stow
# bash -> links contents to $HOME
# cline -> links contents to $HOME (Note: will link to ~/config if cline/config is used)
DIRS=("bash" "cline")

echo "Starting dotfiles installation using stow..."

for DIR in "${DIRS[@]}"; do
  if [ -d "$DIR" ]; then
    echo "Stowing $DIR..."
    stow "$DIR"
  else
    echo "Warning: Directory $DIR not found. Skipping."
  fi
done

echo "Installation complete!"
