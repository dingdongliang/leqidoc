#!/usr/bin/env bash
# 把 solid-boot/docs/generated 同步到本站，并改成站内链接。
# 申报分册尚未生成，相关链接改为说明文字，避免点进去 404。
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
SRC="$(cd "$ROOT/../solid-boot/docs/generated" 2>/dev/null && pwd || true)"

if [[ -z "${SRC}" || ! -f "$SRC/乐企开放平台接入总册.md" ]]; then
  echo "找不到 solid-boot/docs/generated，请把两个仓库放在同一级目录后再执行。" >&2
  exit 1
fi

python3 - "$SRC" "$ROOT" <<'PY'
import sys
from pathlib import Path

src = Path(sys.argv[1])
dst = Path(sys.argv[2])

copies = {
    "乐企开放平台接入总册.md": "总册.md",
    "开票接入文档.md": "开票文档.md",
    "用票接入文档.md": "用票文档.md",
    "税务共享通道接入文档.md": "税务共享通道文档.md",
    "swgx.md": "税务共享文档.md",
}

replacements = {
    "总册.md": [
        ("[issue.md](../generated/issue.md)", "[开票文档](开票文档.md)"),
        ("[usage.md](../generated/usage.md)", "[用票文档](用票文档.md)"),
        ("[swgx.md](swgx.md)", "[税务共享文档](税务共享文档.md)"),
        ("(platform-overview.md)", "(总册.md)"),
        ("[platform-overview.md](总册.md)", "[总册](总册.md)"),
        (
            "申报接口字段与示例以 [reference/](../reference/) 各分册为准；公共能力在「乐企申报公共能力」分册，税种专属接口在对应税种分册。",
            "申报接口字段与示例以各税种分册为准。申报分册尚未纳入本站。",
        ),
        ("| **申报** | [reference/](../reference/) | 按税种/能力分册（中文文件名，由 `leqi_ability*` 生成） |",
         "| **申报** | 尚未纳入 | 按税种/能力分册，生成后重新执行同步脚本即可加入 |"),
        ("- 申报公共：[declare-pub.md](../generated/declare-pub.md)\n- 企税月季报：[declare-cit-period.md](../generated/declare-cit-period.md)\n",
         "- 申报：尚未纳入本站\n"),
    ],
    "开票文档.md": [
        ("(../src/platform-overview.md#2-请求信封)", "(总册.md#2-请求信封及发送邮件说明)"),
        ("(../src/platform-overview.md)", "(总册.md)"),
    ],
    "用票文档.md": [
        ("(../src/platform-overview.md#2-请求信封)", "(总册.md#2-请求信封及发送邮件说明)"),
        ("(../src/platform-overview.md)", "(总册.md)"),
    ],
    "税务共享通道文档.md": [
        ("(qdskd-overview.md)", "(税务共享通道文档.md)"),
        ("[qdskd-overview.md](税务共享通道文档.md)", "[本文](税务共享通道文档.md)"),
        ("[issue.md](issue.md)", "[开票文档](开票文档.md)"),
        ("[usage.md](usage.md)", "[用票文档](用票文档.md)"),
        ("[swgx.md](swgx.md)", "[税务共享文档](税务共享文档.md)"),
        ("| **联用认证** |", "| **税务共享文档** |"),
        ("| **申报** | [reference/](../reference/) | 按税种分册；`ywlx` 传乐企官方申报码 |",
         "| **申报** | 尚未纳入 | 按税种分册；`ywlx` 传乐企官方申报码 |"),
    ],
    "税务共享文档.md": [
        ("(platform-overview.md#3-加解密)", "(总册.md#3-加解密)"),
    ],
}

for origin, name in copies.items():
    text = (src / origin).read_text(encoding="utf-8")
    for old, new in replacements[name]:
        if old not in text:
            raise SystemExit(f"{name} 缺少预期片段，生成文档结构变了：{old[:80]}")
        text = text.replace(old, new)
    if name == "总册.md" and text.startswith("## "):
        text = text[1:]
    (dst / name).write_text(text, encoding="utf-8")
    print(f"{origin} -> {name}")
PY
