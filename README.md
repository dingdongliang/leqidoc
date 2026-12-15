# 乐企接入文档

外部系统对接乐企开放平台、税务共享通道时看这里。阅读站在 [https://dingdongliang.github.io/leqidoc/](https://dingdongliang.github.io/leqidoc/)，左侧分册可切换，页内可搜索接口代码和字段名。

文档源是 Markdown。业务仓库重新生成接入文档后，在本仓库执行 `./sync-from-solid-boot.sh`，提交并推送到 `main`，刷新本页即为最新版。

## 分册

| 分册 | 读者 | 内容 |
| --- | --- | --- |
| [开放平台总册](overview.md) | 走 `POST /v6/leqi/interface` 的研发 | 统一入口、信封、加解密、代码表 |
| [开票](issue.md) | 开票对接 | 数电开具及授信、红字、成品油等接口字段 |
| [用票](usage.md) | 用票对接 | 归集、抵扣勾选、退税、入账、查验 |
| [税务共享通道](channel.md) | 走 `POST /QDSKD.do` 的研发 | 旧版扁平协议、`ywlx` 路由 |
| [联用认证](swgx.md) | 联用实人认证 | 二维码、授权码、用户令牌 |

申报分册尚未纳入。生成文件出现在 `solid-boot/docs/generated` 后，重新执行同步脚本即可。

## 怎么看

打开 [https://dingdongliang.github.io/leqidoc/](https://dingdongliang.github.io/leqidoc/)。站点从本仓库 `main` 分支的根目录发布，入口是 `index.html`。推送到 `main` 后，GitHub 会自动更新站点。
