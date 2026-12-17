#!/usr/bin/env bash
# Creates the CareBridge repo on GitHub, adds collaborators, creates labels,
# pushes the starter files and imports backlog.csv as issues.
# Usage: ./setup-github.sh <your-username> <teammate-username> [guide-username]
set -euo pipefail

OWNER="${1:?your GitHub username}"
TEAMMATE="${2:?teammate GitHub username}"
GUIDE="${3:-}"
REPO="carebridge"

command -v gh >/dev/null || { echo "Install GitHub CLI first: https://cli.github.com"; exit 1; }
gh auth status >/dev/null || { echo "Run: gh auth login"; exit 1; }

[ -d .git ] || git init -b main
git add .
git commit -m "Initial CareBridge starter" || true

gh repo create "$OWNER/$REPO" --private --source=. --remote=origin --push

gh api -X PUT "repos/$OWNER/$REPO/collaborators/$TEAMMATE" -f permission=push >/dev/null
[ -n "$GUIDE" ] && gh api -X PUT "repos/$OWNER/$REPO/collaborators/$GUIDE" -f permission=push >/dev/null

for l in user-story must should could; do
  gh label create "$l" --repo "$OWNER/$REPO" --force >/dev/null
done

python3 - "$OWNER/$REPO" <<'PY'
import csv, subprocess, sys
repo = sys.argv[1]
with open("backlog.csv", newline="", encoding="utf-8") as f:
    for r in csv.DictReader(f):
        body = (f"**Story**\n{r['User story']}\n\n"
                f"**MoSCoW:** {r['MoSCoW']}  **Points:** {r['Points']}  "
                f"**Target sprint:** {r['Target sprint']}\n\n"
                "**Acceptance criteria**\n- [ ] To be written in Week 4\n")
        subprocess.run(["gh", "issue", "create", "--repo", repo,
                        "--title", f"{r['ID']}: {r['Title']}",
                        "--body", body,
                        "--label", f"user-story,{r['MoSCoW'].lower()}"],
                       check=True)
PY

echo "Done. Open https://github.com/$OWNER/$REPO and create the Project board."
