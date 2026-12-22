#!/usr/bin/env bash
# Deterministically stages the exact 53 pure-Lean `Trusted/*` and `Anneal/*`
# modules reachable from `compact_size` / `plus` from a `google/anneal`
# checkout at commit `30f745ebcf00f95a8ec8d326aa1d91b1209aca99` into `<dest_dir>`.
#
# Why 53 modules (+ 4 unit modules `Captured.lean`, `Spec.lean`, `Expected.lean`,
# `Proof.lean` or `Disproof.lean` = 57 modules total):
# `post-quantum-reserve/core/scripts/lean_check.py` enforces 100% `.olean`
# coverage across every `.lean` source file present in a Lake package directory.
# Pruning un-imported modules (e.g., `Anneal/ElfAArch64/*`, `Anneal/MirSymExec/V2/*`)
# allows `lake build` and `scripts/lean_check.py --paranoid` (5 independent
# checkers on Lean v4.36.0) to verify full module coverage with zero unbuilt files.
set -euo pipefail

if [[ $# -ne 3 ]]; then
  echo "Usage: $0 <anneal_git_dir> <anneal_53_modules.txt> <dest_lake_dir>" >&2
  exit 2
fi

ANNEAL_DIR="$1"
MODULE_LIST="$2"
DEST_DIR="$3"

mkdir -p "$DEST_DIR"

count=0
while IFS= read -r rel_mod; do
  [[ -z "$rel_mod" ]] && continue
  if [[ "$rel_mod" == Trusted* ]]; then
    src="$ANNEAL_DIR/trusted/lean/$rel_mod"
  elif [[ "$rel_mod" == Anneal* ]]; then
    src="$ANNEAL_DIR/theory/$rel_mod"
  else
    echo "ERROR: unexpected module prefix in $MODULE_LIST: $rel_mod" >&2
    exit 1
  fi
  if [[ ! -f "$src" ]]; then
    echo "ERROR: missing module source: $src" >&2
    exit 1
  fi
  mkdir -p "$DEST_DIR/$(dirname "$rel_mod")"
  cp "$src" "$DEST_DIR/$rel_mod"
  count=$((count + 1))
done < "$MODULE_LIST"

if [[ "$count" -ne 53 ]]; then
  echo "ERROR: expected 53 Anneal/Trusted modules, staged $count" >&2
  exit 1
fi
echo "Staged $count Anneal/Trusted Lean modules into $DEST_DIR"
