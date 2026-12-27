# TASK-TC-066 Appendix: Sampling-Proposal Obstruction (§6), Downstream Check & Circularity Audit (§7), Primary Literature Audit (§8A), and Conditional Transcendence Appendix (§8B)

- **Task / Epic / Parent Obligation**: `TASK-TC-066` / `EPIC-TC-042` / `SUBGATE-TC-043A` (**`OPEN`**)
- **Gate & RH Status**: `parent_subgate_status = OPEN`, `rh_proved = false`, `global_energy_improvement_claimed = false`
- **Branch / Base Commit**: `task/tc-066-trivial-zero-arithmetic-compatibility-transfer` (branched from verified `main` `07395ed226b654c6902c4470891175203f68ea39`, descendant of accepted `TC-065R` tip `e493a6525139025d14ccdf71aa9d2f347ec27463`)
- **Primary Companion Document**: [TC_066_TRIVIAL_ZERO_ARITHMETIC_COMPATIBILITY_TRANSFER.md](TC_066_TRIVIAL_ZERO_ARITHMETIC_COMPATIBILITY_TRANSFER.md) (Sections 1–5, 8 core, 9)
- **Frozen Protocol & Certified Artifact**: [data/tc_trivial_zero_arithmetic_compatibility_transfer_protocol.json](../../data/tc_trivial_zero_arithmetic_compatibility_transfer_protocol.json) (frozen Commit 1 `75282808fbcebd8e71d999f117c6ddb18fbb423d`, `protocol_sha256` `ce5d3c34519fb68c42737a06d46a058ea2c732b41fa0a91c4449d42cb8d74ef8`); [data/tc_trivial_zero_arithmetic_compatibility_transfer.json](../../data/tc_trivial_zero_arithmetic_compatibility_transfer.json) (`2,140` certified 256-bit+ outward-rounded Arb balls, `397` 5-channel error budgets, LF SHA-256 `cb5593dc72bbd4491174dbbda54e28ea4c5297799bb96cc7d10bc93cab10070d`, `formal_build_report_synced = true`, `conflicts = []`, generated against Commit 3 `749051cc66725d55c4b7e0b677fd70d2ce951f6a`)
- **Lean 4 Formalization**: [formal/RiemannScope/TrivialZeroArithmeticCompatibility.lean](../../formal/RiemannScope/TrivialZeroArithmeticCompatibility.lean) (producer Commit 2 `240886ab42889aeff9514e5fb97c955817dd5b2e`, [formal/build_report.json](../../formal/build_report.json) Commit 3 `749051cc66725d55c4b7e0b677fd70d2ce951f6a`, `report_hash` `3608e003dd98b139396df394cd10465c5c67d99b67abff35a54ec6ff75b5a4ce`, `852` compiled project theorems, `7` new public theorems, `0` `sorry`/`admit`, `0` custom axioms; specifically Theorem 5 `#L1671-L1817` for §6, Theorem 6 `#L1837-L2142` for §7, and Theorem 7 `#L2163-L2254` for §8B's logical separation firewall — with infinite series, Mellin/Fourier/Weil convergence, Stirling asymptotics, and Lindemann/Gelfond–Schneider/Schanuel explicitly separated outside Lean)
- **Circle-Constant & Variable Conventions**: Circle constant $\tau$ exclusively ($\tau = 2 \cdot \text{half-turn}$, half-turn $= \tau/2$); real algebraic grades $K, J \in \mathbb{A}_{\mathbb{R}} := \overline{\mathbb{Q}} \cap \mathbb{R}$; positive analytic scales $X, Y$; real logarithmic shift $t \in \mathbb{R}$ strictly distinct from grade $K$ (with $t = K \log \tau$ at grade $K$); complex variable $z = x + i y$ ($x, y \in \mathbb{R}$, critical line $x = 1/2$); distinct kernel notation $H_0^*(v) := v^{-5/4} h_0(v^{-1/2})$ strictly separated from the `TC-042` Mellin transform $H_0(z) = F_\tau(1/2 + z) F_\tau(1/2 - z)$.
- **Root-Rule Epistemic Discipline**: Every proposition below carries an explicit evidence class (`PROVED_IN_PAPER`, `PROVED_CONDITIONAL`, `REFUTED_WITHIN_SCOPE`, `CERTIFIED_FINITE_BENCHMARK`, `OPEN`, `UNREFEREED_EXTERNAL_CLAIM`, or `UNVERIFIED_VERBATIM_PDF_UNAVAILABLE`). Missing evidence remains explicitly marked missing.

---

## Executive Summary of Findings

| Section | Core Subject | Main Conclusion & Evidence Class |
| :--- | :--- | :--- |
| **§6** | Earlier physical-space sampling proposal vs. reflected Weil form $B$ | **`PROVED_IN_PAPER` + `REFUTED_WITHIN_SCOPE`**: Alternating dilates $g_N(u) = \sum_{n=1}^N (-1)^{n-1} \phi(u/n)/n$ satisfy $\mathcal{M}[g_N](z) = \eta_N(1-z) F_\tau(z)$ and unconditionally $\lvert B(U_t g_N, U_t g_N)\rvert = O(1/N)$ (sharply $4(N+1)B(g_N, g_N) \to C_\tau(0)$), while in physical space $g_\infty(u) = -\frac{27\tau}{32}\zeta(3) u^2 + \dots \not\equiv 0$ encodes every odd slope $\zeta(2h+1)$ via $\eta(2h+1) = (1 - 4^{-h})\zeta(2h+1)$. Any linear map $T$ into a Hilbert space $\mathcal{H}$ with $B(g, g) \ge \|Tg\|_{\mathcal{H}}^2$ on the rational grade span and integrable continuous orbit $V(t) = T(U_t \phi) \in C(\mathbb{R}; \mathcal{H}) \cap L^1(\mathbb{R}; \mathcal{H})$ must satisfy $T \equiv 0$ on the grade span. This unconditionally refutes lower-bound domination $B(g, g) \ge c\|Tg\|^2$ for the reciprocal sampler, its Fourier partner, and any bounded linear processing of their direct sum, while leaving upper bounds and subtracting bounded sampled correlations from $C_\tau(K)$ open. |
| **§7** | Downstream kernel $H_0^*$, Pochhammer series, circularity, and `TC-065R` premises | **`PROVED_IN_PAPER` + `CIRCULARITY_DETECTED`**: Exact algebra confirms $512(c_0, \dots, c_6) = (-648, 58380, -765240, 3440745, -6787935, 6081075, -2027025)$, $\int_0^\infty H_0^*(v)\,dv = 2 H_0(1/2) = 0$, exact Mellin factorization $\int_0^\infty H_0^*(v) v^s\,dv = -\frac{s^3(2s-1)^3}{16\sqrt{\tau/2}}\Gamma(s+1)\Gamma(3/2-s)$, exact finite-endpoint correction $\frac{27}{64} X^{-5/2} + O(X^{-9/2})$, and $|d_m| \le C/[(m+1)^{5/4}\log(m+2)] \implies D_m = O((m+1)^{-5/4}) \implies \sup_{X \ge 1}|W(X)| < \infty$. **Circularity**: $\sum_{m \ge 0} \frac{((3-z)/2)_m}{m!} d_m = \log(\frac{z-1}{z}\zeta(z))$ on $\operatorname{Re}(z) > 3$; even $d_m = O_\varepsilon((m+1)^{-5/4 + \varepsilon})$ ($\forall \varepsilon > 0$) analytically continues $\log(\frac{z-1}{z}\zeta(z))$ to $\operatorname{Re}(z) > 1/2$ and hence **proves RH directly**. `TC-065R` directional premises (`PREM-04..06`, `PREM-09`, and the `PREM-07` firewall on the complete-observable branch) are audited verbatim. |
| **§8A** | Primary literature audit (`arXiv:0707.2406`, `arXiv:2612.11934`, `openai/math` Family 382) | Verified bibliographic/abstract/repository details: Beltraminelli–Merlini (`arXiv:0707.2406`, *Albanian J. Math.* 2008) matches the Pochhammer $\log((s-1)\zeta(s))$ RH-criterion framework, with verbatim PDF inspection of eq. (3.6) marked `UNVERIFIED_VERBATIM_PDF_UNAVAILABLE`; Connes–Kastoris (`arXiv:2612.11934`) proves $\varepsilon_\lambda \le C \delta_4(\lambda)(\log\lambda)^3$ via the Weil radical map $\mathcal{E}(f)(u) = u^{1/2}\sum_{n\ge 1} f(nu)$ and Gevrey $s > 1$ smoothing; `openai/math` Family 382 (Dec 2026, 8 manuscripts incl. Schanuel and odd zeta independence) is strictly classified as **`UNREFEREED_EXTERNAL_CLAIM`** (`review: status: unchecked`, raw research data; Lean compilation does not substitute for mathematical peer review). |
| **§8B** | Conditional Transcendence Appendix (strictly separated) | **`PROVED_CONDITIONAL` (under Schanuel)**: Re-verifies `TC-028`'s two-case Schanuel proof (noting $\log\tau$ independence in both cases), extends injectivity of $\operatorname{ev}_\tau$ to coefficients in $\overline{\mathbb{Q}}(\log\tau, \log p_1, \dots, \log p_s)$ via a two-step Schanuel argument, proves conditional separation $n^{\tau^{-K}} \ne m \tau^J$ for all $n > 1, m \ge 1, K \in \mathbb{A}_{\mathbb{R}} \setminus \{0\}, J \in \mathbb{A}_{\mathbb{R}}$, proves that separation alone supplies **zero** implication from $H$, and separates rational powers $K \in \mathbb{Q}$ from irrational algebraic powers $K \in \mathbb{A}_{\mathbb{R}} \setminus \mathbb{Q}$ for $\zeta(2h+1)/\tau^K$. |

---

## Section 6: Obstruction to the Earlier Sampling Proposal

### 6.1 Canonical Seed, Dilation Action, Fourier Self-Duality, and Reflected Weil Form $B$

We adopt the exact canonical squared pole-regularized theta seed audited in `TASK-TC-042` ([tc/canonical_theta_correlation_bound.py](../../tc/canonical_theta_correlation_bound.py)) and `TASK-TC-050` ([tc/faithful_tau_arithmetic_spectral_realization.py](../../tc/faithful_tau_arithmetic_spectral_realization.py)):
$$\phi(u) := \left(r^4 - 7 r^3 + \frac{41}{4} r^2 - \frac{9}{4} r\right) e^{-r}, \qquad r := \frac{\tau}{2} u^2 \quad (u \in \mathbb{R}),$$
obtained as $\phi(u) = \Phi_1^{(2)}(u) = (P(D)^2 G_t)(u)\big|_{t=1}$ where $G_t(u) = t^{1/4} e^{-(\tau/2) t u^2}$, $D = t \frac{\partial}{\partial t}$, and $P(D) = D^2 - \frac{1}{16}$. Define on $u > 0$:
- the multiplicative seed $\psi(u) := u^{1/2} \phi(u) \in L^2(\mathbb{R}_{>0}, \frac{du}{u})$ (matching `psi_tau` in `TC-042`),
- the unitary dilation group $(U_t f)(u) := e^{-t/2} f(e^{-t} u)$ on $L^2(\mathbb{R}_{>0}, du)$ (equivalently $(U_t f)$ on $\mathbb{R}$ for even $f$, with grade specialization $t = K \log \tau$, $e^t = \tau^K = a_K$),
- the multiplicative Mellin transform $\mathcal{M}[f](z) := \int_0^\infty f(u) u^z \frac{du}{u} = \int_0^\infty f(u) u^{z-1}\,du$, and
- the $\tau$-normalized Fourier transform $(\mathcal{F}_\tau f)(y) := \int_{-\infty}^\infty f(u) e^{-i \tau u y}\,du$ on even functions on $\mathbb{R}$.

**Proposition 6.1 (Exact Mellin, Dilation, and Self-Duality Identities — `PROVED_IN_PAPER`, verified symbolically in SymPy).**
1. **Mellin transform of $\phi$**: For $\operatorname{Re}(z) > -2$,
   $$\mathcal{M}[\phi](z) = F_\tau(z) := \frac{z^2 (z - 1)^2}{32}\left(\frac{\tau}{2}\right)^{-z/2}\Gamma\!\left(\frac{z}{2}\right),$$
   which is holomorphic on $\operatorname{Re}(z) > -2$, vanishes to order $1$ at $z = 0$ ($F_\tau(0) = 0, F_\tau'(0) = \frac{1}{16}$) and to order $2$ at $z = 1$ ($F_\tau(1) = F_\tau'(1) = 0, F_\tau''(1) = \frac{1}{16}$), and is strictly nonzero throughout the open critical strip $0 < \operatorname{Re}(z) < 1$.
2. **Dilation covariance on Mellin and multiplicative coordinates**:
   $$u^{1/2} (U_t \phi)(u) = \psi(e^{-t} u), \qquad \mathcal{M}[U_t f](z) = \int_0^\infty e^{-t/2} f(e^{-t} u) u^{z-1}\,du = e^{t(z - 1/2)} \mathcal{M}[f](z).$$
3. **Exact $\tau$-Fourier self-duality**: Since $\mathcal{F}_\tau(G_t) = G_{t^{-1}}$ and the reflection $t \mapsto t^{-1}$ sends $D \mapsto -D$ while fixing $P(D) = D^2 - \frac{1}{16}$,
   $$\mathcal{F}_\tau(\phi) = +\phi, \qquad \mathcal{F}_\tau(U_t \phi) = U_{-t}(\mathcal{F}_\tau \phi) = U_{-t} \phi \qquad (\forall t \in \mathbb{R}).$$
   (Independently verified by differentiating the even Gaussian $\int_{-\infty}^\infty u^{2j} e^{-(\tau/2)u^2} e^{-i\tau u y}\,du = \frac{(-1)^j}{\tau^{2j}} \frac{d^{2j}}{dy^{2j}} e^{-(\tau/2) y^2}$, giving $\mathcal{F}_\tau(\phi)(y) - \phi(y) \equiv 0$.)

**Full Reflected Weil Form $B$**: For admissible functions $f_1, f_2$ (including all finite linear combinations of real dilates $U_t \phi$), let $\psi_j(u) := u^{1/2} f_j(u)$ on $u > 0$, define the multiplicative involution $\psi_2^*(u) := \overline{\psi_2(1/u)}$, and set the multiplicative convolution $(\psi_1 * \psi_2^*)(x) := \int_0^\infty \psi_1(xy)\overline{\psi_2(y)}\frac{dy}{y}$. Since $\mathcal{M}[\psi_2^*](w) = \overline{\mathcal{M}[\psi_2](-\overline{w})} = \overline{\mathcal{M}[f_2](1 - \overline{z})}$ at $z = 1/2 + w$, the reflected Weil sesquilinear form in the `TC-042` normalization is
$$B(f_1, f_2) := W_\xi(\psi_1 * \psi_2^*) = \sum_{\rho} m_\rho \, \mathcal{M}[f_1](\rho) \, \overline{\mathcal{M}[f_2](1 - \overline{\rho})},$$
where the sum runs over distinct nontrivial zeros $\rho$ of $\zeta$ with exact multiplicity $m_\rho = \operatorname{ord}_\xi(\rho) \ge 1$ (equivalently over all nontrivial zeros counted with multiplicity).

Two exact structural properties hold **unconditionally** (with zero RH or simplicity assumption):
- **Exact pole annihilation**: Whenever $f_1, f_2$ lie in the finite span of $\{U_t \phi : t \in \mathbb{R}\}$, $\mathcal{M}[f_j](z)$ is a finite exponential-polynomial multiple of $F_\tau(z)$ and therefore vanishes at $z = 0$ (order $\ge 1$) and $z = 1$ (order $\ge 2$). Consequently, the Mellin transform of $\psi_1 * \psi_2^*$ vanishes to order $\ge 3$ at $z = 0$ and $z = 1$, so the boundary/pole terms of the Weil explicit formula at $s = 0$ and $s = 1$ vanish **identically**!
- **Unconditional shift invariance**: For every $t \in \mathbb{R}$,
  $$e^{t(\rho - 1/2)} \overline{e^{t(1 - \overline{\rho} - 1/2)}} = e^{t(\rho - 1/2)} e^{t(1/2 - \rho)} = 1 \implies B(U_t f_1, U_t f_2) = B(f_1, f_2).$$
  At $f_1 = U_{K \log \tau} \phi$ and $f_2 = \phi$, since $\phi$ is real-valued ($\overline{F_\tau(1-\overline{\rho})} = F_\tau(1-\rho)$), we recover the `TC-042` correlation function identically:
  $$B(U_{K \log \tau}\phi, \phi) = \sum_\rho m_\rho \, \tau^{K(\rho - 1/2)} F_\tau(\rho) F_\tau(1 - \rho) = C_\tau(K), \qquad B(\phi, \phi) = C_\tau(0).$$
  From `TC-042`'s certified artifact ([data/tc_canonical_theta_correlation_bound.json](../../data/tc_canonical_theta_correlation_bound.json)) and `TC-066`'s live cross-check (`C_tau_0_live_matches_TC042 = true`),
  $C_\tau(0) \in$ `[9.50479811790966e-4 +/- 1.15e-19]` <!-- tc-enclosure: observable="C_tau_0_certified" params="" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.C_tau_0_certified" -->.

---

### 6.2 Alternating Dilates $g_N$, Uniform Double-Difference Tail Bound, and $|B(U_t g_N, U_t g_N)| = O(1/N)$

For each integer $N \ge 1$, define the finite alternating combination and Dirichlet eta partial sum
$$g_N(u) := \sum_{n=1}^N (-1)^{n-1} \frac{\phi(u/n)}{n} = \sum_{n=1}^N (-1)^{n-1} n^{-1/2} (U_{\log n} \phi)(u), \qquad \eta_N(z) := \sum_{n=1}^N (-1)^{n-1} n^{-z}.$$

**Lemma 6.2 (Exact Mellin Multiplier & Analytic Limit — `PROVED_IN_PAPER`).**
1. For every $N \ge 1$ and $\operatorname{Re}(z) > -2$, substituting $v = u/n$ ($u = n v, du = n\,dv$) gives
   $$\mathcal{M}[g_N](z) = \sum_{n=1}^N \frac{(-1)^{n-1}}{n} \int_0^\infty \phi(u/n) u^{z-1}\,du = \sum_{n=1}^N (-1)^{n-1} n^{z-1} F_\tau(z) = \eta_N(1 - z) F_\tau(z),$$
   and hence $\mathcal{M}[U_t g_N](z) = e^{t(z - 1/2)} \eta_N(1 - z) F_\tau(z)$ for all $t \in \mathbb{R}$.
2. On the open half-plane $x = \operatorname{Re}(z) > 0$, $\eta_N(z)$ converges (uniformly on compact subsets) to the entire Dirichlet eta function $\eta(z) = (1 - 2^{1-z})\zeta(z)$. At every genuine nontrivial zero $\rho$ of $\zeta$, we have $0 < \operatorname{Re}(\rho) < 1$ and $0 < \operatorname{Re}(1 - \rho) < 1$ together with $\zeta(\rho) = \zeta(1 - \rho) = 0$; since $1 - 2^{1-z}$ is entire,
   $$\eta(\rho) = 0, \qquad \eta(1 - \rho) = 0.$$
3. Since $g_N$ is real-valued ($\overline{\eta_N(\overline{\rho})} = \eta_N(\rho)$), the full reflected Weil form satisfies unconditionally for every $t \in \mathbb{R}$:
   $$B(U_t g_N, U_t g_N) = B(g_N, g_N) = \sum_{\rho} m_\rho \, \eta_N(1 - \rho)\,\eta_N(\rho)\, F_\tau(\rho) F_\tau(1 - \rho).$$

**Lemma 6.3 (Uniform Strip Alternating-Tail Estimate via Two Differences / Double Abel Summation — `PROVED_IN_PAPER`).**
*For every $z = x + i y \in \mathbb{C}$ with $x = \operatorname{Re}(z) > 0$ and every integer $N \ge 1$, the alternating remainder $R_N(z) := \eta(z) - \eta_N(z) = \sum_{n=N+1}^\infty (-1)^{n-1} n^{-z}$ satisfies the exact two-difference identity*
$$R_N(z) = \frac{(-1)^N}{2} (N+1)^{-z} + \frac{(-1)^N}{4} \bigl((N+1)^{-z} - (N+2)^{-z}\bigr) + \frac{1}{4} \sum_{n=N+1}^\infty (-1)^{n-1} \bigl(n^{-z} - 2(n+1)^{-z} + (n+2)^{-z}\bigr),$$
*and consequently the $x$-uniform estimate (with **no** $1/x$ singularity as $x \to 0^+$)*
$$|R_N(z)| \le (N+1)^{-x}\left(\frac{1}{2} + \frac{|z|}{4(N+1)} + \frac{|z|(|z| + 1)}{4 N}\right).$$

*Proof.* Put $a_n := n^{-z}$ and forward difference $\Delta a_n := a_n - a_{n+1}$. Because $a_n \to 0$ as $n \to \infty$ for $x > 0$, pairing shifted tails gives the single-difference (first Abel/Euler summation) identity
$$2 R_N(z) = \sum_{n=N+1}^\infty (-1)^{n-1} a_n + \sum_{n=N+1}^\infty (-1)^{n-1} a_n = (-1)^N a_{N+1} + \sum_{n=N+1}^\infty (-1)^{n-1} (a_n - a_{n+1}),$$
since the coefficient of $a_n$ for $n \ge N+2$ is $(-1)^{n-1} - (-1)^{n-2} = 2(-1)^{n-1}$. Applying the exact same identity a second time to the convergent series $\sum_{n=N+1}^\infty (-1)^{n-1} \Delta a_n$ (using $|\Delta a_n| \le |z| n^{-x-1} \to 0$) yields
$$\sum_{n=N+1}^\infty (-1)^{n-1} \Delta a_n = \frac{(-1)^N}{2} \Delta a_{N+1} + \frac{1}{2} \sum_{n=N+1}^\infty (-1)^{n-1} \Delta^2 a_n, \qquad \Delta^2 a_n = a_n - 2 a_{n+1} + a_{n+2},$$
which substitutes directly into $R_N(z) = \frac{(-1)^N}{2} a_{N+1} + \frac{1}{2}\sum_{n=N+1}^\infty (-1)^{n-1} \Delta a_n$ to give the claimed identity.

Now bound each of the three pieces using exact integral representations of the differences for $n \ge N+1 \ge 2$ and $x > 0$:
1. $|a_{N+1}| = (N+1)^{-x}$.
2. $|\Delta a_{N+1}| = \left|z \int_{N+1}^{N+2} u^{-z-1}\,du\right| \le |z| (N+1)^{-x-1}$.
3. $|\Delta^2 a_n| = \left|z(z+1) \int_0^1 \int_0^1 (n + u_1 + u_2)^{-z-2}\,du_1\,du_2\right| \le |z|(|z|+1)\, n^{-x-2}$.
   Summing over $n \ge N+1 \ge 2$ gives
   $$\sum_{n=N+1}^\infty n^{-x-2} \le (N+1)^{-x} \sum_{n=N+1}^\infty \frac{1}{n^2} < (N+1)^{-x} \sum_{n=N+1}^\infty \left(\frac{1}{n-1} - \frac{1}{n}\right) = \frac{(N+1)^{-x}}{N}.$$
Combining the three bounds proves the stated inequality. Notice why **two** differences are essential: a single difference leaves $\sum_{n \ge N+1} n^{-x-1} \approx N^{-x}/x$, which blows up as $x \to 0^+$; the second difference raises the decay power from $x+1$ to $x+2$, making the bound completely uniform on the open strip $0 < x < 1$ (and indeed uniformly on $x \ge 0$ for compact subsets in $y$). $\blacksquare$

**Theorem 6.4 (Unconditional $O(1/N)$ Weil-Form Decay and Sharp Asymptotic — `PROVED_IN_PAPER`).**
*Unconditionally (without assuming RH or simplicity of zeros), there exists an explicit constant $C_{\mathrm{tail}} > 0$ such that for every integer $N \ge 1$ and every $t \in \mathbb{R}$,*
$$|B(U_t g_N, U_t g_N)| = |B(g_N, g_N)| \le \frac{C_{\mathrm{tail}}}{N + 1} = O\!\left(\frac{1}{N}\right),$$
*and more sharply,*
$$B(U_t g_N, U_t g_N) = \frac{C_\tau(0)}{4(N + 1)} + O\!\left(\frac{1}{N^2}\right) \qquad (N \to \infty).$$

*Proof.*
1. **Unconditional exponent cancellation at every nontrivial zero**: For every nontrivial zero $\rho = x_\rho + i \gamma_\rho$, $0 < x_\rho < 1$, and by Lemma 6.2, $\eta_N(\rho) = -R_N(\rho)$ and $\eta_N(1 - \rho) = -R_N(1 - \rho)$. Multiplying the two bounds from Lemma 6.3 cancels $x_\rho$ identically:
   $$(N+1)^{-x_\rho} (N+1)^{-(1 - x_\rho)} = (N+1)^{-1},$$
   giving
   $$|\eta_N(\rho)\,\eta_N(1 - \rho)| \le \frac{1}{N+1}\left(\frac{1}{2} + \frac{|\rho| + |\rho|(|\rho|+1)}{4}\right)\left(\frac{1}{2} + \frac{|1-\rho| + |1-\rho|(|1-\rho|+1)}{4}\right) \ll \frac{(1 + |\gamma_\rho|)^4}{N+1}.$$
2. **Convergence of the full gamma-weighted zero sum and archimedean/pole cancellation**: As established in §6.1, all pole terms at $s = 0, 1$ vanish identically for every finite $N$ because $F_\tau(0) = F_\tau(1) = 0$ and $\eta_N(1-z)$ is entire; the archimedean term and prime-power sum in $W_\xi(\psi_{g_N} * \psi_{g_N}^*)$ equal the absolutely convergent spectral sum $\sum_\rho m_\rho \eta_N(1-\rho)\eta_N(\rho) F_\tau(\rho) F_\tau(1-\rho)$ by the `TC-042` explicit formula for finite linear combinations of $h_0(\lambda x)$. By Stirling's asymptotic for $\Gamma(z/2)$ uniformly on the closed critical strip $0 \le x \le 1$,
   $$|F_\tau(x + i y)| \ll (1 + |y|)^{(7 + x)/2} e^{-(\tau/8)|y|}, \qquad |F_\tau(1 - x - i y)| \ll (1 + |y|)^{(8 - x)/2} e^{-(\tau/8)|y|},$$
   so their product satisfies the $x$-uniform exponential decay bound
   $$|F_\tau(\rho) F_\tau(1 - \rho)| \ll (1 + |\gamma_\rho|)^{15/2} e^{-(\tau/4)|\gamma_\rho|}.$$
   By the unconditional Riemann–von Mangoldt zero-counting estimate, the number of zeros (counted with multiplicity $m_\rho$) with $T \le |\gamma_\rho| < T + 1$ is $O(\log(T + 2))$. Therefore the weighted sum
   $$\sum_\rho m_\rho (1 + |\gamma_\rho|)^4 |F_\tau(\rho) F_\tau(1 - \rho)| \ll \sum_{T=0}^\infty \log(T+2)\,(1+T)^{23/2} e^{-(\tau/4) T} < \infty$$
   converges absolutely and unconditionally, establishing $|B(g_N, g_N)| \le C_{\mathrm{tail}}/(N+1)$.
3. **Sharp leading asymptotic**: Expanding $R_N(\rho) R_N(1 - \rho)$ from Lemma 6.3 yields
   $$R_N(\rho) R_N(1 - \rho) = \frac{((-1)^N)^2}{4}(N+1)^{-\rho}(N+1)^{-(1-\rho)} + O\!\left(\frac{(1 + |\gamma_\rho|)^4}{(N+1)^2}\right) = \frac{1}{4(N+1)} + O\!\left(\frac{(1 + |\gamma_\rho|)^4}{(N+1)^2}\right),$$
   because the leading phase $(N+1)^{-\rho}(N+1)^{-(1-\rho)} = (N+1)^{-1}$ is completely independent of $\rho$! Summing against $m_\rho F_\tau(\rho) F_\tau(1-\rho)$ gives $B(g_N, g_N) = \frac{C_\tau(0)}{4(N+1)} + O(N^{-2})$. $\blacksquare$

*Certified 256-bit+ Arb verification ([data/tc_trivial_zero_arithmetic_compatibility_transfer.json](../../data/tc_trivial_zero_arithmetic_compatibility_transfer.json), `section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks`, using the 29 Turing-certified critical-line zeros from `TC-042` with unconditional off-critical tail bound $< 10^{-51}$)*:

| $N$ | Split | Certified $B(U_t g_N, U_t g_N)$ | Certified $4(N + 1)\, B(U_t g_N, U_t g_N) / C_\tau(0)$ |
| :---: | :--- | :--- | :--- |
| `50` | `SEEN_DIAGNOSTIC` | `[4.79833939761e-6 +/- 2.65e-18]` <!-- tc-enclosure: observable="B_Ut_gN" params="N=50" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.seen_diagnostics[0].B_Ut_gN" --> | `[1.02986010325 +/- 4.02e-12]` <!-- tc-enclosure: observable="four_N_plus_1_B_over_C_tau_0" params="N=50" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.seen_diagnostics[0].four_N_plus_1_B_over_C_tau_0" --> |
| `100` | `SEEN_DIAGNOSTIC` | `[2.37606793085e-6 +/- 3.25e-18]` <!-- tc-enclosure: observable="B_Ut_gN" params="N=100" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.seen_diagnostics[1].B_Ut_gN" --> | `[1.00994406420 +/- 1.97e-12]` <!-- tc-enclosure: observable="four_N_plus_1_B_over_C_tau_0" params="N=100" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.seen_diagnostics[1].four_N_plus_1_B_over_C_tau_0" --> |
| `15` | `FRESH_UNSEEN` | `[1.89596883602e-5 +/- 1.26e-17]` <!-- tc-enclosure: observable="B_Ut_gN" params="N=15" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.fresh_unseen[0].B_Ut_gN" --> | `[1.27663948250 +/- 5.05e-13]` <!-- tc-enclosure: observable="four_N_plus_1_B_over_C_tau_0" params="N=15" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.fresh_unseen[0].four_N_plus_1_B_over_C_tau_0" --> |
| `30` | `FRESH_UNSEEN` | `[8.22214606291e-6 +/- 4.21e-19]` <!-- tc-enclosure: observable="B_Ut_gN" params="N=30" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.fresh_unseen[1].B_Ut_gN" --> | `[1.07266466805 +/- 2.31e-12]` <!-- tc-enclosure: observable="four_N_plus_1_B_over_C_tau_0" params="N=30" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.fresh_unseen[1].four_N_plus_1_B_over_C_tau_0" --> |
| `60` | `FRESH_UNSEEN` | `[3.98148353987e-6 +/- 4.40e-18]` <!-- tc-enclosure: observable="B_Ut_gN" params="N=60" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.fresh_unseen[2].B_Ut_gN" --> | `[1.02209638929 +/- 2.77e-12]` <!-- tc-enclosure: observable="four_N_plus_1_B_over_C_tau_0" params="N=60" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.fresh_unseen[2].four_N_plus_1_B_over_C_tau_0" --> |
| `120` | `FRESH_UNSEEN` | `[1.97872547220e-6 +/- 3.88e-18]` <!-- tc-enclosure: observable="B_Ut_gN" params="N=120" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.fresh_unseen[3].B_Ut_gN" --> | `[1.00759965300 +/- 1.22e-12]` <!-- tc-enclosure: observable="four_N_plus_1_B_over_C_tau_0" params="N=120" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.fresh_unseen[3].four_N_plus_1_B_over_C_tau_0" --> |
| `240` | `FRESH_UNSEEN` | `[9.88875624092e-7 +/- 2.55e-19]` <!-- tc-enclosure: observable="B_Ut_gN" params="N=240" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.fresh_unseen[4].B_Ut_gN" --> | `[1.00294197709 +/- 2.82e-12]` <!-- tc-enclosure: observable="four_N_plus_1_B_over_C_tau_0" params="N=240" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.fresh_unseen[4].four_N_plus_1_B_over_C_tau_0" --> |
| `480` | `FRESH_UNSEEN` | `[4.94633084904e-7 +/- 3.48e-19]` <!-- tc-enclosure: observable="B_Ut_gN" params="N=480" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.fresh_unseen[5].B_Ut_gN" --> | `[1.00125646389 +/- 2.08e-12]` <!-- tc-enclosure: observable="four_N_plus_1_B_over_C_tau_0" params="N=480" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.fresh_unseen[5].four_N_plus_1_B_over_C_tau_0" --> |

*Lean 4 Formalization Scope (§6)*: [Theorem 5](../../formal/RiemannScope/TrivialZeroArithmeticCompatibility.lean#L1671-L1817) (`double_abel_alternating_tail_physical_leading_coeff_and_hilbert_annihilator_tc066`) machine-checks the exact single- and double-Abel finite summation identities and triangle bound, the all-$h$ seed Taylor polynomial factor $h^2(2h+1)^2/4$ and exact $h = 1\dots 4$ physical coefficients $(-27/32, 375/128, -9261/4096, 6885/8192)$, nonvanishing $1 - 2^{1/2 + i\xi} \neq 0$ for all $\xi \in \mathbb{R}$, the normed-space continuous dense-support annihilator theorem, and the $O(1/N)$ squeeze; infinite-series Weil explicit-formula convergence, Fourier inversion, and Stirling tail bounds remain analytically proved in this paper (`PROVED_IN_PAPER`, outside Lean).

**Passage from Real Shifts $\log n$ to Admissible Rational Grades $K \in \mathbb{Q}$ (NO Algebraicity Claim for $\log n / \log \tau$)**:
In $g_N = \sum_{n=1}^N (-1)^{n-1} n^{-1/2} U_{\log n}\phi$, the shifts $t_n = \log n$ correspond to real grade indices $K_n = \frac{\log n}{\log \tau}$. For every integer $n \ge 2$, $K_n \notin \mathbb{Q}$ unconditionally by Lindemann's theorem (1882) (since $\frac{\log n}{\log \tau} = p/q \implies \tau^p = n^q \in \mathbb{Z}$, contradicting transcendence of $\tau$), and whether $K_n \in \mathbb{A}_{\mathbb{R}}$ is open (and false under Schanuel's conjecture; see §8B). **We make NO claim that $\log n / \log \tau$ is rational or algebraic.**

Instead, fix any integer $N \ge 1$ and any tolerance $\varepsilon > 0$. By density of $\mathbb{Q}$ in $\mathbb{R}$, for each $n \in \{1, \dots, N\}$ pick rational grades $K_{n,\varepsilon} \in \mathbb{Q} \subset \mathbb{A}_{\mathbb{R}}$ with shifts $t_{n,\varepsilon} := K_{n,\varepsilon}\log\tau$ arbitrarily close to $\log n$, and define the admissible rational-grade combination
$$\tilde{g}_{N,\varepsilon} := \sum_{n=1}^N (-1)^{n-1} n^{-1/2} U_{t_{n,\varepsilon}}\phi \in \operatorname{span}_{\mathbb{R}}\{U_{K\log\tau}\phi : K \in \mathbb{Q}\}.$$
Because $B(\tilde{g}_{N,\varepsilon}, \tilde{g}_{N,\varepsilon}) = \sum_{m,n=1}^N (-1)^{m+n} (mn)^{-1/2} C_\tau((t_{m,\varepsilon} - t_{n,\varepsilon})/\log\tau)$ is a **finite** linear combination of the continuous (indeed real-analytic) correlation function $C_\tau$, we have $\lim_{\max_n |t_{n,\varepsilon}-\log n|\to 0} B(\tilde{g}_{N,\varepsilon}, \tilde{g}_{N,\varepsilon}) = B(g_N, g_N)$. Likewise, $(t, u) \mapsto (U_t\phi)(u)$ is smooth on $\mathbb{R} \times \mathbb{R}$ and $t \mapsto U_t\phi$ is continuous in every Hilbert norm considered in §6.4 (e.g., pointwise evaluation, $L^2(\mathbb{R}_{>0}, du)$, and the reciprocal sampler $\ell^2$ norm). Choosing $\varepsilon = 1/N$ therefore yields a sequence of genuine **rational-grade** finite combinations $\tilde{g}_N \in \operatorname{span}\{U_{K\log\tau}\phi : K \in \mathbb{Q}\}$ satisfying $|B(\tilde{g}_N, \tilde{g}_N)| = O(1/N) \to 0$ while matching $g_N$ arbitrarily closely in physical space and in Hilbert norm.

---

### 6.3 Physical-Space Limiting Series $g_\infty$, Exact Odd-Slope Taylor Expansion, and Grade-0 Comparison

Consider the physical-space limiting series
$$g_\infty(u) := \sum_{n=1}^\infty (-1)^{n-1} \frac{\phi(u/n)}{n} \qquad (u \in \mathbb{R}).$$

**Proposition 6.5 (Exact Taylor Expansion of $\phi$ and $g_\infty$ via All Odd Slopes $\zeta(2h+1)$ — `PROVED_IN_PAPER`, verified symbolically in SymPy).**
1. **Exact Taylor series of $\phi$**: Since $G_t(u) = t^{1/4} e^{-(\tau/2) t u^2} = \sum_{h=0}^\infty \frac{(-1)^h}{h!} t^{h + 1/4} \left(\frac{\tau}{2} u^2\right)^h$ and the Euler operator $D = t \partial_t$ acts on $t^{h + 1/4}$ by multiplication by $h + \frac{1}{4}$, the squared pole annihilator $P(D)^2 = (D^2 - \frac{1}{16})^2$ multiplies the $h$-th term by
   $$\left(\left(h + \frac{1}{4}\right)^2 - \frac{1}{16}\right)^2 = \left(h^2 + \frac{h}{2}\right)^2 = \frac{h^2 (2h + 1)^2}{4},$$
   vanishing at $h = 0$ and giving the globally convergent power series
   $$\phi(u) = \sum_{h=1}^\infty a_h \left(\frac{\tau}{2}\right)^h u^{2h}, \qquad a_h = \frac{(-1)^h h^2 (2h + 1)^2}{4\, h!} \neq 0 \quad (\forall h \ge 1).$$
2. **Absolute convergence and exact odd-slope Taylor expansion of $g_\infty$**: For every $u \in \mathbb{C}$, the double sum $\sum_{n=1}^\infty \sum_{h=1}^\infty |a_h| (\tau/2)^h |u|^{2h} n^{-(2h+1)} \le \zeta(3) \sum_{h=1}^\infty |a_h| (\tau/2)^h |u|^{2h} < \infty$ converges absolutely (since $2h+1 \ge 3$ for all $h \ge 1$). Therefore $g_\infty$ is an **entire even function** on $\mathbb{C}$, and Fubini's theorem yields
   $$g_\infty(u) = \sum_{h=1}^\infty a_h \left(\frac{\tau}{2}\right)^h \eta(2h + 1)\, u^{2h} = \sum_{h=1}^\infty \frac{(-1)^h h^2 (2h + 1)^2 (1 - 4^{-h})}{4\, h!\, 2^h}\, \tau^h\, \zeta(2h + 1)\, u^{2h},$$
   where $\eta(2h + 1) = (1 - 2^{-2h})\zeta(2h + 1) = (1 - 4^{-h})\zeta(2h + 1)$.

Every normalized trivial-zero odd slope $S_h(0) = \zeta(2h + 1)$ ($h \ge 1$, from §4) enters explicitly as the $u^{2h}$ Taylor coefficient of $g_\infty(u)$, weighted by the exact rational alternating factor $(1 - 4^{-h})$ and nonzero algebraic/power prefactor:

| $h$ | Exact $u^{2h}$ coefficient of $g_\infty(u)$ | Numerical value (256-bit Arb) |
| :---: | :--- | :--- |
| `1` | $-\dfrac{27}{32}\,\tau\,\zeta(3)$ | `-6.372629667275...` |
| `2` | $+\dfrac{375}{128}\,\tau^2\,\zeta(5)$ | `+119.9304695599...` |
| `3` | $-\dfrac{9261}{4096}\,\tau^3\,\zeta(7)$ | `-565.5207344897...` |
| `4` | $+\dfrac{6885}{8192}\,\tau^4\,\zeta(9)$ | `+1312.516686912...` |
| `5` | $-\dfrac{206305}{1048576}\,\tau^5\,\zeta(11)$ | `-1927.630336671...` |

**Nonvanishing at sufficiently small reciprocal arguments**: Because the leading coefficient $-\frac{27\tau}{32}\zeta(3) \approx -6.37263 \ne 0$, we have $u^{-2} g_\infty(u) \to -\frac{27\tau}{32}\zeta(3) < 0$ as $u \to 0^+$. Hence there exists $k_0 \ge 1$ such that $g_\infty(1/k) < 0$ (strictly nonzero) for every integer $k \ge k_0$. Certified 256-bit+ outward-rounded Arb evaluations (`section_5_sampling_proposal_obstruction.physical_series_and_grade0_comparison.nonzero_reciprocal_evaluations`) confirm strict nonvanishing across all tested reciprocals (with asymptotic dominance of the leading $-\frac{27\tau}{32}\zeta(3) k^{-2}$ term for $k \ge 4$):
- `SEEN_DIAGNOSTIC`: $g_\infty(1) \in$ `[-1.40618886350 +/- 9.63e-13]` <!-- tc-enclosure: observable="g_inf_1_over_k" params="k=1" json_path="section_5_sampling_proposal_obstruction.physical_series_and_grade0_comparison.nonzero_reciprocal_evaluations[0].g_inf_1_over_k" -->, $g_\infty(1/2) \in$ `[0.720324479478 +/- 2.95e-13]` <!-- tc-enclosure: observable="g_inf_1_over_k" params="k=2" json_path="section_5_sampling_proposal_obstruction.physical_series_and_grade0_comparison.nonzero_reciprocal_evaluations[1].g_inf_1_over_k" -->, $g_\infty(1/10) \in$ `[-0.0522858360331 +/- 4.07e-14]` <!-- tc-enclosure: observable="g_inf_1_over_k" params="k=10" json_path="section_5_sampling_proposal_obstruction.physical_series_and_grade0_comparison.nonzero_reciprocal_evaluations[2].g_inf_1_over_k" --> (vs. leading term $-0.06372630$);
- Frozen pre-run `FRESH_UNSEEN` (note: $k \in \{3, 4, 5\}$ were also spot-checked post-protocol-freeze during Phase 1, while $k \in \{7, 12\}$ remained completely untouched until the frozen-protocol run): $g_\infty(1/3) \in$ `[0.167707770647 +/- 1.07e-13]` <!-- tc-enclosure: observable="g_inf_1_over_k" params="k=3" json_path="section_5_sampling_proposal_obstruction.physical_series_and_grade0_comparison.nonzero_reciprocal_evaluations[3].g_inf_1_over_k" -->, $g_\infty(1/4) \in$ `[-0.0495733289844 +/- 3.46e-14]` <!-- tc-enclosure: observable="g_inf_1_over_k" params="k=4" json_path="section_5_sampling_proposal_obstruction.physical_series_and_grade0_comparison.nonzero_reciprocal_evaluations[4].g_inf_1_over_k" -->, $g_\infty(1/5) \in$ `[-0.0960390549657 +/- 4.57e-14]` <!-- tc-enclosure: observable="g_inf_1_over_k" params="k=5" json_path="section_5_sampling_proposal_obstruction.physical_series_and_grade0_comparison.nonzero_reciprocal_evaluations[5].g_inf_1_over_k" -->, $g_\infty(1/7) \in$ `[-0.0846892992654 +/- 2.70e-16]` <!-- tc-enclosure: observable="g_inf_1_over_k" params="k=7" json_path="section_5_sampling_proposal_obstruction.physical_series_and_grade0_comparison.nonzero_reciprocal_evaluations[6].g_inf_1_over_k" -->, $g_\infty(1/12) \in$ `[-0.0386570589406 +/- 3.24e-14]` <!-- tc-enclosure: observable="g_inf_1_over_k" params="k=12" json_path="section_5_sampling_proposal_obstruction.physical_series_and_grade0_comparison.nonzero_reciprocal_evaluations[7].g_inf_1_over_k" -->.

**Grade-0 Comparison Against Certified $C_\tau(0)$ (`CERTIFIED_FINITE_BENCHMARK`)**:
Even before forming $g_N$, at grade $K = 0$ alone ($u = 1$, $r = \tau/2$, `section_5_sampling_proposal_obstruction.physical_series_and_grade0_comparison`):
- $\phi(1) \in$ `[-1.1036827848156 +/- 1.08e-14]` <!-- tc-enclosure: observable="phi_at_1" params="" json_path="section_5_sampling_proposal_obstruction.physical_series_and_grade0_comparison.phi_at_1" -->,
- $|\phi(1)|^2 \in$ `[1.2181156894983 +/- 5.77e-15]` <!-- tc-enclosure: observable="abs_phi_1_squared" params="" json_path="section_5_sampling_proposal_obstruction.physical_series_and_grade0_comparison.abs_phi_1_squared" -->,
- $\|T_{\mathrm{samp}}\phi\|_{\ell^2}^2 = \sum_{n=1}^\infty n^{-3}|\phi(1/n)|^2 \in$ `[1.2810534402116 +/- 7.16e-14]` <!-- tc-enclosure: observable="sampler_norm_sq_at_phi" params="" json_path="section_5_sampling_proposal_obstruction.physical_series_and_grade0_comparison.sampler_norm_sq_at_phi" --> (using exact proved envelope $\sup_{u > 0} |\phi(u)|/u^2 = 9\tau/8$),
- Certified $C_\tau(0) = B(\phi, \phi) \in$ `[9.50479811790966e-4 +/- 1.15e-19]` <!-- tc-enclosure: observable="C_tau_0_certified" params="" json_path="section_5_sampling_proposal_obstruction.alternating_tail_B_gN_checks.C_tau_0_certified" -->.

Thus already at grade $0$, $|\phi(1)|^2 / C_\tau(0) \in$ `[1281.5797604402 +/- 1.95e-11]` <!-- tc-enclosure: observable="ratio_abs_phi_1_sq_over_C_tau_0" params="" json_path="section_5_sampling_proposal_obstruction.physical_series_and_grade0_comparison.ratio_abs_phi_1_sq_over_C_tau_0" --> and $\|T_{\mathrm{samp}}\phi\|_{\ell^2}^2 / C_\tau(0) \in$ `[1347.7965805478 +/- 9.57e-11]` <!-- tc-enclosure: observable="ratio_sampler_norm_sq_over_C_tau_0" params="" json_path="section_5_sampling_proposal_obstruction.physical_series_and_grade0_comparison.ratio_sampler_norm_sq_over_C_tau_0" -->.
More decisively, **no positive constant $c > 0$ whatsoever** can satisfy $B(g, g) \ge c |g(u_0)|^2$ on the rational grade span at any $u_0$ with $g_\infty(u_0) \ne 0$, because $B(\tilde{g}_N, \tilde{g}_N) = O(1/N) \to 0$ while $|\tilde{g}_N(u_0)|^2 \to |g_\infty(u_0)|^2 > 0$.

---

### 6.4 Stronger Hilbert-Space Obstruction Theorem & Sampler Integrability Audit

We now prove the general Hilbert-space obstruction covering every linear operator whose $U_t$-orbit is continuous and norm-integrable on $\mathbb{R}$.

**Theorem 6.6 (Hilbert-Space $L^1$-Orbit Obstruction — `PROVED_IN_PAPER`).**
*Let $\mathcal{H}$ be a real or complex Hilbert space, and let $T : \operatorname{span}_{\mathbb{R}}\{U_{K\log\tau}\phi : K \in \mathbb{Q}\} \to \mathcal{H}$ be a linear map satisfying*
$$|B(g, g)| \ge \|T g\|_{\mathcal{H}}^2 \qquad \bigl(\text{in particular, } B(g, g) \ge \|T g\|_{\mathcal{H}}^2\bigr)$$
*for every finite rational-grade combination $g$. Suppose that the orbit $t \mapsto T(U_t\phi)$ (initially defined on $\mathbb{Q}\log\tau$) extends to a continuous, Bochner/norm-integrable map $V \in C(\mathbb{R}; \mathcal{H}) \cap L^1(\mathbb{R}; \mathcal{H})$, meaning $t \mapsto V(t)$ is continuous from $\mathbb{R}$ to $\mathcal{H}$ and $\int_{-\infty}^\infty \|V(t)\|_{\mathcal{H}}\,dt < \infty$. Then $V(t) = 0$ for all $t \in \mathbb{R}$, and hence $T \equiv 0$ on the entire grade span.*

*Proof.*
1. **Continuity extension to arbitrary real shifts**: Let $t_1, \dots, t_m \in \mathbb{R}$ and $c_1, \dots, c_m \in \mathbb{R}$. By density of $\mathbb{Q}\log\tau$ in $\mathbb{R}$, choose sequences $t_{j,\nu} \in \mathbb{Q}\log\tau$ with $t_{j,\nu} \to t_j$. Since $V \in C(\mathbb{R}; \mathcal{H})$ and $(t, s) \mapsto B(U_t\phi, U_s\phi) = C_\tau((t-s)/\log\tau)$ is continuous on $\mathbb{R}^2$, passing to the limit $\nu \to \infty$ gives
   $$\left\|\sum_{j=1}^m c_j V(t_j)\right\|_{\mathcal{H}}^2 \le \left|B\!\left(\sum_{j=1}^m c_j U_{t_j}\phi,\; \sum_{j=1}^m c_j U_{t_j}\phi\right)\right|.$$
   (Note again: no algebraicity of $\log n / \log \tau$ is used.)
2. **Uniform alternating-translate estimate**: For every $N \ge 1$ and $t \in \mathbb{R}$, set
   $$W_N(t) := \sum_{n=1}^N (-1)^{n-1} n^{-1/2} V(t + \log n) \in \mathcal{H}.$$
   Applying Step 1 to $U_t g_N = \sum_{n=1}^N (-1)^{n-1} n^{-1/2} U_{t+\log n}\phi$ together with Theorem 6.4 yields the **$t$-uniform** decay estimate
   $$\sup_{t \in \mathbb{R}} \|W_N(t)\|_{\mathcal{H}} \le \sup_{t \in \mathbb{R}} |B(U_t g_N, U_t g_N)|^{1/2} = |B(g_N, g_N)|^{1/2} \le \sqrt{\frac{C_{\mathrm{tail}}}{N + 1}} \longrightarrow 0 \qquad (N \to \infty).$$
3. **Scalar components and exact Fourier multiplier**: Fix an arbitrary $w \in \mathcal{H}$ and define the scalar function $v(t) := \langle V(t), w \rangle_{\mathcal{H}}$ and its alternating translate $w_N(t) := \langle W_N(t), w \rangle_{\mathcal{H}} = \sum_{n=1}^N (-1)^{n-1} n^{-1/2} v(t + \log n)$. Since $|v(t)| \le \|w\|_{\mathcal{H}} \|V(t)\|_{\mathcal{H}}$, we have $v \in C(\mathbb{R}; \mathbb{C}) \cap L^1(\mathbb{R}; \mathbb{C})$, and $w_N \in L^1(\mathbb{R}; \mathbb{C})$ for each fixed $N$, while $\sup_{t \in \mathbb{R}} |w_N(t)| \le \|w\|_{\mathcal{H}} \sqrt{C_{\mathrm{tail}}/(N+1)} \to 0$.
   Define the Fourier transform $\widehat{v}(\xi) := \int_{-\infty}^\infty v(t) e^{-i \xi t}\,dt$ ($\xi \in \mathbb{R}$). By the Riemann–Lebesgue lemma, $\widehat{v} \in C_0(\mathbb{R})$ is **continuous** on $\mathbb{R}$. Substituting $s = t + \log n$ ($e^{-i\xi t} = n^{i\xi} e^{-i\xi s}$) computes $\widehat{w_N}(\xi)$ exactly:
   $$\widehat{w_N}(\xi) = \int_{-\infty}^\infty \left(\sum_{n=1}^N (-1)^{n-1} n^{-1/2} v(t + \log n)\right) e^{-i \xi t}\,dt = \left(\sum_{n=1}^N (-1)^{n-1} n^{-(1/2 - i\xi)}\right) \widehat{v}(\xi) = \eta_N\!\left(\frac{1}{2} - i\xi\right) \widehat{v}(\xi).$$
4. **Local uniform convergence and distributional identity**: Let $\chi \in C_c^\infty(\mathbb{R})$ be any smooth test function with compact support $\operatorname{supp}(\chi) \subset [-R, R]$, and set $\widehat{\chi}(t) := \int_{-\infty}^\infty \chi(\xi) e^{-i\xi t}\,d\xi \in \mathcal{S}(\mathbb{R}) \subset L^1(\mathbb{R})$. For each fixed $N$, since $w_N \in L^1(\mathbb{R})$ and $\chi \in L^1(\mathbb{R})$, Fubini's theorem gives the exact pairing identity
   $$\int_{-R}^R \eta_N\!\left(\frac{1}{2} - i\xi\right) \widehat{v}(\xi) \chi(\xi)\,d\xi = \int_{-\infty}^\infty \widehat{w_N}(\xi) \chi(\xi)\,d\xi = \int_{-\infty}^\infty w_N(t) \widehat{\chi}(t)\,dt.$$
   Let $N \to \infty$ on both sides:
   - On the right-hand side, $\left|\int_{\mathbb{R}} w_N(t)\widehat{\chi}(t)\,dt\right| \le (\sup_{t\in\mathbb{R}} |w_N(t)|) \|\widehat{\chi}\|_{L^1(\mathbb{R})} \to 0$.
   - On the left-hand side, Lemma 6.3 at $z = \frac{1}{2} - i\xi$ ($x = 1/2 > 0$, $|z| \le \frac{1}{2} + R$) gives **uniform convergence on $[-R, R]$**:
     $$\sup_{\xi \in [-R, R]} \left|\eta_N\!\left(\frac{1}{2} - i\xi\right) - \eta\!\left(\frac{1}{2} - i\xi\right)\right| \le (N+1)^{-1/2}\left(\frac{1}{2} + \frac{(1/2 + R) + (1/2 + R)(3/2 + R)}{4 N}\right) \longrightarrow 0.$$
     Since $\widehat{v}\chi$ is continuous and bounded on $[-R, R]$, passing to the limit gives
     $$\int_{-\infty}^\infty \eta\!\left(\frac{1}{2} - i\xi\right) \widehat{v}(\xi) \chi(\xi)\,d\xi = 0 \qquad \forall \chi \in C_c^\infty(\mathbb{R}).$$
5. **Pointwise vanishing via continuity and isolated-zero structure (closing any distributional support loophole)**:
   The integrand factor $\xi \mapsto \eta(\frac{1}{2} - i\xi)\widehat{v}(\xi)$ is not merely a distribution — it is an **everywhere continuous function on $\mathbb{R}$** (since $\eta(\frac{1}{2} - i\xi)$ is analytic on $\mathbb{R}$ and $\widehat{v} \in C_0(\mathbb{R})$ is continuous by Riemann–Lebesgue). By the fundamental lemma of the calculus of variations, a continuous function integrating to zero against every $\chi \in C_c^\infty(\mathbb{R})$ vanishes identically pointwise:
   $$\eta\!\left(\frac{1}{2} - i\xi\right) \widehat{v}(\xi) = 0 \qquad \text{for ALL } \xi \in \mathbb{R}.$$
   (In particular, there is no possibility of a Dirac-delta or distributional mass supported at the zeros of $\eta(1/2 - i\xi)$, because $\widehat{v}$ is a genuine continuous function!)
   Now inspect all real zeros of $\eta(\frac{1}{2} - i\xi) = (1 - 2^{1/2 + i\xi})\zeta(\frac{1}{2} - i\xi)$:
   - First factor: For every $\xi \in \mathbb{R}$, $|2^{1/2 + i\xi}| = 2^{1/2} = \sqrt{2} \neq 1$, so $|1 - 2^{1/2 + i\xi}| \ge \sqrt{2} - 1 > 0$; the prefactor $1 - 2^{1/2 + i\xi}$ **never vanishes on $\mathbb{R}$**!
   - Second factor: $\zeta(z)$ is holomorphic on a neighborhood of the entire critical line $\operatorname{Re}(z) = 1/2$ and not identically zero. By the identity theorem for analytic functions, its zero set on $\operatorname{Re}(z) = 1/2$, namely $Z_{1/2} := \{\xi \in \mathbb{R} : \zeta(\frac{1}{2} - i\xi) = 0\}$, consists strictly of **isolated points** (a discrete, countable closed subset of $\mathbb{R}$).
   Hence $\widehat{v}(\xi) = 0$ for every $\xi \in \mathbb{R} \setminus Z_{1/2}$. Because $\mathbb{R} \setminus Z_{1/2}$ is dense in $\mathbb{R}$ and $\widehat{v}$ is continuous on $\mathbb{R}$, we conclude $\widehat{v}(\xi) = 0$ for **all** $\xi \in \mathbb{R}$.
6. **Conclusion**: By uniqueness of the Fourier transform on $L^1(\mathbb{R}) \cap C(\mathbb{R})$, $v(t) = 0$ for all $t \in \mathbb{R}$. Since $w \in \mathcal{H}$ was arbitrary, $V(t) = 0$ for all $t \in \mathbb{R}$, so $T \equiv 0$ on the grade span. $\blacksquare$

#### Verification of Required Integrability $V \in C(\mathbb{R}; \mathcal{H}) \cap L^1(\mathbb{R}; \mathcal{H})$ for the Concrete Samplers

**Proposition 6.7 (Integrability of the Reciprocal Sampler, Its Fourier Partner, and Bounded Linear Processing — `PROVED_IN_PAPER`).**
1. **Reciprocal physical sampler**: Define $T_{\mathrm{samp}} g := \bigl(n^{-3/2} g(1/n)\bigr)_{n=1}^\infty \in \ell^2(\mathbb{N}_{\ge 1})$, with squared norm
   $$\|T_{\mathrm{samp}} g\|_{\ell^2}^2 = \sum_{n=1}^\infty n^{-3} |g(1/n)|^2.$$
   For $V_{\mathrm{samp}}(t) := T_{\mathrm{samp}}(U_t \phi)$, we have
   $$\|V_{\mathrm{samp}}(t)\|_{\ell^2}^2 = e^{-t} \sum_{n=1}^\infty n^{-3} |\phi(e^{-t}/n)|^2.$$
   - **Small-argument regime ($t \ge 0$, $e^{-t} \le 1$)**: Since $\phi(u) = O(u^2)$ as $u \to 0^+$ (specifically $|\phi(u)| \le C_0 u^2$ for all $u > 0$),
     $$\|V_{\mathrm{samp}}(t)\|_{\ell^2}^2 \le C_0^2 e^{-5t} \sum_{n=1}^\infty n^{-7} = C_0^2 \zeta(7)\, e^{-5t} \implies \|V_{\mathrm{samp}}(t)\|_{\ell^2} = O\!\left(e^{-5t/2}\right) \quad (t \to +\infty).$$
   - **Large-argument regime ($t < 0$, $X := e^{-t} > 1$)**: Since $\phi$ is Schwartz with $\phi(0) = \phi'(0) = 0$, there exists $C_1 > 0$ such that $|\phi(v)| \le C_1 \min(v^2, v^{-2})$ for all $v > 0$. Splitting the sum at $n = X$:
     $$X \sum_{1 \le n \le X} n^{-3} |\phi(X/n)|^2 \le C_1^2 X^{-3} \sum_{1 \le n \le X} n = O(X^{-1}), \qquad X \sum_{n > X} n^{-3} |\phi(X/n)|^2 \le C_1^2 X^5 \sum_{n > X} n^{-7} = O(X^{-1}).$$
     In fact, by Riemann-sum convergence with $v = X/n$,
     $$\|V_{\mathrm{samp}}(t)\|_{\ell^2}^2 \sim e^t \int_0^\infty v |\phi(v)|^2\,dv = \frac{189}{64\tau}\, e^t \approx 0.47000444\, e^t \qquad (t \to -\infty),$$
     (verified exactly via $\int_0^\infty v |\phi(v)|^2\,dv = \frac{1}{\tau}\int_0^\infty P_2(r)^2 e^{-2r}\,dr = \frac{189}{64\tau}$ and numerically at $t = -3, -4$: $e^{-t}\|V_{\mathrm{samp}}(t)\|^2 = 0.470004, 0.469994$). Hence $\|V_{\mathrm{samp}}(t)\|_{\ell^2} = O(e^{t/2})$ as $t \to -\infty$.
   - Continuity of $t \mapsto V_{\mathrm{samp}}(t)$ in $\ell^2$ follows immediately by dominated convergence on compact $t$-intervals using the uniform majorant $|\phi(e^{-t}/n)|^2 \le C_0^2 e^{-4t} n^{-4}$. Therefore $V_{\mathrm{samp}} \in C(\mathbb{R}; \ell^2) \cap L^1(\mathbb{R}; \ell^2)$.
2. **Fourier partner**: Define $T_{\mathrm{four}} g := \bigl(n^{-3/2} (\mathcal{F}_\tau g)(1/n)\bigr)_{n=1}^\infty \in \ell^2(\mathbb{N}_{\ge 1})$. By Proposition 6.1(3) ($\mathcal{F}_\tau(U_t\phi) = U_{-t}\phi$), its orbit is **literally** the time-reversal of $V_{\mathrm{samp}}$:
   $$V_{\mathrm{four}}(t) := T_{\mathrm{four}}(U_t \phi) = V_{\mathrm{samp}}(-t),$$
   which satisfies $\|V_{\mathrm{four}}(t)\|_{\ell^2} = O(e^{-t/2})$ as $t \to +\infty$ and $O(e^{5t/2})$ as $t \to -\infty$, hence $V_{\mathrm{four}} \in C(\mathbb{R}; \ell^2) \cap L^1(\mathbb{R}; \ell^2)$.
3. **Arbitrary bounded linear processing of their direct sum**: For any bounded linear operator $A : \ell^2 \oplus \ell^2 \to \mathcal{H}$ and $T := A \circ (T_{\mathrm{samp}} \oplus T_{\mathrm{four}})$,
   $$\|T(U_t\phi)\|_{\mathcal{H}} \le \|A\|_{\mathrm{op}}\bigl(\|V_{\mathrm{samp}}(t)\|_{\ell^2} + \|V_{\mathrm{samp}}(-t)\|_{\ell^2}\bigr),$$
   so $t \mapsto T(U_t\phi)$ still belongs to $C(\mathbb{R}; \mathcal{H}) \cap L^1(\mathbb{R}; \mathcal{H})$.

**Corollary 6.8 (Refuted vs. Open Comparison Directions and Two Independent Quotient Requirements).**
1. **Exact direction that FAILS (`REFUTED_WITHIN_SCOPE`)**: Every **coercive lower-bound** inequality of the form $B(g, g) \ge c \|T g\|_{\mathcal{H}}^2$ ($c > 0$) on the rational grade span fails unconditionally for $T_{\mathrm{samp}}$, $T_{\mathrm{four}}$, and every bounded linear processing $A \circ (T_{\mathrm{samp}} \oplus T_{\mathrm{four}})$ that does not already vanish identically on the grade span. (Since $T_{\mathrm{samp}}(\phi) \ne 0$ and $T_{\mathrm{four}}(\phi) \ne 0$, Theorem 6.6 yields an immediate contradiction!)
2. **Direction that does NOT fail and what remains OPEN**: By contrast, an **upper bound** on $B(g, g)$ or subtracting the bounded sampled correlation $S_{\mathrm{samp}}(K) := \langle V_{\mathrm{samp}}(K\log\tau), V_{\mathrm{samp}}(0)\rangle_{\ell^2}$ from $C_\tau(K)$ is **not** refuted by Theorem 6.6. Indeed, Cauchy–Schwarz and Proposition 6.7 give $|S_{\mathrm{samp}}(K)| \le \|V_{\mathrm{samp}}(K\log\tau)\|_{\ell^2} \|V_{\mathrm{samp}}(0)\|_{\ell^2} = O(\tau^{-|K|/2})$ unconditionally (and $S_{\mathrm{samp}}(K) \to 0$ exponentially as $|K| \to \infty$). Consequently, writing $C_\tau(K) = S_{\mathrm{samp}}(K) + (C_\tau(K) - S_{\mathrm{samp}}(K))$ merely subtracts an unconditionally bounded, exponentially decaying term: uniform boundedness of $C_\tau(K)$ (which is equivalent to RH by `TC-042`) is strictly equivalent to uniform boundedness of $C_\tau(K) - S_{\mathrm{samp}}(K)$ and remains completely **`OPEN`**.
3. **Why genuine unitary spectral realizations evade Theorem 6.6 — and the two independent quotient requirements**: If $T$ were a genuine unitary spectral realization of $B$ on a Hilbert space $\mathcal{H}$ with $T(U_t \phi) = \widetilde{U}_t(T\phi)$ for a unitary group $\widetilde{U}_t$, then $\|V(t)\|_{\mathcal{H}} = \|T\phi\|_{\mathcal{H}}$ would be **constant** in $t$, hence **not** in $L^1(\mathbb{R}; \mathcal{H})$ unless $T\phi = 0$. The $L^1(\mathbb{R}; \mathcal{H})$ integrability condition is thus the exact signature of a localized/decaying physical sampler. Any viable quotient map $T$ aiming to realize $B$ must satisfy **two logically independent requirements** simultaneously:
   - *(Requirement 1 — Radical annihilation / killing invisible directions)*: $T$ must annihilate the Weil radical $\operatorname{rad}(B)$, including the alternating limit $g_\infty$ and the Connes–Kastoris zeta-map image $\operatorname{im}(\mathcal{E})$ (§8A(b)). Raw physical samplers fail Requirement 1 immediately because $g_\infty(1/n) \ne 0$ while $B(g_N, g_N) \to 0$.
   - *(Requirement 2 — Spectral faithfulness / retaining every relevant zero mode)*: $T$ must retain every nontrivial zero mode $\rho$ (including arbitrary multiplicity $m_\rho$ and any hypothetical off-critical mode and reflected partner). Killing invisible directions trivially by collapsing the grade orbit (as forced by Theorem 6.6 whenever $V \in L^1$) violates Requirement 2 completely.

---

## Section 7: Downstream Check ($H_0^*$, Pochhammer Expansion, Circularity Audit, and `TC-065R` Premises)

### 7.1 Exact Derivation of $H_0^*(v) = v^{-5/4} h_0(v^{-1/2})$ and Verified Rational Coefficients

Recall from `TC-042` ([tc/canonical_theta_correlation_bound.py](../../tc/canonical_theta_correlation_bound.py)) the exact closed-form multiplicative autocorrelation kernel for $\alpha > 0$, with $S := \alpha + \alpha^{-1}$ and $W := S^2$:
$$h_0(\alpha) = \frac{-648 W^3 + 58380 W^2 - 706860 W + 2027025}{512\, (\alpha + \alpha^{-1})^{17/2}}.$$
For $v > 0$, define the rescaled downstream kernel (explicitly denoted $H_0^*(v)$ to avoid collision with `TC-042`'s Mellin transform $H_0(z)$):
$$H_0^*(v) := v^{-5/4}\, h_0(v^{-1/2}).$$

**Proposition 7.1 (Exact Partial-Fraction / Binomial Basis Coefficients of $H_0^*$ — `PROVED_IN_PAPER`, verified in SymPy and `Fraction`).**
*For every $v > 0$,*
$$H_0^*(v) = \sum_{i=0}^6 c_i (1 + v)^{-5/2 - i},$$
*with exact rational coefficients*
$$512\,(c_0, c_1, c_2, c_3, c_4, c_5, c_6) = (-648,\; 58380,\; -765240,\; 3440745,\; -6787935,\; 6081075,\; -2027025).$$

*Proof.* Set $\alpha = v^{-1/2}$ ($v > 0$) and $Y := 1 + v$ (so $v = Y - 1$). Then $S = v^{-1/2} + v^{1/2} = v^{-1/2} Y$, $W = v^{-1} Y^2$, and $S^{17/2} = v^{-17/4} Y^{17/2}$. Therefore
$$512\, Y^{17/2}\, H_0^*(v) = 512\, Y^{17/2} \cdot v^{-5/4} \cdot \frac{-648 v^{-3} Y^6 + 58380 v^{-2} Y^4 - 706860 v^{-1} Y^2 + 2027025}{512\, v^{-17/4} Y^{17/2}}$$
$$= -648 Y^6 + 58380 (Y - 1) Y^4 - 706860 (Y - 1)^2 Y^2 + 2027025 (Y - 1)^3.$$
Expanding in powers of $Y = 1 + v$:
- $Y^6$: $-648$,
- $Y^5$: $+58380$,
- $Y^4$: $-58380 - 706860 = -765240$,
- $Y^3$: $+2(706860) + 2027025 = 1413720 + 2027025 = +3440745$,
- $Y^2$: $-706860 - 3(2027025) = -706860 - 6081075 = -6787935$,
- $Y^1$: $+3(2027025) = +6081075$,
- $Y^0$: $-2027025$.
Dividing by $512 Y^{17/2}$ converts $Y^{6 - i} / Y^{17/2} = Y^{-5/2 - i} = (1 + v)^{-5/2 - i}$, matching every entry and sign. $\blacksquare$

Note also the massive cancellation built into these alternating coefficients: at $v = 0$ ($Y = 1$), $H_0^*(0) = \sum_{i=0}^6 c_i = -\frac{648}{512} = -\frac{81}{64} = -1.265625$, whereas $\sum_{i=0}^6 |c_i| = \frac{19161048}{512} = 37423.921875$ (more than $29{,}569\times$ larger!).

---

### 7.2 Prime-Wavelet Integral $W(X)$, Exact Zero Integral $\int_0^\infty H_0^*(v)\,dv = 0$, and Finite-Endpoint Correction

Recall the reflected prime-wavelet sum from `TC-042` (`SUBGATE-TC-042B`), $W(X) := \sum_{n \ge 2} \frac{\Lambda(n)}{\sqrt{n}} h_0(n/X)$ ($X \ge 1$), and the §4 finite positive discrete measure on $(0, 1]$:
$$d\nu(u) := \sum_{n \ge 2} \Lambda(n) n^{-3} \delta_{n^{-2}}(u) \qquad \left(\int_0^1 d\nu(u) = \sum_{n \ge 2} \frac{\Lambda(n)}{n^3} = -\frac{\zeta'(3)}{\zeta(3)} < \infty\right).$$

**Proposition 7.2 (Exact Integral Identities and Finite-Endpoint Correction — `PROVED_IN_PAPER`, verified symbolically in SymPy and `Fraction`).**
1. **Exact measure representation of $W(X)$**: For every $X \ge 1$,
   $$X^{5/2} \int_0^1 H_0^*(X^2 u)\, d\nu(u) = X^{5/2} \sum_{n \ge 2} \Lambda(n) n^{-3} (X^2 n^{-2})^{-5/4} h_0\!\bigl((X^2 n^{-2})^{-1/2}\bigr) = \sum_{n \ge 2} \frac{\Lambda(n)}{\sqrt{n}} h_0\!\left(\frac{n}{X}\right) = W(X).$$
2. **Exact Mellin transform and triple-zero annihilation**: Under $v = \alpha^{-2}$ ($dv = -2 \alpha^{-3} d\alpha$), for $-1 < \operatorname{Re}(s) < \frac{3}{2}$,
   $$\int_0^\infty H_0^*(v) v^s\,dv = 2 \int_0^\infty h_0(\alpha) \alpha^{1/2 - 2s} \frac{d\alpha}{\alpha} = 2 H_0\!\left(\frac{1}{2} - 2s\right) = -\frac{3}{64} s^3 (2s - 1)^3 \frac{\Gamma(s + 1)\Gamma(\frac{3}{2} - s)}{\Gamma(\frac{5}{2})} = -\frac{s^3 (2s - 1)^3}{16\sqrt{\tau/2}} \Gamma(s+1)\Gamma\!\left(\frac{3}{2} - s\right).$$
   In particular, at $s = 0$:
   $$\int_0^\infty H_0^*(v)\,dv = \sum_{i=0}^6 \frac{c_i}{\frac{3}{2} + i} = 2 H_0\!\left(\frac{1}{2}\right) = 2 F_\tau(1) F_\tau(0) = 0,$$
   and moreover $\int_0^\infty H_0^*(v) (\log v)^k\,dv = 0$ for $k = 0, 1, 2$ while $\int_0^\infty H_0^*(v) (\log v)^3\,dv = \frac{3}{16} \neq 0$ (confirming the exact triple zero of $H_0(z)$ at $z = \pm 1/2$).
3. **Exact finite-endpoint correction from subtracting $\frac{du}{2}$**: Changing variables $v = X^2 u$ ($du = X^{-2} dv$) and using $\int_0^\infty H_0^*(v)\,dv = 0$ gives
   $$\int_0^1 H_0^*(X^2 u)\,\frac{du}{2} = \frac{1}{2 X^2} \int_0^{X^2} H_0^*(v)\,dv = -\frac{1}{2 X^2} \int_{X^2}^\infty H_0^*(v)\,dv = \frac{1}{2 X^2} \sum_{i=0}^6 \left(-\frac{c_i}{\frac{3}{2} + i}\right) (1 + X^2)^{-3/2 - i},$$
   with exact rational coefficients
   $$\left(-\frac{c_i}{\frac{3}{2} + i}\right)_{i=0}^6 = \left(\frac{27}{32},\; -\frac{2919}{64},\; \frac{13665}{32},\; -\frac{382305}{256},\; \frac{617085}{256},\; -\frac{467775}{256},\; \frac{135135}{256}\right)$$
   (whose sum is identically $0$). Multiplying by $X^{5/2}$ gives the exact finite-endpoint term in $W(X)$:
   $$E_{\mathrm{end}}(X) := X^{5/2} \int_0^1 H_0^*(X^2 u)\,\frac{du}{2} = \frac{X^{1/2}}{2} \sum_{i=0}^6 \left(-\frac{c_i}{\frac{3}{2} + i}\right) (1 + X^2)^{-3/2 - i} = \frac{27}{64} X^{-5/2} + O\!\left(X^{-9/2}\right) \qquad (X \to \infty).$$

---

### 7.3 Pochhammer Expansion, Decay Implication $|d_m| \implies D_m \implies W(X)$, and Signed vs. Absolute Sums

Let $D_m := \int_0^1 (1 - u)^m \bigl[d\nu(u) - \frac{du}{2}\bigr]$ ($m \ge 0$), where from §4,
$$d_m = \int_0^1 (1 - u)^m \bigl[d\mu(u) - r(u)\,du\bigr], \qquad D_m = \frac{1}{2} \sum_{\ell=1}^\infty \frac{d_{m+\ell}}{\ell} - \frac{1}{2} \operatorname{Beta}\!\left(\frac{3}{2}, m + 1\right).$$

**Proposition 7.3 (Exact Convergent Pochhammer Representation of $W(X)$ — `PROVED_IN_PAPER`).**
*For every $X \ge 1$, set $q := \frac{X^2}{1 + X^2} \in [\frac{1}{2}, 1)$ (so $1 - q = \frac{1}{1 + X^2}$) and $b_i := \frac{5}{2} + i$ ($i = 0, \dots, 6$). Then*
$$\int_0^1 (1 + X^2 u)^{-b_i}\left[d\nu(u) - \frac{du}{2}\right] = (1 + X^2)^{-b_i} \sum_{m=0}^\infty \frac{(b_i)_m}{m!}\, q^m D_m,$$
*and consequently*
$$W(X) = \sum_{i=0}^6 c_i\, q^{5/4} (1 - q)^{5/4 + i} \sum_{m=0}^\infty \frac{(\frac{5}{2} + i)_m}{m!}\, q^m D_m + E_{\mathrm{end}}(X).$$

*Proof of convergence and term-by-term interchange.* Write $1 + X^2 u = (1 + X^2)(1 - q(1 - u))$. For any fixed $X \ge 1$, we have $0 \le q(1 - u) \le q < 1$ uniformly on $u \in [0, 1]$, so the binomial series
$$(1 + X^2 u)^{-b_i} = (1 + X^2)^{-b_i} \sum_{m=0}^\infty \frac{(b_i)_m}{m!} q^m (1 - u)^m$$
converges **absolutely and uniformly** on $u \in [0, 1]$ (its partial sums are bounded by $(1 + X^2)^{-b_i} (1 - q)^{-b_i} = 1$). Because $\sigma := d\nu - \frac{du}{2}$ is a **finite** signed Borel measure on $[0, 1]$ with total variation $\|\sigma\|_{\mathrm{TV}} = -\frac{\zeta'(3)}{\zeta(3)} + \frac{1}{2} < \infty$, Fubini / dominated convergence justifies interchanging $\sum_{m=0}^\infty$ and $\int_0^1 \cdots d\sigma(u)$ unconditionally for every $X \ge 1$. Finally, $X^{5/2} (1 + X^2)^{-5/2 - i} = (q/(1-q))^{5/4} (1-q)^{5/2 + i} = q^{5/4} (1 - q)^{5/4 + i}$, and adding $E_{\mathrm{end}}(X) = X^{5/2} \int_0^1 H_0^*(X^2 u) \frac{du}{2}$ recovers $W(X)$ identically. $\blacksquare$

**Theorem 7.4 (Conditional Decay Chain $|d_m| \implies D_m \implies W(X) = O(1)$ — `PROVED_IN_PAPER`, conditional on the unproved $|d_m|$ hypothesis).**
*Suppose there exists a constant $C > 0$ such that*
$$|d_m| \le \frac{C}{(m + 1)^{5/4} \log(m + 2)} \qquad (\forall m \ge 0).$$
*Then:*
1. *$D_m = O\bigl((m + 1)^{-5/4}\bigr)$ uniformly for all $m \ge 0$;*
2. *$\sup_{X \ge 1} |W(X)| < \infty$ (uniform boundedness of the reflected prime-wavelet sum, `SUBGATE-TC-042B`).*

*Proof.*
1. **Bounding $D_m$**: In $D_m = \frac{1}{2} \sum_{\ell=1}^\infty \frac{d_{m+\ell}}{\ell} - \frac{1}{2} \operatorname{Beta}(\frac{3}{2}, m + 1)$:
   - The Beta term satisfies $\operatorname{Beta}(\frac{3}{2}, m + 1) = \frac{\Gamma(3/2)\Gamma(m+1)}{\Gamma(m + 5/2)} = O((m+1)^{-3/2}) = O((m+1)^{-5/4})$.
   - Split the $\ell$-sum at $\ell = m + 1$:
     $$\sum_{\ell=1}^{m+1} \frac{|d_{m+\ell}|}{\ell} \le \frac{C}{(m + 1)^{5/4} \log(m + 2)} \sum_{\ell=1}^{m+1} \frac{1}{\ell} \le \frac{C (1 + \log(m + 1))}{(m + 1)^{5/4} \log(m + 2)} \le \frac{C (1 + (\log 2)^{-1})}{(m + 1)^{5/4}},$$
     $$\sum_{\ell=m+2}^\infty \frac{|d_{m+\ell}|}{\ell} \le \frac{C}{\log(m + 2)} \sum_{\ell=m+2}^\infty \frac{1}{\ell^{9/4}} \le \frac{C}{\log(m + 2)} \int_{m+1}^\infty u^{-9/4}\,du = \frac{4 C}{5 (m + 1)^{5/4} \log(m + 2)}.$$
   Adding both pieces gives $|D_m| \le C_D (m + 1)^{-5/4}$ for all $m \ge 0$. (Notice the exact role of the $1/\log(m+2)$ factor in $|d_m|$: it cancels the $\log(m+1)$ growth of the partial harmonic sum $\sum_{\ell=1}^{m+1} 1/\ell$.)
2. **Uniform bound for $W(X)$**: For each $i \in \{0, \dots, 6\}$ with $b_i = \frac{5}{2} + i$, Stirling's asymptotic yields $\frac{(b_i)_m}{m!} \asymp (m+1)^{3/2 + i}$ and $\frac{(5/4 + i)_m}{m!} \asymp (m+1)^{1/4 + i}$, so there exists $K_i > 0$ such that $\frac{(b_i)_m}{m!} (m + 1)^{-5/4} \le K_i \frac{(5/4 + i)_m}{m!}$ for all $m \ge 0$. Therefore, for every $X \ge 1$ ($q = X^2/(1+X^2)$):
   $$q^{5/4}(1 - q)^{5/4 + i} \sum_{m=0}^\infty \frac{(b_i)_m}{m!}\, q^m |D_m| \le C_D K_i\, q^{5/4}(1 - q)^{5/4 + i} \sum_{m=0}^\infty \frac{(\frac{5}{4} + i)_m}{m!}\, q^m = C_D K_i\, q^{5/4} \le C_D K_i.$$
   Since $|E_{\mathrm{end}}(X)| = O(X^{-5/2})$ is uniformly bounded on $X \ge 1$, summing over $i = 0, \dots, 6$ yields $\sup_{X \ge 1} |W(X)| \le \sum_{i=0}^6 |c_i| C_D K_i + \sup_{X \ge 1} |E_{\mathrm{end}}(X)| < \infty$. $\blacksquare$

**Signed Sum vs. Absolute-Value Majorant Analysis**:
Taking absolute values inside $\sum_{i=0}^6$ and $\sum_{m=0}^\infty$ discards **two** distinct sources of severe cancellation:
1. *Kernel polynomial cancellation across $i = 0, \dots, 6$*: As noted in §7.1, $\sum_{i=0}^6 |c_i| = 37423.92$ exceeds $|H_0^*(0)| = 81/64$ by a factor $> 29{,}569$ (and $\int_0^\infty H_0^*(v)(\log v)^k\,dv = 0$ for $k = 0, 1, 2$).
2. *Spectral sign oscillation of $D_m$ across $m$*: Both $d_m$ and $D_m$ oscillate in sign with $m$ according to the zero ordinates $\gamma_\rho$.

Certified 256-bit+ Arb evaluations ([data/tc_trivial_zero_arithmetic_compatibility_transfer.json](../../data/tc_trivial_zero_arithmetic_compatibility_transfer.json), `section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks`):
- **Seen diagnostic $X = 2$ (`SEEN_DIAGNOSTIC`)**:
  - *Truncated-measure Pochhammer check ($d\nu_{\le 5000}$, $p^k \le 5000$)*: Direct partial sum $W_{\le 5000}(2) = 0.079372001214054\ldots$ and signed Pochhammer $+ E_{\mathrm{end}}(2)$ (using $D_m^{(\le 5000)}$, $M = 200$) agree to $4.75 \times 10^{-14}$ because both share the identical omitted $p^k > 5000$ negative tail ($\approx -1.432\times 10^{-7}$).
  - *Certified full-tail infinite enclosure*: With $p^k \le 100{,}000$ plus unconditional negative tail bound (`section_6_downstream_H0_star_and_circularity`), $W(2) \in$ `[0.07937185622 +/- 2.16e-9]` <!-- tc-enclosure: observable="full_infinite_W_direct_P100k" params="X=2" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.seen_X2_diagnostic.full_infinite_W_direct_P100k" -->, strictly overlapping the full-tail signed Pochhammer enclosure `[0.07937185622 +/- 6.36e-5]` <!-- tc-enclosure: observable="full_infinite_W_pochhammer_signed" params="X=2" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.seen_X2_diagnostic.full_infinite_W_pochhammer_signed" -->, while the absolute-value majorant is `[133.0619666 +/- 6.37e-5]` <!-- tc-enclosure: observable="W_abs_majorant" params="X=2" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.seen_X2_diagnostic.W_abs_majorant" --> (cancellation ratio `[1676.437630 +/- 8.53e-4]` <!-- tc-enclosure: observable="signed_vs_abs_cancellation_ratio" params="X=2" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.seen_X2_diagnostic.signed_vs_abs_cancellation_ratio" -->; note also that the peak of $\frac{(5/2+i)_m}{m!} q^m$ lies near $m \sim (\frac{3}{2}+i) X^2 \le 7.5 X^2$, requiring $M \gg 8.5 X^2$).
- **Fresh unseen validation (`FRESH_UNSEEN`, $M_{\mathrm{poch}} = 650$, all 6 direct-vs-Pochhammer full-tail enclosures overlap)**:

| $X$ (`FRESH_UNSEEN`) | Certified $W_{\mathrm{direct}}(X)$ (with tail) | Certified $W_{\mathrm{Poch,signed}}(X)$ (with tail) | Absolute Majorant $W_{\mathrm{abs}}(X)$ | Cancellation Ratio $W_{\mathrm{abs}}/\lvert W\rvert$ |
| :---: | :--- | :--- | :--- | :--- |
| `5/4` | `[-0.119776136 +/- 8.85e-10]` <!-- tc-enclosure: observable="W_direct_with_tail" params="X=5/4" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[0].W_direct_with_tail" --> | `[-0.11978 +/- 2.35e-5]` <!-- tc-enclosure: observable="W_pochhammer_signed_with_tail" params="X=5/4" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[0].W_pochhammer_signed_with_tail" --> | `[444.4656 +/- 2.76e-5]` <!-- tc-enclosure: observable="W_abs_majorant" params="X=5/4" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[0].W_abs_majorant" --> | `[3710.80 +/- 2.89e-3]` <!-- tc-enclosure: observable="signed_vs_abs_cancellation_ratio" params="X=5/4" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[0].signed_vs_abs_cancellation_ratio" --> |
| `3/2` | `[-0.0715812042 +/- 1.07e-9]` <!-- tc-enclosure: observable="W_direct_with_tail" params="X=3/2" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[1].W_direct_with_tail" --> | `[-0.071581 +/- 3.12e-5]` <!-- tc-enclosure: observable="W_pochhammer_signed_with_tail" params="X=3/2" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[1].W_pochhammer_signed_with_tail" --> | `[288.5824 +/- 3.98e-5]` <!-- tc-enclosure: observable="W_abs_majorant" params="X=3/2" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[1].W_abs_majorant" --> | `[4031.54 +/- 1.60e-3]` <!-- tc-enclosure: observable="signed_vs_abs_cancellation_ratio" params="X=3/2" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[1].signed_vs_abs_cancellation_ratio" --> |
| `7/4` | `[0.0207566083 +/- 1.55e-9]` <!-- tc-enclosure: observable="W_direct_with_tail" params="X=7/4" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[2].W_direct_with_tail" --> | `[0.020757 +/- 4.60e-5]` <!-- tc-enclosure: observable="W_pochhammer_signed_with_tail" params="X=7/4" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[2].W_pochhammer_signed_with_tail" --> | `[192.2110 +/- 6.99e-5]` <!-- tc-enclosure: observable="W_abs_majorant" params="X=7/4" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[2].W_abs_majorant" --> | `[9260.23 +/- 5.65e-3]` <!-- tc-enclosure: observable="signed_vs_abs_cancellation_ratio" params="X=7/4" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[2].signed_vs_abs_cancellation_ratio" --> |
| `9/4` | `[0.0919763763 +/- 2.92e-9]` <!-- tc-enclosure: observable="W_direct_with_tail" params="X=9/4" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[3].W_direct_with_tail" --> | `[0.091976 +/- 8.58e-5]` <!-- tc-enclosure: observable="W_pochhammer_signed_with_tail" params="X=9/4" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[3].W_pochhammer_signed_with_tail" --> | `[95.81127 +/- 9.00e-5]` <!-- tc-enclosure: observable="W_abs_majorant" params="X=9/4" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[3].W_abs_majorant" --> | `[1041.69 +/- 5.25e-3]` <!-- tc-enclosure: observable="signed_vs_abs_cancellation_ratio" params="X=9/4" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[3].signed_vs_abs_cancellation_ratio" --> |
| `5/2` | `[0.0789923071 +/- 3.78e-9]` <!-- tc-enclosure: observable="W_direct_with_tail" params="X=5/2" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[4].W_direct_with_tail" --> | `[0.078992 +/- 1.12e-4]` <!-- tc-enclosure: observable="W_pochhammer_signed_with_tail" params="X=5/2" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[4].W_pochhammer_signed_with_tail" --> | `[71.45498 +/- 1.14e-4]` <!-- tc-enclosure: observable="W_abs_majorant" params="X=5/2" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[4].W_abs_majorant" --> | `[904.582 +/- 1.92e-3]` <!-- tc-enclosure: observable="signed_vs_abs_cancellation_ratio" params="X=5/2" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[4].signed_vs_abs_cancellation_ratio" --> |
| `3` | `[0.0365554629 +/- 5.95e-9]` <!-- tc-enclosure: observable="W_direct_with_tail" params="X=3" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[5].W_direct_with_tail" --> | `[0.036555 +/- 1.76e-4]` <!-- tc-enclosure: observable="W_pochhammer_signed_with_tail" params="X=3" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[5].W_pochhammer_signed_with_tail" --> | `[43.22623 +/- 1.80e-4]` <!-- tc-enclosure: observable="W_abs_majorant" params="X=3" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[5].W_abs_majorant" --> | `[1182.48 +/- 8.33e-3]` <!-- tc-enclosure: observable="signed_vs_abs_cancellation_ratio" params="X=3" json_path="section_6_downstream_H0_star_and_circularity.W_X_pochhammer_vs_direct_checks.fresh_unseen[5].signed_vs_abs_cancellation_ratio" --> |

Consequently, failing an absolute-value bound on $D_m$ would not refute boundedness of the signed sum $W(X)$; conversely, as we prove next, **proving** the input bound $|d_m| \le C/[(m+1)^{5/4}\log(m+2)]$ — or even the weaker bound $d_m = O_\varepsilon((m+1)^{-5/4 + \varepsilon})$ — is already **at least as strong as the Riemann Hypothesis itself**!

---

### 7.4 Circularity Audit: Pochhammer Identity for $\log\!\left(\frac{z-1}{z}\zeta(z)\right)$ and Equivalence to RH

**Theorem 7.5 (Exact Pochhammer Series for $\log\!\left(\frac{z-1}{z}\zeta(z)\right)$ and RH-Circularity Threshold — `PROVED_IN_PAPER` / `CIRCULARITY_DETECTED`).**
1. **Exact identity on $\operatorname{Re}(z) > 3$**: Set $w := \frac{3 - z}{2}$. For every $z \in \mathbb{C}$ with $\operatorname{Re}(z) > 3$,
   $$\sum_{m=0}^\infty \frac{(w)_m}{m!}\, d_m = \log\!\left(\frac{z - 1}{z}\, \zeta(z)\right),$$
   where $\log\!\left(\frac{z-1}{z}\zeta(z)\right)$ denotes the **principal holomorphic branch** on $\operatorname{Re}(z) > 1$ uniquely characterized by real values on $z \in (1, \infty)$ and $\lim_{\operatorname{Re}(z)\to+\infty} \log\!\left(\frac{z-1}{z}\zeta(z)\right) = 0$ (explicitly $\sum_{p,k \ge 1} \frac{p^{-kz}}{k} - \int_0^{1/2} \frac{db}{(z-1)/2 + b}$).
2. **Exact exponent-to-zero-free-region implication**: If $d_m = O_\varepsilon\bigl((m + 1)^{-\theta + \varepsilon}\bigr)$ for every $\varepsilon > 0$ (for some $\theta \in (1, \frac{5}{4}]$), then $\log\!\left(\frac{z-1}{z}\zeta(z)\right)$ extends holomorphically to $\operatorname{Re}(z) > 3 - 2\theta$, and hence $\zeta(z) \neq 0$ for all $\operatorname{Re}(z) > 3 - 2\theta$.
3. **RH circularity at $\theta = 5/4$**: In particular, even the weaker condition
   $$d_m = O_\varepsilon\!\left((m + 1)^{-5/4 + \varepsilon}\right) \qquad (\forall \varepsilon > 0)$$
   (which is strictly weaker than the Theorem 7.4 hypothesis $|d_m| \le C/[(m+1)^{5/4}\log(m+2)]$) implies holomorphic continuation of $\log\!\left(\frac{z-1}{z}\zeta(z)\right)$ to the entire half-plane $\operatorname{Re}(z) > \frac{1}{2}$, hence zero-freeness of $\zeta(z)$ on $\operatorname{Re}(z) > \frac{1}{2}$, and by the functional equation $\xi(z) = \xi(1 - z)$, **the Riemann Hypothesis**.

*Proof.*
1. **Derivation on $\operatorname{Re}(z) > 3$**: When $\operatorname{Re}(z) > 3$, we have $\operatorname{Re}(w) = \frac{3 - \operatorname{Re}(z)}{2} < 0$. By Stirling's asymptotic $\frac{(w)_m}{m!} = \frac{\Gamma(m+w)}{\Gamma(w)\Gamma(m+1)} \sim \frac{m^{w-1}}{\Gamma(w)}$, the exponent satisfies $\operatorname{Re}(w) - 1 < -1$, so $\sum_{m=0}^\infty \left|\frac{(w)_m}{m!}\right| < \infty$. Hence $\sum_{m=0}^\infty \frac{(w)_m}{m!} (1 - u)^m$ converges **absolutely and uniformly** on all of $u \in [0, 1]$ to $(1 - (1 - u))^{-w} = u^{-w} = u^{(z - 3)/2}$ (noting that at $u = 0$, $\operatorname{Re}((z-3)/2) > 0$ gives $0^{(z-3)/2} = 0$, matching $\sum_{m=0}^\infty \frac{(w)_m}{m!} = 0$ for $\operatorname{Re}(w) < 0$ by Gauss's hypergeometric evaluation ${}_1F_0(w; -; 1) = 0$). Since $d\mu - r(u)\,du$ is a finite signed measure on $[0, 1]$, Fubini's theorem yields
   $$\sum_{m=0}^\infty \frac{(w)_m}{m!}\, d_m = \int_0^1 u^{(z-3)/2}\,d\mu(u) - \int_0^1 u^{(z-3)/2} r(u)\,du.$$
   Evaluating the two integrals separately on $\operatorname{Re}(z) > 3$:
   - Prime-power measure $d\mu(u) = \sum_{p,k \ge 1} \frac{p^{-3k}}{k} \delta_{p^{-2k}}(u)$:
     $$\int_0^1 u^{(z-3)/2}\,d\mu(u) = \sum_{p, k \ge 1} \frac{p^{-3k}}{k}\, p^{-k(z - 3)} = \sum_{p, k \ge 1} \frac{p^{-kz}}{k} = \log\zeta(z).$$
   - Smooth pole density $r(u) = \frac{1 - \sqrt{u}}{-\log u} = \int_0^{1/2} u^b\,db$: by Fubini (integrand $u^{\operatorname{Re}(z-3)/2 + b} > 0$ is integrable on $[0, 1] \times [0, 1/2]$),
     $$-\int_0^1 u^{(z-3)/2}\left(\int_0^{1/2} u^b\,db\right) du = -\int_0^{1/2} \frac{db}{\frac{z-1}{2} + b} = -\Bigl[\log\!\left(\frac{z - 1}{2} + b\right)\Bigr]_{b=0}^{1/2} = \log\!\left(\frac{z - 1}{z}\right),$$
     where $\log\!\left(\frac{z-1}{z}\right) = \log(1 - 1/z)$ is the principal branch vanishing as $\operatorname{Re}(z) \to +\infty$. Adding the two terms proves Part 1. (Sanity check: at $z = 5$, $w = -1$, the series terminates at $m = 1$ with $d_0 - d_1 = L_1 = \log(\frac{4}{5}\zeta(5))$ identically.)
2. **Stirling convergence and analytic continuation**: Fix any compact set $K \subset \{z \in \mathbb{C} : \operatorname{Re}(z) > 3 - 2\theta\}$, and let $x_0 := \min_{z \in K} \operatorname{Re}(z) > 3 - 2\theta$. Choose $\varepsilon := \frac{x_0 - (3 - 2\theta)}{4} > 0$. Because $1/\Gamma(w)$ is entire, Stirling's formula gives a constant $C_K > 0$ such that for all $z = x + iy \in K$ and all $m \ge 0$,
   $$\left|\frac{((3-z)/2)_m}{m!}\right| = \left|\frac{\Gamma(m + (3-z)/2)}{\Gamma((3-z)/2)\,\Gamma(m+1)}\right| \le C_K (m + 1)^{\operatorname{Re}((3-z)/2) - 1} = C_K (m + 1)^{(1 - x)/2}.$$
   Multiplying by $|d_m| \le C_\varepsilon (m + 1)^{-\theta + \varepsilon}$ gives, uniformly for all $z \in K$,
   $$\left|\frac{((3-z)/2)_m}{m!}\, d_m\right| \le C_K C_\varepsilon (m + 1)^{(1 - x_0)/2 - \theta + \varepsilon} = C_K C_\varepsilon (m + 1)^{-1 - \frac{x_0 - (3 - 2\theta)}{4}}.$$
   Since the exponent is strictly less than $-1$, the Weierstrass $M$-test proves that $F(z) := \sum_{m=0}^\infty \frac{((3-z)/2)_m}{m!} d_m$ converges uniformly on every compact subset $K \subset \{\operatorname{Re}(z) > 3 - 2\theta\}$. Because each term is an entire polynomial in $z$, $F(z)$ is **holomorphic on $\{\operatorname{Re}(z) > 3 - 2\theta\}$**.
3. **Zero-freeness and RH**: Both $\exp(F(z))$ and $\frac{z-1}{z}\zeta(z)$ are holomorphic on $\{\operatorname{Re}(z) > 3 - 2\theta\}$ (the simple pole of $\zeta(z)$ at $z = 1$ is cancelled by $z - 1$, and $z \ne 0$ since $3 - 2\theta \ge 1/2 > 0$). By Part 1, they agree on $\{\operatorname{Re}(z) > 3\}$, so by the identity theorem,
   $$\frac{z - 1}{z}\, \zeta(z) = \exp(F(z)) \neq 0 \qquad \text{for all } z \in \mathbb{C} \text{ with } \operatorname{Re}(z) > 3 - 2\theta.$$
   Setting $\theta = 5/4$ gives $3 - 2(5/4) = 1/2$, ruling out all zeros of $\zeta(z)$ in $\operatorname{Re}(z) > 1/2$, and hence (by the functional equation $\xi(z) = \xi(1 - z)$) proving RH. $\blacksquare$

**Circularity Verdict**: Attempting to close `SUBGATE-TC-042B` (uniform boundedness of $W(X)$) via Theorem 7.4 by postulating or seeking $|d_m| \le C/[(m+1)^{5/4}\log(m+2)]$ (or even $d_m = O_\varepsilon((m+1)^{-5/4+\varepsilon})$) is **strictly RH-strength / circular as a premise** — it is at least as strong as RH itself (cf. Beltraminelli–Merlini §8A(a)). Unconditionally, zero-freeness on $\operatorname{Re}(z) \ge 1$ corresponds only to the threshold $\theta = 1$, i.e. $3 - 2(1) = 1$.

*Certified Arb & Lean 4 Cross-Checks (§7)*: In `data/tc_trivial_zero_arithmetic_compatibility_transfer.json` (`section_6_downstream_H0_star_and_circularity.circularity_generating_identity_checks`), the identity $\sum_{m \ge 0} \frac{((3-z)/2)_m}{m!} d_m = \log(\frac{z-1}{z}\zeta(z))$ is certified both at exact terminating `SEEN_EXACT_IDENTITY` $z = 5$ ($w = -1$, difference `[3.80691e-116 +/- 9.71e-116]` <!-- tc-enclosure: observable="difference" params="z=5" json_path="section_6_downstream_H0_star_and_circularity.circularity_generating_identity_checks.seen_exact_z5.difference" -->) and across all `6/6` `FRESH_UNSEEN` points $z \in \{9/2,\; 7,\; 7/2 + 2i,\; 4 + 5i,\; 9/2 - 3i,\; 11/2 + 4i\}$ (`enclosures_overlap = true` on all 6). In Lean 4, [Theorem 6](../../formal/RiemannScope/TrivialZeroArithmeticCompatibility.lean#L1837-L2142) (`h0_star_exact_rational_transform_zero_integral_pochhammer_and_circularity_tc066`) machine-checks the exact rational match of $512(c_0, \dots, c_6)$ to `tc042AutocorrelationH0`, exact rational endpoint coefficients $-c_i/(3/2+i)$ and zero sum $\sum c_i/(3/2+i) = 0$, the `intervalIntegral` limit $\int_0^R H_0^*(v)\,dv \to 0$ and exact $X^{5/2}$ finite-endpoint identity, the algebraic kernel Pochhammer factorization, and the circularity abscissa arithmetic $\frac{1-x}{2} - \frac{5}{4} < -1 \iff \frac{1}{2} < x$; infinite Fubini interchange, Stirling asymptotics, and Weierstrass analytic continuation remain analytically proved in this paper (`PROVED_IN_PAPER`, outside Lean).

---

### 7.5 Audit of `TC-065R` Directional Premises (`PREM-04..06`, `PREM-09`, and the `PREM-07` Firewall)

Inspecting [docs/reviews/TC_065_ARITHMETIC_SCALAR_FEATURE_COMPENSATION.md](TC_065_ARITHMETIC_SCALAR_FEATURE_COMPENSATION.md) (§1, §6.2, §7.1) and [formal/RiemannScope/ScalarFeatureCompensation.lean](../../formal/RiemannScope/ScalarFeatureCompensation.lean) (Theorems 1 & 5, lines 546–614 and 3655–3789) establishes the exact directional premise inventory along the Liouville shifted-dilation Route D bridge to RH:

| Premise ID | Exact Statement | Verification Status | Branches Requiring It |
| :--- | :--- | :--- | :--- |
| **`PREM-04`** | Linear growth of Liouville window energy: $0 \le E_\lambda(Z) \le M_{\mathrm{lin}} Z$ for all real $Z \ge 1$. | `PROVED_ANALYTICALLY_OUTSIDE_LEAN` | Forward Route D transfer from **both** $H(E_\lambda - 4\widetilde{D}, \widetilde{D})$ (Thm 5) and $H(D_{\mathrm{core}}, \widetilde{D})$ (Thm 1 + `TC-064` Thm 3). |
| **`PREM-05`** | Weighted prime-power mass finiteness: $\sum_{p^k \le \lfloor Y\rfloor} \frac{(\log p)^2}{(p^k)^{1+\delta}} \le \sum_{n \ge 2} \frac{(\log n)^2}{n^{1+\delta}} = \zeta''(1+\delta) < \infty$ ($\forall \delta > 0$). | `PROVED_ANALYTICALLY_OUTSIDE_LEAN` | Forward Route D transfer on **both** bare `E3` and complete-observable $D_{\mathrm{core}}/S_{\mathrm{core}}$ branches. |
| **`PREM-06`** | Route D diagonal majorization: $\widetilde{D}(Y) \le \frac{2}{(\log Y)^2}\sum_{p^k \le \lfloor Y\rfloor} \frac{(\log p)^2}{p^k} E_{\sup}(Y/p^k) + C_{\mathrm{cut}}$ ($Y \ge Y_{\mathrm{diag}}$). | `PROVED_ANALYTICALLY_OUTSIDE_LEAN` | Forward Route D transfer on **both** bare `E3` and complete-observable $D_{\mathrm{core}}/S_{\mathrm{core}}$ branches. |
| **`PREM-07`** | Horizon-coupled $\|A_Y\|_Y^2$ bound (controlling the known compensated profile $A_T(X) = -\sum_{n=1}^{2T}\beta_Y(n)\varphi_n(X)/(\log X)^2$). | `PROVED_ANALYTICALLY_OUTSIDE_LEAN` | **REMOVED** from the forward bare `E3` branch (`ScalarFeatureCompensation.lean` Thm 5 Part 1); **STRICTLY RETAINED** on the complete-observable $H(D_{\mathrm{core}}, \widetilde{D}) \implies E_\lambda \ll_\varepsilon Z^\varepsilon$ branch (Thm 1 + `TC-064` Thm 3). |
| **`TC063-PREM-08`** | Canonical $B_\tau$ tail bound. | `PROVED_IN_LEAN` (`SquarefreeCoreCorrelation.lean`) | Final bridge $(\forall\varepsilon>0, E_\lambda(Z) \ll_\varepsilon Z^\varepsilon) \implies \mathrm{RH}$. |
| **`PREM-09`** | `TC-059R` inverse-Mellin bridge from $E_\lambda(Z) \ll_\varepsilon Z^\varepsilon$ to pole-free continuation of $L_\lambda(x+iy) = \zeta(2x+2iy)/\zeta(x+iy)$ on $x > 1/2$ (avoiding $x + iy = 1$ via genuine analytic limits, distinguishing $L_{a_S}(z) \to 0$ from $M_S(z) \to \prod_{q\in S}\frac{q+1}{q-1} \ne 0$). | `PROVED_ANALYTICALLY_OUTSIDE_LEAN` | Final bridge $(\forall\varepsilon>0, E_\lambda(Z) \ll_\varepsilon Z^\varepsilon) \implies \mathrm{RH}$. |
| **`TC063-PREM-10`** | Pole contradiction & functional-equation strip reflection (`liouville_dirichlet_ratio_pole_contradiction_and_reflection_tc063`). | `PROVED_IN_LEAN` | Final bridge $(\forall\varepsilon>0, E_\lambda(Z) \ll_\varepsilon Z^\varepsilon) \implies \mathrm{RH}$. |

**Why Removal of `PREM-07` Does NOT Silently Transfer to the Complete Observable**:
1. In `ScalarFeatureCompensation.lean` Theorem 5 (`bare_liouville_shifted_dilation_closure_and_euler_limit_tc065`), Part 1 invokes the `TC-061` Route D transfer (`mixed_covariance_hypothesis_route_d_closure_transfer_tc061`) with `A_sq := fun _ => 0` and `J := (1/2)*(E_λ - 4 D̃)`, which works **only** because the bare observable $E_\lambda(Y) - 4\widetilde{D}(Y)$ contains neither $A_T(X)$ nor $S_{\mathrm{spill},T}(X)$ nor the paired-station fringes $\Phi_{\mathrm{fringe},Y}^{\mathrm{scal}}, G_{\Phi_2}$.
2. Meanwhile, Theorem 1 proves the unconditional two-way equivalence $H(D_{\mathrm{core}}, \widetilde{D}) \iff H(S_{\mathrm{core}}, \widetilde{D})$, and Theorem 5 Part 2 proves the unconditional converse $(\forall\varepsilon > 0, E_\lambda(Z) \ll_\varepsilon Z^\varepsilon) \implies H(E_\lambda - 4\widetilde{D}, \widetilde{D})$ (simply because $E_\lambda - 4\widetilde{D} \le E_\lambda$).
3. Neither Theorem 1 nor Theorem 5 proves the backward arrow $H(E_\lambda - 4\widetilde{D}, \widetilde{D}) \implies H(D_{\mathrm{core}}, \widetilde{D})$: passing between the bare Liouville defect $E_\lambda - 4\widetilde{D}$ and the complete damped squarefree-core observable $D_{\mathrm{core}} = \|U_Y\|^2 - 4\|V_Y\|^2 - J_A$ (where $U_Y = Q_T + A_T - S_{\mathrm{spill},T} - \Phi_{\mathrm{fringe},Y}^{\mathrm{scal}}$ and $V_Y = G_T - G_{\Phi_2}$) requires controlling $A_T$ (`PREM-07`), $S_{\mathrm{spill},T}$, both fringes, **and all squared-energy mixed inner products** $2\operatorname{Re}\langle F, R\rangle_Y$ (which Theorem 4's fringe norm bounds alone do not absorb!).
4. Therefore, `PREM-07` is eliminated **strictly** along the forward bare `E3` arrow $H(E_\lambda - 4\widetilde{D}, \widetilde{D}) \xrightarrow{\text{PREM-04..06}} (\forall\varepsilon > 0, E_\lambda \ll_\varepsilon Z^\varepsilon)$; it remains active on the complete-observable arrow $H(D_{\mathrm{core}}, \widetilde{D}) \to E_\lambda \ll_\varepsilon Z^\varepsilon$, and `SUBGATE-TC-043A` remains **`OPEN`** on both branches.

---

## Section 8A: Primary Literature Audit

### 8A(a) Beltraminelli & Merlini (`arXiv:0707.2406`, *Albanian J. Math.* 2008)

- **Verified Bibliographic & Abstract Data (from primary `arXiv:0707.2406 [math.NT]` and *Albanian Journal of Mathematics*, Vol. 2, Issue 4, pp. 293–305, 2008)**:
  - Authors: Stefano Beltraminelli and Danilo Merlini.
  - Preprint title (submitted 16 July 2007): *"Other representations of the Riemann Zeta function and an additional reformulation of the Riemann Hypothesis"* (`arXiv:0707.2406`); published title: *"Zeta Function and an Additional Reformulation of the Riemann Hypothesis"*.
  - Content verified from primary abstract/metadata: Develops Pochhammer-polynomial ($P_k(s)$) series expansions for functions associated with $\zeta(s)$ (with coefficient families $b(k), d(k), d'(k)/\hat{d}_k, d''(k)$), connects a formal limit of the alternating $b(k)$ series to Maślanka's regularized expansion for $\zeta(s)$, studies Pochhammer expansions for $\ln((s-1)\zeta(s))$ and its logarithmic derivative, and formulates an RH-equivalent "critical function" (admitting dual prime-number and zeta-zero representations) whose boundedness on $\operatorname{Re}(s) > 1/2$ as $k \to \infty$ corresponds to RH (numerically tested up to $k = 10^{13}$, noting an observed/conjectured Euler-constant $\gamma$ bound for a special parameter value).
- **Structural Comparison with `TASK-TC-066` §§4 & 7**:
  - Our §7 expansion $\sum_{m=0}^\infty \frac{((3-z)/2)_m}{m!} d_m = \log\!\left(\frac{z-1}{z}\zeta(z)\right)$ belongs to the exact same Pochhammer-polynomial / binomial-moment lineage as Beltraminelli–Merlini (and Baez-Duarte / Maślanka / Riesz criteria), with two explicit structural choices tailored to our trivial-zero odd-slope data $S_h(0) = \zeta(2h+1)$:
    1. **Quadratic step parameter $w = (3 - z)/2$**: samples $\zeta$ at odd integers $z = 2j + 3$ ($j \ge 0$) rather than unit-spaced integers $s = k + 2$, shifting the RH decay exponent from the linear-step threshold $k^{-1/2+\varepsilon}$ (or Baez-Duarte $k^{-3/4+\varepsilon}$) to our exact quadratic-step threshold $(m+1)^{-5/4 + \varepsilon}$ (since $3 - 2(5/4) = 1/2$ in Theorem 7.5).
    2. **Normalized pole factor $\frac{z-1}{z}$ instead of $(z-1)$**: cancels the pole at $z = 1$ while forcing $\log(\frac{z-1}{z}\zeta(z)) \to 0$ as $\operatorname{Re}(z) \to +\infty$, yielding the finite signed measure $d\mu(u) - r(u)\,du$ with $r(u) = \frac{1-\sqrt{u}}{-\log u} = \int_0^{1/2} u^b\,db$ and $L_j = \log(\frac{2j+2}{2j+3}\zeta(2j+3))$.
- **Honesty Boundary (`UNVERIFIED_VERBATIM_PDF_UNAVAILABLE`)**: Web search retrieved only verified metadata, abstract text, and citation summaries for `arXiv:0707.2406` / *Albanian J. Math.* 2(4) (2008), **not** the raw TeX/PDF pages of §3 and equation (3.6). Accordingly, exact line-by-line verification of equation (3.6)'s verbatim sign convention, shift parameter, and pole-correction constant in the published PDF remains **`UNVERIFIED_VERBATIM_PDF_UNAVAILABLE`** and is not asserted from memory.

### 8A(b) Connes & Kastoris (`arXiv:2612.11934`, *"On Eigenvalues of the Weil Quadratic Form"*)

- **Verified Primary Metadata & Main Result (`arXiv:2612.11934 [math.NT, math.QA]`)**:
  - Authors: Alain Connes and Dimitris Kastoris.
  - Title: *"On Eigenvalues of the Weil Quadratic Form"*.
  - Main Theorem (verified from primary arXiv abstract): For $Q_{\mathcal{W}}^\lambda$, the restriction of the Weil quadratic form to functions supported in $[\lambda^{-1}, \lambda]$, its smallest eigenvalue $\varepsilon_\lambda$ obeys the sharp upper bound
    $$\varepsilon_\lambda \le C\, \delta_4(\lambda)\, (\log \lambda)^3,$$
    where $\delta_4(\lambda) = 1 - \chi_4(\lambda)$ is the eigenvalue deficit of the fourth prolate spheroidal wave function of parameter $\tau \lambda^2$. This removes extraneous polynomial powers of $\lambda$ from earlier bounds of Kastoris, matching the natural scale of the Connes–Consani two-mode prolate trial vector $\mathcal{E}(h_\lambda)$.
  - **Weil Radical Mechanism (directly illuminating our §6 obstruction)**: The paper leverages the structural map
    $$\mathcal{E}(f)(u) := u^{1/2} \sum_{n=1}^\infty f(n u),$$
    which sends even Schwartz functions satisfying $f(0) = \int f = 0$ directly into the **radical of the Weil quadratic form** $Q_{\mathcal{W}}$. Connes and Kastoris smooth the sharp cutoff of the two-mode prolate vector via Gevrey-class ($s > 1$) cutoffs (whose Fourier transforms decay as $\exp(-c |\xi|^{1/s})$) plus exact linear corrections to land rigorously inside the radical.
- **Direct Structural Link to `TASK-TC-066` §6**:
  - Our canonical seed $\phi$ is itself an even Schwartz function with $\phi(0) = 0$ and $\int_{-\infty}^\infty \phi(u)\,du = 2 F_\tau(1) = 0$. Whereas Connes–Kastoris's $\mathcal{E}(f)$ inserts the Mellin factor $\zeta(s)$ (requiring cutoff smoothing/correction because $\sum_{n\le N} n^{-s}$ diverges on $0 < \operatorname{Re}(s) < 1$), our §6 alternating construction $u^{1/2} g_N(u) = u^{1/2} \sum_{n=1}^N (-1)^{n-1} \phi(u/n)/n$ inserts the Dirichlet eta partial sum $\eta_N(1 - s)$, converging directly on $\operatorname{Re}(s) < 1$ without pole subtraction and approaching the **Weil radical** at rate $B(g_N, g_N) = \frac{C_\tau(0)}{4(N+1)} + O(N^{-2})$ while remaining strictly nonzero in physical space ($g_\infty \not\equiv 0$). Both constructions underscore the exact same structural barrier of §6.4: **a physical-space map fails to bound $B$ from below unless it quotients out the Weil radical $\operatorname{rad}(B) \supset \operatorname{im}(\mathcal{E}), g_\infty$ while preserving all zero modes.**
- **Access Scope**: Verified directly from the primary arXiv abstract and metadata; internal lemma numbers and explicit numerical constants inside the PDF body beyond the abstract theorem were not directly inspected (`ABSTRACT_VERIFIED_PDF_BODY_UNREAD`).

### 8A(c) `openai/math` Family 382 (December 12, 2026 Release)

- **Verified Repository Inventory (`github.com/openai/math`, PR #8, December 12, 2026)**:
  - **Family 382** (*"Transcendence: Arithmetic tensor geometry, periods and transcendence"*, scope file `lean/docs/382.md`) consists of **8 AI-generated manuscripts** accompanied by Lean 4 formalization files:
    1. *Arithmetic tensor geometry*
    2. *Adelic comparison for tensors and Hodge filtrations*
    3. *Monodromy and algebraic relations among periods*
    4. *Schanuel's conjecture* (21-page headline manuscript; formal challenge statement `OAI.NumberTheory.Transcendence.schanuel` in `ComparatorChallenges/Schanuel.lean`: for `z : Fin n -> ℂ` with `LinearIndependent ℚ z`, `(n : Cardinal) ≤ Algebra.trdeg ℚ (IntermediateField.adjoin ℚ (Set.range z ∪ Set.range (Complex.exp ∘ z)))`)
    5. *The Mumford–Tate conjecture for abelian varieties*
    6. *Algebraic independence of odd zeta values* (18-page manuscript claiming joint algebraic independence of the half-turn circle constant $\tau/2$ and $\zeta(3), \zeta(5), \zeta(7), \dots$ over $\overline{\mathbb{Q}}$ via mixed Tate motives / Hoffman basis / Zagier dimension formula; Lean files `HoffmanBasis.lean`, `ZagierMZV.lean`, `RiemannZetaValues.lean` containing `transcendental_odd` and `irrational_odd` derived from the mixed-Tate Hoffman independence declaration)
    7. *The conjectures of Leopoldt and Gross–Kuz'min*
    8. *The p-adic Schanuel conjecture*
  - Released in the same batch as Family 383 (*abc* conjecture) and Family 384 (*Extended Riemann Hypothesis* for Dedekind zeta functions, ~145 pages, `lean/docs/384.md`).
- **Mandatory Epistemic Audit (`UNREFEREED_EXTERNAL_CLAIM` — NOT Accepted as Proved)**:
  - OpenAI explicitly designates the repository as **"raw research data, rather than polished academic papers"**.
  - PR #8 logs indicate that pre-merge Lean and Comparator checks were **not** executed prior to merging, and `lean/formalization.yaml` marks entries in this batch with `review: status: unchecked`.
  - Prior drops in the same repository (e.g., Hodge-conjecture manuscripts on split abelian eightfolds) required withdrawal after cascading sign errors broke dependency chains.
  - While independent third-party Lean kernel runs (e.g., Andrew Sutherland at MIT and researchers at Waterloo) confirmed syntactic Lean compilation for specific challenge files, those experts explicitly emphasized that **a passing Lean check confirms only internal derivation from the formalized definitions and does NOT yet certify faithful formalization of the classical mathematical conjectures or human peer-reviewed correctness of the prose manuscripts**.
  - **Repository Policy Decision**: Under `AGENTS.md`'s Root Rule, **no claim from `openai/math` Family 382 or Family 384 is treated as an established theorem in `TASK-TC-066`**. Every transcendence consequence below is explicitly labeled **`PROVED_CONDITIONAL`** (on Schanuel's conjecture or odd-zeta algebraic independence), and §8B(d)–(e) proves that even under full acceptance of Family 382, it supplies **zero implication from $H$ to a lattice collision** and does **not** settle $\zeta(2h+1)/\tau^K$ for irrational algebraic $K \in \mathbb{A}_{\mathbb{R}} \setminus \mathbb{Q}$.

---

## Section 8B: Conditional Transcendence Appendix (Strictly Separated from Main Argument)

> **STRICT SEPARATION FIREWALL**: Everything in Section 8B is purely transcendence-theoretic and **logically decoupled from the Riemann Hypothesis**. None of the conditional results below assumes or proves RH, and none of them supplies the missing bridge $H \implies \text{collision}$. All results depending on Schanuel's conjecture or odd-zeta algebraic independence are explicitly labeled **`PROVED_CONDITIONAL`**.

### 8B(a) Recheck of `TC-028`'s Schanuel Implication for Finite Grade Sums

We audit [docs/reviews/TC_AMBIENT_KERNEL_ALGEBRAIC_INDEPENDENCE.md](TC_AMBIENT_KERNEL_ALGEBRAIC_INDEPENDENCE.md) (§L) and [formal/RiemannScope/AmbientKernel.lean](../../formal/RiemannScope/AmbientKernel.lean).

Let $S = \{K_1, \dots, K_m\} \subset \mathbb{A}_{\mathbb{R}}$ be a finite algebraic grade support with reference grade $K_0 \in S$ and rational support rank $r = \dim_{\mathbb{Q}} \operatorname{span}_{\mathbb{Q}}\{K_j - K_0\} \ge 1$. Pick a $\mathbb{Q}$-basis $\alpha_1, \dots, \alpha_r \in \mathbb{A}_{\mathbb{R}}$ of $\operatorname{span}_{\mathbb{Q}}\{K_j - K_0\}$, and set $L := \log \tau$ and $X_j := \tau^{\alpha_j} = e^{\alpha_j L}$.

**Audit Verdict (`PROVED_CONDITIONAL` on Schanuel — Sound, and Stronger Than Stated)**:
- **Case A ($1 \notin \operatorname{span}_{\mathbb{Q}}\{\alpha_1, \dots, \alpha_r\}$)**: The $r + 2$ numbers $i\tau/2, L, \alpha_1 L, \dots, \alpha_r L$ are unconditionally $\mathbb{Q}$-linearly independent ($i\tau/2 \in i\mathbb{R}\setminus\{0\}$ is purely imaginary while the remaining $r+1$ numbers are real and $L \ne 0$). Their exponentials are $-1, \tau, X_1, \dots, X_r$. Since $\tau = -2i(i\tau/2)$ and $\alpha_j \in \overline{\mathbb{Q}}$, the generated field over $\overline{\mathbb{Q}}$ is algebraic over the $(r+2)$-generator field $\overline{\mathbb{Q}}(i\tau/2, L, X_1, \dots, X_r)$. Schanuel's conjecture forces $\operatorname{trdeg}_{\overline{\mathbb{Q}}}\overline{\mathbb{Q}}(\tau, \log\tau, X_1, \dots, X_r) = r + 2$.
- **Case B ($1 \in \operatorname{span}_{\mathbb{Q}}\{\alpha_1, \dots, \alpha_r\}$)**: The $r + 1$ numbers $i\tau/2, \alpha_1 L, \dots, \alpha_r L$ are unconditionally $\mathbb{Q}$-linearly independent with exponentials $-1, X_1, \dots, X_r$. Because $1 = \sum_{j=1}^r q_j \alpha_j$ ($q_j \in \mathbb{Q}$), clearing a common denominator $D \ge 1$ gives $\tau^D = \prod_{j=1}^r X_j^{D q_j}$, so $\tau$ and $i\tau/2$ are algebraic over $\overline{\mathbb{Q}}(X_1, \dots, X_r)$, while every $\alpha_j L$ is algebraic over $\overline{\mathbb{Q}}(L)$. Thus the entire generated field is algebraic over the $(r+1)$-generator field $\overline{\mathbb{Q}}(L, X_1, \dots, X_r)$, and Schanuel's conjecture forces $\operatorname{trdeg}_{\overline{\mathbb{Q}}}\overline{\mathbb{Q}}(\log\tau, X_1, \dots, X_r) = r + 1$.
- **Strengthened observation**: In **both** Case A and Case B, Schanuel's conjecture establishes not only $\operatorname{trdeg}_{\overline{\mathbb{Q}}}\overline{\mathbb{Q}}(X_1, \dots, X_r) = r$ (hence full finite-rank injectivity of $\operatorname{ev}_\tau : \overline{\mathbb{Q}}[\mathbb{A}_{\mathbb{R}}] \to \mathbb{C}$ via `TC-028` §§G–H), but also joint algebraic independence of $\{\log\tau, X_1, \dots, X_r\}$ over $\overline{\mathbb{Q}}$!
- **Formalization boundary**: `AmbientKernel.lean` formalizes only the low-arity algebraic skeleton (2/3-term translation invariance, rank-0 cancellation, 2-term rank-1 impossibility under an abstract algebraicity predicate, bivariate monomial clearing, and $v = u^2$ pairwise-transcendence witness); neither Schanuel's conjecture nor full rank-$r$ Laurent reduction is formalized in Lean.

### 8B(b) Extension to Coefficients Involving $\log\tau$ and Finitely Many Prime Logarithms

**Theorem 8.1 (Conditional Injectivity Over $\overline{\mathbb{Q}}(\log\tau, \log p_1, \dots, \log p_s)$ — `PROVED_CONDITIONAL` on Schanuel).**
*Assume Schanuel's conjecture. Let $p_1 < \dots < p_s$ be finitely many distinct rational primes, and let $\alpha_1, \dots, \alpha_r \in \mathbb{A}_{\mathbb{R}}$ be $\mathbb{Q}$-linearly independent ($r \ge 0$). Then:*
1. *If $1 \notin \operatorname{span}_{\mathbb{Q}}\{\alpha_1, \dots, \alpha_r\}$ (Case A), the $s + r + 2$ numbers $\{\tau, \log\tau, \log p_1, \dots, \log p_s, \tau^{\alpha_1}, \dots, \tau^{\alpha_r}\}$ are jointly algebraically independent over $\overline{\mathbb{Q}}$.*
2. *If $1 \in \operatorname{span}_{\mathbb{Q}}\{\alpha_1, \dots, \alpha_r\}$ (Case B), the $s + r + 1$ numbers $\{\log\tau, \log p_1, \dots, \log p_s, \tau^{\alpha_1}, \dots, \tau^{\alpha_r}\}$ are jointly algebraically independent over $\overline{\mathbb{Q}}$.*
*Consequently, the ambient evaluation map extends injectively to*
$$\operatorname{ev}_\tau : \overline{\mathbb{Q}}(\log\tau, \log p_1, \dots, \log p_s)[\mathbb{A}_{\mathbb{R}}] \hookrightarrow \mathbb{C}.$$

*Proof (requiring an explicit two-step Schanuel argument to justify $\mathbb{Q}$-linear independence when $\alpha_j \in \mathbb{A}_{\mathbb{R}} \setminus \mathbb{Q}$).*
- **Step 1 (Vanishing of the exceptional exponent set $S_\tau = \{0\}$ under Schanuel)**: For every $\beta \in \mathbb{A}_{\mathbb{R}} \setminus \{0\}$, $\tau^\beta \notin \overline{\mathbb{Q}}$. Indeed, if $\beta \in \mathbb{Q}\setminus\{0\}$ this is already unconditional by Lindemann (1882); if $\beta \in \mathbb{A}_{\mathbb{R}}\setminus\mathbb{Q}$, then $1, \beta$ are $\mathbb{Q}$-linearly independent, so Case A of §8B(a) at $r = 1$ gives $\operatorname{trdeg}_{\overline{\mathbb{Q}}}\overline{\mathbb{Q}}(\tau, \log\tau, \tau^\beta) = 3$, forcing $\tau^\beta \notin \overline{\mathbb{Q}}$.
- **Step 2 ($\mathbb{Q}$-linear independence of the extended exponent tuple)**: Let $V_{\mathrm{real}} := \{L, \alpha_1 L, \dots, \alpha_r L\}$ in Case A (or $\{\alpha_1 L, \dots, \alpha_r L\}$ in Case B). Suppose $\sum_{k=1}^s c_k \log p_k + \beta L = 0$ with $c_k \in \mathbb{Q}$ and $\beta \in \operatorname{span}_{\mathbb{Q}}(V_{\mathrm{real}}/L) \subset \mathbb{A}_{\mathbb{R}}$. If $\beta \neq 0$, clearing a common positive denominator $D \ge 1$ and exponentiating gives $\tau^{-D\beta} = \prod_{k=1}^s p_k^{D c_k} \in \mathbb{Q}_{>0}^\times \subset \overline{\mathbb{Q}}$, contradicting Step 1! Hence $\beta = 0$, which forces all coefficients of $V_{\mathrm{real}}$ to vanish (by $\mathbb{Q}$-independence of the basis), leaving $\sum_{k=1}^s c_k \log p_k = 0$, which forces $c_1 = \dots = c_s = 0$ by **unique prime factorization** in $\mathbb{Z}$. Adding the purely imaginary $i\tau/2$ preserves $\mathbb{Q}$-linear independence.
  *(Critical subtlety: When $\alpha_j \in \mathbb{Q}$ only, Step 2 needs only Lindemann (1882) and is unconditional; for irrational algebraic $\alpha_j \in \mathbb{A}_{\mathbb{R}} \setminus \mathbb{Q}$, Step 1 from Schanuel — or at minimum $S_\tau = \{0\}$ — is logically necessary before applying Schanuel a second time!)*
- **Step 3 (Second application of Schanuel)**: Applying Schanuel's conjecture to $\{i\tau/2, \log p_1, \dots, \log p_s\} \cup V_{\mathrm{real}}$, the exponentials of $\log p_k$ are rational integers $p_k \in \mathbb{Z} \subset \overline{\mathbb{Q}}$ (contributing $0$ to transcendence degree). In Case A ($s + r + 2$ inputs), the entire field is algebraic over $\overline{\mathbb{Q}}(\tau, L, \log p_1, \dots, \log p_s, X_1, \dots, X_r)$ ($s+r+2$ generators), forcing transcendence degree $s + r + 2$. In Case B ($s + r + 1$ inputs), $i\tau/2$ is algebraic over $\overline{\mathbb{Q}}(X_1, \dots, X_r)$, so the entire field is algebraic over $\overline{\mathbb{Q}}(L, \log p_1, \dots, \log p_s, X_1, \dots, X_r)$ ($s+r+1$ generators), forcing transcendence degree $s + r + 1$. Since finite algebraic extensions $\overline{\mathbb{Q}}(\log\tau, \log p_k)(\tau^{\alpha_j / D})$ preserve transcendence degree over $K_{\log} := \overline{\mathbb{Q}}(\log\tau, \log p_1, \dots, \log p_s)$, the Laurent-clearing argument of `TC-028` §§G–H yields injectivity of $\operatorname{ev}_\tau$ on $K_{\log}[\mathbb{A}_{\mathbb{R}}]$. (Notice that $\tau$ itself cannot be placed in the coefficient field in Case B, since $\tau \cdot [0] - [1] \in \ker(\operatorname{ev}_\tau)$.) $\blacksquare$

### 8B(c) Audit of Conditional Separation $n^{\tau^{-K}} \neq m \tau^J$

The collision equation between an analytic prime-power station $n^{\tau^{-K}}$ ($n \in \mathbb{Z}_{>1}$, $K \in \mathbb{A}_{\mathbb{R}} \setminus \{0\}$) and an arithmetic lattice point $m \tau^J$ ($m \in \mathbb{Z}_{\ge 1}$, $J \in \mathbb{A}_{\mathbb{R}}$) is
$$n^{\tau^{-K}} = m \tau^J \iff \tau^{-K} \log n - \log m - J \log\tau = 0.$$

**Theorem 8.2 (Conditional Analytic-vs.-Arithmetic Station Separation — `PROVED_CONDITIONAL` on Schanuel).**
*Assume Schanuel's conjecture. Then for all integers $n > 1$ and $m \ge 1$, every nonzero real algebraic grade $K \in \mathbb{A}_{\mathbb{R}} \setminus \{0\}$, and every $J \in \mathbb{A}_{\mathbb{R}}$ (indeed every $J \in \overline{\mathbb{Q}}$),*
$$n^{\tau^{-K}} \neq m \tau^J.$$

*Proof.* Let $p_1 < \dots < p_s$ be the distinct prime divisors of $mn$, and write $\log n = \sum_{k=1}^s e_k \log p_k$ ($e_k \in \mathbb{Z}_{\ge 0}$, with at least one $e_{k_0} \ge 1$ because $n > 1$) and $\log m = \sum_{k=1}^s f_k \log p_k$ ($f_k \in \mathbb{Z}_{\ge 0}$).
- **Subcase 1 ($K \in \mathbb{Q} \setminus \{0\}$)**: Write $K = a/b$ ($a \in \mathbb{Z} \setminus \{0\}$, $b \in \mathbb{Z}_{\ge 1}$). The collision equation becomes $\tau^{-a/b} (\sum e_k \log p_k) = \sum f_k \log p_k + J \log\tau$. Raising to the $b$-th power and multiplying through by $\tau^{\max(a, 0)} > 0$ to clear any negative exponent of $\tau$ when $a > 0$ yields the strict nontrivial polynomial relation in $\overline{\mathbb{Q}}[\tau, \log\tau, \log p_1, \dots, \log p_s]$,
  $$\tau^{\max(0, -a)} \left(\sum_{k=1}^s e_k \log p_k\right)^b - \tau^{\max(a, 0)} \left(\sum_{k=1}^s f_k \log p_k + J \log\tau\right)^b = 0$$
  (non-zero as a polynomial because $a \neq 0$ separates the $\tau$-degrees of the two terms and $(\sum_{k=1}^s e_k P_k)^b \neq 0$ since $e_{k_0} \ge 1$). By Theorem 8.1 Case A at $r = 0$ — which here requires only **unconditional** $\mathbb{Q}$-independence of $\{i\tau/2, \log\tau, \log p_1, \dots, \log p_s\}$ via Lindemann (1882) and unique prime factorization, plus a **single** application of Schanuel's conjecture — $\{\tau, \log\tau, \log p_1, \dots, \log p_s\}$ are algebraically independent over $\overline{\mathbb{Q}}$, contradiction!
- **Subcase 2 ($K \in \mathbb{A}_{\mathbb{R}} \setminus \mathbb{Q}$)**: Here $1$ and $-K$ are $\mathbb{Q}$-linearly independent, so Theorem 8.1 Case A at $r = 1$, $\alpha_1 = -K$ proves that $\{\tau, \log\tau, \log p_1, \dots, \log p_s, \tau^{-K}\}$ are jointly algebraically independent over $\overline{\mathbb{Q}}$. The linear-bilinear equation $\tau^{-K}(\sum e_k \log p_k) - \sum f_k \log p_k - J\log\tau = 0$ has nonzero monomial $\tau^{-K} \log p_{k_0}$ with coefficient $e_{k_0} \ge 1$, contradicting algebraic independence! $\blacksquare$

**Unconditional Status Summary**:
- *Unconditionally proved partial cases*: (i) $m = 1, J = 0$: impossible since $n^{\tau^{-K}} > 1$; (ii) $J = 0, K > 0, 1 < n < 2^{\tau^K}$ (e.g. $n = 2$, any $K > 0$): $1 < n^{\tau^{-K}} < 2 \implies n^{\tau^{-K}} \notin \mathbb{Z}$; (iii) $J = 0, K \in \mathbb{Q}\setminus\{0\}$ with $m, n$ multiplicatively dependent ($\log m/\log n \in \mathbb{Q}$): contradicts Lindemann (1882); (iv) any fixed tuple $(n, m, K, J)$ can be certified unequal in Arb.
- *Unconditionally OPEN*: Universal separation even for $J = 0, K = 1$ and multiplicatively independent $(n, m)$ (e.g. whether $\tau^{-1} = \log m / \log n$ is ruled out for all $m, n$ simultaneously — recall the `TC-018` counter-control $2^{\log_2 3} = 3$ where a transcendental exponent maps an integer to an integer!).

### 8B(d) Why Separation Alone Supplies NO Implication from $H$

The core TC reductio implication is
$$H \Longrightarrow Q, \qquad \text{where } Q := \bigl(\exists K \neq J \in \mathbb{A}_{\mathbb{R}},\; m, n \in \mathbb{Z}\setminus\{0\} : m \tau^K = n \tau^J\bigr),$$
or analogously $H \implies Q'$ for a collision $n^{\tau^{-K}} = m \tau^J$ or a nontrivial ambient kernel element $\sum a_j \tau^{K_j} = 0$.

Logically, establishing $\neg Q$ (or $\neg Q'$) is **strictly orthogonal** to establishing $H \implies Q$:
- On rational grades $K \neq J \in \mathbb{Q}$, $\neg Q$ was **already proved unconditionally in 1882 by Lindemann**!
- Off at most one rational line in $\mathbb{A}_{\mathbb{R}}$, $\neg Q$ is **already proved unconditionally by Gelfond–Schneider** (`TC-020`, `TC-028`).
- Strengthening $\neg Q$ to all of $\mathbb{A}_{\mathbb{R}}$, extending it to $\overline{\mathbb{Q}}(\log\tau, \log p_k)[\mathbb{A}_{\mathbb{R}}]$ (Theorem 8.1), proving $n^{\tau^{-K}} \neq m \tau^J$ (Theorem 8.2), or even hypothetically accepting all of `openai/math` Family 382 (Schanuel + odd-zeta independence) establishes only statements about $(\tau, \log\tau, \log p_k, \zeta(2h+1))$ that hold **identically whether RH is true or false**.
- Without an independent zeta-analytic theorem deriving a forbidden collision $Q$ (or $Q'$) from the existence of an off-critical zero $H$, transcendence separation supplies **zero implication from $H$** and **zero progress toward RH**. (This logical transcendence-separation firewall is formalized in Lean 4 in [Theorem 7](../../formal/RiemannScope/TrivialZeroArithmeticCompatibility.lean#L2163-L2254), `grade_zero_pullback_base_change_and_transcendence_separation_firewall_tc066`; the underlying transcendence theorems of Lindemann, Gelfond–Schneider, and Schanuel remain outside Lean.)

### 8B(e) Rational vs. Irrational Algebraic Powers $K$ for $\zeta(2h+1)/\tau^K$

Recall from §4 that at grade $K \in \mathbb{A}_{\mathbb{R}}$, the trivial-zero derivative is
$$\zeta_K'(-2 h a_K) = \frac{(-1)^h (2h)!}{2}\, \frac{\zeta(2h + 1)}{\tau^{2h + K}} \qquad (h \ge 1).$$
For a fixed integer $h \ge 1$, define the set of real algebraic grades making the normalized ratio algebraic:
$$E_h := \left\{K \in \mathbb{A}_{\mathbb{R}} : \frac{\zeta(2h + 1)}{\tau^K} \in \overline{\mathbb{Q}}\right\}.$$

**Proposition 8.3 (Sharp Dichotomy Between $K \in \mathbb{Q}$ and $K \in \mathbb{A}_{\mathbb{R}} \setminus \mathbb{Q}$ — `PROVED_IN_PAPER` + `PROVED_CONDITIONAL`).**
1. **Unconditional affine-collinearity constraint (`PROVED_IN_PAPER` via Lindemann & Gelfond–Schneider)**:
   If $K_1, K_2 \in E_h$, then since $\zeta(2h+1) > 1$, dividing $\zeta(2h+1)/\tau^{K_1} \in \overline{\mathbb{Q}}^\times$ by $\zeta(2h+1)/\tau^{K_2} \in \overline{\mathbb{Q}}^\times$ gives $\tau^{K_2 - K_1} \in \overline{\mathbb{Q}}^\times$, i.e. $K_2 - K_1 \in S_\tau$. Because $S_\tau \cap \mathbb{Q} = \{0\}$ (Lindemann 1882) and $\dim_{\mathbb{Q}} S_\tau \le 1$ (Gelfond–Schneider, `TC-020`), $E_h$ is either empty, a singleton, or contained in a single affine rational line $K_* + \mathbb{Q}\alpha_0$ ($\alpha_0 \notin \mathbb{Q}$); in particular, **$|E_h \cap \mathbb{Q}| \le 1$ unconditionally** (at most one rational grade $K \in \mathbb{Q}$ could make $\zeta(2h+1)/\tau^K$ algebraic!).
   *(Note on classical unconditional status: Apéry (1978) proved $\zeta(3) \notin \mathbb{Q}$, and Rivoal (2000) / Zudilin (2001) proved infinitely many $\zeta(2h+1)$ are irrational with at least one of $\zeta(5), \zeta(7), \zeta(9), \zeta(11)$ irrational; transcendence of $\zeta(3)$, irrationality of $\zeta(5)$, and $E_h \cap \mathbb{Q} = \emptyset$ remain classically open unconditionally. We explicitly correct `TC-028` §O's over-strong passing remark asserting $\zeta(5) \notin \mathbb{Q}$ unconditionally.)*
2. **Rational powers $K = p/q \in \mathbb{Q}$ (`PROVED_CONDITIONAL` on algebraic independence of $\{\tau, \zeta(2h+1)\}$)**:
   Because $\tau^{p/q}$ is **algebraic over $\overline{\mathbb{Q}}(\tau)$** ($X^q - \tau^p = 0$ for $p \ge 0$, $\tau^{-p} X^q - 1 = 0$ for $p < 0$), algebraic independence of $\tau$ and $\zeta(2h+1)$ over $\overline{\mathbb{Q}}$ (as predicted by Grothendieck's period conjecture for mixed Tate motives and claimed in unrefereed `openai/math` Family 382 Paper #6) **immediately implies $E_h \cap \mathbb{Q} = \emptyset$** — i.e., $\zeta(2h+1)/\tau^K$ is transcendental for **every** rational grade $K \in \mathbb{Q}$, including all native trivial-zero derivatives $\zeta'(-2h) = \frac{(-1)^h(2h)!}{2}\zeta(2h+1)/\tau^{2h}$ and all rational-grade derivatives $\zeta_K'(-2h a_K)$ ($K \in \mathbb{Q}$).
3. **Irrational algebraic powers $K \in \mathbb{A}_{\mathbb{R}} \setminus \mathbb{Q}$ (Strict Logical Gap Beyond Both Schanuel and Odd-Zeta Independence)**:
   For $K \in \mathbb{A}_{\mathbb{R}} \setminus \mathbb{Q}$, the power $\tau^K = e^{K\log\tau}$ is **NOT** algebraic over $\overline{\mathbb{Q}}(\tau)$. Consequently:
   - Assuming **only** algebraic independence of $\{\tau, \zeta(3), \zeta(5), \dots\}$ over $\overline{\mathbb{Q}}$ does **NOT** imply $\zeta(2h+1)/\tau^K \notin \overline{\mathbb{Q}}$ for $K \in \mathbb{A}_{\mathbb{R}} \setminus \mathbb{Q}$ (it leaves $E_h \cap (\mathbb{A}_{\mathbb{R}} \setminus \mathbb{Q})$ unconstrained beyond Proposition 8.3(1)).
   - Assuming **only** Schanuel's conjecture gives $S_\tau = \{0\}$, which strengthens Proposition 8.3(1) to **$|E_h| \le 1$** (at most one real algebraic grade $K \in \mathbb{A}_{\mathbb{R}}$ can make $\zeta(2h+1)/\tau^K$ algebraic), but does **not** show $E_h = \emptyset$, because $\zeta(2h+1)$ is not known to lie in the exponential field generated by Schanuel inputs.
   - Even assuming the **conjunction** of Schanuel's conjecture **and** joint algebraic independence of $\{\tau, \zeta(3), \zeta(5), \dots\}$ over $\overline{\mathbb{Q}}$ yields only $E_h \cap \mathbb{Q} = \emptyset$ and $|E_h \cap (\mathbb{A}_{\mathbb{R}} \setminus \mathbb{Q})| \le 1$ — it still does **not** formally imply $E_h \cap (\mathbb{A}_{\mathbb{R}} \setminus \mathbb{Q}) = \emptyset$ without a unified **joint exponential-period independence principle** (linking the exponential generators $\tau^K = e^{K\log\tau}$ with the mixed Tate periods $\zeta(2h+1)$ in a single ambient field).

---

## Summary of Remaining Open Obligations From §§6–8

1. **§6**: Any Hilbert-space realization of the Weil form $B$ on the grade span must leave the localized $L^1(\mathbb{R}; \mathcal{H})$ sampler regime (where Theorem 6.6 forces $T \equiv 0$) and simultaneously annihilate the Weil radical ($\operatorname{im}(\mathcal{E})$, $g_\infty$) while retaining every nontrivial zero mode with multiplicity.
2. **§7**: Closing `SUBGATE-TC-042B` via $|d_m| \le C/[(m+1)^{5/4}\log(m+2)]$ is RH-circular (Theorem 7.5); any non-circular downstream proof of $\sup_{X \ge 1} |W(X)| < \infty$ must exploit signed cancellation across $i = 0, \dots, 6$ and $m \ge 0$ without postulating $d_m = O_\varepsilon((m+1)^{-5/4+\varepsilon})$. Along `SUBGATE-TC-043A`, `PREM-07` remains active on the complete-observable $D_{\mathrm{core}}/S_{\mathrm{core}}$ branch and the surviving arithmetic compensation inequality $E_\lambda(Y) - 4\widetilde{D}(Y) \le A_\eta Y^\eta + B_\eta (\log Y)^{2-\kappa_\eta}\widetilde{D}(Y)$ remains **`OPEN`**.
3. **§8**: Verbatim PDF verification of eq. (3.6) in `arXiv:0707.2406` remains `UNVERIFIED_VERBATIM_PDF_UNAVAILABLE`; `openai/math` Family 382 remains `UNREFEREED_EXTERNAL_CLAIM`; and even full conditional transcendence separation (Theorems 8.1–8.2) supplies no implication from $H$ to a collision.
