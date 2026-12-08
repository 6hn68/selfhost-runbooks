# selfhost-runbooks（中文版）

[English version](README.md)（英文版是正本，下面只翻译服务表和 4 份已实测的手册简介）

**想找人帮你装到自己的机器上？** 全程屏幕共享，你自己输入所有密码，我不保存任何密码。

| 服务 | 价格 | 购买 |
|---|---|---|
| 本地 AI：llama.cpp + 聊天页 + OpenAI 兼容接口 | $149 | [Gumroad](https://6hn68.gumroad.com/l/vheofb) |
| Gitea + 每夜备份 + HTTPS（全套办公组合含 ONLYOFFICE、Bitwarden Lite、Netdata：$399，先邮件联系） | $199 | [Gumroad](https://6hn68.gumroad.com/l/ooydy) |
| Standard Notes 同步或 Monica 联系人 | $149 | [Gumroad](https://6hn68.gumroad.com/l/zebwbu) |
| 三件套全包 | $449 | [Gumroad](https://6hn68.gumroad.com/l/jupych) |

不确定自己的机器能不能装？先花 $9 做个适配检查：[Fit check — will self-hosted AI run on your machine?](https://6hn68.gumroad.com/l/loqwpc)——全额抵安装费，装不起来全额退。装完会看到什么，先看 [装完长什么样](installed-looks-like.md)。

如果付费 API 或厂商自己的托管版对你更便宜，我会直说并退款。不确定合不合适，先读 [FIT.md](FIT.md)。有问题先问：6hn68@proton.me

给代理商和 MSP：我也可以做你客户的分包安装，细节见 [services.md](services.md)。

把常见开源工具装到自己机器上的简短实测笔记。每页都写了实际跑了什么、在什么机器上、用了多久、中间坏了什么。

实测机：4 核 CPU（限 1.5 核）、8 GB 内存、Ubuntu 24.04、无 GPU、无 Docker。

| 工具 | 能给你什么 | 实测机上用时 | 备注 |
|---|---|---|---|
| [llama.cpp](llama-cpp.md) | 本地跑的聊天 + OpenAI 兼容接口，数据不出机器 | 从下载到第一句回答 53 秒 | 0.5B 模型，CPU 上约 6 tokens/秒 |
| [Gitea](gitea.md) | 私有的代码托管，像个自己家的 GitHub | 2 分 38 秒 | 不许用 root 跑；git 配置路径有个坑 |
| [Monica](monica.md) | 个人通讯录：联系人、笔记、提醒 | 约 25 分钟（大半是下载） | 慢网络下 Composer 10 秒连接超时；记得设 MONICA_SELF_HOSTED=true |
| [Standard Notes](standard-notes.md) | 加密笔记同步服务器 | 约 15 分钟 | npm 包有几个没发布的依赖，用 overrides 修好 + 本地跑一个 Redis |

实测时间汇总在 [TIMINGS.md](TIMINGS.md)。踩过的坑都在 [TROUBLESHOOTING.md](TROUBLESHOOTING.md)，也可查 [errors.json](errors.json)。

更多页面随实测陆续加上来。付费安装细节：[services.md](services.md)。
