---
name: project-status
description: 项目状态 - 查看当前项目状态
model: claude-haiku-4-5-20251001
---

# /project-status - 项目状态

## 当前项目状态

### 项目信息
- **项目名称**: {从 active.md 读取}
- **创建时间**: {从 active.md 读取}
- **当前阶段**: {从 active.md 读取}

### 进度概览

| 阶段 | 状态 | 完成度 |
|------|------|--------|
| 剧本创作 | {状态} | {百分比} |
| 角色设计 | {状态} | {百分比} |
| 分镜设计 | {状态} | {百分比} |
| 视频生成 | {状态} | {百分比} |
| 后期制作 | {状态} | {百分比} |

### 文件状态

```
projects/{当前项目}/
├── script/
│   └── {项目名}_script.md         [{存在/缺失}]
├── characters/
│   ├── 角色1_card.md              [{存在/缺失}]
│   └── 角色2_card.md              [{存在/缺失}]
├── storyboard/
│   ├── scene1_storyboard.md       [{存在/缺失}]
│   └── scene2_storyboard.md       [{存在/缺失}]
├── assets/
│   └── reference/                 [{数量} 个参考图]
└── output/
    └── [{数量} 个生成视频]
```

### 待办事项

- [ ] {待办事项1}
- [ ] {待办事项2}
- [ ] {待办事项3}

### 下一步建议

{根据当前状态建议下一步操作}

---

运行以下命令继续工作：
- `/script` - 继续剧本创作
- `/character` - 设计角色
- `/storyboard` - 创建分镜
- `/generate` - 生成视频
- `/edit` - 后期制作
