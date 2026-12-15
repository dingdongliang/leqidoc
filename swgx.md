# 税务共享 · 联用接入

> **读者**：税务共享（`POST /QDSKD.do`）联用实人认证对接人员。  
> **目标**：完成二维码 → 授权码 → 用户令牌。  
> **加解密**：与总册共用 `solid.aes`，见 [总册 §3](overview.md#3-加解密)。本文示例均为解密后的明文。

平台须开启旧通道：`solid.leqi.open-channel=old`。`sqnsrsbh`（亦接受 `nsrsbh`）填 **使用单位**税号。出站请求头：`jrdwptbh` = 直连单位乐企 ID，`sydwptbh` = 使用单位乐企 ID，`ptlx=2`。

`GETQRCODE` 成功后本平台会把二维码会话写入 `leqi_linked_auth_session`。对方扫码后**没有回调**，由本平台轮询 `getAuthCode` 并换取用户令牌。对接方只需调 `GETQRCODE` 并展示二维码；`GETAUTHCODE` / `GETTOKEN` 仍可调用，但不是必经步骤。

---

## 1. 信封

业务字段与信封 **同级扁平**（无 `body`）。

| 字段 | 必填 | 说明 |
| --- | --- | --- |
| `ywlx` | 是 | `GETQRCODE` / `GETAUTHCODE` / `GETTOKEN`；亦可直接传乐企服务码 `getQRCode` / `getAuthCode` / `getToken` |
| `sqnsrsbh` | 是 | 使用单位税号；亦接受 `nsrsbh` |
| `ywqqlsh` | 否 | 业务请求流水号，成功/失败均回显 |
| 其余字段 | 视 `ywlx` | 见各接口请求参数 |

### 1.1 成功响应

HTTP 始终 200。`Response.Data` 为 **JSON 字符串**，须再 `JSON.parse` 一次。下文返回参数表描述的是解析后的对象。

```json
{
  "ywqqlsh": "20260819120000001",
  "ywlx": "GETQRCODE",
  "Response": {
    "RequestId": "a1b2c3d4e5f6g7h8",
    "Data": "{\"qrcode_id\":\"QR20260819001\",\"qrcode\":\"https://…\"}"
  }
}
```

### 1.2 失败响应

`Response.Error.Code` 固定 `"01"`。

```json
{
  "ywqqlsh": "20260819120000001",
  "ywlx": "GETQRCODE",
  "Response": {
    "RequestId": "a1b2c3d4e5f6g7h8",
    "Error": {
      "Code": "01",
      "Message": "未找到纳税人乐企接入配置：91110000MA01234567"
    }
  }
}
```

---

## 2. 时序

联用关系（单位关系 `04`）正式环境代开前，须由使用单位 **法定代表人或财务负责人** 用税务 APP 扫码，换取用户令牌。

```
对接方 GETQRCODE → 展示 qrcode（税务 APP 扫码）
         │
         └─ 本平台落会话并轮询 getAuthCode
                ├─ qrcode_status=1  继续轮询
                ├─ qrcode_status=3  二维码失效，请对接方重新 GETQRCODE
                └─ qrcode_status=2 且返回 code
                        └─ 本平台 getToken，写入授权码 / 用户令牌 / 过期时间
```

| ywlx | 乐企服务码 | 说明 |
| --- | --- | --- |
| `GETQRCODE` | `getQRCode` | 获取扫码二维码；本平台落会话 |
| `GETAUTHCODE` | `getAuthCode` | 可选；本平台轮询已覆盖 |
| `GETTOKEN` | `getToken` | 可选；本平台在拿到授权码后自动换令牌 |

---

## 3. 获取二维码 `GETQRCODE`

授权人须与乐企备案一致；联用仅允许法定代表人、财务负责人。

#### 请求参数

| 数据项标识 | 数据项名称 | 类型 | 必须 | 说明 |
| --- | --- | --- | --- | --- |
| idCard | 授权人证件号码 | varchar | 是 | 亦接受 `id_card` |
| idCardType | 授权人证件类型 | varchar | 是 | 亦接受 `id_card_type`；常用 `201` 居民身份证，见 §6 |
| relatedType | 自然人类型 | varchar | 是 | 亦接受 `related_type`；`01` 法定代表人，`02` 财务负责人。联用不可用办税员/开票员 |

#### 请求示例

```json
{
  "ywlx": "GETQRCODE",
  "sqnsrsbh": "91110000MA01234567",
  "ywqqlsh": "20260819120000001",
  "idCard": "110101199001011234",
  "idCardType": "201",
  "relatedType": "01"
}
```

#### 返回参数（Data 解析后）

| 字段 | 类型 | 说明 |
| --- | --- | --- |
| `qrcode_id` | String | 二维码 ID，后续 `GETAUTHCODE` 必传 |
| `qrcode` | String | 二维码内容，供税务 APP 扫码 |

#### 返回示例（Data 解析后）

```json
{
  "qrcode_id": "QR20260819001",
  "qrcode": "https://…"
}
```

---

## 4. 获取授权码 `GETAUTHCODE`

对接方**不必**轮询本接口。`GETQRCODE` 落会话后，由本平台按间隔查询乐企。若对接方仍自行调用，本平台会把返回的授权码同步写入同一会话。

#### 请求参数

| 数据项标识 | 数据项名称 | 类型 | 必须 | 说明 |
| --- | --- | --- | --- | --- |
| qrcode_id | 二维码 ID | varchar | 是 | `GETQRCODE` 返回值；亦接受 `qrcodeId` |

#### 请求示例

```json
{
  "ywlx": "GETAUTHCODE",
  "sqnsrsbh": "91110000MA01234567",
  "ywqqlsh": "20260819120000002",
  "qrcode_id": "QR20260819001"
}
```

#### 返回参数（Data 解析后）

| 字段 | 类型 | 说明 |
| --- | --- | --- |
| `qrcode_status` | String | `1` 初始（未扫/未确认）· `2` 扫描成功 · `3` 已失效 |
| `code` | String | 授权码；通常仅 `qrcode_status=2` 时有值 |
| `endDate` | String | 授权码有效期止，`yyyy-MM-dd HH:mm:ss` |

#### 返回示例（Data 解析后）

未扫码：

```json
{
  "qrcode_status": "1"
}
```

扫码成功：

```json
{
  "qrcode_status": "2",
  "code": "AUTH20260819XXXX",
  "endDate": "2026-08-20 11:00:00"
}
```

已失效：

```json
{
  "qrcode_status": "3"
}
```

---

## 5. 获取用户令牌 `GETTOKEN`

对接方**不必**调用本接口。本平台在轮询到授权码后会自动换令牌并写入会话，正式开票出站时从会话读取。若对接方仍自行调用，本平台会把返回的令牌同步写回会话。

授权码在有效期内可换令牌；过期须重新走 `GETQRCODE`。

#### 请求参数

| 数据项标识 | 数据项名称 | 类型 | 必须 | 说明 |
| --- | --- | --- | --- | --- |
| code | 授权码 | varchar | 是 | `GETAUTHCODE` 返回的 `code` |

#### 请求示例

```json
{
  "ywlx": "GETTOKEN",
  "sqnsrsbh": "91110000MA01234567",
  "ywqqlsh": "20260819120000003",
  "code": "AUTH20260819XXXX"
}
```

#### 返回参数（Data 解析后）

| 字段 | 类型 | 说明 |
| --- | --- | --- |
| `access_token` | String | 用户令牌；正式环境联用代开请求头 `access_token` |
| `expires_in` | Integer | 有效期，单位 **秒** |

#### 返回示例（Data 解析后）

```json
{
  "access_token": "eyJ…",
  "expires_in": 3600
}
```

---

## 6. 代码表

### 自然人类型 `relatedType`

| code | 说明 | 联用 |
| --- | --- | --- |
| 01 | 法定代表人 | 可用 |
| 02 | 财务负责人 | 可用 |
| 03 | 办税员 | 不可用 |
| 09 | 开票员 | 不可用 |

### 证件类型 `idCardType`（常用）

| code | 说明 |
| --- | --- |
| 201 | 居民身份证 |
| 208 | 外国护照 |
| 210 | 港澳居民来往内地通行证 |
| 213 | 台湾居民来往大陆通行证 |
| 227 | 中国护照 |
| 299 | 其他个人证件 |

### 二维码状态 `qrcode_status`

| code | 说明 |
| --- | --- |
| 1 | 初始 |
| 2 | 扫描成功 |
| 3 | 已失效 |
