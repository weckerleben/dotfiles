if command -v cursor >/dev/null 2>&1; then
  echo "Installing Cursor extensions from editors/cursor/extensions.txt"
  while read -r extension; do
    [ -n "$extension" ] && cursor --install-extension "$extension"
  done < "$DOTFILES_PATH/editors/cursor/extensions.txt"
else
  echo "Cursor CLI not found, skipping extensions install"
fi
