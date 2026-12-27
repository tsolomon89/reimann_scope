"""Focused mathematical, numerical, protocol-freeze, fail-closed, and hygiene test suite
for TASK-TC-066R (Independent Audit, TC-066 Repairs, Limit Survival, Complex Monodromy,
Reversal Obstruction, & Large-Denominator Band Test; EPIC-TC-042 / SUBGATE-TC-043A).
"""

from __future__ import annotations

import copy
from fractions import Fraction
import json
from pathlib import Path
import re

from flint import acb, arb, ctx as flint_ctx
import pytest

from tc.canonical_theta_correlation_bound import (
    REPO_ROOT,
    evaluate_f_tau_acb,
    get_prime_powers_up_to,
)
from tc.coupled_scale_energy_bootstrap import _tau_arb
from tc.limit_survival_monodromy_band import (
    CertifiedMellinStripEvaluator,
    FROZEN_TC066R_PROTOCOL_ID,
    FROZEN_TC066R_PROTOCOL_REGISTRATION_COMMIT,
    FROZEN_TC066R_PROTOCOL_SHA256,
    PAGE2_Q6_COEFFS_ASC,
    TASK_TC_066R_ID,
    TC066R_ARTIFACT_PATH,
    TC066R_LEAN_PATH,
    TC066R_PROTOCOL_PATH,
    _a_n_exact_fraction,
    _b_n_exact_fraction,
    _banned_circle_half_regex,
    _eval_D_b_t_exact_arb,
    _run_page2_monodromy_case,
    _sieve_arith_tables,
    audit_all_serialized_arb_balls_in_tc066r_artifact,
    eval_J_mellin_closed_acb,
    validate_tc066r_artifact_fail_closed,
    verify_frozen_tc066r_protocol_immutability,
    verify_section_1_protocols_and_upstream_preservation,
    verify_tc066r_review_document_consistency,
)
from tc.signed_dilation_arithmetic_energy import verify_section_epistemic_scope_metadata
from tc.trivial_zero_arithmetic_compatibility_transfer import (
    eval_F_tau_f_bessel_01_arb,
    eval_f_physical_arb,
)


@pytest.fixture(scope="module")
def tc066r_protocol() -> dict:
    p = verify_frozen_tc066r_protocol_immutability()
    assert p["verified"] is True, p
    return json.loads(TC066R_PROTOCOL_PATH.read_text(encoding="utf-8"))


@pytest.fixture(scope="module")
def tc066r_artifact() -> dict:
    assert TC066R_ARTIFACT_PATH.exists(), (
        "Missing data/tc_limit_survival_monodromy_band.json"
    )
    return json.loads(TC066R_ARTIFACT_PATH.read_text(encoding="utf-8"))


def test_tc066r_frozen_protocol_and_upstream_preservation(tc066r_protocol: dict) -> None:
    """Verify all 7 frozen protocols (TC-061..TC-066R), Commit 1 git blob/ancestry,
    strict 12/12 seen/unseen disjointness, 15/15 immutable upstream files, and TC-066 review repairs."""
    p66r = verify_frozen_tc066r_protocol_immutability()
    assert p66r["verified"] is True
    assert p66r["protocol_id"] == FROZEN_TC066R_PROTOCOL_ID
    assert p66r["computed_sha256"] == FROZEN_TC066R_PROTOCOL_SHA256
    assert p66r["registration_commit"] == FROZEN_TC066R_PROTOCOL_REGISTRATION_COMMIT
    assert p66r["git_blob_ok"] is True
    assert p66r["git_ancestry_ok"] is True
    assert p66r["banned_circle_tokens"] == []
    assert p66r["all_seen_unseen_disjoint"] is True

    sec1 = verify_section_1_protocols_and_upstream_preservation(tc066r_protocol)
    assert sec1["all_section_1_checks_pass"] is True
    assert sec1["all_upstream_files_preserved"] is True
    assert sec1["upstream_file_count"] == 15
    assert sec1["tc066_repaired_review_consistency"]["verified"] is True
    assert sec1["tc066_repaired_review_consistency"]["enclosure_tag_count"] == 88
    ok_ep, msg_ep = verify_section_epistemic_scope_metadata(sec1)
    assert ok_ep is True, msg_ep


def test_tc066r_live_pages1_to_5_identities_and_monodromy() -> None:
    """Live spot checks of Page 2 exact Q_6 rationals (#72 regression), live keyhole monodromy,
    Page 3 closed-form J(z) == F_tau(z)*F_tau(1-z), Page 4 n>=1 indexing, and Page 5 sign on [1/14, 1/12]."""
    # Regression for #72 exact Q_6(1/n^2) values
    expected_q6 = {
        1: Fraction(-30731, 1),
        2: Fraction(716225, 512),
        3: Fraction(-13271675, 59049),
        6: Fraction(-5170096663, 30233088),
    }
    for n_val, exp in expected_q6.items():
        u = Fraction(1, n_val * n_val)
        got = sum(Fraction(c, 1) * (u ** k) for k, c in enumerate(PAGE2_Q6_COEFFS_ASC))
        assert got == exp and got != 0

    saved = flint_ctx.prec
    try:
        flint_ctx.prec = 256
        # Live keyhole monodromy on a prime power (n=9) and composite (n=10)
        pps = get_prime_powers_up_to(500)
        r9 = _run_page2_monodromy_case(
            9, 500, Fraction(1, 4), pps, arb(1) / arb(2), prec_bits=384, do_cauchy=True
        )
        assert r9["passed"] is True
        r10 = _run_page2_monodromy_case(
            10, 500, Fraction(1, 4), pps, arb(1) / arb(2), prec_bits=384, do_cauchy=False
        )
        assert r10["passed"] is True

        # Page 3 closed-form J(z) == F_tau(z)*F_tau(1-z) == J(1-z)
        z_pt = acb(arb(3) / arb(5), arb(7))
        j_cl = eval_J_mellin_closed_acb(z_pt, prec_bits=256)
        j_ft = evaluate_f_tau_acb(z_pt) * evaluate_f_tau_acb(acb(1) - z_pt)
        j_rf = eval_J_mellin_closed_acb(acb(1) - z_pt, prec_bits=256)
        assert j_cl.overlaps(j_ft)
        assert j_cl.overlaps(j_rf)
        assert float(abs(j_cl).lower()) > 0.0

        # Page 5 strict negativity of F(w) at w = 1/13 and trig identity
        tau = _tau_arb()
        w = arb(1) / arb(13)
        fw = eval_F_tau_f_bessel_01_arb(w, prec_bits=512)
        assert float(fw.upper()) < -0.0488
        assert float(fw.lower()) > -0.0504
        br_lhs = (arb(13) * tau * w).cos() - (tau * w).cos()
        br_rhs = -arb(2) * (arb(7) * tau * w).sin() * (arb(6) * tau * w).sin()
        assert br_lhs.overlaps(br_rhs)
        assert float(br_rhs.lower()) > 0.0
    finally:
        flint_ctx.prec = saved


def test_tc066r_live_pages6_7_band_euler_and_mellin_strip() -> None:
    """Live verification of Page 6 D_b edge cases, exact rational Dirichlet inverse a*b=delta_1,
    and CertifiedMellinStripEvaluator cross-checked against direct physical sums."""
    _, mu_tab, _, pf_tab = _sieve_arith_tables(120)
    # D_b(t) edge cases: 0 for t < 1, 1 for 1 <= t < 2
    for b in (1, 2, 6, 30):
        assert bool(_eval_D_b_t_exact_arb(b, Fraction(1, 2), mu_tab) == arb(0))
        assert bool(_eval_D_b_t_exact_arb(b, Fraction(7, 4), mu_tab) == arb(1))

    # Exact rational a * b == delta_1 for n = 1..60
    a_f = [Fraction(0, 1)] + [_a_n_exact_fraction(n, pf_tab) for n in range(1, 61)]
    b_f = [Fraction(0, 1)] + [_b_n_exact_fraction(n) for n in range(1, 61)]
    for n in range(1, 61):
        conv = sum((a_f[d] * b_f[n // d] for d in range(1, n + 1) if n % d == 0), Fraction(0, 1))
        assert conv == (Fraction(1, 1) if n == 1 else Fraction(0, 1))

    # CertifiedMellinStripEvaluator cross-checked against direct physical sum at Y = 1
    saved = flint_ctx.prec
    try:
        flint_ctx.prec = 256
        ev = CertifiedMellinStripEvaluator(
            h_frac=Fraction(1, 20), d_frac=Fraction(2, 5), U_val=48, prec_bits=256
        )
        w1_m, _, _ = ev.eval_W(arb(1))
        wl1_m, _, _ = ev.eval_W_log(arb(1))
        pps_2k = get_prime_powers_up_to(2000)
        w1_dir = sum((arb(p).log() * eval_f_physical_arb(arb(pk)) for pk, p, _ in pps_2k), arb(0))
        tail_2k = (arb(81) / arb(64)) * (arb(2) * arb(2000).log() + arb(1)) / (arb(4) * arb(2000 * 2000))
        w1_box = w1_dir + arb(-tail_2k / arb(2), (tail_2k / arb(2)).upper())
        assert w1_m.overlaps(w1_box)

        wl1_dir = sum((arb(n).log() * eval_f_physical_arb(arb(n)) for n in range(2, 2001)), arb(0))
        wl1_box = wl1_dir + arb(-tail_2k / arb(2), (tail_2k / arb(2)).upper())
        assert wl1_m.overlaps(wl1_box)
    finally:
        flint_ctx.prec = saved


def test_tc066r_certified_artifact_integrity_hygiene_and_epistemic_scope(
    tc066r_artifact: dict,
) -> None:
    """Validate committed data/tc_limit_survival_monodromy_band.json end-to-end: all 7 sections,
    fail-closed validator, Arb ball audit, 5-channel budgets, open gate flags, and tau-only hygiene."""
    assert tc066r_artifact["task_id"] == TASK_TC_066R_ID
    assert tc066r_artifact["all_mathematical_and_numerical_checks_pass"] is True
    assert tc066r_artifact["parent_subgate_status"] == "OPEN"
    assert tc066r_artifact["tc_programme_proved"] is False
    assert tc066r_artifact["rh_proved"] is False
    assert tc066r_artifact["global_energy_improvement_claimed"] is False
    assert tc066r_artifact["signed_cutoff_power_saving_unconditional_proved"] is False

    res = validate_tc066r_artifact_fail_closed(tc066r_artifact)
    assert res["validated"] is True
    assert res["certified_arb_ball_count"] >= 1000
    assert (
        tc066r_artifact["artifact_metrics"]["five_channel_error_budget_count"] >= 50
    )

    for idx in range(1, 8):
        sec = tc066r_artifact[f"section_{idx}"]
        assert sec[f"all_section_{idx}_checks_pass"] is True
        ok_ep, msg_ep = verify_section_epistemic_scope_metadata(sec)
        assert ok_ep is True, f"section_{idx}: {msg_ep}"

    # Verify zero bare circle-half tokens across ALL 4 TC-066R owned files
    banned_re = _banned_circle_half_regex()
    for rel in (
        "data/tc_limit_survival_monodromy_band_protocol.json",
        "data/tc_limit_survival_monodromy_band.json",
        "tc/limit_survival_monodromy_band.py",
        "tests/test_tc_limit_survival_monodromy_band.py",
    ):
        txt = (REPO_ROOT / rel).read_text(encoding="utf-8")
        hits = banned_re.findall(txt)
        assert hits == [], f"Banned half-turn token(s) in {rel}: {hits[:5]}"


def test_tc066r_fail_closed_adversarial_mutations(tc066r_artifact: dict) -> None:
    """Verify validate_tc066r_artifact_fail_closed rejects 18 distinct adversarial mutations."""
    mutations = []

    def _m(name: str, fn) -> None:
        d = copy.deepcopy(tc066r_artifact)
        fn(d)
        mutations.append((name, d))

    _m("bad_protocol_sha256", lambda d: d.__setitem__("protocol_sha256", "0" * 64))
    _m("bad_reg_commit", lambda d: d.__setitem__("protocol_registration_commit", "1" * 40))
    _m("top_pass_false", lambda d: d.__setitem__("all_mathematical_and_numerical_checks_pass", False))
    _m("subgate_closed", lambda d: d.__setitem__("parent_subgate_status", "CLOSED"))
    _m("rh_proved_true", lambda d: d.__setitem__("rh_proved", True))
    _m("tc_prog_true", lambda d: d.__setitem__("tc_programme_proved", True))
    _m("global_energy_true", lambda d: d.__setitem__("global_energy_improvement_claimed", True))
    _m(
        "power_saving_true",
        lambda d: d.__setitem__("signed_cutoff_power_saving_unconditional_proved", True),
    )
    _m(
        "upstream_preserved_false",
        lambda d: d["section_1"].__setitem__("all_upstream_files_preserved", False),
    )
    _m(
        "tc066_protocol_false",
        lambda d: d["section_1"]["protocol_verifications"].__setitem__("TC-066", False),
    )
    _m(
        "section4_pass_false",
        lambda d: d["section_4"].__setitem__("all_section_4_checks_pass", False),
    )
    _m(
        "missing_epistemic_map",
        lambda d: d["section_2"].pop("component_epistemic_map"),
    )
    _m(
        "missing_budget_channel",
        lambda d: d["section_2"]["page2_monodromy_fresh_unseen"]["rows"][0]["error_budget"].pop(
            "cancellation_error"
        ),
    )
    _m(
        "inverted_arb_ball",
        lambda d: d["section_2"]["page2_exact_symbolic_checks"]["C_f_at_half"].__setitem__(
            "lower_dec", "9999.0"
        ),
    )
    _m(
        "corrupted_page2_overlap",
        lambda d: d["section_2"]["page2_monodromy_fresh_unseen"]["rows"][0][
            "recovered_X0_taylor"
        ]["real"].update({"lower_dec": "99.0", "upper_dec": "99.1"}),
    )
    _m(
        "corrupted_page4_witness",
        lambda d: d["section_4"]["prime_results"][0]["non_factorization_witness_rows"][0][
            "R_a1"
        ]["real"].update({"lower_dec": "1.0", "upper_dec": "1.1"}),
    )
    _m(
        "corrupted_page7_tier1",
        lambda d: d["section_6"]["signed_cutoff_exponent_test"][
            "fresh_unseen_1d_curve_M_ceil_X_5_4"
        ]["rows"][0]["abs_B_M_minus_B"].update({"lower_dec": "99999.0", "upper_dec": "99999.1"}),
    )
    _m(
        "corrupted_page1_reflected_product",
        lambda d: d["section_2"]["page1_decisive_comparison"]["rows"][0]["reflected_product"][
            "real"
        ].update({"lower_dec": "0.9", "upper_dec": "0.91"}),
    )
    _m(
        "corrupted_page5_seen_d13_finite",
        lambda d: d["section_5"]["seen_d13_table"]["rows"][0]["finite_direct_dd_arb"].update(
            {"lower_dec": "0.5", "upper_dec": "0.51"}
        ),
    )
    _m(
        "corrupted_page6_seen_L_disjoint",
        lambda d: d["section_6"]["band_equivalence_and_L_identity"]["seen_L_rows"][0][
            "L_dual_coprime"
        ].update({"lower_dec": "50.0", "upper_dec": "50.1"}),
    )
    _m(
        "corrupted_page6_E_b_exceeds_bound",
        lambda d: d["section_6"]["E_b_exact_and_sharp_bound"]["rows"][0]["E_b_direct"].update(
            {"lower_dec": "999.0", "upper_dec": "999.1"}
        ),
    )
    _m(
        "corrupted_page6_B_M_3way_disjoint",
        lambda d: d["section_6"]["W_log_asymptotics_and_B_M_collapse"][
            "B_M_3way_collapse_rows"
        ][0]["B_M_way3_regrouped_m"].update({"lower_dec": "77.0", "upper_dec": "77.1"}),
    )
    _m(
        "corrupted_page7_barrier_2B_zero",
        lambda d: d["section_6"]["two_variable_barrier_2B"]["Phi_X_s2_rows"][0][
            "abs_Phi_X_s2"
        ].update({"lower_dec": "-0.01", "upper_dec": "0.05"}),
    )
    _m(
        "lean_sorry_injected",
        lambda d: d["section_7"]["lean_module_audit"].__setitem__("sorry_count", 1),
    )
    _m(
        "lean_missing_file_and_zero_theorems",
        lambda d: d["section_7"]["lean_module_audit"].update(
            {"exists": False, "static_clean": False, "theorem_or_lemma_count": 0}
        ),
    )
    _m(
        "lean_too_few_theorems",
        lambda d: d["section_7"]["lean_module_audit"].__setitem__("theorem_or_lemma_count", 6),
    )
    _m(
        "lean_not_in_build_report",
        lambda d: d["section_7"]["lean_module_audit"].__setitem__(
            "present_in_formal_build_report", False
        ),
    )
    p_tok = "p" + "i"
    _m(
        "banned_circle_token_injected",
        lambda d: d["section_7"].__setitem__("scope_statement", f"bad {p_tok} token"),
    )

    assert len(mutations) == 28
    for name, mutated in mutations:
        with pytest.raises(ValueError, match=".+"):
            validate_tc066r_artifact_fail_closed(mutated)


def test_tc066r_review_document_consistency(tc066r_artifact: dict, tmp_path: Path) -> None:
    """Verify TC-066R review documents pass tau-only hygiene and tc-enclosure outward containment,
    AND verify fail-closed rejection of narrowed intervals and untagged intervals."""
    chk = verify_tc066r_review_document_consistency(tc066r_artifact)
    assert chk["all_docs_hygiene_clean"] is True
    assert chk["verified"] is True, (chk["tag_mismatches"], chk["untagged_intervals"])

    # Positive test: valid outward enclosure passes across ALL 3 supported formats, multi-column tables, and zero-centered `[+/- rad]` balls
    valid_md = tmp_path / "valid_review.md"
    valid_md.write_text(
        "| col1 | col2 | col3 |\n"
        "|---|---|---|\n"
        "| `X=3` | `[1379.9349 +/- 1.0e-3]` "
        '<!-- tc-enclosure: observable="C_f_at_half" params="" json_path="section_2.page2_exact_symbolic_checks.C_f_at_half" --> '
        '| `[-0.00105494 +/- 1.0e-8]` <!-- tc-enclosure: path="section_5.seen_d13_table.rows[0].limit_integral_arb" --> |\n'
        "Outward shorthand: `[0.421383 +/- 1.0e-5]` "
        "<!-- tc-enclosure: section_6.dirichlet_inverse_and_euler_products.c_const_24_log2_over_tau2 -->\n"
        'Zero-centered ball: `[+/- 1.0e-30]` <!-- tc-enclosure: path="section_4.prime_results[0].non_factorization_witness_rows[0].R_a1.real" -->\n',
        encoding="utf-8",
    )
    res_ok = verify_tc066r_review_document_consistency(
        tc066r_artifact, review_paths={"test": valid_md}
    )
    assert res_ok["verified"] is True, res_ok
    assert res_ok["matched_tag_count"] == 4

    # Adversarial mutation 1: narrowed interval (does NOT outwardly enclose C_f_at_half = 1379.934857...)
    narrow_md = tmp_path / "narrow_review.md"
    narrow_md.write_text(
        "Narrowed: `[1379.935 +/- 1.0e-5]` "
        '<!-- tc-enclosure: observable="C_f_at_half" params="" json_path="section_2.page2_exact_symbolic_checks.C_f_at_half" -->\n',
        encoding="utf-8",
    )
    res_narrow = verify_tc066r_review_document_consistency(
        tc066r_artifact, review_paths={"test": narrow_md}
    )
    assert res_narrow["verified"] is False
    assert len(res_narrow["tag_mismatches"]) == 1

    # Adversarial mutation 2: untagged numeric `[... +/- ...]` interval rejected
    untagged_md = tmp_path / "untagged_review.md"
    untagged_md.write_text("Untagged ball: `[1.506 +/- 1.0e-2]`\n", encoding="utf-8")
    res_untagged = verify_tc066r_review_document_consistency(
        tc066r_artifact, review_paths={"test": untagged_md}
    )
    assert res_untagged["verified"] is False
    assert len(res_untagged["untagged_intervals"]) == 1
