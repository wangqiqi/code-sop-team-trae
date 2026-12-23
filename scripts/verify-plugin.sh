#!/usr/bin/env bash
# verify-plugin.sh — code-sop-team（TRAE 版）打包前结构校验
# 用法：bash scripts/verify-plugin.sh   退出码 0 = 可打包/发布
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

PASS=0; FAIL=0
ok()   { echo "PASS  $1"; PASS=$((PASS+1)); }
bad()  { echo "FAIL  $1"; FAIL=$((FAIL+1)); }

PY="$(command -v python3 || command -v python || true)"
[ -n "$PY" ] && ok "解释器: $PY ($($PY -V 2>&1))" || bad "未找到 python3"

# ---- 1) 清单 ----
if [ -n "$PY" ] && "$PY" - <<'EOF'
import json, sys
from pathlib import Path
root = Path.cwd()
p = json.loads((root / ".trae-plugin/plugin.json").read_text(encoding="utf-8"))
assert p["name"] and p["version"], "plugin.json 缺 name/version"
skills = p.get("skills", "./skills/")
assert (root / skills).is_dir(), f"skills 声明目录不存在: {skills}"
assert (root / (p["interface"]["logo"].lstrip("./"))).is_file(), "interface.logo 不存在"
m = json.loads((root / "marketplace.json").read_text(encoding="utf-8"))
assert m["plugins"], "marketplace.json 无插件条目"
assert m["plugins"][0]["version"] == p["version"], "plugin.json 与 marketplace.json 版本不一致"
EOF
then ok ".trae-plugin/plugin.json + marketplace.json 有效且版本一致"
else bad "清单校验失败"; fi

# ---- 2) 技能完整性 ----
EXPECT_SKILLS="sop-team sop-gate product-spec architecture-design ux-design stack-conventions quality-checklists delivery-contracts release-ops week disk code-stats-viz"
for s in $EXPECT_SKILLS; do
  f="skills/$s/SKILL.md"
  if [ -f "$f" ] && head -1 "$f" | grep -q '^---$' \
     && sed -n '2,/^---/p' "$f" | grep -q '^name:' \
     && sed -n '2,/^---/p' "$f" | grep -q '^description:' \
     && sed -n '2,/^---/p' "$f" | grep -q '^user-invocable: true$'; then
    ok "技能 $s：frontmatter 符合 TRAE 标准"
  else
    bad "技能 $s：SKILL.md 缺失或 frontmatter 不合规（需 name/description/user-invocable）"
  fi
done

# ---- 3) 角色手册完整性 ----
EXPECT_AGENTS="sprint-planner code-reviewer release-engineer product-manager architect qa-engineer security-engineer ux-designer data-engineer tech-spiker morale-booster engineering-steward"
for a in $EXPECT_AGENTS; do
  f="agents/$a.md"
  if [ -f "$f" ] && sed -n '2,/^---/p' "$f" | grep -q '^name:' \
     && sed -n '2,/^---/p' "$f" | grep -q '^description:'; then
    ok "手册 $a.md 在位"
  else
    bad "手册 $a.md 缺失或无 name/description frontmatter"
  fi
done

# ---- 4) 闸门脚本 ----
if [ -f bin/sop_gate.py ] && [ -n "$PY" ] && "$PY" -m py_compile bin/sop_gate.py; then
  ok "bin/sop_gate.py 语法通过"
else
  bad "bin/sop_gate.py 缺失或语法错误"
fi

# ---- 5) 平台残留检查（功能载体里不允许出现 zcode 字样；design-basis.md 的姊妹仓溯源与
#      sop_gate.py/test 的旧目录迁移兼容引用（LEGACY_SOP_RELS、钩子兼容行）除外）----
if grep -rni --exclude=design-basis.md --exclude-dir=__pycache__ --exclude=sop_gate.py --exclude=test_sop_gate.py 'zcode' skills agents bin tests .trae-plugin marketplace.json 2>/dev/null; then
  bad "存在 zcode 残留引用（见上方输出）"
else
  ok "功能载体无 zcode 残留（skills/agents/bin/tests/清单）"
fi

# ---- 6) 回归测试 ----
if [ -n "$PY" ] && "$PY" tests/test_sop_gate.py >/tmp/sop_gate_tests.log 2>&1; then
  ok "闸门回归测试全绿（$("$PY" tests/test_sop_gate.py 2>&1 | tail -3 | head -1 | awk '{print $2}') tests）"
else
  bad "闸门回归测试失败，详见 /tmp/sop_gate_tests.log"
fi

# ---- 7) 环境自检脚本 ----
if bash skills/sop-team/scripts/preflight.sh >/tmp/sop_preflight.log 2>&1 && grep -q '^结论: OK' /tmp/sop_preflight.log; then
  ok "preflight.sh 自检通过（$(grep -m1 '^结论' /tmp/sop_preflight.log | sed 's/^ *//')）"
else
  bad "preflight.sh 未通过，详见 /tmp/sop_preflight.log"
fi

echo ""
echo "==== verify-plugin: $PASS PASS / $FAIL FAIL ===="
[ "$FAIL" -eq 0 ]
