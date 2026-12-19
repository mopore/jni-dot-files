#!/usr/bin/env bash

set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

if (( $# > 1 )); then
	echo "Usage: $0 [github|azure]" >&2
	exit 2
fi
profile=${1:-github}
if (( $# == 0 )) && [[ -t 0 ]]; then
	printf '1) GitHub Copilot (existing multi-provider setup)\n2) Azure OpenAI (Azure only)\n'
	read -r -p "Choose a profile [1]: " profile
fi
case "$profile" in
	1|github|"") config=opencode.jsonc ;;
	2|azure) config=opencode-azure.jsonc ;;
	*) echo "Choose github or azure." >&2; exit 2 ;;
esac
if [[ ! -r "$config" ]]; then
	echo "Cannot read $config" >&2
	exit 1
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

echo "OpenCode configuration has been installed!"
echo
echo "Use: \"opencode --continue\" to continue last session"
echo "Use: \"opencode run < instructions.md\" to paste instructions"
echo "Use: \"Ctrl+X, T\" to toggle thinking blocks"
echo
if [[ "$config" == opencode-azure.jsonc ]]; then
	echo "Azure only: use /connect → Azure → API key with your EU resource name and key."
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
