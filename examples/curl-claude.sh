#!/usr/bin/env bash
# Claude 格式调用
# 端点是 /v1/messages，鉴权走 x-api-key，还得带 anthropic-version

curl https://us-proxy.unipaxtools.com/v1/messages \
  -H "Content-Type: application/json" \
  -H "x-api-key: 你的API密钥" \
  -H "anthropic-version: 2023-06-01" \
  -d '{
    "model": "claude-sonnet-5-6",
    "max_tokens": 1024,
    "messages": [
      {"role": "user", "content": "你好"}
    ]
  }'
