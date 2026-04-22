<p align="center">
  <h1 align="center">🎬 AI Drama Studio</h1>
  <p align="center">
    <b>AI 短剧自动化制作工作室</b> — 从剧本到成片，一键生成
    <br />
    <sub>15 个专业 AI 代理 × 25 个斜杠命令 × liblib.tv API</sub>
  </p>
</p>

<p align="center">
  <a href="#-成功案例"><img src="https://img.shields.io/badge/demo-视频-success?style=for-the-badge" alt="Demo"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg?style=flat-square" alt="MIT License"></a>
  <a href=".claude/agents"><img src="https://img.shields.io/badge/agents-15-blueviolet?style=flat-square" alt="15 Agents"></a>
  <a href=".claude/skills"><img src="https://img.shields.io/badge/skills-25-green?style=flat-square" alt="25 Skills"></a>
  <a href="https://docs.anthropic.com/en/docs/claude-code"><img src="https://img.shields.io/badge/built%20with-Claude%20Code-f5f5f5?logo=anthropic&style=flat-square" alt="Built for Claude Code"></a>
</p>

<p align="center">
  <a href="https://github.com/haimianxing/AI-Drama-Studio/stargazers"><img src="https://img.shields.io/github/stars/haimianxing/AI-Drama-Studio?style=social" alt="GitHub Stars"></a>
  <a href="https://github.com/haimianxing/AI-Drama-Studio/network/members"><img src="https://img.shields.io/github/forks/haimianxing/AI-Drama-Studio?style=social" alt="GitHub Forks"></a>
</p>

---

> **⭐ 如果这个项目对你有帮助，请给一个 Star！你的支持是我们持续更新的动力！**

---

## ✨ 成功案例

### 🎞️ 生成效果展示

<table>
  <tr>
    <td><img src="assets/showcase/scene_showcase_1.jpg" width="400" alt="AI生成场景1"></td>
    <td><img src="assets/showcase/scene_showcase_2.jpg" width="400" alt="AI生成场景2"></td>
  </tr>
  <tr>
    <td align="center">场景生成效果 #1</td>
    <td align="center">场景生成效果 #2</td>
  </tr>
</table>

### 🎥 演示视频

<a href="https://github.com/haimianxing/AI-Drama-Studio/releases/tag/v1.0.0-demo">
  <img src="https://img.shields.io/badge/📺-观看演示视频-brightgreen?style=for-the-badge" alt="观看演示视频">
</a>

**[🎬 点击下载/观看 AI 短剧生成演示 (7.8MB)](https://github.com/haimianxing/AI-Drama-Studio/releases/tag/v1.0.0-demo)**

*使用 Claude Code + liblib.tv API 自动生成的短剧片段*

---

## 🎯 为什么选择 AI Drama Studio？

| 问题 | AI Drama Studio 解决方案 |
|------|--------------------------|
| 单个聊天会话缺乏结构 | **15 个专业化 AI 代理**，各司其职 |
| 不知道从哪里开始 | **引导式工作流**，从创意到成片 |
| 剧本质量参差不齐 | **多轮质量检查**，确保专业水准 |
| 角色风格不一致 | **统一美术设定**，角色卡管理 |
| 生成进度不可控 | **实时进度追踪**，随时查看状态 |
| 多项目管理混乱 | **标准化项目结构**，文件自动归档 |

---

## 🚀 核心特性

### 🎬 完整工作流覆盖

```
创意构思 → 剧本创作 → 角色设计 → 分镜规划 
    ↓
资源准备 → 视频生成 → 后期制作 → 成片导出
```

### 🤖 15 个专业 AI 代理

**总监层**
- `creative-director` — 创意总监，把控整体方向
- `technical-director` — 技术总监，处理技术问题
- `producer` — 制作人，协调资源进度

**执行层**
- `script-writer` — 编剧，创作剧本对白
- `art-director` — 美术指导，确定视觉风格
- `director` — 导演，把控成片质量
- `editor` — 剪辑师，视频后期合成
- `sound-designer` — 音效师，音频配音处理

**专业层**
- `character-designer` — 角色设计
- `storyboard-artist` — 分镜师
- `prompt-engineer` — 提示词工程师
- `video-generator` — 视频生成
- `qa-specialist` — 质量检查

### ⚡ 25 个斜杠命令

```bash
# 项目管理
/start              # 启动引导式工作流
/new-project        # 创建新项目
/project-status     # 查看项目状态

# 剧本创作
/outline            # 创建故事大纲
/script             # 撰写完整剧本
/dialogue           # 对白优化
/script-review      # 剧本评审

# 前期制作
/character          # 角色设计
/art-bible          # 美术风格指南
/storyboard         # 分镜脚本
/shot-list          # 镜头列表

# 视频生成
/generate           # 生成视频
/batch-generate     # 批量生成
/progress           # 查询进度
/download           # 下载结果

# 后期制作
/edit               # 剪辑
/color-grade        # 调色
/sound-design       # 音效设计
/export             # 导出成片
```

---

## 🛠️ 技术栈

| 组件 | 技术 |
|------|------|
| **AI 引擎** | Claude Code (Opus/Sonnet) |
| **视频生成** | liblib.tv API |
| **编程语言** | Python 3.8+ |
| **版本控制** | Git + Hooks |
| **平台支持** | Windows / macOS / Linux |

---

## 📦 安装使用

### 前置要求

- [Git](https://git-scm.com/)
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code)
- [liblib.tv 账号](https://www.liblib.tv/)

### 快速开始

```bash
# 1. 克隆项目
git clone https://github.com/haimianxing/AI-Drama-Studio.git my-drama
cd my-drama

# 2. 配置 liblib skill
ln -s ~/.claude/skills/libtv-skill .claude/skills/libtv-skill

# 3. 配置 API 密钥
echo "LIBTV_ACCESS_KEY=your_api_key_here" > .env

# 4. 启动 Claude Code
claude

# 5. 运行 /start 开始创作
/start
```

---

## 📂 项目结构

```
AI-Drama-Studio/
├── CLAUDE.md              # 主配置文件
├── assets/
│   └── showcase/          # 成功案例展示
├── .claude/
│   ├── agents/           # 15 个 AI 代理
│   ├── skills/           # 25 个斜杠命令
│   ├── hooks/            # Git 钩子
│   └── docs/             # 文档和模板
├── scripts/              # liblib API 脚本
├── projects/             # 项目目录 (gitignored)
└── archive/              # 项目归档
```

---

## 📊 成片质量保证

| 检查点 | 负责代理 | 检查内容 |
|--------|----------|----------|
| 剧本创作 | script-writer + story-editor | 逻辑连贯 / 对白自然 |
| 前期制作 | art-director + character-designer | 风格统一 / 角色一致 |
| 视频生成 | director + qa-specialist | 清晰度 / 风格匹配 |
| 后期制作 | editor + producer | 剪辑流畅 / 成片完整 |

---

## 🎨 设计理念

基于专业短剧制作实践：

- **三幕式结构** — 建立冲突、升级冲突、解决冲突
- **英雄之旅** — 经典叙事框架
- **角色弧光** — 角色成长与变化
- **视觉叙事** — 用画面讲故事

---

## 🤝 贡献指南

欢迎贡献！请随时提交 Issue 或 Pull Request。

1. Fork 本项目
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启 Pull Request

---

## 📄 开源协议

MIT License - 详见 [LICENSE](LICENSE) 文件

---

## 🌟 致谢

感谢以下项目：

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) - AI 开发环境
- [liblib.tv](https://www.liblib.tv/) - AI 视频生成平台

---

<div align="center">

**如果这个项目对你有帮助，请给一个 ⭐Star⭐ 支持！**

Made with ❤️ by AI Drama Studio

</div>
