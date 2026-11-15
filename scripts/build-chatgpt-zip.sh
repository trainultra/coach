#!/bin/sh
# Builds dist/train-ultra-chatgpt.zip for the OpenAI plugin directory:
# chatgpt/plugin.json and chatgpt/mcp.json (remote server, OAuth with DCR),
# plus the shared skill and icon. The root plugin.json and mcp.json stay
# for Hermes and other Agent Plugins hosts.
set -eu
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp chatgpt/plugin.json chatgpt/mcp.json README.md LICENSE "$work/"
mkdir -p "$work/assets" "$work/skills"
cp assets/icon.png "$work/assets/"
cp -R skills/train-ultra "$work/skills/"
mkdir -p dist
rm -f dist/train-ultra-chatgpt.zip
(cd "$work" && zip -qr - .) > dist/train-ultra-chatgpt.zip
unzip -l dist/train-ultra-chatgpt.zip
