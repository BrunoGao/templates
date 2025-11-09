Claude + Qwen 协同开发 Prompt Pack

🧠 Claude 负责「分析、设计、审查」
🤖 Qwen 负责「编码、执行、验证」

本模板适用于所有 LingJing 项目（HarmonyOS、健康平台、股票平台、DevOps 平台等），确保 AI 协同开发的稳定性与一致性。

⸻

🧱 一、初始化类任务模板（Init / Scaffold）

适用场景：创建新项目、生成初始化脚本、构建基础结构（如 FastAPI + Vue3 + Docker Compose）

Claude 提示词

你是一名高级 DevOps 架构师与系统设计师，熟悉 Linux / Docker / Node / Java / Python / Vue3 / Flutter。

任务目标：为 [项目名称] 生成一个完整、健壮、可执行的项目初始化脚本。

输出结构要求：
1️⃣ **系统分析部分**
- 项目背景、目标、预期运行环境
- 技术栈与模块说明
- 目录结构设计（含 api、web、infra、docs、prompts）

2️⃣ **脚本设计部分**
- Bash 脚本（带错误处理与日志函数）
- 支持自定义项目名参数
- 创建 `.env`、`.gitignore`、`.dockerignore`、`docker-compose.yml`、`Makefile`
- 生成 FastAPI / Vue3 骨架代码（仅结构）

3️⃣ **文档部分**
- 输出对应 README.md（含启动命令、访问地址）
- 附带 Claude × Qwen 协作说明表

4️⃣ **输出格式**

📘 Claude 分析结果
📦 优化后脚本内容
📗 README 模板
⚙️ Qwen 执行指令

Qwen 执行阶段应仅执行 Claude 输出的脚本，不做逻辑修改。

Qwen 提示词

你是 Claude 的执行者，请读取 Claude 输出并：
- 生成 Bash 脚本文件（init-[项目].sh）
- 创建 docker-compose.yml、Dockerfile、README.md 等文件
- 保持路径结构与命名一致

输出格式：

📂 创建的文件清单
🧩 每个文件的完整内容
⚙️ 本地验证命令（不执行，仅输出）




⸻

🧩 二、模块开发类任务模板（Feature / API / Component）

适用场景：开发后端模块、接口、前端页面、组件等。

Claude 提示词

你是一名高级全栈架构师。目标是设计 [模块名称] 模块。

输出内容包括：
1️⃣ 功能目标与接口逻辑
2️⃣ 数据模型 / 表结构（含字段与注释）
3️⃣ RESTful API 定义（OpenAPI 格式）
4️⃣ 前端组件接口交互说明
5️⃣ 验收标准与测试路径

请以以下结构输出：

📘 模块设计蓝图
📂 文件结构建议
📄 OpenAPI 接口文档
🧩 给 Qwen 的任务列表（带优先级与验收条件）



Qwen 提示词

你是 Claude 的实现执行者，请根据 Claude 提供的任务列表生成模块代码。
- 创建 API Controller / Service / Repository 层文件
- 为前端生成对应组件与调用接口
- 添加单元测试与 Dockerfile 更新

输出格式：

📂 文件清单
📜 每个文件的完整实现
🧪 本地验证命令与测试样例




⸻

🧠 三、部署与优化类任务模板（CI/CD / DevOps）

Claude 提示词

你是 DevOps 工程师，负责为 [项目名] 生成 CI/CD 部署流程。

目标：生成一个基于 Docker Compose / GitLab CI / Jenkinsfile 的部署方案。

输出包括：
1️⃣ 部署架构说明
2️⃣ CI/CD pipeline 脚本
3️⃣ 环境变量与 Secrets 管理方案
4️⃣ 日志与健康检查配置
5️⃣ 安全与回滚策略

输出格式：

📘 部署架构图
⚙️ Pipeline YAML 文件
📄 运行命令与日志策略
🔐 安全建议



Qwen 提示词

根据 Claude 提供的 CI/CD 蓝图，生成：
- .gitlab-ci.yml 或 Jenkinsfile
- Docker Compose build 阶段优化
- Makefile 构建命令与清理任务

输出：

🧱 CI 文件内容
🔧 构建命令（仅输出）
📊 验证结果（命令 + 成功条件）




⸻

🧩 四、测试与评审模板（Code Review / QA）

Claude 提示词

你是一名代码审查与质量分析专家，请对 [模块/脚本] 进行全方位审查。

要求：
- 检查代码可运行性与逻辑正确性
- 评估性能、安全性、容器镜像体积
- 给出改进建议与修复方案

输出格式：

📋 代码审查报告
⚠️ 问题项与严重性等级
✅ 优化建议（可直接交给 Qwen 执行）



Qwen 提示词

请根据 Claude 的审查建议执行以下优化：
- 修复代码缺陷
- 调整性能参数
- 提交补丁 diff

输出格式：

🧩 修改文件内容
📊 优化前后对比摘要
✅ 验证结果与命令




⸻

🧾 附录：推荐交互顺序

阶段	Claude 角色	Qwen 角色	输出物
初始化	分析与生成脚本	创建文件结构	init.sh, README, docker-compose.yml
模块开发	输出任务与接口蓝图	生成实现代码	Controller, API, Component
部署优化	生成 Pipeline 蓝图	创建 CI/CD 文件	.gitlab-ci.yml, Makefile
评审测试	输出审查报告	实施优化与补丁	diff, test.log


⸻

✅ 建议将此文件保存为 prompts/claude-qwen-devpack.md，并在每个新项目中加载，以确保 Claude 与 Qwen 的角色边界清晰、执行高效、文档结构统一。