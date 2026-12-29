/-
RiemannScope.SameZeroGradeReversal
TASK-TC-067 (EPIC-TC-042 / SUBGATE-TC-043A / OBL-CT-001A):
Transcendental Continuation and the Arithmetic of One Zero —
Same-Zero Grade-Reversal Test, Common-Sequence Nearest-Branch Uniqueness,
Altered Euler Quotient Weighted Divisor Identity, Separate Divisor-Phase
Derivative Order, Positive Divisor-Pair Weights, and Quadratic Mellin
Complex-Pole Non-Hermitianity.

EPISTEMIC & SCOPE CLASSIFICATION:
1. CONCRETE_ANALYTIC_IN_LEAN:
   - §2 (Same-Zero Grade-Reversal & Fixed Q_K Rigidity):
     Exact conjugate symmetry `page3MellinJ (star z) = star (page3MellinJ z)` and
     `page3MellinJ (1 - star ρ) = star (page3MellinJ ρ)` via `Complex.Gamma_conj`;
     genuine `MeasureTheory.integral` Mellin scaling
     `∫_{X > 0} (T_K G)(X) X^(-z) dX = χ_{z,b}(K) ∫_{Y > 0} G(Y) Y^(-z) dY` on `Set.Ioi 0`;
     exact grade-reversal involution `(P^*)^* = P` and residue reversal
     `L_ρ(P^*) = star (L_{ρ#}(P))` for arbitrary multiplicity `m_ρ ≥ 1` and base `b > 0`;
     real 3-grade diagnostic `P = T_{2K} - 2 Re(h) T_K + |h|^2 I` with `q(h) = 0` and
     `q(h⁻¹) = 0 ↔ ‖h‖ = 1` (hence `L_ρ(P^*) = 0 ↔ Re(ρ) = 1/2` for `K ≠ 0, b > 1`);
     exact largest reversal-invariant subspace `ker L_ρ ∩ ker L_{ρ#}` inside `ker L_ρ`;
     fixed zero-free self-adjoint operator `Q_K = 2 I - T_K - T_{-K}`, normalized defect
     `d_{ρ,b}(K) = L_ρ(Q_K) / L_ρ(I) = 2 - 2 cosh(K (ρ - 1/2) log b)` (independent of `m_ρ ≥ 1`),
     exact real/imaginary parts, partner conjugation `d_{ρ#,b}(K) = star (d_{ρ,b}(K))`, and
     full irrationality equivalence `d_{ρ,b}(1), d_{ρ,b}(√2) ∈ ℝ ↔ Re(ρ) = 1/2` for EVERY
     base `b > 1` and EVERY non-real zero `Im(ρ) ≠ 0` (via `irrational_sqrt_two`, zero
     transcendence assumptions).
   - §3A (Common-Sequence Control & Linear Independence):
     Genuine `iteratedDeriv r` scaling `iteratedDeriv r (fun X => G (s * X)) 0 = s^r * iteratedDeriv r G 0`
     and Base-13 Taylor factor `1 + 13^r ≥ 2 > 0`; exact nearest-branch strict-inequality
     uniqueness `‖X_{K,n}‖ > ‖X_{K_max,n_0}‖` for every `(K, n) ≠ (K_max, n_0)` and every
     base `b > 1` with nonzero jump coefficient `c_{K_max} √(b^{K_max}) (a(n_0)/n_0) P(-1) ≠ 0`;
     genuine `LinearIndependent ℂ` of finite grade-character families `{K ↦ b^(K(x - 1/2))}`
     on any ray `Set.Ici x_0` (and of `{K ↦ b^(K(x - 1/2)) D(x)}` whenever `D` is eventually
     nonzero as `x → +∞`, plus proof that any nonzero polynomial-growth Dirichlet series `D_a`
     satisfies `n_0^x D_a(x) → a(n_0) ≠ 0`).
   - §3B (Altered Euler Quotient Positivity & Weighted Divisor Identity):
     Exact prime-power positivity `a_{N,t}(p^k) > 0` and relative error `< ε` under
     `2(N^(-2/5) + N^(-3/5)) ≤ ε ≤ 1`, explicit threshold `N > (4/ε)^(5/2)`, and sharp
     unconditional cutoff `N ≥ 17` (`p > 17 ⇒ p ≥ 19 ⇒ a_{N,t}(p^k) > 0` for all `k ≥ 1, t ∈ ℝ`);
     well-founded recursive `weightedDivisorSeriesA a`, exact weighted divisor identity
     `∑_{d | n} a(d) A(n/d) = A(n) log n` (`∀ n ≥ 1`), uniqueness from `A(1) = 1`, inductive
     positivity `A(n) > 0` for ALL `n ≥ 1`, multiplicativity `A(m n) = A(m) A(n)` for coprime
     `m, n` when `a` is prime-power supported, native unit recovery `a = Λ ⇒ A(n) = 1`, and
     explicit witness `A(p) = 1 - 2(p^(-2/5) + p^(-3/5)) cos(t log p)` showing `A(p) ≠ 1` for
     `p > N` with `cos(t log p) ≠ 0`.
   - §4A (Separate Divisor Phase & k-th Derivative Pole-Detection Order):
     Genuine `iteratedDeriv k` formula for `-m (w - ρ)⁻¹` and genuine `iteratedDeriv m` formula
     `iteratedDeriv m (fun w => (w - ρ)^m g(w)) ρ = m! g(ρ)`; exact decomposition of
     `ζ(z) D^(k)(z)` proving removable/finite behavior for `k < m`, exact pole of order
     `k + 1 - m ≥ 1` for `k ≥ m`, exact simple-pole residue `(-1)^(m+1) m ζ^(m)(ρ) ≠ 0` at
     `k = m`, and moving-pole specialization along `z = ρ + h, w = λ h` (`λ ≠ -1` vs singular
     `λ = -1`).
   - §4B (Exact Finite Divisor-Pair Identity & E_u Prime-Power Algebra):
     Exact finite divisor sum `∑_{m | n} c_u^{(w)}(m) = V_n^{(w)}(u)` and exact finite Möbius
     inversion `c_u^{(w)}(n) = ∑_{m | n} μ(n/m) V_m^{(w)}(u) = ∑_{lcm(d,e)=n} w(d)w(e)[1 - cos(u log(d/e))]`
     for ANY weight `w` (`∀ n ≥ 1`); unconditional nonnegativity `c_u^{(w)}(n) ≥ 0` when `w ≥ 0`;
     for native `w = Λ`: `0 ≤ c_u(n) ≤ V_n(u) ≤ (log n)^2 ≤ 2 (log n)^2`, `c_u(1) = c_u(p) = 0`,
     and `c_0(n) = 0`; non-uniform `u → 0` rational coalescing identity; exact `HasSum` closed
     form for `E_{u,p}(z)` (`4 sin^2((u/2) log p) = 2(1 - cos(u log p))`), exact `X^2, X^3`
     leading expansion, uniform prime majorant on `Re(z) ≥ σ_0 > 1/2`, and unconditional
     `Summable` of `‖E_{u,p}(z)‖` over primes for all `Re(z) > 1/2`.
   - §4C (Finite PSD, Mellin Diagonal Scaling, Complex Non-Hermitianity, & Altered Control):
     Exact finite Hermitian PSD of `H_{K,J,R}(X)` for any nonnegative weights `w ≥ 0`;
     derivative conjugation `M_{P*}'(ρ) = -star (M_P'(ρ#))`; genuine `MeasureTheory.integral`
     complex symmetry `K_{K,J}(z) = K_{J,K}(z)`, translation scaling `K_{K,J}(z) = u_K^z K_{0,J-K}(z)`,
     and exact diagonal scaling `K_{K,K}(z) = u_K^z K_{0,0}(z)` (exponent `z`, NOT `z - 1/2`);
     unconditional complex-pole non-Hermitianity obstruction proving `K_{0,0}(ρ), K_{1,1}(ρ), K_{√2,√2}(ρ)`
     cannot all be real for ANY base `b > 1` and ANY non-real zero `Im(ρ) ≠ 0` (including every
     critical zero `ρ = 1/2 + i γ`) whenever `K_{0,0}(ρ) ≠ 0`; parallel positivity of altered
     Version 1 `c_u^{(a)}(n) ≥ 0` & `H^{(a)}_{K,J,R}(X) ⪰ 0` contrasted against explicit negative
     witnesses `V_p^{mix}(u) < 0` for Version 2 at every prime `p > N` with `cos(t log p) < 0`
     and every `u ∈ ℝ` (plus unconditional existence for all `N ≥ 17`).
2. ANALYTIC ARGUMENTS OUTSIDE LEAN (NOT formalized in this module):
   - No real zeta zero in `(0, 1)` (`Im(ρ) ≠ 0`), Mellin integral derivation of `J(z)` and
     meromorphic continuation of `ζ(z)` / `F_N(z)` / `C_u(z)`, local complex winding around
     the four simple zeros `2/5 ± it, 3/5 ± it` of `F_N(z)`, global monodromy continuation of
     `G_a(X)` to the branch cut, Landau's theorem `z = 1` shielding, and the open obligations
     `SUBGATE-TC-043A = OPEN`, `OBL-CT-001A = OPEN`, `tc_programme_proved = false`,
     `rh_proved = false`, `global_energy_improvement_claimed = false`.

Uses canonical circle constant `RiemannScope.tau` exclusively; zero unfinished proofs;
zero custom axioms (`#print axioms` subset of `[propext, Classical.choice, Quot.sound]`).
-/

import Mathlib.Data.Real.Irrational
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.PSeries
import Mathlib.LinearAlgebra.LinearIndependent
import RiemannScope.LimitSurvivalMonodromyBand

open scoped ArithmeticFunction BigOperators Nat
open MeasureTheory Classical Filter

noncomputable section

namespace RiemannScope

/-! ### Core Definitions (`TASK-TC-067`) -/

/-- Reflected-conjugate zero partner `ρ# = 1 - star ρ` (flips `δ ↦ -δ`, preserves `γ`). -/
def zeroPartnerSharp (ρ : ℂ) : ℂ :=
  1 - star ρ

/-- Grade scale factor `u_K = b^K` (for canonical base `b = RiemannScope.tau`, `u_K = τ^K`). -/
def gradeScaleBase (b K : ℝ) : ℝ :=
  b ^ K

/-- Centered unitary grade action `(T_K G)(X) = √(b^K) * G(b^K * X)` on `L^2((0, ∞), dX)`. -/
def centeredGradeOp (b K : ℝ) (G : ℝ → ℂ) (X : ℝ) : ℂ :=
  ((Real.sqrt (b ^ K) : ℝ) : ℂ) * G (b ^ K * X)

/-- Grade character `χ_{ρ, b}(K) = b^(K * (ρ - 1/2))`. -/
def gradeCharacter (b : ℝ) (ρ : ℂ) (K : ℝ) : ℂ :=
  (b : ℂ) ^ ((K : ℂ) * (ρ - 1 / 2))

/-- Grade-reversal involution `P^* = ∑_K star(b_K) T_{-K}` on finite grade polynomials `ℝ →₀ ℂ`. -/
def gradePolyRev (P : ℝ →₀ ℂ) : ℝ →₀ ℂ :=
  (P.equivMapDomain (Equiv.neg ℝ)).mapRange (starRingEnd ℂ) (map_zero _)

/-- Mellin symbol `M_P(z) = ∑_K b_K χ_{z, b}(K)` of a finite grade polynomial `P = ∑_K b_K T_K`. -/
def gradePolySymbol (b : ℝ) (z : ℂ) (P : ℝ →₀ ℂ) : ℂ :=
  P.sum (fun K c => c * gradeCharacter b z K)

/-- One-zero residue functional `L_ρ(P) = -m_ρ J(ρ) M_P(ρ)` for arbitrary multiplicity `m_ρ`. -/
def residueFunctionalL (b : ℝ) (m : ℕ) (ρ : ℂ) (P : ℝ →₀ ℂ) : ℂ :=
  -((m : ℂ) * page3MellinJ ρ * gradePolySymbol b ρ P)

/-- Real-coefficient 3-grade diagnostic polynomial `P = T_{2K} - 2 Re(h) T_K + |h|^2 I`. -/
def diagThreeGradePoly (K : ℝ) (h : ℂ) : ℝ →₀ ℂ :=
  Finsupp.single (2 * K) 1 + Finsupp.single K (-((2 * h.re : ℝ) : ℂ)) +
    Finsupp.single 0 ((Complex.normSq h : ℝ) : ℂ)

/-- Diagnostic quadratic `q_h(w) = (w - h)(w - star h) = w^2 - 2 Re(h) w + |h|^2`. -/
def diagThreeGradeQuad (h w : ℂ) : ℂ :=
  (w - h) * (w - star h)

/-- Fixed zero-free self-adjoint operator `Q_K = (I - T_K)^*(I - T_K) = 2 I - T_K - T_{-K}`. -/
def fixedZeroFreeOpQ (K : ℝ) : ℝ →₀ ℂ :=
  Finsupp.single 0 2 + Finsupp.single K (-1) + Finsupp.single (-K) (-1)

/-- Normalized grade-reversal defect `d_{ρ, b}(K) = 2 - 2 cosh(K (ρ - 1/2) log b)`. -/
def normalizedReversalDefectD (b : ℝ) (ρ : ℂ) (K : ℝ) : ℂ :=
  2 - 2 * Complex.cosh ((K : ℂ) * (ρ - 1 / 2) * ((Real.log b : ℝ) : ℂ))

/-- §3B altered arithmetic sequence: for prime powers `n = p^k` with `p > N`,
    `a_{N, t}(p^k) = Λ(p^k) * [1 - 2(n^(-2/5) + n^(-3/5)) cos(t log n)]`; else `Λ(n)`. -/
def alteredWeightA (N : ℕ) (t : ℝ) (n : ℕ) : ℝ :=
  if ∃ p k : ℕ, p.Prime ∧ 1 ≤ k ∧ N < p ∧ n = p ^ k then
    ArithmeticFunction.vonMangoldt n *
      (1 - 2 * ((n : ℝ) ^ (-(2 / 5 : ℝ)) + (n : ℝ) ^ (-(3 / 5 : ℝ))) *
        Real.cos (t * Real.log (n : ℝ)))
  else
    ArithmeticFunction.vonMangoldt n

/-- §3B Dirichlet-series coefficient `A(n)` uniquely determined by `A(0) = 0`, `A(1) = 1`, and
    `A(n) = (log n)⁻¹ ∑_{d | n, d > 1} a(d) A(n / d)` for `n ≥ 2`. -/
def weightedDivisorSeriesA (a : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | 1 => 1
  | n + 2 =>
      (Real.log ((n + 2 : ℕ) : ℝ))⁻¹ *
        ∑ d ∈ ((n + 2).divisors.filter (fun d : ℕ => 1 < d)).attach,
          a d.1 * weightedDivisorSeriesA a ((n + 2) / d.1)
termination_by n => n
decreasing_by
  simp_wf
  have hd : 1 < d.1 := (Finset.mem_filter.mp d.2).2
  exact Nat.div_lt_self (Nat.succ_pos _) hd

/-- §4B divisor phase sum `S_n^{(w)}(u) = ∑_{d | n} w(d) d^(-i u)`. -/
def divisorPhaseSumS (w : ℕ → ℝ) (u : ℝ) (n : ℕ) : ℂ :=
  ∑ d ∈ n.divisors, ((w d : ℝ) : ℂ) * (d : ℂ) ^ (-(Complex.I * (u : ℂ)))

/-- §4B positive divisor-pair weight
    `c_u^{(w)}(n) = ∑_{lcm(d, e) = n} w(d) w(e) [1 - cos(u log(d / e))]`. -/
def pairWeightC (w : ℕ → ℝ) (u : ℝ) (n : ℕ) : ℝ :=
  ∑ pq ∈ (n.divisors ×ˢ n.divisors).filter (fun pq => Nat.lcm pq.1 pq.2 = n),
    w pq.1 * w pq.2 * (1 - Real.cos (u * Real.log ((pq.1 : ℝ) / (pq.2 : ℝ))))

/-- §4B summatory phase defect `V_n^{(w)}(u) = (∑_{d | n} w(d))^2 - ‖S_n^{(w)}(u)‖^2`. -/
def phaseDefectV (w : ℕ → ℝ) (u : ℝ) (n : ℕ) : ℝ :=
  (∑ d ∈ n.divisors, w d) ^ 2 - ‖divisorPhaseSumS w u n‖ ^ 2

/-- §4C Version 2 mixed quantity `V_n^{mix}(u) = (log n)^2 - ‖S_n^{(w)}(u)‖^2`. -/
def mixedNativeSquareV (w : ℕ → ℝ) (u : ℝ) (n : ℕ) : ℝ :=
  (Real.log (n : ℝ)) ^ 2 - ‖divisorPhaseSumS w u n‖ ^ 2

/-- §4B exact closed-form same-prime correction term
    `E_{u, p}(z) = 2 (log p)^2 (1 - cos(u log p)) p^(-2z) / ((1 - p^(-z))^2 (1 - p^(-(z+iu))) (1 - p^(-(z-iu))))`. -/
def lcmProductCorrectionPrimeE (u : ℝ) (p : ℕ) (z : ℂ) : ℂ :=
  (2 * ((Real.log (p : ℝ) : ℝ) : ℂ) ^ 2 *
    ((1 - Real.cos (u * Real.log (p : ℝ)) : ℝ) : ℂ) * (p : ℂ) ^ (-(2 : ℂ) * z)) /
    ((1 - (p : ℂ) ^ (-z)) ^ 2 *
      (1 - (p : ℂ) ^ (-(z + Complex.I * (u : ℂ)))) *
      (1 - (p : ℂ) ^ (-(z - Complex.I * (u : ℂ)))))

/-- §4C finite quadratic matrix
    `H_{K, J, R}(X) = ∑_{n=2}^R (w(n)/n) (T_K f)(X/n) star((T_J f)(X/n))`. -/
def finiteQuadraticGramH (b : ℝ) (w : ℕ → ℝ) (f : ℝ → ℂ) (R : ℕ) (K J : ℝ) (X : ℝ) : ℂ :=
  ∑ n ∈ Finset.Icc 2 R,
    ((w n / (n : ℝ) : ℝ) : ℂ) *
      centeredGradeOp b K f (X / (n : ℝ)) * star (centeredGradeOp b J f (X / (n : ℝ)))

/-- §4C product Mellin kernel
    `K_{K, J}(z) = ∫_{X ∈ (0, ∞)} (T_K f)(X) (T_J f)(X) X^(-z) dX` for real kernel `f`. -/
def productMellinKernelK (b : ℝ) (f : ℝ → ℝ) (K J : ℝ) (z : ℂ) : ℂ :=
  ∫ X in Set.Ioi (0 : ℝ),
    centeredGradeOp b K (fun t => (f t : ℂ)) X *
      centeredGradeOp b J (fun t => (f t : ℂ)) X * (X : ℂ) ^ (-z)

/-! ### Private Auxiliary Lemmas -/

private theorem sinh_eq_zero_iff_tc067_aux (x : ℝ) : Real.sinh x = 0 ↔ x = 0 :=
  ⟨fun h => Real.sinh_strictMono.injective (h.trans Real.sinh_zero.symm),
    fun h => by rw [h, Real.sinh_zero]⟩

private theorem cosh_re_im_tc067_aux (a b : ℝ) :
    (Complex.cosh ((a : ℂ) + (b : ℂ) * Complex.I)).re = Real.cosh a * Real.cos b ∧
    (Complex.cosh ((a : ℂ) + (b : ℂ) * Complex.I)).im = Real.sinh a * Real.sin b := by
  have h1 : Complex.exp ((a : ℂ) + (b : ℂ) * Complex.I) =
      ((Real.exp a : ℝ) : ℂ) * (Complex.cos (b : ℂ) + Complex.sin (b : ℂ) * Complex.I) := by
    rw [Complex.exp_add, Complex.ofReal_exp, Complex.exp_mul_I]
  have h2 : Complex.exp (-((a : ℂ) + (b : ℂ) * Complex.I)) =
      ((Real.exp (-a) : ℝ) : ℂ) * (Complex.cos (b : ℂ) - Complex.sin (b : ℂ) * Complex.I) := by
    have hneg : -((a : ℂ) + (b : ℂ) * Complex.I) = ((-a : ℝ) : ℂ) + ((-b : ℝ) : ℂ) * Complex.I := by
      push_cast; ring
    rw [hneg, Complex.exp_add, Complex.ofReal_exp, Complex.exp_mul_I]
    simp [Complex.cos_neg, Complex.sin_neg, sub_eq_add_neg]
  rw [Complex.cosh, h1, h2]
  rw [← Complex.ofReal_cos, ← Complex.ofReal_sin]
  constructor
  · simp only [Complex.div_ofNat_re, Complex.add_re, Complex.mul_re, Complex.sub_re,
      Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im, Real.cosh_eq]
    ring
  · simp only [Complex.div_ofNat_im, Complex.add_im, Complex.mul_im, Complex.sub_im,
      Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im, Real.sinh_eq]
    ring

private theorem sin_one_and_sqrt_two_ne_tc067_aux {α : ℝ} (hα : α ≠ 0)
    (h1 : Real.sin α = 0) (h2 : Real.sin (Real.sqrt 2 * α) = 0) : False := by
  obtain ⟨k, hk⟩ := Real.sin_eq_zero_iff.mp h1
  obtain ⟨m, hm⟩ := Real.sin_eq_zero_iff.mp h2
  have hk0 : (k : ℝ) ≠ 0 := by
    intro h0
    rw [h0, zero_mul] at hk
    exact hα hk.symm
  have hcross : (m : ℝ) * α = (Real.sqrt 2 * (k : ℝ)) * α := by
    have h1' := congr_arg (fun x : ℝ => (m : ℝ) * x) hk.symm
    have h2' := congr_arg (fun x : ℝ => (k : ℝ) * x) hm
    dsimp only at h1' h2'
    linear_combination h1' + h2'
  have hmk : (m : ℝ) = Real.sqrt 2 * (k : ℝ) := mul_right_cancel₀ hα hcross
  have hrat : ((m : ℚ) / (k : ℚ) : ℝ) = Real.sqrt 2 := by
    push_cast
    exact (div_eq_iff hk0).mpr hmk
  exact irrational_sqrt_two ⟨(m : ℚ) / (k : ℚ), by simpa using hrat⟩

private theorem page3MellinJ_conj_tc067_aux (z : ℂ) :
    page3MellinJ (star z) = star (page3MellinJ z) := by
  unfold page3MellinJ
  have h1 : (1 - star z : ℂ) = star (1 - z) := by simp
  have h2 : (1 + star z / 2 : ℂ) = star (1 + z / 2) := by simp
  have h3 : (1 + star (1 - z) / 2 : ℂ) = star (1 + (1 - z) / 2) := by simp
  rw [h1, h2, h3]
  simp only [Complex.star_def, Complex.Gamma_conj, map_mul, map_pow, Complex.conj_ofReal]

private theorem page3MellinJ_sharp_tc067_aux (ρ : ℂ) :
    page3MellinJ (zeroPartnerSharp ρ) = star (page3MellinJ ρ) := by
  unfold zeroPartnerSharp
  have hsym := (page3_mixed_grade_branch_separation_base13_collision_and_finite_prime_invariance_tc066r).2.2.2.1.1
  rw [hsym (star ρ), page3MellinJ_conj_tc067_aux]

private theorem gradeCharacter_eq_exp_tc067_aux {b : ℝ} (hb : 0 < b) (z : ℂ) (K : ℝ) :
    gradeCharacter b z K = Complex.exp ((K : ℂ) * (z - 1 / 2) * ((Real.log b : ℝ) : ℂ)) := by
  unfold gradeCharacter
  rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr hb.ne'), ← Complex.ofReal_log hb.le]
  ring_nf

private theorem gradeCharacter_add_tc067_aux {b : ℝ} (hb : 0 < b) (z : ℂ) (K₁ K₂ : ℝ) :
    gradeCharacter b z (K₁ + K₂) = gradeCharacter b z K₁ * gradeCharacter b z K₂ := by
  rw [gradeCharacter_eq_exp_tc067_aux hb, gradeCharacter_eq_exp_tc067_aux hb,
    gradeCharacter_eq_exp_tc067_aux hb, ← Complex.exp_add]
  congr 1
  push_cast
  ring

private theorem gradeCharacter_zero_tc067_aux {b : ℝ} (hb : 0 < b) (z : ℂ) :
    gradeCharacter b z 0 = 1 := by
  rw [gradeCharacter_eq_exp_tc067_aux hb]
  simp

private theorem gradeCharacter_neg_eq_inv_tc067_aux {b : ℝ} (hb : 0 < b) (z : ℂ) (K : ℝ) :
    gradeCharacter b z (-K) = (gradeCharacter b z K)⁻¹ := by
  rw [gradeCharacter_eq_exp_tc067_aux hb, gradeCharacter_eq_exp_tc067_aux hb, ← Complex.exp_neg]
  congr 1
  push_cast
  ring

private theorem gradeCharacter_neg_eq_conj_sharp_tc067_aux {b : ℝ} (hb : 0 < b) (ρ : ℂ) (K : ℝ) :
    gradeCharacter b ρ (-K) = star (gradeCharacter b (zeroPartnerSharp ρ) K) := by
  rw [gradeCharacter_eq_exp_tc067_aux hb, gradeCharacter_eq_exp_tc067_aux hb,
    Complex.star_def, ← Complex.exp_conj]
  congr 1
  unfold zeroPartnerSharp
  apply Complex.ext
  · simp; ring
  · simp

private theorem gradeCharacter_norm_tc067_aux {b : ℝ} (hb : 0 < b) (ρ : ℂ) (K : ℝ) :
    ‖gradeCharacter b ρ K‖ = b ^ (K * (ρ.re - 1 / 2)) := by
  rw [gradeCharacter_eq_exp_tc067_aux hb, Complex.norm_eq_abs, Complex.abs_exp,
    Real.rpow_def_of_pos hb]
  congr 1
  simp
  ring

private theorem gradePolyRev_zero_tc067_aux : gradePolyRev 0 = 0 := by
  ext K
  simp [gradePolyRev, Finsupp.equivMapDomain_apply]

private theorem gradePolyRev_add_tc067_aux (P Q : ℝ →₀ ℂ) :
    gradePolyRev (P + Q) = gradePolyRev P + gradePolyRev Q := by
  ext K
  simp [gradePolyRev, Finsupp.equivMapDomain_apply]

private theorem gradePolyRev_single_tc067_aux (K : ℝ) (c : ℂ) :
    gradePolyRev (Finsupp.single K c) = Finsupp.single (-K) (star c) := by
  ext x
  simp [gradePolyRev, Finsupp.equivMapDomain_single, Finsupp.mapRange_single]

private theorem gradePolyRev_involutive_tc067_aux (P : ℝ →₀ ℂ) :
    gradePolyRev (gradePolyRev P) = P := by
  ext K
  simp [gradePolyRev, Finsupp.equivMapDomain_apply]

private theorem gradePolySymbol_zero_tc067_aux (b : ℝ) (z : ℂ) :
    gradePolySymbol b z 0 = 0 := by
  simp [gradePolySymbol]

private theorem gradePolySymbol_single_tc067_aux (b : ℝ) (z : ℂ) (K : ℝ) (c : ℂ) :
    gradePolySymbol b z (Finsupp.single K c) = c * gradeCharacter b z K := by
  simp [gradePolySymbol]

private theorem gradePolySymbol_add_tc067_aux (b : ℝ) (z : ℂ) (P Q : ℝ →₀ ℂ) :
    gradePolySymbol b z (P + Q) = gradePolySymbol b z P + gradePolySymbol b z Q := by
  unfold gradePolySymbol
  rw [Finsupp.sum_add_index']
  · intro K; simp
  · intro K c₁ c₂; ring

private theorem gradePolySymbol_rev_tc067_aux {b : ℝ} (hb : 0 < b) (ρ : ℂ) (P : ℝ →₀ ℂ) :
    gradePolySymbol b ρ (gradePolyRev P) = star (gradePolySymbol b (zeroPartnerSharp ρ) P) := by
  refine Finsupp.induction P ?_ ?_
  · simp [gradePolyRev_zero_tc067_aux, gradePolySymbol_zero_tc067_aux]
  · intro K c Q _ _ ih
    rw [gradePolyRev_add_tc067_aux, gradePolyRev_single_tc067_aux,
      gradePolySymbol_add_tc067_aux, gradePolySymbol_single_tc067_aux,
      gradePolySymbol_add_tc067_aux, gradePolySymbol_single_tc067_aux,
      ih, gradeCharacter_neg_eq_conj_sharp_tc067_aux hb]
    simp [star_mul, mul_comm]

private theorem diagThreeGradeQuad_inv_iff_norm_tc067_aux {h : ℂ} (hh : h ≠ 0) :
    diagThreeGradeQuad h h⁻¹ = 0 ↔ ‖h‖ = 1 := by
  unfold diagThreeGradeQuad
  constructor
  · intro hq
    rcases mul_eq_zero.mp hq with h1 | h2
    · have hsq : h ^ 2 = 1 := by
        have hinv_eq : h⁻¹ = h := sub_eq_zero.mp h1
        calc
          h ^ 2 = h * h := sq h
          _ = h * h⁻¹ := by rw [hinv_eq]
          _ = 1 := mul_inv_cancel hh
      have hnsq : ‖h‖ ^ 2 = 1 := by
        rw [← norm_pow, hsq, norm_one]
      nlinarith [norm_nonneg h]
    · have hprod : h * star h = 1 := by
        have : h⁻¹ = star h := sub_eq_zero.mp h2
        rw [← this, mul_inv_cancel hh]
      have hnsq : ‖h‖ ^ 2 = 1 := by
        have hre : (h * star h).re = 1 := by rw [hprod]; simp
        rw [Complex.star_def, Complex.mul_conj, Complex.ofReal_re,
          Complex.normSq_eq_abs, ← Complex.norm_eq_abs] at hre
        exact hre
      nlinarith [norm_nonneg h]
  · intro hnorm
    have hprod : h * star h = 1 := by
      rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_abs, ← Complex.norm_eq_abs, hnorm]
      simp
    have hinv : h⁻¹ = star h := by
      calc
        h⁻¹ = h⁻¹ * 1 := (mul_one _).symm
        _ = h⁻¹ * (h * star h) := by rw [hprod]
        _ = (h⁻¹ * h) * star h := by ring
        _ = star h := by rw [inv_mul_cancel hh, one_mul]
    rw [hinv, sub_self, mul_zero]

private theorem integral_mellin_centeredGradeOp_tc067_aux {b : ℝ} (hb : 0 < b) (K : ℝ)
    (G : ℝ → ℂ) (z : ℂ) :
    (∫ X in Set.Ioi (0 : ℝ), centeredGradeOp b K G X * (X : ℂ) ^ (-z)) =
      gradeCharacter b z K * ∫ Y in Set.Ioi (0 : ℝ), G Y * (Y : ℂ) ^ (-z) := by
  set u : ℝ := b ^ K
  have hu : 0 < u := Real.rpow_pos_of_pos hb K
  have hcongr : Set.EqOn
      (fun X : ℝ => centeredGradeOp b K G X * (X : ℂ) ^ (-z))
      (fun X : ℝ =>
        (((Real.sqrt u : ℝ) : ℂ) * (u : ℂ) ^ z) * (G (u * X) * ((u * X : ℝ) : ℂ) ^ (-z)))
      (Set.Ioi (0 : ℝ)) := by
    intro X hX
    have hXpos : 0 < X := hX
    dsimp only [centeredGradeOp]
    have hcp : ((u * X : ℝ) : ℂ) ^ (-z) = (u : ℂ) ^ (-z) * (X : ℂ) ^ (-z) := by
      rw [Complex.ofReal_mul]
      exact Complex.mul_cpow_ofReal_nonneg hu.le hXpos.le (-z)
    have hu0 : (u : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hu.ne'
    have hcancel : (u : ℂ) ^ z * (u : ℂ) ^ (-z) = 1 := by
      rw [← Complex.cpow_add _ _ hu0, add_neg_self, Complex.cpow_zero]
    rw [hcp]
    change ((Real.sqrt u : ℝ) : ℂ) * G (u * X) * (X : ℂ) ^ (-z) =
      (((Real.sqrt u : ℝ) : ℂ) * (u : ℂ) ^ z) * (G (u * X) * ((u : ℂ) ^ (-z) * (X : ℂ) ^ (-z)))
    calc
      ((Real.sqrt u : ℝ) : ℂ) * G (u * X) * (X : ℂ) ^ (-z)
          = ((Real.sqrt u : ℝ) : ℂ) * 1 * G (u * X) * (X : ℂ) ^ (-z) := by ring
      _ = ((Real.sqrt u : ℝ) : ℂ) * ((u : ℂ) ^ z * (u : ℂ) ^ (-z)) * G (u * X) * (X : ℂ) ^ (-z) := by
          rw [hcancel]
      _ = (((Real.sqrt u : ℝ) : ℂ) * (u : ℂ) ^ z) *
            (G (u * X) * ((u : ℂ) ^ (-z) * (X : ℂ) ^ (-z))) := by ring
  rw [MeasureTheory.setIntegral_congr measurableSet_Ioi hcongr,
    MeasureTheory.integral_mul_left]
  have hscale := MeasureTheory.integral_comp_mul_left_Ioi
    (fun Y : ℝ => G Y * (Y : ℂ) ^ (-z)) (0 : ℝ) hu
  simp only [mul_zero] at hscale
  rw [hscale, Complex.real_smul, ← mul_assoc]
  congr 1
  rw [gradeCharacter_eq_exp_tc067_aux hb]
  have hu0 : (u : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hu.ne'
  have hsqrt : ((Real.sqrt u : ℝ) : ℂ) = (u : ℂ) ^ ((1 / 2 : ℂ)) := by
    rw [Real.sqrt_eq_rpow, Complex.ofReal_cpow hu.le]
    norm_num
  have hinv : ((u⁻¹ : ℝ) : ℂ) = (u : ℂ) ^ (-1 : ℂ) := by
    rw [Complex.cpow_neg_one, Complex.ofReal_inv]
  rw [hsqrt, hinv]
  calc
    (u : ℂ) ^ (1 / 2 : ℂ) * (u : ℂ) ^ z * (u : ℂ) ^ (-1 : ℂ)
        = (u : ℂ) ^ (1 / 2 + z + (-1 : ℂ)) := by
            rw [← Complex.cpow_add _ _ hu0, ← Complex.cpow_add _ _ hu0]
    _ = (u : ℂ) ^ (z - 1 / 2) := by congr 1; ring
    _ = Complex.exp ((z - 1 / 2) * Complex.log (u : ℂ)) := by
            rw [Complex.cpow_def_of_ne_zero hu0]; ring_nf
    _ = Complex.exp ((K : ℂ) * (z - 1 / 2) * ((Real.log b : ℝ) : ℂ)) := by
            rw [← Complex.ofReal_log hu.le, Real.log_rpow hb]
            push_cast
            ring_nf

private theorem linearIndependent_exp_ray_tc067_aux {b : ℝ} (hb : 1 < b) (x₀ : ℝ) :
    LinearIndependent ℂ (fun K : ℝ => fun x : Set.Ici x₀ => gradeCharacter b ((x.1 : ℝ) : ℂ) K) := by
  have hb0 : 0 < b := lt_trans zero_lt_one hb
  have hlogb : 0 < Real.log b := Real.log_pos hb
  rw [linearIndependent_iff']
  intro S
  induction S using Finset.strongInduction with
  | H S ih =>
      intro c hc
      by_cases hS : S.Nonempty
      · set Kmax : ℝ := S.max' hS
        have hKmax_mem : Kmax ∈ S := Finset.max'_mem S hS
        have hzero : ∀ x : ℝ, x₀ ≤ x →
            ∑ K ∈ S, c K * gradeCharacter b (x : ℂ) K = 0 := by
          intro x hx
          have hfx := congr_fun hc ⟨x, hx⟩
          simpa only [Finset.sum_apply, smul_eq_mul] using hfx
        have hTend : Tendsto
            (fun x : ℝ => ∑ K ∈ S, c K * gradeCharacter b (x : ℂ) (K - Kmax))
            atTop (nhds (c Kmax)) := by
          have hterm : ∀ K ∈ S, Tendsto
              (fun x : ℝ => c K * gradeCharacter b (x : ℂ) (K - Kmax))
              atTop (nhds (if K = Kmax then c Kmax else 0)) := by
            intro K hK
            by_cases hEq : K = Kmax
            · subst hEq
              simp only [sub_self, gradeCharacter_zero_tc067_aux hb0, mul_one, ↓reduceIte]
              exact tendsto_const_nhds
            · simp only [hEq, ↓reduceIte]
              have hlt : K < Kmax := lt_of_le_of_ne (Finset.le_max' S K hK) hEq
              have hneg : (K - Kmax) * Real.log b < 0 :=
                mul_neg_of_neg_of_pos (sub_neg.mpr hlt) hlogb
              have hnorm_tend : Tendsto (fun x : ℝ => ‖c K * gradeCharacter b (x : ℂ) (K - Kmax)‖)
                  atTop (nhds 0) := by
                have heq : (fun x : ℝ => ‖c K * gradeCharacter b (x : ℂ) (K - Kmax)‖) =
                    fun x : ℝ => ‖c K‖ * Real.exp (((K - Kmax) * Real.log b) * (x - 1 / 2)) := by
                  funext x
                  rw [norm_mul, gradeCharacter_norm_tc067_aux hb0, Complex.ofReal_re,
                    Real.rpow_def_of_pos hb0]
                  congr 2
                  ring
                rw [heq]
                have hlin : Tendsto (fun x : ℝ => ((K - Kmax) * Real.log b) * (x - 1 / 2))
                    atTop atBot := by
                  have hshift : Tendsto (fun x : ℝ => x - 1 / 2) atTop atTop := by
                    simpa only [sub_eq_add_neg] using
                      tendsto_atTop_add_const_right atTop (-(1 / 2 : ℝ)) tendsto_id
                  exact Tendsto.const_mul_atTop_of_neg hneg hshift
                have hexp : Tendsto
                    (fun x : ℝ => Real.exp (((K - Kmax) * Real.log b) * (x - 1 / 2)))
                    atTop (nhds 0) := Real.tendsto_exp_atBot.comp hlin
                simpa using hexp.const_mul ‖c K‖
              exact tendsto_zero_iff_norm_tendsto_zero.mpr hnorm_tend
          have hsum := tendsto_finset_sum S hterm
          have hsum_val : (∑ K ∈ S, if K = Kmax then c Kmax else 0) = c Kmax := by
            rw [Finset.sum_eq_single Kmax]
            · simp
            · intro K _ hne; simp [hne]
            · intro hnot; exact (hnot hKmax_mem).elim
          rw [hsum_val] at hsum
          exact hsum
        have hEvZero : (fun x : ℝ => ∑ K ∈ S, c K * gradeCharacter b (x : ℂ) (K - Kmax)) =ᶠ[atTop]
            fun _ => (0 : ℂ) := by
          filter_upwards [eventually_ge_atTop x₀] with x hx
          have hfac : (∑ K ∈ S, c K * gradeCharacter b (x : ℂ) (K - Kmax)) =
              gradeCharacter b (x : ℂ) (-Kmax) * ∑ K ∈ S, c K * gradeCharacter b (x : ℂ) K := by
            rw [Finset.mul_sum]
            refine Finset.sum_congr rfl ?_
            intro K _
            have hsub : K - Kmax = K + (-Kmax) := sub_eq_add_neg K Kmax
            rw [hsub, gradeCharacter_add_tc067_aux hb0]
            ring
          rw [hfac, hzero x hx, mul_zero]
        have hcKmax : c Kmax = 0 := tendsto_nhds_unique hTend (tendsto_const_nhds.congr' hEvZero.symm)
        have hSsub : S.erase Kmax ⊂ S := Finset.erase_ssubset hKmax_mem
        have hc' : ∑ K ∈ S.erase Kmax, c K • (fun x : Set.Ici x₀ => gradeCharacter b ((x.1 : ℝ) : ℂ) K) = 0 := by
          have hadd := Finset.add_sum_erase S
            (fun K => c K • (fun x : Set.Ici x₀ => gradeCharacter b ((x.1 : ℝ) : ℂ) K)) hKmax_mem
          dsimp only at hadd
          rw [hcKmax, zero_smul, zero_add] at hadd
          exact hadd.trans hc
        intro K hK
        by_cases hEq : K = Kmax
        · exact hEq ▸ hcKmax
        · exact ih (S.erase Kmax) hSsub c hc' K (Finset.mem_erase.mpr ⟨hEq, hK⟩)
      · intro K hK
        exact (hS ⟨K, hK⟩).elim

private theorem dirichlet_series_tail_norm_bound_tc067_aux (a : ℕ → ℂ)
    (C A : ℝ) (hC : 0 ≤ C) (n₀ : ℕ) (hn₀2 : 2 ≤ n₀)
    (hbound : ∀ n : ℕ, 2 ≤ n → ‖a n‖ ≤ C * (n : ℝ) ^ A)
    {x : ℝ} (hx : A + 2 ≤ x) :
    Summable (fun k : ℕ => ‖a (k + (n₀ + 1)) * ((k + (n₀ + 1) : ℕ) : ℂ) ^ (-(x : ℂ))‖) ∧
    (n₀ : ℝ) ^ x * ‖∑' k : ℕ, a (k + (n₀ + 1)) * ((k + (n₀ + 1) : ℕ) : ℂ) ^ (-(x : ℂ))‖ ≤
      (C * (n₀ : ℝ) ^ (A + 2) * ∑' n : ℕ, ((n : ℝ) ^ (2 : ℝ))⁻¹) *
        ((n₀ : ℝ) / ((n₀ + 1 : ℕ) : ℝ)) ^ (x - (A + 2)) := by
  have hn₀_pos : (0 : ℝ) < (n₀ : ℝ) := by exact_mod_cast (lt_of_lt_of_le (by norm_num) hn₀2)
  have hKsum : Summable (fun n : ℕ => ((n : ℝ) ^ (2 : ℝ))⁻¹) :=
    Real.summable_nat_rpow_inv.mpr (by norm_num)
  have hKshift : Summable (fun k : ℕ => (((k + (n₀ + 1) : ℕ) : ℝ) ^ (2 : ℝ))⁻¹) :=
    hKsum.comp_injective (add_left_injective (n₀ + 1))
  have hsum_shift : Summable (fun k : ℕ =>
      ‖a (k + (n₀ + 1)) * ((k + (n₀ + 1) : ℕ) : ℂ) ^ (-(x : ℂ))‖) := by
    refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun k => ?_) (hKshift.mul_left C)
    have hn2 : 2 ≤ k + (n₀ + 1) :=
      le_trans hn₀2 (le_trans (Nat.le_succ n₀) (Nat.le_add_left _ _))
    have hn_pos : (0 : ℝ) < ((k + (n₀ + 1) : ℕ) : ℝ) := by
      exact_mod_cast (lt_of_lt_of_le (by norm_num) hn2)
    have h1_le_n : (1 : ℝ) ≤ ((k + (n₀ + 1) : ℕ) : ℝ) := by
      exact_mod_cast (le_trans (by norm_num) hn2)
    have hcpow_norm : ‖((k + (n₀ + 1) : ℕ) : ℂ) ^ (-(x : ℂ))‖ =
        ((k + (n₀ + 1) : ℕ) : ℝ) ^ (-x) := by
      rw [Complex.norm_eq_abs, ← Complex.ofReal_natCast (k + (n₀ + 1)),
        Complex.abs_cpow_eq_rpow_re_of_pos hn_pos, Complex.neg_re, Complex.ofReal_re]
    rw [norm_mul, hcpow_norm, ← Real.rpow_neg hn_pos.le (2 : ℝ)]
    calc
      ‖a (k + (n₀ + 1))‖ * ((k + (n₀ + 1) : ℕ) : ℝ) ^ (-x)
          ≤ (C * ((k + (n₀ + 1) : ℕ) : ℝ) ^ A) * ((k + (n₀ + 1) : ℕ) : ℝ) ^ (-x) :=
        mul_le_mul_of_nonneg_right (hbound _ hn2) (Real.rpow_nonneg hn_pos.le _)
      _ = C * ((k + (n₀ + 1) : ℕ) : ℝ) ^ (A + -x) := by rw [mul_assoc, ← Real.rpow_add hn_pos]
      _ ≤ C * ((k + (n₀ + 1) : ℕ) : ℝ) ^ (-(2 : ℝ)) := by
        apply mul_le_mul_of_nonneg_left _ hC
        exact Real.rpow_le_rpow_of_exponent_le h1_le_n (by linarith)
  refine ⟨hsum_shift, ?_⟩
  set r : ℝ := (n₀ : ℝ) / ((n₀ + 1 : ℕ) : ℝ)
  have hr_pos : 0 < r := div_pos hn₀_pos (by exact_mod_cast (Nat.succ_pos n₀))
  have htsum_le : ‖∑' k : ℕ, a (k + (n₀ + 1)) * ((k + (n₀ + 1) : ℕ) : ℂ) ^ (-(x : ℂ))‖ ≤
      ∑' k : ℕ, ‖a (k + (n₀ + 1)) * ((k + (n₀ + 1) : ℕ) : ℂ) ^ (-(x : ℂ))‖ :=
    norm_tsum_le_tsum_norm hsum_shift
  have hterm_le : ∀ k : ℕ,
      (n₀ : ℝ) ^ x * ‖a (k + (n₀ + 1)) * ((k + (n₀ + 1) : ℕ) : ℂ) ^ (-(x : ℂ))‖ ≤
        C * (n₀ : ℝ) ^ (A + 2) * r ^ (x - (A + 2)) * (((k + (n₀ + 1) : ℕ) : ℝ) ^ (2 : ℝ))⁻¹ := by
    intro k
    have hn_ge : n₀ + 1 ≤ k + (n₀ + 1) := Nat.le_add_left _ _
    have hn2 : 2 ≤ k + (n₀ + 1) := le_trans hn₀2 (le_trans (Nat.le_succ n₀) hn_ge)
    have hn_pos : (0 : ℝ) < ((k + (n₀ + 1) : ℕ) : ℝ) := by
      exact_mod_cast (lt_of_lt_of_le (by norm_num) hn2)
    have hcpow_norm : ‖((k + (n₀ + 1) : ℕ) : ℂ) ^ (-(x : ℂ))‖ =
        ((k + (n₀ + 1) : ℕ) : ℝ) ^ (-x) := by
      rw [Complex.norm_eq_abs, ← Complex.ofReal_natCast (k + (n₀ + 1)),
        Complex.abs_cpow_eq_rpow_re_of_pos hn_pos, Complex.neg_re, Complex.ofReal_re]
    rw [norm_mul, hcpow_norm]
    set n : ℕ := k + (n₀ + 1)
    have hrat_le : (n₀ : ℝ) / (n : ℝ) ≤ r := by
      apply div_le_div_of_nonneg_left hn₀_pos.le (by exact_mod_cast (Nat.succ_pos n₀))
      exact_mod_cast hn_ge
    have hrat_pos : 0 < (n₀ : ℝ) / (n : ℝ) := div_pos hn₀_pos hn_pos
    have hrpow_le : ((n₀ : ℝ) / (n : ℝ)) ^ (x - (A + 2)) ≤ r ^ (x - (A + 2)) :=
      Real.rpow_le_rpow hrat_pos.le hrat_le (sub_nonneg.mpr hx)
    calc
      (n₀ : ℝ) ^ x * (‖a n‖ * (n : ℝ) ^ (-x))
          ≤ (n₀ : ℝ) ^ x * ((C * (n : ℝ) ^ A) * (n : ℝ) ^ (-x)) := by
            apply mul_le_mul_of_nonneg_left _ (Real.rpow_nonneg hn₀_pos.le _)
            exact mul_le_mul_of_nonneg_right (hbound n hn2) (Real.rpow_nonneg hn_pos.le _)
      _ = C * (n₀ : ℝ) ^ (A + 2) * ((n₀ : ℝ) / (n : ℝ)) ^ (x - (A + 2)) * ((n : ℝ) ^ (2 : ℝ))⁻¹ := by
            rw [Real.div_rpow hn₀_pos.le hn_pos.le, ← Real.rpow_neg hn_pos.le (2 : ℝ)]
            have h1' : (n₀ : ℝ) ^ (A + 2) * (n₀ : ℝ) ^ (x - (A + 2)) = (n₀ : ℝ) ^ x := by
              rw [← Real.rpow_add hn₀_pos]; congr 1; ring
            have h2' : (n : ℝ) ^ A * (n : ℝ) ^ (-x) =
                ((n : ℝ) ^ (x - (A + 2)))⁻¹ * (n : ℝ) ^ (-(2 : ℝ)) := by
              rw [← Real.rpow_neg hn_pos.le (x - (A + 2)), ← Real.rpow_add hn_pos,
                ← Real.rpow_add hn_pos]
              congr 1; ring
            calc
              (n₀ : ℝ) ^ x * (C * (n : ℝ) ^ A * (n : ℝ) ^ (-x))
                  = C * ((n₀ : ℝ) ^ (A + 2) * (n₀ : ℝ) ^ (x - (A + 2))) *
                      ((n : ℝ) ^ A * (n : ℝ) ^ (-x)) := by rw [h1']; ring
              _ = C * ((n₀ : ℝ) ^ (A + 2) * (n₀ : ℝ) ^ (x - (A + 2))) *
                      (((n : ℝ) ^ (x - (A + 2)))⁻¹ * (n : ℝ) ^ (-(2 : ℝ))) := by rw [h2']
              _ = C * (n₀ : ℝ) ^ (A + 2) * ((n₀ : ℝ) ^ (x - (A + 2)) / (n : ℝ) ^ (x - (A + 2))) *
                      (n : ℝ) ^ (-(2 : ℝ)) := by rw [div_eq_mul_inv]; ring
      _ ≤ C * (n₀ : ℝ) ^ (A + 2) * r ^ (x - (A + 2)) * ((n : ℝ) ^ (2 : ℝ))⁻¹ := by
            have hnn1 : 0 ≤ C * (n₀ : ℝ) ^ (A + 2) :=
              mul_nonneg hC (Real.rpow_nonneg hn₀_pos.le _)
            have hnn2 : 0 ≤ ((n : ℝ) ^ (2 : ℝ))⁻¹ :=
              inv_nonneg.mpr (Real.rpow_nonneg hn_pos.le _)
            exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hrpow_le hnn1) hnn2
  have hKshift_le : (∑' k : ℕ, (((k + (n₀ + 1) : ℕ) : ℝ) ^ (2 : ℝ))⁻¹) ≤
      ∑' n : ℕ, ((n : ℝ) ^ (2 : ℝ))⁻¹ := by
    have hsp := sum_add_tsum_nat_add (n₀ + 1) hKsum
    have hfin_nn : 0 ≤ ∑ n ∈ Finset.range (n₀ + 1), ((n : ℝ) ^ (2 : ℝ))⁻¹ :=
      Finset.sum_nonneg (fun n _ => inv_nonneg.mpr (Real.rpow_nonneg (Nat.cast_nonneg n) _))
    linarith
  calc
    (n₀ : ℝ) ^ x * ‖∑' k : ℕ, a (k + (n₀ + 1)) * ((k + (n₀ + 1) : ℕ) : ℂ) ^ (-(x : ℂ))‖
        ≤ (n₀ : ℝ) ^ x * ∑' k : ℕ, ‖a (k + (n₀ + 1)) * ((k + (n₀ + 1) : ℕ) : ℂ) ^ (-(x : ℂ))‖ :=
          mul_le_mul_of_nonneg_left htsum_le (Real.rpow_nonneg hn₀_pos.le _)
    _ = ∑' k : ℕ, (n₀ : ℝ) ^ x * ‖a (k + (n₀ + 1)) * ((k + (n₀ + 1) : ℕ) : ℂ) ^ (-(x : ℂ))‖ := by
          rw [tsum_mul_left]
    _ ≤ ∑' k : ℕ, C * (n₀ : ℝ) ^ (A + 2) * r ^ (x - (A + 2)) * (((k + (n₀ + 1) : ℕ) : ℝ) ^ (2 : ℝ))⁻¹ :=
          tsum_le_tsum hterm_le (hsum_shift.mul_left _) (hKshift.mul_left _)
    _ = C * (n₀ : ℝ) ^ (A + 2) * r ^ (x - (A + 2)) *
          ∑' k : ℕ, (((k + (n₀ + 1) : ℕ) : ℝ) ^ (2 : ℝ))⁻¹ := by
          rw [tsum_mul_left]
    _ ≤ C * (n₀ : ℝ) ^ (A + 2) * r ^ (x - (A + 2)) * ∑' n : ℕ, ((n : ℝ) ^ (2 : ℝ))⁻¹ := by
          apply mul_le_mul_of_nonneg_left hKshift_le
          exact mul_nonneg (mul_nonneg hC (Real.rpow_nonneg hn₀_pos.le _))
            (Real.rpow_nonneg hr_pos.le _)
    _ = (C * (n₀ : ℝ) ^ (A + 2) * ∑' n : ℕ, ((n : ℝ) ^ (2 : ℝ))⁻¹) * r ^ (x - (A + 2)) := by
          ring

private theorem dirichlet_series_eventually_ne_zero_tc067_aux (a : ℕ → ℂ)
    (C A : ℝ) (hC : 0 ≤ C) (_hA : 0 ≤ A)
    (hbound : ∀ n : ℕ, 2 ≤ n → ‖a n‖ ≤ C * (n : ℝ) ^ A)
    (h1 : a 0 = 0 ∧ a 1 = 0)
    (hne : ∃ n : ℕ, 2 ≤ n ∧ a n ≠ 0) :
    let n₀ := Nat.find hne
    Tendsto (fun x : ℝ => ((n₀ : ℂ) ^ (x : ℂ)) * ∑' n : ℕ, a n * (n : ℂ) ^ (-(x : ℂ)))
      atTop (nhds (a n₀)) := by
  intro n₀
  have hn₀_spec : 2 ≤ n₀ ∧ a n₀ ≠ 0 := Nat.find_spec hne
  have hn₀_min : ∀ m : ℕ, 2 ≤ m → m < n₀ → a m = 0 := by
    intro m hm hlt
    by_contra h
    exact Nat.find_min hne hlt ⟨hm, h⟩
  have hn₀_pos : (0 : ℝ) < (n₀ : ℝ) := by exact_mod_cast (lt_of_lt_of_le (by norm_num) hn₀_spec.1)
  have htail_tend : Tendsto
      (fun x : ℝ => (((n₀ : ℂ) ^ (x : ℂ)) * ∑' n : ℕ, a n * (n : ℂ) ^ (-(x : ℂ))) - a n₀)
      atTop (nhds 0) := by
    refine tendsto_zero_iff_norm_tendsto_zero.mpr ?_
    set r : ℝ := (n₀ : ℝ) / ((n₀ + 1 : ℕ) : ℝ)
    have hr_pos : 0 < r := div_pos hn₀_pos (by exact_mod_cast (Nat.succ_pos n₀))
    have hr_lt : r < 1 := by
      rw [div_lt_one (by exact_mod_cast (Nat.succ_pos n₀))]
      exact_mod_cast (Nat.lt_succ_self n₀)
    set M : ℝ := C * (n₀ : ℝ) ^ (A + 2) * ∑' n : ℕ, ((n : ℝ) ^ (2 : ℝ))⁻¹
    have hM_tend : Tendsto (fun x : ℝ => M * r ^ (x - (A + 2))) atTop (nhds 0) := by
      have hlogr : Real.log r < 0 := Real.log_neg hr_pos hr_lt
      have heq : (fun x : ℝ => M * r ^ (x - (A + 2))) =
          fun x : ℝ => M * Real.exp (Real.log r * (x - (A + 2))) := by
        funext x
        rw [Real.rpow_def_of_pos hr_pos]
      rw [heq]
      have hshift : Tendsto (fun x : ℝ => x - (A + 2)) atTop atTop := by
        simpa only [sub_eq_add_neg] using
          tendsto_atTop_add_const_right atTop (-(A + 2)) tendsto_id
      have hlin : Tendsto (fun x : ℝ => Real.log r * (x - (A + 2))) atTop atBot :=
        Tendsto.const_mul_atTop_of_neg hlogr hshift
      simpa using (Real.tendsto_exp_atBot.comp hlin).const_mul M
    refine squeeze_zero_norm' ?_ hM_tend
    filter_upwards [eventually_ge_atTop (A + 2)] with x hx
    obtain ⟨hsum_shift, htail_le⟩ :=
      dirichlet_series_tail_norm_bound_tc067_aux a C A hC n₀ hn₀_spec.1 hbound hx
    have hsum_tail : Summable (fun n : ℕ => ‖a n * (n : ℂ) ^ (-(x : ℂ))‖) :=
      (summable_nat_add_iff (f := fun n : ℕ => ‖a n * (n : ℂ) ^ (-(x : ℂ))‖) (n₀ + 1)).mp hsum_shift
    have hsum_a : Summable (fun n : ℕ => a n * (n : ℂ) ^ (-(x : ℂ))) := hsum_tail.of_norm
    have hsplit := sum_add_tsum_nat_add (n₀ + 1) hsum_a
    have hfin : ∑ n ∈ Finset.range (n₀ + 1), a n * (n : ℂ) ^ (-(x : ℂ)) =
        a n₀ * (n₀ : ℂ) ^ (-(x : ℂ)) := by
      rw [Finset.sum_eq_single n₀]
      · intro m hm hne_m
        have hmlt : m < n₀ := Nat.lt_of_le_of_ne (Nat.lt_succ_iff.mp (Finset.mem_range.mp hm)) hne_m
        by_cases hm2 : 2 ≤ m
        · rw [hn₀_min m hm2 hmlt, zero_mul]
        · interval_cases m <;> simp [h1.1, h1.2]
      · intro hnot
        exact (hnot (Finset.mem_range.mpr (Nat.lt_succ_self n₀))).elim
    have hn₀_c_ne : (n₀ : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    have hcancel : (n₀ : ℂ) ^ (x : ℂ) * (a n₀ * (n₀ : ℂ) ^ (-(x : ℂ))) = a n₀ := by
      calc
        (n₀ : ℂ) ^ (x : ℂ) * (a n₀ * (n₀ : ℂ) ^ (-(x : ℂ)))
            = a n₀ * ((n₀ : ℂ) ^ (x : ℂ) * (n₀ : ℂ) ^ (-(x : ℂ))) := by ring
        _ = a n₀ * (n₀ : ℂ) ^ ((x : ℂ) + (-(x : ℂ))) := by
            rw [← Complex.cpow_add _ _ hn₀_c_ne]
        _ = a n₀ := by simp
    have hdiff : ((n₀ : ℂ) ^ (x : ℂ)) * (∑' n : ℕ, a n * (n : ℂ) ^ (-(x : ℂ))) - a n₀ =
        ((n₀ : ℂ) ^ (x : ℂ)) * ∑' k : ℕ, a (k + (n₀ + 1)) * ((k + (n₀ + 1) : ℕ) : ℂ) ^ (-(x : ℂ)) := by
      rw [← hsplit, hfin, mul_add, hcancel, add_sub_cancel_left]
    rw [Real.norm_eq_abs, abs_of_nonneg (norm_nonneg _), hdiff, norm_mul,
      Complex.norm_eq_abs, ← Complex.ofReal_natCast,
      Complex.abs_cpow_eq_rpow_re_of_pos hn₀_pos, Complex.ofReal_re]
    exact htail_le
  simpa using htail_tend.add_const (a n₀)

private theorem altered_cutoff_19_lt_one_tc067_aux :
    2 * ((19 : ℝ) ^ (-(2 / 5 : ℝ)) + (19 : ℝ) ^ (-(3 / 5 : ℝ))) < 1 := by
  have h1 : (19 : ℝ) ^ (-(2 / 5 : ℝ)) < 31 / 100 := by
    have hpow : ((19 : ℝ) ^ (-(2 / 5 : ℝ))) ^ (5 : ℝ) < (31 / 100 : ℝ) ^ (5 : ℝ) := by
      rw [← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 19)]
      norm_num
    exact (Real.rpow_lt_rpow_iff (Real.rpow_nonneg (by norm_num) _) (by norm_num)
      (by norm_num : (0 : ℝ) < 5)).mp hpow
  have h2 : (19 : ℝ) ^ (-(3 / 5 : ℝ)) < 18 / 100 := by
    have hpow : ((19 : ℝ) ^ (-(3 / 5 : ℝ))) ^ (5 : ℝ) < (18 / 100 : ℝ) ^ (5 : ℝ) := by
      rw [← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 19)]
      norm_num
    exact (Real.rpow_lt_rpow_iff (Real.rpow_nonneg (by norm_num) _) (by norm_num)
      (by norm_num : (0 : ℝ) < 5)).mp hpow
  linarith

private theorem weightedDivisorSeriesA_unfold_tc067_aux (a : ℕ → ℝ) {n : ℕ} (hn : 2 ≤ n) :
    weightedDivisorSeriesA a n =
      (Real.log (n : ℝ))⁻¹ *
        ∑ d ∈ n.divisors.filter (fun d : ℕ => 1 < d), a d * weightedDivisorSeriesA a (n / d) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  rw [weightedDivisorSeriesA]
  congr 1
  exact Finset.sum_attach ((m + 2).divisors.filter (fun d : ℕ => 1 < d))
    (fun d => a d * weightedDivisorSeriesA a ((m + 2) / d))

private theorem weightedDivisorSeriesA_identity_tc067_aux (a : ℕ → ℝ) (ha1 : a 1 = 0) :
    ∀ n : ℕ, 1 ≤ n →
      ∑ d ∈ n.divisors, a d * weightedDivisorSeriesA a (n / d) =
        weightedDivisorSeriesA a n * Real.log (n : ℝ) := by
  intro n hn
  by_cases hn1 : n = 1
  · subst hn1
    simp [weightedDivisorSeriesA, ha1]
  · have hn2 : 2 ≤ n := by omega
    have hlog_pos : 0 < Real.log (n : ℝ) :=
      Real.log_pos (by exact_mod_cast (lt_of_lt_of_le (by norm_num) hn2))
    rw [weightedDivisorSeriesA_unfold_tc067_aux a hn2, mul_comm, ← mul_assoc,
      mul_inv_cancel hlog_pos.ne', one_mul]
    have hsplit : n.divisors =
        insert 1 (n.divisors.filter (fun d : ℕ => 1 < d)) := by
      ext d
      simp only [Finset.mem_insert, Finset.mem_filter, Nat.mem_divisors]
      constructor
      · intro hd
        have hd_pos : 1 ≤ d := Nat.pos_of_dvd_of_pos hd.1 (by omega)
        by_cases h1d : d = 1
        · exact Or.inl h1d
        · exact Or.inr ⟨hd, by omega⟩
      · rintro (rfl | ⟨hd, _⟩)
        · exact ⟨one_dvd n, by omega⟩
        · exact hd
    have hnotmem : (1 : ℕ) ∉ n.divisors.filter (fun d : ℕ => 1 < d) := by
      simp
    conv_lhs => rw [hsplit]
    rw [Finset.sum_insert hnotmem, ha1, zero_mul, zero_add]

private theorem weightedDivisorSeriesA_unique_tc067_aux (a B : ℕ → ℝ) (ha1 : a 1 = 0)
    (hB1 : B 1 = 1)
    (hBid : ∀ n : ℕ, 1 ≤ n → ∑ d ∈ n.divisors, a d * B (n / d) = B n * Real.log (n : ℝ)) :
    ∀ n : ℕ, 1 ≤ n → B n = weightedDivisorSeriesA a n := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
      intro hn
      by_cases hn1 : n = 1
      · subst hn1; simp [hB1, weightedDivisorSeriesA]
      · have hn2 : 2 ≤ n := by omega
        have hlog_ne : Real.log (n : ℝ) ≠ 0 :=
          (Real.log_pos (by exact_mod_cast (lt_of_lt_of_le (by norm_num) hn2))).ne'
        have h1 := hBid n hn
        have h2 := weightedDivisorSeriesA_identity_tc067_aux a ha1 n hn
        have hsum_eq : ∑ d ∈ n.divisors, a d * B (n / d) =
            ∑ d ∈ n.divisors, a d * weightedDivisorSeriesA a (n / d) := by
          refine Finset.sum_congr rfl ?_
          intro d hd
          have hd_dvd : d ∣ n := (Nat.mem_divisors.mp hd).1
          have hd_pos : 0 < d := Nat.pos_of_dvd_of_pos hd_dvd (by omega)
          by_cases hd1 : d = 1
          · subst hd1; simp [ha1]
          · have hlt : n / d < n := Nat.div_lt_self (by omega) (by omega)
            have hge1 : 1 ≤ n / d := Nat.div_pos (Nat.le_of_dvd (by omega) hd_dvd) hd_pos
            rw [ih (n / d) hlt hge1]
        have hmul : B n * Real.log (n : ℝ) = weightedDivisorSeriesA a n * Real.log (n : ℝ) := by
          rw [← h1, hsum_eq, h2]
        exact mul_right_cancel₀ hlog_ne hmul

private theorem weightedDivisorSeriesA_pos_tc067_aux (a : ℕ → ℝ)
    (ha_nn : ∀ n : ℕ, 0 ≤ a n) (ha_p : ∀ p : ℕ, p.Prime → 0 < a p) :
    ∀ n : ℕ, 1 ≤ n → 0 < weightedDivisorSeriesA a n := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
      intro hn
      by_cases hn1 : n = 1
      · subst hn1; simp [weightedDivisorSeriesA]
      · have hn2 : 2 ≤ n := by omega
        have hlog_pos : 0 < Real.log (n : ℝ) :=
          Real.log_pos (by exact_mod_cast (lt_of_lt_of_le (by norm_num) hn2))
        rw [weightedDivisorSeriesA_unfold_tc067_aux a hn2]
        apply mul_pos (inv_pos.mpr hlog_pos)
        obtain ⟨p, hp, hp_dvd⟩ := Nat.exists_prime_and_dvd (by omega : n ≠ 1)
        have hp_mem : p ∈ n.divisors.filter (fun d : ℕ => 1 < d) := by
          simp only [Finset.mem_filter, Nat.mem_divisors]
          exact ⟨⟨hp_dvd, by omega⟩, hp.one_lt⟩
        have hterm_nn : ∀ d ∈ n.divisors.filter (fun d : ℕ => 1 < d),
            0 ≤ a d * weightedDivisorSeriesA a (n / d) := by
          intro d hd
          have hd_dvd : d ∣ n := (Nat.mem_divisors.mp (Finset.mem_filter.mp hd).1).1
          have hd_gt1 : 1 < d := (Finset.mem_filter.mp hd).2
          have hlt : n / d < n := Nat.div_lt_self (by omega) hd_gt1
          have hge1 : 1 ≤ n / d := Nat.div_pos (Nat.le_of_dvd (by omega) hd_dvd) (by omega)
          exact mul_nonneg (ha_nn d) (ih (n / d) hlt hge1).le
        have hp_term_pos : 0 < a p * weightedDivisorSeriesA a (n / p) := by
          have hlt : n / p < n := Nat.div_lt_self (by omega) hp.one_lt
          have hge1 : 1 ≤ n / p := Nat.div_pos (Nat.le_of_dvd (by omega) hp_dvd) hp.pos
          exact mul_pos (ha_p p hp) (ih (n / p) hlt hge1)
        exact lt_of_lt_of_le hp_term_pos (Finset.single_le_sum hterm_nn hp_mem)

private theorem weightedDivisorSeriesA_mul_coprime_tc067_aux (a : ℕ → ℝ)
    (ha1 : a 1 = 0) (ha_supp : ∀ d : ℕ, ¬IsPrimePow d → a d = 0) :
    ∀ m n : ℕ, 1 ≤ m → 1 ≤ n → Nat.Coprime m n →
      weightedDivisorSeriesA a (m * n) =
        weightedDivisorSeriesA a m * weightedDivisorSeriesA a n := by
  intro m n
  -- Strong induction on `m * n`.
  suffices h : ∀ k : ℕ, ∀ m n : ℕ, m * n = k → 1 ≤ m → 1 ≤ n → Nat.Coprime m n →
      weightedDivisorSeriesA a (m * n) =
        weightedDivisorSeriesA a m * weightedDivisorSeriesA a n by
    intro hm hn hcop
    exact h (m * n) m n rfl hm hn hcop
  intro k
  induction k using Nat.strong_induction_on with
  | h k ih =>
      intro m n hmn hm hn hcop
      by_cases hk1 : m * n = 1
      · have hm1 : m = 1 := (mul_eq_one.mp hk1).1
        have hn1 : n = 1 := (mul_eq_one.mp hk1).2
        subst hm1; subst hn1; simp [weightedDivisorSeriesA]
      · have hmn_ge2 : 2 ≤ m * n := by
          have hpos : 1 ≤ m * n := Nat.mul_pos hm hn
          omega
        have hlog_ne : Real.log ((m * n : ℕ) : ℝ) ≠ 0 :=
          (Real.log_pos (by exact_mod_cast (lt_of_lt_of_le (by norm_num) hmn_ge2))).ne'
        have hid_mn := weightedDivisorSeriesA_identity_tc067_aux a ha1 (m * n) (by omega)
        have hid_m := weightedDivisorSeriesA_identity_tc067_aux a ha1 m hm
        have hid_n := weightedDivisorSeriesA_identity_tc067_aux a ha1 n hn
        -- Every prime-power divisor `d | m * n` divides either `m` or `n` (disjointly since `d > 1`).
        have hsplit_sum :
            ∑ d ∈ (m * n).divisors, a d * weightedDivisorSeriesA a ((m * n) / d) =
              (∑ d ∈ m.divisors, a d * weightedDivisorSeriesA a (m / d)) *
                  weightedDivisorSeriesA a n +
                weightedDivisorSeriesA a m *
                  (∑ d ∈ n.divisors, a d * weightedDivisorSeriesA a (n / d)) := by
          have hsub_m : m.divisors.filter (fun d => 1 < d) ⊆ (m * n).divisors := by
            intro d hd
            have hd' := Nat.mem_divisors.mp (Finset.mem_filter.mp hd).1
            exact Nat.mem_divisors.mpr ⟨dvd_mul_of_dvd_left hd'.1 n, by omega⟩
          have hsub_n : n.divisors.filter (fun d => 1 < d) ⊆ (m * n).divisors := by
            intro d hd
            have hd' := Nat.mem_divisors.mp (Finset.mem_filter.mp hd).1
            exact Nat.mem_divisors.mpr ⟨dvd_mul_of_dvd_right hd'.1 m, by omega⟩
          have hdisj : Disjoint (m.divisors.filter (fun d => 1 < d))
              (n.divisors.filter (fun d => 1 < d)) := by
            rw [Finset.disjoint_left]
            intro d hdm hdn
            have hd_gt1 : 1 < d := (Finset.mem_filter.mp hdm).2
            have hdm_dvd : d ∣ m := (Nat.mem_divisors.mp (Finset.mem_filter.mp hdm).1).1
            have hdn_dvd : d ∣ n := (Nat.mem_divisors.mp (Finset.mem_filter.mp hdn).1).1
            have h1 : d ∣ Nat.gcd m n := Nat.dvd_gcd hdm_dvd hdn_dvd
            rw [hcop.gcd_eq_one] at h1
            have := Nat.le_of_dvd zero_lt_one h1
            omega
          have hLHS_eq :
              ∑ d ∈ (m * n).divisors, a d * weightedDivisorSeriesA a ((m * n) / d) =
                ∑ d ∈ (m.divisors.filter (fun d => 1 < d)) ∪ (n.divisors.filter (fun d => 1 < d)),
                  a d * weightedDivisorSeriesA a ((m * n) / d) := by
            refine (Finset.sum_subset (Finset.union_subset hsub_m hsub_n) ?_).symm
            intro d hd hnot
            by_cases hpp : IsPrimePow d
            · exfalso
              obtain ⟨p, r, hp_nat, hr_pos, rfl⟩ := hpp
              have hp : p.Prime := Nat.prime_iff.mpr hp_nat
              have hd_dvd : p ^ r ∣ m * n := (Nat.mem_divisors.mp hd).1
              have hp_dvd : p ∣ m * n := dvd_trans (dvd_pow_self p hr_pos.ne') hd_dvd
              have hd_gt1 : 1 < p ^ r := one_lt_pow hp.one_lt hr_pos.ne'
              rcases hp.dvd_mul.mp hp_dvd with hpm | hpn
              · have hcop_pn : Nat.Coprime (p ^ r) n :=
                  (hcop.coprime_dvd_left hpm).pow_left r
                have hd_m : p ^ r ∣ m := hcop_pn.dvd_of_dvd_mul_right hd_dvd
                exact hnot (Finset.mem_union_left _ (Finset.mem_filter.mpr
                  ⟨Nat.mem_divisors.mpr ⟨hd_m, by omega⟩, hd_gt1⟩))
              · have hcop_pm : Nat.Coprime (p ^ r) m :=
                  (hcop.coprime_dvd_right hpn).symm.pow_left r
                have hd_n : p ^ r ∣ n := hcop_pm.dvd_of_dvd_mul_left hd_dvd
                exact hnot (Finset.mem_union_right _ (Finset.mem_filter.mpr
                  ⟨Nat.mem_divisors.mpr ⟨hd_n, by omega⟩, hd_gt1⟩))
            · rw [ha_supp d hpp, zero_mul]
          rw [hLHS_eq, Finset.sum_union hdisj]
          have hsum_m :
              ∑ d ∈ m.divisors.filter (fun d => 1 < d), a d * weightedDivisorSeriesA a ((m * n) / d) =
                (∑ d ∈ m.divisors, a d * weightedDivisorSeriesA a (m / d)) *
                  weightedDivisorSeriesA a n := by
            rw [Finset.sum_mul]
            have hdrop1 : ∑ d ∈ m.divisors, a d * weightedDivisorSeriesA a (m / d) *
                  weightedDivisorSeriesA a n =
                ∑ d ∈ m.divisors.filter (fun d => 1 < d),
                  a d * weightedDivisorSeriesA a (m / d) * weightedDivisorSeriesA a n := by
              refine (Finset.sum_subset (Finset.filter_subset _ _) ?_).symm
              intro d hd hnot
              have hd_dvd : d ∣ m := (Nat.mem_divisors.mp hd).1
              have hd_pos : 1 ≤ d := Nat.pos_of_dvd_of_pos hd_dvd hm
              have hd1 : d = 1 := by
                have hle : d ≤ 1 := not_lt.mp (fun hlt => hnot (Finset.mem_filter.mpr ⟨hd, hlt⟩))
                omega
              subst hd1; simp [ha1]
            rw [hdrop1]
            refine Finset.sum_congr rfl ?_
            intro d hd
            have hd_dvd : d ∣ m := (Nat.mem_divisors.mp (Finset.mem_filter.mp hd).1).1
            have hd_gt1 : 1 < d := (Finset.mem_filter.mp hd).2
            have hdiv : (m * n) / d = (m / d) * n := by
              rw [mul_comm, Nat.mul_div_assoc n hd_dvd, mul_comm]
            have hmd_ge1 : 1 ≤ m / d := Nat.div_pos (Nat.le_of_dvd hm hd_dvd) (by omega)
            have hlt_k : (m / d) * n < k := by
              rw [← hmn, ← hdiv]
              exact Nat.div_lt_self (by omega) hd_gt1
            have hcop' : Nat.Coprime (m / d) n := hcop.coprime_dvd_left (Nat.div_dvd_of_dvd hd_dvd)
            rw [hdiv, ih ((m / d) * n) hlt_k (m / d) n rfl hmd_ge1 hn hcop']
            ring
          have hsum_n :
              ∑ d ∈ n.divisors.filter (fun d => 1 < d), a d * weightedDivisorSeriesA a ((m * n) / d) =
                weightedDivisorSeriesA a m *
                  ∑ d ∈ n.divisors, a d * weightedDivisorSeriesA a (n / d) := by
            rw [Finset.mul_sum]
            have hdrop1 : ∑ d ∈ n.divisors, weightedDivisorSeriesA a m *
                  (a d * weightedDivisorSeriesA a (n / d)) =
                ∑ d ∈ n.divisors.filter (fun d => 1 < d),
                  weightedDivisorSeriesA a m * (a d * weightedDivisorSeriesA a (n / d)) := by
              refine (Finset.sum_subset (Finset.filter_subset _ _) ?_).symm
              intro d hd hnot
              have hd_dvd : d ∣ n := (Nat.mem_divisors.mp hd).1
              have hd_pos : 1 ≤ d := Nat.pos_of_dvd_of_pos hd_dvd hn
              have hd1 : d = 1 := by
                have hle : d ≤ 1 := not_lt.mp (fun hlt => hnot (Finset.mem_filter.mpr ⟨hd, hlt⟩))
                omega
              subst hd1; simp [ha1]
            rw [hdrop1]
            refine Finset.sum_congr rfl ?_
            intro d hd
            have hd_dvd : d ∣ n := (Nat.mem_divisors.mp (Finset.mem_filter.mp hd).1).1
            have hd_gt1 : 1 < d := (Finset.mem_filter.mp hd).2
            have hdiv : (m * n) / d = m * (n / d) := Nat.mul_div_assoc m hd_dvd
            have hnd_ge1 : 1 ≤ n / d := Nat.div_pos (Nat.le_of_dvd hn hd_dvd) (by omega)
            have hlt_k : m * (n / d) < k := by
              rw [← hmn, ← hdiv]
              exact Nat.div_lt_self (by omega) hd_gt1
            have hcop' : Nat.Coprime m (n / d) := hcop.coprime_dvd_right (Nat.div_dvd_of_dvd hd_dvd)
            rw [hdiv, ih (m * (n / d)) hlt_k m (n / d) rfl hm hnd_ge1 hcop']
            ring
          rw [hsum_m, hsum_n]
        have hlog_mul : Real.log ((m * n : ℕ) : ℝ) = Real.log (m : ℝ) + Real.log (n : ℝ) := by
          rw [Nat.cast_mul, Real.log_mul (by exact_mod_cast (by omega : m ≠ 0))
            (by exact_mod_cast (by omega : n ≠ 0))]
        have hmul : weightedDivisorSeriesA a (m * n) * Real.log ((m * n : ℕ) : ℝ) =
            (weightedDivisorSeriesA a m * weightedDivisorSeriesA a n) *
              Real.log ((m * n : ℕ) : ℝ) := by
          rw [← hid_mn, hsplit_sum, hid_m, hid_n, hlog_mul]
          ring
        exact mul_right_cancel₀ hlog_ne hmul

private theorem iteratedDeriv_inv_sub_tc067_aux (ρ : ℂ) :
    ∀ k : ℕ, ∀ z : ℂ, z ≠ ρ →
      iteratedDeriv k (fun w : ℂ => (w - ρ)⁻¹) z =
        (-1 : ℂ) ^ k * (k.factorial : ℂ) * ((z - ρ) ^ (k + 1))⁻¹ := by
  intro k
  induction k with
  | zero =>
      intro z _
      simp
  | succ k ih =>
      intro z hz
      rw [iteratedDeriv_succ]
      have hEv : iteratedDeriv k (fun w : ℂ => (w - ρ)⁻¹) =ᶠ[nhds z]
          fun w : ℂ => (-1 : ℂ) ^ k * (k.factorial : ℂ) * ((w - ρ) ^ (k + 1))⁻¹ := by
        have hopen : IsOpen {w : ℂ | w ≠ ρ} := isOpen_ne
        filter_upwards [hopen.mem_nhds hz] with w hw
        exact ih w hw
      rw [hEv.deriv_eq]
      have hsub : HasDerivAt (fun w : ℂ => w - ρ) 1 z := (hasDerivAt_id z).sub_const ρ
      have hpow : HasDerivAt (fun w : ℂ => (w - ρ) ^ (k + 1))
          (((k + 1 : ℕ) : ℂ) * (z - ρ) ^ k) z := by
        simpa using hsub.pow (k + 1)
      have hzpow : (z - ρ) ^ (k + 1) ≠ 0 := pow_ne_zero _ (sub_ne_zero.mpr hz)
      have hinv := hpow.inv hzpow
      have hmul := hinv.const_mul ((-1 : ℂ) ^ k * (k.factorial : ℂ))
      rw [hmul.deriv]
      have hzp : z - ρ ≠ 0 := sub_ne_zero.mpr hz
      rw [Nat.factorial_succ]
      push_cast
      field_simp [hzp]
      ring

private theorem iteratedDeriv_mul_pow_sub_at_zero_tc067_aux (ρ : ℂ) :
    ∀ m : ℕ, ∀ g : ℂ → ℂ, ContDiff ℂ m g →
      iteratedDeriv m (fun w : ℂ => (w - ρ) ^ m * g w) ρ = (m.factorial : ℂ) * g ρ := by
  intro m
  induction m with
  | zero =>
      intro g _
      simp
  | succ m ih =>
      intro g hg
      rw [iteratedDeriv_succ']
      have hderiv_eq : deriv (fun w : ℂ => (w - ρ) ^ (m + 1) * g w) =
          fun w : ℂ => (w - ρ) ^ m * (((m + 1 : ℕ) : ℂ) * g w + (w - ρ) * deriv g w) := by
        funext w
        have hgd : DifferentiableAt ℂ g w :=
          (hg.differentiable (by norm_cast; omega)).differentiableAt
        have h1 : HasDerivAt (fun t : ℂ => (t - ρ) ^ (m + 1))
            (((m + 1 : ℕ) : ℂ) * (w - ρ) ^ m) w := by
          simpa using ((hasDerivAt_id w).sub_const ρ).pow (m + 1)
        have h2 : HasDerivAt g (deriv g w) w := hgd.hasDerivAt
        rw [(h1.mul h2).deriv]
        ring
      rw [hderiv_eq]
      have hg' : ContDiff ℂ m (fun w : ℂ => ((m + 1 : ℕ) : ℂ) * g w + (w - ρ) * deriv g w) := by
        have hgm : ContDiff ℂ m g := hg.of_le (by norm_cast; omega)
        have hdg : ContDiff ℂ m (deriv g) := (contDiff_succ_iff_deriv.mp hg).2
        exact (contDiff_const.mul hgm).add ((contDiff_id.sub contDiff_const).mul hdg)
      rw [ih _ hg']
      rw [Nat.factorial_succ]
      push_cast
      ring

private theorem phaseDefectV_eq_double_sum_tc067_aux (w : ℕ → ℝ) (u : ℝ) (n : ℕ) :
    phaseDefectV w u n =
      ∑ pq ∈ n.divisors ×ˢ n.divisors,
        w pq.1 * w pq.2 * (1 - Real.cos (u * Real.log ((pq.1 : ℝ) / (pq.2 : ℝ)))) := by
  unfold phaseDefectV divisorPhaseSumS
  have hnorm_sq :
      ‖∑ d ∈ n.divisors, ((w d : ℝ) : ℂ) * (d : ℂ) ^ (-(Complex.I * (u : ℂ)))‖ ^ 2 =
        ∑ pq ∈ n.divisors ×ˢ n.divisors,
          w pq.1 * w pq.2 * Real.cos (u * Real.log ((pq.1 : ℝ) / (pq.2 : ℝ))) := by
    set S := ∑ d ∈ n.divisors, ((w d : ℝ) : ℂ) * (d : ℂ) ^ (-(Complex.I * (u : ℂ)))
    have hre : ‖S‖ ^ 2 = (S * star S).re := by
      rw [Complex.star_def, Complex.mul_conj, Complex.ofReal_re,
        Complex.normSq_eq_abs, ← Complex.norm_eq_abs]
    rw [hre]
    have hmul : S * star S = ∑ pq ∈ n.divisors ×ˢ n.divisors,
        (((w pq.1 : ℝ) : ℂ) * (pq.1 : ℂ) ^ (-(Complex.I * (u : ℂ)))) *
          star (((w pq.2 : ℝ) : ℂ) * (pq.2 : ℂ) ^ (-(Complex.I * (u : ℂ)))) := by
      dsimp only [S]
      rw [star_sum, Finset.sum_mul_sum, Finset.sum_product]
    rw [hmul, Complex.re_sum]
    refine Finset.sum_congr rfl ?_
    intro pq hpq
    have hd_pos : 0 < pq.1 := Nat.pos_of_mem_divisors (Finset.mem_product.mp hpq).1
    have he_pos : 0 < pq.2 := Nat.pos_of_mem_divisors (Finset.mem_product.mp hpq).2
    have hd_rpos : (0 : ℝ) < (pq.1 : ℝ) := by exact_mod_cast hd_pos
    have he_rpos : (0 : ℝ) < (pq.2 : ℝ) := by exact_mod_cast he_pos
    have h1 : (pq.1 : ℂ) ^ (-(Complex.I * (u : ℂ))) =
        Complex.exp (Complex.I * ((-(u * Real.log (pq.1 : ℝ)) : ℝ) : ℂ)) := by
      rw [Complex.cpow_def_of_ne_zero (Nat.cast_ne_zero.mpr hd_pos.ne'),
        ← Complex.ofReal_natCast, ← Complex.ofReal_log hd_rpos.le]
      congr 1; push_cast; ring
    have h2 : star ((pq.2 : ℂ) ^ (-(Complex.I * (u : ℂ)))) =
        Complex.exp (Complex.I * (((u * Real.log (pq.2 : ℝ)) : ℝ) : ℂ)) := by
      rw [Complex.cpow_def_of_ne_zero (Nat.cast_ne_zero.mpr he_pos.ne'),
        ← Complex.ofReal_natCast, ← Complex.ofReal_log he_rpos.le,
        Complex.star_def, ← Complex.exp_conj]
      congr 1
      apply Complex.ext
      · simp only [Complex.conj_re, Complex.mul_re, Complex.neg_re, Complex.neg_im,
          Complex.I_re, Complex.I_im, Complex.ofReal_re, Complex.ofReal_im]
        ring
      · simp only [Complex.conj_im, Complex.mul_im, Complex.mul_re, Complex.neg_re, Complex.neg_im,
          Complex.I_re, Complex.I_im, Complex.ofReal_re, Complex.ofReal_im]
        ring
    have hst_w : star ((w pq.2 : ℝ) : ℂ) = ((w pq.2 : ℝ) : ℂ) := by
      simp only [Complex.star_def, Complex.conj_ofReal]
    rw [star_mul, hst_w, h1, h2]
    have hcomb : (((w pq.1 : ℝ) : ℂ) * Complex.exp (Complex.I * ((-(u * Real.log (pq.1 : ℝ)) : ℝ) : ℂ))) *
        (Complex.exp (Complex.I * (((u * Real.log (pq.2 : ℝ)) : ℝ) : ℂ)) * ((w pq.2 : ℝ) : ℂ)) =
        ((w pq.1 * w pq.2 : ℝ) : ℂ) *
          Complex.exp (((-(u * Real.log ((pq.1 : ℝ) / (pq.2 : ℝ))) : ℝ) : ℂ) * Complex.I) := by
      rw [Real.log_div hd_rpos.ne' he_rpos.ne']
      calc
        (((w pq.1 : ℝ) : ℂ) * Complex.exp (Complex.I * ((-(u * Real.log (pq.1 : ℝ)) : ℝ) : ℂ))) *
            (Complex.exp (Complex.I * (((u * Real.log (pq.2 : ℝ)) : ℝ) : ℂ)) * ((w pq.2 : ℝ) : ℂ))
            = ((w pq.1 * w pq.2 : ℝ) : ℂ) *
                (Complex.exp (Complex.I * ((-(u * Real.log (pq.1 : ℝ)) : ℝ) : ℂ)) *
                 Complex.exp (Complex.I * (((u * Real.log (pq.2 : ℝ)) : ℝ) : ℂ))) := by
              push_cast; ring
        _ = ((w pq.1 * w pq.2 : ℝ) : ℂ) *
              Complex.exp (((-(u * (Real.log (pq.1 : ℝ) - Real.log (pq.2 : ℝ))) : ℝ) : ℂ) * Complex.I) := by
              rw [← Complex.exp_add]; congr 2; push_cast; ring
    rw [hcomb, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
    simp only [Complex.mul_re, Complex.add_re, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, mul_zero, zero_mul, add_zero, sub_zero, Real.cos_neg]
  have hsq : (∑ d ∈ n.divisors, w d) ^ 2 =
      ∑ pq ∈ n.divisors ×ˢ n.divisors, w pq.1 * w pq.2 := by
    rw [sq, Finset.sum_mul_sum, Finset.sum_product]
  rw [hsq, hnorm_sq, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl ?_
  intro pq _
  ring

private theorem sum_divisors_pairWeightC_eq_phaseDefectV_tc067_aux (w : ℕ → ℝ) (u : ℝ)
    {n : ℕ} (hn : 1 ≤ n) :
    ∑ m ∈ n.divisors, pairWeightC w u m = phaseDefectV w u n := by
  rw [phaseDefectV_eq_double_sum_tc067_aux]
  have hmaps : ∀ pq ∈ n.divisors ×ˢ n.divisors, Nat.lcm pq.1 pq.2 ∈ n.divisors := by
    intro pq hpq
    have h1 := Nat.mem_divisors.mp (Finset.mem_product.mp hpq).1
    have h2 := Nat.mem_divisors.mp (Finset.mem_product.mp hpq).2
    exact Nat.mem_divisors.mpr ⟨Nat.lcm_dvd h1.1 h2.1, h1.2⟩
  rw [← Finset.sum_fiberwise_of_maps_to hmaps]
  refine Finset.sum_congr rfl ?_
  intro m hm
  unfold pairWeightC
  refine Finset.sum_congr ?_ (fun _ _ => rfl)
  ext pq
  simp only [Finset.mem_filter, Finset.mem_product, Nat.mem_divisors]
  have hm_dvd : m ∣ n := (Nat.mem_divisors.mp hm).1
  have hm_ne : m ≠ 0 := (Nat.mem_divisors.mp hm).2 |> fun _ =>
    (Nat.pos_of_mem_divisors hm).ne'
  constructor
  · rintro ⟨⟨⟨hd, _⟩, ⟨he, _⟩⟩, hlcm⟩
    exact ⟨⟨⟨dvd_trans hd hm_dvd, by omega⟩, ⟨dvd_trans he hm_dvd, by omega⟩⟩, hlcm⟩
  · rintro ⟨_, hlcm⟩
    exact ⟨⟨⟨hlcm ▸ Nat.dvd_lcm_left pq.1 pq.2, hm_ne⟩,
      ⟨hlcm ▸ Nat.dvd_lcm_right pq.1 pq.2, hm_ne⟩⟩, hlcm⟩

private theorem pairWeightC_mobius_inversion_tc067_aux (w : ℕ → ℝ) (u : ℝ)
    {n : ℕ} (hn : 1 ≤ n) :
    pairWeightC w u n =
      ∑ m ∈ n.divisors, (ArithmeticFunction.moebius (n / m) : ℝ) * phaseDefectV w u m := by
  let fC : ArithmeticFunction ℝ :=
    { toFun := fun k => if k = 0 then 0 else pairWeightC w u k
      map_zero' := by simp }
  let fV : ArithmeticFunction ℝ :=
    { toFun := fun k => if k = 0 then 0 else phaseDefectV w u k
      map_zero' := by simp }
  have hconv : (ArithmeticFunction.zeta : ArithmeticFunction ℝ) * fC = fV := by
    ext k
    by_cases hk : k = 0
    · subst hk; simp
    · rw [ArithmeticFunction.mul_apply,
        Nat.sum_divisorsAntidiagonal' (f := fun x y => ((ArithmeticFunction.zeta : ArithmeticFunction ℝ) x) * fC y)]
      have h1 : fV k = phaseDefectV w u k := by simp [fV, hk]
      rw [h1, ← sum_divisors_pairWeightC_eq_phaseDefectV_tc067_aux w u (Nat.pos_of_ne_zero hk)]
      refine Finset.sum_congr rfl ?_
      intro m hm
      have hm_pos : 0 < m := Nat.pos_of_mem_divisors hm
      have hkm_pos : 0 < k / m := Nat.div_pos (Nat.le_of_dvd (Nat.pos_of_ne_zero hk)
        (Nat.mem_divisors.mp hm).1) hm_pos
      have hz_val : (ArithmeticFunction.zeta : ArithmeticFunction ℝ) (k / m) = 1 := by
        simp [ArithmeticFunction.zeta_apply, hkm_pos.ne']
      rw [hz_val, one_mul]
      simp [fC, hm_pos.ne']
  have hinv : (ArithmeticFunction.moebius : ArithmeticFunction ℝ) * fV = fC := by
    rw [← hconv, ← mul_assoc, mul_comm (ArithmeticFunction.moebius : ArithmeticFunction ℝ),
      ArithmeticFunction.coe_zeta_mul_coe_moebius, one_mul]
  have hval := congr_arg (fun F : ArithmeticFunction ℝ => F n) hinv.symm
  have hn0 : n ≠ 0 := by omega
  change (if n = 0 then (0 : ℝ) else pairWeightC w u n) =
    ((ArithmeticFunction.moebius : ArithmeticFunction ℝ) * fV) n at hval
  rw [if_neg hn0, ArithmeticFunction.mul_apply,
    Nat.sum_divisorsAntidiagonal' (f := fun x y =>
      ((ArithmeticFunction.moebius : ArithmeticFunction ℝ) x) * fV y)] at hval
  rw [hval]
  refine Finset.sum_congr rfl ?_
  intro m hm
  have hm0 : m ≠ 0 := (Nat.pos_of_mem_divisors hm).ne'
  simp [fV, hm0]

private theorem lcmProductCorrectionPrimeE_rat_alg_tc067_aux (L x w : ℂ)
    (h1mx : 1 - x ≠ 0) (_h1px : 1 + x ≠ 0) (h1mx2 : 1 - x ^ 2 ≠ 0)
    (h1mxw : 1 - x * w ≠ 0) (h1mxwi : 1 - x * w⁻¹ ≠ 0) (hw : w ≠ 0) :
    2 * L ^ 2 * x / (1 - x ^ 2) *
      (x / (1 - x) - 1 / 2 * (x * w / (1 - x * w) + x * w⁻¹ / (1 - x * w⁻¹))) =
    (2 * L ^ 2 * (1 - 1 / 2 * (w + w⁻¹)) * x ^ 2) /
      ((1 - x) ^ 2 * (1 - x * w⁻¹) * (1 - x * w)) := by
  have hwx : w - x ≠ 0 := by
    intro h
    apply h1mxwi
    rw [← sub_eq_zero.mp h, mul_inv_cancel hw, sub_self]
  have h1mwi_eq : 1 - x * w⁻¹ = (w - x) / w := by
    rw [sub_div, div_self hw, div_eq_mul_inv]
  have hterm_eq : x * w⁻¹ / (1 - x * w⁻¹) = x / (w - x) := by
    rw [h1mwi_eq, div_eq_mul_inv, inv_div, div_eq_mul_inv, div_eq_mul_inv]
    calc
      x * w⁻¹ * (w * (w - x)⁻¹) = x * (w⁻¹ * w) * (w - x)⁻¹ := by ring
      _ = x * (w - x)⁻¹ := by rw [inv_mul_cancel hw, mul_one]
  have hden_ne : (1 - x) ^ 2 * (1 - x * w) * (w - x) ≠ 0 :=
    mul_ne_zero (mul_ne_zero (pow_ne_zero 2 h1mx) h1mxw) hwx
  have hstep1 : x * w / (1 - x * w) + x / (w - x) =
      x * (w ^ 2 + 1 - 2 * x * w) / ((1 - x * w) * (w - x)) := by
    rw [div_add_div _ _ h1mxw hwx]
    congr 1; ring
  have hstep2 : x / (1 - x) - 1 / 2 * (x * (w ^ 2 + 1 - 2 * x * w) / ((1 - x * w) * (w - x))) =
      x * (1 + x) * (2 * w - w ^ 2 - 1) / (2 * (1 - x) * ((1 - x * w) * (w - x))) := by
    have hd1 : (2 : ℂ) * ((1 - x * w) * (w - x)) ≠ 0 :=
      mul_ne_zero (by norm_num) (mul_ne_zero h1mxw hwx)
    rw [div_mul_div_comm, one_mul, div_sub_div _ _ h1mx hd1]
    rw [div_eq_div_iff (mul_ne_zero h1mx hd1) (mul_ne_zero (mul_ne_zero (by norm_num) h1mx) (mul_ne_zero h1mxw hwx))]
    ring
  have hLHS : 2 * L ^ 2 * x / (1 - x ^ 2) *
      (x / (1 - x) - 1 / 2 * (x * w / (1 - x * w) + x * w⁻¹ / (1 - x * w⁻¹))) =
      L ^ 2 * x ^ 2 * (2 * w - w ^ 2 - 1) / ((1 - x) ^ 2 * (1 - x * w) * (w - x)) := by
    rw [hterm_eq, hstep1, hstep2, div_mul_div_comm]
    rw [div_eq_div_iff
      (mul_ne_zero h1mx2 (mul_ne_zero (mul_ne_zero (by norm_num) h1mx) (mul_ne_zero h1mxw hwx)))
      hden_ne]
    ring
  have hRHS : (2 * L ^ 2 * (1 - 1 / 2 * (w + w⁻¹)) * x ^ 2) /
      ((1 - x) ^ 2 * (1 - x * w⁻¹) * (1 - x * w)) =
      L ^ 2 * x ^ 2 * (2 * w - w ^ 2 - 1) / ((1 - x) ^ 2 * (1 - x * w) * (w - x)) := by
    have hnum : 2 * L ^ 2 * (1 - 1 / 2 * (w + w⁻¹)) * x ^ 2 =
        (L ^ 2 * x ^ 2 * (2 * w - w ^ 2 - 1)) / w := by
      rw [eq_div_iff hw]
      have h1 : (w + w⁻¹) * w = w ^ 2 + 1 := by rw [add_mul, inv_mul_cancel hw]; ring
      calc
        2 * L ^ 2 * (1 - 1 / 2 * (w + w⁻¹)) * x ^ 2 * w
            = 2 * L ^ 2 * x ^ 2 * w - L ^ 2 * x ^ 2 * ((w + w⁻¹) * w) := by ring
        _ = 2 * L ^ 2 * x ^ 2 * w - L ^ 2 * x ^ 2 * (w ^ 2 + 1) := by rw [h1]
        _ = L ^ 2 * x ^ 2 * (2 * w - w ^ 2 - 1) := by ring
    have hden : (1 - x) ^ 2 * (1 - x * w⁻¹) * (1 - x * w) =
        ((1 - x) ^ 2 * (1 - x * w) * (w - x)) / w := by
      rw [h1mwi_eq]; ring
    rw [hnum, hden, div_eq_mul_inv, inv_div, div_eq_mul_inv, div_eq_mul_inv, div_eq_mul_inv]
    calc
      L ^ 2 * x ^ 2 * (2 * w - w ^ 2 - 1) * w⁻¹ * (w * ((1 - x) ^ 2 * (1 - x * w) * (w - x))⁻¹)
          = L ^ 2 * x ^ 2 * (2 * w - w ^ 2 - 1) * (w⁻¹ * w) *
              ((1 - x) ^ 2 * (1 - x * w) * (w - x))⁻¹ := by ring
      _ = L ^ 2 * x ^ 2 * (2 * w - w ^ 2 - 1) *
              ((1 - x) ^ 2 * (1 - x * w) * (w - x))⁻¹ := by
            rw [inv_mul_cancel hw, mul_one]
  exact hLHS.trans hRHS.symm

private theorem hasSum_lcmProductCorrectionPrimeE_tc067_aux (u : ℝ) {p : ℕ} (hp : p.Prime)
    {z : ℂ} (hz : 0 < z.re) :
    HasSum
      (fun k : ℕ =>
        2 * ((Real.log (p : ℝ) : ℝ) : ℂ) ^ 2 *
          ((1 - Real.cos (u * ((k + 1 : ℕ) : ℝ) * Real.log (p : ℝ)) : ℝ) : ℂ) *
          ((p : ℂ) ^ (-((k + 2 : ℕ) : ℂ) * z) / (1 - (p : ℂ) ^ (-(2 : ℂ) * z))))
      (lcmProductCorrectionPrimeE u p z) := by
  have hp_rpos : (0 : ℝ) < (p : ℝ) := by exact_mod_cast hp.pos
  have hp_gt1 : (1 : ℝ) < (p : ℝ) := by exact_mod_cast hp.one_lt
  have hp_cne : (p : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hp.ne_zero
  set x : ℂ := (p : ℂ) ^ (-z) with hx_def
  set phaseW : ℂ := (p : ℂ) ^ (Complex.I * (u : ℂ))
  have hx_norm : ‖x‖ < 1 := by
    dsimp only [x]
    rw [Complex.norm_eq_abs, ← Complex.ofReal_natCast,
      Complex.abs_cpow_eq_rpow_re_of_pos hp_rpos, Complex.neg_re]
    exact Real.rpow_lt_one_of_one_lt_of_neg hp_gt1 (neg_lt_zero.mpr hz)
  have hω_norm : ‖phaseW‖ = 1 := by
    dsimp only [phaseW]
    rw [Complex.norm_eq_abs, ← Complex.ofReal_natCast, Complex.abs_cpow_eq_rpow_re_of_pos hp_rpos]
    simp
  have hωinv_norm : ‖phaseW⁻¹‖ = 1 := by simp [hω_norm]
  have hxω_norm : ‖x * phaseW‖ < 1 := by rw [norm_mul, hω_norm, mul_one]; exact hx_norm
  have hxωi_norm : ‖x * phaseW⁻¹‖ < 1 := by rw [norm_mul, hωinv_norm, mul_one]; exact hx_norm
  have h1mx : 1 - x ≠ 0 := sub_ne_zero.mpr (fun h => by rw [← h, norm_one] at hx_norm; exact lt_irrefl 1 hx_norm)
  have h1px : 1 + x ≠ 0 := by
    intro h
    have h' : x = -1 := eq_neg_of_add_eq_zero_right h
    rw [h', norm_neg, norm_one] at hx_norm
    exact lt_irrefl 1 hx_norm
  have h1mx2 : 1 - x ^ 2 ≠ 0 := by
    have : 1 - x ^ 2 = (1 - x) * (1 + x) := by ring
    rw [this]; exact mul_ne_zero h1mx h1px
  have h1mxω : 1 - x * phaseW ≠ 0 :=
    sub_ne_zero.mpr (fun h => by rw [← h, norm_one] at hxω_norm; exact lt_irrefl 1 hxω_norm)
  have h1mxωi : 1 - x * phaseW⁻¹ ≠ 0 :=
    sub_ne_zero.mpr (fun h => by rw [← h, norm_one] at hxωi_norm; exact lt_irrefl 1 hxωi_norm)
  have hω_ne : phaseW ≠ 0 := by intro h; rw [h, norm_zero] at hω_norm; norm_num at hω_norm
  have hsum1 : HasSum (fun k : ℕ => x ^ (k + 1)) (x / (1 - x)) := by
    have h := (hasSum_geometric_of_norm_lt_one hx_norm).mul_left x
    simpa [pow_succ', div_eq_mul_inv] using h
  have hsum2 : HasSum (fun k : ℕ => (x * phaseW) ^ (k + 1)) ((x * phaseW) / (1 - x * phaseW)) := by
    have h := (hasSum_geometric_of_norm_lt_one hxω_norm).mul_left (x * phaseW)
    simpa [pow_succ', div_eq_mul_inv] using h
  have hsum3 : HasSum (fun k : ℕ => (x * phaseW⁻¹) ^ (k + 1)) ((x * phaseW⁻¹) / (1 - x * phaseW⁻¹)) := by
    have h := (hasSum_geometric_of_norm_lt_one hxωi_norm).mul_left (x * phaseW⁻¹)
    simpa [pow_succ', div_eq_mul_inv] using h
  have hcomb := hsum1.sub (((hsum2.add hsum3).mul_left (1 / 2 : ℂ)))
  have hscaled := hcomb.mul_left (2 * ((Real.log (p : ℝ) : ℝ) : ℂ) ^ 2 * x / (1 - x ^ 2))
  -- Identify terms and sum!
  have hcos_eq : ∀ r : ℝ,
      ((Real.cos (u * r * Real.log (p : ℝ)) : ℝ) : ℂ) =
        (1 / 2 : ℂ) * ((p : ℂ) ^ (Complex.I * (u : ℂ) * (r : ℂ)) +
          (p : ℂ) ^ (-(Complex.I * (u : ℂ) * (r : ℂ)))) := by
    intro r
    have hθ1 : (p : ℂ) ^ (Complex.I * (u : ℂ) * (r : ℂ)) =
        Complex.exp ((((u * r * Real.log (p : ℝ)) : ℝ) : ℂ) * Complex.I) := by
      rw [Complex.cpow_def_of_ne_zero hp_cne, ← Complex.ofReal_natCast,
        ← Complex.ofReal_log hp_rpos.le]
      congr 1; push_cast; ring
    have hθ2 : (p : ℂ) ^ (-(Complex.I * (u : ℂ) * (r : ℂ))) =
        Complex.exp (-((((u * r * Real.log (p : ℝ)) : ℝ) : ℂ) * Complex.I)) := by
      rw [Complex.cpow_def_of_ne_zero hp_cne, ← Complex.ofReal_natCast,
        ← Complex.ofReal_log hp_rpos.le]
      congr 1; push_cast; ring
    have hneg_I : -(((u * r * Real.log (p : ℝ)) : ℝ) : ℂ) * Complex.I =
        -((((u * r * Real.log (p : ℝ)) : ℝ) : ℂ) * Complex.I) := by ring
    rw [hθ1, hθ2, Complex.ofReal_cos, Complex.cos, ← hneg_I]
    ring
  have hω_pow : ∀ k : ℕ, phaseW ^ (k + 1) = (p : ℂ) ^ (Complex.I * (u : ℂ) * (((k + 1 : ℕ) : ℝ) : ℂ)) := by
    intro k
    dsimp only [phaseW]
    rw [Complex.cpow_def_of_ne_zero hp_cne, Complex.cpow_def_of_ne_zero hp_cne,
      ← Complex.exp_nat_mul]
    congr 1; push_cast; ring
  have hωi_pow : ∀ k : ℕ, (phaseW⁻¹) ^ (k + 1) =
      (p : ℂ) ^ (-(Complex.I * (u : ℂ) * (((k + 1 : ℕ) : ℝ) : ℂ))) := by
    intro k
    rw [inv_pow, hω_pow k, ← Complex.cpow_neg]
  have hx_pow : ∀ m : ℕ, x ^ m = (p : ℂ) ^ (-((m : ℕ) : ℂ) * z) := by
    intro m
    dsimp only [x]
    rw [Complex.cpow_def_of_ne_zero hp_cne, Complex.cpow_def_of_ne_zero hp_cne,
      ← Complex.exp_nat_mul]
    congr 1; ring
  have hx2 : x ^ 2 = (p : ℂ) ^ (-(2 : ℂ) * z) := by
    simpa using hx_pow 2
  have hterm_eq : ∀ k : ℕ,
      2 * ((Real.log (p : ℝ) : ℝ) : ℂ) ^ 2 * x / (1 - x ^ 2) *
        (x ^ (k + 1) - 1 / 2 * ((x * phaseW) ^ (k + 1) + (x * phaseW⁻¹) ^ (k + 1))) =
      2 * ((Real.log (p : ℝ) : ℝ) : ℂ) ^ 2 *
        ((1 - Real.cos (u * ((k + 1 : ℕ) : ℝ) * Real.log (p : ℝ)) : ℝ) : ℂ) *
        ((p : ℂ) ^ (-((k + 2 : ℕ) : ℂ) * z) / (1 - (p : ℂ) ^ (-(2 : ℂ) * z))) := by
    intro k
    rw [Complex.ofReal_sub, Complex.ofReal_one, hcos_eq ((k + 1 : ℕ) : ℝ),
      ← hω_pow k, ← hωi_pow k, ← hx2, mul_pow, mul_pow]
    have hxk2 : (p : ℂ) ^ (-((k + 2 : ℕ) : ℂ) * z) = x * x ^ (k + 1) := by
      rw [← hx_pow (k + 2), pow_succ']
    rw [hxk2]
    ring
  have hsum_eq :
      2 * ((Real.log (p : ℝ) : ℝ) : ℂ) ^ 2 * x / (1 - x ^ 2) *
        (x / (1 - x) - 1 / 2 * (x * phaseW / (1 - x * phaseW) + x * phaseW⁻¹ / (1 - x * phaseW⁻¹))) =
      lcmProductCorrectionPrimeE u p z := by
    unfold lcmProductCorrectionPrimeE
    have hcos1 : ((Real.cos (u * Real.log (p : ℝ)) : ℝ) : ℂ) = (1 / 2 : ℂ) * (phaseW + phaseW⁻¹) := by
      have h := hcos_eq 1
      simp only [Complex.ofReal_one, mul_one] at h
      rw [h]
      dsimp only [phaseW]
      rw [Complex.cpow_neg]
    have hxm : (p : ℂ) ^ (-(z + Complex.I * (u : ℂ))) = x * phaseW⁻¹ := by
      dsimp only [x, phaseW]
      rw [← Complex.cpow_neg, ← Complex.cpow_add _ _ hp_cne]
      congr 1; ring
    have hxp : (p : ℂ) ^ (-(z - Complex.I * (u : ℂ))) = x * phaseW := by
      dsimp only [x, phaseW]
      rw [← Complex.cpow_add _ _ hp_cne]
      congr 1; ring
    rw [Complex.ofReal_sub, Complex.ofReal_one, hcos1, ← hx2, hxm, hxp, ← hx_def]
    exact lcmProductCorrectionPrimeE_rat_alg_tc067_aux _ x phaseW h1mx h1px h1mx2 h1mxω h1mxωi hω_ne
  rw [← hsum_eq]
  have hscaled' : HasSum
      (fun k : ℕ =>
        2 * ((Real.log (p : ℝ) : ℝ) : ℂ) ^ 2 * x / (1 - x ^ 2) *
          (x ^ (k + 1) - 1 / 2 * ((x * phaseW) ^ (k + 1) + (x * phaseW⁻¹) ^ (k + 1))))
      (2 * ((Real.log (p : ℝ) : ℝ) : ℂ) ^ 2 * x / (1 - x ^ 2) *
        (x / (1 - x) - 1 / 2 * (x * phaseW / (1 - x * phaseW) + x * phaseW⁻¹ / (1 - x * phaseW⁻¹)))) :=
    hscaled
  exact hscaled'.congr_fun (fun k => (hterm_eq k).symm)

private theorem summable_lcmProductCorrectionPrimeE_tc067_aux (u : ℝ) {z : ℂ} (hz : 1 / 2 < z.re) :
    (∀ p : ℕ, p.Prime →
      ‖lcmProductCorrectionPrimeE u p z‖ ≤
        (4 / (1 - (2 : ℝ) ^ (-z.re)) ^ 4) * ((Real.log (p : ℝ)) ^ 2 * (p : ℝ) ^ (-(2 * z.re)))) ∧
    Summable (fun n : ℕ => if n.Prime then ‖lcmProductCorrectionPrimeE u n z‖ else 0) := by
  have hzpos : 0 < z.re := by linarith
  have h2pow_lt : (2 : ℝ) ^ (-z.re) < 1 :=
    Real.rpow_lt_one_of_one_lt_of_neg (by norm_num) (neg_lt_zero.mpr hzpos)
  have hden_pos : 0 < 1 - (2 : ℝ) ^ (-z.re) := sub_pos.mpr h2pow_lt
  have hbound : ∀ p : ℕ, p.Prime →
      ‖lcmProductCorrectionPrimeE u p z‖ ≤
        (4 / (1 - (2 : ℝ) ^ (-z.re)) ^ 4) * ((Real.log (p : ℝ)) ^ 2 * (p : ℝ) ^ (-(2 * z.re))) := by
    intro p hp
    have hp_rpos : (0 : ℝ) < (p : ℝ) := by exact_mod_cast hp.pos
    have hp_ge2 : (2 : ℝ) ≤ (p : ℝ) := by exact_mod_cast hp.two_le
    unfold lcmProductCorrectionPrimeE
    rw [norm_div, norm_mul, norm_mul, norm_mul, norm_mul, norm_mul, norm_pow, norm_pow]
    have hnorm_p : ∀ w : ℂ, w.re = z.re → ‖(p : ℂ) ^ (-w)‖ ≤ (2 : ℝ) ^ (-z.re) := by
      intro w hw
      rw [Complex.norm_eq_abs, ← Complex.ofReal_natCast,
        Complex.abs_cpow_eq_rpow_re_of_pos hp_rpos, Complex.neg_re, hw]
      exact Real.rpow_le_rpow_of_nonpos (by norm_num) hp_ge2 (neg_nonpos.mpr hzpos.le)
    have h1 : 1 - (2 : ℝ) ^ (-z.re) ≤ ‖1 - (p : ℂ) ^ (-z)‖ := by
      calc
        1 - (2 : ℝ) ^ (-z.re) ≤ ‖(1 : ℂ)‖ - ‖(p : ℂ) ^ (-z)‖ := by
          rw [norm_one]; linarith [hnorm_p z rfl]
        _ ≤ ‖1 - (p : ℂ) ^ (-z)‖ := norm_sub_norm_le _ _
    have h2 : 1 - (2 : ℝ) ^ (-z.re) ≤ ‖1 - (p : ℂ) ^ (-(z + Complex.I * (u : ℂ)))‖ := by
      calc
        1 - (2 : ℝ) ^ (-z.re) ≤ ‖(1 : ℂ)‖ - ‖(p : ℂ) ^ (-(z + Complex.I * (u : ℂ)))‖ := by
          rw [norm_one]; linarith [hnorm_p (z + Complex.I * (u : ℂ)) (by simp)]
        _ ≤ ‖1 - (p : ℂ) ^ (-(z + Complex.I * (u : ℂ)))‖ := norm_sub_norm_le _ _
    have h3 : 1 - (2 : ℝ) ^ (-z.re) ≤ ‖1 - (p : ℂ) ^ (-(z - Complex.I * (u : ℂ)))‖ := by
      calc
        1 - (2 : ℝ) ^ (-z.re) ≤ ‖(1 : ℂ)‖ - ‖(p : ℂ) ^ (-(z - Complex.I * (u : ℂ)))‖ := by
          rw [norm_one]; linarith [hnorm_p (z - Complex.I * (u : ℂ)) (by simp)]
        _ ≤ ‖1 - (p : ℂ) ^ (-(z - Complex.I * (u : ℂ)))‖ := norm_sub_norm_le _ _
    have hden_le : (1 - (2 : ℝ) ^ (-z.re)) ^ 4 ≤
        ‖1 - (p : ℂ) ^ (-z)‖ ^ 2 *
          ‖1 - (p : ℂ) ^ (-(z + Complex.I * (u : ℂ)))‖ *
          ‖1 - (p : ℂ) ^ (-(z - Complex.I * (u : ℂ)))‖ := by
      have hsq : (1 - (2 : ℝ) ^ (-z.re)) ^ 2 ≤ ‖1 - (p : ℂ) ^ (-z)‖ ^ 2 :=
        pow_le_pow_left hden_pos.le h1 2
      have hmul1 : (1 - (2 : ℝ) ^ (-z.re)) ^ 2 * (1 - (2 : ℝ) ^ (-z.re)) ≤
          ‖1 - (p : ℂ) ^ (-z)‖ ^ 2 * ‖1 - (p : ℂ) ^ (-(z + Complex.I * (u : ℂ)))‖ :=
        mul_le_mul hsq h2 hden_pos.le (sq_nonneg _)
      have hmul2 : (1 - (2 : ℝ) ^ (-z.re)) ^ 2 * (1 - (2 : ℝ) ^ (-z.re)) * (1 - (2 : ℝ) ^ (-z.re)) ≤
          ‖1 - (p : ℂ) ^ (-z)‖ ^ 2 * ‖1 - (p : ℂ) ^ (-(z + Complex.I * (u : ℂ)))‖ *
            ‖1 - (p : ℂ) ^ (-(z - Complex.I * (u : ℂ)))‖ :=
        mul_le_mul hmul1 h3 hden_pos.le (mul_nonneg (sq_nonneg _) (norm_nonneg _))
      linarith [show (1 - (2 : ℝ) ^ (-z.re)) ^ 4 =
        (1 - (2 : ℝ) ^ (-z.re)) ^ 2 * (1 - (2 : ℝ) ^ (-z.re)) * (1 - (2 : ℝ) ^ (-z.re)) by ring]
    have hnum_le :
        ‖(2 : ℂ)‖ * ‖((Real.log (p : ℝ) : ℝ) : ℂ)‖ ^ 2 *
          ‖((1 - Real.cos (u * Real.log (p : ℝ)) : ℝ) : ℂ)‖ * ‖(p : ℂ) ^ (-(2 : ℂ) * z)‖ ≤
          4 * ((Real.log (p : ℝ)) ^ 2 * (p : ℝ) ^ (-(2 * z.re))) := by
      have hcos_le : ‖((1 - Real.cos (u * Real.log (p : ℝ)) : ℝ) : ℂ)‖ ≤ 2 := by
        rw [Complex.norm_real, Real.norm_eq_abs]
        have hlo := Real.neg_one_le_cos (u * Real.log (p : ℝ))
        have hhi := Real.cos_le_one (u * Real.log (p : ℝ))
        rw [abs_of_nonneg (by linarith)]
        linarith
      have h2z : ‖(p : ℂ) ^ (-(2 : ℂ) * z)‖ = (p : ℝ) ^ (-(2 * z.re)) := by
        rw [Complex.norm_eq_abs, ← Complex.ofReal_natCast,
          Complex.abs_cpow_eq_rpow_re_of_pos hp_rpos]
        congr 1; simp
      have hlog_sq : ‖((Real.log (p : ℝ) : ℝ) : ℂ)‖ ^ 2 = (Real.log (p : ℝ)) ^ 2 := by
        rw [Complex.norm_real, Real.norm_eq_abs, sq_abs]
      have h2norm : ‖(2 : ℂ)‖ = (2 : ℝ) := by norm_num
      rw [h2norm, hlog_sq, h2z]
      calc
        2 * (Real.log (p : ℝ)) ^ 2 * ‖((1 - Real.cos (u * Real.log (p : ℝ)) : ℝ) : ℂ)‖ *
            (p : ℝ) ^ (-(2 * z.re))
            ≤ 2 * (Real.log (p : ℝ)) ^ 2 * 2 * (p : ℝ) ^ (-(2 * z.re)) := by
              apply mul_le_mul_of_nonneg_right _ (Real.rpow_nonneg hp_rpos.le _)
              exact mul_le_mul_of_nonneg_left hcos_le (mul_nonneg (by norm_num) (sq_nonneg _))
        _ = 4 * ((Real.log (p : ℝ)) ^ 2 * (p : ℝ) ^ (-(2 * z.re))) := by ring
    have hnum_nn : 0 ≤ 4 * ((Real.log (p : ℝ)) ^ 2 * (p : ℝ) ^ (-(2 * z.re))) :=
      mul_nonneg (by norm_num) (mul_nonneg (sq_nonneg _) (Real.rpow_nonneg hp_rpos.le _))
    have hdiv_le :
        (‖(2 : ℂ)‖ * ‖((Real.log (p : ℝ) : ℝ) : ℂ)‖ ^ 2 *
            ‖((1 - Real.cos (u * Real.log (p : ℝ)) : ℝ) : ℂ)‖ * ‖(p : ℂ) ^ (-(2 : ℂ) * z)‖) /
          (‖1 - (p : ℂ) ^ (-z)‖ ^ 2 *
            ‖1 - (p : ℂ) ^ (-(z + Complex.I * (u : ℂ)))‖ *
            ‖1 - (p : ℂ) ^ (-(z - Complex.I * (u : ℂ)))‖) ≤
        (4 * ((Real.log (p : ℝ)) ^ 2 * (p : ℝ) ^ (-(2 * z.re)))) / (1 - (2 : ℝ) ^ (-z.re)) ^ 4 :=
      div_le_div hnum_nn hnum_le (pow_pos hden_pos 4) hden_le
    simpa [div_mul_eq_mul_div, mul_div_assoc] using hdiv_le
  refine ⟨hbound, ?_⟩
  -- Pick `ε = (2 * z.re - 1) / 4 > 0`, use `log n ≤ n^ε / ε`, so `(log n)^2 * n^(-2 z.re) ≤ ε^(-2) * n^(-(1 + 2ε))`.
  set ε : ℝ := (2 * z.re - 1) / 4
  have hε_pos : 0 < ε := by dsimp only [ε]; linarith
  have hgt1 : 1 < 2 * z.re - 2 * ε := by dsimp only [ε]; linarith
  have hpsum : Summable (fun n : ℕ => ((n : ℝ) ^ (2 * z.re - 2 * ε))⁻¹) :=
    Real.summable_nat_rpow_inv.mpr hgt1
  set C₀ : ℝ := (4 / (1 - (2 : ℝ) ^ (-z.re)) ^ 4) * (ε ^ 2)⁻¹
  have hC₀_nn : 0 ≤ C₀ :=
    mul_nonneg (div_nonneg (by norm_num) (pow_nonneg hden_pos.le 4)) (inv_nonneg.mpr (sq_nonneg ε))
  refine Summable.of_nonneg_of_le (fun n => by by_cases hp : n.Prime <;> simp [hp, norm_nonneg])
    (fun n => ?_) (hpsum.mul_left C₀)
  by_cases hp : n.Prime
  · simp only [hp, ↓reduceIte]
    have hn_pos : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hp.pos
    have hlog_nn : 0 ≤ Real.log (n : ℝ) := Real.log_nonneg (by exact_mod_cast hp.one_lt.le)
    have hlog_le : Real.log (n : ℝ) ≤ (n : ℝ) ^ ε / ε := by
      have h1 : ε * Real.log (n : ℝ) ≤ Real.exp (ε * Real.log (n : ℝ)) :=
        le_trans (by linarith) (Real.add_one_le_exp (ε * Real.log (n : ℝ)))
      have h2 : Real.exp (ε * Real.log (n : ℝ)) = (n : ℝ) ^ ε := by
        rw [Real.rpow_def_of_pos hn_pos, mul_comm]
      rw [h2] at h1
      exact (le_div_iff' hε_pos).mpr h1
    have hlog_sq : (Real.log (n : ℝ)) ^ 2 ≤ (ε ^ 2)⁻¹ * (n : ℝ) ^ (2 * ε) := by
      have hsq := pow_le_pow_left hlog_nn hlog_le 2
      have hpow : ((n : ℝ) ^ ε) ^ 2 = (n : ℝ) ^ (2 * ε) := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul hn_pos.le]
        congr 1; push_cast; ring
      rw [div_pow, hpow, div_eq_inv_mul] at hsq
      exact hsq
    calc
      ‖lcmProductCorrectionPrimeE u n z‖
          ≤ (4 / (1 - (2 : ℝ) ^ (-z.re)) ^ 4) * ((Real.log (n : ℝ)) ^ 2 * (n : ℝ) ^ (-(2 * z.re))) :=
            hbound n hp
      _ ≤ (4 / (1 - (2 : ℝ) ^ (-z.re)) ^ 4) *
            (((ε ^ 2)⁻¹ * (n : ℝ) ^ (2 * ε)) * (n : ℝ) ^ (-(2 * z.re))) := by
            apply mul_le_mul_of_nonneg_left _ (div_nonneg (by norm_num) (pow_nonneg hden_pos.le 4))
            exact mul_le_mul_of_nonneg_right hlog_sq (Real.rpow_nonneg hn_pos.le _)
      _ = C₀ * ((n : ℝ) ^ (2 * z.re - 2 * ε))⁻¹ := by
            have hexp : (2 * ε) + -(2 * z.re) = -(2 * z.re - 2 * ε) := by ring
            dsimp [C₀]
            rw [← Real.rpow_neg hn_pos.le (2 * z.re - 2 * ε), ← hexp, Real.rpow_add hn_pos]
            ring
  · simp only [hp, ↓reduceIte]
    exact mul_nonneg hC₀_nn (inv_nonneg.mpr (Real.rpow_nonneg (Nat.cast_nonneg n) _))

/-! ### Public Theorems (`TASK-TC-067`) -/

/-- **Theorem 1 (`§2` — Same-Zero Grade-Reversal Test, Diagnostic 3-Grade Polynomial,
    Largest Reversal-Invariant Subspace, and Fixed `Q_K` Irrationality Rigidity)**.

    Derivation summary:
    1. `J(star z) = star (J z)` and `J(ρ#) = star (J ρ)` follow directly from `Complex.Gamma_conj`
       and `J(1 - z) = J(z)`.
    2. Changing variables `Y = b^K X` on `(0, ∞)` via `MeasureTheory.integral_comp_mul_left_Ioi`
       gives `∫_{X > 0} (T_K G)(X) X^(-z) dX = b^(K(z - 1/2)) ∫_{Y > 0} G(Y) Y^(-z) dY`.
    3. For any finite grade polynomial `P = ∑ b_K T_K` and reversal `P^* = ∑ star(b_K) T_{-K}`,
       `(P^*)^* = P` and `L_ρ(P^*) = star (L_{ρ#}(P))` for arbitrary multiplicity `m_ρ ≥ 1`.
    4. For the real 3-grade diagnostic `P = T_{2K} - 2 Re(h) T_K + |h|^2 I` with `h = χ_{ρ,b}(K)`,
       `M_P(ρ) = q_h(h) = 0`, `M_{P^*}(ρ) = q_h(h⁻¹)`, and `q_h(h⁻¹) = 0 ↔ ‖h‖ = 1` (hence
       `L_ρ(P^*) = 0 ↔ Re(ρ) = 1/2` whenever `K ≠ 0, b > 1, m ≥ 1, J(ρ) ≠ 0`).
    5. `ker L_ρ ∩ ker L_{ρ#}` is the unique largest reversal-invariant subspace inside `ker L_ρ`,
       and `ker L_ρ` is reversal-invariant iff `Re(ρ) = 1/2`.
    6. The fixed zero-free self-adjoint operator `Q_K = 2 I - T_K - T_{-K}` satisfies
       `Q_K^* = Q_K`, `L_ρ(Q_K) / L_ρ(I) = d_{ρ,b}(K) = 2 - 2 cosh(K(ρ - 1/2) log b)`
       (cancelling `m_ρ` and `J(ρ)` identically), `d_{ρ#,b}(K) = star (d_{ρ,b}(K))`,
       `Im d_{ρ,b}(K) = -2 sinh(K(Re ρ - 1/2) log b) sin(K Im ρ log b)`, and for EVERY base
       `b > 1` and EVERY non-real zero `Im ρ ≠ 0`,
       `Im d_{ρ,b}(1) = 0 ∧ Im d_{ρ,b}(√2) = 0 ↔ Re(ρ) = 1/2` (via `irrational_sqrt_two`). -/
theorem sec2_grade_reversal_diagnostic_subspace_and_QK_rigidity_tc067 :
    (∀ z : ℂ, page3MellinJ (star z) = star (page3MellinJ z)) ∧
    (∀ ρ : ℂ, page3MellinJ (zeroPartnerSharp ρ) = star (page3MellinJ ρ)) ∧
    (∀ (b : ℝ), 0 < b → ∀ (K : ℝ) (G : ℝ → ℂ) (z : ℂ),
      (∫ X in Set.Ioi (0 : ℝ), centeredGradeOp b K G X * (X : ℂ) ^ (-z)) =
        gradeCharacter b z K * ∫ Y in Set.Ioi (0 : ℝ), G Y * (Y : ℂ) ^ (-z)) ∧
    (∀ P : ℝ →₀ ℂ, gradePolyRev (gradePolyRev P) = P) ∧
    (∀ (b : ℝ), 0 < b → ∀ (m : ℕ) (ρ : ℂ) (P : ℝ →₀ ℂ),
      residueFunctionalL b m ρ (gradePolyRev P) =
        star (residueFunctionalL b m (zeroPartnerSharp ρ) P)) ∧
    (∀ (h : ℂ), h ≠ 0 →
      diagThreeGradeQuad h h = 0 ∧ (diagThreeGradeQuad h h⁻¹ = 0 ↔ ‖h‖ = 1)) ∧
    (∀ (b : ℝ), 1 < b → ∀ (m : ℕ) (ρ : ℂ) (K : ℝ),
      1 ≤ m → page3MellinJ ρ ≠ 0 → K ≠ 0 →
      let P := diagThreeGradePoly K (gradeCharacter b ρ K)
      residueFunctionalL b m ρ P = 0 ∧
      (residueFunctionalL b m ρ (gradePolyRev P) = 0 ↔ ρ.re = 1 / 2)) ∧
    (∀ (b : ℝ), 1 < b → ∀ (m : ℕ) (ρ : ℂ),
      1 ≤ m → page3MellinJ ρ ≠ 0 →
      let kerL : Set (ℝ →₀ ℂ) := {P | residueFunctionalL b m ρ P = 0}
      let kerSharp : Set (ℝ →₀ ℂ) := {P | residueFunctionalL b m (zeroPartnerSharp ρ) P = 0}
      (kerL ∩ kerSharp ⊆ kerL) ∧
      (∀ P ∈ kerL ∩ kerSharp, gradePolyRev P ∈ kerL ∩ kerSharp) ∧
      (∀ W : Set (ℝ →₀ ℂ), W ⊆ kerL → (∀ P ∈ W, gradePolyRev P ∈ W) → W ⊆ kerL ∩ kerSharp) ∧
      ((∀ P : ℝ →₀ ℂ, residueFunctionalL b m ρ P = 0 →
          residueFunctionalL b m ρ (gradePolyRev P) = 0) ↔ ρ.re = 1 / 2)) ∧
    (∀ (K : ℝ), gradePolyRev (fixedZeroFreeOpQ K) = fixedZeroFreeOpQ K) ∧
    (∀ (b : ℝ), 0 < b → ∀ (m : ℕ) (ρ : ℂ) (K : ℝ),
      1 ≤ m → page3MellinJ ρ ≠ 0 →
      residueFunctionalL b m ρ (fixedZeroFreeOpQ K) /
        residueFunctionalL b m ρ (Finsupp.single 0 1) = normalizedReversalDefectD b ρ K) ∧
    (∀ (b : ℝ), 0 < b → ∀ (ρ : ℂ) (K : ℝ),
      (normalizedReversalDefectD b ρ K).re =
        2 - 2 * Real.cosh (K * (ρ.re - 1 / 2) * Real.log b) * Real.cos (K * ρ.im * Real.log b) ∧
      (normalizedReversalDefectD b ρ K).im =
        -2 * Real.sinh (K * (ρ.re - 1 / 2) * Real.log b) * Real.sin (K * ρ.im * Real.log b) ∧
      normalizedReversalDefectD b (zeroPartnerSharp ρ) K =
        star (normalizedReversalDefectD b ρ K)) ∧
    (∀ (b : ℝ), 1 < b → ∀ (ρ : ℂ), ρ.im ≠ 0 →
      (((normalizedReversalDefectD b ρ 1).im = 0 ∧
       (normalizedReversalDefectD b ρ (Real.sqrt 2)).im = 0) ↔ ρ.re = 1 / 2)) := by
  refine ⟨page3MellinJ_conj_tc067_aux, page3MellinJ_sharp_tc067_aux,
    fun b hb K G z => integral_mellin_centeredGradeOp_tc067_aux hb K G z,
    gradePolyRev_involutive_tc067_aux, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- Residue reversal `L_ρ(P^*) = star(L_{ρ#}(P))`.
    intro b hb m ρ P
    unfold residueFunctionalL
    have hJstar : page3MellinJ ρ = star (page3MellinJ (zeroPartnerSharp ρ)) := by
      rw [page3MellinJ_sharp_tc067_aux, star_star]
    rw [gradePolySymbol_rev_tc067_aux hb, hJstar]
    simp [star_mul, mul_comm, mul_left_comm, mul_assoc]
  · -- Diagnostic quadratic `q_h(h) = 0` and `q_h(h⁻¹) = 0 ↔ ‖h‖ = 1`.
    intro h hh
    exact ⟨by simp [diagThreeGradeQuad], diagThreeGradeQuad_inv_iff_norm_tc067_aux hh⟩
  · -- Real 3-grade diagnostic applied to `L_ρ`.
    intro b hb m ρ K hm hJ hK
    have hb0 : 0 < b := lt_trans zero_lt_one hb
    have hlogb : 0 < Real.log b := Real.log_pos hb
    set h := gradeCharacter b ρ K
    have hh : h ≠ 0 := by
      dsimp [h]
      rw [gradeCharacter_eq_exp_tc067_aux hb0]
      exact Complex.exp_ne_zero _
    have hM_P : gradePolySymbol b ρ (diagThreeGradePoly K h) = diagThreeGradeQuad h h := by
      unfold diagThreeGradePoly diagThreeGradeQuad
      rw [gradePolySymbol_add_tc067_aux, gradePolySymbol_add_tc067_aux,
        gradePolySymbol_single_tc067_aux, gradePolySymbol_single_tc067_aux,
        gradePolySymbol_single_tc067_aux, gradeCharacter_zero_tc067_aux hb0]
      have h2K : gradeCharacter b ρ (2 * K) = h ^ 2 := by
        rw [show (2 * K : ℝ) = K + K by ring, gradeCharacter_add_tc067_aux hb0, sq]
      rw [h2K]
      have hadd : h + star h = ((2 * h.re : ℝ) : ℂ) := by
        rw [Complex.star_def, Complex.add_conj]
      have hmul : h * star h = ((Complex.normSq h : ℝ) : ℂ) := by
        rw [Complex.star_def, Complex.mul_conj]
      rw [← hadd, ← hmul]
      ring
    have hM_Prev : gradePolySymbol b ρ (gradePolyRev (diagThreeGradePoly K h)) =
        diagThreeGradeQuad h h⁻¹ := by
      unfold diagThreeGradePoly diagThreeGradeQuad
      rw [gradePolyRev_add_tc067_aux, gradePolyRev_add_tc067_aux,
        gradePolyRev_single_tc067_aux, gradePolyRev_single_tc067_aux,
        gradePolyRev_single_tc067_aux,
        gradePolySymbol_add_tc067_aux, gradePolySymbol_add_tc067_aux,
        gradePolySymbol_single_tc067_aux, gradePolySymbol_single_tc067_aux,
        gradePolySymbol_single_tc067_aux]
      have h2K : gradeCharacter b ρ (-(2 * K)) = (h⁻¹) ^ 2 := by
        rw [show -(2 * K : ℝ) = (-K) + (-K) by ring, gradeCharacter_add_tc067_aux hb0,
          gradeCharacter_neg_eq_inv_tc067_aux hb0, sq]
      have hK' : gradeCharacter b ρ (-K) = h⁻¹ := gradeCharacter_neg_eq_inv_tc067_aux hb0 ρ K
      have h0' : gradeCharacter b ρ (-0 : ℝ) = 1 := by
        rw [neg_zero]; exact gradeCharacter_zero_tc067_aux hb0 ρ
      rw [h2K, hK', h0']
      have hadd : h + star h = ((2 * h.re : ℝ) : ℂ) := by
        rw [Complex.star_def, Complex.add_conj]
      have hmul : h * star h = ((Complex.normSq h : ℝ) : ℂ) := by
        rw [Complex.star_def, Complex.mul_conj]
      have hsc1 : star (-((2 * h.re : ℝ) : ℂ)) = -((2 * h.re : ℝ) : ℂ) := by
        simp only [Complex.star_def, map_neg, Complex.conj_ofReal]
      have hsc2 : star ((Complex.normSq h : ℝ) : ℂ) = ((Complex.normSq h : ℝ) : ℂ) := by
        simp only [Complex.star_def, Complex.conj_ofReal]
      rw [star_one, hsc1, hsc2, ← hadd, ← hmul]
      ring
    refine ⟨?_, ?_⟩
    · unfold residueFunctionalL
      rw [hM_P]
      simp [diagThreeGradeQuad]
    · unfold residueFunctionalL
      rw [hM_Prev]
      have hm0 : (m : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
      have hiff1 : -((m : ℂ) * page3MellinJ ρ * diagThreeGradeQuad h h⁻¹) = 0 ↔
          diagThreeGradeQuad h h⁻¹ = 0 := by
        rw [neg_eq_zero, mul_eq_zero, mul_eq_zero]
        tauto
      rw [hiff1, diagThreeGradeQuad_inv_iff_norm_tc067_aux hh,
        gradeCharacter_norm_tc067_aux hb0, Real.rpow_def_of_pos hb0,
        Real.exp_eq_one_iff, mul_eq_zero, mul_eq_zero]
      constructor
      · rintro (hlb | hK0 | hre)
        · exact (hlogb.ne' hlb).elim
        · exact (hK hK0).elim
        · linarith
      · intro hre
        right; right; linarith
  · -- Largest reversal-invariant subspace `ker L_ρ ∩ ker L_{ρ#}`.
    intro b hb m ρ hm hJ
    dsimp only
    have hb0 : 0 < b := lt_trans zero_lt_one hb
    have hrev_id : ∀ P : ℝ →₀ ℂ,
        residueFunctionalL b m ρ (gradePolyRev P) =
          star (residueFunctionalL b m (zeroPartnerSharp ρ) P) := by
      intro P
      unfold residueFunctionalL
      have hJstar : page3MellinJ ρ = star (page3MellinJ (zeroPartnerSharp ρ)) := by
        rw [page3MellinJ_sharp_tc067_aux, star_star]
      rw [gradePolySymbol_rev_tc067_aux hb0, hJstar]
      simp [star_mul, mul_comm, mul_left_comm, mul_assoc]
    have hrev_sharp : ∀ P : ℝ →₀ ℂ,
        residueFunctionalL b m (zeroPartnerSharp ρ) (gradePolyRev P) =
          star (residueFunctionalL b m ρ P) := by
      intro P
      have h := hrev_id (gradePolyRev P)
      rw [gradePolyRev_involutive_tc067_aux] at h
      have h2 := congr_arg star h
      simpa using h2.symm
    refine ⟨fun _ hP => hP.1, ?_, ?_, ?_⟩
    · intro P ⟨hP1, hP2⟩
      exact ⟨by show residueFunctionalL b m ρ (gradePolyRev P) = 0; rw [hrev_id, hP2, star_zero],
        by show residueFunctionalL b m (zeroPartnerSharp ρ) (gradePolyRev P) = 0; rw [hrev_sharp, hP1, star_zero]⟩
    · intro W hWsub hWinv P hP
      refine ⟨hWsub hP, ?_⟩
      have h1 : residueFunctionalL b m ρ (gradePolyRev P) = 0 := hWsub (hWinv P hP)
      rw [hrev_id] at h1
      exact star_eq_zero.mp h1
    · constructor
      · intro hclosed
        set h := gradeCharacter b ρ 1
        set P := diagThreeGradePoly 1 h
        have hP0 : residueFunctionalL b m ρ P = 0 := by
          unfold residueFunctionalL
          dsimp only [P, diagThreeGradePoly]
          rw [gradePolySymbol_add_tc067_aux, gradePolySymbol_add_tc067_aux,
            gradePolySymbol_single_tc067_aux, gradePolySymbol_single_tc067_aux,
            gradePolySymbol_single_tc067_aux, gradeCharacter_zero_tc067_aux hb0]
          have h2 : gradeCharacter b ρ (2 * 1) = h ^ 2 := by
            rw [show (2 * 1 : ℝ) = 1 + 1 by norm_num, gradeCharacter_add_tc067_aux hb0, sq]
          rw [h2]
          have hadd : h + star h = ((2 * h.re : ℝ) : ℂ) := by
            rw [Complex.star_def, Complex.add_conj]
          have hmul : h * star h = ((Complex.normSq h : ℝ) : ℂ) := by
            rw [Complex.star_def, Complex.mul_conj]
          have h0 : 1 * h ^ 2 + -((2 * h.re : ℝ) : ℂ) * h + ((Complex.normSq h : ℝ) : ℂ) * 1 = 0 := by
            rw [← hadd, ← hmul]; ring
          rw [h0, mul_zero, neg_zero]
        have hPrev0 := hclosed P hP0
        have hh : h ≠ 0 := by
          dsimp [h]; rw [gradeCharacter_eq_exp_tc067_aux hb0]; exact Complex.exp_ne_zero _
        have hm0 : (m : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
        have hM : gradePolySymbol b ρ (gradePolyRev P) = diagThreeGradeQuad h h⁻¹ := by
          dsimp only [P, diagThreeGradePoly, diagThreeGradeQuad]
          rw [gradePolyRev_add_tc067_aux, gradePolyRev_add_tc067_aux,
            gradePolyRev_single_tc067_aux, gradePolyRev_single_tc067_aux,
            gradePolyRev_single_tc067_aux,
            gradePolySymbol_add_tc067_aux, gradePolySymbol_add_tc067_aux,
            gradePolySymbol_single_tc067_aux, gradePolySymbol_single_tc067_aux,
            gradePolySymbol_single_tc067_aux]
          have h2 : gradeCharacter b ρ (-(2 * 1)) = (h⁻¹) ^ 2 := by
            rw [show -(2 * 1 : ℝ) = (-1) + (-1) by norm_num, gradeCharacter_add_tc067_aux hb0,
              gradeCharacter_neg_eq_inv_tc067_aux hb0, sq]
          rw [h2, gradeCharacter_neg_eq_inv_tc067_aux hb0, neg_zero, gradeCharacter_zero_tc067_aux hb0]
          have hadd : h + star h = ((2 * h.re : ℝ) : ℂ) := by
            rw [Complex.star_def, Complex.add_conj]
          have hmul : h * star h = ((Complex.normSq h : ℝ) : ℂ) := by
            rw [Complex.star_def, Complex.mul_conj]
          have hsc1 : star (-((2 * h.re : ℝ) : ℂ)) = -((2 * h.re : ℝ) : ℂ) := by
            simp only [Complex.star_def, map_neg, Complex.conj_ofReal]
          have hsc2 : star ((Complex.normSq h : ℝ) : ℂ) = ((Complex.normSq h : ℝ) : ℂ) := by
            simp only [Complex.star_def, Complex.conj_ofReal]
          rw [star_one, hsc1, hsc2, ← hadd, ← hmul]
          ring
        unfold residueFunctionalL at hPrev0
        rw [hM, neg_eq_zero, mul_eq_zero, mul_eq_zero] at hPrev0
        have hq0 : diagThreeGradeQuad h h⁻¹ = 0 := by tauto
        have hnorm : ‖h‖ = 1 := (diagThreeGradeQuad_inv_iff_norm_tc067_aux hh).mp hq0
        rw [gradeCharacter_norm_tc067_aux hb0, one_mul, Real.rpow_def_of_pos hb0,
          Real.exp_eq_one_iff, mul_eq_zero] at hnorm
        have hlogb : Real.log b ≠ 0 := (Real.log_pos hb).ne'
        rcases hnorm with hlb | hre
        · exact (hlogb hlb).elim
        · linarith
      · intro hre P hP0
        have hsharp_eq : zeroPartnerSharp ρ = ρ := by
          unfold zeroPartnerSharp
          apply Complex.ext
          · simp; linarith
          · simp
        rw [hrev_id, hsharp_eq, hP0, star_zero]
  · -- `Q_K^* = Q_K`.
    intro K
    unfold fixedZeroFreeOpQ
    rw [gradePolyRev_add_tc067_aux, gradePolyRev_add_tc067_aux,
      gradePolyRev_single_tc067_aux, gradePolyRev_single_tc067_aux,
      gradePolyRev_single_tc067_aux]
    simp only [neg_zero, neg_neg, star_neg, star_one, star_ofNat]
    abel
  · -- `L_ρ(Q_K) / L_ρ(I) = d_{ρ,b}(K)`.
    intro b hb m ρ K hm hJ
    unfold residueFunctionalL fixedZeroFreeOpQ normalizedReversalDefectD
    rw [gradePolySymbol_add_tc067_aux, gradePolySymbol_add_tc067_aux,
      gradePolySymbol_single_tc067_aux, gradePolySymbol_single_tc067_aux,
      gradePolySymbol_single_tc067_aux, gradePolySymbol_single_tc067_aux,
      gradeCharacter_zero_tc067_aux hb]
    have hm0 : (m : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    have hpref : (m : ℂ) * page3MellinJ ρ ≠ 0 := mul_ne_zero hm0 hJ
    have hratio : -((m : ℂ) * page3MellinJ ρ * (2 * 1 + -1 * gradeCharacter b ρ K +
        -1 * gradeCharacter b ρ (-K))) / -((m : ℂ) * page3MellinJ ρ * (1 * 1)) =
        2 - gradeCharacter b ρ K - gradeCharacter b ρ (-K) := by
      field_simp [hpref]
      ring
    rw [hratio, gradeCharacter_eq_exp_tc067_aux hb, gradeCharacter_eq_exp_tc067_aux hb,
      Complex.cosh]
    have hneg : ((-K : ℝ) : ℂ) * (ρ - 1 / 2) * ((Real.log b : ℝ) : ℂ) =
        -((K : ℂ) * (ρ - 1 / 2) * ((Real.log b : ℝ) : ℂ)) := by push_cast; ring
    rw [hneg]
    ring
  · -- Real/imag parts and partner conjugation of `d_{ρ,b}(K)`.
    intro b _hb ρ K
    unfold normalizedReversalDefectD
    have hsplit : (K : ℂ) * (ρ - 1 / 2) * ((Real.log b : ℝ) : ℂ) =
        ((K * (ρ.re - 1 / 2) * Real.log b : ℝ) : ℂ) +
          ((K * ρ.im * Real.log b : ℝ) : ℂ) * Complex.I := by
      apply Complex.ext <;> simp
    have hci := cosh_re_im_tc067_aux (K * (ρ.re - 1 / 2) * Real.log b) (K * ρ.im * Real.log b)
    refine ⟨?_, ?_, ?_⟩
    · rw [hsplit]
      simp only [Complex.sub_re, Complex.mul_re, Complex.re_ofNat, Complex.im_ofNat,
        zero_mul, sub_zero, hci.1]
      ring
    · rw [hsplit]
      simp only [Complex.sub_im, Complex.mul_im, Complex.re_ofNat, Complex.im_ofNat,
        zero_mul, add_zero, zero_sub, hci.2]
      ring
    · unfold zeroPartnerSharp
      have hsplit' : (K : ℂ) * (1 - star ρ - 1 / 2) * ((Real.log b : ℝ) : ℂ) =
          ((-(K * (ρ.re - 1 / 2) * Real.log b) : ℝ) : ℂ) +
            ((K * ρ.im * Real.log b : ℝ) : ℂ) * Complex.I := by
        apply Complex.ext
        · simp; ring
        · simp
      have hci' := cosh_re_im_tc067_aux (-(K * (ρ.re - 1 / 2) * Real.log b)) (K * ρ.im * Real.log b)
      apply Complex.ext
      · rw [hsplit, hsplit']
        simp only [Complex.star_def, Complex.conj_re, Complex.sub_re, Complex.mul_re,
          Complex.re_ofNat, Complex.im_ofNat, zero_mul, sub_zero, hci.1, hci'.1, Real.cosh_neg]
      · rw [hsplit, hsplit']
        simp only [Complex.star_def, Complex.conj_im, Complex.sub_im, Complex.mul_im,
          Complex.re_ofNat, Complex.im_ofNat, zero_mul, add_zero, zero_sub, hci.2, hci'.2,
          Real.sinh_neg]
        ring
  · -- Full irrationality equivalence `Im d(1) = 0 ∧ Im d(√2) = 0 ↔ Re ρ = 1/2`.
    intro b hb ρ hγ
    have hlogb : 0 < Real.log b := Real.log_pos hb
    have him : ∀ K : ℝ, (normalizedReversalDefectD b ρ K).im =
        -2 * Real.sinh (K * (ρ.re - 1 / 2) * Real.log b) * Real.sin (K * ρ.im * Real.log b) := by
      intro K
      unfold normalizedReversalDefectD
      have hsplit : (K : ℂ) * (ρ - 1 / 2) * ((Real.log b : ℝ) : ℂ) =
          ((K * (ρ.re - 1 / 2) * Real.log b : ℝ) : ℂ) +
            ((K * ρ.im * Real.log b : ℝ) : ℂ) * Complex.I := by
        apply Complex.ext <;> simp
      rw [hsplit]
      simp only [Complex.sub_im, Complex.mul_im, Complex.re_ofNat, Complex.im_ofNat,
        zero_mul, add_zero, zero_sub, (cosh_re_im_tc067_aux _ _).2]
      ring
    constructor
    · rintro ⟨h1, h2⟩
      rw [him 1, one_mul, one_mul] at h1
      rw [him (Real.sqrt 2)] at h2
      by_contra hδ
      have hδne : ρ.re - 1 / 2 ≠ 0 := sub_ne_zero.mpr hδ
      have hsh1 : Real.sinh ((ρ.re - 1 / 2) * Real.log b) ≠ 0 := by
        rw [ne_eq, sinh_eq_zero_iff_tc067_aux]
        exact mul_ne_zero hδne hlogb.ne'
      have hsh2 : Real.sinh (Real.sqrt 2 * (ρ.re - 1 / 2) * Real.log b) ≠ 0 := by
        rw [ne_eq, sinh_eq_zero_iff_tc067_aux]
        exact mul_ne_zero (mul_ne_zero (Real.sqrt_ne_zero'.mpr (by norm_num)) hδne) hlogb.ne'
      have hs1 : Real.sin (ρ.im * Real.log b) = 0 := by
        have hmul := mul_eq_zero.mp h1
        rcases hmul with hL | hR
        · have := mul_eq_zero.mp hL
          rcases this with h2' | hsh'
          · norm_num at h2'
          · exact (hsh1 hsh').elim
        · exact hR
      have hs2 : Real.sin (Real.sqrt 2 * (ρ.im * Real.log b)) = 0 := by
        rw [← mul_assoc]
        have hmul := mul_eq_zero.mp h2
        rcases hmul with hL | hR
        · have := mul_eq_zero.mp hL
          rcases this with h2' | hsh'
          · norm_num at h2'
          · exact (hsh2 hsh').elim
        · exact hR
      exact sin_one_and_sqrt_two_ne_tc067_aux (mul_ne_zero hγ hlogb.ne') hs1 hs2
    · intro hre
      rw [him 1, him (Real.sqrt 2), hre]
      simp

/-- **Theorem 2 (`§3A` — Common-Sequence Taylor Factor `1 + 13^r`, Nearest-Branch Uniqueness
    for Any Base `b > 1`, and Linear Independence of Finite Grade Translates)**.

    Derivation summary:
    1. By `iteratedDeriv_const_mul`, for `ContDiff ℂ r G`, `iteratedDeriv r (fun X => G (s * X)) 0 = s^r * iteratedDeriv r G 0`,
       and for Base-13 `C(X) = G(X) + G(13 X)` we get `(1 + 13^r) * iteratedDeriv r G 0` with `1 + 13^r ≥ 2 > 0`.
    2. For ANY base `b > 1`, nonempty finite grade set `S` (`c_K ≠ 0` on `S`), and any sequence `a`
       with `∃ n ≥ 2, a n ≠ 0`, setting `K_max = max S` and `n_0 = min {n ≥ 2 : a n ≠ 0}`:
       every other active pair `(K, n) ≠ (K_max, n_0)` satisfies the strict modulus inequality
       `‖i n b^(-K)‖ > ‖i n_0 b^(-K_max)‖`, so `X_0 = i n_0 b^(-K_max)` is the UNIQUE nearest
       branch point with nonzero singular jump coefficient `c_{K_max} √(b^{K_max}) (a(n_0)/n_0) P(-1) ≠ 0`.
    3. For ANY base `b > 1` and `x_0 ∈ ℝ`, the grade characters `{K ↦ (x ↦ χ_{x,b}(K))}` are
       `LinearIndependent ℂ` on `Set.Ici x_0`, and consequently so are `{K ↦ (x ↦ χ_{x,b}(K) D(x))}`
       for any `D : ℝ → ℂ` that is eventually nonzero as `x → +∞` — including every nonzero
       polynomial-growth Dirichlet series `D_a(x) = ∑' n, a(n) n^(-x)`. -/
theorem sec3a_common_sequence_taylor_factor_nearest_branch_and_linear_independence_tc067 :
    (∀ (r : ℕ) (G : ℂ → ℂ) (s : ℂ), ContDiff ℂ r G →
      iteratedDeriv r (fun X : ℂ => G (s * X)) 0 = s ^ r * iteratedDeriv r G 0) ∧
    (∀ (r : ℕ) (G : ℂ → ℂ), ContDiff ℂ r G →
      iteratedDeriv r (fun X : ℂ => G X + G (13 * X)) 0 =
        (1 + (13 : ℂ) ^ r) * iteratedDeriv r G 0 ∧ (2 : ℝ) ≤ 1 + (13 : ℝ) ^ r) ∧
    (∀ (b : ℝ), 1 < b → ∀ (S : Finset ℝ) (hS : S.Nonempty) (c : ℝ → ℂ),
      (∀ K ∈ S, c K ≠ 0) → ∀ (a : ℕ → ℂ) (hne : ∃ n : ℕ, 2 ≤ n ∧ a n ≠ 0),
      let Kmax := S.max' hS
      let n₀ := Nat.find hne
      (∀ K ∈ S, ∀ n : ℕ, 2 ≤ n → a n ≠ 0 → (K ≠ Kmax ∨ n ≠ n₀) →
        ‖branchPointLocation b Kmax n₀‖ < ‖branchPointLocation b K n‖ ∧
        branchPointLocation b K n ≠ branchPointLocation b Kmax n₀) ∧
      c Kmax * ((Real.sqrt (b ^ Kmax) : ℝ) : ℂ) * (a n₀ / (n₀ : ℂ)) * page2KernelPoly (-1) ≠ 0) ∧
    (∀ (b : ℝ), 1 < b → ∀ (x₀ : ℝ),
      LinearIndependent ℂ (fun K : ℝ => fun x : Set.Ici x₀ => gradeCharacter b ((x.1 : ℝ) : ℂ) K)) ∧
    (∀ (b : ℝ), 1 < b → ∀ (x₀ : ℝ) (D : ℝ → ℂ), (∀ᶠ x in atTop, D x ≠ 0) →
      LinearIndependent ℂ
        (fun K : ℝ => fun x : Set.Ici x₀ => gradeCharacter b ((x.1 : ℝ) : ℂ) K * D x.1)) ∧
    (∀ (a : ℕ → ℂ) (C A : ℝ), 0 ≤ C → 0 ≤ A →
      (∀ n : ℕ, 2 ≤ n → ‖a n‖ ≤ C * (n : ℝ) ^ A) →
      a 0 = 0 ∧ a 1 = 0 →
      (∃ n : ℕ, 2 ≤ n ∧ a n ≠ 0) →
        ∀ᶠ x : ℝ in atTop, (∑' n : ℕ, a n * (n : ℂ) ^ (-(x : ℂ))) ≠ 0) := by
  refine ⟨?_, ?_, ?_, fun b hb x₀ => linearIndependent_exp_ray_tc067_aux hb x₀, ?_, ?_⟩
  · intro r G s hG
    have h := congr_fun (iteratedDeriv_const_mul hG s) 0
    simpa using h
  · intro r G hG
    have h13 : ContDiff ℂ r (fun X : ℂ => G (13 * X)) :=
      hG.comp (contDiff_const.mul contDiff_id)
    have hadd_all : ∀ k : ℕ, ∀ f₁ f₂ : ℂ → ℂ, ContDiff ℂ k f₁ → ContDiff ℂ k f₂ →
        ∀ x : ℂ, iteratedDeriv k (fun X => f₁ X + f₂ X) x =
          iteratedDeriv k f₁ x + iteratedDeriv k f₂ x := by
      intro k
      induction k with
      | zero => intro f₁ f₂ _ _ x; simp
      | succ k ih =>
          intro f₁ f₂ hf₁ hf₂ x
          rw [iteratedDeriv_succ', iteratedDeriv_succ', iteratedDeriv_succ']
          have hfd : deriv (fun X => f₁ X + f₂ X) = fun X => deriv f₁ X + deriv f₂ X := by
            funext y
            exact deriv_add ((contDiff_succ_iff_deriv.mp hf₁).1 y)
              ((contDiff_succ_iff_deriv.mp hf₂).1 y)
          rw [hfd]
          exact ih _ _ (contDiff_succ_iff_deriv.mp hf₁).2 (contDiff_succ_iff_deriv.mp hf₂).2 x
    have hadd := hadd_all r G (fun X : ℂ => G (13 * X)) hG h13 0
    have hmul := congr_fun (iteratedDeriv_const_mul hG (13 : ℂ)) 0
    simp only [mul_zero] at hmul
    refine ⟨?_, ?_⟩
    · rw [hadd, hmul]; ring
    · have h1le : (1 : ℝ) ≤ (13 : ℝ) ^ r := one_le_pow_of_one_le (by norm_num) r
      linarith
  · -- Nearest-branch strict inequality and nonzero jump coefficient.
    intro b hb S hS c hc a hne
    have hb0 : 0 < b := lt_trans zero_lt_one hb
    set Kmax := S.max' hS
    set n₀ := Nat.find hne
    have hKmax_mem : Kmax ∈ S := Finset.max'_mem S hS
    have hn₀_spec : 2 ≤ n₀ ∧ a n₀ ≠ 0 := Nat.find_spec hne
    have hn₀_pos : (0 : ℝ) < (n₀ : ℝ) := by exact_mod_cast (lt_of_lt_of_le (by norm_num) hn₀_spec.1)
    have hnorm_bp : ∀ K n, ‖branchPointLocation b K n‖ = (n : ℝ) * b ^ (-K) := by
      intro K n
      unfold branchPointLocation
      rw [norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_eq_abs,
        abs_of_nonneg (mul_nonneg (Nat.cast_nonneg n) (Real.rpow_nonneg hb0.le _))]
    refine ⟨?_, ?_⟩
    · intro K hK n hn han hne_pair
      have hKle : K ≤ Kmax := Finset.le_max' S K hK
      have hnle : n₀ ≤ n := Nat.find_min' hne ⟨hn, han⟩
      have hpow_le : b ^ (-Kmax) ≤ b ^ (-K) :=
        Real.rpow_le_rpow_of_exponent_le hb.le (neg_le_neg hKle)
      have hlt : (n₀ : ℝ) * b ^ (-Kmax) < (n : ℝ) * b ^ (-K) := by
        rcases hne_pair with hKne | hnne
        · have hKlt : K < Kmax := lt_of_le_of_ne hKle hKne
          have hpow_lt : b ^ (-Kmax) < b ^ (-K) :=
            Real.rpow_lt_rpow_of_exponent_lt hb (neg_lt_neg hKlt)
          calc
            (n₀ : ℝ) * b ^ (-Kmax) < (n₀ : ℝ) * b ^ (-K) :=
              mul_lt_mul_of_pos_left hpow_lt hn₀_pos
            _ ≤ (n : ℝ) * b ^ (-K) :=
              mul_le_mul_of_nonneg_right (by exact_mod_cast hnle) (Real.rpow_nonneg hb0.le _)
        · have hnlt : n₀ < n := lt_of_le_of_ne hnle (Ne.symm hnne)
          calc
            (n₀ : ℝ) * b ^ (-Kmax) ≤ (n₀ : ℝ) * b ^ (-K) :=
              mul_le_mul_of_nonneg_left hpow_le hn₀_pos.le
            _ < (n : ℝ) * b ^ (-K) :=
              mul_lt_mul_of_pos_right (by exact_mod_cast hnlt) (Real.rpow_pos_of_pos hb0 _)
      rw [hnorm_bp, hnorm_bp]
      refine ⟨hlt, ?_⟩
      intro heq
      have hneq := congr_arg norm heq
      rw [hnorm_bp, hnorm_bp] at hneq
      linarith
    · have hc_ne : c Kmax ≠ 0 := hc Kmax hKmax_mem
      have hsq_ne : ((Real.sqrt (b ^ Kmax) : ℝ) : ℂ) ≠ 0 :=
        Complex.ofReal_ne_zero.mpr (Real.sqrt_pos.mpr (Real.rpow_pos_of_pos hb0 Kmax)).ne'
      have ha_ne : a n₀ / (n₀ : ℂ) ≠ 0 :=
        div_ne_zero hn₀_spec.2 (Nat.cast_ne_zero.mpr (by omega))
      have hP_ne : page2KernelPoly (-1) ≠ 0 :=
        (page2_kernel_symmetry_branch_nonvanishing_monodromy_and_tail_bound_tc066r).2.1.2.1
      exact mul_ne_zero (mul_ne_zero (mul_ne_zero hc_ne hsq_ne) ha_ne) hP_ne
  · -- Linear independence of `χ_{x,b}(K) * D(x)` when `D` is eventually nonzero.
    intro b hb x₀ D hD
    obtain ⟨x₁, hx₁⟩ := Filter.eventually_atTop.mp hD
    set x₂ : ℝ := max x₀ x₁
    have hLI := linearIndependent_exp_ray_tc067_aux hb x₂
    rw [linearIndependent_iff'] at hLI ⊢
    intro S c hc
    apply hLI S c
    funext ⟨x, hx⟩
    have hx0 : x₀ ≤ x := le_trans (le_max_left x₀ x₁) hx
    have hx1 : x₁ ≤ x := le_trans (le_max_right x₀ x₁) hx
    have hDx : D x ≠ 0 := hx₁ x hx1
    have hfx := congr_fun hc ⟨x, hx0⟩
    have hfx' : ∑ K ∈ S, c K * (gradeCharacter b (x : ℂ) K * D x) = 0 := by
      simpa only [Finset.sum_apply, smul_eq_mul] using hfx
    have hfac : (∑ K ∈ S, c K * gradeCharacter b (x : ℂ) K) * D x = 0 := by
      rw [Finset.sum_mul]
      simpa only [mul_assoc] using hfx'
    have hsum0 : ∑ K ∈ S, c K * gradeCharacter b (x : ℂ) K = 0 :=
      (mul_eq_zero.mp hfac).resolve_right hDx
    simpa only [Finset.sum_apply, smul_eq_mul] using hsum0
  · -- Polynomial-growth nonzero Dirichlet series is eventually nonzero as `x → +∞`.
    intro a C A hC hA hbound h1 hne
    have htend := dirichlet_series_eventually_ne_zero_tc067_aux a C A hC hA hbound h1 hne
    have hn₀_spec : 2 ≤ Nat.find hne ∧ a (Nat.find hne) ≠ 0 := Nat.find_spec hne
    have hev := htend.eventually_ne hn₀_spec.2
    filter_upwards [hev] with x hx
    intro h0
    rw [h0, mul_zero] at hx
    exact hx rfl

/-- **Theorem 3 (`§3B` — Altered Euler Quotient Positivity, Sharp `N ≥ 17` Cutoff,
    Exact Weighted Divisor Identity, Inductive `A(n) > 0`, Multiplicativity, and
    Native Unit Failure at Modified Primes)**.

    Derivation summary:
    1. Whenever `2(N^(-2/5) + N^(-3/5)) ≤ ε ≤ 1` (`1 ≤ N`), every prime power `p^k` (`k ≥ 1`)
       has `a_{N,t}(p^k) > 0` and `|a_{N,t}(p^k) - Λ(p^k)| < ε Λ(p^k)`.
    2. Explicit threshold `N > (4/ε)^(5/2)` (`0 < ε ≤ 1`) implies `2(N^(-2/5) + N^(-3/5)) < ε`.
    3. Sharp unconditional threshold: for EVERY `N ≥ 17`, EVERY `t ∈ ℝ`, and EVERY prime power
       `p^k` (`k ≥ 1`), `a_{N,t}(p^k) > 0` (since `p > 17 ⇒ p ≥ 19` and
       `2(19^(-2/5) + 19^(-3/5)) < 1`).
    4. For ANY `a` with `a(1) = 0`, `A = weightedDivisorSeriesA a` satisfies `A(1) = 1` and
       `∑_{d | n} a(d) A(n / d) = A(n) log n` for ALL `n ≥ 1`, and is the UNIQUE such sequence.
    5. Whenever `a(1) = 0`, `a ≥ 0`, and `a(p) > 0` for all primes `p` (in particular for
       `a = alteredWeightA N t` with ANY `N ≥ 17, t ∈ ℝ`), strong induction proves `A(n) > 0`
       for ALL `n ≥ 1`, and prime-power support makes `A` multiplicative (`A(m n) = A(m) A(n)`
       for coprime `m, n ≥ 1`).
    6. Native `a = Λ` uniquely yields `A(n) = 1` for all `n ≥ 1`, whereas for `a = alteredWeightA N t`
       at any prime `p > N`, `A(p) = 1 - 2(p^(-2/5) + p^(-3/5)) cos(t log p) ≠ 1` whenever
       `cos(t log p) ≠ 0`. -/
theorem sec3b_altered_euler_quotient_positivity_weighted_divisor_identity_and_An_pos_tc067 :
    (∀ (N : ℕ) (t ε : ℝ), 1 ≤ N → 0 < ε → ε ≤ 1 →
      2 * ((N : ℝ) ^ (-(2 / 5 : ℝ)) + (N : ℝ) ^ (-(3 / 5 : ℝ))) ≤ ε →
      (∀ n : ℕ, 0 ≤ alteredWeightA N t n) ∧
      alteredWeightA N t 1 = 0 ∧
      (∀ p k : ℕ, p.Prime → 1 ≤ k →
        0 < alteredWeightA N t (p ^ k) ∧
        |alteredWeightA N t (p ^ k) - ArithmeticFunction.vonMangoldt (p ^ k)| <
          ε * ArithmeticFunction.vonMangoldt (p ^ k))) ∧
    (∀ (N : ℕ) (ε : ℝ), 0 < ε → ε ≤ 1 → (4 / ε) ^ (5 / 2 : ℝ) < (N : ℝ) →
      2 * ((N : ℝ) ^ (-(2 / 5 : ℝ)) + (N : ℝ) ^ (-(3 / 5 : ℝ))) < ε) ∧
    (∀ (N : ℕ) (t : ℝ), 17 ≤ N →
      (∀ n : ℕ, 0 ≤ alteredWeightA N t n) ∧
      alteredWeightA N t 1 = 0 ∧
      (∀ p k : ℕ, p.Prime → 1 ≤ k → 0 < alteredWeightA N t (p ^ k))) ∧
    (∀ (a : ℕ → ℝ), a 1 = 0 →
      weightedDivisorSeriesA a 1 = 1 ∧
      (∀ n : ℕ, 1 ≤ n →
        ∑ d ∈ n.divisors, a d * weightedDivisorSeriesA a (n / d) =
          weightedDivisorSeriesA a n * Real.log (n : ℝ)) ∧
      (∀ B : ℕ → ℝ, B 1 = 1 →
        (∀ n : ℕ, 1 ≤ n → ∑ d ∈ n.divisors, a d * B (n / d) = B n * Real.log (n : ℝ)) →
        ∀ n : ℕ, 1 ≤ n → B n = weightedDivisorSeriesA a n)) ∧
    (∀ (N : ℕ) (t : ℝ), 17 ≤ N →
      (∀ n : ℕ, 1 ≤ n → 0 < weightedDivisorSeriesA (alteredWeightA N t) n) ∧
      (∀ m n : ℕ, 1 ≤ m → 1 ≤ n → Nat.Coprime m n →
        weightedDivisorSeriesA (alteredWeightA N t) (m * n) =
          weightedDivisorSeriesA (alteredWeightA N t) m *
            weightedDivisorSeriesA (alteredWeightA N t) n)) ∧
    (∀ n : ℕ, 1 ≤ n → weightedDivisorSeriesA ArithmeticFunction.vonMangoldt n = 1) ∧
    (∀ (N : ℕ) (t : ℝ) (p : ℕ), p.Prime → N < p →
      weightedDivisorSeriesA (alteredWeightA N t) p =
        1 - 2 * ((p : ℝ) ^ (-(2 / 5 : ℝ)) + (p : ℝ) ^ (-(3 / 5 : ℝ))) *
          Real.cos (t * Real.log (p : ℝ))) := by
  have h_alt_supp : ∀ N t d, ¬IsPrimePow d → alteredWeightA N t d = 0 := by
    intro N t d hd
    unfold alteredWeightA
    have hlam : ArithmeticFunction.vonMangoldt d = 0 := by
      rw [ArithmeticFunction.vonMangoldt_apply]
      simp [hd]
    split_ifs <;> simp [hlam]
  have h_alt_one : ∀ N t, alteredWeightA N t 1 = 0 := by
    intro N t
    exact h_alt_supp N t 1 not_isPrimePow_one
  have h_alt_prime_pow_gt : ∀ (N : ℕ) (t : ℝ) (p k : ℕ), p.Prime → 1 ≤ k → N < p →
      alteredWeightA N t (p ^ k) =
        Real.log (p : ℝ) *
          (1 - 2 * (((p ^ k : ℕ) : ℝ) ^ (-(2 / 5 : ℝ)) + ((p ^ k : ℕ) : ℝ) ^ (-(3 / 5 : ℝ))) *
            Real.cos (t * Real.log ((p ^ k : ℕ) : ℝ))) := by
    intro N t p k hp hk hNp
    unfold alteredWeightA
    have hex : ∃ p' k' : ℕ, p'.Prime ∧ 1 ≤ k' ∧ N < p' ∧ p ^ k = p' ^ k' := ⟨p, k, hp, hk, hNp, rfl⟩
    simp only [hex, ↓reduceIte, ArithmeticFunction.vonMangoldt_apply_pow (by omega : k ≠ 0),
      ArithmeticFunction.vonMangoldt_apply_prime hp]
  have h_alt_prime_pow_le : ∀ (N : ℕ) (t : ℝ) (p k : ℕ), p.Prime → 1 ≤ k → p ≤ N →
      alteredWeightA N t (p ^ k) = Real.log (p : ℝ) := by
    intro N t p k hp hk hpN
    unfold alteredWeightA
    have hno : ¬ ∃ p' k' : ℕ, p'.Prime ∧ 1 ≤ k' ∧ N < p' ∧ p ^ k = p' ^ k' := by
      rintro ⟨p', k', hp', _hk', hNp', heq⟩
      have hp_dvd : p ∣ p' ^ k' := heq ▸ dvd_pow_self p (by omega)
      have hp_eq : p = p' := (Nat.prime_dvd_prime_iff_eq hp hp').mp (hp.dvd_of_dvd_pow hp_dvd)
      omega
    simp only [hno, ↓reduceIte, ArithmeticFunction.vonMangoldt_apply_pow (by omega : k ≠ 0),
      ArithmeticFunction.vonMangoldt_apply_prime hp]
  have h_17_props : ∀ (N : ℕ) (t : ℝ), 17 ≤ N →
      (∀ n : ℕ, 0 ≤ alteredWeightA N t n) ∧
      alteredWeightA N t 1 = 0 ∧
      (∀ p k : ℕ, p.Prime → 1 ≤ k → 0 < alteredWeightA N t (p ^ k)) := by
    intro N t hN
    have hp_pos : ∀ p k : ℕ, p.Prime → 1 ≤ k → 0 < alteredWeightA N t (p ^ k) := by
      intro p k hp hk
      have hlogp : 0 < Real.log (p : ℝ) := Real.log_pos (by exact_mod_cast hp.one_lt)
      by_cases hNp : N < p
      · rw [h_alt_prime_pow_gt N t p k hp hk hNp]
        have hp19 : 19 ≤ p := by
          have hp18 : 18 ≤ p := by omega
          by_contra hlt
          have hp18eq : p = 18 := by omega
          subst hp18eq
          exact (by decide : ¬ Nat.Prime 18) hp
        have hpk_ge19 : (19 : ℝ) ≤ ((p ^ k : ℕ) : ℝ) := by
          have h1 : p ≤ p ^ k := Nat.le_self_pow (by omega) p
          exact_mod_cast (le_trans hp19 h1)
        have hterm1 : ((p ^ k : ℕ) : ℝ) ^ (-(2 / 5 : ℝ)) ≤ (19 : ℝ) ^ (-(2 / 5 : ℝ)) :=
          Real.rpow_le_rpow_of_nonpos (by norm_num) hpk_ge19 (by norm_num)
        have hterm2 : ((p ^ k : ℕ) : ℝ) ^ (-(3 / 5 : ℝ)) ≤ (19 : ℝ) ^ (-(3 / 5 : ℝ)) :=
          Real.rpow_le_rpow_of_nonpos (by norm_num) hpk_ge19 (by norm_num)
        have hcos := Real.cos_le_one (t * Real.log ((p ^ k : ℕ) : ℝ))
        have h2nn : 0 ≤ 2 * (((p ^ k : ℕ) : ℝ) ^ (-(2 / 5 : ℝ)) +
            ((p ^ k : ℕ) : ℝ) ^ (-(3 / 5 : ℝ))) := by positivity
        have hmul_le : 2 * (((p ^ k : ℕ) : ℝ) ^ (-(2 / 5 : ℝ)) +
            ((p ^ k : ℕ) : ℝ) ^ (-(3 / 5 : ℝ))) *
            Real.cos (t * Real.log ((p ^ k : ℕ) : ℝ)) < 1 := by
          calc
            2 * (((p ^ k : ℕ) : ℝ) ^ (-(2 / 5 : ℝ)) + ((p ^ k : ℕ) : ℝ) ^ (-(3 / 5 : ℝ))) *
                Real.cos (t * Real.log ((p ^ k : ℕ) : ℝ))
                ≤ 2 * (((p ^ k : ℕ) : ℝ) ^ (-(2 / 5 : ℝ)) + ((p ^ k : ℕ) : ℝ) ^ (-(3 / 5 : ℝ))) * 1 :=
                  mul_le_mul_of_nonneg_left hcos h2nn
            _ ≤ 2 * ((19 : ℝ) ^ (-(2 / 5 : ℝ)) + (19 : ℝ) ^ (-(3 / 5 : ℝ))) := by linarith
            _ < 1 := altered_cutoff_19_lt_one_tc067_aux
        exact mul_pos hlogp (sub_pos.mpr hmul_le)
      · rw [h_alt_prime_pow_le N t p k hp hk (not_lt.mp hNp)]
        exact hlogp
    refine ⟨?_, h_alt_one N t, hp_pos⟩
    intro n
    by_cases hpp : IsPrimePow n
    · obtain ⟨p, k, hp_nat, hk_pos, rfl⟩ := hpp
      exact (hp_pos p k (Nat.prime_iff.mpr hp_nat) hk_pos).le
    · rw [h_alt_supp N t n hpp]
  refine ⟨?_, ?_, h_17_props, ?_, ?_, ?_, ?_⟩
  · -- General `2(N^(-2/5) + N^(-3/5)) ≤ ε ≤ 1` positivity and relative error.
    intro N t ε hN hε hε1 hcut
    have hp_res : ∀ p k : ℕ, p.Prime → 1 ≤ k →
        0 < alteredWeightA N t (p ^ k) ∧
        |alteredWeightA N t (p ^ k) - ArithmeticFunction.vonMangoldt (p ^ k)| <
          ε * ArithmeticFunction.vonMangoldt (p ^ k) := by
      intro p k hp hk
      have hlam : ArithmeticFunction.vonMangoldt (p ^ k) = Real.log (p : ℝ) := by
        rw [ArithmeticFunction.vonMangoldt_apply_pow (by omega : k ≠ 0),
          ArithmeticFunction.vonMangoldt_apply_prime hp]
      have hlogp : 0 < Real.log (p : ℝ) := Real.log_pos (by exact_mod_cast hp.one_lt)
      by_cases hNp : N < p
      · rw [h_alt_prime_pow_gt N t p k hp hk hNp, hlam]
        have hN_pos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast (lt_of_lt_of_le zero_lt_one hN)
        have hpk_gt : (N : ℝ) < ((p ^ k : ℕ) : ℝ) := by
          have h1 : p ≤ p ^ k := Nat.le_self_pow (by omega) p
          exact_mod_cast (lt_of_lt_of_le hNp h1)
        have h1 : ((p ^ k : ℕ) : ℝ) ^ (-(2 / 5 : ℝ)) < (N : ℝ) ^ (-(2 / 5 : ℝ)) :=
          Real.rpow_lt_rpow_of_neg hN_pos hpk_gt (by norm_num)
        have h2 : ((p ^ k : ℕ) : ℝ) ^ (-(3 / 5 : ℝ)) < (N : ℝ) ^ (-(3 / 5 : ℝ)) :=
          Real.rpow_lt_rpow_of_neg hN_pos hpk_gt (by norm_num)
        have hcos_abs : |Real.cos (t * Real.log ((p ^ k : ℕ) : ℝ))| ≤ 1 :=
          Real.abs_cos_le_one _
        have h2nn : 0 ≤ 2 * (((p ^ k : ℕ) : ℝ) ^ (-(2 / 5 : ℝ)) +
            ((p ^ k : ℕ) : ℝ) ^ (-(3 / 5 : ℝ))) := by positivity
        have herr_lt : |2 * (((p ^ k : ℕ) : ℝ) ^ (-(2 / 5 : ℝ)) +
            ((p ^ k : ℕ) : ℝ) ^ (-(3 / 5 : ℝ))) *
            Real.cos (t * Real.log ((p ^ k : ℕ) : ℝ))| < ε := by
          rw [abs_mul, abs_of_nonneg h2nn]
          calc
            2 * (((p ^ k : ℕ) : ℝ) ^ (-(2 / 5 : ℝ)) + ((p ^ k : ℕ) : ℝ) ^ (-(3 / 5 : ℝ))) *
                |Real.cos (t * Real.log ((p ^ k : ℕ) : ℝ))|
                ≤ 2 * (((p ^ k : ℕ) : ℝ) ^ (-(2 / 5 : ℝ)) + ((p ^ k : ℕ) : ℝ) ^ (-(3 / 5 : ℝ))) * 1 :=
                  mul_le_mul_of_nonneg_left hcos_abs h2nn
            _ < ε := by linarith
        refine ⟨?_, ?_⟩
        · have hle := (abs_lt.mp herr_lt).2
          exact mul_pos hlogp (by linarith)
        · have hdiff : Real.log (p : ℝ) *
              (1 - 2 * (((p ^ k : ℕ) : ℝ) ^ (-(2 / 5 : ℝ)) +
                ((p ^ k : ℕ) : ℝ) ^ (-(3 / 5 : ℝ))) *
                Real.cos (t * Real.log ((p ^ k : ℕ) : ℝ))) - Real.log (p : ℝ) =
              -(Real.log (p : ℝ) * (2 * (((p ^ k : ℕ) : ℝ) ^ (-(2 / 5 : ℝ)) +
                ((p ^ k : ℕ) : ℝ) ^ (-(3 / 5 : ℝ))) *
                Real.cos (t * Real.log ((p ^ k : ℕ) : ℝ)))) := by ring
          rw [hdiff, abs_neg, abs_mul, abs_of_pos hlogp, mul_comm ε]
          exact mul_lt_mul_of_pos_left herr_lt hlogp
      · rw [h_alt_prime_pow_le N t p k hp hk (not_lt.mp hNp), hlam, sub_self, abs_zero]
        exact ⟨hlogp, mul_pos hε hlogp⟩
    refine ⟨?_, h_alt_one N t, hp_res⟩
    intro n
    by_cases hpp : IsPrimePow n
    · obtain ⟨p, k, hp_nat, hk_pos, rfl⟩ := hpp
      exact (hp_res p k (Nat.prime_iff.mpr hp_nat) hk_pos).1.le
    · rw [h_alt_supp N t n hpp]
  · -- Explicit threshold `N > (4/ε)^(5/2) → 2(N^(-2/5) + N^(-3/5)) < ε`.
    intro N ε hε hε1 hNgt
    have h4ε_ge1 : (1 : ℝ) ≤ 4 / ε := by
      rw [one_le_div hε]; linarith
    have hpow_ge1 : (1 : ℝ) ≤ (4 / ε) ^ (5 / 2 : ℝ) :=
      Real.one_le_rpow h4ε_ge1 (by norm_num)
    have hN_gt1 : (1 : ℝ) < (N : ℝ) := lt_of_le_of_lt hpow_ge1 hNgt
    have hbase_pos : (0 : ℝ) < (4 / ε) ^ (5 / 2 : ℝ) := lt_of_lt_of_le zero_lt_one hpow_ge1
    have h25 : (N : ℝ) ^ (-(2 / 5 : ℝ)) < ε / 4 := by
      have hlt := Real.rpow_lt_rpow_of_neg hbase_pos hNgt (by norm_num : -(2 / 5 : ℝ) < 0)
      rw [← Real.rpow_mul (by positivity : (0 : ℝ) ≤ 4 / ε)] at hlt
      have hexp : (5 / 2 : ℝ) * -(2 / 5 : ℝ) = -1 := by norm_num
      rw [hexp, Real.rpow_neg_one, inv_div] at hlt
      exact hlt
    have h35 : (N : ℝ) ^ (-(3 / 5 : ℝ)) < (N : ℝ) ^ (-(2 / 5 : ℝ)) :=
      Real.rpow_lt_rpow_of_exponent_lt hN_gt1 (by norm_num)
    linarith
  · -- Weighted divisor identity & uniqueness.
    intro a ha1
    exact ⟨rfl, weightedDivisorSeriesA_identity_tc067_aux a ha1,
      fun B hB1 hBid => weightedDivisorSeriesA_unique_tc067_aux a B ha1 hB1 hBid⟩
  · -- Inductive positivity `A(n) > 0` and multiplicativity for `alteredWeightA N t` (`N ≥ 17`).
    intro N t hN
    obtain ⟨hnn, h1, hpp⟩ := h_17_props N t hN
    refine ⟨weightedDivisorSeriesA_pos_tc067_aux _ hnn (fun p hp => by simpa using hpp p 1 hp le_rfl),
      weightedDivisorSeriesA_mul_coprime_tc067_aux _ h1 (h_alt_supp N t)⟩
  · -- Native `a = Λ ⇒ A(n) = 1`.
    intro n hn
    have h := weightedDivisorSeriesA_unique_tc067_aux ArithmeticFunction.vonMangoldt (fun _ => 1)
      ArithmeticFunction.vonMangoldt_apply_one rfl
      (fun k _ => by simp [ArithmeticFunction.vonMangoldt_sum]) n hn
    exact h.symm
  · -- Modified prime witness `A(p) = 1 - 2(p^(-2/5) + p^(-3/5)) cos(t log p)` for `p > N`.
    intro N t p hp hNp
    have hid := weightedDivisorSeriesA_identity_tc067_aux (alteredWeightA N t) (h_alt_one N t) p hp.one_lt.le
    rw [hp.divisors, Finset.sum_pair hp.ne_one.symm, h_alt_one, zero_mul, zero_add,
      Nat.div_self hp.pos] at hid
    change alteredWeightA N t p * 1 =
      weightedDivisorSeriesA (alteredWeightA N t) p * Real.log (p : ℝ) at hid
    rw [mul_one] at hid
    have hval := h_alt_prime_pow_gt N t p 1 hp le_rfl hNp
    simp only [pow_one] at hval
    rw [hval, mul_comm (Real.log (p : ℝ))] at hid
    have hlog_ne : Real.log (p : ℝ) ≠ 0 := (Real.log_pos (by exact_mod_cast hp.one_lt)).ne'
    exact (mul_right_cancel₀ hlog_ne hid).symm

/-- **Theorem 4 (`§4A` — Separate Divisor Phase `w`, Moving Pole `z = ρ + h, w = λ h`,
    and Exact `k`-th Derivative Pole-Detection Order `k ≥ m_ρ`)**.

    Derivation summary:
    1. Genuine `iteratedDeriv k (fun w => -(m : ℂ) * (w - ρ)⁻¹) z = (-1)^(k+1) m k! ((z - ρ)^(k+1))⁻¹`.
    2. Genuine `iteratedDeriv m (fun w => (w - ρ)^m g(w)) ρ = m! g(ρ)`.
    3. For `ζ(z) = (z - ρ)^m g(z)` (`m ≥ 1, g(ρ) ≠ 0`) and `D(z) = -m(z - ρ)⁻¹ + h(z)`:
       - If `k < m`, `ζ(z) D^(k)(z)` equals `(-1)^(k+1) m k! g(z) (z - ρ)^(m - k - 1) + (z - ρ)^m g(z) h^(k)(z)`,
         which is removable/finite at `z = ρ` (limit `0` for `k < m - 1`, limit `(-1)^m ζ^(m)(ρ)` for `k = m - 1`).
       - If `k ≥ m`, `(z - ρ)^(k + 1 - m) ζ(z) D^(k)(z)` tends to `(-1)^(k+1) m k! g(ρ) ≠ 0`,
         proving a pole of exact order `k + 1 - m ≥ 1` iff `k ≥ m`.
       - At `k = m`, the exact simple-pole residue is `(-1)^(m+1) m m! g(ρ) = (-1)^(m+1) m ζ^(m)(ρ) ≠ 0`.
    4. Along `z = ρ + h, w = λ h` (`λ ≠ -1, h ≠ 0`),
       `ζ(ρ + h) D(ρ + (1 + λ) h) = (-m/(1+λ)) h^(m-1) g(ρ+h) + h^m g(ρ+h) h_reg`,
       yielding slope-dependent `-g(ρ)/(1 + λ)` for `m = 1`, `0` for `m ≥ 2`, and singular `λ = -1`. -/
theorem sec4a_separate_divisor_phase_moving_pole_and_kth_deriv_order_tc067 :
    (∀ (m k : ℕ) (ρ z : ℂ), z ≠ ρ →
      iteratedDeriv k (fun w : ℂ => -(m : ℂ) * (w - ρ)⁻¹) z =
        (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * ((z - ρ) ^ (k + 1))⁻¹) ∧
    (∀ (m : ℕ) (ρ : ℂ) (g : ℂ → ℂ), ContDiff ℂ m g →
      iteratedDeriv m (fun w : ℂ => (w - ρ) ^ m * g w) ρ = (m.factorial : ℂ) * g ρ) ∧
    (∀ (m k : ℕ) (ρ : ℂ) (g h : ℂ → ℂ), 1 ≤ m → ContDiff ℂ m g → ContDiff ℂ k h →
      g ρ ≠ 0 →
      let zetaFn := fun w : ℂ => (w - ρ) ^ m * g w
      let D := fun w : ℂ => -(m : ℂ) * (w - ρ)⁻¹ + h w
      (k < m →
        (∀ z : ℂ, z ≠ ρ →
          zetaFn z * iteratedDeriv k D z =
            (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g z * (z - ρ) ^ (m - k - 1) +
              (z - ρ) ^ m * g z * iteratedDeriv k h z) ∧
        (k = m - 1 →
          Tendsto (fun z : ℂ => zetaFn z * iteratedDeriv k D z) (nhdsWithin ρ {ρ}ᶜ)
            (nhds ((-1 : ℂ) ^ m * iteratedDeriv m zetaFn ρ)))) ∧
      (m ≤ k →
        Tendsto (fun z : ℂ => (z - ρ) ^ (k + 1 - m) * (zetaFn z * iteratedDeriv k D z))
          (nhdsWithin ρ {ρ}ᶜ)
          (nhds ((-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g ρ)) ∧
        (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g ρ ≠ 0) ∧
      (k = m →
        Tendsto (fun z : ℂ => (z - ρ) * (zetaFn z * iteratedDeriv m D z))
          (nhdsWithin ρ {ρ}ᶜ)
          (nhds ((-1 : ℂ) ^ (m + 1) * (m : ℂ) * iteratedDeriv m zetaFn ρ)) ∧
        (-1 : ℂ) ^ (m + 1) * (m : ℂ) * iteratedDeriv m zetaFn ρ ≠ 0)) ∧
    (∀ (m : ℕ) (ρ s lam gval rval : ℂ), 1 ≤ m → s ≠ 0 → lam ≠ -1 →
      ((ρ + s) - ρ) ^ m * gval * (-(m : ℂ) * ((ρ + s + lam * s) - ρ)⁻¹ + rval) =
        (-(m : ℂ) / (1 + lam)) * s ^ (m - 1) * gval + s ^ m * gval * rval) := by
  have hD_k : ∀ (m k : ℕ) (ρ z : ℂ), z ≠ ρ →
      iteratedDeriv k (fun w : ℂ => -(m : ℂ) * (w - ρ)⁻¹) z =
        (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * ((z - ρ) ^ (k + 1))⁻¹ := by
    intro m k ρ z hz
    have hcm : iteratedDeriv k (fun w : ℂ => -(m : ℂ) * (w - ρ)⁻¹) z =
        (-(m : ℂ)) * iteratedDeriv k (fun w : ℂ => (w - ρ)⁻¹) z := by
      clear hz
      induction k generalizing z with
      | zero => simp
      | succ k ih =>
          rw [iteratedDeriv_succ, iteratedDeriv_succ]
          have hfn : iteratedDeriv k (fun w : ℂ => -(m : ℂ) * (w - ρ)⁻¹) =
              fun w : ℂ => -(m : ℂ) * iteratedDeriv k (fun t : ℂ => (t - ρ)⁻¹) w := by
            funext w; exact ih w
          rw [hfn, deriv_const_mul_field]
    rw [hcm, iteratedDeriv_inv_sub_tc067_aux ρ k z hz]
    rw [pow_succ']
    ring
  have hD_split : ∀ (m k : ℕ) (ρ : ℂ) (h : ℂ → ℂ), ContDiff ℂ k h → ∀ z : ℂ, z ≠ ρ →
      iteratedDeriv k (fun w : ℂ => -(m : ℂ) * (w - ρ)⁻¹ + h w) z =
        (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * ((z - ρ) ^ (k + 1))⁻¹ +
          iteratedDeriv k h z := by
    intro m k ρ h
    induction k with
    | zero =>
        intro _ z _
        simp
    | succ k ih =>
        intro hh z hz
        rw [iteratedDeriv_succ, iteratedDeriv_succ]
        have hopen : IsOpen {w : ℂ | w ≠ ρ} := isOpen_ne
        have hhh : ContDiff ℂ k h := hh.of_le (by norm_cast; omega)
        have hEv : iteratedDeriv k (fun w : ℂ => -(m : ℂ) * (w - ρ)⁻¹ + h w) =ᶠ[nhds z]
            fun w : ℂ =>
              (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * ((w - ρ) ^ (k + 1))⁻¹ +
                iteratedDeriv k h w := by
          filter_upwards [hopen.mem_nhds hz] with w hw
          exact ih hhh w hw
        rw [hEv.deriv_eq]
        have h1 : HasDerivAt
            (fun w : ℂ => (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * ((w - ρ) ^ (k + 1))⁻¹)
            ((-1 : ℂ) ^ (k + 2) * (m : ℂ) * ((k + 1).factorial : ℂ) * ((z - ρ) ^ (k + 2))⁻¹) z := by
          have hsub : HasDerivAt (fun w : ℂ => w - ρ) 1 z := (hasDerivAt_id z).sub_const ρ
          have hpow : HasDerivAt (fun w : ℂ => (w - ρ) ^ (k + 1))
              (((k + 1 : ℕ) : ℂ) * (z - ρ) ^ k) z := by
            simpa using hsub.pow (k + 1)
          have hzpow : (z - ρ) ^ (k + 1) ≠ 0 := pow_ne_zero _ (sub_ne_zero.mpr hz)
          have hmul := (hpow.inv hzpow).const_mul ((-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ))
          convert hmul using 1
          have hzp : z - ρ ≠ 0 := sub_ne_zero.mpr hz
          rw [Nat.factorial_succ]
          push_cast
          field_simp [hzp]
          ring
        have h2_cd : ContDiff ℂ (1 : ℕ) (iteratedDeriv k h) := by
          have h_iter : ContDiff ℂ (k + 1 : ℕ) h := hh
          have : ∀ j : ℕ, ∀ f : ℂ → ℂ, ContDiff ℂ (j + 1 : ℕ) f → ContDiff ℂ (1 : ℕ) (iteratedDeriv j f) := by
            intro j
            induction j with
            | zero => intro f hf; simpa using hf
            | succ j ihj =>
                intro f hf
                rw [iteratedDeriv_succ']
                exact ihj (deriv f) (contDiff_succ_iff_deriv.mp hf).2
          exact this k h h_iter
        have h2 : HasDerivAt (iteratedDeriv k h) (deriv (iteratedDeriv k h) z) z :=
          ((contDiff_succ_iff_deriv.mp h2_cd).1 z).hasDerivAt
        exact (h1.add h2).deriv
  refine ⟨hD_k, fun m ρ g hg => iteratedDeriv_mul_pow_sub_at_zero_tc067_aux ρ m g hg, ?_, ?_⟩
  · intro m k ρ g h hm hg hh hgρ
    dsimp only
    set zetaFn := fun w : ℂ => (w - ρ) ^ m * g w
    set D := fun w : ℂ => -(m : ℂ) * (w - ρ)⁻¹ + h w
    have hζm : iteratedDeriv m zetaFn ρ = (m.factorial : ℂ) * g ρ :=
      iteratedDeriv_mul_pow_sub_at_zero_tc067_aux ρ m g hg
    have hg_cont : ContinuousAt g ρ := hg.continuous.continuousAt
    have hh_cont : ContinuousAt (iteratedDeriv k h) ρ :=
      (hh.continuous_iteratedDeriv k le_rfl).continuousAt
    have hm0 : (m : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    have hfac0 : (k.factorial : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero k)
    have hmfac0 : (m.factorial : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero m)
    refine ⟨?_, ?_, ?_⟩
    · intro hkm
      have hexact : ∀ z : ℂ, z ≠ ρ →
          zetaFn z * iteratedDeriv k D z =
            (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g z * (z - ρ) ^ (m - k - 1) +
              (z - ρ) ^ m * g z * iteratedDeriv k h z := by
        intro z hz
        rw [hD_split m k ρ h hh z hz]
        have hzp : z - ρ ≠ 0 := sub_ne_zero.mpr hz
        have hpow_ne : (z - ρ) ^ (k + 1) ≠ 0 := pow_ne_zero (k + 1) hzp
        have hexp : m = (k + 1) + (m - k - 1) := by omega
        have hpow_split : (z - ρ) ^ m = (z - ρ) ^ (k + 1) * (z - ρ) ^ (m - k - 1) := by
          rw [← pow_add, ← hexp]
        dsimp only [zetaFn]
        rw [mul_add]
        congr 1
        calc
          (z - ρ) ^ m * g z *
              ((-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * ((z - ρ) ^ (k + 1))⁻¹)
              = ((z - ρ) ^ (k + 1) * ((z - ρ) ^ (k + 1))⁻¹) *
                  ((-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g z * (z - ρ) ^ (m - k - 1)) := by
                rw [hpow_split]; ring
          _ = (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g z * (z - ρ) ^ (m - k - 1) := by
                rw [mul_inv_cancel hpow_ne, one_mul]
      refine ⟨hexact, ?_⟩
      intro hk_eq
      have hEv : (fun z : ℂ => zetaFn z * iteratedDeriv k D z) =ᶠ[nhdsWithin ρ {ρ}ᶜ]
          fun z : ℂ => (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g z +
            (z - ρ) ^ m * g z * iteratedDeriv k h z := by
        filter_upwards [self_mem_nhdsWithin] with z hz
        rw [hexact z hz, show m - k - 1 = 0 by omega, pow_zero, mul_one]
      have hlim : Tendsto
          (fun z : ℂ => (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g z +
            (z - ρ) ^ m * g z * iteratedDeriv k h z)
          (nhdsWithin ρ {ρ}ᶜ)
          (nhds ((-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g ρ +
            (ρ - ρ) ^ m * g ρ * iteratedDeriv k h ρ)) := by
        refine Tendsto.add ?_ ?_
        · exact (hg_cont.tendsto.mono_left nhdsWithin_le_nhds).const_mul _
        · have h1 : Tendsto (fun z : ℂ => (z - ρ) ^ m) (nhdsWithin ρ {ρ}ᶜ) (nhds ((ρ - ρ) ^ m)) :=
            (((continuous_id.sub continuous_const).pow m).continuousAt.tendsto).mono_left
              nhdsWithin_le_nhds
          exact (h1.mul (hg_cont.tendsto.mono_left nhdsWithin_le_nhds)).mul
            (hh_cont.tendsto.mono_left nhdsWithin_le_nhds)
      have hval : (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g ρ +
          (ρ - ρ) ^ m * g ρ * iteratedDeriv k h ρ = (-1 : ℂ) ^ m * iteratedDeriv m zetaFn ρ := by
        rw [sub_self, zero_pow (by omega : m ≠ 0), zero_mul, zero_mul, add_zero, hζm]
        have hkm1 : k + 1 = m := by omega
        have hfac : (m : ℂ) * (k.factorial : ℂ) = (m.factorial : ℂ) := by
          have : m = k + 1 := hkm1.symm
          rw [this, Nat.factorial_succ]
          push_cast; ring
        rw [hkm1]
        calc
          (-1 : ℂ) ^ m * (m : ℂ) * (k.factorial : ℂ) * g ρ
              = (-1 : ℂ) ^ m * ((m : ℂ) * (k.factorial : ℂ)) * g ρ := by ring
          _ = (-1 : ℂ) ^ m * ((m.factorial : ℂ) * g ρ) := by rw [hfac]; ring
      rw [hval] at hlim
      exact hlim.congr' hEv.symm
    · intro hmk
      have hEv : (fun z : ℂ => (z - ρ) ^ (k + 1 - m) * (zetaFn z * iteratedDeriv k D z)) =ᶠ[nhdsWithin ρ {ρ}ᶜ]
          fun z : ℂ => (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g z +
            (z - ρ) ^ (k + 1) * g z * iteratedDeriv k h z := by
        filter_upwards [self_mem_nhdsWithin] with z hz
        rw [hD_split m k ρ h hh z hz]
        have hzp : z - ρ ≠ 0 := sub_ne_zero.mpr hz
        have hpow_ne : (z - ρ) ^ (k + 1) ≠ 0 := pow_ne_zero (k + 1) hzp
        have hexp : (k + 1 - m) + m = k + 1 := by omega
        dsimp only [zetaFn]
        calc
          (z - ρ) ^ (k + 1 - m) * ((z - ρ) ^ m * g z *
              ((-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * ((z - ρ) ^ (k + 1))⁻¹ +
                iteratedDeriv k h z))
              = ((z - ρ) ^ (k + 1 - m) * (z - ρ) ^ m) * g z *
                  ((-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * ((z - ρ) ^ (k + 1))⁻¹) +
                ((z - ρ) ^ (k + 1 - m) * (z - ρ) ^ m) * g z * iteratedDeriv k h z := by ring
          _ = ((z - ρ) ^ (k + 1) * ((z - ρ) ^ (k + 1))⁻¹) *
                  ((-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g z) +
                (z - ρ) ^ (k + 1) * g z * iteratedDeriv k h z := by
                rw [← pow_add, hexp]; ring
          _ = (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g z +
                (z - ρ) ^ (k + 1) * g z * iteratedDeriv k h z := by
                rw [mul_inv_cancel hpow_ne, one_mul]
      have hlim : Tendsto
          (fun z : ℂ => (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g z +
            (z - ρ) ^ (k + 1) * g z * iteratedDeriv k h z)
          (nhdsWithin ρ {ρ}ᶜ)
          (nhds ((-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g ρ +
            (ρ - ρ) ^ (k + 1) * g ρ * iteratedDeriv k h ρ)) := by
        refine Tendsto.add ?_ ?_
        · exact (hg_cont.tendsto.mono_left nhdsWithin_le_nhds).const_mul _
        · have h1 : Tendsto (fun z : ℂ => (z - ρ) ^ (k + 1)) (nhdsWithin ρ {ρ}ᶜ)
              (nhds ((ρ - ρ) ^ (k + 1))) :=
            (((continuous_id.sub continuous_const).pow (k + 1)).continuousAt.tendsto).mono_left
              nhdsWithin_le_nhds
          exact (h1.mul (hg_cont.tendsto.mono_left nhdsWithin_le_nhds)).mul
            (hh_cont.tendsto.mono_left nhdsWithin_le_nhds)
      have hval : (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g ρ +
          (ρ - ρ) ^ (k + 1) * g ρ * iteratedDeriv k h ρ =
          (-1 : ℂ) ^ (k + 1) * (m : ℂ) * (k.factorial : ℂ) * g ρ := by
        simp
      rw [hval] at hlim
      refine ⟨hlim.congr' hEv.symm, ?_⟩
      exact mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero _ (by norm_num)) hm0) hfac0) hgρ
    · intro hkeq
      subst k
      have hEv : (fun z : ℂ => (z - ρ) * (zetaFn z * iteratedDeriv m D z)) =ᶠ[nhdsWithin ρ {ρ}ᶜ]
          fun z : ℂ => (-1 : ℂ) ^ (m + 1) * (m : ℂ) * (m.factorial : ℂ) * g z +
            (z - ρ) ^ (m + 1) * g z * iteratedDeriv m h z := by
        filter_upwards [self_mem_nhdsWithin] with z hz
        rw [hD_split m m ρ h hh z hz]
        have hzp : z - ρ ≠ 0 := sub_ne_zero.mpr hz
        have hpow_ne : (z - ρ) ^ (m + 1) ≠ 0 := pow_ne_zero (m + 1) hzp
        dsimp only [zetaFn]
        calc
          (z - ρ) * ((z - ρ) ^ m * g z *
              ((-1 : ℂ) ^ (m + 1) * (m : ℂ) * (m.factorial : ℂ) * ((z - ρ) ^ (m + 1))⁻¹ +
                iteratedDeriv m h z))
              = ((z - ρ) ^ (m + 1) * ((z - ρ) ^ (m + 1))⁻¹) *
                  ((-1 : ℂ) ^ (m + 1) * (m : ℂ) * (m.factorial : ℂ) * g z) +
                (z - ρ) ^ (m + 1) * g z * iteratedDeriv m h z := by rw [pow_succ']; ring
          _ = (-1 : ℂ) ^ (m + 1) * (m : ℂ) * (m.factorial : ℂ) * g z +
                (z - ρ) ^ (m + 1) * g z * iteratedDeriv m h z := by
                rw [mul_inv_cancel hpow_ne, one_mul]
      have hlim : Tendsto
          (fun z : ℂ => (-1 : ℂ) ^ (m + 1) * (m : ℂ) * (m.factorial : ℂ) * g z +
            (z - ρ) ^ (m + 1) * g z * iteratedDeriv m h z)
          (nhdsWithin ρ {ρ}ᶜ)
          (nhds ((-1 : ℂ) ^ (m + 1) * (m : ℂ) * iteratedDeriv m zetaFn ρ)) := by
        have h1 : Tendsto
            (fun z : ℂ => (-1 : ℂ) ^ (m + 1) * (m : ℂ) * (m.factorial : ℂ) * g z +
              (z - ρ) ^ (m + 1) * g z * iteratedDeriv m h z)
            (nhdsWithin ρ {ρ}ᶜ)
            (nhds ((-1 : ℂ) ^ (m + 1) * (m : ℂ) * (m.factorial : ℂ) * g ρ +
              (ρ - ρ) ^ (m + 1) * g ρ * iteratedDeriv m h ρ)) := by
          refine Tendsto.add ?_ ?_
          · exact (hg_cont.tendsto.mono_left nhdsWithin_le_nhds).const_mul _
          · have hp1 : Tendsto (fun z : ℂ => (z - ρ) ^ (m + 1)) (nhdsWithin ρ {ρ}ᶜ)
                (nhds ((ρ - ρ) ^ (m + 1))) :=
              (((continuous_id.sub continuous_const).pow (m + 1)).continuousAt.tendsto).mono_left
                nhdsWithin_le_nhds
            exact (hp1.mul (hg_cont.tendsto.mono_left nhdsWithin_le_nhds)).mul
              (hh_cont.tendsto.mono_left nhdsWithin_le_nhds)
        have hval : (-1 : ℂ) ^ (m + 1) * (m : ℂ) * (m.factorial : ℂ) * g ρ +
            (ρ - ρ) ^ (m + 1) * g ρ * iteratedDeriv m h ρ =
            (-1 : ℂ) ^ (m + 1) * (m : ℂ) * iteratedDeriv m zetaFn ρ := by
          rw [sub_self, zero_pow (Nat.succ_ne_zero m), zero_mul, zero_mul, add_zero, hζm]
          ring
        rw [hval] at h1
        exact h1
      refine ⟨hlim.congr' hEv.symm, ?_⟩
      rw [hζm]
      exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ (by norm_num)) hm0)
        (mul_ne_zero hmfac0 hgρ)
  · -- Moving-pole specialization `z = ρ + s, w = lam * s`.
    intro m ρ s lam gval rval hm hs hlam
    have h1lam : 1 + lam ≠ 0 := by
      intro h; apply hlam; linear_combination h
    have hsimp1 : (ρ + s) - ρ = s := by ring
    have hsimp2 : (ρ + s + lam * s) - ρ = (1 + lam) * s := by ring
    have hexp : s ^ m = s ^ (m - 1) * s := by
      conv_lhs => rw [show m = (m - 1) + 1 by omega, pow_succ]
    rw [hsimp1, hsimp2, mul_add]
    congr 1
    rw [hexp]
    field_simp [hs, h1lam]
    ring

/-- **Theorem 5 (`§4B` — Exact Finite Divisor-Pair Identity, Möbius Inversion,
    Native `Λ` Bounds, Non-Uniform `u → 0` Coalescing, and `E_u` Prime-Power Algebra)**.

    Derivation summary:
    1. For ANY weight `w : ℕ → ℝ`, `u ∈ ℝ`, and `n ≥ 1`, exact fiberwise grouping by
       `m = lcm(d, e)` proves `∑_{m | n} c_u^{(w)}(m) = V_n^{(w)}(u)` and exact finite Möbius
       inversion proves `c_u^{(w)}(n) = ∑_{m | n} μ(n/m) V_m^{(w)}(u)`.
    2. Whenever `w ≥ 0`, `c_u^{(w)}(n) ≥ 0` for all `n` (since `1 - cos θ ≥ 0`); at `u = 0`,
       `c_0^{(w)}(n) = 0`.
    3. For native `w = Λ`: `V_n(u) = (log n)^2 - ‖S_n(u)‖^2`, `0 ≤ c_u(n) ≤ V_n(u) ≤ (log n)^2 ≤ 2 (log n)^2`,
       and `c_u(1) = c_u(p) = 0` for every prime `p`.
    4. Exact non-uniform `u → 0` coalescing rational identity:
       `m^2 / Δ^2 + (m^2 / (2 i u)) ((Δ + i u)⁻¹ - (Δ - i u)⁻¹) = m^2 u^2 / (Δ^2 (Δ^2 + u^2))`.
    5. Exact `HasSum` closed form for `E_{u,p}(z)` on `Re(z) > 0`, exact `4 sin^2((u/2) log p)`
       bridge, exact leading `X^2, X^3` expansion, uniform prime majorant on `Re(z) > 1/2`, and
       unconditional `Summable` of `‖E_{u,p}(z)‖` over all primes for ALL `Re(z) > 1/2`. -/
theorem sec4b_exact_finite_divisor_pair_identity_and_Eu_prime_algebra_tc067 :
    (∀ (w : ℕ → ℝ) (u : ℝ) (n : ℕ), 1 ≤ n →
      (∑ m ∈ n.divisors, pairWeightC w u m = phaseDefectV w u n) ∧
      (pairWeightC w u n =
        ∑ m ∈ n.divisors, (ArithmeticFunction.moebius (n / m) : ℝ) * phaseDefectV w u m)) ∧
    (∀ (w : ℕ → ℝ) (u : ℝ), (∀ d : ℕ, 0 ≤ w d) → ∀ n : ℕ, 0 ≤ pairWeightC w u n) ∧
    (∀ (w : ℕ → ℝ) (n : ℕ), pairWeightC w 0 n = 0) ∧
    (∀ (u : ℝ) (n : ℕ), 1 ≤ n →
      phaseDefectV ArithmeticFunction.vonMangoldt u n =
        (Real.log (n : ℝ)) ^ 2 - ‖divisorPhaseSumS ArithmeticFunction.vonMangoldt u n‖ ^ 2 ∧
      0 ≤ pairWeightC ArithmeticFunction.vonMangoldt u n ∧
      pairWeightC ArithmeticFunction.vonMangoldt u n ≤
        phaseDefectV ArithmeticFunction.vonMangoldt u n ∧
      phaseDefectV ArithmeticFunction.vonMangoldt u n ≤ (Real.log (n : ℝ)) ^ 2 ∧
      pairWeightC ArithmeticFunction.vonMangoldt u n ≤ 2 * (Real.log (n : ℝ)) ^ 2) ∧
    (∀ (u : ℝ), pairWeightC ArithmeticFunction.vonMangoldt u 1 = 0 ∧
      ∀ p : ℕ, p.Prime → pairWeightC ArithmeticFunction.vonMangoldt u p = 0) ∧
    (∀ (m Δ u : ℂ), Δ ≠ 0 → u ≠ 0 → Δ + Complex.I * u ≠ 0 → Δ - Complex.I * u ≠ 0 →
      m ^ 2 / Δ ^ 2 + (m ^ 2 / (2 * Complex.I * u)) * ((Δ + Complex.I * u)⁻¹ - (Δ - Complex.I * u)⁻¹) =
        m ^ 2 * u ^ 2 / (Δ ^ 2 * (Δ ^ 2 + u ^ 2))) ∧
    (∀ (u : ℝ) (p : ℕ) (z : ℂ), p.Prime → 0 < z.re →
      HasSum
        (fun k : ℕ =>
          2 * ((Real.log (p : ℝ) : ℝ) : ℂ) ^ 2 *
            ((1 - Real.cos (u * ((k + 1 : ℕ) : ℝ) * Real.log (p : ℝ)) : ℝ) : ℂ) *
            ((p : ℂ) ^ (-((k + 2 : ℕ) : ℂ) * z) / (1 - (p : ℂ) ^ (-(2 : ℂ) * z))))
        (lcmProductCorrectionPrimeE u p z) ∧
      2 * (1 - Real.cos (u * Real.log (p : ℝ))) =
        4 * (Real.sin (u / 2 * Real.log (p : ℝ))) ^ 2) ∧
    (∀ (X c : ℂ), 1 - X ≠ 0 → 1 - 2 * c * X + X ^ 2 ≠ 0 →
      2 * (1 - c) * X ^ 2 / ((1 - X) ^ 2 * (1 - 2 * c * X + X ^ 2)) -
        2 * (1 - c) * X ^ 2 - 4 * (1 - c) * (1 + c) * X ^ 3 =
        2 * (1 - c) * X ^ 4 *
          ((2 + 4 * c + 4 * c ^ 2) - 2 * (1 + c) * (1 + 4 * c) * X +
            (4 * (1 + c) ^ 2 - 1) * X ^ 2 - 2 * (1 + c) * X ^ 3) /
          ((1 - X) ^ 2 * (1 - 2 * c * X + X ^ 2))) ∧
    (∀ (u : ℝ) (z : ℂ), 1 / 2 < z.re →
      (∀ p : ℕ, p.Prime →
        ‖lcmProductCorrectionPrimeE u p z‖ ≤
          (4 / (1 - (2 : ℝ) ^ (-z.re)) ^ 4) * ((Real.log (p : ℝ)) ^ 2 * (p : ℝ) ^ (-(2 * z.re)))) ∧
      Summable (fun n : ℕ => if n.Prime then ‖lcmProductCorrectionPrimeE u n z‖ else 0)) := by
  have h_nn : ∀ (w : ℕ → ℝ) (u : ℝ), (∀ d : ℕ, 0 ≤ w d) → ∀ n : ℕ, 0 ≤ pairWeightC w u n := by
    intro w u hw n
    unfold pairWeightC
    refine Finset.sum_nonneg ?_
    intro pq _
    exact mul_nonneg (mul_nonneg (hw pq.1) (hw pq.2)) (sub_nonneg.mpr (Real.cos_le_one _))
  refine ⟨fun w u n hn =>
      ⟨sum_divisors_pairWeightC_eq_phaseDefectV_tc067_aux w u hn,
        pairWeightC_mobius_inversion_tc067_aux w u hn⟩,
    h_nn, ?_, ?_, ?_, ?_, ?_, ?_, fun u z hz => summable_lcmProductCorrectionPrimeE_tc067_aux u hz⟩
  · intro w n
    unfold pairWeightC
    refine Finset.sum_eq_zero ?_
    intro pq _
    simp
  · intro u n hn
    have hV : phaseDefectV ArithmeticFunction.vonMangoldt u n =
        (Real.log (n : ℝ)) ^ 2 - ‖divisorPhaseSumS ArithmeticFunction.vonMangoldt u n‖ ^ 2 := by
      unfold phaseDefectV
      rw [ArithmeticFunction.vonMangoldt_sum]
    have hc_nn : 0 ≤ pairWeightC ArithmeticFunction.vonMangoldt u n :=
      h_nn _ u (fun d => ArithmeticFunction.vonMangoldt_nonneg) n
    have hc_le_V : pairWeightC ArithmeticFunction.vonMangoldt u n ≤
        phaseDefectV ArithmeticFunction.vonMangoldt u n := by
      rw [← sum_divisors_pairWeightC_eq_phaseDefectV_tc067_aux ArithmeticFunction.vonMangoldt u hn]
      exact Finset.single_le_sum
        (fun m _ => h_nn ArithmeticFunction.vonMangoldt u
          (fun _ => ArithmeticFunction.vonMangoldt_nonneg) m)
        (Nat.mem_divisors_self n (by omega))
    have hV_le : phaseDefectV ArithmeticFunction.vonMangoldt u n ≤ (Real.log (n : ℝ)) ^ 2 := by
      rw [hV]; linarith [sq_nonneg ‖divisorPhaseSumS ArithmeticFunction.vonMangoldt u n‖]
    exact ⟨hV, hc_nn, hc_le_V, hV_le, by linarith [sq_nonneg (Real.log (n : ℝ))]⟩
  · intro u
    refine ⟨?_, ?_⟩
    · unfold pairWeightC
      refine Finset.sum_eq_zero ?_
      intro pq hpq
      have h1 : pq.1 ∈ (1 : ℕ).divisors := (Finset.mem_product.mp (Finset.mem_filter.mp hpq).1).1
      rw [Nat.divisors_one, Finset.mem_singleton] at h1
      simp [h1, ArithmeticFunction.vonMangoldt_apply_one]
    · intro p hp
      unfold pairWeightC
      refine Finset.sum_eq_zero ?_
      intro pq hpq
      have h1 := (Finset.mem_product.mp (Finset.mem_filter.mp hpq).1).1
      have h2 := (Finset.mem_product.mp (Finset.mem_filter.mp hpq).1).2
      rw [hp.divisors, Finset.mem_insert, Finset.mem_singleton] at h1 h2
      rcases h1 with h1 | h1
      · rw [h1, ArithmeticFunction.vonMangoldt_apply_one]; simp
      · rcases h2 with h2 | h2
        · rw [h2, ArithmeticFunction.vonMangoldt_apply_one]; simp
        · have hp_ne : (p : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hp.ne_zero
          rw [h1, h2, div_self hp_ne, Real.log_one, mul_zero, Real.cos_zero, sub_self, mul_zero]
  · intro m Δ u hΔ hu h1 h2
    have hsum : Δ ^ 2 + u ^ 2 = (Δ + Complex.I * u) * (Δ - Complex.I * u) := by
      calc
        Δ ^ 2 + u ^ 2 = Δ ^ 2 - (Complex.I * u) ^ 2 := by rw [mul_pow, Complex.I_sq]; ring
        _ = (Δ + Complex.I * u) * (Δ - Complex.I * u) := by ring
    have h2Iu : (2 : ℂ) * Complex.I * u ≠ 0 :=
      mul_ne_zero (mul_ne_zero (by norm_num) Complex.I_ne_zero) hu
    have hdiff : (Δ + Complex.I * u)⁻¹ - (Δ - Complex.I * u)⁻¹ =
        -(2 * Complex.I * u) / ((Δ + Complex.I * u) * (Δ - Complex.I * u)) := by
      field_simp [h1, h2]
      ring
    rw [hsum, hdiff]
    field_simp [hΔ, h1, h2, h2Iu]
    rw [← hsum]
    ring
  · intro u p z hp hz
    refine ⟨hasSum_lcmProductCorrectionPrimeE_tc067_aux u hp hz, ?_⟩
    have h2 : u * Real.log (p : ℝ) = 2 * (u / 2 * Real.log (p : ℝ)) := by ring
    rw [h2, Real.cos_two_mul']
    linarith [Real.sin_sq_add_cos_sq (u / 2 * Real.log (p : ℝ))]
  · intro X c h1 h2
    field_simp [h1, h2]
    ring

/-- **Theorem 6 (`§4C` — Finite PSD of `H_{K,J,R}(X)`, Derivative Conjugation `M_{P*}'`,
    Mellin Diagonal Scaling `K_{K,K}(z) = u_K^z K_{0,0}(z)`, Complex-Pole Non-Hermitianity
    Obstruction, and Altered Control Version 1 Positivity vs Version 2 Negative Witness)**.

    Derivation summary:
    1. For ANY nonnegative weights `w ≥ 0`, `∑_{K, J ∈ S} star(v_K) H_{K,J,R}(X) v_J` equals the
       explicit real sum of squares `∑_{n=2}^R (w(n)/n) ‖∑_{K ∈ S} star(v_K) (T_K f)(X/n)‖^2 ≥ 0`.
    2. Genuine complex `deriv` of `gradePolySymbol b · P` satisfies
       `deriv (fun z => M_{P^*}(z)) ρ = -star (deriv (fun z => M_P(z)) ρ#)`.
    3. For any real `f` and `b > 0`, `productMellinKernelK b f K J z` is complex-symmetric
       (`K_{K,J}(z) = K_{J,K}(z)`), obeys `K_{K,J}(z) = (b^K)^z K_{0, J-K}(z)`, and on the
       diagonal scales as **`K_{K,K}(z) = (b^K)^z K_{0,0}(z)`** (exponent `z`, NOT `z - 1/2`!).
    4. Unconditional complex-pole non-Hermitianity obstruction: for EVERY base `b > 1`, EVERY
       non-real zero `Im(ρ) ≠ 0` (including EVERY critical zero `ρ = 1/2 + i γ`), and EVERY `f`
       with `K_{0,0}(ρ) ≠ 0`, `K_{0,0}(ρ), K_{1,1}(ρ), K_{√2,√2}(ρ)` CANNOT all be real!
    5. Altered control separation (`N ≥ 17`):
       - Version 1 (`c_u^{(a)}`): `c_u^{(a)}(n) ≥ 0` for all `n, t, u`, and `H^{(a)}_{K,J,R}(X)`
         is Hermitian PSD identically.
       - Version 2 (`V_n^{mix}`): at EVERY prime `p > N` with `cos(t log p) < 0` and EVERY `u ∈ ℝ`,
         `V_p^{mix}(u) = (log p)^2 - a(p)^2 < 0`; moreover, for EVERY `N ≥ 17`, an explicit pair
         `(p, t)` with `p > N` prime and `t = (τ / 2) / log p` witnesses `V_p^{mix}(u) < 0` for all `u`. -/
theorem sec4c_finite_PSD_mellin_diagonal_scaling_nonhermitianity_and_altered_control_tc067 :
    (∀ (b : ℝ) (w : ℕ → ℝ) (f : ℝ → ℂ) (R : ℕ) (S : Finset ℝ) (v : ℝ → ℂ) (X : ℝ),
      (∀ n : ℕ, 0 ≤ w n) →
      (∑ K ∈ S, ∑ J ∈ S, star (v K) * finiteQuadraticGramH b w f R K J X * v J) =
        (((∑ n ∈ Finset.Icc 2 R,
            (w n / (n : ℝ)) * ‖∑ K ∈ S, star (v K) * centeredGradeOp b K f (X / (n : ℝ))‖ ^ 2) : ℝ) : ℂ) ∧
      0 ≤ (∑ K ∈ S, ∑ J ∈ S, star (v K) * finiteQuadraticGramH b w f R K J X * v J).re ∧
      (∑ K ∈ S, ∑ J ∈ S, star (v K) * finiteQuadraticGramH b w f R K J X * v J).im = 0) ∧
    (∀ (b : ℝ), 0 < b → ∀ (ρ : ℂ) (P : ℝ →₀ ℂ),
      deriv (fun z : ℂ => gradePolySymbol b z (gradePolyRev P)) ρ =
        -star (deriv (fun z : ℂ => gradePolySymbol b z P) (zeroPartnerSharp ρ))) ∧
    (∀ (b : ℝ), 0 < b → ∀ (f : ℝ → ℝ) (K J : ℝ) (z : ℂ),
      productMellinKernelK b f K J z = productMellinKernelK b f J K z ∧
      productMellinKernelK b f K J z =
        (((b ^ K : ℝ) : ℂ) ^ z) * productMellinKernelK b f 0 (J - K) z ∧
      productMellinKernelK b f K K z =
        (((b ^ K : ℝ) : ℂ) ^ z) * productMellinKernelK b f 0 0 z) ∧
    (∀ (b : ℝ), 1 < b → ∀ (f : ℝ → ℝ) (ρ : ℂ),
      ρ.im ≠ 0 → productMellinKernelK b f 0 0 ρ ≠ 0 →
      ¬ ((productMellinKernelK b f 0 0 ρ).im = 0 ∧
         (productMellinKernelK b f 1 1 ρ).im = 0 ∧
         (productMellinKernelK b f (Real.sqrt 2) (Real.sqrt 2) ρ).im = 0)) ∧
    (∀ (N : ℕ) (t u : ℝ), 17 ≤ N →
      (∀ n : ℕ, 0 ≤ pairWeightC (alteredWeightA N t) u n) ∧
      (∀ (b : ℝ) (f : ℝ → ℂ) (R : ℕ) (S : Finset ℝ) (v : ℝ → ℂ) (X : ℝ),
        0 ≤ (∑ K ∈ S, ∑ J ∈ S,
          star (v K) * finiteQuadraticGramH b (pairWeightC (alteredWeightA N t) u) f R K J X * v J).re ∧
        (∑ K ∈ S, ∑ J ∈ S,
          star (v K) * finiteQuadraticGramH b (pairWeightC (alteredWeightA N t) u) f R K J X * v J).im = 0)) ∧
    (∀ (N : ℕ) (t u : ℝ) (p : ℕ), 17 ≤ N → p.Prime → N < p →
      Real.cos (t * Real.log (p : ℝ)) < 0 →
      mixedNativeSquareV (alteredWeightA N t) u p < 0) ∧
    (∀ (N : ℕ), 17 ≤ N →
      ∃ p : ℕ, ∃ t : ℝ, p.Prime ∧ N < p ∧
        ∀ u : ℝ, mixedNativeSquareV (alteredWeightA N t) u p < 0) := by
  have hPSD : ∀ (b : ℝ) (w : ℕ → ℝ) (f : ℝ → ℂ) (R : ℕ) (S : Finset ℝ) (v : ℝ → ℂ) (X : ℝ),
      (∀ n : ℕ, 0 ≤ w n) →
      (∑ K ∈ S, ∑ J ∈ S, star (v K) * finiteQuadraticGramH b w f R K J X * v J) =
        (((∑ n ∈ Finset.Icc 2 R,
            (w n / (n : ℝ)) * ‖∑ K ∈ S, star (v K) * centeredGradeOp b K f (X / (n : ℝ))‖ ^ 2) : ℝ) : ℂ) ∧
      0 ≤ (∑ K ∈ S, ∑ J ∈ S, star (v K) * finiteQuadraticGramH b w f R K J X * v J).re ∧
      (∑ K ∈ S, ∑ J ∈ S, star (v K) * finiteQuadraticGramH b w f R K J X * v J).im = 0 := by
    intro b w f R S v X hw
    have heq : (∑ K ∈ S, ∑ J ∈ S, star (v K) * finiteQuadraticGramH b w f R K J X * v J) =
        (((∑ n ∈ Finset.Icc 2 R,
            (w n / (n : ℝ)) * ‖∑ K ∈ S, star (v K) * centeredGradeOp b K f (X / (n : ℝ))‖ ^ 2) : ℝ) : ℂ) := by
      unfold finiteQuadraticGramH
      have hswap : (∑ K ∈ S, ∑ J ∈ S, star (v K) *
          (∑ n ∈ Finset.Icc 2 R, ((w n / (n : ℝ) : ℝ) : ℂ) *
            centeredGradeOp b K f (X / (n : ℝ)) * star (centeredGradeOp b J f (X / (n : ℝ)))) * v J) =
          ∑ n ∈ Finset.Icc 2 R, ((w n / (n : ℝ) : ℝ) : ℂ) *
            ((∑ K ∈ S, star (v K) * centeredGradeOp b K f (X / (n : ℝ))) *
              star (∑ J ∈ S, star (v J) * centeredGradeOp b J f (X / (n : ℝ)))) := by
        have h1 : (∑ K ∈ S, ∑ J ∈ S, star (v K) *
            (∑ n ∈ Finset.Icc 2 R, ((w n / (n : ℝ) : ℝ) : ℂ) *
              centeredGradeOp b K f (X / (n : ℝ)) * star (centeredGradeOp b J f (X / (n : ℝ)))) * v J) =
            ∑ K ∈ S, ∑ J ∈ S, ∑ n ∈ Finset.Icc 2 R,
              ((w n / (n : ℝ) : ℝ) : ℂ) *
                (star (v K) * centeredGradeOp b K f (X / (n : ℝ))) *
                (star (centeredGradeOp b J f (X / (n : ℝ))) * v J) := by
          refine Finset.sum_congr rfl fun K _ => Finset.sum_congr rfl fun J _ => ?_
          rw [Finset.mul_sum, Finset.sum_mul]
          refine Finset.sum_congr rfl fun n _ => by ring
        rw [h1]
        have h2 : (∑ K ∈ S, ∑ J ∈ S, ∑ n ∈ Finset.Icc 2 R,
              ((w n / (n : ℝ) : ℝ) : ℂ) *
                (star (v K) * centeredGradeOp b K f (X / (n : ℝ))) *
                (star (centeredGradeOp b J f (X / (n : ℝ))) * v J)) =
            ∑ K ∈ S, ∑ n ∈ Finset.Icc 2 R, ∑ J ∈ S,
              ((w n / (n : ℝ) : ℝ) : ℂ) *
                (star (v K) * centeredGradeOp b K f (X / (n : ℝ))) *
                (star (centeredGradeOp b J f (X / (n : ℝ))) * v J) :=
          Finset.sum_congr rfl fun K _ => Finset.sum_comm
        rw [h2, Finset.sum_comm]
        refine Finset.sum_congr rfl fun n _ => ?_
        rw [star_sum, Finset.sum_mul_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl fun K _ => ?_
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun J _ => ?_
        simp only [star_mul, star_star]
        ring
      rw [hswap]
      push_cast
      refine Finset.sum_congr rfl fun n _ => ?_
      congr 1
      rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_abs, ← Complex.norm_eq_abs]
      push_cast
      rfl
    refine ⟨heq, ?_, ?_⟩
    · rw [heq, Complex.ofReal_re]
      refine Finset.sum_nonneg ?_
      intro n _
      exact mul_nonneg (div_nonneg (hw n) (Nat.cast_nonneg n)) (sq_nonneg _)
    · rw [heq, Complex.ofReal_im]
  have hK_props : ∀ (b : ℝ), 0 < b → ∀ (f : ℝ → ℝ) (K J : ℝ) (z : ℂ),
      productMellinKernelK b f K J z = productMellinKernelK b f J K z ∧
      productMellinKernelK b f K J z =
        (((b ^ K : ℝ) : ℂ) ^ z) * productMellinKernelK b f 0 (J - K) z ∧
      productMellinKernelK b f K K z =
        (((b ^ K : ℝ) : ℂ) ^ z) * productMellinKernelK b f 0 0 z := by
    intro b hb f K J z
    have hsym : productMellinKernelK b f K J z = productMellinKernelK b f J K z := by
      unfold productMellinKernelK
      refine MeasureTheory.setIntegral_congr measurableSet_Ioi fun X _ => ?_
      ring
    have htrans : ∀ J' : ℝ, productMellinKernelK b f K J' z =
        (((b ^ K : ℝ) : ℂ) ^ z) * productMellinKernelK b f 0 (J' - K) z := by
      intro J'
      set uK : ℝ := b ^ K
      set uJK : ℝ := b ^ (J' - K)
      have huK : 0 < uK := Real.rpow_pos_of_pos hb K
      have huJK : 0 < uJK := Real.rpow_pos_of_pos hb (J' - K)
      have huJ_eq : b ^ J' = uJK * uK := by
        dsimp only [uK, uJK]
        rw [← Real.rpow_add hb]
        congr 1; ring
      have hsqrt_eq : Real.sqrt (b ^ K) * Real.sqrt (b ^ J') = uK * Real.sqrt uJK := by
        rw [huJ_eq, Real.sqrt_mul huJK.le, ← mul_assoc, mul_comm (Real.sqrt uK) (Real.sqrt uJK),
          mul_assoc, Real.mul_self_sqrt huK.le]
        ring
      unfold productMellinKernelK
      have hcongr : Set.EqOn
          (fun X : ℝ =>
            centeredGradeOp b K (fun t => (f t : ℂ)) X *
              centeredGradeOp b J' (fun t => (f t : ℂ)) X * (X : ℂ) ^ (-z))
          (fun X : ℝ =>
            (((uK : ℝ) : ℂ) * ((uK : ℝ) : ℂ) ^ z) *
              (centeredGradeOp b 0 (fun t => (f t : ℂ)) (uK * X) *
                centeredGradeOp b (J' - K) (fun t => (f t : ℂ)) (uK * X) *
                ((uK * X : ℝ) : ℂ) ^ (-z)))
          (Set.Ioi (0 : ℝ)) := by
        intro X hX
        have hXpos : 0 < X := hX
        dsimp only [centeredGradeOp]
        have hcp : ((uK * X : ℝ) : ℂ) ^ (-z) = (uK : ℂ) ^ (-z) * (X : ℂ) ^ (-z) := by
          rw [Complex.ofReal_mul]
          exact Complex.mul_cpow_ofReal_nonneg huK.le hXpos.le (-z)
        have huK0 : (uK : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr huK.ne'
        have hcancel : (uK : ℂ) ^ z * (uK : ℂ) ^ (-z) = 1 := by
          rw [← Complex.cpow_add _ _ huK0, add_neg_self, Complex.cpow_zero]
        have hargJ : b ^ J' * X = uJK * (uK * X) := by rw [huJ_eq]; ring
        have hsqrtC : ((Real.sqrt (b ^ K) : ℝ) : ℂ) * ((Real.sqrt (b ^ J') : ℝ) : ℂ) =
            ((uK : ℝ) : ℂ) * ((Real.sqrt uJK : ℝ) : ℂ) := by
          rw [← Complex.ofReal_mul, ← Complex.ofReal_mul, hsqrt_eq]
        rw [hcp, hargJ, Real.rpow_zero, Real.sqrt_one, one_mul, Complex.ofReal_one, one_mul]
        change ((Real.sqrt (b ^ K) : ℝ) : ℂ) * (f (uK * X) : ℂ) *
            (((Real.sqrt (b ^ J') : ℝ) : ℂ) * (f (uJK * (uK * X)) : ℂ)) * (X : ℂ) ^ (-z) =
          (((uK : ℝ) : ℂ) * ((uK : ℝ) : ℂ) ^ z) *
            ((f (uK * X) : ℂ) * (((Real.sqrt uJK : ℝ) : ℂ) * (f (uJK * (uK * X)) : ℂ)) *
              ((uK : ℂ) ^ (-z) * (X : ℂ) ^ (-z)))
        calc
          ((Real.sqrt (b ^ K) : ℝ) : ℂ) * (f (uK * X) : ℂ) *
              (((Real.sqrt (b ^ J') : ℝ) : ℂ) * (f (uJK * (uK * X)) : ℂ)) * (X : ℂ) ^ (-z)
              = (((Real.sqrt (b ^ K) : ℝ) : ℂ) * ((Real.sqrt (b ^ J') : ℝ) : ℂ)) *
                  (f (uK * X) : ℂ) * (f (uJK * (uK * X)) : ℂ) * (X : ℂ) ^ (-z) := by ring
          _ = (((uK : ℝ) : ℂ) * ((Real.sqrt uJK : ℝ) : ℂ)) * 1 *
                  (f (uK * X) : ℂ) * (f (uJK * (uK * X)) : ℂ) * (X : ℂ) ^ (-z) := by
                rw [hsqrtC, mul_one]
          _ = (((uK : ℝ) : ℂ) * ((Real.sqrt uJK : ℝ) : ℂ)) * ((uK : ℂ) ^ z * (uK : ℂ) ^ (-z)) *
                  (f (uK * X) : ℂ) * (f (uJK * (uK * X)) : ℂ) * (X : ℂ) ^ (-z) := by
                rw [hcancel]
          _ = (((uK : ℝ) : ℂ) * ((uK : ℝ) : ℂ) ^ z) *
                ((f (uK * X) : ℂ) * (((Real.sqrt uJK : ℝ) : ℂ) * (f (uJK * (uK * X)) : ℂ)) *
                  ((uK : ℂ) ^ (-z) * (X : ℂ) ^ (-z))) := by ring
      rw [MeasureTheory.setIntegral_congr measurableSet_Ioi hcongr,
        MeasureTheory.integral_mul_left]
      have hscale := MeasureTheory.integral_comp_mul_left_Ioi
        (fun Y : ℝ =>
          centeredGradeOp b 0 (fun t => (f t : ℂ)) Y *
            centeredGradeOp b (J' - K) (fun t => (f t : ℂ)) Y * (Y : ℂ) ^ (-z))
        (0 : ℝ) huK
      simp only [mul_zero] at hscale
      rw [hscale, Complex.real_smul, ← mul_assoc]
      congr 1
      have huK0 : (uK : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr huK.ne'
      rw [Complex.ofReal_inv]
      field_simp [huK0]
    refine ⟨hsym, htrans J, ?_⟩
    simpa [sub_self] using htrans K
  have hV2 : ∀ (N : ℕ) (t u : ℝ) (p : ℕ), 17 ≤ N → p.Prime → N < p →
      Real.cos (t * Real.log (p : ℝ)) < 0 →
      mixedNativeSquareV (alteredWeightA N t) u p < 0 := by
    intro N t u p hN hp hNp hcos
    unfold mixedNativeSquareV divisorPhaseSumS
    have hp_rpos : (0 : ℝ) < (p : ℝ) := by exact_mod_cast hp.pos
    have hlogp : 0 < Real.log (p : ℝ) := Real.log_pos (by exact_mod_cast hp.one_lt)
    have ha1 : alteredWeightA N t 1 = 0 :=
      (sec3b_altered_euler_quotient_positivity_weighted_divisor_identity_and_An_pos_tc067).2.2.1 N t hN |>.2.1
    rw [hp.divisors, Finset.sum_pair hp.ne_one.symm, ha1, Complex.ofReal_zero, zero_mul, zero_add]
    have hnorm_p : ‖(p : ℂ) ^ (-(Complex.I * (u : ℂ)))‖ = 1 := by
      rw [Complex.norm_eq_abs, ← Complex.ofReal_natCast, Complex.abs_cpow_eq_rpow_re_of_pos hp_rpos]
      simp
    rw [norm_mul, hnorm_p, mul_one, Complex.norm_real, Real.norm_eq_abs, sq_abs]
    have hap_eq : alteredWeightA N t p =
        Real.log (p : ℝ) *
          (1 - 2 * ((p : ℝ) ^ (-(2 / 5 : ℝ)) + (p : ℝ) ^ (-(3 / 5 : ℝ))) *
            Real.cos (t * Real.log (p : ℝ))) := by
      unfold alteredWeightA
      have hex : ∃ p' k' : ℕ, p'.Prime ∧ 1 ≤ k' ∧ N < p' ∧ p = p' ^ k' := ⟨p, 1, hp, le_rfl, hNp, by simp⟩
      simp only [hex, ↓reduceIte, ArithmeticFunction.vonMangoldt_apply_prime hp]
    rw [hap_eq]
    have h2pos : 0 < 2 * ((p : ℝ) ^ (-(2 / 5 : ℝ)) + (p : ℝ) ^ (-(3 / 5 : ℝ))) := by positivity
    have hfac_gt1 : 1 < 1 - 2 * ((p : ℝ) ^ (-(2 / 5 : ℝ)) + (p : ℝ) ^ (-(3 / 5 : ℝ))) *
        Real.cos (t * Real.log (p : ℝ)) := by nlinarith
    have hap_gt : Real.log (p : ℝ) < Real.log (p : ℝ) *
        (1 - 2 * ((p : ℝ) ^ (-(2 / 5 : ℝ)) + (p : ℝ) ^ (-(3 / 5 : ℝ))) *
          Real.cos (t * Real.log (p : ℝ))) := by nlinarith
    nlinarith
  refine ⟨hPSD, ?_, hK_props, ?_, ?_, hV2, ?_⟩
  · -- Genuine `deriv` conjugation `M_{P*}'(ρ) = -star (M_P'(ρ#))`.
    intro b hb ρ P
    have hderiv_symbol : ∀ (Q : ℝ →₀ ℂ) (w : ℂ),
        HasDerivAt (fun z : ℂ => gradePolySymbol b z Q)
          (Q.sum (fun K c => c * ((K * Real.log b : ℝ) : ℂ) * gradeCharacter b w K)) w := by
      intro Q w
      refine Finsupp.induction Q ?_ ?_
      · have hfn : (fun z : ℂ => gradePolySymbol b z 0) = fun _ => 0 := by
          funext z; exact gradePolySymbol_zero_tc067_aux b z
        rw [hfn, Finsupp.sum_zero_index]
        exact hasDerivAt_const w 0
      · intro K c Q' _ _ ih
        have hfn : (fun z : ℂ => gradePolySymbol b z (Finsupp.single K c + Q')) =
            fun z : ℂ => c * gradeCharacter b z K + gradePolySymbol b z Q' := by
          funext z
          rw [gradePolySymbol_add_tc067_aux, gradePolySymbol_single_tc067_aux]
        rw [hfn]
        have hsum_eq : (Finsupp.single K c + Q').sum
            (fun K' c' => c' * ((K' * Real.log b : ℝ) : ℂ) * gradeCharacter b w K') =
            c * ((K * Real.log b : ℝ) : ℂ) * gradeCharacter b w K +
              Q'.sum (fun K' c' => c' * ((K' * Real.log b : ℝ) : ℂ) * gradeCharacter b w K') := by
          rw [Finsupp.sum_add_index' (fun _ => by simp) (fun _ _ _ => by ring),
            Finsupp.sum_single_index (by simp)]
        rw [hsum_eq]
        refine HasDerivAt.add ?_ ih
        have hchar : HasDerivAt (fun z : ℂ => gradeCharacter b z K)
            (((K * Real.log b : ℝ) : ℂ) * gradeCharacter b w K) w := by
          have heq : (fun z : ℂ => gradeCharacter b z K) =
              fun z : ℂ => Complex.exp (((K * Real.log b : ℝ) : ℂ) * (z - 1 / 2)) := by
            funext z
            rw [gradeCharacter_eq_exp_tc067_aux hb]
            congr 1; push_cast; ring
          rw [heq]
          have hlin : HasDerivAt (fun z : ℂ => ((K * Real.log b : ℝ) : ℂ) * (z - 1 / 2))
              ((K * Real.log b : ℝ) : ℂ) w := by
            simpa using ((hasDerivAt_id w).sub_const (1 / 2 : ℂ)).const_mul ((K * Real.log b : ℝ) : ℂ)
          have hexp := hlin.cexp
          have heq_val : Complex.exp (((K * Real.log b : ℝ) : ℂ) * (w - 1 / 2)) =
              gradeCharacter b w K := by
            rw [gradeCharacter_eq_exp_tc067_aux hb]; congr 1; push_cast; ring
          rw [heq_val, mul_comm (gradeCharacter b w K)] at hexp
          exact hexp
        simpa [mul_assoc] using hchar.const_mul c
    rw [(hderiv_symbol (gradePolyRev P) ρ).deriv, (hderiv_symbol P (zeroPartnerSharp ρ)).deriv]
    refine Finsupp.induction P ?_ ?_
    · simp [gradePolyRev_zero_tc067_aux]
    · intro K c Q _ _ ih
      rw [gradePolyRev_add_tc067_aux, gradePolyRev_single_tc067_aux,
        Finsupp.sum_add_index' (fun _ => by simp) (fun _ _ _ => by ring),
        Finsupp.sum_add_index' (fun _ => by simp) (fun _ _ _ => by ring),
        Finsupp.sum_single_index (by simp), Finsupp.sum_single_index (by simp),
        ih, gradeCharacter_neg_eq_conj_sharp_tc067_aux hb]
      simp only [map_add, map_mul, Complex.star_def, Complex.conj_ofReal, neg_add_rev]
      push_cast
      ring
  · -- Complex-pole non-Hermitianity obstruction for EVERY `b > 1, Im ρ ≠ 0`.
    intro b hb f ρ hγ hK00
    have hb0 : 0 < b := lt_trans zero_lt_one hb
    have hlogb : 0 < Real.log b := Real.log_pos hb
    rintro ⟨him0, him1, him2⟩
    have hK00_eq : productMellinKernelK b f 0 0 ρ = ((productMellinKernelK b f 0 0 ρ).re : ℂ) := by
      apply Complex.ext <;> simp [him0]
    have hK00_re_ne : (productMellinKernelK b f 0 0 ρ).re ≠ 0 := by
      intro h0
      apply hK00
      rw [hK00_eq, h0, Complex.ofReal_zero]
    have hdiag1 := (hK_props b hb0 f 1 1 ρ).2.2
    have hdiag2 := (hK_props b hb0 f (Real.sqrt 2) (Real.sqrt 2) ρ).2.2
    have him_pow : ∀ K : ℝ, (((b ^ K : ℝ) : ℂ) ^ ρ).im =
        b ^ (K * ρ.re) * Real.sin (K * ρ.im * Real.log b) := by
      intro K
      have hu : 0 < b ^ K := Real.rpow_pos_of_pos hb0 K
      rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr hu.ne'),
        ← Complex.ofReal_log hu.le, Real.log_rpow hb0]
      have harg : ((K * Real.log b : ℝ) : ℂ) * ρ =
          ((K * ρ.re * Real.log b : ℝ) : ℂ) + ((K * ρ.im * Real.log b : ℝ) : ℂ) * Complex.I := by
        apply Complex.ext <;> simp <;> ring
      rw [harg, Complex.exp_add, ← Complex.ofReal_exp, Complex.exp_mul_I,
        ← Complex.ofReal_cos, ← Complex.ofReal_sin]
      simp only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.add_re,
        Complex.add_im, Complex.mul_re, Complex.I_re, Complex.I_im,
        mul_zero, mul_one, zero_mul, add_zero, zero_add, sub_zero]
      rw [Real.rpow_def_of_pos hb0]
      congr 2; ring
    rw [hdiag1, hK00_eq, Complex.mul_im, Complex.ofReal_im, mul_zero, zero_add, Complex.ofReal_re,
      him_pow 1, one_mul, one_mul] at him1
    rw [hdiag2, hK00_eq, Complex.mul_im, Complex.ofReal_im, mul_zero, zero_add, Complex.ofReal_re,
      him_pow (Real.sqrt 2)] at him2
    have hs1 : Real.sin (ρ.im * Real.log b) = 0 := by
      have h1 := (mul_eq_zero.mp him1).resolve_right hK00_re_ne
      exact (mul_eq_zero.mp h1).resolve_left (Real.rpow_pos_of_pos hb0 _).ne'
    have hs2 : Real.sin (Real.sqrt 2 * (ρ.im * Real.log b)) = 0 := by
      rw [← mul_assoc]
      have h2 := (mul_eq_zero.mp him2).resolve_right hK00_re_ne
      exact (mul_eq_zero.mp h2).resolve_left (Real.rpow_pos_of_pos hb0 _).ne'
    exact sin_one_and_sqrt_two_ne_tc067_aux (mul_ne_zero hγ hlogb.ne') hs1 hs2
  · -- Altered Version 1 positivity `c_u^{(a)} ≥ 0` and `H^{(a)} ⪰ 0`.
    intro N t u hN
    have ha_nn : ∀ n : ℕ, 0 ≤ alteredWeightA N t n :=
      (sec3b_altered_euler_quotient_positivity_weighted_divisor_identity_and_An_pos_tc067).2.2.1 N t hN |>.1
    have hc_nn : ∀ n : ℕ, 0 ≤ pairWeightC (alteredWeightA N t) u n :=
      (sec4b_exact_finite_divisor_pair_identity_and_Eu_prime_algebra_tc067).2.1 (alteredWeightA N t) u ha_nn
    refine ⟨hc_nn, fun b f R S v X => ?_⟩
    have h := hPSD b (pairWeightC (alteredWeightA N t) u) f R S v X hc_nn
    exact ⟨h.2.1, h.2.2⟩
  · -- Explicit unconditional existence witness for Version 2 (`N ≥ 17`).
    intro N hN
    obtain ⟨p, hNp, hp⟩ := Nat.exists_infinite_primes (N + 1)
    have hNltp : N < p := by omega
    have hlogp : 0 < Real.log (p : ℝ) := Real.log_pos (by exact_mod_cast hp.one_lt)
    refine ⟨p, (RiemannScope.tau / 2) / Real.log (p : ℝ), hp, hNltp, fun u => ?_⟩
    apply hV2 N ((RiemannScope.tau / 2) / Real.log (p : ℝ)) u p hN hp hNltp
    rw [div_mul_cancel₀ _ hlogp.ne']
    have hcos_neg : Real.cos (RiemannScope.tau / 2) = -1 := by
      unfold RiemannScope.tau
      rw [mul_div_cancel_left₀ _ (two_ne_zero : (2 : ℝ) ≠ 0)]
      simp
    linarith

end RiemannScope

