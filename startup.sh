#!/bin/bash

echo "=============================="
echo "🚀 啟動開發環境 (Startup)..."
echo "=============================="

# 1. 與 GitHub 同步
echo "🔄 同步 GitHub 儲存庫..."
git pull origin main --rebase
git push origin main

# 2. 讀取專案文件
echo ""
echo "📖 讀取專案文件..."
if [ -f "README.md" ]; then
    echo "--- README.md ---"
    cat README.md
    echo "-----------------"
else
    echo "⚠️ 找不到 README.md"
fi

if [ -f "handover.md" ]; then
    echo "--- handover.md ---"
    cat handover.md
    echo "-------------------"
else
    echo "⚠️ 找不到 handover.md (工作交接檔)"
fi

if [ -f "logs.md" ]; then
    echo "--- logs.md ---"
    cat logs.md
    echo "---------------"
elif [ -d "logs" ]; then
    echo "--- logs/ 目錄內容 ---"
    ls -la logs/
    echo "----------------------"
else
    echo "⚠️ 找不到 logs 文件或目錄"
fi

# 3. 列出今天的工作事項
echo ""
echo "📋 今天的工作事項 (ToDo List):"
if [ -f "todo.md" ]; then
    cat todo.md
else
    echo "📝 尚未建立今日的工作事項。即將為您建立 todo.md 範本..."
    cat << 'EOF' > todo.md
# 📋 今日工作事項 - $(date +%Y-%m-%d)

- [ ] 任務 1：設定專案環境
- [ ] 任務 2：撰寫核心邏輯
- [ ] 任務 3：執行單元測試
EOF
    cat todo.md
fi

echo "=============================="
echo "✅ 啟動程序完成，祝您開發順利！"
echo "=============================="
