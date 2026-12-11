# 安裝、使用與版本更新說明（給剪輯師）

本工具包設計目標：**100% 沿用您現有的 `原片 → 帶時間碼逐字稿 MD → Gemini → 剪輯決策 MD → 剪輯 AI 初剪 → 真人精修 → 審核` 流程**，讓 AI 自動理解方面陳的思維、主小號定位、七平台分發與合規紅線，減少反覆溝通與返修。

---

## 一、安裝與下載（任選一種）

### 方法 1：使用 Git（推薦，日後一鍵更新）
```bash
git clone https://github.com/squarefacechan/sfc-editor.git sfc-editor
cd sfc-editor
```

### 方法 2：直接下載 ZIP
在私人 GitHub 倉庫頁面點擊 **Code → Download ZIP** 解壓即可使用。

---

## 二、日常使用流程

### 模式 A｜Gemini 網頁版／App（免 MCP，今日立即可用）
1. 開始處理一條新原片時，在 Gemini 對話中附上本倉庫的 3 份核心檔：
   - `skills/sfc-editing-skill-v0.1-candidate.md`
   - `rules/content-routing-rules-v1.md`
   - `templates/seven-platform-editing-decision-template-v1.md`
   （若是訪談片，可一併附上示範範例 `examples/interview-editing-demo-public.md`）
2. 附上您的 **原片帶時間碼逐字稿 Markdown**，給 Gemini 下達指令：
   > 「請嚴格按照這套方面陳剪輯 Skill（候選版）與主小號七平台 Content Routing 規則，對這份帶時間碼逐字稿先判斷優先級與適合帳號／平台，再依照標準模板輸出《剪輯決策 Markdown》。所有引語與時間碼必須 100% 來自原稿，不可虛構，並逐項勾選合規紅線。」
3. 快速核對 AI 輸出的決策 MD（重點看：主小號是否合理、有無虛構原話、有無敏感詞），即可直接交給您的剪輯 AI 執行初剪 → 您真人精修 → 交方面陳審核。
4. 在決策單第 5 節簡要記下 **您的真人精修耗時與 1–2 條關鍵修改點**，供團隊持續優化剪輯 Skill。

### 模式 B｜未來接入遠端 `sfc_editor` MCP（自動同步最新核准知識）
- 待遠端 MCP 上線並取得您專屬的 `editor_readonly` Token 後，按 [../mcp/README.md](../mcp/README.md) 配置即可；屆時無須每次手動貼規則與嘉賓背景，AI 會自動拉取最新核准版本。

---

## 三、版本更新方式

每當團隊升級剪輯 Skill、規則或模板並通知更新時：
- **Git 使用者**：在倉庫目錄執行 `git pull` 即可同步最新版（查看 `VERSION` 與 `CHANGELOG.md` 確認變更）。
- **ZIP 使用者**：重新下載最新 Release ZIP 覆蓋舊版文件（留意保留您自己尚未提交的本機專案決策單）。
