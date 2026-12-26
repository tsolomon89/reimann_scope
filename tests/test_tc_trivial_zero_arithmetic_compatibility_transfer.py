"""Focused mathematical, numerical, protocol-freeze, fail-closed, and hygiene test suite
for TASK-TC-066 (Trivial-Zero Arithmetic Compatibility Transfer,
EPIC-TC-042 / SUBGATE-TC-043A).
"""

from __future__ import annotations

import copy
from fractions import Fraction
import json
from pathlib import Path
import re

from flint import arb, ctx as flint_ctx
import pytest

from tc.canonical_theta_correlation_bound import (
    REPO_ROOT,
    evaluate_h0_arb,
    get_prime_powers_up_to,
)
from tc.liouville_square_dilation import liouville_lambda_int
from tc.signed_dilation_arithmetic_energy import verify_section_epistemic_scope_metadata
from tc.trivial_zero_arithmetic_compatibility_transfer import (
    ERROR_BUDGET_CHANNELS,
    FROZEN_TC066_PROTOCOL_ID,
    FROZEN_TC066_PROTOCOL_REGISTRATION_COMMIT,
    FROZEN_TC066_PROTOCOL_SHA256,
    H0_STAR_COEFFS_512,
    TASK_TC_066_ID,
    TC066_APPENDIX_DOC_PATH,
    TC066_ARTIFACT_PATH,
    TC066_PROTOCOL_PATH,
    TC066_REVIEW_DOC_PATH,
    altered_large_prime_liouville_int,
    audit_all_serialized_arb_balls_in_tc066_artifact,
    compute_D_m_direct_measure_fast_arb,
    eval_F_tau_f_bessel_01_arb,
    eval_F_tau_f_bessel_7term_arb,
    eval_H0_star_arb,
    eval_W_direct_arb,
    eval_f_physical_arb,
    eval_r_measure_moment_arb,
    eval_theta_d_dual_arb,
    eval_theta_d_physical_arb,
    eval_trivial_zero_slope_S_h_arb,
    parse_exact_real_spec_arb,
    validate_tc066_artifact_fail_closed,
    verify_H0_star_exact_rationals,
    verify_frozen_tc066_protocol_immutability,
    verify_section_1_protocols_and_upstream_preservation,
    verify_tc066_review_document_consistency,
)


@pytest.fixture(scope="module")
def tc066_protocol() -> dict:
    p = verify_frozen_tc066_protocol_immutability()
    assert p["verified"] is True, p
    return p["protocol_object"]


@pytest.fixture(scope="module")
def tc066_artifact() -> dict:
    assert TC066_ARTIFACT_PATH.exists(), (
        "Missing data/tc_trivial_zero_arithmetic_compatibility_transfer.json"
    )
    return json.loads(TC066_ARTIFACT_PATH.read_text(encoding="utf-8"))


def test_tc066_frozen_protocol_and_upstream_preservation() -> None:
    """Verify all 6 frozen protocols (TC-061..TC-066), git ancestry of TC-066 protocol freeze,
    strict disjointness of fresh unseen schedules, and byte-for-byte preservation of all 11 upstream files."""
    p66 = verify_frozen_tc066_protocol_immutability()
    assert p66["verified"] is True
    assert p66["protocol_id"] == FROZEN_TC066_PROTOCOL_ID
    assert p66["computed_protocol_sha256"] == FROZEN_TC066_PROTOCOL_SHA256
    assert p66["registration_commit"] == FROZEN_TC066_PROTOCOL_REGISTRATION_COMMIT
    assert p66["zero_banned_circle_tokens"] is True
    assert p66["all_disjoint"] is True
    assert p66["git_blob_matches_registration_commit"] is True
    assert p66["registration_commit_is_ancestor_of_head"] is True

    sec1 = verify_section_1_protocols_and_upstream_preservation()
    assert sec1["all_section_1_checks_pass"] is True
    assert sec1["all_upstream_files_preserved"] is True
    ok_s, msg_s = verify_section_epistemic_scope_metadata(sec1)
    assert ok_s is True, msg_s


def test_tc066_exact_H0_star_distinct_identifier_and_physical_identities() -> None:
    """Verify distinct identifier `eval_H0_star_arb` / `H0_STAR_COEFFS_512` matches
    `v^(-5/4) * h_0(v^(-1/2))`, exact zero integral, triple-zero log moments, and `f(0) = F_tau f(0) = 0`."""
    exact = verify_H0_star_exact_rationals()
    assert exact["all_verified"] is True
    assert tuple(exact["derived_512_c0_to_c6"]) == H0_STAR_COEFFS_512
    assert exact["integral_H0_star_0_to_inf_exact"] == "0"
    assert exact["log_moments_k0_to_k3"] == {
        "k_0": "0",
        "k_1": "0",
        "k_2": "0",
        "k_3": "3/16",
    }

    saved = flint_ctx.prec
    try:
        flint_ctx.prec = 256
        for v_q in (Fraction(1, 4), Fraction(1, 1), Fraction(3, 1), Fraction(9, 1)):
            v_a = arb(v_q.numerator) / arb(v_q.denominator)
            lhs = eval_H0_star_arb(v_a, prec_bits=256)
            rhs = (v_a ** (arb(-5) / arb(4))) * evaluate_h0_arb(v_a ** (arb(-1) / arb(2)))
            assert bool((lhs - rhs).contains(0))

            f_lhs = eval_f_physical_arb(v_a, prec_bits=256)
            f_rhs = (v_a ** (arb(-1) / arb(2))) * evaluate_h0_arb(v_a)
            assert bool((f_lhs - f_rhs).contains(0))

        assert bool(eval_f_physical_arb(arb(0), prec_bits=256) == arb(0))
        assert bool(eval_F_tau_f_bessel_01_arb(arb(0), prec_bits=512) == arb(0))

        # Bessel K_0/K_1 closed form vs 7-term K_1..K_8 at w = 3/4
        w_test = arb(3) / arb(4)
        b01 = eval_F_tau_f_bessel_01_arb(w_test, prec_bits=512)
        b7 = eval_F_tau_f_bessel_7term_arb(w_test, prec_bits=512)
        assert bool(b01.overlaps(b7))
        assert bool(abs(b01 - b7) < arb(10) ** (-80))
    finally:
        flint_ctx.prec = saved


def test_tc066_live_spot_checks_and_regressions() -> None:
    """Verify live Arb evaluators, #13 repaired telescoping T_r(m, L) bound (counterexamples
    to the falsified 1/(4(L+m)) bound), 5-moment fast D_m exactness, and altered a_{>13} control."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = 384
        # S_h(K) = zeta(2h+1) at K = 1/3, h = 6
        gk = parse_exact_real_spec_arb("1/3", prec_bits=384)
        s6, _ = eval_trivial_zero_slope_S_h_arb(6, gk, prec_bits=384)
        assert bool((s6 - arb(13).zeta()).contains(0))

        # Regression for #13: verify 1/(4(L+m)) fails at (m=50, L=1) while repaired telescoping holds
        m_ce, L_ce = 50, 1
        beta_32 = (
            (arb(3) / arb(2)).lgamma()
            + arb(m_ce + 1).lgamma()
            - (arb(5) / arb(2) + arb(m_ce)).lgamma()
        ).exp()
        full_r = (arb(1) / arb(m_ce + 1) - beta_32) / arb(2)
        r_m_plus_1, _ = eval_r_measure_moment_arb(m_ce + 1, prec_bits=256)
        T_r_exact = full_r - r_m_plus_1 / arb(2)
        bad_bound = arb(1) / arb(4 * (m_ce + L_ce))
        repaired_telescoping = sum(
            (arb(1) / arb(L_ce + j) for j in range(1, m_ce + 2)), arb(0)
        ) / arb(4 * (m_ce + 1))
        assert bool(T_r_exact > bad_bound), "Expected counterexample T_r(50, 1) > 1/(4*51)"
        assert bool(T_r_exact <= repaired_telescoping), "Repaired telescoping bound must hold"

        # Fast 5-moment D_m vs direct prime-power D_m at m in {0, 9, 40} (P_max = 5000)
        D_fast, _, _ = compute_D_m_direct_measure_fast_arb(
            40, P_max=5000, split_P=500, prec_bits=256
        )
        pps_5k = get_prime_powers_up_to(5000)
        tail_5k = arb(0).union((arb(2) * arb(5000).log() + arb(1)) / arb(4 * 5000 * 5000))
        for m_chk in (0, 9, 40):
            s_dir = arb(0)
            for pk, p, _k in pps_5k:
                u = arb(pk) ** (-2)
                s_dir += arb(p).log() * (arb(pk) ** (-3)) * ((arb(1) - u) ** m_chk)
            d_direct = s_dir + tail_5k - arb(1) / arb(2 * (m_chk + 1))
            assert bool(D_fast[m_chk].overlaps(d_direct))

        # Physical vs dual Poisson at K = 1/3, d = 3
        a_scale = (arb(2) * parse_exact_real_spec_arb("tau", prec_bits=384) / arb(2)) ** gk
        th_p, _ = eval_theta_d_physical_arb(3, a_scale, N_phys=600, prec_bits=256)
        th_d, _, _ = eval_theta_d_dual_arb(3, a_scale, S_cut=55.0, prec_bits=512)
        assert bool(th_p.overlaps(th_d))

        # Direct W(3/2) sanity check
        w_32, _, _ = eval_W_direct_arb(arb(3) / arb(2), P_max=5000, prec_bits=256)
        assert bool(w_32.is_finite())

        # Altered large-prime control a_{>13}: agrees on 1..13, flips at p=17, completely multiplicative
        for n in range(1, 14):
            assert altered_large_prime_liouville_int(n, 13) == liouville_lambda_int(n)
        assert altered_large_prime_liouville_int(17, 13) == 1
        assert liouville_lambda_int(17) == -1
        for m in range(1, 20):
            for n in range(1, 20):
                assert altered_large_prime_liouville_int(m * n, 13) == (
                    altered_large_prime_liouville_int(m, 13)
                    * altered_large_prime_liouville_int(n, 13)
                )
    finally:
        flint_ctx.prec = saved


def test_tc066_certified_artifact_integrity_hygiene_and_epistemic_scope(
    tc066_artifact: dict, tc066_protocol: dict
) -> None:
    """Validate the committed certified TC-066 JSON artifact end-to-end: all 7 sections,
    fail-closed validation, 3-representation Arb balls, 5-channel error budgets, open gate flags,
    and zero bare circle-half tokens across all TC-066 code/data/test files."""
    assert tc066_artifact["task_id"] == TASK_TC_066_ID
    assert tc066_artifact["all_mathematical_and_numerical_checks_pass"] is True
    assert (
        tc066_artifact["execution_and_certification_status"]
        == "CERTIFIED_COMPLETE_NO_UNRESOLVED_CONFLICTS"
    )
    assert tc066_artifact["parent_subgate_status"] == "OPEN"
    assert tc066_artifact["rh_proved"] is False
    assert tc066_artifact["global_energy_improvement_claimed"] is False

    fc = validate_tc066_artifact_fail_closed(tc066_artifact, tc066_protocol)
    assert fc["certification_integrity_ok"] is True, fc["certification_integrity_conflicts"]
    assert fc["certification_integrity_conflicts"] == []
    assert fc["total_error_budget_records_verified"] >= 100
    assert fc["arb_ball_audit"]["verified"] is True
    assert fc["arb_ball_audit"]["total_certified_arb_balls_checked"] >= 1000
    assert fc["arb_ball_audit"]["failed_paths"] == []

    # Verify section-level pass flags & epistemic scope metadata
    for sec_k in (
        "section_1_protocols_and_upstream_preservation",
        "section_2_separate_actions_and_binomial_control",
        "section_3_trivial_zero_slopes_dm_and_Dm",
        "section_4_sublattices_dual_poisson_refinements_and_compensation",
        "section_5_sampling_proposal_obstruction",
        "section_6_downstream_H0_star_and_circularity",
        "section_7_controls_and_lean_audit",
    ):
        ok_s, msg_s = verify_section_epistemic_scope_metadata(tc066_artifact[sec_k])
        assert ok_s is True, f"{sec_k}: {msg_s}"

    # Verify §6 grade-0 ratio > 1280, exact sampler_norm_sq_at_phi containment against N=2000 reference
    # (regression for #33), PNT escape c_1_M_v = (mu(v)/v)*A_v(M/v) alignment, and §7 X=2 cancellation > 1600
    sec5 = tc066_artifact["section_5_sampling_proposal_obstruction"]
    ratio_g0 = Fraction(
        sec5["physical_series_and_grade0_comparison"]["ratio_abs_phi_1_sq_over_C_tau_0"][
            "lower_dec"
        ]
    )
    assert ratio_g0 > 1280

    samp_ball = sec5["physical_series_and_grade0_comparison"]["sampler_norm_sq_at_phi"]
    samp_lo = Fraction(samp_ball["lower_dec"])
    samp_hi = Fraction(samp_ball["upper_dec"])
    # High-cutoff N=2000 direct check must lie strictly inside certified [samp_lo, samp_hi]
    from tc.trivial_zero_arithmetic_compatibility_transfer import eval_phi_seed_arb
    saved_p = flint_ctx.prec
    try:
        flint_ctx.prec = 256
        s2000 = sum(
            (arb(n) ** (-3)) * (eval_phi_seed_arb(arb(1) / arb(n), prec_bits=256) ** 2)
            for n in range(1, 2001)
        )
        s2000_mid = Fraction(str(float(s2000.mid())))
        # Exact decimal endpoints of s2000 (radius < 1e-19 from tail beyond 2000)
        assert samp_lo < Fraction(s2000.lower().str(30, radius=False))
        assert Fraction(s2000.upper().str(30, radius=False)) < samp_hi
    finally:
        flint_ctx.prec = saved_p

    # Verify PNT escape weights include both A_v_M_over_v and c_1_M_v = (mu(v)/v) * A_v_M_over_v
    pnt_rows = tc066_artifact[
        "section_4_sublattices_dual_poisson_refinements_and_compensation"
    ]["divisor_sum_mobius_and_single_sum_W"]["pnt_escape_weights"]
    for p_r in pnt_rows:
        mu_v_q = Fraction(p_r["mu_v_over_v"]["lower_dec"])
        mu_v_hi = Fraction(p_r["mu_v_over_v"]["upper_dec"])
        for entry in p_r["schedule"]:
            assert "A_v_M_over_v" in entry and "c_1_M_v" in entry
            a_lo, a_hi = Fraction(entry["A_v_M_over_v"]["lower_dec"]), Fraction(entry["A_v_M_over_v"]["upper_dec"])
            c_lo, c_hi = Fraction(entry["c_1_M_v"]["lower_dec"]), Fraction(entry["c_1_M_v"]["upper_dec"])
            prod_bounds = [mu_v_q * a_lo, mu_v_q * a_hi, mu_v_hi * a_lo, mu_v_hi * a_hi]
            assert max(c_lo, min(prod_bounds)) <= min(c_hi, max(prod_bounds))

    sec6 = tc066_artifact["section_6_downstream_H0_star_and_circularity"]
    canc_x2 = Fraction(
        sec6["W_X_pochhammer_vs_direct_checks"]["seen_X2_diagnostic"][
            "signed_vs_abs_cancellation_ratio"
        ]["lower_dec"]
    )
    assert canc_x2 > 1600

    # Zero bare circle-half tokens across all TC-066 Python/JSON files
    p_tok = "p" + "i"
    banned_re = re.compile(r"(?i)\b" + p_tok + r"\b|Real\." + p_tok + r"|[\u03c0\u03a0]")
    for rel_p in (
        "tc/trivial_zero_arithmetic_compatibility_transfer.py",
        "data/tc_trivial_zero_arithmetic_compatibility_transfer_protocol.json",
        "data/tc_trivial_zero_arithmetic_compatibility_transfer.json",
        "tests/test_tc_trivial_zero_arithmetic_compatibility_transfer.py",
    ):
        txt = (REPO_ROOT / rel_p).read_text(encoding="utf-8")
        assert banned_re.findall(txt) == [], f"Banned circle-half token found in {rel_p}"


def test_tc066_adversarial_fail_closed_mutations(
    tc066_artifact: dict, tc066_protocol: dict
) -> None:
    """All 13 adversarial mutations against `validate_tc066_artifact_fail_closed` MUST fail closed."""

    # 1. Tampered protocol_sha256
    a1 = copy.deepcopy(tc066_artifact)
    a1["provenance"]["protocol_sha256"] = "0" * 64
    r1 = validate_tc066_artifact_fail_closed(a1, tc066_protocol)
    assert r1["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "PROTOCOL_SHA256_MISMATCH" for c in r1["certification_integrity_conflicts"])

    # 2. False rh_proved = True
    a2 = copy.deepcopy(tc066_artifact)
    a2["rh_proved"] = True
    r2 = validate_tc066_artifact_fail_closed(a2, tc066_protocol)
    assert r2["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "INVALID_RH_PROVED_FLAG" for c in r2["certification_integrity_conflicts"])

    # 3. False parent_subgate_status = CLOSED
    a3 = copy.deepcopy(tc066_artifact)
    a3["parent_subgate_status"] = "CLOSED"
    r3 = validate_tc066_artifact_fail_closed(a3, tc066_protocol)
    assert r3["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "INVALID_SUBGATE_STATUS" for c in r3["certification_integrity_conflicts"])

    # 4. Missing separate error budget channel
    a4 = copy.deepcopy(tc066_artifact)
    del a4["section_3_trivial_zero_slopes_dm_and_Dm"]["d_m_slope_vs_measure_checks"]["fresh_unseen"][0]["error_budget"]["cancellation_error"]
    r4 = validate_tc066_artifact_fail_closed(a4, tc066_protocol)
    assert r4["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "MISSING_ERROR_BUDGET_CHANNELS" for c in r4["certification_integrity_conflicts"])

    # 5. Seen index leakage into unseen d_m schedule
    a5 = copy.deepcopy(tc066_artifact)
    a5["section_3_trivial_zero_slopes_dm_and_Dm"]["d_m_slope_vs_measure_checks"]["fresh_unseen"][0]["m"] = 8
    r5 = validate_tc066_artifact_fail_closed(a5, tc066_protocol)
    assert r5["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "SEEN_LEAKAGE_IN_D_M_UNSEEN" for c in r5["certification_integrity_conflicts"])

    # 6. Broken d_m slope-vs-measure overlap
    a6 = copy.deepcopy(tc066_artifact)
    b6 = a6["section_3_trivial_zero_slopes_dm_and_Dm"]["d_m_slope_vs_measure_checks"]["fresh_unseen"][0]["d_m_from_slopes"]
    b6["lower_dec"], b6["upper_dec"] = "5.0", "5.1"
    b6["mid_float"], b6["rad_float_outward"], b6["arb_ball_str"] = 5.05, 0.05, "[5.05 +/- 0.05]"
    r6 = validate_tc066_artifact_fail_closed(a6, tc066_protocol)
    assert r6["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "D_M_OVERLAP_MISMATCH" for c in r6["certification_integrity_conflicts"])

    # 7. Broken D_m measure-vs-slope overlap
    a7 = copy.deepcopy(tc066_artifact)
    b7 = a7["section_3_trivial_zero_slopes_dm_and_Dm"]["D_m_measure_vs_slope_series_checks"]["fresh_unseen"][0]["D_m_from_measure"]
    b7["lower_dec"], b7["upper_dec"] = "5.0", "5.1"
    b7["mid_float"], b7["rad_float_outward"], b7["arb_ball_str"] = 5.05, 0.05, "[5.05 +/- 0.05]"
    r7 = validate_tc066_artifact_fail_closed(a7, tc066_protocol)
    assert r7["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "CAP_D_M_OVERLAP_MISMATCH" for c in r7["certification_integrity_conflicts"])

    # 8. Broken Theta_d physical-vs-dual Poisson overlap
    a8 = copy.deepcopy(tc066_artifact)
    b8 = a8["section_4_sublattices_dual_poisson_refinements_and_compensation"]["Theta_d_and_R_pk_poisson_checks"]["theta_rows"][0]["Theta_d_dual"]
    b8["lower_dec"], b8["upper_dec"] = "99.0", "99.1"
    b8["mid_float"], b8["rad_float_outward"], b8["arb_ball_str"] = 99.05, 0.05, "[99.05 +/- 0.05]"
    r8 = validate_tc066_artifact_fail_closed(a8, tc066_protocol)
    assert r8["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "THETA_D_OVERLAP_MISMATCH" for c in r8["certification_integrity_conflicts"])

    # 9. Broken §5C V_K^* M V_K - M matrix check
    a9 = copy.deepcopy(tc066_artifact)
    b9 = a9["section_4_sublattices_dual_poisson_refinements_and_compensation"]["reflected_pair_compensation_5C"]["rows"][0]["V_K_star_M_V_K_minus_M_frobenius"]
    b9["lower_dec"], b9["upper_dec"] = "0.5", "0.6"
    b9["mid_float"], b9["rad_float_outward"], b9["arb_ball_str"] = 0.55, 0.05, "[0.55 +/- 0.05]"
    r9 = validate_tc066_artifact_fail_closed(a9, tc066_protocol)
    assert r9["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "COMPENSATION_5C_MATRIX_MISMATCH" for c in r9["certification_integrity_conflicts"])

    # 10. Broken §7 W(X) Pochhammer-vs-direct overlap
    a10 = copy.deepcopy(tc066_artifact)
    b10 = a10["section_6_downstream_H0_star_and_circularity"]["W_X_pochhammer_vs_direct_checks"]["fresh_unseen"][0]["W_pochhammer_signed_with_tail"]
    b10["lower_dec"], b10["upper_dec"] = "42.0", "42.1"
    b10["mid_float"], b10["rad_float_outward"], b10["arb_ball_str"] = 42.05, 0.05, "[42.05 +/- 0.05]"
    r10 = validate_tc066_artifact_fail_closed(a10, tc066_protocol)
    assert r10["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "W_X_POCHHAMMER_OVERLAP_MISMATCH" for c in r10["certification_integrity_conflicts"])

    # 11. Broken §7 circularity complex overlap
    a11 = copy.deepcopy(tc066_artifact)
    b11 = a11["section_6_downstream_H0_star_and_circularity"]["circularity_generating_identity_checks"]["fresh_unseen"][0]["pochhammer_d_m_series_with_tail"]["real"]
    b11["lower_dec"], b11["upper_dec"] = "12.0", "12.1"
    b11["mid_float"], b11["rad_float_outward"], b11["arb_ball_str"] = 12.05, 0.05, "[12.05 +/- 0.05]"
    r11 = validate_tc066_artifact_fail_closed(a11, tc066_protocol)
    assert r11["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "CIRCULARITY_OVERLAP_MISMATCH" for c in r11["certification_integrity_conflicts"])

    # 12. Inverted 3-representation Arb ball
    a12 = copy.deepcopy(tc066_artifact)
    b12 = a12["section_5_sampling_proposal_obstruction"]["physical_series_and_grade0_comparison"]["phi_at_1"]
    b12["lower_dec"], b12["upper_dec"] = "2.0", "1.0"
    r12 = validate_tc066_artifact_fail_closed(a12, tc066_protocol)
    assert r12["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "ARB_BALL_VALIDATION_FAILED" for c in r12["certification_integrity_conflicts"])

    # 13. Banned circle-half token injected into artifact
    a13 = copy.deepcopy(tc066_artifact)
    a13["section_1_protocols_and_upstream_preservation"]["section_epistemic_scope_note"] += (
        " bad token Real." + "p" + "i"
    )
    r13 = validate_tc066_artifact_fail_closed(a13, tc066_protocol)
    assert r13["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "BANNED_CIRCLE_TOKENS_IN_ARTIFACT" for c in r13["certification_integrity_conflicts"])

    # 14. Section 1 upstream preservation flipped to False (#33 regression)
    a14 = copy.deepcopy(tc066_artifact)
    a14["section_1_protocols_and_upstream_preservation"]["all_upstream_files_preserved"] = False
    r14 = validate_tc066_artifact_fail_closed(a14, tc066_protocol)
    assert r14["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "SECTION1_UPSTREAM_PRESERVATION_FAILED" for c in r14["certification_integrity_conflicts"])

    # 15. Section-level pass boolean flipped to False (#33 regression)
    a15 = copy.deepcopy(tc066_artifact)
    a15["section_4_sublattices_dual_poisson_refinements_and_compensation"]["all_section_4_checks_pass"] = False
    r15 = validate_tc066_artifact_fail_closed(a15, tc066_protocol)
    assert r15["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "SECTION_PASS_FLAG_NOT_TRUE" for c in r15["certification_integrity_conflicts"])

    # 16. Top-level all_mathematical_and_numerical_checks_pass flipped to False (#33 regression)
    a16 = copy.deepcopy(tc066_artifact)
    a16["all_mathematical_and_numerical_checks_pass"] = False
    r16 = validate_tc066_artifact_fail_closed(a16, tc066_protocol)
    assert r16["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "TOP_LEVEL_PASS_FLAG_NOT_TRUE" for c in r16["certification_integrity_conflicts"])

    # 17. Lean sorry_or_admit_count mutated to 1 (#33 regression)
    a17 = copy.deepcopy(tc066_artifact)
    a17["section_7_controls_and_lean_audit"]["lean_module_audit"]["sorry_or_admit_count"] = 1
    r17 = validate_tc066_artifact_fail_closed(a17, tc066_protocol)
    assert r17["certification_integrity_ok"] is False
    assert any(c["conflict_type"] == "SECTION7_LEAN_AUDIT_FAILED" for c in r17["certification_integrity_conflicts"])


def test_tc066_review_document_guardrails_and_adversarial_mutations(
    tc066_artifact: dict, tmp_path: Path
) -> None:
    """Verify TC-066 review document guardrails and adversarial failure modes."""
    for doc_p in (TC066_REVIEW_DOC_PATH, TC066_APPENDIX_DOC_PATH):
        if doc_p.exists():
            res = verify_tc066_review_document_consistency(tc066_artifact, doc_p)
            assert res["guardrail_errors"] == [], res

    # Adversarial review mutations
    base_md = "# Clean TC-066 Check\nSUBGATE-TC-043A = OPEN; rh_proved = false.\n"
    p_clean = tmp_path / "clean.md"
    p_clean.write_text(base_md, encoding="utf-8")
    assert verify_tc066_review_document_consistency(tc066_artifact, p_clean)["verified"] is True

    p_untag = tmp_path / "untag.md"
    p_untag.write_text(base_md + "\nUntagged `[0.123 +/- 1e-4]`.\n", encoding="utf-8")
    assert verify_tc066_review_document_consistency(tc066_artifact, p_untag)["verified"] is False

    p_ltx = tmp_path / "ltx.md"
    p_ltx.write_text(base_md + "\nUntagged $[0.123 \\pm 0.01]$.\n", encoding="utf-8")
    assert verify_tc066_review_document_consistency(tc066_artifact, p_ltx)["verified"] is False

    p_circ = tmp_path / "circ.md"
    p_circ.write_text(base_md + "\nBad \\" + "p" + "i token.\n", encoding="utf-8")
    assert verify_tc066_review_document_consistency(tc066_artifact, p_circ)["verified"] is False

    p_rh = tmp_path / "rh.md"
    p_rh.write_text(base_md.replace("rh_proved = false", "rh_proved = true"), encoding="utf-8")
    assert verify_tc066_review_document_consistency(tc066_artifact, p_rh)["verified"] is False
