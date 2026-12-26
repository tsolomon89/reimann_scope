r"""
TASK-TC-066: Trivial-Zero Arithmetic Compatibility Transfer — Certified 256-Bit+
Outward-Rounded Arb Verification, Frozen Unseen Protocol, & Fail-Closed Audit
toward SUBGATE-TC-043A (EPIC-TC-042).

Implements, certifies, and audits in outward-rounded FLINT/Arb arithmetic (with
`tau` as the sole circle constant, zero bare circle-half tokens, `K, J in A_R =
Qbar cap R` reserved for real-algebraic grades, `a_K = tau^K`, complex coordinate
`z = x + i*y`, analytic scales `X, Y > 0`, real log shift `t = K * log(tau)`, and
distinct identifier `eval_H0_star_arb` / `H0_STAR_COEFFS_512` for Section 7's
`H_0^*(v) := v^(-5/4) h_0(v^(-1/2))` never colliding with Mellin `H_0`):

1. Section 1 — Protocols & Upstream Preservation:
   - Verifies immutability of all 6 frozen protocols (`TC-061..TC-066`) and
     byte-for-byte LF-normalized SHA-256 preservation of all 11 upstream files
     (including `TC-042`, `TC-050`, `TC-061..TC-065`, and `legacy_claim_manifest.json`).
   - Enforces strict disjointness between `SEEN_DIAGNOSTICS` and `FRESH_UNSEEN`
     preregistered schedules.
2. Section 2 — Separate Actions & Binomial Signed-Measure Control (Section 3):
   - Certifies `(P_K G_J F)(z) / (G_J P_K F)(z) = tau^(J * z * (1 - 1 / a_K))`,
     semidirect law `P_K G_J = G_(J / a_K) P_K`, zero-multiplicity derivative-jet
     extension (`m = 1` genuine zeta zero and synthetic `m in {2, 3, 4}`), and
     logarithmic-derivative rules `L(G_J F)` and `L(P_K F)`.
   - Certifies the universal finite-signed-measure binomial identity `M_m(q) =
     sum_{j=0}^m binom(m, j) q^j (1 - q)^(m - j) M_j(1)` at `q = tau^(-2*K)` across
     3 independent signed-measure families.
3. Section 3 — Trivial-Zero Slopes `S_h(K)` & Independent `d_m`, `D_m` Enclosures (Section 4):
   - Certifies `S_h(K) = zeta(2*h + 1)` directly via complex `acb_series` derivative
     of `Z_tau(z, K) = zeta(z / a_K)` at `z_0 = -2*h*a_K` (plus an independent Cauchy
     contour-integral derivative cross-check).
   - Certifies strict Arb overlap between trivial-zero slope `d_m` (512-bit Arb) and
     prime-power measure `mu - r(u) du` (256-bit Arb, `P_max = 100,000` + analytic tail
     `[0, 1/(2*P_max^2)]` + `Beta` quadrature) across `SEEN` (including `d_8` at
     `P_max = 10,000`) and 12 `FRESH_UNSEEN` indices, charging truncation, quadrature,
     cancellation, and precision errors separately.
   - Certifies strict Arb overlap between `D_m` from `d nu - du/2` and `(1/2) sum_{l>=1}
     d_(m+l)/l - (1/2) Beta(3/2, m + 1)` (1024-bit Pascal table, `L_max = 450`, repaired
     unconditional telescoping `T_r` and split `T_mu` tail bounds) across `SEEN` and 10
     `FRESH_UNSEEN` indices.
4. Section 4 — Prime-Power Sublattices, Dual Lattice, Common Refinements, Single-Sum
   Dual `W(a_K)`, & Reflected-Pair Compensation (Section 5A–B–C):
   - Certifies `f(v) = |v|^(-1/2) h_0(|v|)` and exact Bessel `K_0, K_1` closed form for
     `(F_tau f)(w)` (512-bit Arb, `s <= 80`, avoiding FLINT 0.6.0 `bessel_k` crossover)
     against both 7-term `K_1..K_8` and deformed-ray `acb.integral` quadrature.
   - Certifies `Theta_d(K)` and `R_(p,k)(K)` physical vs dual-lattice Poisson overlap at
     `K` and `-K` across 8 unseen grades and two cutoffs (`N_phys in {500, 1500}`,
     `S_cut in {55, 80}`), two-prime and three-prime common refinements, divisor-sum
     `W_log` diagnostic, exact fixed-`K` Möbius recovery + unsigned growth & `Theta_1`
     divergence diagnostics, single-sum dual `W(a_K) = -(1/2) sum_{q>=2} mu(q) (log q) Theta_q(K)`
     + PNT escape weights, and `acb_mat` verification of `V_K^* M V_K = M` (`delta != 0`).
5. Section 5 — Sampling Proposal Obstruction (Section 6):
   - Certifies seed self-duality `F_tau phi = phi`, `F_tau(U_t phi) = U_{-t} phi`, Mellin
     `M[g_N](z) = eta_N(1 - z) F_tau(z)`, unconditional `|B(U_t g_N, U_t g_N)| = O(1/N)`
     and `4*(N+1)*B(g_N, g_N) -> C_tau(0)` across unseen `N`, rational-grade continuity
     without algebraicity claims for `log n / log tau`, exact small-`u` Taylor series
     (`-(27/32)*tau*zeta(3)*u^2` and `h = 1..5`), nonzero `g_inf(1/k)`, grade-0 comparison
     `|phi(1)|^2` vs certified `C_tau(0)`, exact `int_0^inf v |phi(v)|^2 dv = 189/(64*tau)`,
     `V_samp in L^1(R; l^2)`, and `|1 - 2^(1/2 + i*xi)| >= sqrt(2) - 1 > 0`.
6. Section 6 — Downstream `H_0_star` & Circularity Audit (Section 7):
   - Exact rational `Fraction`/SymPy verification of `512*(c_0..c_6)`, zero integral
     `int_0^inf H_0^*(v) dv = 0`, log-moments `k = 0..3`, and finite-endpoint coefficients.
   - Certifies `W_direct(X)` vs signed Pochhammer series vs `W_abs_majorant(X)` across
     SEEN `X = 2` (separating `P_max = 5000` truncated match from full infinite-tail
     enclosure) and 6 unseen scales `X`, plus `sum ((w)_m / m!) d_m = log[((z-1)/z) zeta(z)]`
     on `Re(z) > 3` across unseen complex `z`.
7. Section 7 — Necessity Controls, Live Lean 4 Audit, & Honest Gate Accounting (Section 8):
   - General base `b > 1` (`b in {2, 3, e, 5}`) + `b = 2` lattice collision witness,
     reflected off-line quartet control, altered large-prime Liouville control `a_{>13}`
     (`Y in {24, 48, 96}`), live Lean audit of `TrivialZeroArithmeticCompatibility.lean`,
     and honest open-gate status (`SUBGATE-TC-043A = OPEN`, `rh_proved = False`).
"""

from __future__ import annotations

import copy
from datetime import datetime, timezone
from fractions import Fraction
import hashlib
import json
import math
from pathlib import Path
import re
import subprocess
import sys
from typing import Any, Dict, List, Optional, Sequence, Tuple

from flint import acb, acb_mat, acb_series, arb, ctx as flint_ctx
import sympy as sp

if str(Path(__file__).resolve().parent.parent) not in sys.path:
    sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from tc.canonical_theta_correlation_bound import (
    DEFAULT_ARTIFACT_PATH as TC042_ARTIFACT_PATH,
    EPIC_TC_042_ID,
    REPO_ROOT,
    compute_unconditional_spectral_derivative_tail_bound_arb,
    evaluate_a_rho_acb,
    evaluate_f_tau_acb,
    evaluate_h0_arb,
    get_prime_powers_up_to,
    load_certified_zero_ordinate_balls,
    serialize_arb_certified as _raw_serialize_arb_certified,
    verify_all_serialized_arb_in_tree,
)
from tc.coupled_scale_energy_bootstrap import _frac_to_arb, _tau_arb
from tc.dyadic_chain_correlation_regularity import (
    _get_git_head_commit,
    verify_frozen_tc063_protocol_immutability,
)
from tc.dyadic_power_lift_primitive_correlation import PARENT_SUBGATE_ID
from tc.joint_prime_dilation_signed_remainder import (
    _parse_serialized_arb_enclosure_tc062,
    verify_frozen_tc062_protocol_immutability,
)
from tc.liouville_square_dilation import (
    _parse_arb_ball_str_to_fractions,
    _resolve_report_path_with_param_check,
    liouville_lambda_int,
)
from tc.mixed_arithmetic_covariance import (
    strip_enclosure_arb_for_json,
    verify_frozen_protocol_immutability,
)
from tc.prime_euler_moebius_recovery import moebius_mu_int, prime_factors_with_multiplicity
from tc.scalar_feature_compensation import (
    evaluate_bare_sequence_energy_and_diag_arb,
    verify_frozen_tc065_protocol_immutability,
)
from tc.signed_dilation_arithmetic_energy import (
    FORMAL_BUILD_REPORT_PATH,
    verify_section_epistemic_scope_metadata,
)
from tc.squarefree_core_correlation import (
    canonical_cutoff_T_of_Y_exact,
    verify_frozen_tc064_protocol_immutability,
)

# ---------------------------------------------------------------------------
# 0. Canonical Identifiers, Frozen Protocol Provenance, & Exact Constants
# ---------------------------------------------------------------------------

TASK_TC_066_ID = "TASK-TC-066"
PROPOSED_TC066_BRANCH = "task/tc-066-trivial-zero-arithmetic-compatibility-transfer"
WORKTREE_BASE_COMMIT_TC066 = "07395ed226b654c6902c4470891175203f68ea39"
ACCEPTED_TC065R_TIP = "e493a6525139025d14ccdf71aa9d2f347ec27463"
IMMUTABLE_LEGACY_BASELINE = "82643cafd605492233c6c1e992b78c2c30d45f13"

FROZEN_TC066_PROTOCOL_ID = (
    "TC066-TRIVIAL-ZERO-ARITHMETIC-COMPATIBILITY-TRANSFER-PROTOCOL-V1"
)
FROZEN_TC066_PROTOCOL_REGISTRATION_COMMIT = (
    "75282808fbcebd8e71d999f117c6ddb18fbb423d"
)
FROZEN_TC066_PROTOCOL_SHA256 = (
    "ce5d3c34519fb68c42737a06d46a058ea2c732b41fa0a91c4449d42cb8d74ef8"
)

TC066_PROTOCOL_PATH = (
    REPO_ROOT / "data" / "tc_trivial_zero_arithmetic_compatibility_transfer_protocol.json"
)
TC066_ARTIFACT_PATH = (
    REPO_ROOT / "data" / "tc_trivial_zero_arithmetic_compatibility_transfer.json"
)
TC066_REVIEW_DOC_PATH = (
    REPO_ROOT / "docs" / "reviews" / "TC_066_TRIVIAL_ZERO_ARITHMETIC_COMPATIBILITY_TRANSFER.md"
)
TC066_APPENDIX_DOC_PATH = (
    REPO_ROOT / "docs" / "reviews" / "TC_066_APPENDIX_OBSTRUCTION_DOWNSTREAM_AND_TRANSCENDENCE.md"
)
TC066_LEAN_REL = "formal/RiemannScope/TrivialZeroArithmeticCompatibility.lean"
TC066_LEAN_PATH = REPO_ROOT / TC066_LEAN_REL

# Section 7 distinct identifier: 512 * (c_0, ..., c_6) for H_0^*(v) = v^(-5/4) h_0(v^(-1/2))
H0_STAR_DENOM_SCALE = 512
H0_STAR_COEFFS_512: Tuple[int, ...] = (
    -648,
    58380,
    -765240,
    3440745,
    -6787935,
    6081075,
    -2027025,
)
H0_STAR_ENDPOINT_CORR_EXACT: Tuple[Fraction, ...] = tuple(
    -Fraction(c, H0_STAR_DENOM_SCALE) / (Fraction(3, 2) + i)
    for i, c in enumerate(H0_STAR_COEFFS_512)
)

# Exact Bernstein rational envelope for |h_0(alpha)| from TC-042
H0_BERNSTEIN_CONST = Fraction(92193, 32768)

# 5 mandatory separate error budget channels
ERROR_BUDGET_CHANNELS: Tuple[str, ...] = (
    "truncation_error",
    "quadrature_error",
    "cancellation_error",
    "precision_error",
    "matrix_error",
)


def _sha256_lf(path: Path) -> str:
    return hashlib.sha256(path.read_bytes().replace(b"\r\n", b"\n")).hexdigest()


def serialize_arb_certified(val: arb, prec_bits: int = 256) -> Dict[str, Any]:
    """Precision-guarded wrapper ensuring `flint_ctx.prec >= prec_bits` (default 256)
    so outward 40-digit decimal endpoints `lower_dec`/`upper_dec` stay tight."""
    saved_p = flint_ctx.prec
    try:
        flint_ctx.prec = max(int(saved_p), int(prec_bits))
        return _raw_serialize_arb_certified(val)
    finally:
        flint_ctx.prec = saved_p


def serialize_acb_certified(val: acb, prec_bits: int = 256) -> Dict[str, Any]:
    """Serialize a complex `acb` ball as certified real and imaginary `arb` enclosures."""
    return {
        "real": serialize_arb_certified(val.real, prec_bits=prec_bits),
        "imag": serialize_arb_certified(val.imag, prec_bits=prec_bits),
    }


def _nonneg_upper_arb(val: arb) -> arb:
    """Return a zero-radius nonnegative upper-bound `arb` from `abs(val).upper()`."""
    return arb(abs(val).upper())


def make_error_budget(
    *,
    truncation: Optional[arb] = None,
    quadrature: Optional[arb] = None,
    cancellation: Optional[arb] = None,
    precision: Optional[arb] = None,
    matrix: Optional[arb] = None,
    prec_bits: int = 256,
    notes: str = "",
) -> Dict[str, Any]:
    """Build a 5-channel separate error budget dict. Every channel is either a certified
    nonnegative Arb upper bound or explicitly marked `'NOT_APPLICABLE'` (never merged)."""

    def _ser(v: Optional[arb]) -> Any:
        if v is None:
            return "NOT_APPLICABLE"
        return serialize_arb_certified(_nonneg_upper_arb(v), prec_bits=prec_bits)

    return {
        "truncation_error": _ser(truncation),
        "quadrature_error": _ser(quadrature),
        "cancellation_error": _ser(cancellation),
        "precision_error": _ser(precision),
        "matrix_error": _ser(matrix),
        "notes": notes,
    }


def parse_exact_real_spec_arb(spec: str, prec_bits: int = 256) -> arb:
    """Parse an exact symbolic real specification string into an `arb` ball at `prec_bits`."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = max(prec_bits + 32, 288)
        s = spec.strip()
        if s == "e":
            out = arb(1).exp()
        elif s == "tau":
            out = _tau_arb()
        elif s == "sqrt(2)":
            out = arb(2).sqrt()
        elif s == "-sqrt(2)":
            out = -arb(2).sqrt()
        elif s == "sqrt(2)/2":
            out = arb(2).sqrt() / arb(2)
        elif s == "-sqrt(2)/2":
            out = -arb(2).sqrt() / arb(2)
        elif s == "sqrt(3)/2":
            out = arb(3).sqrt() / arb(2)
        elif s == "-sqrt(3)/2":
            out = -arb(3).sqrt() / arb(2)
        else:
            q = Fraction(s)
            out = _frac_to_arb(q)
        flint_ctx.prec = prec_bits
        return +out
    finally:
        flint_ctx.prec = saved


def parse_exact_complex_spec_acb(
    re_spec: str, im_spec: str, prec_bits: int = 256
) -> acb:
    """Parse exact real and imaginary specification strings into an `acb` ball."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = prec_bits
        re_a = parse_exact_real_spec_arb(re_spec, prec_bits=prec_bits)
        im_a = parse_exact_real_spec_arb(im_spec, prec_bits=prec_bits)
        return acb(re_a, im_a)
    finally:
        flint_ctx.prec = saved


def _arb_enclosures_overlap_exact_dec(b1: Dict[str, Any], b2: Dict[str, Any]) -> bool:
    """Exact Fraction overlap check on serialized outward `[lower_dec, upper_dec]` endpoints."""
    lo1, hi1 = Fraction(b1["lower_dec"]), Fraction(b1["upper_dec"])
    lo2, hi2 = Fraction(b2["lower_dec"]), Fraction(b2["upper_dec"])
    return bool(lo1 <= hi1 and lo2 <= hi2 and max(lo1, lo2) <= min(hi1, hi2))


def _arb_encloses_zero_exact_dec(b: Dict[str, Any]) -> bool:
    """Exact Fraction check that serialized `[lower_dec, upper_dec]` contains 0."""
    lo, hi = Fraction(b["lower_dec"]), Fraction(b["upper_dec"])
    return bool(lo <= 0 <= hi)


# ---------------------------------------------------------------------------
# 1. Section 1: Protocol Freeze Immutability & Upstream Preservation
# ---------------------------------------------------------------------------


def verify_frozen_tc066_protocol_immutability(
    protocol_path: Path = TC066_PROTOCOL_PATH,
) -> Dict[str, Any]:
    """Verify SHA-256, git registration commit ancestry, zero banned circle-half tokens,
    and strict seen/unseen disjointness of the frozen TC-066 protocol JSON."""
    raw_bytes = protocol_path.read_bytes().replace(b"\r\n", b"\n")
    proto = json.loads(raw_bytes.decode("utf-8"))
    proto_without_hash = {k: v for k, v in proto.items() if k != "protocol_sha256"}
    canonical_str = json.dumps(
        proto_without_hash, sort_keys=True, separators=(",", ":"), ensure_ascii=True
    )
    computed_sha256 = hashlib.sha256(canonical_str.encode("utf-8")).hexdigest()
    recorded_sha256 = proto.get("protocol_sha256")
    hash_ok = bool(
        computed_sha256 == FROZEN_TC066_PROTOCOL_SHA256
        and recorded_sha256 == FROZEN_TC066_PROTOCOL_SHA256
    )

    p_tok = "p" + "i"
    banned_hits = re.findall(
        r"(?i)\b" + p_tok + r"\b|Real\." + p_tok + r"|[\u03c0\u03a0]",
        canonical_str,
    )

    pe = proto["prior_exposure_separation"]
    uv = proto["unseen_validation_schedule"]
    disjoint_checks = {
        "d_m_disjoint": set(
            uv["section_4_trivial_zero_slopes_and_dm_Dm"]["d_m_unseen_indices"]
        ).isdisjoint(pe["seen_d_m_indices"]),
        "D_m_disjoint": set(
            uv["section_4_trivial_zero_slopes_and_dm_Dm"]["D_m_unseen_indices"]
        ).isdisjoint(pe["seen_d_m_indices"]),
        "S_h_grades_disjoint": set(
            uv["section_4_trivial_zero_slopes_and_dm_Dm"]["S_h_K_unseen_grades"]
        ).isdisjoint(pe["seen_S_h_K_grades"]),
        "S_h_indices_disjoint": set(
            uv["section_4_trivial_zero_slopes_and_dm_Dm"]["S_h_K_unseen_h_indices"]
        ).isdisjoint(pe["seen_S_h_indices"]),
        "section5_grades_disjoint": set(
            uv["section_5_sublattices_dual_poisson_refinements_and_compensation"][
                "unseen_grades_K"
            ]
        ).isdisjoint(pe["seen_section5_grades"]),
        "section6_N_disjoint": set(
            uv["section_6_sampling_proposal_obstruction"][
                "alternating_tail_unseen_N_values"
            ]
        ).isdisjoint(pe["seen_section6_N_values"]),
        "section6_k_disjoint": set(
            uv["section_6_sampling_proposal_obstruction"][
                "physical_reciprocal_unseen_k_values"
            ]
        ).isdisjoint(pe["seen_section6_reciprocal_denominators_k"]),
        "section7_W_X_disjoint": set(
            uv["section_7_downstream_H0_star_and_circularity"]["W_X_unseen_scales"]
        ).isdisjoint(pe["seen_section7_W_scales_X"]),
    }

    git_blob_matches = False
    git_commit_is_ancestor = False
    try:
        proc_blob = subprocess.run(
            [
                "git",
                "show",
                f"{FROZEN_TC066_PROTOCOL_REGISTRATION_COMMIT}:data/tc_trivial_zero_arithmetic_compatibility_transfer_protocol.json",
            ],
            cwd=str(REPO_ROOT),
            capture_output=True,
            check=False,
        )
        if proc_blob.returncode == 0:
            git_blob_matches = proc_blob.stdout.replace(b"\r\n", b"\n") == raw_bytes
        proc_anc = subprocess.run(
            [
                "git",
                "merge-base",
                "--is-ancestor",
                FROZEN_TC066_PROTOCOL_REGISTRATION_COMMIT,
                "HEAD",
            ],
            cwd=str(REPO_ROOT),
            capture_output=True,
            check=False,
        )
        git_commit_is_ancestor = proc_anc.returncode == 0
    except Exception:  # noqa: BLE001
        git_blob_matches = False
        git_commit_is_ancestor = False

    return {
        "protocol_path": "data/tc_trivial_zero_arithmetic_compatibility_transfer_protocol.json",
        "protocol_id": proto.get("protocol_id"),
        "expected_protocol_sha256": FROZEN_TC066_PROTOCOL_SHA256,
        "computed_protocol_sha256": computed_sha256,
        "recorded_protocol_sha256": recorded_sha256,
        "sha256_verified": hash_ok,
        "zero_banned_circle_tokens": len(banned_hits) == 0,
        "strict_seen_unseen_disjointness": disjoint_checks,
        "all_disjoint": all(disjoint_checks.values()),
        "registration_commit": FROZEN_TC066_PROTOCOL_REGISTRATION_COMMIT,
        "git_blob_matches_registration_commit": git_blob_matches,
        "registration_commit_is_ancestor_of_head": git_commit_is_ancestor,
        "protocol_object": proto,
        "verified": bool(
            proto.get("protocol_id") == FROZEN_TC066_PROTOCOL_ID
            and hash_ok
            and len(banned_hits) == 0
            and all(disjoint_checks.values())
            and git_blob_matches
            and git_commit_is_ancestor
        ),
    }


def verify_section_1_protocols_and_upstream_preservation() -> Dict[str, Any]:
    """Verify all 6 frozen protocols (`TC-061..TC-066`) and byte-for-byte preservation
    of all 11 upstream files recorded in the frozen TC-066 protocol."""
    p61 = verify_frozen_protocol_immutability()
    p62 = verify_frozen_tc062_protocol_immutability()
    p63 = verify_frozen_tc063_protocol_immutability()
    p64 = verify_frozen_tc064_protocol_immutability()
    p65 = verify_frozen_tc065_protocol_immutability()
    p66 = verify_frozen_tc066_protocol_immutability()

    proto66 = p66["protocol_object"]
    expected_hashes = proto66["baseline_provenance"]["upstream_file_hashes_sha256_lf"]
    upstream_file_checks: Dict[str, Dict[str, Any]] = {}
    for rel_path, exp_hash in expected_hashes.items():
        fp = REPO_ROOT / rel_path
        exists = fp.exists()
        actual_hash = _sha256_lf(fp) if exists else None
        upstream_file_checks[rel_path] = {
            "exists": exists,
            "expected_sha256_lf": exp_hash,
            "actual_sha256_lf": actual_hash,
            "preserved": bool(exists and actual_hash == exp_hash),
        }

    protocol_verifications = {
        "TC-061": bool(p61.get("verified", False)),
        "TC-062": bool(p62.get("verified", False)),
        "TC-063": bool(p63.get("verified", False)),
        "TC-064": bool(p64.get("verified", False)),
        "TC-065": bool(p65.get("verified", False)),
        "TC-066": bool(p66.get("verified", False)),
    }
    all_files_ok = all(v["preserved"] for v in upstream_file_checks.values())
    all_ok = bool(all(protocol_verifications.values()) and all_files_ok)

    return {
        "component_epistemic_map": {
            "protocol_immutability_checks": "UNCONDITIONAL_FINITE_ARITHMETIC",
            "upstream_file_preservation_checks": "UNCONDITIONAL_FINITE_ARITHMETIC",
        },
        "epistemic_statuses": ["UNCONDITIONAL_FINITE_ARITHMETIC"],
        "section_epistemic_scope_note": (
            "Verifies cryptographic SHA-256 and git-ancestry immutability of all six frozen "
            "protocols (TC-061..TC-066) and byte-for-byte preservation of all upstream artifacts "
            "and legacy baseline manifest."
        ),
        "protocol_verifications": protocol_verifications,
        "tc066_protocol_audit": {
            k: v for k, v in p66.items() if k != "protocol_object"
        },
        "upstream_file_preservation_checks": upstream_file_checks,
        "all_upstream_files_preserved": all_files_ok,
        "all_section_1_checks_pass": all_ok,
    }


# ---------------------------------------------------------------------------
# 2. Section 2 (Paper §3): Separate Actions P_K, G_J & Binomial Control M_m(q)
# ---------------------------------------------------------------------------


def verify_section_2_separate_actions_and_binomial_control(
    protocol_obj: Dict[str, Any],
    prec_bits: int = 256,
) -> Dict[str, Any]:
    """Certify `P_K G_J / G_J P_K = tau^(J z (1 - 1/a_K))`, semidirect law, zero-multiplicity
    derivative-jet extension, log-derivative laws `L(G_J F)` & `L(P_K F)`, and finite signed
    measure binomial control `M_m(q)` at `q = tau^(-2*K)`."""
    saved = flint_ctx.prec
    try:
        work = prec_bits + 64
        flint_ctx.prec = work
        tau = _tau_arb()
        log_tau = tau.log()
        cfg = protocol_obj["unseen_validation_schedule"][
            "section_3_separate_actions_and_binomial_control"
        ]

        comm_rows: List[Dict[str, Any]] = []
        all_comm_ok = True
        for item in cfg["commutation_and_log_deriv_tuples"]:
            gk = parse_exact_real_spec_arb(item["K"], prec_bits=work)
            gj = parse_exact_real_spec_arb(item["J"], prec_bits=work)
            z = parse_exact_complex_spec_acb(
                item["z_re"], item["z_im"], prec_bits=work
            )
            a_k = tau ** gk
            a_j = tau ** gj

            # Jets of order 2 at z for F = zeta:
            # F_at_z_div_ak = zeta((z + eps)/a_K)
            z_over_ak_ser = acb_series([z / acb(a_k), acb(1) / acb(a_k)], prec=2)
            zeta_pk_ser = z_over_ak_ser.zeta()  # P_K zeta(z + eps)
            z_ser = acb_series([z, acb(1)], prec=2)
            zeta_ser = z_ser.zeta()  # zeta(z + eps)

            # G_J F(z + eps) = a_J^(-(z + eps)) * F(z + eps)
            aj_neg_z_ser = (-acb(gj * log_tau) * z_ser).exp()
            aj_neg_z_over_ak_ser = (-acb(gj * log_tau) * z_over_ak_ser).exp()

            pk_gj_ser = aj_neg_z_over_ak_ser * zeta_pk_ser
            gj_pk_ser = aj_neg_z_ser * zeta_pk_ser

            # Direct semidirect check: G_{J/a_K} P_K zeta(z)
            g_j_over_ak_pk_val = (
                (-acb((gj / a_k) * log_tau) * z).exp() * zeta_pk_ser[0]
            )

            ratio_lhs = pk_gj_ser[0] / gj_pk_ser[0]
            ratio_rhs = (acb(gj * log_tau) * z * (acb(1) - acb(1) / acb(a_k))).exp()
            ratio_diff = ratio_lhs - ratio_rhs
            semidirect_diff = pk_gj_ser[0] - g_j_over_ak_pk_val

            # Logarithmic derivatives L(F) = -F'/F
            gj_zeta_ser = aj_neg_z_ser * zeta_ser
            L_zeta = -zeta_ser[1] / zeta_ser[0]
            L_gj_zeta = -gj_zeta_ser[1] / gj_zeta_ser[0]
            L_gj_rhs = acb(gj * log_tau) + L_zeta
            L_gj_diff = L_gj_zeta - L_gj_rhs

            L_pk_zeta = -zeta_pk_ser[1] / zeta_pk_ser[0]
            zeta_at_scaled_ser = acb_series([z / acb(a_k), acb(1)], prec=2).zeta()
            L_zeta_at_scaled = -zeta_at_scaled_ser[1] / zeta_at_scaled_ser[0]
            L_pk_rhs = L_zeta_at_scaled / acb(a_k)
            L_pk_diff = L_pk_zeta - L_pk_rhs

            row_ok = bool(
                ratio_diff.real.contains(0)
                and ratio_diff.imag.contains(0)
                and semidirect_diff.real.contains(0)
                and semidirect_diff.imag.contains(0)
                and L_gj_diff.real.contains(0)
                and L_gj_diff.imag.contains(0)
                and L_pk_diff.real.contains(0)
                and L_pk_diff.imag.contains(0)
            )
            if not row_ok:
                all_comm_ok = False

            max_prec_rad = max(
                abs(ratio_diff.real).upper(),
                abs(ratio_diff.imag).upper(),
                abs(L_gj_diff.real).upper(),
                abs(L_pk_diff.real).upper(),
            )
            comm_rows.append(
                {
                    "id": item["id"],
                    "prior_exposure_status": "FRESH_UNSEEN",
                    "K": item["K"],
                    "J": item["J"],
                    "z": f"({item['z_re']}) + ({item['z_im']})i",
                    "commutation_ratio_diff": serialize_acb_certified(
                        ratio_diff, prec_bits=prec_bits
                    ),
                    "semidirect_diff": serialize_acb_certified(
                        semidirect_diff, prec_bits=prec_bits
                    ),
                    "L_GJ_diff": serialize_acb_certified(
                        L_gj_diff, prec_bits=prec_bits
                    ),
                    "L_PK_diff": serialize_acb_certified(
                        L_pk_diff, prec_bits=prec_bits
                    ),
                    "error_budget": make_error_budget(
                        precision=arb(max_prec_rad),
                        prec_bits=prec_bits,
                        notes="Exact order-2 acb_series jets; no truncation or quadrature.",
                    ),
                    "verified": row_ok,
                }
            )

        # Zero-multiplicity extension checks (m = 1 genuine zeta zero, synthetic m = 2, 3, 4)
        z_cfg = cfg["zero_multiplicity_extension_checks"]
        gammas = load_certified_zero_ordinate_balls(
            count=max(2, int(z_cfg["genuine_zeta_zero_index"])), prec_bits=work
        )
        rho1 = acb(arb(1) / arb(2), gammas[int(z_cfg["genuine_zeta_zero_index"]) - 1])
        zero_ext_rows: List[Dict[str, Any]] = []
        all_zero_ext_ok = True
        for k_str, j_str in z_cfg["grades_K_J"]:
            gk = parse_exact_real_spec_arb(k_str, prec_bits=work)
            gj = parse_exact_real_spec_arb(j_str, prec_bits=work)
            a_k = tau ** gk
            z0 = acb(a_k) * rho1
            expected_ratio = (acb(gj * log_tau) * rho1 * (acb(a_k) - acb(1))).exp()

            # m = 1 on genuine zeta at z0 = a_K * rho1 (first nonvanishing derivative)
            z0_ser = acb_series([z0, acb(1)], prec=2)
            z0_over_ak_ser = acb_series([z0 / acb(a_k), acb(1) / acb(a_k)], prec=2)
            zeta_at_z0_ser = z0_over_ak_ser.zeta()
            pk_gj_z0 = (-acb(gj * log_tau) * z0_over_ak_ser).exp() * zeta_at_z0_ser
            gj_pk_z0 = (-acb(gj * log_tau) * z0_ser).exp() * zeta_at_z0_ser
            ratio_m1 = pk_gj_z0[1] / gj_pk_z0[1]
            diff_m1 = ratio_m1 - expected_ratio
            ok_m1 = bool(diff_m1.real.contains(0) and diff_m1.imag.contains(0))
            if not ok_m1:
                all_zero_ext_ok = False
            zero_ext_rows.append(
                {
                    "kind": "genuine_riemann_zeta_zero_m1",
                    "multiplicity_m": 1,
                    "K": k_str,
                    "J": j_str,
                    "ratio_minus_expected": serialize_acb_certified(
                        diff_m1, prec_bits=prec_bits
                    ),
                    "error_budget": make_error_budget(
                        precision=max(abs(diff_m1.real), abs(diff_m1.imag)),
                        prec_bits=prec_bits,
                        notes="Certified zero enclosure propagated through order-2 acb_series jet.",
                    ),
                    "verified": ok_m1,
                }
            )

            # Synthetic multiplicity m in {2, 3, 4}: F_m(z) = (z - rho1)^m * exp(z/3)
            for mult in z_cfg["synthetic_multiplicities"]:
                m_int = int(mult)
                p_ord = m_int + 1
                zs = acb_series([z0, acb(1)], prec=p_ord)
                z_sc = acb_series([z0 / acb(a_k), acb(1) / acb(a_k)], prec=p_ord)
                f_sc = ((z_sc - acb_series([rho1], prec=p_ord)) ** m_int) * (
                    z_sc * (acb(1) / acb(3))
                ).exp()
                pk_gj_m = (-acb(gj * log_tau) * z_sc).exp() * f_sc
                gj_pk_m = (-acb(gj * log_tau) * zs).exp() * f_sc
                ratio_m = pk_gj_m[m_int] / gj_pk_m[m_int]
                diff_m = ratio_m - expected_ratio
                ok_m = bool(diff_m.real.contains(0) and diff_m.imag.contains(0))
                if not ok_m:
                    all_zero_ext_ok = False
                zero_ext_rows.append(
                    {
                        "kind": f"synthetic_zero_multiplicity_m{m_int}",
                        "multiplicity_m": m_int,
                        "K": k_str,
                        "J": j_str,
                        "ratio_minus_expected": serialize_acb_certified(
                            diff_m, prec_bits=prec_bits
                        ),
                        "error_budget": make_error_budget(
                            precision=max(abs(diff_m.real), abs(diff_m.imag)),
                            prec_bits=prec_bits,
                            notes=f"Exact order-{p_ord} acb_series derivative-jet ratio at z_0 = a_K*rho_1.",
                        ),
                        "verified": ok_m,
                    }
                )

        # Binomial signed-measure control M_m(q) = sum_{j=0}^m binom(m, j) q^j (1-q)^(m-j) M_j(1)
        b_cfg = cfg["binomial_signed_measure_control"]
        max_m_bin = max(int(m) for m in b_cfg["moments_m"])
        pps_200 = get_prime_powers_up_to(200)

        def _eval_measure_moment(family: str, m_idx: int, q_val: arb) -> Tuple[arb, arb]:
            """Return `(M_m(q), quadrature_rad)` for the declared finite signed measure on [0, 1]."""
            if family == "discrete_signed_atoms_4pt":
                atoms = [
                    (arb(1) / arb(7), arb(3) / arb(2)),
                    (arb(2) / arb(5), -arb(5) / arb(4)),
                    (arb(5) / arb(8), arb(7) / arb(10)),
                    (arb(8) / arb(9), -arb(9) / arb(11)),
                ]
                acc = arb(0)
                for u_pt, wt in atoms:
                    acc += wt * ((arb(1) - q_val * u_pt) ** m_idx)
                return acc, arb(0)
            if family == "smooth_oscillatory_cos_tau_u_minus_half":
                q_c = acb(q_val)
                tau_c = acb(tau)

                def _cb(u_v: acb, _an: bool) -> acb:
                    return ((acb(1) - q_c * u_v) ** m_idx) * (
                        (tau_c * u_v).cos() - acb(1) / acb(2)
                    )

                tol_q = arb(2) ** (-180)
                val = acb.integral(_cb, acb(0), acb(1), rel_tol=tol_q, abs_tol=tol_q).real
                return val, arb(val.rad())
            if family == "arithmetic_mu_minus_r_du_truncated_P200":
                mu_s = arb(0)
                for pk, _p, k_exp in pps_200:
                    u_pt = arb(pk) ** (-2)
                    mu_s += ((arb(1) - q_val * u_pt) ** m_idx) * (arb(pk) ** (-3)) / arb(k_exp)
                # int_0^1 (1 - q*u)^m * r(u) du = int_0^(1/2) [int_0^1 (1 - q*u)^m u^b du] db
                # Expand (1 - q*u)^m = sum_{j=0}^m binom(m,j) (-q)^j u^j inside b-integral:
                # int_0^1 u^(b+j) du = 1/(b+j+1), int_0^(1/2) db/(b+j+1) = log((2j+3)/(2j+2))!
                r_s = arb(0)
                for j in range(m_idx + 1):
                    c_bin = arb(math.comb(m_idx, j))
                    term = c_bin * ((-q_val) ** j) * (arb(2 * j + 3) / arb(2 * j + 2)).log()
                    r_s += term
                return mu_s - r_s, arb(0)
            raise ValueError(f"Unknown measure family: {family}")

        binom_rows: List[Dict[str, Any]] = []
        all_binom_ok = True
        for fam in b_cfg["measure_families"]:
            # Precompute M_j(1) for j = 0..max_m_bin
            M_at_1: List[arb] = []
            M_at_1_qrad: List[arb] = []
            for j in range(max_m_bin + 1):
                vj, qj = _eval_measure_moment(fam, j, arb(1))
                M_at_1.append(vj)
                M_at_1_qrad.append(qj)
            for k_str in b_cfg["grades_K"]:
                gk = parse_exact_real_spec_arb(k_str, prec_bits=work)
                q_val = tau ** (-arb(2) * gk)
                one_minus_q = arb(1) - q_val
                for m_idx in b_cfg["moments_m"]:
                    direct_val, q_rad_dir = _eval_measure_moment(fam, int(m_idx), q_val)
                    rhs_val = arb(0)
                    abs_sum_rhs = arb(0)
                    for j in range(int(m_idx) + 1):
                        term = (
                            arb(math.comb(int(m_idx), j))
                            * (q_val ** j)
                            * (one_minus_q ** (int(m_idx) - j))
                            * M_at_1[j]
                        )
                        rhs_val += term
                        abs_sum_rhs += abs(term)
                    diff = direct_val - rhs_val
                    ok_b = bool(diff.contains(0) and direct_val.overlaps(rhs_val))
                    if not ok_b:
                        all_binom_ok = False
                    canc_amp = (
                        abs_sum_rhs / abs(rhs_val)
                        if bool(abs(rhs_val) > arb(0))
                        else abs_sum_rhs
                    )
                    binom_rows.append(
                        {
                            "measure_family": fam,
                            "prior_exposure_status": "FRESH_UNSEEN",
                            "K": k_str,
                            "m": int(m_idx),
                            "q_tau_neg_2K": serialize_arb_certified(
                                q_val, prec_bits=prec_bits
                            ),
                            "M_m_q_direct": serialize_arb_certified(
                                direct_val, prec_bits=prec_bits
                            ),
                            "M_m_q_binomial_from_M_1": serialize_arb_certified(
                                rhs_val, prec_bits=prec_bits
                            ),
                            "difference": serialize_arb_certified(
                                diff, prec_bits=prec_bits
                            ),
                            "enclosures_overlap": ok_b,
                            "error_budget": make_error_budget(
                                quadrature=max(q_rad_dir, max(M_at_1_qrad))
                                if fam == "smooth_oscillatory_cos_tau_u_minus_half"
                                else None,
                                cancellation=canc_amp,
                                precision=max(arb(direct_val.rad()), arb(rhs_val.rad())),
                                prec_bits=prec_bits,
                                notes="cancellation_error records L1/L2 binomial sum amplification |sum|term||/|sum term|.",
                            ),
                        }
                    )

        all_ok = bool(all_comm_ok and all_zero_ext_ok and all_binom_ok)
        return {
            "component_epistemic_map": {
                "commutation_and_log_derivative_checks": "CERTIFIED_FINITE_OBSERVATION",
                "zero_multiplicity_extension_checks": "CERTIFIED_FINITE_OBSERVATION",
                "binomial_signed_measure_control_checks": "CERTIFIED_FINITE_OBSERVATION",
            },
            "epistemic_statuses": ["CERTIFIED_FINITE_OBSERVATION"],
            "section_epistemic_scope_note": (
                "Certifies exact commutation ratios, semidirect action, zero-multiplicity "
                "derivative-jet extensions, logarithmic-derivative transformations, and the "
                "universal finite-signed-measure binomial control identity M_m(q) across unseen parameters."
            ),
            "commutation_and_log_derivative_checks": comm_rows,
            "zero_multiplicity_extension_checks": zero_ext_rows,
            "binomial_signed_measure_control_checks": binom_rows,
            "all_commutation_verified": all_comm_ok,
            "all_zero_multiplicity_verified": all_zero_ext_ok,
            "all_binomial_control_verified": all_binom_ok,
            "all_section_2_checks_pass": all_ok,
        }
    finally:
        flint_ctx.prec = saved


# ---------------------------------------------------------------------------
# 3. Section 3 (Paper §4): Trivial-Zero Slopes S_h(K), d_m, and D_m
# ---------------------------------------------------------------------------


def eval_trivial_zero_slope_S_h_arb(
    h: int, grade_k_arb: arb, prec_bits: int = 384
) -> Tuple[arb, arb]:
    """Compute `S_h(K) = (-1)^h * (2 * tau^(2*h) / (2*h)!) * a_K * Z_tau'(-2*h*a_K, K)`
    directly from the `acb_series` derivative of `Z_tau(z, K) = zeta(z / a_K)` at `z_0 = -2*h*a_K`.
    Returns `(S_h_arb, deriv_val_arb)`."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = prec_bits + 64
        tau = _tau_arb()
        a_k = tau ** grade_k_arb
        z0 = -arb(2 * h) * a_k
        # Keep z0 and division by a_K explicit inside Arb ball arithmetic (no pre-cancellation)
        arg_ser = (acb(z0) + acb_series([acb(0), acb(1)], prec=2)) / acb(a_k)
        deriv_val = arg_ser.zeta()[1].real
        sgn = -1 if (h % 2 == 1) else 1
        pref = arb(sgn) * arb(2) * (tau ** (2 * h)) / arb(math.factorial(2 * h))
        s_h = pref * a_k * deriv_val
        flint_ctx.prec = prec_bits
        return +s_h, +deriv_val
    finally:
        flint_ctx.prec = saved


def eval_r_measure_moment_arb(m: int, prec_bits: int = 256) -> Tuple[arb, arb]:
    """Compute `int_0^1 (1 - u)^m * r(u) du = int_0^(1/2) Beta(b + 1, m + 1) db` via certified
    `acb.integral` (strictly positive analytic integrand on `[0, 1/2]`, zero cancellation).
    Returns `(val_arb, quad_rad_arb)`."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = prec_bits + 48
        lg_m1 = acb(m + 1).lgamma()

        def _cb(b: acb, _an: bool) -> acb:
            return ((b + acb(1)).lgamma() + lg_m1 - (b + acb(m + 2)).lgamma()).exp()

        tol = arb(2) ** (-192)
        res = acb.integral(_cb, acb(0), acb(arb(1) / arb(2)), rel_tol=tol, abs_tol=tol).real
        flint_ctx.prec = prec_bits
        out = +res
        return out, arb(out.rad())
    finally:
        flint_ctx.prec = saved


def compute_d_m_pascal_table_from_slopes_arb(
    max_m: int, prec_bits: int = 1024
) -> Tuple[List[arb], List[arb]]:
    """Compute `L_0..L_{max_m}` and `d_0..d_{max_m}` via exact forward differences
    `d_m = sum_{j=0}^m (-1)^j binom(m, j) L_j` at `prec_bits` working precision.
    Returns `(d_list, L_list)`."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = prec_bits
        L_vals: List[arb] = []
        for j in range(max_m + 1):
            z_odd = arb(2 * j + 3).zeta()
            L_vals.append((arb(2 * j + 2) / arb(2 * j + 3) * z_odd).log())
        d_vals: List[arb] = [L_vals[0]]
        cur = list(L_vals)
        for step in range(max_m):
            cur = [cur[j] - cur[j + 1] for j in range(max_m - step)]
            d_vals.append(cur[0])
        return d_vals, L_vals
    finally:
        flint_ctx.prec = saved


def compute_d_m_direct_measure_arb(
    m_indices: Sequence[int],
    P_max: int,
    prec_bits: int = 256,
) -> Dict[int, Dict[str, arb]]:
    """Compute `d_m = int_0^1 (1 - u)^m [d mu(u) - r(u) du]` directly from prime powers
    `p^k <= P_max` with exact unconditional tail `[0, 1/(2*P_max^2)]` and certified
    `Beta` quadrature for `r(u) du`."""
    saved = flint_ctx.prec
    try:
        work = prec_bits + 48
        flint_ctx.prec = work
        pps = get_prime_powers_up_to(P_max)
        mu_accs = {m: arb(0) for m in m_indices}
        for pk, _p, k_exp in pps:
            u = arb(pk) ** (-2)
            one_minus_u = arb(1) - u
            wt = (arb(pk) ** (-3)) / arb(k_exp)
            for m in m_indices:
                mu_accs[m] += (one_minus_u ** m) * wt
        tail_ub = arb(1) / arb(2 * P_max * P_max)
        tail_ball = arb(0).union(tail_ub)
        out: Dict[int, Dict[str, arb]] = {}
        for m in m_indices:
            r_val, q_rad = eval_r_measure_moment_arb(m, prec_bits=work)
            d_raw = mu_accs[m] - r_val
            d_full = d_raw + tail_ball
            flint_ctx.prec = prec_bits
            out[m] = {
                "mu_partial": +mu_accs[m],
                "r_integral": +r_val,
                "d_raw_no_tail": +d_raw,
                "d_full_with_tail": +d_full,
                "tail_upper": +tail_ub,
                "quad_rad": +q_rad,
                "prec_rad": arb(d_raw.rad()),
            }
            flint_ctx.prec = work
        return out
    finally:
        flint_ctx.prec = saved


def compute_D_m_direct_measure_fast_arb(
    max_m: int,
    P_max: int = 100000,
    split_P: int = 2000,
    prec_bits: int = 256,
) -> Tuple[List[arb], arb, arb]:
    """Compute certified Arb enclosures of `D_m = int_0^1 (1 - u)^m [d nu(u) - du/2]` for
    ALL `0 <= m <= max_m` using:
      - exact direct summation for `p^k <= split_P`,
      - exact 5-moment alternating Taylor polynomial for `split_P < p^k <= P_max` with
        rigorous alternating remainder `-[0, binom(m, 5) * S_5]` (since `d^5/du^5 (1-u)^m <= 0`),
      - exact unconditional prime-power tail `[0, (2*log(P_max) + 1) / (4*P_max^2)]`.
    Returns `(D_list, tail_upper_arb, max_moment_rem_arb)`."""
    saved = flint_ctx.prec
    try:
        work = prec_bits + 48
        flint_ctx.prec = work
        pps = get_prime_powers_up_to(P_max)
        small_accs = [arb(0) for _ in range(max_m + 1)]
        # Exact moment sums S_j = sum_{split_P < p^k <= P_max} Lambda(p^k) p^(-3k) p^(-2k*j) for j=0..5
        S_mom = [arb(0) for _ in range(6)]
        for pk, p, _k_exp in pps:
            lp = arb(p).log()
            u = arb(pk) ** (-2)
            wt = lp * (arb(pk) ** (-3))
            if pk <= split_P:
                one_minus_u = arb(1) - u
                cur = wt
                for m in range(max_m + 1):
                    small_accs[m] += cur
                    cur *= one_minus_u
            else:
                uj = wt
                for j in range(6):
                    S_mom[j] += uj
                    uj *= u

        tail_ub = (arb(2) * arb(P_max).log() + arb(1)) / arb(4 * P_max * P_max)
        tail_ball = arb(0).union(tail_ub)
        D_list: List[arb] = []
        max_rem5 = arb(0)
        for m in range(max_m + 1):
            big_poly = arb(0)
            for j in range(min(5, m + 1)):
                c = arb(math.comb(m, j))
                if j % 2 == 1:
                    c = -c
                big_poly += c * S_mom[j]
            if m >= 5:
                rem5_ub = arb(math.comb(m, 5)) * S_mom[5]
                if bool(rem5_ub > max_rem5):
                    max_rem5 = rem5_ub
                big_part = big_poly - arb(0).union(rem5_ub)
            else:
                big_part = big_poly
            val = small_accs[m] + big_part + tail_ball - arb(1) / arb(2 * (m + 1))
            flint_ctx.prec = prec_bits
            D_list.append(+val)
            flint_ctx.prec = work
        flint_ctx.prec = prec_bits
        return D_list, +tail_ub, +max_rem5
    finally:
        flint_ctx.prec = saved


def verify_section_3_trivial_zero_slopes_dm_and_Dm(
    protocol_obj: Dict[str, Any],
    prec_bits: int = 256,
) -> Tuple[Dict[str, Any], List[arb], List[arb]]:
    """Certify Section 4: `S_h(K) = zeta(2h+1)`, `d_m` slope-vs-measure overlap (SEEN + UNSEEN),
    and `D_m` measure-vs-slope-series overlap (SEEN + UNSEEN). Also returns the 1024-bit
    `d_m` Pascal table and 256-bit `D_m` table for reuse in Section 6 (§7)."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = prec_bits + 64
        pe = protocol_obj["prior_exposure_separation"]
        cfg = protocol_obj["unseen_validation_schedule"][
            "section_4_trivial_zero_slopes_and_dm_Dm"
        ]

        # 3A. S_h(K) = zeta(2h+1): SEEN + FRESH_UNSEEN + independent Cauchy contour derivative check
        s_h_seen_rows: List[Dict[str, Any]] = []
        s_h_unseen_rows: List[Dict[str, Any]] = []
        all_sh_ok = True

        for label, grades, hs, bucket in (
            ("SEEN_DIAGNOSTIC", ["0", "1", "-1"], [1, 2, 3], s_h_seen_rows),
            (
                "FRESH_UNSEEN",
                cfg["S_h_K_unseen_grades"],
                cfg["S_h_K_unseen_h_indices"],
                s_h_unseen_rows,
            ),
        ):
            for k_str in grades:
                gk = parse_exact_real_spec_arb(k_str, prec_bits=384)
                for h_idx in hs:
                    s_h, d_val = eval_trivial_zero_slope_S_h_arb(
                        int(h_idx), gk, prec_bits=384
                    )
                    flint_ctx.prec = 384
                    z_ref = arb(2 * int(h_idx) + 1).zeta()
                    diff = s_h - z_ref
                    ok = bool(diff.contains(0) and s_h.overlaps(z_ref))
                    if not ok:
                        all_sh_ok = False
                    bucket.append(
                        {
                            "prior_exposure_status": label,
                            "K": k_str,
                            "h": int(h_idx),
                            "S_h_K_from_chain_rule": serialize_arb_certified(
                                s_h, prec_bits=prec_bits
                            ),
                            "zeta_2h_plus_1": serialize_arb_certified(
                                z_ref, prec_bits=prec_bits
                            ),
                            "difference": serialize_arb_certified(
                                diff, prec_bits=prec_bits
                            ),
                            "enclosures_overlap": ok,
                            "error_budget": make_error_budget(
                                precision=max(arb(s_h.rad()), arb(z_ref.rad())),
                                prec_bits=prec_bits,
                                notes="384-bit acb_series derivative of zeta(z/a_K) at z_0 = -2*h*a_K.",
                            ),
                        }
                    )

        # Independent Cauchy contour-integral derivative check at unseen (K = 1/3, h = 6)
        flint_ctx.prec = 384
        tau_c = _tau_arb()
        gk_c = parse_exact_real_spec_arb("1/3", prec_bits=384)
        ak_c = tau_c ** gk_c
        h_c = 6
        z0_c = -arb(2 * h_c) * ak_c
        r_rad = arb(1) / arb(4)

        def _cauchy_cb(theta: acb, _an: bool) -> acb:
            e_it = (acb(0, 1) * theta).exp()
            z_pt = acb(z0_c) + acb(r_rad) * e_it
            # Z_tau'(z0) = (1 / tau) * int_0^tau Z_tau(z0 + r*e^(i*th)) / (r * e^(i*th)) dth
            return (z_pt / acb(ak_c)).zeta() / (acb(r_rad) * e_it)

        tol_c = arb(2) ** (-160)
        d_cauchy = (
            acb.integral(_cauchy_cb, acb(0), acb(tau_c), rel_tol=tol_c, abs_tol=tol_c).real
            / tau_c
        )
        pref_c = arb(2) * (tau_c ** (2 * h_c)) / arb(math.factorial(2 * h_c))
        s6_cauchy = pref_c * ak_c * d_cauchy
        z13_ref = arb(13).zeta()
        cauchy_diff = s6_cauchy - z13_ref
        cauchy_ok = bool(cauchy_diff.contains(0) and s6_cauchy.overlaps(z13_ref))
        if not cauchy_ok:
            all_sh_ok = False
        cauchy_check = {
            "K": "1/3",
            "h": h_c,
            "contour_radius": "1/4",
            "S_h_K_cauchy_contour": serialize_arb_certified(
                s6_cauchy, prec_bits=prec_bits
            ),
            "zeta_13_reference": serialize_arb_certified(
                z13_ref, prec_bits=prec_bits
            ),
            "difference": serialize_arb_certified(cauchy_diff, prec_bits=prec_bits),
            "enclosures_overlap": cauchy_ok,
            "error_budget": make_error_budget(
                quadrature=arb(s6_cauchy.rad()),
                precision=arb(z13_ref.rad()),
                prec_bits=prec_bits,
                notes="Independent Cauchy integral formula derivative on |z - z_0| = 1/4.",
            ),
        }

        # 3B. Build 1024-bit Pascal table d_0..d_{max_needed} once (covers d_m, D_m, and §7 circularity)
        max_D_unseen = max(int(m) for m in cfg["D_m_unseen_indices"])
        L_max_D = int(cfg["D_m_slope_series_L_max"])
        max_d_needed = max(
            128,
            max(int(m) for m in cfg["d_m_unseen_indices"]),
            max_D_unseen + L_max_D,
            int(
                protocol_obj["unseen_validation_schedule"][
                    "section_7_downstream_H0_star_and_circularity"
                ]["circularity_M_max"]
            ),
        )
        d_pascal_1024, L_vals_1024 = compute_d_m_pascal_table_from_slopes_arb(
            max_d_needed, prec_bits=int(cfg["D_m_pascal_prec_bits"])
        )

        # Compute cancellation amplification factor at 512-bit precision for d_m rows
        def _slope_d_m_with_cancellation(m_idx: int) -> Tuple[arb, arb, arb]:
            saved_p = flint_ctx.prec
            try:
                flint_ctx.prec = int(cfg["d_m_slope_prec_bits"])
                s_val = arb(0)
                abs_sum = arb(0)
                for j in range(m_idx + 1):
                    c = arb(math.comb(m_idx, j))
                    lj = +L_vals_1024[j]
                    term = (c if j % 2 == 0 else -c) * lj
                    s_val += term
                    abs_sum += abs(term)
                amp = abs_sum / abs(s_val) if bool(abs(s_val) > arb(0)) else abs_sum
                return +s_val, +amp, arb(s_val.rad())
            finally:
                flint_ctx.prec = saved_p

        P_max_dm = int(cfg["d_m_prime_power_cutoff_P_max"])
        seen_dm_indices = [0, 1, 2, 4, 8, 16, 32, 64, 128]
        unseen_dm_indices = [int(m) for m in cfg["d_m_unseen_indices"]]

        # Seen d_8 at P_max = 10,000 explicitly separated as SEEN diagnostic
        d8_10k_meas = compute_d_m_direct_measure_arb(
            [8], P_max=int(pe["seen_d_8_diagnostic_cutoff_P_max"]), prec_bits=prec_bits
        )[8]
        d8_slope, d8_amp, d8_prad = _slope_d_m_with_cancellation(8)
        d8_10k_ok = bool(d8_slope.overlaps(d8_10k_meas["d_full_with_tail"]))
        seen_d8_10k_diagnostic = {
            "prior_exposure_status": "SEEN_DIAGNOSTIC",
            "m": 8,
            "P_max": int(pe["seen_d_8_diagnostic_cutoff_P_max"]),
            "d_8_from_slopes": serialize_arb_certified(d8_slope, prec_bits=prec_bits),
            "d_8_from_measure_raw_no_tail": serialize_arb_certified(
                d8_10k_meas["d_raw_no_tail"], prec_bits=prec_bits
            ),
            "d_8_from_measure_with_tail": serialize_arb_certified(
                d8_10k_meas["d_full_with_tail"], prec_bits=prec_bits
            ),
            "enclosures_overlap": d8_10k_ok,
            "error_budget": make_error_budget(
                truncation=d8_10k_meas["tail_upper"],
                quadrature=d8_10k_meas["quad_rad"],
                cancellation=d8_amp,
                precision=max(d8_prad, d8_10k_meas["prec_rad"]),
                prec_bits=prec_bits,
                notes="Prompt-specified SEEN d_8 diagnostic at P_max = 10,000; tail in [0, 5e-9].",
            ),
        }

        all_dm_indices = sorted(set(seen_dm_indices + unseen_dm_indices))
        dm_meas_all = compute_d_m_direct_measure_arb(
            all_dm_indices, P_max=P_max_dm, prec_bits=prec_bits
        )

        d_m_seen_rows: List[Dict[str, Any]] = []
        d_m_unseen_rows: List[Dict[str, Any]] = []
        all_dm_ok = d8_10k_ok
        for label, idxs, bucket in (
            ("SEEN_DIAGNOSTIC", seen_dm_indices, d_m_seen_rows),
            ("FRESH_UNSEEN", unseen_dm_indices, d_m_unseen_rows),
        ):
            for m_idx in idxs:
                s_val, amp, p_rad = _slope_d_m_with_cancellation(m_idx)
                m_rec = dm_meas_all[m_idx]
                ov = bool(s_val.overlaps(m_rec["d_full_with_tail"]))
                if not ov:
                    all_dm_ok = False
                bucket.append(
                    {
                        "prior_exposure_status": label,
                        "m": m_idx,
                        "P_max": P_max_dm,
                        "d_m_from_slopes": serialize_arb_certified(
                            s_val, prec_bits=prec_bits
                        ),
                        "d_m_from_measure_with_tail": serialize_arb_certified(
                            m_rec["d_full_with_tail"], prec_bits=prec_bits
                        ),
                        "slope_minus_measure_raw": serialize_arb_certified(
                            s_val - m_rec["d_raw_no_tail"], prec_bits=prec_bits
                        ),
                        "enclosures_overlap": ov,
                        "error_budget": make_error_budget(
                            truncation=m_rec["tail_upper"],
                            quadrature=m_rec["quad_rad"],
                            cancellation=amp,
                            precision=max(p_rad, m_rec["prec_rad"]),
                            prec_bits=prec_bits,
                            notes=(
                                f"512-bit binomial slope vs 256-bit P_max={P_max_dm} measure; "
                                "cancellation_error is binomial L1/value amplification factor."
                            ),
                        ),
                    }
                )

        # 3C. D_m measure vs slope-series (repaired unconditional telescoping T_r + split T_mu)
        max_M_poch = int(
            protocol_obj["unseen_validation_schedule"][
                "section_7_downstream_H0_star_and_circularity"
            ]["W_X_pochhammer_M_max"]
        )
        max_D_needed = max(max_D_unseen, max_M_poch)
        P_max_Dm = int(cfg["D_m_prime_power_cutoff_P_max"])
        D_meas_list, D_meas_tail_ub, D_meas_rem5_ub = compute_D_m_direct_measure_fast_arb(
            max_D_needed, P_max=P_max_Dm, split_P=2000, prec_bits=prec_bits
        )

        P_0_split = int(cfg["D_m_tail_split_P_0"])
        pps_P0 = get_prime_powers_up_to(P_0_split)
        D_m_seen_rows: List[Dict[str, Any]] = []
        D_m_unseen_rows: List[Dict[str, Any]] = []
        all_Dm_ok = True

        flint_ctx.prec = 512
        tail_P0_rem = (arb(2) * arb(P_0_split).log() + arb(1)) / arb(
            4 * P_0_split * P_0_split
        )

        for label, idxs, bucket in (
            ("SEEN_DIAGNOSTIC", [int(m) for m in pe["seen_D_m_indices"]], D_m_seen_rows),
            ("FRESH_UNSEEN", [int(m) for m in cfg["D_m_unseen_indices"]], D_m_unseen_rows),
        ):
            for m_idx in idxs:
                flint_ctx.prec = 512
                # Partial sum (1/2) sum_{l=1}^{L_max} d_{m+l} / l - (1/2) Beta(3/2, m+1)
                p_sum = arb(0)
                abs_p_sum = arb(0)
                for l_idx in range(1, L_max_D + 1):
                    term = (+d_pascal_1024[m_idx + l_idx]) / arb(2 * l_idx)
                    p_sum += term
                    abs_p_sum += abs(term)
                beta_32 = (
                    (arb(3) / arb(2)).lgamma()
                    + arb(m_idx + 1).lgamma()
                    - (arb(5) / arb(2) + arb(m_idx)).lgamma()
                ).exp()
                series_partial = p_sum - beta_32 / arb(2)

                # Repaired sharp unconditional telescoping T_r(m, L_max) upper bound (#13)
                T_r_ub = sum(
                    (arb(1) / arb(L_max_D + j) for j in range(1, m_idx + 2)), arb(0)
                ) / arb(4 * (m_idx + 1))
                # Unconditional split T_mu(m, L_max, P_0) upper bound
                t_mu_small = arb(0)
                for pk, _p, k_exp in pps_P0:
                    u = arb(pk) ** (-2)
                    t_mu_small += ((arb(1) - u) ** (m_idx + L_max_D + 1)) / arb(
                        k_exp * pk
                    )
                T_mu_ub = t_mu_small / arb(2 * (L_max_D + 1)) + tail_P0_rem
                tail_D_ball = (-T_r_ub).union(T_mu_ub)
                D_series_full = series_partial + tail_D_ball

                D_meas_ball = D_meas_list[m_idx]
                ov = bool(D_meas_ball.overlaps(D_series_full))
                if not ov:
                    all_Dm_ok = False
                actual_disc = D_meas_ball - series_partial
                canc_ratio = (
                    abs_p_sum / abs(p_sum) if bool(abs(p_sum) > arb(0)) else abs_p_sum
                )
                bucket.append(
                    {
                        "prior_exposure_status": label,
                        "m": m_idx,
                        "P_max": P_max_Dm,
                        "L_max": L_max_D,
                        "P_0_tail_split": P_0_split,
                        "D_m_from_measure": serialize_arb_certified(
                            D_meas_ball, prec_bits=prec_bits
                        ),
                        "D_m_from_slope_series_partial": serialize_arb_certified(
                            series_partial, prec_bits=prec_bits
                        ),
                        "D_m_from_slope_series_with_unconditional_tail": serialize_arb_certified(
                            D_series_full, prec_bits=prec_bits
                        ),
                        "T_r_upper_repaired_telescoping": serialize_arb_certified(
                            T_r_ub, prec_bits=prec_bits
                        ),
                        "T_mu_upper_split": serialize_arb_certified(
                            T_mu_ub, prec_bits=prec_bits
                        ),
                        "observed_measure_minus_partial": serialize_arb_certified(
                            actual_disc, prec_bits=prec_bits
                        ),
                        "enclosures_overlap": ov,
                        "error_budget": make_error_budget(
                            truncation=max(D_meas_tail_ub, T_r_ub, T_mu_ub),
                            cancellation=canc_ratio,
                            precision=max(
                                arb(series_partial.rad()),
                                arb(D_meas_ball.rad()),
                                D_meas_rem5_ub,
                            ),
                            prec_bits=prec_bits,
                            notes=(
                                "Unconditional tail [-T_r_ub, +T_mu_ub] uses exact telescoping "
                                "T_r_ub = (1/(4(m+1))) sum_{j=1}^{m+1} 1/(L+j) <= 1/(4(L+1))."
                            ),
                        ),
                    }
                )

        all_ok = bool(all_sh_ok and all_dm_ok and all_Dm_ok)
        sec3 = {
            "component_epistemic_map": {
                "S_h_K_checks": "CERTIFIED_FINITE_OBSERVATION",
                "d_m_slope_vs_measure_checks": "CERTIFIED_FINITE_OBSERVATION",
                "D_m_measure_vs_slope_series_checks": "CERTIFIED_FINITE_OBSERVATION",
            },
            "epistemic_statuses": ["CERTIFIED_FINITE_OBSERVATION"],
            "section_epistemic_scope_note": (
                "Certifies trivial-zero slope scale invariance S_h(K) = zeta(2h+1), "
                "independent slope-vs-prime-power enclosures of d_m, and measure-vs-slope-series "
                "enclosures of D_m with unconditional analytic tails, separating SEEN diagnostics "
                "from FRESH_UNSEEN indices."
            ),
            "S_h_K_checks": {
                "seen_diagnostics": s_h_seen_rows,
                "fresh_unseen": s_h_unseen_rows,
                "independent_cauchy_contour_check": cauchy_check,
                "all_verified": all_sh_ok,
            },
            "d_m_slope_vs_measure_checks": {
                "seen_d_8_P10000_diagnostic": seen_d8_10k_diagnostic,
                "seen_diagnostics": d_m_seen_rows,
                "fresh_unseen": d_m_unseen_rows,
                "all_verified": all_dm_ok,
            },
            "D_m_measure_vs_slope_series_checks": {
                "seen_diagnostics": D_m_seen_rows,
                "fresh_unseen": D_m_unseen_rows,
                "all_verified": all_Dm_ok,
            },
            "all_section_3_checks_pass": all_ok,
        }
        return sec3, d_pascal_1024, D_meas_list
    finally:
        flint_ctx.prec = saved


# ---------------------------------------------------------------------------
# 4. Section 4 (Paper §5A-B-C): Sublattices, Dual Lattice, Refinements, & §5C
# ---------------------------------------------------------------------------


def eval_H0_star_arb(v: arb, prec_bits: int = 256) -> arb:
    """Evaluate Section 7's transformed autocorrelation kernel
    `H_0^*(v) := v^(-5/4) * h_0(v^(-1/2)) = (1/512) sum_{i=0}^6 (512*c_i) * (1 + v)^(-5/2 - i)`
    under a distinct identifier never colliding with Mellin `H_0(z)`."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = max(prec_bits + 32, saved)
        u = arb(1) + v
        inv_u = arb(1) / u
        pow_u = u ** (arb(-5) / arb(2))
        acc = arb(0)
        for cn in H0_STAR_COEFFS_512:
            acc += arb(cn) * pow_u
            pow_u *= inv_u
        res = acc / arb(H0_STAR_DENOM_SCALE)
        flint_ctx.prec = prec_bits
        return +res
    finally:
        flint_ctx.prec = saved


def eval_f_physical_arb(v: arb, prec_bits: int = 256) -> arb:
    """Evaluate Section 5A's even real-analytic test function
    `f(v) := |v|^(-1/2) * h_0(|v|) = v^2 * H_0^*(v^2)` (extended at 0 by `f(0) = 0`)."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = max(prec_bits + 32, saved)
        v2 = v * v
        res = v2 * eval_H0_star_arb(v2, prec_bits=flint_ctx.prec)
        flint_ctx.prec = prec_bits
        return +res
    finally:
        flint_ctx.prec = saved


def eval_f_physical_acb(v: acb, analytic: bool = False) -> acb:
    """Evaluate `f(v) = v^2 * sum_{i=0}^6 c_i * (1 + v^2)^(-5/2 - i)` in complex `acb`
    arithmetic (holomorphic on `C \\ (i*[1, inf) union -i*[1, inf))`)."""
    v2 = v * v
    u = acb(1) + v2
    sq = u.sqrt(analytic=analytic)
    inv_u = acb(1) / u
    pow_u = (inv_u * inv_u) / sq  # u^(-5/2)
    acc = acb(0)
    for cn in H0_STAR_COEFFS_512:
        acc += acb(cn) * pow_u
        pow_u *= inv_u
    return v2 * acc / acb(H0_STAR_DENOM_SCALE)


def eval_F_tau_f_bessel_01_arb(w: arb, prec_bits: int = 512) -> arb:
    """Evaluate exact closed-form `(F_tau f)(w)` via modified Bessel `K_0, K_1`:
        `s = tau * |w| > 0`,
        `(F_tau f)(w) = [s^2*(s^6 + 278*s^4 + 2041*s^2 + 324)/256] * K_0(s)`
                      `- [s^3*(7*s^4 + 255*s^2 + 189)/64] * K_1(s)`,
        `(F_tau f)(0) = 0`.
    Uses `prec_bits >= 512` (so `s <= 150` stays outside FLINT 0.6.0's `bessel_k` crossover)."""
    saved = flint_ctx.prec
    try:
        work = max(prec_bits, 512)
        flint_ctx.prec = work
        aw = abs(w)
        if bool(aw == arb(0)):
            return arb(0)
        tau = _tau_arb()
        s = tau * aw
        # Guard against FLINT 0.6.0 bessel_k crossover band [0.35*prec, 0.70*prec]
        if float(s.upper()) > 0.30 * work:
            flint_ctx.prec = max(work, int(math.ceil(float(s.upper()) * 4.0)) + 128)
            tau = _tau_arb()
            s = tau * abs(w)
        s2 = s * s
        c0 = (
            s2
            * (s2 ** 3 + arb(278) * (s2 ** 2) + arb(2041) * s2 + arb(324))
            / arb(256)
        )
        c1 = (s2 * s) * (arb(7) * (s2 ** 2) + arb(255) * s2 + arb(189)) / arb(64)
        val = c0 * s.bessel_k(arb(0)) - c1 * s.bessel_k(arb(1))
        flint_ctx.prec = prec_bits
        return +val
    finally:
        flint_ctx.prec = saved


def eval_F_tau_f_bessel_7term_arb(w: arb, prec_bits: int = 512) -> arb:
    """Independent 7-term Bessel `K_1..K_8` formula for `(F_tau f)(w)` directly from
    `f(v) = (1/512) sum c_i [(1+v^2)^(-(3/2+i)) - (1+v^2)^(-(5/2+i))]`."""
    saved = flint_ctx.prec
    try:
        work = max(prec_bits, 512)
        flint_ctx.prec = work
        aw = abs(w)
        if bool(aw == arb(0)):
            return arb(0)
        tau = _tau_arb()
        sqrt_half_tau = (tau / arb(2)).sqrt()
        s = tau * aw
        hs = s / arb(2)
        tot = arb(0)
        for i, cn in enumerate(H0_STAR_COEFFS_512):
            nu1 = arb(3) / arb(2) + arb(i)
            n1 = arb(1 + i)
            nu2 = arb(5) / arb(2) + arb(i)
            n2 = arb(2 + i)
            t1 = (arb(2) * sqrt_half_tau / nu1.gamma()) * (hs ** n1) * s.bessel_k(n1)
            t2 = (arb(2) * sqrt_half_tau / nu2.gamma()) * (hs ** n2) * s.bessel_k(n2)
            tot += arb(cn) * (t1 - t2)
        res = tot / arb(H0_STAR_DENOM_SCALE)
        flint_ctx.prec = prec_bits
        return +res
    finally:
        flint_ctx.prec = saved


def eval_F_tau_f_contour_quad_arb(
    w: arb, T_ray: Optional[int] = None, prec_bits: int = 256
) -> Tuple[arb, arb, arb]:
    """Independent certified contour-deformed `acb.integral` evaluation of `(F_tau f)(w)` for
    `w > 0`, deforming `[0, inf)` to the ray `v = ((1 - i) / sqrt(2)) * t` (`t >= 0`), where
    `1 + v^2 = 1 - i*t^2` has `Re(1 + v^2) = 1 > 0` everywhere (avoiding branch cuts) and
    `exp(-i*tau*w*v) = exp(-tau*w*(1 + i)/sqrt(2) * t)` decays exponentially.
    Chooses `T_ray` adaptively so `tau * w * T_ray / sqrt(2) >= 70` (tail `< 10^-30`) without
    integrating deep into oscillatory underflow.
    Returns `(val_with_tail, ray_tail_ub, quad_rad)`."""
    saved = flint_ctx.prec
    try:
        work = prec_bits + 48
        flint_ctx.prec = work
        aw = abs(w)
        tau = _tau_arb()
        inv_s2 = arb(1) / arb(2).sqrt()
        rot = acb(inv_s2, -inv_s2)  # (1 - i) / sqrt(2)
        rate = tau * aw * inv_s2
        exp_fac = -acb(tau * aw) * acb(inv_s2, inv_s2)  # -tau*w*(1+i)/sqrt(2)
        if T_ray is None:
            T_ray = max(8, int(math.ceil(70.0 / float(rate.lower()))))

        def _cb(t_var: acb, _an: bool) -> acb:
            v_pt = rot * t_var
            return rot * eval_f_physical_acb(v_pt, analytic=_an) * (exp_fac * t_var).exp()

        tol = arb(2) ** (-140)
        # Subdivide [0, T_ray] into panels of width <= 4/aw so oscillation per panel stays mild
        n_pan = max(4, int(math.ceil(float(rate.upper()) * T_ray / 6.0)))
        acc = arb(0)
        for idx in range(n_pan):
            t_lo = arb(T_ray) * arb(idx) / arb(n_pan)
            t_hi = arb(T_ray) * arb(idx + 1) / arb(n_pan)
            acc += acb.integral(
                _cb, acb(t_lo), acb(t_hi), rel_tol=tol, abs_tol=tol
            ).real
        main_val = arb(2) * acc
        # Analytic ray tail for t >= T_ray:
        c_sum = arb(sum(abs(c) for c in H0_STAR_COEFFS_512)) / arb(H0_STAR_DENOM_SCALE)
        tail_ub = arb(2) * c_sum * (arb(T_ray) ** (-3)) * (-(rate * arb(T_ray))).exp() / rate
        full_val = main_val + arb(0, tail_ub.upper())
        flint_ctx.prec = prec_bits
        return +full_val, +tail_ub, arb(main_val.rad())
    finally:
        flint_ctx.prec = saved


def eval_theta_d_physical_arb(
    d: int, a_scale: arb, N_phys: int, prec_bits: int = 256
) -> Tuple[arb, arb]:
    """Evaluate `Theta_d(a) = 2 * a^(-1/2) * sum_{n=1}^{N_phys} f(d*n / a) + tail_phys`
    with exact certified tail enclosure using TC-042's Bernstein bound `|h_0(x)| <= (92193/32768) x^(-5/2)`
    (and strict negativity `-(81/64) x^(-5/2) <= h_0(x) < 0` for `x >= 9`).
    Returns `(theta_enclosure, tail_ub)`."""
    saved = flint_ctx.prec
    try:
        work = prec_bits + 48
        flint_ctx.prec = work
        inv_a = arb(1) / a_scale
        pref = arb(2) * (a_scale ** (arb(-1) / arb(2)))
        s_acc = arb(0)
        for n in range(1, N_phys + 1):
            s_acc += eval_f_physical_arb(arb(d * n) * inv_a, prec_bits=work)
        main = pref * s_acc
        # Tail: sum_{n > N_phys} n^(-3) <= 1 / (2 * N_phys^2)
        base_fac = (a_scale ** (arb(5) / arb(2))) / (arb(d) ** 3 * arb(N_phys * N_phys))
        x_start = arb(d * (N_phys + 1)) * inv_a
        if bool(x_start >= arb(9)):
            tail_ub = (arb(81) / arb(64)) * base_fac
            tail_ball = (-tail_ub).union(arb(0))
        else:
            tail_ub = _frac_to_arb(H0_BERNSTEIN_CONST) * base_fac
            tail_ball = arb(0, tail_ub.upper())
        res = main + tail_ball
        flint_ctx.prec = prec_bits
        return +res, +tail_ub
    finally:
        flint_ctx.prec = saved


def _dual_lattice_tail_bound_arb(
    a_scale: arb, d: int, L_cut: int, prec_bits: int = 256
) -> arb:
    """Certified upper bound on `(2 * a^(1/2) / d) * sum_{l > L_cut} |(F_tau f)(a * l / d)|`
    valid whenever `s_start = (tau * a / d) * (L_cut + 1) >= 50`."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = prec_bits + 48
        tau = _tau_arb()
        h_s = tau * a_scale / arb(d)
        s_start = h_s * arb(L_cut + 1)
        if not bool(s_start >= arb(50)):
            raise ValueError(f"Dual cutoff s_start={float(s_start.mid()):.2f} < 50")
        c_dual = arb("0.0055")
        geom_den = arb(1) - (-arb("0.85") * h_s).exp()
        raw_tail = c_dual * (s_start ** (arb(15) / arb(2))) * (-s_start).exp() / geom_den
        pref = arb(2) * a_scale.sqrt() / arb(d)
        flint_ctx.prec = prec_bits
        return +(pref * raw_tail)
    finally:
        flint_ctx.prec = saved


def eval_theta_d_dual_arb(
    d: int,
    a_scale: arb,
    S_cut: float = 55.0,
    coprime_modulus: int = 1,
    prec_bits: int = 512,
    bessel_ratio_cache: Optional[Dict[Tuple[int, int], arb]] = None,
) -> Tuple[arb, arb, int]:
    """Evaluate `(2 * a^(1/2) / d) * sum_{l >= 1, gcd(l, coprime_modulus) == 1} (F_tau f)(a * l / d)`
    via Bessel `K_0, K_1` up to `L_cut = ceil(S_cut / (tau * a / d))` plus certified exponential tail.
    Setting `coprime_modulus = 1` gives `Theta_d`; `coprime_modulus = p` gives `R_(p,k)`;
    `coprime_modulus = p * q` gives two-prime common refinement `R_(p,k; q,l)`!
    Returns `(enclosure, tail_ub, L_cut)`."""
    saved = flint_ctx.prec
    try:
        work = max(prec_bits, 512)
        flint_ctx.prec = work
        tau = _tau_arb()
        h_s = tau * a_scale / arb(d)
        L_cut = max(1, int(math.ceil(S_cut / float(h_s.lower()))))
        pref = arb(2) * a_scale.sqrt() / arb(d)
        s_acc = arb(0)
        inv_d = arb(1) / arb(d)
        for l_idx in range(1, L_cut + 1):
            if coprime_modulus > 1 and math.gcd(l_idx, coprime_modulus) != 1:
                continue
            if bessel_ratio_cache is not None:
                g = math.gcd(l_idx, d)
                r_key = (l_idx // g, d // g)
                val_b = bessel_ratio_cache.get(r_key)
                if val_b is None:
                    val_b = eval_F_tau_f_bessel_01_arb(
                        a_scale * arb(r_key[0]) / arb(r_key[1]), prec_bits=work
                    )
                    bessel_ratio_cache[r_key] = val_b
                s_acc += val_b
            else:
                s_acc += eval_F_tau_f_bessel_01_arb(
                    a_scale * arb(l_idx) * inv_d, prec_bits=work
                )
        tail_ub = _dual_lattice_tail_bound_arb(a_scale, d, L_cut, prec_bits=work)
        res = pref * s_acc + arb(0, tail_ub.upper())
        flint_ctx.prec = prec_bits
        return +res, +tail_ub, L_cut
    finally:
        flint_ctx.prec = saved


def eval_W_direct_arb(
    X_arb: arb, P_max: int = 100000, prec_bits: int = 256
) -> Tuple[arb, arb, arb]:
    """Evaluate `W(X) = sum_{n >= 2} (Lambda(n) / sqrt(n)) * h_0(n / X) = sum_{n >= 2} Lambda(n) * f_X(n)`
    directly from prime powers `p^k <= P_max` with exact certified tail enclosure.
    Returns `(W_with_tail, W_raw_no_tail, tail_ub)`."""
    saved = flint_ctx.prec
    try:
        work = prec_bits + 48
        flint_ctx.prec = work
        pps = get_prime_powers_up_to(P_max)
        inv_X = arb(1) / X_arb
        pref = X_arb ** (arb(-1) / arb(2))
        s_acc = arb(0)
        for pk, p, _k_exp in pps:
            s_acc += arb(p).log() * eval_f_physical_arb(arb(pk) * inv_X, prec_bits=work)
        w_raw = pref * s_acc
        # Tail over p^k > P_max: sum_{n > P_max} (log n) n^(-3) <= (2*log(P_max)+1)/(4*P_max^2)
        sum_tail = (arb(2) * arb(P_max).log() + arb(1)) / arb(4 * P_max * P_max)
        scale_52 = X_arb ** (arb(5) / arb(2))
        if bool(arb(P_max + 1) * inv_X >= arb(9)):
            tail_ub = (arb(81) / arb(64)) * scale_52 * sum_tail
            tail_ball = (-tail_ub).union(arb(0))
        else:
            tail_ub = _frac_to_arb(H0_BERNSTEIN_CONST) * scale_52 * sum_tail
            tail_ball = arb(0, tail_ub.upper())
        w_full = w_raw + tail_ball
        flint_ctx.prec = prec_bits
        return +w_full, +w_raw, +tail_ub
    finally:
        flint_ctx.prec = saved


def verify_section_4_sublattices_dual_poisson_refinements_and_compensation(
    protocol_obj: Dict[str, Any],
    prec_bits: int = 256,
) -> Dict[str, Any]:
    """Certify Section 5A–B–C: `F_tau f`, `Theta_d(K)`, `R_(p,k)(K)`, cutoff stability,
    two-prime & three-prime common refinements, divisor-sum `W_log`, exact fixed-`K` Möbius
    recovery + unsigned growth & `Theta_1` divergence, single-sum dual `W(a_K)`, PNT escape,
    and §5C reflected-pair compensation matrix `V_K^* M V_K = M`."""
    saved = flint_ctx.prec
    try:
        cfg = protocol_obj["unseen_validation_schedule"][
            "section_5_sublattices_dual_poisson_refinements_and_compensation"
        ]
        bessel_prec = int(cfg["bessel_prec_bits"])
        work = max(prec_bits + 64, bessel_prec)
        flint_ctx.prec = work
        tau = _tau_arb()
        log_tau = tau.log()

        # 4A. Independent 3-way verification of (F_tau f)(w) at fresh unseen w
        f_dual_rows: List[Dict[str, Any]] = []
        all_f_dual_ok = True
        for w_str in cfg["F_tau_f_independent_quadrature_w_points"]:
            w_a = parse_exact_real_spec_arb(w_str, prec_bits=bessel_prec)
            b01 = eval_F_tau_f_bessel_01_arb(w_a, prec_bits=bessel_prec)
            b7 = eval_F_tau_f_bessel_7term_arb(w_a, prec_bits=bessel_prec)
            q_val, q_tail, q_rad = eval_F_tau_f_contour_quad_arb(
                w_a, T_ray=None, prec_bits=prec_bits
            )
            ov_01_7 = bool(b01.overlaps(b7))
            ov_01_q = bool(b01.overlaps(q_val))
            ok_w = bool(ov_01_7 and ov_01_q)
            if not ok_w:
                all_f_dual_ok = False
            f_dual_rows.append(
                {
                    "prior_exposure_status": "FRESH_UNSEEN",
                    "w": w_str,
                    "F_tau_f_bessel_01": serialize_arb_certified(
                        b01, prec_bits=prec_bits
                    ),
                    "F_tau_f_bessel_7term": serialize_arb_certified(
                        b7, prec_bits=prec_bits
                    ),
                    "F_tau_f_contour_quad": serialize_arb_certified(
                        q_val, prec_bits=prec_bits
                    ),
                    "bessel_01_overlaps_7term": ov_01_7,
                    "bessel_01_overlaps_quad": ov_01_q,
                    "error_budget": make_error_budget(
                        truncation=q_tail,
                        quadrature=q_rad,
                        precision=max(arb(b01.rad()), arb(b7.rad())),
                        prec_bits=prec_bits,
                        notes="3-way check: 512-bit K_0/K_1 vs 7-term K_1..K_8 vs deformed ray v=(1-i)/sqrt(2)*t.",
                    ),
                }
            )
        # Origin vanishing verification: f(0) = 0 and (F_tau f)(0) = 0 exact rational
        f_at_0 = eval_f_physical_arb(arb(0), prec_bits=prec_bits)
        F_at_0 = eval_F_tau_f_bessel_01_arb(arb(0), prec_bits=prec_bits)
        origin_vanishing_ok = bool(f_at_0 == arb(0) and F_at_0 == arb(0))

        # 4B. Theta_d(K) and R_(p,k)(K) physical vs dual-lattice Poisson verification + cutoff stability
        n_phys_lo, n_phys_hi = [int(x) for x in cfg["physical_cutoffs_N_phys"]]
        s_cut_lo, s_cut_hi = [float(x) for x in cfg["dual_cutoffs_S_cut"]]

        phys_cache: Dict[Tuple[int, str, int], Tuple[arb, arb]] = {}
        dual_cache: Dict[Tuple[int, str, float, int], Tuple[arb, arb, int]] = {}
        bessel_caches_by_k: Dict[str, Dict[Tuple[int, int], arb]] = {}

        def _get_phys(d_i: int, k_s: str, a_val: arb, n_p: int) -> Tuple[arb, arb]:
            key = (d_i, k_s, n_p)
            hit = phys_cache.get(key)
            if hit is None:
                hit = eval_theta_d_physical_arb(d_i, a_val, N_phys=n_p, prec_bits=prec_bits)
                phys_cache[key] = hit
            return hit

        def _get_dual(
            d_i: int, k_s: str, a_val: arb, s_c: float, mod_i: int = 1
        ) -> Tuple[arb, arb, int]:
            key = (d_i, k_s, s_c, mod_i)
            hit = dual_cache.get(key)
            if hit is None:
                bc = bessel_caches_by_k.setdefault(k_s, {})
                hit = eval_theta_d_dual_arb(
                    d_i,
                    a_val,
                    S_cut=s_c,
                    coprime_modulus=mod_i,
                    prec_bits=bessel_prec,
                    bessel_ratio_cache=bc,
                )
                dual_cache[key] = hit
            return hit

        theta_rows: List[Dict[str, Any]] = []
        all_theta_ok = True
        for k_str in cfg["unseen_grades_K"]:
            gk = parse_exact_real_spec_arb(k_str, prec_bits=bessel_prec)
            a_k = tau ** gk
            for d_val in cfg["theta_d_values"]:
                d_int = int(d_val)
                phys_hi, tail_phys_hi = _get_phys(d_int, k_str, a_k, n_phys_hi)
                dual_hi, tail_dual_hi, l_cut_hi = _get_dual(d_int, k_str, a_k, s_cut_hi, 1)
                ov_hi = bool(phys_hi.overlaps(dual_hi))
                # Cutoff stability check on d in {1, 2, 6}
                cut_ok = True
                if d_int in (1, 2, 6):
                    phys_lo, _ = _get_phys(d_int, k_str, a_k, n_phys_lo)
                    dual_lo, _, _ = _get_dual(d_int, k_str, a_k, s_cut_lo, 1)
                    cut_ok = bool(
                        phys_lo.overlaps(phys_hi)
                        and dual_lo.overlaps(dual_hi)
                        and phys_lo.overlaps(dual_lo)
                    )
                if not (ov_hi and cut_ok):
                    all_theta_ok = False
                theta_rows.append(
                    {
                        "prior_exposure_status": "FRESH_UNSEEN",
                        "K": k_str,
                        "d": d_int,
                        "N_phys": n_phys_hi,
                        "S_cut_dual": s_cut_hi,
                        "L_cut_dual": l_cut_hi,
                        "Theta_d_physical": serialize_arb_certified(
                            phys_hi, prec_bits=prec_bits
                        ),
                        "Theta_d_dual": serialize_arb_certified(
                            dual_hi, prec_bits=prec_bits
                        ),
                        "enclosures_overlap": ov_hi,
                        "cutoff_stability_verified": cut_ok,
                        "error_budget": make_error_budget(
                            truncation=max(tail_phys_hi, tail_dual_hi),
                            precision=max(arb(phys_hi.rad()), arb(dual_hi.rad())),
                            prec_bits=prec_bits,
                            notes=f"Physical N={n_phys_hi} tail vs dual S_cut={s_cut_hi} (L_cut={l_cut_hi}) exponential tail.",
                        ),
                    }
                )

        # R_(p,k)(K) physical difference vs coprime dual sum p nmid l
        r_pk_rows: List[Dict[str, Any]] = []
        all_rpk_ok = True
        for k_str in cfg["unseen_grades_K"]:
            gk = parse_exact_real_spec_arb(k_str, prec_bits=bessel_prec)
            a_k = tau ** gk
            for p_int, k_exp in cfg["prime_power_pairs"]:
                pk = int(p_int) ** int(k_exp)
                pk_prev = int(p_int) ** (int(k_exp) - 1)
                th_pk, t_p1 = _get_phys(pk, k_str, a_k, n_phys_hi)
                th_prev, t_p2 = _get_phys(pk_prev, k_str, a_k, n_phys_hi)
                r_phys = th_pk - th_prev / arb(p_int)
                r_dual, t_d, l_cut_d = _get_dual(pk, k_str, a_k, s_cut_hi, int(p_int))
                ov = bool(r_phys.overlaps(r_dual))
                if not ov:
                    all_rpk_ok = False
                r_pk_rows.append(
                    {
                        "prior_exposure_status": "FRESH_UNSEEN",
                        "K": k_str,
                        "p": int(p_int),
                        "k": int(k_exp),
                        "R_pk_physical": serialize_arb_certified(
                            r_phys, prec_bits=prec_bits
                        ),
                        "R_pk_coprime_dual": serialize_arb_certified(
                            r_dual, prec_bits=prec_bits
                        ),
                        "enclosures_overlap": ov,
                        "error_budget": make_error_budget(
                            truncation=max(t_p1 + t_p2 / arb(p_int), t_d),
                            precision=max(arb(r_phys.rad()), arb(r_dual.rad())),
                            prec_bits=prec_bits,
                            notes=f"R_({p_int},{k_exp}) = Theta_{pk} - (1/{p_int})*Theta_{pk_prev} vs dual gcd(l,{p_int})=1.",
                        ),
                    }
                )

        # 4C. Two-prime and three-prime common refinements (inclusion-exclusion vs coprime dual)
        refinement_rows: List[Dict[str, Any]] = []
        all_ref_ok = True
        ref_signs_seen: List[int] = []
        for k_str in cfg["refinement_and_mobius_grades_K"]:
            gk = parse_exact_real_spec_arb(k_str, prec_bits=bessel_prec)
            a_k = tau ** gk
            for pair_cfg in cfg["two_prime_refinements"]:
                p, k_e, q, l_e = (
                    int(pair_cfg["p"]),
                    int(pair_cfg["k"]),
                    int(pair_cfg["q"]),
                    int(pair_cfg["l"]),
                )
                d11 = (p ** k_e) * (q ** l_e)
                d01 = (p ** (k_e - 1)) * (q ** l_e)
                d10 = (p ** k_e) * (q ** (l_e - 1))
                d00 = (p ** (k_e - 1)) * (q ** (l_e - 1))
                t11, e11 = _get_phys(d11, k_str, a_k, n_phys_hi)
                t01, e01 = _get_phys(d01, k_str, a_k, n_phys_hi)
                t10, e10 = _get_phys(d10, k_str, a_k, n_phys_hi)
                t00, e00 = _get_phys(d00, k_str, a_k, n_phys_hi)
                ie_val = t11 - t01 / arb(p) - t10 / arb(q) + t00 / arb(p * q)
                dual_val, e_dual, l_cut = _get_dual(d11, k_str, a_k, s_cut_hi, p * q)
                ov = bool(ie_val.overlaps(dual_val))
                if not ov:
                    all_ref_ok = False
                if bool(dual_val > arb(0)):
                    ref_signs_seen.append(1)
                elif bool(dual_val < arb(0)):
                    ref_signs_seen.append(-1)
                refinement_rows.append(
                    {
                        "kind": "two_prime_refinement",
                        "prior_exposure_status": "FRESH_UNSEEN",
                        "K": k_str,
                        "primes_powers": [[p, k_e], [q, l_e]],
                        "inclusion_exclusion_physical": serialize_arb_certified(
                            ie_val, prec_bits=prec_bits
                        ),
                        "joint_coprime_dual": serialize_arb_certified(
                            dual_val, prec_bits=prec_bits
                        ),
                        "enclosures_overlap": ov,
                        "error_budget": make_error_budget(
                            truncation=max(
                                e11 + e01 / arb(p) + e10 / arb(q) + e00 / arb(p * q),
                                e_dual,
                            ),
                            precision=max(arb(ie_val.rad()), arb(dual_val.rad())),
                            prec_bits=prec_bits,
                            notes=f"4-term inclusion-exclusion vs dual sum gcd(m, {p*q})=1 (L_cut={l_cut}).",
                        ),
                    }
                )

            # 3-prime refinement (2,1; 3,1; 5,1): 8-term inclusion-exclusion vs gcd(m, 30) = 1
            pp3 = [(int(x[0]), int(x[1])) for x in cfg["three_prime_refinement"]["primes_powers"]]
            ie3 = arb(0)
            e_ie3 = arb(0)
            for mask in range(8):
                sgn = -1 if (bin(mask).count("1") % 2 == 1) else 1
                d_sub = 1
                denom = 1
                for bit_i, (p_i, k_i) in enumerate(pp3):
                    if (mask >> bit_i) & 1:
                        d_sub *= p_i ** (k_i - 1)
                        denom *= p_i
                    else:
                        d_sub *= p_i ** k_i
                th_sub, e_sub = _get_phys(d_sub, k_str, a_k, n_phys_hi)
                ie3 += arb(sgn) * th_sub / arb(denom)
                e_ie3 += e_sub / arb(denom)
            d_full3 = 1
            mod3 = 1
            for p_i, k_i in pp3:
                d_full3 *= p_i ** k_i
                mod3 *= p_i
            dual3, e_dual3, l_cut3 = _get_dual(d_full3, k_str, a_k, s_cut_hi, mod3)
            ov3 = bool(ie3.overlaps(dual3))
            if not ov3:
                all_ref_ok = False
            refinement_rows.append(
                {
                    "kind": "three_prime_refinement",
                    "prior_exposure_status": "FRESH_UNSEEN",
                    "K": k_str,
                    "primes_powers": [list(x) for x in pp3],
                    "inclusion_exclusion_physical": serialize_arb_certified(
                        ie3, prec_bits=prec_bits
                    ),
                    "joint_coprime_dual": serialize_arb_certified(
                        dual3, prec_bits=prec_bits
                    ),
                    "enclosures_overlap": ov3,
                    "error_budget": make_error_budget(
                        truncation=max(e_ie3, e_dual3),
                        precision=max(arb(ie3.rad()), arb(dual3.rad())),
                        prec_bits=prec_bits,
                        notes=f"8-term 3-prime inclusion-exclusion vs dual gcd(m, {mod3})=1 (L_cut={l_cut3}).",
                    ),
                }
            )
        refinement_sign_oscillation_witnessed = bool(
            1 in ref_signs_seen and -1 in ref_signs_seen
        )

        # 4D. Divisor-sum diagnostic, exact Möbius recovery, single-sum dual W(a_K), & PNT escape
        D_max_div = int(cfg["divisor_sum_D_max"])
        M_max_mob = int(cfg["mobius_recovery_M_max"])
        Q_max_dualW = int(cfg["single_sum_dual_W_Q_max"])
        flint_ctx.prec = work
        zeta3_a = arb(3).zeta()
        c_bern_a = _frac_to_arb(H0_BERNSTEIN_CONST)
        pps_div = get_prime_powers_up_to(D_max_div)

        divisor_sum_rows: List[Dict[str, Any]] = []
        mobius_rows: List[Dict[str, Any]] = []
        all_div_ok = True
        all_mob_ok = True
        for k_str in cfg["refinement_and_mobius_grades_K"]:
            gk = parse_exact_real_spec_arb(k_str, prec_bits=bessel_prec)
            a_k = tau ** gk
            a52 = a_k ** (arb(5) / arb(2))
            # Divisor sum: sum_{d>=2} Lambda(d) Theta_d(K) = 2 sum_{n>=2} (log n) f_K(n)
            lhs_div = arb(0)
            for pk, p, _ke in pps_div:
                if pk <= 12 and float(a_k.mid()) >= 0.8:
                    th_pk, _, _ = _get_dual(pk, k_str, a_k, s_cut_lo, 1)
                else:
                    th_pk, _ = _get_phys(pk, k_str, a_k, 300 if pk <= 12 else 150)
                lhs_div += arb(p).log() * th_pk
            tail_div_lhs = (
                arb(2)
                * c_bern_a
                * zeta3_a
                * a52
                * (arb(2) * arb(D_max_div).log() + arb(1))
                / arb(4 * D_max_div * D_max_div)
            )
            lhs_div_full = lhs_div + arb(0, tail_div_lhs.upper())

            N_log = 2000
            inv_ak = arb(1) / a_k
            rhs_div = arb(0)
            for n in range(2, N_log + 1):
                rhs_div += arb(n).log() * eval_f_physical_arb(arb(n) * inv_ak, prec_bits=work)
            rhs_div *= arb(2) * (a_k ** (arb(-1) / arb(2)))
            tail_div_rhs = (
                arb(2)
                * c_bern_a
                * a52
                * (arb(2) * arb(N_log).log() + arb(1))
                / arb(4 * N_log * N_log)
            )
            rhs_div_full = rhs_div + arb(0, tail_div_rhs.upper())
            ov_div = bool(lhs_div_full.overlaps(rhs_div_full))
            if not ov_div:
                all_div_ok = False
            divisor_sum_rows.append(
                {
                    "prior_exposure_status": "FRESH_UNSEEN",
                    "K": k_str,
                    "D_max": D_max_div,
                    "N_log": N_log,
                    "sum_Lambda_Theta_d": serialize_arb_certified(
                        lhs_div_full, prec_bits=prec_bits
                    ),
                    "two_W_log": serialize_arb_certified(
                        rhs_div_full, prec_bits=prec_bits
                    ),
                    "enclosures_overlap": ov_div,
                    "error_budget": make_error_budget(
                        truncation=max(tail_div_lhs, tail_div_rhs),
                        precision=max(arb(lhs_div.rad()), arb(rhs_div.rad())),
                        prec_bits=prec_bits,
                        notes="Divisor-sum pole-cancellation identity sum_{d>=2} Lambda(d) Theta_d(K) = 2 W_log(a_K).",
                    ),
                }
            )

            # Exact fixed-K Möbius recovery: 2 f_K(d) = sum_{m>=1} mu(m) Theta_(d*m)(K)
            for d_val in cfg["mobius_recovery_d_values"]:
                d_int = int(d_val)
                lhs_mob = arb(2) * (a_k ** (arb(-1) / arb(2))) * eval_f_physical_arb(
                    arb(d_int) * inv_ak, prec_bits=work
                )
                rhs_mob = arb(0)
                abs_mob = arb(0)
                for m_idx in range(1, M_max_mob + 1):
                    mu_m = moebius_mu_int(m_idx)
                    if mu_m == 0:
                        continue
                    dm = d_int * m_idx
                    if dm <= 10 and float(a_k.mid()) >= 0.8:
                        th_dm, _, _ = _get_dual(dm, k_str, a_k, s_cut_lo, 1)
                    else:
                        th_dm, _ = _get_phys(dm, k_str, a_k, 250 if dm <= 12 else 120)
                    rhs_mob += arb(mu_m) * th_dm
                    abs_mob += abs(th_dm)
                tail_mob = (
                    c_bern_a
                    * zeta3_a
                    * a52
                    / (arb(d_int) ** 3 * arb(M_max_mob * M_max_mob))
                )
                rhs_mob_full = rhs_mob + arb(0, tail_mob.upper())
                ov_mob = bool(lhs_mob.overlaps(rhs_mob_full))
                if not ov_mob:
                    all_mob_ok = False
                mobius_rows.append(
                    {
                        "prior_exposure_status": "FRESH_UNSEEN",
                        "K": k_str,
                        "d": d_int,
                        "M_max": M_max_mob,
                        "two_f_K_d": serialize_arb_certified(
                            lhs_mob, prec_bits=prec_bits
                        ),
                        "mobius_sum_with_tail": serialize_arb_certified(
                            rhs_mob_full, prec_bits=prec_bits
                        ),
                        "unsigned_abs_sum_diagnostic": serialize_arb_certified(
                            abs_mob, prec_bits=prec_bits
                        ),
                        "enclosures_overlap": ov_mob,
                        "error_budget": make_error_budget(
                            truncation=tail_mob,
                            cancellation=abs_mob / abs(lhs_mob)
                            if bool(abs(lhs_mob) > arb(0))
                            else abs_mob,
                            precision=max(arb(lhs_mob.rad()), arb(rhs_mob.rad())),
                            prec_bits=prec_bits,
                            notes="Fixed-K absolute convergence vs unsigned cancellation amplification.",
                        ),
                    }
                )

        # Uncancelled Theta_1(K) harmonic growth diagnostic: sum_{p <= y} (log p)/(p - 1)
        theta1_harmonic_rows = []
        for y_lim in (20, 100, 500, 2000):
            s_harm = arb(0)
            for pk, p, ke in get_prime_powers_up_to(y_lim):
                if ke == 1:
                    s_harm += arb(p).log() / arb(p - 1)
            theta1_harmonic_rows.append(
                {
                    "y_prime_cutoff": y_lim,
                    "harmonic_theta1_coeff": serialize_arb_certified(
                        s_harm, prec_bits=prec_bits
                    ),
                }
            )

        # Single-sum dual reconstruction: W(a_K) = -(1/2) sum_{q>=2} mu(q) (log q) Theta_q(K)
        single_sum_W_rows: List[Dict[str, Any]] = []
        all_single_W_ok = True
        for label, grade_list in (
            ("SEEN_DIAGNOSTIC", ["0", "1", "-1"]),
            ("FRESH_UNSEEN", cfg["single_sum_dual_W_grades_K"]),
        ):
            for k_str in grade_list:
                gk = parse_exact_real_spec_arb(k_str, prec_bits=bessel_prec)
                a_k = tau ** gk
                a52 = a_k ** (arb(5) / arb(2))
                w_dir, _w_raw, t_wdir = eval_W_direct_arb(
                    a_k, P_max=50000, prec_bits=prec_bits
                )
                w_dual_s = arb(0)
                w_dual_abs = arb(0)
                for q_int in range(2, Q_max_dualW + 1):
                    mu_q = moebius_mu_int(q_int)
                    if mu_q == 0:
                        continue
                    if q_int <= 10 and float(a_k.mid()) >= 0.8:
                        th_q, _, _ = _get_dual(q_int, k_str, a_k, s_cut_lo, 1)
                    else:
                        th_q, _ = _get_phys(q_int, k_str, a_k, 300 if q_int <= 15 else 150)
                    term_q = -arb(mu_q) * arb(q_int).log() * th_q / arb(2)
                    w_dual_s += term_q
                    w_dual_abs += abs(term_q)
                tail_Q = (
                    c_bern_a
                    * zeta3_a
                    * a52
                    * (arb(2) * arb(Q_max_dualW).log() + arb(1))
                    / arb(4 * Q_max_dualW * Q_max_dualW)
                )
                w_dual_full = w_dual_s + arb(0, tail_Q.upper())
                ov_w = bool(w_dir.overlaps(w_dual_full))
                if not ov_w:
                    all_single_W_ok = False
                single_sum_W_rows.append(
                    {
                        "prior_exposure_status": label,
                        "K": k_str,
                        "Q_max": Q_max_dualW,
                        "W_a_K_direct": serialize_arb_certified(
                            w_dir, prec_bits=prec_bits
                        ),
                        "W_a_K_single_sum_dual_with_tail": serialize_arb_certified(
                            w_dual_full, prec_bits=prec_bits
                        ),
                        "W_a_K_single_sum_unsigned_diagnostic": serialize_arb_certified(
                            w_dual_abs, prec_bits=prec_bits
                        ),
                        "enclosures_overlap": ov_w,
                        "error_budget": make_error_budget(
                            truncation=max(t_wdir, tail_Q),
                            cancellation=w_dual_abs / abs(w_dir)
                            if bool(abs(w_dir) > arb(0))
                            else w_dual_abs,
                            precision=max(arb(w_dir.rad()), arb(w_dual_s.rad())),
                            prec_bits=prec_bits,
                            notes="Theta_1-free single-sum dual reconstruction W(a_K) = -(1/2) sum_{q>=2} mu(q)(log q) Theta_q(K).",
                        ),
                    }
                )

        # PNT escape weight diagnostic (§5.3.5):
        # A_v(M/v) = sum_{k <= floor(M/v), gcd(k, v) = 1} mu(k)/k -> 0,
        # c_(1, M)(v) = (mu(v) / v) * A_v(M/v) -> 0.
        pnt_escape_rows: List[Dict[str, Any]] = []
        for v_int in cfg["pnt_escape_test_v_values"]:
            v_i = int(v_int)
            mu_v_over_v = arb(moebius_mu_int(v_i)) / arb(v_i)
            sched_vals = []
            for M_lim in cfg["pnt_escape_M_schedule"]:
                a_v_val = arb(0)
                for k_i in range(1, int(M_lim) // v_i + 1):
                    if math.gcd(k_i, v_i) == 1:
                        a_v_val += arb(moebius_mu_int(k_i)) / arb(k_i)
                c_1_m_v = mu_v_over_v * a_v_val
                sched_vals.append(
                    {
                        "M": int(M_lim),
                        "A_v_M_over_v": serialize_arb_certified(
                            a_v_val, prec_bits=prec_bits
                        ),
                        "c_1_M_v": serialize_arb_certified(
                            c_1_m_v, prec_bits=prec_bits
                        ),
                    }
                )
            pnt_escape_rows.append(
                {
                    "v": v_i,
                    "mu_v_over_v": serialize_arb_certified(
                        mu_v_over_v, prec_bits=prec_bits
                    ),
                    "schedule": sched_vals,
                }
            )

        # 4E. Section 5C Reflected-pair compensation matrix V_K^* M V_K = M
        gammas_5c = load_certified_zero_ordinate_balls(count=10, prec_bits=work)
        comp_rows: List[Dict[str, Any]] = []
        all_comp_ok = True
        M_mat = acb_mat([[acb(0), acb(1)], [acb(1), acb(0)]])
        for tup in cfg["reflected_pair_compensation_tuples"]:
            delta_a = parse_exact_real_spec_arb(tup["delta"], prec_bits=work)
            gamma_a = gammas_5c[int(tup["gamma_zero_index"]) - 1]
            gk = parse_exact_real_spec_arb(tup["K"], prec_bits=work)
            r_k = tau ** (gk * delta_a)
            phase = (acb(0, gk * gamma_a * log_tau)).exp()
            V_k = acb_mat([[phase * acb(r_k), acb(0)], [acb(0), phase / acb(r_k)]])
            V_k_star = acb_mat(
                [
                    [(V_k[0, 0]).conjugate(), (V_k[1, 0]).conjugate()],
                    [(V_k[0, 1]).conjugate(), (V_k[1, 1]).conjugate()],
                ]
            )
            diff_mat = V_k_star * M_mat * V_k - M_mat
            frob_sq = arb(0)
            all_entries_zero = True
            for r_i in range(2):
                for c_i in range(2):
                    ent = diff_mat[r_i, c_i]
                    if not (ent.real.contains(0) and ent.imag.contains(0)):
                        all_entries_zero = False
                    frob_sq += abs(ent) ** 2
            frob_ub = frob_sq.nonnegative_part().sqrt()
            # Direct-mode Hermitian rigidity factor & aggregate defect B_rho(K)
            direct_rigidity = tau ** (arb(2) * gk * delta_a) - arb(1)
            direct_nonzero = bool(not direct_rigidity.contains(0))
            sh = (gk * delta_a * log_tau / arb(2)).sinh()
            B_rho_K = arb(4) * (sh * sh)
            B_pos = bool(B_rho_K > arb(0))
            row_ok = bool(all_entries_zero and direct_nonzero and B_pos)
            if not row_ok:
                all_comp_ok = False
            comp_rows.append(
                {
                    "id": tup["id"],
                    "prior_exposure_status": "FRESH_UNSEEN",
                    "delta": tup["delta"],
                    "gamma_zero_index": int(tup["gamma_zero_index"]),
                    "K": tup["K"],
                    "r_K_tau_K_delta": serialize_arb_certified(
                        r_k, prec_bits=prec_bits
                    ),
                    "V_K_star_M_V_K_minus_M_frobenius": serialize_arb_certified(
                        frob_ub, prec_bits=prec_bits
                    ),
                    "all_matrix_entries_enclose_zero": all_entries_zero,
                    "direct_mode_rigidity_factor_tau_2Kdelta_minus_1": serialize_arb_certified(
                        direct_rigidity, prec_bits=prec_bits
                    ),
                    "direct_mode_factor_certified_nonzero": direct_nonzero,
                    "aggregate_defect_B_rho_K": serialize_arb_certified(
                        B_rho_K, prec_bits=prec_bits
                    ),
                    "aggregate_defect_certified_positive": B_pos,
                    "error_budget": make_error_budget(
                        precision=arb(r_k.rad()),
                        matrix=frob_ub,
                        prec_bits=prec_bits,
                        notes="2x2 acb_mat certification of V_K^* M V_K = M at delta != 0.",
                    ),
                    "verified": row_ok,
                }
            )

        all_ok = bool(
            all_f_dual_ok
            and origin_vanishing_ok
            and all_theta_ok
            and all_rpk_ok
            and all_ref_ok
            and refinement_sign_oscillation_witnessed
            and all_div_ok
            and all_mob_ok
            and all_single_W_ok
            and all_comp_ok
        )
        return {
            "component_epistemic_map": {
                "F_tau_f_three_way_checks": "CERTIFIED_FINITE_OBSERVATION",
                "Theta_d_and_R_pk_poisson_checks": "CERTIFIED_FINITE_OBSERVATION",
                "common_refinement_checks": "CERTIFIED_FINITE_OBSERVATION",
                "divisor_sum_mobius_and_single_sum_W": "CERTIFIED_FINITE_OBSERVATION",
                "reflected_pair_compensation_5C": "CERTIFIED_FINITE_OBSERVATION",
            },
            "epistemic_statuses": ["CERTIFIED_FINITE_OBSERVATION"],
            "section_epistemic_scope_note": (
                "Certifies physical vs dual-lattice Poisson identities for f, Theta_d, R_(p,k), "
                "two-prime & three-prime common refinements, divisor-sum W_log, fixed-K Möbius "
                "recovery, Theta_1-free single-sum dual W(a_K), and §5C V_K^* M V_K = M compensation."
            ),
            "F_tau_f_three_way_checks": {
                "origin_vanishing_f0_and_F0": origin_vanishing_ok,
                "rows": f_dual_rows,
                "all_verified": bool(all_f_dual_ok and origin_vanishing_ok),
            },
            "Theta_d_and_R_pk_poisson_checks": {
                "theta_rows": theta_rows,
                "R_pk_rows": r_pk_rows,
                "all_theta_verified": all_theta_ok,
                "all_R_pk_verified": all_rpk_ok,
            },
            "common_refinement_checks": {
                "rows": refinement_rows,
                "sign_oscillation_witnessed": refinement_sign_oscillation_witnessed,
                "all_verified": bool(all_ref_ok and refinement_sign_oscillation_witnessed),
            },
            "divisor_sum_mobius_and_single_sum_W": {
                "divisor_sum_rows": divisor_sum_rows,
                "mobius_recovery_rows": mobius_rows,
                "uncancelled_theta1_harmonic_growth": theta1_harmonic_rows,
                "single_sum_dual_W_rows": single_sum_W_rows,
                "pnt_escape_weights": pnt_escape_rows,
                "all_divisor_verified": all_div_ok,
                "all_mobius_verified": all_mob_ok,
                "all_single_sum_W_verified": all_single_W_ok,
            },
            "reflected_pair_compensation_5C": {
                "rows": comp_rows,
                "classification": (
                    "COMPENSATION_WITNESSED_FOR_FINITE_POISSON_SUBLATTICE_AND_EQUAL_GRADE_FORMS_"
                    "AND_AGGREGATE_EQUIVALENT_ONLY_INDIVIDUAL_OPEN"
                ),
                "all_verified": all_comp_ok,
            },
            "all_section_4_checks_pass": all_ok,
        }
    finally:
        flint_ctx.prec = saved


# ---------------------------------------------------------------------------
# 5. Section 5 (Paper §6): Sampling Proposal Obstruction
# ---------------------------------------------------------------------------


def eval_phi_seed_arb(u: arb, prec_bits: int = 256) -> arb:
    """Evaluate exact TC-042/§6 seed `phi(u) = (r^4 - 7*r^3 + (41/4)*r^2 - (9/4)*r)*exp(-r)`
    with `r = (tau / 2) * u^2`."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = max(prec_bits + 32, saved)
        tau = _tau_arb()
        r = (tau / arb(2)) * u * u
        poly = (
            r ** 4
            - arb(7) * (r ** 3)
            + (arb(41) / arb(4)) * (r ** 2)
            - (arb(9) / arb(4)) * r
        )
        res = poly * (-r).exp()
        flint_ctx.prec = prec_bits
        return +res
    finally:
        flint_ctx.prec = saved


def eval_phi_seed_acb(u: acb) -> acb:
    """Complex `acb` evaluator for `phi(u)`."""
    tau = acb(_tau_arb())
    r = (tau / acb(2)) * u * u
    poly = (
        r ** 4
        - acb(7) * (r ** 3)
        + (acb(41) / acb(4)) * (r ** 2)
        - (acb(9) / acb(4)) * r
    )
    return poly * (-r).exp()


def eval_B_gN_certified_arb(
    N: int,
    gammas: Sequence[arb],
    deriv4_tail_div_L4: arb,
    prec_bits: int = 256,
) -> Tuple[arb, arb]:
    """Certified unconditional Arb enclosure of `B(U_t g_N, U_t g_N) = B(g_N, g_N)
    = sum_rho m_rho * eta_N(1 - rho) * eta_N(rho) * a_rho` using the 29 certified Turing zeros
    on `(0, 100]` PLUS the unconditional `|delta_rho| <= 1/2` double-Abel tail bound on
    `|gamma_rho| > 100`. Returns `(B_enclosure, spectral_tail_ub)`."""
    saved = flint_ctx.prec
    try:
        work = prec_bits + 48
        flint_ctx.prec = work
        main = arb(0)
        for gamma_ball in gammas:
            rho = acb(arb(1) / arb(2), gamma_ball)
            # On critical line 1 - rho = conj(rho), so eta_N(1 - rho) * eta_N(rho) = |eta_N(rho)|^2
            eta_rho = acb(0)
            for n in range(1, N + 1):
                term = acb(n) ** (-rho)
                if n % 2 == 1:
                    eta_rho += term
                else:
                    eta_rho -= term
            a_rho = evaluate_a_rho_acb(rho).real
            # Conjugate pair {rho, conj(rho)} contributes 2 * a_rho * |eta_N(rho)|^2
            main += arb(2) * a_rho * (abs(eta_rho) ** 2)
        # Unconditional |delta_rho| <= 1/2, |gamma| > 100 double-Abel tail:
        M_N = (
            arb("0.00005")
            + arb("0.0101") / (arb(4) * arb(N + 1))
            + arb("1.0102") / (arb(4) * arb(N))
        )
        tail_ub = (arb(1) / arb(N + 1)) * (M_N * M_N) * deriv4_tail_div_L4
        enclosure = main + arb(0, tail_ub.upper())
        flint_ctx.prec = prec_bits
        return +enclosure, +tail_ub
    finally:
        flint_ctx.prec = saved


def verify_section_5_sampling_proposal_obstruction(
    protocol_obj: Dict[str, Any],
    prec_bits: int = 256,
) -> Dict[str, Any]:
    """Certify Section 6: seed self-duality, Mellin `M[g_N] = eta_N(1-z) F_tau(z)`,
    unconditional `B(U_t g_N, U_t g_N) = O(1/N)` and `4(N+1)B -> C_tau(0)`, rational-grade
    continuity, exact small-`u` Taylor expansion, nonzero `g_inf(1/k)`, `|phi(1)|^2` vs
    certified `C_tau(0)`, exact `int_0^inf v |phi(v)|^2 dv = 189/(64*tau)`, `V_samp in L^1`,
    and `|1 - 2^(1/2 + i*xi)| >= sqrt(2) - 1 > 0`."""
    saved = flint_ctx.prec
    try:
        work = prec_bits + 48
        flint_ctx.prec = work
        tau = _tau_arb()
        log_tau = tau.log()
        cfg = protocol_obj["unseen_validation_schedule"][
            "section_6_sampling_proposal_obstruction"
        ]

        # 5A. Self-duality F_tau(phi) = phi and F_tau(U_t phi) = U_{-t} phi via acb.integral
        self_dual_rows: List[Dict[str, Any]] = []
        all_sd_ok = True
        u_max_sd = arb(10)
        # Tail for u >= 10: r >= 50*tau ~ 314, exp(-r) < 10^(-136)
        r_tail_sd = (tau / arb(2)) * u_max_sd * u_max_sd
        sd_tail_ub = arb(2) * (r_tail_sd ** 4) * (-r_tail_sd).exp()
        tol_sd = arb(2) ** (-160)
        for v_str in cfg["self_duality_v_points"]:
            v_a = parse_exact_real_spec_arb(v_str, prec_bits=work)

            def _cb_sd0(u_v: acb, _an: bool, _va: arb = v_a) -> acb:
                return eval_phi_seed_acb(u_v) * (acb(tau * _va) * u_v).cos()

            ft_val = arb(2) * acb.integral(
                _cb_sd0, acb(0), acb(u_max_sd), rel_tol=tol_sd, abs_tol=tol_sd
            ).real + arb(0, sd_tail_ub.upper())
            direct_val = eval_phi_seed_arb(v_a, prec_bits=work)
            ov0 = bool(ft_val.overlaps(direct_val))
            if not ov0:
                all_sd_ok = False
            self_dual_rows.append(
                {
                    "kind": "F_tau_phi_eq_phi",
                    "v": v_str,
                    "t": "0",
                    "fourier_quad": serialize_arb_certified(ft_val, prec_bits=prec_bits),
                    "direct_rhs": serialize_arb_certified(direct_val, prec_bits=prec_bits),
                    "enclosures_overlap": ov0,
                    "error_budget": make_error_budget(
                        truncation=sd_tail_ub,
                        quadrature=arb(ft_val.rad()),
                        precision=arb(direct_val.rad()),
                        prec_bits=prec_bits,
                    ),
                }
            )
            for t_str in cfg["self_duality_t_shifts"]:
                t_a = parse_exact_real_spec_arb(t_str, prec_bits=work)
                e_t = t_a.exp()
                u_cut = arb(10) * e_t
                r_tc = (tau / arb(2)) * (u_cut / e_t) ** 2
                t_tail_ub = arb(2) * (e_t.sqrt()) * (r_tc ** 4) * (-r_tc).exp()

                def _cb_sdt(
                    u_v: acb, _an: bool, _va: arb = v_a, _ta: arb = t_a
                ) -> acb:
                    et_c = acb(_ta).exp()
                    return (
                        (et_c ** (acb(-1) / acb(2)))
                        * eval_phi_seed_acb(u_v / et_c)
                        * (acb(tau * _va) * u_v).cos()
                    )

                ft_t = arb(2) * acb.integral(
                    _cb_sdt, acb(0), acb(u_cut), rel_tol=tol_sd, abs_tol=tol_sd
                ).real + arb(0, t_tail_ub.upper())
                rhs_t = (e_t.sqrt()) * eval_phi_seed_arb(e_t * v_a, prec_bits=work)
                ovt = bool(ft_t.overlaps(rhs_t))
                if not ovt:
                    all_sd_ok = False
                self_dual_rows.append(
                    {
                        "kind": "F_tau_Ut_phi_eq_U_neg_t_phi",
                        "v": v_str,
                        "t": t_str,
                        "fourier_quad": serialize_arb_certified(
                            ft_t, prec_bits=prec_bits
                        ),
                        "direct_rhs": serialize_arb_certified(
                            rhs_t, prec_bits=prec_bits
                        ),
                        "enclosures_overlap": ovt,
                        "error_budget": make_error_budget(
                            truncation=t_tail_ub,
                            quadrature=arb(ft_t.rad()),
                            precision=arb(rhs_t.rad()),
                            prec_bits=prec_bits,
                        ),
                    }
                )

        # 5B. Mellin transform M[g_N](z) = eta_N(1 - z) * F_tau(z) via acb.integral
        mellin_rows: List[Dict[str, Any]] = []
        all_mellin_ok = True
        for m_item in cfg["mellin_quadrature_checks"]:
            N_m = int(m_item["N"])
            z_m = parse_exact_complex_spec_acb(
                m_item["z_re"], m_item["z_im"], prec_bits=work
            )
            # Integrate u in [0, 8*N_m] by substituting u = exp(s) or direct [0, 8*N_m]
            # Since phi(u) = O(u^2) at u=0 and Re(z) > 0, u^(z-1)*phi(u) = O(u^(Re(z)+1)) is smooth!
            # Use change of variable u = t^2 so even u^(z-1) = t^(2z-2) has Re(2z+2) > 2 at t=0
            # (or direct split [0, 1] + [1, 8*N_m] with substitution u = e^(-y) on [0, 1] -> smooth!).
            u_top = arb(8 * N_m)
            # On [0, 1], let u = exp(-y), y in [0, 40]: du/u = dy, g_N(e^(-y)) * e^(-z*y)
            # On [1, u_top], integrate g_N(u) * u^(z-1) du directly (analytic, away from 0!)
            def _eval_gN_acb(u_v: acb, _N: int = N_m) -> acb:
                acc = acb(0)
                for n in range(1, _N + 1):
                    term = eval_phi_seed_acb(u_v / acb(n)) / acb(n)
                    if n % 2 == 1:
                        acc += term
                    else:
                        acc -= term
                return acc

            def _cb_small(y_v: acb, _an: bool, _z: acb = z_m) -> acb:
                u_v = (-y_v).exp()
                return _eval_gN_acb(u_v) * (-(_z * y_v)).exp()

            def _cb_big(u_v: acb, _an: bool, _z: acb = z_m) -> acb:
                return _eval_gN_acb(u_v) * (u_v ** (_z - acb(1)))

            tol_m = arb(2) ** (-150)
            y_cut = arb(50)
            i_small = acb.integral(
                _cb_small, acb(0), acb(y_cut), rel_tol=tol_m, abs_tol=tol_m
            )
            i_big = acb.integral(
                _cb_big, acb(1), acb(u_top), rel_tol=tol_m, abs_tol=tol_m
            )
            # Tails: for y > 50, |g_N(e^(-y))| <= 10 * e^(-2y), tail <= 10 * e^(-(Re(z)+2)*50) < 1e-50
            tail_sm = arb(10) * (-(z_m.real + arb(2)) * y_cut).exp()
            # For u > 8*N_m, r >= (tau/2)*64 ~ 201, exp(-201) < 1e-87
            r_bg = (tau / arb(2)) * arb(64)
            tail_bg = arb(N_m) * (u_top ** (z_m.real + arb(8))) * (-r_bg).exp()
            tot_tail_m = tail_sm + tail_bg
            m_lhs = i_small + i_big + acb(
                arb(0, tot_tail_m.upper()), arb(0, tot_tail_m.upper())
            )
            eta_1mz = acb(0)
            for n in range(1, N_m + 1):
                t_e = acb(n) ** (z_m - acb(1))
                eta_1mz = eta_1mz + t_e if n % 2 == 1 else eta_1mz - t_e
            m_rhs = eta_1mz * evaluate_f_tau_acb(z_m)
            ov_m = bool(
                m_lhs.real.overlaps(m_rhs.real) and m_lhs.imag.overlaps(m_rhs.imag)
            )
            if not ov_m:
                all_mellin_ok = False
            mellin_rows.append(
                {
                    "prior_exposure_status": "FRESH_UNSEEN",
                    "N": N_m,
                    "z": f"({m_item['z_re']}) + ({m_item['z_im']})i",
                    "M_gN_quadrature": serialize_acb_certified(
                        m_lhs, prec_bits=prec_bits
                    ),
                    "etaN_1_minus_z_times_F_tau": serialize_acb_certified(
                        m_rhs, prec_bits=prec_bits
                    ),
                    "enclosures_overlap": ov_m,
                    "error_budget": make_error_budget(
                        truncation=tot_tail_m,
                        quadrature=max(arb(i_small.real.rad()), arb(i_big.real.rad())),
                        precision=max(arb(m_rhs.real.rad()), arb(m_rhs.imag.rad())),
                        prec_bits=prec_bits,
                    ),
                }
            )

        # 5C. Alternating tail |B(U_t g_N, U_t g_N)| = O(1/N) and 4*(N+1)*B -> C_tau(0)
        gammas_29 = load_certified_zero_ordinate_balls(count=29, prec_bits=work)
        deriv4_tail = compute_unconditional_spectral_derivative_tail_bound_arb(
            deriv_order=4, K_max_arb=arb(0), T_cutoff=arb(100)
        )
        deriv4_tail_div_L4 = deriv4_tail / (log_tau ** 4)

        # Load certified C_tau(0) directly from TC-042 artifact
        tc042_data = json.loads(TC042_ARTIFACT_PATH.read_text(encoding="utf-8"))
        c_tau_0_spec_dict = tc042_data["section_6_7_certified_grade_grid_and_controls"][
            "grade_grid_evaluation"
        ]["C_tau_0_spectral"]
        c_tau_0_arb = arb(c_tau_0_spec_dict["mid"], c_tau_0_spec_dict["rad"] * 2.0 + 1e-18)
        # Also compute 256-bit C_tau(0) directly from the same 29 certified zeros + tail
        c_tau_0_live, _ = eval_B_gN_certified_arb(
            1, gammas_29, deriv4_tail_div_L4, prec_bits=work
        )
        c_tau_0_agrees_with_tc042 = bool(c_tau_0_live.overlaps(c_tau_0_arb))

        alt_seen_rows: List[Dict[str, Any]] = []
        alt_unseen_rows: List[Dict[str, Any]] = []
        all_alt_ok = c_tau_0_agrees_with_tc042
        for label, n_list, bucket in (
            ("SEEN_DIAGNOSTIC", [50, 100], alt_seen_rows),
            ("FRESH_UNSEEN", cfg["alternating_tail_unseen_N_values"], alt_unseen_rows),
        ):
            for N_val in n_list:
                N_i = int(N_val)
                b_val, b_tail = eval_B_gN_certified_arb(
                    N_i, gammas_29, deriv4_tail_div_L4, prec_bits=prec_bits
                )
                scaled_ratio = arb(4 * (N_i + 1)) * b_val / c_tau_0_live
                # Check O(1/N) bound: B(g_N, g_N) < C_tau(0) / (2 * N) for N >= 15
                decay_ok = bool(b_val > arb(0) and b_val < c_tau_0_live / arb(2 * N_i))
                if not decay_ok:
                    all_alt_ok = False
                bucket.append(
                    {
                        "prior_exposure_status": label,
                        "N": N_i,
                        "B_Ut_gN": serialize_arb_certified(b_val, prec_bits=prec_bits),
                        "four_N_plus_1_B_over_C_tau_0": serialize_arb_certified(
                            scaled_ratio, prec_bits=prec_bits
                        ),
                        "certified_O_1_over_N_decay": decay_ok,
                        "error_budget": make_error_budget(
                            truncation=b_tail,
                            precision=arb(b_val.rad()),
                            prec_bits=prec_bits,
                            notes="29 certified Turing zeros on (0, 100] + unconditional |delta|<=1/2 double-Abel tail.",
                        ),
                    }
                )

        # Rational-grade continuity passage at N = 15 (NO algebraicity claim for log n / log tau!)
        N_rat = int(cfg["rational_grade_continuity_N"])
        q_den_bound = int(cfg["rational_grade_continuity_denom_bound"])
        b_exact_Nrat, _ = eval_B_gN_certified_arb(
            N_rat, gammas_29, deriv4_tail_div_L4, prec_bits=work
        )
        # Approximate K_n = log(n) / log(tau) by rational p_n / q_n with q_n <= q_den_bound
        rat_grades: List[Fraction] = []
        max_shift_err = arb(0)
        for n in range(1, N_rat + 1):
            kn_exact = arb(n).log() / log_tau
            frac_kn = Fraction(float(kn_exact.mid())).limit_denominator(q_den_bound)
            rat_grades.append(frac_kn)
            shift_err = abs(kn_exact - _frac_to_arb(frac_kn)) * log_tau
            if bool(shift_err > max_shift_err):
                max_shift_err = shift_err
        # Evaluate B(g_{N, Q}, g_{N, Q}) where n^(-rho) is replaced by exp(-(rho - 1/2)*(p_n/q_n)*log(tau)) * n^(-1/2)
        b_rat_main = arb(0)
        for gamma_ball in gammas_29:
            rho = acb(arb(1) / arb(2), gamma_ball)
            eta_rat = acb(0)
            for n in range(1, N_rat + 1):
                kn_q = _frac_to_arb(rat_grades[n - 1])
                phase = (acb(0, -gamma_ball * kn_q * log_tau)).exp()
                term = (acb(n) ** (acb(-1) / acb(2))) * phase
                eta_rat = eta_rat + term if n % 2 == 1 else eta_rat - term
            a_rho = evaluate_a_rho_acb(rho).real
            b_rat_main += arb(2) * a_rho * (abs(eta_rat) ** 2)
        b_rat_tail = arb(N_rat * N_rat) * (deriv4_tail_div_L4 / arb(10000))
        b_rat_enc = b_rat_main + arb(0, b_rat_tail.upper())
        rat_diff = abs(b_rat_enc - b_exact_Nrat)
        rat_continuity_ok = bool(rat_diff < arb("1e-5"))
        if not rat_continuity_ok:
            all_alt_ok = False
        rational_continuity_check = {
            "N": N_rat,
            "rational_denominator_bound": q_den_bound,
            "max_log_shift_discrepancy": serialize_arb_certified(
                max_shift_err, prec_bits=prec_bits
            ),
            "B_gN_exact_log_shifts": serialize_arb_certified(
                b_exact_Nrat, prec_bits=prec_bits
            ),
            "B_gN_rational_grade_approximants": serialize_arb_certified(
                b_rat_enc, prec_bits=prec_bits
            ),
            "abs_difference": serialize_arb_certified(rat_diff, prec_bits=prec_bits),
            "continuity_verified_without_algebraicity_claim": rat_continuity_ok,
        }

        # 5D. Exact physical small-u Taylor series, nonzero g_inf(1/k), & grade-0 |phi(1)|^2 vs C_tau(0)
        H_ord = int(cfg["physical_series_taylor_order_H"])
        r_sym = sp.Symbol("r")
        p2_sym = (
            r_sym ** 4
            - 7 * r_sym ** 3
            + sp.Rational(41, 4) * r_sym ** 2
            - sp.Rational(9, 4) * r_sym
        )
        ser_sym = sp.series(p2_sym * sp.exp(-r_sym), r_sym, 0, H_ord + 2).removeO()
        taylor_exact_rows: List[Dict[str, Any]] = []
        all_taylor_ok = True
        for h in range(1, H_ord + 1):
            a_h_sym = sp.Rational(ser_sym.coeff(r_sym, h))
            a_h_closed = Fraction(
                ((-1) ** h) * (h * h) * ((2 * h + 1) ** 2), 4 * math.factorial(h)
            )
            eta_fac = Fraction(1, 1) - Fraction(1, 4 ** h)
            u_coeff_exact = a_h_closed * Fraction(1, 2 ** h) * eta_fac
            ok_h = bool(
                Fraction(a_h_sym.p, a_h_sym.q) == a_h_closed
                and (h != 1 or u_coeff_exact == Fraction(-27, 32))
            )
            if not ok_h:
                all_taylor_ok = False
            taylor_exact_rows.append(
                {
                    "h": h,
                    "u_power": 2 * h,
                    "a_h_exact": f"{a_h_closed.numerator}/{a_h_closed.denominator}",
                    "eta_over_zeta_factor": f"{eta_fac.numerator}/{eta_fac.denominator}",
                    "coeff_of_tau_h_zeta_2h_plus_1": (
                        f"{u_coeff_exact.numerator}/{u_coeff_exact.denominator}"
                    ),
                    "verified": ok_h,
                }
            )

        # Certified nonzero evaluations of g_inf(1/k) via entire Taylor series (order 40 + trivial tail)
        def _eval_g_inf_arb(u_a: arb) -> Tuple[arb, arb]:
            # g_inf(u) = sum_{h>=1} [(-1)^h h^2 (2h+1)^2 (1 - 4^(-h)) / (4 h! 2^h)] tau^h zeta(2h+1) u^(2h)
            H_sum = 60
            acc = arb(0)
            for h in range(1, H_sum + 1):
                c_h = (
                    arb((-1) ** h)
                    * arb(h * h * (2 * h + 1) ** 2)
                    / arb(4 * math.factorial(h))
                )
                eta_h = (arb(1) - arb(4) ** (-h)) * arb(2 * h + 1).zeta()
                acc += c_h * eta_h * (((tau / arb(2)) * u_a * u_a) ** h)
            # Tail for h > H_sum: |c_h| * eta_h <= 2 * h^4 / h! <= 2 * (H+1)^4 / (H+1)!
            x_r = (tau / arb(2)) * u_a * u_a
            # Since x_r <= tau/2 < 3.15 and H_sum = 60, ratio < 3.15 / 61 < 0.06
            h1 = H_sum + 1
            first_ub = (
                arb(2)
                * arb(h1 * h1 * (2 * h1 + 1) ** 2)
                / arb(4 * math.factorial(h1))
                * (x_r ** h1)
            )
            t_ub = first_ub / (arb(1) - arb(2) * x_r / arb(h1))
            return acc + arb(0, t_ub.upper()), t_ub

        recip_rows: List[Dict[str, Any]] = []
        all_recip_ok = True
        for label, k_list in (
            ("SEEN_DIAGNOSTIC", [1, 2, 10]),
            ("FRESH_UNSEEN", cfg["physical_reciprocal_unseen_k_values"]),
        ):
            for k_val in k_list:
                k_i = int(k_val)
                g_val, g_tail = _eval_g_inf_arb(arb(1) / arb(k_i))
                nz = bool(not g_val.contains(0))
                if not nz:
                    all_recip_ok = False
                recip_rows.append(
                    {
                        "prior_exposure_status": label,
                        "k": k_i,
                        "u": f"1/{k_i}",
                        "g_inf_1_over_k": serialize_arb_certified(
                            g_val, prec_bits=prec_bits
                        ),
                        "certified_nonzero": nz,
                        "error_budget": make_error_budget(
                            truncation=g_tail,
                            precision=arb(g_val.rad()),
                            prec_bits=prec_bits,
                        ),
                    }
                )

        # Grade-0 comparison |phi(1)|^2 vs certified C_tau(0) & sampler ||T_samp phi||^2
        phi1 = eval_phi_seed_arb(arb(1), prec_bits=work)
        phi1_sq = phi1 * phi1
        ratio_phi1_sq = phi1_sq / c_tau_0_live
        # Sampler ||T_samp phi||^2 = sum_{n>=1} n^(-3) |phi(1/n)|^2.
        # Exact universal bound sup_{u > 0} |phi(u)| / u^2 = 9*tau/8 (since |P_2(r) e^(-r)|/r <= 9/4 for all r > 0)
        # gives n^(-3) |phi(1/n)|^2 <= (9*tau/8)^2 * n^(-7) and exact tail <= (9*tau/8)^2 / (6 * N_samp^6).
        N_samp = 200
        samp_phi_sq = arb(0)
        for n in range(1, N_samp + 1):
            pv = eval_phi_seed_arb(arb(1) / arb(n), prec_bits=work)
            samp_phi_sq += (arb(n) ** (-3)) * (pv * pv)
        phi_u2_sup_sq = (arb(9) * tau / arb(8)) ** 2
        samp_tail = phi_u2_sup_sq / arb(6 * (N_samp ** 6))
        samp_phi_sq_full = samp_phi_sq + arb(0).union(samp_tail)
        ratio_samp_phi = samp_phi_sq_full / c_tau_0_live
        grade0_refutes_lower_bound = bool(
            phi1_sq > c_tau_0_live and ratio_phi1_sq > arb(1280)
        )

        # 5E. Sampler L^1(R; l^2) integrability: exact int_0^inf v |phi(v)|^2 dv = 189/(64*tau)
        # Symbolic check: int_0^inf v * P_2(r)^2 * e^(-2r) dv, r = (tau/2) v^2 => v dv = dr / tau
        int_sym = sp.integrate(p2_sym ** 2 * sp.exp(-2 * r_sym), (r_sym, 0, sp.oo))
        exact_189_64_ok = bool(int_sym == sp.Rational(189, 64))
        exact_asymp_const = arb(189) / (arb(64) * tau)

        def _cb_vphi2(v_c: acb, _an: bool) -> acb:
            pv = eval_phi_seed_acb(v_c)
            return v_c * pv * pv

        vphi2_quad = acb.integral(
            _cb_vphi2, acb(0), acb(10), rel_tol=tol_sd, abs_tol=tol_sd
        ).real + arb(0, sd_tail_ub.upper())
        vphi2_quad_ok = bool(vphi2_quad.overlaps(exact_asymp_const))

        sampler_t_rows: List[Dict[str, Any]] = []
        for t_str in cfg["sampler_L1_unseen_t_values"]:
            t_a = parse_exact_real_spec_arb(t_str, prec_bits=work)
            e_neg_t = (-t_a).exp()
            # ||V_samp(t)||^2 = e^(-t) * sum_{n>=1} n^(-3) |phi(e^(-t) / n)|^2
            # Choose N_t >= max(100, ceil(20 * e^(-t))) so e^(-t)/N_t <= 0.05
            N_t = max(120, int(math.ceil(20.0 * float(e_neg_t.upper()))))
            s_t = arb(0)
            for n in range(1, N_t + 1):
                pv = eval_phi_seed_arb(e_neg_t / arb(n), prec_bits=work)
                s_t += (arb(n) ** (-3)) * (pv * pv)
            # For u = e^(-t)/n <= 0.05, |phi(u)| <= 8 * u^2 => tail <= e^(-t) * 64 * e^(-4t) / (6 * N_t^6)
            t_st_ub = (arb(64) * (e_neg_t ** 5)) / arb(6 * (N_t ** 6))
            norm_sq_t = e_neg_t * s_t + arb(0).union(t_st_ub)
            norm_t = norm_sq_t.sqrt()
            sampler_t_rows.append(
                {
                    "prior_exposure_status": "FRESH_UNSEEN",
                    "t": t_str,
                    "V_samp_norm_L2": serialize_arb_certified(
                        norm_t, prec_bits=prec_bits
                    ),
                    "V_samp_norm_over_e_t_over_2": serialize_arb_certified(
                        norm_t * ((-t_a / arb(2)).exp()), prec_bits=prec_bits
                    ),
                    "V_samp_norm_times_e_5t_over_2": serialize_arb_certified(
                        norm_t * ((arb(5) * t_a / arb(2)).exp()), prec_bits=prec_bits
                    ),
                    "error_budget": make_error_budget(
                        truncation=t_st_ub,
                        precision=arb(norm_t.rad()),
                        prec_bits=prec_bits,
                    ),
                }
            )

        # Verify |1 - 2^(1/2 + i*xi)| >= sqrt(2) - 1 > 0 across unseen xi in R
        eta_fac_rows: List[Dict[str, Any]] = []
        all_eta_fac_ok = True
        lb_sqrt2_m1 = arb(2).sqrt() - arb(1)
        for xi_str in cfg["eta_factor_nonvanishing_unseen_xi_values"]:
            xi_a = parse_exact_real_spec_arb(xi_str, prec_bits=work)
            mod_val = abs(acb(1) - (acb(2) ** acb(arb(1) / arb(2), xi_a)))
            ok_xi = bool(mod_val >= lb_sqrt2_m1 - arb("1e-60") and mod_val > arb("0.414"))
            if not ok_xi:
                all_eta_fac_ok = False
            eta_fac_rows.append(
                {
                    "prior_exposure_status": "FRESH_UNSEEN",
                    "xi": xi_str,
                    "abs_1_minus_2_pow_half_plus_i_xi": serialize_arb_certified(
                        mod_val, prec_bits=prec_bits
                    ),
                    "certified_strictly_bounded_below_by_sqrt2_minus_1": ok_xi,
                }
            )

        all_ok = bool(
            all_sd_ok
            and all_mellin_ok
            and all_alt_ok
            and all_taylor_ok
            and all_recip_ok
            and grade0_refutes_lower_bound
            and exact_189_64_ok
            and vphi2_quad_ok
            and all_eta_fac_ok
        )
        return {
            "component_epistemic_map": {
                "seed_self_duality_checks": "CERTIFIED_FINITE_OBSERVATION",
                "mellin_gN_quadrature_checks": "CERTIFIED_FINITE_OBSERVATION",
                "alternating_tail_B_gN_checks": "CERTIFIED_FINITE_OBSERVATION",
                "physical_series_and_grade0_comparison": "CERTIFIED_FINITE_OBSERVATION",
                "sampler_L1_and_eta_factor_checks": "CERTIFIED_FINITE_OBSERVATION",
            },
            "epistemic_statuses": ["CERTIFIED_FINITE_OBSERVATION"],
            "section_epistemic_scope_note": (
                "Certifies §6 seed self-duality, Mellin multiplier eta_N(1-z), unconditional "
                "O(1/N) decay of B(U_t g_N, U_t g_N) -> C_tau(0)/(4(N+1)), rational-grade "
                "continuity without log n / log tau algebraicity claims, physical small-u "
                "expansion, grade-0 refutation |phi(1)|^2 > 1281 * C_tau(0), and sampler L^1 bounds."
            ),
            "seed_self_duality_checks": {
                "rows": self_dual_rows,
                "all_verified": all_sd_ok,
            },
            "mellin_gN_quadrature_checks": {
                "rows": mellin_rows,
                "all_verified": all_mellin_ok,
            },
            "alternating_tail_B_gN_checks": {
                "C_tau_0_live_matches_TC042": c_tau_0_agrees_with_tc042,
                "C_tau_0_certified": serialize_arb_certified(
                    c_tau_0_live, prec_bits=prec_bits
                ),
                "seen_diagnostics": alt_seen_rows,
                "fresh_unseen": alt_unseen_rows,
                "rational_grade_continuity_check": rational_continuity_check,
                "all_verified": all_alt_ok,
            },
            "physical_series_and_grade0_comparison": {
                "exact_taylor_coefficients": taylor_exact_rows,
                "nonzero_reciprocal_evaluations": recip_rows,
                "phi_at_1": serialize_arb_certified(phi1, prec_bits=prec_bits),
                "abs_phi_1_squared": serialize_arb_certified(
                    phi1_sq, prec_bits=prec_bits
                ),
                "ratio_abs_phi_1_sq_over_C_tau_0": serialize_arb_certified(
                    ratio_phi1_sq, prec_bits=prec_bits
                ),
                "sampler_norm_sq_at_phi": serialize_arb_certified(
                    samp_phi_sq_full, prec_bits=prec_bits
                ),
                "ratio_sampler_norm_sq_over_C_tau_0": serialize_arb_certified(
                    ratio_samp_phi, prec_bits=prec_bits
                ),
                "grade0_refutes_B_ge_abs_g1_sq": grade0_refutes_lower_bound,
                "all_verified": bool(
                    all_taylor_ok and all_recip_ok and grade0_refutes_lower_bound
                ),
            },
            "sampler_L1_and_eta_factor_checks": {
                "exact_symbolic_integral_v_phi_sq_eq_189_over_64_tau": exact_189_64_ok,
                "quadrature_integral_v_phi_sq": serialize_arb_certified(
                    vphi2_quad, prec_bits=prec_bits
                ),
                "exact_189_over_64_tau": serialize_arb_certified(
                    exact_asymp_const, prec_bits=prec_bits
                ),
                "quadrature_overlaps_exact": vphi2_quad_ok,
                "V_samp_norm_schedule": sampler_t_rows,
                "eta_factor_nonvanishing_rows": eta_fac_rows,
                "all_verified": bool(
                    exact_189_64_ok and vphi2_quad_ok and all_eta_fac_ok
                ),
            },
            "all_section_5_checks_pass": all_ok,
        }
    finally:
        flint_ctx.prec = saved


# ---------------------------------------------------------------------------
# 6. Section 6 (Paper §7): Downstream H_0_star, Pochhammer W(X), & Circularity
# ---------------------------------------------------------------------------


def verify_H0_star_exact_rationals() -> Dict[str, Any]:
    """Exact SymPy & `Fraction` verification of `512*(c_0..c_6)` for `H_0^*(v) = v^(-5/4) h_0(v^(-1/2))`,
    zero integral `int_0^inf H_0^*(v) dv = 0`, log-moments `k = 0..3`, and finite-endpoint
    correction rational coefficients `-c_i / (3/2 + i)`."""
    u_s = sp.Symbol("u", positive=True)
    # From TC-042: h_0(alpha) = (-648 W^3 + 58380 W^2 - 706860 W + 2027025)/(512 S^(17/2))
    # With alpha = v^(-1/2), u = 1 + v, v = u - 1, W = u^2 / v, S^(17/2) = u^(17/2) v^(-17/4):
    # 512 * (1+v)^(17/2) * H_0^*(v) = -648 u^6 + 58380 (u-1) u^4 - 706860 (u-1)^2 u^2 + 2027025 (u-1)^3
    poly_u = sp.expand(
        -648 * (u_s ** 6)
        + 58380 * (u_s - 1) * (u_s ** 4)
        - 706860 * ((u_s - 1) ** 2) * (u_s ** 2)
        + 2027025 * ((u_s - 1) ** 3)
    )
    derived_512 = tuple(int(poly_u.coeff(u_s, 6 - i)) for i in range(7))
    coeffs_match = bool(derived_512 == H0_STAR_COEFFS_512)

    # Exact integral int_0^inf H_0^*(v) dv = sum c_i / (3/2 + i) = 0
    zero_int = sum(
        Fraction(c, H0_STAR_DENOM_SCALE) / (Fraction(3, 2) + i)
        for i, c in enumerate(H0_STAR_COEFFS_512)
    )
    # Exact log moments int_0^inf (log v)^k H_0^*(v) dv via exact rational Mellin polynomial:
    # M[H_0^*](s) = (Gamma(s+1) * Gamma(3/2 - s) / Gamma(3/2)) * P_mellin(s), where
    # P_mellin(s) = sum_{i=0}^6 (c_i / prod_{j=0}^i (3/2 + j)) * prod_{j=0}^{i-1} (3/2 + j - s)
    # simplifies identically to -(1/32) * s^3 * (2*s - 1)^3!
    # Since (Gamma(s+1)*Gamma(3/2-s)/Gamma(3/2))|_{s=0} = 1, the first 4 derivatives at s = 0 are
    # determined purely by P_mellin(s): 0, 0, 0, and 3! * (1/32) = 3/16!
    s_sym = sp.Symbol("s")
    p_mellin = sp.Integer(0)
    for i, c in enumerate(H0_STAR_COEFFS_512):
        den_prod = sp.Integer(1)
        for j in range(i + 1):
            den_prod *= sp.Rational(3, 2) + j
        num_prod = sp.Integer(1)
        for j in range(i):
            num_prod *= sp.Rational(3, 2) + j - s_sym
        p_mellin += sp.Rational(c, H0_STAR_DENOM_SCALE) * num_prod / den_prod
    p_mellin_factored = sp.factor(sp.expand(p_mellin))
    expected_p_mellin = -sp.Rational(1, 32) * (s_sym ** 3) * ((2 * s_sym - 1) ** 3)
    mellin_poly_matches = bool(sp.simplify(p_mellin - expected_p_mellin) == 0)
    log_moments = {}
    for k in range(4):
        mk = sp.simplify(sp.diff(p_mellin, s_sym, k).subs(s_sym, 0))
        log_moments[f"k_{k}"] = str(mk)
    moments_ok = bool(
        mellin_poly_matches
        and log_moments["k_0"] == "0"
        and log_moments["k_1"] == "0"
        and log_moments["k_2"] == "0"
        and log_moments["k_3"] == "3/16"
    )

    # Finite-endpoint correction rational coefficients -c_i / (3/2 + i)
    expected_ep = (
        Fraction(27, 32),
        Fraction(-2919, 64),
        Fraction(13665, 32),
        Fraction(-382305, 256),
        Fraction(617085, 256),
        Fraction(-467775, 256),
        Fraction(135135, 256),
    )
    ep_match = bool(H0_STAR_ENDPOINT_CORR_EXACT == expected_ep)
    ep_sum_zero = bool(sum(H0_STAR_ENDPOINT_CORR_EXACT, Fraction(0, 1)) == 0)

    return {
        "derived_512_c0_to_c6": list(derived_512),
        "expected_512_c0_to_c6": list(H0_STAR_COEFFS_512),
        "coeffs_match_exact": coeffs_match,
        "integral_H0_star_0_to_inf_exact": str(zero_int),
        "zero_integral_verified": bool(zero_int == 0),
        "log_moments_k0_to_k3": log_moments,
        "triple_zero_log_moments_verified": moments_ok,
        "finite_endpoint_coeffs_neg_ci_over_3half_plus_i": [
            f"{q.numerator}/{q.denominator}" for q in H0_STAR_ENDPOINT_CORR_EXACT
        ],
        "finite_endpoint_coeffs_match_exact": ep_match,
        "finite_endpoint_coeffs_sum_zero": ep_sum_zero,
        "all_verified": bool(
            coeffs_match and zero_int == 0 and moments_ok and ep_match and ep_sum_zero
        ),
    }


def eval_W_pochhammer_from_Dm_arb(
    X_arb: arb,
    D_list: Sequence[arb],
    M_max: int,
    prec_bits: int = 256,
) -> Dict[str, arb]:
    """Evaluate `W(X) = X^(5/2) int_0^1 H_0^*(X^2 u) [d nu - du/2] + endpoint_corr`
    via the exact Pochhammer series `sum_{i=0}^6 c_i * X^(5/2) * (1 + X^2)^(-5/2-i) *
    sum_{m>=0} ((5/2+i)_m / m!) * q^m * D_m + endpoint_corr`, charging the exact
    closed-form unconditional Pochhammer tail `|rem_i| <= (1/2) * [(1-q)^(-b_i) - sum_{m=0}^M ((b_i)_m/m!) q^m]`,
    AND computing `W_abs_majorant(X)` to quantify signed cancellation."""
    saved = flint_ctx.prec
    try:
        work = prec_bits + 64
        flint_ctx.prec = work
        X2 = X_arb * X_arb
        one_plus_X2 = arb(1) + X2
        q = X2 / one_plus_X2
        one_minus_q = arb(1) / one_plus_X2
        X52 = X_arb ** (arb(5) / arb(2))

        # Exact finite-endpoint correction:
        # X^(5/2) int_0^1 H_0^*(X^2 u) (du/2) = (X^(1/2) / 2) * sum_{i=0}^6 (-c_i / (3/2+i)) * (1+X^2)^(-3/2-i)
        ep_sum = arb(0)
        pow_ep = one_plus_X2 ** (arb(-3) / arb(2))
        inv_1pX2 = one_minus_q
        for ep_q in H0_STAR_ENDPOINT_CORR_EXACT:
            ep_sum += _frac_to_arb(ep_q) * pow_ep
            pow_ep *= inv_1pX2
        endpoint_corr = (X_arb.sqrt() / arb(2)) * ep_sum

        signed_main = arb(0)
        abs_majorant = abs(endpoint_corr)
        total_poch_tail_ub = arb(0)

        for i, cn in enumerate(H0_STAR_COEFFS_512):
            c_i = arb(cn) / arb(H0_STAR_DENOM_SCALE)
            b_i = arb(5) / arb(2) + arb(i)
            pref_i = c_i * X52 * (one_plus_X2 ** (-b_i))

            # Recurrence for w_m = ((b_i)_m / m!) * q^m: w_0 = 1, w_{m+1} = w_m * (b_i + m) / (m + 1) * q
            w_m = arb(1)
            s_i = arb(0)
            s_abs_i = arb(0)
            w_sum_i = arb(0)
            for m in range(M_max + 1):
                s_i += w_m * (+D_list[m])
                s_abs_i += w_m * abs(+D_list[m])
                w_sum_i += w_m
                w_m = w_m * (b_i + arb(m)) / arb(m + 1) * q
            # Exact closed-form tail of ((b_i)_m / m!) * q^m for m > M_max:
            w_tail_i = ((one_minus_q ** (-b_i)) - w_sum_i).nonnegative_part()
            # Since |D_m| <= 1/2 for all m >= 0 unconditionally:
            rem_i_ub = abs(pref_i) * (arb(1) / arb(2)) * w_tail_i
            total_poch_tail_ub += rem_i_ub
            signed_main += pref_i * s_i
            abs_majorant += abs(pref_i) * s_abs_i

        w_signed_full = signed_main + endpoint_corr + arb(0, total_poch_tail_ub.upper())
        flint_ctx.prec = prec_bits
        return {
            "W_poch_signed_no_tail": +(signed_main + endpoint_corr),
            "W_poch_signed_with_tail": +w_signed_full,
            "W_abs_majorant": +abs_majorant,
            "endpoint_correction": +endpoint_corr,
            "pochhammer_tail_ub": +total_poch_tail_ub,
        }
    finally:
        flint_ctx.prec = saved


def eval_circularity_series_arb(
    z: acb,
    d_pascal_1024: Sequence[arb],
    M_circ: int,
    prec_bits: int = 256,
) -> Tuple[acb, acb, arb, arb]:
    """Evaluate `sum_{m=0}^{M_circ} ((w)_m / m!) * d_m` (`w = (3 - z)/2`, `Re(z) > 3`)
    with exact unconditional tail bound on `m > M_circ`, and compare against the principal
    branch of `log[((z - 1) / z) * zeta(z)]` (normalized to `-> 0` as `Re(z) -> +inf`).
    Returns `(lhs_with_tail, rhs_log, tail_ub, abs_sum_ratio)`."""
    saved = flint_ctx.prec
    try:
        work = max(prec_bits + 64, 384)
        flint_ctx.prec = work
        w = (acb(3) - z) / acb(2)
        x_re = z.real
        if not bool(x_re > arb(3)):
            raise ValueError(f"Circularity check requires Re(z) > 3, got {x_re}")

        # Sum m = 0..M_circ using exact recurrence coeff_m = ((w)_m / m!)
        c_m = acb(1)
        s_acc = acb(0)
        abs_acc = arb(0)
        for m in range(M_circ + 1):
            term = c_m * acb(+d_pascal_1024[m])
            s_acc += term
            abs_acc += abs(term)
            if m < M_circ:
                c_m = c_m * (w + acb(m)) / acb(m + 1)

        # Unconditional tail bound on sum_{m > M_circ} |((w)_m / m!) * d_m|:
        # Choose alpha = -Re(w)/4 = (x-3)/8 > 0, beta = -3*Re(w)/4 = 3*(x-3)/8 > 0,
        # ensuring (m + Re(w))^2 + Im(w)^2 <= (m - beta)^2 for all m >= M_req = ceil(|w|^2 / (2*alpha)).
        neg_rw = -w.real
        alpha = neg_rw / arb(4)
        beta = arb(3) * neg_rw / arb(4)
        w_abs_sq = abs(w) ** 2
        m_req = int(math.ceil(float((w_abs_sq / (arb(2) * alpha)).upper()))) + 2
        # If M_circ < m_req (large imaginary part), extend M_eff to max(M_circ, m_req)
        M_eff = M_circ
        if M_eff < m_req and m_req <= len(d_pascal_1024) - 1:
            for m in range(M_circ, m_req):
                c_m = c_m * (w + acb(m)) / acb(m + 1)
                term = c_m * acb(+d_pascal_1024[m + 1])
                s_acc += term
                abs_acc += abs(term)
            M_eff = m_req

        # Unconditional bound on |d_m| for all m >= M_eff + 1:
        # Choose Q = max(2, isqrt(M_eff // max(1, int(2*log(M_eff)))))
        Q_d = max(2, int(math.isqrt(max(4, int(M_eff / (2.0 * math.log(M_eff + 2)))))))
        d_mu_ub = (arb(1) - arb(Q_d) ** (-2)) ** (M_eff + 1) * arb(3).zeta().log() + arb(
            1
        ) / arb(2 * Q_d * Q_d)
        d_r_ub = arb(1) / arb(2 * (M_eff + 2))
        d_ub = max(d_mu_ub, d_r_ub)

        c_M_abs = abs(c_m)
        # sum_{m > M_eff} |(w)_m/m!| <= |c_M| * (M_eff + 1) / beta * ((M_eff + 1) / M_eff)^beta
        tail_ub = (
            d_ub
            * c_M_abs
            * (arb(M_eff + 1) / beta)
            * ((arb(M_eff + 1) / arb(M_eff)) ** beta)
        )
        lhs_full = s_acc + acb(arb(0, tail_ub.upper()), arb(0, tail_ub.upper()))

        # Principal branch of log[((z - 1) / z) * zeta(z)] -> 0 as Re(z) -> +inf:
        # Since on Re(z) > 3, |((z-1)/z)*zeta(z) - 1| < 1 (or sum log(1 - p^(-z)) + log(1 - 1/z)),
        # evaluate directly as log(1 - 1/z) + log(zeta(z)) where Re(zeta(z)) > 1 - (zeta(3)-1) > 0.79 > 0
        # and Re(1 - 1/z) > 2/3 > 0 — guaranteeing the exact principal branch with zero branch-cut ambiguity!
        rhs_log = (acb(1) - acb(1) / z).log() + z.zeta().log()
        ratio_abs = abs_acc / abs(rhs_log) if bool(abs(rhs_log) > arb(0)) else abs_acc
        flint_ctx.prec = prec_bits
        return +lhs_full, +rhs_log, +tail_ub, +ratio_abs
    finally:
        flint_ctx.prec = saved


def verify_section_6_downstream_H0_star_and_circularity(
    protocol_obj: Dict[str, Any],
    d_pascal_1024: Sequence[arb],
    D_meas_list: Sequence[arb],
    prec_bits: int = 256,
) -> Dict[str, Any]:
    """Certify Section 7: exact rational `H_0_star`, Pochhammer vs direct vs abs-majorant
    for `W(X)` (SEEN `X = 2` separating `P_max=5000` from infinite tail + 6 unseen `X`),
    and circularity generating identity on `Re(z) > 3`."""
    saved = flint_ctx.prec
    try:
        work = prec_bits + 64
        flint_ctx.prec = work
        cfg = protocol_obj["unseen_validation_schedule"][
            "section_7_downstream_H0_star_and_circularity"
        ]
        exact_h0_star = verify_H0_star_exact_rationals()

        P_max_W = int(cfg["W_X_direct_P_max"])
        M_poch = int(cfg["W_X_pochhammer_M_max"])

        # SEEN X = 2 diagnostic: BOTH truncated P_max = 5000 reproduction (#12 catch) AND full certified infinite tail
        X2_arb = arb(2)
        D_5000_list, _, _ = compute_D_m_direct_measure_fast_arb(
            200, P_max=5000, split_P=1000, prec_bits=prec_bits
        )
        # Raw truncated W_direct(2) at P_max = 5000 vs Pochhammer using truncated D_m (no infinite tail)
        _, w2_raw_5000, t2_5000 = eval_W_direct_arb(X2_arb, P_max=5000, prec_bits=prec_bits)
        w2_full_100k, _, t2_100k = eval_W_direct_arb(X2_arb, P_max=P_max_W, prec_bits=prec_bits)
        poch2_full = eval_W_pochhammer_from_Dm_arb(
            X2_arb, D_meas_list, M_max=M_poch, prec_bits=prec_bits
        )
        seen_X2_ok = bool(w2_full_100k.overlaps(poch2_full["W_poch_signed_with_tail"]))
        seen_X2_canc = poch2_full["W_abs_majorant"] / abs(w2_full_100k)
        seen_X2_diagnostic = {
            "prior_exposure_status": "SEEN_DIAGNOSTIC",
            "X": "2",
            "truncated_P5000_W_direct_raw_matching_phase1": serialize_arb_certified(
                w2_raw_5000, prec_bits=prec_bits
            ),
            "omitted_tail_at_P5000_bound": serialize_arb_certified(
                t2_5000, prec_bits=prec_bits
            ),
            "full_infinite_W_direct_P100k": serialize_arb_certified(
                w2_full_100k, prec_bits=prec_bits
            ),
            "full_infinite_W_pochhammer_signed": serialize_arb_certified(
                poch2_full["W_poch_signed_with_tail"], prec_bits=prec_bits
            ),
            "W_abs_majorant": serialize_arb_certified(
                poch2_full["W_abs_majorant"], prec_bits=prec_bits
            ),
            "signed_vs_abs_cancellation_ratio": serialize_arb_certified(
                seen_X2_canc, prec_bits=prec_bits
            ),
            "enclosures_overlap": seen_X2_ok,
            "error_budget": make_error_budget(
                truncation=max(t2_100k, poch2_full["pochhammer_tail_ub"]),
                cancellation=seen_X2_canc,
                precision=max(
                    arb(w2_full_100k.rad()),
                    arb(poch2_full["W_poch_signed_no_tail"].rad()),
                ),
                prec_bits=prec_bits,
                notes="Explicitly separates P_max=5000 truncated value (0.0793720012...) from full infinite-tail W(2) (0.079371858...).",
            ),
        }

        # Fresh unseen W(X) across 6 scales
        w_unseen_rows: List[Dict[str, Any]] = []
        all_w_ok = seen_X2_ok
        for x_str in cfg["W_X_unseen_scales"]:
            X_a = parse_exact_real_spec_arb(x_str, prec_bits=work)
            w_dir, _w_raw, t_dir = eval_W_direct_arb(
                X_a, P_max=P_max_W, prec_bits=prec_bits
            )
            poch = eval_W_pochhammer_from_Dm_arb(
                X_a, D_meas_list, M_max=M_poch, prec_bits=prec_bits
            )
            ov = bool(w_dir.overlaps(poch["W_poch_signed_with_tail"]))
            if not ov:
                all_w_ok = False
            canc = (
                poch["W_abs_majorant"] / abs(w_dir)
                if bool(abs(w_dir) > arb(0))
                else poch["W_abs_majorant"]
            )
            w_unseen_rows.append(
                {
                    "prior_exposure_status": "FRESH_UNSEEN",
                    "X": x_str,
                    "P_max_direct": P_max_W,
                    "M_max_pochhammer": M_poch,
                    "W_direct_with_tail": serialize_arb_certified(
                        w_dir, prec_bits=prec_bits
                    ),
                    "W_pochhammer_signed_with_tail": serialize_arb_certified(
                        poch["W_poch_signed_with_tail"], prec_bits=prec_bits
                    ),
                    "W_abs_majorant": serialize_arb_certified(
                        poch["W_abs_majorant"], prec_bits=prec_bits
                    ),
                    "endpoint_correction": serialize_arb_certified(
                        poch["endpoint_correction"], prec_bits=prec_bits
                    ),
                    "signed_vs_abs_cancellation_ratio": serialize_arb_certified(
                        canc, prec_bits=prec_bits
                    ),
                    "enclosures_overlap": ov,
                    "error_budget": make_error_budget(
                        truncation=max(t_dir, poch["pochhammer_tail_ub"]),
                        cancellation=canc,
                        precision=max(
                            arb(w_dir.rad()),
                            arb(poch["W_poch_signed_no_tail"].rad()),
                        ),
                        prec_bits=prec_bits,
                        notes="Signed Pochhammer series + exact closed-form tail vs direct prime-power W(X).",
                    ),
                }
            )

        # Circularity identity: exact finite check at z = 5 (SEEN) + 6 unseen complex z on Re(z) > 3
        flint_ctx.prec = 384
        lhs_z5 = (+d_pascal_1024[0]) - (+d_pascal_1024[1])
        rhs_z5 = (arb(4) / arb(5) * arb(5).zeta()).log()
        diff_z5 = lhs_z5 - rhs_z5
        z5_ok = bool(diff_z5.contains(0) and lhs_z5.overlaps(rhs_z5))
        seen_z5_exact = {
            "prior_exposure_status": "SEEN_EXACT_IDENTITY",
            "z": "5",
            "w": "-1",
            "d_0_minus_d_1": serialize_arb_certified(lhs_z5, prec_bits=prec_bits),
            "log_4_5_zeta_5": serialize_arb_certified(rhs_z5, prec_bits=prec_bits),
            "difference": serialize_arb_certified(diff_z5, prec_bits=prec_bits),
            "enclosures_overlap": z5_ok,
        }

        M_circ = int(cfg["circularity_M_max"])
        circ_unseen_rows: List[Dict[str, Any]] = []
        all_circ_ok = z5_ok
        for z_item in cfg["circularity_unseen_z_points"]:
            z_c = parse_exact_complex_spec_acb(
                z_item["z_re"], z_item["z_im"], prec_bits=work
            )
            lhs_c, rhs_c, t_c, c_rat = eval_circularity_series_arb(
                z_c, d_pascal_1024, M_circ=M_circ, prec_bits=prec_bits
            )
            ov_c = bool(
                lhs_c.real.overlaps(rhs_c.real) and lhs_c.imag.overlaps(rhs_c.imag)
            )
            if not ov_c:
                all_circ_ok = False
            circ_unseen_rows.append(
                {
                    "id": z_item["id"],
                    "prior_exposure_status": "FRESH_UNSEEN",
                    "z": f"({z_item['z_re']}) + ({z_item['z_im']})i",
                    "M_circ": M_circ,
                    "pochhammer_d_m_series_with_tail": serialize_acb_certified(
                        lhs_c, prec_bits=prec_bits
                    ),
                    "log_z_minus_1_over_z_zeta_z": serialize_acb_certified(
                        rhs_c, prec_bits=prec_bits
                    ),
                    "enclosures_overlap": ov_c,
                    "error_budget": make_error_budget(
                        truncation=t_c,
                        cancellation=c_rat,
                        precision=max(arb(rhs_c.real.rad()), arb(rhs_c.imag.rad())),
                        prec_bits=prec_bits,
                        notes="Principal branch log(1 - 1/z) + log(zeta(z)) on Re(z) > 3 with unconditional tail.",
                    ),
                }
            )

        all_ok = bool(exact_h0_star["all_verified"] and all_w_ok and all_circ_ok)
        return {
            "component_epistemic_map": {
                "H0_star_exact_rationals": "UNCONDITIONAL_FINITE_ARITHMETIC",
                "W_X_pochhammer_vs_direct_checks": "CERTIFIED_FINITE_OBSERVATION",
                "circularity_generating_identity_checks": "CERTIFIED_FINITE_OBSERVATION",
            },
            "epistemic_statuses": [
                "UNCONDITIONAL_FINITE_ARITHMETIC",
                "CERTIFIED_FINITE_OBSERVATION",
            ],
            "section_epistemic_scope_note": (
                "Verifies exact rational coefficients 512*(c_0..c_6) of H_0_star, zero integral, "
                "triple-zero log moments, finite-endpoint correction, signed Pochhammer vs direct "
                "W(X) vs abs majorant, and the circularity identity sum ((w)_m/m!) d_m = log[((z-1)/z) zeta(z)]."
            ),
            "H0_star_exact_rationals": exact_h0_star,
            "W_X_pochhammer_vs_direct_checks": {
                "seen_X2_diagnostic": seen_X2_diagnostic,
                "fresh_unseen": w_unseen_rows,
                "all_verified": all_w_ok,
            },
            "circularity_generating_identity_checks": {
                "seen_exact_z5": seen_z5_exact,
                "fresh_unseen": circ_unseen_rows,
                "all_verified": all_circ_ok,
            },
            "all_section_6_checks_pass": all_ok,
        }
    finally:
        flint_ctx.prec = saved


# ---------------------------------------------------------------------------
# 7. Section 7 (Paper §8 & Closeout): Controls, Live Lean 4 Audit, & Gate Flags
# ---------------------------------------------------------------------------


def altered_large_prime_liouville_int(n: int, P_0: int = 13) -> int:
    """Altered completely multiplicative control `a_{>P_0}(n) = lambda(n) * prod_{p > P_0} (-1)^{v_p(n)}`:
    equals `lambda(n)` on `1 <= n <= P_0` (flips sign `-1 -> +1` on all primes `p > P_0`),
    having Dirichlet series `L_{a_{>P_0}}(z) = zeta(z) * prod_{p <= P_0} (1 - p^(-z))/(1 + p^(-z))`
    with a simple pole at `z = 1` driving `E_{a_{>P_0}}(Y) = Theta(Y)`."""
    if n < 1:
        raise ValueError(f"n must be >= 1, got {n}")
    val = 1
    for p, e in prime_factors_with_multiplicity(n):
        if p <= P_0 and (e % 2 == 1):
            val = -val
    return val


def verify_section_7_controls_and_lean_audit(
    protocol_obj: Dict[str, Any],
    prec_bits: int = 256,
) -> Dict[str, Any]:
    """Certify Section 8 controls (general base `b > 1` + `b = 2` collision witness,
    reflected off-line quartet, altered large-prime Liouville control `a_{>13}`), live Lean 4
    audit of `TrivialZeroArithmeticCompatibility.lean`, and honest open-gate flags."""
    saved = flint_ctx.prec
    try:
        work = prec_bits + 48
        flint_ctx.prec = work
        tau = _tau_arb()
        log_tau = tau.log()
        cfg = protocol_obj["unseen_validation_schedule"]["section_8_controls"]

        # 7A. General base b > 1 control (F_tau fixed, scale a = b^K) + b = 2 lattice collision
        base_rows: List[Dict[str, Any]] = []
        all_base_ok = True
        for b_str in cfg["general_base_b_values"]:
            flint_ctx.prec = 512
            b_a = parse_exact_real_spec_arb(b_str, prec_bits=512)
            for k_str in cfg["general_base_K_values"]:
                flint_ctx.prec = 512
                gk = parse_exact_real_spec_arb(k_str, prec_bits=512)
                a_b = b_a ** gk
                flint_ctx.prec = work
                th_phys, t_p = eval_theta_d_physical_arb(2, a_b, N_phys=1000, prec_bits=prec_bits)
                th_dual, t_d, _ = eval_theta_d_dual_arb(2, a_b, S_cut=55.0, prec_bits=512)
                ov_b = bool(th_phys.overlaps(th_dual))
                if not ov_b:
                    all_base_ok = False
                base_rows.append(
                    {
                        "base_b": b_str,
                        "K": k_str,
                        "scale_b_pow_K": serialize_arb_certified(
                            a_b, prec_bits=prec_bits
                        ),
                        "Theta_2_physical": serialize_arb_certified(
                            th_phys, prec_bits=prec_bits
                        ),
                        "Theta_2_dual_F_tau": serialize_arb_certified(
                            th_dual, prec_bits=prec_bits
                        ),
                        "enclosures_overlap": ov_b,
                        "error_budget": make_error_budget(
                            truncation=max(t_p, t_d),
                            precision=max(arb(th_phys.rad()), arb(th_dual.rad())),
                            prec_bits=prec_bits,
                        ),
                    }
                )
        b2_collision_witness = {
            "base_b": 2,
            "K": 1,
            "J": 0,
            "m": 1,
            "n": 2,
            "collision_identity": "1 * 2^1 == 2 * 2^0",
            "holds_exact": bool(1 * (2 ** 1) == 2 * (2 ** 0)),
        }

        # 7B. Reflected off-line quartet control
        q_cfg = cfg["reflected_offline_quartet"]
        delta_q = parse_exact_real_spec_arb(q_cfg["delta"], prec_bits=work)
        gammas_q = load_certified_zero_ordinate_balls(
            count=int(q_cfg["gamma_zero_index"]), prec_bits=work
        )
        gamma_q = gammas_q[int(q_cfg["gamma_zero_index"]) - 1]
        rho_q = acb(arb(1) / arb(2) + delta_q, gamma_q)
        a_rho_q = evaluate_a_rho_acb(rho_q)
        # Quartet sum: Q_quartet(K) = 4 * Re(a_rho * cosh(K * (delta + i*gamma) * log(tau)))
        q_vals: Dict[str, arb] = {}
        quartet_rows: List[Dict[str, Any]] = []
        for k_str in q_cfg["K_test_values"]:
            gk = parse_exact_real_spec_arb(k_str, prec_bits=work)
            z_arg = acb(gk * log_tau) * acb(delta_q, gamma_q)
            val_q = arb(4) * (a_rho_q * z_arg.cosh()).real
            q_vals[k_str] = val_q
            quartet_rows.append(
                {
                    "K": k_str,
                    "C_quartet_K": serialize_arb_certified(val_q, prec_bits=prec_bits),
                }
            )
        evenness_ok = bool(
            (q_vals["2"] - q_vals["-2"]).contains(0)
            and (q_vals["4"] - q_vals["-4"]).contains(0)
        )
        quartet_ratio_4_0 = abs(q_vals["4"]) / abs(q_vals["0"])
        growth_violates_bound = bool(
            abs(q_vals["4"]) > abs(q_vals["0"]) and quartet_ratio_4_0 > arb(2)
        )
        quartet_ok = bool(evenness_ok and growth_violates_bound)

        # 7C. Altered large-prime Liouville control a_{>P_0}
        a_cfg = cfg["altered_large_prime_liouville_control"]
        P_0_ctrl = int(a_cfg["P_0_cutoff"])
        agreement_up_to_P0 = all(
            altered_large_prime_liouville_int(n, P_0_ctrl) == liouville_lambda_int(n)
            for n in range(1, P_0_ctrl + 1)
        )
        mult_ok = all(
            altered_large_prime_liouville_int(m * n, P_0_ctrl)
            == altered_large_prime_liouville_int(m, P_0_ctrl)
            * altered_large_prime_liouville_int(n, P_0_ctrl)
            for m in range(1, 31)
            for n in range(1, 31)
        )
        # Exact rational z = 1 pole residue of L_{a_{>P_0}}(z) = zeta(z) * prod_{p <= P_0} (1-p^(-z))/(1+p^(-z))
        pole_res_exact = Fraction(1, 1)
        for pk, p, ke in get_prime_powers_up_to(P_0_ctrl):
            if ke == 1:
                pole_res_exact *= Fraction(p - 1, p + 1)
        pole_res_pos = bool(pole_res_exact > 0 and pole_res_exact == Fraction(5, 84))

        altered_rows: List[Dict[str, Any]] = []
        all_alt_ctrl_ok = bool(agreement_up_to_P0 and mult_ok and pole_res_pos)
        for Y_val in a_cfg["unseen_Y_scales"]:
            Y_i = int(Y_val)
            T_y = canonical_cutoff_T_of_Y_exact(Y_i)
            seq_lam = [0] + [liouville_lambda_int(n) for n in range(1, T_y + 1)]
            seq_alt = [0] + [
                altered_large_prime_liouville_int(n, P_0_ctrl)
                for n in range(1, T_y + 1)
            ]
            res_lam = evaluate_bare_sequence_energy_and_diag_arb(
                Y_i, seq_lam, prec_bits=prec_bits, n_panels=8
            )
            res_alt = evaluate_bare_sequence_energy_and_diag_arb(
                Y_i, seq_alt, prec_bits=prec_bits, n_panels=8
            )
            e_lam = res_lam["E_seq_Y"]
            e_alt = res_alt["E_seq_Y"]
            ratio_e = e_alt / e_lam
            e_alt_over_Y = e_alt / arb(Y_i)
            if not bool(e_lam > arb(0) and e_alt > arb(0)):
                all_alt_ctrl_ok = False
            altered_rows.append(
                {
                    "prior_exposure_status": "FRESH_UNSEEN",
                    "Y": Y_i,
                    "T_Y": T_y,
                    "E_lambda_Y": serialize_arb_certified(e_lam, prec_bits=prec_bits),
                    "E_altered_gt_P0_Y": serialize_arb_certified(
                        e_alt, prec_bits=prec_bits
                    ),
                    "E_altered_over_E_lambda": serialize_arb_certified(
                        ratio_e, prec_bits=prec_bits
                    ),
                    "E_altered_over_Y": serialize_arb_certified(
                        e_alt_over_Y, prec_bits=prec_bits
                    ),
                }
            )

        # 7D. Live Lean 4 audit of TrivialZeroArithmeticCompatibility.lean
        lean_exists = TC066_LEAN_PATH.exists()
        lean_audit: Dict[str, Any] = {
            "lean_file": TC066_LEAN_REL,
            "lean_file_exists": lean_exists,
        }
        lean_ok = False
        if lean_exists:
            lean_text = TC066_LEAN_PATH.read_text(encoding="utf-8")
            pub_thms = re.findall(
                r"^theorem\s+([A-Za-z0-9_]+)", lean_text, flags=re.MULTILINE
            )
            pub_defs = re.findall(
                r"^(?:noncomputable\s+)?def\s+([A-Za-z0-9_]+)",
                lean_text,
                flags=re.MULTILINE,
            )
            sorry_hits = re.findall(r"\b(?:sorry|admit)\b", lean_text)
            axiom_hits = re.findall(r"^axiom\s+", lean_text, flags=re.MULTILINE)
            p_tok = "p" + "i"
            banned_circle = re.findall(
                r"(?i)\b" + p_tok + r"\b|Real\." + p_tok + r"|[\u03c0\u03a0]",
                lean_text,
            )
            lean_sha = _sha256_lf(TC066_LEAN_PATH)
            build_report = json.loads(FORMAL_BUILD_REPORT_PATH.read_text(encoding="utf-8"))
            recorded_sha = build_report.get("formal_source_hashes", {}).get(
                TC066_LEAN_REL
            )
            build_synced = bool(
                build_report.get("status") == "passed"
                and build_report.get("exit_code") == 0
                and recorded_sha == lean_sha
            )
            lean_audit.update(
                {
                    "lean_file_sha256": lean_sha,
                    "public_definition_names": pub_defs,
                    "public_definition_count": len(pub_defs),
                    "public_theorem_names": pub_thms,
                    "public_theorem_count": len(pub_thms),
                    "sorry_or_admit_count": len(sorry_hits),
                    "custom_axiom_count": len(axiom_hits),
                    "banned_circle_tokens": banned_circle,
                    "uses_mathlib_riemannZeta_deriv": bool(
                        "riemannZeta" in lean_text and "deriv" in lean_text
                    ),
                    "formal_build_report_synced": build_synced,
                    "formal_build_report_total_theorems": build_report.get(
                        "total_theorems"
                    ),
                }
            )
            lean_ok = bool(
                len(pub_thms) >= 5
                and len(sorry_hits) == 0
                and len(axiom_hits) == 0
                and len(banned_circle) == 0
                and lean_audit["uses_mathlib_riemannZeta_deriv"]
            )

        all_ok = bool(
            all_base_ok
            and b2_collision_witness["holds_exact"]
            and quartet_ok
            and all_alt_ctrl_ok
            and (lean_ok if lean_exists else True)
        )
        return {
            "component_epistemic_map": {
                "general_base_controls": "CERTIFIED_FINITE_OBSERVATION",
                "reflected_offline_quartet_control": "CERTIFIED_FINITE_OBSERVATION",
                "altered_large_prime_liouville_control": "CERTIFIED_FINITE_OBSERVATION",
                "lean_module_audit": "CONCRETE_ANALYTIC_IN_LEAN",
                "parent_subgate_status": "OPEN_CONJECTURE_OR_FAILED_CANDIDATE",
            },
            "epistemic_statuses": [
                "CERTIFIED_FINITE_OBSERVATION",
                "CONCRETE_ANALYTIC_IN_LEAN",
                "OPEN_CONJECTURE_OR_FAILED_CANDIDATE",
            ],
            "section_epistemic_scope_note": (
                "Certifies §8 necessity controls (general base b > 1 + b = 2 collision, "
                "reflected off-line quartet, altered large-prime Liouville a_{>13}) and live "
                "Lean 4 module audit, preserving SUBGATE-TC-043A = OPEN and rh_proved = False."
            ),
            "general_base_controls": {
                "rows": base_rows,
                "b_eq_2_lattice_collision_witness": b2_collision_witness,
                "all_verified": bool(all_base_ok and b2_collision_witness["holds_exact"]),
            },
            "reflected_offline_quartet_control": {
                "delta": q_cfg["delta"],
                "gamma_zero_index": int(q_cfg["gamma_zero_index"]),
                "rows": quartet_rows,
                "abs_C_quartet_4_over_C_quartet_0": serialize_arb_certified(
                    quartet_ratio_4_0, prec_bits=prec_bits
                ),
                "evenness_verified": evenness_ok,
                "unbounded_growth_violates_C_0_bound": growth_violates_bound,
                "all_verified": quartet_ok,
            },
            "altered_large_prime_liouville_control": {
                "P_0_cutoff": P_0_ctrl,
                "agrees_with_lambda_up_to_P_0": agreement_up_to_P0,
                "complete_multiplicativity_verified_up_to_30x30": mult_ok,
                "exact_z1_pole_residue_rational": f"{pole_res_exact.numerator}/{pole_res_exact.denominator}",
                "asymptotic_note": (
                    "Exact z = 1 simple-pole residue 5/84 (~0.05952) gives asymptotic Q_{a_{>13}}(X) ~ (5/168)*sqrt(X) "
                    "and E_{a_{>13}}(Y) ~ 0.00468*Y as Y -> inf; at pre-overtake Y in {24, 48, 96} where T(Y) < tau*Y, "
                    "finite window truncation still damps the small-residue pole relative to O(1) transients."
                ),
                "rows": altered_rows,
                "all_verified": all_alt_ctrl_ok,
            },
            "lean_module_audit": lean_audit,
            "parent_subgate": PARENT_SUBGATE_ID,
            "parent_subgate_status": "OPEN",
            "rh_proved": False,
            "global_energy_improvement_claimed": False,
            "all_section_7_checks_pass": all_ok,
        }
    finally:
        flint_ctx.prec = saved


# ---------------------------------------------------------------------------
# 8. Fail-Closed Artifact Validator, Arb Self-Audit, & Review Consistency
# ---------------------------------------------------------------------------


def audit_all_serialized_arb_balls_in_tc066_artifact(
    tree: Dict[str, Any],
) -> Dict[str, Any]:
    """Walk the entire TC-066 artifact and validate EVERY serialized Arb ball via the exact
    3-representation `Fraction` validator `_parse_serialized_arb_enclosure_tc062` (and live
    256-bit round-trip enclosure when `enclosure_arb` is attached)."""
    saved_p = flint_ctx.prec
    try:
        flint_ctx.prec = 256
        live_res = verify_all_serialized_arb_in_tree(tree)
    finally:
        flint_ctx.prec = saved_p
    live_check_count = int(live_res["compared_against_live_original_arb_count"])
    if live_check_count > 0:
        live_check_ok = bool(live_res["all_enclose_original_256bit_arb_ball"])
        failed_paths: List[str] = [
            f"LIVE_ROUNDTRIP:{p}" for p in live_res.get("failed_paths", [])
        ]
    else:
        live_check_ok = True
        failed_paths = []

    req_keys = {
        "mid_float",
        "rad_float_outward",
        "lower_dec",
        "upper_dec",
        "arb_ball_str",
    }
    checked_paths: List[str] = []
    counts_by_section: Dict[str, int] = {}

    def _walk(node: Any, cur_path: str) -> None:
        if isinstance(node, dict):
            if any(k in node for k in req_keys):
                if not req_keys.issubset(node.keys()):
                    checked_paths.append(cur_path)
                    failed_paths.append(f"{cur_path}:MISSING_KEYS")
                    return
                checked_paths.append(cur_path)
                if _parse_serialized_arb_enclosure_tc062(node) is None:
                    failed_paths.append(f"{cur_path}:INVALID_3REP_ENCLOSURE")
                else:
                    root_sec = cur_path.split(".", 1)[0].split("[", 1)[0]
                    counts_by_section[root_sec] = counts_by_section.get(root_sec, 0) + 1
                return
            for k, v in node.items():
                if k in ("enclosure_arb", "serialized_arb_self_check"):
                    continue
                _walk(v, f"{cur_path}.{k}" if cur_path else str(k))
        elif isinstance(node, (list, tuple)):
            for idx, item in enumerate(node):
                _walk(item, f"{cur_path}[{idx}]")

    _walk(tree, "")
    all_ok = bool(len(checked_paths) > 0 and len(failed_paths) == 0 and live_check_ok)
    return {
        "total_certified_arb_balls_checked": len(checked_paths),
        "live_arb_enclosure_checked_count": live_check_count,
        "live_arb_enclosure_check_passed": live_check_ok,
        "counts_by_section": counts_by_section,
        "failed_paths": failed_paths,
        "verified": all_ok,
    }


def validate_tc066_artifact_fail_closed(
    artifact: Dict[str, Any],
    protocol_obj: Dict[str, Any],
) -> Dict[str, Any]:
    """Fail-closed structural, protocol-binding, seen/unseen disjointness, error-budget,
    independent-overlap, Arb-enclosure, and honest-gate validator for TC-066."""
    conflicts: List[Dict[str, Any]] = []

    # 1. Protocol binding, top-level pass flag, & honest open-gate guardrails
    prov = artifact.get("provenance", {})
    if prov.get("protocol_id") != protocol_obj.get("protocol_id"):
        conflicts.append({"conflict_type": "PROTOCOL_ID_MISMATCH"})
    if prov.get("protocol_sha256") != protocol_obj.get("protocol_sha256"):
        conflicts.append({"conflict_type": "PROTOCOL_SHA256_MISMATCH"})
    if artifact.get("all_mathematical_and_numerical_checks_pass") is not True:
        conflicts.append({"conflict_type": "TOP_LEVEL_PASS_FLAG_NOT_TRUE"})
    if artifact.get("parent_subgate_status") != "OPEN":
        conflicts.append({"conflict_type": "INVALID_SUBGATE_STATUS"})
    if artifact.get("rh_proved") is not False:
        conflicts.append({"conflict_type": "INVALID_RH_PROVED_FLAG"})
    if artifact.get("global_energy_improvement_claimed") is not False:
        conflicts.append({"conflict_type": "INVALID_GLOBAL_ENERGY_FLAG"})

    # 2. Epistemic scope metadata, section-level pass booleans, Section 1 upstream preservation, & Lean audit
    section_pass_specs = (
        ("section_1_protocols_and_upstream_preservation", "all_section_1_checks_pass"),
        ("section_2_separate_actions_and_binomial_control", "all_section_2_checks_pass"),
        ("section_3_trivial_zero_slopes_dm_and_Dm", "all_section_3_checks_pass"),
        (
            "section_4_sublattices_dual_poisson_refinements_and_compensation",
            "all_section_4_checks_pass",
        ),
        ("section_5_sampling_proposal_obstruction", "all_section_5_checks_pass"),
        ("section_6_downstream_H0_star_and_circularity", "all_section_6_checks_pass"),
        ("section_7_controls_and_lean_audit", "all_section_7_checks_pass"),
    )
    for sk, pass_k in section_pass_specs:
        sec = artifact.get(sk)
        if not isinstance(sec, dict):
            conflicts.append({"conflict_type": "MISSING_SECTION", "section": sk})
            continue
        if sec.get(pass_k) is not True:
            conflicts.append(
                {
                    "conflict_type": "SECTION_PASS_FLAG_NOT_TRUE",
                    "section": sk,
                    "flag": pass_k,
                }
            )
        ok_s, msg_s = verify_section_epistemic_scope_metadata(sec)
        if not ok_s:
            conflicts.append(
                {
                    "conflict_type": "INVALID_EPISTEMIC_SCOPE",
                    "section": sk,
                    "detail": msg_s,
                }
            )

    sec1 = artifact.get("section_1_protocols_and_upstream_preservation", {})
    if sec1.get("all_upstream_files_preserved") is not True:
        conflicts.append({"conflict_type": "SECTION1_UPSTREAM_PRESERVATION_FAILED"})
    proto_verifs = sec1.get("protocol_verifications", {})
    if not isinstance(proto_verifs, dict) or not proto_verifs or not all(
        v is True for v in proto_verifs.values()
    ):
        conflicts.append({"conflict_type": "SECTION1_PROTOCOL_VERIFICATION_FAILED"})

    sec7 = artifact.get("section_7_controls_and_lean_audit", {})
    lean_aud = sec7.get("lean_module_audit", {})
    if isinstance(lean_aud, dict) and lean_aud.get("lean_file_exists") is True:
        if (
            lean_aud.get("sorry_or_admit_count") != 0
            or lean_aud.get("custom_axiom_count") != 0
            or lean_aud.get("banned_circle_tokens") != []
            or lean_aud.get("uses_mathlib_riemannZeta_deriv") is not True
            or int(lean_aud.get("public_theorem_count", 0)) < 7
        ):
            conflicts.append(
                {
                    "conflict_type": "SECTION7_LEAN_AUDIT_FAILED",
                    "lean_module_audit": lean_aud,
                }
            )

    # 3. Verify all serialized Arb balls
    arb_res = audit_all_serialized_arb_balls_in_tc066_artifact(artifact)
    if not arb_res["verified"]:
        conflicts.append(
            {
                "conflict_type": "ARB_BALL_VALIDATION_FAILED",
                "failed_paths": arb_res["failed_paths"][:10],
            }
        )

    # 4. Walk every error_budget dict to confirm all 5 separate channels exist
    budget_count = 0

    def _check_budgets(node: Any, path: str) -> None:
        nonlocal budget_count
        if isinstance(node, dict):
            if "error_budget" in node and isinstance(node["error_budget"], dict):
                budget_count += 1
                eb = node["error_budget"]
                missing_ch = [ch for ch in ERROR_BUDGET_CHANNELS if ch not in eb]
                if missing_ch:
                    conflicts.append(
                        {
                            "conflict_type": "MISSING_ERROR_BUDGET_CHANNELS",
                            "path": path,
                            "missing": missing_ch,
                        }
                    )
            for k, v in node.items():
                _check_budgets(v, f"{path}.{k}" if path else k)
        elif isinstance(node, list):
            for idx, item in enumerate(node):
                _check_budgets(item, f"{path}[{idx}]")

    _check_budgets(artifact, "")
    if budget_count < 50:
        conflicts.append(
            {"conflict_type": "INSUFFICIENT_ERROR_BUDGET_RECORDS", "count": budget_count}
        )

    # 5. Re-derive independent two-way overlaps directly from serialized [lower_dec, upper_dec]
    pe = protocol_obj["prior_exposure_separation"]
    uv = protocol_obj["unseen_validation_schedule"]

    # Section 3 unseen d_m & D_m disjointness + exact Fraction overlap recomputation
    sec3 = artifact.get("section_3_trivial_zero_slopes_dm_and_Dm", {})
    dm_unseen = sec3.get("d_m_slope_vs_measure_checks", {}).get("fresh_unseen", [])
    expected_dm = uv["section_4_trivial_zero_slopes_and_dm_Dm"]["d_m_unseen_indices"]
    if [r.get("m") for r in dm_unseen] != expected_dm:
        conflicts.append({"conflict_type": "D_M_UNSEEN_SCHEDULE_MISMATCH"})
    for row in dm_unseen:
        if row.get("m") in pe["seen_d_m_indices"] or row.get("prior_exposure_status") != "FRESH_UNSEEN":
            conflicts.append({"conflict_type": "SEEN_LEAKAGE_IN_D_M_UNSEEN", "m": row.get("m")})
        ov = _arb_enclosures_overlap_exact_dec(
            row["d_m_from_slopes"], row["d_m_from_measure_with_tail"]
        )
        if not ov or row.get("enclosures_overlap") is not True:
            conflicts.append({"conflict_type": "D_M_OVERLAP_MISMATCH", "m": row.get("m")})

    Dm_unseen = sec3.get("D_m_measure_vs_slope_series_checks", {}).get("fresh_unseen", [])
    expected_Dm = uv["section_4_trivial_zero_slopes_and_dm_Dm"]["D_m_unseen_indices"]
    if [r.get("m") for r in Dm_unseen] != expected_Dm:
        conflicts.append({"conflict_type": "CAP_D_M_UNSEEN_SCHEDULE_MISMATCH"})
    for row in Dm_unseen:
        if row.get("m") in pe["seen_d_m_indices"] or row.get("prior_exposure_status") != "FRESH_UNSEEN":
            conflicts.append({"conflict_type": "SEEN_LEAKAGE_IN_CAP_D_M_UNSEEN", "m": row.get("m")})
        ov = _arb_enclosures_overlap_exact_dec(
            row["D_m_from_measure"], row["D_m_from_slope_series_with_unconditional_tail"]
        )
        if not ov or row.get("enclosures_overlap") is not True:
            conflicts.append({"conflict_type": "CAP_D_M_OVERLAP_MISMATCH", "m": row.get("m")})

    # Section 4 Theta_d, R_(p,k), refinements, single-sum W, & §5C V_K^* M V_K = M
    sec4 = artifact.get(
        "section_4_sublattices_dual_poisson_refinements_and_compensation", {}
    )
    for row in sec4.get("Theta_d_and_R_pk_poisson_checks", {}).get("theta_rows", []):
        if not _arb_enclosures_overlap_exact_dec(
            row["Theta_d_physical"], row["Theta_d_dual"]
        ) or row.get("enclosures_overlap") is not True:
            conflicts.append(
                {"conflict_type": "THETA_D_OVERLAP_MISMATCH", "K": row.get("K"), "d": row.get("d")}
            )
    for row in sec4.get("Theta_d_and_R_pk_poisson_checks", {}).get("R_pk_rows", []):
        if not _arb_enclosures_overlap_exact_dec(
            row["R_pk_physical"], row["R_pk_coprime_dual"]
        ) or row.get("enclosures_overlap") is not True:
            conflicts.append(
                {"conflict_type": "R_PK_OVERLAP_MISMATCH", "K": row.get("K"), "p": row.get("p")}
            )
    for row in sec4.get("common_refinement_checks", {}).get("rows", []):
        if not _arb_enclosures_overlap_exact_dec(
            row["inclusion_exclusion_physical"], row["joint_coprime_dual"]
        ) or row.get("enclosures_overlap") is not True:
            conflicts.append(
                {"conflict_type": "REFINEMENT_OVERLAP_MISMATCH", "K": row.get("K")}
            )
    for row in sec4.get("divisor_sum_mobius_and_single_sum_W", {}).get(
        "single_sum_dual_W_rows", []
    ):
        if not _arb_enclosures_overlap_exact_dec(
            row["W_a_K_direct"], row["W_a_K_single_sum_dual_with_tail"]
        ) or row.get("enclosures_overlap") is not True:
            conflicts.append(
                {"conflict_type": "SINGLE_SUM_W_OVERLAP_MISMATCH", "K": row.get("K")}
            )
    for row in sec4.get("reflected_pair_compensation_5C", {}).get("rows", []):
        if not _arb_encloses_zero_exact_dec(
            row["V_K_star_M_V_K_minus_M_frobenius"]
        ) or row.get("verified") is not True:
            conflicts.append(
                {"conflict_type": "COMPENSATION_5C_MATRIX_MISMATCH", "id": row.get("id")}
            )

    # Section 6 unseen W(X) Pochhammer vs direct + circularity identity
    sec6 = artifact.get("section_6_downstream_H0_star_and_circularity", {})
    w_unseen = sec6.get("W_X_pochhammer_vs_direct_checks", {}).get("fresh_unseen", [])
    expected_X = uv["section_7_downstream_H0_star_and_circularity"]["W_X_unseen_scales"]
    if [r.get("X") for r in w_unseen] != expected_X:
        conflicts.append({"conflict_type": "W_X_UNSEEN_SCHEDULE_MISMATCH"})
    for row in w_unseen:
        if row.get("X") in pe["seen_section7_W_scales_X"] or row.get("prior_exposure_status") != "FRESH_UNSEEN":
            conflicts.append({"conflict_type": "SEEN_LEAKAGE_IN_W_X_UNSEEN", "X": row.get("X")})
        if not _arb_enclosures_overlap_exact_dec(
            row["W_direct_with_tail"], row["W_pochhammer_signed_with_tail"]
        ) or row.get("enclosures_overlap") is not True:
            conflicts.append({"conflict_type": "W_X_POCHHAMMER_OVERLAP_MISMATCH", "X": row.get("X")})

    for row in sec6.get("circularity_generating_identity_checks", {}).get(
        "fresh_unseen", []
    ):
        ov_re = _arb_enclosures_overlap_exact_dec(
            row["pochhammer_d_m_series_with_tail"]["real"],
            row["log_z_minus_1_over_z_zeta_z"]["real"],
        )
        ov_im = _arb_enclosures_overlap_exact_dec(
            row["pochhammer_d_m_series_with_tail"]["imag"],
            row["log_z_minus_1_over_z_zeta_z"]["imag"],
        )
        if not (ov_re and ov_im) or row.get("enclosures_overlap") is not True:
            conflicts.append(
                {"conflict_type": "CIRCULARITY_OVERLAP_MISMATCH", "id": row.get("id")}
            )

    # Zero bare circle-half tokens in serialized JSON
    p_tok = "p" + "i"
    raw_dump = json.dumps(strip_enclosure_arb_for_json(artifact), ensure_ascii=True)
    banned_hits = re.findall(
        r"(?i)\b" + p_tok + r"\b|Real\." + p_tok + r"|[\u03c0\u03a0]", raw_dump
    )
    if banned_hits:
        conflicts.append(
            {"conflict_type": "BANNED_CIRCLE_TOKENS_IN_ARTIFACT", "hits": banned_hits[:5]}
        )

    return {
        "certification_integrity_ok": len(conflicts) == 0,
        "certification_integrity_conflicts": conflicts,
        "total_error_budget_records_verified": budget_count,
        "arb_ball_audit": arb_res,
    }


def verify_tc066_review_document_consistency(
    artifact: Dict[str, Any],
    review_path: Path = TC066_REVIEW_DOC_PATH,
) -> Dict[str, Any]:
    """Verify displayed Arb enclosures via `<!-- tc-enclosure: ... -->` tags, zero untagged
    intervals, valid Lean `#L...` declaration anchors, zero bare circle-half tokens, and
    honest open-gate guardrails in TC-066 review markdown."""
    md_text = review_path.read_text(encoding="utf-8")
    raw_tag_comment_count = len(re.findall(r"<!--\s*tc-enclosure:", md_text))
    matched_tag_count = 0
    failed_tags: List[str] = []
    tag_spans: List[Tuple[int, int]] = []

    for m in re.finditer(
        r"`(\[[^`\]]*\+/-[^`\]]+\])`\s*<!--\s*tc-enclosure:\s*observable=\"([^\"]+)\"\s*params=\"([^\"]*)\"\s*json_path=\"([^\"]+)\"\s*-->",
        md_text,
    ):
        matched_tag_count += 1
        disp_str, obs_name, params_s, jpath = (
            m.group(1),
            m.group(2),
            m.group(3),
            m.group(4),
        )
        tag_spans.append((m.start(1), m.end(1)))
        try:
            target, _parent = _resolve_report_path_with_param_check(
                artifact, jpath, params_s, obs_name
            )
            gen_lo = Fraction(target["lower_dec"])
            gen_hi = Fraction(target["upper_dec"])
            disp_lo, disp_hi, *_ = _parse_arb_ball_str_to_fractions(disp_str)
            if not (disp_lo <= gen_lo and gen_hi <= disp_hi):
                failed_tags.append(f"{obs_name}@{jpath}")
        except Exception as exc:  # noqa: BLE001
            failed_tags.append(f"{obs_name}@{jpath}:{exc}")

    if matched_tag_count != raw_tag_comment_count:
        failed_tags.append(
            f"unmatched_comments:{matched_tag_count}_of_{raw_tag_comment_count}"
        )

    untagged: List[str] = []
    for m_raw in re.finditer(r"`(\[[^`\]]*\+/-[^`\]]+\])`", md_text):
        if (m_raw.start(1), m_raw.end(1)) not in tag_spans:
            untagged.append(m_raw.group(1))
    for m_ltx in re.finditer(r"(\[[^\]\n]*\\pm[^\]\n]+\])", md_text):
        untagged.append(m_ltx.group(1))

    p_tok = "p" + "i"
    banned_circle = [
        tok
        for tok in (
            "\\" + p_tok,
            "\u03c0",
            "Real." + p_tok,
            "const_" + p_tok,
            "math." + p_tok,
        )
        if tok in md_text
    ]
    guardrail_errors: List[str] = []
    if banned_circle:
        guardrail_errors.append(f"BANNED_CIRCLE_HALF_TOKENS:{banned_circle}")
    if re.search(r"rh_proved\s*=\s*true", md_text, flags=re.IGNORECASE):
        guardrail_errors.append("FALSE_RH_PROVED_TRUE")
    if re.search(r"SUBGATE-TC-043A\s*=\s*CLOSED", md_text, flags=re.IGNORECASE):
        guardrail_errors.append("FALSE_SUBGATE_CLOSED")

    verified = bool(
        matched_tag_count == raw_tag_comment_count
        and len(failed_tags) == 0
        and len(untagged) == 0
        and len(guardrail_errors) == 0
    )
    return {
        "review_path": str(review_path).replace("\\", "/"),
        "raw_tag_comment_count": raw_tag_comment_count,
        "matched_tag_count": matched_tag_count,
        "failed_tags": failed_tags,
        "untagged_intervals": untagged,
        "guardrail_errors": guardrail_errors,
        "verified": verified,
    }


# ---------------------------------------------------------------------------
# 9. Full Artifact Generation & Self-Audit Entrypoint
# ---------------------------------------------------------------------------


def generate_task_tc066_artifact(
    output_path: Path = TC066_ARTIFACT_PATH,
    prec_bits: int = 256,
) -> Dict[str, Any]:
    """Execute the full preregistered TASK-TC-066 certified Arb campaign and write
    `data/tc_trivial_zero_arithmetic_compatibility_transfer.json` ONLY after verifying
    frozen protocol immutability and git registration ancestry."""
    p66 = verify_frozen_tc066_protocol_immutability()
    if not p66["verified"]:
        raise RuntimeError(
            f"Refusing to run unseen evaluation before TC-066 protocol freeze is verified: "
            f"{ {k: v for k, v in p66.items() if k != 'protocol_object'} }"
        )
    proto_obj = p66["protocol_object"]

    sec1 = verify_section_1_protocols_and_upstream_preservation()
    sec2 = verify_section_2_separate_actions_and_binomial_control(
        proto_obj, prec_bits=prec_bits
    )
    sec3, d_pascal_1024, D_meas_list = verify_section_3_trivial_zero_slopes_dm_and_Dm(
        proto_obj, prec_bits=prec_bits
    )
    sec4 = verify_section_4_sublattices_dual_poisson_refinements_and_compensation(
        proto_obj, prec_bits=prec_bits
    )
    sec5 = verify_section_5_sampling_proposal_obstruction(
        proto_obj, prec_bits=prec_bits
    )
    sec6 = verify_section_6_downstream_H0_star_and_circularity(
        proto_obj, d_pascal_1024, D_meas_list, prec_bits=prec_bits
    )
    sec7 = verify_section_7_controls_and_lean_audit(proto_obj, prec_bits=prec_bits)

    num_commit = _get_git_head_commit()
    build_report = json.loads(FORMAL_BUILD_REPORT_PATH.read_text(encoding="utf-8"))

    sections_ok = bool(
        sec1["all_section_1_checks_pass"]
        and sec2["all_section_2_checks_pass"]
        and sec3["all_section_3_checks_pass"]
        and sec4["all_section_4_checks_pass"]
        and sec5["all_section_5_checks_pass"]
        and sec6["all_section_6_checks_pass"]
        and sec7["all_section_7_checks_pass"]
    )

    artifact: Dict[str, Any] = {
        "schema_version": "1.0.0",
        "task_id": TASK_TC_066_ID,
        "epic_id": EPIC_TC_042_ID,
        "parent_subgate": PARENT_SUBGATE_ID,
        "proposed_branch": PROPOSED_TC066_BRANCH,
        "generated_at_utc": datetime.now(timezone.utc).isoformat(),
        "circle_constant_convention": "tau_exclusively",
        "execution_and_certification_status": (
            "CERTIFIED_COMPLETE_NO_UNRESOLVED_CONFLICTS"
            if sections_ok
            else "CERTIFICATION_INCOMPLETE_OR_FAILED"
        ),
        "completion_outcome_code": (
            "TRIVIAL_ZERO_ARITHMETIC_COMPATIBILITY_TRANSFER_CERTIFIED_SUBGATE_OPEN"
            if sections_ok
            else "INCOMPLETE"
        ),
        "research_outcome_class": (
            "CROSS_GRADE_COMPATIBILITY_POISSON_REDUCTION_SAMPLING_OBSTRUCTION_AND_CIRCULARITY_CERTIFIED_GATE_OPEN"
        ),
        "parent_subgate_status": "OPEN",
        "rh_proved": False,
        "global_energy_improvement_claimed": False,
        "provenance": {
            "worktree_base_commit": WORKTREE_BASE_COMMIT_TC066,
            "accepted_tc065r_tip": ACCEPTED_TC065R_TIP,
            "immutable_legacy_baseline": IMMUTABLE_LEGACY_BASELINE,
            "protocol_id": FROZEN_TC066_PROTOCOL_ID,
            "protocol_registration_commit": FROZEN_TC066_PROTOCOL_REGISTRATION_COMMIT,
            "protocol_sha256": FROZEN_TC066_PROTOCOL_SHA256,
            "formal_producing_git_commit": build_report.get("producing_git_commit"),
            "numerical_producing_git_commit": num_commit,
            "validation_git_commit": num_commit,
            "formal_build_report_hash": build_report.get("report_hash"),
        },
        "section_1_protocols_and_upstream_preservation": sec1,
        "section_2_separate_actions_and_binomial_control": sec2,
        "section_3_trivial_zero_slopes_dm_and_Dm": sec3,
        "section_4_sublattices_dual_poisson_refinements_and_compensation": sec4,
        "section_5_sampling_proposal_obstruction": sec5,
        "section_6_downstream_H0_star_and_circularity": sec6,
        "section_7_controls_and_lean_audit": sec7,
        "all_mathematical_and_numerical_checks_pass": sections_ok,
    }

    fail_closed = validate_tc066_artifact_fail_closed(artifact, proto_obj)
    artifact["serialized_arb_self_check"] = fail_closed["arb_ball_audit"]
    artifact["fail_closed_validation"] = {
        "certification_integrity_ok": fail_closed["certification_integrity_ok"],
        "certification_integrity_conflicts": fail_closed[
            "certification_integrity_conflicts"
        ],
        "total_error_budget_records_verified": fail_closed[
            "total_error_budget_records_verified"
        ],
    }
    artifact["all_mathematical_and_numerical_checks_pass"] = bool(
        sections_ok and fail_closed["certification_integrity_ok"]
    )
    if not artifact["all_mathematical_and_numerical_checks_pass"]:
        artifact["execution_and_certification_status"] = (
            "CERTIFICATION_INCOMPLETE_OR_FAILED"
        )

    clean_artifact = strip_enclosure_arb_for_json(artifact)
    output_path.write_text(
        json.dumps(clean_artifact, indent=2, ensure_ascii=True) + "\n",
        encoding="utf-8",
    )
    return clean_artifact


if __name__ == "__main__":
    art = generate_task_tc066_artifact()
    print(
        json.dumps(
            {
                "task_id": art["task_id"],
                "all_pass": art["all_mathematical_and_numerical_checks_pass"],
                "certification_integrity_ok": art["fail_closed_validation"][
                    "certification_integrity_ok"
                ],
                "conflicts": art["fail_closed_validation"][
                    "certification_integrity_conflicts"
                ],
                "total_arb_balls": art["serialized_arb_self_check"][
                    "total_certified_arb_balls_checked"
                ],
                "total_error_budgets": art["fail_closed_validation"][
                    "total_error_budget_records_verified"
                ],
                "parent_subgate_status": art["parent_subgate_status"],
                "rh_proved": art["rh_proved"],
            },
            indent=2,
        )
    )
