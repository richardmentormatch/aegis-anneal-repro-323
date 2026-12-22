#!/usr/bin/env bash
# Clean-machine reproducibility script for post-quantum-reserve/core#323
# Answers https://github.com/post-quantum-reserve/core/issues/323#issuecomment-7933981363
# Runs 100% out-of-tree in $W. Prereqs: git, curl, tar, zstd, sha256sum, diff, python3, bwrap, cargo/rustc >= 1.88.
set -euo pipefail

B="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
W="${WORK_DIR:-$(mktemp -d)}"
mkdir -p "$W"

CORE_URL="https://github.com/post-quantum-reserve/core.git"
CORE_REV="be120f9a04993633251a32d1b1d8da333e968e81"
RULES_RS_SHA="6b5a27ff99620afdd1ce9d6c541789195c63487da4ac507862d19645c380ef9d"
STATE_RS_SHA="14e73fc069148fe21c5fb533dc66bfb742c6c5d7ef523a497948a29541f069d2"
RULES_SPEC_SHA="f1af1d64f254c55084f8d739f3e73574c1f1c9851f99aab0941792afd94f5e08"

ANNEAL_URL="https://github.com/google/anneal.git"
ANNEAL_TAG="anneal-v0.2.0-alpha.19"
ANNEAL_REV="30f745ebcf00f95a8ec8d326aa1d91b1209aca99"
ARCHIVE_URL="https://github.com/google/anneal/releases/download/anneal-toolchain-30f745ebcf00-1f7a3997b2e7f11c/anneal-toolchain-linux-x86_64.tar.zst"
ARCHIVE_SHA="1f7a3997b2e7f11c714de8eec62beb58b4dc035dd7bfa9cfe1bfd5e8e300e37e"
TC_ID="f963c6cd43fd4c4b49c8cf920d7c198b3c4b609c0ac570123583456e501ba249"

CAPTURE_SHA="b6142a33b781a28c4430fda9647bfaba2f2124b6d63607677071e891232068fe"
NANODA_SHA="cbf13950fc4a48f635a0beceeb5ed32dd82568b870cfd081b6391c1f2cf02ba5"
CON_RON_SHA="60f4ca9fb9436c323789fa49aae33af6dcd1b9b54b43a66b461779ce79fd8eec"
LEANEXPORT_SHA="f6a6483d518a11b323c28b9bac176d2220df0e9fc3230833815db9586669c074"

LEAN_TC="leanprover/lean4:v4.36.0"
LEAN_REV="611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9"
ELAN_URL="https://github.com/leanprover/elan/releases/download/v4.5.0/elan-x86_64-unknown-linux-gnu.tar.gz"
ELAN_SHA="797beeb1244d07a6887942f85b32b5c03339c5a69adbb24ffa6ca747eb6bd5e4"

CS_SPEC_SHA="c0374d786b422f9265474693110e18de399cce78453d038bf6d27966af925252"
CS_MANIFEST_SHA="321586640afec992960c3ebe7849652ec23b88fe12db05dc7a5caebe31740a24"

log() { printf '\n==> %s\n' "$*"; }
chk_sha() {
  local got; got="$(sha256sum "$1" | awk '{print $1}')"
  [[ "$got" == "$2" ]] || { echo "SHA-256 mismatch on $1: $got != $2" >&2; exit 1; }
}
stage_unit() {
  mkdir -p "$1"
  cp "$B/$2" "$1/lib.rs"; cp "$B/$3" "$1/request.json"
  cp "$B/$4" "$1/Spec.lean"; cp "$B/$5" "$1/Proof.lean"
}
run_measured() {
  local lbl="$1"; shift
  python3 - "$lbl" "$@" <<'PY'
import resource, shutil, subprocess, sys, time
lbl, cmd = sys.argv[1], sys.argv[2:]
tbin = shutil.which("time")
full = ([tbin, "-v", "--"] + cmd) if tbin else cmd
t0 = time.monotonic(); rc = subprocess.run(full).returncode; dt = time.monotonic() - t0
rss = resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss
print(f"[TELEMETRY] {lbl}: exit={rc} wall={dt:.2f}s peak_child_rss={rss/1024:.1f} MiB ({rss} KiB)")
sys.exit(rc)
PY
}

log "1/9 Verifying SHA256SUMS and passing Spec.lean receipt binding"
(cd "$B" && sha256sum -c SHA256SUMS)
chk_sha "$B/compact_size_Spec.lean" "$CS_SPEC_SHA"
python3 - "$B/compact_size_receipt.json" "$CS_SPEC_SHA" "$CS_MANIFEST_SHA" <<'PY'
import json, sys
r = json.load(open(sys.argv[1]))
assert r["audit"]["bindings"]["specificationManifestSha256"] == sys.argv[3]
s = [x for x in r["audit"]["sources"] if x["module"] == "Spec"]
assert len(s) == 1 and s[0]["sourceSha256"] == sys.argv[2]
PY

log "2/9 Verifying copied Rust/Lean definitions against core @ $CORE_REV"
if [[ -n "${CORE_REPO_CACHE:-}" && -d "$CORE_REPO_CACHE/.git" ]]; then
  CORE="$CORE_REPO_CACHE"
else
  CORE="$W/core"
  git init -q "$CORE"
  git -C "$CORE" remote add origin "$CORE_URL"
  git -C "$CORE" fetch -q --depth 1 origin "$CORE_REV"
fi
[[ "$(git -C "$CORE" rev-parse "${CORE_REV}^{commit}")" == "$CORE_REV" ]]

mkdir -p "$W/cv" "$W/cs"
git -C "$CORE" show "${CORE_REV}:crates/aegis-check/src/rules.rs" > "$W/cv/rules.rs"
git -C "$CORE" show "${CORE_REV}:crates/aegis-check/src/state.rs" > "$W/cv/state.rs"
git -C "$CORE" show "${CORE_REV}:lean/aegis-checker/AegisChecker/RulesSpec.lean" > "$W/cv/RulesSpec.lean"
git -C "$CORE" show "${CORE_REV}:scripts/lean_check.py" > "$W/cs/lean_check.py"
git -C "$CORE" show "${CORE_REV}:scripts/lean_export.lean" > "$W/cs/lean_export.lean"

chk_sha "$W/cv/rules.rs" "$RULES_RS_SHA"
chk_sha "$W/cv/state.rs" "$STATE_RS_SHA"
chk_sha "$W/cv/RulesSpec.lean" "$RULES_SPEC_SHA"

diff -u <(sed -n '518,522p' "$W/cv/rules.rs") "$B/plus_lib.rs"
diff -u <(sed -n '1147,1157p' "$W/cv/rules.rs") "$B/compact_size_lib.rs"
diff -u <(sed -n '354,361p' "$W/cv/rules.rs"; echo ""; sed -n '146,232p' "$W/cv/state.rs") "$B/state_step_lib.rs"
diff -u <(sed -n '654,655p' "$W/cv/RulesSpec.lean") <(sed -n '10,11p' "$B/compact_size_Spec.lean")

log "3/9 Pinning Google Anneal ($ANNEAL_REV), omnibus archive (Lean v4.35.0), and standalone Lean ($LEAN_TC)"
if [[ -n "${ANNEAL_REPO_CACHE:-}" && -d "$ANNEAL_REPO_CACHE/.git" ]]; then
  ANNEAL="$ANNEAL_REPO_CACHE"
else
  ANNEAL="$W/anneal"
  git clone --branch "$ANNEAL_TAG" --depth 1 "$ANNEAL_URL" "$ANNEAL"
fi
[[ "$(git -C "$ANNEAL" rev-parse HEAD)" == "$ANNEAL_REV" ]]

if [[ -n "${CARGO_ANNEAL_BIN_CACHE:-}" && -x "$CARGO_ANNEAL_BIN_CACHE" ]]; then
  CA="$CARGO_ANNEAL_BIN_CACHE"
else
  # Note: `--no-default-features` also builds G0-clean without ureq/rustls-webpki.
  (cd "$ANNEAL" && cargo build --release --locked -p cargo-anneal)
  CA="$ANNEAL/target/release/cargo-anneal"
fi

if [[ -n "${ANNEAL_XDG_CACHE:-}" && -d "$ANNEAL_XDG_CACHE/anneal/toolchain/$TC_ID" ]]; then
  export XDG_CACHE_HOME="$ANNEAL_XDG_CACHE"
else
  ARC="${ANNEAL_ARCHIVE_CACHE:-$W/anneal-toolchain-linux-x86_64.tar.zst}"
  [[ -f "$ARC" ]] || curl -fL --retry 3 -o "$ARC" "$ARCHIVE_URL"
  chk_sha "$ARC" "$ARCHIVE_SHA"
  export XDG_CACHE_HOME="$W/xdg_cache"; mkdir -p "$XDG_CACHE_HOME"
  "$CA" setup --local-archive "$ARC"
fi

TC="$XDG_CACHE_HOME/anneal/toolchain/$TC_ID"
chk_sha "$TC/bin/anneal-rustc-capture" "$CAPTURE_SHA"
chk_sha "$TC/lean/bin/nanoda_bin" "$NANODA_SHA"
chk_sha "$TC/lean/bin/con-ron" "$CON_RON_SHA"
chk_sha "$TC/lean/bin/leanexport" "$LEANEXPORT_SHA"
BV="$("$TC/lean/bin/lean" --version)"; echo "Bundled: $BV"
[[ "$BV" == *"eb6cafb7290e8bd5f2937522d8d804f58f02bafc"* ]]

export ELAN_HOME="${ELAN_HOME:-$W/elan}"
if [[ ! -x "$ELAN_HOME/bin/lake" ]]; then
  mkdir -p "$ELAN_HOME" "$W/edl"
  curl -fsSL --retry 3 -o "$W/edl/elan.tar.gz" "$ELAN_URL"
  chk_sha "$W/edl/elan.tar.gz" "$ELAN_SHA"
  tar -xzf "$W/edl/elan.tar.gz" -C "$W/edl" && chmod +x "$W/edl/elan-init"
  "$W/edl/elan-init" -y --no-modify-path --default-toolchain "$LEAN_TC"
fi
export PATH="$ELAN_HOME/bin:$PATH"
ELAN_TOOLCHAIN="$LEAN_TC" lean --version >/dev/null 2>&1 || elan toolchain install "$LEAN_TC"
LV="$(ELAN_TOOLCHAIN="$LEAN_TC" lean --version)"; echo "Standalone: $LV"
[[ "$LV" == *"$LEAN_REV"* ]]

log "4/9 Replaying Target 1 (plus)"
stage_unit "$W/t1" plus_lib.rs plus_request.json plus_Spec.lean plus_Proof.lean
if [[ "${SKIP_FULL_SCALAR_REPLAY:-0}" == "1" ]]; then
  set +e; "$CA" verify --fast-check --request "$W/t1/request.json"; rc=$?; set -e; [[ "$rc" -eq 3 ]]
else
  run_measured "target1_plus_verify_paranoid" "$CA" verify --request "$W/t1/request.json" \
    --artifacts "$W/t1_art" --receipt-out "$W/t1_receipt.json" --timing-sidecar-out "$W/t1_timing.json" --paranoid-quorum
  diff -u "$B/plus_Captured.lean" "$W/t1_art/capture/Captured.lean"
fi

log "5/9 Replaying Target 2 (compact_size)"
stage_unit "$W/t2" compact_size_lib.rs compact_size_request.json compact_size_Spec.lean compact_size_Proof.lean
if [[ "${SKIP_FULL_SCALAR_REPLAY:-0}" == "1" ]]; then
  set +e; "$CA" verify --fast-check --request "$W/t2/request.json"; rc=$?; set -e; [[ "$rc" -eq 3 ]]
else
  run_measured "target2_compact_size_verify" "$CA" verify --request "$W/t2/request.json" \
    --artifacts "$W/t2_art" --receipt-out "$W/t2_receipt.json" --timing-sidecar-out "$W/t2_timing.json"
  diff -u "$B/compact_size_Captured.lean" "$W/t2_art/capture/Captured.lean"
fi

log "6/9 Building standalone Lean v4.36.0 Lake package (57 modules) + #print axioms"
LP="$W/lake_cs"
bash "$B/stage_anneal_53_modules.sh" "$ANNEAL" "$B/anneal_53_modules.txt" "$LP"
cp "$B/lakefile.toml" "$LP/lakefile.toml"; cp "$B/lean-toolchain" "$LP/lean-toolchain"
cp "$B/compact_size_Captured.lean" "$LP/Captured.lean"; cp "$B/compact_size_Spec.lean" "$LP/Spec.lean"
cp "$B/compact_size_Expected.lean" "$LP/Expected.lean"; cp "$B/compact_size_Proof.lean" "$LP/Proof.lean"

(cd "$LP" && run_measured "lake_v436_cold_build" lake build)
printf 'import Proof\n#print axioms Proof.verify\n#print axioms Proof.compact_size_boundaries\n' > "$W/ax.lean"
(cd "$LP" && lake env lean "$W/ax.lean")
if [[ "${SKIP_FULL_SCALAR_REPLAY:-0}" != "1" ]]; then
  (cd "$LP" && run_measured "lean_check_v436_paranoid" python3 -I "$W/cs/lean_check.py" "$LP" --paranoid)
fi

log "7/9 Running maintenance probes (Refactor A & Refactor B)"
cp "$B/compact_size_refactor_a_Captured.lean" "$LP/Captured.lean"
(cd "$LP" && run_measured "lake_v436_incremental_refactor_a" lake build)

stage_unit "$W/ra" compact_size_refactor_a_lib.rs compact_size_request.json compact_size_Spec.lean compact_size_Proof.lean
set +e; "$CA" verify --fast-check --request "$W/ra/request.json"; rc=$?; set -e; [[ "$rc" -eq 3 ]]

stage_unit "$W/rb" compact_size_refactor_b_lib.rs compact_size_request.json compact_size_Spec.lean compact_size_Proof.lean
set +e; "$CA" verify --fast-check --request "$W/rb/request.json"; rc=$?; set -e; [[ "$rc" -ne 0 && "$rc" -ne 3 ]]
cp "$B/compact_size_refactor_b_Proof.lean" "$W/rb/Proof.lean"
set +e; "$CA" verify --fast-check --request "$W/rb/request.json"; rc=$?; set -e; [[ "$rc" -eq 3 ]]

log "8/9 Running two-part < 253 -> <= 253 negative control (unchanged Spec.lean)"
stage_unit "$W/mut" compact_size_mutant_lib.rs compact_size_request.json compact_size_Spec.lean compact_size_Proof.lean
set +e; diff -u --label a/lib.rs --label b/lib.rs "$B/compact_size_lib.rs" "$W/mut/lib.rs" > "$W/mut/p.patch"; set -e
diff -u "$B/compact_size_mutant_le253.patch" "$W/mut/p.patch"
chk_sha "$W/mut/Spec.lean" "$CS_SPEC_SHA"

set +e; "$CA" verify --request "$W/mut/request.json" --artifacts "$W/mut_art"; rc=$?; set -e; [[ "$rc" -ne 0 ]]
diff -u "$B/compact_size_mutant_Captured.lean" "$W/mut_art/capture/Captured.lean"

cp "$W/mut_art/capture/Captured.lean" "$LP/Captured.lean"
chk_sha "$LP/Spec.lean" "$CS_SPEC_SHA"
set +e; (cd "$LP" && lake build Proof); rc_8a=$?; set -e; [[ "$rc_8a" -ne 0 ]]

cp "$B/compact_size_Disproof.lean" "$LP/Disproof.lean"
printf '\n[[lean_lib]]\nname = "Disproof"\n' >> "$LP/lakefile.toml"
chk_sha "$LP/Spec.lean" "$CS_SPEC_SHA"
(cd "$LP" && run_measured "lake_v436_build_disproof" lake build Disproof)

cat > "$W/ax_d.lean" <<'LEAN'
import Disproof
#print axioms Disproof.rules_spec_at_253
#print axioms Disproof.mutant_exec_at_253
#print axioms Disproof.mutant_behavior_at_253
#print axioms Disproof.mutant_refutes_spec
#print axioms Disproof.mutant_refutes_unit_theorem
LEAN
(cd "$LP" && lake env lean "$W/ax_d.lean")
(cd "$LP" && lake env lean --run "$W/cs/lean_export.lean" -- Disproof > "$W/d.ndjson" && \
  run_measured "disproof_5_kernel_replay" lake check "--from-export=$W/d.ndjson" --paranoid)

log "9/9 Running experimental Profile v2 diagnostic probes on state::step"
stage_unit "$W/s1" state_step_lib.rs state_step_unit_request.json state_step_Spec.lean state_step_Proof_placeholder.lean
set +e; "$CA" verify --request "$W/s1/request.json" --artifacts "$W/s1_art"; set -e
diff -u "$B/state_step_Captured.lean" "$W/s1_art/capture/Captured.lean"

stage_unit "$W/s2" state_step_lib.rs state_step_crate_all_request.json state_step_Spec.lean state_step_Proof_placeholder.lean
set +e; "$CA" verify --request "$W/s2/request.json" --artifacts "$W/s2_art" > "$W/s2.log" 2>&1; rc=$?; set -e
[[ "$rc" -ne 0 ]] && grep -F "core::fmt::Debug" "$W/s2.log"

stage_unit "$W/s3" state_step_lib.rs state_step_crate_nodebug_request.json state_step_Spec.lean state_step_Proof_placeholder.lean
set +e; "$CA" verify --request "$W/s3/request.json" --artifacts "$W/s3_art"; set -e
diff -u "$B/state_step_crate_nodebug_Captured.lean" "$W/s3_art/capture/Captured.lean"

stage_unit "$W/s4" state_step_lib.rs state_step_unit_request.json state_step_exec_Spec.lean state_step_exec_Proof.lean
set +e; "$CA" verify --fast-check --request "$W/s4/request.json" > "$W/s4.log" 2>&1; rc=$?; set -e
[[ "$rc" -ne 0 ]] && grep -F "x✝ : Spec.stepCanariesHold Captured.program" "$W/s4.log"

log "ALL REPRODUCIBILITY CHECKS COMPLETED SUCCESSFULLY in $W"
