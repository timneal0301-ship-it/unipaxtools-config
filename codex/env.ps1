# ChatGPT Codex CLI 走 unipaxtools 中转 —— Windows PowerShell
#
# 前置：Node.js 22 或更高
#   npm install -g @openai/codex

# 注意：OpenAI 格式的地址要带 /v1（Claude Code 那边正好相反，不带）
$env:OPENAI_BASE_URL = "https://us-proxy.unipaxtools.com/v1"

# 密钥在 https://us-proxy.unipaxtools.com/keys 创建
$env:OPENAI_API_KEY = "你的API密钥"

# 想永久生效就取消下面两行的注释跑一次，跑完要重开 PowerShell 窗口
# [Environment]::SetEnvironmentVariable("OPENAI_BASE_URL", "https://us-proxy.unipaxtools.com/v1", "User")
# [Environment]::SetEnvironmentVariable("OPENAI_API_KEY", "你的API密钥", "User")
