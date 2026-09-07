#!/bin/bash
# 一鍵部署到 GitHub Pages。執行前請先跑過 gh auth login。
set -e
cd "$(dirname "$0")"

USER=$(gh api user --jq .login)
REPO="${USER}.github.io"
URL="https://${USER}.github.io/"

echo "▶ GitHub 帳號：${USER}"
echo "▶ 將建立 repository：${REPO}"
echo "▶ 網站網址：${URL}"
echo

# 1. 把預設網址換成正式網址
echo "① 替換預設網址…"
sed -i '' "s|https://example.github.io/|${URL}|g" index.html sitemap.xml robots.txt
echo "   index.html $(grep -c "${URL}" index.html) 處、sitemap.xml、robots.txt 已更新"

# 2. 提交
echo "② 提交變更…"
git add -A
git -c user.name="${USER}" -c user.email="wingnice@gmail.com" \
    commit -q -m "設定正式網址 ${URL}" || echo "   （無變更）"

# 3. 建 repo 並推送
echo "③ 建立 repository 並推送…"
if gh repo view "${REPO}" >/dev/null 2>&1; then
  echo "   ${REPO} 已存在，直接推送"
  git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/${REPO}.git"
  git push -u origin main
else
  gh repo create "${REPO}" --public --source=. --push \
     --description "吳旻寰 教授｜智慧醫療與代謝生理實驗室 — 東海大學高齡健康與運動科學研究所"
fi

# 4. 開啟 Pages
echo "④ 開啟 GitHub Pages…"
gh api -X POST "repos/${USER}/${REPO}/pages" \
   -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1 \
   && echo "   已啟用" \
   || echo "   （Pages 可能已啟用，略過）"

echo
echo "✓ 完成。等 1–2 分鐘後開啟：${URL}"
echo "  下一步：到 Google Search Console 提交 sitemap，步驟見 README.md 第二節。"
