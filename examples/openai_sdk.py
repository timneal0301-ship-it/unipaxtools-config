"""OpenAI SDK 接入 unipaxtools。

原来的代码基本不用动，把 base_url 和 api_key 换掉就行。
base_url 要带 /v1。
"""

from openai import OpenAI

client = OpenAI(
    api_key="你的API密钥",
    base_url="https://us-proxy.unipaxtools.com/v1",
)

resp = client.chat.completions.create(
    model="gpt-6.3-astra",
    messages=[{"role": "user", "content": "你好"}],
)
print(resp.choices[0].message.content)
