---
title: "Agent 协作说明"
description: "Cursor Agent 在 kids-maze-adventure 仓内的约定：Godot 4 + GDScript、文档锚点、提交风格、与 LifeOS 的分工。"
tags:
  - 仓库
  - Godot
  - Cursor
lang: zh-CN
updated: "2026-07-01"
category: 仓库
status: stable
related:
  - README.md
  - DESIGN.md
  - docs/demo-v0.md
---

# Agent 协作说明

## 仓库性质

本仓是 **Godot 4 游戏工程**（非 LifeOS 文稿库）。以 **GDScript + 场景** 为主；Markdown 仅策划与协作文档。

## 读文档顺序

1. [docs/demo-v0.md](docs/demo-v0.md) — 当前迭代范围（**未验收前优先实现此文**）
2. [DESIGN.md](DESIGN.md) — 玩法与儿童向硬约束
3. [README.md](README.md) — 环境与目录

儿童禁忌与称呼见 LifeOS `儿童/成长/档案.md`（外部参考，不在本仓复制长文）。

## 技术硬约束

| 项 | 要求 |
| :--- | :--- |
| 引擎 | **Godot 4.3+**，勿混用 Godot 3 API（如 `instance()` → `instantiate()`） |
| 语言 | **GDScript** 优先；逻辑放 `.gd`，少让 Agent 大改 `.tscn` 的 `uid` |
| 维度 | **2D**；首场景 `scenes/main.tscn`（或 README 指定路径） |
| 儿童向 | 零识字 UI、无死亡挫败、见 DESIGN §3 |

## 目录约定（随工程生长）

```text
kids-maze-adventure/
├── project.godot
├── scenes/          # 场景
├── scripts/         # GDScript
├── assets/          # 图、音（sprites, audio）
├── docs/            # 里程碑与实现备忘
├── DESIGN.md
└── README.md
```

## Git 提交

- 风格：`feat:` / `fix:` / `chore:` + 简短英文或中文均可。
- 示例：`feat(player): grid movement with wall collision`
- **勿提交**：`.godot/`、导出目录 `export/`、`build/`（依赖 `.gitignore`）。
- 用户未要求时不要 force push。

## 与 LifeOS 的分工

| 位置 | 内容 |
| :--- | :--- |
| **本仓** | 代码、场景、素材、本仓 `docs/` |
| **LifeOS** | 家庭档案、长期策划链接；可选新增 `儿童/游戏/迷宫-设计.md` 指向本仓 |

不要在 LifeOS 主库存放 `project.godot` 或二进制素材。

## AI 协作提示

- 改关卡逻辑优先 **数据驱动**（JSON / 场景子资源）而非复制粘贴场景。
- 新机制先对照 DESIGN **待决**与 demo-v0 **范围**；超出范围先问用户。
- 手感参数（格大小、移动间隔、提示冷却）须说明「需实机试玩微调」。
