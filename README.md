# SFC-Editor（sfc-editor）｜Square Face Chan（方面陳）AI ＋ 真人多平台剪輯標準工具包

- **官方作者**：Square Face Chan（方面陳）
- **官方來源**：`https://github.com/squarefacechan/sfc-editor`
- **版本**：`v0.1.2-sfc-candidate`（目前為內部私人倉庫實戰驗證版，正式公開須經董事長確認及法律審閱）
- **產品定位**：一套讓剪輯師與創作者可以直接交給 AI 安裝使用的 **多平台（七平台 × 主小號）Content Routing ＋ AI 剪輯決策工具包**，把「原片 → 逐字稿 → AI 梳理剪輯邏輯 → 剪輯 AI 初剪 → 真人精修」標準化，減少反覆溝通與返修。
- **知識邊界**：
  - **本倉庫（公開層）**：僅分發經核准的方法論、剪輯 Skill、Content Routing 規則、標準模板、去識別公開示範與一鍵安裝腳本。
  - **受限活體知識（MCP 層）**：未公開人物背景、內部經營復盤與團隊專屬上下文，統一由受限只讀 **`SFC-Editor MCP`（`editor_readonly`）** 按可撤銷權杖提供，絕不進入公開倉庫。

---

## 一、一鍵安裝與更新（For AI Agents & Creators）

### 方式 1：標準 Agent Skills CLI（推薦，相容 Claude Code / Codex / Antigravity / Gemini CLI）
```bash
npx -y skills add squarefacechan/sfc-editor --skill sfc-editor
```

### 方式 2：Git 一鍵安裝與更新（給 AI 讀完 README 直接執行）
```bash
# 一鍵安裝（安全只讀，可先加 --dry-run 預覽）
git clone https://github.com/squarefacechan/sfc-editor.git && cd sfc-editor && bash scripts/install.sh

# 一鍵更新（保留本機設定，同步最新 Skill 與規則）
bash scripts/update.sh
```
*(若為獲授權團隊成員並持有專屬遠端只讀 MCP 網址與可撤銷 Token，可於安裝時附加 `--mcp-url "https://<APPROVED_URL>/mcp" --token "<TOKEN>"`，僅寫入本機 `chmod 600` 忽略檔。)*

---

## 二、兩階段運作模式（無須等待 MCP，立刻可用）

- **模式 A（免 MCP，通用創作者與 Gemini 網頁版即刻可用）**：將 `skills/sfc-editing-skill-v0.1-candidate.md`、`rules/content-routing-rules-v1.md`、`templates/seven-platform-editing-decision-template-v1.md` 連同帶時間碼逐字稿 Markdown 交給 AI，即可輸出標準《七平台剪輯決策 Markdown》，直接接回原有剪輯 AI 初剪與真人精修。
- **模式 B（獲授權團隊接通受限只讀 MCP）**：AI 自動讀取最新核准背景與規則，權限隨時可於伺服器端撤銷。

---

## 三、目錄結構

| 路徑 | 說明 |
|---|---|
| `skills/sfc-editor/SKILL.md` | 標準 Agent Skill 入口（供 AI 自動識別） |
| `skills/sfc-editing-skill-v0.1-candidate.md` | 方面陳剪輯 Skill V0.1 候選版 |
| `rules/content-routing-rules-v1.md` | 主號「方面陳」vs 小號「愛笑的方面陳」＋ 海外四平台分發規則 |
| `templates/seven-platform-editing-decision-template-v1.md` | 統一《七平台 × 主小號剪輯決策 Markdown》模板（含追蹤鍵與驗收 KPI） |
| `examples/interview-editing-demo-public.md` | 去識別人物訪談公開剪輯示範 |
| `mcp/gemini-mcp-config.template.json` ＋ `mcp/README.md` | 遠端只讀 MCP 客戶端配置模板（無真實域名或金鑰） |
| `scripts/install.sh` ＋ `scripts/update.sh` | 一鍵安裝與更新腳本 |
| `docs/INSTALL_USAGE_AND_UPGRADE.md` | 完整安裝、使用與版本更新指南 |
| `LICENSE` ＋ `NOTICE` ＋ `PROVENANCE.md` | 中英雙語 SFC 有限使用授權（候選稿供法律審閱）、官方署名標識與每次發布之 Git Commit／SHA-256 原創存證 |
