# Changelog

本项目的所有重要变更将记录在此文件中。
格式遵循 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.1.0/)，版本号遵循 [SemVer](https://semver.org/lang/zh-CN/)。

## [Unreleased]

## [2.11.0] - 2026-12-23

状态目录统一到 `.growing/`（跨 IDE 续接）：三仓从各自平台目录改为与 planrun 同根的 `.growing/`，同一项目在任何平台开工都能续接同一份 plan。

### Changed

- **状态目录统一为 `<项目根>/.growing/`**（原 `.trae/sop//sop/`）：与 planrun 共用同一根目录，TRAE / ZCode / DSH 任一平台读写的都是同一份 `plan.md`。
- **旧状态目录自动迁移**：首次运行检测到 `.trae/sop/`、`.zcode/sop/`、`.dsh/sop/` 任一旧目录且 `.growing/` 不存在时，自动复制过去（复制语义，原目录原样保留可回退；`SOP_NO_MIGRATE=1` 可关闭）。
- `.gitignore` 条目改为 `.growing/`，等效写法识别同时覆盖旧状态目录（防重复追加）。
- pre-commit 钩子同时检查 `.growing/plan.md` 与旧路径（老项目已装钩子不受影响）。

### Added

- **planrun 写法兼容**：`CLOSE_NOTE` 元数据键放行；文字状态 TODO / DONE / ACTIVE / BLOCKED 自动映射为 ⬜ / ✅ / 🔧（emoji 原样保留）。
- 回归用例 2 条（旧目录自动迁移 / CLOSE_NOTE 与文字状态），总数 52 → 54。

## [2.10.0] - 2026-12-23

跨仓相互吸收升级：吸收姊妹仓 code-sop-team-dsh 的流程方法论增量；TRAE 平台对接层（插件清单、Agent 派单方式、状态目录）保持独立，不退化。

### Added

- **Phase 0 需求澄清改为按风险分级**（吸收自 dsh）：生产级功能必须过 product-manager 澄清（实证：MAST 研究中规格问题占多 agent 失败约四成），试验级可直接进规划但验收不放松。
- Phase 1 新增 **analyze 三方对照**步（孤儿 Goal / 越界 TASK / 验收盲区 / Out of scope 夹带），sprint-planner 手册同步加入语义对照清单——`plan-check` 只查结构，语义缺口靠 analyze。
- Phase 2 收尾先 **converge 对照**（重读 Goal / Done when 核对交付物）再跑出口闸——命令验收不证明「做的是当初要的」。
- 调度纪律新增**疑点即停**：上游产出与代码事实矛盾时先核实再传递，阻断错误级联。
- 任务书模板强调**最小上下文传递**（只传必需片段）。
- `skills/sop-team/references/design-basis.md` — 设计依据溯源表（吸收自 dsh）。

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
- **状态目录** `.zcode/sop/` → `.growing/`（闸门 CLI 15 处、回归用例 17 处、git 钩子与 gitignore 逻辑同步）
- **直装路径对齐 TRAE 技能目录**：全局 `~/.trae-cn/skills/`、项目级 `<workspace>/.trae/skills/`，「技能基目录上三级 = 插件根」天然成立
- **SKILL.md frontmatter 规范化为 TRAE 标准**（`name` / `description` / `user-invocable`，描述中英合并）
- 角色手册 tools 行改用 TRAE 工具名（`Shell`），正文工具引用同步
- 文档全面 TRAE 化：README / INSTALL（三种安装方式）/ CONNECTORS（MCP 配置路径）

### Security

- 打包前校验包含「功能载体无 zcode/planrun 残留引用」检查，防止跨平台路径混入

[Unreleased]: https://github.com/wangqiqi/code-sop-team-trae/compare/v2.9.0...HEAD
[2.9.0]: https://github.com/wangqiqi/code-sop-team-zcode/compare/v2.8.0...v2.9.0
