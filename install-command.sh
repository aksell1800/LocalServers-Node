#!/usr/bin/env sh
# Installs the `lsnode` command. Run once from this folder:  sh install-command.sh
DIR="$(cd "$(dirname "$0")" && pwd)"
if [ -n "$PREFIX" ] && [ -d "$PREFIX/bin" ]; then TARGET="$PREFIX/bin/lsnode"       # Termux
elif [ -w /usr/local/bin ]; then TARGET="/usr/local/bin/lsnode"                     # Linux as root
else mkdir -p "$HOME/.local/bin"; TARGET="$HOME/.local/bin/lsnode"; fi              # Linux as a normal user
sed "s|__DIR__|$DIR|" "$DIR/bin/lsnode" > "$TARGET" && chmod +x "$TARGET" || { echo "Could not write $TARGET"; exit 1; }
echo "Installed to $TARGET"
case ":$PATH:" in *":$(dirname "$TARGET"):"*) ;; *) echo "Add $(dirname "$TARGET") to your PATH to use the command." ;; esac
echo "Installed. Try:  lsnode start"
