# 🤖 Qwen Code 高质量代码生成指南

> 为 Qwen 代码模型的优化脚本和文件生成制定的详细指南
> 确保输出的代码质量高、可维护性强、符合最佳实践

---

## 📋 概览

### 目标
使用 Qwen Code 模型，根据 Claude 提供的优化方案，生成高质量的：
- Shell 脚本代码
- Docker 配置文件
- 项目文档
- 配置文件

### 质量标准
- ✅ **正确性**: 代码无错误，通过语法检查
- ✅ **完整性**: 所有功能都要实现
- ✅ **可读性**: 代码清晰易懂，注释充分
- ✅ **维护性**: 遵循最佳实践，易于扩展
- ✅ **安全性**: 无漏洞，符合安全规范

---

## 🎯 核心原则

### 原则 1: 忠实执行需求

**❌ 不要做**:
```
- 自行修改需求
- 简化设计以减少工作
- 跳过某些功能
```

**✅ 要做的**:
```
- 完全按照 Claude 提供的设计实现
- 保留所有细节和注释
- 包含所有必要的检查和验证
```

### 原则 2: 代码质量第一

**代码不仅要能运行，更要能理解**

```bash
# ❌ 不好的做法
for f in *.txt; do cat "$f" | grep "error" | wc -l; done

# ✅ 好的做法
# 统计每个日志文件中的错误行数
for log_file in *.txt; do
    error_count=$(grep "error" "$log_file" | wc -l)
    printf "%-20s: %d errors\n" "$log_file" "$error_count"
done
```

### 原则 3: 充分的测试与验证

**代码完成后需要**:
1. 语法检查
2. 功能验证
3. 边界测试
4. 文档一致性检查

### 原则 4: 清晰的注释与文档

**每个重要部分都要有说明**:
```bash
# 功能说明
# 输入: 参数说明
# 输出/返回: 返回值说明
# 例外: 异常情况
```

---

## 🧰 Qwen Code 的最佳实践

### 1. 分块处理（Chunking）

**大型脚本要分块生成**

```
❌ 错误方式: 一次性生成 794 行脚本
✅ 正确方式:
  - 生成脚本头部（50 行）+ 验证
  - 生成日志函数（30 行）+ 验证
  - 生成前置检查（80 行）+ 验证
  - 生成初始化函数（120 行）+ 验证
  - ...依次进行
  - 最后整合所有部分
```

### 2. 验证驱动开发（Verification-Driven）

**每个组件完成后立即验证**

```bash
# 步骤 1: 生成脚本头部
# 步骤 2: 验证头部
bash -n /path/to/partial_script.sh

# 步骤 3: 添加日志函数
# 步骤 4: 再次验证
bash -n /path/to/partial_script.sh

# ...继续
```

### 3. 增量构建（Incremental Building）

**从最小可运行版本开始逐步扩展**

```
阶段 1: 核心框架 (main 函数 + 基本日志)
  ↓ 验证: 脚本可执行
阶段 2: 前置检查功能
  ↓ 验证: 功能正确
阶段 3: 初始化函数
  ↓ 验证: 目录创建成功
...
最终: 完整的 794 行脚本
```

### 4. 参考驱动（Reference-Driven）

**始终参考 Claude 提供的设计**

```
生成代码前:
  ✓ 打开 02-OPTIMIZED-SCRIPT.md
  ✓ 找到相应章节
  ✓ 逐字复制相关部分
  ✓ 进行必要的调整（如路径）

生成代码后:
  ✓ 对比原设计，确保无遗漏
  ✓ 检查所有细节是否正确
  ✓ 验证注释和文档字符串
```

---

## 📝 Qwen Code 的提示词模板

### 模板 1: 脚本生成

```
你是一个专业的 Bash 脚本工程师。请根据以下需求生成高质量的 Shell 脚本。

需求:
{需求详细描述}

设计文档参考:
{参考文档内容}

质量要求:
1. ✅ 使用 set -euo pipefail 严格模式
2. ✅ 包含完整的错误处理（trap）
3. ✅ 提供清晰的日志输出
4. ✅ 所有变量使用引号保护
5. ✅ 函数要有完整注释
6. ✅ 代码符合 ShellCheck 检查

输出格式:
- 脚本代码（可直接使用）
- 脚本说明（功能概述）
- 使用示例（3-5 个例子）
- 验证命令（测试方法）

开始生成:
```

### 模板 2: Docker 配置生成

```
你是一个 Docker 专家。请根据需求生成优化的 Dockerfile。

应用信息:
- 应用名称: {name}
- 语言/框架: {stack}
- 构建特点: {features}

优化要求:
1. ✅ 使用多阶段构建
2. ✅ 合理安排指令顺序以利用缓存
3. ✅ 添加 HEALTHCHECK 配置
4. ✅ 正确的文件复制路径
5. ✅ 最小化镜像体积
6. ✅ 非 root 用户运行（如适用）

参考设计:
{设计文档内容}

输出格式:
- Dockerfile 代码
- 关键设计解释
- 优化说明
- 验证命令
```

### 模板 3: 文档生成

```
你是一个精通技术文档写作的专家。请生成高质量的项目文档。

文档类型: {type: README / Architecture / Deployment}
项目背景: {project_info}
目标用户: {target_audience}

内容要求:
1. ✅ 结构清晰，易于导航
2. ✅ 包含足够的示例代码
3. ✅ 覆盖常见场景
4. ✅ 包含故障排查指南
5. ✅ 语言简洁准确
6. ✅ 格式符合 Markdown 规范

参考:
{参考文档}

输出格式:
- 文档完整内容
- 文档结构说明
- 使用建议
```

---

## 🚀 具体执行步骤

### 第 1 步: 生成 init-lingjing-platform.sh 脚本

#### 提示词:

```
你是一个专业的 Bash 脚本工程师。

任务: 根据以下优化设计文档，生成完整的项目初始化脚本。

项目名称: LingJing Platform
脚本目标: 四合一微服务项目模板的一键初始化

核心要求:
1. 脚本行数: 约 794 行
2. 函数数量: 15+ 个
3. 严格模式: set -euo pipefail
4. 错误处理: trap 'error_handler' ERR
5. 日志系统: INFO/WARN/ERROR 三级

主要功能模块:
1. check_prerequisites() - 前置环境检查
   - 检查命令存在性 (git, docker, docker-compose)
   - 检查 Docker 守护进程
   - 检查磁盘空间 (2GB)
   - 检查目录冲突

2. init_project_structure() - 创建目录结构
   - backend/{fastapi-app, springboot-app}
   - frontend/vben-admin
   - mobile/flutter-app
   - deploy, .devcontainer, docs, prompts

3. generate_*() 函数 - 生成配置文件
   - .env.example
   - .gitignore
   - .dockerignore (4 个位置)

4. init_*() 函数 - 生成应用骨架
   - init_fastapi() - Python FastAPI 应用
   - init_springboot() - Java Spring Boot 应用
   - init_vben() - Vue3 前端应用
   - init_flutter() - Flutter Web 应用

5. generate_docker_compose() - 编排配置
   - 开发环境 (docker-compose.yml)
   - 生产环境 (docker-compose.prod.yml)

6. 其他工具生成
   - generate_makefile()
   - generate_devcontainer()
   - generate_docs()

质量检查清单 (实现后验证):
□ 通过 bash -n 语法检查
□ 所有变量加引号
□ 包含 trap 错误处理
□ 15+ 个函数
□ 40+ 次日志调用
□ 4 个 Dockerfile
□ 2 个 docker-compose
□ 3 个文档

参考设计文档内容:
{来自 02-OPTIMIZED-SCRIPT.md 的完整脚本内容}

请生成:
1. 完整的脚本代码 (794 行)
2. 脚本功能说明
3. 使用示例
4. 验证命令

要求:
- 代码可以直接复制/粘贴使用
- 包含所有注释和说明
- 保持原设计的所有细节
- 不做任何简化或修改
```

#### 执行后验证:

```bash
# 1. 语法检查
bash -n init-lingjing-platform.sh

# 2. 函数统计
grep -c "^[a-z_]*() {" init-lingjing-platform.sh
# 应该输出 15+

# 3. 行数统计
wc -l init-lingjing-platform.sh
# 应该输出约 794 行

# 4. 检查日志调用
grep -c "log_" init-lingjing-platform.sh
# 应该输出 40+

# 5. 检查 Docker 配置
grep -c "HEALTHCHECK" init-lingjing-platform.sh
# 应该输出 4
```

### 第 2 步: 生成 README.md

#### 提示词:

```
你是一个精通技术文档的专家。

任务: 为 LingJing Platform 生成高质量的项目 README

文档要求:
1. 快速开始 (最重要，放在前面)
2. 架构图 (ASCII 图)
3. 项目结构 (树形)
4. Makefile 命令参考
5. 常见问题与解答
6. 安全与性能建议

内容长度: 约 426 行

参考内容:
{来自 03-README-TEMPLATE.md 的内容}

请生成:
1. 完整的 README.md 内容
2. 各部分的说明
3. 编写建议

要求:
- 按照参考内容进行
- 不做任何简化
- 必须包含所有部分
- 格式符合 Markdown 规范
```

#### 执行后验证:

```bash
# 参考 docs/03-README-TEMPLATE.md 检查
# 确保包含:
□ Quick Start 部分
□ Architecture 图表
□ Directory Structure
□ Commands Reference
□ FAQ 部分
```

### 第 3 步: 生成辅助配置文件

#### Dockerfile 生成提示词:

```
你是 Docker 专家。请分别为以下 4 个应用生成优化的 Dockerfile:

1. FastAPI (Python)
   - 多阶段构建
   - 安装系统依赖
   - HEALTHCHECK 配置
   - 参考: 02-OPTIMIZED-SCRIPT.md 中的 FastAPI Dockerfile

2. Spring Boot (Java)
   - 多阶段构建 (maven 构建 + java 运行)
   - HEALTHCHECK 配置
   - 参考: 02-OPTIMIZED-SCRIPT.md 中的 Spring Boot Dockerfile

3. Vue3 Vben (Node.js)
   - 多阶段构建 (node 构建 + nginx 运行)
   - Nginx 配置
   - HEALTHCHECK 配置
   - 参考: 02-OPTIMIZED-SCRIPT.md 中的 Vue Dockerfile

4. Flutter (Dart)
   - Flutter SDK 构建 + nginx 运行
   - HEALTHCHECK 配置
   - 参考: 02-OPTIMIZED-SCRIPT.md 中的 Flutter Dockerfile

输出:
- 4 个 Dockerfile，分别适用于不同的应用
- 每个 Dockerfile 的优化说明
- 构建验证命令
```

---

## ✅ 质量检查清单

### 代码质量检查

- [ ] **语法检查**
  ```bash
  bash -n script.sh              # Shell 脚本
  docker build . --dry-run       # Dockerfile
  yamllint file.yml              # YAML 配置
  ```

- [ ] **代码风格**
  ```bash
  shellcheck script.sh           # Shell 代码检查
  ```

- [ ] **功能完整性**
  - [ ] 所有函数都已实现
  - [ ] 所有功能都有测试
  - [ ] 边界情况已处理

- [ ] **注释与文档**
  - [ ] 所有函数都有说明
  - [ ] 复杂逻辑都有注释
  - [ ] 使用示例完整

- [ ] **错误处理**
  - [ ] 包含 trap 处理
  - [ ] 有错误日志输出
  - [ ] 异常情况有处理

### 文档质量检查

- [ ] **结构清晰**
  - [ ] 有明确的标题层级
  - [ ] 逻辑清晰有序
  - [ ] 易于导航

- [ ] **内容完整**
  - [ ] 覆盖所有重要话题
  - [ ] 包含足够的例子
  - [ ] 有故障排查部分

- [ ] **格式规范**
  - [ ] Markdown 格式正确
  - [ ] 代码块有语言标记
  - [ ] 表格对齐

- [ ] **准确性**
  - [ ] 命令都能执行
  - [ ] 路径都正确
  - [ ] 版本号正确

---

## 🎯 常见错误与修复

### 错误 1: 变量未加引号

```bash
# ❌ 错误
mkdir -p $DIR
cd $DIR

# ✅ 正确
mkdir -p "$DIR"
cd "$DIR"
```

**为什么**: 如果变量包含空格或特殊字符，会导致命令错误。

### 错误 2: 缺少错误检查

```bash
# ❌ 错误
docker build .
docker run ...

# ✅ 正确
if ! docker build .; then
    log_error "Docker 构建失败"
    exit 1
fi
```

**为什么**: 没有错误检查，脚本会继续执行，导致后续步骤失败。

### 错误 3: Dockerfile COPY 路径错误

```dockerfile
# ❌ 错误（相对路径）
COPY ./backend/app /app

# ✅ 正确（相对于 Dockerfile 位置）
COPY app/ ./app/
```

**为什么**: Dockerfile 中的 COPY 是相对于 Dockerfile 所在目录的。

### 错误 4: 日志函数不一致

```bash
# ❌ 错误
echo "Done"
echo "✅ Success"
echo "[ERROR] Failed"

# ✅ 正确
log_success "Done"
log_success "完成"
log_error "失败"
```

**为什么**: 不一致的日志格式难以解析和跟踪。

### 错误 5: Dockerfile 没有健康检查

```dockerfile
# ❌ 错误
FROM python:3.11
COPY . .
CMD ["python", "app.py"]

# ✅ 正确
FROM python:3.11
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY app/ .
HEALTHCHECK --interval=30s --timeout=10s --retries=3 \
    CMD python -c "import requests; requests.get('http://localhost:8000/health')"
CMD ["python", "app.py"]
```

**为什么**: 健康检查确保容器真正就绪。

---

## 📊 输出质量标准

### 脚本代码质量

| 指标 | 目标 | 检查方法 |
|------|------|---------|
| 语法正确 | 100% | `bash -n script.sh` |
| 函数数量 | 15+ | `grep -c "^[a-z_]*() {"` |
| 日志调用 | 40+ | `grep -c "log_"` |
| 错误处理 | 完整 | `grep -c "trap"` |
| 行数 | ~794 | `wc -l` |
| 可维护性 | 高 | 代码审查 |

### Dockerfile 质量

| 指标 | 目标 | 检查方法 |
|------|------|---------|
| 多阶段构建 | 是 | 检查 `FROM ... AS` |
| 健康检查 | 是 | 检查 `HEALTHCHECK` |
| 正确路径 | 100% | 逐行审查 COPY 语句 |
| 镜像大小 | 最小化 | `docker images \| grep`检查大小 |
| 非 root | 如适用 | 检查 `USER` 语句 |

### 文档质量

| 指标 | 目标 | 检查方法 |
|------|------|---------|
| 结构清晰 | 3+ 层标题 | 看目录 |
| 内容完整 | 覆盖关键部分 | 阅读和检查 |
| 示例代码 | 3+ 个 | 代码统计 |
| Markdown | 正确 | 预览渲染 |
| 链接有效 | 100% | 检查链接 |

---

## 🚀 完整执行流程

```
第 1 阶段: 前置准备
└─ 阅读设计文档 (02-OPTIMIZED-SCRIPT.md, 03-README-TEMPLATE.md)
└─ 准备 Qwen Code 的提示词
└─ 准备验证环境

第 2 阶段: 代码生成
├─ Step 1: 生成 init-lingjing-platform.sh
│  ├─ 提交提示词
│  ├─ 获取代码
│  ├─ 验证语法
│  └─ 检查功能完整性
│
├─ Step 2: 生成 README.md
│  ├─ 提交提示词
│  ├─ 获取内容
│  ├─ 检查格式
│  └─ 对比设计文档
│
├─ Step 3: 生成 4 个 Dockerfile
│  ├─ 各自生成验证
│  ├─ 检查多阶段构建
│  ├─ 检查健康检查
│  └─ 验证路径正确性
│
└─ Step 4: 生成配置文件
   ├─ .env.example
   ├─ .gitignore
   ├─ docker-compose.yml
   ├─ docker-compose.prod.yml
   └─ Makefile

第 3 阶段: 集成与验证
├─ 将所有文件放在正确位置
├─ 执行完整的验证测试
├─ 运行 init-lingjing-platform.sh
├─ 验证生成的项目结构
└─ 检查 make 命令是否可用

第 4 阶段: 质量保证
├─ 执行 60+ 项检查清单
├─ 对比设计文档
├─ 验证所有功能
└─ 收集问题并修复
```

---

## 📞 常见问题

### Q: 脚本太长了，Qwen 能生成吗？

**A**: 可以，但要分块生成：
1. 先生成脚本框架（头部 + main 函数）
2. 再生成各个函数
3. 最后整合

或者直接提供完整的设计文档作为参考，让 Qwen 按照设计完整生成。

### Q: 如何确保生成的代码质量高？

**A**:
1. 提供详细的设计文档作为参考
2. 明确的质量要求
3. 分步验证
4. 质量检查清单
5. 必要时要求 Qwen 解释关键部分

### Q: 生成的代码有错误怎么办？

**A**:
1. 明确指出错误位置
2. 要求 Qwen 修复
3. 再次验证
4. 如果多次失败，要求重新生成

### Q: 怎样让 Qwen 生成的注释符合风格？

**A**: 在提示词中明确说明注释风格示例：

```
注释风格示例:

# 这是一个函数
# 功能: 检查 Docker 是否运行
# 输入: 无
# 输出: 如果 Docker 运行返回 0，否则返回 1
check_docker() {
    docker info >/dev/null 2>&1
}
```

---

## 🎁 最佳实践建议

### 1. 使用版本控制

```bash
# 保存每个版本
git add init-lingjing-platform.sh.v1
git add init-lingjing-platform.sh.v2  # 改进版本
git add init-lingjing-platform.sh.final
```

### 2. 分阶段验证

```bash
# 不要等全部完成后再验证
# 每完成一部分就立即验证

Step 1: 生成 → 验证 ✓
Step 2: 生成 → 验证 ✓
Step 3: 生成 → 验证 ✓
...
```

### 3. 保留参考文档

```bash
# 生成时始终保持 02-OPTIMIZED-SCRIPT.md 打开
# 随时对比，确保没有遗漏
```

### 4. 创建测试用例

```bash
# 生成脚本后，创建测试脚本
cat > test-init.sh <<'EOF'
#!/bin/bash
set -e

# 测试 1: 脚本语法
bash -n init-lingjing-platform.sh
echo "✓ Syntax check passed"

# 测试 2: 函数检查
./init-lingjing-platform.sh --help 2>/dev/null || true
echo "✓ Help works"

# 测试 3: 实际执行（可选，小范围）
./init-lingjing-platform.sh test-project
[ -d test-project ] && echo "✓ Directory created"

echo "All tests passed!"
EOF
```

---

## 📋 总结

| 环节 | 关键点 | 检查项 |
|------|--------|--------|
| 前置准备 | 理解完整设计 | ✓ 阅读所有文档 |
| 代码生成 | 分块实现 + 及时验证 | ✓ 每块都验证 |
| 质量检查 | 60+ 项检查清单 | ✓ 一项不漏 |
| 文档对比 | 与设计文档完全一致 | ✓ 逐项对比 |
| 最终验证 | 端到端执行 | ✓ 完整运行测试 |

---

**使用这份指南，让 Qwen Code 生成高质量代码！** 🚀

关键是：**清晰的需求 + 充分的参考 + 及时的验证 = 高质量的代码**
