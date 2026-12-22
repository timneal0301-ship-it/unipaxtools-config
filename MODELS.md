# 可用模型名

站上提供 `/v1/models` 接口（需带 API 密钥，返回当前密钥所在分组可用的模型；Antigravity 分组走 `/antigravity/v1/models` 或 `/antigravity/v1beta/models`）。如果客户端不支持自动拉取，或者想手动指定模型，直接从下面抄。

## Claude 系列

走 `ANTHROPIC_BASE_URL`（裸域名，不带 `/v1`）或者 `/v1/messages`。

```
claude-opus-5-6
claude-sonnet-5-6
claude-opus-5-5
claude-sonnet-5-5
claude-haiku-5-5
claude-opus-5
claude-sonnet-5
claude-opus-4-8
claude-opus-4-7
claude-opus-4-6
claude-opus-4-5-20251101
claude-sonnet-4-6
claude-sonnet-4-5-20250929
claude-haiku-4-5-20251001
claude-fable-5-2
claude-fable-5-1
claude-fable-5
```

主推最新的 `claude-opus-5-6` 和 `claude-sonnet-5-6`。如果还在用老的 4.5 系列，注意 Haiku 必须带日期后缀，`claude-haiku-4-5` 写成 `claude-haiku-4-5-20251001`；5.5 系列直接写 `claude-haiku-5-5` 就行。

## GPT 系列

走 `OPENAI_BASE_URL`（要带 `/v1`）。

```
gpt-6.3-astra
gpt-6.2-sol
gpt-6.2-astra
gpt-6.1-sol
gpt-6.1-terra
gpt-6
gpt-6-astra
gpt-6-sol
gpt-6-luna
gpt-5.6
gpt-5.6-sol
gpt-5.6-terra
gpt-5.6-luna
gpt-5.5
gpt-5.4
gpt-5.4-mini
gpt-5.3-codex-spark
gpt-5.2
codex-auto-review
```

画图的：

```
gpt-image-2.6-flare
gpt-image-2.6-sunburst
gpt-image-2.5-flare
gpt-image-2.5-sunburst
gpt-image-2
gpt-image-1.5
gpt-image-1
```

Codex CLI 常用 `gpt-6.1-sol` 或 `gpt-6.3-astra`。

## Antigravity 分组

走独立前缀 `https://us-proxy.unipaxtools.com/antigravity`（Claude 协议 `/antigravity/v1/messages`，Gemini 原生 `/antigravity/v1beta/models`）。控制台里用 CC Switch 一键导入会自动填好地址和主力模型。

```
claude-opus-5-5-medium
claude-opus-5-5-high
claude-opus-5-5-low
claude-sonnet-5-5-medium
claude-sonnet-5-5-high
claude-sonnet-5-5-low
gemini-4-neon-xhigh
gemini-4-neon-high
gemini-4-neon-medium
gemini-4-neon-low
gemini-helium-xhigh
gemini-helium-high
gemini-helium-medium
gemini-4-carbon-high
gemini-4-carbon-medium
gemini-nano-banana-3
```

## Grok 系列

```
grok-4.5
grok-4.3
grok-build-0.1
grok-composer-2.5-fast
grok-4.20-0309-reasoning
grok-4.20-0309-non-reasoning
grok-4.20-multi-agent-0309
```

图片和视频：

```
grok-imagine
grok-imagine-image
grok-imagine-image-quality
grok-imagine-edit
grok-imagine-video
grok-imagine-video-1.5
```

## 密钥分组要对得上

创建密钥时选了哪个分组，就只能调那个分组里的模型。拿 Claude 分组的密钥去调 `gpt-6.3-astra` 或 Antigravity 分组的带档位模型，报的是 401，看着像密钥错了，其实是分组不匹配。

分组按平台分：Claude、GPT、Antigravity、Grok 各有独立分组，余额模式和订阅套餐也是分开的。在 [API 密钥](https://us-proxy.unipaxtools.com/keys)页能看到当前密钥覆盖哪些。
