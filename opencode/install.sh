#!/usr/bin/env bash

set -euo pipefail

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
cp ./opencode.jsonc "$OPEN_CODE_CONFIG_DIR/opencode.jsonc"
cp ./cli.json "$OPEN_CODE_CONFIG_DIR/cli.json"
cp -r ./skills/ "$OPEN_CODE_CONFIG_DIR/skills"

# Note: We do not need the example agent, hence the commented copy line
#
# cp -r ./agent "$OPEN_CODE_CONFIG_DIR/agent"

echo "OpenCode configuration has been installed!"
echo
echo "Use: \"opencode auth login\" to login with GitHub"
echo "Use: \"opencode auth login --provider openai\" for OpenAI directly"
echo "Use: \"opencode --continue\" to continue last session"
echo "Use: \"opencode run < instructions.md\" to paste instructions"
echo "Use: \"Ctrl+X, T\" to toggle thinking blocks"
echo
echo "For Cerebras add API Key as \"CEREBRAS_API_KEY\" in \$ZSH_CUSTOM/extra_envs.zsh"
echo
echo "Ollama models referenced by opencode.jsonc:"
echo
echo "Ollama (nzxtlinux):"
echo "  ollama pull jni-qwen3-coder"
echo "  ollama pull jni-devstral-small"
echo
echo "Ollama (MacBook):"
echo "  ollama pull gemma4:26b"
echo "  ollama pull gpt-oss:20b"
echo "  ollama pull qwen3.8:27b"
echo "  ollama pull jni-qwen3-coder"
echo
echo "Ollama (jnimacstudio):"
echo "  ollama pull gemma4:26b"
echo "  ollama pull gemma4:31b"
echo "  ollama pull gpt-oss:120b"
echo "  ollama pull jni-qwen3-coder-next"
echo "  ollama pull qwen4:35b-a3b-nvfp4"
echo "  ollama pull qwen4:35b-a3b-dflash2-nvfp4"
echo "  ollama pull qwen3.8:27b"
