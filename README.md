<p align="center">
  <h1 align="center">AI Drama Studio</h1>
  <p align="center">
    基于 Claude Code 的 AI 短剧制作工作室
    <br />
    完整的短剧制作工作流：从剧本到成片
  </p>
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="MIT License"></a>
  <a href=".claude/agents"><img src="https://img.shields.io/badge/agents-15-blueviolet" alt="15 Agents"></a>
  <a href=".claude/skills"><img src="https://img.shields.io/badge/skills-25-green" alt="25 Skills"></a>
  <a href=".claude/hooks"><img src="https://img.shields.io/badge/hooks-8-orange" alt="8 Hooks"></a>
  <a href="https://docs.anthropic.com/en/docs/claude-code"><img src="https://img.shields.io/badge/built%20for-Claude%20Code-f5f5f5?logo=anthropic" alt="Built for Claude Code"></a>
</p>

---

## 为什么创建这个项目

使用 AI 制作短剧很强大，但单个聊天会话缺乏结构：
- 没有人阻止你跳过角色设计直接生成
- 没有人检查剧本质量
- 没有人确保风格一致性
- 没有统一的文件组织

**AI Drama Studio** 通过给你一个完整的 AI 工作室团队来解决这些问题。你不是只有一个通用助手，而是得到 15 个专业化的 AI 代理，每个负责短剧制作的一个环节。

---

## 包含内容

| 类别 | 数量 | 描述 |
|------|------|------|
| **代理** | 15 | 专业化子代理，覆盖编剧、导演、美术、剪辑、音效、制作等 |
| **技能** | 25 | 斜杠命令，覆盖每个工作流阶段 (`/start`, `/script`, `/character`, `/storyboard`, `/generate`, `/edit`, `/export` 等) |
| **钩子** | 8 | 提交、推送、资源更改时的自动验证 |
| **规则** | 6 | 路径范围的编码/内容标准 |
| **模板** | 15 | 剧本、角色卡、分镜、项目规划等文档模板 |

## 工作室架构

代理按三个层级组织，匹配真实工作室运作：

```
Tier 1 — 总监
  creative-director    technical-director    producer

Tier 2 — 部门负责人
  script-writer        art-director          director
  editor               sound-designer        production-manager

Tier 3 — 专家
  story-editor         character-designer    storyboard-artist
  prompt-engineer      video-generator       colorist
  vfx-artist           composer              qa-specialist
  librarian
```

## 斜杠命令

在 Claude Code 中输入 `/` 访问所有 25 个技能：

**项目初始化**
`/start` `/help` `/project-setup` `/new-project`

**剧本创作**
`/script` `/outline` `/character` `/dialogue` `/script-review`

**前期制作**
`/art-bible` `/character-design` `/storyboard` `/shot-list` `/prompt-plan`

**制作**
`/generate` `/batch-generate` `/generate-scene` `/progress` `/download`

**后期制作**
`/edit` `/color-grade` `/sound-design` `/export` `/render`

**管理**
`/project-status` `/asset-audit` `/consistency-check` `/review` `/retrospective`

## 快速开始

### 前置要求

- [Git](https://git-scm.com/)
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) (`npm install -g @anthropic-ai/claude-code`)
- [liblib.tv 账号](https://www.liblib.tv/) 和 API 密钥
- Python 3.8+ (用于 liblib skill 脚本)

### 安装

1. **克隆或使用模板**:
   ```bash
   git clone https://github.com/YOUR-USERNAME/AI-Drama-Studio.git my-drama
   cd my-drama
   ```

2. **配置 liblib skill**:
   ```bash
   # 将 libtv-skill 链接到项目
   ln -s ~/.claude/skills/libtv-skill .claude/skills/libtv-skill
   ```

3. **配置环境变量**:
   ```bash
   # 创建 .env 文件
   echo "LIBTV_ACCESS_KEY=your_api_key_here" > .env
   ```

4. **打开 Claude Code** 并开始会话:
   ```bash
   claude
   ```

5. **运行 `/start`** — 系统会问你在哪里（没想法、有概念、有剧本、现有项目）并引导你到正确的工作流。

## 项目结构

```
CLAUDE.md                           # 主配置
.claude/
  settings.json                     # 钩子、权限、安全规则
  agents/                           # 15 个代理定义
  skills/                           # 25 个斜杠命令
  hooks/                            # 8 个钩子脚本
  rules/                            # 6 个路径范围规则
  docs/
    workflow-catalog.yaml           # 工作流管道定义
    templates/                      # 15 个文档模板
scripts/                            # liblib 脚本链接
scripts/
  create_session.py                 # 创建会话
  query_session.py                  # 查询进度
  upload_file.py                    # 上传文件
  download_results.py               # 下载结果
  change_project.py                 # 切换项目
projects/                           # 项目目录（gitignored）
  {project-name}/
    script/                         # 剧本
    characters/                     # 角色设计
    storyboard/                     # 分镜
    assets/                         # 资源（参考图等）
    output/                         # 生成的视频
    metadata/                       # 元数据
archive/                            # 项目归档
```

## 工作流程

### 标准短剧制作流程

```
1. 项目初始化
   /new-project → 确定题材、风格、时长

2. 剧本创作
   /outline → 创建故事大纲
   /script → 撰写完整剧本
   /script-review → 剧本评审

3. 角色设计
   /character → 设计角色卡
   /art-bible → 确定美术风格

4. 分镜设计
   /storyboard → 创建分镜脚本
   /shot-list → 生成镜头列表

5. 资源准备
   /prompt-plan → 规划提示词
   upload 参考图 → 上传角色/场景参考

6. 视频生成
   /generate → 生成视频
   /progress → 查询进度
   /download → 下载结果

7. 后期制作
   /edit → 剪辑
   /color-grade → 调色
   /sound-design → 音效/配音

8. 导出
   /export → 导出成片
```

## 设计理念

本项目基于专业短剧制作实践：

- **三幕式结构** — 建立冲突、升级冲突、解决冲突
- **英雄之旅** — 经典叙事框架
- **角色弧光** — 角色成长与变化
- **视觉叙事** — 用画面讲故事，不只靠对白
- **质量第一** — 每个环节都有质量检查

## 定制

这是一个**模板**，不是固定框架。一切都是可定制的：

- **添加/删除代理** — 删除不需要的代理文件，添加新代理
- **编辑代理提示** — 调整代理行为，添加项目特定知识
- **修改技能** — 调整工作流以匹配你的流程
- **添加规则** — 创建新的路径范围规则
- **调整钩子** — 调整验证严格度，添加新检查

## 平台支持

在 **Windows 10** 上使用 Git Bash 测试。所有钩子使用 POSIX 兼容模式，在 macOS 和 Linux 上无需修改即可工作。

## 社区

- **Discussions** — [GitHub Discussions](https://github.com/YOUR-USERNAME/AI-Drama-Studio/discussions) 提问、分享创意
- **Issues** — [Bug 报告和功能请求](https://github.com/YOUR-USERNAME/AI-Drama-Studio/issues)

---

## 许可证

MIT License. See [LICENSE](LICENSE) for details.
