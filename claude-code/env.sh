#!/usr/bin/env bash
# Claude Code 走 unipaxtools 中转 —— macOS / Linux
#
# 临时用：source 这个文件，只对当前终端窗口有效
# 长期用：把下面两行 export 贴进 ~/.zshrc（macOS）或 ~/.bashrc（Linux），再 source 一下

# 注意：不带 /v1，结尾不要斜杠
export ANTHROPIC_BASE_URL="https://us-proxy.unipaxtools.com"

# 注意：变量名是 ANTHROPIC_AUTH_TOKEN，不是 ANTHROPIC_API_KEY
# 密钥在 https://us-proxy.unipaxtools.com/keys 创建
export ANTHROPIC_AUTH_TOKEN="你的API密钥"

# 下面两个可选，不填也能正常用
# 关掉非必要的遥测请求
export CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1
# 去掉 git 提交里的署名头
export CLAUDE_CODE_ATTRIBUTION_HEADER=0
