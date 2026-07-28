#!/bin/bash

echo "=============================="
echo "🛑 結束工作流程 (Ending)..."
echo "=============================="

# 1. 驗證尚未完成的工作
echo "🔍 驗證今日工作事項完成度 (todo.md)..."
if [ -f "todo.md" ]; then
    echo "--- 目前的工作清單狀態 ---"
    cat todo.md
    echo "--------------------------"
    
    # 統計未完成與已完成的任務
    uncompleted=$(grep -c "\- \[ \]" todo.md)
    completed=$(grep -c -E "\- \[[xX]\]" todo.md)
    
    echo "📊 任務統計: 已完成 $completed，未完成 $uncompleted"
    if [ "$uncompleted" -gt 0 ]; then
        echo "⚠️ 提醒：還有 $uncompleted 項工作尚未完成！"
    else
        echo "🎉 太棒了！今天的所有工作都已完成！"
    fi
else
    echo "⚠️ 找不到 todo.md，將跳過任務驗證。"
fi

# 2. 撰寫工作日誌 (Logs)
echo ""
echo "📝 撰寫工作日誌..."
log_date=$(date +%Y-%m-%d)

# 讀取使用者輸入的日誌摘要
echo "請輸入今日工作日誌摘要 (直接按 Enter 結束):"
read -r user_log

if [ ! -f "logs.md" ]; then
    echo "# 📝 工作日誌 (Logs)" > logs.md
fi

# 寫入 logs.md
{
    echo ""
    echo "## 📅 日誌日期: $log_date"
    echo "### 🌟 完成的工作"
    if [ -f "todo.md" ]; then
        grep -E "\- \[[xX]\]" todo.md || echo "無"
    else
        echo "無"
    fi
    echo "### 💬 開發細節/備忘錄"
    if [ -z "$user_log" ]; then
        echo "無"
    else
        echo "$user_log"
    fi
    echo "---"
} >> logs.md

echo "✅ 工作日誌已成功寫入 logs.md"

# 3. 備份/提交交接文件與日誌至 GitHub
echo ""
echo "📤 正在提交並推送變更至 GitHub..."
git add README.md todo.md logs.md handover.md startup.sh ending.sh 2>/dev/null
git commit -m "chore: 結束工作備份 - $log_date"
git push origin main

echo "=============================="
echo "👋 結束程序完成，辛苦了！"
echo "=============================="
