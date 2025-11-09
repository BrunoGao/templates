# LingJing Platform - Qwen 执行指南

> ⚙️ Qwen 执行阶段指令
> 根据 Claude 输出的方案，创建实际的文件和配置

---

## 📂 待创建文件清单

```
✓ init-lingjing-platform.sh          [优化后的 Bash 脚本，794 行]
✓ README.md                          [完整的项目文档，426 行]
✓ Makefile                           [集成在脚本输出中]
✓ docker-compose.yml                 [集成在脚本输出中]
✓ .env.example                       [集成在脚本输出中]
✓ .gitignore                         [集成在脚本输出中]
✓ .dockerignore (x4)                 [集成在脚本输出中]
✓ Dockerfile (x4)                    [集成在脚本输出中]
✓ .devcontainer/devcontainer.json    [集成在脚本输出中]
✓ docs/ARCHITECTURE.md               [集成在脚本输出中]
✓ docs/DEPLOYMENT.md                 [集成在脚本输出中]
```

---

## 🧩 执行步骤（按顺序）

### 第一步：验证环境

```bash
# 检查是否在 /Users/bg/work/codes/templates 目录
pwd

# 应该输出：
# /Users/bg/work/codes/templates

# 检查当前文件
ls -la

# 应该看到：
# init-lingjing-platform.sh
# 一些其他文件...
```

### 第二步：创建优化后的脚本

**文件路径**: `/Users/bg/work/codes/templates/init-lingjing-platform.sh`

使用 `Write` 工具直接创建脚本文件。脚本内容见 `docs/02-OPTIMIZED-SCRIPT.md`

**关键步骤**:
1. 复制脚本的完整内容（794 行）
2. 创建为 `init-lingjing-platform.sh` 文件
3. 设置执行权限: `chmod +x init-lingjing-platform.sh`

### 第三步：创建 README.md

**文件路径**: `/Users/bg/work/codes/templates/README.md`

内容见 `docs/03-README-TEMPLATE.md`

**说明**:
- 可覆盖旧的 README
- 包含快速开始、架构、命令参考等

### 第四步：验证脚本质量

```bash
# ✅ 验证脚本语法
bash -n init-lingjing-platform.sh

# 应该无输出表示语法正确

# ✅ 验证脚本可执行
ls -la init-lingjing-platform.sh

# 应该看到 -rwxr-xr-x 权限

# ✅ 检查脚本版本信息
head -10 init-lingjing-platform.sh

# 应该看到脚本描述和参数说明

# ✅ 显示脚本中的所有函数
grep -E "^[a-z_]+\(\)" init-lingjing-platform.sh

# 应该看到 11+ 个函数：
# check_prerequisites()
# init_project_structure()
# generate_env_file()
# generate_gitignore()
# generate_dockerignore()
# init_fastapi()
# init_springboot()
# init_vben()
# init_flutter()
# generate_docker_compose()
# generate_makefile()
# generate_devcontainer()
# generate_docs()
# init_git()
# main()

# ✅ 检查日志函数
grep -c "log_" init-lingjing-platform.sh

# 应该看到 40+ 次日志调用

# ✅ 验证 docker-compose 配置
grep -A 5 "services:" init-lingjing-platform.sh | head -20

# 应该看到 4 个服务：
# - fastapi
# - springboot
# - frontend
# - flutter
```

---

## 🔬 本地验证命令

### 语法检查

```bash
# 检查 Bash 语法
bash -n init-lingjing-platform.sh
echo "语法检查: $?"  # 应该输出 0

# 检查是否有 set -euo pipefail
grep "set -euo pipefail" init-lingjing-platform.sh
echo "严格模式检查: $?"  # 应该输出 0
```

### 函数检查

```bash
# 统计函数数量
grep -c "^[a-z_]*() {" init-lingjing-platform.sh
# 应该输出 15

# 统计行数
wc -l init-lingjing-platform.sh
# 应该输出约 794 行

# 检查颜色定义
grep -c "RED=\|GREEN=\|YELLOW=\|BLUE=" init-lingjing-platform.sh
# 应该输出 4
```

### Docker 配置检查

```bash
# 检查是否有 4 个 Dockerfile
grep -c "cat > .*Dockerfile" init-lingjing-platform.sh
# 应该输出 4

# 检查是否有 2 个 docker-compose
grep -c "cat > .*docker-compose" init-lingjing-platform.sh
# 应该输出 2

# 检查是否有健康检查
grep -c "HEALTHCHECK" init-lingjing-platform.sh
# 应该输出 4
```

### 文件生成检查

```bash
# 检查是否生成 .gitignore
grep -c "cat > .*\.gitignore" init-lingjing-platform.sh
# 应该输出 1

# 检查是否生成 .env.example
grep -c "cat > .*\.env\.example" init-lingjing-platform.sh
# 应该输出 1

# 检查是否生成 .dockerignore
grep -c "cat > .*\.dockerignore" init-lingjing-platform.sh
# 应该输出 1 (会多次执行)

# 检查是否生成 Makefile
grep -c "cat > .*Makefile" init-lingjing-platform.sh
# 应该输出 1
```

---

## 📊 验证结果预期

执行脚本测试 (不实际创建项目)：

```bash
# 模拟执行（仅显示前 50 行，不实际执行）
bash -x init-lingjing-platform.sh test-project 2>&1 | head -50

# 应该看到类似输出：
# ℹ️  INFO: 🚀 LingJing Platform 项目初始化 (优化版)
# ℹ️  INFO: 项目名称: test-project
# ℹ️  INFO: 项目路径: /Users/bg/work/codes/templates/test-project
# ℹ️  INFO: 执行前置检查...
# ✅ SUCCESS: Docker 守护进程已运行
# ℹ️  INFO: 创建项目目录结构...
# ✅ SUCCESS: 项目目录创建完成
# ...以此类推
```

---

## 📋 完整检查清单

### 脚本质量检查

- [ ] **语法正确**: `bash -n init-lingjing-platform.sh` 无错误
- [ ] **权限设置**: `ls -la init-lingjing-platform.sh` 显示 `x` 权限
- [ ] **严格模式**: 包含 `set -euo pipefail`
- [ ] **函数数量**: 至少 15 个函数
- [ ] **日志函数**: 至少 40+ 次 log_ 调用
- [ ] **行数**: 约 794 行
- [ ] **错误处理**: 包含 `trap` 错误处理

### 功能完整性检查

- [ ] **前置检查函数**: `check_prerequisites()`
  - 检查命令存在
  - 检查 Docker 运行
  - 检查磁盘空间
  - 检查目录冲突

- [ ] **目录初始化**: `init_project_structure()`
  - 创建 15+ 个子目录

- [ ] **配置文件生成**:
  - [ ] `.env.example` (1 个)
  - [ ] `.gitignore` (1 个)
  - [ ] `.dockerignore` (4 个)

- [ ] **应用骨架生成**:
  - [ ] FastAPI: `init_fastapi()`
    - main.py
    - requirements.txt
    - Dockerfile
  - [ ] Spring Boot: `init_springboot()`
    - pom.xml
    - Application.java
    - ApiController.java
    - application.yml
    - Dockerfile
  - [ ] Vue3: `init_vben()`
    - package.json
    - vite.config.js
    - App.vue
    - Dockerfile
  - [ ] Flutter: `init_flutter()`
    - pubspec.yaml
    - main.dart
    - Dockerfile

- [ ] **部署配置**: `generate_docker_compose()`
  - docker-compose.yml (开发)
  - docker-compose.prod.yml (生产)

- [ ] **管理工具**:
  - [ ] Makefile: `generate_makefile()`
  - [ ] DevContainer: `generate_devcontainer()`

- [ ] **文档生成**: `generate_docs()`
  - ARCHITECTURE.md
  - DEPLOYMENT.md

- [ ] **Git 初始化**: `init_git()`

### Docker 配置检查

- [ ] **所有 Dockerfile 包含**:
  - [ ] 多阶段构建
  - [ ] HEALTHCHECK 配置
  - [ ] 正确的 COPY 路径
  - [ ] EXPOSE 端口

- [ ] **docker-compose 配置**:
  - [ ] 4 个服务 (fastapi, springboot, frontend, flutter)
  - [ ] 网络配置 (lingjing-net)
  - [ ] 依赖声明 (depends_on)
  - [ ] 健康检查 (healthcheck)
  - [ ] 重启策略 (restart)

### 文档检查

- [ ] **README.md**:
  - [ ] 包含快速开始
  - [ ] 架构图
  - [ ] 项目结构
  - [ ] Makefile 命令
  - [ ] 常见问题
  - [ ] 安全建议

- [ ] **ARCHITECTURE.md**:
  - [ ] 技术栈说明
  - [ ] 目录结构
  - [ ] 网络拓扑图
  - [ ] 启动流程

- [ ] **DEPLOYMENT.md**:
  - [ ] 本地部署步骤
  - [ ] VS Code 容器开发
  - [ ] Docker 镜像优化
  - [ ] CI/CD 集成示例
  - [ ] 常见问题

---

## 🎯 预期执行结果

当脚本成功执行时，应该看到：

```
ℹ️  INFO: 🚀 LingJing Platform 项目初始化 (优化版)
ℹ️  INFO: 项目名称: lingjing-platform
ℹ️  INFO: 项目路径: /path/to/lingjing-platform

ℹ️  INFO: 执行前置检查...
✅ SUCCESS: Docker 守护进程已运行

ℹ️  INFO: 创建项目目录结构...
✅ SUCCESS: 项目目录创建完成: /path/to/lingjing-platform

ℹ️  INFO: 生成 .env.example...
✅ SUCCESS: .env.example 已生成

ℹ️  INFO: 生成 .gitignore...
✅ SUCCESS: .gitignore 已生成

ℹ️  INFO: 生成 .dockerignore 文件...
✅ SUCCESS: .dockerignore 文件已生成

ℹ️  INFO: 初始化 FastAPI 应用骨架...
✅ SUCCESS: FastAPI 应用骨架已生成

ℹ️  INFO: 初始化 Spring Boot 应用骨架...
✅ SUCCESS: Spring Boot 应用骨架已生成

ℹ️  INFO: 初始化 Vue3 Vben 前端骨架...
✅ SUCCESS: Vue3 Vben 前端骨架已生成

ℹ️  INFO: 初始化 Flutter Web 应用骨架...
✅ SUCCESS: Flutter Web 应用骨架已生成

ℹ️  INFO: 生成 docker-compose.yml...
✅ SUCCESS: docker-compose.yml 已生成

ℹ️  INFO: 生成 Makefile...
✅ SUCCESS: Makefile 已生成

ℹ️  INFO: 生成 .devcontainer/devcontainer.json...
✅ SUCCESS: .devcontainer/devcontainer.json 已生成

ℹ️  INFO: 生成文档...
✅ SUCCESS: 文档已生成

ℹ️  INFO: 初始化 Git 仓库...
✅ SUCCESS: Git 仓库已初始化

✨ 项目初始化完成！

📋 后续步骤:
  1. cd lingjing-platform
  2. make up
  3. make health

📚 文档位置:
  - 架构文档: docs/ARCHITECTURE.md
  - 部署指南: docs/DEPLOYMENT.md

💡 快速命令:
  make help      显示所有可用命令
  make logs      查看实时日志
  make ps        查看运行中的容器
```

---

## 🚀 后续执行流程（用户端）

### 用户验证

```bash
# 1. 执行初始化脚本
./init-lingjing-platform.sh my-project

# 2. 进入项目目录
cd my-project

# 3. 查看项目结构
tree -L 2

# 4. 启动服务（开发环境）
make up

# 5. 检查服务状态
make health

# 6. 查看日志
make logs

# 7. 访问应用
# FastAPI: http://localhost:8000/docs
# Frontend: http://localhost
# Spring Boot: http://localhost:8080/api/v1/info
# Flutter: http://localhost:8082
```

### 预期时间

- **初始化脚本**: ~30 秒（快速创建目录和文件）
- **Docker 构建**: ~5-10 分钟（首次构建镜像）
- **容器启动**: ~2-3 分钟（依赖启动顺序和健康检查）

**总计**: ~10-15 分钟

---

## ✅ 完成标记

当 Qwen 完成以上步骤后，应该回复：

```
✅ 脚本创建完成
✅ README.md 生成完成
✅ 所有配置文件已生成
✅ 验证命令已执行
✅ 项目结构正确

📊 验证结果:
- init-lingjing-platform.sh: 794 行，可执行权限已设置
- README.md: 426 行，完整文档已生成
- 目录结构: 15 个子目录已创建
- Dockerfile: 4 个，均已优化
- docker-compose: 2 个配置文件

✅ 质量检查通过:
- 脚本语法: ✓
- 函数完整性: ✓ (15+ 个函数)
- Docker 配置: ✓ (4 个服务)
- 文档完整性: ✓ (3 个文档)
- 健康检查: ✓ (4 个)

🎉 Claude 的优化脚本已成功部署！
下一步: 用户可直接执行 ./init-lingjing-platform.sh 创建新项目
```

---

## 📝 问题排查

### 问题：脚本语法错误

```bash
# 症状
bash -n init-lingjing-platform.sh
# 输出: syntax error near line XXX

# 解决方案
# 检查脚本中的引号、括号、缩进是否正确
# 通常是 heredoc (<<'EOF') 或字符串引号不匹配
```

### 问题：权限不足

```bash
# 症状
./init-lingjing-platform.sh: permission denied

# 解决方案
chmod +x init-lingjing-platform.sh
```

### 问题：Docker 未安装

```bash
# 症状
❌ ERROR: 命令 'docker' 未安装

# 解决方案
# 参考脚本的检查逻辑，用户需要：
# 1. 安装 Docker Desktop (macOS/Windows)
# 2. 或安装 OrbStack (macOS)
# 3. 或从包管理器安装 (Linux)
```

### 问题：磁盘空间不足

```bash
# 症状
❌ ERROR: 可用磁盘空间不足

# 解决方案
# 清理磁盘或选择另一个位置
# 至少需要 2GB 可用空间用于项目初始化
```

---

## 参考资源

- 脚本分析: `docs/01-ANALYSIS-AND-OPTIMIZATION.md`
- 脚本完整内容: `docs/02-OPTIMIZED-SCRIPT.md`
- README 模板: `docs/03-README-TEMPLATE.md`
- Claude-Qwen 协作指南: `prompts/claude-qwen-devpack.md`

---

**最后更新**: 2024年11月09日
**版本**: 1.0
**状态**: 待 Qwen 执行
