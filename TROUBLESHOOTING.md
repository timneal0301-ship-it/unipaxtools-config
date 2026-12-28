# 报错对照表

按报错信息找。找不到的，控制台的[使用记录](https://us-proxy.unipaxtools.com/usage)页能看出请求到底有没有打到中转站——那页是空的，说明请求压根没发过来。

## 403 / 暂不支持 Claude 桌面端（Claude Desktop）

Claude 通道（`/v1/messages`）已限制 Claude 桌面端接入，使用 Claude Desktop 连接时会直接返回 `403`。

平时使用 Claude 通道请改用 Claude Code CLI、VS Code 官方 Claude Code 扩展，或在 CC Switch 中选择 Claude Code 线路。ChatGPT 桌面端和 Antigravity 通道不受影响。

## 401 / Invalid API key

三个原因，从上往下排查：

**变量名写错了。** Claude Code 认的是 `ANTHROPIC_AUTH_TOKEN`。写成 `ANTHROPIC_API_KEY` 不会报「变量不存在」，会报 401。

**地址结尾多了斜杠。** `https://us-proxy.unipaxtools.com/` 不行，去掉最后那个 `/`。

**密钥分组和调用的模型对不上。** 创建密钥时选了某个模型分组，实际调的模型不在这个分组里就是 401。去 [API 密钥](https://us-proxy.unipaxtools.com/keys)页看这个 Key 覆盖哪些模型。

Codex 这边还有第四种：`OPENAI_BASE_URL` 改了、`OPENAI_API_KEY` 还留着 OpenAI 官方那个。两个变量必须都换成中转的。

## 地址带不带 `/v1`

抄错这处报的也是 401，看着像密钥问题：

| 变量 | 值 |
|---|---|
| `ANTHROPIC_BASE_URL` | `https://us-proxy.unipaxtools.com` |
| `OPENAI_BASE_URL` | `https://us-proxy.unipaxtools.com/v1` |

Claude 的不带，OpenAI 的带。

## 客户端拉不到模型列表 / 下拉框是空的

先确认填了正确的 API 密钥——`/v1/models` 需要鉴权，并且只返回当前密钥所在分组的模型（Antigravity 分组走 `/antigravity/v1/models`）。有些客户端拉列表的路径拼得不对，或者刚上新的模型还没出现在列表里，直接手填模型名就行，参考 [MODELS.md](MODELS.md)。

## 模型名写了但报错找不到模型

对着 [MODELS.md](MODELS.md) 核一遍。几个容易写错的地方：最新 Claude 5.6 写法是 `claude-opus-5-6` / `claude-sonnet-5-6`；老的 4.5 Haiku 必须带日期后缀（`claude-haiku-4-5-20251001`）；带 `-medium` / `-high` / `-low` 档位后缀的是 Antigravity 分组模型，要配 Antigravity 分组的密钥和 `/antigravity` 地址。

## no available accounts / 无可用账号

这个不是你配错了，是该模型分组当前没有可用上游。等会儿重试，或者换个模型。一直报就找客服（QQ 495063912）。

## command not found: claude

先关掉终端重开一个，让 PATH 生效。还不行就用 npm 重装一次：

```bash
npm install -g @anthropic-ai/claude-code
```

装完 `claude --version` 出版本号才算成。

## 安装脚本报 403 或者网络超时

网络问题。挂代理重试，或者改用 npm 装。

## The token '&&' is not a valid statement separator

你在 PowerShell 里跑了 CMD 的命令。换成 PowerShell 那条（`irm https://claude.ai/install.ps1 | iex`）。

## 'irm' is not recognized as an internal or external command

反过来了，你在 CMD 里跑了 PowerShell 的命令。换成 CMD 那条：

```cmd
curl -fsSL https://claude.ai/install.cmd -o install.cmd && install.cmd
```

## Cannot find module（Codex）

Node 版本太旧。Codex 新版要 Node 22 或更高，去 [nodejs.org](https://nodejs.org/zh-cn/download) 升级 LTS。

`node -v` 看当前版本。

## CC Switch 切换后 Claude Code 没反应

CC Switch 支持热切换，一般不用重启。真没反应就在终端重新跑一次 `claude`；ChatGPT 桌面客户端要完全退出再开（Claude 通道暂不支持 Claude 桌面端）。

## CC Switch 提示要先启动路由服务

配「自动故障转移」之前得先开路由。顺序是：设置 → 路由 → 本地路由，打开**路由总开关**，再回去配故障转移队列。

## ChatGPT 桌面客户端不走中转

登录用的账号有 Plus 或 Pro 权限。有付费权限的账号，客户端会直连 OpenAI 自家服务器。换一个**免费**账号登录，登完完全退出再重开。

## 充值了余额没到账 / 付款了套餐没开通

正常几秒内就到。超过 1 分钟还没动静，去[我的订单](https://us-proxy.unipaxtools.com/orders)页复制订单号找客服。

充值是 1:1，充 ¥1 到账 $1；单笔满 ¥100 赠 +5%、满 ¥300 赠 +8%、满 ¥500 赠 +10%、满 ¥1000 赠 +15%。

## 套餐还在有效期内但用不了

日、周、月三个限额同时生效，任意一个用满都会停到下个周期。比如 Claude Max 是日 $100 / 周 $700 / 月 $3000（倍率 ×1），某天用满 $100 就得等第二天重置；ChatGPT、Antigravity 与 Grok 通道倍率为 ×0.5，具体分组倍率见 [MODELS.md](MODELS.md)。

## 密钥忘了

找不回来。去 [API 密钥](https://us-proxy.unipaxtools.com/keys)页删掉旧的重新建一个。

## 还是不行

客服 QQ：495063912
