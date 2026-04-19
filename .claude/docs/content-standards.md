# Content Standards

## 剧本标准

- 所有剧本必须使用 Markdown 格式
- 每个剧本必须包含以下部分：
  1. **标题** — 剧名
  2. **一句话梗概** — 30字以内核心梗概
  3. **角色列表** — 出场角色简介
  4. **完整剧本** — 分场剧本
  5. **对白标注** — 角色情绪/动作提示

## 角色设计标准

- 每个角色必须有独立的设计卡
- 必须包含：
  1. **基本信息** — 姓名/年龄/性别
  2. **性格特征** — 3-5个关键词
  3. **外貌描述** — 详细描述
  4. **服装风格** — 服装/配饰
  5. **表情参考** — 常见表情
  6. **参考图** — 至少1张

## 分镜标准

- 每个场景必须有分镜设计
- 必须包含：
  1. **镜号** — 顺序编号
  2. **景别** — 全景/中景/近景/特写
  3. **运镜** — 推/拉/摇/移/跟
  4. **内容描述** — 画面内容
  5. **对白/音效** — 同期内容
  6. **时长** — 预计秒数

## 文件命名规范

```
projects/{project-name}/
├── script/
│   └── {project-name}_script.md           # 剧本
├── characters/
│   └── {character-name}_card.md           # 角色卡
├── storyboard/
│   └── {scene-number}_storyboard.md       # 分镜
├── assets/
│   ├── reference/                         # 参考图
│   │   ├── character_{name}.png
│   │   └── scene_{number}.png
│   └── generated/                         # 生成图
├── output/
│   ├── scene_{number}.mp4                 # 单场视频
│   └── {project-name}_final.mp4           # 成片
└── metadata/
    └── {project-name}_meta.json           # 元数据
```

## 质量标准

| 内容类型 | 质量要求 | 检查点 |
|----------|----------|--------|
| 剧本 | 逻辑连贯、对白自然、节奏紧凑 | script-review |
| 角色 | 形象统一、特征鲜明、符合设定 | consistency-check |
| 分镜 | 镜头流畅、信息清晰、可执行 | storyboard-review |
| 生成视频 | 清晰度达标、风格一致、无瑕疵 | qa-check |
