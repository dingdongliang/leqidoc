# 开票接口

调用方式见 [总册](overview.md)。

## 接口目录

- [`QDFPSC`] — 数电发票开具
- [`QDFPPLFM`] — 数电发票批量赋码
- [`CXSXED`] — 查询授信额度
- [`XZTHSXED`] — 下载/退回授信额度
- [`TZSXEDYXQ`] — 调整授信额度有效期
- [`CXQDFPSCJG`] — 查询数电发票上传结果
- [`QDHZQRDSQ`] — 红字确认单申请
- [`QDHZQRDQR`] — 红字确认单确认
- [`CXQDHZQRDLB`] — 红字确认单列表
- [`CXQDHZQRDMX`] — 红字确认单详情
- [`SCFPHZQRXX`] — 上传发票汇总确认信息
- [`CXFPHZQRXX`] — 查询发票汇总确认结果
- [`CXSSZYFWXGXX`] — 涉税专业服务相关信息查询
- [`KCPZQDXGFPSJXXCX`] — 扣除凭证清单发票数据查询
- [`YCEZSYWSQXXCX`] — 原差额征税业务授权信息查询
- [`CXZRRFXLX`] — 自然人风险类型查询
- [`CXNCPSGQYFXLX`] — 农产品收购企业风险类型查询
- [`CXFYXX`] — 查询房源信息
- [`CXJZFWXX`] — 查询建筑服务信息
- [`KQYSSSJDBCX`] — 跨区域涉税事项单条查询
- [`CXJYSSJYQYZG`] — 查询金银首饰经营企业资格
- [`CXGFSFWSDDQQY`] — 查询购方是否为试点地区企业
- [`CXJDCHGZXX`] — 查询机动车合格证信息
- [`JDCHGZSDJS`] — 机动车合格证锁定解锁
- [`KQYSSSJPLCX`] — 跨区域涉税事项批量查询
- [`CXFPGYXX`] — 铁路电子客票发票概要信息查询
- [`CXCPYKC`] — 查询成品油可用税收分类编码
- [`CXCPYKYSSFLBM`] — 查询成品油库存
- [`XZHTHCPYKC`] — 下载/退回成品油库存
- [`PLBJSPXXXZSQ`] — 批量白酒商品信息下载申请
- [`PLBJSPXXXZSQFK`] — 批量白酒商品信息下载申请反馈
- [`ZRRMFXZMDZDCX`] — 自然人卖方限制名单阻断查询

## 接口明细

各接口统一:`POST /v6/leqi/interface`，信封字段见 [总册 §2](overview.md#2-请求信封及发送邮件说明)。

**请求示例**为信封 `body` 明文（AES 加密前）；**返回示例**为对外完整 JSON，业务数据在 `response.data.data`。

### 数电发票开具

信封顶层 `ywqqlsh` **必填**（幂等）。`body` 为单张发票 JSON，按 `tdys` + `fppz` 区分票种。

#### 统一返回格式

##### 返回参数

业务数据在 `response.data.data`（各票种共用）。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `ywqqlsh` | `String` | 否 | 业务请求流水号 ywqqlsh |
| `fphm` | `String` | 否 | 发票号码（部分票种或未赋码流程可能为空） |
| `kprq` | `String` | 否 | 开票日期，格式 yyyy-MM-dd HH:mm:ss；受理成功返回，与税局侧上传无先后绑定 |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "QDFPSC",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": [
        {
          "ywqqlsh": "业务请求流水号 ywqqlsh",
          "fphm": "发票号码（部分票种或未赋码流程可能为空）",
          "kprq": "开票日期"
        }
      ]
    }
  }
}
```

#### 基础版开票


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:数电专 02:数电普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 否 | 空:非特定要素 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 否 | 见总说明中「收购发票类型代码」 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 开具数电专票时，必填 |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| zrrzjlxDm | 自然人证件类型 | varchar | 3 | 否 | 见总说明中「自然人证件类型」 |
| zrrzjhm | 自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | 自然人国籍 | varchar | 3 | 否 | 见总说明中「国家代码表」 |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| jbrsfzjzlDm | 购买方经办人证件种类代码 | varchar | 3 | 否 | 见总说明中「自然人证件类型」 |
| jbrgjhdqDm | 经办人国家或地区代码 | varchar | 3 | 否 | 见总说明中「国家代码表」 |
| jbrnsrsbh | 经办人纳税人识别号 | varchar | 20 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 | 红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| xmDm | 项目代码 | varchar | 6 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| lqkpmsDm | 乐企开票模式代码 | varchar | 2 | 否 |  |
| jyxxlyqdDm | 交易信息来源渠道 | varchar | 2 | 否 |  |
| jylsh | 交易流水号 | varchar | 50 | 否 | 联用模式必须传入订单号 |
| zfqdDm | 支付渠道 | varchar | 3 | 否 | 见总说明中「支付渠道」 |
| jydh | 交易（支付）单号 | varchar | 40 | 否 | 支付单号，没有传交易单号 |
| mtpzxx | 煤炭品质信息 | varchar | 50 | 否 |  |
| sszyfwxybh | 涉税专业服务协议编号 | varchar | 20 | 否 |  |
| sfkjsszyfwfppm | 是否开具涉税专业服务发票品目 | varchar | 1 | 否 | Y:是 N:否 |
| zwhzyqtbs | 中外合作油气田标识 | varchar | 1 | 否 | Y:是 N:否 |
| dcxfsywlxbq | 电池消费税业务类型标签 | varchar | 2 | 否 | 01:应税；02:2%税率征收；03:免税 |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| mtzl | 煤炭种类 | varchar | 4 | 否 | 见总说明中「煤炭种类」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |
| xh | 序号 | number | 8 | 否 |  |
| cepzlxDm | 差额凭证类型代码 | varchar | 2 | 否 | 见总说明中「差额凭证类型代码」 |
| cepzdm | 差额凭证代码 | varchar | 20 | 否 |  |
| cepzhm | 差额凭证号码 | varchar | 40 | 否 |  |
| kjrq | 开具日期 | date |  | 否 | yyyy-mm-dd |
| ykcje | 已扣除金额 | number | 18,2 | 否 |  |
| pzhjje | 凭证合计金额 | number | 18,2 | 否 |  |
| bckcje | 本次扣除金额 | number | 18,2 | 否 | 0<=bckcje<=(pzhjje-ykcje) |
| bz | 备注 | varchar | 450 | 否 |  |

##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素为空字符串",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "gmfmc": "（购买方）名称",
    "zrrzjlxDm": "自然人证件类型",
    "zrrzjhm": "自然人证件号码",
    "zrrgjDm": "自然人国籍",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "jbrsfzjzlDm": "购买方经办人证件种类代码",
    "jbrgjhdqDm": "经办人国家或地区代码",
    "jbrnsrsbh": "经办人纳税人识别号",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "lqkpmsDm": "乐企开票模式代码",
    "zfxxList": [
        {
            "zfqdDm": "支付渠道",
            "jydh": "交易单号"
        }
    ],
    "mtpzxx": "煤炭品质信息",
    "sszyfwxybh": "涉税专业服务协议编号",
    "sfkjsszyfwfppm": "是否开具涉税专业服务发票品目",
    "dcxfsywlxbq": "电池消费税业务类型标签",
		"zwhzyqtbs": "中外合作油气田标识",
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识",
            "mtzl": "煤炭种类"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ],
    "cekcList": [
        {
            "xh": "序号",
            "cepzlxDm": "差额凭证类型代码",
            "cepzdm": "差额凭证代码",
            "cepzhm": "差额凭证号码",
            "kjrq": "开具日期",
            "ykcje": "已扣除金额",
            "pzhjje": "凭证合计金额",
            "bckcje": "本次扣除金额",
            "bz": "备注"
        }
    ]
}
```

#### 成品油


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:数字化电子专 02:数字化电子普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 01:成品油发票 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 否 | 见总说明中「收购发票类型代码」 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 开具数字化电子专票时，必填 |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 见总说明中「（购买方）自然人证件类型」 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 | 红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| lqkpmsDm | 乐企开票模式代码 | varchar | 2 | 否 |  |
| zfqdDm | 支付渠道 | varchar | 3 | 否 | 见总说明中「支付渠道」 |
| jydh | 交易单号 | varchar | 40 | 否 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 是 | 只能是“吨”“升”两个选项 |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |
| hkfphm | 换开发票号码 | varchar | 20 | 否 |  |
| hzyxqq | 汇总有效期起 | date | - | 否 | yyyy-mm-dd |
| hzyxqz | 汇总有效期止 | date | - | 否 | yyyy-mm-dd |
| xh | 序号 | number | 8 | 是 | 必须为从1开始的正整数 |
| dyfpmxxh | 对应发票明细序号 | number | 8 | 是 | 蓝字发票必须是发票明细行中被折扣行或者正常行对应的发票明细序号。 |
| jyznsrsbh | 加油站纳税人识别号 | varchar | 20 | 是 |  |
| jyzzdmc | 加油站站点名称 | varchar | 300 | 是 |  |
| ddztDm | 订单状态 | varchar | 2 | 是 | 01：确认开票 02：超期开票 03：实时开票 |
| kpcffsDm | 开票触发方式 | char | 1 | 是 | 0：客户索票开票1：系统自动开票 |
| jylsh | 交易流水号 | varchar | 50 | 是 | 传入交易订单号。 |
| zfqdDm | 支付渠道 | varchar | 3 | 是 |  |
| jydh | 交易（支付）单号 | varchar | 40 | 是 | 传入支付单号，当没有支付单号时该字段传值交易流水号 |
| dj | 单价 | varchar | 23 | 是 |  |
| sl | 数量 | varchar | 23 | 是 |  |
| je | 金额 | number | 18,2 | 是 |  |
| cphm | 车牌号码 | varchar | 20 | 否 |  |
| jyqh | 加油枪号 | varchar | 20 | 是 |  |
| zfsj | 支付时间 | datetime | - | 是 | |

##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素01",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "lqkpmsDm": "乐企开票模式代码",
    "jyxxlyqdDm": "交易信息来源渠道",
		"hkfphm": "换开发票号码",
		"hzyxqq": "汇总有效期起",
		"hzyxqz": "汇总有效期止",
    "zfxxList": [
        {
            "zfqdDm": "支付渠道",
            "jydh": "交易单号"
        }
    ],
    "cpyjyztdysList": [
        {
            "xh": "序号",
            "dyfpmxxh": "对应发票明细序号",
            "jyznsrsbh": "加油站纳税人识别号",
            "jyzzdmc": "加油站站点名称",
            "ddztDm": "订单状态",
            "kpcffsDm": "开票触发方式",
            "jylsh": "交易流水号",
            "zfqdDm": "支付渠道",
            "jydh": "交易（支付）单号",
            "dj": "单价",
            "sl": "数量",
            "je": "金额",
            "cphm": "车牌号码",
            "jyqh": "加油枪号",
            "zfsj": "支付时间"
        }
    ],
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ]
}
```

#### 稀土


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:数字化电子专票 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 02:稀土发票 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 否 | 见总说明中「收购发票类型代码」 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 100 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 100 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 | 红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 | 正常行必填“公斤”或“吨”，折扣行可为空 |
| sl | 数量 | varchar | 25 | 否 | 蓝票正常行必填，折扣行可为空 |
| dj | 单价 | varchar | 25 | 否 | 蓝票正常行必填，折扣行可为空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |

##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素02",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ]
}
```

#### 建筑服务


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:数字化电子专 02:数字化电子普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 03:建筑服务发票 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 否 | 见总说明中「收购发票类型代码」 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 开具数字化电子专票时，必填 |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 见总说明中「（购买方）自然人证件类型」 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 | 红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| tdzzsxmbh | 土地增值税项目编号 | varchar | 16 | 否 | 为房地产企业建设房产需要填写 |
| kdsbz | 跨地市标志 | char | 1 | 是 | 取值范围“Y”，“N” |
| kqysssxbyglbh | 跨区域涉税事项报验管理编号 | varchar | 50 | 否 |  |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| xmDm | 项目代码 | varchar | 6 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| jzfwfsd | 建筑服务发生地 | varchar | 120 | 是 | 建筑服务发生地县（市、区）名称 |
| jzxmmc | 建筑项目名称 | varchar | 80 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |
| xh | 序号 | number | 8 | 否 |  |
| cepzlxDm | 差额凭证类型代码 | varchar | 2 | 否 | 见总说明中「差额凭证类型代码」 |
| cepzdm | 差额凭证代码 | varchar | 20 | 否 |  |
| cepzhm | 差额凭证号码 | varchar | 40 | 否 |  |
| kjrq | 开具日期 | date |  | 否 | yyyy-mm-dd |
| ykcje | 已扣除金额 | number | 18,2 | 否 |  |
| pzhjje | 凭证合计金额 | number | 18,2 | 否 | |
| bckcje | 本次扣除金额 | number | 18,2 | 否 | 0<=bckcje<=(pzhjje-ykcje) |
| bz | 备注 | varchar | 450 | 否 |  |

##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素03",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "jzfwtdys": {
        "tdzzsxmbh": "土地增值税项目编号",
        "kdsbz": "跨地市标志",
        "kqysssxbyglbh": "跨区域涉税事项报验管理编号"
    },
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "jzfwfsd ": "建筑服务发生地",
            "jzxmmc": "建筑项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ],
    "cekcList": [
        {
            "xh": "序号",
            "pzlx": "凭证类型",
            "fpdm": "发票代码",
            "fphm": "发票号码",
            "cepzhm": "差额凭证号码",
            "kjrq": "开具日期",
            "pzhjje": "凭证合计金额",
            "bckcje": "本次扣除金额",
            "bz": "备注"
        }
    ]
}
```

#### 货物运输服务


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:数字化电子专 02:数字化电子普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 04:货物运输服务发票 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 否 | 见总说明中「收购发票类型代码」 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 开具数字化电子专票时，必填 |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 见总说明中「（购买方）自然人证件类型」 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 | 红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| ysmxxh | 运输明细序号 | Number | 8 | 是 |  |
| qyd | 起运地 | varchar | 80 | 是 |  |
| ddd | 到达地 | varchar | 80 | 是 |  |
| ysgjzl | 运输工具种类 | varchar | 40 | 是 |  |
| ysgjph | 运输工具牌号 | varchar | 40 | 是 |  |
| yshwmc | 运输货物名称 | varchar | 80 | 是 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |
| xh | 序号 | number | 8 | 否 |  |
| cepzlxDm | 差额凭证类型代码 | varchar | 2 | 否 | 见总说明中「差额凭证类型代码」 |
| cepzdm | 差额凭证代码 | varchar | 20 | 否 |  |
| cepzhm | 差额凭证号码 | varchar | 40 | 否 |  |
| kjrq | 开具日期 | date |  | 否 | yyyy-mm-dd |
| ykcje | 已扣除金额 | number | 18,2 | 否 |  |
| pzhjje | 凭证合计金额 | number | 18,2 | 否 | |
| bckcje | 本次扣除金额 | number | 18,2 | 否 | 0<=bckcje<=(pzhjje-ykcje) |
| bz | 备注 | varchar | 450 | 否 |  |

##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素04",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "ysmxList": [
        {
            "ysmxxh": "运输明细序号",
            "qyd": "起运地",
            "ddd": "到达地",
            "ysgjzl": "运输工具种类",
            "ysgjph": "运输工具牌号",
            "yshwmc": "运输货物名称"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ],
    "cekcList": [
        {
            "xh": "序号",
            "cepzlxDm": "差额凭证类型代码",
            "cepzdm": "差额凭证代码",
            "cepzhm": "差额凭证号码",
            "kjrq": "开具日期",
            "ykcje": "已扣除金额",
            "pzhjje": "凭证合计金额",
            "bckcje": "本次扣除金额",
            "bz": "备注"
        }
    ]
}
```

#### 不动产销售


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:数字化电子专 02:数字化电子普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 05:不动产销售服务发票 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 否 | 见总说明中「收购发票类型代码」 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 开具数字化电子专票时，必填 |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 见总说明中「（购买方）自然人证件类型」 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 |  红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| xmDm | 项目代码 | varchar | 6 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| dfgtgmbz | 多方共同购买标志 | varchar | 1 | 否 | Y:多方 N:非多方 当为N或者空时，共同购买方list必须为空。 |
| gtgmf | 共同购买方 | varchar | 100 | 否 | 只能填写汉字、英文大小写。 |
| zjlx | 证件类型 | varchar | 3 | 否 | 见总说明中「证件类型」 |
| zjhm | 证件号码 | varchar | 20 | 否 |  |
| xh | 序号 | varchar | 8 | 是 |  |
| bdcdwdm | 不动产单位代码 | varchar | 28 | 否 | “不动产单位代码”和“网签合同备案编号”两者只能填一个 |
| wqhtbabh | 网签合同备案编号 | varchar | 28 | 否 | “不动产单位代码”和“网签合同备案编号”两者只能填一个 |
| bdczldzS | 不动产坐落地址（省） | varchar | 20 | 是 | 必须以省、自治区、特别行政区、北京市、天津市、上海市、重庆市任意一个关键词结尾。 当红冲不动产坐落地址未修改为三个字段的蓝票时，如果蓝票不动产坐落地址没有填写省（直辖市、自治区、特别行政区），该字段可不填写。 |
| bdczldzS1 | 不动产坐落地址（市） | varchar | 20 | 否 | 必须以市、盟、自治州、地区、区、县任意一个关键词结尾。 |
| bdczldzXxdz | 不动产坐落地址（详细地址） | varchar | 80 | 是 | 必须包含街、路、村、乡、镇、道、巷、号任意一个关键词。 |
| tdzzsxmbh | 土地增值税项目编号 | varchar | 16 | 否 |  |
| kdsbz | 跨地（市）标志 | varchar | 1 | 是 | Y是N否 |
| hdjsjg | 核定计税价格 | number | 18,2 | 否 | 不属于核定计税不动产销售的可不填写 |
| sjcjhsje | 实际成交含税金额 | number | 18,2 | 否 | 若按核定计税价格征税的，为必填。 |
| cqzsbh | 产权证书/不动产权证号 | varchar | 40 | 否 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 是 | 必须是平方米、亩、㎡、平方千米、公顷、h㎡、k㎡、米 |
| sl | 数量 | varchar | 25 | 否 |  |
| dj | 单价 | varchar | 25 | 否 |  |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |
| xh | 序号 | number | 8 | 否 |  |
| cepzlxDm | 差额凭证类型代码 | varchar | 2 | 否 | 见总说明中「差额凭证类型代码」 |
| cepzdm | 差额凭证代码 | varchar | 20 | 否 |  |
| cepzhm | 差额凭证号码 | varchar | 40 | 否 |  |
| kjrq | 开具日期 | date |  | 否 | yyyy-mm-dd |
| ykcje | 已扣除金额 | number | 18,2 | 否 |  |
| pzhjje | 凭证合计金额 | number | 18,2 | 否 | |
| bckcje | 本次扣除金额 | number | 18,2 | 否 | 0<=bckcje<=(pzhjje-ykcje) |
| bz | 备注 | varchar | 450 | 否 |  |


##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素05",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "dfgtgmbz": "多方共同购买标志",
    "gtgmfList": [
        {
            "gtgmf": "共同购买方",
            "zjlx": "证件类型",
            "zjhm": "证件号码"
        }
    ],
    "bdcxstdys": [
        {
            "xh": "序号",
            "bdcdwdm": "不动产单位代码",
            "wqhtbabh": "网签合同备案编号",
            "bdczldzS": "不动产坐落地址（省）",
            "bdczldzS1": "不动产坐落地址（市）",
            "bdczldzXxdz": "不动产坐落地址（详细地址）",
            "tdzzsxmbh": "土地增值税项目编号",
            "kdsbz": "跨地（市）标志",
            "hdjsjg": "核定计税价格",
            "sjcjhsje": "实际成交含税金额",
            "cqzsbh": "产权证书/不动产权证号"
        }
    ],
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ],
    "cekcList": [
        {
            "xh": "序号",
            "pzlx": "凭证类型",
            "fpdm": "发票代码",
            "fphm": "发票号码",
            "cepzhm": "差额凭证号码",
            "kjrq": "开具日期",
            "pzhjje": "凭证合计金额",
            "bckcje": "本次扣除金额",
            "bz": "备注"
        }
    ]
}
```

#### 不动产经营租赁


##### 请求参数

| **数据项标识** | **数据项名称**                                       | **字段类型** | **长度** | **必须** | **说明**                                                     |
| -------------- | ---------------------------------------------------- | ------------ | -------- | -------- | ------------------------------------------------------------ |
| fphm           | 发票号码                                             | varchar      | 20       | 是       |                                                              |
| lzfpbz         | 蓝字发票标志                                         | varchar      | 1        | 是       | 0:蓝字发票 1:红字发票                                        |
| ptbh           | 平台编号                                             | varchar      | 20       | 是       | 直连单位ID                                                   |
| fppz           | 发票票种                                             | varchar      | 2        | 是       | 01:数字化电子专 02:数字化电子普                              |
| gmfzrrbz       | 购买方自然人标志                                     | varchar      | 1        | 否       | Y:购买方是自然人 N:购买方非自然人                            |
| tdys           | 特定要素                                             | varchar      | 2        | 是       | 06:不动产租赁服务发票                                        |
| qyDm           | 区域代码                                             | varchar      | 20       | 是       |                                                              |
| cezslxDm       | 差额征税类型代码                                     | varchar      | 2        | 否       |                                                              |
| sgfplxDm       | 收购发票类型代码                                     | varchar      | 2        | 否       |                                                              |
| ckywsyzcDm     | 出口业务适用政策代码                                 | varchar      | 2        | 否       |                                                              |
| zzsjzjtDm      | 增值税即征即退代码                                   | varchar      | 2        | 否       |                                                              |
| xsfnsrsbh      | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar      | 20       | 是       |                                                              |
| xsfmc          | (销售方)名称                                         | varchar      | 300      | 是       |                                                              |
| xsfdz          | 销售方地址                                           | varchar      | 300      | 否       |                                                              |
| xsfdh          | 销售方电话                                           | varchar      | 60       | 否       |                                                              |
| xsfkhh         | 销售方开户行                                         | varchar      | 120      | 否       |                                                              |
| xsfzh          | 销售方账号                                           | varchar      | 50       | 否       |                                                              |
| gmfnsrsbh      | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar      | 20       | 否       | 开具数字化电子专票时，必填                                   |
| gmfmc          | (购买方)名称                                         | varchar      | 300      | 是       |                                                              |
| zrrzjlxDm      | 自然人证件类型                                       | varchar      | 3        | 否       |                                                              |
| zrrzjhm        | 自然人证件号码                                       | varchar      | 30       | 否       |                                                              |
| zrrgjDm        | 自然人国籍                                           | varchar      | 3        | 否       |                                                              |
| gmfdz          | 购买方地址                                           | varchar      | 300      | 否       |                                                              |
| gmfdh          | 购买方电话                                           | varchar      | 60       | 否       |                                                              |
| gmfkhh         | 购买方开户行                                         | varchar      | 120      | 否       |                                                              |
| gmfzh          | 购买方账号                                           | varchar      | 50       | 否       |                                                              |
| gmfjbr         | 购买方经办人姓名                                     | varchar      | 150      | 否       |                                                              |
| jbrsfzjhm      | 购买方经办人证件号码                                 | varchar      | 30       | 否       |                                                              |
| jbrsfzjzlDm    | 购买方经办人证件种类代码                             | varchar      | 3        | 否       |                                                              |
| jbrgjhdqDm     | 经办人国家或地区代码                                 | varchar      | 3        | 否       |                                                              |
| jbrnsrsbh      | 经办人纳税人识别号                                   | varchar      | 20       | 否       |                                                              |
| gmfjbrlxdh     | 购买方经办人联系电话                                 | varchar      | 60       | 否       |                                                              |
| hjje           | 合计金额                                             | number       | 18,2     | 是       |                                                              |
| hjse           | 合计税额                                             | number       | 18,2     | 是       |                                                              |
| jshj           | 价税合计                                             | number       | 18,2     | 是       |                                                              |
| skyhmc         | 收款银行名称                                         | varchar      | 120      | 否       |                                                              |
| skyhzh         | 收款银行账号                                         | varchar      | 100      | 否       |                                                              |
| jsfs           | 结算方式                                             | varchar      | 2        | 否       |                                                              |
| ysxwfsd        | 应税行为发生地                                       | varchar      | 11       | 否       |                                                              |
| kpr            | 开票人                                               | varchar      | 300      | 是       |                                                              |
| kprzjhm        | 开票人证件号码                                       | varchar      | 30       | 否       |                                                              |
| kprzjlx        | 开票人证件类型                                       | varchar      | 4        | 否       |                                                              |
| dylzfphm       | 对应蓝字发票号码                                     | varchar      | 20       | 否       | 红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh      | 红字确认信息单编号                                   | varchar      | 20       | 否       | 红票开具时必传                                               |
| hzqrduuid      | 红字确认单uuid                                       | varchar      | 32       | 否       | 红票开具时必传                                               |
| bz             | 备注                                                 | varchar      | 450      | 否       | 蓝票最长450位，红票最长382位。                               |
| ip             | 服务器地址                                           | varchar      | 20       | 是       | 需自行采集开票申请设备                                       |
| macdz          | mac地址                                              | char         | 20       | 是       | 需自行采集开票申请设备                                       |
| cpuid          | CPU序列号                                            | char         | 20       | 否       |                                                              |
| zbxlh          | 主板序列号                                           | varchar      | 20       | 否       |                                                              |
| kprq           | 开票日期                                             | datetime     |          | 是       | 格式:yyyy-MM-dd HH:mm:ss                                     |
| sfzsxsfyhzhbq  | 是否展示销售方银行账号标签                           | varchar      | 1        | 否       | Y:展示N:不展示                                               |
| sfzsgmfyhzhbq  | 是否展示购买方银行账号标签                           | varchar      | 1        | 否       | Y:展示N:不展示                                               |
| sfzsxsfdzdh    | 是否展示销售方地址电话                               | varchar      | 1        | 否       | Y:展示N:不展示                                               |
| sfzsgmfdzdh    | 是否展示购买方地址电话                               | varchar      | 1        | 否       | Y:展示N:不展示                                               |
| skrxm          | 收款人姓名                                           | varchar      | 150      | 否       |                                                              |
| fhrxm          | 复核人姓名                                           | varchar      | 75       | 否       |                                                              |
| fpkjfsDm       | 发票开具方式代码                                     | varchar      | 1        | 是       |  |
| xh             | 序号                                                 | varchar      | 8        | 是       |                                                              |
| bdczldzS       | 不动产坐落地址（省）                                 | varchar      | 20       | 是       | 必须以省、自治区、特别行政区、北京市、天津市、上海市、重庆市任意一个关键词结尾。 当红冲不动产坐落地址未修改为三个字段的蓝票时，如果蓝票不动产坐落地址没有填写省（直辖市、自治区、特别行政区），该字段可不填写。 |
| bdczldzS1      | 不动产坐落地址（市）                                 | varchar      | 20       | 否       | 必须以市、盟、自治州、地区、区、县任意一个关键词结尾。       |
| bdczldzXxdz    | 不动产坐落地址（详细地址）                           | varchar      | 80       | 是       | 必须包含街、路、村、乡、镇、道、巷、号任意一个关键词。       |
| zlqqz          | 租赁期起止                                           | date         | 40       | 是       | “租赁期起”+“空格”+“租赁期止”，其中租赁期起、止的格式为:yyyy-MM-dd或yyyy-MM-dd HH:mm |
| kdsbz          | 跨地（市）标志                                       | varchar      | 1        | 是       | Y是N否                                                       |
| cqzsbh         | 产权证书/不动产权证号                                | varchar      | 40       | 是       | 无“产权证书/不动产权证号”时，填写“无”                        |
| cph            | 车牌号                                               | varchar      | 80       | 否       | 最多传递3个车牌号，每个车牌号最大长度不能超过20              |
| lqkpmsDm       | 乐企开票模式代码                                     | varchar      | 2        | 否       | 01:乐企自用支付即开票； 02:乐企联用支付即开票                |
| zfqdDm         | 支付渠道                                             | varchar      | 3        | 否       |                                                              |
| jydh           | 交易单号                                             | varchar      | 40       | 否       |                                                              |
| mxxh           | 明细序号                                             | Number       | 8        | 是       |                                                              |
| dylzfpmxxh     | 对应蓝字发票明细序号                                 | Number       | 8        | 否       | 红票必传                                                     |
| hwhyslwfwmc    | 货物或应税劳务、服务名称                             | varchar      | 300      | 是       | 拼装规则:“星号+spfwjc+星号+xmmc”       |
| spfwjc         | 商品服务简称                                         | varchar      | 120      | 是       |                                                              |
| xmmc           | 项目名称                                             | varchar      | 600      | 是       |                                                              |
| ggxh           | 规格型号                                             | varchar      | 150      | 否       |                                                              |
| dw             | 单位                                                 | varchar      | 300      | 是       | 只能是平方米、平方千米、公顷、亩、h㎡、k㎡、㎡、米。         |
| sl             | 数量                                                 | varchar      | 25       | 否       | 租赁的不动产的面积                                           |
| dj             | 单价                                                 | varchar      | 25       | 否       |                                                              |
| je             | 金额                                                 | number       | 18,2     | 是       |                                                              |
| slv            | 增值税税率/征收率                                    | number       | 16,6     | 是       |                                                              |
| se             | 税额                                                 | number       | 18，2    | 是       |                                                              |
| hsje           | 含税金额                                             | number       | 18,2     | 是       |                                                              |
| kce            | 扣除额                                               | number       | 18,2     | 否       |                                                              |
| sphfwssflhbbm  | 商品和服务税收分类合并编码                           | varchar      | 19       | 是       |                                                              |
| fphxz          | 发票行性质                                           | varchar      | 2        | 是       |                                                              |
| yhzcbs         | 优惠政策标识                                         | varchar      | 2        | 否       |                                                              |
| fjysmc         | 附加要素名称                                         | String       | 200      | 否       |                                                              |
| fjyslx         | 附加要素类型                                         | String       | 200      | 否       |                                                              |
| fjysz          | 附加要素值                                           | String       | 200      | 否       |                                                              |

##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素06",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "gmfmc": "（购买方）名称",
    "zrrzjlxDm": "自然人证件类型",
    "zrrzjhm": "自然人证件号码",
    "zrrgjDm": "自然人国籍",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "jbrsfzjzlDm": "购买方经办人证件种类代码",
    "jbrgjhdqDm": "经办人国家或地区代码",
    "jbrnsrsbh": "经办人纳税人识别号",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "bdcjyzltdys": [
        {
            "xh": "序号",
            "bdczldzS": "不动产坐落地址（省）",
            "bdczldzS1": "不动产坐落地址（市）",
            "bdczldzXxdz": "不动产坐落地址（详细地址）",
            "zlqqz": "租赁期起止",
            "kdsbz": "跨地（市）标志",
            "cqzsbh": "产权证书/不动产权证号",
            "cph": [
                "车牌号1",
                "车牌号2",
                "车牌号3"
            ]
        }
    ],
    "lqkpmsDm": "乐企开票模式代码",
    "zfxxList": [
        {
            "zfqdDm": "支付渠道",
            "jydh": "交易单号"
        }
    ],
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ],
    "cekcList": [
        {
            "xh": "序号",
            "pzlx": "凭证类型",
            "fpdm": "发票代码",
            "fphm": "发票号码",
            "cepzhm": "差额凭证号码",
            "kjrq": "开具日期",
            "pzhjje": "凭证合计金额",
            "bckcje": "本次扣除金额",
            "bz": "备注"
        }
    ]
}
```

#### 代收车船税


##### 请求参数

| **数据项标识** | **数据项名称**                                       | **字段类型** | **长度** | **必须** | **说明**                                                     |
| -------------- | ---------------------------------------------------- | ------------ | -------- | -------- | ------------------------------------------------------------ |
| fphm           | 发票号码                                             | varchar      | 20       | 是       |                                                              |
| lzfpbz         | 蓝字发票标志                                         | varchar      | 1        | 是       | 0:蓝字发票 1:红字发票                                       |
| ptbh           | 平台编号                                             | varchar      | 20       | 是       | 直连单位ID                                                   |
| fppz           | 发票票种                                             | varchar      | 2        | 是       | 02:数字化电子普                                             |
| gmfzrrbz       | 购买方自然人标志                                     | varchar      | 1        | 否       | Y:购买方是自然人 N:购买方非自然人                           |
| tdys           | 特定要素                                             | varchar      | 2        | 是       | 07:代收车船税                                               |
| qyDm           | 区域代码                                             | varchar      | 20       | 是       |                                                              |
| cezslxDm       | 差额征税类型代码                                     | varchar      | 2        | 否       |                        |
| sgfplxDm       | 收购发票类型代码                                     | varchar      | 2        | 否       |  |
| ckywsyzcDm     | 出口业务适用政策代码                                 | varchar      | 2        | 否       |           |
| zzsjzjtDm      | 增值税即征即退代码                                   | varchar      | 2        | 否       |  |
| xsfnsrsbh      | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar      | 20       | 是       |                                                              |
| xsfmc          | (销售方)名称                                         | varchar      | 300      | 是       |                                                              |
| xsfdz          | 销售方地址                                           | varchar      | 300      | 否       |                                                              |
| xsfdh          | 销售方电话                                           | varchar      | 60       | 否       |                                                              |
| xsfkhh         | 销售方开户行                                         | varchar      | 120      | 否       |                                                              |
| xsfzh          | 销售方账号                                           | varchar      | 50       | 否       |                                                              |
| gmfnsrsbh      | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar      | 20       | 否       | |
| zrrzjlxDm      | （购买方）自然人证件类型                             | varchar      | 3        | 否       |  |
| zrrzjhm        | （购买方）自然人证件号码                             | varchar      | 30       | 否       |                                                              |
| zrrgjDm        | （购买方）自然人国籍代码                             | varchar      | 3        | 否       |                                                              |
| gmfmc          | (购买方)名称                                         | varchar      | 300      | 是       |                                                              |
| gmfdz          | 购买方地址                                           | varchar      | 300      | 否       |                                                              |
| gmfdh          | 购买方电话                                           | varchar      | 60       | 否       |                                                              |
| gmfkhh         | 购买方开户行                                         | varchar      | 120      | 否       |                                                              |
| gmfzh          | 购买方账号                                           | varchar      | 50       | 否       |                                                              |
| gmfjbr         | 购买方经办人姓名                                     | varchar      | 150      | 否       |                                                              |
| jbrsfzjhm      | 购买方经办人证件号码                                 | varchar      | 30       | 否       |                                                              |
| gmfjbrlxdh     | 购买方经办人联系电话                                 | varchar      | 60       | 否       |                                                              |
| hjje           | 合计金额                                             | number       | 18,2     | 是       |                                                              |
| hjse           | 合计税额                                             | number       | 18,2     | 是       |                                                              |
| jshj           | 价税合计                                             | number       | 18,2     | 是       |                                                              |
| skyhmc         | 收款银行名称                                         | varchar      | 120      | 否       |                                                              |
| skyhzh         | 收款银行账号                                         | varchar      | 100      | 否       |                                                              |
| jsfs           | 结算方式                                             | varchar      | 2        | 否       |  |
| ysxwfsd        | 应税行为发生地                                       | varchar      | 11       | 否       |                                                              |
| kpr            | 开票人                                               | varchar      | 300      | 是       |                                                              |
| kprzjhm        | 开票人证件号码                                       | varchar      | 30       | 否       |                                                              |
| kprzjlx        | 开票人证件类型                                       | varchar      | 4        | 否       |                                                              |
| dylzfphm       | 对应蓝字发票号码                                     | varchar      | 20       | 否       | 红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh      | 红字确认信息单编号                                   | varchar      | 20       | 否       | 红票开具时必传            |
| hzqrduuid      | 红字确认单uuid                                       | varchar      | 32       | 否       | 红票开具时必传            |
| bz             | 备注                                                 | varchar      | 450      | 否       | 蓝票最长450位，红票最长382位。                               |
| ip             | 服务器地址                                           | varchar      | 20       | 是       | 需自行采集开票申请设备                                       |
| macdz          | mac地址                                              | char         | 20       | 是       | 需自行采集开票申请设备                                       |
| cpuid          | CPU序列号                                            | char         | 20       | 否       |                                                              |
| zbxlh          | 主板序列号                                           | varchar      | 20       | 否       |                                                              |
| kprq           | 开票日期                                             | datetime     |          | 是       | 格式:yyyy-MM-dd HH:mm:ss                                    |
| sfzsxsfyhzhbq  | 是否展示销售方银行账号标签                           | varchar      | 1        | 否       | Y:展示 N:不展示                                             |
| sfzsgmfyhzhbq  | 是否展示购买方银行账号标签                           | varchar      | 1        | 否       | Y:展示 N:不展示                                             |
| sfzsxsfdzdh    | 是否展示销售方地址电话                               | varchar      | 1        | 否       | Y:展示 N:不展示                                               |
| sfzsgmfdzdh    | 是否展示购买方地址电话                               | varchar      | 1        | 否       | Y:展示 N:不展示                                               |
| skrxm          | 收款人姓名                                           | varchar      | 150      | 否       |                                                              |
| fhrxm          | 复核人姓名                                           | varchar      | 75       | 否       |                                                              |
| fpkjfsDm       | 发票开具方式代码                                     | varchar      | 1        | 是       |  |
| bxdh           | 保险单号                                             | varchar      | 40       | 是       |                                                              |
| cphcbdjh       | 车牌号/船舶登记号                                    | varchar      | 40       | 是       |                                                              |
| skssq          | 税款所属期                                           | date         |          | 是       | 格式:yyyy-MM+空格+yyyy-MM。          |
| dsccsje        | 代收车船税金额                                       | number       | 13,2     | 是       |                                                              |
| znj            | 滞纳金金额                                           | number       | 13,2     | 是       |                                                              |
| jehj           | 金额合计                                             | number       | 13,2     | 是       |                                                              |
| cjh            | 车辆识别代码/车架号码                                | varchar      | 17       | 是       |                                                              |
| mxxh           | 明细序号                                             | Number       | 8        | 是       |                                                              |
| dylzfpmxxh     | 对应蓝字发票明细序号                                 | Number       | 8        | 否       | 红票必传                                                     |
| hwhyslwfwmc    | 货物或应税劳务、服务名称                             | varchar      | 300      | 是       | 拼装规则:“星号+spfwjc+星号+xmmc”      |
| spfwjc         | 商品服务简称                                         | varchar      | 120      | 是       |                                                              |
| xmmc           | 项目名称                                             | varchar      | 600      | 是       |                                                              |
| ggxh           | 规格型号                                             | varchar      | 150      | 否       |                                                              |
| dw             | 单位                                                 | varchar      | 300      | 否       |                                                              |
| sl             | 数量                                                 | varchar      | 25       | 否       | 如“单价”栏次非空，则本栏次必须非空                           |
| dj             | 单价                                                 | varchar      | 25       | 否       | 如“数量”栏次非空，则本栏次必须非空                           |
| je             | 金额                                                 | number       | 18,2     | 是       |                                                              |
| slv            | 增值税税率/征收率                                    | number       | 16,6     | 是       |                                                              |
| se             | 税额                                                 | number       | 18，2    | 是       |                                                              |
| hsje           | 含税金额                                             | number       | 18,2     | 是       |                                                              |
| kce            | 扣除额                                               | number       | 18,2     | 否       |                                                              |
| sphfwssflhbbm  | 商品和服务税收分类合并编码                           | varchar      | 19       | 是       |                                                              |
| fphxz          | 发票行性质                                           | varchar      | 2        | 是       |                              |
| yhzcbs         | 优惠政策标识                                         | varchar      | 2        | 否       |                                                              |
| fjysmc         | 附加要素名称                                         | String       | 200      | 否       |                                                              |
| fjyslx         | 附加要素类型                                         | String       | 200      | 否       |                                                              |
| fjysz          | 附加要素值                                           | String       | 200      | 否       |                                                              |

##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素07",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "dsccstdys": {
        "bxdh": "保险单号",
        "cphcbdjh": "车牌号/船舶登记号",
        "skssq": "税款所属期",
        "dsccsje": "代收车船税金额",
        "znj": "滞纳金金额",
        "jehj": "金额合计",
        "cjh": "车辆识别代码/车架号码"
    },
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ],
    "cekcList": [
        {
            "xh": "序号",
            "pzlx": "凭证类型",
            "fpdm": "发票代码",
            "fphm": "发票号码",
            "cepzhm": "差额凭证号码",
            "kjrq": "开具日期",
            "pzhjje": "凭证合计金额",
            "bckcje": "本次扣除金额",
            "bz": "备注"
        }
    ]
}
```

#### 通行费


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 02:数电普 |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| tdys | 特定要素 | varchar | 2 | 是 | 08:通行费 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| xsfnsrsbh | 销售方统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | 销售方名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| gmfnsrsbh | 购买方统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 开具抵扣发票时，必填 |
| gmfmc | 购买方名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 |  红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| jazslxDm | 减按征税类型代码 | varchar | 2 | 否 | 放弃免税、3%减按1%开票优惠政策原因代码，可选54、55、空。；红字发票时必须与红字信息确认单对应代码一致。；见总说明中「减按征税类型代码」 |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| cphm | 车牌号码 | varchar | 20 | 是 |  |
| cllxDm | 车辆类型代码 | varchar | 5 | 是 | 见总说明中「车辆类型代码」 |
| cllxmc | 车辆类型名称 | varchar | 40 | 是 |  |
| txrqq | 通行日期起 | datetime |  | 否 | yyyy-MM-dd HH:mm:ss 仅当使用“6010000000000000000 预付卡销售和充值”的商品和服务税收分类编码开具ETC卡充值通行费发票时为选填，其他场景必填。 |
| txrqz | 通行日期止 | datetime |  | 否 | yyyy-MM-dd HH:mm:ss 仅当使用“6010000000000000000 预付卡销售和充值”的商品和服务税收分类编码开具ETC卡充值通行费发票时为选填，其他场景必填。 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |


##### 请求示例

```json
{
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "kprq": "开票日期",
    "kpr": "开票人",
    "kprzjlx": "开票人证件类型",
    "kprzjhm": "开票人证件号码",
    "tdys": "特定要素08",
    "qyDm": "区域代码",
    "xsfnsrsbh": "销售方统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "销售方名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "gmfnsrsbh": "购买方统一社会信用代码/纳税人识别号/身份证件号码",
    "gmfmc": "购买方名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行",
    "gmfzh": "购买方账号",
    "gmfzrrbz": "购买方自然人标志",
    "gmfjbr": "购买方经办人姓名",
    "jbrsfzjhm": "购买方经办人证件号码",
    "gmfjbrlxdh": "购买方经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "jazslxDm": "减按征税类型代码",
    "fpkjfsDm": "发票开具方式代码",
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "xmmc": "项目名称",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "cphm": "车牌号码",
            "cllxDm": "车辆类型代码",
            "cllxmc": "车辆类型名称",
            "txrqq": "通行日期起",
            "txrqz": "通行日期止",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ]
}
```

#### 旅客运输服务


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:数字化电子专 02:数字化电子普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 09:旅客运输服务发票 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 否 | 见总说明中「收购发票类型代码」 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 |  |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 见总说明中「（购买方）自然人证件类型」 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 |  红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| cxrxh | 出行人序号 | Number | 8 | 否 | 蓝票必填 |
| cxr | 出行人 | varchar | 20 | 否 | 蓝票必填 |
| cxrzjlxDm | 出行人证件类型 | varchar | 20 | 否 | 蓝票必填；见总说明中「出行人证件类型」 |
| sfzjhm | 有效身份证件号 | varchar | 20 | 否 | 蓝票必填 |
| chuxrq | 出行日期 | date |  | 否 | 蓝票必填 格式: yyyy-MM-dd |
| cfd | 旅客出发地 | varchar | 80 | 否 | 蓝票必填 |
| ddd | 旅客到达地 | varchar | 80 | 否 | 蓝票必填 |
| zwdj | 等级 | varchar | 20 | 否 | 交通工具为火车时: 一等座 二等座 软席（软座、软卧） 硬席（硬座、硬卧） 交通工作为飞机时: 公务舱 头等舱 经济舱 交通工具为船舶（不包括旅游船）时: 一等舱 二等舱 三等舱 |
| jtgjlxDm | 交通工具类型 | varchar | 80 | 否 | 蓝票必填；见总说明中「交通工具类型」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |


##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素09",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "cxrxxList": [
        {
            "cxrxh": "出行人序号",
            "cxr": "出行人",
            "cxrzjlxDm": "出行人证件类型",
            "sfzjhm": "有效身份证件号",
            "chuxrq": "出行日期",
            "cfd": "旅客出发地",
            "ddd": "旅客到达地",
            "zwdj": "等级",
            "jtgjlxDm": "交通工具类型"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ]
}
```

#### 医疗服务（住院）


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 02:数字化电子普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 10:医疗服务（住院）发票 |
| qyDm | 区域代码 | varchar | 20 | 是 | 见总说明中「区域代码」 |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 否 | 见总说明中「收购发票类型代码」 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 如果填写，长度15到20位，由数字和大写字母组成。 |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 见总说明中「（购买方）自然人证件类型」 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 |  红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| ylywlsh | 医疗业务流水号 | varchar | 40 | 是 |  |
| hzxm | 患者姓名 | varchar | 150 | 是 | 1个汉字占用3个字符，最多可以上传50个汉字。 |
| hzsfzjlxDm | 患者身份证件类型代码 | varchar | 3 | 是 | 见总说明中「患者身份证件类型代码」 |
| hzsfzjhm | 患者身份证件号码 | varchar | 30 | 是 |  |
| blh | 病历号 | varchar | 20 | 否 |  |
| zyh | 住院号 | varchar | 20 | 是 |  |
| zykb | 住院科别 | varchar | 100 | 是 | 1个汉字占用3个字符，最多可以上传33个汉字。 |
| zysjq | 住院时间起 | datetime |  | 否 | 格式必须为“yyyymmdd” |
| zysjz | 住院时间止 | datetime |  | 否 | 格式必须为“yyyymmdd” |
| yjje | 预缴金额 | number | 18,4 | 否 |  |
| bjje | 补缴金额 | number | 18,4 | 否 |  |
| tfje | 退费金额 | number | 18,4 | 否 |  |
| yljglxDm | 医疗机构类型代码 | varchar | 4 | 否 | 医疗机构类型代码详见“五、附件（一）医疗机构类型代码” |
| qtyljglx | 其他医疗机构类型 | varchar | 100 | 否 | 填写上述医疗机构类型代码没有的类型，“医疗机构类型代码”和“其他医疗机构类型”只能填写一个。 最多可以上传33个汉字。 |
| yblxDm | 医保类型代码 | varchar | 2 | 否 | 见总说明中「医保类型代码」 |
| qtyblx | 其他医保类型 | varchar | 100 | 否 | 填写上述医保类型代码没有的类型，“医保类型代码”和“其他医保类型”只能填写一个。 最多可以上传33个汉字。 |
| ybbh | 医保编号 | varchar | 30 | 否 |  |
| xbDm | 性别 | varchar | 1 | 是 | 1:男 2:女 |
| ybtcjjzfje | 医保统筹基金支付金额 | number | 18,4 | 否 |  |
| qtzfje | 其他支付金额 | number | 18,4 | 否 |  |
| grzhzfje | 个人账户支付金额 | number | 18,4 | 否 |  |
| grxjzfje | 个人现金支付金额 | number | 18,4 | 否 |  |
| grzfje | 个人自付金额 | number | 18,4 | 否 |  |
| grzfje1 | 个人自费金额 | number | 18,4 | 否 |  |
| jkr | 交款人 | varchar | 100 | 否 | 住院收费明细中的交款人. 1个汉字占用3个字符，最多可以上传33个汉字。 |
| skdw | 收款单位 | varchar | 100 | 否 | 住院收费明细中的收款单位。 1个汉字占用3个字符，最多可以上传33个汉字。 |
| sszdyyssl | 省市自定义要素数量 | number | 2 | 否 | 省市自定义要素数量 |
| sszdyysxh | 省市自定义要素序号 | number | 2 | 否 | 从“1”开始的连续正整数 |
| sszdyysmc | 省市自定义要素名称 | varchar | 100 | 否 | 若“省市自定义要素内容”栏次非空，则本栏次必须非空；中文、英文字符、数字。 1个汉字占用3个字符，最多可以上传33个汉字。 |
| sszdyysnr | 省市自定义要素内容 | varchar | 100 | 否 | 若“省市自定义要素名称”栏次非空，则本栏次必须非空。 1个汉字占用3个字符，最多可以上传33个汉字。 |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| bz | 备注 | varchar | 100 | 否 | 发票明细某行明细的备注。 1个汉字占用3个字符，最多可以上传33个汉字。 |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| zysfmxxh | 住院收费明细序号 | Number | 8 | 是 | 住院收费明细中对应的明细序号。 |
| mxxh | 明细序号 | Number | 8 | 是 | 住院收费明细对应的发票票面明细序号。 |
| fymx | 费用明细 | varchar | 200 | 是 | 住院收费明细某行明细的项目名称。 1个汉字占用3个字符，最多可以上传66个汉字。 |
| sl | 数量 | varchar | 25 | 否 | 住院收费明细某行明细的数量。 |
| dw | 单位 | varchar | 300 | 否 | 住院收费明细某行明细的单位。 |
| je | 金额 | number | 18,2 | 是 | 住院收费明细某行明细的金额。 |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18,2 | 是 | 住院收费明细某行明细的税额。 |
| ylfwgbm | 医疗服务贯标码 | varchar | 50 | 否 |  |
| bz | 备注 | varchar | 100 | 否 | 住院收费明细某行明细的备注。 1个汉字占用3个字符，最多可以上传33个汉字。 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |

##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素10",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "ylzytdys": {
        "ylywlsh": "医疗业务流水号",
        "hzxm": "患者姓名",
        "hzsfzjlxDm": "患者身份证件类型代码",
        "hzsfzjhm": "患者身份证件号码",
        "blh": "病历号",
        "zyh": "住院号",
        "zykb": "住院科别",
        "zysjq": "住院时间起",
        "zysjz": "住院时间止",
        "yjje": "预缴金额",
        "bjje": "补缴金额",
        "tfje": "退费金额",
        "yljglxDm": "医疗机构类型代码",
        "qtyljglx": "其他医疗机构类型",
        "yblxDm": "医保类型代码",
        "qtyblx": "其他医保类型",
        "ybbh": "医保编号",
        "xbDm": "性别",
        "ybtcjjzfje": "医保统筹基金支付金额",
        "qtzfje": "其他支付金额",
        "grzhzfje": "个人账户支付金额",
        "grxjzfje": "个人现金支付金额",
        "grzfje": "个人自付金额",
        "grzfje1": "个人自费金额",
        "jkr": "交款人",
        "skdw": "收款单位",
        "sszdyyssl": "省市自定义要素数量",
        "sszdyysList": [
            {
                "sszdyysxh": "省市自定义要素序号",
                "sszdyysmc": "省市自定义要素名称",
                "sszdyysnr": "省市自定义要素内容"
            }
        ]
    },
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "bz": "备注",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "sfmxList": [
        {
            "zysfmxxh": "住院收费明细序号",
            "mxxh": "明细序号",
            "fymx": "费用明细",
            "sl": "数量",
            "dw": "单位",
            "je": "金额",
            "se": "税额",
            "slv": "增值税税率/征收率",
            "ylfwgbm": "医疗服务贯标码",
            "bz": "备注"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ]
}
```

#### 医疗服务（门诊）


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 02:数字化电子普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 11:医疗服务（门诊）发票 |
| qyDm | 区域代码 | varchar | 20 | 是 | 见总说明中「区域代码」 |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 否 | 见总说明中「收购发票类型代码」 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 长度15到20位，由数字和大写字母组成。 |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 见总说明中「（购买方）自然人证件类型」 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 |  红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| ylywlsh | 医疗业务流水号 | varchar | 40 | 是 |  |
| hzxm | 患者姓名 | varchar | 150 | 是 | 1个汉字占用3个字符，最多可以上传50个汉字。 |
| hzsfzjlxDm | 患者身份证件类型代码 | varchar | 3 | 是 | 见总说明中「患者身份证件类型代码」 |
| hzsfzjhm | 患者身份证件号码 | varchar | 30 | 是 |  |
| yljglxDm | 医疗机构类型代码 | varchar | 4 | 否 | 医疗机构类型代码详见“五、附件（一）医疗机构类型代码” |
| qtyljglx | 其他医疗机构类型 | varchar | 100 | 否 | 填写上述医疗机构类型代码没有的类型，“医疗机构类型代码”和“其他医疗机构类型”只能填写一个。 1个汉字占用3个字符，最多可以上传33个汉字。 |
| yblxDm | 医保类型代码 | varchar | 2 | 否 | 见总说明中「医保类型代码」 |
| qtyblx | 其他医保类型 | varchar | 100 | 否 | 填写上述医保类型代码没有的类型，“医保类型代码”和“其他医保类型”只能填写一个。 1个汉字占用3个字符，最多可以上传33个汉字。 |
| ybbh | 医保编号 | varchar | 30 | 否 |  |
| xbDm | 性别 | varchar | 1 | 是 | 1:男 2:女 |
| ybtcjjzfje | 医保统筹基金支付金额 | number | 18,4 | 否 |  |
| qtzfje | 其他支付金额 | number | 18,4 | 否 |  |
| grzhzfje | 个人账户支付金额 | number | 18,4 | 否 |  |
| grxjzfje | 个人现金支付金额 | number | 18,4 | 否 |  |
| grzfje | 个人自付金额 | number | 18,4 | 否 |  |
| grzfje1 | 个人自费金额 | number | 18,4 | 否 |  |
| mzh | 门诊号 | varchar | 30 | 是 |  |
| mzjzsj | 门诊就诊时间 | datetime | - | 是 | 格式必须为“yyyy-mm-dd hh:mm:ss” |
| sszdyyssl | 省市自定义要素数量 | number | 2 | 否 | 省市自定义要素数量，大于等于0的正整数 |
| sszdyysxh | 省市自定义要素序号 | number | 2 | 是 | 从“1”开始的连续正整数 |
| sszdyysmc | 省市自定义要素名称 | varchar | 100 | 否 | 若“省市自定义要素内容”栏次非空，则本栏次必须非空；中文、英文字符、数字。 1个汉字占用3个字符，最多可以上传33个汉字。 |
| sszdyysnr | 省市自定义要素内容 | varchar | 100 | 否 | 若“省市自定义要素名称”栏次非空，则本栏次必须非空。 1个汉字占用3个字符，最多可以上传33个汉字。 |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| fymx | 费用明细 | varchar | 200 | 否 | 1个汉字占用3个字符，最多可以上传66个汉字。 |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| ylfwgbm | 医疗服务贯标码 | varchar | 50 | 否 |  |
| qt | 其他 | varchar | 100 | 否 | 1个汉字占用3个字符，最多可以上传33个汉字。 |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |


##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素11",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "ylmztdys": {
        "ylywlsh": "医疗业务流水号",
        "hzxm": "患者姓名",
        "hzsfzjlxDm": "患者身份证件类型代码",
        "hzsfzjhm": "患者身份证件号码",
        "mzh": "门诊号",
        "mzjzsj": "门诊就诊时间",
        "yljglxDm": "医疗机构类型代码",
        "qtyljglx": "其他医疗机构类型",
        "yblxDm": "医保类型代码",
        "qtyblx": "其他医保类型",
        "ybbh": "医保编号",
        "xbDm": "性别",
        "ybtcjjzfje": "医保统筹基金支付金额",
        "qtzfje": "其他支付金额",
        "grzhzfje": "个人账户支付金额",
        "grxjzfje": "个人现金支付金额",
        "grzfje": "个人自付金额",
        "grzfje1": "个人自费金额",
        "sszdyyssl": "省市自定义要素数量",
        "sszdyysList": [
            {
                "sszdyysxh": "省市自定义要素序号",
                "sszdyysmc": "省市自定义要素名称",
                "sszdyysnr": "省市自定义要素内容"
            }
        ]
    },
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "fymx": "费用明细",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "ylfwgbm": "医疗服务贯标码",
            "qt": "其他",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ],
    "cekcList": [
        {
            "xh": "序号",
            "pzlx": "凭证类型",
            "fpdm": "发票代码",
            "fphm": "发票号码",
            "cepzhm": "差额凭证号码",
            "kjrq": "开具日期",
            "pzhjje": "凭证合计金额",
            "bckcje": "本次扣除金额",
            "bz": "备注"
        }
    ]
}
```

#### 自产农产品销售


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:数字化电子专 02:数字化电子普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 12:自产农产品销售发票 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 否 | 见总说明中「收购发票类型代码」 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 开具数字化电子专票时，必填 |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 见总说明中「（购买方）自然人证件类型」 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 |  红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |


##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素12",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ]
}
```

#### 拖拉机和联合收割机


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:数字化电子专 02:数字化电子普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 13:拖拉机和联合收割机发票 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 否 | 见总说明中「收购发票类型代码」 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 开具数字化电子专票时，必填 |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 见总说明中「（购买方）自然人证件类型」 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 |  红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| fdjhm | 发动机号码 | varchar | 40 | 否 |  |
| dph | 底盘号/机架号 | varchar | 40 | 否 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |


##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素13",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "tljhlhsgjtdys": {
        "fdjhm": "发动机号码",
        "dph": "底盘号/机架号"
    },
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ],
    "cekcList": [
        {
            "xh": "序号",
            "pzlx": "凭证类型",
            "fpdm": "发票代码",
            "fphm": "发票号码",
            "cepzhm": "差额凭证号码",
            "kjrq": "开具日期",
            "pzhjje": "凭证合计金额",
            "bckcje": "本次扣除金额",
            "bz": "备注"
        }
    ]
}
```

#### 机动车专用发票


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:增值税专用发票 |
| lzfpbz | 是否蓝字发票 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| kprq | 开票日期 | date | - | 是 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 是 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 是 | 身份证件类型:201、238、237、210、213、233、227。 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| tdys | 特定要素 | varchar | 2 | 是 | 14:机动车 |
| xsfnsrsbh | (销售方)统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | (销售方)地址 | varchar | 300 | 否 |  |
| xsfdh | (销售方)电话 | varchar | 60 | 否 |  |
| xsfkhh | (销售方)开户银行 | varchar | 120 | 否 |  |
| xsfzh | (销售方)账号 | varchar | 50 | 否 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfnsrsbh | (购买方)统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| gmfdz | (购买方)地址 | varchar | 300 | 否 |  |
| gmfdh | (购买方)电话 | varchar | 60 | 否 |  |
| gmfkhh | (购买方)开户行 | varchar | 120 | 否 |  |
| gmfzh | (购买方)账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| slqrID | 刷脸确认ID | varchar | 100 | 否 | 红票不允许填写； 蓝票非必填，仅当触发刷脸认证时必须填写 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 | 红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 | 红票必填 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票必填 |
| jazslxDm | 减按征税类型代码 | varchar | 2 | 否 | 放弃免税、3%减按1%开票优惠政策原因代码，可选54、55、空 |
| jsfs | 结算方式 | varchar | 2 | 否 |  |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备信息 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备信息 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必填 |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| clsbdh | 车辆识别代号 | varchar | 30 | 否 | 除机动车生产企业外的企业销售车辆开具机动车专用发票时，必须填写VIN码信息；销方为机动车生产企业时，销售自产车非必填，若为进口车辆或国内购进车，则必填 |
| dw | 单位 | varchar | 300 | 是 | 固定为“辆” |
| sl | 数量 | varchar | 25 | 否 | 蓝票必填，只能填写整数；对于填写车辆识别代号开具的，“数量”只能为1，；不填写车辆识别代号开具的，“数量”为正整数 |
| dj | 单价 | varchar | 25 | 否 | 蓝票必填 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18,2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 详见附件一代码表《优惠政策标识》 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |


##### 请求示例

```json
{
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "fphm": "发票号码",
    "lzfpbz": "是否蓝字发票",
    "kprq": "开票日期",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "tdys": "特定要素14",
    "qyDm": "区域代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "(销售方)名称",
    "xsfdz": "(销售方)地址",
    "xsfdh": "(销售方)电话",
    "xsfkhh": "(销售方)开户行",
    "xsfzh": "(销售方)账号",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "gmfmc": "(购买方)名称",
    "gmfdz": "(购买方)地址",
    "gmfdh": "(购买方)电话",
    "gmfkhh": "(购买方)开户行",
    "gmfzh": "(购买方)账号",
    "gmfjbr": "购买方经办人姓名",
    "jbrsfzjhm": "购买方经办人证件号码",
    "gmfjbrlxdh": "购买方经办人联系电话",
    "slqrID": "刷脸确认ID",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "jazslxDm": "减按征税类型代码",
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "xmmc": "项目名称",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "spfwjc": "商品服务简称",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "clsbdh": "车辆识别代号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ]
}
```

#### 机动车销售统一发票


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 03:机动车销售统一发票 |
| lzfpbz | 是否蓝字发票 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| kprq | 开票日期 | date | - | 是 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 是 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 是 | 身份证件类型:201、238、237、210、213、233、227。 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| xsfnsrsbh | (销售方)统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | (销售方)地址 | varchar | 300 | 否 |  |
| xsfdh | (销售方)电话 | varchar | 60 | 否 |  |
| xsfkhh | (销售方)开户银行 | varchar | 120 | 否 |  |
| xsfzh | (销售方)账号 | varchar | 50 | 否 |  |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 是 | Y:是 N:否 |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfnsrsbh | (购买方)统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 购买方自然人标志为N时必填。 |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 蓝票购买方自然人标志为Y时必填，红票与蓝票一致。 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 | 蓝票购买方自然人标志为Y时必填，红票与蓝票一致。 |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 | 蓝票购买方自然人标志为Y时必填，红票与蓝票一致。 |
| gmfdh | (购买方)电话 | varchar | 60 | 否 | 购买方自然人标识为Y时，填写内容需按照手机号格式进行校验 |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| slqrID | 刷脸确认ID | varchar | 100 | 否 | 红票不允许填写； 蓝票非必填，仅当触发刷脸认证时必须填写 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 | 红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 | 红票必填 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票必填 |
| jazslxDm | 减按征税类型代码 | varchar | 2 | 否 | 放弃免税、3%减按1%开票优惠政策原因代码，可选54、55、空； |
| jsfs | 结算方式 | varchar | 2 | 否 | 详见附件一代码表《结算方式》 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备信息 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备信息 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| cllx | 车辆类型 | varchar | 600 | 是 | 蓝票必须与《查询机动车合格证信息》接口返回信息中的“车辆名称”一致 |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“*商品服务简称（spfwjc）*”+“车辆类型（cllx）” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 | 对应税收分类编码信息中“商品和服务分类简称（sphfwfljc）” |
| clsbdh | 车辆识别代号 | varchar | 30 | 是 | 车辆识别代号与车架号码同时存在时，填写车辆识别代号 |
| cpxh | 厂牌型号 | varchar | 150 | 是 | 填写《查询机动车合格证信息》接口返回信息中的“厂牌型号”，进口车允许修改，国产车不允许修改 |
| cd | 产地 | varchar | 300 | 否 |  |
| hgzbh | 合格证编号 | varchar | 40 | 否 | 国产车填写《查询机动车合格证信息》接口返回信息中的“合格证编号”， 进口车必须为空。 不允许修改 |
| jkzmsh | 进口证明书号 | varchar | 30 | 否 | 进口车填写《查询机动车合格证信息》接口返回信息中的“进口证明书号”，国产车必须为空。 不允许修改 |
| sjdh | 商检单号 | varchar | 30 | 否 |  |
| fdjhm | 发动机号码 | varchar | 160 | 否 | 蓝票必须与《查询机动车合格证信息》接口返回信息中的“发动机号码”一致。 |
| scqymc | 生产企业名称 | varchar | 300 | 是 |  |
| zzhjkrq | 制造或进口日期 | Date | - | 是 | yyyy-MM-dd |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18,6 | 是 |  |
| bhsj | 不含税价 | number | 18,2 | 是 |  |
| wspzhm | 完税凭证号码 | varchar | 40 | 否 |  |
| cldw | 车辆吨位 | number | 16,4 | 否 | 蓝票应当填写《查询机动车合格证信息》接口返回信息中的“额定载质量”/1000，可修改 |
| xcrs | 限乘人数 | int | 4 | 否 | 蓝票应当填写《查询机动车合格证信息》接口返回信息中的“限乘人数”，可修改 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 详见附件一代码表《优惠政策标识》 |


##### 请求示例

```json
{
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "lzfpbz": "是否蓝字发票",
    "fphm": "发票号码",
    "kprq": "开票日期",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "qyDm": "区域代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "（销售方）地址",
    "xsfdh": "（销售方）电话",
    "xsfkhh": "（销售方）开户银行",
    "xsfzh": "（销售方）账号",
    "gmfzrrbz": "购买方自然人标志",
    "gmfmc": "（购买方）名称",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfdh": "（购买方）电话",
    "fpkjfsDm": "发票开具方式代码",
    "slqrID": "刷脸确认ID",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "jazslxDm": "减按征税类型代码",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "cllx": "车辆类型",
    "sphfwssflhbbm": "商品和服务税收分类合并编码",
    "hwhyslwfwm": "货物或应税劳务、服务名称",
    "spfwjc": "商品服务简称",
    "clsbdh": "车辆识别代号",
    "cpxh": "厂牌型号",
    "cd": "产地",
    "hgzbh": "合格证编号",
    "jkzmsh": "进口证明书号",
    "sjdh": "商检单号",
    "fdjhm": "发动机号码",
    "scqymc": "生产企业名称",
    "zzhjkrq": "制造或进口日期",
    "jshj": "价税合计",
    "slv": "增值税税率/征收率",
    "se": "税额",
    "bhsj": "不含税价",
    "wspzhm": "完税凭证号码",
    "cldw": "车辆吨位",
    "xcrs": "限乘人数",
    "yhzcbs": "优惠政策标识"
}
```

#### 二手车特定要素发票


##### 请求参数

| **数据项名称** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| fphm | 发票号码 | varchar | 20 | 是 | 20位并符合编码规则 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:增值税专用发票 |
| kprq | 开票日期 | Datetime |  | 是 | yyyy-MM-dd HH:mm:ss |
| kpr | 开票人 | varchar | 20 | 是 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 是 | N:购买方非自然人 |
| gmfnsrsbh | 购买方统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 | 对应二手车销售统一发票的“买方单位代码/身份证号码” |
| gmfmc | 购买方名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 是 |  |
| gmfdh | 购买方电话 | varchar | 60 | 是 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | (销售方)地址 | varchar | 300 | 是 |  |
| xsfdh | (销售方)电话 | varchar | 60 | 是 |  |
| xsfkhh | (销售方)开户行 | varchar | 120 | 否 |  |
| xsfzh | (销售方)银行账号 | varchar | 50 | 否 |  |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| tdys | 特定要素 | varchar | 2 | 是 | 15:二手车 |
| jazslxDm | 减按征税类型代码 | varchar | 2 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 18,2 |  |
| jshj | 价税合计 | number | 18,2 | 18,2 |  |
| bz | 备注 | varchar | 450 | 450 | 蓝票最长450位，红票最长382位。 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 1 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 1 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 150 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 |  |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| ip | 服务器地址 | varchar | 20 | 是 |  |
| macdz | mac地址 | char | 20 | 是 |  |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| mxxh | 明细序号 | Number | 8 | 是 | 必须为1 |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 蓝字发票必须为空； 红字发票必填且必须为1 |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 是 |  |
| dw | 单位 | varchar | 300 | 是 | 固定为“辆” |
| sl | 数量 | varchar | 25 | 是 | 蓝字发票固定为“1” |
| dj | 单价 | varchar | 25 | 是 |  |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18,2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 |  |
| fjysmc | 附加要素名称 | varchar | 200 | 否 |  |
| fjyslx | 附加要素类型 | varchar | 200 | 否 |  |
| fjysz | 附加要素值 | varchar | 200 | 否 |  |
| escxstyfphm | 二手车销售统一发票号码 | varchar | 20 | 否 |  |
| escxstyzzfphm | 二手车销售统一纸质发票号码 | varchar | 20 | 否 |  |
| escxstyzzfpDm | 二手车销售统一纸质发票代码 | varchar | 12 | 否 |  |

##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "kprq": "开票日期",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "qyDm": "区域代码",
    "tdys": "特定要素15",
    "gmfzrrbz": "购买方自然人标志",
    "gmfmc": "购买方名称",
    "gmfnsrsbh": "购买方纳税人识别号",
    "gmfdz": "购买方住址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行",
    "gmfzh": "购买方账号",
    "gmfjbr": "购买方经办人姓名",
    "jbrsfzjhm": "购买方经办人证件号码",
    "gmfjbrlxdh": "购买方经办人联系电话",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "xsfmc": "销售方名称",
    "xsfnsrsbh": "销售方纳税人识别号",
    "xsfdz": "销售方住址",
    "xsfdh": "销售方电话",
    "xsfkhh": "(销售方)开户行",
    "xsfzh": "(销售方)银行账号",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "bz": "备注",
    "jazslxDm": "减按征税类型代码",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "esctdysList": {
        "escxstyfphm": "二手车销售统一发票号码",
        "escxstyzzfphm": "二手车销售统一纸质发票代码",
        "escxstyzzfpDm": "二手车销售统一纸质发票号码"
    },
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ]
}
```

#### 二手车销售统一发票


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| fphm | 发票号码 | varchar | 20 | 是 | 20位并符合编码规则 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 04:二手车销售统一发票 |
| kprq | 开票日期 | date | - | 是 | 日期格式:yyyy-MM-dd HH:mm:ss；不能超过当前系统时间 |
| kpr | 开票人 | varchar | 20 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 | 他用、联用（无控制关系）时必填且必须与备案的开票人信息一致。 |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 他用、联用（无控制关系）时必填且必须与备案的开票人信息一致。 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpqykphyxz | 开票企业开票行业性质 | char | 2 | 是 | 见总说明中「开票企业开票行业性质」 |
| kpqynsrsbh | 开票企业纳税人识别号 | varchar | 20 | 是 |  |
| kpqynsrmc | 开票企业纳税人名称 | varchar | 80 | 是 |  |
| kpqylxdz | 开票企业联系地址 | varchar | 80 | 是 |  |
| kpqykhh | 开票企业开户行 | varchar | 120 | 是 |  |
| kpqyyhzh | 开票企业银行账号 | varchar | 50 | 是 |  |
| kpqylxdh | 开票企业联系电话 | varchar | 20 | 是 |  |
| tdys | 特定要素 | char | 2 | 是 | 51:正常开具 52:反向开具 |
| gmfzrrbz | 购买方自然人标志 | char | 1 | 是 | Y:是，N:否 反向开具时必须为N |
| gmfmc | 买方单位/个人名称 | varchar | 300 | 是 |  |
| gmfnsrsbh | 购买方纳税人识别号 | varchar | 20 | 否 |  |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 见总说明中「（购买方）自然人证件类型」 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 |  |
| gmfdz | 买方单位/个人住址 | varchar | 80 | 是 |  |
| gmfdh | 买方单位/个人电话 | varchar | 20 | 是 |  |
| xsfzrrbz | 销售方自然人标志 | char | 1 | 是 | Y:是，N:否 反向开具时必须为Y |
| xsfmc | 卖方（销售方）单位/个人名称 | varchar | 300 | 是 |  |
| xsfnsrsbh | 销售方纳税人识别号 | varchar | 20 | 否 |  |
| xsfzrrzjlxDm | 销售方自然人证件类型 | varchar | 3 | 否 | 见总说明中「销售方自然人证件类型」 |
| xsfzrrzjhm | 销售方自然人证件号码 | varchar | 30 | 否 |  |
| xsfzrrgjDm | 销售方自然人国籍代码 | varchar | 3 | 否 |  |
| xsfdz | 卖方（销售方）单位/个人住址 | varchar | 80 | 是 |  |
| xsfdh | 卖方（销售方）单位/个人电话 | varchar | 20 | 是 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| cphm | 车牌号码 | varchar | 20 | 是 |  |
| djzh | 登记证号 | varchar | 20 | 是 |  |
| cllxDm | 车辆类型代码 | varchar | 5 | 是 | 见总说明中「车辆类型代码」 |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| clsbdh | 车架识别代号 | varchar | 23 | 是 | 车辆识别代号与车架号同时存在时，填写车辆识别代号 |
| cpxh1 | 厂牌型号 | varchar | 60 | 是 |  |
| zrdclglsmc | 转入地车辆管理所名称 | varchar | 80 | 是 |  |
| cjhjxx | 车价合计小写 | number | 18,2 | 是 |  |
| bz | 备注 | varchar | 230 | 否 | 蓝票最长230位，红票最长162位，汉字减半位数。 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 | 红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 | 蓝票必须为空，红票必须有值 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 蓝票必须为空，红票必须有值 |
| ip | 服务器地址 | varchar | 20 | 是 |  |
| macdz | mac地址 | char | 20 | 是 |  |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |

##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "kprq": "开票日期",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "qyDm": "区域代码",
    "ysxwfsd": "应税行为发生地",
    "kpqykphyxz": "开票企业开票行业性质",
    "kpqynsrsbh": "开票企业纳税人识别号",
    "kpqynsrmc": "开票企业纳税人名称",
    "kpqylxdz": "开票企业联系地址",
    "kpqykhh": "开票企业开户行",
    "kpqyyhzh": "开票企业银行账号",
    "kpqylxdh": "开票企业联系电话",
    "tdys": "特定要素（51、52）",
    "gmfzrrbz": "购买方自然人标志",
    "gmfmc": "买方单位/个人名称",
    "gmfnsrsbh": "购买方纳税人识别号",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfdz": "买方单位/个人住址",
    "gmfdh": "买方单位/个人电话",
    "xsfzrrbz": "卖方（销售方）自然人标志",
    "xsfmc": "卖方（销售方）单位/个人名称",
    "xsfnsrsbh": "销售方纳税人识别号",
    "xsfzrrzjlxDm": "销售方自然人证件类型",
    "xsfzrrzjhm": "销售方自然人证件号码",
    "xsfzrrgjDm": "销售方自然人国籍代码",
    "xsfdz": "卖方（销售方）单位/个人住址",
    "xsfdh": "卖方（销售方）单位/个人电话",
    "fpkjfsDm": "发票开具方式代码",
    "cphm": "车牌号码",
    "djzh": "登记证号",
    "cllxDm": "车辆类型代码",
    "sphfwssflhbbm": "商品和服务税收分类合并编码",
    "spfwjc": "商品服务简称",
    "xmmc": "项目名称",
    "hwhyslwfwmc": "货物或应税劳务、服务名称",
    "clsbdh": "车架号/车辆识别代号",
    "cpxh1": "厂牌型号",
    "zrdclglsmc": "转入地车辆管理所名称",
    "cjhjxx": "车价合计小写",
    "bz": "备注",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号"
}
```

#### 农产品收购


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 02:数字化电子普 |
| tdys | 特定要素 | varchar | 2 | 是 | 16:农产品收购发票 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 是 | 见总说明中「收购发票类型代码」 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 蓝票必填 |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfzrrbz | 销售方自然人标志 | char | 1 | 否 | Y:是 蓝票必填Y |
| xsfzrrzjlxDm | 销售方自然人证件类型 | varchar | 3 | 否 | 蓝票必填；见总说明中「销售方自然人证件类型」 |
| xsfzrrzjhm | 销售方自然人证件号码 | varchar | 30 | 否 | 蓝票必填 |
| xsfzrrgjDm | 销售方自然人国籍代码 | varchar | 3 | 否 | 蓝票必填 |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 |  红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| lqkpmsDm | 乐企开票模式代码 | varchar | 2 | 否 | 01:乐企自用支付即开票； 02:乐企联用支付即开票 |
| zfqdDm | 支付渠道 | varchar | 3 | 否 | 见总说明中「支付渠道」 |
| jydh | 交易单号 | varchar | 40 | 否 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |


##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "tdys": "特定要素16",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfzrrbz": "销售方自然人标志",
    "xsfzrrzjlxDm": "销售方自然人证件类型",
    "xsfzrrzjhm": "销售方自然人证件号码",
    "xsfzrrgjDm": "销售方自然人国籍代码",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "lqkpmsDm": "乐企开票模式代码",
    "zfxxList": [
        {
            "zfqdDm": "支付渠道",
            "jydh": "交易单号"
        }
    ],
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ],
    "cekcList": [
        {
            "xh": "序号",
            "pzlx": "凭证类型",
            "fpdm": "发票代码",
            "fphm": "发票号码",
            "cepzhm": "差额凭证号码",
            "kjrq": "开具日期",
            "pzhjje": "凭证合计金额",
            "bckcje": "本次扣除金额",
            "bz": "备注"
        }
    ]
}
```

#### 光伏收购


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 02:数字化电子普 |
| tdys | 特定要素 | varchar | 2 | 是 | 17:光伏收购发票 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 是 | 见总说明中「收购发票类型代码」 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 |  |
| xsfzrrbz | 销售方自然人标志 | char | 1 | 否 | Y:是 N:否 |
| xsfzrrzjlxDm | 销售方自然人证件类型 | varchar | 3 | 否 | 见总说明中「销售方自然人证件类型」 |
| xsfzrrzjhm | 销售方自然人证件号码 | varchar | 30 | 否 |  |
| xsfzrrgjDm | 销售方自然人国籍代码 | varchar | 3 | 否 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 |  红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |


##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "tdys": "特定要素17",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfzrrbz": "销售方自然人标志",
    "xsfzrrzjlxDm": "销售方自然人证件类型",
    "xsfzrrzjhm": "销售方自然人证件号码",
    "xsfzrrgjDm": "销售方自然人国籍代码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ]
}
```

#### 卷烟


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:数字化电子专 02:数字化电子普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 18:卷烟发票 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 否 | 见总说明中「收购发票类型代码」 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 开具数字化电子专票时，必填 |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 见总说明中「（购买方）自然人证件类型」 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 |  红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 | “卷烟生产企业”单位必须为“万支”；“卷烟批发企业”单位必须为“标准条”或“支”。 正常行必填，折扣行可为空。 |
| sl | 数量 | varchar | 25 | 否 | 正常行必填，折扣行可为空。 当红票原因为“销售折让”时，可为空。 |
| dj | 单价 | varchar | 25 | 否 | 正常行必填，折扣行可为空。 当红票原因为“销售折让”时，可为空。 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |


##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素18",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ]
}
```

#### 铁路电子客票


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 05:铁路电子客票 |
| tdys | 特定要素 | varchar | 2 | 是 | 21:铁路电子客票 |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| jshjdx | 价税合计（大写） | varchar | 300 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| kpr | 开票人 | varchar | 16 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 300 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 开具红字发票对应的蓝字发票号码 | varchar | 20 | 否 |  红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 |  红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| kpdwmc | 开票单位名称 | varchar | 300 | 否 |  |
| kpdwdm | 开票单位代码 | varchar | 20 | 否 |  |
| ywlxmc | 业务类型名称 | varchar | 300 | 是 | 见总说明中「业务类型名称」 |
| cfz | 出发站 | varchar | 60 | 否 |  |
| cfzpy | 出发站拼音 | varchar | 60 | 否 |  |
| ddz | 到达站 | varchar | 60 | 否 |  |
| ddzpy | 到达站拼音 | varchar | 60 | 否 |  |
| cccc | 乘车车次 | varchar | 20 | 否 |  |
| rq | 日期 | date |  | 否 | 格式: yyyy-MM-dd |
| cfsj1 | 出发时间 | varchar | 5 | 否 | 格式:  HH:mm |
| tldzkppzmc | 铁路电子客票票种名称 | varchar | 60 | 否 |  |
| kttz | 空调特征 | varchar | 20 | 否 |  |
| xb | 席别 | varchar | 20 | 否 |  |
| yhbz | 优惠标识 | varchar | 30 | 否 |  |
| cx | 车厢 | varchar | 20 | 否 |  |
| xw | 席位 | varchar | 60 | 否 |  |
| zfje | 支付金额 | varchar | 18,2 | 是 |  |
| ytje | 已退金额 | varchar | 18,2 | 否 |  |
| yppj | 原票票价 | varchar | 18,2 | 否 |  |
| ypcfz | 原票出发站 | varchar | 60 | 否 |  |
| ypddz | 原票到达站 | varchar | 60 | 否 |  |
| dzkph | 电子客票号 | varchar | 30 | 否 |  |
| sfzjlx | 身份证件类型 | varchar | 3 | 否 | 见总说明中「身份证件类型」 |
| zjhm | 证件号码 | varchar | 30 | 否 |  |
| xm | 姓名 | varchar | 150 | 否 |  |
| bsxxq1 | 标识信息区1 | varchar | 100 | 否 |  |
| bsxxq2 | 标识信息区2 | varchar | 100 | 否 |  |
| tsxxq | 提示信息区 | varchar | 400 | 否 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| je | 金额（不含税） | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18,2 | 是 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |


##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "tdys": "特定要素21",
    "fpkjfsDm": "发票开具方式代码",
    "cezslxDm": "差额征税类型代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfzrrbz": "购买方自然人标志",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行",
    "gmfzh": "购买方账号",
    "gmfjbr": "购买方经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "购买方经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "jshjdx": "价税合计（大写）",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "开具红字发票对应的蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "xcxxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "kpdwmc": "开票单位名称",
            "kpdwdm": "开票单位代码",
            "ywlxmc": "业务类型名称",
            "tldzkppzmc": "铁路电子客票票种名称",
            "dzkph": "电子客票号",
            "sfzjlx": "身份证件类型",
            "zjhm": "证件号码",
            "xm": "姓名",
            "bsxxq1": "标识信息区1",
            "bsxxq2": "标识信息区2",
            "tsxxq": "提示信息区",
            "cfz": "出发站",
            "cfzpy": "出发站拼音",
            "ddz": "到达站",
            "ddzpy": "到达站拼音",
            "cccc": "乘车车次",
            "rq": "日期",
            "cfsj1": "出发时间",
            "kttz": "空调特征",
            "xb": "席别",
            "cx": "车厢",
            "xw": "席位",
            "yhbz": "优惠标识",
            "zfje": "支付金额",
            "ytje": "已退金额",
            "yppj": "原票票价",
            "ypcfz": "原票出发站",
            "ypddz": "原票到达站",
            "xmmc": "项目名称",
            "je": "金额（不含税）",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称"
        }
    ]
}
```

#### 航空运输电子客票行程单


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| fppz | 发票票种 | varchar | 2 | 是 | 06:电子行程单 |
| tdys | 特定要素 | varchar | 2 | 是 | 22:电子行程单 |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| jshjdx | 价税合计（大写） | varchar | 300 | 否 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| kpr | 开票人 | varchar | 16 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 300 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 开具红字发票对应的蓝字发票号码 | varchar | 20 | 否 |  红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 |  红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| mxsl | 明细数量 | number | 5 | 否 |  |
| tdyssl | 特定要素数量 | number | 5 | 否 |  |
| gngjbs | 国内国际标识 | varchar | 1 | 是 | D:国内旅客运输电子客票行程单 I:国际及港澳台地区电子行程单 |
| gpdh | GP单号 | varchar | 20 | 否 |  |
| lkxm | 旅客姓名 | varchar | 150 | 是 |  |
| sfzjlx | 身份证件类型 | varchar | 3 | 是 | 见总说明中「身份证件类型」 |
| sfzjhm | 有效身份证件号码 | varchar | 30 | 是 |  |
| qz | 签注 | varchar | 200 | 否 |  |
| dzkphm | 电子客票号码 | varchar | 30 | 否 |  |
| yzm | 验证码 | varchar | 20 | 否 |  |
| xcdtsxx | 行程单提示信息 | varchar | 500 | 否 |  |
| bxf | 保险费 | varchar | 20 | 否 | 必须为数字或XXX，数字最多两位小数 |
| bxffphm | 保险费发票号码 | varchar | 20 | 否 |  |
| xswddh | 销售网点代号 | varchar | 20 | 否 |  |
| tkdw | 填开单位 | varchar | 300 | 否 |  |
| hdxh | 航段序号 | number | 5 | 是 |  |
| yqyhdsfwlxhd | 与前一航段是否为连续航段 | varchar | 1 | 否 | Y:是 N:否 传空默认与前一航段为连续航段 |
| sfz | 始发站 | varchar | 50 | 是 | ”广州  CAN”或者”广州”，南航传入 |
| mdd | 目的站 | varchar | 50 | 是 | ”广州  CAN”或者”广州”，南航传入 |
| hd | 航段 | varchar | 2 | 是 | 标记航段飞行顺序 |
| cyr | 承运人 | varchar | 20 | 否 | 行程信息（循环） |
| hbh | 航班号 | varchar | 20 | 否 | 行程信息（循环） |
| zwdj | 座位等级 | varchar | 20 | 否 | 行程信息（循环） |
| cyrq | 承运日期 | date |  | 否 | 行程信息（循环） 格式:yyyy-MM-dd |
| qfsj | 起飞时间 | datetime |  | 否 | 行程信息（循环） 格式:hh:mm |
| kpjblb | 客票级别/客票类别 | varchar | 20 | 否 | 行程信息（循环） |
| kpsxrq | 客票生效日期 | date |  | 否 | 行程信息（循环） 格式:yyyy-MM-dd |
| yxjzrq | 有效截止日期 | date |  | 否 | 行程信息（循环） 格式:yyyy-MM-dd |
| mfxle | 免费行李额 | varchar | 20 | 否 | 例如:20KG，字段需扩容 |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额（不含税） | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18,2 | 是 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 |  |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |

##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "fppz": "发票票种",
    "tdys": "特定要素22",
    "fpkjfsDm": "发票开具方式代码",
    "cezslxDm": "差额征税类型代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "gmfmc": "（购买方）名称",
    "gmfzrrbz": "购买方自然人标志",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行",
    "gmfzh": "购买方账号",
    "gmfjbr": "购买方经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "购买方经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "jshjdx": "价税合计（大写）",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "开具红字发票对应的蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "kprq": "开票日期",
    "mxsl": "明细数量",
    "tdyssl": "特定要素数量",
    "gngjbs": "国内国际标识",
    "gpdh": "GP单号",
    "lkxm": "旅客姓名",
    "sfzjlx": "有效身份证件类型",
    "sfzjhm": "有效身份证件号码",
    "qz": "签注",
    "dzkphm": "电子客票号码",
    "yzm": "验证码",
    "xcdtsxx": "行程单提示信息",
    "bxf": "保险费",
    "bxffphm": "保险费发票号码",
    "xswddh": "销售网点代号",
    "tkdw": "填开单位",
    "hdxxList": [
        {
            "hdxh": "航段序号",
            "yqyhdsfwlxhd": "与前一航段是否为连续航段",
            "sfz": "始发站",
            "mdd": "目的站",
            "hd": "航段",
            "cyr": "承运人",
            "hbh": "航班号",
            "zwdj": "座位等级",
            "cyrq": "承运日期",
            "qfsj": "起飞时间",
            "kpjblb": "客票级别/客票类别",
            "kpsxrq": "客票生效日期",
            "yxjzrq": "有效截止日期",
            "mfxle": "免费行李额"
        }
    ],
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "sl": "数量",
            "dj": "单价",
            "dw": "单位",
            "je": "金额（不含税）",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "yhzcbs": "优惠政策标识"
        }
    ]
}
```

#### 商品条码（白酒）


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:数电专 02:数电普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 否 | 空:非特定要素 23:白酒 蓝票必须传23 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| jazslxDm | 减按征税类型代码 | varchar | 2 | 否 | 放弃3%减按1%开票优惠政策原因代码，可选54、55。；见总说明中「减按征税类型代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 开具数电专票时，必填 |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 见总说明中「（购买方）自然人证件类型」 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 |  |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 | 红票开具时必传。 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 | 红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| sptm | 商品条码 | varchar | 14 | 否 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |


##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素空或23",
    "qyDm": "区域代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "jazslxDm": "减按征税类型代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "sptm": "商品条码",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ]
}
```

#### 报废产品收购


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:增值税专用发票 02:普通发票 |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 是 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 是 |  |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| tdys | 特定要素 | varchar | 2 | 是 | 24:报废产品收购 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| sfxszrrsygdbfcp | 是否销售自然人使用过的报废产品 | char | 1 | 是 | Y:销售自己使用过的报废产品 N:销售收购的报废产品 红字发票填写时与蓝票一致 |
| grsdsxm | 个人所得税项目 | varchar | 2 | 是 | 1:财产转让所得 2:经营所得，红字发票需与蓝字发票一致 |
| grsdssf | 个人所得税 | number | 18.2 | 否 | 蓝字发票必填 免税发票传0 |
| zzsjfjsf | 增值税及附加税费 | number | 18.2 | 否 | 蓝字发票必填 无需补缴税费的免税发票传0 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 是 | 04:报废产品收购发票 |
| xsfmc | 销售方姓名 | varchar | 300 | 是 |  |
| xsfnsrsbh | 销售方统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 | 必须与自然人身份证件号码一致 |
| xsfzrrbz | 销售方自然人标志 | char | 1 | 是 | Y:是 |
| xsfzrrzjlxDm | 销售方自然人证件类型 | varchar | 3 | 是 | 201:居民身份证； |
| xsfzrrzjhm | 销售方自然人证件号码 | varchar | 30 | 是 |  |
| xsfzrrgjDm | 销售方自然人国籍代码 | varchar | 3 | 是 | 156:中国 |
| xsfdz | 销售方地址 | varchar | 300 | 否 | 蓝票必填，红票与蓝票一致 填写自然人销售方居住地信息 |
| xsfdh | 销售方电话 | varchar | 60 | 否 | 蓝票必填，红票与蓝票一致 填写自然人销售方手机号码 |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| gmfnsrsbh | 购买方统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| gmfmc | 购买方名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| jsfs | 结算方式 | varchar | 2 | 是 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 | 红票必填。红冲税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| jazslxDm | 减按征税类型代码 | varchar | 2 | 否 | 放弃免税、3%减按1%开票优惠政策原因代码，可选54、55、空。；见总说明中「减按征税类型代码」 |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| lqkpmsDm | 乐企开票模式代码 | varchar | 2 | 否 | 01:乐企自用支付即开票； 02:乐企联用支付即开票 |
| zfqdDm | 支付渠道 | varchar | 3 | 否 | 见总说明中「支付渠道」 |
| jydh | 交易单号 | varchar | 40 | 否 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 | 蓝票必填，折扣行除外 |
| sl | 数量 | varchar | 25 | 否 | 蓝票必填，折扣行除外 |
| dj | 单价 | varchar | 25 | 否 | 蓝票必填，折扣行除外 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18,2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 03:免税 08:按3%简易征收 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |
| dzsphmList | 电子税票号码 | List | 20 | 否 | 蓝票只有无需补缴税费的免税发票可以传空，其他情况必填； 红票传空。 |


##### 请求示例

```json
{
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "kprq": "开票日期",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "tdys": "特定要素24",
    "qyDm": "区域代码",
    "sfxszrrsygdbfcp": "是否销售自然人使用过的报废产品",
    "grsdsxm": "个人所得税项目",
    "grsdssf": "个人所得税税费",
    "zzsjfjsf": "增值税及附加税费",
    "fjsf": "附加税费",
    "sgfplxDm": "收购发票类型代码",
    "xsfmc": "(销售方)姓名",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号",
    "xsfzrrbz": "销售方自然人标志",
    "xsfzrrzjlxDm": "销售方自然人证件类型",
    "xsfzrrzjhm": "销售方自然人证件号码",
    "xsfzrrgjDm": "销售方自然人国籍代码",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "gmfmc": "(购买方)名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行",
    "gmfzh": "购买方账号",
    "gmfjbr": "购买方经办人姓名",
    "jbrsfzjhm": "购买方经办人证件号码",
    "gmfjbrlxdh": "购买方经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "jazslxDm": "减按征税类型代码",
    "fpkjfsDm": "发票开具方式代码",
    "lqkpmsDm": "乐企开票模式代码",
    "zfxxList": [
        {
            "zfqdDm": "支付渠道",
            "jydh": "交易单号"
        }
    ],
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ],
    "dzsphmList": [
        "电子税票号码1",
        "电子税票号码2"
    ]
}
```

#### 反向开票（通用）


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 02:普通发票 |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 是 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 是 |  |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| tdys | 特定要素 | varchar | 2 | 是 | 25:反向开票通用 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| grsdsxmDm | 个人所得税项目代码 | varchar | 2 | 是 | 红字发票需与蓝字发票一致；见总说明中「个人所得税项目代码」 |
| xsfzrrbz | 销售方自然人标志 | char | 1 | 是 | Y:是 |
| xsfmc | 销售方名称 | varchar | 300 | 是 |  |
| xsfzrrzjlxDm | 销售方自然人证件类型 | varchar | 3 | 是 | 限制身份证件类型只能为: 201:居民身份证 |
| xsfzrrzjhm | 销售方自然人证件号码 | varchar | 30 | 是 |  |
| xsfzrrgjDm | 销售方自然人国籍代码 | varchar | 3 | 是 | 156-中国 |
| xsfnsrsbh | 销售方统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 是 | 填写自然人销售方居住地信息 |
| xzqhszDm | 行政区划数字代码 | varchar | 6 | 否 | 填写自然人销售方居住地区县级行政区划数字代码 一阶段必须传空 |
| jdxzDm | 街道乡镇代码 | varchar | 9 | 否 | 填写自然人销售方居住地街道乡镇代码 一阶段必须传空 |
| xsfxxdz | 销售方详细地址 | varchar | 100 | 否 | 除标准行政区划（省份、地市、区县、乡镇街道）外详细地址 一阶段必须传空 |
| xsfdh | 销售方电话 | varchar | 60 | 是 | 填写自然人销售方手机号码 |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| gmfnsrsbh | 购买方统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| gmfmc | 购买方名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| jsfs | 结算方式 | varchar | 2 | 是 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 | 红票必填。红冲税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| zfqdDm | 支付渠道 | varchar | 3 | 是 | 见总说明中「支付渠道」 |
| jydh | 交易单号 | varchar | 40 | 是 |  |
| lqkpmsDm | 乐企开票模式代码 | varchar | 2 | 是 | 01:乐企自用支付即开票； 02:乐企联用支付即开票 |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 蓝票必填 |
| dj | 单价 | varchar | 25 | 否 | 蓝票必填 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18,2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |
| dzsphmList | 电子税票号码 | List | 20 | 否 | 传空 |


##### 请求示例

```json
{
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "kprq": "开票日期",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "tdys": "特定要素25",
    "qyDm": "区域代码",
    "grsdsxmDm": "个人所得税项目代码",
    "xsfzrrbz": "（销售方）自然人标志",
    "xsfmc": "(销售方)名称",
    "xsfzrrzjlxDm": "销售方自然人证件类型",
    "xsfzrrzjhm": "销售方自然人证件号码",
    "xsfzrrgjDm": "销售方自然人国籍代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfdz": "销售方地址",
    "xzqhszDm": "行政区划数字代码",
    "jdxzDm": "街道乡镇代码",
    "xsfxxdz": "销售方详细地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "gmfmc": "(购买方)名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行",
    "gmfzh": "购买方账号",
    "gmfjbr": "购买方经办人姓名",
    "jbrsfzjhm": "购买方经办人证件号码",
    "gmfjbrlxdh": "购买方经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "zfxxList": [
        {
            "zfqdDm": "支付渠道",
            "jydh": "交易单号"
        }
    ],
    "lqkpmsDm": "乐企开票模式代码",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ],
    "dzsphmList": [
        "电子税票号码1",
        "电子税票号码2"
    ]
}
```

#### 金银首饰


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:数电专 02:数电普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 26批发，27零售 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| jazslxDm | 减按征税类型代码 | varchar | 2 | 否 | 放弃3%减按1%开票优惠政策原因代码，可选54、55。；见总说明中「减按征税类型代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 开具数电专票时，必填 |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 见总说明中「（购买方）自然人证件类型」 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 |  |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 | 红票开具时必传。 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 | 红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| lqkpmsDm | 乐企开票模式代码 | varchar | 2 | 否 | 01:乐企自用支付即开票； 02:乐企联用支付即开票 |
| zfqdDm | 支付渠道 | varchar | 3 | 否 | 见总说明中「支付渠道」 |
| jydh | 交易单号 | varchar | 40 | 否 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |

##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素26批发、27零售",
    "qyDm": "区域代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "jazslxDm": "减按征税类型代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "lqkpmsDm": "乐企开票模式代码",
    "zfxxList": [
        {
            "zfqdDm": "支付渠道",
            "jydh": "交易单号"
        }
    ],
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ]
}
```

#### 金融商品转让


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 02:数电普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 28:金融商品转让 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 是 | 02:差额开票 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 开具数电专票时，必填 |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| zrrzjlxDm | 自然人证件类型 | varchar | 3 | 否 | 见总说明中「自然人证件类型」 |
| zrrzjhm | 自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | 自然人国籍 | varchar | 3 | 否 | 见总说明中「国家代码表」 |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| jbrsfzjzlDm | 购买方经办人证件种类代码 | varchar | 3 | 否 | 见总说明中「自然人证件类型」 |
| jbrgjhdqDm | 经办人国家或地区代码 | varchar | 3 | 否 | 见总说明中「国家代码表」 |
| jbrnsrsbh | 经办人纳税人识别号 | varchar | 20 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 |  红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| lqkpmsDm | 乐企开票模式代码 | varchar | 2 | 否 | 01:乐企自用支付即开票； 02:乐企联用支付即开票 |
| zfqdDm | 支付渠道 | varchar | 3 | 否 | 见总说明中「支付渠道」 |
| jydh | 交易单号 | varchar | 40 | 否 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |


##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素28",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "gmfmc": "（购买方）名称",
    "zrrzjlxDm": "自然人证件类型",
    "zrrzjhm": "自然人证件号码",
    "zrrgjDm": "自然人国籍",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "jbrsfzjzlDm": "购买方经办人证件种类代码",
    "jbrgjhdqDm": "经办人国家或地区代码",
    "jbrnsrsbh": "经办人纳税人识别号",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "lqkpmsDm": "乐企开票模式代码",
    "zfxxList": [
        {
            "zfqdDm": "支付渠道",
            "jydh": "交易单号"
        }
    ],
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ]
}
```

#### 客运场站服务


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:数电专 02:数电普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 29:客运场站服务 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 是 | 01:全额开票 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 开具数电专票时，必填 |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| zrrzjlxDm | 自然人证件类型 | varchar | 3 | 否 | 见总说明中「自然人证件类型」 |
| zrrzjhm | 自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | 自然人国籍 | varchar | 3 | 否 | 见总说明中「国家代码表」 |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| jbrsfzjzlDm | 购买方经办人证件种类代码 | varchar | 3 | 否 | 见总说明中「自然人证件类型」 |
| jbrgjhdqDm | 经办人国家或地区代码 | varchar | 3 | 否 | 见总说明中「国家代码表」 |
| jbrnsrsbh | 经办人纳税人识别号 | varchar | 20 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 |  红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| xmDm | 项目代码 | varchar | 6 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| lqkpmsDm | 乐企开票模式代码 | varchar | 2 | 否 | 01:乐企自用支付即开票； 02:乐企联用支付即开票 |
| zfqdDm | 支付渠道 | varchar | 3 | 否 | 见总说明中「支付渠道」 |
| jydh | 交易单号 | varchar | 40 | 否 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |
| xh | 序号 | number | 8 | 否 |  |
| cepzlxDm | 差额凭证类型代码 | varchar | 2 | 否 | 见总说明中「差额凭证类型代码」 |
| cepzdm | 差额凭证代码 | varchar | 20 | 否 |  |
| cepzhm | 差额凭证号码 | varchar | 40 | 否 |  |
| kjrq | 开具日期 | date |  | 否 | yyyy-mm-dd |
| ykcje | 已扣除金额 | number | 18,2 | 否 |  |
| pzhjje | 凭证合计金额 | number | 18,2 | 否 | |
| bckcje | 本次扣除金额 | number | 18,2 | 否 | 0<=bckcje<=(pzhjje-ykcje) |
| bz | 备注 | varchar | 450 | 否 |  |

##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素29",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "ysmxList": [
        {
            "ysmxxh": "运输明细序号",
            "qyd": "起运地",
            "ddd": "到达地",
            "ysgjzl": "运输工具种类",
            "ysgjph": "运输工具牌号",
            "yshwmc": "运输货物名称"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ],
    "cekcList": [
        {
            "xh": "序号",
            "cepzlxDm": "差额凭证类型代码",
            "cepzdm": "差额凭证代码",
            "cepzhm": "差额凭证号码",
            "kjrq": "开具日期",
            "ykcje": "已扣除金额",
            "pzhjje": "凭证合计金额",
            "bckcje": "本次扣除金额",
            "bz": "备注"
        }
    ]
}
```

#### 电子烟


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:数字化电子专 02:数字化电子普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 32:电子烟发票 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| sgfplxDm | 收购发票类型代码 | varchar | 2 | 否 | 见总说明中「收购发票类型代码」 |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| zzsjzjtDm | 增值税即征即退代码 | varchar | 2 | 否 | 见总说明中「增值税即征即退代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 开具数字化电子专票时，必填 |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 见总说明中「（购买方）自然人证件类型」 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 | 见总说明中「开票人证件类型」 |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 |  红票必传，税控发票:发票代码+号码 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 |  红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 | “电子烟生产企业”、“电子烟批发企业”单位为“盒”。 正常行必填，折扣行可为空。 |
| sl | 数量 | varchar | 25 | 否 | 正常行必填，折扣行可为空。 当红票原因为“销售折让”时，可为空。 |
| dj | 单价 | varchar | 25 | 否 | 正常行必填，折扣行可为空。 当红票原因为“销售折让”时，可为空。 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| kce | 扣除额 | number | 18,2 | 否 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |


##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素32",
    "qyDm": "区域代码",
    "cezslxDm": "差额征税类型代码",
    "sgfplxDm": "收购发票类型代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "zzsjzjtDm": "增值税即征即退代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "kce": "扣除额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ]
}
```

#### 黄金交易


##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| fphm | 发票号码 | varchar | 20 | 是 |  |
| lzfpbz | 蓝字发票标志 | varchar | 1 | 是 | 0:蓝字发票 1:红字发票 |
| ptbh | 平台编号 | varchar | 20 | 是 | 直连单位ID |
| fppz | 发票票种 | varchar | 2 | 是 | 01:数电专 02:数电普 |
| gmfzrrbz | 购买方自然人标志 | varchar | 1 | 否 | Y:购买方是自然人 N:购买方非自然人 |
| tdys | 特定要素 | varchar | 2 | 是 | 33交易所购入，34交易所销售，35会员单位投资性黄金，36会员单位非投资性黄金，37客户标准黄金 |
| qyDm | 区域代码 | varchar | 20 | 是 |  |
| ckywsyzcDm | 出口业务适用政策代码 | varchar | 2 | 否 | 见总说明中「出口业务适用政策代码」 |
| xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| xsfmc | (销售方)名称 | varchar | 300 | 是 |  |
| xsfzrrbz | 销售方自然人标志 | char | 1 | 否 | Y:是 N:否 |
| xsfzrrzjlxDm | 销售方自然人证件类型 | varchar | 3 | 否 | 见总说明中「销售方自然人证件类型」 |
| xsfzrrzjhm | 销售方自然人证件号码 | varchar | 30 | 否 |  |
| xsfzrrgjDm | 销售方自然人国籍代码 | varchar | 3 | 否 |  |
| xsfdz | 销售方地址 | varchar | 300 | 否 |  |
| xsfdh | 销售方电话 | varchar | 60 | 否 |  |
| xsfkhh | 销售方开户行 | varchar | 120 | 否 |  |
| xsfzh | 销售方账号 | varchar | 50 | 否 |  |
| gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| zrrzjlxDm | （购买方）自然人证件类型 | varchar | 3 | 否 | 见总说明中「（购买方）自然人证件类型」 |
| zrrzjhm | （购买方）自然人证件号码 | varchar | 30 | 否 |  |
| zrrgjDm | （购买方）自然人国籍代码 | varchar | 3 | 否 |  |
| gmfmc | (购买方)名称 | varchar | 300 | 是 |  |
| gmfdz | 购买方地址 | varchar | 300 | 否 |  |
| gmfdh | 购买方电话 | varchar | 60 | 否 |  |
| gmfkhh | 购买方开户行 | varchar | 120 | 否 |  |
| gmfzh | 购买方账号 | varchar | 50 | 否 |  |
| gmfjbr | 购买方经办人姓名 | varchar | 150 | 否 |  |
| jbrsfzjhm | 购买方经办人证件号码 | varchar | 30 | 否 |  |
| gmfjbrlxdh | 购买方经办人联系电话 | varchar | 60 | 否 |  |
| hjje | 合计金额 | number | 18,2 | 是 |  |
| hjse | 合计税额 | number | 18,2 | 是 |  |
| jshj | 价税合计 | number | 18,2 | 是 |  |
| skyhmc | 收款银行名称 | varchar | 120 | 否 |  |
| skyhzh | 收款银行账号 | varchar | 100 | 否 |  |
| jsfs | 结算方式 | varchar | 2 | 否 | 见总说明中「结算方式」 |
| ysxwfsd | 应税行为发生地 | varchar | 11 | 否 |  |
| kpr | 开票人 | varchar | 300 | 是 |  |
| kprzjhm | 开票人证件号码 | varchar | 30 | 否 |  |
| kprzjlx | 开票人证件类型 | varchar | 4 | 否 |  |
| dylzfphm | 对应蓝字发票号码 | varchar | 20 | 否 | 红票开具时必传。 |
| hzqrxxdbh | 红字确认信息单编号 | varchar | 20 | 否 | 红票开具时必传 |
| hzqrduuid | 红字确认单uuid | varchar | 32 | 否 | 红票开具时必传 |
| bz | 备注 | varchar | 450 | 否 | 蓝票最长450位，红票最长382位。 |
| ip | 服务器地址 | varchar | 20 | 是 | 需自行采集开票申请设备 |
| macdz | mac地址 | char | 20 | 是 | 需自行采集开票申请设备 |
| cpuid | CPU序列号 | char | 20 | 否 |  |
| zbxlh | 主板序列号 | varchar | 20 | 否 |  |
| kprq | 开票日期 | datetime |  | 是 | 格式: yyyy-MM-dd HH:mm:ss |
| sfzsxsfyhzhbq | 是否展示销售方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfyhzhbq | 是否展示购买方银行账号标签 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsxsfdzdh | 是否展示销售方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| sfzsgmfdzdh | 是否展示购买方地址电话 | varchar | 1 | 否 | Y:展示 N:不展示 |
| skrxm | 收款人姓名 | varchar | 150 | 否 |  |
| fhrxm | 复核人姓名 | varchar | 75 | 否 |  |
| fpkjfsDm | 发票开具方式代码 | varchar | 1 | 是 |  |
| lqkpmsDm | 乐企开票模式代码 | varchar | 2 | 是 | 01:乐企自用支付即开票； 02:乐企联用支付即开票 |
| zfqdDm | 支付渠道 | varchar | 3 | 是 | 见总说明中「支付渠道」 |
| jydh | 交易单号 | varchar | 40 | 是 |  |
| mxxh | 明细序号 | Number | 8 | 是 |  |
| dylzfpmxxh | 对应蓝字发票明细序号 | Number | 8 | 否 | 红票必传 |
| xmmc | 项目名称 | varchar | 600 | 是 |  |
| hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 | 拼装规则:“星号+spfwjc+星号+xmmc” |
| spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| ggxh | 规格型号 | varchar | 150 | 否 |  |
| dw | 单位 | varchar | 300 | 否 |  |
| sl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| dj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| je | 金额 | number | 18,2 | 是 |  |
| slv | 增值税税率/征收率 | number | 16,6 | 是 |  |
| se | 税额 | number | 18，2 | 是 |  |
| hsje | 含税金额 | number | 18,2 | 是 |  |
| sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| fphxz | 发票行性质 | varchar | 2 | 是 | 见总说明中「发票行性质」 |
| yhzcbs | 优惠政策标识 | varchar | 2 | 否 | 见总说明中「优惠政策标识」 |
| fjysmc | 附加要素名称 | String | 200 | 否 |  |
| fjyslx | 附加要素类型 | String | 200 | 否 |  |
| fjysz | 附加要素值 | String | 200 | 否 |  |


##### 请求示例

```json
{
    "fphm": "发票号码",
    "lzfpbz": "蓝字发票标志",
    "ptbh": "平台编号",
    "fppz": "发票票种",
    "gmfzrrbz": "购买方自然人标志",
    "tdys": "特定要素(33、34、35、36、37)",
    "qyDm": "区域代码",
    "ckywsyzcDm": "出口业务适用政策代码",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "xsfzrrbz": "销售方自然人标志",
    "xsfzrrzjlxDm": "销售方自然人证件类型",
    "xsfzrrzjhm": "销售方自然人证件号码",
    "xsfzrrgjDm": "销售方自然人国籍代码",
    "xsfdz": "销售方地址",
    "xsfdh": "销售方电话",
    "xsfkhh": "销售方开户行",
    "xsfzh": "销售方账号",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "zrrzjlxDm": "（购买方）自然人证件类型",
    "zrrzjhm": "（购买方）自然人证件号码",
    "zrrgjDm": "（购买方）自然人国籍代码",
    "gmfmc": "（购买方）名称",
    "gmfdz": "购买方地址",
    "gmfdh": "购买方电话",
    "gmfkhh": "购买方开户行名称",
    "gmfzh": "购买方开户行银行账号",
    "gmfjbr": "经办人",
    "jbrsfzjhm": "经办人身份证件号码",
    "gmfjbrlxdh": "经办人联系电话",
    "hjje": "合计金额",
    "hjse": "合计税额",
    "jshj": "价税合计",
    "skyhmc": "收款银行名称",
    "skyhzh": "收款银行账号",
    "jsfs": "结算方式",
    "ysxwfsd": "应税行为发生地",
    "kpr": "开票人",
    "kprzjhm": "开票人证件号码",
    "kprzjlx": "开票人证件类型",
    "dylzfphm": "对应蓝字发票号码",
    "hzqrxxdbh": "红字确认信息单编号",
    "hzqrduuid": "红字确认单uuid",
    "bz": "备注",
    "ip": "服务器地址",
    "macdz": "mac地址",
    "cpuid": "CPU序列号",
    "zbxlh": "主板序列号",
    "kprq": "开票日期",
    "sfzsxsfyhzhbq": "是否展示销售方银行账号标签",
    "sfzsgmfyhzhbq": "是否展示购买方银行账号标签",
    "sfzsxsfdzdh": "是否展示销售方地址电话",
    "sfzsgmfdzdh": "是否展示购买方地址电话",
    "skrxm": "收款人姓名",
    "fhrxm": "复核人姓名",
    "fpkjfsDm": "发票开具方式代码",
    "lqkpmsDm": "乐企开票模式代码",
    "zfxxList": [
        {
            "zfqdDm": "支付渠道",
            "jydh": "交易单号"
        }
    ],
    "fpmxList": [
        {
            "mxxh": "明细序号",
            "dylzfpmxxh": "对应蓝字发票明细序号",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "sl": "数量",
            "dj": "单价",
            "je": "金额",
            "slv": "增值税税率/征收率",
            "se": "税额",
            "hsje": "含税金额",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "fphxz": "发票行性质",
            "yhzcbs": "优惠政策标识"
        }
    ],
    "fjysList": [
        {
            "fjysmc": "附加要素名称",
            "fjyslx": "附加要素类型",
            "fjysz": "附加要素值"
        }
    ]
}
```

### 数电发票批量赋码

##### 请求参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | nsrsbh | 纳税人识别号/统一社会信用代码 | varchar | 20 | 是 | 申领发票的纳税人识别号或统一社会信用代码 |
| 2 | lysl | 领用数量 | number | 10 | 是 | 申领数量最大值为:5000 |
| 3 | ywlsh | 业务流水号 | varchar | 100 | 是 | “使用单位id”+“直连单位id”+“32位随机生成数” |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号/统一社会信用代码",
  "lysl": "领用数量（申领数量最大值为5000）",
  "ywlsh": "业务流水号（使用单位id+直连单位id+32位随机生成数）"
}
```

##### 返回参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | returncode | 返回码 | varchar | 2 | 是 | 00:成功 其它:失败 |
| 2 | returnmsg | 返回信息 | varchar | 2000 | 否 | 错误信息说明 |
| 3 | fpqshm | 发票起始号码 | varchar | 20 | 是 |  |
| 4 | fpzzhm | 发票终止号码 | varchar | 20 | 是 |  |
| 5 | lysl | 领用数量 | number | 10 | 是 |  |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "QDFPPLFM",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "returncode": "00",
        "returnmsg": "成功",
        "fpqshm": "发票起始号码",
        "fpzzhm": "发票终止号码",
        "lysl": "领用数量"
      }
    }
  }
}
```

### 查询授信额度

##### 请求参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | nsrsbh | 纳税人识别号/统一社会信用代码 | varchar | 20 | 是 | 申领发票的纳税人识别号或统一社会信用代码 |

##### 请求示例

```json
{
	"nsrsbh": "纳税人识别号/统一社会信用代码"
}
```

##### 返回参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | returncode | 返回码 | varchar | 2 | 是 | 00:成功 其它:失败 |
| 2 | returnmsg | 返回信息 | varchar | 2000 | 否 | 错误信息说明 |
| 3 | ztsxbz | 暂停赋额标志 | varchar | 2 | 是 | Y:暂停 N:未暂停 |
| 4 | bysxed | 本月发票额度 | number | 18,2 | 是 | 本月总发票额度 |
| 5 | kysyed | 可用剩余额度 | number | 18,2 | 是 | 本月可用发票额度 |
| 6 | yxzed | 已下载额度 | number | 18,2 | 是 | 本月乐企1.5已下载的全部发票额度 |
| 7 | yxzwsyed | 已下载未使用额度 | number | 18,2 | 是 | 本月乐企1.5已下载的全部发票额度减已上传的开票日期为本月的发票的总金额 |
| 8 | sq | 属期 | varchar | 6 | 是 | 格式:yyyyMM |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXSXED",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "returncode": "00",
        "returnmsg": "成功",
        "ztsxbz": "暂停赋额标志",
        "bysxed": "本月发票额度",
        "kysyed": "可用剩余额度",
        "yxzed": "已下载额度",
        "yxzwsyed": "已下载未使用额度",
        "sq": "属期"
      }
    }
  }
}
```

### 下载/退回授信额度

##### 请求参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | nsrsbh | 纳税人识别号/统一社会信用代码 | varchar | 20 | 是 | 申领发票的纳税人识别号或统一社会信用代码 |
| 2 | ptbh | 平台编号 | varchar | 20 | 是 |  |
| 3 | sqlx | 申请类型 | varchar | 2 | 是 | 0:下载 1:退回 |
| 4 | sqed | 申请额度 | number | 20,2 | 是 |  |
| 5 | ywlsh | 业务流水号 | varchar | 100 | 是 | “使用单位id”+“直连单位id”+“32位随机生成数” |

##### 请求示例

```json
{
    "nsrsbh": "纳税人识别号/统一社会信用代码",
    "ptbh": "平台编号即乐企ID",
    "sqlx": "申请类型0下载1退回",
    "sqed": "申请额度",
    "ywlsh": "使用单位id+直连单位id+32位随机生成数"
}
```

##### 返回参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | returncode | 返回码 | varchar | 2 | 是 | 00:成功 其它:失败 |
| 2 | returnmsg | 返回信息 | varchar | 2000 | 否 | 错误信息说明 |
| 3 | syqjq | 发票额度使用区间起 | date |  | 否 | 下载发票额度时，有此节点 数电票开票日期在发票额度使用区间（含）时才可以使用.格式:yyyymmdd |
| 4 | syqjz | 发票额度使用区间止 | date |  | 否 | 下载发票额度时，有此节点 数电票开票日期在发票额度使用区间（含）时才可以使用.格式:yyyymmdd |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "XZTHSXED",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "returncode": "00",
        "returnmsg": "成功",
        "syqjq": "发票额度使用区间起",
        "syqjz": "发票额度使用区间止"
      }
    }
  }
}
```

### 调整授信额度有效期

##### 请求参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | xsfnsrsbh | 统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| 2 | sxedsq | 发票额度属期 | varchar | 7 | 是 | 格式:yyyy-MM |

##### 请求示例

```json
{
    "xsfnsrsbh": "统一社会信用代码/纳税人识别号/身份证件号码",
    "sxedsq": "发票额度属期（格式：yyyy-MM）"
}
```

##### 返回参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | returncode | 返回码 | varchar | 2 | 是 | 00:成功 其它:失败 |
| 2 | returnmsg | 返回信息 | varchar | 2000 | 否 | 错误信息说明 |
| 3 | sxedsq | 发票额度属期 | varchar | 7 | 是 | 格式:yyyy-MM |
| 4 | syqjq | 发票额度使用区间起 | date |  | 否 | 下载发票额度时，有此节点 数电票开票日期在发票额度使用区间（含）时才可以使用.格式:yyyymmdd |
| 5 | syqjz | 发票额度使用区间止 | date |  | 否 | 下载发票额度时，有此节点 数电票开票日期在发票额度使用区间（含）时才可以使用.格式:yyyymmdd |

##### 返回示例


```json
{
    "Response": {
        "RequestId": "16位随机数字和字母组合",
        "Data": {
            "returncode": "00",
            "returnmsg": "成功",
            "sxedsq ": "发票额度属期",
            "syqjq ": "发票额度使用区间起",
            "syqjz": "发票额度使用区间止"
        }
    }
}
```

### 查询数电发票上传结果

##### 请求参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | sllsh | 受理流水号 | String | 40 | 是 |  |

##### 请求示例

```json
{
 "sllsh": "受理流水号"
}
```

##### 返回参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | returncode | 返回码 | varchar | 2 | 是 | 00:成功 其它:失败 |
| 2 | returnmsg | 返回信息 | varchar | 2000 | 否 | 错误信息说明 |
| 3 | fphm | 发票号码 | varchar | 20 | 是 |  |
| 4 | status | 上传状态 | varchar | 2 | 是 | 见总说明中「上传状态」 |
| 5 | message | 详细信息 | varchar | 30 | 否 | 详细信息 |
| 6 | Code | 错误码 | varchar | 20 | 否 | 未查询到上传结果会返回固定的Code值 |


##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXQDFPSCJG",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "returncode": "00",
        "returnmsg": "成功",
        "resultList": [
          {
            "fphm": "发票号码1",
            "status": "上传状态",
            "message": "详细信息"
          },
          {
            "fphm": "发票号码2",
            "status": "上传状态",
            "message": "详细信息"
          }
        ]
      }
    }
  }
}
```

### 红字确认单申请

##### 请求参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | lrfsf | 录入方身份 | varchar | 2 | 是 | 0:销方 1:购方 |
| 2 | xsfnsrsbh | 销售方纳税人识别号 | varchar | 20 | 是 |  |
| 3 | xsfmc | 销售方名称 | varchar | 300 | 是 |  |
| 4 | gmfnsrsbh | 购买方纳税人识别号 | varchar | 20 | 否 |  |
| 5 | gmfmc | 购买方名称 | varchar | 300 | 是 |  |
| 6 | lzfpdm | 蓝字发票代码 | varchar | 12 | 否 |  |
| 7 | lzfphm | 蓝字发票号码 | varchar | 20 | 是 |  |
| 8 | sfzzfpbz | 是否纸质发票标志 | varchar | 1 | 是 | Y:纸质发票 N:电子发票 |
| 9 | lzkprq | 蓝字发票开票日期 | datetime |  | 是 | yyyy-MM-dd HH:mm:ss |
| 10 | lzhjje | 蓝字发票合计金额 | number | 18,2 | 是 |  |
| 11 | lzhjse | 蓝字发票合计税额 | number | 18,2 | 是 |  |
| 12 | lzfppzDm | 蓝字发票票种代码 | varchar | 2 | 是 | 见总说明中「蓝字发票票种代码」 |
| 13 | lzfpTdyslxDm | 蓝字发票特定要素类型代码 | varchar | 2 | 否 | 13	拖拉机和联合收割机发票；见总说明中「蓝字发票特定要素类型代码」 |
| 14 | hzcxje | 红字冲销金额 | number | 18,2 | 是 |  |
| 15 | hzcxse | 红字冲销税额 | number | 18,2 | 是 |  |
| 16 | chyyDm | 红字发票冲红原因代码 | varchar | 2 | 是 | 见总说明中「红字发票冲红原因代码」 |
| 17 | lzmxxh | 蓝字发票明细序号 | number | 8 | 是 |  |
| 18 | xh | 序号 | number | 8 | 是 |  |
| 19 | sphfwssflhbbm | 商品和服务税收分类合并编码 | String | 19 | 是 |  |
| 20 | hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 |  |
| 21 | spfwjc | 商品服务简称 | String | 120 | 是 |  |
| 22 | xmmc | 项目名称 | varchar | 600 | 是 |  |
| 23 | ggxh | 规格型号 | varchar | 150 | 否 |  |
| 24 | dw | 单位 | varchar | 300 | 否 | 必须与蓝票“单位”保持一致。 |
| 25 | fpspdj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| 26 | fpspsl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| 27 | je | 金额 | number | 18,2 | 是 |  |
| 28 | sl1 | 税率 | number | 16,6 | 是 |  |
| 29 | se | 税额 | number | 18,2 | 是 |  |


##### 请求示例

```json
{
    "lrfsf": "录入方身份",
    "xsfnsrsbh": "销售方纳税人识别号",
    "xsfmc": "销售方名称",
    "gmfnsrsbh": "购买方纳税人识别号",
    "gmfmc": "购买方名称",
    "lzfpdm": "蓝字发票代码",
    "lzfphm": "蓝字发票号码",
    "sfzzfpbz": "是否纸质发票标志",
    "lzkprq": "蓝字发票开票日期",
    "lzhjje": "蓝字发票合计金额",
    "lzhjse": "蓝字发票合计税额",
    "lzfppzDm": "蓝字发票票种代码",
    "lzfpTdyslxDm": "蓝字发票特定要素类型代码",
    "hzcxje": "红字冲销金额",
    "hzcxse": "红字冲销税额",
    "chyyDm": "红字发票冲红原因代码",
    "hzqrdmxList": [
        {
            "lzmxxh": "蓝字发票明细序号",
            "xh": "序号",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "fpspdj": "单价",
            "fpspsl": "数量",
            "je": "金额",
            "sl1": "税率",
            "se": "税额"
        }
    ]
}
```

##### 返回参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | returncode | 返回码 | varchar | 2 | 是 | 00:成功 其它:失败 |
| 2 | returnmsg | 返回信息 | varchar | 2000 | 否 | 错误信息说明 |
| 3 | hzfpxxqrdbh | 红字确认单编号 | varchar | 20 | 否 |  |
| 4 | uuid | 红字确认单UUID | varchar | 32 | 否 |  |
| 5 | hzqrxxztDm | 红字确认单状态 | varchar | 2 | 否 | 见总说明中「红字确认单状态」 |


##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "QDHZQRDSQ",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "returncode": "00",
        "returnmsg": "成功",
        "hzfpxxqrdbh": "红字确认单编号",
        "uuid": "红字确认单UUID",
        "hzqrxxztDm": "红字确认单状态"
      }
    }
  }
}
```

### 红字确认单确认

##### 请求参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | xsfnsrsbh | 统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| 2 | uuid | 红字确认单UUID | varchar | 32 | 是 |  |
| 3 | hzqrdbh | 红字确认单编号 | varchar | 20 | 是 |  |
| 4 | qrlx | 确认类型 | varchar | 1 | 是 | 见总说明中「确认类型」 |


##### 请求示例

```json
{
  "xsfnsrsbh": "(销售方)统一社会信用代码/纳税人识别号/身份证件号码",
  "uuid": "红字确认单UUID ",
  "hzqrdbh": "红字确认单编号 ",
  "qrlx": "确认类型,Y同意N不同意C撤销"
}
```

##### 返回参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | returncode | 返回码 | varchar | 2 | 是 | 00:成功 其它:失败 |
| 2 | returnmsg | 返回信息 | varchar | 2000 | 否 | 错误信息说明 |
| 3 | qrrq | 确认日期 | datetime |  | 否 | 格式: yyyy-MM-dd HH:mm:ss |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "QDHZQRDQR",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "returncode": "00",
        "returnmsg": "成功",
        "qrrq ": "确认日期"
      }
    }
  }
}
```

### 红字确认单列表

##### 请求参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | yhjslx | 用户角色类型 | varchar | 2 | 是 | 0:销方 1:购方 |
| 2 | xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 条件必录，作为销方，必录 |
| 3 | xsfmc | （销售方）名称 | varchar | 300 | 否 | 条件必录，作为销方，必录 |
| 4 | gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 | 条件必录，作为购方，必录 |
| 5 | gmfmc | （购买方）名称 | varchar | 300 | 否 | 条件必录，作为购方，必录 |
| 6 | lrfsf | 录入方身份 | varchar | 2 | 否 | 0:销方 1:购方 |
| 7 | lrrqq | 录入日期起 | date | 20 | 否 | yyyy-MM-dd |
| 8 | lrrqz | 录入日期止 | date | 20 | 否 | yyyy-MM-dd |
| 9 | lzfpdm | 蓝字发票代码 | varchar | 12 | 否 |  |
| 10 | lzfphm | 蓝字发票号码 | varchar | 20 | 否 |  |
| 11 | hzfpxxqrdbh | 红字确认单编号 | varchar | 20 | 否 |  |
| 12 | hzqrxxztDm | 红字确认信息状态代码 | varchar | 2 | 否 | 见总说明中「红字确认信息状态代码」 |
| 13 | fppzDm | 发票票种代码 | varchar | 2 | 否 | 见总说明中「发票票种代码」 |
| 14 | pageNumber | 页码 | number | 10 | 否 |  |
| 15 | pageSize | 每页数量 | number | 10 | 否 |  |


##### 请求示例

```json
{
    "yhjslx": "用户角色类型",
    "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
    "xsfmc": "（销售方）名称",
    "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
    "gmfmc": "（购买方）名称",
    "lrfsf": "录入方身份0销方1购方",
    "lrrqq": "录入日期起yyyy-MM-dd",
    "lrrqz": "录入日期止yyyy-MM-dd",
    "lzfpdm": "蓝字发票代码",
    "lzfphm": "蓝字发票号码",
    "hzfpxxqrdbh": "红字确认单编号",
    "hzqrxxztDm": "红字确认信息状态代码",
    "fppzDm": "发票票种代码",
    "pageNumber": "页码",
    "pageSize": "每页数量"
}
```

##### 返回参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | returncode | 返回码 | varchar | 2 | 是 | 00:成功 其它:失败 |
| 2 | returnmsg | 返回信息 | varchar | 2000 | 否 | 错误信息说明 |
| 3 | total | 总数量 | varchar | 10 | 是 |  |
| 4 | uuid | 红字确认单UUID | varchar | 32 | 是 |  |
| 5 | hzfpxxqrdbh | 红字发票信息确认单编号 | varchar | 20 | 是 |  |
| 6 | lrfsf | 录入方身份 | varchar | 2 | 是 | 0:销方 1:购方 |
| 7 | xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 |  |
| 8 | xsfmc | （销售方）名称 | varchar | 300 | 是 |  |
| 9 | gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| 10 | gmfmc | （购买方）名称 | varchar | 300 | 是 |  |
| 11 | lzfpdm | 蓝字发票代码 | varchar | 12 | 否 |  |
| 12 | lzfphm | 蓝字发票号码 | varchar | 20 | 否 |  |
| 13 | sfzzfpbz | 是否纸质发票标志 | varchar | 1 | 是 | Y=纸质发票，N=电子发票 |
| 14 | lzkprq | 蓝字发票开票日期 | datetime |  | 否 | yyyy-MM-dd HH:mm:ss |
| 15 | lzhjje | 蓝字发票合计金额 | number | 18,2 | 否 |  |
| 16 | lzhjse | 蓝字发票合计税额 | number | 18,2 | 否 |  |
| 17 | lzfppzDm | 蓝字发票票种代码 | varchar | 2 | 否 | 见总说明中「蓝字发票票种代码」 |
| 18 | lzfpTdyslxDm | 蓝字发票特定要素类型代码 | varchar | 2 | 否 | 13	拖拉机和联合收割机发票；见总说明中「蓝字发票特定要素类型代码」 |
| 19 | hzcxje | 红字冲销金额 | number | 18,2 | 是 |  |
| 20 | hzcxse | 红字冲销税额 | number | 18,2 | 是 |  |
| 21 | hzqrdmxsl | 红字确认单明细数量 | number | 10 | 是 |  |
| 22 | chyyDm | 红字发票冲红原因代码 | varchar | 2 | 是 | 见总说明中「红字发票冲红原因代码」 |
| 23 | hzqrxxztDm | 红字确认信息状态代码 | varchar | 2 | 是 |  |
| 24 | qrrq | 确认日期 | datetime |  | 否 | yyyy-MM-dd HH:mm:ss |
| 25 | ykjhzfpbz | 已开具红字发票标志 | varchar | 1 | 否 | Y:已开具 N:未开具 |
| 26 | hzfphm | 红字发票号码 | varchar | 20 | 否 |  |
| 27 | hzkprq | 红字开票日期 | datetime |  | 是 | yyyy-MM-dd HH:mm:ss |
| 28 | yxbz | 有效标志 | varchar | 1 | 是 | Y:有效 N:无效 |
| 29 | lrrq | 录入日期 | datetime |  | 是 | yyyy-MM-dd HH:mm:ss |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXQDHZQRDLB",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "returncode": "00",
        "returnmsg": "成功",
        "hzqrxxList": {
          "pageNumber": 1,
          "pageSize": 20,
          "total": 1,
          "list": [
            {
              "uuid": "红字确认单UUID",
              "hzfpxxqrdbh": "红字发票信息确认单编号",
              "lrfsf": "录入方身份",
              "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
              "xsfmc": "（销售方）名称",
              "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
              "gmfmc": "（购买方）名称",
              "lzfpdm": "蓝字发票发票代码",
              "lzfphm": "蓝字发票发票号码",
              "sfzzfpbz": "是否纸质发票标志",
              "lzkprq": "蓝字发票开票日期",
              "lzhjje": "蓝字发票合计金额",
              "lzhjse": "蓝字发票合计税额",
              "lzfppzDm": "蓝字发票发票票种代码",
              "lzfpTdyslxDm": "蓝字发票特定要素类型代码",
              "hzcxje": "红字冲销金额",
              "hzcxse": "红字冲销税额",
              "hzqrdmxsl": "红字确认单明细数量",
              "chyyDm": "红字发票冲红原因代码",
              "hzqrxxztDm": "红字确认信息状态代码",
              "qrrq": "确认日期",
              "ykjhzfpbz": "已开具红字发票标志",
              "hzfphm": "红字发票号码",
              "hzkprq": "红字开票日期",
              "yxbz": "有效标志",
              "lrrq": "录入日期"
            }
          ]
        }
      }
    }
  }
}
```

### 红字确认单详情

##### 请求参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | uuid | 红字确认单UUID | varchar | 32 | 是 |  |
| 2 | xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 26 | 是 |  |

##### 请求示例

```json
{
    "uuid": "红字确认单UUID",
    "xsfnsrsbh": "(销售方)统一社会信用代码/纳税人识别号/身份证件号码"
}
```

##### 返回参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | returncode | 返回码 | varchar | 2 | 是 | 00:成功 其它:失败 |
| 2 | returnmsg | 返回信息 | varchar | 2000 | 否 | 错误信息说明 |
| 3 | uuid | 红字确认单UUID | varchar | 32 | 是 |  |
| 4 | hzfpxxqrdbh | 红字发票信息确认单编号 | varchar | 20 | 是 |  |
| 5 | lrfsf | 录入方身份 | varchar | 1 | 是 | 0:销方 1:购方 |
| 6 | xsfnsrsbh | （销售方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 是 |  |
| 7 | xsfmc | （销售方）名称 | varchar | 300 | 是 |  |
| 8 | gmfnsrsbh | （购买方）统一社会信用代码/纳税人识别号/身份证件号码 | varchar | 20 | 否 |  |
| 9 | gmfmc | （购买方）名称 | varchar | 300 | 是 |  |
| 10 | lzfpdm | 蓝字发票代码 | number | 12 | 否 |  |
| 11 | lzfphm | 蓝字发票号码 | number | 20 | 否 |  |
| 12 | sfzzfpbz | 是否纸质发票标志 | varchar | 1 | 是 | Y:纸质发票 N:电子发票 |
| 13 | lzkprq | 蓝字发票开票日期 | datetime |  | 否 | yyyy-MM-dd HH:mm:ss |
| 14 | lzhjje | 蓝字发票合计金额 | number | 18,2 | 否 |  |
| 15 | lzhjse | 蓝字发票合计税额 | number | 18,2 | 否 |  |
| 16 | lzfppzDm | 蓝字发票票种代码 | varchar | 2 | 否 | 见总说明中「蓝字发票票种代码」 |
| 17 | lzfpTdyslxDm | 蓝字发票特定要素类型代码 | varchar | 2 | 否 | 13	拖拉机和联合收割机发票；见总说明中「蓝字发票特定要素类型代码」 |
| 18 | hzcxje | 红字冲销金额 | number | 18,2 | 是 |  |
| 19 | hzcxse | 红字冲销税额 | number | 18,2 | 是 |  |
| 20 | chyyDm | 红字发票冲红原因代码 | varchar | 2 | 是 | 见总说明中「红字发票冲红原因代码」 |
| 21 | hzqrxxztDm | 红字确认单状态 | varchar | 2 | 是 | 见总说明中「红字确认单状态」 |
| 22 | qrrq | 确认日期 | datetime |  | 否 | yyyy-MM-dd HH:mm:ss |
| 23 | ykjhzfpbz | 已开具红字发票标志 | varchar | 1 | 否 | Y:已开具 N:未开具 |
| 24 | hzfphm | 红字发票号码 | String | 20 | 否 |  |
| 25 | hzkprq | 红字开票日期 | datetime |  | 是 | yyyy-MM-dd HH:mm:ss |
| 26 | yxbz | 有效标志 | varchar | 1 | 是 | Y:有效 N:无效 |
| 27 | cezslxDm | 差额征税类型代码 | varchar | 2 | 否 | 见总说明中「差额征税类型代码」 |
| 28 | lrrq | 录入日期 | datetime |  | 是 | yyyy-MM-dd HH:mm:ss |
| 29 | lzmxxh | 蓝字发票明细序号 | number | 8 | 是 |  |
| 30 | xh | 序号 | number | 8 | 是 |  |
| 31 | sphfwssflhbbm | 商品和服务税收分类合并编码 | varchar | 19 | 是 |  |
| 32 | hwhyslwfwmc | 货物或应税劳务、服务名称 | varchar | 300 | 是 |  |
| 33 | spfwjc | 商品服务简称 | varchar | 120 | 是 |  |
| 34 | xmmc | 项目名称 | varchar | 600 | 是 |  |
| 35 | ggxh | 规格型号 | varchar | 150 | 否 |  |
| 36 | dw | 单位 | varchar | 300 | 否 |  |
| 37 | fpspdj | 单价 | varchar | 25 | 否 | 如“数量”栏次非空，则本栏次必须非空 |
| 38 | fpspsl | 数量 | varchar | 25 | 否 | 如“单价”栏次非空，则本栏次必须非空 |
| 39 | je | 金额 | number | 18,2 | 是 |  |
| 40 | sl1 | 税率 | number | 16,6 | 是 |  |
| 41 | se | 税额 | number | 18,2 | 是 |  |


##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXQDHZQRDMX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "returncode": "00",
        "returnmsg": "成功",
        "uuid": "红字确认单UUID",
        "hzfpxxqrdbh": "红字发票信息确认单编号",
        "lrfsf": "录入方身份",
        "xsfnsrsbh": "（销售方）统一社会信用代码/纳税人识别号/身份证件号码",
        "xsfmc": "销售方名称",
        "gmfnsrsbh": "（购买方）统一社会信用代码/纳税人识别号/身份证件号码",
        "gmfmc": "购买方名称",
        "lzfpdm": "蓝字发票代码",
        "lzfphm": "蓝字发票号码",
        "sfzzfpbz": "是否纸质发票标志",
        "lzkprq": "蓝字发票开票日期",
        "lzhjje": "蓝字发票合计金额",
        "lzhjse": "蓝字发票合计税额",
        "lzfppzDm": "蓝字发票票种代码",
        "lzfpTdyslxDm": "蓝字发票特定要素类型代码",
        "hzcxje": "红字冲销金额",
        "hzcxse": "红字冲销税额",
        "chyyDm": "红字发票冲红原因代码",
        "hzqrxxztDm": "红字确认信息状态代码",
        "qrrq": "确认日期",
        "ykjhzfpbz": "已开具红字发票标志",
        "hzfphm": "红字发票号码",
        "hzkprq": "红字开票日期",
        "yxbz": "有效标志",
        "cezslxDm": "差额征税类型代码",
        "lrrq": "录入日期",
        "hzqrxxmxList": [
          {
            "xh": "序号",
            "lzmxxh": "蓝字发票明细序号",
            "sphfwssflhbbm": "商品和服务税收分类合并编码",
            "hwhyslwfwmc": "货物或应税劳务、服务名称",
            "spfwjc": "商品服务简称",
            "xmmc": "项目名称",
            "ggxh": "规格型号",
            "dw": "单位",
            "fpspdj": "单价",
            "fpspsl": "数量",
            "je": "金额",
            "sl1": "税率",
            "se": "税额"
          }
        ]
      }
    }
  }
}
```

### 上传发票汇总确认信息

##### 请求参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | xsfnsrsbh | 销售方纳税人识别号 | varchar | 20 | 是 |  |
| 2 | xsfsjswjgdm | 销售方省级税务机关代码 | varchar | 11 | 是 |  |
| 3 | ywlx | 业务类型 | varchar | 1 | 是 | 0:确认 1:取消 |
| 4 | ptbh | 平台编号 | varchar | 20 | 是 |  |
| 5 | yf | 月份 | varchar | 7 | 是 | 格式:yyyy-MM |
| 6 | lzfpsl | 蓝字发票数量 | number | 10 | 否 | 业务类型为“0”时必填 |
| 7 | lzfpje | 蓝字发票金额 | number | 18,2 | 否 | 业务类型为“0”时必填 |
| 8 | lzfpse | 蓝字发票税额 | number | 18,2 | 否 | 业务类型为“0”时必填 |
| 9 | hzfpsl | 红字发票数量 | number | 10 | 否 | 业务类型为“0”时必填 |
| 10 | hzfpje | 红字发票金额 | number | 18,2 | 否 | 业务类型为“0”时必填 |
| 11 | hzfpse | 红字发票税额 | number | 18,2 | 否 | 业务类型为“0”时必填 |

##### 请求示例

```json
{
    "xsfnsrsbh": "销售方纳税人识别号",
    "xsfsjswjgdm": "销售方省级税务机关代码",
    "ywlx": "业务类型0确认1取消",
    "ptbh": "平台编号",
    "yf": "月份yyyy-MM",
    "lzfpsl": "蓝字发票数量",
    "lzfpje": "蓝字发票金额",
    "lzfpse": "蓝字发票税额",
    "hzfpsl": "红字发票数量",
    "hzfpje": "红字发票金额",
    "hzfpse": "红字发票税额"
}
```

##### 返回参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | returncode | 返回码 | varchar | 2 | 是 | 00:成功 其它:失败 |
| 2 | returnmsg | 返回信息 | varchar | 2000 | 否 | 错误信息说明 |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "SCFPHZQRXX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "returncode": "00",
        "returnmsg": "成功"
      }
    }
  }
}
```

### 查询发票汇总确认结果

##### 请求参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | xsfnsrsbh | 销售方纳税人识别号 | varchar | 20 | 是 |  |
| 2 | xsfsjswjgdm | 销售方省级税务机关代码 | varchar | 11 | 是 |  |
| 3 | ptbh | 平台编号 | varchar | 20 | 否 | 若为空，则查询纳税人在所有平台的开票汇总信息 |
| 4 | yf | 月份 | varchar | 7 | 否 | 格式:yyyy-MM若为空，则查询所有历史月份数据 |

##### 请求示例

```json
{
	"xsfnsrsbh": "销售方纳税人识别号",
	"xsfsjswjgdm": "销售方省级税务机关代码",
	"ptbh": "平台编号",
	"yf": "月份"
}
```

##### 返回参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | returncode | 返回码 | varchar | 2 | 是 | 00:成功 其它:失败 |
| 2 | returnmsg | 返回信息 | varchar | 2000 | 否 | 错误信息说明 |
| 3 | xsfnsrsbh | 销售方纳税人识别号 | varchar | 20 | 是 |  |
| 4 | ptbh | 平台编号 | varchar | 20 | 否 |  |
| 5 | yf | 月份 | varchar | 7 | 否 | 格式:yyyy-MM |
| 6 | lzfpsl | 蓝字发票数量 | number | 10 | 否 |  |
| 7 | lzfpje | 蓝字发票金额 | number | 18,2 | 否 |  |
| 8 | lzfpse | 蓝字发票税额 | number | 18,2 | 否 |  |
| 9 | hzfpsl | 红字发票数量 | number | 10 | 否 |  |
| 10 | hzfpje | 红字发票金额 | number | 18,2 | 否 |  |
| 11 | hzfpse | 红字发票税额 | number | 18,2 | 否 |  |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXFPHZQRXX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "returncode": "00",
        "returnmsg": "成功",
        "xsfnsrsbh": "销售方纳税人识别号",
        "fphzqrxxList": [
          {
            "ptbh": "平台编号",
            "yf": "月份",
            "lzfpsl": "蓝字发票数量",
            "lzfpje": "蓝字发票金额",
            "lzfpse": "蓝字发票税额",
            "hzfpsl": "红字发票数量",
            "hzfpje": "红字发票金额",
            "hzfpse": "红字发票税额"
          },
          {
            "ptbh": "平台编号",
            "yf": "月份",
            "lzfpsl": "蓝字发票数量",
            "lzfpje": "蓝字发票金额",
            "lzfpse": "蓝字发票税额",
            "hzfpsl": "红字发票数量",
            "hzfpje": "红字发票金额",
            "hzfpse": "红字发票税额"
          }
        ]
      }
    }
  }
}
```

### 涉税专业服务相关信息查询

##### 请求参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | wtrtyshxydm | 委托人统一社会信用代码 | varchar | 20 | 是 | 购买方纳税人识别号 |
| 2 | pageNumber | 涉税专业服务协议页码 | number | 8 | 是 |  |
| 3 | pageSize | 涉税专业服务协议每页数量 | number | 8 | 是 | 最大不超过50 |

##### 请求示例

```json
{
	"wtrtyshxydm": "委托人统一社会信用代码",
	"pageNumber": "涉税专业服务协议页码",
	"pageSize": "涉税专业服务协议每页数量"
}
```

##### 返回参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- |
| returncode | 返回码 | varchar | 2 | 是 | 00:成功 其它:失败 |
| returnmsg | 返回信息 | varchar | 2000 | 否 | 错误信息说明 |
| sydwsfwsszyfwqy | 使用单位是否为涉税专业服务企业 | varchar | 1 | 是 | Y:是 N:否 |
| sszyfwjglbDm | 涉税专业服务机构类别代码 | varchar | 2 | 否 | 是否为涉税服务企业为“Y”时返回:；见总说明中「涉税专业服务机构类别代码」 |
| total | 涉税专业服务协议总数量 | number | 8 | 否 |  |
| pageSize | 涉税专业服务协议每页数量 | number | 8 | 是 |  |
| pageNumber | 涉税专业服务协议页码 | number | 8 | 否 |  |
| wtrtyshxydm | 委托人统一社会信用代码 | varchar | 20 | 否 |  |
| wtrmc | 委托人名称 | varchar | 300 | 否 |  |
| wtxyxxcjbh | 委托协议信息采集编号 | varchar | 20 | 否 |  |
| fwxm | 服务项目 | varchar | 200 | 否 | 存在多个时用“，”隔开 |


##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXSSZYFWXGXX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "returncode": "00",
        "returnmsg": "成功",
        "sydwsfwsszyfwqy": "使用单位是否为涉税专业服务企业",
        "sszyfwjglbDm": "涉税专业服务机构类别代码",
        "total": "涉税专业服务协议总数量",
        "pageSize": "涉税专业服务协议每页数量",
        "pageNumber": "涉税专业服务协议页码",
        "sszyfwxyysList": [
          {
            "wtrtyshxydm": "委托人统一社会信用代码",
            "wtrmc": "委托人名称",
            "wtxyxxcjbh": "委托协议信息采集编号",
            "fwxm": "服务项目"
          }
        ]
      }
    }
  }
}
```

### 扣除凭证清单发票数据查询

##### 请求参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | fphm | 发票号码 | varchar | 20 | 是 |  |
| 2 | fpdm | 发票代码 | varchar | 12 | 否 | 税控票必传（数电纸票不传） |
| 3 | kjrq | 开具日期 | date | - | 是 | yyyy-mm-dd |
| 4 | gmfnsrsbh | 购买方纳税人识别号 | varchar | 20 | 是 | 必须为使用单位自身纳税人识别号 |

##### 请求示例

```json
{
	"fphm": "发票号码",
	"fpdm": "发票代码",
	"kjrq": "开具日期",
	"gmfnsrsbh": "购买方纳税人识别号"
}
```

##### 返回参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | returncode | 返回码 | VARCHAR | 2 | 是 | 00:成功； 01:未查询到发票信息 其他失败 |
| 2 | returnmsg | 返回信息 | VARCHAR | 2000 | 否 | 返回码为00时返回“成功” 返回码为01时返回“未查询到发票信息” |
| 3 | fphm | 发票号码 | VARCHAR | 20 | 是 |  |
| 4 | fpdm | 发票代码 | VARCHAR | 12 | 否 |  |
| 5 | tdyslxDm | 特定要素类型代码 | CHAR | 2 | 否 | 13拖拉机和联合收割机发票；见总说明中「特定要素类型代码」 |
| 6 | jshj | 价税合计 | NUMBER | 18,2 | 是 |  |
| 7 | fppzDm | 发票票种代码 | CHAR | 2 | 是 | 见总说明中「发票票种代码」 |
| 8 | sfyytqr | 是否已用途确认 | CHAR | 1 | 否 | 专票、机动车销售统一、航空、铁路发票必须返回“值” Y:是 N:否 |


##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "KCPZQDXGFPSJXXCX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "returncode": "00",
        "returnmsg": "成功",
        "fphm": "发票号码",
        "fpdm": "发票代码",
        "tdyslxDm": "特定要素类型代码",
        "jshj": "价税合计",
        "fppzDm": "发票票种代码",
        "sfyytqr": "是否已用途确认"
      }
    }
  }
}
```

### 原差额征税业务授权信息查询

##### 请求参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | nsrsbh | 纳税人识别号 | varchar | 20 | 是 |  |

##### 请求示例

```json
{
	"nsrsbh": "纳税人识别号"
}
```

##### 返回参数

| **序号** | **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明** |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | returncode | 返回码 | VARCHAR | 2 | 是 | 00:成功； 其他失败 |
| 2 | returnmsg | 返回信息 | VARCHAR | 2000 | 否 |  |
| 3 | sqsj | 授权时间 | DATE | - | 否 | yyyy-MM-dd HH:mm:ss |
| 4 | sqsxsj | 授权失效时间 | DATE | - | 否 | yyyy-MM-dd HH:mm:ss |

##### 返回示例


```json
{
	"Response":{
		"RequestId": "16位随机数字和字母组合",
		"Data":{
		"returncode": "00",
		"returnmsg": "成功",
		"sqsj	": "授权时间",
		"sqsxsj": "授权失效时间"
		}
	}
}

```

### 自然人风险类型查询

农产品收购等反向开票前置校验。

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `sqnsrsbh` | `String` | 否 | 申请查询纳税人识别号 |
| `xsfnsrsbh` | `String` | 否 | 销售方纳税人识别号 |

##### 请求示例

```json
{
  "sqnsrsbh": "发起方纳税人识别号",
  "xsfnsrsbh": "销售方纳税人识别号"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `xsfnsrsbh` | `String` | 否 | 销售方纳税人识别号 |
| `zrrfxlx` | `String` | 否 | 自然人风险类型 |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXZRRFXLX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "xsfnsrsbh": "销售方纳税人识别号",
        "zrrfxlx": "自然人风险类型"
      }
    }
  }
}
```

### 农产品收购企业风险类型查询

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | `String` | 否 | 申请查询纳税人识别号 |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | `String` | 否 | 纳税人识别号 |
| `qyfxlx` | `String` | 否 | 企业风险类型 |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXNCPSGQYFXLX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "nsrsbh": "纳税人识别号",
        "qyfxlx": "企业风险类型"
      }
    }
  }
}
```

### 查询房源信息

不动产销售开票前拉取房源；响应 `data` 为操作结果文案。

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `djxh` | `String` | 否 | 登记序号 |
| `sjswjgdm` | `String` | 否 | 省级税务机关代码 |
| `fdckfxmbh` | `String` | 否 | 房地产开发项目编号 |
| `bdcdwdm` | `String` | 否 | 不动产单位代码 |
| `wqhtbh` | `String` | 否 | 网签合同编号 |

##### 请求示例

```json
{
  "djxh": "登记序号",
  "sjswjgdm": "省级税务机关代码",
  "fdckfxmbh": "房地产开发项目编号",
  "bdcdwdm": "不动产单位代码",
  "wqhtbh": "网签合同编号"
}
```

##### 返回参数

| **数据项标识** | **数据项名称**     | **字段类型** | **长度** | **必须** |
| -------------- | ------------------ | ------------ | -------- | -------- |
| fdckfxmbh      | 房地产开发项目编号 | varchar      | 20       | 是       |
| fdckfxmmc      | 房地产开发项目名称 | varchar      | 300      | 是       |
| fdckfxmdz      | 房地产开发项目地址 | varchar      | 300      | 是       |
| fwzh           | 房屋幢号           | varchar      | 100      | 否       |
| dyh            | 单元号             | varchar      | 300      | 否       |
| lc             | 楼层               | varchar      | 300      | 否       |
| fh             | 房号               | varchar      | 15       | 否       |
| ycjzmj         | 预测建筑面积       | number       | 16,4     | 否       |
| yctnmj         | 预测套内面积       | number       | 16,4     | 否       |
| scjzmj         | 实测建筑面积       | number       | 16,4     | 否       |
| sctnmj         | 实测套内面积       | number       | 16,4     | 否       |
| bdcdwdm        | 不动产单位代码     | varchar      | 28       | 否       |
| wqhtbh         | 网签合同编号       | varchar      | 28       | 否       |
| htje           | 合同金额           | number       | 18,2     | 否       |
| gfrmc          | 购房人名称         | varchar      | 300      | 否       |
| gfrzjlxdm      | 购房人证件类型代码 | varchar      | 300      | 否       |
| gfrzjhm        | 购房人证件号码     | varchar      | 300      | 否       |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXFYXX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "fyxxList": [
				{
					"fdckfxmbh": "房地产开发项目编号",
					"fdckfxmmc": "房地产开发项目名称",
					"fdckfxmdz": "房地产开发项目地址",
					"fwzh": "房屋幢号",
					"dyh": "单元号",
					"lc": "楼层",
					"fh": "房号",
					"ycjzmj": "预测建筑面积",
					"yctnmj": "预测套内面积",
					"scjzmj": "实测建筑面积",
					"sctnmj": "实测套内面积",
					"bdcdwdm": "不动产单位代码",
					"wqhtbh": "网签合同编号",
					"htje": "合同金额",
					"gfrmc": "购房人名称",
					"gfrzjlxdm": "购房人证件类型代码",
					"gfrzjhm": "购房人证件号码"
				}
			]
    }
  }
}
```

### 查询建筑服务信息

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | `String` | 否 | 纳税人识别号 |
| `sjswjgdm` | `String` | 否 | 省级税务机关代码 |
| `xmbh` | `String` | 否 | 项目编号 |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号",
  "sjswjgdm": "省级税务机关代码",
  "xmbh": "项目编号"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| nsrsbh  | 纳税人识别号   | varchar | 20   |
| jzfwfsd | 建筑服务发生地 | varchar | 120  |
| jzxmmc  | 建筑项目名称   | varchar | 80   |
| xmbh    | 项目编号       | varchar | 16   |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXJZFWXX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "nsrsbh": "纳税人识别号",
        "tdzzsxmxxList": [
          {
            "jzfwfsd": "建筑服务发生地",
            "jzxmmc": "建筑项目名称",
            "xmbh": "项目编号"
          }
        ]
      }
    }
  }
}
```

### 跨区域涉税事项单条查询

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `kqysssxbyglbh` | `String` | 否 | 跨区域涉税事项报验管理编号 |

##### 请求示例

```json
{
  "kqysssxbyglbh": "跨区域涉税事项报验管理编号"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `kqysssxbyglbh` | `String` | 否 | 跨区域涉税事项报验管理编号 |
| `gcxmmc` | `String` | 否 | 工程项目名称 |
| `kqyjyxzqh` | `String` | 否 | 跨区域经营行政区划 |
| `kqyjyxzjd` | `String` | 否 | 跨区域经营乡镇街道 |
| `kqyjydz` | `String` | 否 | 跨区域经营地址 |
| `kqysssxyxqq` | `String` | 否 | 跨区域涉税事项有效期起 |
| `kqysssxyxqz` | `String` | 否 | 跨区域涉税事项有效期止 |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "KQYSSSJDBCX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "kqysssxbyglbh": "跨区域涉税事项报验管理编号",
        "gcxmmc": "工程项目名称",
        "kqyjyxzqh": "跨区域经营行政区划",
        "kqyjyxzjd": "跨区域经营乡镇街道",
        "kqyjydz": "跨区域经营地址",
        "kqysssxyxqq": "跨区域涉税事项有效期起",
        "kqysssxyxqz": "跨区域涉税事项有效期止"
      }
    }
  }
}
```

### 查询金银首饰经营企业资格

`response.data.data` 为 `Boolean`，表示是否为金银首饰经营企业。

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | `String` | 否 | 纳税人识别号 |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| **数据项标识** | **数据项名称**       | **字段类型** | **长度** | **必须** | **说明**                              |
| -------------- | -------------------- | ------------ | -------- | -------- | ------------------------------------- |
| nsrsbh         | 纳税人识别号         | varchar      | 20       | 是       |                                       |
| sfjyssjyqy     | 是否金银首饰经营企业 | char         | 1        | 是       | Y：是 N：否                           |
| yxqq           | 有效期起             | date         | -        | 否       | yyyy-MM-dd 是金银首饰经营企业时返回。 |
| yxqz           | 有效期止             | date         | -        | 否       | yyyy-MM-dd 是金银首饰经营企业时返回   |

##### 返回示例


```json
{
    "ywqqlsh": "业务请求流水号",
    "ywlx": "CXJYSSJYQYZG",
    "response": {
        "requestId": "请求追踪号",
        "data": {
            "success": true,
            "code": 200,
            "reasonPhrase": "OK",
            "data": {
                "nsrsbh": "纳税人识别号",
                "sfjyssjyqy": "是否金银首饰经营企业",
                "yxqq": "有效期起",
                "yxqz": "有效期止"
            }
        }
    }
}
```

### 查询购方是否为试点地区企业

金银首饰零售试点地区校验；`response.data.data` 为 `Boolean`。

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | `String` | 否 | 纳税人识别号 |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| **数据项标识** | **数据项名称**     | **字段类型** | **长度** | **必须** | **说明**   |
| -------------- | ------------------ | ------------ | -------- | -------- | ---------- |
| nsrsbh         | 纳税人识别号       | varchar      | 20       | 是       |            |
| sfcz           | 是否存在           | char         | 1        | 是       | Y：是N：否 |
| sfwsddqqy      | 是否为试点地区企业 | char         | 1        | 是       | Y：是N：否 |

##### 返回示例


```json
{
    "ywqqlsh": "业务请求流水号",
    "ywlx": "CXGFSFWSDDQQY",
    "response": {
        "requestId": "请求追踪号",
        "data": {
            "success": true,
            "code": 200,
            "reasonPhrase": "OK",
            "data": {
                "nsrsbh": "纳税人识别号",
                "sfcz": "是否存在",
                "sfwsddqqy": "是否为试点地区企业"
            }
        }
    }
}
```

### 查询机动车合格证信息

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | `String` | 否 | 纳税人识别号 |
| `clsbdh` | `String` | 否 | 车辆识别代号 |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号",
  "clsbdh": "车辆识别代号"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `clsbdh` | `String` | 否 | 车辆识别代号 |
| `hgzztDm` | `String` | 否 | 合格证状态代码 |
| `kkjjdcfpbz` | `String` | 否 | 合格证可开具机动车发票标志 |
| `bkkjjdcfpyydm` | `String` | 否 | 不可开具机动车发票原因代码 |
| `bkkjjdcfpyyms` | `String` | 否 | 不可开具机动车发票原因描述 |
| `cpxh1` | `String` | 否 | 厂牌型号 |
| `hgzbh` | `String` | 否 | 合格证编号 |
| `jkzmsh` | `String` | 否 | 进口证明书号 |
| `fdjhm` | `String` | 否 | 发动机号码 |
| `scqymc` | `String` | 否 | 生产企业名称 |
| `xcrs` | `String` | 否 | 限乘人数 |
| `clzzrq` | `String` | 否 | 车辆制造日期 |
| `jdctzclsbdhuuid` | `String` | 否 | 机动车台账车辆识别代号唯一ID |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXJDCHGZXX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "clsbdh": "车辆识别代号",
        "hgzztDm": "合格证状态代码",
        "kkjjdcfpbz": "合格证可开具机动车发票标志",
        "bkkjjdcfpyydm": "不可开具机动车发票原因代码",
        "bkkjjdcfpyyms": "不可开具机动车发票原因描述",
        "cpxh1": "厂牌型号",
        "hgzbh": "合格证编号",
        "jkzmsh": "进口证明书号",
        "fdjhm": "发动机号码",
        "scqymc": "生产企业名称",
        "xcrs": "限乘人数",
        "clzzrq": "车辆制造日期",
        "jdctzclsbdhuuid": "机动车台账车辆识别代号唯一ID"
      }
    }
  }
}
```

### 机动车合格证锁定解锁

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `ywlsh` | `String` | 否 | 业务流水号 |
| `ywlxDm` | `String` | 否 | 业务类型代码 |
| `fppz` | `String` | 否 | 发票票种 |
| `fphm` | `String` | 否 | 发票号码 |
| `fpkprq` | `String` | 否 | 发票开票日期 |
| `kpr` | `String` | 否 | 开票人 |
| `kprzjhm` | `String` | 否 | 开票人证件号码 |
| `kprzjlx` | `String` | 否 | 开票人证件类型 |
| `gmfzrrbz` | `String` | 否 | 购买方自然人标志 |
| `gmfnsrsbh` | `String` | 否 | 购买方纳税人识别号 |
| `gmfmc` | `String` | 否 | 购买方名称 |
| `zrrzjlxDm` | `String` | 否 | （购买方）自然人证件类型 |
| `zrrzjhm` | `String` | 否 | （购买方）自然人证件号码 |
| `zrrgjDm` | `String` | 否 | （购买方）自然人国籍代码 |
| `xsfnsrsbh` | `String` | 否 | 销售方纳税人识别号 |
| `xsfdjxh` | `String` | 否 | 销售方登记序号 |
| `xsfmc` | `String` | 否 | 销售方名称 |
| `ewmid` | `String` | 否 | 刷脸二维码id |
| `fpmxList` | `List` | 否 | 机动车许可证明细列表 |

##### 请求示例

```json
{
  "ywlsh": "业务流水号",
  "ywlxDm": "业务类型代码",
  "fppz": "发票票种",
  "fphm": "发票号码",
  "fpkprq": "发票开票日期",
  "kpr": "开票人",
  "kprzjhm": "开票人证件号码",
  "kprzjlx": "开票人证件类型",
  "gmfzrrbz": "购买方自然人标志",
  "gmfnsrsbh": "购买方纳税人识别号",
  "gmfmc": "购买方名称",
  "zrrzjlxDm": "（购买方）自然人证件类型",
  "zrrzjhm": "（购买方）自然人证件号码",
  "zrrgjDm": "（购买方）自然人国籍代码",
  "xsfnsrsbh": "销售方纳税人识别号",
  "xsfdjxh": "销售方登记序号",
  "xsfmc": "销售方名称",
  "ewmid": "刷脸二维码id",
  "fpmxList": [
    {
      "jdctzclsbdhuuid": "机动车台账车辆识别代号唯一ID",
      "clsbdh": "车辆识别代号",
      "dj": "单价",
      "bhsje": "不含税金额"
    }
  ]
}
```

##### 返回参数

业务数据在 `response.data.data`。

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明**                                                     |
| -------------- | -------------- | ------------ | -------- | -------- | ------------------------------------------------------------ |
| ewmlx          | 二维码类型     | char         | 1        | 否       | 0：税务app二维码1：个税app二维码仅当触发需要刷脸时返回，当前仅支持税务app二维码，暂不支持个税app二维码 |
| ewm            | 二维码         | varchar      | 100      | 否       | 仅当触发需要刷脸时返回                                       |
| ewmid          | 二维码ID       | varchar      | 100      | 否       | 仅当触发需要刷脸时返回                                       |
| ewmyxq         | 二维码有效期   | int          | 5        | 否       | 仅当触发需要刷脸时返回，单位：秒                             |
| clsbdh         | 车辆识别代号   | varchar      | 60       | 是       | 车辆识别代号与车架号码同时存在时，返回车辆识别代号           |
| zzhjkrq        | 制造或进口日期 | Date         | -        | 否       | yyyy-MM-dd。当ywlxDm为01且锁定成功时，不为空。               |
| czjg           | 操作结果       | varchar      | 2        | 是       | Y：成功N：失败                                               |
| czjgms         | 操作结果描述   | varchar      | 255      | 否       | 操作结果描述信息                                             |

##### 返回示例

成功返回：


```json
{
    "ywqqlsh": "业务请求流水号",
    "ywlx": "JDCHGZSDJS",
    "response": {
        "requestId": "请求追踪号",
        "data": {
            "success": true,
            "code": 200,
            "reasonPhrase": "OK",
            "data": {
                "czjgList": [
                    {
                        "clsbdh": "车辆识别代号",
                        "czjg": "操作结果",
                        "czjgms": "操作结果描述",
                        "zzhjkrq": "制造或进口日期"
                    }
                ]
            }
        }
    }
}
```

刷脸返回：

```json
{
    "ywqqlsh": "业务请求流水号",
    "ywlx": "JDCHGZSDJS",
    "response": {
        "requestId": "请求追踪号",
        "data": {
            "success": true,
            "code": 200,
            "reasonPhrase": "OK",
            "data": {
                "ewmList": [
                    {
                        "ewmlx": "二维码类型",
                        "ewm": "二维码",
                        "ewmid": "二维码id",
                        "ewmyxq": "二维码有效期"
                    }
                ]
            }
        }
    }
}
```

### 跨区域涉税事项批量查询

从乐企拉取并落库；`response.data.data` 为是否同步成功（`Boolean`）。

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `htdfnsrsbh` | `String` | 否 | 合同对方纳税人识别号 |
| `htdfnsrmc` | `String` | 否 | 合同对方纳税人名称 |
| `sjkqyjyxzqh` | `String` | 否 | 省级跨区域经营行政区划 |
| `sjkqyjyxzqh1` | `String` | 否 | 市级跨区域经营行政区划 |
| `qjkqyjyxzqh` | `String` | 否 | 区级跨区域经营行政区划 |
| `kqysssxyxqq` | `String` | 否 | 跨区域涉税事项有效期起 |
| `kqysssxyxqz` | `String` | 否 | 跨区域涉税事项有效期止 |
| `bgkjqxq` | `String` | 否 | 报告开具期限起 |
| `bgkjqxz` | `String` | 否 | 报告开具期限止 |
| `gcxmmc` | `String` | 否 | 工程项目名称 |
| `pageNumber` | `Integer` | 否 | 页码 |
| `pageSize` | `Integer` | 否 | 每页数量 |

##### 请求示例

```json
{
  "htdfnsrsbh": "合同对方纳税人识别号",
  "htdfnsrmc": "合同对方纳税人名称",
  "sjkqyjyxzqh": "省级跨区域经营行政区划",
  "sjkqyjyxzqh1": "市级跨区域经营行政区划",
  "qjkqyjyxzqh": "区级跨区域经营行政区划",
  "kqysssxyxqq": "跨区域涉税事项有效期起",
  "kqysssxyxqz": "跨区域涉税事项有效期止",
  "bgkjqxq": "报告开具期限起",
  "bgkjqxz": "报告开具期限止",
  "gcxmmc": "工程项目名称",
  "pageNumber": 0,
  "pageSize": 0
}
```

##### 返回参数

业务数据在 `response.data.data`。

| **数据项标识** | **数据项名称**             | **字段类型** | **长度** | **必须** | **说明**   |
| -------------- | -------------------------- | ------------ | -------- | -------- | ---------- |
| total          | 总数量                     | varchar      | 8        | 是       |            |
| pageNumber     | 页码                       | varchar      | 8        | 是       |            |
| kqysssxbyglbh  | 跨区域涉税事项报验管理编号 | varchar      | 50       | 是       |            |
| gcxmmc         | 工程项目名称               | varchar      | 300      | 否       |            |
| kqyjyxzqh      | 跨区域经营行政区划         | varchar      | 200      | 是       |            |
| kqyjyxzjd      | 跨区域经营乡镇街道         | varchar      | 300      | 否       |            |
| kqyjydz        | 跨区域经营地址             | varchar      | 300      | 是       |            |
| kqysssxyxqq    | 跨区域涉税事项有效期起     | date         | -        | 是       | yyyy-MM-dd |
| kqysssxyxqz    | 跨区域涉税事项有效期止     | date         | -        | 是       | yyyy-MM-dd |

##### 返回示例


```json
{
    "ywqqlsh": "业务请求流水号",
    "ywlx": "KQYSSSJPLCX",
    "response": {
        "requestId": "请求追踪号",
        "data": {
            "success": true,
            "code": 200,
            "reasonPhrase": "OK",
            "data": {
                "total": "总数量",
                "pageNumber": "页码",
                "kqysssxsjList": [
                    {
                        "kqysssxbyglbh": "跨区域涉税事项报验管理编号",
                        "gcxmmc": "工程项目名称",
                        "kqyjyxzqh": "跨区域经营行政区划",
                        "kqyjyxzjd": "跨区域经营乡镇街道",
                        "kqyjydz": "跨区域经营地址",
                        "kqysssxyxqq": "跨区域涉税事项有效期起",
                        "kqysssxyxqz": "跨区域涉税事项有效期止"
                    }
                ]
            }
        }
    }
}
```

### 铁路电子客票发票概要信息查询

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `xsfnsrsbh` | `String` | 否 | （销售方）纳税人识别号/统一社会信用代码（局端查询参数） |
| `djxh` | `String` | 否 | 登记序号 |
| `qssj` | `String` | 否 | 起始时间,格式:yyyy-MM-dd HH:mm:ss |
| `zzsj` | `String` | 否 | 终止时间,格式:yyyy-MM-dd HH:mm:ss |

##### 请求示例

```json
{
  "xsfnsrsbh": "（销售方）纳税人识别号/统一社会信用代码（局端查询参数）",
  "djxh": "登记序号",
  "qssj": "起始时间",
  "zzsj": "终止时间"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| **数据项标识** | **数据项名称**                        | **字段类型** | **长度** | **必须** | **说明**                                       |
| -------------- | ------------------------------------- | ------------ | -------- | -------- | ---------------------------------------------- |
| xsfnsrsbh      | (销售方)纳税人识别号/统一社会信用代码 | varchar      | 20       | 是       |                                                |
| cljg           | 处理结果                              | gzip         |          | 否       | gzip压缩(base64)。当returncode为00时返回该节点 |
|                |                                       |              |          |          |                                                |
| fphm           | 发票号码                              | varchar      | 20       | 是       |                                                |
| kprq           | 开票日期                              | datetime     |          | 是       | 格式：yyyy-MM-dd HH:mm:ss                      |
| hjje           | 合计金额                              | number       | 18,2     | 是       |                                                |
| fpbz           | 发票标志                              | varchar      | 1        | 是       | 0-蓝票 1-红票                                  |

##### 返回示例


```json
{
    "ywqqlsh": "业务请求流水号",
    "ywlx": "CXFPGYXX",
    "response": {
        "requestId": "请求追踪号",
        "data": {
            "success": true,
            "code": 200,
            "reasonPhrase": "OK",
            "data": {
                "xsfnsrsbh": "(销售方)纳税人识别号/统一社会信用代码",
                "cljg": "处理结果，包含fphm、kprq、hjje、fpbz"
            }
        }
    }
}
```

### 查询成品油可用税收分类编码

成品油开票前校验可用税目编码。

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | `String` | 否 | 纳税人识别号 |
| `sjc` | `String` | 否 | 查询时间戳 |
| `sjswjgdm` | `String` | 否 | 纳税人所在省级税务机关代码 |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号",
  "sjc": "查询时间戳",
  "sjswjgdm": "纳税人所在省级税务机关代码"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** |
| -------------- | -------------- | ------------ | -------- | -------- |
| count          | 总数量         | number       | 10       | 是       |
| spbm           | 商品编码       | varchar      | 19       | 是       |
| spmc           | 商品名称       | varchar      | 300      | 是       |
| spjc           | 商品简称       | varchar      | 120      | 是       |
| zspmdm         | 征收品目代码   | varchar      | 9        | 是       |
| zspmmc         | 征收品目名称   | varchar      | 120      | 是       |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "CXCPYKC",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "count": "税收分类编码数量",
        "resultList": [
          {
            "spbm": "商品编码",
            "spmc": "商品名称",
            "spjc": "商品简称",
            "zspmdm": "征收品目代码",
            "zspmmc": "征收品目名称"
          }
        ]
      }
    }
  }
}
```

### 查询成品油库存

从乐企同步成品油库存至本地；`response.data.data` 为操作结果文案。

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | `String` | 是 | 纳税人识别号 |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| **数据项标识** | **数据项名称**         | **字段类型** | **长度** | **必须** | **说明**                    |
| -------------- | ---------------------- | ------------ | -------- | -------- | --------------------------- |
| spmc           | 商品名称               | varchar      | 300      | 是       |                             |
| spbm           | 商品编码               | varchar      | 19       | 是       |                             |
| cpyzkc         | 成品油总库存           | number       | 16,8     | 是       |                             |
| ksycpykc       | 可使用成品油库存       | number       | 16,8     | 是       |                             |
| yxzcpykc       | 已下载成品油库存       | number       | 16,8     | 是       |                             |
| yxzwsycpykc    | 已下载未使用成品油库存 | number       | 16,8     | 是       |                             |
| sdbz           | 锁定标志               | varchar      | 1        | 是       | Y：库存已锁定 N：库存未锁定 |

##### 返回示例


```json
{
    "ywqqlsh": "业务请求流水号",
    "ywlx": "CXCPYKYSSFLBM",
    "response": {
        "requestId": "请求追踪号",
        "data": {
            "success": true,
            "code": 200,
            "reasonPhrase": "OK",
            "data": {
                "resultList": [
                    {
                        "spmc": "商品名称",
                        "spbm": "商品编码",
                        "cpyzkc": "成品油总库存",
                        "ksycpykc": "可使用成品油库存",
                        "yxzcpykc": "已下载成品油库存",
                        "yxzwsycpykc": "已下载未使用成品油库存",
                        "sdbz": "锁定标志"
                    }
                ]
            }
        }
    }
}
```

### 下载/退回成品油库存

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | `String` | 是 | 纳税人识别号 |
| `sqlx` | `String` | 是 | 操作类型，0下载 1退回 |
| `spbm` | `String` | 是 | 商品编码 |
| `sl` | `BigDecimal` | 是 | 申请成品油库存数量，单位吨 |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号",
  "sqlx": "操作类型",
  "spbm": "商品编码",
  "sl": 0
}
```

##### 返回参数

业务数据在 `response.data.data`。

见总册响应说明。

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "XZHTHCPYKC",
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

### 批量白酒商品信息下载申请

`response.data.data` 为批次流水号 `pclsh`，供 `PLBJSPXXXZSQFK` 轮询。

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `nsrsbh` | `String` | 否 | 纳税人识别号 |
| `sssjq` | `String` | 否 | 上市时间起，格式 yyyy-MM-dd |
| `sssjz` | `String` | 否 | 上市时间止，格式 yyyy-MM-dd |

##### 请求示例

```json
{
  "nsrsbh": "纳税人识别号",
  "sssjq": "上市时间起",
  "sssjz": "上市时间止"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明**                     |
| -------------- | -------------- | ------------ | -------- | -------- | ---------------------------- |
| pclsh          | 批次流水号     | String       | 32       | 否       | 返回码不是00：成功时，不返回 |

##### 返回示例


```json
{
    "ywqqlsh": "业务请求流水号",
    "ywlx": "PLBJSPXXXZSQ",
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

### 批量白酒商品信息下载申请反馈

##### 请求参数

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明**                                                     |
| -------------- | -------------- | ------------ | -------- | -------- | ------------------------------------------------------------ |
| pclsh          | 批次流水号     | String       | 32       | 是       |                                                              |
| packageno      | 包号           | String       | 5        | 是       | 数据包号，当数据量过大时会进行分包处理；新的流水号初次调用接口时包号为1，后续请求包号在返回参数总包数范围内顺序增加 |

##### 请求示例

```json
{
    "nsrsbh": "纳税人识别号",
    "pclsh": "批次流水号",
    "packageno": 1
}
```

##### 返回参数

业务数据在 `response.data.data`。

| **数据项标识** | **数据项名称** | **字段类型** | **长度** | **必须** | **说明**                                        |
| -------------- | -------------- | ------------ | -------- | -------- | ----------------------------------------------- |
| packagecount   | 总包数         | String       | 5        | 是       | 当前批次流水号下的总包数                        |
| nsrsbh         | 纳税人识别号   | String       | 20       | 是       | 纳税人识别号/社会信用代码                       |
| cljg           | 处理结果       | String       | 1        | 是       | 1：成功 2：不存在符合条件的数据3：失败          |
| sjl            | 数据流         | String       |          | 否       | 压缩包文件流（gzip+base64），原始数据为json报文 |

数据流内容格式：

| **数据项名称**             | **数据项标识符** | **是否可空** | **字段类型** | **字段长度** | **备注**                      |
| -------------------------- | ---------------- | ------------ | ------------ | ------------ | ----------------------------- |
| 生产企业社会信用代码       | scqyshxydm       | N            | VARCHAR      | 20           | 统一社会信用代码/纳税人识别号 |
| 生产企业名称               | scqymc           | N            | VARCHAR      | 300          |                               |
| 商品条码                   | sptm             | Y            | VARCHAR      | 14           |                               |
| 商品和服务税收分类合并编码 | sphfwssflhbbm    | N            | CHAR         | 19           | 白酒产品编码                  |
| 商品名称                   | spmc             | Y            | VARCHAR      | 300          |                               |
| 规格型号                   | ggxh             | Y            | VARCHAR      | 150          |                               |
| 单位                       | dw               | Y            | VARCHAR      | 300          |                               |
| 净含量                     | jhl              | Y            | VARCHAR      | 50           |                               |
| 品牌名称                   | ppmc             | Y            | VARCHAR      | 300          |                               |
| 上市时间                   | sssj             | Y            | VARCHAR      | 10           | yyyy-MM-dd                    |
| 生效日期                   | sxrq             | N            | VARCHAR      | 10           | yyyy-MM-dd                    |
| 外包装商品条码             | wbzsptm          | Y            | VARCHAR      | 14           |                               |
| 商品状态代码               | spztDm           | N            | CHAR         | 2            |                               |
| 规格型号明细               | ggxhmx           | Y            | VARCHAR      | 500          |                               |
| 数量                       | sl               | Y            | NUMBER       | 18,6         |                               |
| 酒精度                     | jjd              | Y            | VARCHAR      | 50           |                               |

##### 返回示例


```json
{
    "ywqqlsh": "业务请求流水号",
    "ywlx": "PLBJSPXXXZSQFK",
    "response": {
        "requestId": "请求追踪号",
        "data": {
            "success": true,
            "code": 200,
            "reasonPhrase": "OK",
            "data": {
                "packagecount": "总包数",
                "nsrsbh": "纳税人识别号",
                "cljg": "处理结果",
                "sjl": {
                    "scqyshxydm": "生产企业社会信用代码",
                    "scqymc": "生产企业名称",
                    "sptm": "商品条码",
                    "sphfwssflhbbm": "商品和服务税收分类合并编码",
                    "spmc": "商品名称",
                    "ggxh": "规格型号",
                    "dw": "单位",
                    "jhl": "净含量",
                    "ppmc": "品牌名称",
                    "sssj": "上市时间",
                    "sxrq": "生效日期",
                    "wbzsptm": "外包装商品条码",
                    "spztDm": "商品状态代码",
                    "ggxhmx": "规格型号明细",
                    "sl": "数量",
                    "jjd": "酒精度"
                }
            }
        }
    }
}
```

### 自然人卖方限制名单阻断查询

二手车反向开票前置校验。

##### 请求参数

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `xsfmc` | `String` | 否 | 自然人名称 |
| `xsfnsrsbh` | `String` | 否 | 自然人纳税人识别号 |

##### 请求示例

```json
{
  "xsfmc": "自然人名称",
  "xsfnsrsbh": "自然人纳税人识别号"
}
```

##### 返回参数

业务数据在 `response.data.data`。

| 字段 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| `zdbz` | `String` | 否 | 阻断标志 |

##### 返回示例


```json
{
  "ywqqlsh": "业务请求流水号",
  "ywlx": "ZRRMFXZMDZDCX",
  "response": {
    "requestId": "请求追踪号",
    "data": {
      "success": true,
      "code": 200,
      "reasonPhrase": "OK",
      "data": {
        "zdbz": "阻断标志"
      }
    }
  }
}
```
