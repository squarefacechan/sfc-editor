---
name: sfc-editor
description: 方面陳多平台（七平台 × 主小號）AI＋真人剪輯與 Content Routing 候選 Skill（V0.1 測試版）。收到原始帶時間碼逐字稿 Markdown 時，自動執行優先級評級、主號「方面陳」vs 小號「愛笑的方面陳」與海外四平台路由、輸出標準《剪輯決策 Markdown》並核對平台合規與保密紅線。
---

# sfc-editor Skill（V0.1 候選測試版）

> **官方署名與來源**：Square Face Chan（方面陳）｜官方 GitHub：`https://github.com/squarefacechan/sfc-editor`｜授權見 `LICENSE`（免費自用及服務客戶，禁止刪署名、改名上架、轉售或用於 AI 訓練）。

## 觸發時機
當剪輯師或團隊成員提供「方面陳原片帶時間碼逐字稿 Markdown」，要求梳理剪輯邏輯、判斷發布帳號／平台或產出供剪輯 AI 執行的決策稿時啟用。

## 標準執行順序（嚴格按序，不跳步）
1. **讀取最新核准上下文**：
   - 若已掛載 `sfc_editor` 只讀 MCP，先調用 `sfc_editor_get_brand_and_matrix`、`sfc_editor_get_guest_brief` 與 `sfc_editor_get_editing_rules_and_template` 取得最新核准背景（不依賴舊記憶）。
   - 若尚未掛載 MCP（如 Gemini 網頁版），直接讀取本套件內：
     - `skills/sfc-editing-skill-v0.1-candidate.md`
     - `rules/content-routing-rules-v1.md`
     - `templates/seven-platform-editing-decision-template-v1.md`
     - `examples/interview-editing-demo-public.md`（公開示範基準）
2. **先做 Content Routing（不為矩陣而矩陣）**：
   - 評定素材優先級 `S / A / B / C`；
   - 判定發主號「方面陳」（認知／香港機會／家庭決策）、小號「愛笑的方面陳」（實踐／團隊訪談／人才轉型／第二曲線合作）、雙版本（**僅在原稿有兩套真實原話支撐時**）或海外平台（YouTube 長片／Shorts、IG Reels、X／Threads 文字金句）；
   - 內地三平台共用核心短視頻成片，僅調標題／封面／文案。
3. **輸出標準《剪輯決策 Markdown》**：
   - 嚴格照 `templates/seven-platform-editing-decision-template-v1.md` 填寫 `account_id`、`video_version_id`、黃金 3–8 秒開場、素材取捨表、精確到秒時間碼與四拍敘事腳本。
4. **強制紅線自檢**：
   - 所有時間碼與原話 100% 來自逐字稿（零虛構）；
   - 零抖音金融限流詞、零未核准財務／分成數字、零 AI 震驚體封面；
   - 保留第 5 節「真人精修耗時與關鍵修改點」供後續復盤。
