#!/usr/bin/env bash
# ChatGPT Codex CLI 走 unipaxtools 中转 —— macOS / Linux
#
# 前置：Node.js 22 或更高。装完跑 codex 报 Cannot find module 多半就是 Node 太旧。
#   npm install -g @openai/codex
#
# 临时用：source 这个文件
# 长期用：把下面两行 export 贴进 ~/.zshrc 或 ~/.bashrc

# 注意：OpenAI 格式的地址要带 /v1（Claude Code 那边正好相反，不带）
export OPENAI_BASE_URL=https://us-proxy.unipaxtools.com/v1

# 密钥在 https://us-proxy.unipaxtools.com/keys 创建
export OPENAI_API_KEY=你的API密钥

# 两个变量必须都指向 unipaxtools。
# 以前配过官方的，去 ~/.zshrc / ~/.bashrc 里把老的那行删掉，
# 否则重开终端又被盖回去，报 Invalid API key。
