# 可用模型名

先说一件会浪费你半小时的事：**这里没有 `/v1/models` 接口**，请求它返回 404。

所以那些「点一下自动拉取模型列表」的客户端，在这儿拉不到东西，下拉框会是空的。模型名得自己手填，从下面抄。

## Claude 系列

走 `ANTHROPIC_BASE_URL`（裸域名，不带 `/v1`）或者 `/v1/messages`。

```
claude-opus-4-8
claude-opus-4-7
claude-opus-4-6
claude-opus-4-5-20251101
claude-sonnet-5
claude-sonnet-4-6
claude-sonnet-4-5-20250929
claude-haiku-4-5-20251001
claude-fable-5
```

两个容易写错的地方：

- **没有 `claude-opus-5`**，最高到 `claude-opus-4-8`。
- **haiku 必须带日期**，`claude-haiku-4-5` 不认，要写 `claude-haiku-4-5-20251001`。

Claude Code 和 Claude 桌面客户端默认会发它们自己的模型名，正好撞上这两条。用 CC Switch 的话预设里已经做好映射了，手动配的话自己注意。

## GPT 系列

走 `OPENAI_BASE_URL`（要带 `/v1`）。

```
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
gpt-image-1
gpt-image-1.5
gpt-image-2
```

Codex CLI 默认用 `gpt-5.6-sol`。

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

创建密钥时选了哪个分组，就只能调那个分组里的模型。拿 Claude 分组的密钥去调 `gpt-5.6`，报的是 401，看着像密钥错了，其实是分组不匹配。

分组按平台分：Claude 一组、GPT 一组、Grok 一组，余额模式和订阅套餐各自独立。在 [API 密钥](https://us-proxy.unipaxtools.com/keys)页能看到当前密钥覆盖哪些。
