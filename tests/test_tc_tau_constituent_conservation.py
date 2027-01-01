"""Focused mathematical, numerical, protocol-freeze, fail-closed, review-consistency,
and tau-hygiene test suite for TASK-TC-068R (Why Does zeta Require the Same tau in Its
Arithmetic and Geometry?; STRICT STOP-BEFORE-RH SCOPE; EPIC-TC-042 / SUBGATE-TC-043A /
OBL-CT-001A).
"""

from __future__ import annotations

import copy
from fractions import Fraction
import json
from pathlib import Path

from flint import acb, arb, arb_mat, ctx as flint_ctx
import pytest

from tc.canonical_theta_correlation_bound import REPO_ROOT
from tc.coupled_scale_energy_bootstrap import _frac_to_arb, _tau_arb
from tc.limit_survival_monodromy_band import _banned_circle_half_regex
from tc.signed_dilation_arithmetic_energy import verify_section_epistemic_scope_metadata
from tc.tau_constituent_conservation import (
    EXPECTED_UPSTREAM_IMMUTABLE_COUNT,
    FROZEN_TC068R_PROTOCOL_ID,
    FROZEN_TC068R_PROTOCOL_REGISTRATION_COMMIT,
    FROZEN_TC068R_PROTOCOL_SHA256,
    TC068R_ARTIFACT_PATH,
    TC068R_LEAN_PATH,
    TC068R_PROTOCOL_PATH,
    _eval_challenge_C_closed_acb,
    _eval_challenge_C_moments_arb,
    _parse_spec_arb_tc068r,
    audit_all_serialized_arb_balls_in_tc068r_artifact,
    compute_M_r_rational_recurrence,
    eval_H_closed_acb,
    eval_H_maclaurin_certified_acb,
    eval_H_partial_fraction_certified_acb,
    eval_L_a_acb,
    validate_tc068r_artifact_fail_closed,
    verify_frozen_tc068r_protocol_immutability,
    verify_section_0_protocols_and_upstream_preservation,
    verify_tc068r_review_document_consistency,
)


@pytest.fixture(scope="module")
def tc068r_protocol() -> dict:
    p = verify_frozen_tc068r_protocol_immutability()
    assert p["verified"] is True, p
    return json.loads(TC068R_PROTOCOL_PATH.read_text(encoding="utf-8"))


@pytest.fixture(scope="module")
def tc068r_artifact() -> dict:
    assert (
        TC068R_ARTIFACT_PATH.exists()
    ), "Missing data/tc_tau_constituent_conservation.json"
    return json.loads(TC068R_ARTIFACT_PATH.read_text(encoding="utf-8"))


def test_tc068r_frozen_protocol_and_upstream_preservation(tc068r_protocol: dict) -> None:
    """Verify all 10 frozen protocols (TC-061..TC-068R), Commit 1 git blob/ancestry,
    28/28 strict SEEN vs FRESH_UNSEEN disjointness, and all 33/33 immutable upstream files."""
    p68r = verify_frozen_tc068r_protocol_immutability()
    assert p68r["verified"] is True
    assert p68r["protocol_id"] == FROZEN_TC068R_PROTOCOL_ID
    assert p68r["computed_sha256"] == FROZEN_TC068R_PROTOCOL_SHA256
    assert p68r["registration_commit"] == FROZEN_TC068R_PROTOCOL_REGISTRATION_COMMIT
    assert p68r["git_blob_ok"] is True
    assert p68r["git_ancestry_ok"] is True
    assert p68r["banned_circle_tokens"] == []
    assert p68r["disjoint_check_count"] == 28
    assert p68r["all_seen_unseen_disjoint"] is True

    sec0 = verify_section_0_protocols_and_upstream_preservation(tc068r_protocol)
    assert sec0["all_section_0_checks_pass"] is True
    assert sec0["all_upstream_files_preserved"] is True
    assert sec0["upstream_file_count"] == EXPECTED_UPSTREAM_IMMUTABLE_COUNT
    assert len(sec0["protocol_verifications"]) == 10
    assert all(sec0["protocol_verifications"].values())
    assert "TC-068-review.pdf" in sec0["source_availability_note"]
    assert "TC-067-review.pdf" in sec0["source_availability_note"]
    ok_ep, msg_ep = verify_section_epistemic_scope_metadata(sec0)
    assert ok_ep is True, msg_ep


def test_tc068r_live_core_identities_and_controls() -> None:
    """Live 256-bit+ Arb checks across §1 (purely rational M_r recurrence, T_17 == tau,
    3-way H(t) agreement), §2 (continuum D(a) = tau/a, L_a quotient, non-Gaussian Schwartz),
    §3 (non-injective Hamel kernel vs injective Galois-flip non-monotonicity, complex witness),
    and §4 (Challenge C mod 17 positive moments + negative Hankel/Re P, Caratheodory Phi(q)=q)."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = 256
        tau = _tau_arb()
        half = arb(1) / arb(2)

        # 1) §1: Two independent purely rational M_r recurrences + T_17 == tau + 3-way H(t)
        M_dir, M_half = compute_M_r_rational_recurrence(32)
        assert M_dir[1] == Fraction(1, 24)
        assert all(M_dir[r] == M_half[r] and M_dir[r] > 0 for r in range(1, 33))
        M17 = _frac_to_arb(M_dir[17])
        T17 = (arb(34).zeta() / M17) ** (arb(1) / arb(34))
        assert (T17 - tau).contains(arb(0))
        T_obs17 = M17 ** (-arb(1) / arb(34))
        assert arb(0) < tau - T_obs17 < (tau * (arb(2) ** (-34)) / arb(17)).upper()

        t_c = acb(arb(41) / arb(100), arb(83) / arb(100))
        H_cl = eval_H_closed_acb(t_c, prec_bits=256)
        H_pf, _ = eval_H_partial_fraction_certified_acb(t_c, 2000, prec_bits=256)
        H_mac, _ = eval_H_maclaurin_certified_acb(t_c, M_dir, 30, prec_bits=384)
        assert (H_cl.real - H_pf.real).contains(arb(0)) and (H_cl.imag - H_pf.imag).contains(arb(0))
        assert (H_cl.real - H_mac.real).contains(arb(0)) and (H_cl.imag - H_mac.imag).contains(arb(0))

        # 2) §2: Continuum dual D(a) = tau/a & L_a(1/2+h)/L_a(1/2-h) == [D(a)/a]^h
        a_v = _parse_spec_arb_tc068r("sqrt(5)", prec_bits=256)
        h_v = _parse_spec_arb_tc068r("sqrt(3)/2", prec_bits=256)
        D_a = tau / a_v
        L_rat = (
            eval_L_a_acb(a_v, acb(half + h_v), prec_bits=256).real
            / eval_L_a_acb(a_v, acb(half - h_v), prec_bits=256).real
        )
        assert (L_rat - (D_a / a_v) ** h_v).contains(arb(0))

        # Non-Gaussian Schwartz (1+3v^2)exp(-v^2/2) <-> (4-3w^2)exp(-w^2/2): exact Mellin cancellation
        z_ng = half + h_v
        assert ((arb(1) + arb(3) * z_ng) - (arb(4) - arb(3) * (arb(1) - z_ng))).contains(arb(0))

        # 3) §3: Non-injective Hamel (7/3, -11/5) kernel witness vs injective Galois-flip
        # A_ni(33*sqrt(2) + 35*sqrt(5)) = 33*(7/3) + 35*(-11/5) = 77 - 77 = 0 => d == 1!
        A_ni_ker = arb(33) * (arb(7) / arb(3)) + arb(35) * (-arb(11) / arb(5))
        assert A_ni_ker.contains(arb(0)) and (A_ni_ker.exp() - arb(1)).contains(arb(0))
        # Injective Galois-flip: K = 3/7 + 2*sqrt(2) - sqrt(5) > 0, yet A_gal(K) < 0 => d_gal(K) < 1!
        K_pos = _parse_spec_arb_tc068r("3/7 + 2*sqrt(2) - sqrt(5)", prec_bits=256)
        assert K_pos > arb(0)
        A_gal_K = (arb(3) / arb(7) - arb(2) * arb(2).sqrt() - arb(5).sqrt()) * tau.log()
        assert A_gal_K.exp() < arb(1)
        # Unseen complex non-injective: (exp(tau/3))^(3*i) == 1
        cpx_un = (acb(arb(0), tau / arb(3)) * acb(3)).exp()
        assert (cpx_un.real - arb(1)).contains(arb(0)) and cpx_un.imag.contains(arb(0))

        # 4) §4: Challenge C mod 17 (r_+=2, r_-=5, eps=7/20): oddness, all 8 moments > 0,
        # YET shifted 3x3 & unshifted 4x4 Hankel dets < 0 & Re P_C < 0 near t_3!
        eps_17 = arb(7) / arb(20)
        t_o = arb(47) / arb(100)
        odd_17 = (
            _eval_challenge_C_closed_acb(acb(t_o), 17, 2, 5, eps_17).real + half
        ) + (
            _eval_challenge_C_closed_acb(acb(-t_o), 17, 2, 5, eps_17).real + half
        )
        assert odd_17.contains(arb(0))
        moms17 = _eval_challenge_C_moments_arb(17, 2, 5, eps_17, count=8, prec_bits=384)
        assert len(moms17) == 8 and all(m > arb(0) for m in moms17)
        assert arb_mat([[moms17[i + j + 1] for j in range(3)] for i in range(3)]).det() < arb(0)
        assert arb_mat([[moms17[i + j] for j in range(4)] for i in range(4)]).det() < arb(0)
        t_p3 = acb(arb(1) / arb(100), arb(3) * tau / arb(17))
        Re_P_17 = arb(2) * (_eval_challenge_C_closed_acb(t_p3, 17, 2, 5, eps_17).real + half)
        assert Re_P_17 < arb(0)

        # Native Caratheodory Phi(q) == q & Herglotz mass == 1/24
        qv = acb(arb(7) / arb(20)) * acb(arb(0), arb(5) / arb(7)).exp()
        Pq = (acb(1) + qv) / (acb(1) - qv)
        Phiq = (Pq - acb(1)) / (Pq + acb(1))
        assert Pq.real > arb(0)
        assert (Phiq.real - qv.real).contains(arb(0)) and (Phiq.imag - qv.imag).contains(arb(0))
        assert (arb(2).zeta() / (tau * tau) - arb(1) / arb(24)).contains(arb(0))
    finally:
        flint_ctx.prec = saved


def test_tc068r_full_artifact_validation_and_error_budgets(tc068r_artifact: dict) -> None:
    """Validate complete data/tc_tau_constituent_conservation.json artifact fail-closed
    under default strict Lean + formal/build_report.json enforcement."""
    assert TC068R_LEAN_PATH.exists(), "Missing formal/RiemannScope/TauConstituentConservation.lean"
    res = validate_tc068r_artifact_fail_closed(tc068r_artifact)
    assert res["validated"] is True
    assert res["certified_arb_ball_count"] >= 350
    assert tc068r_artifact["artifact_metrics"]["five_channel_error_budget_count"] >= 4
    lean_a = tc068r_artifact["section_5"]["lean_module_audit"]
    assert lean_a["present_in_formal_build_report"] is True
    assert lean_a["formal_build_report_hash_matches"] is True
    assert lean_a["formal_build_report_status"] == "passed"
    assert int(lean_a["project_theorem_declarations_compiled"]) >= 876
    assert tc068r_artifact["stop_before_rh_enforced"] is True
    assert tc068r_artifact["parent_subgate_status"] == "OPEN"
    assert tc068r_artifact["secondary_obligation_status"] == "OPEN"
    assert tc068r_artifact["lem_tc067_status"] == "OPEN"
    assert tc068r_artifact["lem_tc068_status"] == "OPEN"
    assert tc068r_artifact["tc_programme_proved"] is False
    assert tc068r_artifact["rh_proved"] is False
    assert tc068r_artifact["global_energy_improvement_claimed"] is False
    assert "TC-068-review.pdf" in tc068r_artifact["source_availability_note"]
    assert "TC-067-review.pdf" in tc068r_artifact["source_availability_note"]
    assert audit_all_serialized_arb_balls_in_tc068r_artifact(tc068r_artifact) == res[
        "certified_arb_ball_count"
    ]


def test_tc068r_adversarial_fail_closed_artifact_mutations(tc068r_artifact: dict) -> None:
    """Verify 46 distinct adversarial mutations are ALL rejected fail-closed by default
    validate_tc068r_artifact_fail_closed across all 6 sections, governance flags, and
    strict formal/build_report.json enforcement."""

    def _expect_fail(mutator) -> None:
        bad = copy.deepcopy(tc068r_artifact)
        mutator(bad)
        with pytest.raises(ValueError):
            validate_tc068r_artifact_fail_closed(bad)

    def _ball_patch(lo: str, hi: str) -> dict:
        lo_f, hi_f = float(lo), float(hi)
        mid = 0.5 * (lo_f + hi_f)
        rad = max(abs(hi_f - mid), abs(mid - lo_f), 1e-6)
        return {
            "lower_dec": lo,
            "upper_dec": hi,
            "mid_float": mid,
            "rad_float_outward": rad,
            "arb_ball_str": f"[{mid} +/- {rad}]",
        }

    # M1-M5: Top-level provenance & master flag
    _expect_fail(lambda a: a.__setitem__("task_id", "TASK-TC-068"))
    _expect_fail(lambda a: a.__setitem__("protocol_id", "WRONG-PROTOCOL"))
    _expect_fail(lambda a: a.__setitem__("protocol_sha256", "0" * 64))
    _expect_fail(lambda a: a.__setitem__("protocol_registration_commit", "1" * 40))
    _expect_fail(
        lambda a: a.__setitem__("all_mathematical_and_numerical_checks_pass", False)
    )

    # M6-M13: STOP-BEFORE-RH + all 7 honest open/false governance flags
    _expect_fail(lambda a: a.__setitem__("stop_before_rh_enforced", False))
    _expect_fail(lambda a: a.__setitem__("parent_subgate_status", "CLOSED"))
    _expect_fail(lambda a: a.__setitem__("secondary_obligation_status", "CLOSED"))
    _expect_fail(lambda a: a.__setitem__("lem_tc067_status", "PROVED"))
    _expect_fail(lambda a: a.__setitem__("lem_tc068_status", "PROVED"))
    _expect_fail(lambda a: a.__setitem__("tc_programme_proved", True))
    _expect_fail(lambda a: a.__setitem__("rh_proved", True))
    _expect_fail(lambda a: a.__setitem__("global_energy_improvement_claimed", True))

    # M14-M17: Section 0 upstream & protocol immutability
    _expect_fail(lambda a: a["section_0"].__setitem__("all_upstream_files_preserved", False))
    _expect_fail(lambda a: a["section_0"].__setitem__("upstream_file_count", 32))
    _expect_fail(lambda a: a["section_0"]["protocol_verifications"].__setitem__("TC-068", False))
    _expect_fail(
        lambda a: a["section_0"].__setitem__("seen_unseen_disjointness_verified", False)
    )

    # M18-M20: Arb ball inversion, missing error-budget channel, banned half-turn token
    _expect_fail(
        lambda a: a["section_1"]["unseen_r_and_rational_observer"]["rows"][0]["T_r"].__setitem__(
            "lower_dec", "99.0"
        )
    )
    _expect_fail(
        lambda a: a["section_1"]["error_budget"].pop("matrix_eigenvalue_perturbation_abs")
    )
    _expect_fail(
        lambda a: a["section_1"].__setitem__("injected_bad_note", "uses " + "p" + "i")
    )

    # M21-M24: Section 1 mathematical invariants
    _expect_fail(
        lambda a: a["section_1"]["rational_recurrence_cross_check"].__setitem__(
            "direct_equals_half_angle_all_r", False
        )
    )
    _expect_fail(
        lambda a: a["section_1"]["unseen_r_and_rational_observer"]["rows"][0]["M_r_arb"].update(
            _ball_patch("50.0", "51.0")
        )
    )
    _expect_fail(
        lambda a: a["section_1"]["H_partial_fraction_vs_maclaurin"]["rows"][0][
            "H_partial_fraction"
        ]["real"].update(_ball_patch("999.0", "999.5"))
    )
    _expect_fail(
        lambda a: a["section_1"]["geometric_b_spacing_mismatch"]["rows"][0]["r_entries"][0][
            "ratio_M_arith_over_M_geom_b"
        ].update(_ball_patch("99.0", "99.5"))
    )

    # M25-M29: Section 2 mathematical invariants
    _expect_fail(
        lambda a: a["section_2"]["no_grade_index_dual_D_a"]["rows"][0]["r_checks"][0][
            "D_from_M_ra"
        ].update(_ball_patch("99.0", "99.5"))
    )
    _expect_fail(
        lambda a: a["section_2"]["no_grade_index_dual_D_a"]["rows"][0]["r_checks"][0].__setitem__(
            "D_without_R_a",
            copy.deepcopy(a["section_2"]["no_grade_index_dual_D_a"]["rows"][0]["D_a"]),
        )
    )
    _expect_fail(
        lambda a: a["section_2"]["gaussian_theta_poisson"]["rows"][0]["lhs_theta"].update(
            _ball_patch("999.0", "999.5")
        )
    )
    _expect_fail(
        lambda a: a["section_2"]["removable_pole_h_pm_half"]["abs_err_plus_half"].update(
            _ball_patch("0.1", "0.2")
        )
    )
    _expect_fail(
        lambda a: a["section_2"]["non_gaussian_schwartz_and_cycle"].__setitem__(
            "same_kernel_distorted_ratio",
            copy.deepcopy(a["section_2"]["non_gaussian_schwartz_and_cycle"]["paired_mellin_ratio"]),
        )
    )

    # M30-M33: Section 3 algebraic grade challenge invariants
    _expect_fail(
        lambda a: a["section_3"]["continuum_dstar_candidate"]["rows"][0]["h_entries"][0][
            "L_dK_ratio"
        ].update(_ball_patch("99.0", "99.5"))
    )
    _expect_fail(
        lambda a: a["section_3"]["hamel_countermodels_noninj_vs_galois_inj"][
            "noninj_kernel_witness_d_at_33s2_plus_35s5"
        ].update(_ball_patch("2.0", "2.1"))
    )
    _expect_fail(
        lambda a: a["section_3"]["centred_b_and_complex_noninjective"][
            "unseen_exp_tau_over_3_pow_3i"
        ]["real"].update(_ball_patch("2.0", "2.1"))
    )
    _expect_fail(
        lambda a: a["section_3"]["termwise_separation_F_dK_vs_Z_tau"]["moving_abscissa_K_5_7"][
            "abs_diff_F_minus_Z"
        ].update(_ball_patch("-0.1", "0.1"))
    )

    # M34-M40: Section 4 constituent winding, Challenges A-C, Caratheodory, necessity
    _expect_fail(
        lambda a: a["section_4"]["winding_and_four_way_distinction"]["rows"][0][
            "winding_on_D_a"
        ].update(_ball_patch("99.0", "99.5"))
    )
    _expect_fail(
        lambda a: a["section_4"]["challenges_A_and_B"]["rows"][0][
            "challenge_A_even_part_violation"
        ].update(_ball_patch("0.1", "0.2"))
    )
    _expect_fail(
        lambda a: a["section_4"]["challenges_A_and_B"]["rows"][0][
            "challenge_B_nearest_pole_residue"
        ]["real"].update(_ball_patch("0.5", "0.6"))
    )
    _expect_fail(
        lambda a: a["section_4"]["challenge_C_mod11_and_mod17"]["rows"][0][
            "moments_m0_to_m7"
        ][0].update(_ball_patch("-0.2", "-0.1"))
    )
    _expect_fail(
        lambda a: a["section_4"]["challenge_C_mod11_and_mod17"]["rows"][0][
            "shifted_3x3_hankel_det"
        ].update(_ball_patch("0.1", "0.2"))
    )
    _expect_fail(
        lambda a: a["section_4"]["native_caratheodory_schwarz_equality"][
            "native_herglotz_total_mass"
        ].update(_ball_patch("0.5", "0.6"))
    )
    _expect_fail(
        lambda a: a["section_4"]["necessity_countermodels"]["finite_edit_5_7"][
            "Re_P_at_unit_disk_witness"
        ].update(_ball_patch("0.5", "0.6"))
    )

    # M41-M46: Section 5 Lean/report/gates + #270 fail-closed hardening (T_r == tau & ng paired ratio)
    _expect_fail(
        lambda a: a["section_5"]["lean_module_audit"].__setitem__("sorry_count", 1)
    )
    _expect_fail(
        lambda a: a["section_5"]["lean_module_audit"].__setitem__(
            "formal_build_report_hash_matches", False
        )
    )
    _expect_fail(
        lambda a: a["section_5"]["lean_module_audit"].__setitem__(
            "present_in_formal_build_report", False
        )
    )
    _expect_fail(
        lambda a: a["section_5"]["honest_gate_status"].__setitem__("rh_proved", True)
    )
    _expect_fail(
        lambda a: a["section_1"]["unseen_r_and_rational_observer"]["rows"][0]["T_r"].update(
            _ball_patch("7.0", "7.1")
        )
    )
    _expect_fail(
        lambda a: a["section_2"]["non_gaussian_schwartz_and_cycle"][
            "paired_mellin_ratio"
        ].update(_ball_patch("3.0", "3.1"))
    )


def test_tc068r_review_document_consistency_positive_and_negative(
    tc068r_artifact: dict, tmp_path: Path
) -> None:
    """Verify hardened review-document consistency checker on live docs AND synthetic
    positive/negative tests covering all 3 tag syntaxes, zero-centered intervals, multi-column
    tables, untagged intervals, banned tokens, and all honest governance guardrails."""
    # 1) Live review docs hygiene + tag check
    live = verify_tc068r_review_document_consistency(artifact=tc068r_artifact)
    assert live["all_docs_hygiene_clean"] is True, live
    assert live["verified"] is True, live

    # 2) Synthetic positive test covering all 3 tag syntaxes + zero-centered + multi-column table
    t17 = tc068r_artifact["section_1"]["unseen_r_and_rational_observer"]["rows"][0]["T_r"]
    lo17 = Fraction(t17["lower_dec"])
    hi17 = Fraction(t17["upper_dec"])
    disp_wide = f"[{float(lo17) - 1e-4:.6f}, {float(hi17) + 1e-4:.6f}]"
    cpx_im = tc068r_artifact["section_3"]["centred_b_and_complex_noninjective"][
        "unseen_exp_tau_over_3_pow_3i"
    ]["imag"]
    rad_im = (
        max(abs(float(Fraction(cpx_im["lower_dec"]))), abs(float(Fraction(cpx_im["upper_dec"]))))
        + 1e-10
    )
    good_md = tmp_path / "good_review.md"
    good_md.write_text(
        "\n".join(
            [
                "# Synthetic Good TC-068R Review",
                f'| Col A | `{disp_wide}` <!-- tc-enclosure: path="section_1.unseen_r_and_rational_observer.rows[0].T_r" --> | `inline code` | `[+/- {rad_im:.3e}]` <!-- tc-enclosure: section_3.centred_b_and_complex_noninjective.unseen_exp_tau_over_3_pow_3i.imag --> |',
                "Doc mention of `<!-- tc-enclosure: example -->` inside inline code is ignored.",
            ]
        )
        + "\n",
        encoding="utf-8",
    )
    res_good = verify_tc068r_review_document_consistency(
        artifact=tc068r_artifact, review_paths={"good": good_md}
    )
    assert res_good["verified"] is True, res_good
    assert res_good["matched_tag_count"] == 2

    # 3) 11 adversarial negative tests
    neg_cases = [
        (
            "narrowed_not_outward",
            '`[6.283000, 6.283100]` <!-- tc-enclosure: path="section_1.unseen_r_and_rational_observer.rows[0].T_r" -->\n',
        ),
        (
            "unmatched_comment",
            'Missing backticked ball <!-- tc-enclosure: path="section_1.unseen_r_and_rational_observer.rows[0].T_r" -->\n',
        ),
        ("untagged_plusminus", "Untagged `[6.283 +/- 1e-5]` interval.\n"),
        ("untagged_latex_pm", "Untagged $[6.283 \\pm 0.001]$ interval.\n"),
        ("banned_half_turn", "Uses banned " + "p" + "i token.\n"),
        ("false_rh", "rh_proved = true\n"),
        ("false_tc_prog", "tc_programme_proved = true\n"),
        ("false_global_energy", "global_energy_improvement_claimed = true\n"),
        ("false_subgate", "SUBGATE-TC-043A = CLOSED\n"),
        ("false_obl_ct", "OBL-CT-001A = CLOSED\n"),
        ("false_lem68", "LEM-TC068 = PROVED\n"),
    ]
    for name, body in neg_cases:
        p = tmp_path / f"bad_{name}.md"
        p.write_text(body, encoding="utf-8")
        res_bad = verify_tc068r_review_document_consistency(
            artifact=tc068r_artifact, review_paths={name: p}
        )
        assert (
            res_bad["verified"] is False
        ), f"Expected fail-closed rejection on {name}: {res_bad}"


def test_tc068r_zero_banned_circle_half_tokens_across_all_owned_files() -> None:
    """Enforce zero bare circle-half tokens across all 4 owned TC-068R Python/JSON/test files."""
    owned = [
        REPO_ROOT / "tc" / "tau_constituent_conservation.py",
        REPO_ROOT / "data" / "tc_tau_constituent_conservation_protocol.json",
        REPO_ROOT / "data" / "tc_tau_constituent_conservation.json",
        REPO_ROOT / "tests" / "test_tc_tau_constituent_conservation.py",
    ]
    for path in owned:
        assert path.exists(), f"Missing owned file {path}"
        hits = _banned_circle_half_regex().findall(path.read_text(encoding="utf-8"))
        assert hits == [], f"Banned half-turn tokens in {path}: {hits[:5]}"
