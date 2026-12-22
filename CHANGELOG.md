# Changelog

本项目的所有重要变更将记录在此文件中。
格式遵循 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.1.0/)，版本号遵循 [SemVer](https://semver.org/lang/zh-CN/)。

## [Unreleased]

## [2.9.0] - 2026-12-22

自 [wangqiqi/code-sop-team-zcode](https://github.com/wangqiqi/code-sop-team-zcode) 2.8.0（ZCode 版）移植为 TRAE 插件，并吸收 planrun 仓库的真增量能力。

### Added

- **数据工具技能 ×3**（源自 planrun，纯标准库脚本）：
  - `week` — 扫描工作区各仓 CHANGELOG，按自然周归纳周报 → `.trae/reports/week-report/`
  - `disk` — 磁盘占用快照与两次对比 → `.trae/reports/disk-snapshots/`
  - `code-stats-viz` — 代码行数/语言分布/提交热力图交互式 HTML → `.trae/reports/code-stats/`
- **交付流水线层**（`delivery-contracts` 由契约层升级为两层）：
  - 测试报告五段流水线（`references/test-report/`：pipeline · contract-schema · report-template · parse-sources · tiers · regen-gates · scaffold-bundle）
  - 使用说明书六段流水线（`references/user-manual/`：pipeline · manual-contract-schema · extract-sources · capture-profiles · regen-gates · reader-test · storyline-template · scaffold-bundle）
- `scripts/verify-plugin.sh` — 打包前结构校验（30 项：清单/技能/手册/闸门语法/zcode 残留/回归测试/preflight）
- `.trae-plugin/plugin.json` + `marketplace.json` + `assets/icon.png` — TRAE 插件清单与图标

### Changed

- **派单机制 TRAE 化**：12 位团员由插件子智能体改为角色手册（`agents/*.md`），主理人技能经 TRAE Agent 工具（`subagent_type: general-purpose`）派单并注入手册路径；工具不可用时单会话代行并显式标注
- **状态目录** `.zcode/sop/` → `.trae/sop/`（闸门 CLI 15 处、回归用例 17 处、git 钩子与 gitignore 逻辑同步）
- **直装路径对齐 TRAE 技能目录**：全局 `~/.trae-cn/skills/`、项目级 `<workspace>/.trae/skills/`，「技能基目录上三级 = 插件根」天然成立
- **SKILL.md frontmatter 规范化为 TRAE 标准**（`name` / `description` / `user-invocable`，描述中英合并）
- 角色手册 tools 行改用 TRAE 工具名（`Shell`），正文工具引用同步
- 文档全面 TRAE 化：README / INSTALL（三种安装方式）/ CONNECTORS（MCP 配置路径）

### Security

- 打包前校验包含「功能载体无 zcode/planrun 残留引用」检查，防止跨平台路径混入

[Unreleased]: https://github.com/wangqiqi/code-sop-team-trae/compare/v2.9.0...HEAD
[2.9.0]: https://github.com/wangqiqi/code-sop-team-zcode/compare/v2.8.0...v2.9.0
