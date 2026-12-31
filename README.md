# unipaxtools 配置模板（Claude Code / Codex / Antigravity / FlClash）

面向 Claude Code、Codex CLI、Antigravity 与常用桌面客户端的现成配置仓库，改个 API 密钥就能直接跑通 [unipaxtools](https://us-proxy.unipaxtools.com) 中转。

平时在终端写代码最烦的不是买不到号，而是 Claude、OpenAI、Antigravity 三套协议写法互相打架，动不动红字 401。这个仓库把实测能跑通的环境变量、配置文件、热门模型名和 `FlClash` 放行规则都放在一起，省得每次换电脑重踩一遍坑。

- 3 分钟按量算账与一键配置页：[us-proxy.unipaxtools.com/quickstart/?ref=gh](https://us-proxy.unipaxtools.com/quickstart/?ref=gh)
- 控制台注册与密钥创建：[us-proxy.unipaxtools.com](https://us-proxy.unipaxtools.com)（支持 GitHub / Google 直接登录）
- 带截图的完整图文教程：[us-proxy.unipaxtools.com/docs](https://us-proxy.unipaxtools.com/docs/)
- AI 编程工具与多模型对比目录（90 款工具 / 36 篇实测对比，中英双语）：[www.unipaxtools.com/tools/](https://www.unipaxtools.com/tools/)
- 计费方式：站内汇率 `¥1 = $1` 余额，按量 ¥10 起试；GPT、Antigravity 余额通道当前组倍率为 `×0.5`，Claude 余额通道当前组倍率为 `×1`；单笔满 ¥100 起按结账页实时规则自动加赠；2026-12-31 至 2027-01-06 历史无实付账号首次实付 ¥10–¥29 核验返 $2 一次性余额码、¥30–¥99 返 $5 码（限量 15 张，凭订单联系客服 QQ 495063912 核验，不与满赠叠加）；月套餐登录后在 [充值 / 订阅 → 订阅](https://us-proxy.unipaxtools.com/purchase?tab=subscription) 可选 Claude Pro ¥139 或 Claude Max ¥899（均为 30 天，实际价格、方式与生效状态以结账页为准）

## 3 分钟跑通第一条请求

去 [控制台](https://us-proxy.unipaxtools.com) 登录，充一笔按量余额（¥10 就够把几个主力模型都试一遍），再去 [API 密钥](https://us-proxy.unipaxtools.com/keys) 页创建 Key。**建 Key 时记得看清模型分组**——Claude、GPT/Codex、Antigravity 各自独立，选错分组后面必报 401。

拿到密钥后，图省事的直接点密钥行里的「导入到 CCS」，用开源的 [CC Switch](https://github.com/farion1231/cc-switch) 自动写入地址和 Key；习惯手写配置的，按下面三套协议对号入座就行。

## 三套协议与四大热门模型实操配置

同一个域名下面，Claude、OpenAI 和 Antigravity 三条线路的地址写法完全不一样，抄混了就会报 401 或 404：

| 客户端 / 协议 | 主力模型示例 | Base URL（别抄错后缀） | 鉴权变量 |
|---|---|---|---|
| Claude Code / Claude SDK | `claude-opus-5-6`、`claude-opus-5-5`、`claude-sonnet-5-6` | `https://us-proxy.unipaxtools.com`（**不带 `/v1`，末尾无 `/`**） | `ANTHROPIC_AUTH_TOKEN` |
| Codex CLI / OpenAI SDK | `gpt-6.3-astra`、`gpt-6.1-sol` | `https://us-proxy.unipaxtools.com/v1`（**必须带 `/v1`**） | `OPENAI_API_KEY` |
| Antigravity（Gemini / 带档位模型） | `gemini-4-neon-high`、`gemini-4-neon-xhigh`、`claude-opus-5-5-high` | `https://us-proxy.unipaxtools.com/antigravity`（Gemini 原生走 `/antigravity/v1beta/models`，Claude 协议走 `/antigravity/v1/messages`） | 对应 Antigravity 分组密钥 |

### Claude Code（跑 `claude-opus-5-6` / `claude-opus-5-5`）

```bash
export ANTHROPIC_BASE_URL="https://us-proxy.unipaxtools.com"
export ANTHROPIC_AUTH_TOKEN="你的Claude分组密钥"
export CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1
export CLAUDE_CODE_ATTRIBUTION_HEADER=0
```

VS Code 官方 Claude Code 扩展有时读不到 shell 变量，直接抄仓库里的 [`claude-code/settings.json`](claude-code/settings.json) 放进 `~/.claude/settings.json` 更稳。需要提醒一句，Claude 通道暂不支持 Claude Desktop 桌面端（会报 403），请用 Claude Code CLI 或 VS Code 扩展。

### Codex CLI（跑 `gpt-6.3-astra`）

Codex 新版要求 Node.js 22 或更高版本，先 `node -v` 看一眼再配：

```bash
export OPENAI_BASE_URL="https://us-proxy.unipaxtools.com/v1"
export OPENAI_API_KEY="你的OpenAI分组密钥"
```

用 ChatGPT 桌面端里自带的 Codex 走中转时，登录账号必须是**免费账号**——带 Plus 或 Pro 权限的账号会绕开中转直连官方。

### Antigravity / `gemini-4-neon`

Antigravity 分组走独立前缀 `https://us-proxy.unipaxtools.com/antigravity`，拉模型列表走 `/antigravity/v1/models` 或 `/antigravity/v1beta/models`。写模型名时记得带上档位后缀（比如 `gemini-4-neon-high`、`gemini-4-neon-xhigh`、`gemini-4-neon-medium`），用 CC Switch 一键导入会自动填好地址和主力模型。

### `FlClash` 分流放行规则（本机开代理必看）

中转站国内可以直接连。平时电脑开着 `FlClash`（尤其是全局或 TUN 模式）如果遇到偶发超时、TLS 握手失败，或者开了 CC Switch 本地路由（`127.0.0.1:15721`）流量绕歪了，在 `FlClash` 的规则覆写里把域名和本机回环放直连即可：

```yaml
rules:
  - DOMAIN,us-proxy.unipaxtools.com,DIRECT
  - IP-CIDR,127.0.0.1/32,DIRECT,no-resolve
```

## 401 / 403 排坑速查表

| 报错现象 | 常见原因 | 30 秒处理办法 |
|---|---|---|
| Claude Code 报 `401 / Invalid API key` | 写成了 `ANTHROPIC_API_KEY`，或 `~/.zshrc` 里残留旧官方变量 | 改用 `ANTHROPIC_AUTH_TOKEN`，跑 `unset ANTHROPIC_API_KEY` 并删掉旧配置行 |
| 地址看着没错却报 `401` / `404` | Claude 结尾多了 `/` 或 `/v1`；Codex 忘了加 `/v1`；Antigravity 没走 `/antigravity` 前缀 | 对照上面三套协议表修正，改完后 `source` 或重开终端 |
| 密钥刚建好就 `401` | 密钥所属分组和实际调用的模型对不上 | 去 [API 密钥](https://us-proxy.unipaxtools.com/keys) 页核对分组，不对就重建 |
| Codex 报 `Invalid API key` | `OPENAI_BASE_URL` 改了，`OPENAI_API_KEY` 还是官方旧 Key | 两个变量同时指向中转，检查 `echo $OPENAI_API_KEY` |
| Claude Desktop 报 `403` | Claude 通道已限制 Claude 桌面端接入 | 换用 Claude Code CLI、VS Code 扩展或 CC Switch 的 Claude Code 线路 |
| 控制台「使用记录」一直是空的 | 请求根本没发到中转站，多半是终端未重开或 `FlClash` 路由拦截 | 用 [`examples/curl-claude.sh`](examples/curl-claude.sh) 裸测一条定位本机环境还是密钥问题 |

## 仓库目录索引

| 路径 | 用途 |
|---|---|
| [`claude-code/settings.json`](claude-code/settings.json) | `~/.claude/settings.json`，VS Code 插件与 CLI 通用 |
| [`claude-code/env.sh`](claude-code/env.sh) / [`env.ps1`](claude-code/env.ps1) | Claude Code 的 macOS / Linux / PowerShell 环境变量模板 |
| [`codex/env.sh`](codex/env.sh) / [`env.ps1`](codex/env.ps1) | Codex CLI 环境变量模板 |
| [`clients/cherry-studio.md`](clients/cherry-studio.md) | Cherry Studio / ChatBox 等桌面客户端填法 |
| [`examples/`](examples/) | `curl` 与 Python SDK 最小连通性测试脚本 |
| [`MODELS.md`](MODELS.md) | 全量模型名、分组倍率与档位后缀说明 |
| [`TROUBLESHOOTING.md`](TROUBLESHOOTING.md) | 完整报错对照表（401 / 403 / Node 版本 / CC Switch / Codex 桌面端） |

## 文档与支持

- 完整图文上手指南：[us-proxy.unipaxtools.com/docs](https://us-proxy.unipaxtools.com/docs/)
- 企业对公转账与电子增值税普通发票：[us-proxy.unipaxtools.com/bank-transfer](https://us-proxy.unipaxtools.com/bank-transfer)
- 排错卡住可联系客服 QQ：495063912

## License

MIT
