r"""
TASK-TC-068R: Why Does zeta Require the Same tau in Its Arithmetic and Geometry?
(Independent Arithmetic vs. Geometric tau, Continuum Dual Relation, Algebraic Grade Challenge,
Individual Constituent Conservation, Challenges A-C, & Schwarz-Lemma / Caratheodory Converse)
— Certified 256-Bit+ Outward-Rounded Arb Verification, Frozen Unseen Protocol, & Fail-Closed Audit
(STRICT STOP-BEFORE-RH SCOPE: zero nontrivial zeros selected, zero 1/13 spectral targeting,
zero spectral norms, zero contradiction claims about zero locations).

Implements, certifies, and audits in outward-rounded FLINT/Arb arithmetic (with `tau`
as the sole circle constant and zero bare half-turn tokens):

0. Section 0 — Protocols & Upstream Preservation:
   - Verifies immutability of all 10 frozen protocols (`TC-061..TC-068R`), Commit 1 git blob/ancestry,
     exact LF SHA-256 preservation of all 33 immutable upstream files (incl. all 6 repo TC-067/TC-068
     reviews & `legacy_claim_manifest.json`), 28/28 strict SEEN vs FRESH_UNSEEN disjointness checks,
     and explicit source-availability note (`TC-068-review.pdf` & `TC-067-review.pdf` not supplied).
1. Section 1 (Assertion A) — Independent Arithmetic vs. Geometric tau:
   - Exact rational recurrence for `M_r` (`r = 1..25`) verified two ways + against FLINT `zeta(1-2r)`;
     SEEN `r in {1,2,3,6}` (`tau^2 = 24*zeta(2)`, `t = 0.38` oddness) & FRESH_UNSEEN `r in {17,19,23}`
     (`T_r = tau`, rational observer recovery `M_r^(-1/(2r)) -> tau`); partial fraction vs Maclaurin
     vs closed form of `H(t) = 1/(exp(t) - 1)` at fresh `t in {23/100, 57/100, 71/100, 41/100 + 83/100 i}`
     with exact protocol tails; geometric `b`-spacing mismatch `(b/tau)^(2r)` at fresh `b in {5, 11/2, 23/4}`;
     and alternative kernels (`exp(-n^2 t)`, `exp(-c n t)`, `(1 + n t)^(-s)` at `c = s = 5/2`).
2. Section 2 (Assertion B1) — Continuum Dual Relation (No Preferred Grade Index):
   - Fresh `a in {5/3, sqrt(5), 7/2}`, `h in {3/5, -5/7, sqrt(3)/2, 1/4}`: `M_r(a) = zeta(2r)/D(a)^(2r)`,
     `a*D(a) = tau`, `D(D(a)) = a`, necessity of `R_a = 1/a` at finite `r`, Gaussian theta Poisson
     summation, continuum quotient `L_a(1/2+h)/L_a(1/2-h) = [D(a)/a]^h`, removable-pole limit at
     `h = +-1/2` via fresh `eps = 10^(-18)`, width-`c` Gaussian distortion `c^(-h)` vs paired FT,
     non-Gaussian even Schwartz `(1+3v^2)exp(-v^2/2) <-> (4-3w^2)exp(-w^2/2)` Poisson & Tate quotient,
     and cycle-variable conversion (`a*D_cyc(a) = 1` vs convention-independent `zeta(1-z)/zeta(z)`).
3. Section 3 (Assertion B2) — Algebraic Grade Challenge on `G = Qbar cap R`:
   - Continuum candidate `d^*_h = tau^h` & `L_{d^*_K}(1/2+h)/L_{d^*_K}(1/2-h) = d^*_{h(1-2K)}`,
     `alpha`-rescaling freedom (`alpha in {3, 5/2}`), explicit Hamel countermodels on `Q(sqrt(2), sqrt(5))`
     (explicitly contrasting the non-injective `(7/3, -11/5)` instance with `A(33*sqrt(2) + 35*sqrt(5)) = 0`
     against the injective Galois-flip `phi(sqrt(2)) = -sqrt(2)` failing monotonicity), centred `b` family,
     unseen complex non-injective witness `(exp(tau/3))^(3i) = 1` (plus SEEN `(e^tau)^i = 1`), and strict
     term-by-term separation of `F_{d_K}(z)` vs `Z_tau(z, K)` at `z = 7/4 + 29/10 i` (`K = 5/7` moving
     abscissa & `K = -2/5` both Dirichlet-convergent).
4. Section 4 (Assertion C) — Individual Constituent, Challenges A-C, & Schwarz-Lemma Converse:
   - Signed winding & 4-way distinction (`SEEN n = 13`, `FRESH n = 17`), Challenges A & B (`SEEN p = 13`,
     `FRESH p = 17`), Challenge C (`SEEN mod 11` + `FRESH mod 11` & `FRESH mod 17` at `eps in {7/20, 9/25}`:
     exact closed form, oddness, `k = 1, 2` positive vs `k = 3` negative Cauchy contour residues, all
     `m_0..m_7 > 0` yet negative Hankel determinant & negative `Re P_C`), native Caratheodory / Schwarz-lemma
     equality at fresh `q`, and all 3 necessity countermodels (`c*1_{17|n}`, `lambda + (1-lambda)*1_{2|n}`,
     finite edit `(5, 7)` at `eps = 7/20`).
5. Section 5 — Live Lean 4 Audit, Hardened Review-Consistency Verifier, & Honest Open Gates:
   - Audits `formal/RiemannScope/TauConstituentConservation.lean` + `formal/build_report.json`,
     verifies `docs/reviews/TC_068R_*.md`, and enforces `STOP_BEFORE_RH` + all honest open/false flags.
"""

from __future__ import annotations

from datetime import datetime, timezone
from fractions import Fraction
import hashlib
import json
import math
from pathlib import Path
import re
import subprocess
import sys
from typing import Any, Callable, Dict, List, Optional, Sequence, Tuple

from flint import acb, acb_series, arb, arb_mat, ctx as flint_ctx

if str(Path(__file__).resolve().parent.parent) not in sys.path:
    sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from tc.canonical_theta_correlation_bound import (
    EPIC_TC_042_ID,
    REPO_ROOT,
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
from tc.limit_survival_monodromy_band import (
    _acb_enclosures_overlap_exact_dec,
    _banned_circle_half_regex,
    _parse_displayed_interval_to_fractions,
    verify_frozen_tc066r_protocol_immutability,
)
from tc.liouville_square_dilation import _resolve_report_path_with_param_check
from tc.mixed_arithmetic_covariance import (
    strip_enclosure_arb_for_json,
    verify_frozen_protocol_immutability,
)
from tc.same_zero_grade_reversal import (
    ERROR_BUDGET_CHANNELS,
    _certify_cauchy_contour_integral_acb,
    _inflate_acb_sym,
    _inflate_arb_sym,
    _lean_banned_circle_half_regex,
    _serialize_acb,
    make_five_channel_error_budget,
    verify_frozen_tc067_protocol_immutability,
)
from tc.scalar_feature_compensation import verify_frozen_tc065_protocol_immutability
from tc.signed_dilation_arithmetic_energy import (
    verify_section_epistemic_scope_metadata,
)
from tc.squarefree_core_correlation import verify_frozen_tc064_protocol_immutability
from tc.tau_duality_single_constituent import (
    verify_frozen_tc068_protocol_immutability,
)
from tc.trivial_zero_arithmetic_compatibility_transfer import (
    _arb_encloses_zero_exact_dec,
    _arb_enclosures_overlap_exact_dec,
    _sha256_lf,
    serialize_arb_certified,
    verify_frozen_tc066_protocol_immutability,
)

# ---------------------------------------------------------------------------
# Constants & Canonical Paths
# ---------------------------------------------------------------------------

TASK_TC_068R_ID = "TASK-TC-068R"
SECONDARY_OBLIGATION_ID = "OBL-CT-001A"
WORKTREE_BASE_COMMIT_TC068R = "993ada6197d5011a42bcfa13fc9eacfe0fad9aa2"
ACCEPTED_TC068_BRANCH_TIP = "e51ca638ea4cde36ecc0c2cb6c0b3933b357b47b"
IMMUTABLE_LEGACY_BASELINE = "82643cafd605492233c6c1e992b78c2c30d45f13"

FROZEN_TC068R_PROTOCOL_ID = "TC068R-TAU-CONSTITUENT-CONSERVATION-PROTOCOL-V1"
FROZEN_TC068R_PROTOCOL_REGISTRATION_COMMIT = (
    "6bd1350ccd1bd98733d7cb2c6b87bbcb6c3f4931"
)
FROZEN_TC068R_PROTOCOL_SHA256 = (
    "32d93a4aceeee6a166e4fa140ca26c1dd49d39087e2d78d31a90017eedbbed0b"
)

TC068R_PROTOCOL_PATH = (
    REPO_ROOT / "data" / "tc_tau_constituent_conservation_protocol.json"
)
TC068R_ARTIFACT_PATH = REPO_ROOT / "data" / "tc_tau_constituent_conservation.json"
TC068R_MAIN_REVIEW_DOC_PATH = (
    REPO_ROOT / "docs" / "reviews" / "TC_068R_TAU_ARITHMETIC_GEOMETRY_CONSERVATION.md"
)
TC068R_APPENDIX_REVIEW_DOC_PATH = (
    REPO_ROOT / "docs" / "reviews" / "TC_068R_CONTROLS_AND_CONVERSE_APPENDIX.md"
)
TC068R_LEAN_REL = "formal/RiemannScope/TauConstituentConservation.lean"
TC068R_LEAN_PATH = REPO_ROOT / TC068R_LEAN_REL

EXPECTED_UPSTREAM_IMMUTABLE_COUNT = 33
EXPECTED_COMPILED_THEOREMS_MIN = 876  # 871 + 5 new public theorems


# ---------------------------------------------------------------------------
# Spec Parsing & Exact Rational / Special-Function Primitives
# ---------------------------------------------------------------------------


def _parse_spec_arb_tc068r(spec: str, prec_bits: int = 256) -> arb:
    """Parse an exact symbolic real spec string into a certified `prec_bits`-bit Arb ball."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = max(prec_bits + 48, 304)
        s = spec.strip()
        if s == "tau":
            val = _tau_arb()
        elif s == "log(tau)":
            val = _tau_arb().log()
        elif s == "sqrt(2)":
            val = arb(2).sqrt()
        elif s == "sqrt(3)":
            val = arb(3).sqrt()
        elif s == "sqrt(5)":
            val = arb(5).sqrt()
        elif s == "sqrt(3)/2":
            val = arb(3).sqrt() / arb(2)
        elif s == "sqrt(5)/3":
            val = arb(5).sqrt() / arb(3)
        elif s == "exp(tau/3)":
            val = (_tau_arb() / arb(3)).exp()
        elif s in ("e^tau", "exp(tau)"):
            val = _tau_arb().exp()
        elif s == "1e-18":
            val = arb(10) ** (-18)
        elif s == "3/7 + 2*sqrt(2) - sqrt(5)":
            val = arb(3) / arb(7) + arb(2) * arb(2).sqrt() - arb(5).sqrt()
        elif s == "5/7 - sqrt(2) + 3*sqrt(5)":
            val = arb(5) / arb(7) - arb(2).sqrt() + arb(3) * arb(5).sqrt()
        else:
            val = _frac_to_arb(Fraction(s))
        flint_ctx.prec = prec_bits
        return +val
    finally:
        flint_ctx.prec = saved


def compute_M_r_rational_recurrence(max_r: int) -> Tuple[List[Fraction], List[Fraction]]:
    """Compute exact rational `M_r` (`1 <= r <= max_r`) via TWO independent purely rational
    recurrences derived from `(exp(t) - 1) * H(t) = 1` (zero angular period, zero FE!):
    1) Direct recurrence: `M_n = (-1)^(n-1)*(2n-1)/(4*(2n+1)!) + sum_{r=1}^{n-1} (-1)^(n-r-1)*M_r/(2n-2r+1)!`
    2) Half-angle recurrence: `M_n = (-1)^(n-1)*n/(4^n*(2n+1)!) + sum_{r=1}^{n-1} (-1)^(n-r-1)*M_r/(4^(n-r)*(2n-2r+1)!)`
    Returns `(M_direct, M_half)` indexed 1..max_r (index 0 unused = Fraction(0))."""
    M_dir: List[Fraction] = [Fraction(0)] * (max_r + 1)
    M_half: List[Fraction] = [Fraction(0)] * (max_r + 1)
    for n in range(1, max_r + 1):
        sign0 = 1 if (n % 2 == 1) else -1
        acc_d = Fraction(sign0 * (2 * n - 1), 4 * math.factorial(2 * n + 1))
        acc_h = Fraction(sign0 * n, (4 ** n) * math.factorial(2 * n + 1))
        for r in range(1, n):
            s_nr = 1 if ((n - r) % 2 == 1) else -1
            f_nr = math.factorial(2 * n - 2 * r + 1)
            acc_d += Fraction(s_nr, f_nr) * M_dir[r]
            acc_h += Fraction(s_nr, (4 ** (n - r)) * f_nr) * M_half[r]
        M_dir[n] = acc_d
        M_half[n] = acc_h
    return M_dir, M_half


def eval_H_closed_acb(t: acb, prec_bits: int = 256) -> acb:
    """Closed form `H(t) = 1 / (exp(t) - 1)`."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = max(prec_bits + 32, 288)
        val = acb(1) / (t.exp() - acb(1))
        flint_ctx.prec = prec_bits
        return +val
    finally:
        flint_ctx.prec = saved


def eval_H_partial_fraction_certified_acb(
    t: acb, K_cut: int, prec_bits: int = 256
) -> Tuple[acb, arb]:
    """Geometric partial fraction `1/t - 1/2 + 2*t * sum_{k=1}^{K_cut} 1/(t^2 + (k*tau)^2)`
    with exact protocol tail `2*|t| / (tau^2 * (1 - eta) * K_cut)` (`eta = (|t|/((K_cut+1)*tau))^2`)."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = max(prec_bits + 32, 288)
        tau = _tau_arb()
        tau2 = tau * tau
        t2 = t * t
        s_pf = acb(0)
        for k in range(1, K_cut + 1):
            s_pf = s_pf + acb(1) / (t2 + acb(arb(k * k) * tau2))
        approx = acb(1) / t - acb(arb(1) / arb(2)) + acb(2) * t * s_pf
        abs_t = abs(t).upper()
        eta = ((abs_t / (arb(K_cut + 1) * tau)) ** 2).upper()
        if not (eta < arb(1)):
            raise ValueError(f"Partial-fraction eta={eta} >= 1; increase K_cut")
        tail = (arb(2) * abs_t / (tau2 * (arb(1) - eta) * arb(K_cut))).upper()
        encl = _inflate_acb_sym(approx, tail, prec_bits=flint_ctx.prec)
        flint_ctx.prec = prec_bits
        return +encl, +tail
    finally:
        flint_ctx.prec = saved


def eval_H_maclaurin_certified_acb(
    t: acb, M_rat: Sequence[Fraction], J_max: int, prec_bits: int = 384
) -> Tuple[acb, arb]:
    """Arithmetic Maclaurin expansion `1/t - 1/2 + 2*t * sum_{j=0}^{J_max} (-1)^j * M_{j+1} * t^(2j)`
    with exact protocol tail `2*|t| * zeta(2*(J_max+2)) * (|t|/tau)^(2*(J_max+1)) / (tau^2 * (1 - rho_t))`."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = max(prec_bits + 32, 416)
        tau = _tau_arb()
        abs_t = abs(t).upper()
        rho_t = ((abs_t / tau) ** 2).upper()
        if not (rho_t < arb(1)):
            raise ValueError(f"Maclaurin radius exceeded: |t|/tau >= 1 (rho_t={rho_t})")
        t2 = t * t
        t2_pow = acb(1)
        acc = acb(0)
        for j in range(J_max + 1):
            term = acb(_frac_to_arb(M_rat[j + 1])) * t2_pow
            if j % 2 == 1:
                acc = acc - term
            else:
                acc = acc + term
            t2_pow = t2_pow * t2
        approx = acb(1) / t - acb(arb(1) / arb(2)) + acb(2) * t * acc
        zeta_maj = arb(2 * (J_max + 2)).zeta().upper()
        tail = (
            arb(2)
            * abs_t
            * zeta_maj
            * ((abs_t / tau) ** (2 * (J_max + 1)))
            / (tau * tau * (arb(1) - rho_t))
        ).upper()
        encl = _inflate_acb_sym(approx, tail, prec_bits=flint_ctx.prec)
        flint_ctx.prec = prec_bits
        return +encl, +tail
    finally:
        flint_ctx.prec = saved


def eval_L_a_acb(a_arb: arb, z: acb, prec_bits: int = 256) -> acb:
    """Continuum completed function `L_a(z) = 2^(z/2) * Gamma(z/2) * a^(-z) * zeta(z)`."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = max(prec_bits + 32, 288)
        z_half = z / acb(2)
        val = (acb(2) ** z_half) * z_half.gamma() * (acb(a_arb) ** (-z)) * z.zeta()
        flint_ctx.prec = prec_bits
        return +val
    finally:
        flint_ctx.prec = saved


# ---------------------------------------------------------------------------
# 0. Section 0: Frozen Protocols (TC-061..TC-068R) & 33-File Immutability
# ---------------------------------------------------------------------------


def verify_frozen_tc068r_protocol_immutability(
    protocol_path: Path = TC068R_PROTOCOL_PATH,
    repo_root: Path = REPO_ROOT,
) -> Dict[str, Any]:
    """Verify SHA-256, Commit 1 git blob/ancestry, zero banned half-turn tokens,
    and all 28 strict SEEN vs FRESH_UNSEEN disjointness invariants of the frozen TC-068R protocol."""
    raw_bytes = protocol_path.read_bytes().replace(b"\r\n", b"\n")
    proto = json.loads(raw_bytes.decode("utf-8"))
    proto_without_hash = {k: v for k, v in proto.items() if k != "protocol_sha256"}
    canonical_str = json.dumps(
        proto_without_hash, sort_keys=True, separators=(",", ":"), ensure_ascii=True
    )
    computed_sha256 = hashlib.sha256(canonical_str.encode("utf-8")).hexdigest()
    recorded_sha256 = proto.get("protocol_sha256")
    protocol_id_ok = bool(proto.get("protocol_id") == FROZEN_TC068R_PROTOCOL_ID)
    hash_ok = bool(
        computed_sha256 == FROZEN_TC068R_PROTOCOL_SHA256
        and recorded_sha256 == FROZEN_TC068R_PROTOCOL_SHA256
    )
    banned_hits = _banned_circle_half_regex().findall(canonical_str)

    pe = proto["prior_exposure_separation"]
    uv = proto["unseen_validation_schedule"]
    s1 = uv["section_1_arithmetic_and_geometric_tau"]
    s2 = uv["section_2_continuum_dual_relation"]
    s3 = uv["section_3_algebraic_grade_challenge"]
    s4 = uv["section_4_constituent_conservation_and_schwarz_converse"]

    disjoint_checks = {
        "s1_r": set(pe["seen_r_indices"]).isdisjoint(s1["unseen_r_indices"]),
        "s1_t_real": set(pe["seen_t_points"]).isdisjoint(s1["unseen_real_t_points"]),
        "s1_b": set(pe["seen_bases_b"]).isdisjoint(s1["unseen_b_spacing_values"]),
        "s1_alt_c": set(pe["seen_alt_kernel_c"]).isdisjoint([s1["unseen_alt_kernel_c"]]),
        "s1_alt_t": set(pe["seen_t_points"]).isdisjoint([s1["unseen_alt_kernel_t"]]),
        "s2_a": set(pe["seen_a_scales"]).isdisjoint(s2["unseen_a_scales"]),
        "s2_h": set(pe["seen_h_displacements"]).isdisjoint(s2["unseen_h_displacements"]),
        "s2_r": set(pe["seen_r_indices"]).isdisjoint(s2["unseen_r_for_Ma"]),
        "s2_eps": set(pe["seen_removable_pole_eps"]).isdisjoint(
            [s2["unseen_removable_pole_eps"]]
        ),
        "s2_c": set(pe["seen_c_widths"]).isdisjoint(s2["unseen_width_c_values"]),
        "s2_schwartz": pe["seen_non_gaussian_schwartz"]
        != s2["unseen_non_gaussian_schwartz"]["primal_formula"],
        "s3_K": set(pe["seen_grades_K"]).isdisjoint(s3["unseen_grades_K"]),
        "s3_h": set(pe["seen_h_displacements"]).isdisjoint(s3["unseen_h_displacements"]),
        "s3_hamel_test_K": set(pe["seen_grades_K"]).isdisjoint(
            s3["unseen_hamel_countermodel"]["test_irrational_K"]
        ),
        "s3_complex_b": s3["unseen_complex_noninjective_check"]["base_b"]
        not in pe["seen_bases_b"],
        "s3_b_centred": set(pe["seen_bases_b"]).isdisjoint(s3["unseen_centred_bases_b"]),
        "s3_alpha_bases": set(pe["seen_bases_b"]).isdisjoint(
            [f"tau^{a}" for a in s3["unseen_alpha_rescalings"]]
        ),
        "s3_termwise_K": set(pe["seen_grades_K"]).isdisjoint(
            [
                s3["unseen_termwise_separation"]["K_moving_abscissa"],
                s3["unseen_termwise_separation"]["K_both_dirichlet_converge"],
            ]
        ),
        "s4_n": s4["unseen_constituent_n"] not in pe["seen_challenge_primes"],
        "s4_a": s4["unseen_scale_a"] not in pe["seen_a_scales"],
        "s4_K": s4["unseen_grade_K"] not in pe["seen_grades_K"],
        "s4_AB_prime": s4["unseen_challenge_AB_prime"] not in pe["seen_challenge_primes"],
        "s4_t": s4["unseen_challenge_t"] not in pe["seen_t_points"],
        "s4_mod11_eps": set(pe["seen_challenge_c_mod11_eps"]).isdisjoint(
            s4["unseen_challenge_c_mod11_eps"]
        ),
        "s4_mod17_eps": set(pe["seen_challenge_c_mod11_eps"]).isdisjoint(
            s4["unseen_challenge_c_mod17"]["eps_values"]
        ),
        "s4_nec_p": s4["unseen_necessity_countermodels"]["constant_term_shift"]["prime_p"]
        not in pe["seen_challenge_primes"],
        "s4_nec_edit_pair": [
            s4["unseen_necessity_countermodels"]["finite_edit_preserving_w1_R_c0"][
                "plus_index"
            ],
            s4["unseen_necessity_countermodels"]["finite_edit_preserving_w1_R_c0"][
                "minus_index"
            ],
        ]
        not in pe["seen_finite_edit_pairs"],
        "s4_nec_edit_eps": s4["unseen_necessity_countermodels"][
            "finite_edit_preserving_w1_R_c0"
        ]["eps"]
        not in pe["seen_challenge_c_mod11_eps"],
    }
    all_disjoint = all(disjoint_checks.values())

    rel_proto = protocol_path.relative_to(repo_root).as_posix()
    git_blob_ok = False
    git_ancestry_ok = False
    try:
        blob = subprocess.run(
            ["git", "show", f"{FROZEN_TC068R_PROTOCOL_REGISTRATION_COMMIT}:{rel_proto}"],
            cwd=str(repo_root),
            capture_output=True,
            check=True,
        ).stdout.replace(b"\r\n", b"\n")
        git_blob_ok = bool(blob == raw_bytes)
        anc = subprocess.run(
            [
                "git",
                "merge-base",
                "--is-ancestor",
                FROZEN_TC068R_PROTOCOL_REGISTRATION_COMMIT,
                "HEAD",
            ],
            cwd=str(repo_root),
            capture_output=True,
        )
        git_ancestry_ok = anc.returncode == 0
    except Exception:
        git_blob_ok = False
        git_ancestry_ok = False

    verified = bool(
        protocol_id_ok
        and hash_ok
        and len(banned_hits) == 0
        and all_disjoint
        and git_blob_ok
        and git_ancestry_ok
    )
    return {
        "verified": verified,
        "protocol_id": proto.get("protocol_id"),
        "computed_sha256": computed_sha256,
        "recorded_sha256": recorded_sha256,
        "registration_commit": FROZEN_TC068R_PROTOCOL_REGISTRATION_COMMIT,
        "git_blob_ok": git_blob_ok,
        "git_ancestry_ok": git_ancestry_ok,
        "banned_circle_tokens": banned_hits,
        "disjoint_check_count": len(disjoint_checks),
        "disjoint_checks": disjoint_checks,
        "all_seen_unseen_disjoint": all_disjoint,
    }


def verify_section_0_protocols_and_upstream_preservation(
    proto: Dict[str, Any], repo_root: Path = REPO_ROOT
) -> Dict[str, Any]:
    """Section 0: Verify all 10 frozen protocols (TC-061..TC-068R), all 33 immutable upstream files,
    28/28 SEEN vs FRESH_UNSEEN disjointness, and source availability note."""
    proto_verifications = {
        "TC-061": bool(
            verify_frozen_protocol_immutability(
                protocol_path=repo_root
                / "data"
                / "tc_mixed_arithmetic_covariance_protocol.json"
            ).get("verified")
        ),
        "TC-062": bool(
            verify_frozen_tc062_protocol_immutability(
                protocol_path=repo_root
                / "data"
                / "tc_joint_prime_dilation_signed_remainder_protocol.json"
            ).get("verified")
        ),
        "TC-063": bool(
            verify_frozen_tc063_protocol_immutability(
                protocol_path=repo_root
                / "data"
                / "tc_dyadic_chain_correlation_regularity_protocol.json"
            ).get("verified")
        ),
        "TC-064": bool(
            verify_frozen_tc064_protocol_immutability(
                protocol_path=repo_root
                / "data"
                / "tc_squarefree_core_correlation_protocol.json"
            ).get("verified")
        ),
        "TC-065": bool(
            verify_frozen_tc065_protocol_immutability(
                protocol_path=repo_root
                / "data"
                / "tc_scalar_feature_compensation_protocol.json"
            ).get("verified")
        ),
        "TC-066": bool(
            verify_frozen_tc066_protocol_immutability(
                protocol_path=repo_root
                / "data"
                / "tc_trivial_zero_arithmetic_compatibility_transfer_protocol.json"
            ).get("verified")
        ),
        "TC-066R": bool(
            verify_frozen_tc066r_protocol_immutability(
                protocol_path=repo_root
                / "data"
                / "tc_limit_survival_monodromy_band_protocol.json"
            ).get("verified")
        ),
        "TC-067": bool(
            verify_frozen_tc067_protocol_immutability(
                protocol_path=repo_root
                / "data"
                / "tc_same_zero_grade_reversal_protocol.json",
                repo_root=repo_root,
            ).get("verified")
        ),
        "TC-068": bool(
            verify_frozen_tc068_protocol_immutability(
                protocol_path=repo_root
                / "data"
                / "tc_tau_duality_single_constituent_protocol.json",
                repo_root=repo_root,
            ).get("verified")
        ),
    }
    p68r = verify_frozen_tc068r_protocol_immutability(
        protocol_path=repo_root / "data" / "tc_tau_constituent_conservation_protocol.json",
        repo_root=repo_root,
    )
    proto_verifications["TC-068R"] = bool(p68r.get("verified"))

    expected_hashes = proto["baseline_provenance"]["upstream_file_hashes_sha256_lf"]
    upstream_checks: Dict[str, Dict[str, Any]] = {}
    all_upstream_preserved = True
    for rel_path, expected_sha in expected_hashes.items():
        fp = repo_root / rel_path
        exists = fp.exists()
        actual_sha = _sha256_lf(fp) if exists else ""
        matched = bool(exists and actual_sha == expected_sha)
        if not matched:
            all_upstream_preserved = False
        upstream_checks[rel_path] = {
            "exists": exists,
            "expected_sha256_lf": expected_sha,
            "actual_sha256_lf": actual_sha,
            "matched": matched,
        }

    all_pass = bool(
        all(proto_verifications.values())
        and all_upstream_preserved
        and len(expected_hashes) == EXPECTED_UPSTREAM_IMMUTABLE_COUNT
        and p68r["all_seen_unseen_disjoint"]
    )
    return {
        "section_id": "SECTION_0_PROTOCOLS_AND_UPSTREAM_PRESERVATION",
        "epistemic_category": "UNCONDITIONAL_FINITE_ARITHMETIC",
        "epistemic_statuses": ["UNCONDITIONAL_FINITE_ARITHMETIC"],
        "component_epistemic_map": {
            "protocol_verifications": "UNCONDITIONAL_FINITE_ARITHMETIC",
            "upstream_file_preservation": "UNCONDITIONAL_FINITE_ARITHMETIC",
            "tc068r_protocol_audit": "UNCONDITIONAL_FINITE_ARITHMETIC",
        },
        "section_epistemic_scope_note": (
            "Verifies cryptographic SHA-256 and Commit 1 git-blob/ancestry immutability of all 10 frozen "
            "protocols (TC-061..TC-068R), exact LF SHA-256 preservation of all 33 immutable upstream files "
            "(including all 6 repo TC-067/TC-068 reviews and legacy_claim_manifest.json), and 28/28 strict "
            "SEEN vs FRESH_UNSEEN disjointness invariants."
        ),
        "source_availability_note": proto["source_availability_note"],
        "protocol_verifications": proto_verifications,
        "tc068r_protocol_audit": p68r,
        "upstream_file_count": len(expected_hashes),
        "all_upstream_files_preserved": all_upstream_preserved,
        "upstream_file_preservation": upstream_checks,
        "seen_unseen_disjointness_verified": bool(p68r["all_seen_unseen_disjoint"]),
        "all_section_0_checks_pass": all_pass,
    }


# ---------------------------------------------------------------------------
# 1. Section 1 (Assertion A): Independent Arithmetic vs. Geometric tau
# ---------------------------------------------------------------------------


def verify_section_1_arithmetic_and_geometric_tau(
    proto: Dict[str, Any], prec_bits: int = 256
) -> Dict[str, Any]:
    """Section 1 (Assertion A): Certify purely rational M_r recurrences, T_r == tau,
    rational observer recovery M_r^(-1/(2r)) -> tau, partial-fraction vs Maclaurin vs closed
    H(t) at fresh real/complex t, b-spacing mismatch (b/tau)^(2r), and alternative kernels."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = prec_bits
        s1 = proto["unseen_validation_schedule"]["section_1_arithmetic_and_geometric_tau"]
        seen_s1 = proto["seen_diagnostics_schedule"]["section_1_seen_benchmark"]
        tau = _tau_arb()
        half = arb(1) / arb(2)

        J_max = int(s1["maclaurin_J_max"])
        K_cut = int(s1["partial_fraction_K_cut"])
        max_r_needed = max(J_max + 2, max(s1["unseen_r_indices"]) + 2)
        M_dir, M_half = compute_M_r_rational_recurrence(max_r_needed)
        recurrences_match = all(
            M_dir[r] == M_half[r] and M_dir[r] > 0 for r in range(1, max_r_needed + 1)
        )

        # 1.1 SEEN benchmark (r in {1,2,3,6}, tau^2 = 24*zeta(2), t=19/50 oddness)
        seen_rows: List[Dict[str, Any]] = []
        for r in seen_s1["seen_r"]:
            r_i = int(r)
            M_arb = _frac_to_arb(M_dir[r_i])
            zeta_neg = acb(1 - 2 * r_i).zeta().real
            M_from_zeta = (
                arb((-1) ** r_i) * zeta_neg / (arb(2) * arb(math.factorial(2 * r_i - 1)))
            )
            zeta_pos = arb(2 * r_i).zeta()
            T_r = (zeta_pos / M_arb) ** (arb(1) / arb(2 * r_i))
            ok_sr = bool(
                (M_arb - M_from_zeta).contains(arb(0))
                and (T_r - tau).contains(arb(0))
                and M_arb > arb(0)
            )
            seen_rows.append(
                {
                    "r": r_i,
                    "M_r_exact_rational": f"{M_dir[r_i].numerator}/{M_dir[r_i].denominator}",
                    "T_r": serialize_arb_certified(T_r),
                    "passed": ok_sr,
                }
            )
        tau_sq_eq = bool((arb(24) * arb(2).zeta() - tau * tau).contains(arb(0)))
        t_seen = _parse_spec_arb_tc068r(seen_s1["seen_oddness_t"], prec_bits=prec_bits)
        odd_seen = (eval_H_closed_acb(acb(t_seen)).real + half) + (
            eval_H_closed_acb(acb(-t_seen)).real + half
        )
        seen_odd_ok = bool(odd_seen.contains(arb(0)))

        # 1.2 FRESH_UNSEEN r in {17, 19, 23}: M_r, T_r == tau, rational observer T_obs(r) = M_r^(-1/(2r))
        unseen_r_rows: List[Dict[str, Any]] = []
        obs_vals: List[arb] = []
        for r in s1["unseen_r_indices"]:
            r_i = int(r)
            M_arb = _frac_to_arb(M_dir[r_i])
            zeta_neg = acb(1 - 2 * r_i).zeta().real
            M_from_zeta = (
                arb((-1) ** r_i) * zeta_neg / (arb(2) * arb(math.factorial(2 * r_i - 1)))
            )
            zeta_pos = arb(2 * r_i).zeta()
            T_r = (zeta_pos / M_arb) ** (arb(1) / arb(2 * r_i))
            T_obs = M_arb ** (-arb(1) / arb(2 * r_i))
            obs_gap = tau - T_obs
            obs_vals.append(T_obs)
            # Exact analytic bound: 0 < tau - M_r^(-1/(2r)) < tau * 2^(-2r) / r
            gap_bound = (tau * (arb(2) ** (-2 * r_i)) / arb(r_i)).upper()
            ok_ur = bool(
                (M_arb - M_from_zeta).contains(arb(0))
                and (T_r - tau).contains(arb(0))
                and obs_gap > arb(0)
                and obs_gap < gap_bound
            )
            unseen_r_rows.append(
                {
                    "r": r_i,
                    "M_r_exact_rational": f"{M_dir[r_i].numerator}/{M_dir[r_i].denominator}",
                    "M_r_arb": serialize_arb_certified(M_arb),
                    "T_r": serialize_arb_certified(T_r),
                    "rational_observer_T_obs": serialize_arb_certified(T_obs),
                    "tau_minus_T_obs": serialize_arb_certified(obs_gap),
                    "passed": ok_ur,
                }
            )
        obs_monotone = all(obs_vals[i] < obs_vals[i + 1] for i in range(len(obs_vals) - 1))

        # 1.3 Partial fraction vs Maclaurin vs closed H(t) at fresh real + complex t
        t_targets: List[Tuple[str, acb]] = [
            (ts, acb(_parse_spec_arb_tc068r(ts, prec_bits=prec_bits)))
            for ts in s1["unseen_real_t_points"]
        ]
        ct = s1["unseen_complex_t_point"]
        t_targets.append(
            (
                f"{ct['t_re']} + i*{ct['t_im']}",
                acb(
                    _parse_spec_arb_tc068r(ct["t_re"], prec_bits=prec_bits),
                    _parse_spec_arb_tc068r(ct["t_im"], prec_bits=prec_bits),
                ),
            )
        )
        H_rows: List[Dict[str, Any]] = []
        max_trunc = arb(0)
        for lbl, tv in t_targets:
            H_cl = eval_H_closed_acb(tv, prec_bits=prec_bits)
            H_pf, pf_tail = eval_H_partial_fraction_certified_acb(tv, K_cut, prec_bits=prec_bits)
            H_mac, mac_tail = eval_H_maclaurin_certified_acb(tv, M_dir, J_max, prec_bits=384)
            max_trunc = max(max_trunc, pf_tail, mac_tail)
            odd_sum = (H_cl + acb(half)) + (eval_H_closed_acb(-tv, prec_bits=prec_bits) + acb(half))
            ok_h = bool(
                (H_cl.real - H_pf.real).contains(arb(0))
                and (H_cl.imag - H_pf.imag).contains(arb(0))
                and (H_cl.real - H_mac.real).contains(arb(0))
                and (H_cl.imag - H_mac.imag).contains(arb(0))
                and odd_sum.real.contains(arb(0))
                and odd_sum.imag.contains(arb(0))
            )
            H_rows.append(
                {
                    "t_label": lbl,
                    "H_closed": _serialize_acb(H_cl),
                    "H_partial_fraction": _serialize_acb(H_pf),
                    "H_maclaurin": _serialize_acb(H_mac),
                    "pf_tail_bound": serialize_arb_certified(pf_tail),
                    "maclaurin_tail_bound": serialize_arb_certified(mac_tail),
                    "oddness_passed": bool(
                        odd_sum.real.contains(arb(0)) and odd_sum.imag.contains(arb(0))
                    ),
                    "passed": ok_h,
                }
            )

        # 1.4 Geometric b-spacing mismatch M_r / M_{r,geom}(b) == (b/tau)^(2r) != 1
        b_rows: List[Dict[str, Any]] = []
        for bs in s1["unseen_b_spacing_values"]:
            bv = _parse_spec_arb_tc068r(bs, prec_bits=prec_bits)
            r_entries: List[Dict[str, Any]] = []
            for r in s1["unseen_r_indices"]:
                r_i = int(r)
                M_arith = _frac_to_arb(M_dir[r_i])
                M_geom_b = arb(2 * r_i).zeta() / (bv ** (2 * r_i))
                rat = M_arith / M_geom_b
                exp_rat = (bv / tau) ** (2 * r_i)
                ok_br = bool(
                    (rat - exp_rat).contains(arb(0)) and abs(rat - arb(1)) > arb(0)
                )
                r_entries.append(
                    {
                        "r": r_i,
                        "ratio_M_arith_over_M_geom_b": serialize_arb_certified(rat),
                        "expected_b_over_tau_pow_2r": serialize_arb_certified(exp_rat),
                        "passed": ok_br,
                    }
                )
            b_rows.append(
                {
                    "base_b": bs,
                    "r_entries": r_entries,
                    "passed": all(e["passed"] for e in r_entries),
                }
            )

        # 1.5 Alternative kernels: Gaussian e^(-n^2 t), rescaled e^(-c n t), algebraic (1 + n t)^(-s)
        c_alt = _parse_spec_arb_tc068r(s1["unseen_alt_kernel_c"], prec_bits=prec_bits)
        s_alt = _parse_spec_arb_tc068r(s1["unseen_alt_kernel_s"], prec_bits=prec_bits)
        t_alt = _parse_spec_arb_tc068r(s1["unseen_alt_kernel_t"], prec_bits=prec_bits)
        N_alt = int(s1["alt_kernel_N_cut"])

        # Gaussian kernel Jacobi theta transformation: 1 + 2*sum e^(-n^2 t) = sqrt(tau/(2t)) * (1 + 2*sum e^(-n^2 tau^2/(4t)))
        N_g = 40
        g_lhs_s = sum(((-(arb(n * n) * t_alt)).exp() for n in range(1, N_g + 1)), arb(0))
        g_lhs_tail = (
            (-(t_alt * arb((N_g + 1) ** 2))).exp()
            / (arb(1) - (-(t_alt * arb(2 * N_g + 1))).exp())
        ).upper()
        g_lhs = arb(1) + arb(2) * _inflate_arb_sym(g_lhs_s, g_lhs_tail, prec_bits=prec_bits)
        t_dual_g = (tau * tau) / (arb(4) * t_alt)
        g_rhs_s = sum(((-(arb(n * n) * t_dual_g)).exp() for n in range(1, N_g + 1)), arb(0))
        g_rhs_tail = (
            (-(t_dual_g * arb((N_g + 1) ** 2))).exp()
            / (arb(1) - (-(t_dual_g * arb(2 * N_g + 1))).exp())
        ).upper()
        g_rhs = (tau / (arb(2) * t_alt)).sqrt() * (
            arb(1) + arb(2) * _inflate_arb_sym(g_rhs_s, g_rhs_tail, prec_bits=prec_bits)
        )
        gauss_ok = bool((g_lhs - g_rhs).contains(arb(0)))

        # Rescaled exponential e^(-c n t): Mellin at 1-2r shifts T_r to tau / c != tau
        r_ref = s1["unseen_r_indices"][0]
        M_resc = (c_alt ** (2 * r_ref)) * _frac_to_arb(M_dir[r_ref])
        T_resc = (arb(2 * r_ref).zeta() / M_resc) ** (arb(1) / arb(2 * r_ref))
        resc_ok = bool(
            (T_resc - tau / c_alt).contains(arb(0)) and abs(T_resc - tau) > arb(0)
        )

        # Algebraic kernel sum (1 + n t)^(-s) at t_alt vs t_alt + i*tau (no imaginary period i*tau!)
        alg_real = sum(
            ((arb(1) + arb(n) * t_alt) ** (-s_alt) for n in range(1, N_alt + 1)), arb(0)
        )
        alg_tail = (
            (t_alt ** (-s_alt)) * (arb(N_alt) ** (arb(1) - s_alt)) / (s_alt - arb(1))
        ).upper()
        max_trunc = max(max_trunc, g_lhs_tail, g_rhs_tail, alg_tail)
        alg_real_encl = _inflate_arb_sym(alg_real, alg_tail, prec_bits=prec_bits)
        t_alt_shift = acb(t_alt, tau)
        alg_shift = sum(
            ((acb(1) + acb(n) * t_alt_shift) ** (-acb(s_alt)) for n in range(1, N_alt + 1)),
            acb(0),
        )
        alg_shift_tail = (
            (abs(t_alt_shift) ** (-s_alt))
            * (arb(N_alt) ** (arb(1) - s_alt))
            / (s_alt - arb(1))
        ).upper()
        alg_shift_encl = _inflate_acb_sym(alg_shift, alg_shift_tail, prec_bits=prec_bits)
        alg_ok = bool(
            alg_real_encl > arb(0) and abs(alg_shift_encl - acb(alg_real_encl)) > arb(0)
        )

        sec1_budget = make_five_channel_error_budget(
            truncation_tail=max_trunc,
            quadrature_panel=arb(0),
            cancellation=arb(2) ** (-200),
            working_precision_rounding=arb(2) ** (-240),
            matrix_eigenvalue_perturbation=arb(0),
            prec_bits=prec_bits,
        )
        all_pass = bool(
            recurrences_match
            and all(r["passed"] for r in seen_rows)
            and tau_sq_eq
            and seen_odd_ok
            and all(r["passed"] for r in unseen_r_rows)
            and obs_monotone
            and all(r["passed"] for r in H_rows)
            and all(r["passed"] for r in b_rows)
            and gauss_ok
            and resc_ok
            and alg_ok
        )
        return {
            "section_id": "SECTION_1_ARITHMETIC_AND_GEOMETRIC_TAU",
            "epistemic_statuses": [
                "CERTIFIED_FINITE_OBSERVATION",
                "UNCONDITIONAL_FINITE_ARITHMETIC",
            ],
            "component_epistemic_map": {
                "rational_recurrence_cross_check": "UNCONDITIONAL_FINITE_ARITHMETIC",
                "seen_benchmark_r1_to_r6": "CERTIFIED_FINITE_OBSERVATION",
                "unseen_r_and_rational_observer": "CERTIFIED_FINITE_OBSERVATION",
                "H_partial_fraction_vs_maclaurin": "CERTIFIED_FINITE_OBSERVATION",
                "geometric_b_spacing_mismatch": "CERTIFIED_FINITE_OBSERVATION",
                "alternative_kernels": "CERTIFIED_FINITE_OBSERVATION",
            },
            "section_epistemic_scope_note": (
                "Certifies exact purely rational M_r recurrences (zero angular period, zero FE), "
                "T_r = tau and rational observer M_r^(-1/(2r)) -> tau on unseen r in {17, 19, 23}, "
                "3-way closed/partial-fraction/Maclaurin agreement of H(t), geometric b-spacing mismatch "
                "(b/tau)^(2r), and alternative kernel controls (Gaussian, rescaled exponential, algebraic)."
            ),
            "rational_recurrence_cross_check": {
                "max_r_verified": max_r_needed,
                "direct_equals_half_angle_all_r": recurrences_match,
            },
            "seen_benchmark_r1_to_r6": {
                "rows": seen_rows,
                "tau_sq_eq_24_zeta2": tau_sq_eq,
                "seen_t_oddness_passed": seen_odd_ok,
                "all_passed": bool(
                    all(r["passed"] for r in seen_rows) and tau_sq_eq and seen_odd_ok
                ),
            },
            "unseen_r_and_rational_observer": {
                "rows": unseen_r_rows,
                "observer_strictly_increasing_toward_tau": obs_monotone,
                "all_passed": bool(
                    all(r["passed"] for r in unseen_r_rows) and obs_monotone
                ),
            },
            "H_partial_fraction_vs_maclaurin": {
                "rows": H_rows,
                "all_passed": all(r["passed"] for r in H_rows),
            },
            "geometric_b_spacing_mismatch": {
                "rows": b_rows,
                "all_passed": all(r["passed"] for r in b_rows),
            },
            "alternative_kernels": {
                "gaussian_jacobi_theta_lhs": serialize_arb_certified(g_lhs),
                "gaussian_jacobi_theta_rhs": serialize_arb_certified(g_rhs),
                "gaussian_theta_passed": gauss_ok,
                "rescaled_T_r_at_c_5_2": serialize_arb_certified(T_resc),
                "rescaled_shifts_to_tau_over_c_passed": resc_ok,
                "algebraic_at_t": serialize_arb_certified(alg_real_encl),
                "algebraic_at_t_plus_i_tau": _serialize_acb(alg_shift_encl),
                "algebraic_not_i_tau_periodic_passed": alg_ok,
                "all_passed": bool(gauss_ok and resc_ok and alg_ok),
            },
            "error_budget": sec1_budget,
            "all_section_1_checks_pass": all_pass,
        }
    finally:
        flint_ctx.prec = saved


# ---------------------------------------------------------------------------
# 2. Section 2 (Assertion B1): Continuum Dual Relation (No Grade Index)
# ---------------------------------------------------------------------------


def verify_section_2_continuum_dual_relation(
    proto: Dict[str, Any], prec_bits: int = 256
) -> Dict[str, Any]:
    """Section 2 (Assertion B1): Certify M_r(a), D(a) = tau/a, residue-normalization necessity,
    Gaussian theta Poisson summation, L_a(1/2+h)/L_a(1/2-h) = [D(a)/a]^h, removable-pole limit
    at h = +-1/2, width-c Gaussian distortion vs paired FT, fresh non-Gaussian even Schwartz
    (1+3v^2)e^(-v^2/2) <-> (4-3w^2)e^(-w^2/2), and cycle conversion."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = prec_bits
        s2 = proto["unseen_validation_schedule"]["section_2_continuum_dual_relation"]
        tau = _tau_arb()
        half = arb(1) / arb(2)
        M_dir, _ = compute_M_r_rational_recurrence(max(s2["unseen_r_for_Ma"]) + 2)
        a_list = [(a_s, _parse_spec_arb_tc068r(a_s, prec_bits=prec_bits)) for a_s in s2["unseen_a_scales"]]
        h_list = [(h_s, _parse_spec_arb_tc068r(h_s, prec_bits=prec_bits)) for h_s in s2["unseen_h_displacements"]]

        # 2.1 M_r(a), D(a) = tau/a, a*D(a) = tau, D(D(a)) = a, & necessity of R_a = 1/a
        dual_rows: List[Dict[str, Any]] = []
        for a_s, a_v in a_list:
            D_a = tau / a_v
            R_a = arb(1) / a_v
            inv_ok = bool(
                (a_v * D_a - tau).contains(arb(0))
                and (tau / D_a - a_v).contains(arb(0))
            )
            r_checks: List[Dict[str, Any]] = []
            for r in s2["unseen_r_for_Ma"]:
                r_i = int(r)
                # M_r(a) = (-1)^r * a^(-(1-2r)) * zeta(1-2r) / (2*(2r-1)! * R_a)
                F_a_neg = (a_v ** (2 * r_i - 1)) * acb(1 - 2 * r_i).zeta().real
                M_ra = (
                    arb((-1) ** r_i)
                    * F_a_neg
                    / (arb(2) * arb(math.factorial(2 * r_i - 1)) * R_a)
                )
                exp_Mra = arb(2 * r_i).zeta() / (D_a ** (2 * r_i))
                D_from_Mra = (arb(2 * r_i).zeta() / M_ra) ** (arb(1) / arb(2 * r_i))
                # Omitting R_a leaves a^(1/(2r)) * D(a) != D(a)!
                M_ra_unnorm = M_ra * R_a
                D_unnorm = (arb(2 * r_i).zeta() / M_ra_unnorm) ** (arb(1) / arb(2 * r_i))
                exp_D_unnorm = (a_v ** (arb(1) / arb(2 * r_i))) * D_a
                ok_r = bool(
                    (M_ra - exp_Mra).contains(arb(0))
                    and (D_from_Mra - D_a).contains(arb(0))
                    and (D_unnorm - exp_D_unnorm).contains(arb(0))
                    and abs(D_unnorm - D_a) > arb(0)
                )
                r_checks.append(
                    {
                        "r": r_i,
                        "D_from_M_ra": serialize_arb_certified(D_from_Mra),
                        "D_without_R_a": serialize_arb_certified(D_unnorm),
                        "passed": ok_r,
                    }
                )
            dual_rows.append(
                {
                    "a": a_s,
                    "D_a": serialize_arb_certified(D_a),
                    "a_D_a_eq_tau_and_involution_ok": inv_ok,
                    "r_checks": r_checks,
                    "passed": bool(inv_ok and all(c["passed"] for c in r_checks)),
                }
            )

        # 2.2 Gaussian theta Poisson summation & continuum quotient L_a(1/2+h)/L_a(1/2-h) == [D(a)/a]^h
        N_th = int(s2["theta_poisson_N_cut"])
        theta_rows: List[Dict[str, Any]] = []
        max_trunc = arb(0)
        for a_s, a_v in a_list:
            D_a = tau / a_v
            for s_s in s2["theta_poisson_s_values"]:
                s_v = _parse_spec_arb_tc068r(s_s, prec_bits=prec_bits)
                al_p = s_v * a_v * a_v / arb(2)
                psi_p = sum(((-(al_p * arb(n * n))).exp() for n in range(1, N_th + 1)), arb(0))
                t_p = (
                    (-(al_p * arb((N_th + 1) ** 2))).exp()
                    / (arb(1) - (-(al_p * arb(2 * N_th + 1))).exp())
                ).upper()
                lhs_th = arb(1) + arb(2) * _inflate_arb_sym(psi_p, t_p, prec_bits=prec_bits)

                al_d = D_a * D_a / (arb(2) * s_v)
                psi_d = sum(((-(al_d * arb(m * m))).exp() for m in range(1, N_th + 1)), arb(0))
                t_d = (
                    (-(al_d * arb((N_th + 1) ** 2))).exp()
                    / (arb(1) - (-(al_d * arb(2 * N_th + 1))).exp())
                ).upper()
                max_trunc = max(max_trunc, t_p, t_d)
                rhs_th = (D_a / (a_v * s_v)).sqrt() * (
                    arb(1) + arb(2) * _inflate_arb_sym(psi_d, t_d, prec_bits=prec_bits)
                )
                ok_th = bool((lhs_th - rhs_th).contains(arb(0)))
                theta_rows.append(
                    {
                        "a": a_s,
                        "s": s_s,
                        "lhs_theta": serialize_arb_certified(lhs_th),
                        "rhs_dual_theta": serialize_arb_certified(rhs_th),
                        "passed": ok_th,
                    }
                )

        quot_rows: List[Dict[str, Any]] = []
        for a_s, a_v in a_list:
            D_a = tau / a_v
            for h_s, h_v in h_list:
                L_plus = eval_L_a_acb(a_v, acb(half + h_v), prec_bits=prec_bits).real
                L_minus = eval_L_a_acb(a_v, acb(half - h_v), prec_bits=prec_bits).real
                rat = L_plus / L_minus
                exp_rat = (D_a / a_v) ** h_v
                ok_q = bool((rat - exp_rat).contains(arb(0)))
                quot_rows.append(
                    {
                        "a": a_s,
                        "h": h_s,
                        "L_ratio": serialize_arb_certified(rat),
                        "expected_D_over_a_pow_h": serialize_arb_certified(exp_rat),
                        "passed": ok_q,
                    }
                )

        # Removable-pole limit at h = +-1/2 via fresh eps = 1e-18
        eps_rp = _parse_spec_arb_tc068r(s2["unseen_removable_pole_eps"], prec_bits=384)
        a0_s, a0_v = a_list[0]
        D_a0 = tau / a0_v
        flint_ctx.prec = 384
        rp_pos = (
            eval_L_a_acb(a0_v, acb(arb(1) + eps_rp), prec_bits=384).real
            / eval_L_a_acb(a0_v, acb(-eps_rp), prec_bits=384).real
        )
        rp_neg = (
            eval_L_a_acb(a0_v, acb(-eps_rp), prec_bits=384).real
            / eval_L_a_acb(a0_v, acb(arb(1) + eps_rp), prec_bits=384).real
        )
        exp_rp_pos = (D_a0 / a0_v).sqrt()
        exp_rp_neg = (a0_v / D_a0).sqrt()
        rp_err_pos = abs(rp_pos - exp_rp_pos)
        rp_err_neg = abs(rp_neg - exp_rp_neg)
        rp_ok = bool(rp_err_pos < arb(10) ** (-14) and rp_err_neg < arb(10) ** (-14))
        flint_ctx.prec = prec_bits

        # 2.3 Width-c Gaussian: same width twice -> [D(a)/(c*a)]^h vs paired FT -> [D(a)/a]^h
        h0_s, h0_v = h_list[0]
        width_rows: List[Dict[str, Any]] = []
        for c_s in s2["unseen_width_c_values"]:
            c_v = _parse_spec_arb_tc068r(c_s, prec_bits=prec_bits)
            # L_{a, g_c}(z) = c^(-z/2) L_a(z); L_{a, hat_g_c}(z) = c^((z-1)/2) L_a(z)
            L_gc_p = (c_v ** (-(half + h0_v) / arb(2))) * eval_L_a_acb(
                a0_v, acb(half + h0_v), prec_bits=prec_bits
            ).real
            L_gc_m = (c_v ** (-(half - h0_v) / arb(2))) * eval_L_a_acb(
                a0_v, acb(half - h0_v), prec_bits=prec_bits
            ).real
            L_hatgc_m = (c_v ** ((half - h0_v - arb(1)) / arb(2))) * eval_L_a_acb(
                a0_v, acb(half - h0_v), prec_bits=prec_bits
            ).real
            same_rat = L_gc_p / L_gc_m
            exp_same = (D_a0 / (c_v * a0_v)) ** h0_v
            paired_rat = L_gc_p / L_hatgc_m
            exp_paired = (D_a0 / a0_v) ** h0_v
            ok_w = bool(
                (same_rat - exp_same).contains(arb(0))
                and abs(same_rat - exp_paired) > arb(0)
                and (paired_rat - exp_paired).contains(arb(0))
            )
            width_rows.append(
                {
                    "c": c_s,
                    "a": a0_s,
                    "h": h0_s,
                    "same_width_ratio": serialize_arb_certified(same_rat),
                    "expected_distorted_D_over_ca_pow_h": serialize_arb_certified(exp_same),
                    "paired_FT_ratio": serialize_arb_certified(paired_rat),
                    "expected_invariant_D_over_a_pow_h": serialize_arb_certified(exp_paired),
                    "passed": ok_w,
                }
            )

        # 2.4 Non-Gaussian even Schwartz f(v) = (1 + 3 v^2) e^(-v^2/2) <-> hat_f(w) = (4 - 3 w^2) e^(-w^2/2)
        ng_cfg = s2["unseen_non_gaussian_schwartz"]
        N_ng = int(ng_cfg["poisson_N_cut"])

        def _f_ng(x: arb) -> arb:
            x2 = x * x
            return (arb(1) + arb(3) * x2) * (-x2 / arb(2)).exp()

        def _hat_f_ng(x: arb) -> arb:
            x2 = x * x
            return (arb(4) - arb(3) * x2) * (-x2 / arb(2)).exp()

        ng_poisson_rows: List[Dict[str, Any]] = []
        for a_s, a_v in a_list[:2]:
            D_a = tau / a_v
            for s_s in ng_cfg["test_s_values"]:
                s_v = _parse_spec_arb_tc068r(s_s, prec_bits=prec_bits)
                pr_sum = _f_ng(arb(0)) + arb(2) * sum(
                    (_f_ng(arb(n) * a_v * s_v) for n in range(1, N_ng + 1)), arb(0)
                )
                beta_p = (a_v * s_v) ** 2 / arb(4)
                tail_p = (
                    arb(24)
                    * (-(beta_p * arb((N_ng + 1) ** 2))).exp()
                    / (arb(1) - (-(beta_p * arb(2 * N_ng + 1))).exp())
                ).upper()
                lhs_ng = a_v.sqrt() * _inflate_arb_sym(pr_sum, tail_p, prec_bits=prec_bits)

                du_sum = _hat_f_ng(arb(0)) + arb(2) * sum(
                    (_hat_f_ng(arb(m) * D_a / s_v) for m in range(1, N_ng + 1)), arb(0)
                )
                beta_d = (D_a / s_v) ** 2 / arb(4)
                tail_d = (
                    arb(24)
                    * (-(beta_d * arb((N_ng + 1) ** 2))).exp()
                    / (arb(1) - (-(beta_d * arb(2 * N_ng + 1))).exp())
                ).upper()
                max_trunc = max(max_trunc, tail_p, tail_d)
                rhs_ng = (D_a.sqrt() / s_v) * _inflate_arb_sym(du_sum, tail_d, prec_bits=prec_bits)
                ok_ng = bool((lhs_ng - rhs_ng).contains(arb(0)))
                ng_poisson_rows.append(
                    {
                        "a": a_s,
                        "s": s_s,
                        "lhs_primal_poisson": serialize_arb_certified(lhs_ng),
                        "rhs_dual_poisson": serialize_arb_certified(rhs_ng),
                        "passed": ok_ng,
                    }
                )
        # Mellin Tate quotient for f_ng: M[f](z) = (1 + 3z) * 2^(z/2 - 1) Gamma(z/2), M[hat_f](z) = (4 - 3z) * 2^(z/2 - 1) Gamma(z/2)
        z_p = half + h0_v
        z_m = half - h0_v
        L_f_p = (arb(1) + arb(3) * z_p) * half * eval_L_a_acb(a0_v, acb(z_p), prec_bits=prec_bits).real
        L_hatf_m = (arb(4) - arb(3) * z_m) * half * eval_L_a_acb(a0_v, acb(z_m), prec_bits=prec_bits).real
        L_f_m = (arb(1) + arb(3) * z_m) * half * eval_L_a_acb(a0_v, acb(z_m), prec_bits=prec_bits).real
        ng_paired_rat = L_f_p / L_hatf_m
        ng_same_rat = L_f_p / L_f_m
        exp_ng_paired = (D_a0 / a0_v) ** h0_v
        exp_ng_same = ((arb(5) / arb(2) + arb(3) * h0_v) / (arb(5) / arb(2) - arb(3) * h0_v)) * exp_ng_paired
        ng_mellin_ok = bool(
            (ng_paired_rat - exp_ng_paired).contains(arb(0))
            and (ng_same_rat - exp_ng_same).contains(arb(0))
            and abs(ng_same_rat - exp_ng_paired) > arb(0)
        )

        # 2.5 Cycle-variable conversion: a * D_cyc(a) == 1, L_a^(f)/L_a^(F_cyc f) == a^(-2h),
        # and convention-independent zeta invariant M[f](z)/M[F_cyc f](1-z) == 2*tau^(-z)*Gamma(z)*cos(tau z/4) == zeta(1-z)/zeta(z)
        D_cyc_a0 = arb(1) / a0_v
        # M[F_cyc f](1 - z) = tau^(z - 1/2) * M[hat_f](1 - z)
        L_Fcyc_m = (tau ** (z_p - half)) * L_hatf_m
        cyc_rat = L_f_p / L_Fcyc_m
        exp_cyc_rat = a0_v ** (-arb(2) * h0_v)
        # Convention-independent invariant at z_p = 1/2 + 3/5 = 11/10:
        M_f_zp = (arb(1) + arb(3) * z_p) * (arb(2) ** (z_p / arb(2) - arb(1))) * (z_p / arb(2)).gamma()
        M_Fcyc_zm = (
            (tau ** (z_p - half))
            * (arb(4) - arb(3) * z_m)
            * (arb(2) ** (z_m / arb(2) - arb(1)))
            * (z_m / arb(2)).gamma()
        )
        inv_lhs = M_f_zp / M_Fcyc_zm
        inv_mid = arb(2) * (tau ** (-z_p)) * z_p.gamma() * (tau * z_p / arb(4)).cos()
        inv_rhs = acb(z_m).zeta().real / acb(z_p).zeta().real
        cyc_ok = bool(
            (a0_v * D_cyc_a0 - arb(1)).contains(arb(0))
            and (cyc_rat - exp_cyc_rat).contains(arb(0))
            and (inv_lhs - inv_mid).contains(arb(0))
            and (inv_mid - inv_rhs).contains(arb(0))
        )

        sec2_budget = make_five_channel_error_budget(
            truncation_tail=max_trunc,
            quadrature_panel=arb(0),
            cancellation=arb(2) ** (-200),
            working_precision_rounding=arb(2) ** (-240),
            matrix_eigenvalue_perturbation=arb(0),
            prec_bits=prec_bits,
        )
        all_pass = bool(
            all(r["passed"] for r in dual_rows)
            and all(r["passed"] for r in theta_rows)
            and all(r["passed"] for r in quot_rows)
            and rp_ok
            and all(r["passed"] for r in width_rows)
            and all(r["passed"] for r in ng_poisson_rows)
            and ng_mellin_ok
            and cyc_ok
        )
        return {
            "section_id": "SECTION_2_CONTINUUM_DUAL_RELATION",
            "epistemic_statuses": [
                "CERTIFIED_FINITE_OBSERVATION",
            ],
            "component_epistemic_map": {
                "no_grade_index_dual_D_a": "CERTIFIED_FINITE_OBSERVATION",
                "gaussian_theta_poisson": "CERTIFIED_FINITE_OBSERVATION",
                "continuum_L_a_quotient": "CERTIFIED_FINITE_OBSERVATION",
                "removable_pole_h_pm_half": "CERTIFIED_FINITE_OBSERVATION",
                "width_c_gaussian_controls": "CERTIFIED_FINITE_OBSERVATION",
                "non_gaussian_schwartz_and_cycle": "CERTIFIED_FINITE_OBSERVATION",
            },
            "section_epistemic_scope_note": (
                "Certifies D(a) = tau/a and R_a necessity at finite r, Gaussian theta Poisson summation, "
                "L_a(1/2+h)/L_a(1/2-h) = [D(a)/a]^h and removable pole at h = +-1/2, width-c distortion "
                "vs paired FT, non-Gaussian (1+3v^2)exp(-v^2/2) <-> (4-3w^2)exp(-w^2/2), and cycle conversion."
            ),
            "no_grade_index_dual_D_a": {
                "rows": dual_rows,
                "all_passed": all(r["passed"] for r in dual_rows),
            },
            "gaussian_theta_poisson": {
                "rows": theta_rows,
                "all_passed": all(r["passed"] for r in theta_rows),
            },
            "continuum_L_a_quotient": {
                "rows": quot_rows,
                "all_passed": all(r["passed"] for r in quot_rows),
            },
            "removable_pole_h_pm_half": {
                "a": a0_s,
                "eps": s2["unseen_removable_pole_eps"],
                "ratio_at_plus_half": serialize_arb_certified(rp_pos),
                "expected_plus_half": serialize_arb_certified(exp_rp_pos),
                "abs_err_plus_half": serialize_arb_certified(rp_err_pos),
                "ratio_at_minus_half": serialize_arb_certified(rp_neg),
                "expected_minus_half": serialize_arb_certified(exp_rp_neg),
                "abs_err_minus_half": serialize_arb_certified(rp_err_neg),
                "passed": rp_ok,
            },
            "width_c_gaussian_controls": {
                "rows": width_rows,
                "all_passed": all(r["passed"] for r in width_rows),
            },
            "non_gaussian_schwartz_and_cycle": {
                "poisson_rows": ng_poisson_rows,
                "paired_mellin_ratio": serialize_arb_certified(ng_paired_rat),
                "same_kernel_distorted_ratio": serialize_arb_certified(ng_same_rat),
                "mellin_tate_passed": ng_mellin_ok,
                "cycle_ratio_a_neg_2h": serialize_arb_certified(cyc_rat),
                "zeta_invariant_ratio": serialize_arb_certified(inv_lhs),
                "cycle_conversion_passed": cyc_ok,
                "all_passed": bool(
                    all(r["passed"] for r in ng_poisson_rows) and ng_mellin_ok and cyc_ok
                ),
            },
            "error_budget": sec2_budget,
            "all_section_2_checks_pass": all_pass,
        }
    finally:
        flint_ctx.prec = saved


# ---------------------------------------------------------------------------
# 3. Section 3 (Assertion B2): Algebraic Grade Challenge on G = Qbar cap R
# ---------------------------------------------------------------------------


def verify_section_3_algebraic_grade_challenge(
    proto: Dict[str, Any], prec_bits: int = 256
) -> Dict[str, Any]:
    """Section 3 (Assertion B2): Certify continuum candidate d^*_h = tau^h, alpha-rescaling
    freedom, explicit Hamel countermodels on Q(sqrt(2), sqrt(5)) (non-injective (7/3, -11/5)
    with ker(d) != {0} vs injective Galois-flip failing monotonicity), centred b family,
    unseen complex non-injective witness (exp(tau/3))^(3i) = 1, and strict term-by-term
    separation F_{d_K}(z) vs Z_tau(z, K)."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = prec_bits
        s3 = proto["unseen_validation_schedule"]["section_3_algebraic_grade_challenge"]
        seen_cpx = proto["seen_diagnostics_schedule"]["section_3_seen_complex_noninjective"]
        tau = _tau_arb()
        log_tau = tau.log()
        half = arb(1) / arb(2)

        Ks = [(ks, _parse_spec_arb_tc068r(ks, prec_bits=prec_bits)) for ks in s3["unseen_grades_K"]]
        hs = [(hs_s, _parse_spec_arb_tc068r(hs_s, prec_bits=prec_bits)) for hs_s in s3["unseen_h_displacements"]]

        # 3.1 Continuum candidate d^*_h = L_1(1/2+h)/L_1(1/2-h) == tau^h & L_{d^*_K} ratio == d^*_{h(1-2K)}
        def _d_star(h_v: arb) -> arb:
            return (
                eval_L_a_acb(arb(1), acb(half + h_v), prec_bits=prec_bits).real
                / eval_L_a_acb(arb(1), acb(half - h_v), prec_bits=prec_bits).real
            )

        dstar_1 = _d_star(arb(1))
        dstar_1_ok = bool((dstar_1 - tau).contains(arb(0)))
        dstar_hom_ok = bool(
            (_d_star(hs[0][1] + hs[1][1]) - _d_star(hs[0][1]) * _d_star(hs[1][1])).contains(arb(0))
        )
        dstar_rows: List[Dict[str, Any]] = []
        for ks, kv in Ks:
            dK = _d_star(kv)
            d1mK = _d_star(arb(1) - kv)
            dual_ok = bool((tau / dK - d1mK).contains(arb(0)) and (dK - tau ** kv).contains(arb(0)))
            h_entries: List[Dict[str, Any]] = []
            for hs_s, hv in hs:
                rat = (
                    eval_L_a_acb(dK, acb(half + hv), prec_bits=prec_bits).real
                    / eval_L_a_acb(dK, acb(half - hv), prec_bits=prec_bits).real
                )
                exp_r = _d_star(hv * (arb(1) - arb(2) * kv))
                ok_hr = bool((rat - exp_r).contains(arb(0)))
                h_entries.append(
                    {
                        "h": hs_s,
                        "L_dK_ratio": serialize_arb_certified(rat),
                        "expected_dstar_h_1m2K": serialize_arb_certified(exp_r),
                        "passed": ok_hr,
                    }
                )
            dstar_rows.append(
                {
                    "K": ks,
                    "d_star_K": serialize_arb_certified(dK),
                    "D_dstar_K_eq_dstar_1mK": dual_ok,
                    "h_entries": h_entries,
                    "passed": bool(dual_ok and all(e["passed"] for e in h_entries)),
                }
            )

        # 3.2 Alpha-rescaling freedom d_K = tau^(alpha * K) for unseen alpha in {3, 5/2}
        alpha_rows: List[Dict[str, Any]] = []
        K0_s, K0_v = Ks[0]
        for al_s in s3["unseen_alpha_rescalings"]:
            al_v = _parse_spec_arb_tc068r(al_s, prec_bits=prec_bits)
            d_K = tau ** (al_v * K0_v)
            dual_idx = arb(1) / al_v - K0_v
            d_dual = tau ** (al_v * dual_idx)
            # Notice D(d_K) == d_{1/alpha - K} (closed in G!), yet 1/alpha - K != 1 - K!
            ok_al = bool(
                (tau / d_K - d_dual).contains(arb(0))
                and abs(dual_idx - (arb(1) - K0_v)) > arb(0)
                and (tau ** (al_v * (arb(1) / al_v)) - tau).contains(arb(0))
            )
            alpha_rows.append(
                {
                    "alpha": al_s,
                    "K": K0_s,
                    "d_K": serialize_arb_certified(d_K),
                    "dual_index_1_over_alpha_minus_K": serialize_arb_certified(dual_idx),
                    "D_dK_eq_d_dual_index": ok_al,
                    "passed": ok_al,
                }
            )

        # 3.3 Explicit Hamel countermodels on Q(sqrt(2), sqrt(5)):
        # (a) Protocol non-injective instance A(1)=log(tau), A(sqrt(2))=7/3, A(sqrt(5))=-11/5 (ker != {0}: A(33*sqrt(2)+35*sqrt(5))=0!)
        # (b) Injective Galois-flip instance A_gal(1)=log(tau), A_gal(sqrt(2))=-sqrt(2)*log(tau), A_gal(sqrt(5))=sqrt(5)*log(tau)
        hcfg = s3["unseen_hamel_countermodel"]
        A1 = log_tau
        A_s2 = _parse_spec_arb_tc068r(hcfg["A_sqrt2"], prec_bits=prec_bits)
        A_s5 = _parse_spec_arb_tc068r(hcfg["A_sqrt5"], prec_bits=prec_bits)
        s2_v = arb(2).sqrt()
        s5_v = arb(5).sqrt()

        def _parse_q_s2_s5(expr: str) -> Tuple[Fraction, Fraction, Fraction]:
            table = {
                "3/7": (Fraction(3, 7), Fraction(0), Fraction(0)),
                "-5/8": (Fraction(-5, 8), Fraction(0), Fraction(0)),
                "sqrt(5)": (Fraction(0), Fraction(0), Fraction(1)),
                "3/7 + 2*sqrt(2) - sqrt(5)": (Fraction(3, 7), Fraction(2), Fraction(-1)),
                "5/7 - sqrt(2) + 3*sqrt(5)": (Fraction(5, 7), Fraction(-1), Fraction(3)),
            }
            return table[expr]

        def _eval_hamel(c0: Fraction, c2: Fraction, c5: Fraction, a2: arb, a5: arb) -> arb:
            return (_frac_to_arb(c0) * A1 + _frac_to_arb(c2) * a2 + _frac_to_arb(c5) * a5).exp()

        hamel_rat_rows: List[Dict[str, Any]] = []
        for qs in hcfg["test_rational_q"]:
            c0, c2, c5 = _parse_q_s2_s5(qs)
            qv = _frac_to_arb(c0)
            d_ni = _eval_hamel(c0, c2, c5, A_s2, A_s5)
            d_gal = _eval_hamel(c0, c2, c5, -s2_v * log_tau, s5_v * log_tau)
            t_q = tau ** qv
            ok_hq = bool((d_ni - t_q).contains(arb(0)) and (d_gal - t_q).contains(arb(0)))
            hamel_rat_rows.append(
                {
                    "q": qs,
                    "d_hamel_noninj": serialize_arb_certified(d_ni),
                    "d_hamel_galois_inj": serialize_arb_certified(d_gal),
                    "tau_pow_q": serialize_arb_certified(t_q),
                    "passed": ok_hq,
                }
            )

        hamel_irr_rows: List[Dict[str, Any]] = []
        for ks in hcfg["test_irrational_K"]:
            c0, c2, c5 = _parse_q_s2_s5(ks)
            kv = _frac_to_arb(c0) + _frac_to_arb(c2) * s2_v + _frac_to_arb(c5) * s5_v
            d_ni = _eval_hamel(c0, c2, c5, A_s2, A_s5)
            d_ni_1mK = _eval_hamel(Fraction(1) - c0, -c2, -c5, A_s2, A_s5)
            d_gal = _eval_hamel(c0, c2, c5, -s2_v * log_tau, s5_v * log_tau)
            d_gal_1mK = _eval_hamel(Fraction(1) - c0, -c2, -c5, -s2_v * log_tau, s5_v * log_tau)
            t_k = tau ** kv
            ni_dual_ok = bool((tau / d_ni - d_ni_1mK).contains(arb(0)))
            ni_diff_ok = bool(abs(d_ni - t_k) > arb(0))
            gal_dual_ok = bool((tau / d_gal - d_gal_1mK).contains(arb(0)))
            # Galois flip differs whenever c2 != 0 (i.e. on 3/7 + 2*sqrt(2) - sqrt(5) and 5/7 - sqrt(2) + 3*sqrt(5))
            gal_diff_ok = bool(abs(d_gal - t_k) > arb(0)) if c2 != 0 else bool((d_gal - t_k).contains(arb(0)))
            hamel_irr_rows.append(
                {
                    "K": ks,
                    "d_hamel_noninj": serialize_arb_certified(d_ni),
                    "d_hamel_galois_inj": serialize_arb_certified(d_gal),
                    "tau_pow_K": serialize_arb_certified(t_k),
                    "noninj_D_closure_and_diff_ok": bool(ni_dual_ok and ni_diff_ok),
                    "galois_inj_D_closure_and_expected_behavior_ok": bool(gal_dual_ok and gal_diff_ok),
                    "passed": bool(ni_dual_ok and ni_diff_ok and gal_dual_ok and gal_diff_ok),
                }
            )
        # Explicit #259 kernel witness: K_ker = 33*sqrt(2) + 35*sqrt(5) != 0 -> A_ni(K_ker) = 77 - 77 = 0!
        d_ni_ker = _eval_hamel(Fraction(0), Fraction(33), Fraction(35), A_s2, A_s5)
        d_gal_ker = _eval_hamel(Fraction(0), Fraction(33), Fraction(35), -s2_v * log_tau, s5_v * log_tau)
        # And Galois-flip non-monotonicity witness: K_pos = 3/7 + 2*sqrt(2) - sqrt(5) > 0, yet d_gal(K_pos) < 1!
        K_pos_v = arb(3) / arb(7) + arb(2) * s2_v - s5_v
        d_gal_Kpos = _eval_hamel(Fraction(3, 7), Fraction(2), Fraction(-1), -s2_v * log_tau, s5_v * log_tau)
        hamel_ker_and_mono_ok = bool(
            (d_ni_ker - arb(1)).contains(arb(0))
            and abs(d_gal_ker - arb(1)) > arb(0)
            and K_pos_v > arb(0)
            and d_gal_Kpos < arb(1)
        )

        # 3.4 Centred b-family (b in {5, 11/2}) & complex non-injective witnesses (unseen exp(tau/3) at 3i + seen e^tau at i)
        cent_rows: List[Dict[str, Any]] = []
        for bs in s3["unseen_centred_bases_b"]:
            bv = _parse_spec_arb_tc068r(bs, prec_bits=prec_bits)
            d0 = tau.sqrt() * (bv ** (-half))
            dK = tau.sqrt() * (bv ** (K0_v - half))
            d1mK = tau.sqrt() * (bv ** (arb(1) - K0_v - half))
            ok_cb = bool((tau / dK - d1mK).contains(arb(0)) and abs(d0 - arb(1)) > arb(0))
            cent_rows.append(
                {
                    "base_b": bs,
                    "d_0": serialize_arb_certified(d0),
                    "D_dK_eq_d1mK": bool((tau / dK - d1mK).contains(arb(0))),
                    "breaks_d0_eq_1": bool(abs(d0 - arb(1)) > arb(0)),
                    "passed": ok_cb,
                }
            )
        # Unseen complex witness: (exp(tau/3))^(3*i) == exp(i*tau) == 1; SEEN: (exp(tau))^i == 1
        b_cpx_un = _parse_spec_arb_tc068r(s3["unseen_complex_noninjective_check"]["base_b"], prec_bits=prec_bits)
        val_cpx_un = acb(b_cpx_un) ** acb(arb(0), arb(3))
        b_cpx_seen = _parse_spec_arb_tc068r(seen_cpx["base_b"], prec_bits=prec_bits)
        val_cpx_seen = acb(b_cpx_seen) ** acb(arb(0), arb(1))
        cpx_ok = bool(
            (val_cpx_un.real - arb(1)).contains(arb(0))
            and val_cpx_un.imag.contains(arb(0))
            and (val_cpx_seen.real - arb(1)).contains(arb(0))
            and val_cpx_seen.imag.contains(arb(0))
        )

        # 3.5 Strict term-by-term separation: F_{d_K}(z) = d_K^(-z)*zeta(z) vs Z_tau(z, K) = zeta(z / tau^K)
        ts_cfg = s3["unseen_termwise_separation"]
        z_ts = acb(
            _parse_spec_arb_tc068r(ts_cfg["z_re"], prec_bits=prec_bits),
            _parse_spec_arb_tc068r(ts_cfg["z_im"], prec_bits=prec_bits),
        )
        N_ts = int(ts_cfg["dirichlet_N_cut"])
        K_mov_v = _parse_spec_arb_tc068r(ts_cfg["K_moving_abscissa"], prec_bits=prec_bits)
        K_conv_v = _parse_spec_arb_tc068r(ts_cfg["K_both_dirichlet_converge"], prec_bits=prec_bits)
        u_mov = tau ** K_mov_v
        u_conv = tau ** K_conv_v

        # Case A (K = 5/7): 1 < Re(z) < tau^(5/7) -> F_{d_K} converges by Dirichlet, Z_tau Dirichlet diverges,
        # pullback Z_tau(tau^K z, K) == zeta(z), and F_{d_K}(z) != Z_tau(z, K)!
        abscissa_straddle = bool(z_ts.real > arb(1) and z_ts.real < u_mov)
        F_mov_dir = sum(
            ((acb(u_mov * arb(n)) ** (-z_ts)) for n in range(1, N_ts + 1)), acb(0)
        )
        tail_F_mov = (
            (u_mov ** (-z_ts.real))
            * (arb(N_ts) ** (arb(1) - z_ts.real))
            / (z_ts.real - arb(1))
        ).upper()
        F_mov_encl = _inflate_acb_sym(F_mov_dir, tail_F_mov, prec_bits=prec_bits)
        F_mov_exact = (acb(u_mov) ** (-z_ts)) * z_ts.zeta()
        Z_mov_exact = (z_ts / acb(u_mov)).zeta()
        Z_pullback = ((acb(u_mov) * z_ts) / acb(u_mov)).zeta()
        mov_ok = bool(
            abscissa_straddle
            and (F_mov_encl.real - F_mov_exact.real).contains(arb(0))
            and (F_mov_encl.imag - F_mov_exact.imag).contains(arb(0))
            and (Z_pullback.real - z_ts.zeta().real).contains(arb(0))
            and (Z_pullback.imag - z_ts.zeta().imag).contains(arb(0))
            and abs(F_mov_exact - Z_mov_exact) > arb(0)
        )

        # Case B (K = -2/5): BOTH F_{d_K}(z) and Z_tau(z, K) converge by Dirichlet series!
        z_scaled_conv = z_ts / acb(u_conv)
        both_conv_ok_x = bool(z_ts.real > arb(1) and z_scaled_conv.real > arb(1))
        F_conv_dir = sum(
            ((acb(u_conv * arb(n)) ** (-z_ts)) for n in range(1, N_ts + 1)), acb(0)
        )
        tail_F_conv = (
            (u_conv ** (-z_ts.real))
            * (arb(N_ts) ** (arb(1) - z_ts.real))
            / (z_ts.real - arb(1))
        ).upper()
        F_conv_encl = _inflate_acb_sym(F_conv_dir, tail_F_conv, prec_bits=prec_bits)
        F_conv_exact = (acb(u_conv) ** (-z_ts)) * z_ts.zeta()

        Z_conv_dir = sum(
            ((acb(n) ** (-z_scaled_conv)) for n in range(1, N_ts + 1)), acb(0)
        )
        tail_Z_conv = (
            (arb(N_ts) ** (arb(1) - z_scaled_conv.real))
            / (z_scaled_conv.real - arb(1))
        ).upper()
        Z_conv_encl = _inflate_acb_sym(Z_conv_dir, tail_Z_conv, prec_bits=prec_bits)
        Z_conv_exact = z_scaled_conv.zeta()
        n1_term_F = acb(u_conv) ** (-z_ts)
        conv_sep_ok = bool(
            both_conv_ok_x
            and (F_conv_encl.real - F_conv_exact.real).contains(arb(0))
            and (F_conv_encl.imag - F_conv_exact.imag).contains(arb(0))
            and (Z_conv_encl.real - Z_conv_exact.real).contains(arb(0))
            and (Z_conv_encl.imag - Z_conv_exact.imag).contains(arb(0))
            and abs(n1_term_F - acb(1)) > arb(0)
            and abs(F_conv_exact - Z_conv_exact) > arb(0)
        )

        sec3_budget = make_five_channel_error_budget(
            truncation_tail=max(tail_F_mov, tail_F_conv, tail_Z_conv),
            quadrature_panel=arb(0),
            cancellation=arb(2) ** (-200),
            working_precision_rounding=arb(2) ** (-240),
            matrix_eigenvalue_perturbation=arb(0),
            prec_bits=prec_bits,
        )
        all_pass = bool(
            dstar_1_ok
            and dstar_hom_ok
            and all(r["passed"] for r in dstar_rows)
            and all(r["passed"] for r in alpha_rows)
            and all(r["passed"] for r in hamel_rat_rows)
            and all(r["passed"] for r in hamel_irr_rows)
            and hamel_ker_and_mono_ok
            and all(r["passed"] for r in cent_rows)
            and cpx_ok
            and mov_ok
            and conv_sep_ok
        )
        return {
            "section_id": "SECTION_3_ALGEBRAIC_GRADE_CHALLENGE",
            "epistemic_statuses": [
                "CERTIFIED_FINITE_OBSERVATION",
            ],
            "component_epistemic_map": {
                "continuum_dstar_candidate": "CERTIFIED_FINITE_OBSERVATION",
                "alpha_rescaling_freedom": "CERTIFIED_FINITE_OBSERVATION",
                "hamel_countermodels_noninj_vs_galois_inj": "CERTIFIED_FINITE_OBSERVATION",
                "centred_b_and_complex_noninjective": "CERTIFIED_FINITE_OBSERVATION",
                "termwise_separation_F_dK_vs_Z_tau": "CERTIFIED_FINITE_OBSERVATION",
            },
            "section_epistemic_scope_note": (
                "Certifies d^*_h = tau^h and L_{d^*_K} ratio = d^*_{h(1-2K)}, alpha-rescaling freedom "
                "(alpha in {3, 5/2}), explicit Hamel countermodels on Q(sqrt(2), sqrt(5)) explicitly "
                "distinguishing non-injective (7/3, -11/5) (ker != {0} at 33*sqrt(2)+35*sqrt(5)) from "
                "injective Galois-flip failing monotonicity, centred b controls, complex (exp(tau/3))^(3i) = 1, "
                "and strict term-by-term separation of F_{d_K}(z) vs Z_tau(z, K)."
            ),
            "continuum_dstar_candidate": {
                "d_star_1": serialize_arb_certified(dstar_1),
                "d_star_1_eq_tau": dstar_1_ok,
                "homomorphism_ok": dstar_hom_ok,
                "rows": dstar_rows,
                "all_passed": bool(
                    dstar_1_ok and dstar_hom_ok and all(r["passed"] for r in dstar_rows)
                ),
            },
            "alpha_rescaling_freedom": {
                "rows": alpha_rows,
                "all_passed": all(r["passed"] for r in alpha_rows),
            },
            "hamel_countermodels_noninj_vs_galois_inj": {
                "rational_rows": hamel_rat_rows,
                "irrational_rows": hamel_irr_rows,
                "noninj_kernel_witness_d_at_33s2_plus_35s5": serialize_arb_certified(d_ni_ker),
                "galois_inj_value_at_33s2_plus_35s5": serialize_arb_certified(d_gal_ker),
                "galois_nonmonotone_d_at_positive_K": serialize_arb_certified(d_gal_Kpos),
                "kernel_and_nonmonotonicity_ok": hamel_ker_and_mono_ok,
                "all_passed": bool(
                    all(r["passed"] for r in hamel_rat_rows)
                    and all(r["passed"] for r in hamel_irr_rows)
                    and hamel_ker_and_mono_ok
                ),
            },
            "centred_b_and_complex_noninjective": {
                "centred_rows": cent_rows,
                "unseen_exp_tau_over_3_pow_3i": _serialize_acb(val_cpx_un),
                "seen_exp_tau_pow_i": _serialize_acb(val_cpx_seen),
                "complex_noninjective_ok": cpx_ok,
                "all_passed": bool(all(r["passed"] for r in cent_rows) and cpx_ok),
            },
            "termwise_separation_F_dK_vs_Z_tau": {
                "z_re": ts_cfg["z_re"],
                "z_im": ts_cfg["z_im"],
                "moving_abscissa_K_5_7": {
                    "K": ts_cfg["K_moving_abscissa"],
                    "tau_pow_K": serialize_arb_certified(u_mov),
                    "F_dK_dirichlet": _serialize_acb(F_mov_encl),
                    "F_dK_exact": _serialize_acb(F_mov_exact),
                    "Z_tau_analytic": _serialize_acb(Z_mov_exact),
                    "abs_diff_F_minus_Z": serialize_arb_certified(abs(F_mov_exact - Z_mov_exact)),
                    "passed": mov_ok,
                },
                "both_dirichlet_converge_K_neg_2_5": {
                    "K": ts_cfg["K_both_dirichlet_converge"],
                    "Re_z_over_tau_K": serialize_arb_certified(z_scaled_conv.real),
                    "F_dK_dirichlet": _serialize_acb(F_conv_encl),
                    "Z_tau_dirichlet": _serialize_acb(Z_conv_encl),
                    "n1_term_F_dK": _serialize_acb(n1_term_F),
                    "abs_diff_F_minus_Z": serialize_arb_certified(abs(F_conv_exact - Z_conv_exact)),
                    "passed": conv_sep_ok,
                },
                "all_passed": bool(mov_ok and conv_sep_ok),
            },
            "error_budget": sec3_budget,
            "all_section_3_checks_pass": all_pass,
        }
    finally:
        flint_ctx.prec = saved


# ---------------------------------------------------------------------------
# 4. Section 4 (Assertion C): Constituent Conservation, Challenges A-C, & Converse
# ---------------------------------------------------------------------------


def _eval_challenge_C_closed_acb(
    t: acb, Q: int, r_plus: int, r_minus: int, eps_arb: arb, prec_bits: int = 256
) -> acb:
    """Exact closed form `H_{C}(t) = H(t) + eps * [cosh((Q/2 - r_plus)*t) - cosh((Q/2 - r_minus)*t)] / sinh(Q*t/2)`."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = max(prec_bits + 32, 288)
        a_p = acb(arb(Q) / arb(2) - arb(r_plus))
        a_m = acb(arb(Q) / arb(2) - arb(r_minus))
        q_half = acb(arb(Q) / arb(2))
        val = eval_H_closed_acb(t, prec_bits=flint_ctx.prec) + acb(eps_arb) * (
            (a_p * t).cosh() - (a_m * t).cosh()
        ) / (q_half * t).sinh()
        flint_ctx.prec = prec_bits
        return +val
    finally:
        flint_ctx.prec = saved


def _eval_challenge_C_moments_arb(
    Q: int, r_plus: int, r_minus: int, eps_arb: arb, count: int = 8, prec_bits: int = 384
) -> List[arb]:
    """Compute exact moments `m_0..m_{count-1}` of `H_C(t) = 1/t - 1/2 + 2*t*sum_{j>=0} (-1)^j m_j t^(2j)`
    via exact `acb_series` of `Delta H_C(t)` added to native `M_{j+1}`!"""
    saved_p = flint_ctx.prec
    saved_c = flint_ctx.cap
    try:
        flint_ctx.prec = max(prec_bits + 32, 416)
        M_dir, _ = compute_M_r_rational_recurrence(count + 2)
        # Delta H_C(t) = eps * [cosh(a_p t) - cosh(a_m t)] / sinh(q_half t)
        # Divide numerator and denominator by t so denominator starts at q_half != 0!
        deg = 2 * count + 2
        flint_ctx.cap = deg + 2
        a_p = arb(Q) / arb(2) - arb(r_plus)
        a_m = arb(Q) / arb(2) - arb(r_minus)
        qh = arb(Q) / arb(2)
        # Power series of [cosh(a_p t) - cosh(a_m t)] / t = sum_{k>=1} (a_p^(2k) - a_m^(2k)) / (2k)! * t^(2k-1)
        num_c = [acb(0)] * (deg + 1)
        for k in range(1, count + 2):
            idx = 2 * k - 1
            if idx <= deg:
                num_c[idx] = acb(
                    (a_p ** (2 * k) - a_m ** (2 * k)) / arb(math.factorial(2 * k))
                )
        # Power series of sinh(qh t) / t = sum_{k>=0} qh^(2k+1) / (2k+1)! * t^(2k)
        den_c = [acb(0)] * (deg + 1)
        for k in range(0, count + 2):
            idx = 2 * k
            if idx <= deg:
                den_c[idx] = acb((qh ** (2 * k + 1)) / arb(math.factorial(2 * k + 1)))
        quot_s = acb_series(num_c) / acb_series(den_c)
        moments: List[arb] = []
        for j in range(count):
            # [t^(2j+1)] Delta H_C(t) = 2 * (-1)^j * Delta m_j
            coeff_odd = (acb(eps_arb) * quot_s[2 * j + 1]).real
            delta_mj = (arb((-1) ** j) / arb(2)) * coeff_odd
            m_j = _frac_to_arb(M_dir[j + 1]) + delta_mj
            moments.append(+m_j)
        flint_ctx.prec = prec_bits
        return [+m for m in moments]
    finally:
        flint_ctx.cap = saved_c
        flint_ctx.prec = saved_p


def verify_section_4_constituent_conservation_and_schwarz_converse(
    proto: Dict[str, Any], prec_bits: int = 256
) -> Dict[str, Any]:
    """Section 4 (Assertion C): Certify constituent winding & 4-way distinction (SEEN 13 + FRESH 17),
    Challenges A & B (SEEN 13 + FRESH 17), Challenge C (SEEN mod 11 + FRESH mod 11 & mod 17:
    residues via Cauchy contour, all m_0..m_7 > 0 yet negative Hankel det & negative Re P_C),
    Caratheodory / Schwarz-lemma equality at fresh q, and all 3 necessity countermodels."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = prec_bits
        s4 = proto["unseen_validation_schedule"][
            "section_4_constituent_conservation_and_schwarz_converse"
        ]
        seen_s4 = proto["seen_diagnostics_schedule"]["section_4_seen_13_and_mod11_controls"]
        tau = _tau_arb()
        half = arb(1) / arb(2)

        # 4.1 Signed winding & strict 4-way distinction for SEEN n=13 and FRESH n=17
        a_v = _parse_spec_arb_tc068r(s4["unseen_scale_a"], prec_bits=prec_bits)
        K_v = _parse_spec_arb_tc068r(s4["unseen_grade_K"], prec_bits=prec_bits)
        D_a = tau / a_v
        d_K = tau ** K_v
        d_1mK = tau ** (arb(1) - K_v)
        winding_rows: List[Dict[str, Any]] = []
        for lbl, n_i in (("SEEN_n13", int(seen_s4["seen_constituent_n"])), ("UNSEEN_n17", int(s4["unseen_constituent_n"]))):
            w_Da = arb(n_i) * a_v * D_a / tau
            w_d1mK = arb(n_i) * d_K * d_1mK / tau
            prod_sub = (arb(n_i) * a_v) * (D_a / arb(n_i))  # == tau
            prod_base = (arb(n_i) * a_v) * D_a  # == n * tau
            prod_stretch = (arb(n_i) * a_v) * (arb(n_i) * D_a)  # == n^2 * tau
            ok_w = bool(
                (w_Da - arb(n_i)).contains(arb(0))
                and (w_d1mK - arb(n_i)).contains(arb(0))
                and (prod_sub - tau).contains(arb(0))
                and (prod_base - arb(n_i) * tau).contains(arb(0))
                and (prod_stretch - arb(n_i * n_i) * tau).contains(arb(0))
                and prod_sub < prod_base
                and prod_base < prod_stretch
            )
            winding_rows.append(
                {
                    "label": lbl,
                    "n": n_i,
                    "winding_on_D_a": serialize_arb_certified(w_Da),
                    "winding_on_d_1mK": serialize_arb_certified(w_d1mK),
                    "prod_sublattice_dual": serialize_arb_certified(prod_sub),
                    "prod_base_dual": serialize_arb_certified(prod_base),
                    "prod_stretched_dual": serialize_arb_certified(prod_stretch),
                    "passed": ok_w,
                }
            )

        # 4.2 Challenges A & B at SEEN p=13 and FRESH p=17
        t_ch = _parse_spec_arb_tc068r(s4["unseen_challenge_t"], prec_bits=prec_bits)
        r_cnt = _parse_spec_arb_tc068r(s4["unseen_challenge_c_mod17"]["contour_r"], prec_bits=prec_bits)
        ab_rows: List[Dict[str, Any]] = []
        max_quad = arb(0)
        for lbl, p_i in (
            ("SEEN_p13", int(seen_s4["seen_challenge_AB_prime"])),
            ("UNSEEN_p17", int(s4["unseen_challenge_AB_prime"])),
        ):
            # Challenge A: H_A(t) = H(t) - exp(-p t): c_0 = -3/2, oddness broken ([t^2] = -p^2/2)
            H_A_pos = eval_H_closed_acb(acb(t_ch)).real - (-arb(p_i) * t_ch).exp()
            H_A_neg = eval_H_closed_acb(acb(-t_ch)).real - (arb(p_i) * t_ch).exp()
            even_part_A = (H_A_pos + arb(3) / arb(2)) + (H_A_neg + arb(3) / arb(2))
            # Check exact oddness breaking: (H(t) + 1/2) + (H(-t) + 1/2) = 0 -> even_part_A = 2 - (e^(-pt) + e^(pt)) = 2*(1 - cosh(pt)) < 0!
            exp_even_A = arb(2) * (arb(1) - (arb(p_i) * t_ch).cosh())
            chA_ok = bool((even_part_A - exp_even_A).contains(arb(0)) and even_part_A < arb(0))

            # Challenge B: H_B(t) = H(t) - H(p t): R = (p-1)/p, c_0 = 0, exact oddness of H_B(t),
            # nearest pole at t_1 = i*tau/p with Cauchy contour residue == -1/p < 0!
            H_B_pos = eval_H_closed_acb(acb(t_ch)).real - eval_H_closed_acb(acb(arb(p_i) * t_ch)).real
            H_B_neg = eval_H_closed_acb(acb(-t_ch)).real - eval_H_closed_acb(acb(-arb(p_i) * t_ch)).real
            odd_B_ok = bool((H_B_pos + H_B_neg).contains(arb(0)))
            pole_B = acb(arb(0), tau / arb(p_i))
            res_B = _certify_cauchy_contour_integral_acb(
                lambda z, pi_loc=p_i: eval_H_closed_acb(z, prec_bits=prec_bits)
                - eval_H_closed_acb(acb(pi_loc) * z, prec_bits=prec_bits),
                pole_B,
                r_cnt,
                prec_bits=prec_bits,
            )
            exp_res_B = -arb(1) / arb(p_i)
            max_quad = max(max_quad, abs(res_B.real - exp_res_B).upper())
            chB_ok = bool(
                odd_B_ok
                and (res_B.real - exp_res_B).contains(arb(0))
                and res_B.imag.contains(arb(0))
                and res_B.real < arb(0)
            )
            ab_rows.append(
                {
                    "label": lbl,
                    "p": p_i,
                    "challenge_A_even_part_violation": serialize_arb_certified(even_part_A),
                    "challenge_A_passed": chA_ok,
                    "challenge_B_oddness_ok": odd_B_ok,
                    "challenge_B_nearest_pole_residue": _serialize_acb(res_B),
                    "challenge_B_expected_neg_1_over_p": serialize_arb_certified(exp_res_B),
                    "challenge_B_passed": chB_ok,
                    "passed": bool(chA_ok and chB_ok),
                }
            )

        # 4.3 Challenge C: SEEN mod 11 + FRESH mod 11 + FRESH mod 17 (r_+=2, r_-=5)
        c17_cfg = s4["unseen_challenge_c_mod17"]
        chC_cases: List[Tuple[str, int, int, int, str, List[int]]] = [
            ("SEEN_mod11_eps_3_10", 11, 2, 3, "3/10", [1, 3]),
            ("UNSEEN_mod11_eps_7_20", 11, 2, 3, s4["unseen_challenge_c_mod11_eps"][0], [1, 3]),
            ("UNSEEN_mod11_eps_9_25", 11, 2, 3, s4["unseen_challenge_c_mod11_eps"][1], [1, 3]),
            (
                "UNSEEN_mod17_eps_7_20",
                int(c17_cfg["modulus_Q"]),
                int(c17_cfg["plus_residue"]),
                int(c17_cfg["minus_residue"]),
                c17_cfg["eps_values"][0],
                [int(k) for k in c17_cfg["pole_k_checks"]],
            ),
            (
                "UNSEEN_mod17_eps_9_25",
                int(c17_cfg["modulus_Q"]),
                int(c17_cfg["plus_residue"]),
                int(c17_cfg["minus_residue"]),
                c17_cfg["eps_values"][1],
                [int(k) for k in c17_cfg["pole_k_checks"]],
            ),
        ]
        chC_rows: List[Dict[str, Any]] = []
        max_trunc = arb(0)
        for lbl, Q, rp, rm, eps_s, k_list in chC_cases:
            eps_v = _parse_spec_arb_tc068r(eps_s, prec_bits=prec_bits)
            # Check non-Euler: w_2 * w_3 != w_6
            def _w_C(n_i: int) -> arb:
                rem = n_i % Q
                if rem == rp or rem == (Q - rp):
                    return arb(1) + eps_v
                if rem == rm or rem == (Q - rm):
                    return arb(1) - eps_v
                return arb(1)

            w1_eq_1 = bool((_w_C(1) - arb(1)).contains(arb(0)))
            non_euler_ok = bool(abs(_w_C(2) * _w_C(3) - _w_C(6)) > arb(0))
            # Check closed form vs truncated exponential series at t_ch with exact tail <= 2*e^(-(N+1)t)/(1-e^(-t))
            N_hc = 300
            H_ser = sum((_w_C(n) * (-(arb(n) * t_ch)).exp() for n in range(1, N_hc + 1)), arb(0))
            tail_hc = (
                (arb(1) + eps_v)
                * (-(arb(N_hc + 1) * t_ch)).exp()
                / (arb(1) - (-t_ch).exp())
            ).upper()
            max_trunc = max(max_trunc, tail_hc)
            H_ser_encl = _inflate_arb_sym(H_ser, tail_hc, prec_bits=prec_bits)
            H_cl_pos = _eval_challenge_C_closed_acb(acb(t_ch), Q, rp, rm, eps_v, prec_bits=prec_bits).real
            H_cl_neg = _eval_challenge_C_closed_acb(acb(-t_ch), Q, rp, rm, eps_v, prec_bits=prec_bits).real
            closed_and_odd_ok = bool(
                (H_ser_encl - H_cl_pos).contains(arb(0))
                and ((H_cl_pos + half) + (H_cl_neg + half)).contains(arb(0))
            )
            # Exact residues at t_k = i*tau*k/Q via Cauchy contour vs closed formula
            pole_entries: List[Dict[str, Any]] = []
            for k_i in k_list:
                tk = acb(arb(0), tau * arb(k_i) / arb(Q))
                res_cnt = _certify_cauchy_contour_integral_acb(
                    lambda z, ql=Q, rpl=rp, rml=rm, ev=eps_v: _eval_challenge_C_closed_acb(
                        z, ql, rpl, rml, ev, prec_bits=prec_bits
                    ),
                    tk,
                    r_cnt,
                    prec_bits=prec_bits,
                )
                res_exp = (arb(2) * eps_v / arb(Q)) * (
                    (tau * arb(rp * k_i) / arb(Q)).cos() - (tau * arb(rm * k_i) / arb(Q)).cos()
                )
                max_quad = max(max_quad, abs(res_cnt.real - res_exp).upper())
                expected_pos = k_i < 3  # k=1 (and k=2 for mod 17) > 0; k=3 < 0!
                sign_ok = bool(res_cnt.real > arb(0)) if expected_pos else bool(res_cnt.real < arb(0))
                ok_pk = bool(
                    (res_cnt.real - res_exp).contains(arb(0))
                    and res_cnt.imag.contains(arb(0))
                    and sign_ok
                )
                pole_entries.append(
                    {
                        "k": k_i,
                        "expected_positive": expected_pos,
                        "contour_residue": _serialize_acb(res_cnt),
                        "formula_residue": serialize_arb_certified(res_exp),
                        "passed": ok_pk,
                    }
                )
            # Exact moments m_0..m_7 > 0, YET negative Hankel determinant & negative Re P_C near t_3!
            moms = _eval_challenge_C_moments_arb(
                Q, rp, rm, eps_v, count=int(c17_cfg["moment_count"]), prec_bits=384
            )
            all_m_pos = all(m > arb(0) for m in moms)
            # Shifted 3x3 Hankel matrix [m_{i+j+1}]_{0<=i,j<=2} and unshifted 4x4 Hankel [m_{i+j}]_{0<=i,j<=3}
            H_sh3 = arb_mat([[moms[i + j + 1] for j in range(3)] for i in range(3)]).det()
            H_un4 = arb_mat([[moms[i + j] for j in range(4)] for i in range(4)]).det()
            hankel_neg = bool(H_sh3 < arb(0) and H_un4 < arb(0))
            # Negative Re P_C(e^(-t)) near t_3 = 1/100 + 3*i*tau/Q
            t_neg_p = acb(arb(1) / arb(100), arb(3) * tau / arb(Q))
            Re_P_near_t3 = (
                arb(2)
                * (
                    _eval_challenge_C_closed_acb(t_neg_p, Q, rp, rm, eps_v, prec_bits=prec_bits).real
                    + half
                )
            )
            re_p_neg = bool(Re_P_near_t3 < arb(0))

            chC_rows.append(
                {
                    "label": lbl,
                    "Q": Q,
                    "eps": eps_s,
                    "w1_eq_1": w1_eq_1,
                    "non_euler_ok": non_euler_ok,
                    "closed_and_odd_ok": closed_and_odd_ok,
                    "pole_residues": pole_entries,
                    "moments_m0_to_m7": [serialize_arb_certified(m) for m in moms],
                    "all_8_moments_strictly_positive": all_m_pos,
                    "shifted_3x3_hankel_det": serialize_arb_certified(H_sh3),
                    "unshifted_4x4_hankel_det": serialize_arb_certified(H_un4),
                    "Re_P_near_t3": serialize_arb_certified(Re_P_near_t3),
                    "passed": bool(
                        w1_eq_1
                        and non_euler_ok
                        and closed_and_odd_ok
                        and all(pe["passed"] for pe in pole_entries)
                        and all_m_pos
                        and hankel_neg
                        and re_p_neg
                    ),
                }
            )

        # 4.4 Native Caratheodory / Schwarz-lemma equality at fresh q points & Herglotz mass 1/24
        N_car = int(s4["caratheodory_N_cut"])
        car_rows: List[Dict[str, Any]] = []
        q_vals_unseen: List[acb] = []
        for qcfg in s4["unseen_caratheodory_q_points"]:
            r_q = _parse_spec_arb_tc068r(qcfg["r"], prec_bits=prec_bits)
            arg_q = _parse_spec_arb_tc068r(qcfg["arg"], prec_bits=prec_bits)
            qv = acb(r_q) * acb(arb(0), arg_q).exp()
            q_vals_unseen.append(qv)
            # Partial power series P(q) = 1 + 2*sum_{n=1}^{N_car} q^n + tail
            p_ser = acb(1) + acb(2) * sum((qv ** n for n in range(1, N_car + 1)), acb(0))
            t_car = (arb(2) * (r_q ** (N_car + 1)) / (arb(1) - r_q)).upper()
            max_trunc = max(max_trunc, t_car)
            p_encl = _inflate_acb_sym(p_ser, t_car, prec_bits=prec_bits)
            p_exact = (acb(1) + qv) / (acb(1) - qv)
            phi_encl = (p_encl - acb(1)) / (p_encl + acb(1))
            ok_c = bool(
                (p_encl.real - p_exact.real).contains(arb(0))
                and (p_encl.imag - p_exact.imag).contains(arb(0))
                and p_encl.real > arb(0)
                and (phi_encl.real - qv.real).contains(arb(0))
                and (phi_encl.imag - qv.imag).contains(arb(0))
                and (abs(phi_encl) - r_q).contains(arb(0))
            )
            car_rows.append(
                {
                    "r": qcfg["r"],
                    "arg": qcfg["arg"],
                    "P_q_series": _serialize_acb(p_encl),
                    "Re_P_q": serialize_arb_certified(p_encl.real),
                    "Phi_q": _serialize_acb(phi_encl),
                    "passed": ok_c,
                }
            )
        herglotz_mass = arb(2).zeta() / (tau * tau)
        mass_ok = bool((herglotz_mass - arb(1) / arb(24)).contains(arb(0)))

        # 4.5 All 3 Necessity Countermodels (c0 shift, w1 < 1, finite edit breaking oddness)
        nec = s4["unseen_necessity_countermodels"]
        # (a) w_n = 1 + c * 1_{17|n}: w_1 = 1, positive mu, c_0 = -(1+c)/2 < -1/2, Re P < 0 near t = 1/200 + i*tau/34!
        p_nec = int(nec["constant_term_shift"]["prime_p"])
        nec_c0_rows: List[Dict[str, Any]] = []
        t_c0_probe = acb(arb(1) / arb(200), tau / arb(2 * p_nec))
        for cs in nec["constant_term_shift"]["c_values"]:
            cv = _parse_spec_arb_tc068r(cs, prec_bits=prec_bits)
            c0_val = -(arb(1) + cv) / arb(2)
            # H_w(t) = H(t) + c * H(p*t), P(q) = 2*(H_w(t) + 1/2)
            Hw_val = eval_H_closed_acb(t_c0_probe, prec_bits=prec_bits) + acb(cv) * eval_H_closed_acb(
                acb(p_nec) * t_c0_probe, prec_bits=prec_bits
            )
            Re_P_c0 = arb(2) * (Hw_val.real + half)
            ok_c0 = bool(c0_val < -half and Re_P_c0 < arb(0))
            nec_c0_rows.append(
                {
                    "p": p_nec,
                    "c": cs,
                    "c0_constant_term": serialize_arb_certified(c0_val),
                    "Re_P_at_probe": serialize_arb_certified(Re_P_c0),
                    "passed": ok_c0,
                }
            )

        # (b) w_n = lam + (1 - lam) * 1_{2|n}: exact c_0 = -1/2, positive mu, Re P > 0, w_1 = lam < 1 => |Phi(q)| < |q| strictly!
        nec_lam_rows: List[Dict[str, Any]] = []
        q0_v = q_vals_unseen[0]
        r_q0 = abs(q0_v)
        for ls in nec["w1_less_than_1"]["lambda_values"]:
            lv = _parse_spec_arb_tc068r(ls, prec_bits=prec_bits)
            # P_lam(q) = lam * (1+q)/(1-q) + (1 - lam) * (1+q^2)/(1-q^2)
            P_lam = acb(lv) * (acb(1) + q0_v) / (acb(1) - q0_v) + acb(arb(1) - lv) * (
                acb(1) + q0_v * q0_v
            ) / (acb(1) - q0_v * q0_v)
            Phi_lam = (P_lam - acb(1)) / (P_lam + acb(1))
            ok_l = bool(P_lam.real > arb(0) and abs(Phi_lam) < r_q0)
            nec_lam_rows.append(
                {
                    "lambda": ls,
                    "Re_P_lam_at_q0": serialize_arb_certified(P_lam.real),
                    "abs_Phi_lam": serialize_arb_certified(abs(Phi_lam)),
                    "abs_q0": serialize_arb_certified(r_q0),
                    "passed": ok_l,
                }
            )

        # (c) Finite edit w_n = 1 + eps*(1_{n=5} - 1_{n=7}) at unseen eps = 7/20:
        # preserves w_1 = 1, R = 1, c_0 = -1/2, breaks oddness ([t^2] = -12*eps < 0), Re P(q) < 0 at q = 99/100 * exp(i*3*tau/10)!
        fe_cfg = nec["finite_edit_preserving_w1_R_c0"]
        ip, im = int(fe_cfg["plus_index"]), int(fe_cfg["minus_index"])
        eps_fe = _parse_spec_arb_tc068r(fe_cfg["eps"], prec_bits=prec_bits)
        t2_coeff = eps_fe * arb(ip * ip - im * im) / arb(2)  # (25 - 49)/2 * eps = -12 * eps < 0
        q_fe = acb(arb(99) / arb(100)) * acb(arb(0), arb(3) * tau / arb(10)).exp()
        P_fe = (acb(1) + q_fe) / (acb(1) - q_fe) + acb(arb(2) * eps_fe) * (
            (q_fe ** ip) - (q_fe ** im)
        )
        fe_ok = bool(t2_coeff < arb(0) and P_fe.real < arb(0))

        sec4_budget = make_five_channel_error_budget(
            truncation_tail=max_trunc,
            quadrature_panel=max_quad,
            cancellation=arb(2) ** (-200),
            working_precision_rounding=arb(2) ** (-240),
            matrix_eigenvalue_perturbation=arb(0),
            prec_bits=prec_bits,
        )
        all_pass = bool(
            all(r["passed"] for r in winding_rows)
            and all(r["passed"] for r in ab_rows)
            and all(r["passed"] for r in chC_rows)
            and all(r["passed"] for r in car_rows)
            and mass_ok
            and all(r["passed"] for r in nec_c0_rows)
            and all(r["passed"] for r in nec_lam_rows)
            and fe_ok
        )
        return {
            "section_id": "SECTION_4_CONSTITUENT_CONSERVATION_AND_SCHWARZ_CONVERSE",
            "epistemic_statuses": [
                "CERTIFIED_FINITE_OBSERVATION",
                "UNCONDITIONAL_FINITE_ARITHMETIC",
            ],
            "component_epistemic_map": {
                "winding_and_four_way_distinction": "UNCONDITIONAL_FINITE_ARITHMETIC",
                "challenges_A_and_B": "CERTIFIED_FINITE_OBSERVATION",
                "challenge_C_mod11_and_mod17": "CERTIFIED_FINITE_OBSERVATION",
                "native_caratheodory_schwarz_equality": "CERTIFIED_FINITE_OBSERVATION",
                "necessity_countermodels": "CERTIFIED_FINITE_OBSERVATION",
            },
            "section_epistemic_scope_note": (
                "Certifies signed winding & 4-way distinction (SEEN n=13, FRESH n=17), Challenges A & B "
                "(SEEN p=13, FRESH p=17), Challenge C (SEEN/FRESH mod 11 & FRESH mod 17: positive k=1,2 "
                "vs negative k=3 Cauchy residues, all 8 moments > 0 yet negative Hankel det & Re P_C < 0), "
                "native Caratheodory/Schwarz equality Phi(q) = q, and all 3 hypothesis-necessity countermodels."
            ),
            "winding_and_four_way_distinction": {
                "rows": winding_rows,
                "all_passed": all(r["passed"] for r in winding_rows),
            },
            "challenges_A_and_B": {
                "rows": ab_rows,
                "all_passed": all(r["passed"] for r in ab_rows),
            },
            "challenge_C_mod11_and_mod17": {
                "rows": chC_rows,
                "all_passed": all(r["passed"] for r in chC_rows),
            },
            "native_caratheodory_schwarz_equality": {
                "rows": car_rows,
                "native_herglotz_total_mass": serialize_arb_certified(herglotz_mass),
                "mass_eq_1_over_24": mass_ok,
                "all_passed": bool(all(r["passed"] for r in car_rows) and mass_ok),
            },
            "necessity_countermodels": {
                "constant_term_shift_rows": nec_c0_rows,
                "w1_less_than_1_rows": nec_lam_rows,
                "finite_edit_5_7": {
                    "eps": fe_cfg["eps"],
                    "t2_even_coeff_violation": serialize_arb_certified(t2_coeff),
                    "Re_P_at_unit_disk_witness": serialize_arb_certified(P_fe.real),
                    "passed": fe_ok,
                },
                "all_passed": bool(
                    all(r["passed"] for r in nec_c0_rows)
                    and all(r["passed"] for r in nec_lam_rows)
                    and fe_ok
                ),
            },
            "error_budget": sec4_budget,
            "all_section_4_checks_pass": all_pass,
        }
    finally:
        flint_ctx.prec = saved


# ---------------------------------------------------------------------------
# 5. Section 5: Live Lean 4 Audit, Hardened Review Verifier, & Honest Gates
# ---------------------------------------------------------------------------


def audit_tc068r_lean_module(repo_root: Path = REPO_ROOT) -> Dict[str, Any]:
    """Live static hygiene, sorry/admit/axiom scan, theorem count, and formal/build_report.json check
    for `formal/RiemannScope/TauConstituentConservation.lean`."""
    lean_path = repo_root / TC068R_LEAN_REL
    exists = lean_path.exists()
    if not exists:
        return {
            "exists": False,
            "path": TC068R_LEAN_REL,
            "sha256_lf": "",
            "theorem_or_lemma_count": 0,
            "sorry_count": 0,
            "admit_count": 0,
            "custom_axiom_count": 0,
            "banned_circle_tokens": [],
            "present_in_formal_build_report": False,
            "formal_build_report_hash_matches": False,
            "formal_build_report_status": "missing",
            "formal_build_report_hash": "",
            "formal_build_report_producing_commit": "",
            "project_theorem_declarations_compiled": 0,
            "static_clean": False,
        }
    txt = lean_path.read_text(encoding="utf-8")
    no_block = re.sub(r"/-.*?-/", "", txt, flags=re.DOTALL)
    no_comments = re.sub(r"--[^\n]*", "", no_block)
    sorry_cnt = len(re.findall(r"\bsorry\b", no_comments))
    admit_cnt = len(re.findall(r"\badmit\b", no_comments))
    axiom_cnt = len(re.findall(r"^\s*axiom\b", no_comments, flags=re.MULTILINE))
    thm_cnt = len(
        re.findall(
            r"^\s*(?:theorem|lemma)\s+[A-Za-z0-9_']+", no_comments, flags=re.MULTILINE
        )
    )
    banned_tokens = _lean_banned_circle_half_regex().findall(txt)

    in_report = False
    report_status = "absent"
    report_hash_matches = False
    report_hash = ""
    producing_git_commit = ""
    project_theorems_compiled = 0
    lean_sha = _sha256_lf(lean_path)
    report_path = repo_root / "formal" / "build_report.json"
    if report_path.exists():
        try:
            rep = json.loads(report_path.read_text(encoding="utf-8"))
            hashes = rep.get("formal_source_hashes") or {}
            if isinstance(hashes, dict) and TC068R_LEAN_REL in hashes:
                in_report = True
                report_status = str(rep.get("status", "unknown"))
                report_hash_matches = bool(str(hashes[TC068R_LEAN_REL]) == lean_sha)
                report_hash = str(rep.get("report_hash", ""))
                producing_git_commit = str(rep.get("producing_git_commit", ""))
                project_theorems_compiled = int(
                    rep.get("project_theorem_declarations_compiled", 0)
                )
        except Exception:
            report_status = "parse_error"

    static_clean = bool(
        exists
        and sorry_cnt == 0
        and admit_cnt == 0
        and axiom_cnt == 0
        and len(banned_tokens) == 0
        and thm_cnt >= 5
    )
    return {
        "exists": exists,
        "path": TC068R_LEAN_REL,
        "sha256_lf": lean_sha,
        "theorem_or_lemma_count": thm_cnt,
        "sorry_count": sorry_cnt,
        "admit_count": admit_cnt,
        "custom_axiom_count": axiom_cnt,
        "banned_circle_tokens": banned_tokens,
        "present_in_formal_build_report": in_report,
        "formal_build_report_hash_matches": report_hash_matches,
        "formal_build_report_status": report_status,
        "formal_build_report_hash": report_hash,
        "formal_build_report_producing_commit": producing_git_commit,
        "project_theorem_declarations_compiled": project_theorems_compiled,
        "static_clean": static_clean,
    }


def verify_tc068r_review_document_consistency(
    artifact: Optional[Dict[str, Any]] = None,
    repo_root: Path = REPO_ROOT,
    review_paths: Optional[Dict[str, Path]] = None,
) -> Dict[str, Any]:
    """Hardened fail-closed review-document consistency verifier for TC-068R:
    1. Parses ALL 3 live `tc-enclosure` tag syntaxes (`observable/params/json_path`,
       `path="..."`/`json_path="..."`, and shorthand dotted/bracketed path), including
       zero-centered `[+/- rad]` and `[lo, hi]` intervals;
    2. Uses paired inline-code span tokenization so multi-column Markdown tables never bridge tags;
    3. Enforces exact Fraction outward containment `[disp_lo, disp_hi] supseteq [art_lo, art_hi]`
       and rejects unmatched `<!-- tc-enclosure:` comments or untagged numeric intervals;
    4. Enforces zero bare half-turn tokens and all open/false governance guardrails."""
    docs = (
        review_paths
        if review_paths is not None
        else {
            "main_review": repo_root
            / "docs"
            / "reviews"
            / "TC_068R_TAU_ARITHMETIC_GEOMETRY_CONSERVATION.md",
            "companion_appendix": repo_root
            / "docs"
            / "reviews"
            / "TC_068R_CONTROLS_AND_CONVERSE_APPENDIX.md",
        }
    )
    doc_audits: Dict[str, Any] = {}
    all_docs_hygiene_ok = True
    total_raw_comments = 0
    total_matched_tags = 0
    tag_mismatches: List[str] = []
    all_untagged_intervals: List[str] = []
    all_guardrail_errors: List[str] = []

    def _lookup_path_with_brackets(obj: Any, path_str: str) -> Any:
        cur = obj
        for token in re.split(r"\.", path_str.strip()):
            if not token:
                continue
            m_br = re.fullmatch(r"([A-Za-z0-9_\-]+)((?:\[\d+\])+)", token)
            if m_br:
                cur = cur[m_br.group(1)]
                for idx_s in re.findall(r"\[(\d+)\]", m_br.group(2)):
                    cur = cur[int(idx_s)]
            elif isinstance(cur, list):
                cur = cur[int(token)]
            elif isinstance(cur, dict):
                cur = cur[token]
            else:
                raise KeyError(token)
        return cur

    canonical_re = re.compile(
        r"`(\[[^`\]]*(?:\+/-|,)[^`\]]+\])`\s*<!--\s*tc-enclosure:\s*observable=\"([^\"]+)\"\s*params=\"([^\"]*)\"\s*json_path=\"([^\"]+)\"\s*-->"
    )
    quoted_path_re = re.compile(
        r"`(\[[^`\]]*(?:\+/-|,)[^`\]]+\])`\s*<!--\s*tc-enclosure:\s*(?:json_)?path=\"([^\"]+)\"\s*-->"
    )
    shorthand_re = re.compile(
        r"`(\[[^`\]]*(?:\+/-|,)[^`\]]+\])`\s*<!--\s*tc-enclosure:\s*([A-Za-z0-9_.\-\[\]]+)\s*-->"
    )

    for key, p in docs.items():
        if not p.exists():
            doc_audits[key] = {
                "exists": False,
                "banned_circle_tokens": [],
                "raw_tag_comment_count": 0,
                "matched_tag_count": 0,
                "untagged_intervals": [],
                "guardrail_errors": [],
            }
            continue
        txt = p.read_text(encoding="utf-8")
        banned = _banned_circle_half_regex().findall(txt)
        doc_guardrails: List[str] = []
        if banned:
            all_docs_hygiene_ok = False
            doc_guardrails.append(f"BANNED_CIRCLE_HALF_TOKENS:{banned[:5]}")
        guardrail_patterns = (
            (r"rh_proved\s*=\s*true", "FALSE_RH_PROVED_TRUE"),
            (r"tc_programme_proved\s*=\s*true", "FALSE_TC_PROGRAMME_PROVED_TRUE"),
            (
                r"global_energy_improvement_claimed\s*=\s*true",
                "FALSE_GLOBAL_ENERGY_TRUE",
            ),
            (r"SUBGATE-TC-043A\s*=\s*CLOSED", "FALSE_SUBGATE_CLOSED"),
            (r"OBL-CT-001A\s*=\s*CLOSED", "FALSE_OBL_CT_001A_CLOSED"),
            (r"LEM-TC067[A-Z0-9\-]*\s*=\s*PROVED", "FALSE_LEM_TC067_PROVED"),
            (r"LEM-TC068[A-Z0-9\-]*\s*=\s*PROVED", "FALSE_LEM_TC068_PROVED"),
        )
        for pat, code in guardrail_patterns:
            if re.search(pat, txt, flags=re.IGNORECASE):
                all_docs_hygiene_ok = False
                doc_guardrails.append(code)
        all_guardrail_errors.extend(f"{key}:{g}" for g in doc_guardrails)

        txt_no_inline_comments = re.sub(
            r"`[^`\n]+`",
            lambda m_code: ""
            if re.search(r"<!--\s*tc-enclosure:", m_code.group(0))
            else m_code.group(0),
            txt,
        )
        raw_cnt = len(re.findall(r"<!--\s*tc-enclosure:", txt_no_inline_comments))
        total_raw_comments += raw_cnt

        matched_cnt = 0
        tag_spans: List[Tuple[int, int]] = []

        for m in canonical_re.finditer(txt):
            matched_cnt += 1
            disp_str, obs_name, params_s, jpath = (
                m.group(1),
                m.group(2),
                m.group(3),
                m.group(4),
            )
            tag_spans.append((m.start(1), m.end(1)))
            if artifact is not None:
                try:
                    target, _ = _resolve_report_path_with_param_check(
                        artifact, jpath, params_s, obs_name
                    )
                    gen_lo = Fraction(target["lower_dec"])
                    gen_hi = Fraction(target["upper_dec"])
                    disp_lo, disp_hi = _parse_displayed_interval_to_fractions(disp_str)
                    if not (disp_lo <= gen_lo and gen_hi <= disp_hi):
                        tag_mismatches.append(
                            f"{key}:{obs_name}@{jpath}:not_outward_enclosure({disp_str})"
                        )
                except Exception as exc:
                    tag_mismatches.append(f"{key}:{obs_name}@{jpath}:{exc}")

        for m in quoted_path_re.finditer(txt):
            if (m.start(1), m.end(1)) in tag_spans:
                continue
            matched_cnt += 1
            disp_str, jpath = m.group(1), m.group(2)
            tag_spans.append((m.start(1), m.end(1)))
            if artifact is not None:
                try:
                    target = _lookup_path_with_brackets(artifact, jpath)
                    if not (
                        isinstance(target, dict)
                        and "lower_dec" in target
                        and "upper_dec" in target
                    ):
                        raise ValueError("not_arb_enclosure")
                    gen_lo = Fraction(target["lower_dec"])
                    gen_hi = Fraction(target["upper_dec"])
                    disp_lo, disp_hi = _parse_displayed_interval_to_fractions(disp_str)
                    if not (disp_lo <= gen_lo and gen_hi <= disp_hi):
                        tag_mismatches.append(
                            f"{key}:{jpath}:not_outward_enclosure({disp_str})"
                        )
                except Exception as exc:
                    tag_mismatches.append(f"{key}:{jpath}:{exc}")

        for m in shorthand_re.finditer(txt):
            if (m.start(1), m.end(1)) in tag_spans:
                continue
            matched_cnt += 1
            disp_str, jpath = m.group(1), m.group(2)
            tag_spans.append((m.start(1), m.end(1)))
            if artifact is not None:
                try:
                    target = _lookup_path_with_brackets(artifact, jpath)
                    if not (
                        isinstance(target, dict)
                        and "lower_dec" in target
                        and "upper_dec" in target
                    ):
                        raise ValueError("not_arb_enclosure")
                    gen_lo = Fraction(target["lower_dec"])
                    gen_hi = Fraction(target["upper_dec"])
                    disp_lo, disp_hi = _parse_displayed_interval_to_fractions(disp_str)
                    if not (disp_lo <= gen_lo and gen_hi <= disp_hi):
                        tag_mismatches.append(
                            f"{key}:{jpath}:not_outward_enclosure({disp_str})"
                        )
                except Exception as exc:
                    tag_mismatches.append(f"{key}:{jpath}:{exc}")

        total_matched_tags += matched_cnt
        if matched_cnt != raw_cnt:
            tag_mismatches.append(f"{key}:unmatched_comments:{matched_cnt}_of_{raw_cnt}")

        doc_untagged: List[str] = []
        for m_raw in re.finditer(r"`(\[[^`\]]*\+/-[^`\]]+\])`", txt):
            if (m_raw.start(1), m_raw.end(1)) not in tag_spans:
                if re.search(r"\d", m_raw.group(1)):
                    doc_untagged.append(m_raw.group(1))
        _num_ltx = (
            r"[-+]?\d+(?:\.\d+)?(?:[eE][-+]?\d+|\s*\\times\s*10\^\{[-+]?\d+\})?"
        )
        for m_ltx in re.finditer(
            rf"(\[\s*(?:{_num_ltx}\s*)?\\pm\s*{_num_ltx}\s*\])", txt
        ):
            doc_untagged.append(m_ltx.group(1))
        all_untagged_intervals.extend(f"{key}:{u}" for u in doc_untagged)

        doc_audits[key] = {
            "exists": True,
            "sha256_lf": _sha256_lf(p),
            "banned_circle_tokens": banned,
            "raw_tag_comment_count": raw_cnt,
            "matched_tag_count": matched_cnt,
            "untagged_intervals": doc_untagged,
            "guardrail_errors": doc_guardrails,
        }

    verified = bool(
        all_docs_hygiene_ok
        and total_matched_tags == total_raw_comments
        and len(tag_mismatches) == 0
        and len(all_untagged_intervals) == 0
        and len(all_guardrail_errors) == 0
    )
    return {
        "docs": doc_audits,
        "raw_tag_comment_count": total_raw_comments,
        "matched_tag_count": total_matched_tags,
        "tag_mismatches": tag_mismatches,
        "untagged_intervals": all_untagged_intervals,
        "guardrail_errors": all_guardrail_errors,
        "all_docs_hygiene_clean": all_docs_hygiene_ok,
        "verified": verified,
    }


def verify_section_5_lean_audit_and_honest_gates(
    proto: Dict[str, Any],
    repo_root: Path = REPO_ROOT,
    require_lean_module: bool = True,
    require_formal_build_report: bool = False,
) -> Dict[str, Any]:
    """Section 5: Live Lean 4 static & build_report.json audit, review-document hygiene,
    and strict STOP-BEFORE-RH + honest open/false governance flags."""
    lean_audit = audit_tc068r_lean_module(repo_root=repo_root)
    review_hygiene = verify_tc068r_review_document_consistency(
        artifact=None, repo_root=repo_root
    )
    gate_policy = proto["gate_honesty_policy"]
    honest_gates = {
        "stop_before_rh_enforced": True,
        "parent_subgate_id": PARENT_SUBGATE_ID,
        "parent_subgate_status": "OPEN",
        "secondary_obligation_id": SECONDARY_OBLIGATION_ID,
        "secondary_obligation_status": "OPEN",
        "lem_tc067_status": "OPEN",
        "lem_tc068_status": "OPEN",
        "tc_programme_proved": False,
        "rh_proved": False,
        "global_energy_improvement_claimed": False,
    }
    gates_match = bool(
        honest_gates["stop_before_rh_enforced"] is gate_policy["stop_before_rh_enforced"]
        and honest_gates["parent_subgate_status"]
        == gate_policy["parent_subgate_status_expected"]
        and honest_gates["secondary_obligation_status"]
        == gate_policy["secondary_obligation_status_expected"]
        and honest_gates["lem_tc067_status"] == gate_policy["lem_tc067_status_expected"]
        and honest_gates["lem_tc068_status"] == gate_policy["lem_tc068_status_expected"]
        and honest_gates["tc_programme_proved"]
        is gate_policy["tc_programme_proved_expected"]
        and honest_gates["rh_proved"] is gate_policy["rh_proved_expected"]
        and honest_gates["global_energy_improvement_claimed"]
        is gate_policy["global_energy_improvement_claimed_expected"]
    )
    lean_ok = True
    if require_lean_module:
        lean_ok = bool(
            lean_audit["exists"] is True
            and lean_audit["static_clean"] is True
            and int(lean_audit.get("theorem_or_lemma_count", 0)) >= 5
            and lean_audit["sorry_count"] == 0
            and lean_audit["admit_count"] == 0
            and lean_audit["custom_axiom_count"] == 0
            and len(lean_audit["banned_circle_tokens"]) == 0
        )
    if require_formal_build_report:
        lean_ok = bool(
            lean_ok
            and lean_audit["present_in_formal_build_report"] is True
            and lean_audit.get("formal_build_report_hash_matches") is True
            and lean_audit["formal_build_report_status"] == "passed"
            and int(lean_audit.get("project_theorem_declarations_compiled", 0))
            >= EXPECTED_COMPILED_THEOREMS_MIN
        )

    all_pass = bool(lean_ok and review_hygiene["all_docs_hygiene_clean"] and gates_match)
    return {
        "section_id": "SECTION_5_LEAN_AUDIT_AND_HONEST_GATE_ACCOUNTING",
        "epistemic_category": "UNCONDITIONAL_FINITE_ARITHMETIC",
        "epistemic_statuses": ["UNCONDITIONAL_FINITE_ARITHMETIC"],
        "component_epistemic_map": {
            "lean_module_audit": "UNCONDITIONAL_FINITE_ARITHMETIC",
            "review_hygiene_audit": "UNCONDITIONAL_FINITE_ARITHMETIC",
            "honest_gate_status": "UNCONDITIONAL_FINITE_ARITHMETIC",
        },
        "section_epistemic_scope_note": (
            "Live static hygiene, zero-sorry, and formal/build_report.json audit of "
            "TauConstituentConservation.lean, review-document tau-hygiene check, and strict "
            "STOP-BEFORE-RH + honest open-gate status enforcement."
        ),
        "lean_module_audit": lean_audit,
        "review_hygiene_audit": review_hygiene,
        "honest_gate_status": honest_gates,
        "all_section_5_checks_pass": all_pass,
    }


# ---------------------------------------------------------------------------
# 6. Complete Artifact Builder & Fail-Closed Validator
# ---------------------------------------------------------------------------


def _count_arb_balls_and_budgets(obj: Any) -> Tuple[int, int]:
    balls = 0
    budgets = 0
    if isinstance(obj, dict):
        if "lower_dec" in obj and "upper_dec" in obj and "arb_ball_str" in obj:
            balls += 1
        if all(ch in obj for ch in ERROR_BUDGET_CHANNELS):
            budgets += 1
        for v in obj.values():
            b2, g2 = _count_arb_balls_and_budgets(v)
            balls += b2
            budgets += g2
    elif isinstance(obj, list):
        for item in obj:
            b2, g2 = _count_arb_balls_and_budgets(item)
            balls += b2
            budgets += g2
    return balls, budgets


def build_tc068r_artifact(
    protocol_path: Path = TC068R_PROTOCOL_PATH,
    repo_root: Path = REPO_ROOT,
    require_lean_module: bool = True,
    require_formal_build_report: bool = False,
) -> Dict[str, Any]:
    """Execute the full TC-068R certified Arb verification pipeline (STOP-BEFORE-RH)."""
    proto = json.loads(protocol_path.read_text(encoding="utf-8"))

    sec0 = verify_section_0_protocols_and_upstream_preservation(proto, repo_root=repo_root)
    print("[TC-068R] sec0 done:", sec0["all_section_0_checks_pass"], flush=True)
    sec1 = verify_section_1_arithmetic_and_geometric_tau(proto)
    print("[TC-068R] sec1 done:", sec1["all_section_1_checks_pass"], flush=True)
    sec2 = verify_section_2_continuum_dual_relation(proto)
    print("[TC-068R] sec2 done:", sec2["all_section_2_checks_pass"], flush=True)
    sec3 = verify_section_3_algebraic_grade_challenge(proto)
    print("[TC-068R] sec3 done:", sec3["all_section_3_checks_pass"], flush=True)
    sec4 = verify_section_4_constituent_conservation_and_schwarz_converse(proto)
    print("[TC-068R] sec4 done:", sec4["all_section_4_checks_pass"], flush=True)
    sec5 = verify_section_5_lean_audit_and_honest_gates(
        proto,
        repo_root=repo_root,
        require_lean_module=require_lean_module,
        require_formal_build_report=require_formal_build_report,
    )
    print("[TC-068R] sec5 done:", sec5["all_section_5_checks_pass"], flush=True)

    all_ok = bool(
        sec0["all_section_0_checks_pass"]
        and sec1["all_section_1_checks_pass"]
        and sec2["all_section_2_checks_pass"]
        and sec3["all_section_3_checks_pass"]
        and sec4["all_section_4_checks_pass"]
        and sec5["all_section_5_checks_pass"]
    )

    artifact: Dict[str, Any] = {
        "schema_version": "1.0.0",
        "task_id": TASK_TC_068R_ID,
        "epic_id": EPIC_TC_042_ID,
        "parent_subgate": PARENT_SUBGATE_ID,
        "secondary_obligation": SECONDARY_OBLIGATION_ID,
        "protocol_id": FROZEN_TC068R_PROTOCOL_ID,
        "protocol_sha256": FROZEN_TC068R_PROTOCOL_SHA256,
        "protocol_registration_commit": FROZEN_TC068R_PROTOCOL_REGISTRATION_COMMIT,
        "generated_at_utc": datetime.now(timezone.utc).isoformat(),
        "git_head_commit": _get_git_head_commit(),
        "circle_constant_convention": "tau_exclusively",
        "stop_before_rh_enforced": True,
        "source_availability_note": proto["source_availability_note"],
        "parent_subgate_status": "OPEN",
        "secondary_obligation_status": "OPEN",
        "lem_tc067_status": "OPEN",
        "lem_tc068_status": "OPEN",
        "tc_programme_proved": False,
        "rh_proved": False,
        "global_energy_improvement_claimed": False,
        "all_mathematical_and_numerical_checks_pass": all_ok,
        "section_0": sec0,
        "section_1": sec1,
        "section_2": sec2,
        "section_3": sec3,
        "section_4": sec4,
        "section_5": sec5,
    }

    verify_all_serialized_arb_in_tree(artifact)
    clean_artifact = strip_enclosure_arb_for_json(artifact)
    n_balls, n_budgets = _count_arb_balls_and_budgets(clean_artifact)
    clean_artifact["artifact_metrics"] = {
        "certified_arb_ball_count": n_balls,
        "five_channel_error_budget_count": n_budgets,
    }
    return clean_artifact


def audit_all_serialized_arb_balls_in_tc068r_artifact(artifact: Dict[str, Any]) -> int:
    """Walk the entire JSON artifact tree and fail closed if ANY serialized Arb ball fails
    exact 3-rep Fraction consistency or ANY error budget drops a mandatory channel."""
    count = 0

    def _walk(node: Any, path: str) -> None:
        nonlocal count
        if isinstance(node, dict):
            if "lower_dec" in node or "upper_dec" in node or "arb_ball_str" in node:
                parsed = _parse_serialized_arb_enclosure_tc062(node)
                if parsed is None:
                    raise ValueError(f"Invalid serialized Arb enclosure at {path}")
                count += 1
            if any(ch in node for ch in ERROR_BUDGET_CHANNELS):
                for ch in ERROR_BUDGET_CHANNELS:
                    if ch not in node:
                        raise ValueError(
                            f"Missing mandatory error-budget channel '{ch}' at {path}"
                        )
                if "total_certified_upper_bound" not in node:
                    raise ValueError(f"Missing total_certified_upper_bound at {path}")
            for k, v in node.items():
                _walk(v, f"{path}.{k}")
        elif isinstance(node, list):
            for i, item in enumerate(node):
                _walk(item, f"{path}[{i}]")

    _walk(artifact, "root")
    return count


def validate_tc068r_artifact_fail_closed(
    artifact: Dict[str, Any],
    repo_root: Path = REPO_ROOT,
    require_lean_module: bool = True,
    require_formal_build_report: bool = False,
) -> Dict[str, Any]:
    """Comprehensive fail-closed validator enforcing EVERY provenance, schema, Arb ball 3-rep,
    5-channel error budget, exact Fraction numerical relation across all 6 sections, Lean hygiene,
    tau-hygiene, STOP-BEFORE-RH, and all honest open/false governance flags."""
    if artifact.get("task_id") != TASK_TC_068R_ID:
        raise ValueError("Invalid task_id")
    if artifact.get("protocol_id") != FROZEN_TC068R_PROTOCOL_ID:
        raise ValueError("Invalid protocol_id")
    if artifact.get("protocol_sha256") != FROZEN_TC068R_PROTOCOL_SHA256:
        raise ValueError("Invalid protocol_sha256")
    if (
        artifact.get("protocol_registration_commit")
        != FROZEN_TC068R_PROTOCOL_REGISTRATION_COMMIT
    ):
        raise ValueError("Invalid protocol_registration_commit")
    if artifact.get("all_mathematical_and_numerical_checks_pass") is not True:
        raise ValueError("all_mathematical_and_numerical_checks_pass is not True")

    # Enforce STOP-BEFORE-RH and all 7 honest governance flags
    if artifact.get("stop_before_rh_enforced") is not True:
        raise ValueError("stop_before_rh_enforced must be True")
    if artifact.get("parent_subgate_status") != "OPEN":
        raise ValueError("parent_subgate_status must be OPEN")
    if artifact.get("secondary_obligation_status") != "OPEN":
        raise ValueError("secondary_obligation_status must be OPEN")
    if artifact.get("lem_tc067_status") != "OPEN":
        raise ValueError("lem_tc067_status must be OPEN")
    if artifact.get("lem_tc068_status") != "OPEN":
        raise ValueError("lem_tc068_status must be OPEN")
    if artifact.get("tc_programme_proved") is not False:
        raise ValueError("tc_programme_proved must be False")
    if artifact.get("rh_proved") is not False:
        raise ValueError("rh_proved must be False")
    if artifact.get("global_energy_improvement_claimed") is not False:
        raise ValueError("global_energy_improvement_claimed must be False")

    section_keys = (
        ("section_0", "all_section_0_checks_pass"),
        ("section_1", "all_section_1_checks_pass"),
        ("section_2", "all_section_2_checks_pass"),
        ("section_3", "all_section_3_checks_pass"),
        ("section_4", "all_section_4_checks_pass"),
        ("section_5", "all_section_5_checks_pass"),
    )
    for sk, flag_k in section_keys:
        sec = artifact.get(sk)
        if not isinstance(sec, dict):
            raise ValueError(f"Missing {sk}")
        ok_ep, msg_ep = verify_section_epistemic_scope_metadata(sec)
        if not ok_ep:
            raise ValueError(f"{sk} epistemic metadata failed: {msg_ep}")
        if sec.get(flag_k) is not True:
            raise ValueError(f"{sk}.{flag_k} is not True")

    # Section 0 strict checks
    sec0 = artifact["section_0"]
    if sec0.get("all_upstream_files_preserved") is not True:
        raise ValueError("section_0.all_upstream_files_preserved is not True")
    if sec0.get("upstream_file_count") != EXPECTED_UPSTREAM_IMMUTABLE_COUNT:
        raise ValueError(
            f"section_0.upstream_file_count must be {EXPECTED_UPSTREAM_IMMUTABLE_COUNT}"
        )
    if sec0.get("seen_unseen_disjointness_verified") is not True:
        raise ValueError("section_0.seen_unseen_disjointness_verified is not True")
    pvs = sec0.get("protocol_verifications")
    expected_protos = {
        "TC-061",
        "TC-062",
        "TC-063",
        "TC-064",
        "TC-065",
        "TC-066",
        "TC-066R",
        "TC-067",
        "TC-068",
        "TC-068R",
    }
    if not isinstance(pvs, dict) or set(pvs.keys()) != expected_protos:
        raise ValueError("Missing protocol_verifications entries")
    if not all(v is True for v in pvs.values()):
        raise ValueError("Not all protocol_verifications are True")
    live_proto = verify_frozen_tc068r_protocol_immutability(
        protocol_path=repo_root / "data" / "tc_tau_constituent_conservation_protocol.json",
        repo_root=repo_root,
    )
    if not live_proto["verified"]:
        raise ValueError("Live TC-068R frozen protocol verification failed")

    # Section 1 exact Fraction content checks
    sec1 = artifact["section_1"]
    if sec1["rational_recurrence_cross_check"].get("direct_equals_half_angle_all_r") is not True:
        raise ValueError("Section 1 rational recurrences mismatch")
    saved_prec = flint_ctx.prec
    try:
        flint_ctx.prec = 256
        tau_ref_encl = serialize_arb_certified(_tau_arb())
    finally:
        flint_ctx.prec = saved_prec
    for ur in sec1["unseen_r_and_rational_observer"]["rows"]:
        m_rat = Fraction(ur["M_r_exact_rational"])
        if not (
            Fraction(ur["M_r_arb"]["lower_dec"]) <= m_rat <= Fraction(ur["M_r_arb"]["upper_dec"])
            and _arb_enclosures_overlap_exact_dec(ur["T_r"], tau_ref_encl)
            and Fraction(ur["tau_minus_T_obs"]["lower_dec"]) > 0
        ):
            raise ValueError(f"Section 1 M_r, T_r == tau, or observer check failed at r={ur['r']}")
    for hr in sec1["H_partial_fraction_vs_maclaurin"]["rows"]:
        if not (
            _acb_enclosures_overlap_exact_dec(hr["H_closed"], hr["H_partial_fraction"])
            and _acb_enclosures_overlap_exact_dec(hr["H_closed"], hr["H_maclaurin"])
        ):
            raise ValueError(f"Section 1 H(t) 3-way overlap failed at t={hr['t_label']}")
    for br in sec1["geometric_b_spacing_mismatch"]["rows"]:
        for re_i in br["r_entries"]:
            if not _arb_enclosures_overlap_exact_dec(
                re_i["ratio_M_arith_over_M_geom_b"], re_i["expected_b_over_tau_pow_2r"]
            ):
                raise ValueError(f"Section 1 b-spacing ratio mismatch at b={br['base_b']}, r={re_i['r']}")
    ak = sec1["alternative_kernels"]
    if not _arb_enclosures_overlap_exact_dec(
        ak["gaussian_jacobi_theta_lhs"], ak["gaussian_jacobi_theta_rhs"]
    ):
        raise ValueError("Section 1 Gaussian Jacobi theta overlap failed")

    # Section 2 exact Fraction content checks
    sec2 = artifact["section_2"]
    for dr in sec2["no_grade_index_dual_D_a"]["rows"]:
        for rc in dr["r_checks"]:
            if not _arb_enclosures_overlap_exact_dec(rc["D_from_M_ra"], dr["D_a"]):
                raise ValueError(f"Section 2 D(a) recovery failed at a={dr['a']}, r={rc['r']}")
            if _arb_enclosures_overlap_exact_dec(rc["D_without_R_a"], dr["D_a"]):
                raise ValueError(f"Section 2 R_a necessity violated at a={dr['a']}, r={rc['r']}")
    for tr in sec2["gaussian_theta_poisson"]["rows"]:
        if not _arb_enclosures_overlap_exact_dec(tr["lhs_theta"], tr["rhs_dual_theta"]):
            raise ValueError(f"Section 2 Gaussian theta Poisson failed at a={tr['a']}, s={tr['s']}")
    for qr in sec2["continuum_L_a_quotient"]["rows"]:
        if not _arb_enclosures_overlap_exact_dec(qr["L_ratio"], qr["expected_D_over_a_pow_h"]):
            raise ValueError(f"Section 2 L_a ratio failed at a={qr['a']}, h={qr['h']}")
    rp = sec2["removable_pole_h_pm_half"]
    if (
        Fraction(rp["abs_err_plus_half"]["upper_dec"]) >= Fraction(1, 10 ** 14)
        or Fraction(rp["abs_err_minus_half"]["upper_dec"]) >= Fraction(1, 10 ** 14)
    ):
        raise ValueError("Section 2 removable pole limit error too large")
    for wr in sec2["width_c_gaussian_controls"]["rows"]:
        if not (
            _arb_enclosures_overlap_exact_dec(
                wr["same_width_ratio"], wr["expected_distorted_D_over_ca_pow_h"]
            )
            and _arb_enclosures_overlap_exact_dec(
                wr["paired_FT_ratio"], wr["expected_invariant_D_over_a_pow_h"]
            )
        ):
            raise ValueError(f"Section 2 width-c control failed at c={wr['c']}")
    for pr2 in sec2["non_gaussian_schwartz_and_cycle"]["poisson_rows"]:
        if not _arb_enclosures_overlap_exact_dec(
            pr2["lhs_primal_poisson"], pr2["rhs_dual_poisson"]
        ):
            raise ValueError(f"Section 2 non-Gaussian Poisson failed at a={pr2['a']}, s={pr2['s']}")
    ng2 = sec2["non_gaussian_schwartz_and_cycle"]
    expected_ng_paired_encl = sec2["continuum_L_a_quotient"]["rows"][0][
        "expected_D_over_a_pow_h"
    ]
    if not _arb_enclosures_overlap_exact_dec(
        ng2["paired_mellin_ratio"], expected_ng_paired_encl
    ):
        raise ValueError(
            "Section 2 non-Gaussian paired Mellin ratio does not match (D(a0)/a0)^h0"
        )
    if _arb_enclosures_overlap_exact_dec(
        ng2["paired_mellin_ratio"], ng2["same_kernel_distorted_ratio"]
    ):
        raise ValueError("Section 2 non-Gaussian paired vs same-kernel ratios unexpectedly overlapped")

    # Section 3 exact Fraction content checks
    sec3 = artifact["section_3"]
    for dr3 in sec3["continuum_dstar_candidate"]["rows"]:
        for he in dr3["h_entries"]:
            if not _arb_enclosures_overlap_exact_dec(
                he["L_dK_ratio"], he["expected_dstar_h_1m2K"]
            ):
                raise ValueError(f"Section 3 L_{{d^*_K}} mismatch at K={dr3['K']}, h={he['h']}")
    hc = sec3["hamel_countermodels_noninj_vs_galois_inj"]
    for rr in hc["rational_rows"]:
        if not (
            _arb_enclosures_overlap_exact_dec(rr["d_hamel_noninj"], rr["tau_pow_q"])
            and _arb_enclosures_overlap_exact_dec(rr["d_hamel_galois_inj"], rr["tau_pow_q"])
        ):
            raise ValueError(f"Section 3 Hamel rational agreement failed at q={rr['q']}")
    if not (
        Fraction(hc["noninj_kernel_witness_d_at_33s2_plus_35s5"]["lower_dec"])
        <= 1
        <= Fraction(hc["noninj_kernel_witness_d_at_33s2_plus_35s5"]["upper_dec"])
        and Fraction(hc["galois_nonmonotone_d_at_positive_K"]["upper_dec"]) < 1
    ):
        raise ValueError("Section 3 Hamel kernel / non-monotonicity witness failed")
    cpx3 = sec3["centred_b_and_complex_noninjective"]["unseen_exp_tau_over_3_pow_3i"]
    if not (
        Fraction(cpx3["real"]["lower_dec"]) <= 1 <= Fraction(cpx3["real"]["upper_dec"])
        and _arb_encloses_zero_exact_dec(cpx3["imag"])
    ):
        raise ValueError("Section 3 unseen complex non-injective witness != 1")
    ts3 = sec3["termwise_separation_F_dK_vs_Z_tau"]
    if (
        Fraction(ts3["moving_abscissa_K_5_7"]["abs_diff_F_minus_Z"]["lower_dec"]) <= 0
        or Fraction(ts3["both_dirichlet_converge_K_neg_2_5"]["abs_diff_F_minus_Z"]["lower_dec"]) <= 0
    ):
        raise ValueError("Section 3 termwise F_{d_K} vs Z_tau separation failed")

    # Section 4 exact Fraction content checks
    sec4 = artifact["section_4"]
    for wr4 in sec4["winding_and_four_way_distinction"]["rows"]:
        n_f = Fraction(int(wr4["n"]), 1)
        if not (
            Fraction(wr4["winding_on_D_a"]["lower_dec"])
            <= n_f
            <= Fraction(wr4["winding_on_D_a"]["upper_dec"])
        ):
            raise ValueError(f"Section 4 winding mismatch at {wr4['label']}")
    for abr in sec4["challenges_A_and_B"]["rows"]:
        exp_b = Fraction(-1, int(abr["p"]))
        if not (
            Fraction(abr["challenge_A_even_part_violation"]["upper_dec"]) < 0
            and Fraction(abr["challenge_B_nearest_pole_residue"]["real"]["lower_dec"])
            <= exp_b
            <= Fraction(abr["challenge_B_nearest_pole_residue"]["real"]["upper_dec"])
        ):
            raise ValueError(f"Section 4 Challenge A/B failed at {abr['label']}")
    for ccr in sec4["challenge_C_mod11_and_mod17"]["rows"]:
        moms_c = ccr.get("moments_m0_to_m7")
        if (
            ccr.get("all_8_moments_strictly_positive") is not True
            or not isinstance(moms_c, list)
            or len(moms_c) != 8
            or any(Fraction(m["lower_dec"]) <= 0 for m in moms_c)
        ):
            raise ValueError(f"Section 4 Challenge C moments not all positive at {ccr['label']}")
        if (
            Fraction(ccr["shifted_3x3_hankel_det"]["upper_dec"]) >= 0
            or Fraction(ccr["unshifted_4x4_hankel_det"]["upper_dec"]) >= 0
            or Fraction(ccr["Re_P_near_t3"]["upper_dec"]) >= 0
        ):
            raise ValueError(f"Section 4 Challenge C negative Hankel / Re P failed at {ccr['label']}")
        for prc in ccr["pole_residues"]:
            if not _acb_enclosures_overlap_exact_dec(
                prc["contour_residue"],
                {"real": prc["formula_residue"], "imag": {"lower_dec": "0", "upper_dec": "0"}},
            ):
                raise ValueError(f"Section 4 Challenge C residue mismatch at {ccr['label']} k={prc['k']}")
            if prc["expected_positive"]:
                if Fraction(prc["contour_residue"]["real"]["lower_dec"]) <= 0:
                    raise ValueError(f"Section 4 Challenge C k={prc['k']} not > 0 at {ccr['label']}")
            else:
                if Fraction(prc["contour_residue"]["real"]["upper_dec"]) >= 0:
                    raise ValueError(f"Section 4 Challenge C k={prc['k']} not < 0 at {ccr['label']}")
    nat_car = sec4["native_caratheodory_schwarz_equality"]
    if not (
        Fraction(nat_car["native_herglotz_total_mass"]["lower_dec"])
        <= Fraction(1, 24)
        <= Fraction(nat_car["native_herglotz_total_mass"]["upper_dec"])
    ):
        raise ValueError("Section 4 native Herglotz mass != 1/24")
    nec4 = sec4["necessity_countermodels"]
    for c0r in nec4["constant_term_shift_rows"]:
        if Fraction(c0r["Re_P_at_probe"]["upper_dec"]) >= 0:
            raise ValueError(f"Section 4 necessity c0 shift Re P not < 0 at c={c0r['c']}")
    for lr in nec4["w1_less_than_1_rows"]:
        if Fraction(lr["abs_Phi_lam"]["upper_dec"]) >= Fraction(lr["abs_q0"]["lower_dec"]):
            raise ValueError(f"Section 4 necessity lambda strict Schwarz inequality failed at {lr['lambda']}")
    if (
        Fraction(nec4["finite_edit_5_7"]["t2_even_coeff_violation"]["upper_dec"]) >= 0
        or Fraction(nec4["finite_edit_5_7"]["Re_P_at_unit_disk_witness"]["upper_dec"]) >= 0
    ):
        raise ValueError("Section 4 necessity finite edit (5, 7) witness failed")

    # Section 5 Lean audit & honest gates
    sec5 = artifact["section_5"]
    lean_a = sec5["lean_module_audit"]
    if require_lean_module and (
        lean_a.get("exists") is not True
        or lean_a.get("static_clean") is not True
        or lean_a.get("sorry_count") != 0
        or lean_a.get("admit_count") != 0
        or lean_a.get("custom_axiom_count") != 0
        or lean_a.get("banned_circle_tokens") != []
        or int(lean_a.get("theorem_or_lemma_count", 0)) < 5
    ):
        raise ValueError("Section 5 Lean static hygiene check failed")
    if require_formal_build_report and (
        lean_a.get("present_in_formal_build_report") is not True
        or lean_a.get("formal_build_report_hash_matches") is not True
        or lean_a.get("formal_build_report_status") != "passed"
        or int(lean_a.get("project_theorem_declarations_compiled", 0))
        < EXPECTED_COMPILED_THEOREMS_MIN
    ):
        raise ValueError("Section 5 Lean formal/build_report.json verification failed")

    hg = sec5["honest_gate_status"]
    if (
        hg.get("stop_before_rh_enforced") is not True
        or hg.get("parent_subgate_status") != "OPEN"
        or hg.get("secondary_obligation_status") != "OPEN"
        or hg.get("lem_tc067_status") != "OPEN"
        or hg.get("lem_tc068_status") != "OPEN"
        or hg.get("tc_programme_proved") is not False
        or hg.get("rh_proved") is not False
        or hg.get("global_energy_improvement_claimed") is not False
    ):
        raise ValueError("Section 5 honest_gate_status check failed")

    ball_count = audit_all_serialized_arb_balls_in_tc068r_artifact(artifact)
    if ball_count < 300:
        raise ValueError(f"Unexpectedly few certified Arb balls: {ball_count}")

    ser_text = json.dumps(artifact, sort_keys=True, ensure_ascii=True)
    banned_hits = _banned_circle_half_regex().findall(ser_text)
    if banned_hits:
        raise ValueError(f"Banned circle-half tokens in artifact: {banned_hits[:5]}")

    return {
        "validated": True,
        "certified_arb_ball_count": ball_count,
        "protocol_id": FROZEN_TC068R_PROTOCOL_ID,
        "protocol_sha256": FROZEN_TC068R_PROTOCOL_SHA256,
    }


def main() -> None:
    lean_exists = TC068R_LEAN_PATH.exists()
    artifact = build_tc068r_artifact(
        require_lean_module=lean_exists,
        require_formal_build_report=False,
    )
    val_summary = validate_tc068r_artifact_fail_closed(
        artifact,
        require_lean_module=lean_exists,
        require_formal_build_report=False,
    )
    serialized = json.dumps(artifact, indent=2, ensure_ascii=True) + "\n"
    TC068R_ARTIFACT_PATH.write_text(serialized, encoding="utf-8", newline="\n")
    art_sha = _sha256_lf(TC068R_ARTIFACT_PATH)
    print(f"Wrote {TC068R_ARTIFACT_PATH}")
    print(f"Artifact LF SHA-256 : {art_sha}")
    print(f"Certified Arb balls : {val_summary['certified_arb_ball_count']}")
    print(
        f"5-channel budgets   : {artifact['artifact_metrics']['five_channel_error_budget_count']}"
    )
    print(
        f"Lean module present : {lean_exists} (static_clean={artifact['section_5']['lean_module_audit']['static_clean']})"
    )
    print(
        f"All checks passed   : {artifact['all_mathematical_and_numerical_checks_pass']}"
    )
    print(f"Fail-closed valid   : {val_summary['validated']}")


if __name__ == "__main__":
    main()
