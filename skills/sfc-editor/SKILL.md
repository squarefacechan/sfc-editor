---
name: sfc-editor
description: 方面陳（Square Face Chan）一鍵式 AI＋真人多平台剪輯與 Content Routing 預設 Workflow（V0.1.1 候選版）。當剪輯師提交原片帶時間碼逐字稿 Markdown 並說「請用 SFC-Editor 處理」時，自動依序調用 SFC-Brain、SFC-Global 與 SFC-Editor 規則，免手動協調即輸出標準《七平台 × 主小號剪輯決策 Markdown》與真人修改／審核反饋欄。
---

# SFC-Editor 一鍵預設 Workflow（V0.1.1 候選測試版）

> **官方署名與來源**：Square Face Chan｜方面陳 ｜ 官方網站：`https://squarefacechan.com` ｜ 官方 GitHub：`https://github.com/squarefacechan/sfc-editor` ｜ 授權見 `LICENSE`（免費自用及服務客戶，禁止刪署名、改名上架、轉售或用於 AI 訓練）。

## 一句話觸發規則
只要使用者提供「帶時間碼逐字稿 Markdown」並輸入 **`請用 SFC-Editor 處理`**（或同等要求），AI **不得要求使用者手動指定去查 Brain 還是 Global**，必須自主完整執行以下 5 步預設 Workflow：

### Step 1｜自動讀取 `SFC-Brain` 核准知識
- **MCP 模式**：自動調用 `sfc_editor_get_brand_and_matrix`（Square Face Chan｜方面陳 IP 定位、主小號分工、歷史爆款）與 `sfc_editor_get_guest_brief`（若逐字稿涉及嘉賓，由受限只讀 MCP 提供已核准脫敏簡報，不在公開／分發倉庫明文存放未公開嘉賓個資）。
- **免 MCP 模式（Gemini 網頁版）**：直接讀取本倉庫 `skills/sfc-editing-skill-v0.1-candidate.md` 與 `rules/content-routing-rules-v1.md`。

### Step 2｜自動讀取 `SFC-Global` 海外平台策略（具自動回退）
- **MCP 模式**：自動調用 `sfc_editor_get_global_platform_strategy` 取得 YouTube / Instagram / X / Threads 最新市場與平台適配規則（含版本號）。
- **自動回退保護**：若 Global 策略尚未接通或為免 MCP 模式，自動沿用 `rules/content-routing-rules-v1.md`（V1.1 候選規則）並於決策單標明版本，**絕不阻塞剪輯**。

### Step 3｜自動載入剪輯規則與標準模板
- 調用 `sfc_editor_get_editing_rules_and_template`（或讀取 `templates/seven-platform-editing-decision-template-v1.md`）。嚴格區分「已確認事實」與「AI 候選方法（`ai_candidate_unverified`）」。

### Step 4｜執行 Content Routing 並輸出標準《七平台剪輯決策 Markdown》
1. 先判素材優先級 `S / A / B / C`；
2. 判定主號「方面陳」（`dy_main`/`wx_main`/`xhs_main` 共用核心成片）、小號「愛笑的方面陳」（`dy_sub`/`wx_sub`/`xhs_sub`，**僅在原稿有充分真實原話支撐時拆版**）及海外四平台（`yt_main` 長片／Shorts、`ig_main` Reels、`x_main`/`threads_main` 零工時文字串）；
3. 標紅所有必刪合規紅線（如敏感表述、口誤、未核實財務數字），並輸出精確到秒的四拍時間碼腳本（100% 源自原稿，零虛構）。

### Step 5｜強制附帶《真人修改與審核反饋回執欄》（閉環寫回 `SFC-Brain`）
每份決策 MD 底部必須附帶以下標準反饋欄，由剪輯師精修與董事長審核後填寫 3 行，交內部 Workflow 寫回 `SFC-Brain` 持續改善剪輯 Skill：
- `AI 初稿耗時` / `真人精修耗時` / `修改輪次` / `董事長審核耗時`
- `真人關鍵修改點`（AI 哪裡剪得不好或改了哪個開場／轉場）
- `董事長審核意見與可沉澱新規律`（待多輪驗證後升級剪輯 Skill）
