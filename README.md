# Vocab Master

## 本機測試（Windows）
安裝 Python 3，解壓縮後在此資料夾開啟終端機，執行 `python -m http.server 8000`，瀏覽 http://localhost:8000 。不要直接雙擊 HTML 測試離線功能。首次開啟需完成 Service Worker 快取。

## GitHub Pages 免費部署
1. 登入 github.com，建立 Public repository，例如 vocab-master。
2. 將本資料夾內所有檔案上傳到 repository 根目錄（不是 ZIP，也不是外層資料夾），Commit changes。
3. Settings → Pages → Build and deployment → Deploy from a branch → main → / (root) → Save。
4. 等待 Pages 顯示部署網址，例如 https://你的帳號.github.io/vocab-master/ 。
5. iPhone：Safari 開啟網址 → 分享 → 加入主畫面（若有「以網頁 App 開啟」請啟用）。Android：Chrome 選單 → 安裝應用程式或加入主畫面。Windows：Edge/Chrome 網址列安裝圖示或選單。
6. 第一次連網開啟後，再切換飛航模式測試單字卡、測驗及紀錄。更新程式時請修改 sw.js 的 CACHE 版本。

## 匯入
下載 APP 內 CSV 範本，使用 Excel 編輯並儲存 UTF-8 CSV，或直接匯入 .xlsx（第一次需連網載入 SheetJS）。第一列欄位 word,meaning,pos,definition,example,translation,category,image。word、meaning 必填；image 可填 emoji 或 HTTPS 圖片網址。遠端圖片不保證離線。內建 12 個示範單字使用 emoji。重複英文拼字會略過（不同詞義也會略過）。JSON 備份包含進度，還原會覆蓋本機資料。瀏覽器清除資料可能造成遺失，請定期備份。

## 雲端同步（選用）
在 supabase.com 建立免費方案專案，在 SQL Editor 執行 cloud.sql 一次。確認 Authentication 啟用 Email 登入。從專案設定取得 Project URL 及 publishable/anon key（絕不可使用 service_role 或 secret key）。APP 設定填入 URL、key、Email、密碼，註冊並確認郵件，再登入。按上傳將整份本機資料寫入自己的帳號，另一台裝置登入後按下載。這是手動整份覆蓋同步，不會合併衝突；每次切換裝置前先上傳、再下載，先備份。登入狀態只在目前頁面有效。免費額度、休眠與郵件限制依服務商政策。

## AI（選用）
免費手動：單字庫輸入主題及數量，複製 AI 指令到 ChatGPT，將純 CSV 貼回 APP，確認內容再匯入。
本機自動：Windows 安裝 ollama.com 的 Ollama，執行 `ollama pull qwen2.5:3b`。本機測試時，需設定 OLLAMA_ORIGINS 為 http://localhost:8000 並重啟 Ollama（依安裝方式設定環境變數），確認服務在 http://localhost:11434。APP 設定填入網址與模型，單字庫按本機 AI 生成。生成後人工確認 CSV 再匯入。HTTPS 網站、手機、跨來源及區域網路權限可能阻擋本機 API；不要將 Ollama 無驗證地公開到網際網路。手機建議使用手動方式。模型需硬體資源，內容可能有錯。

## 提醒
設定提醒時間並允許通知；APP 開啟時每 15 秒檢查。手機鎖屏、背景或關閉時不能保證提醒。可另用手機內建提醒事項設定每日重複通知。真正背景推播需額外伺服器與排程，未包含。

## 檢查範圍
JavaScript 語法檢查通過；尚未實機測試 iOS/Android、雲端帳號或 Ollama。核心功能無付費 API。此為可部署的第一版，非已上架或已託管服務。
