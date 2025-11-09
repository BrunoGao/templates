# LingJing Platform - 项目 README 模板

> 📗 完整的 README.md 内容
> 包括快速开始、架构图、命令说明、常见问题等

---

## 文件说明

- **文件名**: `README.md`
- **位置**: 项目根目录
- **行数**: 426 行
- **用途**: 项目主文档，用户首先阅读的文档

---

## README 完整内容

```markdown
# 🚀 LingJing Platform

一个四合一的微服务模板，集成 **FastAPI + Spring Boot + Vue3 Vben + Flutter Web**，支持 Docker 容器化部署。

## ✨ 特性

- ✅ **多语言后端**: Python FastAPI + Java Spring Boot
- ✅ **现代前端**: Vue3 + Vben Admin 企业级模板
- ✅ **跨平台移动**: Flutter Web 应用
- ✅ **容器化部署**: Docker Compose 一键启动
- ✅ **完整文档**: 架构、部署、API 说明
- ✅ **健康检查**: 每个服务都配置了健康检查
- ✅ **开发友好**: VS Code DevContainer 支持
- ✅ **Makefile 管理**: 一键启动/停止/重启

## 🏗️ 架构

\`\`\`
┌─────────────────────────────────────────┐
│       LingJing Platform (Docker)        │
├─────────────────────────────────────────┤
│                                         │
│  ┌──────────┐  ┌──────────┐           │
│  │FastAPI   │  │SpringBoot│           │
│  │Python    │  │Java      │           │
│  │:8000     │  │:8080     │           │
│  └──────────┘  └──────────┘           │
│       ▲              ▲                  │
│       │              │                  │
│  ┌────┴──────────────┴─────┐          │
│  │ Frontend (Vue3)          │          │
│  │ Vben Admin               │          │
│  │ :80                      │          │
│  └──────────────────────────┘          │
│       ▲                                │
│       │                                │
│  ┌────┴───────────────┐               │
│  │ Flutter Web        │               │
│  │ :8082              │               │
│  └────────────────────┘               │
│                                         │
└─────────────────────────────────────────┘
\`\`\`

## 🚀 快速开始

### 前置要求

- Docker >= 20.10
- Docker Compose >= 2.0
- Git >= 2.0
- 至少 2GB 可用磁盘空间

### 初始化项目

\`\`\`bash
# 下载脚本
curl -O https://raw.githubusercontent.com/lingjing/platform/main/init-lingjing-platform.sh
chmod +x init-lingjing-platform.sh

# 执行初始化 (指定项目名称)
./init-lingjing-platform.sh my-lingjing-project

# 进入项目目录
cd my-lingjing-project
\`\`\`

### 启动服务

\`\`\`bash
# 一键启动所有服务
make up

# 或者使用 docker-compose
docker-compose -f deploy/docker-compose.yml up -d
\`\`\`

### 访问应用

| 服务 | 地址 | 说明 |
|------|------|------|
| **FastAPI** | http://localhost:8000 | Python 后端 API |
| **FastAPI Docs** | http://localhost:8000/docs | Swagger UI |
| **Spring Boot** | http://localhost:8080 | Java 后端 API |
| **Frontend** | http://localhost | Vue3 前端应用 |
| **Flutter Web** | http://localhost:8082 | Flutter Web 应用 |

### 检查服务状态

\`\`\`bash
make health
\`\`\`

输出:
\`\`\`
🏥 检查容器健康状态...

FastAPI:     http://localhost:8000/health
SpringBoot:  http://localhost:8080/api/v1/health
Frontend:    http://localhost
Flutter:     http://localhost:8082

CONTAINER ID   IMAGE              STATUS
abc123...      lingjing-fastapi   Up 2 seconds (healthy)
def456...      lingjing-springb   Up 2 seconds (healthy)
ghi789...      lingjing-frontend  Up 1 second (healthy)
jkl012...      lingjing-flutter   Up 1 second (healthy)
\`\`\`

## 📂 项目结构

\`\`\`
lingjing-platform/
├── backend/
│   ├── fastapi-app/              # Python FastAPI 应用
│   │   ├── app/
│   │   │   ├── main.py           # FastAPI 主文件
│   │   │   ├── api/              # API 路由
│   │   │   ├── models/           # 数据模型
│   │   │   ├── schemas/          # Pydantic Schema
│   │   │   └── db/               # 数据库
│   │   ├── Dockerfile
│   │   ├── requirements.txt
│   │   └── .dockerignore
│   │
│   └── springboot-app/           # Java Spring Boot 应用
│       ├── src/main/
│       │   ├── java/com/lingjing/
│       │   │   ├── Application.java
│       │   │   ├── controller/
│       │   │   ├── service/
│       │   │   └── repository/
│       │   └── resources/
│       │       └── application.yml
│       ├── pom.xml
│       ├── Dockerfile
│       └── .dockerignore
│
├── frontend/
│   └── vben-admin/               # Vue3 Vben Admin 前端
│       ├── src/
│       │   ├── main.js
│       │   ├── App.vue
│       │   ├── components/
│       │   ├── pages/
│       │   └── api/
│       ├── index.html
│       ├── vite.config.js
│       ├── package.json
│       ├── Dockerfile
│       └── .dockerignore
│
├── mobile/
│   └── flutter-app/              # Flutter Web 应用
│       ├── lib/
│       │   └── main.dart
│       ├── pubspec.yaml
│       ├── Dockerfile
│       └── .dockerignore
│
├── deploy/
│   ├── docker-compose.yml        # 开发环境编排配置
│   ├── docker-compose.prod.yml   # 生产环境编排配置
│   └── nginx.conf                # Nginx 反向代理配置
│
├── .devcontainer/
│   └── devcontainer.json         # VS Code 容器配置
│
├── docs/
│   ├── ARCHITECTURE.md           # 架构文档
│   ├── DEPLOYMENT.md             # 部署指南
│   └── API.md                    # API 文档
│
├── prompts/
│   └── claude-qwen-devpack.md    # Claude-Qwen 协作指南
│
├── Makefile                      # 统一管理命令
├── README.md                     # 本文件
└── .env.example                  # 环境变量示例
\`\`\`

## 📝 Makefile 命令

### 开发命令

\`\`\`bash
make up          # 启动开发环境
make down        # 停止容器
make restart     # 重启容器
make logs        # 查看实时日志
make build       # 构建所有镜像
make clean       # 清理容器、镜像和卷
make health      # 检查健康状态
make ps          # 显示运行中的容器
\`\`\`

### 生产命令

\`\`\`bash
make up-prod     # 启动生产环境
make down-prod   # 停止生产环境
\`\`\`

### 快速命令

\`\`\`bash
make dev         # 等同于 make up && make health
make prod        # 等同于 make up-prod
\`\`\`

## 🔧 环境变量配置

复制 \`.env.example\` 为 \`.env\`，自定义配置:

\`\`\`bash
cp .env.example .env
\`\`\`

编辑 \`.env\`:

\`\`\`env
# FastAPI 配置
FASTAPI_WORKERS=4
FASTAPI_RELOAD=true
FASTAPI_LOG_LEVEL=info

# Spring Boot 配置
SPRINGBOOT_PROFILES=dev
SPRINGBOOT_PORT=8080

# 前端配置
VUE_APP_API_BASE_URL=http://localhost:8000

# Docker 镜像版本
PYTHON_VERSION=3.11-slim
JAVA_VERSION=17-jdk-slim
NODE_VERSION=20-alpine

# 时区
TZ=Asia/Shanghai
\`\`\`

## 💻 VS Code 容器开发

### 前置要求

- VS Code
- [Remote - Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) 扩展

### 步骤

1. 打开项目目录
2. 按 \`Cmd+Shift+P\` (Mac) 或 \`Ctrl+Shift+P\` (Linux/Windows)
3. 输入 "Remote-Containers: Reopen in Container"
4. VS Code 将在容器中重新打开项目
5. 自动安装依赖和推荐的扩展

## 📚 文档

- [架构文档](docs/ARCHITECTURE.md) - 详细架构说明
- [部署指南](docs/DEPLOYMENT.md) - 部署与优化指南
- [API 文档](docs/API.md) - RESTful API 文档

## 🤝 Claude × Qwen 协作

本项目支持 Claude 和 Qwen 的高效协作。详见 [prompts/claude-qwen-devpack.md](prompts/claude-qwen-devpack.md)

### 协作流程

| 阶段 | Claude 角色 | Qwen 角色 | 输出物 |
|------|-----------|---------|--------|
| 初始化 | 分析与生成脚本 | 创建文件结构 | init.sh, README, docker-compose.yml |
| 模块开发 | 输出任务与接口蓝图 | 生成实现代码 | Controller, API, Component |
| 部署优化 | 生成 Pipeline 蓝图 | 创建 CI/CD 文件 | .gitlab-ci.yml, Makefile |
| 评审测试 | 输出审查报告 | 实施优化与补丁 | diff, test.log |

## 🐛 常见问题

### Q: 如何修改项目名称？

\`\`\`bash
# 初始化时指定项目名称
./init-lingjing-platform.sh my-custom-project
\`\`\`

### Q: 容器无法启动怎么办？

\`\`\`bash
# 查看详细日志
make logs

# 或针对某个服务
docker logs lingjing-fastapi
docker logs lingjing-springboot
docker logs lingjing-frontend
docker logs lingjing-flutter
\`\`\`

### Q: 端口被占用怎么办？

编辑 \`deploy/docker-compose.yml\`，修改端口映射:

\`\`\`yaml
services:
  fastapi:
    ports:
      - "9000:8000"  # 改为 9000
\`\`\`

### Q: 如何在生产环境部署？

\`\`\`bash
# 使用生产配置启动
make up-prod

# 查看日志
docker-compose -f deploy/docker-compose.prod.yml logs -f

# 停止服务
make down-prod
\`\`\`

### Q: 如何清空所有容器和镜像？

\`\`\`bash
# 警告: 这会删除所有 lingjing 容器和镜像
make clean
\`\`\`

## 🔐 安全建议

1. ✅ 不在镜像中硬编码密钥和密码
2. ✅ 使用 \`.env\` 文件管理敏感信息
3. ✅ 定期更新基础镜像
4. ✅ 使用 Docker 网络隔离容器
5. ✅ 限制容器的 CPU 和内存资源
6. ✅ 定期扫描镜像漏洞

## 📈 性能优化

### 构建优化

- ✅ 使用多阶段构建减少镜像体积
- ✅ 合理排列 Dockerfile 指令，充分利用层缓存
- ✅ 使用 \`.dockerignore\` 减少构建上下文

### 运行优化

- ✅ 配置资源限制 (CPU、内存)
- ✅ 启用容器间网络隔离
- ✅ 使用卷挂载而非文件复制

### 监控

- ✅ 使用 \`docker stats\` 监控资源使用
- ✅ 配置日志驱动避免日志堆积

## 📞 支持

遇到问题？

1. 查看 [部署指南](docs/DEPLOYMENT.md)
2. 检查 [常见问题](#-常见问题)
3. 查看容器日志: \`make logs\`
4. 提交 Issue 或 Discussion

## 📄 许可证

MIT License

## 🙏 致谢

感谢以下开源项目的支持：

- [FastAPI](https://fastapi.tiangolo.com/)
- [Spring Boot](https://spring.io/projects/spring-boot)
- [Vue3](https://vuejs.org/)
- [Vben Admin](https://github.com/vbenjs/vue-vben-admin)
- [Flutter](https://flutter.dev/)
- [Docker](https://www.docker.com/)

---

**提示**: 初次启动可能需要 5-10 分钟来构建镜像，请耐心等待。
\`\`\`

---

## README 模板说明

### 结构设计

1. **项目标题与介绍** (1-2 行)
   - 简洁说明项目目标

2. **特性列表** (8 项)
   - 突出核心优势

3. **架构图** (ASCII)
   - 直观展示系统架构

4. **快速开始** (最重要)
   - 前置要求
   - 初始化步骤
   - 访问地址
   - 状态检查

5. **项目结构** (树形)
   - 清晰的文件组织

6. **命令参考** (分类)
   - 开发命令
   - 生产命令
   - 快速命令

7. **配置指南**
   - 环境变量说明

8. **开发支持**
   - VS Code 容器开发

9. **常见问题**
   - 快速解决常见问题

10. **其他**
    - 安全建议
    - 性能优化
    - 致谢

### 使用建议

- 这是一个**通用模板**，项目初始化脚本会自动生成
- 可根据实际项目需求修改内容
- 保持 README 与实际项目同步更新
- 定期检查并更新链接和说明

---

## 下一步

1. 将此 README 内容复制到生成的 `README.md` 文件
2. 根据实际项目调整内容
3. 用户启动项目后立即看到明确的快速开始指南
