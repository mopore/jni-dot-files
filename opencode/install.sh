#!/usr/bin/env bash

set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

if (( $# != 0 )); then
	echo "Usage: $0" >&2
	exit 2
fi

profile=$(printf '%s\n' 'default (github)' 'Azure EU' |
	fzf --layout=reverse --no-sort --prompt='OpenCode profile > ')
case "$profile" in
	'default (github)') config=opencode.jsonc ;;
	'Azure EU') config=opencode-azure-eu.jsonc ;;
	*) exit 1 ;;
esac
if [[ ! -r "$config" ]]; then
	echo "Cannot read $config" >&2
	exit 1
fi

if [[ "$profile" == 'Azure EU' ]]; then
	missing=()
	[[ -n "${AZURE_OPENAI_EU_RESOURCE_NAME:-}" ]] || missing+=(AZURE_OPENAI_EU_RESOURCE_NAME)
	[[ -n "${AZURE_OPENAI_EU_API_KEY:-}" ]] || missing+=(AZURE_OPENAI_EU_API_KEY)
	if (( ${#missing[@]} )); then
		{
			echo "Azure EU profile not installed. Missing: ${missing[*]}"
			echo 'Export the missing variables in $ZSH_CUSTOM/extra_envs.zsh or your shell environment:'
			for name in "${missing[@]}"; do
				case "$name" in
					AZURE_OPENAI_EU_RESOURCE_NAME) echo '  export AZURE_OPENAI_EU_RESOURCE_NAME="<resource name without .openai.azure.com>"' ;;
					AZURE_OPENAI_EU_API_KEY) echo '  export AZURE_OPENAI_EU_API_KEY="<Azure OpenAI EU API key>"' ;;
				esac
			done
			echo 'Reload your shell and rerun the installer.'
		} >&2
		exit 1
	fi
fi

OPEN_CODE_CONFIG_DIR="${HOME}/.config/opencode"

if [ ! -d "$OPEN_CODE_CONFIG_DIR" ]; then
	mkdir -p "$OPEN_CODE_CONFIG_DIR"
fi

rm -f "$OPEN_CODE_CONFIG_DIR/AGENTS.md" || true
rm -f "$OPEN_CODE_CONFIG_DIR/config.json" || true
rm -f "$OPEN_CODE_CONFIG_DIR/config.jsonc" || true
rm -f "$OPEN_CODE_CONFIG_DIR/opencode.jsonc" || true
rm -f "$OPEN_CODE_CONFIG_DIR/cli.json" || true
rm -rf "$OPEN_CODE_CONFIG_DIR/agent" || true
rm -rf "$OPEN_CODE_CONFIG_DIR/skills" || true

cp ./AGENTS.md "$OPEN_CODE_CONFIG_DIR/AGENTS.md"
cp "$config" "$OPEN_CODE_CONFIG_DIR/opencode.jsonc"
cp ./cli.json "$OPEN_CODE_CONFIG_DIR/cli.json"
cp -r ./skills/ "$OPEN_CODE_CONFIG_DIR/skills"

# Note: We do not need the example agent, hence the commented copy line
#
# cp -r ./agent "$OPEN_CODE_CONFIG_DIR/agent"

# Restart the background server to pick up configuration
# and environment variable changes.
opencode service restart

echo "OpenCode configuration has been installed!"
echo
echo "Use: \"opencode --continue\" to continue last session"
echo "Use: \"opencode run < instructions.md\" to paste instructions"
echo "Use: \"Ctrl+X, T\" to toggle thinking blocks"
echo
if [[ "$config" == opencode-azure-eu.jsonc ]]; then
	echo "Azure EU: OpenCode reads AZURE_OPENAI_EU_RESOURCE_NAME and AZURE_OPENAI_EU_API_KEY from the environment."
	echo "Check the selected deployment with /models before sending code."
else
	echo "Use: \"opencode auth login\" to login with GitHub"
	echo "Use: \"opencode auth login --provider openai\" for OpenAI directly"
	echo "For Cerebras add API Key as \"CEREBRAS_API_KEY\" in \$ZSH_CUSTOM/extra_envs.zsh"
	echo
	echo "Ollama pull commands:"
	echo "  ollama pull qwen4:35b-a3b-nvfp4"
	echo "  ollama pull qwen4:35b-a3b-dflash2-nvfp4"
fi
