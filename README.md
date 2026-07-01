---
title: "Kids Maze Adventure"
description: "面向约 5 岁儿童的 Godot 4 走迷宫游戏：寓教于乐、零识字、无挫败死亡。独立代码仓；策划见 DESIGN.md，首版范围见 docs/demo-v0.md。"
tags:
  - 儿童
  - 游戏
  - 迷宫
  - Godot
lang: zh-CN
updated: "2026-07-01"
category: 游戏
status: draft
related:
  - DESIGN.md
  - docs/demo-v0.md
  - AGENTS.md
---

# Kids Maze Adventure

给**马卡龙**（约 5 岁）玩的走迷宫小游戏：练**空间感与路线思考**，不是纯刷分多巴胺。代码与素材在本仓；LifeOS 里 [`儿童/游戏/`](https://github.com/martinforever/LifeOS/tree/main/儿童/游戏) 仅保留策划链接与家庭档案引用。

## 技术栈

| 项 | 约定 |
| :--- | :--- |
| 引擎 | **Godot 4.3+** |
| 语言 | **GDScript**（2D 工作流） |
| 渲染 | 2D 默认；若日后 Web 导出再选 Compatibility |
| 平台 | 首版 **Windows 本机**；结构预留触屏与 Android |

## 快速开始

1. 安装 [Godot 4.3+](https://godotengine.org/download)（Standard 版即可）。
2. 用 Godot **导入**本目录（须已有 `project.godot`；若尚无，见下方「初始化工程」）。
3. 按 **F5** 运行主场景。

### 初始化工程（首次）

在 Godot 中 **New Project** → 路径选 `D:\UGit\kids-maze-adventure` → 勾选 **Version Control → Git**（生成 `.gitignore`）→ 创建后把默认场景存为 `scenes/main.tscn` 并设为 **Main Scene**。

或用本机已安装的 Godot 4 从命令行（路径按实际 exe 修改）：

```powershell
& "C:\Program Files\Godot\Godot_v4.3-stable_win64.exe" --path "D:\UGit\kids-maze-adventure" --editor
```

## 文档索引

| 文件 | 说明 |
| :--- | :--- |
| [DESIGN.md](DESIGN.md) | 玩法、儿童向约束、Godot 实现要点 |
| [docs/demo-v0.md](docs/demo-v0.md) | **首版可玩 demo** 验收清单与范围 |
| [AGENTS.md](AGENTS.md) | Cursor Agent 在本仓协作时的约定 |

## Git 远程（待你创建）

建议在 GitHub 建空仓 `martinforever/kids-maze-adventure`，然后：

```powershell
cd D:\UGit\kids-maze-adventure
git init
git branch -M main
git remote add origin https://github.com/martinforever/kids-maze-adventure.git
```

首笔提交应在 Godot 生成 `project.godot` 与 `.gitignore` 之后进行。

## 与 LifeOS 的关系

- **本仓**：代码、场景、素材、导出物配置。
- **LifeOS**：成长档案、禁忌边界、家庭向策划；可在 `儿童/游戏/` 增加一篇 `迷宫游戏-设计.md` 链到本仓 URL（可选，非阻塞开发）。
