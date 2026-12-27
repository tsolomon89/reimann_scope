/-
RiemannScope.LimitSurvivalMonodromyBand
TASK-TC-066R (EPIC-TC-042 / SUBGATE-TC-043A):
Limit Survival, Complex Monodromy Recovery, Mixed-Grade Separation,
Integer-Dilation vs. Adjoint Reversal Obstruction, Windowed Dual-Lattice
Positivity, and Large-Denominator Dyadic Band Equivalence.

EPISTEMIC & SCOPE CLASSIFICATION:
1. CONCRETE_ANALYTIC_IN_LEAN:
   - Page 1: Exact complex functional-equation product `p^(-ρ) * p^(-(1-ρ)) = 1/p` (for all
     `ρ = x + i*y`, imposing zero constraint on `x`) contrasted against the conjugate/modulus
     product `p^(-ρ) * p^(-star ρ) = p^(-2x) = 1/p ↔ x = 1/2`, plus genuine complex `deriv`
     log-derivative simple-pole multiplicity identity `F'/F = m/(z-ρ) + g'/g` and rank-1
     residue collapse witnessing why a simple pole of residue `m > 1` cannot alone read
     derivative jets on a `2m`-dimensional Jordan block.
   - Page 2: Exact polynomial `P(u)` and kernel `f(t) = P(t^2)/(1+t^2)^(17/2)`, exact
     identification with TC-066 `h0StarKernel` (`f(t) = t^2 * h0StarKernel (t^2)`) and TC-042
     `tc042AutocorrelationH0` (`f(t) = t^(-1/2) * h_0(t)`), exact functional symmetry
     `f(1/t) = t * f(t)`, exact branch-point nonvanishing `P(-1) = 2027025 / 512 ≠ 0`,
     unconditional nonvanishing `f(1/n) ≠ 0` for all integers `n ≥ 2`, genuine 2nd complex
     derivative recovery `-(64 * n^3 / 81) * (1/2) * (d^2/dX^2)|_{X=0} ((c/n) f(X/n)) = c`,
     monodromy sign-flip algebraic recovery `(G - M G)/2 = term_n` with `(-1)^17 = -1`, and
     explicit uniform complex tail bound `‖(a(n)/n) f(X/n)‖ ≤ 1380 * C * R^2 * log n / n^3`
     on `‖X‖ ≤ R` for `n > 2R`.
   - Page 3: Exact branch-point collision equivalence `i n b^(-K) = i m b^(-J) ↔ b^(K-J) = n/m`,
     collision-free theorem on rational grades `K ≠ J` for any transcendental base `b > 0`,
     explicit Base-13 collision witness `(K=0, n=13)` vs `(J=1, m=169)` at `13 i` with kernel
     `(1, -13)`, closed-form Mellin kernel `J(z)` with `J(1-z) = J(z)`, `DifferentiableAt ℂ`
     on `-2 < Re(z) < 3`, `J(0) = J(1) = 0`, and `J(z) ≠ 0` on `0 < Re(z) < 1`, plus genuine
     `HasSum` + `DifferentiableAt ℂ` finite-prime Mellin pole invariance
     `∑_{k ≥ 1} log p / p^(k z) = log p / (p^z - 1)` holomorphic on all `Re(z) > 0`.
   - Page 4: Exact weighted adjointness `⟨U_p a, b⟩ = ⟨a, V_p b⟩`, operator algebra
     `V_p U_p = (1/p) I` and `U_p V_p = (1/p) 1_{p | ·}`, profile/Dirichlet scaling laws
     (explicitly recording the `a(1) = 0` condition for `n ≥ 2` sums and `(V_p Λ)(1) = log p / p`),
     genuine `HasSum` + `DifferentiableAt ℂ` evaluation `D(V_p Λ, z) = log p / (p(1 - p^(-z)))`
     holomorphic on all `Re(z) > 0`, and explicit non-factorization witness `a_1 = U_p Λ - p^(-ρ) Λ`
     proving no map `Φ : ℂ → ℂ` satisfies `R(V_p a) = Φ(R(a))` (even at `Re(ρ) = 1/2`).
   - Page 5: General (`d ≥ 2`, sharp lobe `X/(d+1) < w < min(X/(d-1), 2X/(d+1))`) and
     `d = 13, X = 1` trigonometric positivity
     `cos(13 τ w) - cos(τ w) = -2 sin(7 τ w) sin(6 τ w) > 0` on `(1/14, 1/12)`, exact
     `g(0) ∑_{m ≤ M} μ(m)` cancellation, exact finite Möbius collapse, and genuine
     `MeasureTheory.integral` even Fourier cosine identity.
   - Pages 6-7: Exact reduced-denominator identity `v / gcd(v, d) = m / gcd(l, m)` and dyadic
     band equivalence `M/2 < m/gcd(l, m) ≤ M ↔ M/2 < m ≤ M ∧ gcd(l, m) = 1`; genuine infinite-`l`
     `tsum` exact finite-band identity `L(d, M, X) = ∑_{b=1}^M μ(b) Θ_{d b}(X) D_b(M/b)`;
     exact `W_log` finite-combination identity
     `∑_{b=1}^M μ(b) D_b(M/b) b^(-1/2) W_log(X/b) = ∑_{M/2 < m ≤ M} (μ(m)^2/m) ∑_{b|m} μ(b) √b W_log(X/b)`;
     exact multiplicative `ArithmeticFunction` identities `u * ζ = a`, `a * b = 1`, `b * a = 1`,
     and `|b(n)| ≤ a(n)`; unconditional `Summable` proofs for `|a(n)|/√n` and `|b(n)|/√n`;
     genuine infinite-series bidirectional inversion `B ↔ W` and two-way boundedness equivalence
     `sup |W| < ∞ ↔ sup |B| < ∞`; exact unconditional cutoff exponent `X / √M ≤ X^(3/8)`
     for `M ≥ X^(5/4)`; exact `D_b(t)` and `η(z)` edge cases on `(0, 1)` and `[1, 2)`; exact
     entire Mellin polynomial `P_M(s)` Euler-factor product (`Differentiable ℂ`, zero nontrivial-zero
     poles); exact Euler factor `A_p(s)` identity and nonvanishing on `Re(s) > 0`; and Tiers 3-4
     crossover & Barrier 2B orbit contraction `T(r) = 1 - r/2 → 2/3`.
2. ANALYTIC ARGUMENTS OUTSIDE LEAN (NOT formalized in this module):
   - Analytic continuation along complex monodromy loops and identity-theorem uniqueness from
     negative-grade samples `X = τ^(-j) → 0`, Lindemann's theorem (`Transcendental ℚ τ`),
     Mellin integral derivation of `J(z) = ∫_0^∞ f(t) t^(-z) dt`, Poisson summation for `S_{d,M}`
     and `Θ_q`, squarefree-coprime error estimate `D_b(t) = c ∏_{p|b} p/(p+1) + O(2^(ω(b)) t^(-1/2))`,
     infinite Mellin-Perron contour shifts for `B_M(X)` vs `B(X)`, and the open closure obligation
     `SUBGATE-TC-043A` (`rh_proved = false`).

Uses canonical circle constant `RiemannScope.tau` exclusively; zero unfinished proofs;
zero custom axioms (`#print axioms` subset of `[propext, Classical.choice, Quot.sound]`).
-/

import Mathlib.NumberTheory.ArithmeticFunction
import Mathlib.NumberTheory.VonMangoldt
import Mathlib.RingTheory.Algebraic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.Normed.Field.InfiniteSum
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.MeasureTheory.Integral.Bochner
import Mathlib.MeasureTheory.Group.Measure
import Mathlib.MeasureTheory.Measure.Lebesgue.Integral
import Mathlib.Tactic
import RiemannScope.TrivialZeroArithmeticCompatibility

open scoped ArithmeticFunction BigOperators Nat
open MeasureTheory Classical

noncomputable section

namespace RiemannScope

/-! ### Core Definitions (`TASK-TC-066R`) -/

/-- Page 2 numerator polynomial `P(u)` evaluated at `u = t^2`:
    `P(u) = -(3u / 512) * [216(u^6 + 1) - 18164(u^5 + u) + 161020(u^4 + u^2) - 316875 u^3]`. -/
def page2KernelPoly (u : ℂ) : ℂ :=
  (-(3 : ℂ) * u / 512) *
    (216 * (u ^ 6 + 1) - 18164 * (u ^ 5 + u) + 161020 * (u ^ 4 + u ^ 2) - 316875 * u ^ 3)

/-- Factored quotient polynomial `Q(u)` such that `P(u) = u * Q(u)` and `Q(0) = -81/64`. -/
def page2KernelPolyQuot (u : ℂ) : ℂ :=
  (-(3 : ℂ) / 512) *
    (216 * (u ^ 6 + 1) - 18164 * (u ^ 5 + u) + 161020 * (u ^ 4 + u ^ 2) - 316875 * u ^ 3)

/-- Page 2 real kernel `f(t) = P(t^2) / (1 + t^2)^(17/2)`. -/
def page2KernelF (t : ℝ) : ℝ :=
  ((-(3 : ℝ) * t ^ 2 / 512) *
    (216 * ((t ^ 2) ^ 6 + 1) - 18164 * ((t ^ 2) ^ 5 + t ^ 2) +
      161020 * ((t ^ 2) ^ 4 + (t ^ 2) ^ 2) - 316875 * (t ^ 2) ^ 3)) /
    (1 + t ^ 2) ^ (17 / 2 : ℝ)

/-- Page 2 complex kernel `f(z) = P(z^2) * (1 + z^2)^(-17/2)` on `ℂ`. -/
def page2KernelFC (z : ℂ) : ℂ :=
  page2KernelPoly (z ^ 2) * (1 + z ^ 2) ^ (-(17 : ℂ) / 2)

/-- Page 3 candidate branch-point location `X = i * n * b^(-K)` for base `b`, grade `K`, index `n`. -/
def branchPointLocation (b K : ℝ) (n : ℕ) : ℂ :=
  Complex.I * (((n : ℝ) * b ^ (-K) : ℝ) : ℂ)

/-- Page 3 exact closed-form Mellin kernel
    `J(z) = (1 / (256 * √(tau/2))) * z^3 * (1 - z)^3 * Γ(1 + z/2) * Γ(1 + (1 - z)/2)`,
    which equals `(1 / (1024 * √(tau/2))) * z^4 * (1 - z)^4 * Γ(z/2) * Γ((1 - z)/2)` away from `0, 1`
    and is manifestly holomorphic on `-2 < Re(z) < 3`. -/
def page3MellinJ (z : ℂ) : ℂ :=
  (((256 * Real.sqrt (RiemannScope.tau / 2))⁻¹ : ℝ) : ℂ) *
    z ^ 3 * (1 - z) ^ 3 * Complex.Gamma (1 + z / 2) * Complex.Gamma (1 + (1 - z) / 2)

/-- Page 4 integer-dilation shift operator `(U_p a)(m) = 1_{p | m} a(m / p)` on `m ≥ 1`. -/
def dilationShiftU (p : ℕ) (a : ℕ → ℂ) (m : ℕ) : ℂ :=
  if 1 ≤ m ∧ p ∣ m then a (m / p) else 0

/-- Page 4 weighted adjoint operator `(V_p b)(n) = b(p * n) / p` on `n ≥ 1`. -/
def adjointShiftV (p : ℕ) (b : ℕ → ℂ) (n : ℕ) : ℂ :=
  if 1 ≤ n then b (p * n) / (p : ℂ) else 0

/-- Page 4 finite weighted sequence pairing `⟨a, b⟩_N = ∑_{n=1}^N a(n) * star(b(n)) / n`. -/
def weightedSeqInnerFinite (N : ℕ) (a b : ℕ → ℂ) : ℂ :=
  ∑ n ∈ Finset.Icc 1 N, a n * star (b n) / (n : ℂ)

/-- Complex-valued von Mangoldt sequence `Λ(n) : ℂ`. -/
def vonMangoldtSeqC (n : ℕ) : ℂ :=
  ((ArithmeticFunction.vonMangoldt n : ℝ) : ℂ)

/-- Page 4 explicit non-factorization witness `a_1 = U_p Λ - p^(-ρ) Λ`. -/
def page4NonFactorWitness (p : ℕ) (ρ : ℂ) (n : ℕ) : ℂ :=
  dilationShiftU p vonMangoldtSeqC n - (p : ℂ) ^ (-ρ) * vonMangoldtSeqC n

/-- Page 6 reduced denominator `j = v / gcd(v, d)` where `v = (d * m) / gcd(l, d * m)`. -/
def page6ReducedDenomJ (d m l : ℕ) : ℕ :=
  let v := (d * m) / Nat.gcd l (d * m)
  v / Nat.gcd v d

/-- Page 6 squarefree-coprime dyadic band weight
    `D_b(t) = ∑_{t/2 < e ≤ t, gcd(e, b) = 1} μ(e)^2 / e`. -/
def bandSquarefreeWeightD (b : ℕ) (t : ℝ) : ℝ :=
  ∑ e ∈ (Finset.Icc 1 (Nat.floor t)).filter (fun e : ℕ => t / 2 < (e : ℝ) ∧ Nat.Coprime e b),
    ((ArithmeticFunction.moebius e : ℝ) ^ 2) / (e : ℝ)

/-- Page 6 band constant `c = log(2) / ζ(2) = 24 * log(2) / tau^2`. -/
def page6BandConstantC : ℝ :=
  24 * Real.log 2 / (RiemannScope.tau ^ 2)

/-- Page 6 limit arithmetic function `a(n) = ∏_{p | n} 1 / (p + 1)` (`a(0) = 0`). -/
def bandLimitCoeffA : ArithmeticFunction ℝ where
  toFun n := if n = 0 then 0 else ∏ p ∈ n.primeFactors, (1 / ((p : ℝ) + 1))
  map_zero' := by simp

/-- Page 7 exact Dirichlet inverse `b = a^(-1)`:
    `b(n) = ∏_{p | n} (-(1 / (p + 1)) * (p / (p + 1))^(v_p(n) - 1))` (`b(0) = 0`). -/
def bandLimitInvB : ArithmeticFunction ℝ where
  toFun n :=
    if n = 0 then 0
    else ∏ p ∈ n.primeFactors,
      (-(1 / ((p : ℝ) + 1)) * ((p : ℝ) / ((p : ℝ) + 1)) ^ (n.factorization p - 1))
  map_zero' := by simp

/-- Page 6 Möbius-Euler factor `u(b) = μ(b) * ∏_{p | b} (p / (p + 1))` (`u(0) = 0`). -/
def bandMobiusEulerU : ArithmeticFunction ℝ where
  toFun b :=
    if b = 0 then 0
    else (ArithmeticFunction.moebius b : ℝ) * ∏ p ∈ b.primeFactors, ((p : ℝ) / ((p : ℝ) + 1))
  map_zero' := by simp

/-- Page 7 finite-band Mellin Dirichlet polynomial
    `P_M(s) = ∑_{M/2 < m ≤ M} (μ(m)^2 / m) ∑_{b | m} μ(b) b^(1 - s)`. -/
def page7MellinPolyP (M : ℕ) (s : ℂ) : ℂ :=
  ∑ m ∈ (Finset.Icc 1 M).filter (fun m : ℕ => (M : ℝ) / 2 < (m : ℝ)),
    (((ArithmeticFunction.moebius m : ℂ) ^ 2) / (m : ℂ)) *
      ∑ b ∈ m.divisors, (ArithmeticFunction.moebius b : ℂ) * (b : ℂ) ^ (1 - s)

/-- Page 7 dyadic harmonic discrepancy `η(z) = (∑_{z/2 < j ≤ z} 1/j) - log 2`. -/
def bandHarmonicDiscrepancyEta (z : ℝ) : ℝ :=
  (∑ j ∈ (Finset.Icc 1 (Nat.floor z)).filter (fun j : ℕ => z / 2 < (j : ℝ)), (1 : ℝ) / (j : ℝ)) -
    Real.log 2

/-- Page 7 Barrier 2B squarefree orbit map `T(r) = 1 - r / 2` contracting to `2 / 3`. -/
def barrier2BOrbitStep (r : ℝ) : ℝ :=
  1 - r / 2

/-! ### Private Auxiliary Lemmas -/

private theorem tau_pos_tc066r_aux : (0 : ℝ) < RiemannScope.tau := by
  exact tau_pos

private theorem cpow_ofReal_add_tc066r_aux {p : ℝ} (hp : 0 < p) (w₁ w₂ : ℂ) :
    ((p : ℂ) ^ w₁) * ((p : ℂ) ^ w₂) = (p : ℂ) ^ (w₁ + w₂) := by
  have hp0 : (p : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hp.ne'
  exact (Complex.cpow_add w₁ w₂ hp0).symm

private theorem page2_poly_eq_mul_quot_aux (u : ℂ) :
    page2KernelPoly u = u * page2KernelPolyQuot u := by
  unfold page2KernelPoly page2KernelPolyQuot
  ring

private theorem norm_page2KernelPolyQuot_le_aux {u : ℂ} (hu : ‖u‖ ≤ 1 / 4) :
    ‖page2KernelPolyQuot u‖ ≤ 119641 / 1000 := by
  unfold page2KernelPolyQuot
  rw [norm_mul]
  have hcoeff : ‖-(3 : ℂ) / 512‖ = 3 / 512 := by
    rw [norm_div, norm_neg, Complex.norm_eq_abs, Complex.abs_ofNat, Complex.norm_eq_abs,
      Complex.abs_ofNat]
  rw [hcoeff]
  have hu0 : 0 ≤ ‖u‖ := norm_nonneg u
  have hu2 : ‖u‖ ^ 2 ≤ 1 / 16 := by
    calc ‖u‖ ^ 2 ≤ (1 / 4 : ℝ) ^ 2 := pow_le_pow_left hu0 hu 2
      _ = 1 / 16 := by norm_num
  have hu3 : ‖u‖ ^ 3 ≤ 1 / 64 := by
    calc ‖u‖ ^ 3 ≤ (1 / 4 : ℝ) ^ 3 := pow_le_pow_left hu0 hu 3
      _ = 1 / 64 := by norm_num
  have hu4 : ‖u‖ ^ 4 ≤ 1 / 256 := by
    calc ‖u‖ ^ 4 ≤ (1 / 4 : ℝ) ^ 4 := pow_le_pow_left hu0 hu 4
      _ = 1 / 256 := by norm_num
  have hu5 : ‖u‖ ^ 5 ≤ 1 / 1024 := by
    calc ‖u‖ ^ 5 ≤ (1 / 4 : ℝ) ^ 5 := pow_le_pow_left hu0 hu 5
      _ = 1 / 1024 := by norm_num
  have hu6 : ‖u‖ ^ 6 ≤ 1 / 4096 := by
    calc ‖u‖ ^ 6 ≤ (1 / 4 : ℝ) ^ 6 := pow_le_pow_left hu0 hu 6
      _ = 1 / 4096 := by norm_num
  have h216 : ‖(216 : ℂ)‖ = 216 := by rw [Complex.norm_eq_abs, Complex.abs_ofNat]
  have h18164 : ‖(18164 : ℂ)‖ = 18164 := by rw [Complex.norm_eq_abs, Complex.abs_ofNat]
  have h161020 : ‖(161020 : ℂ)‖ = 161020 := by rw [Complex.norm_eq_abs, Complex.abs_ofNat]
  have h316875 : ‖(316875 : ℂ)‖ = 316875 := by rw [Complex.norm_eq_abs, Complex.abs_ofNat]
  have t1 := norm_sub_le (216 * (u ^ 6 + 1) - 18164 * (u ^ 5 + u) + 161020 * (u ^ 4 + u ^ 2)) (316875 * u ^ 3)
  have t2 := norm_add_le (216 * (u ^ 6 + 1) - 18164 * (u ^ 5 + u)) (161020 * (u ^ 4 + u ^ 2))
  have t3 := norm_sub_le (216 * (u ^ 6 + 1)) (18164 * (u ^ 5 + u))
  have p1 : ‖(216 : ℂ) * (u ^ 6 + 1)‖ ≤ 216 * (‖u‖ ^ 6 + 1) := by
    rw [norm_mul, h216]
    exact mul_le_mul_of_nonneg_left
      ((norm_add_le (u ^ 6) 1).trans (by rw [norm_pow, norm_one])) (by norm_num)
  have p2 : ‖(18164 : ℂ) * (u ^ 5 + u)‖ ≤ 18164 * (‖u‖ ^ 5 + ‖u‖) := by
    rw [norm_mul, h18164]
    exact mul_le_mul_of_nonneg_left
      ((norm_add_le (u ^ 5) u).trans (by rw [norm_pow])) (by norm_num)
  have p3 : ‖(161020 : ℂ) * (u ^ 4 + u ^ 2)‖ ≤ 161020 * (‖u‖ ^ 4 + ‖u‖ ^ 2) := by
    rw [norm_mul, h161020]
    exact mul_le_mul_of_nonneg_left
      ((norm_add_le (u ^ 4) (u ^ 2)).trans (by rw [norm_pow u 4, norm_pow u 2])) (by norm_num)
  have p4 : ‖(316875 : ℂ) * u ^ 3‖ = 316875 * ‖u‖ ^ 3 := by
    rw [norm_mul, h316875, norm_pow]
  linarith

private theorem rpow_three_quarters_le_aux :
    (3 / 4 : ℝ) ^ (-(17 / 2 : ℝ)) ≤ 11534 / 1000 := by
  have hnn : 0 ≤ (3 / 4 : ℝ) ^ (-(17 / 2 : ℝ)) := Real.rpow_nonneg (by norm_num) _
  have hsq : ((3 / 4 : ℝ) ^ (-(17 / 2 : ℝ))) ^ 2 ≤ (11534 / 1000 : ℝ) ^ 2 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
    have hexp : -(17 / 2 : ℝ) * ((2 : ℕ) : ℝ) = ((-17 : ℤ) : ℝ) := by norm_num
    rw [hexp, Real.rpow_intCast]
    norm_num
  nlinarith

private theorem integrable_ofReal_tc066r_aux {f : ℝ → ℝ} (hf : Integrable f volume) :
    Integrable (fun w : ℝ => (f w : ℂ)) volume := by
  refine Integrable.mono' hf.norm
    (Complex.continuous_ofReal.comp_aestronglyMeasurable hf.aestronglyMeasurable)
    (Filter.eventually_of_forall fun w => le_of_eq (Complex.norm_real (f w)))

private theorem even_fourier_cos_tc066r_aux (H : ℝ → ℝ) (c : ℝ)
    (hHeven : ∀ w : ℝ, H (-w) = H w) (hHint : Integrable H volume) :
    (∫ w : ℝ, (H w : ℂ) * Complex.exp (Complex.I * ((c * w : ℝ) : ℂ))) =
      ((∫ w : ℝ, H w * Real.cos (c * w) : ℝ) : ℂ) := by
  have hint_cos : Integrable (fun w : ℝ => H w * Real.cos (c * w)) volume := by
    refine Integrable.mono' hHint.norm ?_ ?_
    · exact hHint.aestronglyMeasurable.mul
        (Real.continuous_cos.comp (continuous_const.mul continuous_id)).aestronglyMeasurable
    · refine Filter.eventually_of_forall fun w => ?_
      rw [Real.norm_eq_abs, abs_mul, Real.norm_eq_abs]
      exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_cos_le_one _)
  have hint_sin : Integrable (fun w : ℝ => H w * Real.sin (c * w)) volume := by
    refine Integrable.mono' hHint.norm ?_ ?_
    · exact hHint.aestronglyMeasurable.mul
        (Real.continuous_sin.comp (continuous_const.mul continuous_id)).aestronglyMeasurable
    · refine Filter.eventually_of_forall fun w => ?_
      rw [Real.norm_eq_abs, abs_mul, Real.norm_eq_abs]
      exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_sin_le_one _)
  have hsin_zero : (∫ w : ℝ, H w * Real.sin (c * w)) = 0 := by
    have hneg : (∫ w : ℝ, H (-w) * Real.sin (c * (-w))) =
        ∫ w : ℝ, H w * Real.sin (c * w) :=
      (MeasureTheory.Measure.measurePreserving_neg (volume : Measure ℝ)).integral_comp
        (MeasurableEquiv.neg ℝ).measurableEmbedding
        (fun w => H w * Real.sin (c * w))
    have hodd : (fun w : ℝ => H (-w) * Real.sin (c * (-w))) =
        fun w => -(H w * Real.sin (c * w)) := by
      funext w
      rw [hHeven w, mul_neg, Real.sin_neg, mul_neg]
    rw [hodd, MeasureTheory.integral_neg] at hneg
    linarith
  have h_eq_fn : (fun w : ℝ => (H w : ℂ) * Complex.exp (Complex.I * ((c * w : ℝ) : ℂ))) =
      fun w => ((H w * Real.cos (c * w) : ℝ) : ℂ) +
        Complex.I * ((H w * Real.sin (c * w) : ℝ) : ℂ) := by
    funext w
    rw [mul_comm Complex.I, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
    push_cast
    ring
  have hint_cos_c := integrable_ofReal_tc066r_aux hint_cos
  have hint_sin_c := integrable_ofReal_tc066r_aux hint_sin
  have h_c1 : (∫ a : ℝ, ((H a * Real.cos (c * a) : ℝ) : ℂ)) =
      ((∫ a : ℝ, H a * Real.cos (c * a) : ℝ) : ℂ) := integral_ofReal
  have h_c2 : (∫ a : ℝ, ((H a * Real.sin (c * a) : ℝ) : ℂ)) =
      ((∫ a : ℝ, H a * Real.sin (c * a) : ℝ) : ℂ) := integral_ofReal
  rw [h_eq_fn, MeasureTheory.integral_add hint_cos_c (hint_sin_c.const_mul Complex.I),
    MeasureTheory.integral_mul_left, h_c1, h_c2, hsin_zero]
  simp

private theorem sqrt_pow_tc066r_aux {x : ℝ} (hx : 0 ≤ x) (k : ℕ) :
    Real.sqrt (x ^ k) = (Real.sqrt x) ^ k := by
  induction k with
  | zero => simp
  | succ m ih => rw [pow_succ, pow_succ, Real.sqrt_mul (pow_nonneg hx m), ih]

private theorem page2_poly_real_eq_h0Star_num_aux (u : ℝ) :
    (-(3 : ℝ) * u / 512) *
        (216 * (u ^ 6 + 1) - 18164 * (u ^ 5 + u) + 161020 * (u ^ 4 + u ^ 2) - 316875 * u ^ 3) =
      u * ∑ i : Fin 7, h0StarCoeff i * (1 + u) ^ (6 - i.1) := by
  rw [Fin.sum_univ_seven]
  simp only [h0StarCoeff, h0StarScaledCoeffs, Fin.val_zero, Fin.val_one, Fin.val_two]
  change (-(3 : ℝ) * u / 512) *
      (216 * (u ^ 6 + 1) - 18164 * (u ^ 5 + u) + 161020 * (u ^ 4 + u ^ 2) - 316875 * u ^ 3) =
    u * ((((-648 : ℚ) : ℝ) / 512) * (1 + u) ^ 6 +
      (((58380 : ℚ) : ℝ) / 512) * (1 + u) ^ 5 +
      (((-765240 : ℚ) : ℝ) / 512) * (1 + u) ^ 4 +
      (((3440745 : ℚ) : ℝ) / 512) * (1 + u) ^ 3 +
      (((-6787935 : ℚ) : ℝ) / 512) * (1 + u) ^ 2 +
      (((6081075 : ℚ) : ℝ) / 512) * (1 + u) ^ 1 +
      (((-2027025 : ℚ) : ℝ) / 512) * (1 + u) ^ 0)
  push_cast
  ring

private theorem page2_int_poly_ne_zero_of_ge_two_aux (n : ℕ) (hn : 2 ≤ n) :
    (216 : ℝ) * (1 + (n : ℝ) ^ 12) - 18164 * ((n : ℝ) ^ 2 + (n : ℝ) ^ 10) +
      161020 * ((n : ℝ) ^ 4 + (n : ℝ) ^ 8) - 316875 * (n : ℝ) ^ 6 ≠ 0 := by
  by_cases h10 : 10 ≤ n
  · have hnr : (10 : ℝ) ≤ (n : ℝ) := by exact_mod_cast h10
    have hsq : (100 : ℝ) ≤ (n : ℝ) ^ 2 := by nlinarith
    have h4 : (10000 : ℝ) ≤ (n : ℝ) ^ 4 := by nlinarith
    have h6 : (1000000 : ℝ) ≤ (n : ℝ) ^ 6 := by nlinarith
    have h8 : (100000000 : ℝ) ≤ (n : ℝ) ^ 8 := by nlinarith
    have h10p : (10000000000 : ℝ) ≤ (n : ℝ) ^ 10 := by nlinarith
    have hpos : (0 : ℝ) <
        216 * (1 + (n : ℝ) ^ 12) - 18164 * ((n : ℝ) ^ 2 + (n : ℝ) ^ 10) +
          161020 * ((n : ℝ) ^ 4 + (n : ℝ) ^ 8) - 316875 * (n : ℝ) ^ 6 := by
      have hA : 21600 * (n : ℝ) ^ 10 ≤ 216 * (n : ℝ) ^ 12 := by nlinarith
      have hB : 316875 * (n : ℝ) ^ 6 ≤ 316875 * (n : ℝ) ^ 8 := by nlinarith
      have hC : 18164 * (n : ℝ) ^ 2 ≤ 18164 * (n : ℝ) ^ 4 := by nlinarith
      have hD : 3436 * (n : ℝ) ^ 10 ≥ 343600 * (n : ℝ) ^ 8 := by nlinarith
      linarith
    exact hpos.ne'
  · have hlt : n < 10 := by omega
    interval_cases n <;> norm_num

private theorem one_add_sq_mem_slitPlane_of_norm_lt_one_aux {z : ℂ} (hz : ‖z‖ < 1) :
    (1 : ℂ) + z ^ 2 ∈ Complex.slitPlane := by
  rw [Complex.mem_slitPlane_iff]
  left
  have h1 : ‖z ^ 2‖ < 1 := by
    rw [norm_pow]
    have h0 : 0 ≤ ‖z‖ := norm_nonneg z
    nlinarith
  have hre : -(‖z ^ 2‖) ≤ (z ^ 2).re := by
    have h2 : |(z ^ 2).re| ≤ ‖z ^ 2‖ := by
      rw [Complex.norm_eq_abs]
      exact Complex.abs_re_le_abs (z ^ 2)
    exact neg_le_of_abs_le h2
  simp only [Complex.add_re, Complex.one_re]
  linarith

private theorem hasDerivAt_page2KernelPolyQuot_sq_aux (z : ℂ) :
    HasDerivAt (fun w : ℂ => page2KernelPolyQuot (w ^ 2))
      ((-(3 : ℂ) / 512) *
        (216 * (6 * (z ^ 2) ^ 5) - 18164 * (5 * (z ^ 2) ^ 4 + 1) +
          161020 * (4 * (z ^ 2) ^ 3 + 2 * z ^ 2) - 316875 * (3 * (z ^ 2) ^ 2)) * (2 * z)) z := by
  unfold page2KernelPolyQuot
  have hu : HasDerivAt (fun w : ℂ => w ^ 2) (2 * z) z := by
    simpa [pow_one] using (hasDerivAt_pow 2 z)
  have h6 : HasDerivAt (fun u : ℂ => u ^ 6 + 1) (6 * (z ^ 2) ^ 5) (z ^ 2) := by
    simpa using (hasDerivAt_pow 6 (z ^ 2)).add_const (1 : ℂ)
  have h5 : HasDerivAt (fun u : ℂ => u ^ 5 + u) (5 * (z ^ 2) ^ 4 + 1) (z ^ 2) := by
    simpa using (hasDerivAt_pow 5 (z ^ 2)).add (hasDerivAt_id (z ^ 2))
  have h4 : HasDerivAt (fun u : ℂ => u ^ 4 + u ^ 2) (4 * (z ^ 2) ^ 3 + 2 * (z ^ 2)) (z ^ 2) := by
    simpa [pow_one] using (hasDerivAt_pow 4 (z ^ 2)).add (hasDerivAt_pow 2 (z ^ 2))
  have h3 : HasDerivAt (fun u : ℂ => u ^ 3) (3 * (z ^ 2) ^ 2) (z ^ 2) := by
    simpa using (hasDerivAt_pow 3 (z ^ 2))
  have hP : HasDerivAt
      (fun u : ℂ => (-(3 : ℂ) / 512) *
        (216 * (u ^ 6 + 1) - 18164 * (u ^ 5 + u) + 161020 * (u ^ 4 + u ^ 2) - 316875 * u ^ 3))
      ((-(3 : ℂ) / 512) *
        (216 * (6 * (z ^ 2) ^ 5) - 18164 * (5 * (z ^ 2) ^ 4 + 1) +
          161020 * (4 * (z ^ 2) ^ 3 + 2 * z ^ 2) - 316875 * (3 * (z ^ 2) ^ 2))) (z ^ 2) := by
    exact (((h6.const_mul (216 : ℂ)).sub (h5.const_mul (18164 : ℂ))).add
      (h4.const_mul (161020 : ℂ))).sub (h3.const_mul (316875 : ℂ)) |>.const_mul (-(3 : ℂ) / 512)
  exact hP.comp z hu

private theorem hasDerivAt_one_add_sq_cpow_aux {z : ℂ} (hz : ‖z‖ < 1) :
    HasDerivAt (fun w : ℂ => ((1 : ℂ) + w ^ 2) ^ (-(17 : ℂ) / 2))
      ((-(17 : ℂ) / 2) * ((1 : ℂ) + z ^ 2) ^ (-(17 : ℂ) / 2 - 1) * (2 * z)) z := by
  have hbase : HasDerivAt (fun w : ℂ => (1 : ℂ) + w ^ 2) (2 * z) z := by
    simpa [pow_one] using (hasDerivAt_pow 2 z).const_add (1 : ℂ)
  have hslit : (1 : ℂ) + z ^ 2 ∈ Complex.slitPlane := one_add_sq_mem_slitPlane_of_norm_lt_one_aux hz
  have hcp := hbase.cpow_const hslit (c := -(17 : ℂ) / 2)
  simpa [mul_assoc] using hcp

private theorem deriv_deriv_page2KernelFC_zero_aux :
    deriv page2KernelFC 0 = 0 ∧ deriv (deriv page2KernelFC) 0 = -(81 : ℂ) / 32 := by
  let h : ℂ → ℂ := fun w => page2KernelPolyQuot (w ^ 2) * ((1 : ℂ) + w ^ 2) ^ (-(17 : ℂ) / 2)
  let Q' : ℂ → ℂ := fun w =>
    (-(3 : ℂ) / 512) *
      (216 * (6 * (w ^ 2) ^ 5) - 18164 * (5 * (w ^ 2) ^ 4 + 1) +
        161020 * (4 * (w ^ 2) ^ 3 + 2 * w ^ 2) - 316875 * (3 * (w ^ 2) ^ 2)) * (2 * w)
  let h' : ℂ → ℂ := fun w =>
    Q' w * ((1 : ℂ) + w ^ 2) ^ (-(17 : ℂ) / 2) +
      page2KernelPolyQuot (w ^ 2) *
        ((-(17 : ℂ) / 2) * ((1 : ℂ) + w ^ 2) ^ (-(17 : ℂ) / 2 - 1) * (2 * w))
  have h_eq : ∀ w : ℂ, page2KernelFC w = w ^ 2 * h w := by
    intro w
    simp only [page2KernelFC, h, page2_poly_eq_mul_quot_aux, mul_assoc]
  have hh_deriv : ∀ w : ℂ, ‖w‖ < 1 → HasDerivAt h (h' w) w := by
    intro w hw
    exact (hasDerivAt_page2KernelPolyQuot_sq_aux w).mul (hasDerivAt_one_add_sq_cpow_aux hw)
  have hf_deriv : ∀ w : ℂ, ‖w‖ < 1 →
      HasDerivAt page2KernelFC (2 * w * h w + w ^ 2 * h' w) w := by
    intro w hw
    have hsq : HasDerivAt (fun x : ℂ => x ^ 2) (2 * w) w := by
      simpa [pow_one] using hasDerivAt_pow 2 w
    have hmul := hsq.mul (hh_deriv w hw)
    have heq_fn : (fun x : ℂ => x ^ 2 * h x) = page2KernelFC := funext (fun x => (h_eq x).symm)
    rw [heq_fn] at hmul
    exact hmul
  have hd0 : deriv page2KernelFC 0 = 0 := by
    have h0 := (hf_deriv 0 (by simp)).deriv
    simpa using h0
  have hev : deriv page2KernelFC =ᶠ[nhds (0 : ℂ)] (fun w => 2 * w * h w + w ^ 2 * h' w) := by
    filter_upwards [Metric.ball_mem_nhds (0 : ℂ) zero_lt_one] with w hw
    rw [Metric.mem_ball, dist_zero_right] at hw
    exact (hf_deriv w hw).deriv
  have h_cont_cpow1 : ContinuousAt (fun w : ℂ => ((1 : ℂ) + w ^ 2) ^ (-(17 : ℂ) / 2)) 0 :=
    (hasDerivAt_one_add_sq_cpow_aux (by simp)).continuousAt
  have h_cont_cpow2 : ContinuousAt (fun w : ℂ => ((1 : ℂ) + w ^ 2) ^ (-(17 : ℂ) / 2 - 1)) 0 := by
    have hslit : (1 : ℂ) + (0 : ℂ) ^ 2 ∈ Complex.slitPlane :=
      one_add_sq_mem_slitPlane_of_norm_lt_one_aux (by simp)
    have hbase : HasDerivAt (fun w : ℂ => (1 : ℂ) + w ^ 2) (2 * (0 : ℂ)) 0 := by
      simpa [pow_one] using (hasDerivAt_pow 2 (0 : ℂ)).const_add (1 : ℂ)
    exact (hbase.cpow_const hslit (c := -(17 : ℂ) / 2 - 1)).continuousAt
  have h_cont_Q' : ContinuousAt Q' 0 := by
    unfold_let Q'
    fun_prop
  have h_cont_Q : ContinuousAt (fun w : ℂ => page2KernelPolyQuot (w ^ 2)) 0 :=
    (hasDerivAt_page2KernelPolyQuot_sq_aux 0).continuousAt
  have h_cont_h' : ContinuousAt h' 0 := by
    unfold_let h'
    exact (h_cont_Q'.mul h_cont_cpow1).add
      (h_cont_Q.mul ((continuousAt_const.mul h_cont_cpow2).mul (continuousAt_const.mul continuousAt_id)))
  have hd_term1 : HasDerivAt (fun w : ℂ => 2 * w * h w) (2 * h 0) 0 := by
    have hlin : HasDerivAt (fun w : ℂ => 2 * w) 2 0 := by
      simpa using (hasDerivAt_id (0 : ℂ)).const_mul (2 : ℂ)
    have hmul := hlin.mul (hh_deriv 0 (by simp))
    simpa using hmul
  have hd_term2 : HasDerivAt (fun w : ℂ => w ^ 2 * h' w) 0 0 := by
    rw [hasDerivAt_iff_tendsto_slope_zero]
    have h_eq_sl : (fun t : ℂ => t⁻¹ • ((0 + t) ^ 2 * h' (0 + t) - (0 : ℂ) ^ 2 * h' 0)) =ᶠ[nhdsWithin 0 {(0 : ℂ)}ᶜ]
        (fun t : ℂ => t * h' t) := by
      filter_upwards [self_mem_nhdsWithin] with t ht
      have ht0 : t ≠ 0 := Set.mem_compl_singleton_iff.mp ht
      simp only [zero_add, zero_pow (by norm_num : 2 ≠ 0), zero_mul, sub_zero, smul_eq_mul]
      field_simp [ht0]
      ring
    refine Filter.Tendsto.congr' h_eq_sl.symm ?_
    have hlim : Filter.Tendsto (fun t : ℂ => t * h' t) (nhds 0) (nhds (0 * h' 0)) :=
      continuousAt_id.mul h_cont_h'
    simpa using hlim.mono_left nhdsWithin_le_nhds
  have hd2 : deriv (deriv page2KernelFC) 0 = 2 * h 0 := by
    rw [hev.deriv_eq]
    have hsum := hd_term1.add hd_term2
    simpa using hsum.deriv
  have hh0 : h 0 = -(81 : ℂ) / 64 := by
    simp only [h, page2KernelPolyQuot]
    norm_num
  refine ⟨hd0, ?_⟩
  rw [hd2, hh0]
  norm_num

private theorem moebius_mul_coprime_sq_aux (b e : ℕ) :
    (ArithmeticFunction.moebius (b * e) : ℝ) * (ArithmeticFunction.moebius e : ℝ) =
      if Nat.Coprime e b then
        (ArithmeticFunction.moebius b : ℝ) * ((ArithmeticFunction.moebius e : ℝ) ^ 2)
      else 0 := by
  by_cases hcop : Nat.Coprime e b
  · rw [if_pos hcop]
    rw [ArithmeticFunction.isMultiplicative_moebius.map_mul_of_coprime hcop.symm]
    push_cast
    ring
  · rw [if_neg hcop]
    have hnot : ¬Squarefree (b * e) := by
      intro hsq
      have hgcd_ne : Nat.gcd e b ≠ 1 := hcop
      obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd hgcd_ne
      have hpe : p ∣ e := dvd_trans hpd (Nat.gcd_dvd_left e b)
      have hpb : p ∣ b := dvd_trans hpd (Nat.gcd_dvd_right e b)
      exact hp.not_unit (hsq p (mul_dvd_mul hpb hpe))
    rw [ArithmeticFunction.moebius_eq_zero_of_not_squarefree hnot]
    simp

private theorem moebius_sq_prod_coprime_aux (b e : ℕ) :
    (ArithmeticFunction.moebius b : ℝ) *
        (if Nat.Coprime e b then (ArithmeticFunction.moebius e : ℝ) ^ 2 else 0) =
      (ArithmeticFunction.moebius b : ℝ) * (ArithmeticFunction.moebius (b * e) : ℝ) ^ 2 := by
  by_cases hcop : Nat.Coprime e b
  · rw [if_pos hcop]
    rw [ArithmeticFunction.isMultiplicative_moebius.map_mul_of_coprime hcop.symm]
    push_cast
    have hcb : (ArithmeticFunction.moebius b : ℝ) ^ 3 = (ArithmeticFunction.moebius b : ℝ) := by
      rcases ArithmeticFunction.moebius_eq_or b with h0 | h1 | hm1
      · simp [h0]
      · simp [h1]
      · rw [hm1]; norm_num
    calc (ArithmeticFunction.moebius b : ℝ) * (ArithmeticFunction.moebius e : ℝ) ^ 2
        = ((ArithmeticFunction.moebius b : ℝ) ^ 3) * (ArithmeticFunction.moebius e : ℝ) ^ 2 := by
            rw [hcb]
      _ = (ArithmeticFunction.moebius b : ℝ) *
            ((ArithmeticFunction.moebius b : ℝ) * (ArithmeticFunction.moebius e : ℝ)) ^ 2 := by
            ring
  · rw [if_neg hcop, mul_zero]
    have hnot : ¬Squarefree (b * e) := by
      intro hsq
      obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd hcop
      exact hp.not_unit (hsq p (mul_dvd_mul (dvd_trans hpd (Nat.gcd_dvd_right e b))
        (dvd_trans hpd (Nat.gcd_dvd_left e b))))
    rw [ArithmeticFunction.moebius_eq_zero_of_not_squarefree hnot]
    simp

private theorem bandLimitCoeffA_isMultiplicative_aux :
    bandLimitCoeffA.IsMultiplicative := by
  refine ⟨?_, ?_⟩
  · simp [bandLimitCoeffA]
  · intro m n hcop
    by_cases hm : m = 0
    · subst hm; simp [bandLimitCoeffA]
    by_cases hn : n = 0
    · subst hn; simp [bandLimitCoeffA]
    have hmn : m * n ≠ 0 := mul_ne_zero hm hn
    simp only [bandLimitCoeffA, ArithmeticFunction.coe_mk, hm, hn, hmn, ite_false]
    rw [Nat.primeFactors_mul hm hn, Finset.prod_union hcop.disjoint_primeFactors]

private theorem bandLimitCoeffA_prime_pow_aux {p k : ℕ} (hp : Nat.Prime p) (hk : 1 ≤ k) :
    bandLimitCoeffA (p ^ k) = 1 / ((p : ℝ) + 1) := by
  have hk0 : k ≠ 0 := by omega
  have hpk0 : p ^ k ≠ 0 := pow_ne_zero k hp.ne_zero
  simp only [bandLimitCoeffA, ArithmeticFunction.coe_mk, hpk0, ite_false]
  rw [Nat.primeFactors_pow p hk0, hp.primeFactors, Finset.prod_singleton]

private theorem bandLimitInvB_isMultiplicative_aux :
    bandLimitInvB.IsMultiplicative := by
  refine ⟨?_, ?_⟩
  · simp [bandLimitInvB]
  · intro m n hcop
    by_cases hm : m = 0
    · subst hm; simp [bandLimitInvB]
    by_cases hn : n = 0
    · subst hn; simp [bandLimitInvB]
    have hmn : m * n ≠ 0 := mul_ne_zero hm hn
    simp only [bandLimitInvB, ArithmeticFunction.coe_mk, hm, hn, hmn, ite_false]
    rw [Nat.primeFactors_mul hm hn, Finset.prod_union hcop.disjoint_primeFactors]
    congr 1
    · refine Finset.prod_congr rfl fun p hp => ?_
      have hp_not_n : p ∉ n.primeFactors := Finset.disjoint_left.mp hcop.disjoint_primeFactors hp
      have hfn : n.factorization p = 0 := by
        by_contra hne
        exact hp_not_n (Nat.mem_primeFactors.mpr ⟨Nat.prime_of_mem_primeFactors hp,
          Nat.dvd_of_factorization_pos hne, hn⟩)
      rw [Nat.factorization_mul hm hn, Finsupp.add_apply, hfn, add_zero]
    · refine Finset.prod_congr rfl fun p hp => ?_
      have hp_not_m : p ∉ m.primeFactors := Finset.disjoint_right.mp hcop.disjoint_primeFactors hp
      have hfm : m.factorization p = 0 := by
        by_contra hne
        exact hp_not_m (Nat.mem_primeFactors.mpr ⟨Nat.prime_of_mem_primeFactors hp,
          Nat.dvd_of_factorization_pos hne, hm⟩)
      rw [Nat.factorization_mul hm hn, Finsupp.add_apply, hfm, zero_add]

private theorem bandLimitInvB_prime_pow_aux {p k : ℕ} (hp : Nat.Prime p) (hk : 1 ≤ k) :
    bandLimitInvB (p ^ k) = -(1 / ((p : ℝ) + 1)) * ((p : ℝ) / ((p : ℝ) + 1)) ^ (k - 1) := by
  have hk0 : k ≠ 0 := by omega
  have hpk0 : p ^ k ≠ 0 := pow_ne_zero k hp.ne_zero
  simp only [bandLimitInvB, ArithmeticFunction.coe_mk, hpk0, ite_false]
  rw [Nat.primeFactors_pow p hk0, hp.primeFactors, Finset.prod_singleton,
    hp.factorization_pow, Finsupp.single_eq_same]

private theorem bandMobiusEulerU_isMultiplicative_aux :
    bandMobiusEulerU.IsMultiplicative := by
  refine ⟨?_, ?_⟩
  · simp [bandMobiusEulerU]
  · intro m n hcop
    by_cases hm : m = 0
    · subst hm; simp [bandMobiusEulerU]
    by_cases hn : n = 0
    · subst hn; simp [bandMobiusEulerU]
    have hmn : m * n ≠ 0 := mul_ne_zero hm hn
    simp only [bandMobiusEulerU, ArithmeticFunction.coe_mk, hm, hn, hmn, ite_false]
    rw [ArithmeticFunction.isMultiplicative_moebius.map_mul_of_coprime hcop,
      Nat.primeFactors_mul hm hn, Finset.prod_union hcop.disjoint_primeFactors]
    push_cast
    ring

private theorem bandMobiusEulerU_mul_zeta_eq_A_aux :
    bandMobiusEulerU * (ArithmeticFunction.zeta : ArithmeticFunction ℝ) = bandLimitCoeffA := by
  have hmulL : (bandMobiusEulerU * (ArithmeticFunction.zeta : ArithmeticFunction ℝ)).IsMultiplicative :=
    bandMobiusEulerU_isMultiplicative_aux.mul (ArithmeticFunction.isMultiplicative_zeta.natCast)
  rw [ArithmeticFunction.IsMultiplicative.eq_iff_eq_on_prime_powers _ hmulL bandLimitCoeffA
    bandLimitCoeffA_isMultiplicative_aux]
  intro p k hp
  cases k with
  | zero =>
    rw [pow_zero, hmulL.map_one, bandLimitCoeffA_isMultiplicative_aux.map_one]
  | succ m =>
    rw [mul_comm, ArithmeticFunction.coe_zeta_mul_apply, Nat.divisors_prime_pow hp,
      Finset.sum_map, Finset.sum_range_succ']
    simp only [Function.Embedding.coeFn_mk, pow_zero, bandMobiusEulerU_isMultiplicative_aux.map_one]
    rw [Finset.sum_range_succ']
    have htail : ∑ x ∈ Finset.range m, bandMobiusEulerU (p ^ (x + 1 + 1)) = 0 := by
      refine Finset.sum_eq_zero fun x _ => ?_
      have hne0 : p ^ (x + 1 + 1) ≠ 0 := pow_ne_zero _ hp.ne_zero
      have hnsq : ¬Squarefree (p ^ (x + 1 + 1)) := by
        intro hsq
        have hdvd : p * p ∣ p ^ (x + 1 + 1) := by
          have : p ^ (x + 1 + 1) = p * p * p ^ x := by ring
          rw [this]
          exact dvd_mul_right _ _
        exact hp.not_unit (hsq p hdvd)
      simp only [bandMobiusEulerU, ArithmeticFunction.coe_mk, hne0, ite_false,
        ArithmeticFunction.moebius_eq_zero_of_not_squarefree hnsq, Int.cast_zero, zero_mul]
    rw [htail, zero_add]
    have hp1 : bandMobiusEulerU (p ^ 1) = -((p : ℝ) / ((p : ℝ) + 1)) := by
      rw [pow_one]
      simp only [bandMobiusEulerU, ArithmeticFunction.coe_mk, hp.ne_zero, ite_false,
        ArithmeticFunction.moebius_apply_prime hp, hp.primeFactors, Finset.prod_singleton]
      norm_num
    rw [hp1, bandLimitCoeffA_prime_pow_aux hp (Nat.succ_pos m)]
    have hp_pos : (p : ℝ) + 1 ≠ 0 := by positivity
    field_simp [hp_pos]

private theorem bandLimitCoeffA_mul_invB_eq_one_aux :
    bandLimitCoeffA * bandLimitInvB = 1 := by
  have hmulL : (bandLimitCoeffA * bandLimitInvB).IsMultiplicative :=
    bandLimitCoeffA_isMultiplicative_aux.mul bandLimitInvB_isMultiplicative_aux
  rw [ArithmeticFunction.IsMultiplicative.eq_iff_eq_on_prime_powers _ hmulL 1
    ArithmeticFunction.isMultiplicative_one]
  intro p m hp
  cases m with
  | zero =>
    rw [pow_zero, hmulL.map_one, ArithmeticFunction.one_apply]
    simp
  | succ k =>
    rw [ArithmeticFunction.one_apply_ne (by
      intro h1
      have : p ^ (k + 1) ≥ 2 := by
        calc 2 ≤ p := hp.two_le
          _ = p ^ 1 := (pow_one p).symm
          _ ≤ p ^ (k + 1) := Nat.pow_le_pow_right hp.pos (Nat.succ_pos k)
      omega)]
    rw [ArithmeticFunction.mul_apply,
      Nat.sum_divisorsAntidiagonal (fun x y => bandLimitCoeffA x * bandLimitInvB y),
      Nat.divisors_prime_pow hp, Finset.sum_map]
    simp only [Function.Embedding.coeFn_mk]
    have hdiv_pow : ∀ j ∈ Finset.range (k + 2), p ^ (k + 1) / p ^ j = p ^ (k + 1 - j) := by
      intro j hj
      have hjle : j ≤ k + 1 := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
      exact Nat.pow_div hjle hp.pos
    rw [Finset.sum_congr rfl fun j hj => by rw [hdiv_pow j hj]]
    rw [Finset.sum_range_succ, Finset.sum_range_succ']
    simp only [Nat.sub_self, pow_zero, Nat.sub_zero,
      bandLimitCoeffA_isMultiplicative_aux.map_one, bandLimitInvB_isMultiplicative_aux.map_one,
      mul_one, one_mul]
    rw [bandLimitCoeffA_prime_pow_aux hp (Nat.succ_pos k),
      bandLimitInvB_prime_pow_aux hp (Nat.succ_pos k)]
    have hmid :
        ∑ x ∈ Finset.range k,
            bandLimitCoeffA (p ^ (x + 1)) * bandLimitInvB (p ^ (k + 1 - (x + 1))) =
          ∑ x ∈ Finset.range k,
            (1 / ((p : ℝ) + 1)) *
              (-(1 / ((p : ℝ) + 1)) * ((p : ℝ) / ((p : ℝ) + 1)) ^ (k - 1 - x)) := by
      refine Finset.sum_congr rfl fun x hx => ?_
      have hxlt : x < k := Finset.mem_range.mp hx
      have hsub : 1 ≤ k + 1 - (x + 1) := by omega
      rw [bandLimitCoeffA_prime_pow_aux hp (Nat.succ_pos x),
        bandLimitInvB_prime_pow_aux hp hsub]
      have hexp : k + 1 - (x + 1) - 1 = k - 1 - x := by omega
      rw [hexp]
    rw [hmid]
    set r : ℝ := (p : ℝ) / ((p : ℝ) + 1)
    have h1mr : 1 - r = 1 / ((p : ℝ) + 1) := by
      have hp1 : (p : ℝ) + 1 ≠ 0 := by positivity
      simp only [r]
      field_simp [hp1]
    have hgeom :
        ∑ x ∈ Finset.range k, (1 - r) * (-(1 - r) * r ^ (k - 1 - x)) =
          -(1 - r) * (1 - r ^ k) := by
      have hrew :
          ∑ x ∈ Finset.range k, (1 - r) * (-(1 - r) * r ^ (k - 1 - x)) =
            -(1 - r) * ((1 - r) * ∑ x ∈ Finset.range k, r ^ (k - 1 - x)) := by
        rw [Finset.mul_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl fun x _ => by ring
      rw [hrew]
      have hrev : ∑ x ∈ Finset.range k, r ^ (k - 1 - x) = ∑ x ∈ Finset.range k, r ^ x :=
        Finset.sum_range_reflect (fun x => r ^ x) k
      rw [hrev]
      have hgs : (1 - r) * ∑ x ∈ Finset.range k, r ^ x = 1 - r ^ k := by
        have h := geom_sum_mul_neg r k
        linarith
      rw [hgs]
    have hmid2 :
        ∑ x ∈ Finset.range k,
            (1 / ((p : ℝ) + 1)) * (-(1 / ((p : ℝ) + 1)) * r ^ (k - 1 - x)) =
          -(1 - r) * (1 - r ^ k) := by
      simpa only [h1mr] using hgeom
    rw [hmid2]
    have hksub : k + 1 - 1 = k := Nat.add_sub_cancel k 1
    rw [hksub, ← h1mr]
    ring

private theorem bandLimitCoeffA_nonneg_aux (n : ℕ) : 0 ≤ bandLimitCoeffA n := by
  by_cases hn : n = 0
  · subst hn; simp [bandLimitCoeffA]
  · simp only [bandLimitCoeffA, ArithmeticFunction.coe_mk, hn, ite_false]
    exact Finset.prod_nonneg fun p _ => by positivity

private theorem abs_bandLimitInvB_le_A_aux (n : ℕ) :
    |bandLimitInvB n| ≤ bandLimitCoeffA n := by
  by_cases hn : n = 0
  · subst hn; simp [bandLimitInvB, bandLimitCoeffA]
  · simp only [bandLimitInvB, bandLimitCoeffA, ArithmeticFunction.coe_mk, hn, ite_false]
    rw [Finset.abs_prod]
    refine Finset.prod_le_prod (fun p _ => abs_nonneg _) fun p _ => ?_
    have hp1 : (0 : ℝ) < (p : ℝ) + 1 := by positivity
    have hrat_nonneg : 0 ≤ (p : ℝ) / ((p : ℝ) + 1) := by positivity
    have hrat_le : (p : ℝ) / ((p : ℝ) + 1) ≤ 1 := by
      rw [div_le_one hp1]
      linarith
    rw [abs_mul, abs_neg, abs_of_nonneg (by positivity : 0 ≤ 1 / ((p : ℝ) + 1)),
      abs_pow, abs_of_nonneg hrat_nonneg]
    calc (1 / ((p : ℝ) + 1)) * ((p : ℝ) / ((p : ℝ) + 1)) ^ (n.factorization p - 1)
        ≤ (1 / ((p : ℝ) + 1)) * 1 ^ (n.factorization p - 1) :=
          mul_le_mul_of_nonneg_left (pow_le_pow_left hrat_nonneg hrat_le _) (by positivity)
      _ = 1 / ((p : ℝ) + 1) := by simp

private theorem summable_bandLimitCoeffA_div_sqrt_aux :
    Summable (fun n : ℕ => bandLimitCoeffA n / Real.sqrt (n : ℝ)) := by
  have hterm_nonneg : ∀ n : ℕ, 0 ≤ bandLimitCoeffA n / Real.sqrt (n : ℝ) := fun n =>
    div_nonneg (bandLimitCoeffA_nonneg_aux n) (Real.sqrt_nonneg _)
  have hs32 : Summable (fun m : ℕ => ((m : ℝ) ^ (3 / 2 : ℝ))⁻¹) := by
    have h := Real.summable_nat_rpow_inv.mpr (by norm_num : (1 : ℝ) < 3 / 2)
    simpa using h
  let B : ℝ := Real.exp (4 * ∑' m : ℕ, ((m : ℝ) ^ (3 / 2 : ℝ))⁻¹)
  refine summable_of_sum_range_le hterm_nonneg (c := B) fun N => ?_
  let P : Finset ℕ := (Finset.range N).filter Nat.Prime
  let factor : ℕ → ℝ := fun p =>
    1 + (1 / ((p : ℝ) + 1)) * ∑ k ∈ Finset.Icc 1 N, ((Real.sqrt (p : ℝ))⁻¹) ^ k
  have h_sum_le_prod :
      ∑ n ∈ Finset.range N, bandLimitCoeffA n / Real.sqrt (n : ℝ) ≤ ∏ p ∈ P, factor p := by
    let g : ℕ → ℕ → ℝ := fun p k =>
      if k = 0 then 1 else (1 / ((p : ℝ) + 1)) * ((Real.sqrt (p : ℝ))⁻¹) ^ k
    have hfac_eq : ∀ p ∈ P, factor p = ∑ k ∈ Finset.range (N + 1), g p k := by
      intro p _
      have htail : ∑ k ∈ Finset.range N, g p (k + 1) =
          (1 / ((p : ℝ) + 1)) * ∑ k ∈ Finset.Icc 1 N, ((Real.sqrt (p : ℝ))⁻¹) ^ k := by
        rw [Finset.mul_sum]
        refine Finset.sum_bij (fun k _ => k + 1)
          (fun k hk => Finset.mem_Icc.mpr ⟨Nat.succ_pos k, Finset.mem_range.mp hk⟩)
          (fun _ _ _ _ h => Nat.succ.inj h)
          (fun m hm => ⟨m - 1, Finset.mem_range.mpr (by have := Finset.mem_Icc.mp hm; omega),
            by dsimp only; have := Finset.mem_Icc.mp hm; omega⟩)
          (fun k _ => by simp [g])
      rw [Finset.sum_range_succ', htail, add_comm]
      simp [factor, g]
    rw [Finset.prod_congr rfl hfac_eq, Finset.prod_sum]
    let expFn : ℕ → (p : ℕ) → p ∈ P → ℕ := fun n p _ => min (n.factorization p) N
    have h_nz : ∑ n ∈ Finset.range N, bandLimitCoeffA n / Real.sqrt (n : ℝ) =
        ∑ n ∈ (Finset.range N).filter (fun n => 1 ≤ n), bandLimitCoeffA n / Real.sqrt (n : ℝ) := by
      symm
      refine Finset.sum_subset (Finset.filter_subset _ _) fun n hn hnf => ?_
      have hn0 : n = 0 := by
        simp only [Finset.mem_filter, hn, true_and, not_le] at hnf
        omega
      subst hn0
      simp [bandLimitCoeffA]
    rw [h_nz]
    have h_le_exp : ∀ n ∈ (Finset.range N).filter (fun n => 1 ≤ n),
        ∀ p ∈ P, n.factorization p ≤ N := by
      intro n hn p hpP
      have hnN : n < N := Finset.mem_range.mp (Finset.mem_filter.mp hn).1
      have hp : Nat.Prime p := (Finset.mem_filter.mp hpP).2
      have hn0 : n ≠ 0 := by have := (Finset.mem_filter.mp hn).2; omega
      have hle : n.factorization p ≤ n := by
        by_cases hd : p ∣ n
        · have h1 : p ^ (n.factorization p) ≤ n :=
            Nat.le_of_dvd (Finset.mem_filter.mp hn).2 ((hp.pow_dvd_iff_le_factorization hn0).mpr le_rfl)
          have h2 : n.factorization p < 2 ^ (n.factorization p) := Nat.lt_two_pow _
          have h3 : 2 ^ (n.factorization p) ≤ p ^ (n.factorization p) :=
            Nat.pow_le_pow_left hp.two_le _
          omega
        · rw [Nat.factorization_eq_zero_of_not_dvd hd]; omega
      omega
    have h_term_eq : ∀ n ∈ (Finset.range N).filter (fun n => 1 ≤ n),
        bandLimitCoeffA n / Real.sqrt (n : ℝ) = ∏ p ∈ P.attach, g p.1 (expFn n p.1 p.2) := by
      intro n hn
      have hnN : n < N := Finset.mem_range.mp (Finset.mem_filter.mp hn).1
      have hn1 : 1 ≤ n := (Finset.mem_filter.mp hn).2
      have hn0 : n ≠ 0 := by omega
      have hpf_sub : n.primeFactors ⊆ P := by
        intro q hq
        have hqP : Nat.Prime q := Nat.prime_of_mem_primeFactors hq
        have hq_le : q ≤ n := Nat.le_of_dvd (by omega) (Nat.dvd_of_mem_primeFactors hq)
        exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), hqP⟩
      have hprod_split :
          ∏ p ∈ P.attach, g p.1 (expFn n p.1 p.2) = ∏ p ∈ P, g p (n.factorization p) := by
        rw [← Finset.prod_attach P (fun p => g p (n.factorization p))]
        refine Finset.prod_congr rfl fun p _ => ?_
        simp only [expFn, min_eq_left (h_le_exp n hn p.1 p.2)]
      rw [hprod_split]
      have hprod_pf :
          ∏ p ∈ P, g p (n.factorization p) = ∏ p ∈ n.primeFactors, g p (n.factorization p) := by
        symm
        refine Finset.prod_subset hpf_sub fun p hpP hpnot => ?_
        have hfz : n.factorization p = 0 := by
          apply Nat.factorization_eq_zero_of_not_dvd
          intro hd
          exact hpnot (Nat.mem_primeFactors.mpr ⟨(Finset.mem_filter.mp hpP).2, hd, hn0⟩)
        simp [g, hfz]
      rw [hprod_pf]
      have hpf_prod :
          ∏ p ∈ n.primeFactors, g p (n.factorization p) =
            (∏ p ∈ n.primeFactors, (1 / ((p : ℝ) + 1))) *
              ∏ p ∈ n.primeFactors, ((Real.sqrt (p : ℝ))⁻¹) ^ (n.factorization p) := by
        rw [← Finset.prod_mul_distrib]
        refine Finset.prod_congr rfl fun p hp => ?_
        have hpos : n.factorization p ≠ 0 := by
          intro hz
          have h1 := Nat.mem_primeFactors.mp hp
          have h2 := Nat.Prime.factorization_pos_of_dvd h1.1 hn0 h1.2.1
          omega
        simp [g, hpos]
      rw [hpf_prod]
      have hsqrt_prod :
          ∏ p ∈ n.primeFactors, ((Real.sqrt (p : ℝ))⁻¹) ^ (n.factorization p) =
            (Real.sqrt (n : ℝ))⁻¹ := by
        have hfactor_n : (n : ℝ) = ∏ p ∈ n.primeFactors, ((p : ℝ) ^ (n.factorization p)) := by
          have hnat : n = n.factorization.prod (· ^ ·) := (Nat.factorization_prod_pow_eq_self hn0).symm
          have hnat2 : n = ∏ p ∈ n.primeFactors, p ^ (n.factorization p) := by
            simpa [Finsupp.prod, Nat.support_factorization] using hnat
          exact_mod_cast hnat2
        have hsq : Real.sqrt (n : ℝ) = ∏ p ∈ n.primeFactors, (Real.sqrt (p : ℝ)) ^ (n.factorization p) := by
          rw [hfactor_n]
          induction n.primeFactors using Finset.cons_induction with
          | empty => simp
          | cons a s has ih =>
            rw [Finset.prod_cons, Finset.prod_cons, Real.sqrt_mul (by positivity), ih]
            congr 1
            exact sqrt_pow_tc066r_aux (by positivity) _
        rw [hsq, ← Finset.prod_inv_distrib]
        refine Finset.prod_congr rfl fun p _ => inv_pow _ _
      rw [hsqrt_prod, ← div_eq_mul_inv]
      simp only [bandLimitCoeffA, ArithmeticFunction.coe_mk, hn0, ite_false]
    have h_inj : Set.InjOn expFn ((Finset.range N).filter (fun n => 1 ≤ n)) := by
      intro m hm n hn hEq
      have hm0 : m ≠ 0 := by have := (Finset.mem_filter.mp hm).2; omega
      have hn0 : n ≠ 0 := by have := (Finset.mem_filter.mp hn).2; omega
      have hmN : m < N := Finset.mem_range.mp (Finset.mem_filter.mp hm).1
      have hnN : n < N := Finset.mem_range.mp (Finset.mem_filter.mp hn).1
      refine Nat.eq_of_factorization_eq hm0 hn0 fun q => ?_
      by_cases hqP : q ∈ P
      · have hval : expFn m q hqP = expFn n q hqP := by rw [hEq]
        simp only [expFn, min_eq_left (h_le_exp m hm q hqP),
          min_eq_left (h_le_exp n hn q hqP)] at hval
        exact hval
      · have hmq : m.factorization q = 0 := by
          by_contra hne
          have hqpr : Nat.Prime q :=
            Nat.prime_of_mem_primeFactors (Nat.support_factorization m ▸ Finsupp.mem_support_iff.mpr hne)
          have hqdvd : q ∣ m := Nat.dvd_of_factorization_pos hne
          have hqle : q ≤ m := Nat.le_of_dvd (by omega) hqdvd
          exact hqP (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), hqpr⟩)
        have hnq : n.factorization q = 0 := by
          by_contra hne
          have hqpr : Nat.Prime q :=
            Nat.prime_of_mem_primeFactors (Nat.support_factorization n ▸ Finsupp.mem_support_iff.mpr hne)
          have hqdvd : q ∣ n := Nat.dvd_of_factorization_pos hne
          have hqle : q ≤ n := Nat.le_of_dvd (by omega) hqdvd
          exact hqP (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), hqpr⟩)
        rw [hmq, hnq]
    calc ∑ n ∈ (Finset.range N).filter (fun n => 1 ≤ n), bandLimitCoeffA n / Real.sqrt (n : ℝ)
        = ∑ n ∈ (Finset.range N).filter (fun n => 1 ≤ n), ∏ p ∈ P.attach, g p.1 (expFn n p.1 p.2) :=
          Finset.sum_congr rfl h_term_eq
      _ = ∑ f ∈ ((Finset.range N).filter (fun n => 1 ≤ n)).image expFn,
            ∏ p ∈ P.attach, g p.1 (f p.1 p.2) :=
          (Finset.sum_image (f := fun f : (p : ℕ) → p ∈ P → ℕ => ∏ p ∈ P.attach, g p.1 (f p.1 p.2)) h_inj).symm
      _ ≤ _ := by
          refine Finset.sum_le_sum_of_subset_of_nonneg ?_ fun f _ _ =>
            Finset.prod_nonneg fun p _ => ?_
          · intro f hf
            rcases Finset.mem_image.mp hf with ⟨n, _, rfl⟩
            rw [Finset.mem_pi]
            intro p _
            exact Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.min_le_right _ _))
          · dsimp only [g]
            split_ifs <;> positivity
  have h_prod_le_exp : ∏ p ∈ P, factor p ≤ B := by
    have hfac_le : ∀ p ∈ P, factor p ≤ Real.exp (4 * ((p : ℝ) ^ (3 / 2 : ℝ))⁻¹) := by
      intro p hp
      have hp2 : (2 : ℝ) ≤ (p : ℝ) := by exact_mod_cast (Finset.mem_filter.mp hp).2.two_le
      have hsp_gt : (1 : ℝ) < Real.sqrt (p : ℝ) := by
        rw [Real.lt_sqrt zero_le_one]
        linarith
      have hsp_pos : 0 < Real.sqrt (p : ℝ) := by linarith
      set r : ℝ := (Real.sqrt (p : ℝ))⁻¹
      have hr0 : 0 ≤ r := by positivity
      have hr1 : r < 1 := inv_lt_one hsp_gt
      have hgeom : ∑ k ∈ Finset.Icc 1 N, r ^ k ≤ r / (1 - r) := by
        have hrew : ∑ k ∈ Finset.Icc 1 N, r ^ k = r * ∑ k ∈ Finset.range N, r ^ k := by
          rw [Finset.mul_sum]
          refine Finset.sum_bij (fun k _ => k - 1)
            (fun k hk => Finset.mem_range.mpr (by dsimp only; have := Finset.mem_Icc.mp hk; omega))
            (fun a ha b hb h => by
              dsimp only at h; have := Finset.mem_Icc.mp ha; have := Finset.mem_Icc.mp hb; omega)
            (fun k hk => ⟨k + 1, Finset.mem_Icc.mpr ⟨Nat.succ_pos k, Finset.mem_range.mp hk⟩,
              Nat.add_sub_cancel k 1⟩)
            (fun k hk => by
              have hk1 : 1 ≤ k := (Finset.mem_Icc.mp hk).1
              calc r ^ k = r ^ (k - 1 + 1) := by congr 1; omega
                _ = r * r ^ (k - 1) := by rw [pow_succ, mul_comm])
        rw [hrew, geom_sum_eq hr1.ne]
        have h1mr : 0 < 1 - r := sub_pos.mpr hr1
        have hnum : (r ^ N - 1) / (r - 1) = (1 - r ^ N) / (1 - r) := by
          rw [← neg_div_neg_eq]; ring_nf
        rw [hnum]
        have hrN : 0 ≤ r ^ N := pow_nonneg hr0 N
        have hle1 : (1 - r ^ N) / (1 - r) ≤ 1 / (1 - r) :=
          div_le_div_of_nonneg_right (by linarith) h1mr.le
        calc r * ((1 - r ^ N) / (1 - r)) ≤ r * (1 / (1 - r)) :=
              mul_le_mul_of_nonneg_left hle1 hr0
          _ = r / (1 - r) := by ring
      have hr_ratio : r / (1 - r) = 1 / (Real.sqrt (p : ℝ) - 1) := by
        simp only [r]
        have hne1 : Real.sqrt (p : ℝ) ≠ 0 := hsp_pos.ne'
        have hne2 : Real.sqrt (p : ℝ) - 1 ≠ 0 := (sub_pos.mpr hsp_gt).ne'
        field_simp [hne1, hne2]
      have hsp_lb : Real.sqrt (p : ℝ) / 4 ≤ Real.sqrt (p : ℝ) - 1 := by
        have h43 : (4 : ℝ) / 3 ≤ Real.sqrt (p : ℝ) := by
          rw [Real.le_sqrt (by norm_num) (by positivity)]
          nlinarith
        linarith
      have hterm_le :
          (1 / ((p : ℝ) + 1)) * ∑ k ∈ Finset.Icc 1 N, r ^ k ≤
            4 * ((p : ℝ) ^ (3 / 2 : ℝ))⁻¹ := by
        have hp32 : (p : ℝ) * Real.sqrt (p : ℝ) = (p : ℝ) ^ (3 / 2 : ℝ) := by
          rw [Real.sqrt_eq_rpow]
          have : (p : ℝ) * (p : ℝ) ^ (1 / 2 : ℝ) = (p : ℝ) ^ (1 : ℝ) * (p : ℝ) ^ (1 / 2 : ℝ) := by
            rw [Real.rpow_one]
          rw [this, ← Real.rpow_add (by linarith)]
          norm_num
        have hden_le : (p : ℝ) * (Real.sqrt (p : ℝ) / 4) ≤ ((p : ℝ) + 1) * (Real.sqrt (p : ℝ) - 1) := by
          have h1 : (p : ℝ) ≤ (p : ℝ) + 1 := by linarith
          exact mul_le_mul h1 hsp_lb (by positivity) (by positivity)
        calc (1 / ((p : ℝ) + 1)) * ∑ k ∈ Finset.Icc 1 N, r ^ k
            ≤ (1 / ((p : ℝ) + 1)) * (1 / (Real.sqrt (p : ℝ) - 1)) := by
              rw [← hr_ratio]
              exact mul_le_mul_of_nonneg_left hgeom (by positivity)
          _ = 1 / (((p : ℝ) + 1) * (Real.sqrt (p : ℝ) - 1)) := by rw [one_div_mul_one_div]
          _ ≤ 1 / ((p : ℝ) * (Real.sqrt (p : ℝ) / 4)) := by
              exact one_div_le_one_div_of_le (by positivity) hden_le
          _ = 4 * ((p : ℝ) * Real.sqrt (p : ℝ))⁻¹ := by ring
          _ = 4 * ((p : ℝ) ^ (3 / 2 : ℝ))⁻¹ := by rw [hp32]
      calc factor p = 1 + (1 / ((p : ℝ) + 1)) * ∑ k ∈ Finset.Icc 1 N, r ^ k := rfl
        _ ≤ 1 + 4 * ((p : ℝ) ^ (3 / 2 : ℝ))⁻¹ := by linarith
        _ ≤ Real.exp (4 * ((p : ℝ) ^ (3 / 2 : ℝ))⁻¹) := by
            simpa [add_comm] using Real.add_one_le_exp (4 * ((p : ℝ) ^ (3 / 2 : ℝ))⁻¹)
    calc ∏ p ∈ P, factor p
        ≤ ∏ p ∈ P, Real.exp (4 * ((p : ℝ) ^ (3 / 2 : ℝ))⁻¹) :=
          Finset.prod_le_prod (fun p _ => by
            dsimp only [factor]; positivity) hfac_le
      _ = Real.exp (∑ p ∈ P, 4 * ((p : ℝ) ^ (3 / 2 : ℝ))⁻¹) := (Real.exp_sum _ _).symm
      _ = Real.exp (4 * ∑ p ∈ P, ((p : ℝ) ^ (3 / 2 : ℝ))⁻¹) := by rw [Finset.mul_sum]
      _ ≤ Real.exp (4 * ∑' m : ℕ, ((m : ℝ) ^ (3 / 2 : ℝ))⁻¹) := by
          refine Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left ?_ (by norm_num))
          exact sum_le_tsum P (fun m _ => by positivity) hs32
  exact le_trans h_sum_le_prod h_prod_le_exp

private theorem summable_abs_bandLimitInvB_div_sqrt_aux :
    Summable (fun n : ℕ => |bandLimitInvB n| / Real.sqrt (n : ℝ)) :=
  Summable.of_nonneg_of_le
    (fun _ => div_nonneg (abs_nonneg _) (Real.sqrt_nonneg _))
    (fun n => div_le_div_of_nonneg_right (abs_bandLimitInvB_le_A_aux n) (Real.sqrt_nonneg _))
    summable_bandLimitCoeffA_div_sqrt_aux

private theorem dirichlet_tsum_inversion_aux
    (f g : ArithmeticFunction ℝ)
    (hfg : f * g = 1)
    (hf : Summable (fun n : ℕ => |f n| / Real.sqrt (n : ℝ)))
    (hg : Summable (fun n : ℕ => |g n| / Real.sqrt (n : ℝ)))
    (U V : ℝ → ℝ) (c : ℝ) (hc : c ≠ 0)
    (hU_bdd : ∃ M : ℝ, ∀ y : ℝ, 0 < y → |U y| ≤ M)
    (hV_eq : ∀ X : ℝ, 0 < X → V X = c * ∑' n : ℕ, (g n / Real.sqrt (n : ℝ)) * U (X / (n : ℝ))) :
    (∃ M_V : ℝ, ∀ X : ℝ, 0 < X → |V X| ≤ M_V) ∧
    (∀ X : ℝ, 0 < X → U X = c⁻¹ * ∑' m : ℕ, (f m / Real.sqrt (m : ℝ)) * V (X / (m : ℝ))) := by
  rcases hU_bdd with ⟨M, hM⟩
  have hM0 : 0 ≤ M := le_trans (abs_nonneg (U 1)) (hM 1 zero_lt_one)
  have h_inner_sum : ∀ X : ℝ, 0 < X →
      Summable (fun n : ℕ => (g n / Real.sqrt (n : ℝ)) * U (X / (n : ℝ))) := by
    intro X hX
    refine Summable.of_norm_bounded (fun n => (|g n| / Real.sqrt (n : ℝ)) * M) (hg.mul_right M) fun n => ?_
    by_cases hn : n = 0
    · subst hn; simp [g.map_zero]
    · have hXn : 0 < X / (n : ℝ) := div_pos hX (Nat.cast_pos.mpr (Nat.pos_of_ne_zero hn))
      rw [Real.norm_eq_abs, abs_mul, abs_div, abs_of_nonneg (Real.sqrt_nonneg _)]
      exact mul_le_mul_of_nonneg_left (hM _ hXn) (div_nonneg (abs_nonneg _) (Real.sqrt_nonneg _))
  have hV_bdd : ∀ X : ℝ, 0 < X → |V X| ≤ |c| * (∑' n : ℕ, |g n| / Real.sqrt (n : ℝ)) * M := by
    intro X hX
    rw [hV_eq X hX, abs_mul]
    have h1 : |∑' n : ℕ, (g n / Real.sqrt (n : ℝ)) * U (X / (n : ℝ))| ≤
        ∑' n : ℕ, (|g n| / Real.sqrt (n : ℝ)) * M := by
      calc |∑' n : ℕ, (g n / Real.sqrt (n : ℝ)) * U (X / (n : ℝ))|
          ≤ ∑' n : ℕ, |(g n / Real.sqrt (n : ℝ)) * U (X / (n : ℝ))| := by
            simpa only [Real.norm_eq_abs] using norm_tsum_le_tsum_norm (h_inner_sum X hX).norm
        _ ≤ ∑' n : ℕ, (|g n| / Real.sqrt (n : ℝ)) * M := by
            refine tsum_le_tsum (fun n => ?_) (h_inner_sum X hX).abs (hg.mul_right M)
            by_cases hn : n = 0
            · subst hn; simp [g.map_zero]
            · have hXn : 0 < X / (n : ℝ) := div_pos hX (Nat.cast_pos.mpr (Nat.pos_of_ne_zero hn))
              rw [abs_mul, abs_div, abs_of_nonneg (Real.sqrt_nonneg _)]
              exact mul_le_mul_of_nonneg_left (hM _ hXn) (div_nonneg (abs_nonneg _) (Real.sqrt_nonneg _))
    rw [tsum_mul_right] at h1
    calc |c| * |∑' n : ℕ, (g n / Real.sqrt (n : ℝ)) * U (X / (n : ℝ))|
        ≤ |c| * ((∑' n : ℕ, |g n| / Real.sqrt (n : ℝ)) * M) :=
          mul_le_mul_of_nonneg_left h1 (abs_nonneg c)
      _ = |c| * (∑' n : ℕ, |g n| / Real.sqrt (n : ℝ)) * M := by ring
  refine ⟨⟨|c| * (∑' n : ℕ, |g n| / Real.sqrt (n : ℝ)) * M, hV_bdd⟩, ?_⟩
  intro X hX
  let F : ℕ × ℕ → ℝ := fun p =>
    (f p.1 / Real.sqrt (p.1 : ℝ)) * ((g p.2 / Real.sqrt (p.2 : ℝ)) * U (X / ((p.1 * p.2 : ℕ) : ℝ)))
  have hF_abs_dom : Summable (fun p : ℕ × ℕ => (|f p.1| / Real.sqrt (p.1 : ℝ)) * ((|g p.2| / Real.sqrt (p.2 : ℝ)) * M)) := by
    exact hf.mul_of_nonneg (hg.mul_right M)
      (fun m => div_nonneg (abs_nonneg _) (Real.sqrt_nonneg _))
      (fun n => mul_nonneg (div_nonneg (abs_nonneg _) (Real.sqrt_nonneg _)) hM0)
  have hF_sum : Summable F := by
    refine Summable.of_norm_bounded _ hF_abs_dom fun p => ?_
    by_cases hp1 : p.1 = 0
    · simp [F, hp1, f.map_zero]
    by_cases hp2 : p.2 = 0
    · simp [F, hp2, g.map_zero]
    have hXmn : 0 < X / ((p.1 * p.2 : ℕ) : ℝ) :=
      div_pos hX (Nat.cast_pos.mpr (Nat.mul_pos (Nat.pos_of_ne_zero hp1) (Nat.pos_of_ne_zero hp2)))
    simp only [F, Real.norm_eq_abs, abs_mul, abs_div, abs_of_nonneg (Real.sqrt_nonneg _)]
    refine mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_left (hM _ hXmn) (div_nonneg (abs_nonneg _) (Real.sqrt_nonneg _)))
      (div_nonneg (abs_nonneg _) (Real.sqrt_nonneg _))
  have hstep1 :
      ∑' m : ℕ, (f m / Real.sqrt (m : ℝ)) * V (X / (m : ℝ)) = c * ∑' p : ℕ × ℕ, F p := by
    rw [tsum_prod hF_sum, ← tsum_mul_left]
    refine tsum_congr fun m => ?_
    by_cases hm : m = 0
    · subst hm; simp [F, f.map_zero]
    · have hXm : 0 < X / (m : ℝ) := div_pos hX (Nat.cast_pos.mpr (Nat.pos_of_ne_zero hm))
      rw [hV_eq (X / (m : ℝ)) hXm]
      have hpull : (f m / Real.sqrt (m : ℝ)) *
          (c * ∑' n : ℕ, (g n / Real.sqrt (n : ℝ)) * U (X / (m : ℝ) / (n : ℝ))) =
          c * ∑' n : ℕ, (f m / Real.sqrt (m : ℝ)) *
            ((g n / Real.sqrt (n : ℝ)) * U (X / (m : ℝ) / (n : ℝ))) := by
        rw [← mul_assoc, mul_comm (f m / Real.sqrt (m : ℝ)) c, mul_assoc, ← tsum_mul_left]
      rw [hpull]
      congr 1
      refine tsum_congr fun n => ?_
      simp only [F, Nat.cast_mul, div_div]
  have hstep2 : ∑' p : ℕ × ℕ, F p = U X := by
    rw [← (hF_sum.hasSum.tsum_fiberwise (fun p : ℕ × ℕ => p.1 * p.2)).tsum_eq]
    have hfib : ∀ k : ℕ, (∑' p : (fun p : ℕ × ℕ => p.1 * p.2) ⁻¹' {k}, F p.1) =
        if k = 1 then U X else 0 := by
      intro k
      by_cases hk : k = 0
      · subst hk
        simp only [zero_ne_one, ite_false]
        have hzero : (fun p : (fun p : ℕ × ℕ => p.1 * p.2) ⁻¹' {0} => F p.1) = 0 := by
          funext ⟨⟨m, n⟩, hmn⟩
          have hmn' : m * n = 0 := Set.mem_singleton_iff.mp hmn
          rcases mul_eq_zero.mp hmn' with rfl | rfl <;> simp [F, f.map_zero, g.map_zero]
        rw [hzero]
        exact tsum_zero
      · let emb : {x // x ∈ Nat.divisorsAntidiagonal k} ↪
            ((fun p : ℕ × ℕ => p.1 * p.2) ⁻¹' {k}) :=
          ⟨fun q => ⟨q.1, Set.mem_singleton_iff.mpr (Nat.mem_divisorsAntidiagonal.mp q.2).1⟩,
            fun ⟨a, _⟩ ⟨b, _⟩ hab => Subtype.ext (by injection hab)⟩
        let S : Finset ((fun p : ℕ × ℕ => p.1 * p.2) ⁻¹' {k}) :=
          (Nat.divisorsAntidiagonal k).attach.map emb
        have hS_univ : ∀ x : (fun p : ℕ × ℕ => p.1 * p.2) ⁻¹' {k}, x ∈ S := by
          intro ⟨p, hp⟩
          have hp' : p.1 * p.2 = k := Set.mem_singleton_iff.mp hp
          refine Finset.mem_map.mpr ⟨⟨p, Nat.mem_divisorsAntidiagonal.mpr ⟨hp', hk⟩⟩,
            Finset.mem_attach _ _, rfl⟩
        have htsum_eq_fin :
            (∑' x : (fun p : ℕ × ℕ => p.1 * p.2) ⁻¹' {k}, F x.1) =
              ∑ p ∈ Nat.divisorsAntidiagonal k, F p := by
          rw [tsum_eq_sum (s := S) (fun x hx => absurd (hS_univ x) hx)]
          rw [Finset.sum_map]
          simpa [emb] using Finset.sum_attach (Nat.divisorsAntidiagonal k) F
        rw [htsum_eq_fin]
        have hfact : ∑ p ∈ Nat.divisorsAntidiagonal k, F p =
            (U (X / (k : ℝ)) / Real.sqrt (k : ℝ)) * (f * g) k := by
          rw [ArithmeticFunction.mul_apply, Finset.mul_sum]
          refine Finset.sum_congr rfl fun p hp => ?_
          have hpm : p.1 * p.2 = k := (Nat.mem_divisorsAntidiagonal.mp hp).1
          simp only [F, hpm]
          have hsqrt : Real.sqrt (p.1 : ℝ) * Real.sqrt (p.2 : ℝ) = Real.sqrt (k : ℝ) := by
            rw [← Real.sqrt_mul (Nat.cast_nonneg _), ← Nat.cast_mul, hpm]
          have h1 : (f p.1 / Real.sqrt (p.1 : ℝ)) * ((g p.2 / Real.sqrt (p.2 : ℝ)) * U (X / (k : ℝ))) =
              U (X / (k : ℝ)) / (Real.sqrt (p.1 : ℝ) * Real.sqrt (p.2 : ℝ)) * (f p.1 * g p.2) := by
            ring
          rw [h1, hsqrt]
        rw [hfact, hfg, ArithmeticFunction.one_apply]
        split_ifs with hk1
        · subst hk1; simp
        · simp
    simp only [hfib]
    rw [tsum_ite_eq]
  rw [hstep1, hstep2]
  field_simp [hc]

/-! ### Theorem 1 (Page 1): Decisive Comparison & Multiplicity Simple-Pole Collapse -/

/-- **Theorem 1 (`TASK-TC-066R`, Page 1)**:
    1. **Functional-equation product (zero constraint on `x`)**: For every `p > 0` and every
       `x, y : ℝ` (`ρ = x + i y`), `p^(-ρ) * p^(-(1 - ρ)) = p⁻¹` identically (in particular
       `13^(-(x + i y)) * 13^(-(1 - x - i y)) = 1/13` for ALL `x, y : ℝ`).
    2. **Hermitian/conjugate product (pinning `x = 1/2`)**: For every `p > 1` and every `x, y : ℝ`
       (`ρ = x + i y`), `p^(-ρ) * p^(-star ρ) = p^(-2x)`, `‖p^(-ρ)‖^2 = p^(-2x)`, and
       `p^(-ρ) * p^(-star ρ) = p⁻¹ ↔ x = 1/2` (specialized explicitly to `p = 13`).
    3. **Correction B (Multiplicity simple-pole log-derivative & rank-1 residue collapse)**:
       For `F(w) = (w - ρ)^m * g(w)` (`g` differentiable at `z`, `z ≠ ρ`, `g z ≠ 0`),
       `deriv F z / F z = m / (z - ρ) + deriv g z / g z` (ONLY a simple pole of residue `m`!),
       and the residue functional `φ ↦ m * φ ρ` vanishes on `{φ | φ ρ = 0}` even when
       `deriv φ ρ ≠ 0` (witnessed explicitly by `φ(z) = z - ρ` with `deriv φ ρ = 1`). -/
theorem page1_decisive_comparison_and_simple_pole_multiplicity_tc066r :
    (∀ (p x y : ℝ), 0 < p →
      let ρ : ℂ := (x : ℂ) + (y : ℂ) * Complex.I;
      ((p : ℂ) ^ (-ρ)) * ((p : ℂ) ^ (-(1 - ρ))) = ((p : ℂ))⁻¹) ∧
    (∀ (x y : ℝ),
      let ρ : ℂ := (x : ℂ) + (y : ℂ) * Complex.I;
      ((13 : ℂ) ^ (-ρ)) * ((13 : ℂ) ^ (-(1 - ρ))) = (13 : ℂ)⁻¹) ∧
    (∀ (p x y : ℝ), 1 < p →
      let ρ : ℂ := (x : ℂ) + (y : ℂ) * Complex.I;
      ((p : ℂ) ^ (-ρ)) * ((p : ℂ) ^ (-star ρ)) = ((p ^ (-2 * x) : ℝ) : ℂ) ∧
      ‖(p : ℂ) ^ (-ρ)‖ ^ 2 = p ^ (-2 * x) ∧
      (((p : ℂ) ^ (-ρ)) * ((p : ℂ) ^ (-star ρ)) = ((p : ℂ))⁻¹ ↔ x = 1 / 2)) ∧
    (∀ (x y : ℝ),
      let ρ : ℂ := (x : ℂ) + (y : ℂ) * Complex.I;
      (((13 : ℂ) ^ (-ρ)) * ((13 : ℂ) ^ (-star ρ)) = (13 : ℂ)⁻¹ ↔ x = 1 / 2)) ∧
    (∀ (m : ℕ) (ρ z : ℂ) (g : ℂ → ℂ),
      DifferentiableAt ℂ g z → z ≠ ρ → g z ≠ 0 →
      deriv (fun w : ℂ => (w - ρ) ^ m * g w) z / ((z - ρ) ^ m * g z) =
        (m : ℂ) / (z - ρ) + deriv g z / g z) ∧
    (∀ (m : ℕ) (ρ : ℂ),
      (fun w : ℂ => w - ρ) ρ = 0 ∧ deriv (fun w : ℂ => w - ρ) ρ = 1 ∧
        (m : ℂ) * (fun w : ℂ => w - ρ) ρ = 0) := by
  have h1 : ∀ (p x y : ℝ), 0 < p →
      let ρ : ℂ := (x : ℂ) + (y : ℂ) * Complex.I;
      ((p : ℂ) ^ (-ρ)) * ((p : ℂ) ^ (-(1 - ρ))) = ((p : ℂ))⁻¹ := by
    intro p x y hp ρ
    rw [cpow_ofReal_add_tc066r_aux hp]
    have hexp : -ρ + -(1 - ρ) = (-1 : ℂ) := by ring
    rw [hexp, Complex.cpow_neg_one]
  have h3 : ∀ (p x y : ℝ), 1 < p →
      let ρ : ℂ := (x : ℂ) + (y : ℂ) * Complex.I;
      ((p : ℂ) ^ (-ρ)) * ((p : ℂ) ^ (-star ρ)) = ((p ^ (-2 * x) : ℝ) : ℂ) ∧
      ‖(p : ℂ) ^ (-ρ)‖ ^ 2 = p ^ (-2 * x) ∧
      (((p : ℂ) ^ (-ρ)) * ((p : ℂ) ^ (-star ρ)) = ((p : ℂ))⁻¹ ↔ x = 1 / 2) := by
    intro p x y hp1 ρ
    have hp0 : 0 < p := by linarith
    have hsum : -ρ + -star ρ = ((-2 * x : ℝ) : ℂ) := by
      simp only [ρ, Complex.star_def, map_add, map_mul, Complex.conj_ofReal, Complex.conj_I]
      push_cast
      ring
    have hprod : ((p : ℂ) ^ (-ρ)) * ((p : ℂ) ^ (-star ρ)) = ((p ^ (-2 * x) : ℝ) : ℂ) := by
      rw [cpow_ofReal_add_tc066r_aux hp0, hsum, Complex.ofReal_cpow hp0.le]
    have hnorm : ‖(p : ℂ) ^ (-ρ)‖ ^ 2 = p ^ (-2 * x) := by
      have hre : (-ρ).re = -x := by simp [ρ]
      rw [Complex.norm_eq_abs, Complex.abs_cpow_eq_rpow_re_of_pos hp0, hre]
      rw [← Real.rpow_natCast, ← Real.rpow_mul hp0.le]
      congr 1
      push_cast
      ring
    have hiff : ((p : ℂ) ^ (-ρ)) * ((p : ℂ) ^ (-star ρ)) = ((p : ℂ))⁻¹ ↔ x = 1 / 2 := by
      rw [hprod]
      have hinv : ((p : ℂ))⁻¹ = ((p ^ (-1 : ℝ) : ℝ) : ℂ) := by
        rw [Real.rpow_neg_one, Complex.ofReal_inv]
      rw [hinv, Complex.ofReal_inj]
      constructor
      · intro heq
        have hinj := (Real.strictMono_rpow_of_base_gt_one hp1).injective heq
        linarith
      · intro hx
        rw [hx]
        norm_num
    exact ⟨hprod, hnorm, hiff⟩
  refine ⟨h1, ?_, h3, ?_, ?_, ?_⟩
  · intro x y
    simpa using h1 13 x y (by norm_num)
  · intro x y
    simpa using (h3 13 x y (by norm_num)).2.2
  · intro m ρ z g hg hzr hgz
    have hsub : HasDerivAt (fun w : ℂ => w - ρ) 1 z := (hasDerivAt_id z).sub_const ρ
    have hpow : HasDerivAt (fun w : ℂ => (w - ρ) ^ m) ((m : ℂ) * (z - ρ) ^ (m - 1)) z := by
      simpa using hsub.pow m
    have hmul : HasDerivAt (fun w : ℂ => (w - ρ) ^ m * g w)
        (((m : ℂ) * (z - ρ) ^ (m - 1)) * g z + (z - ρ) ^ m * deriv g z) z :=
      hpow.mul hg.hasDerivAt
    rw [hmul.deriv]
    have hzrm : z - ρ ≠ 0 := sub_ne_zero.mpr hzr
    cases m with
    | zero =>
      simp [hgz]
    | succ k =>
      have hpow_ne : (z - ρ) ^ (k + 1) ≠ 0 := pow_ne_zero _ hzrm
      have hkp : (z - ρ) ^ (k + 1) = (z - ρ) ^ k * (z - ρ) := pow_succ (z - ρ) k
      simp only [Nat.add_sub_cancel]
      field_simp [hzrm, hgz, hpow_ne]
      rw [hkp]
      ring
  · intro m ρ
    refine ⟨sub_self ρ, ?_, by simp⟩
    exact ((hasDerivAt_id ρ).sub_const ρ).deriv

/-! ### Theorem 2 (Page 2): Kernel Symmetry, Branch-Point Nonvanishing, Monodromy & Tail Bound -/

/-- **Theorem 2 (`TASK-TC-066R`, Page 2)**:
    1. **Exact TC-066 / TC-042 bridge & functional symmetry**: For all `t > 0`,
       `page2KernelF t = t^2 * h0StarKernel (t^2)`,
       `page2KernelF t = t^(-1/2) * tc042AutocorrelationH0 t`, and
       `page2KernelF (t⁻¹) = t * page2KernelF t`.
    2. **Branch-point & reciprocal-integer nonvanishing**: `page2KernelPoly (-1) = 2027025 / 512 ≠ 0`,
       and `page2KernelF (1 / n) ≠ 0` for EVERY integer `n ≥ 2` (justifying direct `X = 1` division
       as well as `X = 0` `[X^2]` recovery).
    3. **Genuine 2nd complex derivative recovery at `X = 0`**: For every `n ≥ 1` and `c : ℂ`,
       `deriv (fun X => c / n * page2KernelFC (X / n)) 0 = 0` and
       `-(64 * n^3 / 81) * ((1/2) * deriv (deriv (fun X => c / n * page2KernelFC (X / n))) 0) = c`.
    4. **Monodromy sign-flip algebraic recovery & finite profile identity**:
       `(-1 : ℂ)^17 = -1`; if `M` flips `term_n` and fixes `R` additively on `G = term_n + R`,
       then `(G - M G) / 2 = term_n`; and `W_a(X) / √X = ∑_{n ∈ S} (a(n)/n) f(X/n)`.
    5. **Explicit uniform complex tail bound**: On `‖X‖ ≤ R` (`R ≥ 0`) with `n ≥ 1`, `2 R < n`,
       `3/4 ≤ ‖1 + (X/n)^2‖` and `‖page2KernelFC (X/n)‖ ≤ 1380 * (R / n)^2`, hence
       `|a(n)| ≤ C * log n` implies `‖(a(n)/n) * page2KernelFC (X/n)‖ ≤ 1380 * C * R^2 * log n / n^3`. -/
theorem page2_kernel_symmetry_branch_nonvanishing_monodromy_and_tail_bound_tc066r :
    (∀ t : ℝ, 0 < t →
      page2KernelF t = t ^ 2 * h0StarKernel (t ^ 2) ∧
      page2KernelF t = t ^ (-(1 / 2 : ℝ)) * tc042AutocorrelationH0 t ∧
      page2KernelF (t⁻¹) = t * page2KernelF t) ∧
    (page2KernelPoly (-1) = (2027025 : ℂ) / 512 ∧ page2KernelPoly (-1) ≠ 0 ∧
      ∀ n : ℕ, 2 ≤ n → page2KernelF (1 / (n : ℝ)) ≠ 0) ∧
    (∀ (n : ℕ) (c : ℂ), 1 ≤ n →
      deriv (fun X : ℂ => c / (n : ℂ) * page2KernelFC (X / (n : ℂ))) 0 = 0 ∧
      -(64 * (n : ℂ) ^ 3 / 81) *
        ((1 / 2 : ℂ) * deriv (deriv (fun X : ℂ => c / (n : ℂ) * page2KernelFC (X / (n : ℂ)))) 0) = c) ∧
    ((-1 : ℂ) ^ 17 = -1 ∧
      ∀ (M : ℂ → ℂ) (term_n R : ℂ),
        M (term_n + R) = M term_n + M R → M term_n = -term_n → M R = R →
        ((term_n + R) - M (term_n + R)) / 2 = term_n) ∧
    (∀ (S : Finset ℕ) (a : ℕ → ℝ) (X : ℝ), (∀ n ∈ S, 1 ≤ n) → 0 < X →
      (X ^ (-(1 / 2 : ℝ)) * ∑ n ∈ S, a n * page2KernelF ((n : ℝ) / X)) / Real.sqrt X =
        ∑ n ∈ S, (a n / (n : ℝ)) * page2KernelF (X / (n : ℝ))) ∧
    (∀ (R C : ℝ) (X : ℂ) (n : ℕ) (an : ℂ),
      0 ≤ R → 0 ≤ C → ‖X‖ ≤ R → 1 ≤ n → 2 * R < (n : ℝ) →
      (3 / 4 : ℝ) ≤ ‖(1 : ℂ) + (X / (n : ℂ)) ^ 2‖ ∧
      ‖page2KernelFC (X / (n : ℂ))‖ ≤ 1380 * (R / (n : ℝ)) ^ 2 ∧
      (‖an‖ ≤ C * Real.log (n : ℝ) →
        ‖an / (n : ℂ) * page2KernelFC (X / (n : ℂ))‖ ≤
          1380 * C * R ^ 2 * Real.log (n : ℝ) / (n : ℝ) ^ 3)) := by
  have h1 : ∀ t : ℝ, 0 < t →
      page2KernelF t = t ^ 2 * h0StarKernel (t ^ 2) ∧
      page2KernelF t = t ^ (-(1 / 2 : ℝ)) * tc042AutocorrelationH0 t ∧
      page2KernelF (t⁻¹) = t * page2KernelF t := by
    intro t ht
    have hpos : 0 < 1 + t ^ 2 := by positivity
    have hf_h0s : page2KernelF t = t ^ 2 * h0StarKernel (t ^ 2) := by
      unfold page2KernelF h0StarKernel
      rw [page2_poly_real_eq_h0Star_num_aux (t ^ 2), mul_div_assoc, Finset.sum_div]
      congr 1
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [mul_div_assoc]
      congr 1
      have hexp : (6 - i.1 : ℕ) = (6 : ℝ) - (i.1 : ℝ) := by
        have hi : i.1 ≤ 6 := Nat.le_of_lt_succ i.2
        rw [Nat.cast_sub hi]
        norm_num
      rw [← Real.rpow_natCast (1 + t ^ 2) (6 - i.1), ← Real.rpow_sub hpos]
      congr 1
      rw [hexp]
      ring
    have h_tc066 := h0_star_exact_rational_transform_zero_integral_pochhammer_and_circularity_tc066.1.2
    have h_v : h0StarKernel (t ^ 2) =
        (t ^ 2) ^ (-(5 / 4 : ℝ)) * tc042AutocorrelationH0 ((t ^ 2) ^ (-(1 / 2 : ℝ))) :=
      (h_tc066 (t ^ 2) (by positivity)).symm
    have h_arg : (t ^ 2) ^ (-(1 / 2 : ℝ)) = t⁻¹ := by
      rw [← Real.rpow_natCast t 2, ← Real.rpow_mul ht.le]
      norm_num
      exact Real.rpow_neg_one t
    have h_symm_h0 : tc042AutocorrelationH0 (t⁻¹) = tc042AutocorrelationH0 t := by
      unfold tc042AutocorrelationH0
      simp only [inv_inv, add_comm]
    have h_pow : t ^ 2 * (t ^ 2) ^ (-(5 / 4 : ℝ)) = t ^ (-(1 / 2 : ℝ)) := by
      rw [← Real.rpow_natCast t 2, ← Real.rpow_mul ht.le, ← Real.rpow_add ht]
      congr 1
      norm_num
    have hf_tc042 : page2KernelF t = t ^ (-(1 / 2 : ℝ)) * tc042AutocorrelationH0 t := by
      rw [hf_h0s, h_v, h_arg, h_symm_h0, ← mul_assoc, h_pow]
    have hf_inv : page2KernelF (t⁻¹) = t * page2KernelF t := by
      have htinv : 0 < t⁻¹ := inv_pos.mpr ht
      have h_v_inv := (h_tc066 ((t⁻¹) ^ 2) (by positivity)).symm
      have h_f_inv_h0s : page2KernelF (t⁻¹) = (t⁻¹) ^ 2 * h0StarKernel ((t⁻¹) ^ 2) := by
        unfold page2KernelF h0StarKernel
        rw [page2_poly_real_eq_h0Star_num_aux ((t⁻¹) ^ 2), mul_div_assoc, Finset.sum_div]
        congr 1
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [mul_div_assoc]
        congr 1
        have hpos_i : 0 < 1 + (t⁻¹) ^ 2 := by positivity
        have hexp : (6 - i.1 : ℕ) = (6 : ℝ) - (i.1 : ℝ) := by
          have hi : i.1 ≤ 6 := Nat.le_of_lt_succ i.2
          rw [Nat.cast_sub hi]
          norm_num
        rw [← Real.rpow_natCast (1 + (t⁻¹) ^ 2) (6 - i.1), ← Real.rpow_sub hpos_i]
        congr 1
        rw [hexp]
        ring
      have h_arg2 : ((t⁻¹) ^ 2) ^ (-(1 / 2 : ℝ)) = t := by
        rw [← Real.rpow_natCast (t⁻¹) 2, ← Real.rpow_mul htinv.le]
        norm_num
        rw [Real.rpow_neg_one, inv_inv]
      have h_pow2 : (t⁻¹) ^ 2 * ((t⁻¹) ^ 2) ^ (-(5 / 4 : ℝ)) = t * t ^ (-(1 / 2 : ℝ)) := by
        rw [← Real.rpow_natCast (t⁻¹) 2, ← Real.rpow_mul htinv.le, ← Real.rpow_add htinv,
          Real.inv_rpow ht.le, ← Real.rpow_neg ht.le]
        have hR : t * t ^ (-(1 / 2 : ℝ)) = t ^ ((1 : ℝ) + -(1 / 2 : ℝ)) := by
          rw [Real.rpow_add ht, Real.rpow_one]
        rw [hR]
        congr 1
        norm_num
      rw [h_f_inv_h0s, h_v_inv, h_arg2, ← mul_assoc, h_pow2, hf_tc042, mul_assoc]
    exact ⟨hf_h0s, hf_tc042, hf_inv⟩
  refine ⟨h1, ?_, ?_, ?_, ?_, ?_⟩
  · have hval : page2KernelPoly (-1) = (2027025 : ℂ) / 512 := by
      unfold page2KernelPoly
      norm_num
    refine ⟨hval, by rw [hval]; norm_num, ?_⟩
    intro n hn
    unfold page2KernelF
    have hn_pos : (0 : ℝ) < (n : ℝ) := by exact_mod_cast (by omega : 0 < n)
    have hden_ne : (1 + (1 / (n : ℝ)) ^ 2) ^ (17 / 2 : ℝ) ≠ 0 := by positivity
    refine div_ne_zero (mul_ne_zero (by positivity) ?_) hden_ne
    intro h0
    have hmul : (n : ℝ) ^ 12 *
        (216 * (((1 / (n : ℝ)) ^ 2) ^ 6 + 1) - 18164 * (((1 / (n : ℝ)) ^ 2) ^ 5 + (1 / (n : ℝ)) ^ 2) +
          161020 * (((1 / (n : ℝ)) ^ 2) ^ 4 + ((1 / (n : ℝ)) ^ 2) ^ 2) - 316875 * ((1 / (n : ℝ)) ^ 2) ^ 3) = 0 := by
      rw [h0, mul_zero]
    have hrew : (n : ℝ) ^ 12 *
        (216 * (((1 / (n : ℝ)) ^ 2) ^ 6 + 1) - 18164 * (((1 / (n : ℝ)) ^ 2) ^ 5 + (1 / (n : ℝ)) ^ 2) +
          161020 * (((1 / (n : ℝ)) ^ 2) ^ 4 + ((1 / (n : ℝ)) ^ 2) ^ 2) - 316875 * ((1 / (n : ℝ)) ^ 2) ^ 3) =
        216 * (1 + (n : ℝ) ^ 12) - 18164 * ((n : ℝ) ^ 2 + (n : ℝ) ^ 10) +
          161020 * ((n : ℝ) ^ 4 + (n : ℝ) ^ 8) - 316875 * (n : ℝ) ^ 6 := by
      field_simp [hn_pos.ne']
      ring
    rw [hrew] at hmul
    exact page2_int_poly_ne_zero_of_ge_two_aux n hn hmul
  · intro n c hn
    have hn0 : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    have h_deriv1 : ∀ X : ℂ, ‖X‖ < (n : ℝ) →
        deriv (fun Y : ℂ => c / (n : ℂ) * page2KernelFC (Y / (n : ℂ))) X =
          (c / (n : ℂ) ^ 2) * deriv page2KernelFC (X / (n : ℂ)) := by
      intro X hXn
      have hnorm : ‖X / (n : ℂ)‖ < 1 := by
        have hn_norm : ‖(n : ℂ)‖ = (n : ℝ) := by rw [Complex.norm_eq_abs, Complex.abs_natCast]
        rw [norm_div, hn_norm]
        exact (div_lt_one (Nat.cast_pos.mpr (by omega))).mpr hXn
      have hdiff_fc : DifferentiableAt ℂ page2KernelFC (X / (n : ℂ)) := by
        have h_eq : page2KernelFC = fun w => w ^ 2 * (page2KernelPolyQuot (w ^ 2) * ((1 : ℂ) + w ^ 2) ^ (-(17 : ℂ) / 2)) := by
          funext w; simp [page2KernelFC, page2_poly_eq_mul_quot_aux, mul_assoc]
        rw [h_eq]
        exact ((hasDerivAt_pow 2 (X / (n : ℂ))).mul
          ((hasDerivAt_page2KernelPolyQuot_sq_aux (X / (n : ℂ))).mul
            (hasDerivAt_one_add_sq_cpow_aux hnorm))).differentiableAt
      have hdiv : HasDerivAt (fun Y : ℂ => Y / (n : ℂ)) ((n : ℂ)⁻¹) X := by
        simpa using (hasDerivAt_id X).div_const (n : ℂ)
      have hcomp : HasDerivAt (fun Y : ℂ => c / (n : ℂ) * page2KernelFC (Y / (n : ℂ)))
          ((c / (n : ℂ)) * (deriv page2KernelFC (X / (n : ℂ)) * (n : ℂ)⁻¹)) X :=
        (hdiff_fc.hasDerivAt.comp X hdiv).const_mul (c / (n : ℂ))
      rw [hcomp.deriv]
      ring
    have hd0 : deriv (fun X : ℂ => c / (n : ℂ) * page2KernelFC (X / (n : ℂ))) 0 = 0 := by
      rw [h_deriv1 0 (by simp; positivity), zero_div, deriv_deriv_page2KernelFC_zero_aux.1, mul_zero]
    have hev : deriv (fun Y : ℂ => c / (n : ℂ) * page2KernelFC (Y / (n : ℂ))) =ᶠ[nhds (0 : ℂ)]
        (fun Y : ℂ => (c / (n : ℂ) ^ 2) * deriv page2KernelFC (Y / (n : ℂ))) := by
      filter_upwards [Metric.ball_mem_nhds (0 : ℂ) (Nat.cast_pos.mpr (by omega) : (0 : ℝ) < n)] with Y hY
      rw [Metric.mem_ball, dist_zero_right] at hY
      exact h_deriv1 Y hY
    have hdiff_d : DifferentiableAt ℂ (deriv page2KernelFC) 0 := by
      let h : ℂ → ℂ := fun w => page2KernelPolyQuot (w ^ 2) * ((1 : ℂ) + w ^ 2) ^ (-(17 : ℂ) / 2)
      let Q' : ℂ → ℂ := fun w =>
        (-(3 : ℂ) / 512) *
          (216 * (6 * (w ^ 2) ^ 5) - 18164 * (5 * (w ^ 2) ^ 4 + 1) +
            161020 * (4 * (w ^ 2) ^ 3 + 2 * w ^ 2) - 316875 * (3 * (w ^ 2) ^ 2)) * (2 * w)
      let h' : ℂ → ℂ := fun w =>
        Q' w * ((1 : ℂ) + w ^ 2) ^ (-(17 : ℂ) / 2) +
          page2KernelPolyQuot (w ^ 2) *
            ((-(17 : ℂ) / 2) * ((1 : ℂ) + w ^ 2) ^ (-(17 : ℂ) / 2 - 1) * (2 * w))
      have hev0 : deriv page2KernelFC =ᶠ[nhds (0 : ℂ)] (fun w => 2 * w * h w + w ^ 2 * h' w) := by
        filter_upwards [Metric.ball_mem_nhds (0 : ℂ) zero_lt_one] with w hw
        rw [Metric.mem_ball, dist_zero_right] at hw
        have h_eq : page2KernelFC = fun x => x ^ 2 * h x := funext fun x => by
          simp [page2KernelFC, h, page2_poly_eq_mul_quot_aux, mul_assoc]
        rw [h_eq]
        have hsq : HasDerivAt (fun x : ℂ => x ^ 2) (2 * w) w := by
          simpa [pow_one] using hasDerivAt_pow 2 w
        exact (hsq.mul ((hasDerivAt_page2KernelPolyQuot_sq_aux w).mul (hasDerivAt_one_add_sq_cpow_aux hw))).deriv
      rw [hev0.differentiableAt_iff]
      have h_cont_cpow1 : ContinuousAt (fun w : ℂ => ((1 : ℂ) + w ^ 2) ^ (-(17 : ℂ) / 2)) 0 :=
        (hasDerivAt_one_add_sq_cpow_aux (by simp)).continuousAt
      have h_cont_cpow2 : ContinuousAt (fun w : ℂ => ((1 : ℂ) + w ^ 2) ^ (-(17 : ℂ) / 2 - 1)) 0 := by
        have hslit : (1 : ℂ) + (0 : ℂ) ^ 2 ∈ Complex.slitPlane :=
          one_add_sq_mem_slitPlane_of_norm_lt_one_aux (by simp)
        have hbase : HasDerivAt (fun w : ℂ => (1 : ℂ) + w ^ 2) (2 * (0 : ℂ)) 0 := by
          simpa [pow_one] using (hasDerivAt_pow 2 (0 : ℂ)).const_add (1 : ℂ)
        exact (hbase.cpow_const hslit (c := -(17 : ℂ) / 2 - 1)).continuousAt
      have h_cont_Q' : ContinuousAt Q' 0 := by unfold_let Q'; fun_prop
      have h_cont_Q : ContinuousAt (fun w : ℂ => page2KernelPolyQuot (w ^ 2)) 0 :=
        (hasDerivAt_page2KernelPolyQuot_sq_aux 0).continuousAt
      have h_cont_h' : ContinuousAt h' 0 := by
        unfold_let h'
        exact (h_cont_Q'.mul h_cont_cpow1).add
          (h_cont_Q.mul ((continuousAt_const.mul h_cont_cpow2).mul (continuousAt_const.mul continuousAt_id)))
      have hd1 : HasDerivAt (fun w : ℂ => 2 * w * h w) (2 * h 0) 0 := by
        have hlin : HasDerivAt (fun w : ℂ => 2 * w) 2 0 := by
          simpa using (hasDerivAt_id (0 : ℂ)).const_mul (2 : ℂ)
        have hh0d : HasDerivAt h (h' 0) 0 :=
          (hasDerivAt_page2KernelPolyQuot_sq_aux 0).mul (hasDerivAt_one_add_sq_cpow_aux (by simp))
        have hm := hlin.mul hh0d
        simpa using hm
      have hd2 : HasDerivAt (fun w : ℂ => w ^ 2 * h' w) 0 0 := by
        rw [hasDerivAt_iff_tendsto_slope_zero]
        have h_eq_sl : (fun t : ℂ => t⁻¹ • ((0 + t) ^ 2 * h' (0 + t) - (0 : ℂ) ^ 2 * h' 0)) =ᶠ[nhdsWithin 0 {(0 : ℂ)}ᶜ]
            (fun t : ℂ => t * h' t) := by
          filter_upwards [self_mem_nhdsWithin] with t ht
          have ht0 : t ≠ 0 := Set.mem_compl_singleton_iff.mp ht
          simp only [zero_add, zero_pow (by norm_num : 2 ≠ 0), zero_mul, sub_zero, smul_eq_mul]
          field_simp [ht0]
          ring
        refine Filter.Tendsto.congr' h_eq_sl.symm ?_
        have hlim : Filter.Tendsto (fun t : ℂ => t * h' t) (nhds 0) (nhds (0 * h' 0)) :=
          continuousAt_id.mul h_cont_h'
        simpa using hlim.mono_left nhdsWithin_le_nhds
      exact (hd1.add hd2).differentiableAt
    have hd2_val :
        deriv (deriv (fun X : ℂ => c / (n : ℂ) * page2KernelFC (X / (n : ℂ)))) 0 =
          (c / (n : ℂ) ^ 3) * deriv (deriv page2KernelFC) 0 := by
      rw [hev.deriv_eq]
      have hdiv : HasDerivAt (fun Y : ℂ => Y / (n : ℂ)) ((n : ℂ)⁻¹) 0 := by
        simpa using (hasDerivAt_id (0 : ℂ)).div_const (n : ℂ)
      have hdiff0 : HasDerivAt (deriv page2KernelFC) (deriv (deriv page2KernelFC) 0) ((0 : ℂ) / (n : ℂ)) := by
        simpa [zero_div] using hdiff_d.hasDerivAt
      have hcomp : HasDerivAt (fun Y : ℂ => (c / (n : ℂ) ^ 2) * deriv page2KernelFC (Y / (n : ℂ)))
          ((c / (n : ℂ) ^ 2) * (deriv (deriv page2KernelFC) 0 * (n : ℂ)⁻¹)) 0 :=
        (hdiff0.comp 0 hdiv).const_mul (c / (n : ℂ) ^ 2)
      rw [hcomp.deriv]
      ring
    refine ⟨hd0, ?_⟩
    rw [hd2_val, deriv_deriv_page2KernelFC_zero_aux.2]
    field_simp [hn0]
    ring
  · refine ⟨by norm_num, ?_⟩
    intro M term_n R hadd hflip hfix
    rw [hadd, hflip, hfix]
    ring
  · intro S a X hS hX
    have hXsqrt : X ^ (-(1 / 2 : ℝ)) / Real.sqrt X = X⁻¹ := by
      rw [Real.sqrt_eq_rpow, ← Real.rpow_sub hX]
      norm_num
      exact Real.rpow_neg_one X
    rw [mul_div_right_comm, hXsqrt, Finset.mul_sum]
    refine Finset.sum_congr rfl fun n hn => ?_
    have hn_pos : (0 : ℝ) < (n : ℝ) := Nat.cast_pos.mpr (by have := hS n hn; omega)
    have hsym := (h1 (X / (n : ℝ)) (div_pos hX hn_pos)).2.2
    rw [inv_div] at hsym
    rw [hsym]
    generalize page2KernelF (X / (n : ℝ)) = v
    field_simp [hX.ne', hn_pos.ne']
    ring
  · intro R C X n an hR hC hXR hn h2Rn
    have hn_pos : (0 : ℝ) < (n : ℝ) := Nat.cast_pos.mpr (by omega)
    set u : ℂ := (X / (n : ℂ)) ^ 2
    have hu_le_r : ‖u‖ ≤ (R / (n : ℝ)) ^ 2 := by
      simp only [u, norm_pow, norm_div, Complex.norm_eq_abs, Complex.abs_natCast]
      exact pow_le_pow_left (div_nonneg (norm_nonneg _) hn_pos.le)
        (div_le_div_of_nonneg_right hXR hn_pos.le) 2
    have hRn_lt : R / (n : ℝ) < 1 / 2 := by
      rw [div_lt_div_iff hn_pos (by norm_num : (0 : ℝ) < 2)]
      linarith
    have hu_le_quarter : ‖u‖ ≤ 1 / 4 := by
      have h1' : (R / (n : ℝ)) ^ 2 ≤ (1 / 2 : ℝ) ^ 2 :=
        pow_le_pow_left (div_nonneg hR hn_pos.le) hRn_lt.le 2
      linarith [hu_le_r]
    have hden_lb : (3 / 4 : ℝ) ≤ ‖(1 : ℂ) + u‖ := by
      have htri : ‖(1 : ℂ)‖ - ‖u‖ ≤ ‖(1 : ℂ) + u‖ := by
        have h := norm_sub_norm_le (1 : ℂ) (-u)
        rw [norm_neg, sub_neg_eq_add] at h
        exact h
      simp only [norm_one] at htri
      linarith
    have hQ_le : ‖page2KernelPolyQuot u‖ ≤ 119641 / 1000 :=
      norm_page2KernelPolyQuot_le_aux hu_le_quarter
    have hcpow_le : ‖((1 : ℂ) + u) ^ (-(17 : ℂ) / 2)‖ ≤ 11534 / 1000 := by
      have hreal : (-(17 : ℂ) / 2) = ((-(17 / 2 : ℝ) : ℝ) : ℂ) := by push_cast; ring
      rw [hreal, Complex.norm_eq_abs, Complex.abs_cpow_real, ← Complex.norm_eq_abs]
      have hle1 : ‖(1 : ℂ) + u‖ ^ (-(17 / 2 : ℝ)) ≤ (3 / 4 : ℝ) ^ (-(17 / 2 : ℝ)) :=
        Real.rpow_le_rpow_of_nonpos (by norm_num) hden_lb (by norm_num)
      exact le_trans hle1 rpow_three_quarters_le_aux
    have hf_le : ‖page2KernelFC (X / (n : ℂ))‖ ≤ 1380 * (R / (n : ℝ)) ^ 2 := by
      simp only [page2KernelFC, page2_poly_eq_mul_quot_aux, norm_mul]
      have hprod_le : (119641 / 1000 : ℝ) * (11534 / 1000) ≤ 1380 := by norm_num
      have hsq_nn : 0 ≤ (R / (n : ℝ)) ^ 2 := by positivity
      calc ‖u‖ * ‖page2KernelPolyQuot u‖ * ‖((1 : ℂ) + u) ^ (-(17 : ℂ) / 2)‖
          ≤ (R / (n : ℝ)) ^ 2 * (119641 / 1000) * (11534 / 1000) := by
            refine mul_le_mul (mul_le_mul hu_le_r hQ_le (norm_nonneg _) hsq_nn)
              hcpow_le (norm_nonneg _) (by positivity)
        _ = ((119641 / 1000 : ℝ) * (11534 / 1000)) * (R / (n : ℝ)) ^ 2 := by ring
        _ ≤ 1380 * (R / (n : ℝ)) ^ 2 := mul_le_mul_of_nonneg_right hprod_le hsq_nn
    refine ⟨hden_lb, hf_le, ?_⟩
    intro han
    have hn_norm : ‖(n : ℂ)‖ = (n : ℝ) := by rw [Complex.norm_eq_abs, Complex.abs_natCast]
    rw [norm_mul, norm_div, hn_norm]
    have _hlog_nonneg : 0 ≤ Real.log (n : ℝ) := Real.log_nonneg (by exact_mod_cast hn)
    calc ‖an‖ / (n : ℝ) * ‖page2KernelFC (X / (n : ℂ))‖
        ≤ (C * Real.log (n : ℝ)) / (n : ℝ) * (1380 * (R / (n : ℝ)) ^ 2) :=
          mul_le_mul (div_le_div_of_nonneg_right han hn_pos.le) hf_le (norm_nonneg _) (by positivity)
      _ = 1380 * C * R ^ 2 * Real.log (n : ℝ) / (n : ℝ) ^ 3 := by
          field_simp [hn_pos.ne']
          ring

/-! ### Theorem 3 (Page 3): Mixed-Grade Separation, Base-13 Collision, Closed-Form `J(z)` & Finite-Prime Pole Invariance -/

/-- **Theorem 3 (`TASK-TC-066R`, Page 3)**:
    1. **Exact branch-point collision equivalence**: For `b > 0`, `K, J : ℝ`, `n, m ≥ 1`,
       `branchPointLocation b K n = branchPointLocation b J m ↔ b ^ (K - J) = n / m`.
    2. **Rational-grade separation for transcendental base `b > 0`**: If `Transcendental ℚ b`,
       then for ALL `K, J : ℚ` with `K ≠ J` and ALL `n, m ≥ 1`,
       `branchPointLocation b K n ≠ branchPointLocation b J m`.
    3. **Explicit Base-13 collision witness**: `(K=0, n=13)` and `(J=1, m=169)` both collide at
       `13 * I`, and `(a0_13, a1_169) = (1, -13)` gives zero combined branch jump
       `a0_13 / 13 + a1_169 / 169 = 0`.
    4. **Closed-form Mellin kernel `J(z)` properties**:
       `page3MellinJ (1 - z) = page3MellinJ z`, `page3MellinJ 0 = 0`, `page3MellinJ 1 = 0`,
       `page3MellinJ z = (1/(1024 √(τ/2))) z^4 (1-z)^4 Γ(z/2) Γ((1-z)/2)` for `z ≠ 0, 1`,
       `DifferentiableAt ℂ page3MellinJ z` on `-2 < Re(z) < 3`, and
       `page3MellinJ z ≠ 0` on `0 < Re(z) < 1`.
    5. **Finite-prime Mellin pole invariance (genuine `HasSum` + `DifferentiableAt ℂ`)**:
       For every `p ≥ 2` and `z : ℂ` with `0 < z.re`, `p^z - 1 ≠ 0` and
       `∑_{k=0}^∞ log p / p^((k+1) z) = log p / (p^z - 1)`. Consequently, for any finite set `S`
       of integers `≥ 2`, `fun w => ∑ p ∈ S, log p / (p^w - 1)` is `DifferentiableAt ℂ` at every
       `z` with `0 < z.re` (zero poles in `Re(z) > 0`, leaving all critical-strip principal parts
       invariant). -/
theorem page3_mixed_grade_branch_separation_base13_collision_and_finite_prime_invariance_tc066r :
    (∀ (b K J : ℝ) (n m : ℕ), 0 < b → 1 ≤ n → 1 ≤ m →
      (branchPointLocation b K n = branchPointLocation b J m ↔ b ^ (K - J) = (n : ℝ) / (m : ℝ))) ∧
    (∀ (b : ℝ), 0 < b → Transcendental ℚ b →
      ∀ (K J : ℚ) (n m : ℕ), K ≠ J → 1 ≤ n → 1 ≤ m →
        branchPointLocation b (K : ℝ) n ≠ branchPointLocation b (J : ℝ) m) ∧
    (branchPointLocation 13 0 13 = (13 : ℂ) * Complex.I ∧
      branchPointLocation 13 1 169 = (13 : ℂ) * Complex.I ∧
      branchPointLocation 13 0 13 = branchPointLocation 13 1 169 ∧
      (1 : ℂ) / 13 + (-13 : ℂ) / 169 = 0) ∧
    ((∀ z : ℂ, page3MellinJ (1 - z) = page3MellinJ z) ∧
      page3MellinJ 0 = 0 ∧ page3MellinJ 1 = 0 ∧
      (∀ z : ℂ, z ≠ 0 → z ≠ 1 →
        page3MellinJ z =
          (((1024 * Real.sqrt (RiemannScope.tau / 2))⁻¹ : ℝ) : ℂ) *
            z ^ 4 * (1 - z) ^ 4 * Complex.Gamma (z / 2) * Complex.Gamma ((1 - z) / 2)) ∧
      (∀ z : ℂ, -2 < z.re → z.re < 3 → DifferentiableAt ℂ page3MellinJ z) ∧
      (∀ z : ℂ, 0 < z.re → z.re < 1 → page3MellinJ z ≠ 0)) ∧
    (∀ (p : ℕ) (z : ℂ), 2 ≤ p → 0 < z.re →
      (p : ℂ) ^ z - 1 ≠ 0 ∧
      HasSum (fun k : ℕ => ((Real.log (p : ℝ) : ℂ) / (p : ℂ) ^ (((k + 1 : ℕ) : ℂ) * z)))
        ((Real.log (p : ℝ) : ℂ) / ((p : ℂ) ^ z - 1))) ∧
    (∀ (S : Finset ℕ) (z : ℂ), (∀ p ∈ S, 2 ≤ p) → 0 < z.re →
      DifferentiableAt ℂ (fun w : ℂ => ∑ p ∈ S, ((Real.log (p : ℝ) : ℂ) / ((p : ℂ) ^ w - 1))) z) := by
  have h1 : ∀ (b K J : ℝ) (n m : ℕ), 0 < b → 1 ≤ n → 1 ≤ m →
      (branchPointLocation b K n = branchPointLocation b J m ↔ b ^ (K - J) = (n : ℝ) / (m : ℝ)) := by
    intro b K J n m hb _hn hm
    have hm_pos : (0 : ℝ) < (m : ℝ) := Nat.cast_pos.mpr (by omega)
    have hbK : 0 < b ^ (-K) := Real.rpow_pos_of_pos hb (-K)
    simp only [branchPointLocation, mul_right_inj' Complex.I_ne_zero, Complex.ofReal_inj]
    constructor
    · intro heq
      have hpow : b ^ (K - J) = b ^ (-J) / b ^ (-K) := by
        rw [← Real.rpow_sub hb]
        congr 1; ring
      rw [hpow]
      field_simp [hm_pos.ne', hbK.ne']
      linarith
    · intro heq
      have hpow : b ^ (K - J) = b ^ (-J) / b ^ (-K) := by
        rw [← Real.rpow_sub hb]
        congr 1; ring
      rw [hpow] at heq
      field_simp [hm_pos.ne', hbK.ne'] at heq
      linarith
  have h5 : ∀ (p : ℕ) (z : ℂ), 2 ≤ p → 0 < z.re →
      (p : ℂ) ^ z - 1 ≠ 0 ∧
      HasSum (fun k : ℕ => ((Real.log (p : ℝ) : ℂ) / (p : ℂ) ^ (((k + 1 : ℕ) : ℂ) * z)))
        ((Real.log (p : ℝ) : ℂ) / ((p : ℂ) ^ z - 1)) := by
    intro p z hp hz
    have hp_pos : (0 : ℝ) < (p : ℝ) := by exact_mod_cast (by omega : 0 < p)
    have hp_gt1 : (1 : ℝ) < (p : ℝ) := by exact_mod_cast (by omega : 1 < p)
    have habs_gt1 : 1 < ‖(p : ℂ) ^ z‖ := by
      rw [← Complex.ofReal_natCast, Complex.norm_eq_abs, Complex.abs_cpow_eq_rpow_re_of_pos hp_pos]
      exact Real.one_lt_rpow hp_gt1 hz
    have hden_ne0 : (p : ℂ) ^ z - 1 ≠ 0 := by
      intro h0
      have heq : (p : ℂ) ^ z = 1 := sub_eq_zero.mp h0
      rw [heq, norm_one] at habs_gt1
      linarith
    have hr_norm : ‖((p : ℂ) ^ z)⁻¹‖ < 1 := by
      rw [norm_inv]
      exact inv_lt_one habs_gt1
    have hgeom : HasSum (fun k : ℕ => (((p : ℂ) ^ z)⁻¹) ^ k) (1 - ((p : ℂ) ^ z)⁻¹)⁻¹ :=
      hasSum_geometric_of_norm_lt_one hr_norm
    have hmul := hgeom.mul_left (((Real.log (p : ℝ) : ℂ)) * ((p : ℂ) ^ z)⁻¹)
    have hval : ((Real.log (p : ℝ) : ℂ) * ((p : ℂ) ^ z)⁻¹) * (1 - ((p : ℂ) ^ z)⁻¹)⁻¹ =
        (Real.log (p : ℝ) : ℂ) / ((p : ℂ) ^ z - 1) := by
      have hpz0 : (p : ℂ) ^ z ≠ 0 := by
        intro h0; rw [h0, norm_zero] at habs_gt1; linarith
      have h1m : 1 - ((p : ℂ) ^ z)⁻¹ ≠ 0 := by
        intro h0
        have : ((p : ℂ) ^ z)⁻¹ = 1 := (sub_eq_zero.mp h0).symm
        exact hden_ne0 (sub_eq_zero.mpr (inv_eq_one.mp this))
      field_simp [hpz0, hden_ne0, h1m]
    rw [hval] at hmul
    refine ⟨hden_ne0, ?_⟩
    refine hmul.congr_fun fun k => ?_
    have hpow : (p : ℂ) ^ (((k + 1 : ℕ) : ℂ) * z) = ((p : ℂ) ^ z) ^ (k + 1) := by
      rw [mul_comm, Complex.cpow_mul_nat]
    rw [hpow, pow_succ', inv_pow, div_eq_mul_inv, mul_inv, mul_assoc]
  refine ⟨h1, ?_, ?_, ?_, h5, ?_⟩
  · intro b hb htr K J n m hKJ hn hm hcoll
    have hpow_eq := (h1 b (K : ℝ) (J : ℝ) n m hb hn hm).mp hcoll
    set q : ℚ := K - J
    have hq0 : q ≠ 0 := sub_ne_zero.mpr hKJ
    have h_abs_num : 0 < q.num.natAbs := Int.natAbs_pos.mpr (Rat.num_ne_zero.mpr hq0)
    have h_den_pos : 0 < q.den := q.pos
    have hq_real : (K : ℝ) - (J : ℝ) = (q.num : ℝ) / (q.den : ℝ) := by
      rw [← Rat.cast_sub]
      change ((q : ℚ) : ℝ) = _
      exact Rat.cast_def q
    rw [hq_real] at hpow_eq
    have hpow_den : b ^ (q.num : ℤ) = ((n : ℝ) / (m : ℝ)) ^ q.den := by
      have hstep : (b ^ ((q.num : ℝ) / (q.den : ℝ))) ^ (q.den : ℕ) = ((n : ℝ) / (m : ℝ)) ^ q.den :=
        congr_arg (fun x => x ^ q.den) hpow_eq
      rw [← Real.rpow_natCast, ← Real.rpow_mul hb.le] at hstep
      have hcancel : (q.num : ℝ) / (q.den : ℝ) * (q.den : ℝ) = (q.num : ℝ) :=
        div_mul_cancel₀ _ (Nat.cast_ne_zero.mpr h_den_pos.ne')
      rw [hcancel, Real.rpow_intCast] at hstep
      exact hstep
    have h_alg_pow : IsAlgebraic ℚ (b ^ q.num.natAbs) := by
      cases Int.natAbs_eq q.num with
      | inl hpos =>
        have hrat : b ^ q.num.natAbs = (((((n : ℚ) / (m : ℚ)) ^ q.den : ℚ) : ℝ)) := by
          have : b ^ (q.num : ℤ) = b ^ q.num.natAbs := by
            conv_lhs => rw [hpos]
            exact zpow_natCast b q.num.natAbs
          rw [← this, hpow_den]
          push_cast
          rfl
        rw [hrat]
        exact isAlgebraic_algebraMap _
      | inr hneg =>
        have hrat : b ^ q.num.natAbs = (((((m : ℚ) / (n : ℚ)) ^ q.den : ℚ) : ℝ)) := by
          have h1' : b ^ (q.num : ℤ) = (b ^ q.num.natAbs)⁻¹ := by
            conv_lhs => rw [hneg]
            rw [zpow_neg, zpow_natCast]
          rw [h1'] at hpow_den
          have h2 := congr_arg Inv.inv hpow_den
          rw [inv_inv, ← inv_pow, inv_div] at h2
          rw [h2]
          push_cast
          rfl
        rw [hrat]
        exact isAlgebraic_algebraMap _
    exact htr (IsAlgebraic.of_pow h_abs_num h_alg_pow)
  · have h13_0 : branchPointLocation 13 0 13 = (13 : ℂ) * Complex.I := by
      simp [branchPointLocation, mul_comm]
    have h13_1 : branchPointLocation 13 1 169 = (13 : ℂ) * Complex.I := by
      simp only [branchPointLocation, Real.rpow_neg_one]
      norm_num
      ring
    refine ⟨h13_0, h13_1, by rw [h13_0, h13_1], by norm_num⟩
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro z
      unfold page3MellinJ
      have h1z : 1 - (1 - z) = z := by ring
      rw [h1z]
      ring
    · simp [page3MellinJ]
    · simp [page3MellinJ]
    · intro z hz0 hz1
      unfold page3MellinJ
      have hz2 : z / 2 ≠ 0 := div_ne_zero hz0 (by norm_num)
      have h1z2 : (1 - z) / 2 ≠ 0 := div_ne_zero (sub_ne_zero.mpr hz1.symm) (by norm_num)
      rw [add_comm 1 (z / 2), Complex.Gamma_add_one (z / 2) hz2,
        add_comm 1 ((1 - z) / 2), Complex.Gamma_add_one ((1 - z) / 2) h1z2]
      have hc : (((256 * Real.sqrt (RiemannScope.tau / 2))⁻¹ : ℝ) : ℂ) =
          4 * (((1024 * Real.sqrt (RiemannScope.tau / 2))⁻¹ : ℝ) : ℂ) := by
        have hsqrt : Real.sqrt (RiemannScope.tau / 2) ≠ 0 :=
          (Real.sqrt_pos.mpr (by linarith [tau_pos_tc066r_aux])).ne'
        push_cast
        field_simp [Complex.ofReal_ne_zero.mpr hsqrt]
        ring
      rw [hc]
      ring
    · intro z hzm2 hz3
      unfold page3MellinJ
      have hg1 : DifferentiableAt ℂ (fun w : ℂ => Complex.Gamma (1 + w / 2)) z := by
        have harg : ∀ m : ℕ, 1 + z / 2 ≠ -↑m := by
          intro m hm
          have hre := congr_arg Complex.re hm
          simp only [Complex.add_re, Complex.one_re, Complex.div_ofNat_re, Complex.neg_re,
            Complex.natCast_re] at hre
          have _hm0 : (0 : ℝ) ≤ (m : ℝ) := Nat.cast_nonneg m
          linarith
        exact (Complex.differentiableAt_Gamma (1 + z / 2) harg).comp z
          ((differentiableAt_const _).add (differentiableAt_id.div_const 2))
      have hg2 : DifferentiableAt ℂ (fun w : ℂ => Complex.Gamma (1 + (1 - w) / 2)) z := by
        have harg : ∀ m : ℕ, 1 + (1 - z) / 2 ≠ -↑m := by
          intro m hm
          have hre := congr_arg Complex.re hm
          simp only [Complex.add_re, Complex.one_re, Complex.div_ofNat_re, Complex.sub_re,
            Complex.neg_re, Complex.natCast_re] at hre
          have _hm0 : (0 : ℝ) ≤ (m : ℝ) := Nat.cast_nonneg m
          linarith
        exact (Complex.differentiableAt_Gamma (1 + (1 - z) / 2) harg).comp z
          ((differentiableAt_const _).add (((differentiableAt_const _).sub differentiableAt_id).div_const 2))
      have hpoly : DifferentiableAt ℂ
          (fun w : ℂ => (((256 * Real.sqrt (RiemannScope.tau / 2))⁻¹ : ℝ) : ℂ) * w ^ 3 * (1 - w) ^ 3) z :=
        (((differentiableAt_const _).mul (differentiableAt_id.pow 3)).mul
          (((differentiableAt_const _).sub differentiableAt_id).pow 3))
      exact (hpoly.mul hg1).mul hg2
    · intro z hz0 hz1
      unfold page3MellinJ
      have hc_ne : (((256 * Real.sqrt (RiemannScope.tau / 2))⁻¹ : ℝ) : ℂ) ≠ 0 := by
        apply Complex.ofReal_ne_zero.mpr
        have hsqrt : 0 < Real.sqrt (RiemannScope.tau / 2) :=
          Real.sqrt_pos.mpr (by linarith [tau_pos_tc066r_aux])
        positivity
      have hz_ne : z ≠ 0 := by intro h; rw [h, Complex.zero_re] at hz0; linarith
      have h1z_ne : 1 - z ≠ 0 := by
        intro h
        have : z = 1 := (sub_eq_zero.mp h).symm
        rw [this, Complex.one_re] at hz1
        linarith
      have hg1_ne : Complex.Gamma (1 + z / 2) ≠ 0 := Complex.Gamma_ne_zero_of_re_pos (by
        simp only [Complex.add_re, Complex.one_re, Complex.div_ofNat_re]; linarith)
      have hg2_ne : Complex.Gamma (1 + (1 - z) / 2) ≠ 0 := Complex.Gamma_ne_zero_of_re_pos (by
        simp only [Complex.add_re, Complex.one_re, Complex.div_ofNat_re, Complex.sub_re]; linarith)
      exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero hc_ne (pow_ne_zero 3 hz_ne))
        (pow_ne_zero 3 h1z_ne)) hg1_ne) hg2_ne
  · intro S z hS hz
    refine DifferentiableAt.sum fun p hp => ?_
    have hp2 : 2 ≤ p := hS p hp
    have hp0 : (p : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    have hden0 : (p : ℂ) ^ z - 1 ≠ 0 := (h5 p z hp2 hz).1
    have hcp : DifferentiableAt ℂ (fun w : ℂ => (p : ℂ) ^ w) z :=
      differentiableAt_id.const_cpow (Or.inl hp0)
    exact (differentiableAt_const _).div (hcp.sub (differentiableAt_const _)) hden0

/-! ### Theorem 4 (Page 4): Integer Dilation `U`, Adjoint `V`, Holomorphic `V Λ` & Non-Factorization -/

/-- **Theorem 4 (`TASK-TC-066R`, Page 4)**:
    1. **Exact weighted adjointness**: `⟨U_p a, b⟩_{p N} = ⟨a, V_p b⟩_N` for all `p ≥ 1, N, a, b`.
    2. **Exact operator algebra**: `V_p (U_p a) n = a(n) / p` and `U_p (V_p b) m = 1_{p | m} b(m) / p`.
    3. **Profile & Dirichlet scaling**: `G_{U_p a}(X) = (1/p) G_a(X/p)` (both on `1 ≤ n ≤ N` and on
       `2 ≤ n ≤ N` whenever `a 1 = 0`, as for `Λ`) and `D(U_p a, z) = p^(-z) D(a, z)`.
    4. **Exact evaluation & holomorphicity of `D(V_p Λ, z)`**: For prime `p`,
       `(V_p Λ)(1) = log p / p ≠ 0`, `(V_p Λ)(n) = (log p / p)` iff `n = p^k`, and for all
       `Re(z) > 0`, `∑_{n ≥ 1} (V_p Λ)(n) / n^z = log p / (p (1 - p^(-z)))`, which is
       `DifferentiableAt ℂ` at every `z` with `Re(z) > 0` (zero poles in `Re(z) > 0`).
    5. **Explicit non-factorization witness**: `a_0 = 0` and `a_1 = U_p Λ - p^(-ρ) Λ` have
       identical residue `R(a_0) = R(a_1) = 0`, yet `R(V_p a_0) = 0 ≠ R(Λ)/p = R(V_p a_1)`
       (even when `Re(ρ) = 1/2`), proving no map `Φ : ℂ → ℂ` satisfies `R(V_p a) = Φ(R(a))`. -/
theorem page4_dilation_adjoint_algebra_holomorphic_V_Lambda_and_residue_nonfactorization_tc066r :
    (∀ (p N : ℕ) (a b : ℕ → ℂ), 1 ≤ p →
      weightedSeqInnerFinite (p * N) (dilationShiftU p a) b =
        weightedSeqInnerFinite N a (adjointShiftV p b)) ∧
    (∀ (p : ℕ) (a b : ℕ → ℂ), 1 ≤ p →
      (∀ n : ℕ, 1 ≤ n → adjointShiftV p (dilationShiftU p a) n = a n / (p : ℂ)) ∧
      (∀ m : ℕ, 1 ≤ m → dilationShiftU p (adjointShiftV p b) m = if p ∣ m then b m / (p : ℂ) else 0)) ∧
    (∀ (p N : ℕ) (a : ℕ → ℂ) (f : ℂ → ℂ) (X z : ℂ), 1 ≤ p →
      (∑ m ∈ Finset.Icc 1 (p * N), (dilationShiftU p a m / (m : ℂ)) * f (X / (m : ℂ)) =
        (p : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N, (a n / (n : ℂ)) * f ((X / (p : ℂ)) / (n : ℂ))) ∧
      (a 1 = 0 →
        ∑ m ∈ Finset.Icc 2 (p * N), (dilationShiftU p a m / (m : ℂ)) * f (X / (m : ℂ)) =
          (p : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 2 N, (a n / (n : ℂ)) * f ((X / (p : ℂ)) / (n : ℂ))) ∧
      (∑ m ∈ Finset.Icc 1 (p * N), dilationShiftU p a m / (m : ℂ) ^ z =
        (p : ℂ) ^ (-z) * ∑ n ∈ Finset.Icc 1 N, a n / (n : ℂ) ^ z)) ∧
    (∀ (p : ℕ), Nat.Prime p →
      adjointShiftV p vonMangoldtSeqC 1 = (Real.log (p : ℝ) : ℂ) / (p : ℂ) ∧
      (∀ n : ℕ, 1 ≤ n →
        adjointShiftV p vonMangoldtSeqC n =
          if ∃ k : ℕ, n = p ^ k then (Real.log (p : ℝ) : ℂ) / (p : ℂ) else 0) ∧
      (∀ z : ℂ, 0 < z.re →
        1 - (p : ℂ) ^ (-z) ≠ 0 ∧
        HasSum (fun n : ℕ => if 1 ≤ n then adjointShiftV p vonMangoldtSeqC n / (n : ℂ) ^ z else 0)
          ((Real.log (p : ℝ) : ℂ) / ((p : ℂ) * (1 - (p : ℂ) ^ (-z)))) ∧
        DifferentiableAt ℂ (fun w : ℂ => (Real.log (p : ℝ) : ℂ) / ((p : ℂ) * (1 - (p : ℂ) ^ (-w)))) z)) ∧
    (∀ (p : ℕ) (ρ : ℂ) (R : (ℕ → ℂ) →ₗ[ℂ] ℂ), Nat.Prime p →
      R (dilationShiftU p vonMangoldtSeqC) = (p : ℂ) ^ (-ρ) * R vonMangoldtSeqC →
      R (adjointShiftV p vonMangoldtSeqC) = 0 →
      R vonMangoldtSeqC ≠ 0 →
      R (fun _ => 0) = 0 ∧
      R (page4NonFactorWitness p ρ) = 0 ∧
      R (adjointShiftV p (fun _ => 0)) = 0 ∧
      R (adjointShiftV p (page4NonFactorWitness p ρ)) = R vonMangoldtSeqC / (p : ℂ) ∧
      R (adjointShiftV p (page4NonFactorWitness p ρ)) ≠ 0 ∧
      ¬ ∃ Φ : ℂ → ℂ, ∀ a : ℕ → ℂ, R (adjointShiftV p a) = Φ (R a)) := by
  have hsum_mult : ∀ (p N : ℕ) (h : ℕ → ℂ), 1 ≤ p →
      ∑ m ∈ Finset.Icc 1 (p * N), (if p ∣ m then h m else 0) =
        ∑ n ∈ Finset.Icc 1 N, h (p * n) := by
    intro p N h hp
    rw [← Finset.sum_filter]
    refine Finset.sum_bij (fun m _ => m / p)
      (fun m hm => ?_)
      (fun a ha b hb heq => ?_)
      (fun n hn => ⟨p * n, ?_, Nat.mul_div_cancel_left n (by omega)⟩)
      (fun m hm => ?_)
    · have h1 := Finset.mem_filter.mp hm
      have h2 := Finset.mem_Icc.mp h1.1
      have h3 : 1 ≤ m / p := by
        rcases h1.2 with ⟨k, rfl⟩
        have hk : 1 ≤ k := by
          by_contra hk0; push_neg at hk0
          have : k = 0 := by omega
          subst this; simp at h2
        rw [Nat.mul_div_cancel_left k (by omega)]
        exact hk
      have h4 : m / p ≤ N := Nat.div_le_of_le_mul h2.2
      exact Finset.mem_Icc.mpr ⟨h3, h4⟩
    · have ha' := (Finset.mem_filter.mp ha).2
      have hb' := (Finset.mem_filter.mp hb).2
      dsimp only at heq
      rw [← Nat.mul_div_cancel' ha', ← Nat.mul_div_cancel' hb', heq]
    · have hn' := Finset.mem_Icc.mp hn
      refine Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨?_, Nat.mul_le_mul_left p hn'.2⟩, dvd_mul_right p n⟩
      exact Nat.one_le_iff_ne_zero.mpr (mul_ne_zero (by omega) (by omega))
    · have hm' := (Finset.mem_filter.mp hm).2
      rw [Nat.mul_div_cancel' hm']
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro p N a b hp
    unfold weightedSeqInnerFinite dilationShiftU adjointShiftV
    have hrew : ∑ m ∈ Finset.Icc 1 (p * N),
        (if 1 ≤ m ∧ p ∣ m then a (m / p) else 0) * star (b m) / (m : ℂ) =
        ∑ m ∈ Finset.Icc 1 (p * N),
          if p ∣ m then a (m / p) * star (b m) / (m : ℂ) else 0 := by
      refine Finset.sum_congr rfl fun m hm => ?_
      have hm1 : 1 ≤ m := (Finset.mem_Icc.mp hm).1
      simp only [hm1, true_and]
      split_ifs <;> simp
    rw [hrew, hsum_mult p N (fun m => a (m / p) * star (b m) / (m : ℂ)) hp]
    refine Finset.sum_congr rfl fun n hn => ?_
    have hn1 : 1 ≤ n := (Finset.mem_Icc.mp hn).1
    have hp0 : 0 < p := by omega
    simp only [hn1, ite_true, Nat.mul_div_cancel_left n hp0, Nat.cast_mul, map_div₀,
      Complex.star_def, Complex.conj_natCast]
    ring
  · intro p a b hp
    have hp0 : 0 < p := by omega
    refine ⟨?_, ?_⟩
    · intro n hn
      have hpn : 1 ≤ p * n := Nat.one_le_iff_ne_zero.mpr (mul_ne_zero (by omega) (by omega))
      simp only [adjointShiftV, dilationShiftU, hn, hpn, dvd_mul_right, and_self, ite_true,
        Nat.mul_div_cancel_left n hp0]
    · intro m hm
      by_cases hd : p ∣ m
      · have hmp : 1 ≤ m / p := by
          rcases hd with ⟨k, rfl⟩
          have hk : 1 ≤ k := by
            by_contra hk0; push_neg at hk0
            have : k = 0 := by omega
            subst this; simp at hm
          rw [Nat.mul_div_cancel_left k hp0]
          exact hk
        simp only [dilationShiftU, adjointShiftV, hm, hd, hmp, and_self, ite_true,
          Nat.mul_div_cancel' hd]
      · simp only [dilationShiftU, hm, hd, and_false, ite_false]
  · intro p N a f X z hp
    have hG1 :
        ∑ m ∈ Finset.Icc 1 (p * N), (dilationShiftU p a m / (m : ℂ)) * f (X / (m : ℂ)) =
          (p : ℂ)⁻¹ * ∑ n ∈ Finset.Icc 1 N, (a n / (n : ℂ)) * f ((X / (p : ℂ)) / (n : ℂ)) := by
      have hrew : ∑ m ∈ Finset.Icc 1 (p * N), (dilationShiftU p a m / (m : ℂ)) * f (X / (m : ℂ)) =
          ∑ m ∈ Finset.Icc 1 (p * N),
            if p ∣ m then (a (m / p) / (m : ℂ)) * f (X / (m : ℂ)) else 0 := by
        refine Finset.sum_congr rfl fun m hm => ?_
        have hm1 : 1 ≤ m := (Finset.mem_Icc.mp hm).1
        simp only [dilationShiftU, hm1, true_and]
        split_ifs <;> simp
      rw [hrew, hsum_mult p N (fun m => (a (m / p) / (m : ℂ)) * f (X / (m : ℂ))) hp, Finset.mul_sum]
      refine Finset.sum_congr rfl fun n _ => ?_
      rw [Nat.mul_div_cancel_left n (by omega), Nat.cast_mul, div_div]
      ring
    refine ⟨hG1, ?_, ?_⟩
    · intro ha1
      have hL : ∑ m ∈ Finset.Icc 1 (p * N), (dilationShiftU p a m / (m : ℂ)) * f (X / (m : ℂ)) =
          ∑ m ∈ Finset.Icc 2 (p * N), (dilationShiftU p a m / (m : ℂ)) * f (X / (m : ℂ)) := by
        symm
        refine Finset.sum_subset (fun m hm => by
          have := Finset.mem_Icc.mp hm; exact Finset.mem_Icc.mpr ⟨by omega, this.2⟩)
          fun m hm hnot => ?_
        have hm1 : m = 1 := by
          have := Finset.mem_Icc.mp hm
          simp only [Finset.mem_Icc, not_and_or, not_le] at hnot
          omega
        subst hm1
        by_cases hp1 : p = 1
        · subst hp1; simp [dilationShiftU, ha1]
        · have hnd : ¬p ∣ 1 := by intro hd; have := Nat.le_of_dvd one_pos hd; omega
          simp [dilationShiftU, hnd]
      have hR : ∑ n ∈ Finset.Icc 1 N, (a n / (n : ℂ)) * f ((X / (p : ℂ)) / (n : ℂ)) =
          ∑ n ∈ Finset.Icc 2 N, (a n / (n : ℂ)) * f ((X / (p : ℂ)) / (n : ℂ)) := by
        symm
        refine Finset.sum_subset (fun n hn => by
          have := Finset.mem_Icc.mp hn; exact Finset.mem_Icc.mpr ⟨by omega, this.2⟩)
          fun n hn hnot => ?_
        have hn1 : n = 1 := by
          have := Finset.mem_Icc.mp hn
          simp only [Finset.mem_Icc, not_and_or, not_le] at hnot
          omega
        subst hn1
        simp [ha1]
      rw [← hL, ← hR, hG1]
    · have hrew : ∑ m ∈ Finset.Icc 1 (p * N), dilationShiftU p a m / (m : ℂ) ^ z =
          ∑ m ∈ Finset.Icc 1 (p * N),
            if p ∣ m then a (m / p) / (m : ℂ) ^ z else 0 := by
        refine Finset.sum_congr rfl fun m hm => ?_
        have hm1 : 1 ≤ m := (Finset.mem_Icc.mp hm).1
        simp only [dilationShiftU, hm1, true_and]
        split_ifs <;> simp
      rw [hrew, hsum_mult p N (fun m => a (m / p) / (m : ℂ) ^ z) hp, Finset.mul_sum]
      refine Finset.sum_congr rfl fun n hn => ?_
      have hn1 : 1 ≤ n := (Finset.mem_Icc.mp hn).1
      rw [Nat.mul_div_cancel_left n (by omega), Nat.cast_mul]
      have hcp : ((p : ℂ) * (n : ℂ)) ^ z = (p : ℂ) ^ z * (n : ℂ) ^ z := by
        have hp_pos : (0 : ℝ) < (p : ℝ) := by exact_mod_cast (by omega : 0 < p)
        have hn_pos : (0 : ℝ) < (n : ℝ) := by exact_mod_cast (by omega : 0 < n)
        exact Complex.mul_cpow_ofReal_nonneg hp_pos.le hn_pos.le z
      rw [hcp, Complex.cpow_neg]
      ring
  · intro p hp
    have hV_val : ∀ n : ℕ, 1 ≤ n →
        adjointShiftV p vonMangoldtSeqC n =
          if ∃ k : ℕ, n = p ^ k then (Real.log (p : ℝ) : ℂ) / (p : ℂ) else 0 := by
      intro n hn
      simp only [adjointShiftV, vonMangoldtSeqC, hn, ite_true]
      split_ifs with hex
      · rcases hex with ⟨k, rfl⟩
        have heq : p * p ^ k = p ^ (k + 1) := by ring
        rw [heq, ArithmeticFunction.vonMangoldt_apply_pow (Nat.succ_ne_zero k),
          ArithmeticFunction.vonMangoldt_apply_prime hp]
      · have hnot : ¬IsPrimePow (p * n) := by
          intro hpp
          rcases hpp with ⟨q, r, hq_prime, hr_pos, hqr⟩
          have hq : Nat.Prime q := Nat.prime_iff.mpr hq_prime
          have hp_dvd : p ∣ q ^ r := hqr ▸ dvd_mul_right p n
          have hpq : p = q := (Nat.prime_dvd_prime_iff_eq hp hq).mp (hp.dvd_of_dvd_pow hp_dvd)
          subst hpq
          have hmul_eq : p * n = p * p ^ (r - 1) := by
            rw [← hqr]
            have : r = r - 1 + 1 := by omega
            conv_rhs => rw [← pow_succ', ← this]
          have hn_eq : n = p ^ (r - 1) := Nat.eq_of_mul_eq_mul_left hp.pos hmul_eq
          exact hex ⟨r - 1, hn_eq⟩
        rw [ArithmeticFunction.vonMangoldt_eq_zero_iff.mpr hnot]
        simp
    have hV1 : adjointShiftV p vonMangoldtSeqC 1 = (Real.log (p : ℝ) : ℂ) / (p : ℂ) := by
      rw [hV_val 1 le_rfl, if_pos ⟨0, by simp⟩]
    refine ⟨hV1, hV_val, ?_⟩
    intro z hz
    have hp_pos : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr hp.pos
    have hp_gt1 : (1 : ℝ) < (p : ℝ) := by exact_mod_cast hp.one_lt
    have hp_ne0 : (p : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hp.ne_zero
    have hr_norm : ‖(p : ℂ) ^ (-z)‖ < 1 := by
      rw [← Complex.ofReal_natCast, Complex.norm_eq_abs, Complex.abs_cpow_eq_rpow_re_of_pos hp_pos,
        Complex.neg_re, Real.rpow_neg hp_pos.le]
      exact inv_lt_one (Real.one_lt_rpow hp_gt1 hz)
    have h1m_ne0 : 1 - (p : ℂ) ^ (-z) ≠ 0 := by
      intro h0
      have heq : (p : ℂ) ^ (-z) = 1 := (sub_eq_zero.mp h0).symm
      rw [heq, norm_one] at hr_norm
      linarith
    have hgeom : HasSum (fun k : ℕ => ((p : ℂ) ^ (-z)) ^ k) (1 - (p : ℂ) ^ (-z))⁻¹ :=
      hasSum_geometric_of_norm_lt_one hr_norm
    have hmul : HasSum (fun k : ℕ => ((Real.log (p : ℝ) : ℂ) / (p : ℂ)) * ((p : ℂ) ^ (-z)) ^ k)
        ((Real.log (p : ℝ) : ℂ) / ((p : ℂ) * (1 - (p : ℂ) ^ (-z)))) := by
      have h := hgeom.mul_left ((Real.log (p : ℝ) : ℂ) / (p : ℂ))
      convert h using 1
      field_simp [hp_ne0, h1m_ne0]
    have hinj : Function.Injective (fun k : ℕ => p ^ k) :=
      Nat.pow_right_injective hp.two_le
    have hsum_nat : HasSum
        (fun n : ℕ => if 1 ≤ n then adjointShiftV p vonMangoldtSeqC n / (n : ℂ) ^ z else 0)
        ((Real.log (p : ℝ) : ℂ) / ((p : ℂ) * (1 - (p : ℂ) ^ (-z)))) := by
      rw [← hinj.hasSum_iff (f := fun n : ℕ =>
          if 1 ≤ n then adjointShiftV p vonMangoldtSeqC n / (n : ℂ) ^ z else 0)]
      · refine hmul.congr_fun fun k => ?_
        have hpk1 : 1 ≤ p ^ k := Nat.one_le_pow k p hp.pos
        simp only [Function.comp_apply]
        rw [if_pos hpk1, hV_val (p ^ k) hpk1, if_pos ⟨k, rfl⟩]
        have hpow : ((p ^ k : ℕ) : ℂ) ^ z = ((p : ℂ) ^ z) ^ k := by
          rw [Nat.cast_pow, ← Complex.natCast_cpow_natCast_mul p k z, mul_comm, Complex.cpow_mul_nat]
        rw [hpow, Complex.cpow_neg, inv_pow, div_eq_mul_inv]
      · intro n hn
        by_cases hn1 : 1 ≤ n
        · rw [if_pos hn1, hV_val n hn1]
          have hnex : ¬∃ k : ℕ, n = p ^ k := by
            rintro ⟨k, rfl⟩
            exact hn ⟨k, rfl⟩
          rw [if_neg hnex, zero_div]
        · rw [if_neg hn1]
    have hdiff : DifferentiableAt ℂ
        (fun w : ℂ => (Real.log (p : ℝ) : ℂ) / ((p : ℂ) * (1 - (p : ℂ) ^ (-w)))) z := by
      have hcp : DifferentiableAt ℂ (fun w : ℂ => (p : ℂ) ^ (-w)) z :=
        (differentiableAt_id.neg).const_cpow (Or.inl hp_ne0)
      exact (differentiableAt_const _).div
        ((differentiableAt_const _).mul ((differentiableAt_const _).sub hcp))
        (mul_ne_zero hp_ne0 h1m_ne0)
    exact ⟨h1m_ne0, hsum_nat, hdiff⟩
  · intro p ρ R hp hRU hRV hRΛ
    have hp0 : (p : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hp.ne_zero
    have hV0 : adjointShiftV p (fun _ => 0) = (fun _ => 0) := by
      funext n; simp [adjointShiftV]
    have hR0 : R (fun _ => 0) = 0 := R.map_zero
    have hRa1 : R (page4NonFactorWitness p ρ) = 0 := by
      have hlin : page4NonFactorWitness p ρ =
          dilationShiftU p vonMangoldtSeqC - (p : ℂ) ^ (-ρ) • vonMangoldtSeqC := by
        funext n; simp [page4NonFactorWitness]
      rw [hlin, map_sub, _root_.map_smul, smul_eq_mul, hRU, sub_self]
    have hVa1 : adjointShiftV p (page4NonFactorWitness p ρ) =
        (p : ℂ)⁻¹ • vonMangoldtSeqC - (p : ℂ) ^ (-ρ) • adjointShiftV p vonMangoldtSeqC := by
      funext n
      by_cases hn : 1 ≤ n
      · have hpn : 1 ≤ p * n := Nat.one_le_iff_ne_zero.mpr (mul_ne_zero hp.ne_zero (by omega))
        show adjointShiftV p (page4NonFactorWitness p ρ) n =
          (p : ℂ)⁻¹ * vonMangoldtSeqC n - (p : ℂ) ^ (-ρ) * adjointShiftV p vonMangoldtSeqC n
        simp only [adjointShiftV, page4NonFactorWitness, dilationShiftU, hn, hpn, dvd_mul_right,
          and_self, ite_true, Nat.mul_div_cancel_left n hp.pos]
        ring
      · have hn0 : n = 0 := by omega
        subst hn0
        simp [adjointShiftV, vonMangoldtSeqC]
    have hRVa1 : R (adjointShiftV p (page4NonFactorWitness p ρ)) = R vonMangoldtSeqC / (p : ℂ) := by
      rw [hVa1, map_sub, _root_.map_smul, _root_.map_smul, smul_eq_mul, smul_eq_mul, hRV, mul_zero,
        sub_zero, div_eq_inv_mul]
    have hRVa1_ne : R (adjointShiftV p (page4NonFactorWitness p ρ)) ≠ 0 := by
      rw [hRVa1]
      exact div_ne_zero hRΛ hp0
    refine ⟨hR0, hRa1, by rw [hV0, hR0], hRVa1, hRVa1_ne, ?_⟩
    rintro ⟨Φ, hΦ⟩
    have h0eq := hΦ (fun _ => 0)
    have h1eq := hΦ (page4NonFactorWitness p ρ)
    rw [hV0, hR0] at h0eq
    rw [hRa1] at h1eq
    exact hRVa1_ne (h1eq.trans h0eq.symm)

/-! ### Theorem 5 (Page 5): Windowed Dual-Lattice Trigonometric Positivity & `g(0)` Cancellation -/

/-- **Theorem 5 (`TASK-TC-066R`, Page 5)**:
    1. **Exact trigonometric identity & strict positivity**: For all `d ≥ 2`, `X > 0`, `w : ℝ`,
       `cos(τ d w / X) - cos(τ w / X) = -2 sin((d+1) τ w / (2 X)) sin((d-1) τ w / (2 X))`,
       which is strictly positive on the sharp positive lobe
       `X / (d + 1) < w < min (X / (d - 1)) (2 * X / (d + 1))` (which equals `(X/(d+1), X/(d-1))`
       for every `d ≥ 3`). In particular for `d = 13, X = 1`,
       `cos(13 τ w) - cos(τ w) = -2 sin(7 τ w) sin(6 τ w) > 0` for all `w ∈ (1/14, 1/12)`.
    2. **Exact `g(0) ∑_{m ≤ M} μ(m)` cancellation & finite Möbius collapse**: Subtracting `d = 1`
       cancels `g(0) ∑_{m=1}^M μ(m)` identically, and for every `K ≥ 1` and `h : ℕ → ℂ`,
       `∑_{m=1}^K μ(m) ∑_{r=1}^{⌊K/m⌋} h(m r) = h(1)`.
    3. **Genuine `MeasureTheory.integral` even Fourier cosine identity**: For any even integrable
       `H : ℝ → ℝ` with `g(y) = ∫ H(w) exp(i τ y w) dw`,
       `2 (g(d/X) - g(1/X)) = 2 ∫ H(w) (cos(τ d w / X) - cos(τ w / X)) dw`. -/
theorem page5_windowed_dual_lattice_trig_positivity_and_g0_cancellation_tc066r :
    (∀ (d : ℕ) (X w : ℝ), 2 ≤ d → 0 < X →
      Real.cos (RiemannScope.tau * (d : ℝ) * w / X) - Real.cos (RiemannScope.tau * w / X) =
        -2 * Real.sin (((d : ℝ) + 1) * RiemannScope.tau * w / (2 * X)) *
          Real.sin (((d : ℝ) - 1) * RiemannScope.tau * w / (2 * X)) ∧
      (X / ((d : ℝ) + 1) < w → w < min (X / ((d : ℝ) - 1)) (2 * X / ((d : ℝ) + 1)) →
        0 < Real.cos (RiemannScope.tau * (d : ℝ) * w / X) - Real.cos (RiemannScope.tau * w / X))) ∧
    (∀ w : ℝ,
      Real.cos (13 * RiemannScope.tau * w) - Real.cos (RiemannScope.tau * w) =
        -2 * Real.sin (7 * RiemannScope.tau * w) * Real.sin (6 * RiemannScope.tau * w) ∧
      (1 / 14 < w → w < 1 / 12 →
        0 < Real.cos (13 * RiemannScope.tau * w) - Real.cos (RiemannScope.tau * w))) ∧
    (∀ (g0 A B : ℂ) (M : ℕ),
      (g0 * (∑ m ∈ Finset.Icc 1 M, (ArithmeticFunction.moebius m : ℂ)) + 2 * A) -
        (g0 * (∑ m ∈ Finset.Icc 1 M, (ArithmeticFunction.moebius m : ℂ)) + 2 * B) =
        2 * (A - B)) ∧
    (∀ (K : ℕ) (h : ℕ → ℂ), 1 ≤ K →
      ∑ m ∈ Finset.Icc 1 K, (ArithmeticFunction.moebius m : ℂ) *
        (∑ r ∈ Finset.Icc 1 (K / m), h (m * r)) = h 1) ∧
    (∀ (H : ℝ → ℝ) (d : ℕ) (X : ℝ),
      (∀ w : ℝ, H (-w) = H w) → Integrable H →
      let g : ℝ → ℂ := fun y =>
        ∫ w : ℝ, (H w : ℂ) * Complex.exp (Complex.I * ((RiemannScope.tau * y * w : ℝ) : ℂ))
      2 * (g ((d : ℝ) / X) - g (1 / X)) =
        (((2 : ℝ) * ∫ w : ℝ, H w *
          (Real.cos (RiemannScope.tau * (d : ℝ) * w / X) - Real.cos (RiemannScope.tau * w / X)) : ℝ) : ℂ)) := by
  have h1 : ∀ (d : ℕ) (X w : ℝ), 2 ≤ d → 0 < X →
      Real.cos (RiemannScope.tau * (d : ℝ) * w / X) - Real.cos (RiemannScope.tau * w / X) =
        -2 * Real.sin (((d : ℝ) + 1) * RiemannScope.tau * w / (2 * X)) *
          Real.sin (((d : ℝ) - 1) * RiemannScope.tau * w / (2 * X)) ∧
      (X / ((d : ℝ) + 1) < w → w < min (X / ((d : ℝ) - 1)) (2 * X / ((d : ℝ) + 1)) →
        0 < Real.cos (RiemannScope.tau * (d : ℝ) * w / X) - Real.cos (RiemannScope.tau * w / X)) := by
    intro d X w hd hX
    have htrig :
        Real.cos (RiemannScope.tau * (d : ℝ) * w / X) - Real.cos (RiemannScope.tau * w / X) =
          -2 * Real.sin (((d : ℝ) + 1) * RiemannScope.tau * w / (2 * X)) *
            Real.sin (((d : ℝ) - 1) * RiemannScope.tau * w / (2 * X)) := by
      set a : ℝ := ((d : ℝ) + 1) * RiemannScope.tau * w / (2 * X)
      set b : ℝ := ((d : ℝ) - 1) * RiemannScope.tau * w / (2 * X)
      have ha : a + b = RiemannScope.tau * (d : ℝ) * w / X := by simp only [a, b]; ring
      have hb : a - b = RiemannScope.tau * w / X := by simp only [a, b]; ring
      rw [← ha, ← hb, Real.cos_add, Real.cos_sub]
      ring
    refine ⟨htrig, ?_⟩
    intro hw1 hw2
    rw [htrig]
    have hw2_1 : w < X / ((d : ℝ) - 1) := lt_of_lt_of_le hw2 (min_le_left _ _)
    have hw2_2 : w < 2 * X / ((d : ℝ) + 1) := lt_of_lt_of_le hw2 (min_le_right _ _)
    have hd_real : (2 : ℝ) ≤ (d : ℝ) := by exact_mod_cast hd
    have hdp : (0 : ℝ) < (d : ℝ) + 1 := by linarith
    have hdm : (0 : ℝ) < (d : ℝ) - 1 := by linarith
    have hw_pos : 0 < w := lt_trans (div_pos hX hdp) hw1
    set a : ℝ := ((d : ℝ) + 1) * RiemannScope.tau * w / (2 * X)
    set b : ℝ := ((d : ℝ) - 1) * RiemannScope.tau * w / (2 * X)
    have hb_pos : 0 < b := by
      simp only [b]; exact div_pos (mul_pos (mul_pos hdm tau_pos_tc066r_aux) hw_pos) (by linarith)
    have hb_lt : b < RiemannScope.tau / 2 := by
      have hw2' : ((d : ℝ) - 1) * w < X := (lt_div_iff' hdm).mp hw2_1
      have hmul := mul_lt_mul_of_pos_right hw2' tau_pos_tc066r_aux
      simp only [b]
      rw [div_lt_div_iff (by linarith) (by norm_num : (0 : ℝ) < 2)]
      linarith
    have hsin_b : 0 < Real.sin b := by
      unfold RiemannScope.tau at hb_lt
      have hhalf : ∀ x : ℝ, 2 * x / 2 = x := fun x => by ring
      rw [hhalf] at hb_lt
      exact Real.sin_pos_of_pos_of_lt_pi hb_pos hb_lt
    have ha_gt : RiemannScope.tau / 2 < a := by
      have hw1' : X < ((d : ℝ) + 1) * w := (div_lt_iff' hdp).mp hw1
      have hmul := mul_lt_mul_of_pos_right hw1' tau_pos_tc066r_aux
      simp only [a]
      rw [div_lt_div_iff (by norm_num : (0 : ℝ) < 2) (by linarith)]
      linarith
    have ha_lt : a < RiemannScope.tau := by
      have hw2'' : ((d : ℝ) + 1) * w < 2 * X := (lt_div_iff' hdp).mp hw2_2
      have hmul := mul_lt_mul_of_pos_right hw2'' tau_pos_tc066r_aux
      simp only [a]
      rw [div_lt_iff (by linarith)]
      linarith
    have hsin_a : Real.sin a < 0 := by
      have hpos1 : 0 < a - RiemannScope.tau / 2 := by linarith
      have hlt1 : a - RiemannScope.tau / 2 < RiemannScope.tau / 2 := by linarith
      have hsin_sub : 0 < Real.sin (a - RiemannScope.tau / 2) := by
        unfold RiemannScope.tau at hpos1 hlt1 ⊢
        have hhalf : ∀ x : ℝ, 2 * x / 2 = x := fun x => by ring
        rw [hhalf] at hpos1 hlt1 ⊢
        exact Real.sin_pos_of_pos_of_lt_pi hpos1 hlt1
      have hneg : Real.sin (a - RiemannScope.tau / 2) = -Real.sin a := by
        unfold RiemannScope.tau
        have hhalf : ∀ x : ℝ, 2 * x / 2 = x := fun x => by ring
        rw [hhalf]
        exact Real.sin_sub_pi a
      linarith
    nlinarith
  refine ⟨h1, ?_, ?_, ?_, ?_⟩
  · intro w
    have h13 := h1 13 1 w (by norm_num) zero_lt_one
    refine ⟨?_, ?_⟩
    · convert h13.1 using 1 <;> ring_nf
    · intro hw1 hw2
      have hmin : w < min ((1 : ℝ) / ((13 : ℕ) - 1)) (2 * 1 / ((13 : ℕ) + 1)) := by
        rw [lt_min_iff]
        norm_num
        constructor <;> linarith
      have hpos := h13.2 (by norm_num; linarith) hmin
      convert hpos using 1
      ring_nf
  · intro g0 A B M
    ring
  · intro K h hK
    -- Reindex ∑_{m=1}^K μ(m) ∑_{r=1}^{K/m} h(m*r) = ∑_{n=1}^K (∑_{m|n} μ(m)) h(n) = h(1)
    have hstep1 :
        ∑ m ∈ Finset.Icc 1 K, (ArithmeticFunction.moebius m : ℂ) *
            (∑ r ∈ Finset.Icc 1 (K / m), h (m * r)) =
          ∑ n ∈ Finset.Icc 1 K,
            (∑ m ∈ n.divisors, (ArithmeticFunction.moebius m : ℂ)) * h n := by
      have hL :
          ∑ m ∈ Finset.Icc 1 K, (ArithmeticFunction.moebius m : ℂ) *
              (∑ r ∈ Finset.Icc 1 (K / m), h (m * r)) =
            ∑ m ∈ Finset.Icc 1 K, ∑ n ∈ (Finset.Icc 1 K).filter (fun n => m ∣ n),
              (ArithmeticFunction.moebius m : ℂ) * h n := by
        refine Finset.sum_congr rfl fun m hm => ?_
        rw [Finset.mul_sum]
        have hm1 : 1 ≤ m := (Finset.mem_Icc.mp hm).1
        refine Finset.sum_bij (fun r _ => m * r)
          (fun r hr => ?_)
          (fun a _ b _ heq => Nat.eq_of_mul_eq_mul_left (by omega) heq)
          (fun n hn => ⟨n / m, ?_, Nat.mul_div_cancel' (Finset.mem_filter.mp hn).2⟩)
          (fun _ _ => rfl)
        · have hr' := Finset.mem_Icc.mp hr
          refine Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨?_, ?_⟩, dvd_mul_right m r⟩
          · exact Nat.one_le_iff_ne_zero.mpr (mul_ne_zero (by omega) (by omega))
          · exact (Nat.le_div_iff_mul_le (by omega)).mp hr'.2 |> fun hle => by linarith [mul_comm m r]
        · have hn1 := Finset.mem_filter.mp hn
          have hn2 := Finset.mem_Icc.mp hn1.1
          refine Finset.mem_Icc.mpr ⟨?_, Nat.div_le_div_right hn2.2⟩
          rcases hn1.2 with ⟨k, rfl⟩
          have hk : 1 ≤ k := by
            by_contra hk0; push_neg at hk0
            have : k = 0 := by omega
            subst this; simp at hn2
          rw [Nat.mul_div_cancel_left k (by omega)]
          exact hk
      rw [hL]
      have hswap :
          ∑ m ∈ Finset.Icc 1 K, ∑ n ∈ (Finset.Icc 1 K).filter (fun n => m ∣ n),
              (ArithmeticFunction.moebius m : ℂ) * h n =
            ∑ n ∈ Finset.Icc 1 K, ∑ m ∈ (Finset.Icc 1 K).filter (fun m => m ∣ n),
              (ArithmeticFunction.moebius m : ℂ) * h n := by
        simp_rw [Finset.sum_filter]
        exact Finset.sum_comm
      rw [hswap]
      refine Finset.sum_congr rfl fun n hn => ?_
      rw [Finset.sum_mul]
      refine Finset.sum_congr ?_ (fun _ _ => rfl)
      ext m
      have hn' := Finset.mem_Icc.mp hn
      simp only [Finset.mem_filter, Finset.mem_Icc, Nat.mem_divisors]
      constructor
      · rintro ⟨⟨_, _⟩, hd⟩; exact ⟨hd, by omega⟩
      · rintro ⟨hd, _⟩
        have hm1 : 1 ≤ m := Nat.pos_of_dvd_of_pos hd (by omega)
        have hmn : m ≤ n := Nat.le_of_dvd (by omega) hd
        exact ⟨⟨hm1, le_trans hmn hn'.2⟩, hd⟩
    rw [hstep1]
    have hcoeff : ∀ n ∈ Finset.Icc 1 K,
        (∑ m ∈ n.divisors, (ArithmeticFunction.moebius m : ℂ)) = if n = 1 then 1 else 0 := by
      intro n _
      have h := congr_arg (fun f : ArithmeticFunction ℂ => f n)
        (ArithmeticFunction.coe_zeta_mul_coe_moebius (R := ℂ))
      simp only [ArithmeticFunction.coe_zeta_mul_apply, ArithmeticFunction.intCoe_apply,
        ArithmeticFunction.one_apply] at h
      exact h
    rw [Finset.sum_congr rfl fun n hn => by rw [hcoeff n hn]]
    simp only [ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_Icc, le_rfl, hK,
      and_self, ite_true]
  · intro H d X hHeven hHint g
    have hg_cos : ∀ y : ℝ, g y = ((∫ w : ℝ, H w * Real.cos (RiemannScope.tau * y * w) : ℝ) : ℂ) := by
      intro y
      exact even_fourier_cos_tc066r_aux H (RiemannScope.tau * y) hHeven hHint
    have hint_c1 : Integrable (fun w : ℝ => H w * Real.cos (RiemannScope.tau * ((d : ℝ) / X) * w)) := by
      refine Integrable.mono' hHint.norm
        (hHint.aestronglyMeasurable.mul
          (Real.continuous_cos.comp (continuous_const.mul continuous_id)).aestronglyMeasurable)
        (Filter.eventually_of_forall fun w => by
          rw [Real.norm_eq_abs, abs_mul, Real.norm_eq_abs]
          exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_cos_le_one _))
    have hint_c2 : Integrable (fun w : ℝ => H w * Real.cos (RiemannScope.tau * (1 / X) * w)) := by
      refine Integrable.mono' hHint.norm
        (hHint.aestronglyMeasurable.mul
          (Real.continuous_cos.comp (continuous_const.mul continuous_id)).aestronglyMeasurable)
        (Filter.eventually_of_forall fun w => by
          rw [Real.norm_eq_abs, abs_mul, Real.norm_eq_abs]
          exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_cos_le_one _))
    rw [hg_cos ((d : ℝ) / X), hg_cos (1 / X), ← Complex.ofReal_sub, ← MeasureTheory.integral_sub hint_c1 hint_c2]
    push_cast
    congr 2
    refine MeasureTheory.integral_congr_ae (Filter.eventually_of_forall fun w => ?_)
    dsimp only
    have harg1 : RiemannScope.tau * ((d : ℝ) / X) * w = RiemannScope.tau * (d : ℝ) * w / X := by ring
    have harg2 : RiemannScope.tau * (1 / X) * w = RiemannScope.tau * w / X := by ring
    rw [harg1, harg2]
    ring

/-! ### Theorem 6 (Pages 6-7): Band Equivalence, Exact Finite Identity, `W_log` Reduction, Dirichlet Inverse & Two-Way Boundedness -/

/-- **Theorem 6 (`TASK-TC-066R`, Pages 6-7)**:
    1. **Exact reduced-denominator identity & dyadic band equivalence**:
       For all `d, m, l ≥ 1`, `page6ReducedDenomJ d m l = m / gcd(l, m)`, and for `1 ≤ m ≤ M`,
       `M/2 < m/gcd(l, m) ≤ M ↔ M/2 < m ≤ M ∧ gcd(l, m) = 1`.
    2. **Genuine infinite-`l` `tsum` exact finite-band identity**:
       `L(d, M, X) = ∑_{b=1}^M μ(b) Θ_{d b}(X) D_b(M/b)` unconditionally for every `d, M ≥ 1`,
       `X > 0`, and any dual summand `F` with `Summable` lattice slices.
    3. **Exact `W_log` finite-combination reduction**:
       `∑_{b=1}^M μ(b) D_b(M/b) b^(-1/2) W_log(X/b) = ∑_{M/2 < m ≤ M} (μ(m)^2/m) ∑_{b|m} μ(b) √b W_log(X/b)`
       (making transparent that `B_M(X)` is a finite linear combination of scaled `W_log(X/b)` with
       zero nontrivial-zero poles!).
    4. **Exact multiplicative `ArithmeticFunction` identities & Dirichlet inverse**:
       `u * ζ = a`, `a * b = 1`, `b * a = 1`, exact prime-power values `a(p^k) = 1/(p+1)` and
       `b(p^k) = -(1/(p+1)) (p/(p+1))^(k-1)`, `0 ≤ a(n)`, and `|b(n)| ≤ a(n)`.
    5. **Unconditional absolute summability & genuine infinite-series two-way boundedness equivalence**:
       `Summable (|a n| / √n)`, `Summable (|b n| / √n)`, `0 < c`, and for ANY `W, B : ℝ → ℝ`,
       bounded `W` with `B(X) = c ∑' a(n)/√n W(X/n)` implies bounded `B` AND exact inversion
       `W(X) = c⁻¹ ∑' b(n)/√n B(X/n)` (and conversely!).
    6. **Exact Page 7 unconditional cutoff exponent**: For `X ≥ 1` and `X^(5/4) ≤ M`,
       `X / √M ≤ X^(3/8)`. -/
theorem page6_7_band_equivalence_exact_finite_identity_dirichlet_inverse_and_boundedness_tc066r :
    (∀ (d m l : ℕ), 1 ≤ d → 1 ≤ m → 1 ≤ l → page6ReducedDenomJ d m l = m / Nat.gcd l m) ∧
    (∀ (M m l : ℕ), 1 ≤ M → 1 ≤ m → m ≤ M → 1 ≤ l →
      (((M : ℝ) / 2 < ((m / Nat.gcd l m : ℕ) : ℝ) ∧ m / Nat.gcd l m ≤ M) ↔
        ((M : ℝ) / 2 < (m : ℝ) ∧ m ≤ M ∧ Nat.Coprime l m))) ∧
    (∀ (d M : ℕ) (X : ℝ) (F : ℝ → ℝ), 1 ≤ d → 1 ≤ M → 0 < X →
      (∀ q : ℕ, 1 ≤ q → Summable (fun k : ℕ => if 1 ≤ k then F (X * (k : ℝ) / (q : ℝ)) else 0)) →
      let Θ : ℕ → ℝ := fun q =>
        (2 * Real.sqrt X / (q : ℝ)) * ∑' k : ℕ, if 1 ≤ k then F (X * (k : ℝ) / (q : ℝ)) else 0;
      (2 * Real.sqrt X / (d : ℝ)) *
        ∑ m ∈ (Finset.Icc 1 M).filter (fun m : ℕ => (M : ℝ) / 2 < (m : ℝ)),
          ((ArithmeticFunction.moebius m : ℝ) / (m : ℝ)) *
            (∑' l : ℕ, if 1 ≤ l ∧ Nat.Coprime l m then F (X * (l : ℝ) / ((d * m : ℕ) : ℝ)) else 0) =
        ∑ b ∈ Finset.Icc 1 M,
          (ArithmeticFunction.moebius b : ℝ) * Θ (d * b) * bandSquarefreeWeightD b ((M : ℝ) / (b : ℝ))) ∧
    (∀ (M : ℕ) (X : ℝ) (Wlog : ℝ → ℝ), 1 ≤ M →
      ∑ b ∈ Finset.Icc 1 M,
          (ArithmeticFunction.moebius b : ℝ) * bandSquarefreeWeightD b ((M : ℝ) / (b : ℝ)) *
            ((Real.sqrt (b : ℝ))⁻¹ * Wlog (X / (b : ℝ))) =
        ∑ m ∈ (Finset.Icc 1 M).filter (fun m : ℕ => (M : ℝ) / 2 < (m : ℝ)),
          (((ArithmeticFunction.moebius m : ℝ) ^ 2) / (m : ℝ)) *
            ∑ b ∈ m.divisors, (ArithmeticFunction.moebius b : ℝ) * Real.sqrt (b : ℝ) * Wlog (X / (b : ℝ))) ∧
    (bandMobiusEulerU * (ArithmeticFunction.zeta : ArithmeticFunction ℝ) = bandLimitCoeffA ∧
      bandLimitCoeffA * bandLimitInvB = 1 ∧
      bandLimitInvB * bandLimitCoeffA = 1 ∧
      (∀ p k : ℕ, Nat.Prime p → 1 ≤ k →
        bandLimitCoeffA (p ^ k) = 1 / ((p : ℝ) + 1) ∧
        bandLimitInvB (p ^ k) = -(1 / ((p : ℝ) + 1)) * ((p : ℝ) / ((p : ℝ) + 1)) ^ (k - 1)) ∧
      (∀ n : ℕ, 0 ≤ bandLimitCoeffA n ∧ |bandLimitInvB n| ≤ bandLimitCoeffA n)) ∧
    (Summable (fun n : ℕ => |bandLimitCoeffA n| / Real.sqrt (n : ℝ)) ∧
      Summable (fun n : ℕ => |bandLimitInvB n| / Real.sqrt (n : ℝ)) ∧
      0 < page6BandConstantC ∧
      (∀ (W B : ℝ → ℝ),
        (∃ M_W : ℝ, ∀ y : ℝ, 0 < y → |W y| ≤ M_W) →
        (∀ X : ℝ, 0 < X → B X = page6BandConstantC * ∑' n : ℕ, (bandLimitCoeffA n / Real.sqrt (n : ℝ)) * W (X / (n : ℝ))) →
        (∃ M_B : ℝ, ∀ X : ℝ, 0 < X → |B X| ≤ M_B) ∧
        (∀ X : ℝ, 0 < X → W X = page6BandConstantC⁻¹ * ∑' n : ℕ, (bandLimitInvB n / Real.sqrt (n : ℝ)) * B (X / (n : ℝ)))) ∧
      (∀ (W B : ℝ → ℝ),
        (∃ M_B : ℝ, ∀ y : ℝ, 0 < y → |B y| ≤ M_B) →
        (∀ X : ℝ, 0 < X → W X = page6BandConstantC⁻¹ * ∑' n : ℕ, (bandLimitInvB n / Real.sqrt (n : ℝ)) * B (X / (n : ℝ))) →
        (∃ M_W : ℝ, ∀ X : ℝ, 0 < X → |W X| ≤ M_W) ∧
        (∀ X : ℝ, 0 < X → B X = page6BandConstantC * ∑' n : ℕ, (bandLimitCoeffA n / Real.sqrt (n : ℝ)) * W (X / (n : ℝ))))) ∧
    (∀ (X M : ℝ), 1 ≤ X → X ^ (5 / 4 : ℝ) ≤ M → X / Real.sqrt M ≤ X ^ (3 / 8 : ℝ)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- Part 1: page6ReducedDenomJ d m l = m / gcd(l, m)
    intro d m l hd hm hl
    have hd0 : d ≠ 0 := by omega
    have hm0 : m ≠ 0 := by omega
    have hl0 : l ≠ 0 := by omega
    have hdm0 : d * m ≠ 0 := mul_ne_zero hd0 hm0
    unfold page6ReducedDenomJ
    set g1 : ℕ := Nat.gcd l (d * m)
    set v : ℕ := (d * m) / g1
    set g2 : ℕ := Nat.gcd v d
    set g3 : ℕ := Nat.gcd l m
    have hg1_dvd : g1 ∣ d * m := Nat.gcd_dvd_right l (d * m)
    have hg1_pos : 0 < g1 := Nat.gcd_pos_of_pos_left (d * m) (by omega)
    have hdm_pos : 0 < d * m := Nat.mul_pos (by omega) (by omega)
    have hv0 : v ≠ 0 := (Nat.div_pos (Nat.le_of_dvd hdm_pos hg1_dvd) hg1_pos).ne'
    have hg2_dvd : g2 ∣ v := Nat.gcd_dvd_left v d
    have hg2_pos : 0 < g2 := Nat.gcd_pos_of_pos_right v (by omega)
    have hvg2_ne : v / g2 ≠ 0 := (Nat.div_pos (Nat.le_of_dvd (Nat.pos_of_ne_zero hv0) hg2_dvd) hg2_pos).ne'
    have hg3_dvd : g3 ∣ m := Nat.gcd_dvd_right l m
    have hg3_pos : 0 < g3 := Nat.gcd_pos_of_pos_left m (by omega)
    have hmg3_ne : m / g3 ≠ 0 := (Nat.div_pos (Nat.le_of_dvd (by omega) hg3_dvd) hg3_pos).ne'
    refine Nat.eq_of_factorization_eq hvg2_ne hmg3_ne fun p => ?_
    rw [Nat.factorization_div hg2_dvd, Nat.factorization_div hg3_dvd, Finsupp.tsub_apply,
      Finsupp.tsub_apply, Nat.factorization_gcd hv0 hd0, Nat.factorization_gcd hl0 hm0]
    simp only [Finsupp.inf_apply]
    rw [Nat.factorization_div hg1_dvd, Finsupp.tsub_apply, Nat.factorization_gcd hl0 hdm0,
      Nat.factorization_mul hd0 hm0]
    simp only [Finsupp.inf_apply, Finsupp.add_apply]
    set a : ℕ := l.factorization p
    set δ : ℕ := d.factorization p
    set em : ℕ := m.factorization p
    change (δ + em - min a (δ + em)) - min (δ + em - min a (δ + em)) δ = em - min a em
    omega
  · -- Part 2: Dyadic band equivalence
    intro M m l _hM _hm hmM hl
    have hg_pos : 0 < Nat.gcd l m := Nat.gcd_pos_of_pos_left m (by omega)
    have hg_dvd : Nat.gcd l m ∣ m := Nat.gcd_dvd_right l m
    constructor
    · rintro ⟨hgt, _⟩
      have h2gt : M < 2 * (m / Nat.gcd l m) := by
        have h' : (M : ℝ) < 2 * ((m / Nat.gcd l m : ℕ) : ℝ) := by linarith
        exact_mod_cast h'
      have hg1 : Nat.gcd l m = 1 := by
        by_contra hne
        have hg2 : 2 ≤ Nat.gcd l m := by omega
        have hmul : 2 * (m / Nat.gcd l m) ≤ Nat.gcd l m * (m / Nat.gcd l m) :=
          Nat.mul_le_mul_right _ hg2
        rw [Nat.mul_div_cancel' hg_dvd] at hmul
        omega
      refine ⟨?_, hmM, hg1⟩
      rw [hg1, Nat.div_one] at hgt
      exact hgt
    · rintro ⟨hgt, _, hcop⟩
      rw [show Nat.gcd l m = 1 from hcop, Nat.div_one]
      exact ⟨hgt, hmM⟩
  · -- Part 3: Exact finite band identity L(d, M, X) = ∑_{b=1}^M μ(b) Θ_{d b}(X) D_b(M/b)
    intro d M X F hd hM _hX hFsum Θ
    have hd_pos : (0 : ℝ) < (d : ℝ) := Nat.cast_pos.mpr (by omega)
    -- Step A: For each m ≥ 1, expand 1_{Coprime l m} via Möbius divisors and pull finite sum outside tsum
    have h_inner : ∀ m : ℕ, 1 ≤ m →
        (∑' l : ℕ, if 1 ≤ l ∧ Nat.Coprime l m then F (X * (l : ℝ) / ((d * m : ℕ) : ℝ)) else 0) =
          ∑ e ∈ m.divisors, (ArithmeticFunction.moebius e : ℝ) *
            ∑' k : ℕ, if 1 ≤ k then F (X * (k : ℝ) / ((d * (m / e) : ℕ) : ℝ)) else 0 := by
      intro m hm
      have hmob : ∀ l : ℕ,
          (if 1 ≤ l ∧ Nat.Coprime l m then F (X * (l : ℝ) / ((d * m : ℕ) : ℝ)) else 0) =
            ∑ e ∈ m.divisors, if 1 ≤ l ∧ e ∣ l then
              (ArithmeticFunction.moebius e : ℝ) * F (X * (l : ℝ) / ((d * m : ℕ) : ℝ)) else 0 := by
        intro l
        by_cases hl1 : 1 ≤ l
        · simp only [hl1, true_and]
          have hcop_mob : (∑ e ∈ m.divisors, if e ∣ l then (ArithmeticFunction.moebius e : ℝ) else 0) =
              if Nat.Coprime l m then 1 else 0 := by
            rw [← Finset.sum_filter]
            have hset : m.divisors.filter (fun e => e ∣ l) = (Nat.gcd l m).divisors := by
              ext e
              simp only [Finset.mem_filter, Nat.mem_divisors]
              have hgm : Nat.gcd l m ≠ 0 := (Nat.gcd_pos_of_pos_left m (by omega)).ne'
              constructor
              · rintro ⟨⟨hem, _⟩, hel⟩; exact ⟨Nat.dvd_gcd hel hem, hgm⟩
              · rintro ⟨heg, _⟩; exact ⟨⟨dvd_trans heg (Nat.gcd_dvd_right l m), by omega⟩,
                  dvd_trans heg (Nat.gcd_dvd_left l m)⟩
            rw [hset]
            have h := congr_arg (fun f : ArithmeticFunction ℝ => f (Nat.gcd l m))
              (ArithmeticFunction.coe_zeta_mul_coe_moebius (R := ℝ))
            simp only [ArithmeticFunction.coe_zeta_mul_apply, ArithmeticFunction.intCoe_apply,
              ArithmeticFunction.one_apply] at h
            exact h
          have hrew : (∑ e ∈ m.divisors, if e ∣ l then
              (ArithmeticFunction.moebius e : ℝ) * F (X * (l : ℝ) / ((d * m : ℕ) : ℝ)) else 0) =
              (∑ e ∈ m.divisors, if e ∣ l then (ArithmeticFunction.moebius e : ℝ) else 0) *
                F (X * (l : ℝ) / ((d * m : ℕ) : ℝ)) := by
            rw [Finset.sum_mul]
            refine Finset.sum_congr rfl fun e _ => by split_ifs <;> simp
          rw [hrew, hcop_mob]
          split_ifs <;> simp
        · simp [hl1]
      have h_each_sum : ∀ e ∈ m.divisors,
          Summable (fun l : ℕ => if 1 ≤ l ∧ e ∣ l then
            (ArithmeticFunction.moebius e : ℝ) * F (X * (l : ℝ) / ((d * m : ℕ) : ℝ)) else 0) := by
        intro e he
        have hed : e ∣ m := (Nat.mem_divisors.mp he).1
        have he1 : 1 ≤ e := Nat.pos_of_dvd_of_pos hed (by omega)
        have hme1 : 1 ≤ m / e := Nat.div_pos (Nat.le_of_dvd (by omega) hed) (by omega)
        have hbase := (hFsum (d * (m / e)) (Nat.mul_pos (by omega) hme1)).mul_left (ArithmeticFunction.moebius e : ℝ)
        have hinj : Function.Injective (fun k : ℕ => e * k) := mul_right_injective₀ (by omega)
        rw [← hinj.summable_iff]
        · refine hbase.congr fun k => ?_
          by_cases hk1 : 1 ≤ k
          · have hek1 : 1 ≤ e * k := Nat.mul_pos (by omega) (by omega)
            simp only [Function.comp_apply]
            rw [if_pos hk1, if_pos ⟨hek1, dvd_mul_right e k⟩]
            congr 2
            have he_pos : (e : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
            have hme_eq : (d * m : ℕ) = e * (d * (m / e)) := by
              calc d * m = d * (e * (m / e)) := by rw [Nat.mul_div_cancel' hed]
                _ = e * (d * (m / e)) := mul_left_comm d e (m / e)
            rw [hme_eq]
            push_cast
            field_simp [he_pos]
            ring
          · have hk0 : k = 0 := by omega
            subst hk0
            simp
        · intro l hl
          by_cases h1 : 1 ≤ l ∧ e ∣ l
          · exfalso
            rcases h1.2 with ⟨k, rfl⟩
            exact hl (Set.mem_range.mpr ⟨k, rfl⟩)
          · simp [h1]
      calc (∑' l : ℕ, if 1 ≤ l ∧ Nat.Coprime l m then F (X * (l : ℝ) / ((d * m : ℕ) : ℝ)) else 0)
          = ∑' l : ℕ, ∑ e ∈ m.divisors, if 1 ≤ l ∧ e ∣ l then
              (ArithmeticFunction.moebius e : ℝ) * F (X * (l : ℝ) / ((d * m : ℕ) : ℝ)) else 0 :=
            tsum_congr hmob
        _ = ∑ e ∈ m.divisors, ∑' l : ℕ, if 1 ≤ l ∧ e ∣ l then
              (ArithmeticFunction.moebius e : ℝ) * F (X * (l : ℝ) / ((d * m : ℕ) : ℝ)) else 0 :=
            tsum_sum h_each_sum
        _ = ∑ e ∈ m.divisors, (ArithmeticFunction.moebius e : ℝ) *
              ∑' k : ℕ, if 1 ≤ k then F (X * (k : ℝ) / ((d * (m / e) : ℕ) : ℝ)) else 0 := by
            refine Finset.sum_congr rfl fun e he => ?_
            have hed : e ∣ m := (Nat.mem_divisors.mp he).1
            have he1 : 1 ≤ e := Nat.pos_of_dvd_of_pos hed (by omega)
            have hinj : Function.Injective (fun k : ℕ => e * k) := mul_right_injective₀ (by omega)
            rw [← tsum_mul_left, ← hinj.tsum_eq]
            · refine tsum_congr fun k => ?_
              by_cases hk1 : 1 ≤ k
              · have hek1 : 1 ≤ e * k := Nat.mul_pos (by omega) (by omega)
                simp only [hk1, hek1, dvd_mul_right, and_self, ite_true]
                congr 2
                have he_pos : (e : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
                have hme_eq : (d * m : ℕ) = e * (d * (m / e)) := by
                  calc d * m = d * (e * (m / e)) := by rw [Nat.mul_div_cancel' hed]
                    _ = e * (d * (m / e)) := mul_left_comm d e (m / e)
                rw [hme_eq]
                push_cast
                field_simp [he_pos]
                ring
              · have hk0 : k = 0 := by omega
                subst hk0
                simp
            · intro l hl
              by_cases h1 : 1 ≤ l ∧ e ∣ l
              · rcases h1.2 with ⟨k, rfl⟩
                exact ⟨k, rfl⟩
              · exfalso
                exact hl (by simp [h1])
    -- Step B: Reindex finite double sum over (m, e) -> (b = m / e, e)
    let bandM : Finset ℕ := (Finset.Icc 1 M).filter (fun m : ℕ => (M : ℝ) / 2 < (m : ℝ))
    have hLHS :
        (2 * Real.sqrt X / (d : ℝ)) *
          ∑ m ∈ bandM, ((ArithmeticFunction.moebius m : ℝ) / (m : ℝ)) *
            (∑' l : ℕ, if 1 ≤ l ∧ Nat.Coprime l m then F (X * (l : ℝ) / ((d * m : ℕ) : ℝ)) else 0) =
        ∑ m ∈ bandM, ∑ e ∈ m.divisors,
          ((ArithmeticFunction.moebius m : ℝ) * (ArithmeticFunction.moebius e : ℝ) / (e : ℝ)) *
            Θ (d * (m / e)) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun m hm => ?_
      have hm1 : 1 ≤ m := (Finset.mem_Icc.mp (Finset.mem_filter.mp hm).1).1
      rw [h_inner m hm1, Finset.mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun e he => ?_
      have hed : e ∣ m := (Nat.mem_divisors.mp he).1
      have he_ne : (e : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.pos_of_dvd_of_pos hed (by omega)).ne'
      have hm_eq : (m : ℝ) = (e : ℝ) * ((m / e : ℕ) : ℝ) := by
        exact_mod_cast (Nat.mul_div_cancel' hed).symm
      have hme_ne : ((m / e : ℕ) : ℝ) ≠ 0 :=
        Nat.cast_ne_zero.mpr (Nat.div_pos (Nat.le_of_dvd (by omega) hed) (Nat.pos_of_dvd_of_pos hed (by omega))).ne'
      simp only [Θ, Nat.cast_mul, hm_eq]
      field_simp [hd_pos.ne', he_ne, hme_ne]
      ring
    rw [hLHS]
    -- Rewrite RHS as a double sum over b ∈ Icc 1 M and e ∈ band(M/b)
    let bandB : ℕ → Finset ℕ := fun b =>
      (Finset.Icc 1 (Nat.floor ((M : ℝ) / (b : ℝ)))).filter (fun e : ℕ => ((M : ℝ) / (b : ℝ)) / 2 < (e : ℝ))
    have hRHS :
        ∑ b ∈ Finset.Icc 1 M,
            (ArithmeticFunction.moebius b : ℝ) * Θ (d * b) * bandSquarefreeWeightD b ((M : ℝ) / (b : ℝ)) =
          ∑ b ∈ Finset.Icc 1 M, ∑ e ∈ bandB b,
            ((ArithmeticFunction.moebius (b * e) : ℝ) * (ArithmeticFunction.moebius e : ℝ) / (e : ℝ)) *
              Θ (d * b) := by
      refine Finset.sum_congr rfl fun b _ => ?_
      unfold bandSquarefreeWeightD
      rw [Finset.mul_sum]
      have hfilt :
          ∑ e ∈ (Finset.Icc 1 (Nat.floor ((M : ℝ) / (b : ℝ)))).filter
              (fun e : ℕ => ((M : ℝ) / (b : ℝ)) / 2 < (e : ℝ) ∧ Nat.Coprime e b),
            (ArithmeticFunction.moebius b : ℝ) * Θ (d * b) *
              (((ArithmeticFunction.moebius e : ℝ) ^ 2) / (e : ℝ)) =
          ∑ e ∈ bandB b,
            (if Nat.Coprime e b then
              (ArithmeticFunction.moebius b : ℝ) * (((ArithmeticFunction.moebius e : ℝ) ^ 2) / (e : ℝ)) *
                Θ (d * b)
            else 0) := by
        rw [← Finset.sum_filter]
        refine Finset.sum_congr ?_ (fun e _ => by ring)
        ext e
        simp only [bandB, Finset.mem_filter]
        tauto
      rw [hfilt]
      refine Finset.sum_congr rfl fun e _ => ?_
      rw [moebius_mul_coprime_sq_aux b e]
      split_ifs <;> ring
    rw [hRHS]
    -- Bijection between Sigma (bandM, divisors) and Sigma (Icc 1 M, bandB) via (m, e) <-> (m / e, e)
    rw [Finset.sum_sigma', Finset.sum_sigma']
    refine Finset.sum_bij (fun p _ => (⟨p.1 / p.2, p.2⟩ : Σ _ : ℕ, ℕ))
      (fun p hp => ?_)
      (fun p₁ hp₁ p₂ hp₂ heq => ?_)
      (fun q hq => ⟨⟨q.1 * q.2, q.2⟩, ?_, ?_⟩)
      (fun p hp => ?_)
    · rcases p with ⟨m, e⟩
      simp only [Finset.mem_sigma, bandM, Finset.mem_filter, Finset.mem_Icc, Nat.mem_divisors] at hp
      have _hm1 : 1 ≤ m := hp.1.1.1
      have hmM : m ≤ M := hp.1.1.2
      have _hgt : (M : ℝ) / 2 < (m : ℝ) := hp.1.2
      have hed : e ∣ m := hp.2.1
      have he1 : 1 ≤ e := Nat.pos_of_dvd_of_pos hed (by omega)
      have hb1 : 1 ≤ m / e := Nat.div_pos (Nat.le_of_dvd (by omega) hed) (by omega)
      have hbM : m / e ≤ M := le_trans (Nat.div_le_self m e) hmM
      have hb_pos : (0 : ℝ) < ((m / e : ℕ) : ℝ) := Nat.cast_pos.mpr (by omega)
      have hmul_eq : ((m / e : ℕ) : ℝ) * (e : ℝ) = (m : ℝ) := by
        exact_mod_cast Nat.div_mul_cancel hed
      have he_le_fl : e ≤ Nat.floor ((M : ℝ) / ((m / e : ℕ) : ℝ)) := by
        rw [Nat.le_floor_iff (by positivity)]
        rw [le_div_iff' hb_pos, hmul_eq]
        exact_mod_cast hmM
      have he_gt : ((M : ℝ) / ((m / e : ℕ) : ℝ)) / 2 < (e : ℝ) := by
        rw [div_div, div_lt_iff (by positivity)]
        have : (e : ℝ) * (((m / e : ℕ) : ℝ) * 2) = 2 * (m : ℝ) := by linarith [hmul_eq]
        linarith
      simp only [Finset.mem_sigma, bandB, Finset.mem_filter, Finset.mem_Icc]
      exact ⟨⟨hb1, hbM⟩, ⟨he1, he_le_fl⟩, he_gt⟩
    · rcases p₁ with ⟨m₁, e₁⟩
      rcases p₂ with ⟨m₂, e₂⟩
      simp only [Finset.mem_sigma, Nat.mem_divisors] at hp₁ hp₂
      have he_eq : e₁ = e₂ := by simpa using congr_arg Sigma.snd heq
      have hb_eq : m₁ / e₁ = m₂ / e₂ := by simpa using congr_arg Sigma.fst heq
      subst he_eq
      have hm_eq : m₁ = m₂ := by
        rw [← Nat.div_mul_cancel hp₁.2.1, ← Nat.div_mul_cancel hp₂.2.1, hb_eq]
      exact Sigma.ext hm_eq (heq_of_eq rfl)
    · rcases q with ⟨b, e⟩
      simp only [Finset.mem_sigma, bandB, Finset.mem_filter, Finset.mem_Icc] at hq
      have hb1 : 1 ≤ b := hq.1.1
      have _he1 : 1 ≤ e := hq.2.1.1
      have hb_pos : (0 : ℝ) < (b : ℝ) := Nat.cast_pos.mpr (by omega)
      have he_le : (e : ℝ) ≤ (M : ℝ) / (b : ℝ) :=
        (Nat.le_floor_iff (by positivity)).mp hq.2.1.2
      have hbe_le : b * e ≤ M := by
        have h1 : (b : ℝ) * (e : ℝ) ≤ (M : ℝ) := (le_div_iff' hb_pos).mp he_le
        exact_mod_cast h1
      have hbe_gt : (M : ℝ) / 2 < ((b * e : ℕ) : ℝ) := by
        have h1 := hq.2.2
        rw [div_div, div_lt_iff (by positivity)] at h1
        push_cast
        linarith
      have hbe1 : 1 ≤ b * e := Nat.mul_pos (by omega) (by omega)
      simp only [Finset.mem_sigma, bandM, Finset.mem_filter, Finset.mem_Icc, Nat.mem_divisors]
      exact ⟨⟨⟨hbe1, hbe_le⟩, hbe_gt⟩, dvd_mul_left e b, by omega⟩
    · rcases q with ⟨b, e⟩
      simp only [Finset.mem_sigma, bandB, Finset.mem_filter, Finset.mem_Icc] at hq
      have he_pos : 0 < e := lt_of_lt_of_le Nat.zero_lt_one hq.2.1.1
      dsimp only
      exact Sigma.ext (Nat.mul_div_cancel b he_pos) (heq_of_eq rfl)
    · rcases p with ⟨m, e⟩
      simp only [Finset.mem_sigma, Nat.mem_divisors] at hp
      dsimp only
      rw [Nat.div_mul_cancel hp.2.1]
  · -- Part 4: Exact W_log finite-combination identity
    intro M X Wlog hM
    let bandM : Finset ℕ := (Finset.Icc 1 M).filter (fun m : ℕ => (M : ℝ) / 2 < (m : ℝ))
    let bandB : ℕ → Finset ℕ := fun b =>
      (Finset.Icc 1 (Nat.floor ((M : ℝ) / (b : ℝ)))).filter (fun e : ℕ => ((M : ℝ) / (b : ℝ)) / 2 < (e : ℝ))
    have hLHS :
        ∑ b ∈ Finset.Icc 1 M,
            (ArithmeticFunction.moebius b : ℝ) * bandSquarefreeWeightD b ((M : ℝ) / (b : ℝ)) *
              ((Real.sqrt (b : ℝ))⁻¹ * Wlog (X / (b : ℝ))) =
          ∑ b ∈ Finset.Icc 1 M, ∑ e ∈ bandB b,
            (((ArithmeticFunction.moebius (b * e) : ℝ) ^ 2) / ((b * e : ℕ) : ℝ)) *
              ((ArithmeticFunction.moebius b : ℝ) * Real.sqrt (b : ℝ) * Wlog (X / (b : ℝ))) := by
      refine Finset.sum_congr rfl fun b hb => ?_
      have hb1 : 1 ≤ b := (Finset.mem_Icc.mp hb).1
      have hb_pos : (0 : ℝ) < (b : ℝ) := Nat.cast_pos.mpr (by omega)
      have hsb_pos : (0 : ℝ) < Real.sqrt (b : ℝ) := Real.sqrt_pos.mpr hb_pos
      unfold bandSquarefreeWeightD
      rw [Finset.mul_sum, Finset.sum_mul]
      have hfilt :
          ∑ e ∈ (Finset.Icc 1 (Nat.floor ((M : ℝ) / (b : ℝ)))).filter
              (fun e : ℕ => ((M : ℝ) / (b : ℝ)) / 2 < (e : ℝ) ∧ Nat.Coprime e b),
            (ArithmeticFunction.moebius b : ℝ) * (((ArithmeticFunction.moebius e : ℝ) ^ 2) / (e : ℝ)) *
              ((Real.sqrt (b : ℝ))⁻¹ * Wlog (X / (b : ℝ))) =
          ∑ e ∈ bandB b,
            (ArithmeticFunction.moebius b : ℝ) *
              (if Nat.Coprime e b then (ArithmeticFunction.moebius e : ℝ) ^ 2 else 0) / (e : ℝ) *
              ((Real.sqrt (b : ℝ))⁻¹ * Wlog (X / (b : ℝ))) := by
        have hsum_ite :
            ∑ e ∈ bandB b,
                (ArithmeticFunction.moebius b : ℝ) *
                  (if Nat.Coprime e b then (ArithmeticFunction.moebius e : ℝ) ^ 2 else 0) / (e : ℝ) *
                  ((Real.sqrt (b : ℝ))⁻¹ * Wlog (X / (b : ℝ))) =
              ∑ e ∈ bandB b,
                if Nat.Coprime e b then
                  (ArithmeticFunction.moebius b : ℝ) * (((ArithmeticFunction.moebius e : ℝ) ^ 2) / (e : ℝ)) *
                    ((Real.sqrt (b : ℝ))⁻¹ * Wlog (X / (b : ℝ)))
                else 0 := by
          refine Finset.sum_congr rfl fun e _ => ?_
          split_ifs <;> ring
        rw [hsum_ite, ← Finset.sum_filter]
        refine Finset.sum_congr ?_ (fun _ _ => rfl)
        ext e; simp only [bandB, Finset.mem_filter]; tauto
      rw [hfilt]
      refine Finset.sum_congr rfl fun e he => ?_
      have he1 : 1 ≤ e := (Finset.mem_Icc.mp (Finset.mem_filter.mp he).1).1
      have he_ne : (e : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
      rw [moebius_sq_prod_coprime_aux b e, Nat.cast_mul]
      have hsq : Real.sqrt (b : ℝ) * Real.sqrt (b : ℝ) = (b : ℝ) := Real.mul_self_sqrt hb_pos.le
      field_simp [hb_pos.ne', he_ne, hsb_pos.ne']
      calc (ArithmeticFunction.moebius b : ℝ) * (ArithmeticFunction.moebius (b * e) : ℝ) ^ 2 *
            Wlog (X / (b : ℝ)) * ((b : ℝ) * (e : ℝ))
          = (ArithmeticFunction.moebius b : ℝ) * (ArithmeticFunction.moebius (b * e) : ℝ) ^ 2 *
              Wlog (X / (b : ℝ)) * ((Real.sqrt (b : ℝ) * Real.sqrt (b : ℝ)) * (e : ℝ)) := by rw [hsq]
        _ = (ArithmeticFunction.moebius (b * e) : ℝ) ^ 2 *
              ((ArithmeticFunction.moebius b : ℝ) * Real.sqrt (b : ℝ) * Wlog (X / (b : ℝ))) *
              ((e : ℝ) * Real.sqrt (b : ℝ)) := by ring
    rw [hLHS]
    have hRHS :
        ∑ m ∈ bandM, (((ArithmeticFunction.moebius m : ℝ) ^ 2) / (m : ℝ)) *
            ∑ b ∈ m.divisors, (ArithmeticFunction.moebius b : ℝ) * Real.sqrt (b : ℝ) * Wlog (X / (b : ℝ)) =
          ∑ m ∈ bandM, ∑ b ∈ m.divisors,
            (((ArithmeticFunction.moebius m : ℝ) ^ 2) / (m : ℝ)) *
              ((ArithmeticFunction.moebius b : ℝ) * Real.sqrt (b : ℝ) * Wlog (X / (b : ℝ))) :=
      Finset.sum_congr rfl fun m _ => Finset.mul_sum _ _ _
    rw [hRHS, Finset.sum_sigma', Finset.sum_sigma']
    refine Finset.sum_bij (fun q _ => (⟨q.1 * q.2, q.1⟩ : Σ _ : ℕ, ℕ))
      (fun q hq => ?_)
      (fun q₁ hq₁ q₂ hq₂ heq => ?_)
      (fun p hp => ⟨⟨p.2, p.1 / p.2⟩, ?_, ?_⟩)
      (fun _ _ => rfl)
    · rcases q with ⟨b, e⟩
      simp only [Finset.mem_sigma, bandB, Finset.mem_filter, Finset.mem_Icc] at hq
      have hb1 : 1 ≤ b := hq.1.1
      have _he1 : 1 ≤ e := hq.2.1.1
      have hb_pos : (0 : ℝ) < (b : ℝ) := Nat.cast_pos.mpr (by omega)
      have he_le : (e : ℝ) ≤ (M : ℝ) / (b : ℝ) := (Nat.le_floor_iff (by positivity)).mp hq.2.1.2
      have hbe_le : b * e ≤ M := by
        have h1 : (b : ℝ) * (e : ℝ) ≤ (M : ℝ) := (le_div_iff' hb_pos).mp he_le
        exact_mod_cast h1
      have hbe_gt : (M : ℝ) / 2 < ((b * e : ℕ) : ℝ) := by
        have h1 := hq.2.2
        rw [div_div, div_lt_iff (by positivity)] at h1
        push_cast; linarith
      have hbe1 : 1 ≤ b * e := Nat.mul_pos (by omega) (by omega)
      simp only [Finset.mem_sigma, bandM, Finset.mem_filter, Finset.mem_Icc, Nat.mem_divisors]
      exact ⟨⟨⟨hbe1, hbe_le⟩, hbe_gt⟩, dvd_mul_right b e, by omega⟩
    · rcases q₁ with ⟨b₁, e₁⟩
      rcases q₂ with ⟨b₂, e₂⟩
      simp only [Finset.mem_sigma, Finset.mem_Icc] at hq₁ hq₂
      have hb_eq : b₁ = b₂ := by simpa using congr_arg Sigma.snd heq
      have hmul_eq : b₁ * e₁ = b₂ * e₂ := by simpa using congr_arg Sigma.fst heq
      subst hb_eq
      have he_eq : e₁ = e₂ := Nat.eq_of_mul_eq_mul_left (by omega) hmul_eq
      exact Sigma.ext rfl (heq_of_eq he_eq)
    · rcases p with ⟨m, b⟩
      simp only [Finset.mem_sigma, bandM, Finset.mem_filter, Finset.mem_Icc, Nat.mem_divisors] at hp
      have _hm1 : 1 ≤ m := hp.1.1.1
      have hmM : m ≤ M := hp.1.1.2
      have _hgt : (M : ℝ) / 2 < (m : ℝ) := hp.1.2
      have hbd : b ∣ m := hp.2.1
      have hb1 : 1 ≤ b := Nat.pos_of_dvd_of_pos hbd (by omega)
      have hbM : b ≤ M := le_trans (Nat.le_of_dvd (by omega) hbd) hmM
      have he1 : 1 ≤ m / b := Nat.div_pos (Nat.le_of_dvd (by omega) hbd) (by omega)
      have hb_pos : (0 : ℝ) < (b : ℝ) := Nat.cast_pos.mpr (by omega)
      have hmul_eq : (b : ℝ) * ((m / b : ℕ) : ℝ) = (m : ℝ) := by
        exact_mod_cast Nat.mul_div_cancel' hbd
      have he_le_fl : m / b ≤ Nat.floor ((M : ℝ) / (b : ℝ)) := by
        rw [Nat.le_floor_iff (by positivity), le_div_iff' hb_pos, hmul_eq]
        exact_mod_cast hmM
      have he_gt : ((M : ℝ) / (b : ℝ)) / 2 < ((m / b : ℕ) : ℝ) := by
        rw [div_div, div_lt_iff (by positivity)]
        have : ((m / b : ℕ) : ℝ) * ((b : ℝ) * 2) = 2 * (m : ℝ) := by linarith [hmul_eq]
        linarith
      simp only [Finset.mem_sigma, bandB, Finset.mem_filter, Finset.mem_Icc]
      exact ⟨⟨hb1, hbM⟩, ⟨he1, he_le_fl⟩, he_gt⟩
    · rcases p with ⟨m, b⟩
      simp only [Finset.mem_sigma, Nat.mem_divisors] at hp
      exact Sigma.ext (Nat.mul_div_cancel' hp.2.1) (heq_of_eq rfl)
  · -- Part 5: Multiplicative identities & Dirichlet inverse
    refine ⟨bandMobiusEulerU_mul_zeta_eq_A_aux, bandLimitCoeffA_mul_invB_eq_one_aux,
      by rw [mul_comm, bandLimitCoeffA_mul_invB_eq_one_aux], ?_, ?_⟩
    · intro p k hp hk
      exact ⟨bandLimitCoeffA_prime_pow_aux hp hk, bandLimitInvB_prime_pow_aux hp hk⟩
    · intro n
      exact ⟨bandLimitCoeffA_nonneg_aux n, abs_bandLimitInvB_le_A_aux n⟩
  · -- Part 6: Summability & genuine two-way boundedness equivalence
    have hA_abs_sum : Summable (fun n : ℕ => |bandLimitCoeffA n| / Real.sqrt (n : ℝ)) := by
      refine summable_bandLimitCoeffA_div_sqrt_aux.congr fun n => ?_
      rw [abs_of_nonneg (bandLimitCoeffA_nonneg_aux n)]
    have hc_pos : 0 < page6BandConstantC := by
      unfold page6BandConstantC
      have _hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
      have _htau2 : 0 < RiemannScope.tau ^ 2 := pow_pos tau_pos_tc066r_aux 2
      positivity
    refine ⟨hA_abs_sum, summable_abs_bandLimitInvB_div_sqrt_aux, hc_pos, ?_, ?_⟩
    · intro W B hW hB
      exact dirichlet_tsum_inversion_aux bandLimitInvB bandLimitCoeffA
        (by rw [mul_comm, bandLimitCoeffA_mul_invB_eq_one_aux])
        summable_abs_bandLimitInvB_div_sqrt_aux hA_abs_sum
        W B page6BandConstantC hc_pos.ne' hW hB
    · intro W B hB hW
      have hres := dirichlet_tsum_inversion_aux bandLimitCoeffA bandLimitInvB
        bandLimitCoeffA_mul_invB_eq_one_aux
        hA_abs_sum summable_abs_bandLimitInvB_div_sqrt_aux
        B W page6BandConstantC⁻¹ (inv_ne_zero hc_pos.ne') hB hW
      simpa [inv_inv] using hres
  · -- Part 7: Unconditional cutoff exponent X / √M ≤ X^(3/8) for M ≥ X^(5/4)
    intro X M hX hM
    have hX_pos : 0 < X := by linarith
    have hsqrt_le : Real.sqrt (X ^ (5 / 4 : ℝ)) ≤ Real.sqrt M := Real.sqrt_le_sqrt hM
    have hsqrt_val : Real.sqrt (X ^ (5 / 4 : ℝ)) = X ^ (5 / 8 : ℝ) := by
      rw [Real.sqrt_eq_rpow, ← Real.rpow_mul hX_pos.le]
      congr 1; norm_num
    rw [hsqrt_val] at hsqrt_le
    calc X / Real.sqrt M ≤ X / X ^ (5 / 8 : ℝ) :=
          div_le_div_of_nonneg_left hX_pos.le (Real.rpow_pos_of_pos hX_pos _) hsqrt_le
      _ = X ^ (1 : ℝ) / X ^ (5 / 8 : ℝ) := by rw [Real.rpow_one]
      _ = X ^ ((1 : ℝ) - 5 / 8) := (Real.rpow_sub hX_pos 1 (5 / 8)).symm
      _ = X ^ (3 / 8 : ℝ) := by congr 1; norm_num

/-! ### Theorem 7 (Pages 6-7 & `#73`/`#80`): Edge Cases, Entire Mellin `P_M(s)`, `A_p(s)` & Barrier 2B Algebra -/

/-- **Theorem 7 (`TASK-TC-066R`, Pages 6-7 Signed-Cutoff Analysis)**:
    1. **Exact `D_b(t)` edge cases**: `D_b(t) = 0` for `0 < t < 1` and `D_b(t) = 1` for
       `1 ≤ t < 2` (for all `b : ℕ`).
    2. **Exact harmonic discrepancy `η(z)` edge values**: `η(z) = -log 2` (`|η(z)| = log 2`)
       for `0 < z < 1`, and `η(z) = 1 - log 2` for `1 ≤ z < 2`.
    3. **Exact Mellin polynomial `P_M(s)` Euler-factor product & entirety**:
       For every `M : ℕ` and `s : ℂ`,
       `page7MellinPolyP M s = ∑_{M/2 < m ≤ M} (μ(m)^2 / m) ∏_{p | m} (1 - p^(1 - s))`,
       and `Differentiable ℂ (page7MellinPolyP M)` (entire on all of `ℂ`, carrying ZERO
       nontrivial-zero poles!).
    4. **Exact Euler factor `A_p(s)` identity & nonvanishing on `Re(s) > 0`**:
       For every prime `p` and every `s : ℂ` with `0 < s.re`:
       `1 - p^(-s) ≠ 0`, `1 - (p/(p+1)) p^(-s) ≠ 0`,
       `(1 - (p/(p+1)) p^(-s)) / (1 - p^(-s)) = 1 + 1 / ((p + 1)(p^s - 1)) ≠ 0`.
    5. **Tiers 3-4 conditional `Θ`-exponent crossover & Barrier 2B orbit contraction**:
       At `M = X^(5/4)` (`X ≥ 1`), `X^((1 + Θ)/2) / √(X^(5/4)) = X^(Θ/2 - 1/8)` and
       `Θ - 1/2 ≤ Θ/2 - 1/8` for `Θ ∈ [1/2, 3/4]`; the Barrier 2B orbit `T(r) = 1 - r/2`
       fixes `2/3`, contracts `|T(r) - 2/3| = (1/2) |r - 2/3|`, and `2 - 2α < 2/3 < 4α - 2`
       for all `2/3 < α ≤ 3/4`. -/
theorem page7_signed_cutoff_edge_cases_mellin_polynomial_and_barrier_algebra_tc066r :
    ((∀ (b : ℕ) (t : ℝ), 0 < t → t < 1 → bandSquarefreeWeightD b t = 0) ∧
      (∀ (b : ℕ) (t : ℝ), 1 ≤ t → t < 2 → bandSquarefreeWeightD b t = 1)) ∧
    ((∀ z : ℝ, 0 < z → z < 1 →
        bandHarmonicDiscrepancyEta z = -Real.log 2 ∧ |bandHarmonicDiscrepancyEta z| = Real.log 2) ∧
      (∀ z : ℝ, 1 ≤ z → z < 2 → bandHarmonicDiscrepancyEta z = 1 - Real.log 2)) ∧
    ((∀ (M : ℕ) (s : ℂ),
        page7MellinPolyP M s =
          ∑ m ∈ (Finset.Icc 1 M).filter (fun m : ℕ => (M : ℝ) / 2 < (m : ℝ)),
            (((ArithmeticFunction.moebius m : ℂ) ^ 2) / (m : ℂ)) *
              ∏ p ∈ m.primeFactors, (1 - (p : ℂ) ^ (1 - s))) ∧
      (∀ M : ℕ, Differentiable ℂ (page7MellinPolyP M))) ∧
    (∀ (p : ℕ) (s : ℂ), Nat.Prime p → 0 < s.re →
      1 - (p : ℂ) ^ (-s) ≠ 0 ∧
      1 - ((p : ℂ) / ((p : ℂ) + 1)) * (p : ℂ) ^ (-s) ≠ 0 ∧
      (1 - ((p : ℂ) / ((p : ℂ) + 1)) * (p : ℂ) ^ (-s)) / (1 - (p : ℂ) ^ (-s)) =
        1 + 1 / (((p : ℂ) + 1) * ((p : ℂ) ^ s - 1)) ∧
      1 + 1 / (((p : ℂ) + 1) * ((p : ℂ) ^ s - 1)) ≠ 0) ∧
    ((∀ (X Θ : ℝ), 1 ≤ X →
        X ^ ((1 + Θ) / 2) / Real.sqrt (X ^ (5 / 4 : ℝ)) = X ^ (Θ / 2 - 1 / 8)) ∧
      (∀ Θ : ℝ, Θ ≤ 3 / 4 → Θ - 1 / 2 ≤ Θ / 2 - 1 / 8) ∧
      barrier2BOrbitStep (2 / 3) = 2 / 3 ∧
      (∀ r : ℝ, |barrier2BOrbitStep r - 2 / 3| = (1 / 2) * |r - 2 / 3|) ∧
      (∀ α : ℝ, 2 / 3 < α → α ≤ 3 / 4 → 2 - 2 * α < 2 / 3 ∧ 2 / 3 < 4 * α - 2)) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · -- D_b(t) = 0 for 0 < t < 1
    intro b t _ht0 ht1
    unfold bandSquarefreeWeightD
    have hfl : Nat.floor t = 0 := Nat.floor_eq_zero.mpr ht1
    rw [hfl]
    simp
  · -- D_b(t) = 1 for 1 ≤ t < 2
    intro b t ht1 ht2
    unfold bandSquarefreeWeightD
    have hfl : Nat.floor t = 1 := by
      rw [Nat.floor_eq_iff (by linarith)]
      exact ⟨by norm_num; exact ht1, by norm_num; exact ht2⟩
    rw [hfl]
    have hset : (Finset.Icc 1 1).filter (fun e : ℕ => t / 2 < (e : ℝ) ∧ Nat.Coprime e b) = {1} := by
      ext e
      simp only [Finset.mem_filter, Finset.mem_Icc, Finset.mem_singleton]
      constructor
      · rintro ⟨⟨h1, h2⟩, _⟩; omega
      · rintro rfl
        refine ⟨⟨le_rfl, le_rfl⟩, ?_, Nat.coprime_one_left b⟩
        norm_num
        linarith
    rw [hset, Finset.sum_singleton]
    simp
  · -- η(z) = -log 2 for 0 < z < 1
    intro z _hz0 hz1
    unfold bandHarmonicDiscrepancyEta
    have hfl : Nat.floor z = 0 := Nat.floor_eq_zero.mpr hz1
    rw [hfl]
    have hval : (∑ j ∈ (Finset.Icc 1 0).filter (fun j : ℕ => z / 2 < (j : ℝ)), (1 : ℝ) / (j : ℝ)) -
        Real.log 2 = -Real.log 2 := by simp
    refine ⟨hval, ?_⟩
    rw [hval, abs_neg, abs_of_nonneg (Real.log_nonneg (by norm_num))]
  · -- η(z) = 1 - log 2 for 1 ≤ z < 2
    intro z hz1 hz2
    unfold bandHarmonicDiscrepancyEta
    have hfl : Nat.floor z = 1 := by
      rw [Nat.floor_eq_iff (by linarith)]
      exact ⟨by norm_num; exact hz1, by norm_num; exact hz2⟩
    rw [hfl]
    have hset : (Finset.Icc 1 1).filter (fun j : ℕ => z / 2 < (j : ℝ)) = {1} := by
      ext j
      simp only [Finset.mem_filter, Finset.mem_Icc, Finset.mem_singleton]
      constructor
      · rintro ⟨⟨h1, h2⟩, _⟩; omega
      · rintro rfl; refine ⟨⟨le_rfl, le_rfl⟩, by norm_num; linarith⟩
    rw [hset, Finset.sum_singleton]
    norm_num
  · -- P_M(s) Euler-factor product
    intro M s
    unfold page7MellinPolyP
    refine Finset.sum_congr rfl fun m _ => ?_
    by_cases hsq : Squarefree m
    · congr 1
      let f : ArithmeticFunction ℂ :=
        { toFun := fun n => if n = 0 then 0 else (n : ℂ) ^ (1 - s)
          map_zero' := by simp }
      have hf_mul : f.IsMultiplicative := by
        refine ⟨by simp [f], fun {a b} _ => ?_⟩
        by_cases ha : a = 0
        · subst ha; simp [f]
        by_cases hb : b = 0
        · subst hb; simp [f]
        have hab : a * b ≠ 0 := mul_ne_zero ha hb
        simp only [f, ArithmeticFunction.coe_mk, ha, hb, hab, ite_false, Nat.cast_mul]
        exact Complex.mul_cpow_ofReal_nonneg (Nat.cast_nonneg a) (Nat.cast_nonneg b) (1 - s)
      have hprod := ArithmeticFunction.IsMultiplicative.prodPrimeFactors_one_sub_of_squarefree f hf_mul hsq
      have hL : ∏ p ∈ m.primeFactors, (1 - (p : ℂ) ^ (1 - s)) = ∏ p ∈ m.primeFactors, (1 - f p) := by
        refine Finset.prod_congr rfl fun p hp => ?_
        have hp0 : p ≠ 0 := (Nat.prime_of_mem_primeFactors hp).ne_zero
        simp [f, hp0]
      have hR : ∑ b ∈ m.divisors, (ArithmeticFunction.moebius b : ℂ) * (b : ℂ) ^ (1 - s) =
          ∑ b ∈ m.divisors, (ArithmeticFunction.moebius b : ℂ) * f b := by
        refine Finset.sum_congr rfl fun b hb => ?_
        have hb0 : b ≠ 0 := (Nat.pos_of_mem_divisors hb).ne'
        simp [f, hb0]
      rw [hL, hR, hprod]
    · have hmz : ArithmeticFunction.moebius m = 0 :=
        ArithmeticFunction.moebius_eq_zero_of_not_squarefree hsq
      simp [hmz]
  · -- Entirety of P_M(s)
    intro M s
    unfold page7MellinPolyP
    refine DifferentiableAt.sum fun m _ => ?_
    refine (differentiableAt_const _).mul (DifferentiableAt.sum fun b hb => ?_)
    have hb0 : (b : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.pos_of_mem_divisors hb).ne'
    have hcp : DifferentiableAt ℂ (fun w : ℂ => (b : ℂ) ^ (1 - w)) s :=
      ((differentiableAt_const (1 : ℂ)).sub differentiableAt_id).const_cpow (Or.inl hb0)
    exact (differentiableAt_const _).mul hcp
  · -- Exact Euler factor A_p(s) identity & nonvanishing on Re(s) > 0
    intro p s hp hs
    have hp_pos : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr hp.pos
    have hp_gt1 : (1 : ℝ) < (p : ℝ) := by exact_mod_cast hp.one_lt
    have hp1_ne0 : (p : ℂ) + 1 ≠ 0 := by
      have : ((p + 1 : ℕ) : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero p)
      simpa using this
    have hr_lt1 : ‖(p : ℂ) ^ (-s)‖ < 1 := by
      rw [← Complex.ofReal_natCast, Complex.norm_eq_abs, Complex.abs_cpow_eq_rpow_re_of_pos hp_pos,
        Complex.neg_re, Real.rpow_neg hp_pos.le]
      exact inv_lt_one (Real.one_lt_rpow hp_gt1 hs)
    have hden1 : 1 - (p : ℂ) ^ (-s) ≠ 0 := by
      intro h0
      have : (p : ℂ) ^ (-s) = 1 := (sub_eq_zero.mp h0).symm
      rw [this, norm_one] at hr_lt1
      linarith
    have hrat_norm : ‖(p : ℂ) / ((p : ℂ) + 1)‖ < 1 := by
      have h1 : ‖(p : ℂ)‖ = (p : ℝ) := by rw [Complex.norm_eq_abs, Complex.abs_natCast]
      have h2 : ‖(p : ℂ) + 1‖ = (p : ℝ) + 1 := by
        have : (p : ℂ) + 1 = ((p + 1 : ℕ) : ℂ) := by push_cast; rfl
        rw [this, Complex.norm_eq_abs, Complex.abs_natCast]
        push_cast; rfl
      rw [norm_div, h1, h2, div_lt_one (by positivity)]
      linarith
    have hnum_ne0 : 1 - ((p : ℂ) / ((p : ℂ) + 1)) * (p : ℂ) ^ (-s) ≠ 0 := by
      intro h0
      have heq : ((p : ℂ) / ((p : ℂ) + 1)) * (p : ℂ) ^ (-s) = 1 := (sub_eq_zero.mp h0).symm
      have hnorm : ‖((p : ℂ) / ((p : ℂ) + 1)) * (p : ℂ) ^ (-s)‖ < 1 := by
        rw [norm_mul]
        calc ‖(p : ℂ) / ((p : ℂ) + 1)‖ * ‖(p : ℂ) ^ (-s)‖
            < 1 * 1 := mul_lt_mul'' hrat_norm hr_lt1 (norm_nonneg _) (norm_nonneg _)
          _ = 1 := one_mul 1
      rw [heq, norm_one] at hnorm
      linarith
    have hpz_ne0 : (p : ℂ) ^ s ≠ 0 := by
      intro h0
      have h1 := Complex.cpow_neg (p : ℂ) s
      rw [h0, inv_zero] at h1
      have hnorm : ‖(p : ℂ) ^ s‖ > 1 := by
        rw [← Complex.ofReal_natCast, Complex.norm_eq_abs, Complex.abs_cpow_eq_rpow_re_of_pos hp_pos]
        exact Real.one_lt_rpow hp_gt1 hs
      rw [h0, norm_zero] at hnorm
      linarith
    have hps_sub : (p : ℂ) ^ s - 1 ≠ 0 := by
      intro h0
      have : (p : ℂ) ^ s = 1 := sub_eq_zero.mp h0
      rw [Complex.cpow_neg, this, inv_one, sub_self] at hden1
      exact hden1 rfl
    have hid :
        (1 - ((p : ℂ) / ((p : ℂ) + 1)) * (p : ℂ) ^ (-s)) / (1 - (p : ℂ) ^ (-s)) =
          1 + 1 / (((p : ℂ) + 1) * ((p : ℂ) ^ s - 1)) := by
      rw [Complex.cpow_neg]
      have hden1' : 1 - ((p : ℂ) ^ s)⁻¹ ≠ 0 := by simpa [Complex.cpow_neg] using hden1
      field_simp [hp1_ne0, hpz_ne0, hps_sub, hden1']
      ring
    refine ⟨hden1, hnum_ne0, hid, ?_⟩
    rw [← hid]
    exact div_ne_zero hnum_ne0 hden1
  · -- Tier 3-4 exponent arithmetic
    intro X Θ hX
    have hX_pos : 0 < X := by linarith
    have hsqrt : Real.sqrt (X ^ (5 / 4 : ℝ)) = X ^ (5 / 8 : ℝ) := by
      rw [Real.sqrt_eq_rpow, ← Real.rpow_mul hX_pos.le]
      congr 1; norm_num
    rw [hsqrt, ← Real.rpow_sub hX_pos]
    congr 1; ring
  · intro Θ hΘ; linarith
  · unfold barrier2BOrbitStep; norm_num
  · intro r
    unfold barrier2BOrbitStep
    have hrew : 1 - r / 2 - 2 / 3 = -(1 / 2) * (r - 2 / 3) := by ring
    rw [hrew, abs_mul, abs_neg, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 2)]
  · intro α h1 _h2; constructor <;> linarith

end RiemannScope
