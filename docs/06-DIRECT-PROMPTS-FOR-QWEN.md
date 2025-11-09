# 🎯 给 Qwen Code 的直接提示词集合

> 可以直接复制-粘贴给 Qwen Code 的完整提示词
> 无需修改，直接使用即可

---

## 📌 使用方法

1. 选择需要生成的文件类型
2. 复制相应的提示词
3. 粘贴到 Qwen Code
4. 根据验证结果调整

---

## 🔧 提示词 1: 生成初始化脚本

### 提示词（完整版）

```
你是一个专业的 Bash 脚本工程师，拥有深厚的 Shell 脚本、Docker 和系统管理经验。

## 任务

生成 LingJing Platform 项目的初始化脚本，该脚本用于一键初始化四合一微服务项目模板。

## 核心需求

### 脚本规格
- 脚本名称：init-lingjing-platform.sh
- 脚本行数：约 794 行
- 函数数量：15+ 个
- 运行环境：Bash 3.2+ (macOS 兼容)

### 代码质量要求
1. 使用 `set -euo pipefail` 严格模式
2. 包含完整的 error trap 处理：`trap 'log_error "脚本在第 $LINENO 行执行失败"; exit 1' ERR`
3. 所有变量使用引号保护：`"$VAR"`
4. 提供三级日志系统：log_info / log_success / log_warn / log_error
5. 每个函数都要有清晰的中文注释说明其功能、输入、输出

### 主要功能模块

#### 1. check_prerequisites() - 前置环境检查
必须检查以下内容：
- 必要命令存在性检查：git, docker, docker-compose
- Docker 守护进程运行状态
- 磁盘可用空间（至少 2GB，转换为 KB 为 2097152）
- 目标目录是否已存在（交互式询问是否删除）
- 如果有问题，输出 ❌ ERROR 日志并 exit 1

#### 2. init_project_structure() - 项目目录结构初始化
创建以下目录树：
```
$ROOT_DIR/
├── backend/
│   ├── fastapi-app/
│   │   ├── app/
│   │   │   ├── api/
│   │   │   ├── db/
│   │   │   ├── models/
│   │   │   └── schemas/
│   └── springboot-app/
│       ├── src/main/java/com/lingjing/
│       └── src/main/resources/
├── frontend/vben-admin/
│   └── src/
├── mobile/flutter-app/
│   └── lib/
├── deploy/
├── .devcontainer/
├── docs/
└── prompts/
```

#### 3. generate_env_file() - 生成 .env.example
内容包括：
- FastAPI 配置：FASTAPI_WORKERS=4, FASTAPI_RELOAD=true, FASTAPI_LOG_LEVEL=info
- Spring Boot 配置：SPRINGBOOT_PROFILES=dev, SPRINGBOOT_PORT=8080
- 前端配置：VUE_APP_API_BASE_URL=http://localhost:8000
- Docker 版本：PYTHON_VERSION=3.11-slim, JAVA_VERSION=17-jdk-slim, NODE_VERSION=20-alpine
- 时区：TZ=Asia/Shanghai

#### 4. generate_gitignore() - 生成 .gitignore
包括：Node/Python/Java/.vscode/.idea 等常见忽略项

#### 5. generate_dockerignore() - 生成 4 个 .dockerignore
分别放在：
- backend/fastapi-app/.dockerignore
- backend/springboot-app/.dockerignore
- frontend/vben-admin/.dockerignore
- 内容包括：.git .gitignore __pycache__ node_modules target *.log 等

#### 6. init_fastapi() - 生成 FastAPI 应用骨架
生成以下文件：
- app/main.py：包含 /health 和 /api/v1/info 两个端点
- requirements.txt：fastapi==0.104.1, uvicorn, sqlalchemy, pydantic, python-dotenv
- Dockerfile：多阶段构建，包含 HEALTHCHECK，参考设计文档的 FastAPI Dockerfile

#### 7. init_springboot() - 生成 Spring Boot 应用骨架
生成以下文件：
- pom.xml：标准 Maven 配置，Spring Boot 3.1.5，Java 17
- src/main/java/com/lingjing/Application.java：@SpringBootApplication 主类
- src/main/java/com/lingjing/controller/ApiController.java：REST 控制器，/api/v1/health 和 /api/v1/info
- src/main/resources/application.yml：Spring Boot 配置
- Dockerfile：多阶段构建（maven:3.9 构建 + openjdk:17 运行），包含 HEALTHCHECK

#### 8. init_vben() - 生成 Vue3 Vben 前端骨架
生成以下文件：
- package.json：Vue3, Vite, axios 依赖
- vite.config.js：Vite 配置
- index.html：HTML 入口
- src/main.js：Vue App 启动
- src/App.vue：根组件，包含 API 健康检查演示
- Dockerfile：多阶段构建（node:20 构建 + nginx 运行），包含 HEALTHCHECK 和 Nginx 配置

#### 9. init_flutter() - 生成 Flutter Web 应用骨架
生成以下文件：
- pubspec.yaml：Flutter 项目配置
- lib/main.dart：Flutter 应用入口
- Dockerfile：Flutter 3.24 构建 + nginx 运行，包含 HEALTHCHECK

#### 10. generate_docker_compose() - 生成编排配置
两个文件：

**docker-compose.yml** (开发环境)：
- 4 个服务：fastapi, springboot, frontend, flutter
- 端口映射：8000, 8080, 80, 8082
- healthcheck 配置：interval=30s, timeout=10s, retries=3, start_period=40s
- 依赖声明：depends_on with condition: service_healthy
- 重启策略：restart: unless-stopped
- 网络：lingjing-net (bridge)

**docker-compose.prod.yml** (生产环境)：
- 内部服务无端口映射，使用 expose
- 资源限制：CPU 和内存配置
- Nginx 网关：处理外部请求
- 重启策略：restart: always

#### 11. generate_makefile() - 生成 Makefile
包含以下命令：
- make up：启动开发环境
- make down：停止容器
- make build：构建镜像
- make logs：实时日志
- make health：检查健康状态
- make clean：清理容器镜像卷
- make up-prod：启动生产环境
- 每个命令都要有 @echo 说明

#### 12. generate_devcontainer() - 生成 VS Code 容器配置
文件：.devcontainer/devcontainer.json
包含：
- 名称：LingJing Platform Dev
- 端口转发：8000, 8080, 80, 8082
- 扩展推荐：Python, Java, Docker, Flutter, Vue
- 自动安装依赖命令

#### 13. generate_docs() - 生成项目文档
两个文件：

**docs/ARCHITECTURE.md**：
- 项目概览
- 技术栈说明
- 目录结构（树形）
- 网络拓扑图（ASCII）
- 启动流程
- 开发工作流

**docs/DEPLOYMENT.md**：
- 本地开发环境搭建步骤
- VS Code 容器开发说明
- Docker 镜像优化建议
- CI/CD 集成示例（GitLab CI）
- 常见问题与解决方案
- 性能和安全建议

#### 14. init_git() - 初始化 Git 仓库
- git init -q
- 创建 .gitattributes 文件
- git add . && git commit -m "🎉 init: LingJing Platform 项目初始化"

#### 15. main() - 主函数
按顺序调用所有功能函数，输出进度信息，最后输出完成提示和后续步骤。

## 日志函数实现要求

```bash
log_info() {
    echo -e "${BLUE}ℹ️  INFO${NC}: $*"
}

log_success() {
    echo -e "${GREEN}✅ SUCCESS${NC}: $*"
}

log_warn() {
    echo -e "${YELLOW}⚠️  WARN${NC}: $*"
}

log_error() {
    echo -e "${RED}❌ ERROR${NC}: $*" >&2
}
```

颜色定义：
```bash
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'
```

## 脚本执行流程

```
main()
├─ check_prerequisites()
├─ init_project_structure()
├─ generate_env_file()
├─ generate_gitignore()
├─ generate_dockerignore()
├─ init_fastapi()
├─ init_springboot()
├─ init_vben()
├─ init_flutter()
├─ generate_docker_compose()
├─ generate_makefile()
├─ generate_devcontainer()
├─ generate_docs()
├─ init_git()
└─ 输出完成信息
```

## 参考设计文档

请参考：docs/02-OPTIMIZED-SCRIPT.md
该文档中包含了完整的脚本代码和详细的设计说明。

## 质量验证清单

请确保生成的脚本满足以下条件：

语法和结构：
□ 通过 `bash -n script.sh` 语法检查
□ 包含 `set -euo pipefail` 严格模式
□ 包含 error trap 处理
□ 所有变量都加引号

函数完整性：
□ 15+ 个函数
□ 每个函数都有中文注释
□ 函数名清晰明确

日志输出：
□ 40+ 次日志调用
□ 日志包括 INFO/SUCCESS/WARN/ERROR 四种级别
□ 日志消息清晰有用

Docker 配置：
□ 4 个 Dockerfile（FastAPI, Spring Boot, Vue, Flutter）
□ 所有 Dockerfile 都使用多阶段构建
□ 所有 Dockerfile 都包含 HEALTHCHECK
□ 所有 COPY 路径都正确

文件生成：
□ 生成 .env.example, .gitignore, .dockerignore (4个)
□ 生成 2 个 docker-compose 配置
□ 生成 Makefile 和 DevContainer 配置
□ 生成 ARCHITECTURE.md 和 DEPLOYMENT.md

## 输出格式要求

请提供：

1. **完整的脚本代码**
   - 可以直接复制粘贴到 init-lingjing-platform.sh 使用
   - 包含所有注释和文档字符串
   - 约 794 行

2. **脚本使用说明**
   - 如何运行脚本
   - 支持的参数
   - 执行结果说明

3. **验证命令集**
   - 语法检查命令
   - 功能验证命令
   - 预期输出示例

4. **常见问题**
   - 可能遇到的问题
   - 解决方案

开始生成脚本！
```

### 使用此提示词的步骤

1. 复制上面的完整提示词
2. 粘贴到 Qwen Code
3. 等待 Qwen 生成脚本
4. 验证生成的脚本（见下一节）

---

## 🔨 提示词 2: 生成 README.md

### 提示词（完整版）

```
你是一个精通技术文档写作的专家，拥有丰富的项目 README 和用户文档编写经验。

## 任务

为 LingJing Platform 项目生成高质量的 README.md 文档。

## 项目背景

LingJing Platform 是一个四合一的微服务项目模板，集成了：
- 后端：FastAPI (Python) + Spring Boot (Java)
- 前端：Vue3 Vben Admin
- 移动：Flutter Web
- 部署：Docker Compose

## README 要求

### 结构和内容

1. **项目标题和简介** (2-3 行)
   - 简洁说明项目目的

2. **核心特性** (8 项)
   - 列举项目的主要优势

3. **架构图** (ASCII)
   - 展示系统架构和各组件关系

4. **快速开始指南** (最重要！应该是文档的重点)
   - 前置要求列表
   - 初始化步骤（3-4 步）
   - 访问地址表格
   - 健康检查命令

5. **项目结构** (树形格式)
   - 清晰展示目录组织

6. **Makefile 命令参考**
   - 开发命令分类
   - 生产命令
   - 快速命令
   - 每个命令都有说明

7. **环境变量配置**
   - 说明如何配置 .env 文件

8. **VS Code 容器开发**
   - 前置要求
   - 步骤说明

9. **常见问题 (FAQ)**
   - 覆盖至少 5 个常见问题
   - 每个问题都有清晰的解答

10. **安全建议**
    - 至少 6 条安全建议

11. **性能优化**
    - 构建优化
    - 运行优化
    - 监控

12. **致谢和许可证**
    - 开源项目致谢
    - MIT License 注明

### 文档长度

约 426 行（含代码块）

### 格式要求

- 使用 Markdown 格式
- 清晰的标题层级 (# ## ###)
- 代码块要标注语言 (```bash ```yaml 等)
- 使用表格展示数据
- 使用列表和子列表
- 使用 ✅ ❌ 等 emoji 增强可读性

### 内容要求

- **准确性**: 所有命令都能执行，所有路径都正确
- **完整性**: 覆盖用户从安装到使用的全过程
- **实用性**: 包含实际有用的信息，避免冗余
- **易读性**: 语言简洁，易于理解

## 参考设计文档

请参考：docs/03-README-TEMPLATE.md
该文档包含了 README 的完整模板内容。

## 质量检查清单

□ 包含快速开始部分
□ 快速开始包含 4+ 步骤
□ 包含项目结构树形图
□ 包含架构图
□ 包含访问地址表格
□ Makefile 命令分为开发/生产/快速三类
□ 包含至少 5 个 FAQ
□ 所有代码块有语言标记
□ 所有表格格式正确
□ 没有拼写错误
□ 链接格式正确

## 输出格式

请提供：

1. **完整的 README.md 内容**
   - 可直接复制粘贴使用
   - 约 426 行

2. **文档结构说明**
   - 各部分的用途

3. **使用建议**
   - 如何维护和更新文档

开始生成 README.md！
```

---

## 🐳 提示词 3: 生成 Dockerfile

### 提示词（FastAPI 版本）

```
你是 Docker 专家。请为 LingJing Platform 的 FastAPI 应用生成优化的 Dockerfile。

## 应用信息

- 应用名称：FastAPI Backend
- 语言/框架：Python 3.11 + FastAPI
- 主要依赖：fastapi, uvicorn, sqlalchemy, pydantic

## Dockerfile 要求

### 优化要求

1. **多阶段构建**
   - 第一阶段：python:3.11-slim 基础镜像，安装依赖
   - 最终阶段：保持 python:3.11-slim，运行应用

2. **最小化镜像体积**
   - 使用 --no-cache-dir 安装依赖
   - 合理安排指令顺序以利用 Docker 层缓存
   - 分离 requirements.txt 和应用代码

3. **健康检查**
   - HEALTHCHECK 配置
   - 检查间隔：30 秒
   - 超时：10 秒
   - 起始延迟：40 秒
   - 重试次数：3 次
   - 健康检查命令：python -c "import requests; requests.get('http://localhost:8000/health')"

4. **正确的路径**
   - COPY requirements.txt 到 /app
   - COPY app/ 目录（包含 main.py）

5. **暴露端口**
   - EXPOSE 8000

6. **启动命令**
   - CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]

## 参考设计

参考：docs/02-OPTIMIZED-SCRIPT.md 中的 FastAPI Dockerfile 部分

## 输出格式

请提供：

1. Dockerfile 完整代码
2. 关键设计解释（为什么这样设计）
3. 构建和验证命令

开始生成 Dockerfile！
```

### 提示词（Spring Boot 版本）

```
你是 Docker 专家。请为 LingJing Platform 的 Spring Boot 应用生成优化的 Dockerfile。

## 应用信息

- 应用名称：Spring Boot Backend
- 语言/框架：Java 17 + Spring Boot 3.1.5
- 构建工具：Maven

## Dockerfile 要求

### 多阶段构建

1. **构建阶段 (Builder)**
   - 基础镜像：maven:3.9-eclipse-temurin-17
   - 复制 pom.xml 和源代码
   - 执行：mvn -q clean package -DskipTests

2. **运行阶段**
   - 基础镜像：openjdk:17-jdk-slim
   - 复制来自构建阶段的 JAR 文件
   - 启动命令：java -jar app.jar

### 其他要求

1. **健康检查**
   - 检查 http://localhost:8080/api/v1/health
   - 间隔 30 秒，超时 10 秒，3 次重试，40 秒起始延迟

2. **端口**
   - EXPOSE 8080

3. **优化**
   - 利用层缓存
   - 最小化镜像体积

## 参考设计

参考：docs/02-OPTIMIZED-SCRIPT.md 中的 Spring Boot Dockerfile 部分

## 输出格式

请提供：

1. Dockerfile 完整代码
2. 关键设计解释
3. 构建验证命令

开始生成 Dockerfile！
```

---

## 📝 提示词 4: 生成 docker-compose.yml

### 提示词（开发环境版本）

```
你是 Docker Compose 专家。请为 LingJing Platform 生成开发环境的 docker-compose.yml。

## 项目信息

服务列表：
1. fastapi - Python 后端，端口 8000
2. springboot - Java 后端，端口 8080
3. frontend - Vue3 前端，端口 80
4. flutter - Flutter Web，端口 8082

## docker-compose.yml 要求

### 版本和网络

- version: '3.9'
- 创建自定义网络：lingjing-net (bridge 驱动)

### 服务配置要求

每个服务都需要：

1. **镜像构建**
   - build: context 和 dockerfile 配置
   - 构建上下文指向各应用目录

2. **端口映射**
   - fastapi: "8000:8000"
   - springboot: "8080:8080"
   - frontend: "80:80"
   - flutter: "8082:80"

3. **环境变量**
   - FastAPI: FASTAPI_WORKERS=4, FASTAPI_LOG_LEVEL=info
   - Spring Boot: SPRING_PROFILES_ACTIVE=dev

4. **健康检查**
   - test: curl 或 wget 或 python
   - interval: 30s
   - timeout: 10s
   - retries: 3
   - start_period: 40s

5. **依赖管理**
   - frontend 和 springboot 依赖 fastapi
   - flutter 依赖 fastapi
   - 使用 depends_on with condition: service_healthy

6. **重启策略**
   - restart: unless-stopped

7. **网络**
   - 所有服务连接到 lingjing-net

## 参考设计

参考：docs/02-OPTIMIZED-SCRIPT.md 中的 docker-compose.yml 部分

## 输出格式

请提供：

1. docker-compose.yml 完整代码
2. 配置说明
3. 启动验证命令

开始生成 docker-compose.yml！
```

---

## ✅ 验证命令模板

### 脚本验证

```bash
# 1. 语法检查
bash -n init-lingjing-platform.sh

# 2. 函数统计
grep -c "^[a-z_]*() {" init-lingjing-platform.sh

# 3. 行数统计
wc -l init-lingjing-platform.sh

# 4. 日志调用
grep -c "log_" init-lingjing-platform.sh

# 5. 执行权限
chmod +x init-lingjing-platform.sh
ls -la init-lingjing-platform.sh
```

### Dockerfile 验证

```bash
# 1. 构建验证（不实际构建）
docker build . --dry-run

# 2. Linting
docker run --rm -i hadolint/hadolint < Dockerfile

# 3. 检查多阶段
grep -c "^FROM" Dockerfile

# 4. 检查健康检查
grep -c "HEALTHCHECK" Dockerfile
```

### docker-compose 验证

```bash
# 1. 语法验证
docker-compose config > /dev/null

# 2. 服务统计
docker-compose config | grep -c "^  [a-z]*:"

# 3. 网络检查
docker-compose config | grep -A 2 "networks:"
```

---

## 📋 总结表

| 提示词 | 目标文件 | 行数 | 关键点 |
|--------|---------|------|--------|
| 1 | init-lingjing-platform.sh | 794 | 15 个函数，严格模式，完整错误处理 |
| 2 | README.md | 426 | 快速开始最重要，包含完整参考 |
| 3.1 | backend/fastapi-app/Dockerfile | 25 | 多阶段，健康检查 |
| 3.2 | backend/springboot-app/Dockerfile | 28 | Maven 构建，多阶段 |
| 3.3 | frontend/vben-admin/Dockerfile | 28 | Node 构建，Nginx 运行 |
| 3.4 | mobile/flutter-app/Dockerfile | 20 | Flutter 构建，Nginx 运行 |
| 4 | deploy/docker-compose.yml | 80 | 4 服务，健康检查，依赖管理 |
| 4 | deploy/docker-compose.prod.yml | 80 | 资源限制，Nginx 网关 |

---

## 🎯 执行顺序建议

1. **第一步**：使用提示词 1 生成 `init-lingjing-platform.sh`
   - 验证语法
   - 检查函数数量
   - 验证日志调用

2. **第二步**：使用提示词 2 生成 `README.md`
   - 检查格式
   - 验证链接
   - 确保完整性

3. **第三步**：使用提示词 3 分别生成 4 个 Dockerfile
   - 逐个生成并验证
   - 检查多阶段构建
   - 验证健康检查

4. **第四步**：使用提示词 4 生成 docker-compose.yml
   - 验证 YAML 语法
   - 检查服务配置
   - 验证网络和依赖

---

## 🚀 快速开始

1. 选择需要的提示词（比如提示词 1）
2. 复制完整提示词
3. 粘贴到 Qwen Code
4. 等待结果
5. 按照验证命令进行验证
6. 保存到文件

**就这么简单！** ✨

---

**祝你使用 Qwen Code 生成高质量代码！** 🎉
