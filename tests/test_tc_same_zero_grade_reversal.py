"""Focused mathematical, numerical, protocol-freeze, fail-closed, review-consistency,
and tau-hygiene test suite for TASK-TC-067 (Same-Zero Grade Reversal, Common-Sequence Control,
Altered Euler Quotient, Divisor-Phase Pole Detection, Positive Quadratic Quantity, & Quadratic
Transfer Obstruction; EPIC-TC-042 / SUBGATE-TC-043A / OBL-CT-001A).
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
from tc.same_zero_grade_reversal import (
    FROZEN_TC067_PROTOCOL_ID,
    FROZEN_TC067_PROTOCOL_REGISTRATION_COMMIT,
    FROZEN_TC067_PROTOCOL_SHA256,
    TASK_TC_067_ID,
    TC067_ARTIFACT_PATH,
    TC067_PROTOCOL_PATH,
    _certify_global_f_over_t2_bound_arb,
    _eval_f_series_order_r_exact,
    _parse_spec_arb,
    _primes_up_to,
    audit_all_serialized_arb_balls_in_tc067_artifact,
    compute_c_u_tables_three_ways,
    eval_E_u_accelerated_acb,
    eval_E_u_direct_prime_sum_acb,
    eval_K_KJ_mellin_certified_acb,
    eval_L_rho_operator_acb,
    eval_altered_A_recursive_and_euler,
    eval_altered_a_weights_table,
    eval_d_rho_b_K_acb,
    validate_tc067_artifact_fail_closed,
    verify_frozen_tc067_protocol_immutability,
    verify_section_1_protocols_and_upstream_preservation,
    verify_tc067_review_document_consistency,
)
from tc.signed_dilation_arithmetic_energy import verify_section_epistemic_scope_metadata


@pytest.fixture(scope="module")
def tc067_protocol() -> dict:
    p = verify_frozen_tc067_protocol_immutability()
    assert p["verified"] is True, p
    return json.loads(TC067_PROTOCOL_PATH.read_text(encoding="utf-8"))


@pytest.fixture(scope="module")
def tc067_artifact() -> dict:
    assert TC067_ARTIFACT_PATH.exists(), "Missing data/tc_same_zero_grade_reversal.json"
    return json.loads(TC067_ARTIFACT_PATH.read_text(encoding="utf-8"))


def test_tc067_frozen_protocol_and_upstream_preservation(tc067_protocol: dict) -> None:
    """Verify all 8 frozen protocols (TC-061..TC-067), Commit 1 git blob/ancestry,
    13/13 strict SEEN vs FRESH_UNSEEN disjointness, and all 19/19 immutable upstream files."""
    p67 = verify_frozen_tc067_protocol_immutability()
    assert p67["verified"] is True
    assert p67["protocol_id"] == FROZEN_TC067_PROTOCOL_ID
    assert p67["computed_sha256"] == FROZEN_TC067_PROTOCOL_SHA256
    assert p67["registration_commit"] == FROZEN_TC067_PROTOCOL_REGISTRATION_COMMIT
    assert p67["git_blob_ok"] is True
    assert p67["git_ancestry_ok"] is True
    assert p67["banned_circle_tokens"] == []
    assert p67["all_seen_unseen_disjoint"] is True

    sec1 = verify_section_1_protocols_and_upstream_preservation(tc067_protocol)
    assert sec1["all_section_1_checks_pass"] is True
    assert sec1["all_upstream_files_preserved"] is True
    assert sec1["upstream_file_count"] == 19
    assert len(sec1["protocol_verifications"]) == 8
    assert all(sec1["protocol_verifications"].values())
    ok_ep, msg_ep = verify_section_epistemic_scope_metadata(sec1)
    assert ok_ep is True, msg_ep


def test_tc067_live_section_2_3a_3b_identities() -> None:
    """Live 256-bit Arb checks of Section 2 (Q4 resonance trap, full-quartet adjoints),
    Section 3A exact [t^2] f(t) = -81/64, and Section 3B recursion == local Euler expansion."""
    assert _eval_f_series_order_r_exact(2) == Fraction(-81, 64)
    assert _eval_f_series_order_r_exact(3) == Fraction(0, 1)

    saved = flint_ctx.prec
    try:
        flint_ctx.prec = 256
        tau = _tau_arb()
        half = arb(1) / arb(2)

        # Q4 resonance trap: delta = 1/10, gamma = tau / (2 log 3), b = 3:
        # Im d_{rho,3}(1) encloses 0 despite delta != 0, while Im d_{rho,3}(sqrt(2)) != 0!
        b3 = arb(3)
        delta_q4 = arb(1) / arb(10)
        gamma_q4 = tau / (arb(2) * b3.log())
        rho_q4 = acb(half + delta_q4, gamma_q4)
        rho_q4_sharp = acb(half - delta_q4, gamma_q4)
        d_k1 = eval_d_rho_b_K_acb(rho_q4, b3, arb(1))
        d_ks2 = eval_d_rho_b_K_acb(rho_q4, b3, arb(2).sqrt())
        d_ks2_sharp = eval_d_rho_b_K_acb(rho_q4_sharp, b3, arb(2).sqrt())
        assert d_k1.imag.contains(arb(0))
        assert not d_ks2.imag.contains(arb(0))
        assert (d_ks2 + d_ks2_sharp).imag.contains(arb(0))

        # Full-quartet operator adjoint check: L_{1-rho}(P) == conj(L_{rho#}(conj(P))) == L_rho(P^{rev})
        terms_P = [(arb(1), acb(arb(1) / arb(2), arb(1) / arb(3))), (arb(-1), acb(arb(-2) / arb(5), arb(1) / arb(4)))]
        terms_Pstar = [(-k, b.conjugate()) for k, b in terms_P]
        terms_Pbar = [(k, b.conjugate()) for k, b in terms_P]
        terms_Prev = [(-k, b) for k, b in terms_P]
        L_Pstar = eval_L_rho_operator_acb(rho_q4, 2, tau, terms_Pstar)
        conj_L_sharp = eval_L_rho_operator_acb(rho_q4_sharp, 2, tau, terms_P).conjugate()
        assert (L_Pstar - conj_L_sharp).real.contains(arb(0))
        assert (L_Pstar - conj_L_sharp).imag.contains(arb(0))
        L_1mrho = eval_L_rho_operator_acb(acb(1) - rho_q4, 2, tau, terms_P)
        conj_L_sharp_bar = eval_L_rho_operator_acb(rho_q4_sharp, 2, tau, terms_Pbar).conjugate()
        L_Prev = eval_L_rho_operator_acb(rho_q4, 2, tau, terms_Prev)
        assert (L_1mrho - conj_L_sharp_bar).real.contains(arb(0))
        assert (L_1mrho - L_Prev).real.contains(arb(0))
        assert (L_1mrho - L_Prev).imag.contains(arb(0))

        # Section 3B live check at N = 23, t = 3/10 up to n = 120: A_rec == A_euler and A(n) > 0
        t_val = _parse_spec_arb("3/10")
        a_tab = eval_altered_a_weights_table(23, t_val, 120)
        A_rec, A_eul = eval_altered_A_recursive_and_euler(23, t_val, a_tab, 120)
        for n in range(1, 121):
            assert A_rec[n] > arb(0)
            assert (A_rec[n] - A_eul[n]).contains(arb(0))
    finally:
        flint_ctx.prec = saved


def test_tc067_live_section_4b_and_4c_spot_checks() -> None:
    """Live 256-bit Arb checks of Section 4B 3-way c_u(n) identity, accelerated E_u vs direct E_u,
    and Section 4C global M_0 bound + K_{K,J}(z) diagonal scaling u_K^z."""
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = 256
        u_val = _parse_spec_arb("37/100")
        c_lcm, c_mob, c_cl, V_n = compute_c_u_tables_three_ways(u_val, 80)
        for n in range(2, 81):
            assert (c_lcm[n] - c_mob[n]).contains(arb(0))
            assert (c_lcm[n] - c_cl[n]).contains(arb(0))
            assert c_cl[n].lower() >= arb(0)
            assert (V_n[n] - c_cl[n]).lower() >= -arb(10) ** (-50)

        primes = _primes_up_to(5000)
        z_gt1 = acb(arb(11) / arb(4), arb(7) / arb(5))
        eu_acc, t_acc = eval_E_u_accelerated_acb(z_gt1, u_val, 2000, primes)
        eu_dir, _ = eval_E_u_direct_prime_sum_acb(z_gt1, u_val, 2000, primes)
        assert (eu_acc.real - eu_dir.real).contains(arb(0))
        assert (eu_acc.imag - eu_dir.imag).contains(arb(0))
        assert t_acc < arb(10) ** (-8)

        # Global bound M_0 < 3 (at n_sub=200 certified enclosure is tight)
        M0 = _certify_global_f_over_t2_bound_arb(n_sub=200)
        assert arb(1) < M0 < arb(3)

        # Product Mellin diagonal scaling K_{1,1}(z) / K_{0,0}(z) == tau^z at z = 1/2 + 2i
        tau = _tau_arb()
        z_c = acb(arb(1) / arb(2), arb(2))
        K00, _ = eval_K_KJ_mellin_certified_acb(arb(1), arb(1), z_c, 9, M0, prec_bits=256)
        K11, _ = eval_K_KJ_mellin_certified_acb(tau, tau, z_c, 9, M0, prec_bits=256)
        ratio = K11 / K00
        exp_r = acb(tau) ** z_c
        assert (ratio.real - exp_r.real).contains(arb(0))
        assert (ratio.imag - exp_r.imag).contains(arb(0))
        assert not ratio.imag.contains(arb(0))
    finally:
        flint_ctx.prec = saved


def test_tc067_artifact_full_integrity_and_fail_closed_validation(
    tc067_artifact: dict,
) -> None:
    """Verify full fail-closed validation of data/tc_same_zero_grade_reversal.json (including formal/build_report.json)."""
    summary = validate_tc067_artifact_fail_closed(
        tc067_artifact, require_formal_build_report=True
    )
    assert summary["validated"] is True
    assert summary["certified_arb_ball_count"] >= 400
    assert tc067_artifact["all_mathematical_and_numerical_checks_pass"] is True
    assert tc067_artifact["section_7"]["lean_module_audit"]["present_in_formal_build_report"] is True
    assert tc067_artifact["section_7"]["lean_module_audit"]["formal_build_report_hash_matches"] is True
    assert tc067_artifact["section_7"]["lean_module_audit"]["formal_build_report_status"] == "passed"
    assert tc067_artifact["section_7"]["lean_module_audit"]["project_theorem_declarations_compiled"] == 865
    assert tc067_artifact["parent_subgate_status"] == "OPEN"
    assert tc067_artifact["secondary_obligation_status"] == "OPEN"
    assert tc067_artifact["tc_programme_proved"] is False
    assert tc067_artifact["rh_proved"] is False
    assert tc067_artifact["global_energy_improvement_claimed"] is False
    assert tc067_artifact["artifact_metrics"]["five_channel_error_budget_count"] == 6


def _corrupt_ball_to_value(ball: dict, val_str: str) -> None:
    """Replace a serialized Arb enclosure with a valid 3-rep enclosure around `val_str`."""
    f = Fraction(val_str)
    lo = f - Fraction(1, 10 ** 12)
    hi = f + Fraction(1, 10 ** 12)
    ball["lower_dec"] = f"{float(lo):.15e}"
    ball["upper_dec"] = f"{float(hi):.15e}"
    ball["mid_float"] = float(f)
    ball["rad_float_outward"] = 2e-12
    ball["arb_ball_str"] = f"[{float(f):.15e} +/- 1.5e-12]"


def test_tc067_adversarial_fail_closed_artifact_mutations(tc067_artifact: dict) -> None:
    """Verify 28 independent adversarial mutations ALL fail closed inside validate_tc067_artifact_fail_closed."""
    mutations: list[tuple[str, object]] = []

    # 1-5: Governance flags
    def m_subgate(a: dict) -> None:
        a["parent_subgate_status"] = "CLOSED"

    def m_obl(a: dict) -> None:
        a["secondary_obligation_status"] = "CLOSED"

    def m_tc_prog(a: dict) -> None:
        a["tc_programme_proved"] = True

    def m_rh(a: dict) -> None:
        a["rh_proved"] = True

    def m_energy(a: dict) -> None:
        a["global_energy_improvement_claimed"] = True

    # 6-8: Provenance & Section 1
    def m_proto_sha(a: dict) -> None:
        a["protocol_sha256"] = "0" * 64

    def m_proto_commit(a: dict) -> None:
        a["protocol_registration_commit"] = "f" * 40

    def m_upstream(a: dict) -> None:
        a["section_1"]["all_upstream_files_preserved"] = False

    # 9-11: Arb 3-rep corruption & missing 5-channel budget channel
    def m_arb_invert(a: dict) -> None:
        b = a["section_2"]["seen_page4_offline_pair"]["d_rho_a_1"]["real"]
        b["lower_dec"], b["upper_dec"] = b["upper_dec"], b["lower_dec"]
        b["lower_dec"] = "9.9"
        b["upper_dec"] = "-9.9"

    def m_arb_neg_rad(a: dict) -> None:
        a["section_2"]["seen_page4_offline_pair"]["d_rho_a_1"]["real"]["rad_float_outward"] = -1.0

    def m_budget_drop(a: dict) -> None:
        del a["section_4c"]["error_budget"]["matrix_eigenvalue_perturbation_abs"]

    # 12-13: Epistemic scope metadata & banned half-turn token
    def m_epistemic(a: dict) -> None:
        del a["section_2"]["component_epistemic_map"]

    def m_banned_tok(a: dict) -> None:
        a["section_2"]["section_epistemic_scope_note"] += " uses \\" + "p" + "i"

    # 14-16: Section 2 content mutations
    def m_s2_crit_im(a: dict) -> None:
        _corrupt_ball_to_value(a["section_2"]["unseen_critical_zeros"]["rows"][0]["d_rho_b_K"]["imag"], "0.25")

    def m_s2_quartet_zero(a: dict) -> None:
        for ge in a["section_2"]["unseen_offline_quartets"]["rows"][0]["grade_entries"]:
            _corrupt_ball_to_value(ge["d_rho_b_K"]["imag"], "0")

    def m_s2_eta_neg(a: dict) -> None:
        _corrupt_ball_to_value(a["section_2"]["unseen_real_zero_exclusion_eta"]["rows"][0]["eta_x"], "-0.1")

    # 17-18: Section 3A content mutations
    def m_s3a_ratio(a: dict) -> None:
        _corrupt_ball_to_value(a["section_3a"]["unseen_base17_control"]["taylor_ratio_rows"][0]["ratio_C17_over_Ga"], "1.0")

    def m_s3a_vandermonde(a: dict) -> None:
        _corrupt_ball_to_value(a["section_3a"]["unseen_signed_mixtures"]["rows"][0]["vandermonde_det"], "0")

    # 19-21: Section 3B content mutations
    def m_s3b_thresh(a: dict) -> None:
        _corrupt_ball_to_value(a["section_3b"]["sharp_positivity_threshold"]["amp_p19"], "1.5")

    def m_s3b_winding_zero(a: dict) -> None:
        _corrupt_ball_to_value(a["section_3b"]["unseen_FN_cases"]["rows"][0]["four_simple_zeros"][0]["winding_integral"]["real"], "0")

    def m_s3b_pole_winding(a: dict) -> None:
        _corrupt_ball_to_value(a["section_3b"]["unseen_FN_cases"]["rows"][0]["strip_pole_check"]["winding_integral"]["real"], "1")

    # 22: Section 4A content mutation
    def m_s4a_res(a: dict) -> None:
        _corrupt_ball_to_value(
            a["section_4a"]["synthetic_multiorder_pole_order"]["rows"][0]["k_checks"][1]["cauchy_coeff"]["real"],
            "999.0",
        )

    # 23-24: Section 4B content mutations
    def m_s4b_cu_drift(a: dict) -> None:
        _corrupt_ball_to_value(a["section_4b"]["unseen_Cu_dirichlet_identity"]["rows"][0]["Cu_dirichlet_with_tail"]["real"], "999.0")

    def m_s4b_landau(a: dict) -> None:
        _corrupt_ball_to_value(a["section_4b"]["landau_z1_shielding"]["double_pole_coeff_at_z1"]["real"], "0")

    # 25-28: Section 4C content mutations
    def m_s4c_H_neg_eig(a: dict) -> None:
        _corrupt_ball_to_value(a["section_4c"]["real_axis_H_psd_matrices"]["rows"][0]["psd_certification"]["min_eigenvalue"], "-0.1")

    def m_s4c_K_herm(a: dict) -> None:
        _corrupt_ball_to_value(a["section_4c"]["product_mellin_K_complex_nonhermitian"]["rows"][0]["non_hermitian_frob_norm"], "0")

    def m_s4c_v1_dp(a: dict) -> None:
        _corrupt_ball_to_value(
            a["section_4c"]["altered_control_C4_v1_vs_v2"]["rows"][0]["version_1_positive_altered"]["double_pole_coeff_at_3_5_plus_it"]["real"],
            "0",
        )

    def m_s4c_v2_pos(a: dict) -> None:
        _corrupt_ball_to_value(
            a["section_4c"]["altered_control_C4_v1_vs_v2"]["rows"][0]["version_2_mixed_negative_witness"]["V_p_mix_at_u"],
            "0.5",
        )

    # 29-34: Section 7 Lean + num-verifier #147 hardening mutations
    def m_s7_lean_missing(a: dict) -> None:
        a["section_7"]["lean_module_audit"]["exists"] = False

    def m_s7_lean_sorry(a: dict) -> None:
        a["section_7"]["lean_module_audit"]["sorry_count"] = 1

    def m_s7_lean_low_count(a: dict) -> None:
        a["section_7"]["lean_module_audit"]["theorem_or_lemma_count"] = 2

    def m_s2_seen_page4(a: dict) -> None:
        _corrupt_ball_to_value(a["section_2"]["seen_page4_offline_pair"]["d_rho_a_1"]["real"], "0.5")

    def m_s4b_boundary_drift(a: dict) -> None:
        _corrupt_ball_to_value(a["section_4b"]["unseen_Eu_boundary_singularity_half"]["rows"][0]["scaled_2_delta_sq_Eu"], "2.5")

    def m_s4c_v1_eu_tail(a: dict) -> None:
        _corrupt_ball_to_value(
            a["section_4c"]["altered_control_C4_v1_vs_v2"]["rows"][0]["version_1_positive_altered"]["Eu_alt_tail_bound"],
            "0.5",
        )

    def m_s7_lean_build_hash(a: dict) -> None:
        a["section_7"]["lean_module_audit"]["formal_build_report_hash_matches"] = False

    def m_s7_lean_build_absent(a: dict) -> None:
        a["section_7"]["lean_module_audit"]["present_in_formal_build_report"] = False

    def m_s7_lean_build_theorems_low(a: dict) -> None:
        a["section_7"]["lean_module_audit"]["project_theorem_declarations_compiled"] = 859

    mutations.extend(
        [
            ("m_subgate", m_subgate),
            ("m_obl", m_obl),
            ("m_tc_prog", m_tc_prog),
            ("m_rh", m_rh),
            ("m_energy", m_energy),
            ("m_proto_sha", m_proto_sha),
            ("m_proto_commit", m_proto_commit),
            ("m_upstream", m_upstream),
            ("m_arb_invert", m_arb_invert),
            ("m_arb_neg_rad", m_arb_neg_rad),
            ("m_budget_drop", m_budget_drop),
            ("m_epistemic", m_epistemic),
            ("m_banned_tok", m_banned_tok),
            ("m_s2_crit_im", m_s2_crit_im),
            ("m_s2_quartet_zero", m_s2_quartet_zero),
            ("m_s2_eta_neg", m_s2_eta_neg),
            ("m_s3a_ratio", m_s3a_ratio),
            ("m_s3a_vandermonde", m_s3a_vandermonde),
            ("m_s3b_thresh", m_s3b_thresh),
            ("m_s3b_winding_zero", m_s3b_winding_zero),
            ("m_s3b_pole_winding", m_s3b_pole_winding),
            ("m_s4a_res", m_s4a_res),
            ("m_s4b_cu_drift", m_s4b_cu_drift),
            ("m_s4b_landau", m_s4b_landau),
            ("m_s4c_H_neg_eig", m_s4c_H_neg_eig),
            ("m_s4c_K_herm", m_s4c_K_herm),
            ("m_s4c_v1_dp", m_s4c_v1_dp),
            ("m_s4c_v2_pos", m_s4c_v2_pos),
            ("m_s7_lean_missing", m_s7_lean_missing),
            ("m_s7_lean_sorry", m_s7_lean_sorry),
            ("m_s7_lean_low_count", m_s7_lean_low_count),
            ("m_s2_seen_page4", m_s2_seen_page4),
            ("m_s4b_boundary_drift", m_s4b_boundary_drift),
            ("m_s4c_v1_eu_tail", m_s4c_v1_eu_tail),
            ("m_s7_lean_build_hash", m_s7_lean_build_hash),
            ("m_s7_lean_build_absent", m_s7_lean_build_absent),
            ("m_s7_lean_build_theorems_low", m_s7_lean_build_theorems_low),
        ]
    )
    assert len(mutations) == 37
    for name, fn in mutations:
        mutated = copy.deepcopy(tc067_artifact)
        fn(mutated)
        with pytest.raises(ValueError, match=r".+"):
            validate_tc067_artifact_fail_closed(mutated, require_formal_build_report=True)


def test_tc067_review_document_consistency_positive_and_adversarial(
    tc067_artifact: dict, tmp_path: Path
) -> None:
    """Verify live review-doc consistency, all 3 tag syntaxes + zero-centered `[+/- rad]` +
    multi-column Markdown table isolation, and 6 adversarial review mutations."""
    live_res = verify_tc067_review_document_consistency(tc067_artifact)
    assert live_res["verified"] is True, live_res

    # Positive synthetic doc exercising ALL 3 tag syntaxes, `[idx]` brackets, table cells, and zero-centered `[+/- rad]`
    amp19 = tc067_artifact["section_3b"]["sharp_positivity_threshold"]["amp_p19"]
    crit_im = tc067_artifact["section_2"]["unseen_critical_zeros"]["rows"][0]["d_rho_b_K"]["imag"]
    v2_val = tc067_artifact["section_4c"]["altered_control_C4_v1_vs_v2"]["rows"][0][
        "version_2_mixed_negative_witness"
    ]["V_p_mix_at_u"]
    amp19_lo = Fraction(amp19["lower_dec"]) - Fraction(1, 10 ** 4)
    amp19_hi = Fraction(amp19["upper_dec"]) + Fraction(1, 10 ** 4)
    v2_mid = (Fraction(v2_val["lower_dec"]) + Fraction(v2_val["upper_dec"])) / 2
    v2_rad = (Fraction(v2_val["upper_dec"]) - Fraction(v2_val["lower_dec"])) / 2 + Fraction(1, 10 ** 3)
    zero_rad = max(abs(Fraction(crit_im["lower_dec"])), abs(Fraction(crit_im["upper_dec"]))) + Fraction(1, 10 ** 10)

    pos_doc = tmp_path / "positive_review.md"
    pos_doc.write_text(
        "\n".join(
            [
                "# Synthetic Positive Review",
                "Inline example `<!-- tc-enclosure: path=\"ignored\" -->` in prose.",
                "| Col1 | Col2 | Col3 |",
                "| --- | --- | --- |",
                f"| `[{float(amp19_lo):.6f}, {float(amp19_hi):.6f}]` <!-- tc-enclosure: path=\"section_3b.sharp_positivity_threshold.amp_p19\" --> "
                f"| `[+/- {float(zero_rad):.2e}]` <!-- tc-enclosure: section_2.unseen_critical_zeros.rows[0].d_rho_b_K.imag --> "
                f"| `[{float(v2_mid):.6f} +/- {float(v2_rad):.6f}]` <!-- tc-enclosure: json_path=\"section_4c.altered_control_C4_v1_vs_v2.rows[0].version_2_mixed_negative_witness.V_p_mix_at_u\" --> |",
                "Gates: SUBGATE-TC-043A = OPEN, OBL-CT-001A = OPEN, rh_proved = false.",
            ]
        )
        + "\n",
        encoding="utf-8",
    )
    res_pos = verify_tc067_review_document_consistency(
        tc067_artifact, review_paths={"pos": pos_doc}
    )
    assert res_pos["verified"] is True, res_pos
    assert res_pos["matched_tag_count"] == 3

    # 6 adversarial negative review mutations
    neg_cases = [
        ("non_outward", f"`[0.957731, 0.957731]` <!-- tc-enclosure: path=\"section_3b.sharp_positivity_threshold.amp_p19\" -->\n"),
        ("untagged_ascii", "Value `[1.2345 +/- 0.001]` without tag.\n"),
        ("untagged_latex", "Value $[1.2345 \\pm 0.001]$ without tag.\n"),
        ("unmatched_comment", "No interval <!-- tc-enclosure: section_3b.sharp_positivity_threshold.amp_p19 -->\n"),
        ("banned_half_turn", "Forbidden \\" + "p" + "i token.\n"),
        ("false_gate_closed", "Claimed OBL-CT-001A = CLOSED.\n"),
    ]
    for label, content in neg_cases:
        p_neg = tmp_path / f"neg_{label}.md"
        p_neg.write_text(content, encoding="utf-8")
        r_neg = verify_tc067_review_document_consistency(
            tc067_artifact, review_paths={label: p_neg}
        )
        assert r_neg["verified"] is False, f"Expected fail-closed on {label}, got {r_neg}"


def test_tc067_zero_banned_circle_half_tokens_in_all_owned_files() -> None:
    """Enforce zero bare circle-half tokens across all 4 owned TC-067 files."""
    owned = [
        REPO_ROOT / "tc" / "same_zero_grade_reversal.py",
        TC067_PROTOCOL_PATH,
        TC067_ARTIFACT_PATH,
        REPO_ROOT / "tests" / "test_tc_same_zero_grade_reversal.py",
    ]
    pat = _banned_circle_half_regex()
    for path in owned:
        assert path.exists(), f"Missing owned file: {path}"
        hits = pat.findall(path.read_text(encoding="utf-8"))
        assert hits == [], f"Banned circle-half tokens in {path.name}: {hits[:5]}"
