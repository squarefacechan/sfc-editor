# Gemini / MCP 客戶端接入說明

> **安全提醒**：`gemini-mcp-config.template.json` 僅為配置模板，不含真實網址與金鑰。請勿將填妥真實 Token 的配置檔提交回 GitHub（`.gitignore` 已預設忽略 `mcp/gemini-mcp-config.json`）。

## 一、若您目前使用 Gemini 網頁版 / App（暫不支援自定義遠端 MCP）
- **無須設定本資料夾檔案**，直接依照 [../docs/INSTALL_USAGE_AND_UPGRADE.md](../docs/INSTALL_USAGE_AND_UPGRADE.md) 的「模式 A（免 MCP 工作包）」即可立刻開始剪輯，完全不阻塞工作進度。

## 二、待遠端 `sfc_editor` MCP 部署完成並獲發專屬 Token 後
1. 複製模板為本機專用檔：
   ```bash
   cp mcp/gemini-mcp-config.template.json mcp/gemini-mcp-config.json
   ```
2. 填入團隊點對點提供給您的：
   - `<APPROVED_MCP_HTTPS_URL>`（受保護的 HTTPS 端點域名）
   - `<YOUR_REVOCABLE_EDITOR_TOKEN>`（您專屬的可撤銷只讀權杖）
3. 將 `mcpServers.sfc_editor` 片段貼入您使用的支援 MCP 客戶端（如 Gemini CLI、Antigravity 或其他相容 AI 工具）。
4. 權限範圍固定為 `editor_readonly`（只讀：IP 定位、主小號與七平台規則、已核准嘉賓背景與剪輯模板），不可寫入、亦不含任何敏感經營資料。
