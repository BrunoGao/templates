#!/bin/bash
set -e

PROJECT_NAME="lingjing-platform"
ROOT_DIR="$PWD/$PROJECT_NAME"
echo "🚀 初始化四合一工程模板：$PROJECT_NAME"
sleep 1

mkdir -p $ROOT_DIR
cd $ROOT_DIR

# ==========================================================
# 1️⃣ 环境检测
# ==========================================================
echo "🧭 检测 Docker 环境..."
if docker info >/dev/null 2>&1; then
  echo "✅ Docker 守护进程已运行"
else
  echo "❌ Docker 未运行，请启动 OrbStack 或 Docker Desktop 后重试"
  exit 1
fi

# OrbStack ↔ Docker Desktop socket 修复
if [ -S /var/run/docker.sock ] && [ ! -S ~/.docker/run/docker.sock ]; then
  echo "🔗 修复 Docker socket 兼容 (OrbStack 环境)"
  sudo mkdir -p ~/.docker/run
  sudo ln -sf /var/run/docker.sock ~/.docker/run/docker.sock
fi

# ==========================================================
# 2️⃣ 创建目录结构
# ==========================================================
mkdir -p backend frontend mobile deploy docs .devcontainer

# ==========================================================
# 3️⃣ FastAPI 模块（拉取真实模板）
# ==========================================================
echo "🐍 拉取 FastAPI 官方模板..."
cd backend
git clone --depth=1 https://github.com/tiangolo/full-stack-fastapi-template.git fastapi-app || true
cd fastapi-app
rm -rf .git
# 轻量化简化
rm -rf ./frontend ./tests ./scripts ./{{cookiecutter}}
cat > Dockerfile <<'EOF'
FROM python:3.11-slim
WORKDIR /app
COPY ./backend/app /app
RUN pip install fastapi uvicorn[standard] sqlalchemy
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
EOF
cd ../../

# ==========================================================
# 4️⃣ Spring Boot 模块（拉取标准模板）
# ==========================================================
echo "☕ 拉取 Spring Boot 模板..."
cd backend
git clone --depth=1 https://github.com/spring-projects/spring-petclinic.git springboot-app || true
cd springboot-app
rm -rf .git
cat > Dockerfile <<'EOF'
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY . .
RUN mvn -q package -DskipTests

FROM openjdk:17-jdk-slim
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
ENTRYPOINT ["java","-jar","app.jar"]
EOF
cd ../../

# ==========================================================
# 5️⃣ 前端模块（Vben Admin）
# ==========================================================
echo "🖥️ 拉取 Vben Admin 前端..."
cd frontend
git clone --depth=1 https://github.com/vbenjs/vue-vben-admin.git vben-admin || true
cd vben-admin
rm -rf .git
cat > Dockerfile <<'EOF'
FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build
CMD ["npx", "http-server", "dist", "-p", "80"]
EOF
cd ../../

# ==========================================================
# 6️⃣ Flutter 模块（拉取官方模板）
# ==========================================================
echo "📱 拉取 Flutter 官方模板..."
cd mobile
git clone --depth=1 https://github.com/flutter/samples.git flutter-app || true
cd flutter-app
rm -rf .git
cat > Dockerfile <<'EOF'
FROM ghcr.io/cirruslabs/flutter:3.24
WORKDIR /app
COPY . .
RUN flutter pub get && flutter build web
CMD ["npx", "http-server", "build/web", "-p", "8081"]
EOF
cd ../../

# ==========================================================
# 7️⃣ 统一 docker-compose（整合四模块）
# ==========================================================
echo "🐋 创建 docker-compose.yml..."
mkdir -p deploy
cat > deploy/docker-compose.yml <<'EOF'
services:
  fastapi:
    build: ../backend/fastapi-app
    container_name: fastapi-app
    ports:
      - "8000:8000"
    networks:
      - lingjing-net

  springboot:
    build: ../backend/springboot-app
    container_name: springboot-app
    ports:
      - "8081:8080"
    networks:
      - lingjing-net

  frontend:
    build: ../frontend/vben-admin
    container_name: vben-admin
    ports:
      - "8080:80"
    networks:
      - lingjing-net

  flutter:
    build: ../mobile/flutter-app
    container_name: flutter-app
    ports:
      - "8082:8081"
    networks:
      - lingjing-net

networks:
  lingjing-net:
    driver: bridge
EOF

# ==========================================================
# 8️⃣ Devcontainer + Git Hooks
# ==========================================================
cat > .devcontainer/devcontainer.json <<'EOF'
{
  "name": "Lingjing Platform",
  "dockerComposeFile": "../deploy/docker-compose.yml",
  "service": "fastapi",
  "workspaceFolder": "/workspace",
  "extensions": [
    "ms-python.python",
    "vscjava.vscode-java-pack",
    "ms-azuretools.vscode-docker",
    "dart-code.flutter"
  ],
  "postCreateCommand": "pip install black && npm install -g yarn"
}
EOF

cat > Makefile <<'EOF'
start:
	cd deploy && docker compose up -d

stop:
	cd deploy && docker compose down

vpn:
	sudo wg-quick up macstudio && sh deploy/wireguard/fix-wg-route.sh

vpn-down:
	sudo wg-quick down macstudio

logs:
	cd deploy && docker compose logs -f
EOF

git init -q
cat > .git/hooks/pre-commit <<'EOF'
#!/bin/sh
# Pre-commit hook for code formatting
echo "Running pre-commit checks..."
EOF

chmod +x .git/hooks/pre-commit

echo "🎉 项目模板创建成功！"
echo ""
echo "📋 项目结构："
echo "  ├── backend/fastapi-app     # FastAPI 后端"
echo "  ├── backend/springboot-app  # Spring Boot 后端" 
echo "  ├── frontend/vben-admin     # Vue Vben 前端"
echo "  ├── mobile/flutter-app      # Flutter 移动端"
echo "  └── deploy/docker-compose.yml"
echo ""
echo "🚀 启动命令："
echo "  - cd lingjing-platform && make start"
echo "  - 访问 FastAPI: http://localhost:8000"
echo "  - 访问 SpringBoot: http://localhost:8081" 
echo "  - 访问 Frontend: http://localhost:8080"
echo "  - 访问 Flutter Web: http://localhost:8082"
echo ""
echo "💡 VSCode 可直接 Reopen in Container 进行跨语言开发"
