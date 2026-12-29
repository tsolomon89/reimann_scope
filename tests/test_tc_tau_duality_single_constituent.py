"""Focused mathematical, numerical, protocol-freeze, fail-closed, review-consistency,
and tau-hygiene test suite for TASK-TC-068 (Why Must tau Itself Force the Two Reflections
to Agree at One Constituent?; EPIC-TC-042 / SUBGATE-TC-043A / OBL-CT-001A).
"""

from __future__ import annotations

import copy
from fractions import Fraction
import json
from pathlib import Path

from flint import acb, arb, ctx as flint_ctx
import pytest

from tc.canonical_theta_correlation_bound import REPO_ROOT
from tc.coupled_scale_energy_bootstrap import _tau_arb
from tc.limit_survival_monodromy_band import _banned_circle_half_regex
from tc.same_zero_grade_reversal import _primes_up_to
from tc.signed_dilation_arithmetic_energy import verify_section_epistemic_scope_metadata
from tc.tau_duality_single_constituent import (
    EXPECTED_UPSTREAM_IMMUTABLE_COUNT,
    FROZEN_TC068_PROTOCOL_ID,
    FROZEN_TC068_PROTOCOL_REGISTRATION_COMMIT,
    FROZEN_TC068_PROTOCOL_SHA256,
    TASK_TC_068_ID,
    TC068_ARTIFACT_PATH,
    TC068_LEAN_PATH,
    TC068_PROTOCOL_PATH,
    _certify_f_order4_remainder_const_arb,
    _compute_version2_mixed_tables,
    _parse_spec_arb_tc068,
    audit_all_serialized_arb_balls_in_tc068_artifact,
    eval_C_dirichlet_certified_acb,
    eval_C_polylog_acb,
    eval_FA_A_and_a_tables,
    eval_P_bqK_acb,
    eval_V_hurwitz_flint_acb,
    eval_V_hurwitz_series_certified_acb,
    eval_chi_plus_acb,
    eval_log_H_A_accelerated_certified_acb,
    validate_tc068_artifact_fail_closed,
    verify_frozen_tc068_protocol_immutability,
    verify_section_1_protocols_and_upstream_preservation,
    verify_tc068_review_document_consistency,
)


@pytest.fixture(scope="module")
def tc068_protocol() -> dict:
    p = verify_frozen_tc068_protocol_immutability()
    assert p["verified"] is True, p
    return json.loads(TC068_PROTOCOL_PATH.read_text(encoding="utf-8"))


@pytest.fixture(scope="module")
def tc068_artifact() -> dict:
    assert (
        TC068_ARTIFACT_PATH.exists()
    ), "Missing data/tc_tau_duality_single_constituent.json"
    return json.loads(TC068_ARTIFACT_PATH.read_text(encoding="utf-8"))


def test_tc068_frozen_protocol_and_upstream_preservation(tc068_protocol: dict) -> None:
    """Verify all 9 frozen protocols (TC-061..TC-068), Commit 1 git blob/ancestry,
    28/28 strict SEEN vs FRESH_UNSEEN disjointness, and all 23/23 immutable upstream files."""
    p68 = verify_frozen_tc068_protocol_immutability()
    assert p68["verified"] is True
    assert p68["protocol_id"] == FROZEN_TC068_PROTOCOL_ID
    assert p68["computed_sha256"] == FROZEN_TC068_PROTOCOL_SHA256
    assert p68["registration_commit"] == FROZEN_TC068_PROTOCOL_REGISTRATION_COMMIT
    assert p68["git_blob_ok"] is True
    assert p68["git_ancestry_ok"] is True
    assert p68["banned_circle_tokens"] == []
    assert p68["disjoint_check_count"] == 28
    assert p68["all_seen_unseen_disjoint"] is True

    sec1 = verify_section_1_protocols_and_upstream_preservation(tc068_protocol)
    assert sec1["all_section_1_checks_pass"] is True
    assert sec1["all_upstream_files_preserved"] is True
    assert sec1["upstream_file_count"] == EXPECTED_UPSTREAM_IMMUTABLE_COUNT
    assert len(sec1["protocol_verifications"]) == 9
    assert all(sec1["protocol_verifications"].values())
    assert "TC-067-review.pdf" in sec1["source_availability_note"]
    ok_ep, msg_ep = verify_section_epistemic_scope_metadata(sec1)
    assert ok_ep is True, msg_ep


def test_tc068_live_core_identities_and_controls() -> None:
    """Live 256-bit+ Arb checks across §2 (P_{b,q,K}), §3 (graded Hurwitz FE + uniform rho),
    §4C (two-reflection split), §6 (F_A termwise ratio, accelerated log H_A, V2 positivity),
    and §7(a) (order-4 physical remainder bound)."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = 256
        tau = _tau_arb()
        half = arb(1) / arb(2)

        # 1) §2: P_{tau, 17, K}(34) == 1, P_{5*tau, 5, K}(17) == 1, generic b=7 != {0,1}
        K_v = _parse_spec_arb_tc068("sqrt(3)/2", prec_bits=256)
        p_nat = eval_P_bqK_acb(tau, 17, K_v, 34, prec_bits=256)
        assert (p_nat.real - arb(1)).contains(arb(0)) and p_nat.imag.contains(arb(0))
        p_5t = eval_P_bqK_acb(arb(5) * tau, 5, K_v, 17, prec_bits=256)
        assert (p_5t.real - arb(1)).contains(arb(0)) and p_5t.imag.contains(arb(0))
        p_gen = eval_P_bqK_acb(arb(7), 11, K_v, 17, prec_bits=256)
        assert abs(p_gen) > arb(0) and abs(p_gen - acb(1)) > arb(0)

        # 2) §3: Graded Hurwitz FE via independent Dirichlet & uniform-rho V series at theta=3/7
        z_t = acb(arb(163) / arb(100), arb(271) / arb(100))
        th = arb(3) / arb(7)
        C_dir, _ = eval_C_dirichlet_certified_acb(z_t, th, 800, prec_bits=256)
        C_poly = eval_C_polylog_acb(z_t, th, prec_bits=256)
        assert (C_dir.real - C_poly.real).contains(arb(0))
        V_ser, _, rho_u = eval_V_hurwitz_series_certified_acb(
            acb(1) - z_t, th, 35, prec_bits=384
        )
        V_fl = eval_V_hurwitz_flint_acb(acb(1) - z_t, th, prec_bits=256)
        assert rho_u < arb(1)
        assert (V_ser.real - V_fl.real).contains(arb(0))
        chi_z = eval_chi_plus_acb(z_t, prec_bits=256)
        lhs = (acb(tau ** (arb(1) - K_v)) ** (z_t - acb(half))) * V_ser
        rhs = chi_z * (acb(tau ** K_v) ** (acb(half) - z_t)) * C_dir
        assert (lhs.real - rhs.real).contains(arb(0)) and (lhs.imag - rhs.imag).contains(
            arb(0)
        )

        # 3) §4C: Exact single-constituent split identities at off-line zero
        rho = acb(arb(64) / arb(100), arb(617) / arb(100))
        delta = rho.real - half
        h = arb(1) / arb(3)
        n = 17
        b = arb(7)
        A = (acb(b) ** (-acb(h) * (rho - acb(half)))) * (acb(n) ** (-rho))
        B = (acb(b) ** (acb(h) * (rho.conjugate() - acb(half)))) * (
            acb(n) ** (rho.conjugate() - acb(1))
        )
        ABbar = A * B.conjugate()
        assert (ABbar.real - arb(1) / arb(n)).contains(arb(0)) and ABbar.imag.contains(arb(0))
        rhs_sinh = (arb(4) / arb(n)) * ((delta * (arb(n) * (b ** h)).log()).sinh() ** 2)
        assert (abs(A - B) ** 2 - rhs_sinh).contains(arb(0))

        # 4) §6: Stronger altered control F_A (ell=2, P=359, t=89/100): termwise ratio,
        # accelerated log H_A on x = 0.34, and Version 2 c_u^mix >= 0 at p_next = 367!
        t_v = arb(89) / arb(100)
        A_tab, a_tab = eval_FA_A_and_a_tables(2, 359, t_v, 380, prec_bits=256)
        assert (A_tab[13] - arb(1)).contains(arb(0))
        assert (A_tab[169] - arb(1)).contains(arb(0))
        assert A_tab[367] > arb(0) and A_tab[367] < arb(1)
        # Check termwise ratio at composite n = 367 (prime) and n = 156 = 4*3*13
        assert (a_tab[13] * A_tab[12] / A_tab[156] - arb(13).log()).contains(arb(0))
        c2_lcm, c2_mob, V2 = _compute_version2_mixed_tables(
            arb(41) / arb(100), a_tab, 380, prec_bits=256
        )
        assert (c2_lcm[367] - c2_mob[367]).contains(arb(0))
        assert c2_lcm[367] > arb(0) and V2[367] > arb(0)
        primes_4000 = _primes_up_to(4000)
        lh, lh_tail = eval_log_H_A_accelerated_certified_acb(
            acb(arb(42) / arb(100), t_v), 2, 359, t_v, 4000, primes_4000, prec_bits=320
        )
        assert lh_tail < arb(1) and lh.real.exp() > arb(0)

        # 5) §7(a): Order-4 remainder bound C4_f finite & positive
        c4 = _certify_f_order4_remainder_const_arb(arb(1) / arb(400), n_sub=40, prec_bits=256)
        assert c4 > arb(0) and c4 < arb(200)
    finally:
        flint_ctx.prec = saved


def test_tc068_full_artifact_validation_and_error_budgets(tc068_artifact: dict) -> None:
    """Validate complete data/tc_tau_duality_single_constituent.json artifact fail-closed."""
    lean_exists = TC068_LEAN_PATH.exists()
    # Flip to True once Commit 3 formal/build_report.json includes TauDualitySingleConstituent.lean
    rep_path = REPO_ROOT / "formal" / "build_report.json"
    require_report = False
    if lean_exists and rep_path.exists():
        rep = json.loads(rep_path.read_text(encoding="utf-8"))
        if "formal/RiemannScope/TauDualitySingleConstituent.lean" in (
            rep.get("formal_source_hashes") or {}
        ):
            require_report = True

    res = validate_tc068_artifact_fail_closed(
        tc068_artifact,
        require_lean_module=lean_exists,
        require_formal_build_report=require_report,
    )
    assert res["validated"] is True
    assert res["certified_arb_ball_count"] >= 600
    assert tc068_artifact["artifact_metrics"]["five_channel_error_budget_count"] >= 8
    assert tc068_artifact["primary_obligation_status"] == "OPEN"
    assert tc068_artifact["parent_subgate_status"] == "OPEN"
    assert tc068_artifact["secondary_obligation_status"] == "OPEN"
    assert tc068_artifact["lem_tc067_status"] == "OPEN"
    assert tc068_artifact["tc_programme_proved"] is False
    assert tc068_artifact["rh_proved"] is False
    assert tc068_artifact["global_energy_improvement_claimed"] is False
    assert "TC-067-review.pdf" in tc068_artifact["source_availability_note"]
    assert audit_all_serialized_arb_balls_in_tc068_artifact(tc068_artifact) == res[
        "certified_arb_ball_count"
    ]


def test_tc068_adversarial_fail_closed_artifact_mutations(tc068_artifact: dict) -> None:
    """Verify 36 distinct adversarial mutations are ALL rejected fail-closed by
    validate_tc068_artifact_fail_closed."""
    lean_exists = TC068_LEAN_PATH.exists()

    def _expect_fail(mutator, req_lean: bool = lean_exists, req_rep: bool = False) -> None:
        bad = copy.deepcopy(tc068_artifact)
        mutator(bad)
        with pytest.raises(ValueError):
            validate_tc068_artifact_fail_closed(
                bad, require_lean_module=req_lean, require_formal_build_report=req_rep
            )

    # M1-M5: Top-level provenance & master flag
    _expect_fail(lambda a: a.__setitem__("task_id", "TASK-TC-067"))
    _expect_fail(lambda a: a.__setitem__("protocol_id", "WRONG-PROTOCOL"))
    _expect_fail(lambda a: a.__setitem__("protocol_sha256", "0" * 64))
    _expect_fail(lambda a: a.__setitem__("protocol_registration_commit", "1" * 40))
    _expect_fail(
        lambda a: a.__setitem__("all_mathematical_and_numerical_checks_pass", False)
    )

    # M6-M12: All 7 honest open/false governance flags
    _expect_fail(lambda a: a.__setitem__("primary_obligation_status", "CLOSED"))
    _expect_fail(lambda a: a.__setitem__("parent_subgate_status", "CLOSED"))
    _expect_fail(lambda a: a.__setitem__("secondary_obligation_status", "CLOSED"))
    _expect_fail(lambda a: a.__setitem__("lem_tc067_status", "PROVED"))
    _expect_fail(lambda a: a.__setitem__("tc_programme_proved", True))
    _expect_fail(lambda a: a.__setitem__("rh_proved", True))
    _expect_fail(lambda a: a.__setitem__("global_energy_improvement_claimed", True))

    # M13-M16: Section 1 upstream & protocol immutability
    _expect_fail(lambda a: a["section_1"].__setitem__("all_upstream_files_preserved", False))
    _expect_fail(lambda a: a["section_1"].__setitem__("upstream_file_count", 22))
    _expect_fail(lambda a: a["section_1"]["protocol_verifications"].__setitem__("TC-067", False))
    _expect_fail(
        lambda a: a["section_1"].__setitem__("seen_unseen_disjointness_verified", False)
    )

    # M17-M19: Arb ball inversion, missing error-budget channel, banned half-turn token
    _expect_fail(
        lambda a: a["section_6"]["seen_sharp_positivity_thresholds"]["ell1_amp_p73"].__setitem__(
            "lower_dec", "99.0"
        )
    )
    _expect_fail(
        lambda a: a["section_2"]["error_budget"].pop("matrix_eigenvalue_perturbation_abs")
    )
    _expect_fail(
        lambda a: a["section_2"].__setitem__("injected_bad_note", "uses " + "p" + "i")
    )

    # M20-M22: Section 2 mathematical invariants
    _expect_fail(
        lambda a: a["section_2"]["native_tau_divisibility"]["rows"][0].__setitem__(
            "expected_indicator", 9
        )
    )
    _expect_fail(
        lambda a: a["section_2"]["sec2d_repaired_prefactor_and_polynomial_comb"][
            "prefactor_rows"
        ][0].__setitem__(
            "wrong_tau_h",
            a["section_2"]["sec2d_repaired_prefactor_and_polynomial_comb"][
                "prefactor_rows"
            ][0]["repaired_prefactor_tau_Km1_over_2"],
        )
    )
    _expect_fail(
        lambda a: a["section_2"]["sec2d_repaired_prefactor_and_polynomial_comb"][
            "polynomial_comb_An_1_plus_n2"
        ]["lhs_primal_pairing"].__setitem__("lower_dec", "9999.0")
        or a["section_2"]["sec2d_repaired_prefactor_and_polynomial_comb"][
            "polynomial_comb_An_1_plus_n2"
        ]["lhs_primal_pairing"].__setitem__("upper_dec", "9999.5")
    )

    # M23-M24: Section 3 uniform rho & graded Hurwitz FE
    _expect_fail(
        lambda a: a["section_3"]["graded_hurwitz_functional_equation"]["rows"][0][
            "V_series_uniform_rho"
        ].update({"lower_dec": "1.01", "upper_dec": "1.02", "mid_float": 1.015, "rad_float_outward": 0.01, "arb_ball_str": "[1.015 +/- 0.01]"})
    )
    _expect_fail(
        lambda a: a["section_3"]["fixed_theta_base_change_controls"]["rows"][0][
            "unnormalized_ratio"
        ]["real"].update({"lower_dec": "100.0", "upper_dec": "100.1", "mid_float": 100.05, "rad_float_outward": 0.1, "arb_ball_str": "[100.05 +/- 0.1]"})
    )

    # M25-M26: Section 4 critical zero |A-B|^2 & off-line sinh > 0
    _expect_fail(
        lambda a: a["section_4"]["critical_zeros_two_reflections"]["rows"][0][
            "abs_A_minus_B_sq"
        ].update({"lower_dec": "0.1", "upper_dec": "0.2", "mid_float": 0.15, "rad_float_outward": 0.1, "arb_ball_str": "[0.15 +/- 0.1]"})
    )
    _expect_fail(
        lambda a: a["section_4"]["offline_models_two_reflections_and_bases"]["rows"][0][
            "base_h_entries"
        ][0]["sinh_formula"].update({"lower_dec": "-0.1", "upper_dec": "0.0", "mid_float": -0.05, "rad_float_outward": 0.1, "arb_ball_str": "[-0.05 +/- 0.1]"})
    )

    # M27-M29: Section 5A, 5B, 5C
    _expect_fail(
        lambda a: a["section_5a"]["positive_bilinear_I_Q_offline"]["rows"][0][
            "I_Q_exact"
        ].update({"lower_dec": "-0.2", "upper_dec": "-0.1", "mid_float": -0.15, "rad_float_outward": 0.1, "arb_ball_str": "[-0.15 +/- 0.1]"})
    )
    _expect_fail(
        lambda a: a["section_5b"]["nonzero_strip_controls_spike_and_b7"]["rows"][0].__setitem__(
            "thm12_2_subleading_passed", False
        )
    )
    _expect_fail(
        lambda a: a["section_5c"]["nested_gram_and_haar_orthogonality"]["rows"][0][
            "psd_certification"
        ]["min_eigenvalue"].update({"lower_dec": "-0.01", "upper_dec": "0.01", "mid_float": 0.0, "rad_float_outward": 0.02, "arb_ball_str": "[+/- 0.02]"})
    )

    # M30-M33: Section 6 F_A & centred kernels
    _expect_fail(
        lambda a: a["section_6"]["unseen_FA_cases"]["rows"][0]["Res_z1_FA"].update(
            {"lower_dec": "1.05", "upper_dec": "1.06", "mid_float": 1.055, "rad_float_outward": 0.01, "arb_ball_str": "[1.055 +/- 0.01]"}
        )
    )
    _expect_fail(
        lambda a: a["section_6"]["unseen_FA_cases"]["rows"][0].__setitem__(
            "v2_c_u_mix_nonneg_all_n", False
        )
    )
    _expect_fail(
        lambda a: a["section_6"]["unseen_FA_cases"]["rows"][1][
            "v2_u0_double_pole_2ell_minus_ell2"
        ]["real"].update({"lower_dec": "1.0", "upper_dec": "1.1", "mid_float": 1.05, "rad_float_outward": 0.1, "arb_ball_str": "[1.05 +/- 0.1]"})
    )
    _expect_fail(
        lambda a: a["section_6"]["unseen_centred_kernels_nonhermitian"]["rows"][0][
            "K_unit_nonhermitian_frob"
        ].update({"lower_dec": "0.0", "upper_dec": "0.0", "mid_float": 0.0, "rad_float_outward": 0.0, "arb_ball_str": "0"})
    )

    # M34-M36: Section 7 errata, Lean static hygiene, & formal_build_report gate
    _expect_fail(
        lambda a: a["section_7"]["errata_7a_plancherel_small_X"][
            "target_limit_neg_81_64_D3"
        ].update({"lower_dec": "0.1", "upper_dec": "0.2", "mid_float": 0.15, "rad_float_outward": 0.1, "arb_ball_str": "[0.15 +/- 0.1]"})
    )
    _expect_fail(
        lambda a: a["section_7"]["lean_module_audit"].update(
            {"exists": True, "static_clean": True, "sorry_count": 1, "theorem_or_lemma_count": 6}
        ),
        req_lean=True,
    )
    _expect_fail(
        lambda a: a["section_7"]["lean_module_audit"].update(
            {
                "exists": True,
                "static_clean": True,
                "sorry_count": 0,
                "admit_count": 0,
                "custom_axiom_count": 0,
                "banned_circle_tokens": [],
                "theorem_or_lemma_count": 6,
                "present_in_formal_build_report": True,
                "formal_build_report_hash_matches": False,
                "formal_build_report_status": "passed",
                "project_theorem_declarations_compiled": 871,
            }
        ),
        req_lean=True,
        req_rep=True,
    )


    # M37-M41: #219 fail-closed hardening mutations (chi_plus rho4, A*conj(B)=1/n,
    # Thm 1.2(2) exact 2*delta - i*y, Moebius normalized_TV_arb vs rational, 7c flanking shift)
    _expect_fail(
        lambda a: a["section_3"]["chi_plus_duality"]["critical_line_abs_chi_at_rho4"].update(
            {"lower_dec": "1.2", "upper_dec": "1.3", "mid_float": 1.25, "rad_float_outward": 0.1, "arb_ball_str": "[1.25 +/- 0.1]"}
        )
    )
    _expect_fail(
        lambda a: a["section_4"]["critical_zeros_two_reflections"]["rows"][0]["A_conj_B"]["real"].update(
            {"lower_dec": "0.9", "upper_dec": "1.0", "mid_float": 0.95, "rad_float_outward": 0.1, "arb_ball_str": "[0.95 +/- 0.1]"}
        )
    )
    _expect_fail(
        lambda a: a["section_5b"]["nonzero_strip_controls_spike_and_b7"]["rows"][0][
            "thm12_2_subleading_exact_2delta_minus_iy"
        ]["real"].update(
            {"lower_dec": "0.9", "upper_dec": "1.0", "mid_float": 0.95, "rad_float_outward": 0.1, "arb_ball_str": "[0.95 +/- 0.1]"}
        )
    )
    _expect_fail(
        lambda a: a["section_5c"]["moebius_selector_ramanujan_tv"]["rows"][0]["normalized_TV_arb"].update(
            {"lower_dec": "10.0", "upper_dec": "10.1", "mid_float": 10.05, "rad_float_outward": 0.1, "arb_ball_str": "[10.05 +/- 0.1]"}
        )
    )
    _expect_fail(
        lambda a: a["section_7"]["errata_7c_exceptional_prime_and_flanking_residue"][
            "flanking_shift_from_leading"
        ]["real"].update(
            {"lower_dec": "50.0", "upper_dec": "50.1", "mid_float": 50.05, "rad_float_outward": 0.1, "arb_ball_str": "[50.05 +/- 0.1]"}
        )
    )


def test_tc068_review_document_consistency_positive_and_negative(
    tc068_artifact: dict, tmp_path: Path
) -> None:
    """Verify hardened review-document consistency checker on live docs AND synthetic
    positive/negative tests covering all 3 tag syntaxes, zero-centered intervals, multi-column
    tables, untagged intervals, banned tokens, and all honest governance guardrails."""
    # 1) Live review docs hygiene + tag check
    live = verify_tc068_review_document_consistency(artifact=tc068_artifact)
    assert live["all_docs_hygiene_clean"] is True, live
    assert live["verified"] is True, live

    # 2) Synthetic positive test covering all 3 tag syntaxes + zero-centered + multi-column table
    amp73 = tc068_artifact["section_6"]["seen_sharp_positivity_thresholds"]["ell1_amp_p73"]
    lo73 = Fraction(amp73["lower_dec"])
    hi73 = Fraction(amp73["upper_dec"])
    disp_wide = f"[{float(lo73) - 1e-4:.6f}, {float(hi73) + 1e-4:.6f}]"
    k00_im = tc068_artifact["section_6"]["unseen_centred_kernels_nonhermitian"]["rows"][0][
        "K_unit_00"
    ]["imag"]
    rad_k00 = max(abs(float(Fraction(k00_im["lower_dec"]))), abs(float(Fraction(k00_im["upper_dec"])))) + 1e-10
    good_md = tmp_path / "good_review.md"
    good_md.write_text(
        "\n".join(
            [
                "# Synthetic Good Review",
                f"| Col A | `{disp_wide}` <!-- tc-enclosure: path=\"section_6.seen_sharp_positivity_thresholds.ell1_amp_p73\" --> | `inline code` | `[+/- {rad_k00:.3e}]` <!-- tc-enclosure: section_6.unseen_centred_kernels_nonhermitian.rows[0].K_unit_00.imag --> |",
                "Doc mention of `<!-- tc-enclosure: example -->` inside inline code is ignored.",
            ]
        )
        + "\n",
        encoding="utf-8",
    )
    res_good = verify_tc068_review_document_consistency(
        artifact=tc068_artifact, review_paths={"good": good_md}
    )
    assert res_good["verified"] is True, res_good
    assert res_good["matched_tag_count"] == 2

    # 3) 10 adversarial negative tests
    neg_cases = [
        (
            "narrowed_not_outward",
            f"`[1.023840, 1.023850]` <!-- tc-enclosure: path=\"section_6.seen_sharp_positivity_thresholds.ell1_amp_p73\" -->\n",
        ),
        (
            "unmatched_comment",
            "Missing backticked ball <!-- tc-enclosure: path=\"section_6.seen_sharp_positivity_thresholds.ell1_amp_p73\" -->\n",
        ),
        ("untagged_plusminus", "Untagged `[1.234 +/- 1e-5]` interval.\n"),
        ("untagged_latex_pm", "Untagged $[1.234 \\pm 0.001]$ interval.\n"),
        ("banned_half_turn", "Uses banned " + "p" + "i token.\n"),
        ("false_rh", "rh_proved = true\n"),
        ("false_tc_prog", "tc_programme_proved = true\n"),
        ("false_subgate", "SUBGATE-TC-043A = CLOSED\n"),
        ("false_primary", "PRIMARY_OBLIGATION = CLOSED\n"),
        ("false_lem68", "LEM-TC068 = PROVED\n"),
    ]
    for name, body in neg_cases:
        p = tmp_path / f"bad_{name}.md"
        p.write_text(body, encoding="utf-8")
        res_bad = verify_tc068_review_document_consistency(
            artifact=tc068_artifact, review_paths={name: p}
        )
        assert res_bad["verified"] is False, f"Expected fail-closed rejection on {name}: {res_bad}"


def test_tc068_zero_banned_circle_half_tokens_across_all_owned_files() -> None:
    """Enforce zero bare circle-half tokens across all 4 owned TC-068 Python/JSON/test files."""
    owned = [
        REPO_ROOT / "tc" / "tau_duality_single_constituent.py",
        REPO_ROOT / "data" / "tc_tau_duality_single_constituent_protocol.json",
        REPO_ROOT / "data" / "tc_tau_duality_single_constituent.json",
        REPO_ROOT / "tests" / "test_tc_tau_duality_single_constituent.py",
    ]
    for path in owned:
        assert path.exists(), f"Missing owned file {path}"
        hits = _banned_circle_half_regex().findall(path.read_text(encoding="utf-8"))
        assert hits == [], f"Banned half-turn tokens in {path}: {hits[:5]}"
