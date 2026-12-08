#!/bin/sh
# Installiert PHOSPHOR auf macOS und Linux nach ~/.local/bin, ohne sudo.
#
#   curl -fsSL https://raw.githubusercontent.com/98gtsfyr6n-cloud/phosphor-download/main/install.sh | sh
set -eu

fail() {
	echo "phosphor: $*" >&2
	exit 1
}

# In einer Funktion, damit ein abgebrochener Download des Skripts nichts halb ausführt.
main() {
	base="https://github.com/98gtsfyr6n-cloud/phosphor-download/releases/latest/download"
	case "$(uname -s)" in
	Darwin) os=darwin ;;
	Linux) os=linux ;;
	*) fail "dieses System kennt das Skript nicht: $(uname -s)" ;;
	esac
	case "$(uname -m)" in
	arm64 | aarch64) arch=arm64 ;;
	x86_64 | amd64) arch=amd64 ;;
	*) fail "für diesen Prozessor gibt es kein PHOSPHOR: $(uname -m)" ;;
	esac
	# Ein Mac mit Apple-Chip gibt sich unter Rosetta als Intel aus.
	if [ "$os" = darwin ] && [ "$(sysctl -n sysctl.proc_translated 2>/dev/null || true)" = 1 ]; then
		arch=arm64
	fi

	dir="$HOME/.local/bin"
	new="$dir/.phosphor-download"
	mkdir -p "$dir"
	echo "Lade PHOSPHOR ($os, $arch) ..."
	curl -fL --progress-bar -o "$new" "$base/phosphor-$os-$arch" ||
		{ rm -f "$new"; fail "der Download hat nicht geklappt"; }
	chmod 755 "$new"
	# Erst starten, dann ersetzen: eine alte Installation bleibt sonst heil.
	version=$("$new" --version) || { rm -f "$new"; fail "das geladene Programm startet nicht"; }
	mv "$new" "$dir/phosphor"
	echo "Installiert: $dir/phosphor ($version)"

	# Ein anderes phosphor im PATH würde vielleicht statt des neuen starten.
	other=$(command -v phosphor || true)
	if [ -n "$other" ] && [ "$other" != "$dir/phosphor" ]; then
		echo
		echo "Achtung: Es gibt noch ein anderes phosphor. Lösche es mit:"
		echo "  rm \"$other\""
	fi

	case ":$PATH:" in
	*":$dir:"*)
		echo
		echo "Fertig. Starte PHOSPHOR mit: phosphor"
		;;
	*)
		case "${SHELL:-}" in
		*zsh) rc="${ZDOTDIR:-$HOME}/.zshrc" ;;
		*bash)
			rc="$HOME/.bashrc"
			# Bash auf dem Mac liest nur die erste Datei, die es gibt: keine .profile verdecken.
			if [ "$os" = darwin ]; then
				rc="$HOME/.bash_profile"
				if [ ! -f "$rc" ] && [ -f "$HOME/.profile" ]; then rc="$HOME/.profile"; fi
			fi
			;;
		*) rc="$HOME/.profile" ;;
		esac
		# shellcheck disable=SC2016 # $HOME soll so in der Datei stehen
		line='export PATH="$HOME/.local/bin:$PATH"'
		grep -qsF "$line" "$rc" || printf '\n# PHOSPHOR\n%s\n' "$line" >>"$rc"
		echo
		echo "Fertig. Öffne ein neues Terminal-Fenster und starte PHOSPHOR mit: phosphor"
		;;
	esac
}

main
