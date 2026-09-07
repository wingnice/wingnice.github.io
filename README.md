# 智慧醫療與代謝生理實驗室 — 網站

吳旻寰 教授｜東海大學 高齡健康與運動科學研究所

純靜態網站，零框架、零建置工具。所有內容都寫在 `index.html` 這一個檔案裡，用任何文字編輯器就能改。

```
index.html      ← 網站本體（內容、樣式、程式全在這一個檔）
assets/         ← 所有圖片（已壓縮為 WebP，共約 3 MB）
sitemap.xml     ← 給 Google 的網站地圖
robots.txt      ← 允許搜尋引擎索引
.nojekyll       ← 讓 GitHub Pages 原樣輸出檔案，不要跑 Jekyll
UPDATE.md       ← 日後自行更新內容的操作手冊
```

---

## 一、部署（GitHub Pages）

免費、無流量費、不會過期、Google 索引良好，改內容只要編輯檔案即可。

### 步驟

1. 註冊 / 登入 [github.com](https://github.com)

2. 在終端機登入 GitHub CLI（這一步必須由你本人操作，因為要輸入帳號憑證）：

   ```bash
   gh auth login
   ```

   選 `GitHub.com` → `HTTPS` → `Login with a web browser`，把畫面上的代碼貼到瀏覽器完成授權。

3. 建立 repository 並推送（把 `你的帳號` 換成實際的 GitHub 帳號）：

   ```bash
   cd ~/Desktop/wu-lab-site && git init -b main && git add -A && git commit -m "個人學術網站" && gh repo create 你的帳號.github.io --public --source=. --push
   ```

4. 開啟 Pages：

   ```bash
   gh api -X POST repos/你的帳號/你的帳號.github.io/pages -f "source[branch]=main" -f "source[path]=/"
   ```

5. 等 1–2 分鐘，網站會出現在 `https://你的帳號.github.io/`

> **替代方案**：[Netlify Drop](https://app.netlify.com/drop) 可以直接把整個 `wu-lab-site` 資料夾拖上去，30 秒完成，但網址較隨機。
> **自訂網域**：若要用學校網域或自購網域（例如 `wulab.tw`），在 GitHub 的 Settings → Pages → Custom domain 填入，再到網域商設定 DNS。

---

## 二、部署後的三個必做設定

### 1. 換掉預設網址（**這一步沒做，Google 會索引到錯的網址**）

`index.html` 裡有 6 處 `https://example.github.io/`（`canonical`、`og:url`、`og:image`，以及 JSON-LD 的 `url` 與 `image`），`sitemap.xml` 有 2 處、`robots.txt` 有 1 處。

一行指令全部改掉（把 `你的帳號` 換成實際帳號）：

```bash
cd ~/Desktop/wu-lab-site && sed -i '' 's|https://example.github.io/|https://你的帳號.github.io/|g' index.html sitemap.xml robots.txt
```

### 2. 換上你自己的照片

目前用的是 AnkeCare 專欄的公開頭像，解析度只有 361×361，放大會糊。**建議換掉**：

1. 準備一張正方形、800×800 以上的照片
2. 存成 `assets/portrait.jpg`，直接覆蓋現有檔案
3. 把 `assets/portrait.webp` 刪掉（網頁會自動退回讀 `.jpg`）

不需要改任何程式碼。若要連社群分享的預覽圖一起換，`assets/og-image.jpg` 也換成 1200×630 的新圖即可。

### 3. 讓 Google 收錄

網站上線不等於搜尋得到，要主動提交：

1. 開 [Google Search Console](https://search.google.com/search-console)
2. 選「網址前置字元」，填你的網址
3. 驗證所有權：選「HTML 標記」，把它給的那行 `<meta name="google-site-verification" ...>` 貼進 `index.html`。檔案第 11 行附近已經留好位置：

   ```html
   <!-- <meta name="google-site-verification" content="貼上驗證碼"> -->
   ```

   把註解拿掉、填入驗證碼，重新 push，回去按驗證
4. 驗證後，左側「Sitemap」→ 填 `sitemap.xml` → 提交
5. 左側「網址審查」→ 貼上首頁網址 → 「要求建立索引」

通常 3–14 天會出現在搜尋結果。搜尋「吳旻寰 實驗室」「吳旻寰 東海」應該就能找到。

**加速收錄的關鍵不是 SEO 技巧，是外部連結。** 最有效的是請系辦在 [東海師資頁](https://swss.thu.edu.tw/web/teacher/detail_teacher.php?cid=&id=31) 的「個人網頁」欄位放上這個網址；其次是 Google Scholar 個人檔案的「首頁」欄位、東海教師歷程檔案，以及 AnkeCare 專欄作者簡介。

---

## 三、日後怎麼更新

看 **[UPDATE.md](UPDATE.md)** — 每一種內容（論文、計畫、產學案例、獎項、媒體、服務、教練成績）都有可直接複製的 HTML 範本。

更新流程：在 GitHub 上點開檔案 → 鉛筆圖示 → 改完 Commit，約 1 分鐘後生效。順手把 `sitemap.xml` 的 `<lastmod>` 改成當天日期，Google 會比較快重新檢索。

---

## 四、設計說明

視覺主軸是「一條沒有斷過的訊號線」：首屏底部那條波形，左段綠色是分子機轉時期、中段琥珀是臨床轉譯時期、右段藍色是智慧醫療時期，這三個顏色接著貫穿全站的區塊標記。這條線同時就是研究故事本身——它要說的是這三段不是轉行，是同一個問題往下追。

- **風格**：明亮、大留白、大字級，圓角卡片與柔和陰影
- **字體**：系統字體優先（Apple 裝置上是 SF Pro），中文以 Noto Sans TC 補足
- **深色模式**：跟隨系統設定自動切換
- **雙語**：中英文都寫在 HTML 裡（利於 Google 索引兩種語言），用 CSS 顯示其一；語言選擇會記在瀏覽器裡
- **無障礙**：鍵盤操作有清楚焦點框、燈箱可用方向鍵與 Esc 操作且焦點鎖在遮罩內、已尊重系統的「減少動態效果」設定
- **效能**：無任何外部框架或追蹤程式；圖片為 WebP、延遲載入，全站約 3 MB

### 連結說明

網站上所有外部連結都在建置時實際連過、確認回應正常。日後若某個連結失效，直接把該段 `<div class="entry">` 刪掉或換掉即可。
