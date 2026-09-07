# 更新手冊

所有內容都在 `index.html` 裡。每一種內容在檔案中都有一行註記：

```html
<!-- ✎ 新增一筆：整段複製下面… -->
```

在編輯器裡搜尋 `✎` 就能一次找到全部七個可新增的位置。做法一律是：**複製一段既有的、改掉裡面的字**。

中英雙語的寫法固定是兩個 span：

```html
<span class="zh">中文</span><span class="en">English</span>
```

論文標題、期刊名這類本來就是英文的，不用包 span，直接寫。**兩個 span 之間不要留空白或換行**，否則中文模式下會多出一個空格。

---

## 1. 新增一篇論文

搜尋 `id="papers"`，複製任一段：

```html
<div class="entry"><div class="year">2026</div><div>
  <p class="t">論文英文標題</p>
  <p class="m"><em>期刊名</em> · IF 0.0 <span class="q1">Q1</span></p></div></div>
```

- `<span class="q1">` 是那個綠色小標籤，寫 `Q1`、`Q2` 都可以；沒有就整個拿掉
- 新的放最上面（清單是由新到舊）

## 2. 新增一個研究計畫

同樣在 `id="papers"` 區塊內，第二個清單：

```html
<div class="entry"><div class="year">2026</div><div>
  <p class="t"><span class="zh">計畫中文名稱</span><span class="en">Project title in English</span></p>
  <p class="m"><span class="zh">補助單位 · 計畫主持人</span><span class="en">Funding body · PI</span></p></div></div>
```

## 3. 新增一個產學案例（含圖片）

搜尋 `id="translation"`，複製任一個 `<article class="case">`。

先把圖片處理好：

1. 圖片放進 `assets/`，命名為 `case-你的名字.webp`（或 `.jpg`）
2. **同時要有一張縮圖**，命名為 `case-你的名字-t.webp`——版面上顯示的是縮圖，點開燈箱看的是大圖
3. 若不想做兩種尺寸，兩個檔名都指到同一張圖也可以，只是載入會慢一點

```html
<article class="case">
  <div class="case-body">
    <p class="case-yr">2026</p>
    <h3><span class="zh">案例中文標題</span><span class="en">Case title</span></h3>
    <p><span class="zh">兩三句話說明做了什麼、解決什麼問題。</span><span class="en">Two or three sentences.</span></p>
    <p class="meta"><b><span class="zh">合作廠商</span><span class="en">Partner</span></b>　<span class="zh">公司名稱</span><span class="en">Company</span></p>
    <div class="chips"><span class="chip"><span class="zh">關鍵字</span><span class="en">Keyword</span></span></div>
  </div>
  <div class="case-media two">
    <button type="button" data-lb="case-你的名字" data-cap="圖說中文" data-cap-en="Caption in English"><img src="assets/case-你的名字-t.webp" alt="圖片說明" loading="lazy" decoding="async"></button>
  </div>
</article>
```

圖片數量對應 `case-media` 的 class：

| 圖片張數 | class |
|---|---|
| 1 張 | `<div class="case-media">` |
| 2 張 | `<div class="case-media two">` |
| 3 張 | `<div class="case-media three">` |

案例的左右排列會自動交替，不用管順序。

## 4. 新增一個獎項

搜尋 `id="honors"`，複製任一個 `<li>`：

```html
<li><span class="zh">獎項中文名稱</span><span class="en">Award name in English</span>
  <span class="zh">補充說明（可省略整行）</span><span class="en">Optional note</span></li>
```

第二行那組 span 是灰色的小字補充，不需要就整行刪掉。

## 5. 新增一則媒體／專欄

搜尋 `id="outreach"` 的第三個清單（`專欄文章與節目連結`）：

```html
<div class="entry"><div class="year">2026</div><div>
  <p class="t"><a href="連結網址" target="_blank" rel="noopener">標題<span class="ext">↗</span></a></p>
  <p class="m"><span class="src">媒體名稱</span><span class="zh">關鍵字・關鍵字</span><span class="en">Keywords</span></p></div></div>
```

- `<span class="src">` 是深色的來源小標籤
- `<span class="ext">↗</span>` 是外部連結的箭頭符號，記得留著
- **貼上連結後請自己開一次確認能通**，站上其他連結都是驗證過的

若同時想放圖（節目截圖之類），在上面的圖片畫廊區塊複製一個 `<button>`：

```html
<button type="button" data-lb="media-你的名字" data-cap="圖說" data-cap-en="Caption">
  <span class="ph"><img src="assets/media-你的名字-t.webp" alt="說明" loading="lazy" decoding="async"></span>
  <span class="cap"><b><span class="zh">標題</span><span class="en">Title</span></b><span><span class="zh">來源 · 年份 · 身分</span><span class="en">Source · year · role</span></span></span></button>
```

書封請放在 `出版與譯著` 那個 `<div class="gal covers rv">` 裡（`covers` 這個 class 會讓圖片以完整比例顯示、不裁切）。

## 6. 新增一項公共服務

搜尋 `id="service"`，左欄是中央部會與法人，右欄是學協會與產業：

```html
<li><span class="zh">單位　職務</span><span class="en">Role, organisation</span></li>
```

## 7. 新增一筆教練指導成績

搜尋 `id="mentoring"` 的表格，複製任一個 `<tr>`：

```html
<tr><td class="num">2026</td><td><span class="zh">競賽名稱</span><span class="en">Competition</span></td><td><span class="zh">等級・項目</span><span class="en">Level · event</span></td><td class="num"><b>1</b></td><td><span class="zh">選手姓名</span><span class="en">Athlete</span></td><td><span class="zh">身分</span><span class="en">Role</span></td></tr>
```

名次 1–3 名請包 `<b>` 讓它變粗，4 名以後不用。

---

## 8. 換首頁的大頭照

把新照片存成 `assets/portrait.jpg`（正方形、800×800 以上），覆蓋舊檔，再把 `assets/portrait.webp` 刪掉即可，不必改程式。

社群分享預覽圖是 `assets/og-image.jpg`（1200×630），要換就直接覆蓋。

## 9. 換首頁那句話

搜尋 `class="tagline"`。`<em>` 包起來的那一段會有漸層色，其餘是純黑。

## 10. 改「關鍵數據」那四個數字

搜尋 `class="stats"`。`<b>` 裡的 `<i>` 是那個小小的加號，不要就刪掉。

---

## 圖片處理建議

網站上的圖都是 WebP 格式，比 JPG 小很多。手邊如果只有 PNG／JPG，在終端機執行（需要 Python 的 Pillow 套件）：

```bash
python3 -c "from PIL import Image; im=Image.open('原圖.png').convert('RGB'); im.thumbnail((1600,1600)); im.save('assets/新名字.webp','WEBP',quality=82); im.thumbnail((720,720)); im.save('assets/新名字-t.webp','WEBP',quality=80)"
```

這行會一次產生大圖與縮圖兩個檔案。

---

## 改完之後

1. GitHub 上點開檔案 → 鉛筆圖示 → 貼上修改 → Commit，約 1 分鐘生效
2. 順手把 `sitemap.xml` 裡的 `<lastmod>` 改成當天日期
3. 內容有大幅新增時，到 Google Search Console 的「網址審查」按一次「要求建立索引」

## 改壞了怎麼辦

GitHub 每次 Commit 都是一個版本。到 repository 的 **Commits** 頁面，找到改壞之前的那一次，點進去 → 右上角 `...` → **Revert**，就會回到上一個正常版本。
