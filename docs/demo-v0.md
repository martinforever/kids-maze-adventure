---
title: "Demo v0 — 首版可玩验收"
description: "Kids Maze Adventure 第一个可玩切片：3 个手绘小迷宫、离散走格、到达出口庆祝、零识字主流程。验收通过后再做存档与提示按钮。"
tags:
  - 里程碑
  - demo
  - Godot
lang: zh-CN
updated: "2026-07-01"
category: 游戏
status: draft
related:
  - ../DESIGN.md
  - ../README.md
---

# Demo v0 — 首版可玩验收

**目标**：验证「Godot 4 + 本仓协作」能产出让马卡龙**愿意玩 3 关**的迷宫，并覆盖核心开发能力。  
**非目标**：程序化生成、音效全集、Android/Web 导出、提示灯泡、存档（可 v0.1 紧跟）。

## 范围

### 必须完成

| # | 项 | 说明 |
| :---: | :--- | :--- |
| 1 | 主场景可 F5 运行 | `scenes/main.tscn` 为 Main Scene |
| 2 | **3 关**手绘迷宫 | 约 5×5～7×7；墙不可穿，有解 |
| 3 | **离散走格**移动 | PC：**方向键**或 **WASD**（先实现一种） |
| 4 | 入口 / 出口 | 视觉区分明显（色块 + 简单图标占位即可） |
| 5 | 过关庆祝 | 简单动画或缩放 + 占位音效可选 |
| 6 | **下一关** | 图标按钮（无文字）；第 3 关后回主菜单或循环 |
| 7 | 主菜单 **开始** | 一个大图标按钮进入第 1 关 |
| 8 | 零识字 | 主流程无中文/英文单词标签 |

### 明确不做（v0）

- 触屏优化（结构勿写死仅键盘即可）
- `user://` 存档与选关解锁
- 提示灯泡、星星收集、迷雾、计时
- 程序化迷宫生成
- 正式美术与 BGM

## 建议节点树（参考）

```text
Main (Node2D)
├── Maze (TileMapLayer 或 Node2D + 静态墙)
├── Player (CharacterBody2D 或 Area2D)
│   └── Sprite2D / ColorRect 占位
├── UI (CanvasLayer)
│   ├── HUD（可选步数，v0 可省略）
│   └── WinOverlay（过关层 + 下一关 TextureButton）
└── GameController (Node) + script/game_controller.gd
```

## 验收清单（家长自测）

- [ ] 本机 F5 无报错跑通 3 关
- [ ] 撞墙不会穿墙，不会卡死
- [ ] 马卡龙能不看字独立完成：开始 → 走到出口 → 下一关
- [ ] 走错死胡同可以自行退回，无吓人失败画面
- [ ] `git clone` 到另一目录，Godot 打开仍可运行（确认未误提交 `.godot/`）

## 通过后 → v0.1 候选

1. `user://save.json` 解锁关卡  
2. 触屏：滑动判方向  
3. 占位恐龙 / 巢穴贴图替换色块  
4. GitHub `origin` 首 push + LifeOS `related` 链到本仓  

## 实现备忘（Agent 用）

- 玩家逻辑格坐标 `(gx, gy)`，移动前 `if not is_wall(gx+dx, gy+dy)` 再 tween 或瞬移对齐格心。
- 过关检测：玩家格 == 出口格 → 发信号 `level_completed`。
- 三关可用三个子场景 `scenes/levels/level_01.tscn` … 或单场景切换 TileMap 数据。
