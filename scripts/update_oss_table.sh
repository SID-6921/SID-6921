#!/usr/bin/env bash
# Mechanically regenerates the OSS-STATS and OSS-TABLE sections of README.md
# from live GitHub data. Does not touch the curated narrative sections above
# them. No AI involved -- pure API calls + templating. Uses only `gh` (its
# bundled --jq) so it needs no separate jq install, in CI or locally.
set -euo pipefail

USER="SID-6921"
README="README.md"

fmt_k() { local n=$1; if (( n >= 1000 )); then awk -v s="$n" 'BEGIN{printf "%.1fk", s/1000}'; else echo "$n"; fi; }

# Owners that are really the same person/lab under different GitHub
# accounts -- fold them into one heading instead of one per literal
# owner name (Mahdi Moqri, Harvard: Moqri-Lab org, AIdoGood org, and his
# personal `moqri` account all credit the same person/lab).
normalize_owner() {
  case "$1" in
    Moqri-Lab|AIdoGood|moqri) echo "Moqri Lab, Harvard" ;;
    *) echo "$1" ;;
  esac
}

# Repos permanently excluded from the auto-generated table/stats, regardless
# of PR status (e.g. a PR the user asked not to showcase). One per line.
cat > /tmp/exclude_repos.txt <<'EXREPOS'
openai/parameter-golf
EXREPOS

echo "Fetching merged PRs for $USER (excluding own repos)..."
gh search prs --author "$USER" --merged --limit 200 \
  --json repository --jq "[.[] | select(.repository.nameWithOwner | startswith(\"$USER/\") | not)] | .[].repository.nameWithOwner" \
  | grep -vFxf /tmp/exclude_repos.txt > /tmp/merged_repos.txt || true

merged_count=$(wc -l < /tmp/merged_repos.txt | tr -d ' ')
contributor_repo_count=$(sort -u /tmp/merged_repos.txt | wc -l | tr -d ' ')

echo "Fetching open PRs for $USER (excluding own repos)..."
gh search prs --author "$USER" --state open --limit 200 \
  --json repository,number,title \
  --jq "[.[] | select(.repository.nameWithOwner | startswith(\"$USER/\") | not)] | .[] | [.repository.nameWithOwner, (.number|tostring), .title] | @tsv" \
  > /tmp/open_prs_all.tsv

awk -F'\t' 'NR==FNR{ex[$1]=1; next} !($1 in ex)' /tmp/exclude_repos.txt /tmp/open_prs_all.tsv > /tmp/open_prs.tsv

open_count=$(wc -l < /tmp/open_prs.tsv | tr -d ' ')

echo "merged=$merged_count open=$open_count contributor_repos=$contributor_repo_count"

# --- Detect newly-merged repos with no narrative write-up yet ---
# A repo counts as "documented" once it has a collapsible
# `<summary><a href="https://github.com/owner/repo">` entry somewhere between
# "### Contributor repos (merged)" and "### Co-authored credit" (each
# narrative entry is a `<details><summary>...</summary>` block, collapsed by
# default -- see the README redesign that introduced this format). Anything
# merged but missing that entry gets a draft stub appended below, tagged
# DRAFT: needs review -- the workflow checks for that tag and skips
# auto-merge on this run, since a prose paragraph isn't mechanical the way
# the rest of this script's output is.
echo "Checking for newly-merged repos with no narrative write-up..."
python3 - "$README" /tmp/merged_repos.txt /tmp/new_repos.txt <<'PYEOF'
import re, sys
readme_path, merged_path, out_path = sys.argv[1], sys.argv[2], sys.argv[3]
text = open(readme_path, encoding="utf-8").read()
# Scans both the "Contributor repos (merged)" and "Co-authored credit"
# sections -- a repo documented in either one counts as covered, so a
# co-authored-only credit (no contributor-graph avatar) isn't re-flagged.
section = re.search(r"### Contributor repos \(merged\)\n(.*?)\n### Under review", text, re.S)
documented = set(re.findall(r'<summary><a href="https://github\.com/([^"]+)"', section.group(1), re.M)) if section else set()
with open(merged_path, encoding="utf-8") as fh:
    merged = sorted(set(line.strip() for line in fh if line.strip()))
new_repos = [r for r in merged if r not in documented]
with open(out_path, "w", encoding="utf-8") as fh:
    fh.write("\n".join(new_repos))
    # join() leaves no trailing newline, so a single new repo (no
    # newline anywhere in the file) makes the downstream `while read`
    # loop silently skip it at EOF -- write a trailing newline when
    # there is at least one entry.
    if new_repos:
        fh.write("\n")
PYEOF

if [[ -s /tmp/new_repos.txt ]]; then
  echo "New repos with no write-up yet:"
  cat /tmp/new_repos.txt

  # "Contributor repos (merged)" is grouped by owner under #### sub-headings
  # (one heading per owner with 2+ repos, everything else under a single
  # "#### Standalone repos (N repos)" heading -- see the grouping redesign
  # that introduced this). A new repo's stub belongs under its owner's
  # existing heading if there is one, otherwise it falls back to Standalone.
  # LIMITATION (left for a manual follow-up, not handled here): if a
  # standalone owner picks up a second repo, this script keeps adding both
  # of that owner's stubs to "Standalone repos" rather than noticing the
  # owner now has 2+ repos and promoting them to their own "#### owner (2
  # repos)" heading. Check for that drift manually when reviewing a
  # DRAFT stub.
  rm -f /tmp/new_repo_owners.txt
  declare -A stub_by_owner
  stub_order=()
  while IFS= read -r repo; do
    [[ -z "$repo" ]] && continue
    owner="$(normalize_owner "${repo%%/*}")"
    stars=$(gh api "repos/$repo" --jq '.stargazers_count' 2>/dev/null || echo 0)
    stars_fmt=$(fmt_k "$stars")
    desc=$(gh api "repos/$repo" --jq '.description // ""' 2>/dev/null || echo "")
    prs=$(gh search prs --author "$USER" --merged --repo "$repo" --limit 10 \
      --json number,title,url --jq '.[] | "[#\(.number)](\(.url)) merged: \(.title)"' 2>/dev/null || echo "")
    stub=""
    stub+="<details>"$'\n'
    stub+="<summary><a href=\"https://github.com/$repo\">$repo</a> ⭐ ${stars_fmt} — ${desc}</summary>"$'\n\n'
    stub+="<!-- DRAFT: needs review -- mechanical stub, replace with a real write-up -->"$'\n'
    if [[ -n "$prs" ]]; then
      while IFS= read -r line; do
        [[ -n "$line" ]] && stub+="$line"$'\n'
      done <<< "$prs"
    fi
    stub+="- **Impact:** _TODO: what breaks without this fix, and who hits it._"$'\n'
    stub+="- **Severity:** _TODO: rate 1-5 and justify._"$'\n\n'
    stub+="</details>"$'\n'

    if [[ -z "${stub_by_owner[$owner]:-}" ]]; then
      stub_order+=("$owner")
    fi
    stub_by_owner[$owner]+="$stub"
  done < /tmp/new_repos.txt

  for owner in "${stub_order[@]}"; do
    # echo appends a trailing newline, which tr -c then turns into a
    # literal "_" (newline isn't in the allowed set) -- that silently
    # mismatches the Python safe_name() helper, which has no such artifact,
    # so the stub file this writes is never found later. printf has no
    # trailing newline to mangle.
    safe=$(printf '%s' "$owner" | tr -c 'A-Za-z0-9_.-' '_')
    printf '%s\n' "$owner" >> /tmp/new_repo_owners.txt
    printf '%s' "${stub_by_owner[$owner]}" > "/tmp/stub_owner_${safe}.txt"
  done

  python3 - "$README" /tmp/new_repo_owners.txt <<'PYEOF'
import re, sys

readme_path, owners_path = sys.argv[1], sys.argv[2]
text = open(readme_path, encoding="utf-8").read()

def safe_name(owner):
    return re.sub(r"[^A-Za-z0-9_.-]", "_", owner)

def insert_under_heading(text, heading_name, stub, bump):
    """Insert `stub` at the end of the #### heading_name group, bumping its
    "(N repos)" count by `bump`. Returns (text, True) on success, or
    (text, False) if no such heading exists."""
    m = re.search(
        r"^#### " + re.escape(heading_name) + r" \((\d+) repos?\)\n",
        text, re.M,
    )
    if not m:
        return text, False
    old_count = int(m.group(1))
    new_heading = f"#### {heading_name} ({old_count + bump} repos)\n"
    text = text[: m.start()] + new_heading + text[m.end():]
    group_start = m.start() + len(new_heading)
    rest = text[group_start:]
    boundary = re.search(r"\n#### |\n### Co-authored credit", rest)
    insert_at = group_start + (boundary.start() + 1 if boundary else len(rest))
    text = text[:insert_at] + stub + "\n" + text[insert_at:]
    return text, True

with open(owners_path, encoding="utf-8") as fh:
    owners = [line.strip() for line in fh if line.strip()]

for owner in owners:
    with open(f"/tmp/stub_owner_{safe_name(owner)}.txt", encoding="utf-8") as fh:
        stub = fh.read()
    bump = stub.count("<details>")
    text, placed = insert_under_heading(text, owner, stub, bump)
    if not placed:
        text, placed = insert_under_heading(text, "Standalone repos", stub, bump)
    if not placed:
        # Neither heading exists (shouldn't happen post-restructure) --
        # fall back to the old behavior so nothing is silently dropped.
        text = re.sub(
            r"(\n### Co-authored credit)",
            lambda m, s=stub: "\n" + s + m.group(1),
            text,
            count=1,
        )

open(readme_path, "w", encoding="utf-8").write(text)
PYEOF

  rm -f /tmp/new_repo_owners.txt /tmp/stub_owner_*.txt
fi

# --- Find which contributor repos are actually trending ---
# "Trending" means real star growth since the last recorded run, not just
# whichever repo happens to have the most stars overall (a repo can be huge
# and flat). Growth is tracked in a small snapshot file committed alongside
# the README, so each run compares against yesterday's real numbers -- no
# fabricated trend, and an honest "no history yet" on the very first run.
# Every repo's delta (not just the biggest mover) is dumped to
# /tmp/star_deltas.json so the per-heading badges further down can tag any
# repo that grew, computed once here rather than re-derived twice.
SNAPSHOT="scripts/.star_snapshot.json"
echo "Computing star deltas since the last snapshot..."

declare -A current_stars
for repo in $(sort -u /tmp/merged_repos.txt); do
  current_stars[$repo]=$(gh api "repos/$repo" --jq '.stargazers_count' 2>/dev/null || echo 0)
done

have_history=0
[[ -f "$SNAPSHOT" ]] && have_history=1

python3 - "$SNAPSHOT" /tmp/star_deltas.json /tmp/top_trend.txt <<PYEOF
import json

current = {
$(for r in "${!current_stars[@]}"; do printf '  "%s": %s,\n' "$r" "${current_stars[$r]}"; done)
}

import sys
snapshot_path, deltas_path, top_path = sys.argv[1], sys.argv[2], sys.argv[3]

try:
    with open(snapshot_path, encoding="utf-8") as fh:
        previous = json.load(fh)
except FileNotFoundError:
    previous = {}

deltas = {repo: current[repo] - previous.get(repo, current[repo]) for repo in current}

with open(snapshot_path, "w", encoding="utf-8") as fh:
    json.dump(current, fh, indent=2, sort_keys=True)
    fh.write("\n")

with open(deltas_path, "w", encoding="utf-8") as fh:
    json.dump(deltas, fh)

top_repo, top_delta = max(deltas.items(), key=lambda kv: kv[1]) if deltas else (None, 0)
with open(top_path, "w", encoding="utf-8", newline="") as fh:
    if top_repo and top_delta > 0:
        fh.write(f"{top_repo}\t{top_delta}\t{current[top_repo]}\n")
PYEOF

if [[ -s /tmp/top_trend.txt ]]; then
  IFS=$'\t' read -r top_repo top_delta top_stars_now < /tmp/top_trend.txt
  featured_line="📈 **Trending this run:** [$top_repo](https://github.com/$top_repo) gained +${top_delta} ⭐ since the last check (now $(fmt_k "$top_stars_now") ⭐ total)."
elif (( have_history == 1 )); then
  featured_line="📈 **Trending this run:** no repo in the list gained stars since the last check."
else
  featured_line="📈 **Trending:** first run with star tracking, no history to compare against yet. Check back after tomorrow's update for a real delta."
fi

python3 - "$README" "$featured_line" <<'PYEOF'
import re, sys
path, line = sys.argv[1], sys.argv[2]
text = open(path, encoding="utf-8").read()
if "<!-- FEATURED-REPO:START -->" in text:
    text = re.sub(
        r"(<!-- FEATURED-REPO:START -->\n).*?(\n<!-- FEATURED-REPO:END -->)",
        lambda m: m.group(1) + line + m.group(2),
        text,
        flags=re.S,
    )
else:
    text = re.sub(
        r"(### Contributor repos \(merged\)\n)",
        lambda m: "<!-- FEATURED-REPO:START -->\n" + line + "\n<!-- FEATURED-REPO:END -->\n\n" + m.group(1),
        text,
        count=1,
    )
open(path, "w", encoding="utf-8").write(text)
PYEOF

# --- Regenerate stats line ---
stats_line="**Snapshot:** ${contributor_repo_count} repos where I am a credited contributor through merged commits, plus 1 co-authored credit counted separately below. ${merged_count} merged PRs. ~${open_count} open PRs under review."

python3 - "$README" "$stats_line" <<'PYEOF'
import re, sys
path, new_line = sys.argv[1], sys.argv[2]
text = open(path, encoding="utf-8").read()
text = re.sub(
    r"(<!-- OSS-STATS:START -->\n).*?(\n<!-- OSS-STATS:END -->)",
    lambda m: m.group(1) + new_line + m.group(2),
    text,
    flags=re.S,
)
open(path, "w", encoding="utf-8").write(text)
PYEOF

# --- Regenerate the "Under review" section ---
# Grouped by repo and collapsed behind one outer dropdown (plus one inner
# dropdown per repo), instead of a single flat 100+ row table -- a glance
# at the page shows one line ("Under review (N open PRs)"), not a wall of
# rows, matching the same collapse style as the merged-repo section above.
declare -A star_cache
declare -A star_raw_cache
: > /tmp/oss_table_rows.tsv
total_open_count=0
while IFS=$'\t' read -r repo number title; do
  [[ -z "$repo" ]] && continue
  total_open_count=$((total_open_count + 1))
  if [[ -z "${star_raw_cache[$repo]:-}" ]]; then
    stars=$(gh api "repos/$repo" --jq '.stargazers_count' 2>/dev/null || echo 0)
    star_raw_cache[$repo]=$stars
    star_cache[$repo]=$(fmt_k "$stars")
  fi
  printf '%s\t%s\t%s\t%s\t%s\n' "${star_raw_cache[$repo]}" "$repo" "$number" "${star_cache[$repo]}" "$title" >> /tmp/oss_table_rows.tsv
done < /tmp/open_prs.tsv

# Sort by raw star count descending, then by repo name, so each repo's own
# rows land next to each other regardless of sort stability.
sort -t$'\t' -k1,1nr -k2,2 /tmp/oss_table_rows.tsv > /tmp/oss_table_rows_sorted.tsv

python3 - /tmp/oss_table_rows_sorted.tsv /tmp/oss_table.md "$total_open_count" <<'PYEOF'
import sys
from itertools import groupby

src, dst, total = sys.argv[1], sys.argv[2], sys.argv[3]
rows = []
with open(src, encoding="utf-8") as fh:
    for line in fh:
        line = line.rstrip("\n")
        if not line:
            continue
        raw_stars, repo, number, stars_fmt, title = line.split("\t", 4)
        rows.append((int(raw_stars), repo, number, stars_fmt, title))

inner = []
for repo, group in groupby(rows, key=lambda r: r[1]):
    group = list(group)
    stars_fmt = group[0][3]
    n = len(group)
    label = "1 open PR" if n == 1 else f"{n} open PRs"
    inner.append("<details>")
    inner.append(f'<summary><a href="https://github.com/{repo}">{repo}</a> ⭐ {stars_fmt} — {label}</summary>')
    inner.append("")
    for _, _, number, _, title in group:
        inner.append(f"- [#{number}](https://github.com/{repo}/pull/{number}) {title}")
    inner.append("")
    inner.append("</details>")

out = ["<details>", f"<summary><strong>Under review ({total} open PRs across {len(set(r[1] for r in rows))} repos)</strong></summary>", ""]
out += inner
out.append("")
out.append("</details>")

with open(dst, "w", encoding="utf-8") as fh:
    fh.write("\n".join(out))
PYEOF

python3 - "$README" /tmp/oss_table.md <<'PYEOF'
import re, sys
path, table_path = sys.argv[1], sys.argv[2]
table = open(table_path, encoding="utf-8").read().strip()
text = open(path, encoding="utf-8").read()
text = re.sub(
    r"(<!-- OSS-TABLE:START -->\n).*?(\n<!-- OSS-TABLE:END -->)",
    lambda m: m.group(1) + table + m.group(2),
    text,
    flags=re.S,
)
open(path, "w", encoding="utf-8").write(text)
PYEOF

# --- Refresh the inline star count + trending badge on each repo heading ---
# Each narrative entry is a collapsible block whose summary line looks like:
# <summary><a href="https://github.com/OWNER/REPO">OWNER/REPO</a> ⭐ 8.3k 🔥 +12 today — hint (Severity 3/5)</summary>
# Re-fetch each repo's current star count via the API, and tag it with a
# "🔥 +N today" badge if /tmp/star_deltas.json shows it actually grew since
# the last run (any repo that grew gets tagged here, not just the single
# biggest mover called out in the FEATURED-REPO line above). A repo with no
# growth keeps its plain star count, no stale badge left behind from a
# previous run -- the old badge (if any) is matched and replaced, not just
# appended, so re-runs can't pile up duplicate tags.
python3 - "$README" /tmp/star_deltas.json <<'PYEOF'
import json, re, subprocess, sys

path, deltas_path = sys.argv[1], sys.argv[2]
text = open(path, encoding="utf-8").read()

try:
    with open(deltas_path, encoding="utf-8") as fh:
        deltas = json.load(fh)
except FileNotFoundError:
    deltas = {}

def fmt_stars(n):
    return f"{n/1000:.1f}k" if n >= 1000 else str(n)

def refresh(m):
    owner_repo = m.group("repo")
    try:
        out = subprocess.run(
            ["gh", "api", f"repos/{owner_repo}", "--jq", ".stargazers_count"],
            capture_output=True, text=True, check=True,
        )
        stars = fmt_stars(int(out.stdout.strip()))
    except Exception:
        stars = m.group("stars")  # leave unchanged on any API hiccup

    # Badges are not re-added here (see note above the block this replaced):
    # a daily "today" delta is noise on a static reference page, not signal.
    badge = ""
    return f"{m.group('prefix')}{stars}{badge}{m.group('suffix')}"

pattern = re.compile(
    r'(?P<prefix>^<summary><a href="https://github\.com/(?P<repo>[^"]+)">[^<]*</a> ⭐ )'
    r"(?P<stars>[\d.,]+k?)"
    r"(?: 🔥 \+\d+ today)?"  # consume a stale badge from a previous run, if present
    r"(?P<suffix>(?= |—|$))",
    re.MULTILINE,
)
text = pattern.sub(refresh, text)
open(path, "w", encoding="utf-8").write(text)
PYEOF

# --- Cumulative stars across every repo I'm a credited contributor to ---
# Sums stargazers_count for the unique repos in merged_repos.txt (same list
# that drives contributor_repo_count above), so it's always the same set.
echo "Summing stars across contributor repos..."
total_stars=0
for repo in $(sort -u /tmp/merged_repos.txt); do
  s=$(gh api "repos/$repo" --jq '.stargazers_count' 2>/dev/null || echo 0)
  total_stars=$((total_stars + s))
done
if (( total_stars >= 1000 )); then
  total_stars_fmt=$(awk -v s="$total_stars" 'BEGIN{printf "%.1fk", s/1000}')
else
  total_stars_fmt="$total_stars"
fi
stars_line="**${total_stars_fmt} combined stars** across the ${contributor_repo_count} repos above (sum of each repo's current count, not a dedup of my own contribution)."

python3 - "$README" "$stars_line" <<'PYEOF'
import re, sys
path, line = sys.argv[1], sys.argv[2]
text = open(path, encoding="utf-8").read()
if "<!-- CUMULATIVE-STARS:START -->" in text:
    text = re.sub(
        r"(<!-- CUMULATIVE-STARS:START -->\n).*?(\n<!-- CUMULATIVE-STARS:END -->)",
        lambda m: m.group(1) + line + m.group(2),
        text,
        flags=re.S,
    )
else:
    text = text.rstrip("\n") + (
        "\n\n<!-- CUMULATIVE-STARS:START -->\n" + line + "\n<!-- CUMULATIVE-STARS:END -->\n"
    )
open(path, "w", encoding="utf-8").write(text)
PYEOF

# --- Stamp the last-run time ---
# Human-readable + explicit UTC so "when does this update" is never a guess.
last_updated="This page refreshes automatically every day around 13:00 UTC (1:00 PM UTC) via GitHub Actions. Last run: $(date -u '+%Y-%m-%d %H:%M UTC')."

python3 - "$README" "$last_updated" <<'PYEOF'
import re, sys
path, line = sys.argv[1], sys.argv[2]
text = open(path, encoding="utf-8").read()
if "<!-- LAST-UPDATED:START -->" in text:
    text = re.sub(
        r"(<!-- LAST-UPDATED:START -->\n).*?(\n<!-- LAST-UPDATED:END -->)",
        lambda m: m.group(1) + line + m.group(2),
        text,
        flags=re.S,
    )
else:
    text = text.rstrip("\n") + (
        "\n\n---\n\n<!-- LAST-UPDATED:START -->\n" + line + "\n<!-- LAST-UPDATED:END -->\n"
    )
open(path, "w", encoding="utf-8").write(text)
PYEOF

# --- Regenerate the organizations badge row ---
# One avatar per distinct owner across merged-PR repos, linking to that
# owner's GitHub page. Reuses merged_repos.txt rather than a second API call.
orgs=$(sort -u /tmp/merged_repos.txt | cut -d/ -f1 | sort -u)
org_count=$(echo "$orgs" | wc -l | tr -d ' ')

org_row=""
while read -r org; do
  [[ -z "$org" ]] && continue
  org_row+="<a href=\"https://github.com/$org\" title=\"$org\"><img src=\"https://github.com/$org.png\" width=\"44\" height=\"44\" style=\"border-radius:50%;margin:0 4px\" alt=\"$org\"/></a> "
done <<< "$orgs"

{
  printf '**%s organizations, %s repos.**\n\n' "$org_count" "$contributor_repo_count"
  printf '<p>%s</p>\n' "$org_row"
} > /tmp/orgs_block.md

python3 - "$README" /tmp/orgs_block.md <<'PYEOF'
import re, sys
path, block_path = sys.argv[1], sys.argv[2]
block = open(block_path, encoding="utf-8").read().strip()
text = open(path, encoding="utf-8").read()
if "<!-- OSS-ORGS:START -->" in text:
    text = re.sub(
        r"(<!-- OSS-ORGS:START -->\n).*?(\n<!-- OSS-ORGS:END -->)",
        lambda m: m.group(1) + block + m.group(2),
        text,
        flags=re.S,
    )
else:
    text = re.sub(
        r"(\n## Contact\n)",
        lambda m: (
            "\n### Organizations\n\n"
            "Owners of the repos above where a PR has actually merged, tagged rather than just named.\n\n"
            "<!-- OSS-ORGS:START -->\n" + block + "\n<!-- OSS-ORGS:END -->\n"
            + m.group(1)
        ),
        text,
        count=1,
    )
open(path, "w", encoding="utf-8").write(text)
PYEOF

rm -f /tmp/exclude_repos.txt /tmp/merged_repos.txt /tmp/open_prs_all.tsv /tmp/open_prs.tsv /tmp/oss_table.md /tmp/orgs_block.md /tmp/star_deltas.json /tmp/top_trend.txt
echo "Done."
