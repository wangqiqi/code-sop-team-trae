# 安装说明（TRAE 版 code-sop-team v2.9.0）

13 人工程 SOP 专家团：12 份角色手册 + 12 个技能（9 流程 + 3 数据工具）+ 零依赖闸门 CLI。

## 环境要求

- TRAE 桌面端（Agent 窗口 / IDE 窗口均可；远程开发时须装在远端环境）
- Python 3.8+（闸门脚本用，纯标准库；没有也能用，但四道硬闸会显式降级为软约束）
- 可选：git（发版、pre-commit 钩子功能需要）

## 方式 A · 项目级直装（推荐，随仓库走、可提交进版本控制）

在本插件仓库根目录执行，把内容装进目标项目（下称 `<项目>`）：

```bash
mkdir -p <项目>/.trae/skills <项目>/.trae/bin <项目>/.trae/agents <项目>/.trae/tests

cp -r skills/*              <项目>/.trae/skills/
cp    bin/sop_gate.py       <项目>/.trae/bin/
cp    agents/*.md           <项目>/.trae/agents/
cp    tests/test_sop_gate.py <项目>/.trae/tests/
```

Windows（PowerShell）等价：

```powershell
New-Item -Force -ItemType Directory <项目>\.trae\skills, <项目>\.trae\bin, <项目>\.trae\agents, <项目>\.trae\tests | Out-Null

Copy-Item -Recurse -Force skills\*               <项目>\.trae\skills\
Copy-Item           bin\sop_gate.py              <项目>\.trae\bin\
Copy-Item           agents\*.md                  <项目>\.trae\agents\
Copy-Item           tests\test_sop_gate.py       <项目>\.trae\tests\
```

> 建议在 `<项目>/.gitignore` 加一行 `.trae/sop/`（`sop-gate` 的 `init` 也会自动补）；`bin/ agents/ tests/` 可以提交，团队共用同一套闸门。

## 方式 B · 全局直装（零 UI，所有项目可用）

```bash
mkdir -p ~/.trae-cn/skills ~/.trae-cn/bin ~/.trae-cn/agents ~/.trae-cn/tests

cp -r skills/*              ~/.trae-cn/skills/
cp    bin/sop_gate.py       ~/.trae-cn/bin/
cp    agents/*.md           ~/.trae-cn/agents/
cp    tests/test_sop_gate.py ~/.trae-cn/tests/
```

Windows（PowerShell）：

```powershell
New-Item -Force -ItemType Directory $env:USERPROFILE\.trae-cn\skills, $env:USERPROFILE\.trae-cn\bin, $env:USERPROFILE\.trae-cn\agents, $env:USERPROFILE\.trae-cn\tests | Out-Null

Copy-Item -Recurse -Force skills\*               $env:USERPROFILE\.trae-cn\skills\
Copy-Item           bin\sop_gate.py              $env:USERPROFILE\.trae-cn\bin\
Copy-Item           agents\*.md                  $env:USERPROFILE\.trae-cn\agents\
Copy-Item           tests\test_sop_gate.py       $env:USERPROFILE\.trae-cn\tests\
```

> 两种直装都保持「技能基目录上三级 = 插件根」：项目级 `<项目>/.trae`、全局 `~/.trae-cn`。技能对 `bin/sop_gate.py` 与 `agents/*.md` 的相对定位在这两个位置天然成立；万一目录被挪动，也可用环境变量 `SOP_GATE`（闸门脚本）与任务书里的绝对路径兜底。

重开一个新会话即生效。自检：

```bash
bash <项目>/.trae/skills/sop-team/scripts/preflight.sh   # 期望输出「结论: OK」
python3 <项目>/.trae/bin/sop_gate.py doctor              # 期望 12 个 skill 全 OK
```

## 方式 C · 插件市场安装（可启停、可更新）

1. 保持本仓库可被 TRAE 访问（GitHub/Gitee URL 或本地路径，根目录含 `marketplace.json`）
2. TRAE → **设置 → 插件市场 → 添加插件市场**，粘贴仓库地址
3. 找到「Code Engineering SOP Team / 代码工程 SOP 专家团」→ **安装**
4. 管理：**设置 → 插件市场**，可按插件/技能粒度启停

> 若你的 TRAE 版本不支持自定义插件市场，用方式 A/B 即可，功能完全一致（技能 + 手册 + 闸门脚本都在本地）。

## 验证安装

开个新任务，任意说一句：

- 「帮我规划一个加 `--verbose` 参数的小功能」→ 应看到逐卡问询 → 环境自检 → 规划师产出任务表
- 「用 code-reviewer review 一下」→ 应看到派单任务书 + 只读审查、按 Blocker/High 分级输出

## 快速指令

| 指令 | 用途 |
|------|------|
| `/sop-team` + 需求描述 | 主理人接管全流程 |
| `/sop-gate` | 手动跑闸门（task-verify / verify / doctor） |
| `/product-spec` `/architecture-design` `/ux-design` `/quality-checklists` `/delivery-contracts` `/release-ops` `/stack-conventions` | 单项能力直调 |

## 卸载

```bash
rm -rf ~/.trae-cn/skills/{sop-team,sop-gate,product-spec,architecture-design,ux-design,stack-conventions,quality-checklists,delivery-contracts,release-ops,week,disk,code-stats-viz}
rm -f  ~/.trae-cn/agents/{sprint-planner,code-reviewer,release-engineer,product-manager,architect,qa-engineer,security-engineer,ux-designer,data-engineer,tech-spiker,morale-booster,engineering-steward}.md
rm -f  ~/.trae-cn/bin/sop_gate.py ~/.trae-cn/tests/test_sop_gate.py
```

（项目级直装把同样的清单删 `<项目>/.trae/` 下对应文件即可。）
