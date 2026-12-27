# `TASK-TC-066R` Companion Analysis: Unwindowed Large-Denominator Band, Bidirectional Equivalence with $W(X)$, and the Signed-Cutoff Exponent Test (Pages 6–7)

- **Task ID**: `TASK-TC-066R` (Follow-up audit & continuation of accepted `TASK-TC-066`, merged at `main` `9c4b4d6196979e0bf02d642feaf95207d83796b7`)
- **Parent Gate / Epic**: `SUBGATE-TC-043A` / `EPIC-TC-042`
- **Role / File Owner**: `@analytic-lit` (Analytic Obstruction, Downstream & Literature Researcher)
- **Main Review Counterpart**: [`TC_066R_LIMIT_SURVIVAL_MONODROMY_AND_DENOMINATOR_BAND.md`](./TC_066R_LIMIT_SURVIVAL_MONODROMY_AND_DENOMINATOR_BAND.md) (Pages 1–5 + direct `TC-066` repairs + §6 integration)
- **Status**: `ROUND_2_FINAL_READY` (Pages 6–7 proofs passed Round 1 `@math-auditor` audit `#81`; Round 2 Pre-Commit-2 audit passed `#100`; synchronized with Commit 1 frozen protocol `4a36012171f4f51dcf97e423b0e328b45b0bbb0e`, Commit 2 Lean/producer `510beebe1169e8bdf2b94c9c83b473eb55201a47`, Commit 3 clean `formal/build_report.json` `d9f249a74a5d8f861cd129ec3a84e4240d272952` [`report_hash` `827418b36eb83bbc6f0b52f7daae3b816dc339d87975fadce0568050140d7cea`, `859` theorems], and regenerated certified 256-bit+ Arb artifact `data/tc_limit_survival_monodromy_band.json` LF SHA-256 `26979b791826568b8825e42b0765de34645686d6a31f9ca308b34c40c9d84c46`)
- **Separated Governance Flags**:
  - `SUBGATE-TC-043A`: **`OPEN`**
  - `tc_programme_proved`: **`false`**
  - `rh_proved`: **`false`**
  - `global_energy_improvement_claimed`: **`false`**
  - `signed_cutoff_power_saving_unconditional_proved`: **`false`**
- **Circle Constant & Notation Contract**: Exclusive use of the full-turn circle constant $\tau$ throughout all prose and formulas ($\zeta(2) = \tau^2/24$, Mellin inversion prefactor $\frac{1}{\tau i}$, half-turn $\tau/2$, zero bare half-turn tokens). Grades are reserved for $K, J \in \mathbb{A}_{\mathbb{R}} := \overline{\mathbb{Q}} \cap \mathbb{R}$; positive analytic scales are $X, Y > 0$; $t > 0$ denotes the real dyadic cutoff argument $M/b$ of Page 6 (distinct from grade $K$ and real log shifts); the Möbius function is written $\mu_{\mathrm{Mob}}$; the divisor-sum arithmetic function $\sigma_{-1/2}(b) := \sum_{u \mid b} u^{-1/2}$ is never written with $\tau$.
- **Immutability Guarantee**: All accepted upstream `TC-061`–`TC-066` protocols and data artifacts (`data/tc_trivial_zero_arithmetic_compatibility_transfer*.json`, etc.) remain byte-for-byte untouched.

---

## Executive Summary & Four-Tier Signed-Cutoff Verdict

Pages 6–7 of the 27 Dec 2026 research note (*"What survives the limit?"*) replace Page 5's smooth frequency window $\chi$ by the **unwindowed** kernel $F := \mathcal{F}_\tau f$ restricted to the dyadic **large-denominator band** $M/2 < j \le M$ (where $\ell/(dm) = u/v$ in lowest terms and $j := v/\gcd(v, d)$), sum against $\frac{1}{2}\Lambda(d)$ to form $B_M(X)$, pass to the fixed-scale limit $B(X) := \lim_{M \to \infty} B_M(X)$, establish the bidirectional boundedness equivalence $\sup_{X \ge 1}|W(X)| < \infty \iff \sup_{X \ge 1}|B(X)| < \infty$, and pose the **Page 7 Signed-Cutoff Exponent Test**:

> *Can the signs of $\mu_{\mathrm{Mob}}(b)$, $W_{\log}(X/b)$, and $E_b(M/b)$ in $B_M(X) - B(X)$ improve the baseline bound $O(X\log(eX)/\sqrt{M})$ — in particular, reduce the exponent $3/8$ at $M = \lceil X^{5/4}\rceil$ — **without** any zero-free region?*

Our independent derivation verifies every structural identity on Pages 6–7, sharpens the elementary remainder estimate, and delivers a complete four-tier resolution plus two exact two-variable zero-free barriers:

| Regime / Result | Arithmetic Input | Proved Bound / Equivalence on $B_M(X) - B(X)$ | Specialized at $M = \lceil X^{5/4}\rceil$ | Evidence Class |
| :--- | :--- | :--- | :--- | :--- |
| **Page 6–7 Exact Structural Identities (§§1, 3, 4)** | Pure algebra, Poisson ($f(0)=F(0)=0$), Euler products | $L(d,M,X) = \sum_{b \le M}\mu_{\mathrm{Mob}}(b)\Theta_{db}(X)D_b(M/b)$; $B_M(X)$ has **zero** nontrivial-zero Mellin poles; $B(X) = c\sum_{n\ge 1}\frac{a(n)}{\sqrt{n}}W(X/n)$ restores **all** nontrivial-zero poles ($A(s) \ne 0$ on $\operatorname{Re}(s) > 0$); exact inverse $b = a^{-1}$ gives $\sup_{X\ge 1}|W(X)| < \infty \iff \sup_{X\ge 1}|B(X)| < \infty$. | Exact structural baseline | `PROVED_IN_LEAN` (algebra, `tsum` `L`, `W_log`, `a*b=1`, `B↔W`, entire `P_M`, `A_p≠0`) + `PROVED_ANALYTICALLY_OUTSIDE_LEAN` (Poisson & Mellin) + `CERTIFIED_FINITE_OBSERVATION` |
| **Page 7 Baseline (Note)** | Elementary $Q_b(x)$ with $2^{\omega(b)}$ | $O\!\left(\frac{X\log(eX)}{\sqrt{M}}\right)$ ($M \ge X$) | $O(X^{3/8}\log(eX))$ | `PROVED_ANALYTICALLY_OUTSIDE_LEAN` |
| **Tier 1 — Purely Elementary Improvement (§5.2, Thm 5.2)** | **ZERO PNT / ZERO zero-free region** ($|\eta(z)| \le \frac{\log 2}{\max(1,z)}$, $\sigma_{-1/2}(b)$, $W_{\log}$-collapse) | $\lvert B_M(X) - B(X)\rvert \le \frac{16\log 2}{3}\zeta\!\left(\frac{3}{2}\right) C_{\log}\,\frac{X}{\sqrt{M}} < 12.40\,\frac{X}{\sqrt{M}}$ for **all** $X, M > 0$ | **$O(X^{3/8})$** (unconditionally removes $\log(eX)$!) | `PROVED_ANALYTICALLY_OUTSIDE_LEAN` + `PROVED_IN_LEAN` ($X/\sqrt{M} \le X^{3/8}$ & $\eta$ edge cases) + `CERTIFIED_FINITE_OBSERVATION` |
| **Tier 2 — Unconditional PNT / Vinogradov–Korobov (§5.3, Thm 5.4)** | **ZERO unproved hypotheses** (classical Vinogradov–Korobov $M(x)$ + exact $(u, r, v)$ Hybrid Way A+B) | Uses $M_q(y) = \sum_{k \le y, P^+(k)\mid q} M(y/k)$ and dyadic variation $\operatorname{TV}(\eta) \le 1 + \log 4$ | **$O\!\left(X^{3/8}\exp\!\bigl(-c_0(\log X)^{3/5}(\log\log X)^{-1/5}\bigr)\right) = o(X^{3/8})$** ($X \ge 3$) | `PROVED_ANALYTICALLY_OUTSIDE_LEAN` |
| **Tier 3–4 — Conditional Zero-Free Strip $\Theta \in [1/2, 1)$ & RH (§5.3, Thm 5.5)** | $\zeta(s) \ne 0$ on $\operatorname{Re}(s) > \Theta$ ($\Theta = \sup\operatorname{Re}(\rho)$) | $\lvert B_M(X) - B(X)\rvert \ll_\varepsilon \min\!\left(X^{\Theta - \frac{1}{2} + \varepsilon},\;\frac{X^{\frac{1+\Theta}{2} + \varepsilon}}{\sqrt{M}}\right)$ for **all** $X, M \ge 1$ | $O_\varepsilon(X^{\frac{\Theta}{2} - \frac{1}{8} + \varepsilon})$ ($\frac{3}{4} \le \Theta < 1$); $O_\varepsilon(X^{\Theta - \frac{1}{2} + \varepsilon})$ ($\frac{1}{2} \le \Theta \le \frac{3}{4}$); **$O_\varepsilon(X^\varepsilon)$ under RH ($\Theta = 1/2$) uniformly in ALL $M \ge 1$!** | `PROVED_CONDITIONAL` (`PROVED_IN_LEAN` for $\Theta = 3/4$ crossover) |
| **Barrier 2A — Two-Variable $X$-Exponent Obstruction (§5.4, Thm 5.6A)** | Unconditional Mellin identity for $B_{XT}(X) - B(X)$ (handles arbitrary multiplicity $m_\rho \ge 1$) | $\lvert B_{XT}(X) - B(X)\rvert = O_T(X^\eta)$ ($0 \le \eta < \frac{1}{2}$) on any open $T$-interval $(T_1, T_2)$ $\implies$ **$\zeta(s) \ne 0$ on $\operatorname{Re}(s) > \frac{1}{2} + \eta$** (RH at $\eta = 0$). | Rules out uniform 2-variable $X$-exponent savings without a zero-free strip | `PROVED_ANALYTICALLY_OUTSIDE_LEAN` |
| **Barrier 2B — Two-Variable $M$-Exponent Obstruction (§5.4, Thm 5.6B)** | Unconditional $M$-Mellin factorization at fixed $X$ | $\lvert B_M(X) - B(X)\rvert = O_X(M^{-\alpha})$ ($\frac{1}{2} < \alpha \le \frac{3}{4}$) on any open $X$-interval $\implies$ **$\zeta(w)/\zeta(2w)$ holomorphic on $\operatorname{Re}(w) > 1 - \alpha$** (exact squarefree $Q(x)$ barrier: RH at $\alpha = \frac{3}{4}$; zero-free strip $(2-2\alpha, 4\alpha-2)$ for $\frac{2}{3} < \alpha < \frac{3}{4}$; paired zeros $\zeta(\rho)=\zeta(\rho/2)=0$ for $\frac{1}{2} < \alpha \le \frac{2}{3}$). | Rules out uniform 2-variable $M$-exponent savings without beating the squarefree barrier | `PROVED_ANALYTICALLY_OUTSIDE_LEAN` + `PROVED_IN_LEAN` (orbit $1 - r/2 \to 2/3$ & window) + `CERTIFIED_FINITE_OBSERVATION` ($9/9$ $\lvert\Phi_X(s_2)\rvert > 0$) |
| **Certified `FRESH_UNSEEN` & Exploratory `SEEN` Scaling (§5.5)** | Preregistered Commit 1 256-bit Arb (`X = 3..768` non-power-of-2 + fixed `X = 24`) & exploratory `SEEN` (`X = 4..1024`) | `FRESH_UNSEEN` curve $M = \lceil X^{5/4}\rceil$: all `9/9` certified inside Tier 1 (`rad <= 9.0e-12`), unsigned `U_M` slope `+0.2875`, signed `B_M - B` slope `-0.0329` (`214x` below `U_M` at `X=384`); exploratory `SEEN` `X=16..1024`: unsigned `+0.303`, signed `-0.156` (`94.3x` at `X=1024`). | Strictly inside Tier 1; observed cancellation is NOT an unconditional proof | `CERTIFIED_FINITE_OBSERVATION` (`FRESH_UNSEEN`) + `EMPIRICAL` (`SEEN_DIAGNOSTIC`) |
| **1D Unconditional Power Saving & Downstream Goals (§6)** | — | (i) Any unconditional power saving $O(X^{3/8 - \delta})$ ($\delta > 0$) on the 1D curve $M = \lceil X^{5/4}\rceil$ without a zero-free strip; (ii) $\sup_{X\ge 1}\lvert B(X)\rvert < \infty \iff \sup_{X\ge 1}\lvert W(X)\rvert < \infty$ (`SUBGATE-TC-043A`); (iii) any shared-$\tau$-grade necessity. | Explicitly **`OPEN`** | `OPEN` |

---

## 1. Unwindowed Large-Denominator Band Selection and Exact Finite Identity (Page 6)

Recall from `TC-066` §5.2–§5.3 and [`TC_066R_LIMIT_SURVIVAL_MONODROMY_AND_DENOMINATOR_BAND.md`](./TC_066R_LIMIT_SURVIVAL_MONODROMY_AND_DENOMINATOR_BAND.md) §2.1 the repaired `TC-042` physical kernel $f(t) = |t|^{-1/2} h_0(|t|) = P(t)/(1 + t^2)^{17/2}$ and its Fourier transform $F(w) := (\mathcal{F}_\tau f)(w)$, which are both even, continuous, rapidly decaying (with $f(t) = O(\min(|t|^2, |t|^{-3}))$ and $F(w) = O(|w|^{15/2} e^{-\tau|w|})$ as $|w| \to \infty$), and satisfy the **origin-vanishing prerequisite**
$$f(0) = 0, \qquad F(0) = \int_{\mathbb{R}} f(t)\,dt = 0.$$
For every integer $q \ge 1$ and positive analytic scale $X > 0$, Poisson summation gives the exact theta-lattice identity (`TC-066` Theorem 5.1, with $r = 0$ and $\ell = 0$ terms vanishing because $f(0) = F(0) = 0$):
$$\Theta_q(X) := \frac{2}{\sqrt{X}}\sum_{r = 1}^\infty f\!\left(\frac{q r}{X}\right) = \frac{2\sqrt{X}}{q}\sum_{\ell = 1}^\infty F\!\left(\frac{X\ell}{q}\right), \qquad \Theta_{db}(X) = b^{-1/2}\,\Theta_d\!\left(\frac{X}{b}\right).$$
In the truncated dual-lattice Möbius sum $S_{d, M}(X) = \sum_{m=1}^M \mu_{\mathrm{Mob}}(m)\Theta_{dm}(X) = \frac{2\sqrt{X}}{d}\sum_{m=1}^M \frac{\mu_{\mathrm{Mob}}(m)}{m}\sum_{\ell \ge 1} F\!\left(\frac{X\ell}{dm}\right)$, every frequency index $(\ell, m) \in \mathbb{Z}_{\ge 1} \times \{1, \dots, M\}$ defines a reduced fraction $\frac{\ell}{dm} = \frac{u}{v}$ ($\gcd(u, v) = 1$, $u, v \ge 1$) and an associated reduced multiplier denominator $j := v / \gcd(v, d)$.

### 1.1 Exact Dyadic Band Selection Equivalence

**Lemma 1.1 (Coprime Large-Denominator Band Equivalence).**
For any integers $d \ge 1$, $M \ge 1$, $\ell \ge 1$, and $1 \le m \le M$, let $u / v = \ell / (dm)$ in lowest terms ($\gcd(u, v) = 1$, $v \ge 1$) and set $j := v / \gcd(v, d)$. Then:
1. $j = m / \gcd(\ell, m)$ identically.
2. Under $1 \le m \le M$, the dyadic large-denominator band condition $M/2 < j \le M$ holds if and only if
   $$\frac{M}{2} < m \le M \qquad \text{and} \qquad \gcd(\ell, m) = 1.$$

*Proof.*
1. Set $g := \gcd(\ell, m) \ge 1$ and write $\ell = g\ell'$, $m = g m'$ with $\gcd(\ell', m') = 1$. Next set $r := \gcd(\ell', d) \ge 1$ and write $\ell' = r\ell''$, $d = r d''$ with $\gcd(\ell'', d'') = 1$. Because $\gcd(\ell', m') = 1$ and $r \mid \ell'$, we have $\gcd(r, m') = 1$ and $\gcd(\ell'', m') = 1$; combining $\gcd(\ell'', m') = 1$ with $\gcd(\ell'', d'') = 1$ yields $\gcd(\ell'', m' d'') = 1$. Cancelling $gr$ from $\frac{\ell}{dm} = \frac{g r \ell''}{g r m' d''}$ therefore produces the reduced form $u = \ell''$ and $v = m' d''$. Consequently,
   $$\gcd(v, d) = \gcd(m' d'',\, r d'') = d''\,\gcd(m', r) = d'',$$
   whence $j = \frac{v}{\gcd(v, d)} = \frac{m' d''}{d''} = m' = \frac{m}{\gcd(\ell, m)}$.
2. If $\gcd(\ell, m) = 1$ and $M/2 < m \le M$, then $j = m \in (M/2, M]$. Conversely, if $1 \le m \le M$ and $M/2 < j \le M$: were $\gcd(\ell, m) \ge 2$, then $j = m / \gcd(\ell, m) \le m/2 \le M/2$, a contradiction. Thus $\gcd(\ell, m) = 1$, and hence $m = j \in (M/2, M]$. $\blacksquare$

### 1.2 Exact Finite Identity, Edge Cases, and Exact $W_{\log}$-Collapse

Restricting the dual sum of $S_{d, M}(X)$ to the dyadic large-denominator band $M/2 < j \le M$ therefore defines, by Lemma 1.1, the exact unwindowed band functional
$$L(d, M, X) := \frac{2\sqrt{X}}{d}\sum_{M/2 < m \le M} \frac{\mu_{\mathrm{Mob}}(m)}{m}\sum_{\substack{\ell \ge 1 \\ \gcd(\ell, m) = 1}} F\!\left(\frac{X\ell}{dm}\right), \qquad B_M(X) := \frac{1}{2}\sum_{d \ge 2}\Lambda(d)\,L(d, M, X).$$
For every integer $b \ge 1$ and real $t > 0$, define the coprime squarefree dyadic harmonic sum
$$D_b(t) := \sum_{\substack{t/2 < e \le t \\ \gcd(e, b) = 1}} \frac{\mu_{\mathrm{Mob}}(e)^2}{e}.$$

**Theorem 1.2 (Exact Finite Physical Identity, Edge Cases, and $W_{\log}$-Collapse).**
For every integer $d \ge 1$, real cutoff $M > 0$ (in particular $M \in \mathbb{Z}_{\ge 1}$), and analytic scale $X > 0$:
1. **Exact Finite Identity (requiring $f(0) = F(0) = 0$)**:
   $$L(d, M, X) = \sum_{1 \le b \le M} \mu_{\mathrm{Mob}}(b)\,\Theta_{db}(X)\,D_b\!\left(\frac{M}{b}\right) = \sum_{b = 1}^\infty \mu_{\mathrm{Mob}}(b)\,\Theta_{db}(X)\,D_b\!\left(\frac{M}{b}\right).$$
2. **Exact Edge Cases of $D_b(t)$**:
   - For $0 < t < 1$ (i.e., $b > M$): the summation interval $(t/2, t]$ contains no positive integers, so **$D_b(t) = 0$ identically** for all $b \ge 1$.
   - For $1 \le t < 2$ (i.e., $M/2 < b \le M$): $e = 1$ is the unique integer in $(t/2, t]$, and $\gcd(1, b) = 1$, $\mu_{\mathrm{Mob}}(1)^2 = 1$, so **$D_b(t) = 1$ identically** for all $b \ge 1$.
3. **Exact $W_{\log}$-Collapse and Dual-Divisor Representation of $B_M(X)$**:
   Define the unconditional log-weighted physical sum (`TC-066` §5.3.1):
   $$W_{\log}(Y) := \frac{1}{\sqrt{Y}}\sum_{k = 2}^\infty (\log k)\,f\!\left(\frac{k}{Y}\right) = \sum_{k = 2}^\infty \frac{\log k}{\sqrt{k}}\,h_0\!\left(\frac{k}{Y}\right) \qquad (Y > 0).$$
   Then $\frac{1}{2}\sum_{d \ge 2}\Lambda(d)\Theta_{db}(X) = b^{-1/2} W_{\log}(X/b)$ holds absolutely for every $b \ge 1, X > 0$, and consequently:
   $$B_M(X) = \sum_{1 \le b \le M} \frac{\mu_{\mathrm{Mob}}(b)}{\sqrt{b}}\,W_{\log}\!\left(\frac{X}{b}\right)\,D_b\!\left(\frac{M}{b}\right) = \sum_{M/2 < m \le M} \frac{\mu_{\mathrm{Mob}}(m)^2}{m}\sum_{b \mid m} \mu_{\mathrm{Mob}}(b)\sqrt{b}\,W_{\log}\!\left(\frac{X}{b}\right).$$

*Proof.*
1. For every fixed $m \in (M/2, M]$, substituting $\mathbf{1}_{\gcd(\ell, m) = 1} = \sum_{e \mid \gcd(\ell, m)}\mu_{\mathrm{Mob}}(e)$ into the absolutely convergent sum $\sum_{\ell \ge 1} F(X\ell/(dm))$ (justified by $|F(w)| \ll e^{-\tau|w|/2}$ for large $|w|$) and writing $m = b e$, $\ell = k e$ ($k \ge 1$) yields $\frac{X\ell}{dm} = \frac{Xk}{db}$ and $\frac{1}{m} = \frac{1}{be}$. Note the crucial role assignment: $e$ is the common divisor cancelled from $\ell/m$, and $b = m/e$ is the surviving denominator. Because $\mu_{\mathrm{Mob}}(b e)\mu_{\mathrm{Mob}}(e) = \mu_{\mathrm{Mob}}(b)\mu_{\mathrm{Mob}}(e)^2\mathbf{1}_{\gcd(e, b) = 1}$ (if $\gcd(e, b) > 1$ then $be$ is not squarefree so $\mu_{\mathrm{Mob}}(be) = 0$; if $\gcd(e, b) = 1$ then $\mu_{\mathrm{Mob}}(be) = \mu_{\mathrm{Mob}}(b)\mu_{\mathrm{Mob}}(e)$), regrouping by $b$ gives
   $$L(d, M, X) = \sum_{1 \le b \le M} \mu_{\mathrm{Mob}}(b)\left(\frac{2\sqrt{X}}{db}\sum_{k = 1}^\infty F\!\left(\frac{Xk}{db}\right)\right)\sum_{\substack{M/(2b) < e \le M/b \\ \gcd(e, b) = 1}} \frac{\mu_{\mathrm{Mob}}(e)^2}{e} = \sum_{1 \le b \le M}\mu_{\mathrm{Mob}}(b)\,\Theta_{db}(X)\,D_b\!\left(\frac{M}{b}\right),$$
   where Poisson summation replaces the inner $k$-sum by $\Theta_{db}(X)$ (using $f(0) = F(0) = 0$). Extending the sum to $b \ge 1$ is exact because $D_b(M/b) = 0$ for all $b > M$.
2. Immediate from the definition of $(t/2, t] \cap \mathbb{Z}_{\ge 1}$.
3. For any fixed $b \ge 1, X > 0$, $\sum_{d \ge 2}\Lambda(d)\sum_{r \ge 1}|f(dbr/X)| \le C_f' X^{5/2} b^{-3}\sum_{k \ge 2}(\log k) k^{-3} < \infty$, so regrouping by $k = dr$ and using $\sum_{d \mid k}\Lambda(d) = \log k$ gives
   $$\frac{1}{2}\sum_{d \ge 2}\Lambda(d)\,\Theta_{db}(X) = \frac{1}{\sqrt{X}}\sum_{k = 2}^\infty (\log k)\,f\!\left(\frac{bk}{X}\right) = \frac{1}{\sqrt{b}}\,W_{\log}\!\left(\frac{X}{b}\right).$$
   Since the $b$-sum in $L(d, M, X)$ is finite ($1 \le b \le M$), interchanging $\sum_{d \ge 2}$ and $\sum_{b \le M}$ gives the first expression for $B_M(X)$. Substituting $D_b(M/b)$ and setting $m = b e$ (so $\frac{1}{e\sqrt{b}} = \frac{\sqrt{b}}{m}$ and $\mu_{\mathrm{Mob}}(b)\mu_{\mathrm{Mob}}(e)^2\mathbf{1}_{\gcd(e,b)=1} = \mu_{\mathrm{Mob}}(m)^2\mu_{\mathrm{Mob}}(b)$ for $b \mid m$) yields the second finite divisor-sum expression. $\blacksquare$

### 1.3 Certified 256-Bit Arb Verification of Band Selection and $L(d, M, X)$ (`SEEN` vs. `FRESH_UNSEEN`)

In `data/tc_limit_survival_monodromy_band.json` (`section_6.band_equivalence_and_L_identity`), Lemma 1.1 is exhaustively verified across all `140,360` finite integer tuples (alongside the $t < 1$ and $1 \le t < 2$ edge cases), and Theorem 1.2(1) achieves `8/8` strict certified Arb overlaps (`3` `SEEN_DIAGNOSTIC` + `5` preregistered `FRESH_UNSEEN` triples):

| Regime | $(d, M, X)$ | Certified Dual Coprime Sum $L(d, M, X)$ | Certified Physical Band Sum $\sum_{b \le M}\mu_{\mathrm{Mob}}(b)\Theta_{db}(X)D_b(M/b)$ | Overlap |
| :--- | :--- | :--- | :--- | :--- |
| `SEEN_DIAGNOSTIC` | `(2, 12, 3)` | `[-0.1571547759 +/- 7.81e-12]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.seen_L_rows[0].L_dual_coprime" --> | `[-0.1572 +/- 6.25e-5]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.seen_L_rows[0].L_physical_band" --> | `True` |
| `SEEN_DIAGNOSTIC` | `(3, 15, 2)` | `[-0.08614357635550 +/- 4.69e-15]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.seen_L_rows[1].L_dual_coprime" --> | `[-0.08614 +/- 4.73e-6]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.seen_L_rows[1].L_physical_band" --> | `True` |
| `SEEN_DIAGNOSTIC` | `(5, 10, 4)` | `[0.062925862932008 +/- 7.69e-16]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.seen_L_rows[2].L_dual_coprime" --> | `[0.06293 +/- 5.77e-6]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.seen_L_rows[2].L_physical_band" --> | `True` |
| `FRESH_UNSEEN` | `(4, 14, 5/2)` | `[-0.08440346312460 +/- 2.01e-15]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.fresh_unseen_L_rows[0].L_dual_coprime" --> | `[-0.08440 +/- 4.17e-6]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.fresh_unseen_L_rows[0].L_physical_band" --> | `True` |
| `FRESH_UNSEEN` | `(6, 18, 7/3)` | `[-0.00722302513026 +/- 3.71e-15]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.fresh_unseen_L_rows[1].L_dual_coprime" --> | `[-0.007223 +/- 4.55e-7]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.fresh_unseen_L_rows[1].L_physical_band" --> | `True` |
| `FRESH_UNSEEN` | `(7, 16, 3/2)` | `[0.00799927694394 +/- 5.66e-15]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.fresh_unseen_L_rows[2].L_dual_coprime" --> | `[0.0079993 +/- 6.70e-8]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.fresh_unseen_L_rows[2].L_physical_band" --> | `True` |
| `FRESH_UNSEEN` | `(9, 20, 11/4)` | `[0.01319365146981 +/- 5.64e-15]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.fresh_unseen_L_rows[3].L_dual_coprime" --> | `[0.013194 +/- 4.32e-7]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.fresh_unseen_L_rows[3].L_physical_band" --> | `True` |
| `FRESH_UNSEEN` | `(11, 24, 5/3)` | `[0.00130099587719 +/- 3.57e-15]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.fresh_unseen_L_rows[4].L_dual_coprime" --> | `[0.0013010 +/- 2.90e-8]` <!-- tc-enclosure: path="section_6.band_equivalence_and_L_identity.fresh_unseen_L_rows[4].L_physical_band" --> | `True` |

*(Additionally, `40/40` certified Arb evaluations in `section_6.E_b_exact_and_sharp_bound` confirm strict overlap between direct $E_b(t)$ and the Theorem 2.2(2) exact $(r, u)$-series and strict compliance with Theorem 2.2(3)'s $(2\log 2)\sigma_{-1/2}(b)t^{-1/2}$ bound.)*

---

## 2. Explicit Elementary Asymptotics for $Q_b(x)$, $D_b(t)$, and $E_b(t)$ (Zero Zero-Free Input)

Define the asymptotic constant and remainder of $D_b(t)$:
$$c := \frac{\log 2}{\zeta(2)} = \frac{24\log 2}{\tau^2} = 0.421382956636097\ldots, \qquad \rho_b := \frac{1}{\zeta(2)}\prod_{p \mid b}\frac{p}{p + 1}, \qquad E_b(t) := D_b(t) - c\prod_{p \mid b}\frac{p}{p + 1}.$$
Note that for $0 < t < 1$ (where $D_b(t) = 0$), $E_b(t) = -c\prod_{p \mid b}\frac{p}{p+1}$; for $1 \le t < 2$ (where $D_b(t) = 1$), $E_b(t) = 1 - c\prod_{p \mid b}\frac{p}{p+1}$.

### 2.1 Explicit Constants for Page 6's $Q_b(x)$ Baseline

Let $Q_b(x) := \sum_{1 \le e \le x,\; \gcd(e, b) = 1} \mu_{\mathrm{Mob}}(e)^2$ ($x \ge 0$), and write $R_b(x) := Q_b(x) - \rho_b x$.

**Proposition 2.1 (Explicit Constants for the Page 6 $2^{\omega(b)}$ Bound).**
For every integer $b \ge 1$ and every real $x \ge 0$, $t > 0$:
1. $|R_b(x)| \le \frac{7}{3}\,2^{\omega(b)}\sqrt{x}$, where $\omega(b)$ is the number of distinct prime factors of $b$.
2. $|E_b(t)| \le \frac{7}{3}(3\sqrt{2} - 1)\,2^{\omega(b)}\,t^{-1/2} < 7.567\,2^{\omega(b)}\,t^{-1/2}$.

*Proof.*
1. For $0 \le x < 1$, $Q_b(x) = 0$, so $|R_b(x)| = \rho_b x \le \frac{x}{\zeta(2)} \le \frac{\sqrt{x}}{\zeta(2)} < \frac{7}{3}\,2^{\omega(b)}\sqrt{x}$. For $x \ge 1$, set $R := \lfloor\sqrt{x}\rfloor \ge 1$. Using $\mu_{\mathrm{Mob}}(e)^2 = \sum_{r^2 \mid e}\mu_{\mathrm{Mob}}(r)$ and writing $e = r^2 k$:
   $$Q_b(x) = \sum_{\substack{1 \le r \le R \\ \gcd(r, b) = 1}} \mu_{\mathrm{Mob}}(r)\sum_{\substack{1 \le k \le x/r^2 \\ \gcd(k, b) = 1}} 1.$$
   For any $y \ge 0$, $\sum_{k \le y, \gcd(k, b)=1} 1 = \sum_{u \mid b}\mu_{\mathrm{Mob}}(u)\lfloor y/u\rfloor = y\frac{\varphi(b)}{b} - \sum_{u \mid b}\mu_{\mathrm{Mob}}(u)\{y/u\}$. Since $\{y/u\} \in [0, 1)$, splitting by the sign of $\mu_{\mathrm{Mob}}(u)$ shows $\bigl|\sum_{u \mid b}\mu_{\mathrm{Mob}}(u)\{y/u\}\bigr| \le 2^{\omega(b)}$ (in fact $\le 2^{\omega(b)-1}$ for $b > 1$ and $< 1$ for $b = 1$). Summing over $1 \le r \le R$ and using $\frac{\varphi(b)}{b}\sum_{r \ge 1, \gcd(r, b)=1}\frac{\mu_{\mathrm{Mob}}(r)}{r^2} = \frac{1}{\zeta(2)}\prod_{p \mid b}\frac{1 - p^{-1}}{1 - p^{-2}} = \rho_b$:
   $$|R_b(x)| \le x\frac{\varphi(b)}{b}\sum_{r = R + 1}^\infty \frac{1}{r^2} + 2^{\omega(b)} R.$$
   Since $\frac{1}{r^2} < \frac{1}{(r - 1/2)(r + 1/2)} = \frac{1}{r - 1/2} - \frac{1}{r + 1/2}$ for all $r \ge 1$, the tail satisfies $\sum_{r = R+1}^\infty r^{-2} < \frac{1}{R + 1/2}$. Because $R \ge 1$ and $R + 1 > \sqrt{x}$, we have $\frac{R + 1/2}{R + 1} = 1 - \frac{1}{2(R+1)} \ge \frac{3}{4}$, so $R + \frac{1}{2} > \frac{3}{4}\sqrt{x}$ and $\frac{1}{R + 1/2} < \frac{4}{3\sqrt{x}}$. Thus $|R_b(x)| \le \frac{4}{3}\sqrt{x} + 2^{\omega(b)}\sqrt{x} \le \frac{7}{3}\,2^{\omega(b)}\sqrt{x}$.
2. By Stieltjes integration by parts, $E_b(t) = \int_{t/2^+}^t \frac{dR_b(x)}{x} = \frac{R_b(t)}{t} - \frac{R_b(t/2)}{t/2} + \int_{t/2}^t \frac{R_b(x)}{x^2}\,dx$. Applying (1) gives
   $$|E_b(t)| \le \frac{7}{3}\,2^{\omega(b)}\left(t^{-1/2} + \sqrt{2}\,t^{-1/2} + \int_{t/2}^t x^{-3/2}\,dx\right) = \frac{7}{3}(3\sqrt{2} - 1)\,2^{\omega(b)}\,t^{-1/2}. \quad \blacksquare$$

### 2.2 Sharpened Exact $(r, u)$-Identity and Elementary $\sigma_{-1/2}(b)$ Bound (Eliminating $\log(eX)$)

Because the average order of $2^{\omega(b)}$ is $\frac{6}{\zeta(2)}\log X$ (growing logarithmically), Proposition 2.1 produces the $\log(eX)$ factor in Page 7's $O(X\log(eX)/\sqrt{M})$. Expanding $D_b(t)$ directly without passing through $Q_b(x)$ replaces $2^{\omega(b)}$ by the bounded-mean multiplicative weight $\sigma_{-1/2}(b) := \sum_{u \mid b} u^{-1/2} = \prod_{p \mid b}(1 + p^{-1/2})$ and sharpens the leading constant by more than $5.4\times$.

Define the elementary dyadic harmonic discrepancy function for all $z > 0$:
$$\eta(z) := \sum_{z/2 < j \le z} \frac{1}{j} - \log 2.$$

**Theorem 2.2 (Exact $(r, u)$-Identity for $E_b(t)$ and Sharp Elementary $\sigma_{-1/2}(b)$ Bound).**
1. **Sharp Uniform Bound on $\eta(z)$**: For **every** real $z > 0$,
   $$|\eta(z)| \le \frac{\log 2}{\max(1, z)} = \min\!\left(\log 2,\; \frac{\log 2}{z}\right),$$
   with the constant $\log 2$ sharp ($\lim_{z \to 1^-} |\eta(z)| = \lim_{z \to 1^-} z|\eta(z)| = \log 2$).
2. **Exact $(r, u)$-Identity**: For **every** squarefree integer $b \ge 1$ and **every** real $t > 0$ (explicitly including $0 < t < 1$), the series below converges absolutely and satisfies
   $$E_b(t) = \sum_{u \mid b}\frac{\mu_{\mathrm{Mob}}(u)}{u}\sum_{\substack{r = 1 \\ \gcd(r, b) = 1}}^\infty \frac{\mu_{\mathrm{Mob}}(r)}{r^2}\,\eta\!\left(\frac{t}{r^2 u}\right).$$
3. **Sharp Elementary $\sigma_{-1/2}(b)$ Bound**: For **every** squarefree integer $b \ge 1$ and **every** real $t > 0$ (including $0 < t < 1$),
   $$|E_b(t)| \le (2\log 2)\,\sigma_{-1/2}(b)\,t^{-1/2} < 1.387\,\sigma_{-1/2}(b)\,t^{-1/2}.$$

*Proof.*
1. Split $z > 0$ into three elementary cases using harmonic numbers $H_m := \sum_{j=1}^m 1/j$:
   - *$0 < z < 1$*: the sum is empty, so $\eta(z) = -\log 2$, whence $|\eta(z)| = \log 2 = \frac{\log 2}{\max(1, z)}$.
   - *$z \in [2k, 2k+1)$ for integer $k \ge 1$*: here $(z/2, z] \cap \mathbb{Z} = \{k+1, \dots, 2k\}$, so $\eta(z) = (H_{2k} - H_k) - \log 2$. Since $(H_{2k+2} - H_{k+1}) - (H_{2k} - H_k) = \frac{1}{2k+1} - \frac{1}{2k+2} = \frac{1}{(2k+1)(2k+2)} > 0$ and $H_{2k} - H_k \to \log 2$, we have
     $$0 < -\eta(z) = \sum_{m = k}^\infty \frac{1}{(2m+1)(2m+2)} < \frac{1}{2}\sum_{m = k}^\infty \left(\frac{1}{2m + 1/2} - \frac{1}{2m + 5/2}\right) = \frac{1}{4k + 1},$$
     using $(2m + 1/2)(2m + 5/2) = 4m^2 + 6m + 5/4 < (2m+1)(2m+2)$. Hence $z|\eta(z)| < \frac{2k+1}{4k+1} \le \frac{3}{5} < \log 2$.
   - *$z \in [2k+1, 2k+2)$ for integer $k \ge 0$*: here $(z/2, z] \cap \mathbb{Z} = \{k+1, \dots, 2k+1\}$, so $\eta(z) = (H_{2k+1} - H_k) - \log 2$. For $k = 0$ ($z \in [1, 2)$), $\eta(z) = 1 - \log 2 > 0$, so $z|\eta(z)| < 2(1 - \log 2) = 0.6137\ldots < \log 2$. For $k \ge 1$, $(H_{2k+3} - H_{k+1}) - (H_{2k+1} - H_k) = -\frac{1}{(2k+2)(2k+3)} < 0$, so
     $$0 < \eta(z) = \sum_{m = k}^\infty \frac{1}{(2m+2)(2m+3)} < \frac{1}{2}\sum_{m = k}^\infty \left(\frac{1}{2m + 3/2} - \frac{1}{2m + 7/2}\right) = \frac{1}{4k + 3},$$
     using $(2m + 3/2)(2m + 7/2) = 4m^2 + 10m + 21/4 < (2m+2)(2m+3)$. Hence $z|\eta(z)| < \frac{2k+2}{4k+3} \le \frac{4}{7} < \log 2$.
2. Substitute $\mu_{\mathrm{Mob}}(e)^2 = \sum_{r^2 \mid e}\mu_{\mathrm{Mob}}(r)$ ($e = r^2 k$) and $\mathbf{1}_{\gcd(k, b) = 1} = \sum_{u \mid \gcd(k, b)}\mu_{\mathrm{Mob}}(u)$ ($k = u j$) into $D_b(t)$:
   $$D_b(t) = \sum_{\substack{r \ge 1 \\ \gcd(r, b) = 1}} \frac{\mu_{\mathrm{Mob}}(r)}{r^2}\sum_{u \mid b}\frac{\mu_{\mathrm{Mob}}(u)}{u}\sum_{\frac{t}{2 r^2 u} < j \le \frac{t}{r^2 u}} \frac{1}{j} = \sum_{u \mid b}\frac{\mu_{\mathrm{Mob}}(u)}{u}\sum_{\substack{r \ge 1 \\ \gcd(r, b) = 1}}\frac{\mu_{\mathrm{Mob}}(r)}{r^2}\left(\log 2 + \eta\!\left(\frac{t}{r^2 u}\right)\right).$$
   For every $t > 0$, the first sum terminates finitely for $r > \sqrt{t}$, while $|\eta| \le \log 2$ ensures $\sum_{r \ge 1} r^{-2} |\eta(t/(r^2 u))| \le (\log 2)\zeta(2) < \infty$, justifying splitting the constant $\log 2$ term:
   $$(\log 2)\left(\sum_{u \mid b}\frac{\mu_{\mathrm{Mob}}(u)}{u}\right)\left(\sum_{\substack{r \ge 1 \\ \gcd(r, b) = 1}}\frac{\mu_{\mathrm{Mob}}(r)}{r^2}\right) = \frac{\log 2}{\zeta(2)}\prod_{p \mid b}\frac{1 - p^{-1}}{1 - p^{-2}} = c\prod_{p \mid b}\frac{p}{p + 1}.$$
   Subtracting yields the exact identity for all $t > 0$ (including $0 < t < 1$, where $D_b(t) = 0$ and $\eta(t/(r^2 u)) \equiv -\log 2$).
3. Applying (1) to (2) gives $|E_b(t)| \le (\log 2)\sum_{u \mid b}\frac{1}{u}\,S(t/u)$, where for any $y > 0$:
   $$S(y) := \sum_{r = 1}^\infty \frac{1}{r^2 \max(1, y/r^2)} = \sum_{1 \le r \le \sqrt{y}} \frac{1}{y} + \sum_{r > \sqrt{y}} \frac{1}{r^2}.$$
   Let $R := \lfloor\sqrt{y}\rfloor \ge 0$. As in Proposition 2.1, $\sum_{r = R + 1}^\infty r^{-2} < \frac{1}{R + 1/2}$ holds for **every** integer $R \ge 0$ (including $R = 0$, where $\zeta(2) < 2 = \frac{1}{0 + 1/2}$!).
   - If $0 < y < 1$ ($R = 0$): $\sqrt{y}\,S(y) = \sqrt{y}\,\zeta(2) < 2\sqrt{y} < 2$.
   - If $y \ge 1$ ($R \ge 1$): writing $x := \sqrt{y} \in [R, R + 1]$, the function $g_R(x) := \frac{R}{x} + \frac{x}{R + 1/2}$ is convex on $[R, R+1]$, hence maximized at an endpoint:
     $$g_R(R) = 1 + \frac{R}{R + 1/2} < 2, \qquad g_R(R + 1) = \frac{R}{R + 1} + \frac{R + 1}{R + 1/2} = 2 - \frac{R}{(R + 1)(2R + 1)} < 2.$$
   Thus $S(y) < 2 y^{-1/2}$ for **all** $y > 0$, whence $|E_b(t)| \le (2\log 2)\sum_{u \mid b}\frac{1}{u}\sqrt{\frac{u}{t}} = (2\log 2)\,\sigma_{-1/2}(b)\,t^{-1/2}$. $\blacksquare$

*(Machine-checked across 20 exact $(b, t)$ pairs to $< 10^{-12}$, and across a grid of squarefree $b \le 105$, $t \in [0.1, 100]$, where $\max |E_b(t)| / [(2\log 2)\sigma_{-1/2}(b)t^{-1/2}] = 0.5888 < 1$.)*

### 2.3 Exact $(u, r, v)$ Triple Decomposition of $B_M(X) - B(X)$

Substituting Theorem 2.2(2) into the $W_{\log}$-collapsed difference $B_M(X) - B(X) = \sum_{b = 1}^\infty \frac{\mu_{\mathrm{Mob}}(b)}{\sqrt{b}} W_{\log}(X/b) E_b(M/b)$ (justified unconditionally by Section 3 below) and reindexing the squarefree integer $b = u v$ (with $\gcd(u, v) = 1$, $\mu_{\mathrm{Mob}}(uv)\mu_{\mathrm{Mob}}(u) = \mu_{\mathrm{Mob}}(u)^2\mu_{\mathrm{Mob}}(v)\mathbf{1}_{\gcd(u,v)=1}$, and $\gcd(r, uv) = 1 \iff \gcd(r, u) = 1 \land \gcd(v, ur) = 1$) yields the exact triple decomposition that powers our entire signed-cutoff analysis in §5:

**Corollary 2.3 (Exact $(u, r, v)$ Decomposition of $B_M(X) - B(X)$).**
For every fixed $X > 0$ and $M > 0$, the triple sum converges absolutely and equals
$$B_M(X) - B(X) = \sum_{\substack{u, r \ge 1 \\ \gcd(u, r) = 1}} \frac{\mu_{\mathrm{Mob}}(u)^2\,\mu_{\mathrm{Mob}}(r)}{u^{3/2}\,r^2}\,I_{u, r}(X, M), \qquad I_{u, r}(X, M) := \sum_{\substack{v \ge 1 \\ \gcd(v, u r) = 1}} \frac{\mu_{\mathrm{Mob}}(v)}{\sqrt{v}}\,W_{\log}\!\left(\frac{X}{u v}\right)\,\eta\!\left(\frac{M}{r^2 u^2 v}\right).$$

*Proof.* By Lemma 5.1 below, $|W_{\log}(Y)| \le C_{\log}\min(Y^{5/2}, Y^{-5/2})$, while $|\eta| \le \log 2$. Hence $\sum_{u, r, v \ge 1} \frac{1}{u^{3/2} r^2 \sqrt{v}} |W_{\log}(X/(uv))| |\eta(M/(r^2 u^2 v))| \le (\log 2)\zeta(2) C_{\log}\sum_{u, v \ge 1} u^{-3/2} v^{-1/2}\min((X/(uv))^{5/2}, (uv/X)^{5/2}) < \infty$ (for $uv > X$, the summand is $X^{5/2} u^{-4} v^{-3}$), justifying Fubini reordering unconditionally for every fixed $X, M > 0$. $\blacksquare$

---

## 3. Fixed-Scale Limit $B(X)$, Invertible Euler Product $A(s)$, and Bidirectional Equivalence with $W(X)$ (Page 7)

### 3.1 Fixed-Scale Limit $M \to \infty$

Define the multiplicative arithmetic function
$$a(n) := \prod_{p \mid n}\frac{1}{p + 1} \qquad \bigl(a(1) = 1,\;\; a(p^k) = \frac{1}{p + 1} \text{ for all primes } p \text{ and integers } k \ge 1\bigr).$$

**Theorem 3.1 (Unconditional Fixed-Scale Limits of $L(d, M, X)$ and $B_M(X)$).**
For every fixed integer $d \ge 1$ and positive scale $X > 0$:
1. $\displaystyle \lim_{M \to \infty} L(d, M, X) = c\sum_{b = 1}^\infty \mu_{\mathrm{Mob}}(b)\left(\prod_{p \mid b}\frac{p}{p + 1}\right)\Theta_{db}(X) = \frac{2 c}{\sqrt{X}}\sum_{n = 1}^\infty a(n)\,f\!\left(\frac{d n}{X}\right).$
2. Summing against $\frac{1}{2}\Lambda(d)$ ($d \ge 2$) yields unconditionally for every fixed $X > 0$:
   $$B(X) := \lim_{M \to \infty} B_M(X) = c\sum_{b = 1}^\infty \frac{\mu_{\mathrm{Mob}}(b)}{\sqrt{b}}\left(\prod_{p \mid b}\frac{p}{p + 1}\right) W_{\log}\!\left(\frac{X}{b}\right) = c\sum_{n = 1}^\infty \frac{a(n)}{\sqrt{n}}\,W\!\left(\frac{X}{n}\right).$$

*Proof.*
1. By Theorem 2.2(3), for every squarefree $b \ge 1$ and $M \ge 1$, $|D_b(M/b)| \le c + (2\log 2)\sigma_{-1/2}(b)\sqrt{b/M}$ and $D_b(M/b) \to c\prod_{p\mid b}\frac{p}{p+1}$ as $M \to \infty$. Since $|f(t)| \le C_h |t|^{-3}$ for $|t| \ge 1$ (see Lemma 3.2(3) below), $|\Theta_{db}(X)| \ll_{d, X} b^{-3}$ for $b > X/d$, so $\sum_{b \ge 1}\sigma_{-1/2}(b)\sqrt{b}\,|\Theta_{db}(X)| < \infty$. Dominated convergence justifies passing $M \to \infty$ term-by-term inside Theorem 1.2(1). Expanding $\Theta_{db}(X) = \frac{2}{\sqrt{X}}\sum_{r \ge 1} f(dbr/X)$ (absolutely convergent since $\sum_{b, r \ge 1} (br)^{-3} < \infty$) and regrouping by $n = b r$ gives
   $$\sum_{b \mid n} \mu_{\mathrm{Mob}}(b)\prod_{p \mid b}\frac{p}{p + 1} = \prod_{p \mid n}\left(1 - \frac{p}{p + 1}\right) = \prod_{p \mid n}\frac{1}{p + 1} = a(n).$$
2. For $B_M(X) = \sum_{b \ge 1}\frac{\mu_{\mathrm{Mob}}(b)}{\sqrt{b}} W_{\log}(X/b) D_b(M/b)$, Theorem 5.2 below gives $|B_M(X) - B(X)| \le 12.40\,X/\sqrt{M} \to 0$ as $M \to \infty$ at fixed $X > 0$, directly justifying the first expression for $B(X)$. Expanding $W_{\log}(X/b)$ or summing (1) against $\frac{1}{2}\Lambda(d)$ (absolutely convergent at fixed $X > 0$, since $\sum_{d \ge 2, n \ge 1} \Lambda(d) a(n) |f(dn/X)| < \infty$) yields
   $$B(X) = \frac{c}{\sqrt{X}}\sum_{n = 1}^\infty a(n)\sum_{d \ge 2}\Lambda(d)\,f\!\left(\frac{d n}{X}\right) = c\sum_{n = 1}^\infty \frac{a(n)}{\sqrt{n}}\left(\frac{1}{\sqrt{X/n}}\sum_{d \ge 2}\Lambda(d)\,f\!\left(\frac{d}{X/n}\right)\right) = c\sum_{n = 1}^\infty \frac{a(n)}{\sqrt{n}}\,W\!\left(\frac{X}{n}\right). \quad \blacksquare$$

### 3.2 Exact Euler Product $A(s)$, Dirichlet Inverse $b = a^{-1}$, and Bidirectional Boundedness Equivalence

**Theorem 3.2 (Invertibility of $A(s)$ on $\operatorname{Re}(s) > 0$ and Bidirectional Equivalence $W \leftrightarrow B$).**
1. **Euler Product & Zero-Freeness of $A(s)$**: For every $s \in \mathbb{C}$ with $\operatorname{Re}(s) > 0$, the Dirichlet series $A(s) := \sum_{n = 1}^\infty a(n)\,n^{-s}$ converges **absolutely** and satisfies
   $$A(s) = \prod_p \left(1 + \frac{1}{p + 1}\sum_{k = 1}^\infty p^{-ks}\right) = \prod_p \frac{1 - \frac{p}{p + 1}\,p^{-s}}{1 - p^{-s}} = \prod_p \left(1 + \frac{1}{(p + 1)(p^s - 1)}\right).$$
   In particular, $A(s)$ is **holomorphic and strictly nonvanishing throughout the entire half-plane $\operatorname{Re}(s) > 0$** (since $|1 - \frac{p}{p+1}p^{-s}| \ge 1 - \frac{p}{p+1}p^{-\operatorname{Re}(s)} > 0$ for every prime $p$ and $\sum_p \frac{1}{(p+1)|p^s - 1|} < \infty$).
2. **Exact Dirichlet Inverse $b = a^{-1}$**: Define the multiplicative function $b : \mathbb{Z}_{\ge 1} \to \mathbb{Q}$ by
   $$b(1) = 1, \qquad b(p^k) := -\frac{1}{p + 1}\left(\frac{p}{p + 1}\right)^{k - 1} \qquad (\text{prime } p,\;\; k \ge 1).$$
   Then $(a * b)(n) = \delta_1(n)$ for all $n \ge 1$, and for **every** $\operatorname{Re}(s) > 0$:
   $$A(s)^{-1} = \sum_{n = 1}^\infty b(n)\,n^{-s} = \prod_p \frac{1 - p^{-s}}{1 - \frac{p}{p + 1}\,p^{-s}}, \qquad \sum_{n = 1}^\infty |b(n)|\,n^{-\sigma} = \prod_p \left(1 + \frac{1}{(p + 1)p^\sigma - p}\right) < \infty \quad (\forall \sigma > 0).$$
   At $\sigma = 1/2$, zeta-accelerated Euler evaluation (factoring out $\zeta(3/2)\zeta(2)$, leaving an $O(p^{-3})$ prime tail) yields certified 256-bit Arb enclosures (`section_6.dirichlet_inverse_and_euler_products`):
   - $c = \frac{24\log 2}{\tau^2} \in$ `[0.4213829566 +/- 3.61e-11]` <!-- tc-enclosure: path="section_6.dirichlet_inverse_and_euler_products.c_const_24_log2_over_tau2" -->,
   - $A(\tfrac{1}{2}) \in$ `[3.57486 +/- 2.68e-6]` <!-- tc-enclosure: path="section_6.dirichlet_inverse_and_euler_products.A_at_half" -->, $\quad c\,A(\tfrac{1}{2}) \in$ `[1.50639 +/- 6.01e-6]` <!-- tc-enclosure: path="section_6.dirichlet_inverse_and_euler_products.c_times_A_at_half" -->,
   - $\sum_{n = 1}^\infty \frac{|b(n)|}{\sqrt{n}} \in$ `[2.6201838 +/- 8.71e-8]` <!-- tc-enclosure: path="section_6.dirichlet_inverse_and_euler_products.B_abs_at_half" -->, $\quad \frac{1}{c}\sum_{n = 1}^\infty \frac{|b(n)|}{\sqrt{n}} \in$ `[6.218058 +/- 3.68e-7]` <!-- tc-enclosure: path="section_6.dirichlet_inverse_and_euler_products.inv_c_times_B_abs_at_half" -->.
3. **Unconditional Small-Scale Bounds on $0 < Y \le 1$**: For all $\alpha > 0$, $h_0(\alpha) = \frac{-648 W^3 + 58380 W^2 - 706860 W + 2027025}{512 W^4 \sqrt{\alpha + 1/\alpha}}$ with $W := (\alpha + 1/\alpha)^2 \ge 4$ obeys
   $$|h_0(\alpha)| \le \frac{5830017}{32768}\left(\alpha + \frac{1}{\alpha}\right)^{-5/2} \quad (\forall \alpha > 0), \qquad |h_0(\alpha)| \le \frac{2842743}{40000}\left(\alpha + \frac{1}{\alpha}\right)^{-5/2} < 71.07\,\alpha^{-5/2} \quad (\forall \alpha \ge 2).$$
   Consequently, for every $0 < Y \le 1$ (so $k/Y \ge 2$ for all $k \ge 2$), unconditionally:
   $$|W(Y)| \le C_W\,Y^{5/2}, \qquad |B(Y)| \le c\,A(3)\,C_W\,Y^{5/2}, \qquad C_W := \frac{2842743}{40000}\left(-\frac{\zeta'(3)}{\zeta(3)}\right) < 11.72, \quad A(3) = 1.05962980\ldots$$
4. **Exact Inversion Formula and Bidirectional Boundedness Equivalence**: For every fixed $X > 0$,
   $$W(X) = \frac{1}{c}\sum_{n = 1}^\infty \frac{b(n)}{\sqrt{n}}\,B\!\left(\frac{X}{n}\right)$$
   holds unconditionally with absolute convergence, and
   $$\sup_{X \ge 1} |W(X)| < \infty \iff \sup_{X > 0} |W(X)| < \infty \iff \sup_{X > 0} |B(X)| < \infty \iff \sup_{X \ge 1} |B(X)| < \infty.$$

*Proof.*
1. For each prime $p$ and $\sigma = \operatorname{Re}(s) > 0$, $\sum_{k=1}^\infty a(p^k) p^{-ks} = \frac{1}{p+1}\frac{p^{-s}}{1 - p^{-s}}$, so the local factor is $1 + \frac{p^{-s}}{(p+1)(1 - p^{-s})} = \frac{1 - \frac{p}{p+1}p^{-s}}{1 - p^{-s}} = 1 + \frac{1}{(p+1)(p^s - 1)}$. Since $(p+1)|p^s - 1| \ge p(p^\sigma - 1) \gg_\sigma p^{1 + \sigma}$ (for $p \ge 2$, $p^\sigma - 1 \ge (2^\sigma - 1)$ or for large $p$, $p^\sigma - 1 \ge \frac{1}{2}p^\sigma$), $\sum_p \frac{1}{(p+1)|p^s - 1|} < \infty$, establishing absolute convergence, holomorphy, and nonvanishing on all of $\operatorname{Re}(s) > 0$.
2. On each prime $p$, the reciprocal local factor is
   $$\frac{1 - p^{-s}}{1 - \frac{p}{p+1}p^{-s}} = 1 - \frac{\frac{1}{p+1}p^{-s}}{1 - \frac{p}{p+1}p^{-s}} = 1 - \sum_{k=1}^\infty \frac{1}{p+1}\left(\frac{p}{p+1}\right)^{k-1} p^{-ks} = 1 + \sum_{k=1}^\infty b(p^k) p^{-ks},$$
   which proves $a * b = \delta_1$ on prime powers and hence on all $n \ge 1$ by multiplicativity. For $\sigma > 0$, summing $|b(p^k)| p^{-k\sigma}$ gives $\frac{1}{(p+1)p^\sigma - p} \sim p^{-(1 + \sigma)}$, so the Euler product $\sum_{n \ge 1}|b(n)| n^{-\sigma}$ converges absolutely for every $\sigma > 0$.
3. For $\alpha \ge 2$, $W = (\alpha + 1/\alpha)^2 \ge 25/4$, so by the triangle inequality $512 (\alpha + 1/\alpha)^{5/2} |h_0(\alpha)| \le 648 + \frac{58380}{25/4} + \frac{706860}{(25/4)^2} + \frac{2027025}{(25/4)^3} = \frac{2842743 \cdot 512}{40000}$ (and with $W \ge 4$ for all $\alpha > 0$, the exact bound is $\frac{5830017}{32768}$). Plugging into $W(Y) = \sum_{k \ge 2}\frac{\Lambda(k)}{\sqrt{k}} h_0(k/Y)$ for $0 < Y \le 1$ yields $|W(Y)| \le \frac{2842743}{40000} Y^{5/2}\sum_{k \ge 2}\frac{\Lambda(k)}{k^3} = C_W Y^{5/2}$, and inserting into $B(Y) = c\sum_{n \ge 1}\frac{a(n)}{\sqrt{n}} W(Y/n)$ yields $|B(Y)| \le c C_W Y^{5/2}\sum_{n \ge 1} a(n) n^{-3} = c A(3) C_W Y^{5/2}$.
4. At any fixed $X > 0$, $|W(X/k)| \ll_X k^{-5/2}$ for $k > X$, so $\sum_{m, n \ge 1} \frac{|b(n)| a(m)}{\sqrt{m n}} |W(X/(mn))| < \infty$ unconditionally (splitting $mn \le X$, a finite set, and $mn > X$, bounded by $C_W X^{5/2}\sum_{m, n \ge 1} |b(n)| a(m) (mn)^{-3} < \infty$). Fubini regrouping by $k = mn$ gives $\frac{1}{c}\sum_{n \ge 1}\frac{b(n)}{\sqrt{n}} B(X/n) = \sum_{k \ge 1}\frac{(b * a)(k)}{\sqrt{k}} W(X/k) = W(X)$. Finally, by (3), $\sup_{X \ge 1} |W(X)| < \infty \iff \sup_{X > 0} |W(X)| < \infty$ and $\sup_{X \ge 1} |B(X)| < \infty \iff \sup_{X > 0} |B(X)| < \infty$; applying the $L^1$-weighted convolutions with $c A(1/2) < \infty$ and $\frac{1}{c}\sum_{n \ge 1}|b(n)|/\sqrt{n} < \infty$ completes the bidirectional equivalence. $\blacksquare$

*(Exact rational check: $(a * b)(n) = \delta_1(n)$ verified in exact rational arithmetic across `n = 1..199` `SEEN` and `n = 200..320` `FRESH_UNSEEN` in `section_6.dirichlet_inverse_and_euler_products`, and machine-proved for all $n \ge 1$ in Lean 4.)*

#### Certified 256-Bit Arb Bidirectional $B(X) \leftrightarrow W(X)$ Overlaps (`FRESH_UNSEEN`)

Across all `6/6` preregistered `FRESH_UNSEEN` scales (`section_6.bidirectional_B_W_equivalence`, $N = 1200$ convolution terms with explicit analytic tails), both forward $B(X) = c\sum_{n \ge 1}\frac{a(n)}{\sqrt{n}}W(X/n)$ and inverse $W(X) = \frac{1}{c}\sum_{n \ge 1}\frac{b(n)}{\sqrt{n}}B(X/n)$ strictly overlap direct Mellin-strip evaluations:

| Regime | $X$ | Direct $B(X)$ (Mellin) | Forward $c\sum \frac{a(n)}{\sqrt{n}}W(X/n)$ | Direct $W(X)$ (Mellin) | Inverse $\frac{1}{c}\sum \frac{b(n)}{\sqrt{n}}B(X/n)$ | Both Overlap |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `FRESH_UNSEEN` | `3/2` | `[-0.0257835347812 +/- 4.78e-14]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[0].B_mellin" --> | `[-0.025784 +/- 5.50e-7]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[0].B_from_W_series" --> | `[-0.07158120331 +/- 1.00e-12]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[0].W_mellin" --> | `[-0.071581 +/- 4.15e-7]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[0].W_from_B_series" --> | `True` |
| `FRESH_UNSEEN` | `3` | `[0.0086339020458 +/- 7.70e-14]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[1].B_mellin" --> | `[0.008634 +/- 5.73e-7]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[1].B_from_W_series" --> | `[0.03655546786 +/- 1.20e-12]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[1].W_mellin" --> | `[0.03656 +/- 5.73e-6]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[1].W_from_B_series" --> | `True` |
| `FRESH_UNSEEN` | `7/2` | `[-0.0008737393893 +/- 5.07e-14]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[2].B_mellin" --> | `[-0.000874 +/- 9.63e-7]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[2].B_from_W_series" --> | `[0.003530927331 +/- 7.80e-14]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[2].W_mellin" --> | `[0.00353 +/- 2.69e-6]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[2].W_from_B_series" --> | `True` |
| `FRESH_UNSEEN` | `7` | `[0.000349929278 +/- 5.55e-13]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[3].B_mellin" --> | `[0.00035 +/- 4.02e-6]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[3].B_from_W_series" --> | `[-0.007821627627 +/- 4.40e-13]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[3].W_mellin" --> | `[-0.0078 +/- 3.16e-5]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[3].W_from_B_series" --> | `True` |
| `FRESH_UNSEEN` | `11` | `[-0.003171203006 +/- 4.55e-13]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[4].B_mellin" --> | `[-0.0032 +/- 4.11e-5]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[4].B_from_W_series" --> | `[-0.0003956261411 +/- 2.10e-14]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[4].W_mellin" --> | `[-0.0004 +/- 3.52e-5]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[4].W_from_B_series" --> | `True` |
| `FRESH_UNSEEN` | `15` | `[0.001505750317 +/- 6.45e-13]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[5].B_mellin" --> | `[0.0015 +/- 3.25e-5]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[5].B_from_W_series" --> | `[-0.0006150125629 +/- 2.72e-14]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[5].W_mellin" --> | `[-0.0006 +/- 8.19e-5]` <!-- tc-enclosure: path="section_6.bidirectional_B_W_equivalence.rows[5].W_from_B_series" --> | `True` |

---

## 4. Exact Mellin Transforms and Pole-Transfer Diagnostic ($B_M$ vs. $B$, Page 7)

Recall from [`TC_066R_LIMIT_SURVIVAL_MONODROMY_AND_DENOMINATOR_BAND.md`](./TC_066R_LIMIT_SURVIVAL_MONODROMY_AND_DENOMINATOR_BAND.md) Theorem 3.2 the exact closed-form Mellin kernel
$$J(s) := \int_0^\infty f(\alpha)\,\alpha^{-s}\,d\alpha = \int_0^\infty h_0(\alpha)\,\alpha^{s - 1/2}\,\frac{d\alpha}{\alpha} = H_0\!\left(s - \tfrac{1}{2}\right) = \frac{1}{256\sqrt{\tau/2}}\,s^3(1 - s)^3\,\Gamma\!\left(1 + \frac{s}{2}\right)\Gamma\!\left(1 + \frac{1 - s}{2}\right),$$
which is holomorphic on $-2 < \operatorname{Re}(s) < 3$, obeys $J(1 - s) = J(s)$, has **triple zeros at $s = 0$ and $s = 1$**, is **strictly nonvanishing throughout $0 < \operatorname{Re}(s) < 1$**, and satisfies exponential vertical decay $|J(\sigma + i y)| \ll_\sigma (1 + |y|)^{15/2} e^{-\frac{\tau}{4}|y|}$. For any function $\Phi(X)$ on $(0, \infty)$, define its normalized scale-Mellin transform $\mathcal{M}_X[\Phi](s - \tfrac{1}{2}) := \int_0^\infty \Phi(X)\,X^{-(s - 1/2)}\,\frac{dX}{X}$.

### 4.1 Exact Mellin Pole Contrast: Zero Nontrivial-Zero Poles in $B_M$ vs. Complete Restoration in $B$

**Theorem 4.1 (Finite-$M$ Pole Absence vs. Limit Pole Restoration).**
1. **Mellin Transform of $W_{\log}$**: On $1 < \operatorname{Re}(s) < 3$, $\mathcal{M}_X[W_{\log}](s - \tfrac{1}{2}) = (-\zeta'(s))\,J(s)$, which continues **holomorphically** to the entire strip $-2 < \operatorname{Re}(s) < 3$ (the double pole of $-\zeta'(s)$ at $s = 1$ is cancelled by the triple zero $(1 - s)^3$ of $J(s)$, leaving a simple zero at $s = 1$).
2. **Mellin Transform of $B_M$ (Zero Nontrivial-Zero Poles)**: For every fixed $M \ge 1$ and $1 < \operatorname{Re}(s) < 3$,
   $$\mathcal{M}_X[B_M](s - \tfrac{1}{2}) = (-\zeta'(s))\,P_M(s)\,J(s), \qquad P_M(s) := \sum_{1 \le b \le M} \frac{\mu_{\mathrm{Mob}}(b)}{b^s}\,D_b\!\left(\frac{M}{b}\right) = \sum_{M/2 < m \le M} \frac{\mu_{\mathrm{Mob}}(m)^2}{m}\prod_{p \mid m}\bigl(1 - p^{1 - s}\bigr).$$
   Because $P_M(s)$ is a finite Dirichlet polynomial (hence **entire**), $\mathcal{M}_X[B_M](s - \tfrac{1}{2})$ continues **holomorphically throughout $-2 < \operatorname{Re}(s) < 3$** and has **ZERO poles at every nontrivial zero $\rho$ of $\zeta(s)$**!
3. **Mellin Transform of $B$ (Complete Pole Restoration)**: On $1 < \operatorname{Re}(s) < 3$,
   $$\mathcal{M}_X[B](s - \tfrac{1}{2}) = (-\zeta'(s))\,P_\infty(s)\,J(s) = c\,A(s)\left(-\frac{\zeta'(s)}{\zeta(s)}\right) J(s), \qquad P_\infty(s) := c\prod_p\left(1 - \frac{p}{p + 1}\,p^{-s}\right) = \frac{c\,A(s)}{\zeta(s)}.$$
   By Theorem 3.2(1) and Theorem 3.2 of the main review, $A(s)$ is holomorphic and nonvanishing on $\operatorname{Re}(s) > 0$, while $J(s)$ is holomorphic on $-2 < \operatorname{Re}(s) < 3$, vanishes to order $3$ at $s = 1$ (cancelling the simple pole of $-\zeta'/\zeta$ at $s = 1$), and is nonvanishing on $0 < \operatorname{Re}(s) < 1$. Therefore $\mathcal{M}_X[B](s - \tfrac{1}{2})$ continues meromorphically to $0 < \operatorname{Re}(s) < 3$ with poles **precisely at the nontrivial zeros $\rho$ of $\zeta(s)$**; every nontrivial zero $\rho$ of arbitrary multiplicity $m_\rho \ge 1$ produces a **simple pole** with exact nonzero residue
   $$\operatorname{Res}_{s = \rho}\mathcal{M}_X[B](s - \tfrac{1}{2}) = -c\,m_\rho\,A(\rho)\,J(\rho) = -c\,m_\rho\,A(\rho)\,H_0\!\left(\rho - \tfrac{1}{2}\right) \ne 0.$$

*Proof.*
1. For $1 < \operatorname{Re}(s) < 3$, $\sum_{k \ge 2}\frac{\log k}{\sqrt{k}}\int_0^\infty |h_0(k/X)| X^{-(\operatorname{Re}(s) - 1/2)}\frac{dX}{X} = (-\zeta'(\operatorname{Re}(s)))\int_0^\infty |h_0(\alpha)|\alpha^{\operatorname{Re}(s) - 1/2}\frac{d\alpha}{\alpha} < \infty$; setting $\alpha = k/X$ yields $(-\zeta'(s)) J(s)$.
2. By Theorem 1.2(3), scaling $Y = X/b$ gives $\mathcal{M}_X[b^{-1/2} W_{\log}(\cdot/b)](s - \tfrac{1}{2}) = b^{-s}\mathcal{M}_Y[W_{\log}](s - \tfrac{1}{2})$, producing $P_M(s) = \sum_{b \le M}\mu_{\mathrm{Mob}}(b) b^{-s} D_b(M/b)$. Setting $m = b e$ gives $\sum_{M/2 < m \le M}\frac{\mu_{\mathrm{Mob}}(m)^2}{m}\sum_{b \mid m}\mu_{\mathrm{Mob}}(b) b^{1 - s} = \sum_{M/2 < m \le M}\frac{\mu_{\mathrm{Mob}}(m)^2}{m}\prod_{p \mid m}(1 - p^{1 - s})$.
3. Directly from $B(X) = c\sum_{n \ge 1}\frac{a(n)}{\sqrt{n}} W(X/n)$ and $\mathcal{M}_X[W](s - \tfrac{1}{2}) = (-\zeta'(s)/\zeta(s)) J(s)$ on $1 < \operatorname{Re}(s) < 3$. Near a zero $\rho$ of multiplicity $m_\rho \ge 1$, $-\zeta'(s)/\zeta(s) = -m_\rho/(s - \rho) + O(1)$, giving exact residue $-c m_\rho A(\rho) J(\rho) \ne 0$. $\blacksquare$

*(Strategic implication: Just as in `TC-066` §5.3, passing from finite $M$ to $M \to \infty$ is the exact mechanism that converts the pole-free Dirichlet polynomial $P_M(s)$ into $P_\infty(s) = c A(s)/\zeta(s)$ and restores every nontrivial-zero pole!)*

#### Certified 256-Bit Arb 3-Way $B_M(X)$ Collapse and Nonzero Mellin Pole Residues (`FRESH_UNSEEN`)

In `section_6.W_log_asymptotics_and_B_M_collapse`, all `4/4` preregistered `FRESH_UNSEEN` $(X, M)$ pairs certify 3-way overlap across direct $\frac{1}{2}\sum_{d \ge 2}\Lambda(d)L(d,M,X)$, $W_{\log}$-collapsed $\sum_{b \le M}\frac{\mu_{\mathrm{Mob}}(b)}{\sqrt{b}}W_{\log}(X/b)D_b(M/b)$, and regrouped $m$-divisor sums:

| Regime | $(X, M)$ | Direct $\frac{1}{2}\sum\Lambda(d)L(d,M,X)$ | Collapsed $\sum_{b \le M}\frac{\mu_{\mathrm{Mob}}(b)}{\sqrt{b}}W_{\log}(X/b)D_b(M/b)$ | Regrouped $\sum_{M/2 < m \le M}\frac{\mu_{\mathrm{Mob}}(m)^2}{m}\sum_{b\mid m}\cdots$ | 3-Way Overlap |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `FRESH_UNSEEN` | `(3, 10)` | `[+/- 0.0299]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.B_M_3way_collapse_rows[0].B_M_way1_direct_Lambda_L" --> | `[0.02154172353 +/- 2.06e-12]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.B_M_3way_collapse_rows[0].B_M_way2_W_log_D_b" --> | `[0.02154172353 +/- 2.06e-12]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.B_M_3way_collapse_rows[0].B_M_way3_regrouped_m" --> | `True` |
| `FRESH_UNSEEN` | `(5, 14)` | `[+/- 0.0112]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.B_M_3way_collapse_rows[1].B_M_way1_direct_Lambda_L" --> | `[-0.002073083824 +/- 8.07e-14]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.B_M_3way_collapse_rows[1].B_M_way2_W_log_D_b" --> | `[-0.002073083824 +/- 8.07e-14]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.B_M_3way_collapse_rows[1].B_M_way3_regrouped_m" --> | `True` |
| `FRESH_UNSEEN` | `(7, 18)` | `[+/- 0.0565]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.B_M_3way_collapse_rows[2].B_M_way1_direct_Lambda_L" --> | `[0.03188831467 +/- 4.55e-12]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.B_M_3way_collapse_rows[2].B_M_way2_W_log_D_b" --> | `[0.03188831467 +/- 4.55e-12]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.B_M_3way_collapse_rows[2].B_M_way3_regrouped_m" --> | `True` |
| `FRESH_UNSEEN` | `(9, 22)` | `[+/- 0.0532]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.B_M_3way_collapse_rows[3].B_M_way1_direct_Lambda_L" --> | `[0.02276943899 +/- 3.67e-12]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.B_M_3way_collapse_rows[3].B_M_way2_W_log_D_b" --> | `[0.02276943899 +/- 3.67e-12]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.B_M_3way_collapse_rows[3].B_M_way3_regrouped_m" --> | `True` |

Likewise, `3/3` Mellin pole-transfer evaluations (`section_6.W_log_asymptotics_and_B_M_collapse.mellin_pole_transfer_rows`) certify strictly nonzero limit residues $\lvert\operatorname{Res}_{s = \rho_k}\mathcal{M}_X[B](s - \tfrac{1}{2})\rvert = c\,\lvert A(\rho_k)\,J(\rho_k)\rvert > 0$ at the first three critical-line zeros:
- $\rho_1$: `[0.00014 +/- 3.57e-6]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.mellin_pole_transfer_rows[0].abs_B_residue" --> (`strictly_nonzero = True`),
- $\rho_2$: `[6e-8 +/- 3.04e-9]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.mellin_pole_transfer_rows[1].abs_B_residue" --> (`strictly_nonzero = True`),
- $\rho_3$: `[4e-10 +/- 1.65e-11]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.mellin_pole_transfer_rows[2].abs_B_residue" --> (`strictly_nonzero = True`).

### 4.2 Exact Two-Variable Mellin Factorization of $B_M(X) - B(X)$ and Contour-Pinch Diagnostic

Taking the $M$-Mellin transform of $P_M(s)$ (for $\operatorname{Re}(w) > \max(1, 2 - \operatorname{Re}(s))$ and $s_2 := w - 1$, noting $M/2 < m \le M \iff m \le M < 2m$ and $\int_m^{2m} M^{-w}\,dM = \frac{1 - 2^{1 - w}}{w - 1} m^{1 - w}$) yields the exact Dirichlet series and Euler-product factorization:

**Proposition 4.2 (Exact Double-Mellin Euler Factorization).**
Define $g_s(m) := \mu_{\mathrm{Mob}}(m)^2 \prod_{p \mid m}(1 - p^{1 - s})$ and $F_s(w) := \sum_{m = 1}^\infty g_s(m)\,m^{-w}$.
1. For $\operatorname{Re}(w) > \max(1, 2 - \operatorname{Re}(s))$,
   $$\int_0^\infty P_M(s)\,M^{-(w - 1)}\,\frac{dM}{M} = \frac{1 - 2^{1 - w}}{w - 1}\,F_s(w), \qquad F_s(w) = \prod_p \bigl(1 + p^{-w} - p^{1 - s - w}\bigr) = \frac{\zeta(w)\,\zeta(s + 2w - 1)}{\zeta(s + w - 1)\,\zeta(2w)}\,E_2(s, w),$$
   where the local factor $E_{2, p}(s, w)$ (writing $X_w := p^{-w}$, $X_s := p^{1 - s - w}$) satisfies the exact identity
   $$E_{2, p}(s, w) - 1 = \frac{-X_s X_w (X_s - X_w)}{(X_s - 1)(X_w + 1)}.$$
2. Passing to the ratio coordinates $(X, T)$ with $M = X T$, $E(X, T) := B_{XT}(X) - B(X)$, and dual Mellin variables $(s_1, s_2)$ related by $s = \tfrac{1}{2} + s_1 - s_2$ and $w = 1 + s_2$ (so $s + w - 1 = \tfrac{1}{2} + s_1$ is **independent of $s_2$**, and $2w = 2 + 2s_2$ is **independent of $s_1$**!), the double Mellin transform on the convergence strip $\mathcal{D}_0 := \{\operatorname{Re}(s_1) > \tfrac{1}{2},\; -\tfrac{1}{2} < \operatorname{Re}(s_2) < 0,\; \operatorname{Re}(s_1 - s_2) < \tfrac{5}{2}\}$ equals identically:
   $$\widetilde{E}(s_1, s_2) = \Bigl(-\zeta'\!\bigl(\tfrac{1}{2} + s_1 - s_2\bigr)\Bigr)\,J\!\bigl(\tfrac{1}{2} + s_1 - s_2\bigr)\,\frac{1 - 2^{-s_2}}{s_2}\,\frac{\zeta(1 + s_2)}{\zeta(2 + 2 s_2)}\,\frac{\zeta(\frac{3}{2} + s_1 + s_2)}{\zeta(\frac{1}{2} + s_1)}\,E_2\!\bigl(\tfrac{1}{2} + s_1 - s_2,\; 1 + s_2\bigr).$$

*Diagnostic Remark on Contour Pinching along the 1D Curve $M = X^{1 + \theta}$ ($\theta = 1/4$)*:
Along $T = X^\theta$, the formal 1D Mellin transform in $X$ is $I(u) = \frac{1}{\tau i}\int_{(\sigma_2)} \widetilde{E}(u - \theta s_2,\; s_2)\,ds_2$ (with $\sigma_2 \in (-\frac{1}{2}, 0)$). Relative to the vertical contour $\operatorname{Re}(s_2) = \sigma_2$:
- Poles strictly on the **LEFT** of $\sigma_2$: $P_{\mathrm{L1}} : s_2 = -1 + \frac{\rho_0}{2}$ (from $1/\zeta(2 + 2s_2)$) and $P_{\mathrm{L2}} : s_2 = -\frac{u + 1/2}{1 - \theta}$ (from $\zeta(\frac{3}{2} + s_1 + s_2)$). Because $P_{\mathrm{L1}}$ and $P_{\mathrm{L2}}$ lie on the **same side** of the contour, their collision at $u = \frac{1}{4} - \frac{3\rho_0}{8}$ (which would formally yield $+1/16$ under RH!) does **not** pinch the contour and produces **no** singularity in $I(u)$.
- Poles strictly on the **RIGHT** of $\sigma_2$ (for $\operatorname{Re}(u) > \frac{1}{2}$): $P_{\mathrm{R0}} : s_2 = 0$ and $P_{\mathrm{R1}} : s_2 = \frac{u + 1/2 - \rho_1}{\theta}$ (from $1/\zeta(\frac{1}{2} + u - \theta s_2)$).
- Opposite-side contour pinches occur at $P_{\mathrm{L1}} = P_{\mathrm{R1}}$, giving $u = \rho_1 - \frac{1}{2} - \theta(1 - \frac{\rho_0}{2})$ (real part $\frac{9\Theta}{8} - \frac{3}{4}$ at $\theta = 1/4, \beta_0 = \beta_1 = \Theta$: **$+\frac{3}{8}$ at $\Theta = 1$**, **$-\frac{3}{16}$ at $\Theta = \frac{1}{2}$**), and at $P_{\mathrm{L2}} = P_{\mathrm{R1}}$, giving $u = (1 - \theta)\rho_1 - \frac{1}{2}$ (real part $\frac{3\Theta}{4} - \frac{1}{2}$ at $\theta = 1/4$: **$+\frac{1}{4}$ at $\Theta = 1$**, **$-\frac{1}{8}$ at $\Theta = \frac{1}{2}$**). Notice how the empirical log-log slope `-0.156` in §5.5 sits squarely between $-1/8 = -0.125$ and $-3/16 = -0.1875$, while the un-pinched sharp $M$-cutoff ridge along $\operatorname{Im}(u) \approx \frac{5}{4}\operatorname{Im}(s_2)$ prevents elementary contour shifting alone from closing the gap unconditionally. Below we replace this heuristic by **four completely rigorous theorems** (Theorems 5.2, 5.4, 5.5, and 5.6).

---

## 5. Deep Attack on the Page 7 Signed-Cutoff Exponent Test

### 5.1 Unconditional Two-Sided Decay of $W_{\log}$ and $Y W_{\log}'$

Define $\Phi(y) := \min(y^{5/2},\; y^{-5/2})$ for $y > 0$.

**Lemma 5.1 (Explicit Unconditional Bounds for $W_{\log}(Y)$ and $Y W_{\log}'(Y)$).**
There exist explicit positive constants $C_{\log} < 1.283$ and $C_{\log}' < 8.010$ such that for **every** $Y > 0$:
$$|W_{\log}(Y)| \le C_{\log}\,\Phi(Y), \qquad |Y W_{\log}'(Y)| \le C_{\log}'\,\Phi(Y),$$
with exact unconditional asymptotics
$$\lim_{Y \to \infty} Y^{5/2} W_{\log}(Y) = -\frac{81\,\zeta(3)}{64\,\tau^2} = -0.03853633\ldots, \qquad \lim_{Y \to 0^+} Y^{-5/2} W_{\log}(Y) = \frac{81\,\zeta'(3)}{64} = -0.25075353\ldots$$

*Proof.*
By Theorem 4.1(1) and Mellin inversion on $\operatorname{Re}(s) = \frac{3}{2}$, $W_{\log}(Y) = \frac{1}{\tau i}\int_{(3/2)} (-\zeta'(s)) J(s) Y^{s - 1/2}\,ds$. The integrand is holomorphic on $-2 < \operatorname{Re}(s) < 3$ and has simple poles at $s = -2$ (from $\Gamma(s/2)$ in $J(s)$, with $\operatorname{Res}_{s = -2} J(s) = -\frac{81}{64}$ and $-\zeta'(-2) = \frac{\zeta(3)}{\tau^2}$) and at $s = 3$ (from $\Gamma((1-s)/2)$ in $J(s)$, with $\operatorname{Res}_{s = 3} J(s) = +\frac{81}{64}$), with no poles on $\operatorname{Re}(s) = -3$ or $\operatorname{Re}(s) = 4$. Because $|J(\sigma + iy)|$ decays like $e^{-\frac{\tau}{4}|y|}$ while $|\zeta'(\sigma + iy)|$ grows at most polynomially in $|y|$:
- Shifting left to $\operatorname{Re}(s) = -3$ (for $Y \ge 1$) yields $W_{\log}(Y) = -\frac{81\zeta(3)}{64\tau^2} Y^{-5/2} + \frac{1}{\tau i}\int_{(-3)} (-\zeta'(s)) J(s) Y^{s - 1/2}\,ds$, whence
  $$Y^{5/2} |W_{\log}(Y)| \le \frac{81\zeta(3)}{64\tau^2} + \frac{1}{\tau}\int_{-\infty}^\infty |\zeta'(-3 + iy)\,J(-3 + iy)|\,dy = 0.03853633\ldots + 1.2444444\ldots = 1.2829807\ldots < 1.283.$$
- Shifting right to $\operatorname{Re}(s) = 4$ (for $0 < Y \le 1$, picking up minus the residue at $s = 3$) yields $W_{\log}(Y) = \frac{81\zeta'(3)}{64} Y^{5/2} + \frac{1}{\tau i}\int_{(4)} (-\zeta'(s)) J(s) Y^{s - 1/2}\,ds$, whence
  $$Y^{-5/2} |W_{\log}(Y)| \le \frac{81|\zeta'(3)|}{64} + \frac{1}{\tau}\int_{-\infty}^\infty |\zeta'(4 + iy)\,J(4 + iy)|\,dy = 0.25075353\ldots + 0.83570187\ldots = 1.0864554\ldots < 1.087.$$
Differentiating under the integral multiplies the integrand by $(s - 1/2)$ and gives $Y^{5/2}|Y W_{\log}'(Y)| \le 8.00983\ldots$ ($Y \ge 1$) and $Y^{-5/2}|Y W_{\log}'(Y)| \le 3.89418\ldots$ ($0 < Y \le 1$). (The $|y| > 40$ tails are $< 10^{-14}$ since $|\zeta'(-3 + 40i) J(-3 + 40i)| \approx 3.18 \times 10^{-15}$; empirically $\sup_{Y > 0} \max(Y^{5/2}, Y^{-5/2})|W_{\log}(Y)| \approx 0.4439$ at $Y \approx 2.1685$, and the exact asymptotic target $-\frac{81\zeta(3)}{64\tau^2}$ is certified to `[-0.03853632846 +/- 4.53e-12]` <!-- tc-enclosure: path="section_6.W_log_asymptotics_and_B_M_collapse.asymptotic_target_neg_81_64_zeta3_over_tau2" -->.) $\blacksquare$

### 5.2 Tier 1: Purely Elementary Log-Free Improvement (Zero PNT, Zero Zero-Free Region)

**Theorem 5.2 (Unconditional Elementary Elimination of $\log(eX)$).**
Without invoking the Prime Number Theorem or any zero-free region of $\zeta(s)$, for **every** $X > 0$ and **every** $M > 0$:
$$|B_M(X) - B(X)| \le \frac{16\log 2}{3}\,\zeta\!\left(\frac{3}{2}\right) C_{\log}\,\frac{X}{\sqrt{M}} < 12.40\,\frac{X}{\sqrt{M}}.$$
In particular, at $M = \lceil X^{5/4}\rceil$,
$$|B_{\lceil X^{5/4}\rceil}(X) - B(X)| \le 12.40\,X^{3/8} = O(X^{3/8}) \qquad (\forall X \ge 1),$$
strictly improving Page 7's $O(X\log(eX)/\sqrt{M}) = O(X^{3/8}\log(eX))$ unconditionally.

*Proof.*
Insert Theorem 2.2(3) (which holds uniformly for **all** $t = M/b > 0$, including $b > M$!) and Lemma 5.1 into the $W_{\log}$-collapsed difference $B_M(X) - B(X) = \sum_{b = 1}^\infty \frac{\mu_{\mathrm{Mob}}(b)}{\sqrt{b}} W_{\log}(X/b) E_b(M/b)$:
$$|B_M(X) - B(X)| \le \frac{2\log 2}{\sqrt{M}}\,C_{\log}\sum_{b = 1}^\infty \sigma_{-1/2}(b)\,\Phi\!\left(\frac{X}{b}\right).$$
Let $S_\sigma(y) := \sum_{1 \le b \le y}\sigma_{-1/2}(b)$ for $y \ge 0$. Interchanging divisors gives the exact one-line bound
$$S_\sigma(y) = \sum_{1 \le u \le y} u^{-1/2}\left\lfloor\frac{y}{u}\right\rfloor \le y\sum_{u = 1}^\infty u^{-3/2} = \zeta\!\left(\frac{3}{2}\right) y \qquad (\forall y \ge 0).$$
Splitting the $b$-sum at $b \le X$ and $b > X$:
- For $b \le X$: $\Phi(X/b) = (b/X)^{5/2} \le 1$, so $\sum_{b \le X}\sigma_{-1/2}(b)(b/X)^{5/2} \le S_\sigma(X) \le \zeta(3/2) X$.
- For $b > X$: $\Phi(X/b) = (X/b)^{5/2}$, and Stieltjes integration by parts gives
  $$\sum_{b > X}\sigma_{-1/2}(b)\,b^{-5/2} = -S_\sigma(X) X^{-5/2} + \frac{5}{2}\int_X^\infty S_\sigma(y)\,y^{-7/2}\,dy \le \frac{5}{2}\,\zeta\!\left(\frac{3}{2}\right)\int_X^\infty y^{-5/2}\,dy = \frac{5}{3}\,\zeta\!\left(\frac{3}{2}\right) X^{-3/2},$$
  so $X^{5/2}\sum_{b > X}\sigma_{-1/2}(b) b^{-5/2} \le \frac{5}{3}\zeta(3/2) X$.
Combining $1 + \frac{5}{3} = \frac{8}{3}$ gives $|B_M(X) - B(X)| \le \frac{16\log 2}{3}\zeta(3/2) C_{\log}\,\frac{X}{\sqrt{M}}$. With $\zeta(3/2) = 2.612375\ldots$ and $C_{\log} = 1.283$ (the certified upper bound on $C_{\log}$ in Lemma 5.1), the explicit Tier 1 prefactor is certified in 256-bit Arb to `[12.39043125 +/- 2.92e-10]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.tier1_prefactor_16_log2_over_3_zeta32_Clog" --> $< 12.40$. $\blacksquare$

### 5.3 Tiers 2–4: Hybrid $(u, r, v)$ Decomposition — Unconditional Vinogradov–Korobov $o(X^{3/8})$ and Conditional Zero-Free Strip / RH Bounds

We now exploit the **signs of $\mu_{\mathrm{Mob}}(v)$** inside the exact $(u, r, v)$ triple decomposition of Corollary 2.3. Let $M(x) := \sum_{1 \le n \le x}\mu_{\mathrm{Mob}}(n)$ and, for any integer $q \ge 1$, $M_q(y) := \sum_{1 \le v \le y,\; \gcd(v, q) = 1}\mu_{\mathrm{Mob}}(v)$. Define the multiplicative weight $f(q) := \prod_{p \mid q}(1 - p^{-1/2})^{-1}$.

**Lemma 5.3 (Coprime Mertens Transfer, Linear Mean of $f(q)$, and Dyadic Variation of $\eta$).**
1. **Exact Coprime Mertens Identity**: For every integer $q \ge 1$ and every real $y \ge 1$,
   $$M_q(y) = \sum_{\substack{1 \le k \le y \\ p \mid k \implies p \mid q}} M\!\left(\frac{y}{k}\right).$$
2. **Linear Mean of $f(q)$ (Zero $q^\varepsilon$ Loss)**: For every $T \ge 0$, $\sum_{1 \le q \le T}\mu_{\mathrm{Mob}}(q)^2 f(q) \le C_1 T$ where $C_1 := \prod_p\bigl(1 + \frac{1}{p(\sqrt{p} - 1)}\bigr) = 4.9478356\ldots < 5$ (zeta-accelerated evaluation). Consequently, $\sum_{r > R}\frac{\mu_{\mathrm{Mob}}(r)^2 f(r)}{r^2} \le \frac{2 C_1}{R}$ for all $R \ge 1$.
3. **Uniform Dyadic Discrete Total Variation of $\eta$**: For any integers $1 \le N_1 < N_2 \le 2 N_1$ and any constant $A > 0$, setting $\eta_v := \eta(A/v)$:
   $$\sum_{v = N_1 + 1}^{N_2 - 1} |\eta_{v + 1} - \eta_v| \le 1 + \log 4 < 2.387.$$
4. **Two Complementary Bounds on $I_{u, r}(X, M)$**:
   - **Way A (Pointwise $\eta$-decay, NO $\mu_{\mathrm{Mob}}(v)$ cancellation)**: For all $u, r \ge 1$ and $X, M > 0$,
     $$\frac{|I_{u, r}(X, M)|}{u^{3/2}\,r^2} \ll \begin{cases} \dfrac{X^{3/2}}{u M} & (u \le X), \\[6pt] \dfrac{X^{5/2}}{u^2 M} & (u > X). \end{cases}$$
   - **Way B (Discrete Abel summation in $v$)**: Suppose $|M_{ur}(y)| \le B_{ur}(y)$ for $y \ge 1$, where $y \mapsto B_{ur}(y)$ is nondecreasing. Then for every $u, r \ge 1$, $X \ge 1$, $M > 0$:
     $$|I_{u, r}(X, M)| \ll \Phi\!\left(\frac{u}{X}\right) + \sum_{j = 0}^\infty 2^{-j/2}\,\Phi\!\left(\frac{u\cdot 2^j}{X}\right)\,B_{ur}(2^{j + 1}).$$

*Proof.*
1. Compare Dirichlet series on $\operatorname{Re}(s) > 1$: $\sum_{\gcd(v, q)=1}\mu_{\mathrm{Mob}}(v) v^{-s} = \frac{1}{\zeta(s)}\prod_{p \mid q}(1 - p^{-s})^{-1} = \bigl(\sum_{n \ge 1}\mu_{\mathrm{Mob}}(n) n^{-s}\bigr)\bigl(\sum_{p \mid k \implies p \mid q} k^{-s}\bigr)$. Equating coefficients and summing up to $y$ yields the identity (verified across 250 $(q, y)$ pairs with $0$ mismatches).
2. For squarefree $q$, $f(q) = \prod_{p \mid q}\bigl(1 + \frac{1}{\sqrt{p} - 1}\bigr) = \sum_{d \mid q}\prod_{p \mid d}\frac{1}{\sqrt{p} - 1}$. Summing over $q \le T$ yields $\sum_{q \le T}\mu_{\mathrm{Mob}}(q)^2 f(q) \le \sum_{d \le T}\mu_{\mathrm{Mob}}(d)^2\bigl(\prod_{p \mid d}\frac{1}{\sqrt{p}-1}\bigr)\lfloor T/d\rfloor \le C_1 T$. Abel summation gives $\sum_{r > R}\mu_{\mathrm{Mob}}(r)^2 f(r) r^{-2} \le 2\int_R^\infty C_1 y^{-2}\,dy = 2 C_1 / R$.
3. As $v$ increases from $N_1 + 1$ to $N_2 \le 2 N_1$, $z_v := A/v$ decreases monotonically from $Z_1 := A/(N_1+1) < Z := A/N_1$ to $Z_2 := A/N_2 \ge Z/2$. For any $z' < z$, $\eta(z') - \eta(z) = \sum_{z'/2 < j \le z/2} 1/j - \sum_{z' < j \le z} 1/j$, so $|\eta(z_{v+1}) - \eta(z_v)| \le \sum_{z_{v+1}/2 < j \le z_v/2} 1/j + \sum_{z_{v+1} < j \le z_v} 1/j$. Because the intervals $(z_{v+1}, z_v]$ are pairwise disjoint inside $(Z/2, Z]$ and $(z_{v+1}/2, z_v/2]$ are pairwise disjoint inside $(Z/4, Z/2]$, summing over $v$ gives
   $$\sum_{v = N_1 + 1}^{N_2 - 1} |\eta_{v + 1} - \eta_v| \le \sum_{Z/4 < j \le Z} \frac{1}{j} \le 1 + \log 4$$
   (for $Z \ge 4$, setting $a := \lfloor Z/4\rfloor + 1 \ge 2$ and $b := \lfloor Z\rfloor$, $\sum_{j=a}^b 1/j \le \frac{1}{a} + \int_a^b du/u = \frac{1}{a} + \log(b/a) < 1 + \log 4$; for $0 < Z < 4$, $\sum_{1 \le j \le 3} 1/j = 11/6 < 1 + \log 4$).
4. *Way A*: $|\eta(M/(r^2 u^2 v))| \le (\log 2) r^2 u^2 v / M$ and $|W_{\log}(X/(uv))| \le C_{\log}\Phi(uv/X)$; setting $Y_u := X/u$, $\sum_{v \ge 1}\sqrt{v}\,\Phi(v/Y_u) \ll Y_u^{3/2}$ if $Y_u \ge 1$ and $\ll Y_u^{5/2}$ if $Y_u < 1$. Dividing by $u^{3/2} r^2$ cancels $r^2$ completely.
   *Way B*: Separate $v = 1$ (bounded by $(\log 2) C_{\log}\Phi(u/X)$) and partition $v \ge 2$ into dyadic blocks $(N_1, N_2] = (2^j, 2^{j+1}]$ ($j \ge 0$). Setting $h(v) := v^{-1/2} W_{\log}(X/(uv))$ and $g(v) := h(v)\eta_v$, discrete Abel summation on $(N_1, N_2]$ gives
   $$\left|\sum_{\substack{N_1 < v \le N_2 \\ \gcd(v, ur) = 1}} \mu_{\mathrm{Mob}}(v)\,g(v)\right| \le B_{ur}(N_2)\left(|g(N_2)| + |g(N_1 + 1)| + \sum_{v = N_1 + 1}^{N_2 - 1}|g(v + 1) - g(v)|\right).$$
   By Lemma 5.1, $\|h\|_{L^\infty([N_1, N_2])} \ll 2^{-j/2}\Phi(u 2^j/X)$ and $\sum_{v = N_1 + 1}^{N_2 - 1}|h(v+1) - h(v)| \le \int_{N_1}^{N_2}|h'(v)|\,dv \ll 2^{-j/2}\Phi(u 2^j/X)$. Writing $g(v+1) - g(v) = (h(v+1) - h(v))\eta_v + h(v+1)(\eta_{v+1} - \eta_v)$ and applying $|\eta_v| \le \log 2$ and (3) yields the stated bound. $\blacksquare$

**Theorem 5.4 (Tier 2 — Unconditional Vinogradov–Korobov PNT Improvement to $o(X^{3/8})$).**
Using **only** the classical unconditional Vinogradov–Korobov bound $|M(x)| \ll x\,\delta(x)$ ($x \ge 1$, where $\delta(x) := \exp\bigl(-c_{\mathrm{VK}}(\log(ex))^{3/5}(\log\log(e^2 x))^{-1/5}\bigr)$ is decreasing; Walfisz 1963) — with **zero** unproved hypotheses — there exists an absolute constant $c_0 > 0$ such that
$$|B_{\lceil X^{5/4}\rceil}(X) - B(X)| \ll X^{3/8}\,\exp\!\left(-c_0\,(\log X)^{3/5}(\log\log X)^{-1/5}\right) = o(X^{3/8}) \qquad (X \ge 3).$$
*(Remark: Replacing Vinogradov–Korobov by the elementary Prime Number Theorem $M(x) = o(x)$ alone already yields $|B_{\lceil X^{5/4}\rceil}(X) - B(X)| = o(X^{3/8})$ unconditionally!)*

*Proof.*
First bound $M_q(y)$ unconditionally from Lemma 5.3(1) by splitting $k \le \sqrt{y}$ and $k > \sqrt{y}$:
- For $k \le \sqrt{y}$, $y/k \ge \sqrt{y}$ gives $|M(y/k)| \ll (y/k)\delta(\sqrt{y})$, summing to $\ll y\,\delta(\sqrt{y})\prod_{p \mid q}(1 - p^{-1})^{-1} = y\,\frac{q}{\varphi(q)}\,\delta(\sqrt{y}) \le y\,f(q)\,\delta(\sqrt{y})$ (since $(1 - p^{-1})^{-1} < (1 - p^{-1/2})^{-1}$).
- For $k > \sqrt{y}$, $|M(y/k)| \le y/k \le y^{3/4} k^{-1/2}$, summing to $\le y^{3/4}\prod_{p \mid q}(1 - p^{-1/2})^{-1} = y^{3/4} f(q)$.
Hence $|M_q(y)| \ll f(q)\,y\,\delta(\sqrt{y})$ uniformly for all squarefree $q \ge 1$ and $y \ge 1$.

Now set $M = \lceil X^{5/4}\rceil$ ($X \ge 3$) in Corollary 2.3 and partition $u \ge 1$ into three regions:
1. **$u > X$**: Using Way B with the trivial bound $|M_{ur}(y)| \le y$ gives $|I_{u, r}|/(u^{3/2} r^2) \ll X^{5/2}/(u^4 r^2)$, summing over all $u > X, r \ge 1$ to $\ll X^{-1/2}$.
2. **$X^{1/2} < u \le X$**: Way B with trivial $|M_{ur}(y)| \le y$ gives $|I_{u, r}|/(u^{3/2} r^2) \ll X^{1/2}/(u^2 r^2)$, summing over all $X^{1/2} < u \le X, r \ge 1$ to $\ll 1$.
3. **$1 \le u \le X^{1/2}$**: Here $X/u \ge X^{1/2}$. In Way B, for dyadic blocks $2^j \le \sqrt{X/u}$ the trivial bound $|M_{ur}(2^{j+1})| \le 2^{j+1}$ contributes $\ll (X/u)^{-1} \ll (X/u)^{1/2}\delta(X^{1/8})$; for blocks $2^j > \sqrt{X/u} \ge X^{1/4}$, we have $\delta(\sqrt{2^{j+1}}) \le \delta(X^{1/8})$, giving $|I_{u, r}| \ll f(u) f(r) (X/u)^{1/2}\delta(X^{1/8})$ (using $f(ur) = f(u) f(r)$ for $\gcd(u, r) = 1$). Dividing by $u^{3/2} r^2$ and balancing Way A ($\le \frac{X^{3/2}}{u M}$ for $r \le R_u$) against Way B (summed over $r > R_u$ using Lemma 5.3(2): $\ll \frac{f(u)}{u^2}\frac{X^{1/2}\delta(X^{1/8})}{R_u}$) with $R_u := \bigl\lfloor M^{1/2} X^{-1/2}\delta(X^{1/8})^{1/2}\sqrt{f(u)/u}\bigr\rfloor$:
   - If $R_u \ge 1$: the $(r \le R_u) + (r > R_u)$ contribution is $\ll \frac{X}{\sqrt{M}}\,\delta(X^{1/8})^{1/2}\,\frac{\sqrt{f(u)}}{u^{3/2}}$. Since $\sum_{u \ge 1}\mu_{\mathrm{Mob}}(u)^2\frac{\sqrt{f(u)}}{u^{3/2}} \le \sum_{u \ge 1}\mu_{\mathrm{Mob}}(u)^2\frac{f(u)}{u^{3/2}} < \infty$ (by Lemma 5.3(2)), summing over $u$ yields $\ll \frac{X}{\sqrt{M}}\,\delta(X^{1/8})^{1/2} \ll X^{3/8}\,\delta(X^{1/8})^{1/2}$.
   - If $R_u = 0$ (meaning $M X^{-1}\delta(X^{1/8}) f(u)/u < 1$): Way B over all $r \ge 1$ gives $\ll \frac{f(u)}{u^2} X^{1/2}\delta(X^{1/8}) < \frac{X^{3/2}}{u M}$. Summing over $u \le X^{1/2}$ yields $\ll \frac{X^{3/2}\log X}{M} \ll X^{1/4}\log X \ll X^{3/8}\delta(X^{1/8})^{1/2}$.
Combining (1)–(3) yields the stated Vinogradov–Korobov saving $O(X^{3/8}\delta(X^{1/8})^{1/2}) = o(X^{3/8})$. $\blacksquare$

**Theorem 5.5 (Tiers 3 & 4 — Conditional Bounds Under a Zero-Free Strip $\Theta \in [1/2, 1)$ and Under RH).**
Assume $\zeta(s) \ne 0$ for $\operatorname{Re}(s) > \Theta$, where $\Theta \in [1/2, 1)$. Then for every $\varepsilon > 0$ and **all** $X \ge 1$, $M \ge 1$:
$$|B_M(X) - B(X)| \ll_\varepsilon \min\!\left(X^{\Theta - \frac{1}{2} + \varepsilon},\;\; \frac{X^{\frac{1 + \Theta}{2} + \varepsilon}}{\sqrt{M}}\right).$$
In particular, at $M = \lceil X^{5/4}\rceil$:
$$|B_{\lceil X^{5/4}\rceil}(X) - B(X)| \ll_\varepsilon \begin{cases} X^{\frac{\Theta}{2} - \frac{1}{8} + \varepsilon} & \left(\frac{3}{4} \le \Theta < 1\right), \\[6pt] X^{\Theta - \frac{1}{2} + \varepsilon} & \left(\frac{1}{2} \le \Theta \le \frac{3}{4}\right). \end{cases}$$
Every zero-free strip $\Theta < 1$ strictly beats the exponent $3/8$, and under the **Riemann Hypothesis ($\Theta = 1/2$)** we obtain **$B_M(X) - B(X) = O_\varepsilon(X^\varepsilon)$ uniformly for ALL $M \ge 1$** (and decaying as $X^{3/4 + \varepsilon}/\sqrt{M}$ once $M > X^{3/2}$)!

*Proof.*
By Littlewood's theorem (Titchmarsh 1986, Theorem 14.2), $\zeta(s) \ne 0$ on $\operatorname{Re}(s) > \Theta$ implies $|M(x)| \ll_\varepsilon x^{\Theta + \varepsilon}$ ($x \ge 1$). Inserting this into Lemma 5.3(1) gives, for all squarefree $q \ge 1$ and $y \ge 1$:
$$|M_q(y)| \ll_\varepsilon y^{\Theta + \varepsilon}\prod_{p \mid q}\bigl(1 - p^{-(\Theta + \varepsilon)}\bigr)^{-1} \le f(q)\,y^{\Theta + \varepsilon} \qquad \bigl(\text{since } \Theta + \varepsilon \ge \tfrac{1}{2}\bigr).$$
Plugging $B_{ur}(y) = C_\varepsilon f(u) f(r) y^{\Theta + \varepsilon}$ into Lemma 5.3(4) Way B yields, for every $u, r \ge 1$ with $\gcd(u, r) = 1$:
$$\frac{|I_{u, r}(X, M)|}{u^{3/2}\,r^2} \ll_\varepsilon \begin{cases} \dfrac{f(u)}{u^{1 + \Theta}}\,\dfrac{f(r)}{r^2}\,X^{\Theta - \frac{1}{2} + \varepsilon} & (u \le X), \\[8pt] \dfrac{f(u)}{u^4}\,\dfrac{f(r)}{r^2}\,X^{5/2} & (u > X). \end{cases}$$
- **First bound (Pure Way B, all $X, M \ge 1$)**: Summing directly over all $u, r \ge 1$ using $\sum_{q \ge 1}\mu_{\mathrm{Mob}}(q)^2 f(q) q^{-\alpha} < \infty$ for every $\alpha > 1$ (Lemma 5.3(2)) yields $|B_M(X) - B(X)| \ll_\varepsilon X^{\Theta - 1/2 + \varepsilon} + X^{-1/2} \ll_\varepsilon X^{\Theta - 1/2 + \varepsilon}$.
- **Second bound (Hybrid Way A + Way B, active for $M \ge X^{2 - \Theta}$)**: For $M < X^{2 - \Theta}$, $X^{\Theta - 1/2} < X^{(1+\Theta)/2}/\sqrt{M}$, so the first bound already dominates. For $M \ge X^{2 - \Theta}$, set $U_0 := (M X^{\Theta - 2})^{1/\Theta} \ge 1$.
  * For $u > X$: set $R_u' := \lfloor M^{1/2}/u\rfloor$. When $R_u' \ge 1$ ($X < u \le M^{1/2}$), balancing Way A ($\le \frac{X^{5/2} R_u'}{u^2 M}$) against Way B ($\ll_\varepsilon \frac{f(u) X^{5/2}}{u^4 R_u'}$) gives $\ll_\varepsilon \frac{f(u) X^{5/2}}{u^3 \sqrt{M}}$, which sums over $u > X$ (via Lemma 5.3(2)) to $\ll_\varepsilon \frac{X^{1/2}}{\sqrt{M}} \le \frac{X^{(1+\Theta)/2}}{\sqrt{M}}$. When $R_u' = 0$ ($u > \max(X, M^{1/2})$), Pure Way B over all $r \ge 1$ gives $\sum_{u > \max(X, M^{1/2})}\frac{f(u)}{u^4} X^{5/2} \ll_\varepsilon \frac{X^{5/2}}{\max(X, M^{1/2})^3} \le \frac{X^{5/2}}{X^2 M^{1/2}} = \frac{X^{1/2}}{\sqrt{M}} \le \frac{X^{(1+\Theta)/2}}{\sqrt{M}}$.
  * For $U_0 < u \le X$: Pure Way B gives $\sum_{U_0 < u \le X}\frac{f(u)}{u^{1+\Theta}} X^{\Theta - 1/2 + \varepsilon} \ll U_0^{-\Theta} X^{\Theta - 1/2 + \varepsilon} = \frac{X^{2 - \Theta}}{M} X^{\Theta - 1/2 + \varepsilon} = \frac{X^{3/2 + \varepsilon}}{M} \le \frac{X^{(1+\Theta)/2 + \varepsilon}}{\sqrt{M}}$ (since $M \ge X^{2 - \Theta}$!).
  * For $1 \le u \le U_0$: setting $R_u := \lfloor M^{1/2} X^{\Theta/2 - 1} u^{-\Theta/2}\rfloor \ge 1$ and summing Way A over $r \le R_u$ and Way B over $r > R_u$ (via Lemma 5.3(2)) yields $\ll_\varepsilon \frac{X^{(1+\Theta)/2 + \varepsilon}}{\sqrt{M}}\frac{f(u)}{u^{1 + \Theta/2}}$; summing over $u \ge 1$ converges since $1 + \Theta/2 \ge 5/4 > 1$!
Combining both bounds completes the proof for all $X \ge 1, M \ge 1$. $\blacksquare$

### 5.4 Exact Two-Variable Zero-Free Barriers (Strictly Separated from the 1D Curve $M = \lceil X^{5/4}\rceil$)

Why did Tier 1 and Tier 2 fail to deliver an unconditional power saving $O(X^{3/8 - \delta})$ ($\delta > 0$) without a zero-free strip? While the **1D curve** $M = \lceil X^{5/4}\rceil$ remains open as a logical implication, **every two-variable power saving** in either the $X$-exponent or the $M$-exponent of $B_{XT}(X) - B(X)$ hits a sharp, unconditional analytic-number-theoretic barrier:

**Theorem 5.6 (Exact Two-Variable Zero-Free Barriers).**
1. **Barrier 2A — $X$-Exponent Zero-Free Equivalence (Zero Caveat, Arbitrary Zero Multiplicity $m_\rho \ge 1$)**:
   Suppose there exist an open interval $(T_1, T_2) \subset (0, \infty)$ and an exponent $\eta \in [0, 1/2)$ such that for every $T \in (T_1, T_2)$,
   $$|B_{XT}(X) - B(X)| = O_T(X^\eta) \qquad (X \to \infty)$$
   (in particular, this holds if $|B_{XT}(X) - B(X)| \ll X^\eta T^{-\alpha}$ uniformly for $X, T \ge 1$ for **any** $\alpha \in \mathbb{R}$). Then **$\zeta(s) \ne 0$ on the entire half-plane $\operatorname{Re}(s) > \frac{1}{2} + \eta$**! In particular, $\eta = 0$ implies the Riemann Hypothesis.
2. **Barrier 2B — $M$-Exponent Squarefree Barrier (Sharp $\zeta(w)/\zeta(2w)$ Characterization)**:
   Suppose there exist an open interval $(X_1, X_2) \subset (0, \infty)$ and an exponent $\alpha \in (1/2, 3/4]$ such that for every $X \in (X_1, X_2)$,
   $$|B_M(X) - B(X)| = O_X(M^{-\alpha}) \qquad (M \to \infty)$$
   (equivalently $|B_{XT}(X) - B(X)| = O_X(T^{-\alpha})$ as $T \to \infty$). Then the meromorphic quotient **$\zeta(w)/\zeta(2w)$ is holomorphic throughout $\operatorname{Re}(w) > 1 - \alpha$** (the exact same analytic obstruction as beating $Q(x) - x/\zeta(2) = O(x^{1 - \alpha})$). Consequently:
   - *(i) At $\alpha = 3/4$* (or $O_{X, \varepsilon}(M^{-3/4 + \varepsilon})$ for all $\varepsilon > 0$): **RH holds unconditionally** ($\zeta(s) \ne 0$ on $\operatorname{Re}(s) > 1/2$).
   - *(ii) For $\alpha \in (2/3, 3/4)$*: **$\zeta(s) \ne 0$ unconditionally on the open vertical strip $2 - 2\alpha < \operatorname{Re}(s) < 4\alpha - 2$**.
   - *(iii) For $\alpha \in (1/2, 2/3]$*: every zero $\rho$ of $\zeta$ with $\operatorname{Re}(\rho) > 2 - 2\alpha$ must satisfy the rigid doubled-zero coincidence **$\zeta(\rho/2) = 0$** (with $\operatorname{ord}_{\rho/2}\zeta \ge \operatorname{ord}_\rho\zeta$).

*Proof.*
1. **Proof of Barrier 2A**: Fix $T > 0$ and take the $X$-Mellin transform of $B_{XT}(X)$ on $\operatorname{Re}(s_1) > 1/2$. Substituting $Y = X/b$ into $B_{XT}(X) = \sum_{b = 1}^\infty \frac{\mu_{\mathrm{Mob}}(b)}{\sqrt{b}} W_{\log}(X/b) D_b(XT/b)$ and expanding $D_b(YT) = \sum_{YT/2 < e \le YT,\, \gcd(e, b) = 1}\frac{\mu_{\mathrm{Mob}}(e)^2}{e}$ (noting $YT/2 < e \le YT \iff e/T \le Y < 2e/T$) yields by Fubini's theorem:
   $$\int_0^\infty B_{XT}(X)\,X^{-s_1}\,\frac{dX}{X} = \sum_{e = 1}^\infty \frac{\mu_{\mathrm{Mob}}(e)^2}{e}\left(\sum_{\substack{b \ge 1 \\ \gcd(b, e) = 1}} \frac{\mu_{\mathrm{Mob}}(b)}{b^{s_1 + 1/2}}\right)\int_{e/T}^{2e/T} W_{\log}(Y)\,Y^{-s_1}\,\frac{dY}{Y} = \frac{S_T(s_1)}{\zeta(s_1 + \frac{1}{2})},$$
   where
   $$S_T(s_1) := \sum_{e = 1}^\infty \frac{\mu_{\mathrm{Mob}}(e)^2}{e}\prod_{p \mid e}\bigl(1 - p^{-(s_1 + 1/2)}\bigr)^{-1}\int_{e/T}^{2e/T} W_{\log}(Y)\,Y^{-s_1}\,\frac{dY}{Y}.$$
   By Lemma 5.1, $|\int_{e/T}^{2e/T} W_{\log}(Y) Y^{-s_1} \frac{dY}{Y}| \ll_T e^{-5/2 - \operatorname{Re}(s_1)}$ as $e \to \infty$, while $\prod_{p \mid e}|1 - p^{-(s_1 + 1/2)}|^{-1} \ll_{\delta} e^{\delta}$ on compact subsets of $\operatorname{Re}(s_1) > -\frac{1}{2}$. Hence $S_T(s_1)$ is **holomorphic on the entire half-plane $\operatorname{Re}(s_1) > -\frac{1}{2}$**! Combining with Theorem 4.1(3) gives, for $\operatorname{Re}(s_1) > \frac{1}{2}$:
   $$\widehat{H}_T(s_1) := \int_0^\infty \bigl(B_{XT}(X) - B(X)\bigr)\,X^{-s_1}\,\frac{dX}{X} = \frac{S_T(s_1) + c\,A(s_1 + \tfrac{1}{2})\,\zeta'(s_1 + \tfrac{1}{2})\,J(s_1 + \tfrac{1}{2})}{\zeta(s_1 + \tfrac{1}{2})}.$$
   For $0 < X < 1/T$, $B_{XT}(X) = 0$ so $B_{XT}(X) - B(X) = -B(X) = O(X^{5/2})$ (Theorem 3.2(3)), and on $[1/T, 1]$ it is bounded; under the hypothesis $|B_{XT}(X) - B(X)| = O_T(X^\eta)$ as $X \to \infty$, $\widehat{H}_T(s_1)$ is therefore **holomorphic on $\eta < \operatorname{Re}(s_1) < \frac{5}{2}$** for every $T \in (T_1, T_2)$.

   Now suppose for contradiction that $\zeta(\rho) = 0$ with $\operatorname{Re}(\rho) > \frac{1}{2} + \eta$ ($\operatorname{Re}(\rho) < 1$) and multiplicity $m_\rho \ge 1$, so $\zeta(z) = a_{m_\rho}(z - \rho)^{m_\rho} + \cdots$ ($a_{m_\rho} \ne 0$). Set $s_1^* := \rho - \frac{1}{2} \in (\eta, \frac{1}{2}) + i\mathbb{R}$. Because $1/\zeta(s_1 + \frac{1}{2})$ has a pole of order $m_\rho$ at $s_1^*$, holomorphy of $\widehat{H}_T(s_1)$ at $s_1^*$ forces the $(m_\rho - 1)$-th derivative of the numerator to vanish at $s_1^*$ for every $T \in (T_1, T_2)$:
   $$\left.\partial_{s_1}^{m_\rho - 1} S_T(s_1)\right|_{s_1 = s_1^*} = -\left.\partial_z^{m_\rho - 1}\Bigl[c\,A(z)\,\zeta'(z)\,J(z)\Bigr]\right|_{z = \rho} = -c\,m_\rho!\,a_{m_\rho}\,A(\rho)\,J(\rho) \ne 0$$
   (nonzero since $c > 0$, $a_{m_\rho} \ne 0$, $A(\rho) \ne 0$ by Theorem 3.2(1), and $J(\rho) \ne 0$ by main review Theorem 3.2(2)). However, because $W_{\log}(Y) = \frac{1}{\tau i}\int_{(3/2)}(-\zeta'(z)) J(z) Y^{z - 1/2}\,dz$ with $|J(\frac{3}{2} + iy)| \ll e^{-\frac{\tau}{4}|y|}$, $Y \mapsto W_{\log}(Y)$ extends holomorphically to the open sector $|\arg Y| < \tau/4$ with uniform bound $|W_{\log}(Y)| \ll_\delta \min(|Y|^{5/2}, |Y|^{-5/2})$ on $|\arg Y| \le \frac{\tau}{4} - \delta$. Substituting $Y = e v / T$ ($v \in [1, 2]$) shows that $T \mapsto \partial_{s_1}^{m_\rho - 1} S_T(s_1^*)$ is **holomorphic on the sector $|\arg T| < \tau/4$**! Being constant on the open interval $(T_1, T_2)$, it must equal the same nonzero constant for **all** $T > 0$ by the Identity Theorem. Yet as $T \to 0^+$, $e/T \ge 1/T \to +\infty$ for every $e \ge 1$, so differentiating under the sum yields
   $$\left|\partial_{s_1}^{m_\rho - 1} S_T(s_1^*)\right| \ll_\rho \sum_{e = 1}^\infty \frac{\mu_{\mathrm{Mob}}(e)^2}{e}\prod_{p \mid e}\bigl(1 - p^{-\operatorname{Re}(\rho)}\bigr)^{-1}\left(\frac{T}{e}\right)^{2 + \operatorname{Re}(\rho)}\bigl|\log(e/T)\bigr|^{m_\rho - 1} = O_\rho\!\left(T^{2 + \operatorname{Re}(\rho)} |\log T|^{m_\rho - 1}\right) \longrightarrow 0,$$
   contradicting $-c\,m_\rho!\,a_{m_\rho}\,A(\rho)\,J(\rho) \ne 0$! *(Direct numerical verification at $\rho_1 = \frac{1}{2} + 14.134725i$: $|B_{\mathrm{num}}(\rho_1)| = 1.1065 \times 10^{-4}$, while $|S_T(\rho_1 - \frac{1}{2}) - B_{\mathrm{num}}(\rho_1)| = 1.6966 \times 10^{-3}$ at $T = 1$ and $3.7084 \times 10^{-3}$ at $T = 2$.)*

2. **Proof of Barrier 2B**: For fixed $X > 0$ and $\operatorname{Re}(s_2) \in (-1/2, 0)$, integrating $B_M(X) - B(X) = \frac{1}{\tau i}\int_{(5/2)} (-\zeta'(s)) J(s)(P_M(s) - P_\infty(s)) X^{s - 1/2}\,ds$ against $M^{-s_2 - 1}\,dM$ over $M \in [1, \infty)$ (using $P_M(s) = 0$ on $0 < M < 1$ and Proposition 4.2(1)) yields the exact factorization
   $$G_X(s_2) + \frac{B(X)}{s_2} := \int_1^\infty \bigl(B_M(X) - B(X)\bigr)\,M^{-s_2}\,\frac{dM}{M} + \frac{B(X)}{s_2} = \frac{1 - 2^{-s_2}}{s_2}\,\frac{\zeta(1 + s_2)}{\zeta(2 + 2 s_2)}\,\Phi_X(s_2),$$
   where
   $$\Phi_X(s_2) := \frac{1}{\tau i}\int_{(5/2)} (-\zeta'(s))\,J(s)\,\frac{\zeta(s + 2 s_2 + 1)}{\zeta(s + s_2)}\,E_2(s, 1 + s_2)\,X^{s - 1/2}\,ds.$$
   Along $\operatorname{Re}(s) = \frac{5}{2}$ and on any compact subset of $\operatorname{Re}(s_2) > -1$ (say $\operatorname{Re}(s_2) \ge -1 + \delta$ with $\delta > 0$): $\operatorname{Re}(s + s_2) \ge \frac{3}{2} + \delta > 1$, $\operatorname{Re}(s + 2 s_2 + 1) \ge \frac{3}{2} + 2\delta > 1$, $|X_w| = p^{-(1 + \operatorname{Re}(s_2))} \le p^{-\delta} \le 2^{-\delta} < 1$, $|X_s| = p^{-(5/2 + \operatorname{Re}(s_2))} \le p^{-(3/2 + \delta)} < 1$, and by Proposition 4.2(1), $|E_{2, p}(s, 1 + s_2) - 1| = \frac{|X_s X_w (X_s - X_w)|}{|(X_s - 1)(X_w + 1)|} \ll_\delta p^{-(9/2 + 3\operatorname{Re}(s_2))} + p^{-(6 + 3\operatorname{Re}(s_2))} \le 2 p^{-(3/2 + 3\delta)}$. Thus the Euler product $E_2(s, 1 + s_2)$ converges absolutely and uniformly on compact subsets of $\operatorname{Re}(s_2) > -1$ along $\operatorname{Re}(s) = \frac{5}{2}$, so $\Phi_X(s_2)$ is **holomorphic in $s_2$ on ALL of $\operatorname{Re}(s_2) > -1$** and **holomorphic in $X$ on $|\arg X| < \tau/4$**. Moreover, for every fixed $s_2$ with $\operatorname{Re}(s_2) > -1$, $\Phi_X(s_2)$ cannot vanish identically on $(X_1, X_2)$: by the Identity Theorem it would vanish for all $X > 0$, contradicting Mellin inversion on $\operatorname{Re}(s) = \frac{5}{2}$ since the integrand $(-\zeta'(s)) J(s)\frac{\zeta(s + 2 s_2 + 1)}{\zeta(s + s_2)} E_2(s, 1 + s_2)$ is nonzero almost everywhere on $\operatorname{Re}(s) = \frac{5}{2}$! Since $1 - 2^{-s_2} \ne 0$ for $\operatorname{Re}(s_2) < 0$, holomorphy of $G_X(s_2)$ on $\operatorname{Re}(s_2) > -\alpha$ for all $X \in (X_1, X_2)$ forces **$\zeta(w)/\zeta(2w)$ to be holomorphic on $\operatorname{Re}(w) > 1 - \alpha$** ($w := 1 + s_2$).

   Set $\theta := 1 - \alpha \in [1/4, 1/2)$. If $\rho_0$ is a zero of $\zeta$ with $\beta_0 := \operatorname{Re}(\rho_0) \in (2\theta, 1)$, then $\operatorname{Re}(\rho_0/2) = \beta_0/2 > \theta$, so holomorphy of $\zeta(w)/\zeta(2w)$ at $w = \rho_0/2$ forces $\zeta(\rho_0/2) = 0$ (with $\operatorname{ord}_{\rho_0/2}\zeta \ge \operatorname{ord}_{\rho_0}\zeta$), establishing (iii). By the functional equation, $\rho_1 := 1 - \rho_0/2$ is also a zero of $\zeta$ with $\beta_1 = 1 - \beta_0/2$ and $\operatorname{Im}(\rho_1) = -\operatorname{Im}(\rho_0)/2$.
   - For $\theta = 1/4$ ($\alpha = 3/4$): $\beta_0 \in (1/2, 1) \implies \beta_1 = 1 - \beta_0/2 \in (1/2, 3/4) \subset (1/2, 1)$, so iterating $\rho_{k+1} = 1 - \rho_k/2$ produces infinitely many distinct zeros with $\operatorname{Re}(\rho_k) \to 2/3$ and $\operatorname{Im}(\rho_k) = (-1)^k\operatorname{Im}(\rho_0)/2^k \to 0$, contradicting isolatedness of zeros of $\zeta$ at $2/3 \in (0, 1)$; hence RH holds!
   - For $\theta \in (1/4, 1/3)$ ($\alpha \in (2/3, 3/4)$): the open interval $I_\theta := (2\theta, 2 - 4\theta) = (2 - 2\alpha, 4\alpha - 2)$ is nonempty (contains $2/3$) and strictly invariant under $\beta \mapsto 1 - \beta/2$ (since $\beta < 2 - 4\theta \implies 1 - \beta/2 > 2\theta$, and $\beta > 2\theta \implies 1 - \beta/2 < 1 - \theta < 2 - 4\theta$ because $3\theta < 1$), so any zero with $\beta_0 \in I_\theta$ generates the same contradictory orbit converging to $2/3$. $\blacksquare$

#### Certified 256-Bit Arb Nonvanishing of Barrier 2B Factor $\Phi_X(s_2)$ (`FRESH_UNSEEN`)

In `section_6.two_variable_barrier_2B`, alongside exact verification of the orbit $\rho_{k+1} = 1 - \rho_k/2 \to 2/3$, all `9/9` preregistered `FRESH_UNSEEN` evaluations of $\lvert\Phi_X(-1 + \rho_k/2)\rvert$ ($k \in \{1, 2, 3\}$, $X \in \{3, 7, 11\}$) are certified strictly bounded away from zero ($\ge 0.02898 > 0$):

| Regime | Zero $\rho_k$ | $X$ | Certified $\lvert\Phi_X(-1 + \rho_k/2)\rvert$ Enclosure (`[lo, hi]`) | Strictly Nonzero |
| :--- | :--- | :--- | :--- | :--- |
| `FRESH_UNSEEN` | $\rho_1$ | `3` | `[0.03666, 0.03914]` <!-- tc-enclosure: path="section_6.two_variable_barrier_2B.Phi_X_s2_rows[0].abs_Phi_X_s2" --> | `True` |
| `FRESH_UNSEEN` | $\rho_1$ | `7` | `[0.02898, 0.04281]` <!-- tc-enclosure: path="section_6.two_variable_barrier_2B.Phi_X_s2_rows[1].abs_Phi_X_s2" --> | `True` |
| `FRESH_UNSEEN` | $\rho_1$ | `11` | `[0.06086, 0.09546]` <!-- tc-enclosure: path="section_6.two_variable_barrier_2B.Phi_X_s2_rows[2].abs_Phi_X_s2" --> | `True` |
| `FRESH_UNSEEN` | $\rho_2$ | `3` | `[0.05087, 0.05293]` <!-- tc-enclosure: path="section_6.two_variable_barrier_2B.Phi_X_s2_rows[3].abs_Phi_X_s2" --> | `True` |
| `FRESH_UNSEEN` | $\rho_2$ | `7` | `[0.09478, 0.10456]` <!-- tc-enclosure: path="section_6.two_variable_barrier_2B.Phi_X_s2_rows[4].abs_Phi_X_s2" --> | `True` |
| `FRESH_UNSEEN` | $\rho_2$ | `11` | `[0.23639, 0.25744]` <!-- tc-enclosure: path="section_6.two_variable_barrier_2B.Phi_X_s2_rows[5].abs_Phi_X_s2" --> | `True` |
| `FRESH_UNSEEN` | $\rho_3$ | `3` | `[0.08159, 0.08418]` <!-- tc-enclosure: path="section_6.two_variable_barrier_2B.Phi_X_s2_rows[6].abs_Phi_X_s2" --> | `True` |
| `FRESH_UNSEEN` | $\rho_3$ | `7` | `[0.05605, 0.07257]` <!-- tc-enclosure: path="section_6.two_variable_barrier_2B.Phi_X_s2_rows[7].abs_Phi_X_s2" --> | `True` |
| `FRESH_UNSEEN` | $\rho_3$ | `11` | `[0.09199, 0.13999]` <!-- tc-enclosure: path="section_6.two_variable_barrier_2B.Phi_X_s2_rows[8].abs_Phi_X_s2" --> | `True` |

### 5.5 Certified `FRESH_UNSEEN` Scaling and Exploratory `SEEN_DIAGNOSTIC` Scaling (Strictly Non-Proof)

#### A. Preregistered `FRESH_UNSEEN` Certified 256-Bit Arb Scaling (`CERTIFIED_FINITE_OBSERVATION`)

Anchored to Commit 1 frozen protocol `4a36012171f4f51dcf97e423b0e328b45b0bbb0e` (`data/tc_limit_survival_monodromy_band.json`, `section_6.signed_cutoff_exponent_test`), all `9/9` preregistered non-power-of-2 scales along the 1D curve $M = \lceil X^{5/4}\rceil$ ($X \in \{3, 6, 12, 24, 48, 96, 192, 384, 768\}$) are certified to radius $\le 9.0 \times 10^{-12}$ and lie strictly inside Theorem 5.2's Tier 1 bound:

| Regime | $X$ | $M$ | Certified $B(X)$ | Certified Signed $B_M(X) - B(X)$ | Certified Unsigned Majorant $U_M(X)$ | Certified Tier 1 Bound $12.3904\,X/\sqrt{M}$ |
| :--- | ---: | ---: | :--- | :--- | :--- | :--- |
| `FRESH_UNSEEN` | `3` | `4` | `[0.0086339020458 +/- 7.70e-14]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[0].B_X" --> | `[0.0143251362376 +/- 3.56e-14]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[0].signed_B_M_minus_B" --> | `[0.0362 +/- 3.94e-5]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[0].unsigned_majorant_U_M" --> | `[18.58564688 +/- 4.57e-9]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[0].tier1_elementary_bound" --> |
| `FRESH_UNSEEN` | `6` | `10` | `[-0.003019634789 +/- 3.12e-13]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[1].B_X" --> | `[-0.004312105489 +/- 3.17e-13]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[1].signed_B_M_minus_B" --> | `[0.0465 +/- 9.08e-5]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[1].unsigned_majorant_U_M" --> | `[23.50919037 +/- 4.41e-9]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[1].tier1_elementary_bound" --> |
| `FRESH_UNSEEN` | `12` | `23` | `[-0.002547428018 +/- 5.17e-13]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[2].B_X" --> | `[0.002004872363 +/- 2.71e-13]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[2].signed_B_M_minus_B" --> | `[0.0557 +/- 8.08e-5]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[2].unsigned_majorant_U_M" --> | `[31.00300214 +/- 4.83e-9]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[2].tier1_elementary_bound" --> |
| `FRESH_UNSEEN` | `24` | `54` | `[-2.6568530e-5 +/- 4.33e-13]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[3].B_X" --> | `[0.015154941126 +/- 5.47e-13]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[3].signed_B_M_minus_B" --> | `[0.0782 +/- 9.95e-5]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[3].unsigned_majorant_U_M" --> | `[40.46697901 +/- 1.67e-9]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[3].tier1_elementary_bound" --> |
| `FRESH_UNSEEN` | `48` | `127` | `[0.000615565714 +/- 8.35e-13]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[4].B_X" --> | `[-0.00147365869 +/- 9.93e-13]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[4].signed_B_M_minus_B" --> | `[0.113 +/- 4.86e-4]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[4].unsigned_majorant_U_M" --> | `[52.77470316 +/- 2.79e-9]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[4].tier1_elementary_bound" --> |
| `FRESH_UNSEEN` | `96` | `301` | `[-0.00061105206 +/- 2.95e-12]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[5].B_X" --> | `[-0.01478214542 +/- 3.01e-12]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[5].signed_B_M_minus_B" --> | `[0.128 +/- 3.60e-4]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[5].unsigned_majorant_U_M" --> | `[68.56056810 +/- 1.36e-9]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[5].tier1_elementary_bound" --> |
| `FRESH_UNSEEN` | `192` | `715` | `[-0.00011523492 +/- 6.19e-12]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[6].B_X" --> | `[-0.00295606193 +/- 4.67e-12]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[6].signed_B_M_minus_B" --> | `[0.136 +/- 7.08e-4]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[6].unsigned_majorant_U_M" --> | `[88.96816437 +/- 1.81e-10]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[6].tier1_elementary_bound" --> |
| `FRESH_UNSEEN` | `384` | `1700` | `[-0.00014725409 +/- 8.81e-12]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[7].B_X" --> | `[-0.00074445495 +/- 8.20e-12]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[7].signed_B_M_minus_B" --> | `[0.160 +/- 6.70e-4]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[7].unsigned_majorant_U_M" --> | `[115.3966459 +/- 3.00e-8]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[7].tier1_elementary_bound" --> |
| `FRESH_UNSEEN` | `768` | `4043` | `[-0.00050272736 +/- 8.84e-12]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[8].B_X" --> | `[-0.00957821205 +/- 8.96e-12]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[8].signed_B_M_minus_B" --> | `[0.21 +/- 2.07e-3]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[8].unsigned_majorant_U_M" --> | `[149.6565646 +/- 1.48e-9]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_1d_curve_M_ceil_X_5_4.rows[8].tier1_elementary_bound" --> |

Along the preregistered `FRESH_UNSEEN` fixed-scale sweep $X = 24$, $M \in \{24, 48, 96, 192, 384, 768, 1536, 3072\}$ (`section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep`), all `8/8` enclosures likewise lie strictly inside Tier 1 while the unsigned majorant decays smoothly as $M \to \infty$:

| Regime | $X$ | $M$ | Certified Signed $B_M(24) - B(24)$ | Certified Unsigned Majorant $U_M(24)$ | Certified Tier 1 Bound |
| :--- | ---: | ---: | :--- | :--- | :--- |
| `FRESH_UNSEEN` | `24` | `24` | `[0.000264458498 +/- 3.00e-13]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[0].signed_B_M_minus_B" --> | `[0.109 +/- 2.46e-4]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[0].unsigned_majorant_U_M" --> | `[60.70046851 +/- 2.51e-9]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[0].tier1_elementary_bound" --> |
| `FRESH_UNSEEN` | `24` | `48` | `[-0.001932722390 +/- 4.00e-13]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[1].signed_B_M_minus_B" --> | `[0.079 +/- 4.29e-4]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[1].unsigned_majorant_U_M" --> | `[42.92171291 +/- 3.62e-9]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[1].tier1_elementary_bound" --> |
| `FRESH_UNSEEN` | `24` | `96` | `[-0.000604117776 +/- 5.22e-13]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[2].signed_B_M_minus_B" --> | `[0.046 +/- 3.24e-4]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[2].unsigned_majorant_U_M" --> | `[30.35023426 +/- 3.75e-9]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[2].tier1_elementary_bound" --> |
| `FRESH_UNSEEN` | `24` | `192` | `[0.009291975980 +/- 4.23e-13]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[3].signed_B_M_minus_B" --> | `[0.030 +/- 5.21e-4]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[3].unsigned_majorant_U_M" --> | `[21.46085645 +/- 3.20e-9]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[3].tier1_elementary_bound" --> |
| `FRESH_UNSEEN` | `24` | `384` | `[-0.002 +/- 3.70e-4]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[4].signed_B_M_minus_B" --> | `[0.017 +/- 1.61e-4]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[4].unsigned_majorant_U_M" --> | `[15.17511713 +/- 1.88e-9]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[4].tier1_elementary_bound" --> |
| `FRESH_UNSEEN` | `24` | `768` | `[-0.0005 +/- 9.40e-5]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[5].signed_B_M_minus_B" --> | `[0.009 +/- 3.95e-4]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[5].unsigned_majorant_U_M" --> | `[10.73042823 +/- 3.41e-9]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[5].tier1_elementary_bound" --> |
| `FRESH_UNSEEN` | `24` | `1536` | `[-0.0014 +/- 7.88e-5]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[6].signed_B_M_minus_B" --> | `[0.0057 +/- 5.50e-5]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[6].unsigned_majorant_U_M" --> | `[7.587558564 +/- 6.26e-11]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[6].tier1_elementary_bound" --> |
| `FRESH_UNSEEN` | `24` | `3072` | `[-0.0008 +/- 6.14e-5]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[7].signed_B_M_minus_B" --> | `[0.0029 +/- 4.07e-5]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[7].unsigned_majorant_U_M" --> | `[5.365214113 +/- 2.99e-10]` <!-- tc-enclosure: path="section_6.signed_cutoff_exponent_test.fresh_unseen_fixed_X_24_sweep.rows[7].tier1_elementary_bound" --> |

#### B. Exploratory `SEEN_DIAGNOSTIC` Power-of-2 Scaling (`EMPIRICAL`, Double Precision)

Direct double-precision evaluation with two-term Euler–Maclaurin tail completion for $W_{\log}(Y)$ (independently cross-checked against `@num-verifier` `#68` on $X \le 256$) along three rays illustrates the exact cancellation between signed $|B_M(X) - B(X)|$ and the unsigned majorant $U_M(X) := \sum_{b \ge 1}\frac{\mu_{\mathrm{Mob}}(b)^2}{\sqrt{b}}|W_{\log}(X/b)\,E_b(M/b)|$:

| Curve | $X$ | $M$ | $B(X)$ | Signed $B_M(X) - B(X)$ | Unsigned Majorant $U_M(X)$ | Cancellation Ratio $U_M / |B_M - B|$ |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: |
| $M = \lceil X^{5/4}\rceil$ | `4` | `6` | `-4.8802e-03` | `+1.5725e-02` | `3.6138e-02` | `2.3x` |
| $M = \lceil X^{5/4}\rceil$ | `8` | `14` | `+5.9888e-04` | `+1.3154e-02` | `4.3974e-02` | `3.3x` |
| $M = \lceil X^{5/4}\rceil$ | `16` | `32` | `+2.6437e-03` | `+6.8061e-03` | `5.7203e-02` | `8.4x` |
| $M = \lceil X^{5/4}\rceil$ | `32` | `77` | `-2.0259e-03` | `+7.1269e-03` | `8.6935e-02` | `12.2x` |
| $M = \lceil X^{5/4}\rceil$ | `64` | `182` | `+1.9582e-03` | `+3.2896e-03` | `1.1510e-01` | `35.0x` |
| $M = \lceil X^{5/4}\rceil$ | `128` | `431` | `-5.3908e-04` | `-1.1883e-02` | `1.3109e-01` | `11.0x` |
| $M = \lceil X^{5/4}\rceil$ | `256` | `1024` | `+7.4920e-04` | `+4.8012e-03` | `1.4385e-01` | `30.0x` |
| $M = \lceil X^{5/4}\rceil$ | `512` | `2436` | `+1.0524e-04` | `+5.9947e-03` | `1.8086e-01` | `30.2x` |
| $M = \lceil X^{5/4}\rceil$ | `1024` | `5793` | `+1.1206e-04` | `-2.4562e-03` | `2.3159e-01` | `94.3x` |
| $M = X$ ($T = 1$, Barrier 2A) | `64` | `64` | `+1.9582e-03` | `+1.2574e-02` | `1.6793e-01` | `13.4x` |
| $M = X$ ($T = 1$, Barrier 2A) | `256` | `256` | `+7.4920e-04` | `-7.9270e-03` | `3.6365e-01` | `45.9x` |
| $M = X$ ($T = 1$, Barrier 2A) | `512` | `512` | `+1.0524e-04` | `+5.7654e-03` | `5.0478e-01` | `87.6x` |
| $M = \lceil X^{3/2}\rceil$ | `64` | `512` | `+1.9582e-03` | `+7.2344e-04` | `4.3587e-02` | `60.3x` |
| $M = \lceil X^{3/2}\rceil$ | `256` | `4096` | `+7.4920e-04` | `-4.3421e-03` | `5.1934e-02` | `12.0x` |
| $M = \lceil X^{3/2}\rceil$ | `512` | `11586` | `+1.0524e-04` | `-3.2938e-03` | `5.8520e-02` | `17.8x` |

**Empirical & Certified Finite Takeaways (Strictly Non-Proof)**:
- On the preregistered `FRESH_UNSEEN` 1D curve ($X \in \{3, 6, \dots, 768\}$, $M = \lceil X^{5/4}\rceil$), the certified unsigned majorant $U_M(X)$ grows with log-log slope **`+0.2875`** ($X \ge 12$), while the certified signed difference $|B_M(X) - B(X)|$ stays in $[7.44\times 10^{-4},\; 1.52\times 10^{-2}]$ (log-log slope **`-0.0329`** for $X \ge 12$, `214x` below $U_M(X)$ at $X = 384$, and `15,625x` below Theorem 5.2's Tier 1 bound at $X = 768$).
- On the exploratory `SEEN_DIAGNOSTIC` curve ($X = 4 \dots 1024$), $U_M(X)$ grows with log-log slope **`+0.3031`** on $X = 16 \dots 1024$ (`+0.3349` on $X = 4 \dots 1024$), closely tracking the conjectured RH squarefree exponent $5/16 = 0.3125$, while signed $|B_M(X) - B(X)|$ oscillates with slope **`-0.1559`** on $X = 16 \dots 1024$ (`-0.2397` on $X = 4 \dots 1024$), dropping `94.3x` below $U_M(X)$ at $X = 1024$ and consistent with the Proposition 4.2 opposite-side pinch range $[-3/16, -1/8]$ under RH.
- Along $M = X$ ($T = 1$), $U_X(X)$ grows like $X^{+1/2}$ while $|B_X(X) - B(X)|$ stays $O(1)$ (`5.8e-3` to `1.26e-2`), illustrating Theorem 5.5's RH bound $O_\varepsilon(X^\varepsilon)$ alongside Theorem 5.6(1)'s Barrier 2A proving that establishing $O(1)$ rigorously along $M = XT$ is as strong as RH.

---

## 6. What Remains Open Even Under an $O(1)$ Cutoff Error

In complete alignment with Page 7's concluding warning and the Root Rule of `AGENTS.md`, three distinct gaps remain **`OPEN`**:

1. **Unconditional Power Saving on the 1D Curve $M = \lceil X^{5/4}\rceil$ (`OPEN`)**: Theorem 5.2 unconditionally eliminates $\log(eX)$ to $O(X^{3/8})$ with zero PNT input, and Theorem 5.4 unconditionally improves this to $O\bigl(X^{3/8}\exp(-c_0(\log X)^{3/5}(\log\log X)^{-1/5})\bigr) = o(X^{3/8})$ via classical Vinogradov–Korobov PNT. Proving any strict **power** saving $O(X^{3/8 - \delta})$ ($\delta > 0$) on the 1D curve $M = \lceil X^{5/4}\rceil$ without assuming a zero-free strip $\Theta < 1$ remains **`OPEN`** (while Theorem 5.6 proves that any uniform two-variable power saving in $X$ or $M$ crosses an explicit zero-free / $\zeta(w)/\zeta(2w)$ barrier).
2. **Controlling the Limit $B(X)$ Itself (`SUBGATE-TC-043A = OPEN`)**: Even if an independent mechanism proved $|B_{\lceil X^{5/4}\rceil}(X) - B(X)| = O(1)$ unconditionally, that would only reduce $\sup_{X \ge 1}|B(X)| < \infty$ to $\sup_{X \ge 1}|B_{\lceil X^{5/4}\rceil}(X)| < \infty$. By Theorem 3.2(4) and Theorem 4.1(3), $\sup_{X \ge 1}|B(X)| < \infty \iff \sup_{X \ge 1}|W(X)| < \infty$ is itself equivalent to RH (`SUBGATE-TC-043A`) and remains completely **`OPEN`**.
3. **The TC Shared-Grade Question (`OPEN`)**: Every theorem across Pages 5–7 (fixed-band survival, dyadic large-denominator band $L(d, M, X)$, $B_M(X) \to B(X) \leftrightarrow W(X)$, and all bounds on $|B_M(X) - B(X)|$) is a statement in the continuous positive scale variable $X > 0$ — holding identically for any positive real $X$ or any sampling base $b > 1$ without requiring $\tau$ or shared grades $K, J \in \mathbb{A}_{\mathbb{R}}$. Identifying a genuine mechanism that forces a contradiction strictly from **shared $\tau$-grades** (rather than single-scale arithmetic bounds) remains **`OPEN`**.

---

## 7. Round 2 Verification Provenance, Lean 4 `#L`-Anchors, and Separated Governance Flags

### 7.1 Lean 4 Formalization Scope (`PROVED_IN_LEAN` vs. `PROVED_ANALYTICALLY_OUTSIDE_LEAN`)

The Pages 6–7 algebraic, Dirichlet-inversion, boundedness, entirety, and barrier-orbit structures are machine-verified with **zero `sorry`**, **zero `admit`**, **zero custom axioms**, and **zero warnings** (verified via `#print axioms` to depend exclusively on `[propext, Classical.choice, Quot.sound]`; project theorem count `852 -> 859`) in [`LimitSurvivalMonodromyBand.lean`](../../formal/RiemannScope/LimitSurvivalMonodromyBand.lean) (LF SHA-256 `b60c4d2ae586d5d164a3840d14aaf98361da6a41eb61400fd4aa27310a2f413f`):

- **Public Pages 6–7 Definitions**: [`page6ReducedDenomJ`](../../formal/RiemannScope/LimitSurvivalMonodromyBand.lean#L152), [`bandSquarefreeWeightD`](../../formal/RiemannScope/LimitSurvivalMonodromyBand.lean#L158), [`page6BandConstantC`](../../formal/RiemannScope/LimitSurvivalMonodromyBand.lean#L163), [`bandLimitCoeffA`](../../formal/RiemannScope/LimitSurvivalMonodromyBand.lean#L167), [`bandLimitInvB`](../../formal/RiemannScope/LimitSurvivalMonodromyBand.lean#L173), [`bandMobiusEulerU`](../../formal/RiemannScope/LimitSurvivalMonodromyBand.lean#L181), [`page7MellinPolyP`](../../formal/RiemannScope/LimitSurvivalMonodromyBand.lean#L189), [`bandHarmonicDiscrepancyEta`](../../formal/RiemannScope/LimitSurvivalMonodromyBand.lean#L195), [`barrier2BOrbitStep`](../../formal/RiemannScope/LimitSurvivalMonodromyBand.lean#L200).
- **Theorem 6** — [`page6_7_band_equivalence_exact_finite_identity_dirichlet_inverse_and_boundedness_tc066r`](../../formal/RiemannScope/LimitSurvivalMonodromyBand.lean#L2332-L2821): Machine-checks Lemma 1.1 (reduced-denominator band equivalence $j = m/\gcd(\ell, m)$), Theorem 1.2(1)/(3) (genuine infinite-$\ell$ `tsum` exact $L(d,M,X)$ identity and exact $W_{\log}$ collapse of $B_M(X)$), Theorem 3.2(2)/(4) (multiplicative `ArithmeticFunction` identities $u * \zeta = a$, $a * b = 1$, $b * a = 1$, $0 \le a(n)$, $|b(n)| \le a(n)$, unconditional `Summable` proofs, genuine infinite-`tsum` bidirectional $B \leftrightarrow W$ inversion & two-way boundedness equivalence), and the Tier 1 cutoff exponent inequality $X/\sqrt{M} \le X^{3/8}$ for $M \ge X^{5/4}$.
- **Theorem 7** — [`page7_signed_cutoff_edge_cases_mellin_polynomial_and_barrier_algebra_tc066r`](../../formal/RiemannScope/LimitSurvivalMonodromyBand.lean#L2844-L3030): Machine-checks Theorem 1.2(2) ($D_b(t)$ edge cases $t < 1$ and $1 \le t < 2$), Theorem 2.2(1) ($\eta(z)$ edge cases), Theorem 4.1(2) (exact Euler-factor divisor product and entirety `Differentiable ℂ (page7MellinPolyP M)`), Theorem 3.2(1) (local Euler factor $A_p(s)$ nonvanishing on $\operatorname{Re}(s) > 0$), Theorem 5.5 (Tiers 3–4 exponent crossover at $\Theta = 3/4$), and Theorem 5.6(2) (Barrier 2B orbit contraction $T(r) = 1 - r/2 \to 2/3$ and invariant window $2 - 2\alpha < 2/3 < 4\alpha - 2$ on $(2/3, 3/4]$).
- **Explicit Boundary (`PROVED_ANALYTICALLY_OUTSIDE_LEAN`)**: Infinite Poisson summation for $\Theta_q(X)$, Mellin contour shifts for $W_{\log}(Y)$ and $G_X(s_2)$ / $\widehat{H}_T(s_1)$, elementary harmonic-tail inequalities for all $z > 0$ and $Q_b(x)$, classical Vinogradov–Korobov PNT (Theorem 5.4), Littlewood's $|M(x)| \ll_\varepsilon x^{\Theta + \varepsilon}$ (Theorem 5.5), and meromorphic continuation of $\zeta(w)/\zeta(2w)$ and $S_T(s_1)$ (Theorem 5.6) are proved analytically in §§1–5 above and remain outside Lean 4.

### 7.2 Certified Arb Provenance & Consistency Verification

- **Frozen Protocol (Commit Checkpoint #1)**: `4a36012171f4f51dcf97e423b0e328b45b0bbb0e` (`data/tc_limit_survival_monodromy_band_protocol.json`, canonical `protocol_sha256` `1124f7a66a7f61015ac438673e70bf26379db71048d742b9aaa86565c4f273cc`, file LF SHA-256 `1ca7593a6376e95c5ca92465a28f9f6748e017f55546338f5d504b578d5aa385`, audited PASS in `#79`).
- **Producer + Lean Commit (Commit Checkpoint #2)**: `510beebe1169e8bdf2b94c9c83b473eb55201a47` (`LimitSurvivalMonodromyBand.lean` LF SHA-256 `b60c4d2ae586d5d164a3840d14aaf98361da6a41eb61400fd4aa27310a2f413f`).
- **Clean Formal Build Report (Commit Checkpoint #3)**: `d9f249a74a5d8f861cd129ec3a84e4240d272952` (`formal/build_report.json`, LF SHA-256 `73a1b43633286ef83b641bab420168e9deeed0c5c18472f6766695489b4b4443`, `report_hash` `827418b36eb83bbc6f0b52f7daae3b816dc339d87975fadce0568050140d7cea`, `producing_git_commit = 510beebe1169e8bdf2b94c9c83b473eb55201a47`, `project_theorem_declarations_compiled = 859`, `certification.verify_formal_build_report` = `(True, 'verified')`).
- **Regenerated Certified Artifact**: `data/tc_limit_survival_monodromy_band.json` (LF SHA-256 `26979b791826568b8825e42b0765de34645686d6a31f9ca308b34c40c9d84c46`, `git_head_commit = d9f249a74a5d8f861cd129ec3a84e4240d272952`, `present_in_formal_build_report = True`, `formal_build_report_status = "passed"`, `1,876` certified 256-bit+ outward Arb balls, `122` 5-channel separate error budgets, `28/28` fail-closed artifact mutations passing).
- **Document Consistency Check**: All `131` `tc-enclosure` tags in this document are verified against `data/tc_limit_survival_monodromy_band.json` via `tc.limit_survival_monodromy_band.verify_tc066r_review_document_consistency` (`verified = True`, `0` tag mismatches, `0` untagged numeric intervals, `0` banned half-turn tokens, `0` guardrail errors).

### 7.3 Separated Governance Decisions

1. **`SUBGATE-TC-043A`**: **`OPEN`**
2. **TC Cross-Grade Programme**: **`OPEN` (`tc_programme_proved = false`)**
3. **Riemann Hypothesis**: **`rh_proved = false`**
4. **Global Energy Improvement**: **`global_energy_improvement_claimed = false`**
5. **Unconditional Signed-Cutoff Power Saving Below $3/8$**: **`signed_cutoff_power_saving_unconditional_proved = false`**
