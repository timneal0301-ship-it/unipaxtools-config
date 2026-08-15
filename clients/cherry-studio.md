# Cherry Studio / ChatBox 这类客户端

这些客户端都是在设置里手填一个 OpenAI 兼容的服务商，填法一样。

| 字段 | 填什么 |
|---|---|
| API 类型 / 提供商 | OpenAI |
| API 地址 / Base URL | `https://us-proxy.unipaxtools.com` |
| API 密钥 | 你在[控制台](https://us-proxy.unipaxtools.com/keys)创建的 Key |
| 模型 | 填已支持的模型名 |

有的客户端会自己在地址后面补 `/v1`，有的不会。填完点一下「检查 / 测试连接」，通了再用；不通就试试把地址换成 `https://us-proxy.unipaxtools.com/v1` 再测一次。

判断请求有没有真的走中转，去控制台的**使用记录**页看。那页是空的就说明请求根本没到中转站，还在打官方地址。

## Codex 的 IDE 扩展

VS Code / Cursor / Windsurf 的 Codex 扩展（作者 OpenAI，扩展 ID `openai.chatgpt`），登录时选「API Key」模式，地址填 `https://us-proxy.unipaxtools.com/v1`，Key 填中转的。扩展版本太老、不支持自定义地址的，就退回命令行 CLI。

## ChatGPT 桌面客户端

这个有个坑：必须用**免费的** ChatGPT 账号登录。账号上有 Plus / Pro 权限的话，客户端会直连 OpenAI 自家服务器，根本不走中转。

顺序是先用 [CC Switch](https://github.com/farion1231/cc-switch) 把 Codex 切到 unipaxtools，再打开桌面客户端登录，登完完全退出再重开。
