# Independent Mathematical Audit & Derivation Review for TASK-TC-066R

- **Task ID**: `TASK-TC-066R` (*Independent Audit, TC-066 Repairs, Limit Survival, Complex Monodromy Prime-Power Recovery, Integer-Dilation Adjoint Reversal Obstruction, Windowed Fixed-Band Limit, Unwindowed Large-Denominator Band, and 4-Tier Signed-Cutoff Exponent Investigation*)
- **Parent Epic / Subgate**: `EPIC-TC-042` / `SUBGATE-TC-043A`
- **Reviewer Role**: Independent Mathematical Auditor & Adversarial Challenger (`math-auditor`, strict read-only firewall over `tc/`, `formal/`, `tests/`, `data/`, and primary author review documents)
- **Audit Rounds Completed**: Round 1 (Direct `TC-066` Repairs, Main Review Pages 1–5, Frozen Protocol Commit 1, Companion Pages 6–7 & 4-Tier Signed-Cutoff Analysis, Certified Arb Module & Tests, Lean 4 Module — all defects repaired and re-verified) and Round 2 (Pre-Commit-2 Sync Audit + Final Commit 4 Closeout Audit)
- **Date**: December 27, 2026
- **Independent Audit Verdict**: **`INDEPENDENT_MATHEMATICAL_AUDIT_PASSED`** (**`ROUND_2_PASS`**)
- **Assigned Research Classification**: `VERIFIED_RESEARCH_PROGRESS_WITH_OPEN_SUBGATE`
- **Strictly Separated Governance Flags**:
  - `SUBGATE-TC-043A`: **`OPEN`**
  - `tc_programme_proved`: **`false`**
  - `rh_proved`: **`false`**
  - `global_energy_improvement_claimed`: **`false`**
  - `signed_cutoff_power_saving_unconditional_proved`: **`false`**
- **Circle-Constant Hygiene**: Full-turn constant $\tau$ exclusively (twice the half-turn constant; zero bare half-turn tokens).

---

## 1. Revision-Bound Input Digests & Provenance

This independent review is cryptographically bound to the exact Commit 1–4 revision chain on branch `task/tc-066r-limit-survival-monodromy-and-denominator-band` in `C:\Development\Projects\reimann_scope-tc-066r`:

- **Base Commit (`main`)**: `9c4b4d6196979e0bf02d642feaf95207d83796b7` (accepted `TASK-TC-066` merge, descendant of `TC-065R` tip `e493a6525139025d14ccdf71aa9d2f347ec27463`)
- **Immutable Legacy Baseline (Policy B)**: `82643cafd605492233c6c1e992b78c2c30d45f13` (`.agents/corpus_map/legacy_claim_manifest.json` verified byte-for-byte untouched)
- **Commit 1 (Frozen Protocol)**: `4a36012171f4f51dcf97e423b0e328b45b0bbb0e` (`1` file; `protocol_id = "TC066R-LIMIT-SURVIVAL-MONODROMY-BAND-PROTOCOL-V1"`, canonical payload `protocol_sha256 = 1124f7a66a7f61015ac438673e70bf26379db71048d742b9aaa86565c4f273cc`, file LF=RAW SHA-256 `1ca7593a6376e95c5ca92465a28f9f6748e017f55546338f5d504b578d5aa385`)
- **Commit 2 (Lean + Producer + Tests + Reviews + Direct `TC-066` Repairs)**: `510beebe1169e8bdf2b94c9c83b473eb55201a47` (`14` files)
- **Commit 3 (Clean `formal/build_report.json`)**: `d9f249a74a5d8f861cd129ec3a84e4240d272952` (`1` file; `status = "passed"`, `exit_code = 0`, `project_theorem_declarations_compiled = 859`, `48` formal sources, `producing_git_commit = 510beebe1169e8bdf2b94c9c83b473eb55201a47`, `report_hash = 827418b36eb83bbc6f0b52f7daae3b816dc339d87975fadce0568050140d7cea`, `certification.verify_formal_build_report = (True, 'verified', ...)`)
- **Commit 4 (Audited Closeout Commit)**: `9eddc13d076adad696c37d1b6eae85aa2228e7e6` (`9` files: regenerated post-build `data/tc_limit_survival_monodromy_band.json`, hardened `tc/limit_survival_monodromy_band.py` & `tests/test_tc_limit_survival_monodromy_band.py`, provenance-stamped & polished both `TC-066R` reviews, and 4 repository registers; `git status --porcelain` empty prior to writing this audit artifact; `15/15` upstream accepted artifacts/protocols + `legacy_claim_manifest.json` verified untouched)

| Audited File (at Commit 4 `9eddc13d076adad696c37d1b6eae85aa2228e7e6`) | LF-Normalized SHA-256 | Raw SHA-256 (if CRLF) |
| :--- | :--- | :--- |
| `data/tc_limit_survival_monodromy_band_protocol.json` | `1ca7593a6376e95c5ca92465a28f9f6748e017f55546338f5d504b578d5aa385` (canonical payload `1124f7a66a7f61015ac438673e70bf26379db71048d742b9aaa86565c4f273cc`) | identical (LF) |
| `formal/RiemannScope/LimitSurvivalMonodromyBand.lean` | `b60c4d2ae586d5d164a3840d14aaf98361da6a41eb61400fd4aa27310a2f413f` | identical (LF) |
| `formal/build_report.json` | `73a1b43633286ef83b641bab420168e9deeed0c5c18472f6766695489b4b4443` (`report_hash = 827418b36eb83bbc6f0b52f7daae3b816dc339d87975fadce0568050140d7cea`) | `31de079c63ddf3ed622ae33bcc194c4474c5fab4242ed3c26b2c1d2d7d15c28a` |
| `tc/limit_survival_monodromy_band.py` | `32c5c78032cd3a499c2c84308a2e8f97d1c98a4e1806ade1d5039e61eb55ed26` | identical (LF) |
| `tests/test_tc_limit_survival_monodromy_band.py` | `94cfc7769a800ee33b19c946cd2054ad466482b6a1fd247cc456d266a63f2724` | identical (LF) |
| `data/tc_limit_survival_monodromy_band.json` | `26979b791826568b8825e42b0765de34645686d6a31f9ca308b34c40c9d84c46` | identical (LF) |
| `docs/reviews/TC_066_TRIVIAL_ZERO_ARITHMETIC_COMPATIBILITY_TRANSFER.md` | `e66c01829455d04443a028b324f269b3afce5cbda13213a02e4b25b0633f3b7b` | identical (LF) |
| `docs/reviews/TC_066R_LIMIT_SURVIVAL_MONODROMY_AND_DENOMINATOR_BAND.md` | `fb8227f7c723b40f7d79b430468f658514420126263f2a73a8827d111d72e85f` | identical (LF) |
| `docs/reviews/TC_066R_DENOMINATOR_BAND_AND_SIGNED_CUTOFF_ANALYSIS.md` | `e1c04deb68fe4a5c63b41a68e3c5811ed9f750479ad0900786706909465bad97` | identical (LF) |
| `.agents/research/queue.json` | `3a36157a369ae77154c4ae6643ff08eb1384af004f346dc5354d390e0b67ab3b` | identical (LF) |
| `.agents/research/state.json` | `58e752c37d72d00ee6ddea11eadadb0b7c68032d5069c3252c35d885dbd16652` | identical (LF) |
| `.agents/corpus_map/obligation_register.md` | `c7e327bb03363ab2a4dd9f29803a95a7835cced1e7c805ad0f209cc4b6669720` | identical (LF) |
| `RESEARCH_LEDGER.md` | `bedfc2b1c762cb466a902f7616f3cc17492ce6e0849ba12e892b5918dafd6fff` | identical (LF) |

---

## 2. Independent Verification Across the Mandatory Audit Gates

### Gate 1: Direct `TC-066` Audit Repairs & Upstream Immutability (§1.1)
- **Status**: **PASS**.
- Independently verified both localized overstatements flagged in the 7-page research note (*"What survives the limit?"*, 27 Dec 2026) and audited their in-place repair in `docs/reviews/TC_066_TRIVIAL_ZERO_ARITHMETIC_COMPATIBILITY_TRANSFER.md` (`768` lines, `0` bare half-turn tokens):
  1. **Correction A (`TC-066` §5.3.5 + §10 Erratum)**: `lim_{M->infty} c_{d,M}(v) = 0` proves **Fixed-Denominator Escape** ($v \to \infty$), NOT $a_K u / v \to 0$; Page 5 proves genuine nonzero signal survives inside fixed positive frequency bands when $u$ and $v$ grow proportionally.
  2. **Correction B (`TC-066` §5.1.1 vs. §5.3.3 + §10 Erratum)**: $\xi'(s)/\xi(s) = m_\rho/(s - \rho) + O(1)$ has only a **simple pole** at any multiplicity $m_\rho \ge 1$, producing a rank-2 0-th jet value pairing $m_\rho M$ (NOT a nondegenerate $2 m_\rho \times 2 m_\rho$ higher-derivative Cauchy-jet pairing, which arises only from an order-$m_\rho$ pole).
- Confirmed `verify_tc066_review_document_consistency` returns `verified = True` (`88/88` outward-contained `tc-enclosure` tags intact, `0` failed, `0` untagged, `0` guardrails), all `17/17` Lean `#L`-anchors remain exact, and `git diff 9c4b4d61..HEAD` is completely empty across all `15/15` immutable upstream files (including `data/tc_trivial_zero_arithmetic_compatibility_transfer*.json`) and `.agents/corpus_map/legacy_claim_manifest.json`.

### Gate 2: Pages 1–5 Derivations, 4-Clause Template, Base-Change & Ill-Posedness Audit
- **Status**: **PASS**.
- Audited all `445` lines of `docs/reviews/TC_066R_LIMIT_SURVIVAL_MONODROMY_AND_DENOMINATOR_BAND.md` and independently verified every proof, constant, and limitation:
  - **4-Clause Template**: Explicitly satisfied without conflating base-independent or single-scale survival with RH-forcing cross-grade necessity; earliest unsupported step remains marked **`OPEN`**.
  - **Page 1**: Functional-equation product $p^{-\rho} p^{-(1-\rho)} = 1/p$ (all $\rho \in \mathbb{C}$, $p > 0$) vs. conjugate product $|p^{-\rho}|^2 = p^{-2x} = 1/p \iff x = 1/2$ ($p > 1$).
  - **Page 2**: Exact kernel bridge $f(t) = t^{-1/2} h_0(t) = P(t)/(1 + t^2)^{17/2}$, $f(1/t) = t f(t)$, $P(\pm i) = 2027025/512 \ne 0$, explicit complex tail $C_f = \frac{31363119}{262144}(4/3)^{17/2} = 1379.934857\ldots < 1380$, Zero-Monodromy Tail Theorem ($M(n) T_{a, N} = T_{a, N}$ identically for $N \ge \lceil\max_{\gamma_n}|X|\rceil$), exact rational nonvanishing $f(1/n) \ne 0$ for all $n \ge 2$ (Rational Root check on $Q_6(1/n^2)$ repaired and verified exact at $n \in \{1, 2, 3, 6\}$), and honest framing that Page 2 is **base-independent** (any $b > 1$), **ill-posed** from noisy real samples, and **RH-neutral**.
  - **Page 3**: Mixed rational-grade branch-point disjointness on $\mathcal{K} \subset \mathbb{Q}$ (Lindemann, holding for every transcendental $b > 1$; $\mathbb{A}_{\mathbb{R}}$ open with $\dim_{\mathbb{Q}} S_\tau \le 1$ via Gelfond–Schneider) contrasted with exact Base-13 collision `(0, 13)` vs. `(1, 169)` at `13i`; exact closed-form Mellin kernel $J(z) = \frac{1}{256\sqrt{\tau/2}} z^3(1-z)^3 \Gamma(1+z/2)\Gamma(1+(1-z)/2)$ (Pochhammer collapse $\frac{675675}{64} z^3(z-1)^3$ verified symbolically and to $4.6 \times 10^{-45}$ numerically), strictly nonvanishing on $0 < \operatorname{Re}(z) < 1$, proving finite-prime deletions shift $\mathcal{M}[G_\Lambda](z)$ by holomorphic $-J(z)\sum_{p \in \mathcal{P}} \frac{\log p}{p^z - 1}$ with zero change to any critical-strip pole.
  - **Page 4**: Exact weighted Hilbert adjointness $\langle Ua, b\rangle = \langle a, Vb\rangle$ on $\ell^2(\mathbb{Z}_{\ge 1}, 1/n)$ ($\|U\| = \|V\| = p^{-1/2}$, $VU = \frac{1}{p}I$, $UV = \frac{1}{p}P_{p\mathbb{Z}}$, explicit domain distinction $\Lambda \notin \mathcal{H}_1$), exact $n \ge 1$ holomorphy $D(V\Lambda, z) = \frac{\log p}{p(1 - p^{-z})}$ on $\operatorname{Re}(z) > 0$ ($R(V\Lambda) = 0$), and explicit non-factorization witness $a_0 = 0, a_1 = U\Lambda - p^{-\rho}\Lambda$ giving $R(a_0) = R(a_1) = 0$ vs. $R(Va_1) = -m_\rho/p \ne 0$ **even on $\operatorname{Re}(\rho) = 1/2$**.
  - **Page 5**: Exact $g(0)\sum_{m \le M}\mu_{\mathrm{Mob}}(m)$ cancellation in $S_{d, M} - S_{1, M}$ with unconditional super-polynomial remainder $O_{H, A}(X^2 (X/M)^{A - 2})$ ($A > 2$, zero PNT input), strict positivity $\cos(13\tau w) - \cos(\tau w) = -2\sin(7\tau w)\sin(6\tau w) > 0$ paired with certified $F(w) \in [-0.050335, -0.048892] < 0$ on $[1/14, 1/12]$, and Wronskian 4th-order ODE uniqueness recovering both $(d, X)$ from any fixed open band (while honestly noting this holds for any smooth $F$ and carries zero RH-forcing constraint).

### Gate 3: Pages 6–7 Companion Analysis, 4-Tier Signed-Cutoff Verdict & Circularity Screening
- **Status**: **PASS**.
- Audited all `571` lines of `docs/reviews/TC_066R_DENOMINATOR_BAND_AND_SIGNED_CUTOFF_ANALYSIS.md` and independently verified every proof, constant, and zero-free separation:
  - **Exact Band Structure (§§1–4)**: Coprime dyadic band equivalence $j = m/\gcd(\ell, m)$ (Lemma 1.1), exact finite identity $L(d,M,X)$ and pole-free $W_{\log}$-collapse of $B_M(X)$ with $D_b(t)$ edge cases $t < 1, 1 \le t < 2$ (Thm 1.2), explicit $Q_b/E_b$ constants ($\frac{7}{3}$, $\frac{7}{3}(3\sqrt{2}-1) = 7.5662 < 7.567$, Prop 2.1), sharp $|\eta(z)| \le \frac{\log 2}{\max(1,z)}$ and exact $(r, u)$-identity giving $|E_b(t)| \le (2\log 2)\sigma_{-1/2}(b) t^{-1/2}$ for all $t > 0$ (Thm 2.2), $(u, r, v)$ triple decomposition (Cor 2.3), invertible Euler product $A(s) \ne 0$ on $\operatorname{Re}(s) > 0$ with exact Dirichlet inverse $b = a^{-1}$ ($5830017/32768$, $2842743/40000$, $C_W < 11.72$, $c A(1/2) \approx 1.506$, $c^{-1}\sum|b|/\sqrt{n} \approx 6.218$) proving $\sup_{X\ge 1}|W(X)| < \infty \iff \sup_{X\ge 1}|B(X)| < \infty$ (Thms 3.1–3.2), exact Mellin pole transfer ($B_M$ pole-free vs. $B$ carrying $-c m_\rho A(\rho) J(\rho) \ne 0$, Thm 4.1), and double-Mellin local factor $E_{2, p}(s, w) - 1 = \frac{-X_s X_w(X_s - X_w)}{(X_s - 1)(X_w + 1)}$ (Prop 4.2).
  - **4-Tier Signed-Cutoff Resolution (§5)**:
    - *Tier 1 (Purely Elementary, zero PNT)*: Explicit $C_{\log} = 1.2829807 < 1.283$ and $C_{\log}' = 8.009833 < 8.010$ (Lemma 5.1) yield $|B_M(X) - B(X)| \le \frac{16\log 2}{3}\zeta(3/2) C_{\log} X/\sqrt{M} < 12.40\,X/\sqrt{M}$, unconditionally removing $\log(eX)$ to **$O(X^{3/8})$** at $M = \lceil X^{5/4}\rceil$ (Thm 5.2).
    - *Tier 2 (Unconditional Vinogradov–Korobov PNT)*: Exact $M_q(y)$ transfer, linear mean $C_1 = 4.9478356\ldots < 5$ (polished in Round 2), and uniform dyadic variation $\operatorname{TV}(\eta) \le 1 + \log 4$ (Lemma 5.3) prove **$O(X^{3/8}\exp(-c_0(\log X)^{3/5}(\log\log X)^{-1/5})) = o(X^{3/8})$** with zero unproved hypotheses (Thm 5.4).
    - *Tiers 3–4 (Conditional Zero-Free Strip $\Theta \in [1/2, 1)$ & RH)*: Hybrid Way A/B yields $O_\varepsilon(\min(X^{\Theta - 1/2 + \varepsilon}, X^{(1+\Theta)/2 + \varepsilon} M^{-1/2}))$, reaching **$O_\varepsilon(X^\varepsilon)$ uniformly in ALL $M \ge 1$ under RH** (Thm 5.5).
    - *Exact Two-Variable Zero-Free Barriers (2A & 2B, Thm 5.6)*: Independently audited multiplicity-$m_\rho$ derivative argument $\partial^{m_\rho - 1} S_T$ + sector holomorphy ($|\arg T| < \tau/4$) forcing $\zeta(s) \ne 0$ on $\operatorname{Re}(s) > 1/2 + \eta$ for any 2-variable $X$-exponent saving $\eta < 1/2$; and exact $M$-Mellin factorization forcing holomorphy of $\zeta(w)/\zeta(2w)$ on $\operatorname{Re}(w) > 1 - \alpha$ for any $M$-exponent saving $\alpha \in (1/2, 3/4]$ (giving RH at $\alpha = 3/4$ via the accumulation orbit $\rho_{k+1} = 1 - \rho_k/2 \to 2/3$ and zero-free strip $(2 - 2\alpha, 4\alpha - 2)$ on $(2/3, 3/4)$).
  - **Anti-Circularity & Strict 1D Separation**: No conditional zero-free estimate is smuggled into Tiers 1–2; Barriers 2A–2B are strictly separated from the open 1D curve $M = \lceil X^{5/4}\rceil$; empirical cancellation is explicitly labeled non-proof.

### Gate 4: Lean 4 Declaration, Axiom & Formal Build-Report Audit
- **Status**: **PASS**.
- Audited all `3,032` lines of `formal/RiemannScope/LimitSurvivalMonodromyBand.lean` (LF=RAW SHA-256 `b60c4d2ae586d5d164a3840d14aaf98361da6a41eb61400fd4aa27310a2f413f`; `20` public `def` at `L99–L200`, `7` public `theorem` at `L1159–L3030`, `28` private helper `theorem` = `55` declarations) and registration diffs across `formal/RiemannScope.lean`, `scripts/build_formal.py`, `certification.py` (`48` matched `FORMAL_SOURCE_FILES == REQUIRED_FORMAL_SOURCES`), and `formal/RiemannScope/README.md`.
- Independently executed `#print axioms` via `lake env lean --stdin` on all 7 public theorems (`AXIOM_EXIT = 0`): every theorem depends strictly on `[propext, Classical.choice, Quot.sound]`, with `0 sorry`, `0 admit`, `0` custom axioms, and `0` bare half-turn tokens.
- Verified genuine Mathlib depth across all 7 theorems (complex `deriv` simple-pole multiplicity & 2nd `deriv` `[X^2]` recovery, `Transcendental ℚ b` rational-grade separation, `DifferentiableAt ℂ` for `page3MellinJ` & `HasSum` finite-prime invariance / `D(V_p \Lambda, z)`, `MeasureTheory.integral` even Fourier cosine identity, infinite-$\ell$ `tsum` exact $L(d,M,X)$, `ArithmeticFunction` Dirichlet inverse $a * b = 1$ + unconditional `Summable` + infinite `tsum` two-way $B \leftrightarrow W$ inversion/boundedness, entire `Differentiable ℂ (page7MellinPolyP M)`), with sharp prose separation of `PROVED_IN_LEAN` vs. `PROVED_ANALYTICALLY_OUTSIDE_LEAN` across `25/25` verified `#L`-anchors (`14/14` main review + `11/11` companion review).
- Verified Commit 3 clean `formal/build_report.json` (`d9f249a74a5d8f861cd129ec3a84e4240d272952`): `certification.verify_formal_build_report(Path("formal/build_report.json"))` returns `(True, 'verified', ..., errs=[])` with `status = "passed"`, `exit_code = 0`, `project_theorem_declarations_compiled = 859` (`852 -> 859`), `48` formal sources, `producing_git_commit = 510beebe1169e8bdf2b94c9c83b473eb55201a47`, `report_hash = 827418b36eb83bbc6f0b52f7daae3b816dc339d87975fadce0568050140d7cea`, and Commit 4 artifact `present_in_formal_build_report = True`.

### Gate 5: Certified Arb Evaluators, Protocol Freeze, Review Enclosures & Register Integrity
- **Status**: **PASS**.
- Independently audited all mathematical tail bounds and certified evaluators across `tc/limit_survival_monodromy_band.py` (`5,187` lines, `0` bare half-turn tokens): adaptive keyhole winding, `R_loop = n + r_c` & Page 2 uniform complex tail, Page 3 Mellin quadrature & Fubini tail, Page 5 `dd` rounding & `k = 4` IBP edge bound (independently verified exact symbolic max $u^{2m}|g^{(m)}/g| = 16 \le 1000$ on $[0.99, 1]$), SymPy-certified `_eval_A_accelerated_acb`, Binet Gamma + Trefethen–Weideman `CertifiedMellinStripEvaluator`, `_eval_W_log_small_Y_fast_arb`, `B_M` 3-way collapse, bidirectional $B \leftrightarrow W$ tails, and Barrier 2B $C_{\mathrm{actual}}(s_2) b^{1/16}$ tail.
- Independently re-verified on Commit 4 (`9eddc13d076adad696c37d1b6eae85aa2228e7e6`):
  - `validate_tc066r_artifact_fail_closed(art)`: `validated = True`, `1,876/1,876` certified Arb balls, `122/122` 5-channel separate error budgets, `git_head_commit = d9f249a74a5d8f861cd129ec3a84e4240d272952`, `present_in_formal_build_report = True`, `formal_build_report_status = "passed"`, `all_upstream_files_preserved = True`, `seen_unseen_disjointness_verified = True` (`12/12` checks, `0` overlaps); independently probed `present_in_formal_build_report = False` and confirmed fail-closed rejection (`ValueError`).
  - `verify_tc066r_review_document_consistency(art)`: **`verified = True`**, **`231/231`** matched exact-`Fraction` outward-contained `tc-enclosure` tags (`100/100` main review + `131/131` companion review, **`319/319`** combined with repaired `TC-066`'s `88/88`), `0` mismatches, `0` untagged intervals, `0` guardrail errors, `0` banned half-turn tokens, `0` stale hashes (`79dddbe9` absent; `26979b79`, `510beebe`, `d9f249a7`, `827418b3` stamped cleanly).
  - Upstream test diffs (`tests/test_tc_{liouville_square_dilation,scalar_feature_compensation,squarefree_core_correlation}.py`): verified surgical 1-line `"TASK-TC-066R"` `active_task_id` allowlist additions only.
  - All 4 Commit 4 registers (`.agents/research/queue.json`, `.agents/research/state.json`, `.agents/corpus_map/obligation_register.md`, `RESEARCH_LEDGER.md` `# 84 / TC-DISC-070`) parse cleanly, contain `0` bare half-turn tokens on added entries, cross-match every Commit 1–3 SHA, `report_hash`, `protocol_sha256`, theorem count (`859`), and Arb ball count (`1,876`), and preserve `status = "AWAITING_INDEPENDENT_REVIEW"` / `review_status = "AWAITING_ROUND2_SIGNOFF"` (no self-certification!), `immutable_legacy_baseline = 82643cafd605492233c6c1e992b78c2c30d45f13`, and all 5 separated governance flags (`SUBGATE-TC-043A = OPEN`, `tc_programme_proved = false`, `rh_proved = false`, `global_energy_improvement_claimed = false`, `signed_cutoff_power_saving_unconditional_proved = false`).
  - `python .agents/skills/zeta-proof-audit/scripts/audit_claim_spec.py --cross-check-register --repo-root .` exits cleanly with code `0`.

---

## 3. Adversarial Objections, Falsifications & Verified Repairs Log

Every defect and polish surfaced during Round 1 and Round 2 was actively verified repaired prior to Commit 4:

| Challenge ID | Target Deliverable & Location | Adversarial Objection / Defect | Resolution & Independent Verification |
| :--- | :--- | :--- | :--- |
| **ADV-TC66R-01** | `docs/reviews/TC_066_TRIVIAL_ZERO_ARITHMETIC_COMPATIBILITY_TRANSFER.md` (§5.3.5, §5.1.1) | Confirmed both external audit findings genuine: (A) `c_{d,M}(v) -> 0` implies Fixed-Denominator Escape ($v \to \infty$), not $a_K u / v \to 0$; (B) $\xi'/\xi$ has only a simple pole giving a rank-2 pairing $m_\rho M$, not a $2 m_\rho \times 2 m_\rho$ higher-jet pairing. | Repaired in-place in §5.1.1, §5.3.5, summary citations, and §10 Erratum; `verify_tc066_review_document_consistency` confirmed `88/88` tags intact, `17/17` Lean `#L`-anchors intact, and upstream `TC-066` JSONs byte-for-byte untouched. |
| **ADV-TC66R-02** | `TC_066R_LIMIT_SURVIVAL_MONODROMY_AND_DENOMINATOR_BAND.md` Round 1 Lemma 2.1(5) | **ARITHMETIC ERROR**: All 4 exact rational evaluations of $Q_6(1/n^2)$ ($n \in \{1, 2, 3, 6\}$) were wrong (`1919739/256`, `-64516368/531441`, `-24557949767/1088391168`, `-30935`). | Repaired to exact `716225/512`, `-13271675/59049`, `-5170096663/30233088`, `-30731` (plus roots $w_1 \approx 0.023154$, $w_2 \approx 0.120052$) and locked down via live exact `Fraction` regression test in `tests/test_tc_limit_survival_monodromy_band.py`. |
| **ADV-TC66R-03** | `TC_066R_LIMIT_SURVIVAL_MONODROMY_AND_DENOMINATOR_BAND.md` Round 1 Thm 5.1(3) | **MISSING SCALE FACTOR**: Schwartz tail bound wrote $O_{H, A}((X/M)^{A - 2})$, omitting factor $X^2$ from $X^A \sum_{n > M} n^{1 - A} \asymp X^A M^{2 - A}$. | Repaired to $O_{H, A}(X^2 (X/M)^{A - 2})$ and verified consistent across summary table, proof, and registers. |
| **ADV-TC66R-04** | `TC_066R` companion Lemma 5.3(2) & main review §6.2 | Finite-prime truncation drift: $C_1$ printed `4.945539...` vs. exact zeta-accelerated `4.9478356... < 5`; main review §6.2 printed `6.216` vs. certified `[6.218058 +/- 3.68e-7]`. | Updated to exact `4.9478356... < 5` and `6.218`; verified `0` stale hits of `4.945539` or `6.216` at Commit 4. |
| **ADV-TC66R-05** | `tc/limit_survival_monodromy_band.py` (`verify_tc066r_review_document_consistency`) | **BLOCKING VERIFIER DEFECT**: Round 1 verifier checked only JSON key existence without parsing displayed intervals, verifying outward containment, rejecting untagged `[... +/- ...]` intervals, or supporting `[idx]` indexing; Round 2 sync also caught 2 regex bugs (table-row inline-code bridging and zero-centered `[+/- rad]` balls). | Upgraded to exact `Fraction` outward containment across all 3 tag syntaxes (including `[idx]` brackets and zero-centered `[+/- rad]`), paired inline-code span tokenization, and untagged-interval rejection; red-teamed across 15+ adversarial cases and verified `231/231` matched tags (`0` mismatches, `0` untagged). |
| **ADV-TC66R-06** | `tc/limit_survival_monodromy_band.py` (`validate_tc066r_artifact_fail_closed` & Section 7) | **REPRODUCED FAIL-CLOSED GAP**: Validator silently accepted `lean_audit.exists=False, static_clean=False, theorem_or_lemma_count=0`, `present_in_formal_build_report=False`, and 6 unguarded section content mutations (`#91`). | Enforced all Lean static & build-report flags plus all 6 section content assertions (`28/28` fail-closed artifact mutations); independently re-tested and confirmed every injected mutation raises `ValueError`. |
| **ADV-TC66R-07** | Both `TC-066R` review headers & companion §7.3 | Header governance blocks listed 4 of the 5 separated governance flags, omitting `signed_cutoff_power_saving_unconditional_proved = false`. | Added 5th flag to both headers and companion §7.3 (`flag5_count = 2` in each doc), matching JSON and registers verbatim. |

---

## 4. Remaining Open Research Obligations (Rule 0 Preservation)

In strict accordance with the repository Root Rule, `TASK-TC-066R` resolves Pages 1–7 rigorously while leaving the following central mathematical obligations explicitly **`OPEN`**:

1. **Unconditional 1D Signed-Cutoff Power Saving (`OPEN`)**: Proving any strict power saving $O(X^{3/8 - \delta})$ ($\delta > 0$) specifically along the 1D curve $M = \lceil X^{5/4}\rceil$ without invoking a zero-free strip $\Theta < 1$ (beyond Tier 1's elementary $O(X^{3/8})$ and Tier 2's unconditional Vinogradov–Korobov $o(X^{3/8})$; two-variable power savings in $X$ or $M$ are unconditionally blocked by Barriers 2A and 2B).
2. **`SUBGATE-TC-043A` (`OPEN`)**: Unconditional zero-free proof or disproof of uniform boundedness $\sup_{X \ge 1}|W(X)| < \infty \iff \sup_{X \ge 1}|B(X)| < \infty$ (remains completely open even if an $O(1)$ cutoff error were proved).
3. **TC Shared-$\tau$-Grade Necessity & Objective (i) (`OPEN`)**: Identifying any genuine comparison that forces a contradiction strictly from shared $\tau$-grades (rather than single-scale $X > 0$ arithmetic bounds), constructing a zero-independent modulus-squaring / positive-defect observable (`OBL-CT-001A`) immune to Page 4's $U/V$ reversal obstruction, and proving unconditional irrational-grade transcendence $S_\tau = \{0\}$ beyond Gelfond–Schneider's $\dim_{\mathbb{Q}} S_\tau \le 1$.

---

## 5. Final Independent Verdict

- **Mathematical Derivation & Adversarial Audit**: **`PASS`** (5/5 audit gates passed on Commit 4 `9eddc13d076adad696c37d1b6eae85aa2228e7e6`; all Round 1 & Round 2 objections resolved and independently verified).
- **Review Status**: **`INDEPENDENT_MATHEMATICAL_AUDIT_PASSED`** (**`ROUND_2_PASS`**).
- **Governance Separation Confirmed**: `SUBGATE-TC-043A = OPEN`, `tc_programme_proved = false`, `rh_proved = false`, `global_energy_improvement_claimed = false`, `signed_cutoff_power_saving_unconditional_proved = false`.
