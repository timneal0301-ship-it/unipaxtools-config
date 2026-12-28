# unipaxtools 配置模板

Claude Code、Codex 和各种客户端接入 [unipaxtools](https://us-proxy.unipaxtools.com) 中转的现成配置文件，拿去改个密钥就能用。

中转站同时兼容 Claude 和 OpenAI 两种 API 格式，所以两边的配置都在这个仓库里。

## 先记住这一条

同一个域名，两套协议的地址写法**是反的**：

| 用途 | 变量 | 值 |
|---|---|---|
| Claude Code / Claude SDK | `ANTHROPIC_BASE_URL` | `https://us-proxy.unipaxtools.com` |
| Codex / OpenAI SDK | `OPENAI_BASE_URL` | `https://us-proxy.unipaxtools.com/v1` |

`ANTHROPIC_` 开头的不带 `/v1`，`OPENAI_` 开头的要带。抄错这一处，报的错是 401，看起来像密钥问题，其实不是。

密钥在控制台的 [API 密钥](https://us-proxy.unipaxtools.com/keys) 页创建。

## 文件在哪

| 路径 | 用途 |
|---|---|
| [`claude-code/settings.json`](claude-code/settings.json) | `~/.claude/settings.json`，VS Code 插件也读这份 |
| [`claude-code/env.sh`](claude-code/env.sh) | macOS / Linux 环境变量 |
| [`claude-code/env.ps1`](claude-code/env.ps1) | Windows PowerShell 环境变量 |
| [`codex/env.sh`](codex/env.sh) | Codex CLI，macOS / Linux |
| [`codex/env.ps1`](codex/env.ps1) | Codex CLI，Windows PowerShell |
| [`clients/cherry-studio.md`](clients/cherry-studio.md) | Cherry Studio / ChatBox 这类客户端怎么填 |
| [`examples/`](examples/) | curl 和 Python 的调用示例 |
| [`MODELS.md`](MODELS.md) | 可用模型名清单与分组价格/倍率（Claude / GPT / Antigravity / Grok） |
| [`TROUBLESHOOTING.md`](TROUBLESHOOTING.md) | 报错对照表 |

## Claude Code

两个环境变量就够：

```bash
export ANTHROPIC_BASE_URL="https://us-proxy.unipaxtools.com"
export ANTHROPIC_AUTH_TOKEN="你的API密钥"
```

变量名是 `ANTHROPIC_AUTH_TOKEN`，不是 `ANTHROPIC_API_KEY`。地址结尾不要斜杠。

`export` 只在当前终端窗口有效，关掉就没了。想一直生效，把 [`claude-code/env.sh`](claude-code/env.sh) 的内容贴进 `~/.zshrc`（macOS）或 `~/.bashrc`（Linux），再 `source` 一下。

在 VS Code 里用 Claude Code 插件的话，用 [`claude-code/settings.json`](claude-code/settings.json) 更稳——插件不一定读得到 shell 里的变量。

图形化管理多个服务商可以用 [CC Switch](https://github.com/farion1231/cc-switch)，添加供应商时请求地址填 `https://us-proxy.unipaxtools.com`。Claude 通道暂不支持 Claude 桌面端（Claude Desktop）接入，请使用 Claude Code CLI 或 VS Code 官方扩展。

## Codex

```bash
export OPENAI_API_KEY=你的API密钥
export OPENAI_BASE_URL=https://us-proxy.unipaxtools.com/v1
```

两个变量必须都指向 unipaxtools。只改了地址、`OPENAI_API_KEY` 还留着 OpenAI 官方那个，会报 Invalid API key。

Codex 对 Node 版本有要求，得 22 或更高。装完运行报 `Cannot find module` 多半就是 Node 太旧。

## 直接调 API

Base URL 是 `https://us-proxy.unipaxtools.com`，OpenAI 格式的端点是 `/v1/chat/completions`，Claude 格式的是 `/v1/messages`。示例见 [`examples/`](examples/)。

## 完整教程

带截图的图文版在 [us-proxy.unipaxtools.com/docs](https://us-proxy.unipaxtools.com/docs/)，从注册充值到各个工具的接入都有。

## License

MIT
