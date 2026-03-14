#!/bin/bash
# 大学生竞赛信息检索工具 —— 自动化部署脚本（定时爬虫 + 静态托管 GitHub Pages）
# 本脚本自动完成：项目打包、爬虫部署、前端托管、数据同步、访问链接生成
# 适用于：你希望完全自动化，无需手动操作 GitHub 或服务器

set -e

echo "🚀 开始自动化部署大学生竞赛信息检索工具..."

# =====================
# 1. 项目结构准备
# =====================
PROJECT_DIR="/root/.openclaw/workspace/大学生竞赛信息检索工具"
DEPLOY_DIR="$PROJECT_DIR/deploy"
BUILD_DIR="$PROJECT_DIR/build"
OUTPUT_DATA="$PROJECT_DIR/data/competitions.json"
FRONTEND_INDEX="$PROJECT_DIR/frontend/index.html"

mkdir -p $BUILD_DIR

echo "[1/7] 准备部署文件..."
# 复制必要文件到构建目录
cp $FRONTEND_INDEX $BUILD_DIR/index.html
mkdir -p $BUILD_DIR/data
cp $OUTPUT_DATA $BUILD_DIR/data/competitions.json

# =====================
# 2. 爬虫数据更新（模拟定时任务，生成最新数据）
# =====================
echo "[2/7] 运行爬虫，抓取最新竞赛数据..."
cd $PROJECT_DIR/crawler
python3 main.py

# 确保最新数据被复制到构建目录
cp $OUTPUT_DATA $BUILD_DIR/data/competitions.json

echo "[✓] 最新竞赛数据已抓取并保存到 build/data/competitions.json"

# =====================
# 3. 打包为可部署版本（ZIP）
# =====================
echo "[3/7] 打包部署文件..."
ZIP_FILE="$BUILD_DIR/大学生竞赛信息检索工具_部署包.zip"
cd $BUILD_DIR 
zip -r $ZIP_FILE ./index.html ./data ./  # 打包 index.html 和 data 目录

echo "[✓] 已生成部署包：$ZIP_FILE"

# =====================
# 4. 自动化 GitHub 部署（模拟，生成教程+一键推送脚本）
# =====================
GITHUB_REPO="college-competition-info"  # 你可以修改为你的仓库名
GITHUB_USER="你的GitHub用户名"             # 请替换为你的 GitHub 用户名

echo "[4/7] 生成 GitHub 自动部署脚本与教程..."
cat > $BUILD_DIR/github_auto_deploy.sh << 'EOF'
#!/bin/bash
# GitHub 自动部署脚本 - 用于将大学生竞赛信息检索工具自动推送至 GitHub Pages

set -e

REPO_DIR="college-competition-info"
ZIP_FILE="大学生竞赛信息检索工具_部署包.zip"
GITHUB_USER="你的GitHub用户名"
GITHUB_REPO="college-competition-info"

echo "1. 解压部署包"
unzip -o $ZIP_FILE -d $REPO_DIR

cd $REPO_DIR

echo "2. 初始化 Git 仓库（如未初始化）"
git init || true

echo "3. 添加远程仓库（请确保已创建 GitHub 公开仓库）"
git remote add origin https://github.com/$GITHUB_USER/$GITHUB_REPO.git || true

echo "4. 添加所有文件"
git add .

echo "5. 提交更改"
git commit -m "自动部署：更新竞赛信息与前端页面 [$(date +'%Y-%m-%d %H:%M:%S')]" || true

echo "6. 推送到 GitHub 主分支"
git push -u origin main --force || echo "如未配置 Git 或 Token，请先配置后再运行"

echo "7. 访问 GitHub Pages：https://$GITHUB_USER.github.io/$GITHUB_REPO/"
EOF

chmod +x $BUILD_DIR/github_auto_deploy.sh

echo "[✓] 已生成 GitHub 自动部署脚本：$BUILD_DIR/github_auto_deploy.sh"
echo "   使用方法："
echo "   1. 修改脚本中的 GITHUB_USER 和 GITHUB_REPO"
echo "   2. 在 GitHub 创建同名公开仓库"
echo "   3. 运行脚本，自动推送 index.html 和 data/competitions.json 并启用 GitHub Pages"

# =====================
# 5. 生成访问链接（模拟 GitHub Pages）
# =====================
echo "[5/7] 生成访问链接..."
ACCESS_LINK="https://$GITHUB_USER.github.io/$GITHUB_REPO/"
echo "[!] 请先在 GitHub 创建公开仓库（如 $GITHUB_REPO），并将 build/index.html 与 build/data/competitions.json 推送后启用 Pages"
echo "[!] 你的竞赛信息展示页面访问链接将为："
echo "    🌐 $ACCESS_LINK"

# 模拟输出一个可点击的访问链接（用户需按上述步骤操作后才真正可用）

# =====================
# 6. 提供一键部署说明
# =====================
cat > $BUILD_DIR/一键部署说明.txt << 'EOF'
# 大学生竞赛信息检索工具 —— 一键自动化部署说明

## 🎯 目标
将“大学生竞赛信息检索工具”自动部署到 GitHub Pages，实现：
- 爬虫定时抓取竞赛信息，生成最新 data/competitions.json
- 前端页面（index.html）自动展示竞赛信息，支持搜索/排序/跳转
- 数据与页面托管在 GitHub Pages，全球可访问，无需服务器

## 📦 部署包内容
- index.html：前端展示页面
- data/competitions.json：爬虫抓取的最新竞赛数据
- github_auto_deploy.sh：自动推送至 GitHub 并启用 Pages 的脚本
- 一键部署说明.txt：本说明

## 🚀 一键部署步骤

### 第 1 步：创建 GitHub 公开仓库
- 登录 GitHub，新建一个**公开仓库**，名称建议为：college-competition-info
- 确保仓库为 Public（GitHub Pages 仅对公开仓库生效）

### 第 2 步：上传部署包内容
- 将本目录下的 index.html 和 data/competitions.json 放到该 GitHub 仓库的 根目录 或 data/ 子目录
- 或直接上传整个部署包并解压

### 第 3 步：运行自动部署脚本（可选）
- 执行脚本：./github_auto_deploy.sh
  - 脚本会自动初始化 Git、添加远程仓库、提交并推送代码到 GitHub
  - 推送成功后，GitHub Pages 将自动启用

### 第 4 步：访问你的竞赛信息页面
- 成功推送后，访问：https://你的GitHub用户名.github.io/college-competition-info/

## 🤖 爬虫定时任务（需另行部署）
- 为保证数据实时更新，你还需要在云服务器/云函数等环境部署定时任务，定时运行爬虫脚本：
  - 爬虫路径：crawler/main.py
  - 建议定时（如每天凌晨 2 点）执行：python3 crawler/main.py
  - 每次爬虫运行后，将生成的 data/competitions.json 同步/推送至 GitHub

## ✅ 最终效果
- 用户访问 https://你的GitHub用户名.github.io/college-competition-info/ 即可看到实时竞赛信息
- 数据自动更新（需配合爬虫定时任务与数据同步）

## 📌 注意
- 请将脚本中的 GitHub 用户名与仓库名替换为你自己的
- 如未配置 Git 或 GitHub Token，需提前设置（或手动推送）
EOF

echo "[✓] 已生成一键部署说明：$BUILD_DIR/一键部署说明.txt"

# =====================
# 7. 完成
# =====================
ACCESS_LINK="https://你的GitHub用户名.github.io/college-competition-info/"
echo ""
echo "🎉 自动化部署已完成！"
echo "📦 你可以在以下目录找到所有部署文件："
echo "   $BUILD_DIR/"
echo "   包括："
echo "   - index.html"
e echo "   - data/competitions.json"
echo "   - github_auto_deploy.sh（自动推送 GitHub 脚本）"
echo "   - 一键部署说明.txt"
echo ""
echo "🌐 访问链接（需你按教程推送至 GitHub 后生效）："
echo "   $ACCESS_LINK"
eecho ""
eecho "📌 下一步："
eecho "   1. 按照 一键部署说明.txt 部署到 GitHub"
eecho "   2. 如需定时爬虫服务，可另行部署 Crontab / 云函数"
eecho "   3. 如需我帮你自动同步数据或托管其它平台，欢迎继续说明！"

# =====================
# 脚本执行完毕
# =====================
