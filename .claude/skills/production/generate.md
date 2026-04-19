---
name: generate
description: 视频生成 - 使用 liblib API 生成视频
model: claude-sonnet-4-6
---

# /generate - 视频生成

## 生成前检查清单

```bash
□ 项目ID已确认
□ 参考图已上传
□ 提示词已准备
□ 技术参数已确认
```

## 标准生成流程

### 步骤1: 上传参考图（必需！）

```bash
upload_file.py /path/to/reference1.png
upload_file.py /path/to/reference2.png
# 记录返回的 OSS URL
```

### 步骤2: 准备生成提示

一次性发送完整信息：

```
=== 剧本 ===
{剧本内容}

=== 角色 ===
{角色设计}
角色1: {描述}
角色2: {描述}

=== 分镜 ===
镜头1: {描述}
镜头2: {描述}
镜头3: {描述}

=== 参考图 ===
角色参考: {oss_url}
场景参考: {oss_url}

=== 技术要求 ===
- 分辨率: 2K
- 比例: 16:9
- 风格: 3D写实
- 数量: {需要生成的数量}
```

### 步骤3: 创建生成会话

```bash
create_session.py "{完整提示内容}" --project-id "你的项目ID"
# 记录返回的 SESSION_ID
```

### 步骤4: 查询进度

```bash
# 首次查询
query_session.py SESSION_ID

# 增量查询（推荐）
query_session.py SESSION_ID --after-seq 0
query_session.py SESSION_ID --after-seq 5
# 每次间隔 8-10 秒
```

### 步骤5: 下载结果

```bash
download_results.py SESSION_ID --output-dir ./projects/{项目名}/output
```

## 常见问题

### Q: 生成过程中断了怎么办？
A: 使用 query_session.py 查询会话状态，结果仍在

### Q: 如何在用户的项目中生成？
A: 使用 --project-id 参数指定项目ID

### Q: 生成的角色不对怎么办？
A: 必须先上传参考图，使用 image-to-image 模式

### Q: 如何批量生成？
A: 在一次会话中发送所有镜头需求，一次性生成

## 质量标准

- 角色必须与参考图一致
- 风格必须统一协调
- 动作必须流畅自然
- 清晰度必须达到要求
