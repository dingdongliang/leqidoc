# 用票接口

调用方式见 [总册](overview.md)。

## 接口目录

### 203067 归集

- [`PLFPXZSQ`] — 批量发票下载申请
- [`PLFPXZSQFK`] — 批量发票下载申请反馈
- [`CXZLXZFPXX`] — 查询增量下载发票信息
- [`PLHGJKSXZSQ`] — 批量海关缴款书下载申请
- [`PLHGJKSXZSQFK`] — 批量海关缴款书下载申请反馈
- [`CXZLXZHGJKSXX`] — 查询增量下载海关缴款书信息
- [`PLZZSDKDJWSPZXZSQ`] — 批量增值税代扣代缴完税凭证下载申请
- [`PLZZSDKDJWSPZXZSQFK`] — 批量增值税代扣代缴完税凭证下载申请反馈
- [`CXZLXZZZSDKDJWSPZXX`] — 查询增量下载增值税代扣代缴完税凭证信息
- [`PLXFSDKDJWSPZXZSQ`] — 批量消费税代扣代缴完税凭证下载申请
- [`PLXFSDKDJWSPZXZSQFK`] — 批量消费税代扣代缴完税凭证下载申请反馈
- [`CXZLXZXFSDKDJWSPZXX`] — 查询增量下载消费税代扣代缴完税凭证信息
- [`FPTSTXXXCX`] — 发票风险信息查询
- [`FPZTXXCX`] — 发票用途状态信息查询
- [`PLCKZNXFPXXCX`] — 批量出口转内销发票信息查询
- [`PLCKZNXHGJKSXXCX`] — 批量出口转内销海关缴款书信息查询

### 203065 抵扣勾选

- [`CXFPDKGXCLJG`] — 查询发票抵扣勾选处理结果
- [`CXFPNCPSPBMLB`] — 查询发票农产品商品编码列表
- [`CXHGJKSDKGXCLJG`] — 查询海关缴款书抵扣勾选处理结果
- [`CXPLSCDCLNCPFPQRQDCLJG`] — 查询批量上传待处理农产品发票确认清单处理结果
- [`CXPLSCSWJGDKNCPFPBLXXCLJG`] — 查询批量上传税务机关代开农产品发票补录信息处理结果
- [`CXQRTJCLJG`] — 查询确认统计处理结果
- [`CXTJCLJG`] — 查询申请统计处理结果
- [`CXZZSDKDJWSPZDKGXCLJG`] — 查询增值税代扣代缴完税凭证抵扣勾选处理结果
- [`HQDQSKSSQDKDJWSPZDKGXCLJG`] — 获取当前税款所属期代扣代缴完税凭证抵扣勾选处理结果
- [`HQDQSKSSQFPDKGXCLJG`] — 获取当前税款所属期发票抵扣勾选处理结果
- [`HQDQSKSSQHGJKSDKGXCLJG`] — 获取当前税款所属期海关缴款书抵扣勾选处理结果
- [`HQDQSKSSQYDQSKSSQTJZT`] — 获取当前税款所属期与当期税款所属期统计状态
- [`HQZSSKSSQYZSSKSSQTJZT`] — 获取追溯期税款所属期与追溯期税款所属期统计状态
- [`HZNSRJGLBCX`] — 汇总纳税人机构列表查询
- [`PLFPDKGX`] — 批量上传抵扣发票
- [`PLHGJKSDKGX`] — 批量上传海关缴款书抵扣勾选
- [`PLSCDCLNCPFPQRQD`] — 批量上传待处理农产品发票确认清单
- [`PLSCSWJGDKNCPFPBLXX`] — 批量上传税务机关代开农产品发票补录信息
- [`PLSCZZSDKDJWSPZDKGX`] — 批量上传增值税代扣代缴完税凭证抵扣勾选
- [`SQCXDKTJ`] — 申请抵扣统计
- [`SQQRDKTJ`] — 申请确认抵扣统计
- [`SQSKSSQBG`] — 申请税款所属期变更
- [`SQZXGX`] — 申请注销勾选
- [`SXSKSSQ`] — 刷新税款所属期
- [`WGXSJCSHQDXZSQDKGX`] — 未勾选数据初始化清单下载申请
- [`WGXSJCSHQDXZSQFKDKGX`] — 未勾选数据初始化清单下载申请反馈
- [`ZFJGHZGXQR`] — 总分机构汇总勾选确认

### 203066 代办退税

- [`CXDBTSGX`] — 查询发票代办退税勾选处理结果
- [`PLFPDBGX`] — 批量上传代办退税发票
- [`WGXSJCSHQDXZSQDBTSGX`] — 未勾选数据初始化清单下载申请
- [`WGXSJCSHQDXZSQFKDBTSGX`] — 未勾选数据初始化清单下载申请反馈

### 203064 退税勾选

- [`CXFPTSGXQRCLJG`] — 查询发票退税勾选处理结果
- [`CXHGJKSTSGXQRCLJG`] — 查询海关缴款书退税勾选处理结果
- [`PLFPTSGXQR`] — 批量上传退税发票
- [`PLHGJKSTSGXQR`] — 批量上传退税海关缴款书
- [`WGXSJCSHQDXZSQFKTSGX`] — 未勾选数据初始化清单下载申请反馈
- [`WGXSJCSHQDXZSQTSGX`] — 未勾选数据初始化清单下载申请

### 203057 发票入账

- [`CXDKDJWSPZRZCLJG`] — 查询增值税代扣代缴完税凭证入账处理结果
- [`CXFPRZCLJG`] — 查询发票入账处理结果
- [`CXHGJKSRZCLJG`] — 查询海关缴款书入账处理结果
- [`PLSCRZDKDJWSPZ`] — 批量上传增值税入账代扣代缴完税凭证
- [`PLSCRZFP`] — 批量上传入账发票
- [`PLSCRZHGJKS`] — 批量上传入账海关缴款书

### 203059 发票查验

- [`FPCY_NEW`] — 发票查验（单张发票实时查询下载接口）

### 203999 航运运费归集

- [`CXZLGJHYMYYFFPSJ`] — 查询增量归集航运贸易运费发票数据
- [`HYMYFPCY`] — 发票查验（单张发票实时查询下载接口）
- [`SCHYQYBMD`] — 上传航运企业白名单

### 203108 农产品加计扣除

- [`CXHGJKSNCPHGSHLB`] — 查询海关缴款书农产品海关税号列表
- [`CXNCPFPJJKCGXCLJG`] — 查询农产品发票加计扣除勾选处理结果
- [`CXNCPHGJKSJJKCGXCLJG`] — 查询农产品海关缴款书加计扣除勾选处理结果
- [`CXPLSCNCPHGJKSJJKCBLXXCLJG`] — 查询批量上传农产品海关缴款书加计扣除补录信息处理结果
- [`HQDQSKSSQNCPFPJJKCGXCLJG`] — 获取当前税款所属期农产品发票加计扣除勾选处理结果
- [`HQDQSKSSQNCPHGJKSJJKCGXCLJG`] — 获取当前税款所属期农产品海关缴款书加计扣除勾选处理结果
- [`PLSCNCPFPJJKCGXQD`] — 批量上传农产品发票加计扣除勾选清单
- [`PLSCNCPHGJKSJJKCBLXX`] — 批量上传农产品海关缴款书加计扣除补录信息
- [`PLSCNCPHGJKSJJKCGXQD`] — 批量上传农产品海关缴款书加计扣除勾选清单
- [`WGXSJCSHQDXZSQFKNCP`] — 未勾选数据初始化清单下载申请反馈
- [`WGXSJCSHQDXZSQNCP`] — 未勾选数据初始化清单下载申请

### 203105 成品油消费税勾选

- [`CXDKDJWSPZGXCLJG`] — 查询代扣代缴完税凭证勾选处理结果
- [`CXFPGXCLJGXJX`] — 查询发票勾选上传处理结果（经销）
- [`CXFPGXCLJGXX`] — 查询发票勾选处理结果信息
- [`CXHGJKSGXCLJG`] — 查询海关缴款书勾选处理结果
- [`CXHGJKSGXCLJGJX`] — 查询海关缴款书勾选处理结果（经销）
- [`HQDQSKSSQDKDJWSPZGXCLJG`] — 获取当前税款所属期代扣代缴完税凭证勾选处理结果
- [`HQDQSKSSQFPGXCLJG`] — 获取当前税款所属期发票勾选处理结果
- [`HQDQSKSSQHGJKSGXCLJG`] — 获取当前税款所属期海关缴款书勾选处理结果
- [`HQDQSKSSQYDQSKSSQTJZTCPY`] — 获取当前税款所属期与当期税款所属期统计状态（成品油）
- [`PLSCDKDJWSPZGXQD`] — 批量上传代扣代缴完税凭证勾选清单（勾选、撤销）
- [`PLSCFPGXQDGXCX`] — 批量上传发票勾选清单（勾选、撤销）
- [`PLSCFPGXQDJX`] — 批量上传发票勾选清单（经销）
- [`PLSCHGJKSGXQD`] — 批量上传海关缴款书勾选清单（勾选、撤销）
- [`PLSCHGJKSGXQDJX`] — 批量上传海关缴款书勾选清单（经销）
- [`SCTJQQCPY`] — 上传统计请求（成品油）
- [`SQQRTJCPY`] — 申请确认统计（成品油）
- [`SQSKSSQHT`] — 申请税款所属期回退
- [`WGXSJCSHQDXZSQCPY`] — 未勾选数据初始化清单下载申请
- [`WGXSJCSHQDXZSQFKCPY`] — 未勾选数据初始化清单下载申请反馈

## 接口明细

各接口统一：`POST /v6/leqi/interface`，信封字段见 [总册 §2](overview.md#2-请求信封及发送邮件说明)。

各接口按 **请求参数 → 请求示例 → 返回参数 → 返回示例** 组织；嵌套对象字段写在对应接口区域内。

**请求示例**为信封 `body` 明文（AES 加密前）；**返回示例**为对外完整 JSON，业务数据在 `response.data.data`。

### 203067 归集

#### 批量发票下载申请

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | String | 否 | 纳税人识别号；缺省时由应用层取接入配置默认企业 |
| `kpyf` | String | 是 | 开票月份 kpyf，CHAR 6，格式 yyyyMM；服务端展开为该自然月首日与末日的 kprqq、kprqz（YYYYMMDD） |
| `fplx` | String | 是 | 发票类型，CHAR 2，01/02/03/04/08/10/11/14/15/51/61/81/82/85/86/83/84/87/88；sjlx=3 时暂支持 82/51/61 |
| `sjlx` | String | 否 | 数据类型，CHAR 1，1 进项票，2 销项票（已无效），3 自然人推送 |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号",
  "kpyf": "开票月份 kpyf",
  "fplx": "发票类型",
  "sjlx": "数据类型"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `lsh` | String | 否 | 受理流水号，VARCHAR 32 |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLFPXZSQ",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "lsh": "受理流水号"
      }
    }
  }
}
```

#### 批量发票下载申请反馈

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | String | 否 | 纳税人识别号；开放平台统一入口可用信封 sqnsrsbh 覆盖 |
| `lsh` | String | 是 | 受理流水号 lsh，VARCHAR 32，由 PLFPXZSQ 成功时返回 |
| `packageno` | String | 是 | 包号，CHAR 5，数据量过大时分包；新流水号首次为 1，后续顺序递增至 packagecount |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号",
  "lsh": "受理流水号",
  "packageno": "包号"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `packagecount` | String | 否 | 总包数，CHAR 5，数据量过大时分包时返回 |
| `nsrsbh` | String | 否 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `gjrq` | String | 否 | 归集日期，CHAR 8，格式 YYYYMMDD，当天或当前日期前 7 日内；加工前一日写入数据，当天建议 8 点后请求 |
| `fplx` | String | 否 | 发票类型，CHAR 2，01/02/03/04/08/10/11/14/15/51/61/81/82/85/86/83/84/87/88；sjlx=3 时暂支持 82/51/61 |
| `sjlx` | String | 否 | 数据类型，CHAR 1，1 进项票，2 销项票（已无效），3 自然人推送 |
| `cljg` | String | 否 | 处理结果，CHAR 2 |
| `sjl` | String | 否 | 数据流，VARCHAR，压缩包文件流（zip+base64），解压后 JSON 数组，结构见归集文档附件一 |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLFPXZSQFK",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "packagecount": "总包数",
        "nsrsbh": "纳税人识别号",
        "gjrq": "归集日期",
        "fplx": "发票类型",
        "sjlx": "数据类型",
        "cljg": "处理结果",
        "sjl": "数据流"
      }
    }
  }
}
```

#### 查询增量下载发票信息

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `gjrq` | String | 是 | 归集日期，CHAR 8，格式 YYYYMMDD，当天或当前日期前 7 日内；加工前一日写入数据，当天建议 8 点后请求 |
| `nsrsbh` | String | 是 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `sjlx` | String | 是 | 数据类型，CHAR 1，1 进项票，2 销项票（已无效），3 自然人推送 |
| `fplx` | String | 是 | 发票类型，CHAR 2，01/02/03/04/08/10/11/14/15/51/61/81/82/85/86/83/84/87/88；sjlx=3 时暂支持 82/51/61 |
| `packageno` | Integer | 否 | 包号，CHAR 5，数据量过大时分包；新流水号首次为 1，后续顺序递增至 packagecount；内部编排从 1 起循环时请求体 packageno 不参与分包 |

##### 请求示例

```json
{
  "gjrq": "归集日期",
  "nsrsbh": "纳税人识别号",
  "sjlx": "数据类型",
  "fplx": "发票类型",
  "packageno": 0
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `packagecount` | String | 否 | 总包数，CHAR 5，数据量过大时分包时返回 |
| `nsrsbh` | String | 否 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `gjrq` | String | 否 | 归集日期，CHAR 8，格式 YYYYMMDD，当天或当前日期前 7 日内；加工前一日写入数据，当天建议 8 点后请求 |
| `fplx` | String | 否 | 发票类型，CHAR 2，01/02/03/04/08/10/11/14/15/51/61/81/82/85/86/83/84/87/88；sjlx=3 时暂支持 82/51/61 |
| `sjlx` | String | 否 | 数据类型，CHAR 1，1 进项票，2 销项票（已无效），3 自然人推送 |
| `cljg` | String | 否 | 处理结果，CHAR 2 |
| `sjl` | String | 否 | 数据流，VARCHAR，压缩包文件流（zip+base64），解压后 JSON 数组，结构见归集文档附件一 |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXZLXZFPXX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "packagecount": "总包数",
        "nsrsbh": "纳税人识别号",
        "gjrq": "归集日期",
        "fplx": "发票类型",
        "sjlx": "数据类型",
        "cljg": "处理结果",
        "sjl": "数据流"
      }
    }
  }
}
```

#### 批量海关缴款书下载申请

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | String | 是 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `hgjkslx` | String | 是 | 海关缴款书类型，CHAR 1，1 增值税海关缴款书，2 消费税海关缴款书 |
| `tfrqq` | String | 是 | 填发日期起，CHAR 8，格式 YYYYMMDD |
| `tfrqz` | String | 是 | 填发日期止，CHAR 8，格式 YYYYMMDD |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号",
  "hgjkslx": "海关缴款书类型",
  "tfrqq": "填发日期起",
  "tfrqz": "填发日期止"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `pclsh` | String | 否 | 批次流水号，VARCHAR 32 |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLHGJKSXZSQ",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "pclsh": "批次流水号"
      }
    }
  }
}
```

#### 批量海关缴款书下载申请反馈

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | String | 否 | 纳税人识别号；开放平台统一入口可用信封 sqnsrsbh 覆盖 |
| `pclsh` | String | 是 | 批次流水号 pclsh，VARCHAR 32，由对应批量申请成功时返回 |
| `packageno` | String | 是 | 包号，CHAR 5，数据量过大时分包；新流水号首次为 1，后续顺序递增至 packagecount |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号",
  "pclsh": "批次流水号",
  "packageno": "包号"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `packagecount` | String | 否 | 总包数，CHAR 5，数据量过大时分包时返回 |
| `nsrsbh` | String | 否 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `gjrq` | String | 否 | 归集日期，CHAR 8，格式 YYYYMMDD，当天或当前日期前 7 日内；加工前一日写入数据，当天建议 8 点后请求 |
| `fplx` | String | 否 | 发票类型，CHAR 2，01/02/03/04/08/10/11/14/15/51/61/81/82/85/86/83/84/87/88；sjlx=3 时暂支持 82/51/61 |
| `sjlx` | String | 否 | 数据类型，CHAR 1，1 进项票，2 销项票（已无效），3 自然人推送 |
| `cljg` | String | 否 | 处理结果，CHAR 2 |
| `sjl` | String | 否 | 数据流，VARCHAR，压缩包文件流（zip+base64），解压后 JSON 数组，结构见归集文档附件一 |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLHGJKSXZSQFK",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "packagecount": "总包数",
        "nsrsbh": "纳税人识别号",
        "gjrq": "归集日期",
        "fplx": "发票类型",
        "sjlx": "数据类型",
        "cljg": "处理结果",
        "sjl": "数据流"
      }
    }
  }
}
```

#### 查询增量下载海关缴款书信息

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `gjrq` | String | 是 | 归集日期，CHAR 8，格式 YYYYMMDD，当天或当前日期前 7 日内；加工前一日写入数据，当天建议 8 点后请求 |
| `nsrsbh` | String | 是 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `hgjkslx` | String | 否 | 海关缴款书类型，CHAR 1，1 增值税海关缴款书，2 消费税海关缴款书；仅 CXZLXZHGJKSXX 必填 |
| `packageno` | Integer | 否 | 包号，CHAR 5，数据量过大时分包；新流水号首次为 1，后续顺序递增至 packagecount；内部编排从 1 起循环时请求体 packageno 不参与分包 |

##### 请求示例

```json
{
  "gjrq": "归集日期",
  "nsrsbh": "纳税人识别号",
  "hgjkslx": "海关缴款书类型",
  "packageno": 0
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `packagecount` | String | 否 | 总包数，CHAR 5，数据量过大时分包时返回 |
| `nsrsbh` | String | 否 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `gjrq` | String | 否 | 归集日期，CHAR 8，格式 YYYYMMDD，当天或当前日期前 7 日内；加工前一日写入数据，当天建议 8 点后请求 |
| `fplx` | String | 否 | 发票类型，CHAR 2，01/02/03/04/08/10/11/14/15/51/61/81/82/85/86/83/84/87/88；sjlx=3 时暂支持 82/51/61 |
| `sjlx` | String | 否 | 数据类型，CHAR 1，1 进项票，2 销项票（已无效），3 自然人推送 |
| `cljg` | String | 否 | 处理结果，CHAR 2 |
| `sjl` | String | 否 | 数据流，VARCHAR，压缩包文件流（zip+base64），解压后 JSON 数组，结构见归集文档附件一 |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXZLXZHGJKSXX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "packagecount": "总包数",
        "nsrsbh": "纳税人识别号",
        "gjrq": "归集日期",
        "fplx": "发票类型",
        "sjlx": "数据类型",
        "cljg": "处理结果",
        "sjl": "数据流"
      }
    }
  }
}
```

#### 批量增值税代扣代缴完税凭证下载申请

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `kjywrsbh` | String | 是 | 扣缴义务人识别号，VARCHAR 30 |
| `tfrqq` | String | 是 | 填发日期起，CHAR 8，格式 YYYYMMDD |
| `tfrqz` | String | 是 | 填发日期止，CHAR 8，格式 YYYYMMDD |

##### 请求示例

```json
{
  "kjywrsbh": "扣缴义务人识别号",
  "tfrqq": "填发日期起",
  "tfrqz": "填发日期止"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `pclsh` | String | 否 | 批次流水号，VARCHAR 32 |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLZZSDKDJWSPZXZSQ",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "pclsh": "批次流水号"
      }
    }
  }
}
```

#### 批量增值税代扣代缴完税凭证下载申请反馈

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | String | 否 | 纳税人识别号；开放平台统一入口可用信封 sqnsrsbh 覆盖 |
| `pclsh` | String | 是 | 批次流水号 pclsh，VARCHAR 32，由对应批量申请成功时返回 |
| `packageno` | String | 是 | 包号，CHAR 5，数据量过大时分包；新流水号首次为 1，后续顺序递增至 packagecount |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号",
  "pclsh": "批次流水号",
  "packageno": "包号"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `packagecount` | String | 否 | 总包数，CHAR 5，数据量过大时分包时返回 |
| `nsrsbh` | String | 否 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `gjrq` | String | 否 | 归集日期，CHAR 8，格式 YYYYMMDD，当天或当前日期前 7 日内；加工前一日写入数据，当天建议 8 点后请求 |
| `fplx` | String | 否 | 发票类型，CHAR 2，01/02/03/04/08/10/11/14/15/51/61/81/82/85/86/83/84/87/88；sjlx=3 时暂支持 82/51/61 |
| `sjlx` | String | 否 | 数据类型，CHAR 1，1 进项票，2 销项票（已无效），3 自然人推送 |
| `cljg` | String | 否 | 处理结果，CHAR 2 |
| `sjl` | String | 否 | 数据流，VARCHAR，压缩包文件流（zip+base64），解压后 JSON 数组，结构见归集文档附件一 |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLZZSDKDJWSPZXZSQFK",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "packagecount": "总包数",
        "nsrsbh": "纳税人识别号",
        "gjrq": "归集日期",
        "fplx": "发票类型",
        "sjlx": "数据类型",
        "cljg": "处理结果",
        "sjl": "数据流"
      }
    }
  }
}
```

#### 查询增量下载增值税代扣代缴完税凭证信息

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `gjrq` | String | 是 | 归集日期，CHAR 8，格式 YYYYMMDD，当天或当前日期前 7 日内；加工前一日写入数据，当天建议 8 点后请求 |
| `nsrsbh` | String | 是 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `hgjkslx` | String | 否 | 海关缴款书类型，CHAR 1，1 增值税海关缴款书，2 消费税海关缴款书；仅 CXZLXZHGJKSXX 必填 |
| `packageno` | Integer | 否 | 包号，CHAR 5，数据量过大时分包；新流水号首次为 1，后续顺序递增至 packagecount；内部编排从 1 起循环时请求体 packageno 不参与分包 |

##### 请求示例

```json
{
  "gjrq": "归集日期",
  "nsrsbh": "纳税人识别号",
  "hgjkslx": "海关缴款书类型",
  "packageno": 0
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `packagecount` | String | 否 | 总包数，CHAR 5，数据量过大时分包时返回 |
| `nsrsbh` | String | 否 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `gjrq` | String | 否 | 归集日期，CHAR 8，格式 YYYYMMDD，当天或当前日期前 7 日内；加工前一日写入数据，当天建议 8 点后请求 |
| `fplx` | String | 否 | 发票类型，CHAR 2，01/02/03/04/08/10/11/14/15/51/61/81/82/85/86/83/84/87/88；sjlx=3 时暂支持 82/51/61 |
| `sjlx` | String | 否 | 数据类型，CHAR 1，1 进项票，2 销项票（已无效），3 自然人推送 |
| `cljg` | String | 否 | 处理结果，CHAR 2 |
| `sjl` | String | 否 | 数据流，VARCHAR，压缩包文件流（zip+base64），解压后 JSON 数组，结构见归集文档附件一 |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXZLXZZZSDKDJWSPZXX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "packagecount": "总包数",
        "nsrsbh": "纳税人识别号",
        "gjrq": "归集日期",
        "fplx": "发票类型",
        "sjlx": "数据类型",
        "cljg": "处理结果",
        "sjl": "数据流"
      }
    }
  }
}
```

#### 批量消费税代扣代缴完税凭证下载申请

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `bkjnsrsbh` | String | 是 | 被扣缴纳税人识别号，VARCHAR 30 |
| `tfrqq` | String | 是 | 填发日期起，CHAR 8，格式 YYYYMMDD |
| `tfrqz` | String | 是 | 填发日期止，CHAR 8，格式 YYYYMMDD |

##### 请求示例

```json
{
  "bkjnsrsbh": "被扣缴纳税人识别号",
  "tfrqq": "填发日期起",
  "tfrqz": "填发日期止"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `pclsh` | String | 否 | 批次流水号，VARCHAR 32 |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLXFSDKDJWSPZXZSQ",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "pclsh": "批次流水号"
      }
    }
  }
}
```

#### 批量消费税代扣代缴完税凭证下载申请反馈

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | String | 否 | 纳税人识别号；开放平台统一入口可用信封 sqnsrsbh 覆盖 |
| `pclsh` | String | 是 | 批次流水号 pclsh，VARCHAR 32，由对应批量申请成功时返回 |
| `packageno` | String | 是 | 包号，CHAR 5，数据量过大时分包；新流水号首次为 1，后续顺序递增至 packagecount |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号",
  "pclsh": "批次流水号",
  "packageno": "包号"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `packagecount` | String | 否 | 总包数，CHAR 5，数据量过大时分包时返回 |
| `nsrsbh` | String | 否 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `gjrq` | String | 否 | 归集日期，CHAR 8，格式 YYYYMMDD，当天或当前日期前 7 日内；加工前一日写入数据，当天建议 8 点后请求 |
| `fplx` | String | 否 | 发票类型，CHAR 2，01/02/03/04/08/10/11/14/15/51/61/81/82/85/86/83/84/87/88；sjlx=3 时暂支持 82/51/61 |
| `sjlx` | String | 否 | 数据类型，CHAR 1，1 进项票，2 销项票（已无效），3 自然人推送 |
| `cljg` | String | 否 | 处理结果，CHAR 2 |
| `sjl` | String | 否 | 数据流，VARCHAR，压缩包文件流（zip+base64），解压后 JSON 数组，结构见归集文档附件一 |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLXFSDKDJWSPZXZSQFK",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "packagecount": "总包数",
        "nsrsbh": "纳税人识别号",
        "gjrq": "归集日期",
        "fplx": "发票类型",
        "sjlx": "数据类型",
        "cljg": "处理结果",
        "sjl": "数据流"
      }
    }
  }
}
```

#### 查询增量下载消费税代扣代缴完税凭证信息

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `gjrq` | String | 是 | 归集日期，CHAR 8，格式 YYYYMMDD，当天或当前日期前 7 日内；加工前一日写入数据，当天建议 8 点后请求 |
| `nsrsbh` | String | 是 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `hgjkslx` | String | 否 | 海关缴款书类型，CHAR 1，1 增值税海关缴款书，2 消费税海关缴款书；仅 CXZLXZHGJKSXX 必填 |
| `packageno` | Integer | 否 | 包号，CHAR 5，数据量过大时分包；新流水号首次为 1，后续顺序递增至 packagecount；内部编排从 1 起循环时请求体 packageno 不参与分包 |

##### 请求示例

```json
{
  "gjrq": "归集日期",
  "nsrsbh": "纳税人识别号",
  "hgjkslx": "海关缴款书类型",
  "packageno": 0
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `packagecount` | String | 否 | 总包数，CHAR 5，数据量过大时分包时返回 |
| `nsrsbh` | String | 否 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `gjrq` | String | 否 | 归集日期，CHAR 8，格式 YYYYMMDD，当天或当前日期前 7 日内；加工前一日写入数据，当天建议 8 点后请求 |
| `fplx` | String | 否 | 发票类型，CHAR 2，01/02/03/04/08/10/11/14/15/51/61/81/82/85/86/83/84/87/88；sjlx=3 时暂支持 82/51/61 |
| `sjlx` | String | 否 | 数据类型，CHAR 1，1 进项票，2 销项票（已无效），3 自然人推送 |
| `cljg` | String | 否 | 处理结果，CHAR 2 |
| `sjl` | String | 否 | 数据流，VARCHAR，压缩包文件流（zip+base64），解压后 JSON 数组，结构见归集文档附件一 |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXZLXZXFSDKDJWSPZXX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "packagecount": "总包数",
        "nsrsbh": "纳税人识别号",
        "gjrq": "归集日期",
        "fplx": "发票类型",
        "sjlx": "数据类型",
        "cljg": "处理结果",
        "sjl": "数据流"
      }
    }
  }
}
```

#### 发票风险信息查询

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | String | 是 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `fplx` | String | 是 | 发票类型，CHAR 2，01/02/03/04/08/10/11/14/15/51/61/81/82/85/86/83/84/87/88；sjlx=3 时暂支持 82/51/61 |
| `kpyf` | String | 否 | 查询月份 kpyf，CHAR 6，格式 yyyyMM；优先于 qsrq/zzrq，服务端展开为该月首日与末日的 YYYYMMDD |
| `qsrq` | String | 否 | 查询日期起，CHAR 8，格式 YYYYMMDD；与 kpyf 二选一 |
| `zzrq` | String | 否 | 查询日期止，CHAR 8，格式 YYYYMMDD；与 kpyf 二选一 |
| `pagesize` | Integer | 是 | 每页数量，NUMBER，固定 2000 |
| `scrollId` | String | 否 | 游标，VARCHAR，首次请求可为空，续拉传上一轮返回的 scrollId |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号",
  "fplx": "发票类型",
  "kpyf": "查询月份 kpyf",
  "qsrq": "查询日期起",
  "zzrq": "查询日期止",
  "pagesize": 0,
  "scrollId": "游标"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `count` | String | 否 | 总数量，NUMBER，命中条数 |
| `scrollId` | String | 否 | 游标，VARCHAR，续拉时回传 |
| `fptxxxmx` | `List<FapiaoRiskInvoiceItem>` → [FapiaoRiskInvoiceItem](#fapiaoriskinvoiceitem) | 否 | 风险发票明细，LIST |

###### FapiaoRiskInvoiceItem — 风险发票明细 fptxxxmx

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `fpdm` | String | 否 | 发票代码，VARCHAR 12 |
| `fphm` | String | 否 | 发票号码，VARCHAR 20 |
| `kprq` | String | 否 | 开票日期，CHAR 8，格式 YYYYMMDD |
| `fpzt` | String | 否 | 发票状态，CHAR 1 |
| `ycpzzt` | String | 否 | 异常凭证状态，CHAR 1 |
| `hzsdbs` | String | 否 | 红字锁定标识，CHAR 1 |
| `bgrq` | String | 否 | 变更日期，CHAR 8，格式 YYYYMMDD |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "FPTSTXXXCX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "count": "总数量",
        "scrollId": "游标",
        "fptxxxmx": [
          {
            "fpdm": "发票代码",
            "fphm": "发票号码",
            "kprq": "开票日期",
            "fpzt": "发票状态",
            "ycpzzt": "异常凭证状态",
            "hzsdbs": "红字锁定标识",
            "bgrq": "变更日期"
          }
        ]
      }
    }
  }
}
```

#### 发票用途状态信息查询

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | String | 是 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `fplx` | String | 是 | 发票类型，CHAR 2，01/02/03/04/08/10/11/14/15/51/61/81/82/85/86/83/84/87/88；sjlx=3 时暂支持 82/51/61 |
| `fpdm` | String | 否 | 发票代码，VARCHAR 12，数电票可为空 |
| `fphm` | String | 是 | 发票号码，VARCHAR 20 |
| `kprq` | String | 是 | 开票日期，CHAR 8，格式 YYYYMMDD |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号",
  "fplx": "发票类型",
  "fpdm": "发票代码",
  "fphm": "发票号码",
  "kprq": "开票日期"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `fpdm` | String | 否 | 发票代码，VARCHAR 12 |
| `fphm` | String | 否 | 发票号码，VARCHAR 20 |
| `kprq` | String | 否 | 开票日期，CHAR 8，格式 YYYYMMDD |
| `fpzt` | String | 否 | 发票状态，CHAR 1 |
| `ycpzzt` | String | 否 | 异常凭证状态，CHAR 1 |
| `hzsdbs` | String | 否 | 红字锁定标识，CHAR 1 |
| `fpyt` | String | 否 | 发票用途，CHAR 2 |
| `skssq` | String | 否 | 税款所属期，CHAR 6，格式 YYYYMM |
| `rzzt` | String | 否 | 入账状态，CHAR 1 |
| `cpyycbs` | String | 否 | 成品油异常标识，CHAR 1 |
| `cktsldm` | String | 否 | 出口退税类代码，CHAR 1 |
| `zzsyhyt` | String | 否 | 增值税优惠用途（农产品加计扣除），CHAR 1 |
| `xfsyt` | String | 否 | 消费税用途，CHAR 1 |
| `jdcycbs` | String | 否 | 机动车异常标识，CHAR 1 |
| `xgmqjqdfpfhgxtjbs` | String | 否 | 小规模期间取得发票符合勾选条件标识，CHAR 1 |
| `cekcycbs` | String | 否 | 差额扣除异常标识，CHAR 1 |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "FPZTXXCX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "fpdm": "发票代码",
        "fphm": "发票号码",
        "kprq": "开票日期",
        "fpzt": "发票状态",
        "ycpzzt": "异常凭证状态",
        "hzsdbs": "红字锁定标识",
        "fpyt": "发票用途",
        "skssq": "税款所属期",
        "rzzt": "入账状态",
        "cpyycbs": "成品油异常标识",
        "cktsldm": "出口退税类代码",
        "zzsyhyt": "增值税优惠用途（农产品加计扣除）",
        "xfsyt": "消费税用途",
        "jdcycbs": "机动车异常标识",
        "xgmqjqdfpfhgxtjbs": "小规模期间取得发票符合勾选条件标识",
        "cekcycbs": "差额扣除异常标识"
      }
    }
  }
}
```

#### 批量出口转内销发票信息查询

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | String | 是 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `sjgjrq` | String | 是 | 数据归集日期起，CHAR 8，格式 YYYYMMDD |
| `sjgjrqz` | String | 是 | 数据归集日期止，CHAR 8，格式 YYYYMMDD |
| `fplx` | String | 是 | 发票类型，CHAR 2，01/02/03/04/08/10/11/14/15/51/61/81/82/85/86/83/84/87/88；sjlx=3 时暂支持 82/51/61 |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号",
  "sjgjrq": "数据归集日期起",
  "sjgjrqz": "数据归集日期止",
  "fplx": "发票类型"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `count` | String | 否 | 总数量，NUMBER |
| `fpmxxx` | `List<XtdFapiaoResultItem>` → [XtdFapiaoResultItem](#xtdfapiaoresultitem) | 否 | 发票明细，LIST |

###### XtdFapiaoResultItem — 出口转内销发票明细 fpmxxx

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `fpdm` | String | 否 | 发票代码，VARCHAR 12 |
| `fphm` | String | 否 | 发票号码，VARCHAR 20 |
| `kprq` | String | 否 | 开票日期，CHAR 8，格式 YYYYMMDD |
| `ckznxzmbh` | String | 否 | 出口转内销转出证明编号，VARCHAR 30 |
| `xfnsrsbh` | String | 否 | 销方纳税人识别号，VARCHAR 20 |
| `gfnsrsbh` | String | 否 | 购方纳税人识别号，VARCHAR 20 |
| `je` | String | 否 | 金额，NUMBER 18 |
| `se` | String | 否 | 税额，NUMBER 18 |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLCKZNXFPXXCX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "count": "总数量",
        "fpmxxx": [
          {
            "fpdm": "发票代码",
            "fphm": "发票号码",
            "kprq": "开票日期",
            "ckznxzmbh": "出口转内销转出证明编号",
            "xfnsrsbh": "销方纳税人识别号",
            "gfnsrsbh": "购方纳税人识别号",
            "je": "金额",
            "se": "税额"
          }
        ]
      }
    }
  }
}
```

#### 批量出口转内销海关缴款书信息查询

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | String | 是 | 统一社会信用代码/纳税人识别号，VARCHAR 30 |
| `sjgjrq` | String | 是 | 数据归集日期起，CHAR 8，格式 YYYYMMDD |
| `sjgjrqz` | String | 是 | 数据归集日期止，CHAR 8，格式 YYYYMMDD |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号",
  "sjgjrq": "数据归集日期起",
  "sjgjrqz": "数据归集日期止"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `count` | String | 否 | 总数量，NUMBER |
| `mxxx` | `List<XtdCustomsResultItem>` → [XtdCustomsResultItem](#xtdcustomsresultitem) | 否 | 海关缴款书明细，LIST |

###### XtdCustomsResultItem — 出口转内销海关缴款书明细 mxxx

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `hgjkshm` | String | 否 | 海关缴款书号码，VARCHAR 22 |
| `tfrq` | String | 否 | 填发日期，CHAR 8，格式 YYYYMMDD |
| `ckznxzmbh` | String | 否 | 出口转内销转出证明编号，VARCHAR 30 |
| `jkdwrnsrsbh` | String | 否 | 缴款书纳税人识别号，VARCHAR 20 |
| `skje` | String | 否 | 税款金额，NUMBER 18 |

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLCKZNXHGJKSXXCX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "count": "总数量",
        "mxxx": [
          {
            "hgjkshm": "海关缴款书号码",
            "tfrq": "填发日期",
            "ckznxzmbh": "出口转内销转出证明编号",
            "jkdwrnsrsbh": "缴款书纳税人识别号",
            "skje": "税款金额"
          }
        ]
      }
    }
  }
}
```

### 203065 抵扣勾选

#### 查询发票抵扣勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXFPDKGXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询发票农产品商品编码列表

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXFPNCPSPBMLB",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询海关缴款书抵扣勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXHGJKSDKGXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询批量上传待处理农产品发票确认清单处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXPLSCDCLNCPFPQRQDCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询批量上传税务机关代开农产品发票补录信息处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXPLSCSWJGDKNCPFPBLXXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询确认统计处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXQRTJCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询申请统计处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXTJCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询增值税代扣代缴完税凭证抵扣勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXZZSDKDJWSPZDKGXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 获取当前税款所属期代扣代缴完税凭证抵扣勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "HQDQSKSSQDKDJWSPZDKGXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 获取当前税款所属期发票抵扣勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "HQDQSKSSQFPDKGXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 获取当前税款所属期海关缴款书抵扣勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "HQDQSKSSQHGJKSDKGXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 获取当前税款所属期与当期税款所属期统计状态

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "HQDQSKSSQYDQSKSSQTJZT",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 获取追溯期税款所属期与追溯期税款所属期统计状态

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "HQZSSKSSQYZSSKSSQTJZT",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 汇总纳税人机构列表查询

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "HZNSRJGLBCX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传抵扣发票

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLFPDKGX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传海关缴款书抵扣勾选

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLHGJKSDKGX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传待处理农产品发票确认清单

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLSCDCLNCPFPQRQD",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传税务机关代开农产品发票补录信息

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLSCSWJGDKNCPFPBLXX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传增值税代扣代缴完税凭证抵扣勾选

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLSCZZSDKDJWSPZDKGX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 申请抵扣统计

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "SQCXDKTJ",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 申请确认抵扣统计

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "SQQRDKTJ",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 申请税款所属期变更

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "SQSKSSQBG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 申请注销勾选

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "SQZXGX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 刷新税款所属期

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "SXSKSSQ",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 未勾选数据初始化清单下载申请

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "WGXSJCSHQDXZSQDKGX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 未勾选数据初始化清单下载申请反馈

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "WGXSJCSHQDXZSQFKDKGX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 总分机构汇总勾选确认

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "ZFJGHZGXQR",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

### 203066 代办退税

#### 查询发票代办退税勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXDBTSGX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传代办退税发票

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLFPDBGX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 未勾选数据初始化清单下载申请

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "WGXSJCSHQDXZSQDBTSGX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 未勾选数据初始化清单下载申请反馈

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "WGXSJCSHQDXZSQFKDBTSGX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

### 203064 退税勾选

#### 查询发票退税勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXFPTSGXQRCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询海关缴款书退税勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXHGJKSTSGXQRCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传退税发票

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLFPTSGXQR",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传退税海关缴款书

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLHGJKSTSGXQR",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 未勾选数据初始化清单下载申请反馈

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "WGXSJCSHQDXZSQFKTSGX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 未勾选数据初始化清单下载申请

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "WGXSJCSHQDXZSQTSGX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

### 203057 发票入账

#### 查询增值税代扣代缴完税凭证入账处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXDKDJWSPZRZCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询发票入账处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXFPRZCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询海关缴款书入账处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXHGJKSRZCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传增值税入账代扣代缴完税凭证

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLSCRZDKDJWSPZ",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传入账发票

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLSCRZFP",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传入账海关缴款书

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLSCRZHGJKS",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

### 203059 发票查验

#### 发票查验（单张发票实时查询下载接口）

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "FPCY_NEW",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

### 203999 航运运费归集

#### 查询增量归集航运贸易运费发票数据

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXZLGJHYMYYFFPSJ",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 发票查验（单张发票实时查询下载接口）

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "HYMYFPCY",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 上传航运企业白名单

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "SCHYQYBMD",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

### 203108 农产品加计扣除

#### 查询海关缴款书农产品海关税号列表

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXHGJKSNCPHGSHLB",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询农产品发票加计扣除勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXNCPFPJJKCGXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询农产品海关缴款书加计扣除勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXNCPHGJKSJJKCGXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询批量上传农产品海关缴款书加计扣除补录信息处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXPLSCNCPHGJKSJJKCBLXXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 获取当前税款所属期农产品发票加计扣除勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "HQDQSKSSQNCPFPJJKCGXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 获取当前税款所属期农产品海关缴款书加计扣除勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "HQDQSKSSQNCPHGJKSJJKCGXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传农产品发票加计扣除勾选清单

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLSCNCPFPJJKCGXQD",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传农产品海关缴款书加计扣除补录信息

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLSCNCPHGJKSJJKCBLXX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传农产品海关缴款书加计扣除勾选清单

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLSCNCPHGJKSJJKCGXQD",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 未勾选数据初始化清单下载申请反馈

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "WGXSJCSHQDXZSQFKNCP",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 未勾选数据初始化清单下载申请

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "WGXSJCSHQDXZSQNCP",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

### 203105 成品油消费税勾选

#### 查询代扣代缴完税凭证勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXDKDJWSPZGXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询发票勾选上传处理结果（经销）

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXFPGXCLJGXJX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询发票勾选处理结果信息

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXFPGXCLJGXX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询海关缴款书勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXHGJKSGXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 查询海关缴款书勾选处理结果（经销）

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXHGJKSGXCLJGJX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 获取当前税款所属期代扣代缴完税凭证勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "HQDQSKSSQDKDJWSPZGXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 获取当前税款所属期发票勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "HQDQSKSSQFPGXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 获取当前税款所属期海关缴款书勾选处理结果

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "HQDQSKSSQHGJKSGXCLJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 获取当前税款所属期与当期税款所属期统计状态（成品油）

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "HQDQSKSSQYDQSKSSQTJZTCPY",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传代扣代缴完税凭证勾选清单（勾选、撤销）

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLSCDKDJWSPZGXQD",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传发票勾选清单（勾选、撤销）

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLSCFPGXQDGXCX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传发票勾选清单（经销）

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLSCFPGXQDJX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传海关缴款书勾选清单（勾选、撤销）

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLSCHGJKSGXQD",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 批量上传海关缴款书勾选清单（经销） 

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "PLSCHGJKSGXQDJX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 上传统计请求（成品油）

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "SCTJQQCPY",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 申请确认统计（成品油）

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "SQQRTJCPY",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 申请税款所属期回退 

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "SQSKSSQHT",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 未勾选数据初始化清单下载申请

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "WGXSJCSHQDXZSQCPY",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

#### 未勾选数据初始化清单下载申请反馈

##### 请求参数

无 body 或见总册说明。

##### 请求示例

```json
{}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例

对外完整响应 JSON（解密后）：

```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "WGXSJCSHQDXZSQFKCPY",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {}
    }
  }
}
```

