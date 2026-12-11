# Changelog

## v0.1.2-sfc-candidate (2026-12-12)
- Completed automated audit & sanitization: removed guest name/employer example from `skills/sfc-editor/SKILL.md` (real approved guest briefs remain exclusively in restricted `sfc-editor-mcp`).
- Unified `README.md` branding (`Square Face Chan（方面陳）`), official URL, version (`v0.1.2-sfc-candidate`), and `SFC` license wording (0 legacy `FMC` references, 0 sensitive hits).
- Refreshed `PROVENANCE.md` with verified SHA-256 hashes and annotated release tag `v0.1.2-sfc-candidate`.

## v0.1.1-sfc-candidate (2026-12-11)
- Unified international brand and public product naming to **Square Face Chan（方面陳）** / **SFC-Editor** (`https://github.com/squarefacechan/sfc-editor`).
- Updated `README.md`, `LICENSE`, `NOTICE`, `SKILL.md`, `scripts/install.sh`, `scripts/update.sh`, `scripts/generate-provenance.sh`, and MCP config templates to `sfc-editor` / `sfc_editor`.
- Retained free-use with attribution & no unauthorized resale/redistribution/AI-training candidate license principles (pending formal legal review and Chairman approval prior to public release).

---

# Changelog

## v0.1.0-public-candidate (2026-12-11)
- 按可公開分發產品標準完成首版候選包：
  - 新增雙重授權檔 `LICENSE`（MIT for scripts）與 `LICENSE-CONTENT.md`（方面陳方法論與 Skills 原始碼可用授權）
  - 新增標準 `skills/sfc-editor/SKILL.md` 支援 `npx skills add` 與 `scripts/install.sh` 一鍵安裝／`scripts/update.sh` 一鍵更新
  - 完成公開版安全與隱私審查：改用去識別公開示範 `examples/interview-editing-demo-public.md`，移除所有未公開人物細節與內部團隊資訊
