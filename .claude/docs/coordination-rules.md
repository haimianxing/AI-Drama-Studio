# Agent Coordination Rules

## 代理层级

```
Tier 1 — 总监 (Opus)
  creative-director    creative-producer      technical-director

Tier 2 — 部门负责人 (Sonnet)
  script-writer        art-director           director
  editor               sound-designer         production-manager

Tier 3 — 专家 (Sonnet/Haiku)
  story-editor         character-designer     storyboard-artist
  prompt-engineer      video-generator        colorist
  vfx-artist           composer               qa-specialist
  librarian
```

## 协调规则

1. **垂直委派**: 总监代理委派给部门负责人，负责人委派给专家。复杂决策不要跳级。

2. **水平协商**: 同层代理可以协商，但不能做出跨领域的约束性决策。

3. **冲突解决**: 两个代理不同意时，升级到共同上级。设计冲突升级到 `creative-director`，技术冲突升级到 `technical-director`。

4. **变更传播**: 跨领域的变更由 `production-manager` 协调。

5. **无单方面跨域变更**: 代理未经明确委派不得修改其指定目录之外的文件。

## 模型层级分配

| 层级 | 模型 | 使用场景 |
|------|------|----------|
| **Haiku** | `claude-haiku-4-5-20251001` | 只读状态检查、格式化、简单查询 |
| **Sonnet** | `claude-sonnet-4-6` | 实现、设计撰写、单一系统分析（默认） |
| **Opus** | `claude-opus-4-6` | 多文档综合、高风险决策、跨系统评审 |

## 并行任务协议

当编排技能生成多个独立代理时：

1. 在等待任何结果之前发出所有独立任务调用
2. 在继续进行依赖阶段之前收集所有结果
3. 如果任何代理被阻塞，立即显示
4. 如果某些代理完成而其他代理阻塞，始终生成部分报告
