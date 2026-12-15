# 税务共享通道 · 乐企对接说明

> **读者**：税务共享系统研发人员。  
> **目标**：阅读本文档及分册，完成经 `POST /QDSKD.do` 的开票、用票、联用认证等对接开发。  
> **字段定义**：各业务接口的请求/返回字段见对应分册；本文只说明**统一入口、信封、加解密、响应格式**。

---

## 1. 接入模型

税务共享经**旧版扁平协议**接入乐企，与开放平台 `POST /v6/leqi/interface`（嵌套 `body` 信封）是**两套入口**，请勿混用。

| 项目 | 说明 |
| --- | --- |
| **HTTP 方法** | `POST` |
| **统一入口** | `/QDSKD.do` |
| **进项备选入口** | `/digital/jxgl/**`（与 `/QDSKD.do` 同一处理链，按 `ywlx` 转发） |
| **平台开关** | `solid.leqi.open-channel=old`（未开启时入口不可用） |
| **业务区分** | 请求 JSON 顶层字段 `ywlx` |
| **发起方税号** | `sqnsrsbh`（亦接受 `nsrsbh`）；除 `DQYGL` 外必填 |
| **字符集** | UTF-8 |
| **HTTP 状态码** | 业务成功/失败均为 **200**，以响应体内容判断 |

---

## 2. 请求信封

旧通道为**扁平 JSON**：信封字段与业务字段**同级**，无嵌套 `body` / `name`。

| 字段 | 必填 | 说明 |
| --- | --- | --- |
| `ywlx` | 是 | 业务类型；可用旧别名（如 `FPKJ`）或乐企官方码（如 `QDFPSC`），见 §5 |
| `sqnsrsbh` | 视接口 | 发起方纳税人识别号；亦接受 `nsrsbh`。`DQYGL` 可不传，其余接口必填 |
| `ywqqlsh` | 建议 | 业务请求流水号；成功/失败均回显 |
| `ywzdbs` | 否 | 业务终端标识 |
| `ywly` | 否 | 业务来源：`00` / `01` / `02`（**不是**响应格式标识） |
| `callBackUrl` | 否 | 异步回调地址；亦接受 `callbackUrl` |
| 其余字段 | 视 `ywlx` | 业务参数，与信封字段同级；字段定义见各分册 |

**信封明文示例**（开票 `FPKJ`，加密前）：

```json
{
  "ywlx": "FPKJ",
  "sqnsrsbh": "91110000MA01234567",
  "ywqqlsh": "20260821120000001",
  "fphm": "25312000000012345678",
  "lzfpbz": "0",
  "ptbh": "直连单位乐企ID",
  "fppz": "02",
  "xsfnsrsbh": "91110000MA01234567",
  "xsfmc": "示例销方",
  "gmfmc": "示例购方",
  "hjje": 100.00,
  "hjse": 13.00,
  "jshj": 113.00,
  "kpr": "张三",
  "ip": "192.168.1.10",
  "macdz": "00-11-22-33-44-55",
  "kprq": "2026-08-21 12:00:00"
}
```

> **与开放平台分册对照**：分册（如 [issue.md](issue.md)）中的「请求示例」若写在 `body` 内，接入本通道时须**上提为顶层字段**，与 `ywlx`、`sqnsrsbh` 同级。

---

## 3. 加解密

与开放平台共用平台配置 **`solid.aes`**（`OldChannelController` 注释：AES 与官方入口共用 `solid.aes`）。

**开关**：`solid.aes.status`（`1` 开启 / `0` 关闭）。对接双方须约定同一密钥。

**算法**：`AES/ECB/PKCS5Padding`（JDK 标准 `Cipher` 实现）。

**密钥**：UTF-8 字符串，字节长度须为 **16 / 24 / 32**（对应 AES-128 / 192 / 256）。

**请求**（`status=1`）：

1. 将 §2 所示 JSON **整体**序列化为 UTF-8 字符串；
2. 使用约定密钥 AES 加密；
3. 对密文做 **Base64** 编码；
4. 将 Base64 字符串作为 HTTP Body 提交（`Content-Type: text/plain`）。

业务字段为明文 JSON 属性，**不再二次加密**。

**响应**（`status=1`）：

1. 响应体为 Base64 密文字符串（`Content-Type: text/plain`）；
2. Base64 解码 → AES 解密 → UTF-8 JSON；
3. 解密后为 §4 所示完整对外响应。

**关闭加密**（`status=0`）：请求/响应均为 `application/json` 明文。

**注意**：

- 各分册「请求示例」「返回示例」均为 **解密后的明文**；实际上线须按本节加解密。
- 密钥线下交换，勿写入客户端代码仓库或日志。
- 请求报文中**禁止**使用 `\uXXXX` 形式 Unicode 转义，否则平台直接拒绝。
- 解密失败返回业务错误，请检查密钥、Base64 及 UTF-8 编码是否一致。

---

## 4. 响应

HTTP 始终 **200**。结构与开放平台不同：顶层为 `ywlx` / `ywqqlsh`，业务结果在 **`Response.Data`（JSON 字符串）** 或 **`Response.Error`** 中。

### 4.1 成功

`Response.Data` 为 **JSON 字符串**，须再 `JSON.parse` 一次。下文及分册中的「返回参数」描述的是 **Data 解析后** 的对象。

```json
{
  "ywqqlsh": "20260821120000001",
  "ywlx": "FPKJ",
  "Response": {
    "RequestId": "a1b2c3d4e5f6g7h8",
    "Data": "{\"ywqqlsh\":\"20260821120000001\",\"fphm\":\"25312000000012345678\",\"kprq\":\"2026-08-21 12:00:00\"}"
  }
}
```

### 4.2 失败

`Response.Error.Code` 固定 **`"01"`**；`Message` 为可读错误说明。

```json
{
  "ywqqlsh": "20260821120000001",
  "ywlx": "FPKJ",
  "Response": {
    "RequestId": "a1b2c3d4e5f6g7h8",
    "Error": {
      "Code": "01",
      "Message": "请求体中缺少 sqnsrsbh（发起请求的纳税人识别号）"
    }
  }
}
```

> **与开放平台分册对照**：分册返回示例中的 `response.data.data` 路径，在本通道中对应 **`Response.Data` 解析后的对象**（无外层 `success` / `code` 包装）。

---

## 5. `ywlx` 路由

解析顺序：

1. **销项旧别名**（`OldBizAliasTable`）
2. **进项旧别名**（`OldInputBizAliasTable`，`JX*` 前缀）
3. **乐企官方码**（与 `DispatcherEnum` 一致，如 `QDFPSC`）
4. 均未命中 → 失败，`Message` 提示「没有对应的服务接口」

### 5.1 开票常用别名

| 旧 `ywlx` | 乐企官方码 | 说明 |
| --- | --- | --- |
| `FPKJ` | `QDFPSC` | 数电发票开具 |
| `FPKJJGCX` | `CXQDFPSCJG` | 查询数电发票上传结果 |
| `FMDXZ` | `QDFPPLFM` | 数电发票批量赋码 |
| `SXEDCX` | `CXSXED` | 查询授信额度 |
| `SXEDXZTH` | `XZTHSXED` | 下载/退回授信额度 |
| `SXEDYXQTZ` | `TZSXEDYXQ` | 调整授信额度有效期 |
| `HZQRDSQ` | `QDHZQRDSQ` | 红字确认单申请 |
| `HZQRDQR` | `QDHZQRDQR` | 红字确认单确认 |
| `HZQRDLISTCX` | `CXQDHZQRDLB` | 红字确认单列表 |
| `HZQRDMXCX` | `CXQDHZQRDMX` | 红字确认单详情 |
| `SCFPHZQRXX` | `SCFPHZQRXX` | 上传发票汇总确认信息 |
| `CXFPHZQRXX` | `CXFPHZQRXX` | 查询发票汇总确认结果 |

完整开票接口目录及字段见 [issue.md](issue.md)；上表仅列出旧别名与官方码映射，**字段表以分册为准**。

### 5.2 联用实人认证

| 旧 `ywlx` | 乐企服务码 | 说明 |
| --- | --- | --- |
| `GETQRCODE` | `getQRCode` | 获取扫码二维码 |
| `GETAUTHCODE` | `getAuthCode` | 查询扫码状态 / 取授权码 |
| `GETTOKEN` | `getToken` | 授权码换用户令牌 |

时序、请求/返回字段见 [swgx.md](swgx.md)。联用场景 `sqnsrsbh` 填**使用单位**税号；出站请求头 `ptlx=2`。对接方出示二维码即可，授权码与令牌由本平台轮询落库。

### 5.3 本地扩展（不经乐企 fwbm 转发）

| `ywlx` | 说明 |
| --- | --- |
| `DQYGL` | 登记纳税人（可不传 `sqnsrsbh`） |
| `QYJBXX` | 查询纳税人基本信息 |
| `FPCX` | 发票查询 |
| `LQFPBSWJJF` | 按发票号码查版式文件 |
| `KHKESCXSTYFPPLCX` | 客户库二手车统一发票批量查询 |
| `ESCXSTYFPHXXXDBCX` | 二手车统一发票单条回写查询 |
| `JDCZYFPDC` | 机动车专用发票导出 |

### 5.4 已下线旧 `ywlx`

以下别名仍可能被客户端发送，平台会返回 `Error.Code=01` 及迁移提示（示例）：

| 旧 `ywlx` | 说明 |
| --- | --- |
| `HZQRDZTCX` | 请改用 `HZQRDMXCX` / `CXQDHZQRDMX` |
| `FMDLIST` / `FMDCX` | 请改用 `FMDXZ` / `QDFPPLFM` |
| `SXEDLIST` | 请改用 `SXEDCX` / `CXSXED` |
| `JXFPTB` / `JXHGJKSTB` | 旧版轮询推送未接入，请改用增量下载类接口 |

---

## 6. 分册索引

| 分册 | 文件 | 内容 |
| --- | --- | --- |
| **总册（本文）** | [本文](channel.md) | `/QDSKD.do` 入口、扁平信封、加解密、响应、`ywlx` 路由 |
| **开票** | [issue.md](issue.md) | 各票种请求/返回字段（须按 §2 上提为扁平 JSON） |
| **用票** | [usage.md](usage.md) | 下载、抵扣、统计等（进项 `ywlx` 多为 `JX*` 前缀别名） |
| **联用认证** | [swgx.md](swgx.md) | `GETQRCODE` / `GETAUTHCODE` / `GETTOKEN` |
| **申报** | 尚未纳入 | 按税种分册；`ywlx` 传乐企官方申报码 |

---

## 7. 对接检查清单

- [ ] 平台已配置 `solid.leqi.open-channel=old`
- [ ] 双方 `solid.aes.status` 与密钥一致
- [ ] 请求 URL 为 `POST …/QDSKD.do`（或进项 `POST …/digital/jxgl/…`）
- [ ] 请求 JSON 为扁平结构，含 `ywlx`，且除 `DQYGL` 外含 `sqnsrsbh`
- [ ] 响应先解密，再解析 `Response.Data` 字符串
- [ ] 业务字段对照分册时，从分册 `body` 示例**上提**到顶层
