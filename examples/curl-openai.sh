#!/usr/bin/env bash
# OpenAI 格式调用（GPT 系列）
# 端点是 /v1/chat/completions，鉴权走 Authorization: Bearer

curl https://us-proxy.unipaxtools.com/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer 你的API密钥" \
  -d '{
    "model": "gpt-6.3-astra",
    "messages": [
      {"role": "user", "content": "你好"}
    ]
  }'
