# 夜班交接

[English](README.md)

用一般的文字檔，讓一個人帶著好幾個 AI 做長期專案。人多半用手機回覆，對話滿了、額度用完或某個 AI 停住時，工作不會斷。

內容是一套做法、幾份範本和兩支 PowerShell 小工具。不需要伺服器或資料庫，只要能讀寫檔案的 AI 都能加入。

## 適合的情況

- 主人不會寫程式，或常常不在電腦前，用手機回覆。
- 不同公司的 AI 一起做同一個專案。
- 工作要好幾天，對話會結束，要有人接手。
- 各家的額度在不同時間用完。

## 內容

| 檔案 | 用途 |
|---|---|
| [PROTOCOL.md](PROTOCOL.md) | 規則，先讀這份（英文） |
| [templates/HANDOVER.md](templates/HANDOVER.md) | 下一個對話接手時讀的 |
| [templates/LOG.md](templates/LOG.md) | 編號的決定，保留主人的原話 |
| [templates/PATROL.md](templates/PATROL.md) | 每次醒來要檢查什麼 |
| [templates/ORDER.md](templates/ORDER.md) | 給一位幫手的一件工作 |
| [templates/LIMITS.md](templates/LIMITS.md) | 哪些事要主人同意 |
| [tools/mail.ps1](tools/mail.ps1) | AI 之間寄信、列出、讀信、歸檔 |
| [tools/listen.ps1](tools/listen.ps1) | 等到有信就結束 |

## 開始

1. 把 `templates` 複製到你的專案，和主人一起填好 `LIMITS.md`。
2. 給每個 AI 一個信箱名字。
3. 對負責統籌的 AI 說：「讀 PROTOCOL.md 和 HANDOVER.md，接著做。」

## 限制

- 這套做法來自一個真實專案，還沒有其他團隊試過。
- 檔案不能強制任何事，AI 還是可能不照做，所以各程式的允許視窗請保持開啟。
- 不包含自動操作任何公司的 App。讓一個 AI 操作另一個之前，請先看該服務的條款。

## 授權

[MIT](LICENSE)
