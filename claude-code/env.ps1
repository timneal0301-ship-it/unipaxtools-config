# Claude Code 走 unipaxtools 中转 —— Windows PowerShell
#
# 临时用：直接把下面几行贴进 PowerShell 窗口，只对这个窗口有效
# 长期用：跑一次本文件底部那两行 SetEnvironmentVariable，写进用户级环境变量，之后新开的窗口都带着

# 注意：不带 /v1，结尾不要斜杠
$env:ANTHROPIC_BASE_URL = "https://us-proxy.unipaxtools.com"

# 注意：变量名是 ANTHROPIC_AUTH_TOKEN，不是 ANTHROPIC_API_KEY
# 密钥在 https://us-proxy.unipaxtools.com/keys 创建
$env:ANTHROPIC_AUTH_TOKEN = "你的API密钥"

# 可选
$env:CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC = "1"
$env:CLAUDE_CODE_ATTRIBUTION_HEADER = "0"

# 想永久生效就取消下面两行的注释跑一次，跑完要重开 PowerShell 窗口才读得到
# [Environment]::SetEnvironmentVariable("ANTHROPIC_BASE_URL", "https://us-proxy.unipaxtools.com", "User")
# [Environment]::SetEnvironmentVariable("ANTHROPIC_AUTH_TOKEN", "你的API密钥", "User")
