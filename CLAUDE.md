# AI Drama Studio — AI 短剧制作工作室

完整的短剧制作工作流，由 15 个专业化的 Claude Code 代理协调管理。

## 技术栈

- **视频生成**: liblib.tv API
- **编程语言**: Python 3.8+
- **版本控制**: Git
- **项目结构**: 基于短剧制作工业化流程

## 项目结构

@.claude/docs/directory-structure.md

## 工作流程

@.claude/docs/workflow.md

## 代理协调规则

@.claude/docs/coordination-rules.md

## 协作协议

**用户驱动协作，不是自动执行。**
每个任务遵循：**提问 → 选项 → 决策 → 草案 → 批准**

- 代理必须在写入/编辑文件前询问 "我可以写入 [文件路径] 吗？"
- 代理必须在请求批准前展示草案或摘要
- 多文件更改需要完整更改集的明确批准
- 未经用户指示不提交

See `docs/COLLABORATION.md` for full protocol and examples.

> **第一次使用？** 如果项目没有配置，运行 `/start` 开始引导式入职流程。

## 内容标准

@.claude/docs/content-standards.md

## 上下文管理

@.claude/docs/context-management.md

## Liblib Skill 集成

项目使用 libtv-skill 进行视频/图片生成：

**重要经验教训**（在使用前必读）：
@.claude/skills/libtv-skill/LESSONS_LEARNED.md

**快速参考**：
@.claude/skills/libtv-skill/QUICK_REFERENCE.md

**核心脚本**：
- `create_session.py` — 创建会话/发送消息
- `query_session.py` — 查询进度
- `upload_file.py` — 上传参考图
- `download_results.py` — 下载结果
- `change_project.py` — 切换项目

## 常见陷阱

1. **不要用文本直接生成角色** → 必须先上传参考图，使用 image-to-image
2. **不要忽略用户反馈** → 用户说"画布不存在"要立即询问项目ID
3. **不要分多次发送内容** → 剧本+角色+分镜要一次性发送
4. **不要在错误的项目中操作** → 使用 `--project-id` 参数指定项目
