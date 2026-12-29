/-
RiemannScope.TauDualitySingleConstituent
TASK-TC-068 (EPIC-TC-042 / SUBGATE-TC-043A / OBL-CT-001A):
Why Must tau Itself Force the Two Reflections to Agree at One Constituent?
Primitive Turn Selection, Representation Controls, Repaired Dual-Comb Prefactor,
Single-Constituent Reflection Algebra, Nested Divisibility Gram & Haar Basis,
Conditional 13-Chain Subexponential Contradiction, Stronger Altered Control F_A
Converse Classification, and Formal TC-067 Errata Witnesses.

EPISTEMIC & SCOPE CLASSIFICATION:
1. CONCRETE_ANALYTIC_IN_LEAN / UNCONDITIONAL_FINITE_ARITHMETIC:
   - Theorem 1 (§2A–B — Primitive Turn & Divisibility Before Summation):
     Exact grade cancellation in `P_{b,q,K}(n)`, exact native projector
     `P_{tau,q,K}(n) = 1_{q | n}`, exact iff `b = tau` (`b > 0`) across all `n ≥ 1` & primes `q`
     AND at fixed `n = 13` across all prime powers `p^j` (`j ≥ 1`, contrasting primes-only which
     allows `b = 13 * tau`), general integer-multiple laws `P_{k*tau,q,K}(n) = 1_{q | k*n}` and
     `W_{k*tau}(n) = log(k*n)`, 13-chain admission of doubled turn `b = 2*tau` with `q = 2` leak,
     shifted sampling window `P^(1) - P^(0) = (exp(i b n) - 1) / d`, and rational-grade closure
     `exp(i n tau^(q+1)) = 1 ↔ q = 0` conditional on `Transcendental ℚ tau` (no custom axiom).
   - Theorem 2 (§2C–D — Representation Controls, Repaired Prefactor, & Periodic Rigidity):
     Corrected dual index `log_b(tau) - K` involutivity and dual spacing `b^K * b^(K*) = tau`,
     centred family `√tau * b^(K - 1/2)` complementarity for EVERY `b > 0` contrasted against
     joint group-law uniqueness (`u(0)=1 ∧ u(K+J)=u(K)u(J) ∧ u(K)u(1-K)=tau ⇒ u(1)=tau`),
     reciprocal unit scaling invariance, exact repaired §2D Fourier prefactor
     `√(tau^K / tau) = tau^((K-1)/2) = u_{1-K}^(-1/2)` matching `tau^(K - 1/2)` iff `K = 0`
     (hence disagreeing at `K = 1/2` and `K = 1`), §3 fixed-θ mismatch `(b/tau)^(z - 1/2)` and
     exact cancellation in unmarked-trace quotients, plus genuine discrete Fourier inversion
     proving `q`-periodic sequences with zero non-DC Fourier modes satisfy `A(n) = A(0) = 1`.
   - Theorem 3 (§4C — Single-Constituent Reflections, `A * star B = 1/n`, & TC-067 Bridge):
     Exact normalized amplitudes `R^C_ρ(K, n)` and `R^V_ρ(K, n)`, functional-equation agreement
     `R^C_ρ(K, n) = R^V_{1-ρ}(1-K, n)` (all `δ`) with unnormalized `(-1)^m` sign factor,
     conjugate-partner ratio `A / B = (n b^h)^(-2 δ)` (collapsing to `b`-free `n^(-2 δ)` at
     `K = 1/2`), exact `A * star B = 1/n`, exact `‖A‖^2 + ‖B‖^2 - 2/n = ‖A - B‖^2 = (4/n) sinh^2(δ log(n b^h))`,
     degenerate locus `n b^h = 1` vs non-degenerate `A = B ↔ Re(ρ) = 1/2`, rational-grade
     non-degeneracy conditional on `Transcendental ℚ tau`, and exact `n = 1` TC-067 bridge
     `normalizedReversalDefectD b ρ h = 2 - A - star B`.
   - Theorem 4 (§5A & §5C — Fourier Projector, Nested Gram/Haar, Contraction Rejection, & Chain):
     Exact `S_d S_d^*` Fourier projector `1_{d | n}` and `∑_{d | n} Λ(d) = log n`, exact nested
     divisibility finite Gram matrix `⟨v_j, v_k⟩_M` with explicit error `0 ≤ p^(-|j-k|/2) - ⟨v_j, v_k⟩_M < p^((j+k)/2)/M ≤ p^N/M`
     (zero error when `p^(max j k) | M`), exact Haar orthogonality of `w_0 = v_0` and
     `w_j = v_j - p^(-1/2) v_{j-1}` (`‖w_0‖^2 = 1`, `‖w_j‖^2 = 1 - p⁻¹`, `⟨w_j, w_k⟩ = 0` for `j ≠ k`),
     explicit unital-contraction rejection (`q^(-ρ) ≠ 1/q` on `Re(ρ) = 1/2` for all `q ≥ 2`),
     rigorous `13 / tau^2 < 1 < 13 * tau^2` (from `tau > 4`, zero banned tokens), and the
     conditional subexponential contradiction for `Y_j(ρ, ±a) = (p b^(±a))^(-j(ρ - 1/2))` under
     BOTH native `b = tau, p = 13, a = 2` AND every general base `b > 1` with `a > log p / log b`.
   - Theorem 5 (§6 — Stronger Altered Control `F_A`, Exact Converse, V1/V2 Positivity, & Blowup):
     Exact two-way converse classification (under `A(1) = 1, A(n) > 0`):
     `(∀ n ≥ 1, ∀ d | n, a(d) A(n/d) / A(n) = Λ(d)) ↔ (A completely multiplicative ∧ a = A Λ)`;
     sharp prime cutoffs `P ≥ 73` (`ℓ = 1`, `p ≥ 79`) and `P ≥ 353` (`ℓ = 2`, `p ≥ 359`) giving
     `0 < A(p) ≤ 1`, `0 < A(n) ≤ 1`, `A(13^j) = 1`, `a(13^j) = Λ(13^j)`, BOTH Version 1 (`c_u^{(a)} ≥ 0`,
     `H^{(a)} ⪰ 0`) AND Version 2 (`V_n^{mix,(a)}(u) ≥ 0`) nonnegativity for all `n ≥ 1, u ∈ ℝ`,
     and genuine exponential blowup `‖Y_j(3/5 + i t, -2)‖ = (tau^2 / 13)^(j/10) → +∞` as `j → ∞`.
   - Theorem 6 (§7 — Formal TC-067 Errata Witnesses):
     (a) Genuine `MeasureTheory.IntegrableOn` equivalence `IntegrableOn (fun X => X^(5 - 2σ)) (Set.Ioc 0 1) ↔ σ < 3`
     (confirming the TC-067 Plancherel integrand near `X = 0` diverges at `σ ≥ 3`);
     (b) Explicit 1D subspace counterexample `V = ℂ P_0 ⊆ ker L_ρ ∩ ker L_{ρ#}` with `P_0^* ∉ V`
     (confirming the prose converse in `TC_067_SAME_ZERO_GRADE_REVERSAL.md:124` was false while
     `SameZeroGradeReversal.lean:1579-1585` is sound);
     (c) Exceptional prime `A(p) = 1` at `t = (tau / 4) / log p` (`cos(t log p) = 0`) AND exact
     at-most-one prime uniqueness (`cos(t log p_1) = 0 ∧ cos(t log p_2) = 0 ⇒ p_1 = p_2` for `t > 0`).
2. ANALYTIC ARGUMENTS OUTSIDE LEAN (NOT formalized in this module):
   - Poisson summation for tempered distributions `F Δ_K = Δ_{1-K}` and Radon-measure classification
     on infinite combs, Hurwitz/Lerch functional equation `V_{1-K}(1-z, θ) = χ_+(z) C_K(z, θ)` and
     DLMF 25.11.9 / 25.12.12 asymptotics, Mellin-Perron contour extraction and `L^2(ℝ/ℤ)` Parseval
     identities, Euler-product analytic continuation of `F_A(z)` and `log H_A(z)` on `Re(z) > 3/10`,
     Lindemann's theorem (`Transcendental ℚ tau`), certified 256-bit Arb enclosures, and the open
     obligations `PRIMARY_OBLIGATION = OPEN`, `SUBGATE-TC-043A = OPEN`, `OBL-CT-001A = OPEN`,
     `LEM-TC067-SINGLE-ZERO-REVERSAL-TRANSFER = OPEN`, `tc_programme_proved = false`,
     `rh_proved = false`, `global_energy_improvement_claimed = false`.

Uses canonical circle constant `RiemannScope.tau` exclusively; zero unfinished proofs;
zero custom axioms (`#print axioms` subset of `[propext, Classical.choice, Quot.sound]`).
-/

import RiemannScope.SameZeroGradeReversal

open scoped ArithmeticFunction BigOperators Nat
open MeasureTheory Classical Filter

noncomputable section

namespace RiemannScope

/-! ### Core Definitions (`TASK-TC-068`) -/

/-- §2B divisibility projector
    `P_{b, q, K}(n) = (1 / q) ∑_{r=0}^{q-1} exp(i (n b^K) (r b^(1-K) / q))`. -/
def divisibilityProjectorP (b : ℝ) (q : ℕ) (K : ℝ) (n : ℕ) : ℂ :=
  (1 / (q : ℂ)) *
    ∑ r ∈ Finset.range q,
      Complex.exp (Complex.I * ((((n : ℝ) * b ^ K) * ((r : ℝ) * b ^ (1 - K) / (q : ℝ)) : ℝ) : ℂ))

/-- §5A shifted divisibility projector (`r = 1, ..., q` instead of `0, ..., q - 1`). -/
def shiftedDivisibilityProjectorP (b : ℝ) (q : ℕ) (K : ℝ) (n : ℕ) : ℂ :=
  (1 / (q : ℂ)) *
    ∑ r ∈ Finset.range q,
      Complex.exp
        (Complex.I * ((((n : ℝ) * b ^ K) * (((r + 1 : ℕ) : ℝ) * b ^ (1 - K) / (q : ℝ)) : ℝ) : ℂ))

/-- §2B finite divisor weight sum `W_{b, K, N}(n) = ∑_{d=1}^N Λ(d) P_{b, d, K}(n)`. -/
def finiteDivisorWeightW (b K : ℝ) (N n : ℕ) : ℂ :=
  ∑ d ∈ Finset.Icc 1 N,
    ((ArithmeticFunction.vonMangoldt d : ℝ) : ℂ) * divisibilityProjectorP b d K n

/-- §2C corrected angular dual grade index `K^*_b = log_b(tau) - K`. -/
def correctedDualGrade (b K : ℝ) : ℝ :=
  Real.log RiemannScope.tau / Real.log b - K

/-- §2C centred grade scale `u^{cent}_{b, K} = √tau * b^(K - 1/2)`. -/
def centredGradeScale (b K : ℝ) : ℝ :=
  Real.sqrt RiemannScope.tau * b ^ (K - 1 / 2)

/-- §2D exact repaired Fourier prefactor `√(u_K / tau) = tau^((K - 1) / 2) = u_{1-K}^(-1/2)`. -/
def dualCombMassPrefactor (K : ℝ) : ℝ :=
  RiemannScope.tau ^ ((K - 1) / 2)

/-- §3 fixed-mark mismatch ratio `(b / tau)^(z - 1/2)` between `V_{1-K}(1-z)` and `C_K(z)`. -/
def fixedThetaMismatchRatio (b : ℝ) (z : ℂ) : ℂ :=
  ((b / RiemannScope.tau : ℝ) : ℂ) ^ (z - 1 / 2)

/-- §3 unmarked trace scale factor `u_K^(1/2 - z) = (b^K)^(1/2 - z)`. -/
def unmarkedTraceFactorB (b K : ℝ) (z : ℂ) : ℂ :=
  ((b ^ K : ℝ) : ℂ) ^ (1 / 2 - z)

/-- §4C normalized cosine-side single-constituent amplitude `R^C_ρ(K, n) = b^(-h(ρ - 1/2)) n^(-ρ)`
    where `h = K - 1/2`. -/
def normalizedConstituentRC (b K : ℝ) (n : ℕ) (ρ : ℂ) : ℂ :=
  ((b ^ (K - 1 / 2) : ℝ) : ℂ) ^ (-(ρ - 1 / 2)) * (n : ℂ) ^ (-ρ)

/-- §4C normalized Hurwitz-side single-constituent amplitude `R^V_ρ(K, n) = b^(-h(ρ - 1/2)) n^(ρ - 1)`
    where `h = K - 1/2`. -/
def normalizedConstituentRV (b K : ℝ) (n : ℕ) (ρ : ℂ) : ℂ :=
  ((b ^ (K - 1 / 2) : ℝ) : ℂ) ^ (-(ρ - 1 / 2)) * (n : ℂ) ^ (ρ - 1)

/-- §5A Fourier mode projector `S_d S_d^*` acting on `e^(i tau n θ)`: equals `1_{d | n}`. -/
def fourierDilationProjectorSd (d n : ℕ) : ℂ :=
  (1 / (d : ℂ)) *
    ∑ r ∈ Finset.range d,
      Complex.exp (Complex.I * ((RiemannScope.tau * (n : ℝ) * (r : ℝ) / (d : ℝ) : ℝ) : ℂ))

/-- §5C nested divisibility vector `v_j(n) = p^(j/2) 1_{p^j | n}`. -/
def nestedDivisibilityVecV (p j n : ℕ) : ℝ :=
  if p ^ j ∣ n then (p : ℝ) ^ ((j : ℝ) / 2) else 0

/-- §5C finite inner product `⟨v_j, v_k⟩_M = (1 / M) ∑_{n=1}^M v_j(n) v_k(n)`. -/
def nestedDivisibilityInnerM (p M j k : ℕ) : ℝ :=
  (1 / (M : ℝ)) * ∑ n ∈ Finset.Icc 1 M, nestedDivisibilityVecV p j n * nestedDivisibilityVecV p k n

/-- §5C Haar orthogonalized nested divisibility vector
    `w_0 = v_0`, `w_j = v_j - p^(-1/2) v_{j-1}` (`j ≥ 1`). -/
def nestedHaarVecW (p j n : ℕ) : ℝ :=
  if j = 0 then
    nestedDivisibilityVecV p 0 n
  else
    nestedDivisibilityVecV p j n - (p : ℝ) ^ (-(1 / 2 : ℝ)) * nestedDivisibilityVecV p (j - 1) n

/-- §5C normalized `p`-chain amplitude `Y_j(ρ, a) = p^(j/2) R^C_ρ(1/2 + j a, p^j)`. -/
def chainAmplitudeY (b a : ℝ) (p j : ℕ) (ρ : ℂ) : ℂ :=
  ((p : ℂ) ^ ((j : ℂ) / 2)) * normalizedConstituentRC b (1 / 2 + (j : ℝ) * a) (p ^ j) ρ

/-- §6 stronger altered prime perturbation `B(p) = 2 (p^(-2/5) + p^(-3/5)) (1 + cos(t log p))`. -/
def strongAlteredPrimeB (t : ℝ) (p : ℕ) : ℝ :=
  2 * ((p : ℝ) ^ (-(2 / 5 : ℝ)) + (p : ℝ) ^ (-(3 / 5 : ℝ))) * (1 + Real.cos (t * Real.log (p : ℝ)))

/-- §6 stronger altered prime factor `A(p) = 1 - ℓ B(p)` for `p > P`, else `1`. -/
def strongAlteredPrimeA (P ℓ : ℕ) (t : ℝ) (p : ℕ) : ℝ :=
  if P < p then 1 - (ℓ : ℝ) * strongAlteredPrimeB t p else 1

/-- §6 completely multiplicative extension `A(n) = ∏_{p^e || n} A(p)^e` (`A(0) = 0`, `A(1) = 1`). -/
def strongAlteredMultA (P ℓ : ℕ) (t : ℝ) (n : ℕ) : ℝ :=
  if n = 0 then 0 else n.factorization.prod (fun p e => (strongAlteredPrimeA P ℓ t p) ^ e)

/-- §6 stronger altered von Mangoldt weight `a(n) = A(n) Λ(n)`. -/
def strongAlteredWeightA (P ℓ : ℕ) (t : ℝ) (n : ℕ) : ℝ :=
  strongAlteredMultA P ℓ t n * ArithmeticFunction.vonMangoldt n

/-- §7(b) explicit 1D non-invariant polynomial `P_0 = (T_1 - χ_ρ(1) I)(T_1 - χ_{ρ#}(1) I)`
    supported on grades `{0, 1, 2}`: lies in `ker L_ρ ∩ ker L_{ρ#}` while `P_0^* ∉ ℂ P_0`. -/
def errataNonInvariantPolyP0 (b : ℝ) (ρ : ℂ) : ℝ →₀ ℂ :=
  Finsupp.single 2 1 -
    Finsupp.single 1 (gradeCharacter b ρ 1 + gradeCharacter b (zeroPartnerSharp ρ) 1) +
    Finsupp.single 0 (gradeCharacter b ρ 1 * gradeCharacter b (zeroPartnerSharp ρ) 1)

/-! ### Private Auxiliary Lemmas -/

private theorem cos_tau_div_four_tc068_aux : Real.cos (RiemannScope.tau / 4) = 0 := by
  rw [Real.cos_eq_zero_iff]
  refine ⟨0, ?_⟩
  unfold RiemannScope.tau
  ring

private theorem tau_sq_ge_32_tc068_aux : (32 : ℝ) ≤ RiemannScope.tau ^ 2 := by
  have hle : (0 : ℝ) ≤ RiemannScope.tau / 4 := by linarith [tau_pos]
  have hsin_le : ∀ x : ℝ, 0 ≤ x → Real.sin x ≤ x := by
    intro x hx
    have hcos_int : IntervalIntegrable Real.cos volume 0 x :=
      Real.continuous_cos.intervalIntegrable 0 x
    have hone_int : IntervalIntegrable (fun _ : ℝ => (1 : ℝ)) volume 0 x :=
      continuous_const.intervalIntegrable 0 x
    have h1 := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := Real.sin) (f' := Real.cos) (fun t _ => Real.hasDerivAt_sin t) hcos_int
    have h2 := intervalIntegral.integral_mono_on hx hcos_int hone_int (fun t _ => Real.cos_le_one t)
    rw [h1, Real.sin_zero, sub_zero, intervalIntegral.integral_const, sub_zero, smul_eq_mul, mul_one] at h2
    exact h2
  have hftc : (∫ x in (0 : ℝ)..(RiemannScope.tau / 4), Real.sin x) = 1 := by
    have h1 := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun x => -Real.cos x) (f' := Real.sin)
      (fun x _ => by simpa using (Real.hasDerivAt_cos x).neg)
      (Real.continuous_sin.intervalIntegrable 0 (RiemannScope.tau / 4))
    dsimp only at h1
    rw [cos_tau_div_four_tc068_aux, Real.cos_zero] at h1
    linarith
  have hmono :
      (∫ x in (0 : ℝ)..(RiemannScope.tau / 4), Real.sin x) ≤
        ∫ x in (0 : ℝ)..(RiemannScope.tau / 4), x :=
    intervalIntegral.integral_mono_on hle
      (Real.continuous_sin.intervalIntegrable 0 (RiemannScope.tau / 4))
      (continuous_id.intervalIntegrable 0 (RiemannScope.tau / 4))
      (fun x hx => hsin_le x hx.1)
  have hid : (∫ x in (0 : ℝ)..(RiemannScope.tau / 4), x) = (RiemannScope.tau / 4) ^ 2 / 2 := by
    rw [integral_id]
    ring
  rw [hftc, hid] at hmono
  nlinarith

private theorem tau_gt_four_tc068_aux : (4 : ℝ) < RiemannScope.tau := by
  have h32 := tau_sq_ge_32_tc068_aux
  have hp := tau_pos
  nlinarith

private theorem tau_gt_one_tc068_aux : (1 : ℝ) < RiemannScope.tau := by
  linarith [tau_gt_four_tc068_aux]

private theorem exp_I_mul_eq_one_iff_tau_tc068_aux (x : ℝ) :
    Complex.exp (Complex.I * (x : ℂ)) = 1 ↔ ∃ k : ℤ, x = (k : ℝ) * RiemannScope.tau := by
  rw [Complex.exp_eq_one_iff]
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨k, ?_⟩
    unfold RiemannScope.tau
    apply Complex.ofReal_injective
    apply mul_left_cancel₀ Complex.I_ne_zero
    rw [hk]
    push_cast
    ring
  · rintro ⟨k, rfl⟩
    refine ⟨k, ?_⟩
    unfold RiemannScope.tau
    push_cast
    ring

private theorem exp_I_mul_nat_eq_pow_tc068_aux (α : ℝ) (r : ℕ) :
    Complex.exp (Complex.I * (((r : ℝ) * α : ℝ) : ℂ)) =
      (Complex.exp (Complex.I * (α : ℂ))) ^ r := by
  rw [← Complex.exp_nat_mul]
  congr 1
  push_cast
  ring

private theorem mean_exp_eq_one_of_eq_one_tc068_aux {q : ℕ} (hq : 1 ≤ q) {α : ℝ}
    (hw : Complex.exp (Complex.I * (α : ℂ)) = 1) :
    (1 / (q : ℂ)) * ∑ r ∈ Finset.range q, Complex.exp (Complex.I * (((r : ℝ) * α : ℝ) : ℂ)) = 1 := by
  have hq0 : (q : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hsum : ∑ r ∈ Finset.range q, Complex.exp (Complex.I * (((r : ℝ) * α : ℝ) : ℂ)) = (q : ℂ) := by
    calc
      ∑ r ∈ Finset.range q, Complex.exp (Complex.I * (((r : ℝ) * α : ℝ) : ℂ))
          = ∑ r ∈ Finset.range q, (Complex.exp (Complex.I * (α : ℂ))) ^ r := by
            refine Finset.sum_congr rfl ?_
            intro r _
            exact exp_I_mul_nat_eq_pow_tc068_aux α r
      _ = ∑ _r ∈ Finset.range q, (1 : ℂ) := by simp [hw]
      _ = (q : ℂ) := by simp
  rw [hsum]
  field_simp [hq0]

private theorem mean_exp_eq_zero_of_ne_one_pow_eq_one_tc068_aux {q : ℕ} {α : ℝ}
    (hw : Complex.exp (Complex.I * (α : ℂ)) ≠ 1)
    (hwq : (Complex.exp (Complex.I * (α : ℂ))) ^ q = 1) :
    (1 / (q : ℂ)) * ∑ r ∈ Finset.range q, Complex.exp (Complex.I * (((r : ℝ) * α : ℝ) : ℂ)) = 0 := by
  have hsum : ∑ r ∈ Finset.range q, Complex.exp (Complex.I * (((r : ℝ) * α : ℝ) : ℂ)) = 0 := by
    calc
      ∑ r ∈ Finset.range q, Complex.exp (Complex.I * (((r : ℝ) * α : ℝ) : ℂ))
          = ∑ r ∈ Finset.range q, (Complex.exp (Complex.I * (α : ℂ))) ^ r := by
            refine Finset.sum_congr rfl ?_
            intro r _
            exact exp_I_mul_nat_eq_pow_tc068_aux α r
      _ = ((Complex.exp (Complex.I * (α : ℂ))) ^ q - 1) / (Complex.exp (Complex.I * (α : ℂ)) - 1) :=
            geom_sum_eq hw q
      _ = 0 := by rw [hwq, sub_self, zero_div]
  rw [hsum, mul_zero]

private theorem exp_eq_one_of_mean_exp_eq_one_tc068_aux {q : ℕ} (hq : 2 ≤ q) {α : ℝ}
    (hmean : (1 / (q : ℂ)) *
      ∑ r ∈ Finset.range q, Complex.exp (Complex.I * (((r : ℝ) * α : ℝ) : ℂ)) = 1) :
    Complex.exp (Complex.I * (α : ℂ)) = 1 := by
  have hq0 : (q : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hsum : ∑ r ∈ Finset.range q, Complex.exp (Complex.I * (((r : ℝ) * α : ℝ) : ℂ)) = (q : ℂ) := by
    have hmul := congr_arg (fun z : ℂ => (q : ℂ) * z) hmean
    dsimp only at hmul
    rw [← mul_assoc, mul_one_div_cancel hq0, one_mul, mul_one] at hmul
    exact hmul
  have hre := congr_arg Complex.re hsum
  rw [Complex.re_sum, Complex.natCast_re] at hre
  have hre_term : ∀ r : ℕ, (Complex.exp (Complex.I * (((r : ℝ) * α : ℝ) : ℂ))).re =
      Real.cos ((r : ℝ) * α) := by
    intro r
    rw [mul_comm Complex.I, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
    simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, mul_zero, sub_zero, add_zero]
    ring
  have hcos_sum : ∑ r ∈ Finset.range q, Real.cos ((r : ℝ) * α) = (q : ℝ) :=
    (Finset.sum_congr rfl fun r _ => (hre_term r).symm).trans hre
  have hdiff_zero : ∑ r ∈ Finset.range q, (1 - Real.cos ((r : ℝ) * α)) = 0 := by
    rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one, hcos_sum,
      sub_self]
  have hall := (Finset.sum_eq_zero_iff_of_nonneg (fun r _ => sub_nonneg.mpr (Real.cos_le_one _))).mp hdiff_zero
  have h1mem : 1 ∈ Finset.range q := Finset.mem_range.mpr (by omega)
  have hcos1 : Real.cos α = 1 := by
    have h := hall 1 h1mem
    simp only [Nat.cast_one, one_mul] at h
    linarith
  have hsin1 : Real.sin α = 0 := by
    have hsq := Real.sin_sq_add_cos_sq α
    rw [hcos1] at hsq
    nlinarith
  rw [mul_comm Complex.I, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, hcos1, hsin1]
  simp

private theorem divisibilityProjectorP_eq_cancel_K_tc068_aux {b : ℝ} (hb : 0 < b)
    (q : ℕ) (K : ℝ) (n : ℕ) :
    divisibilityProjectorP b q K n =
      (1 / (q : ℂ)) *
        ∑ r ∈ Finset.range q, Complex.exp (Complex.I * (((r : ℝ) * (b * (n : ℝ) / (q : ℝ)) : ℝ) : ℂ)) := by
  unfold divisibilityProjectorP
  congr 1
  refine Finset.sum_congr rfl ?_
  intro r _
  congr 3
  have hpow : b ^ K * b ^ (1 - K) = b := by
    rw [← Real.rpow_add hb]
    have hexp : K + (1 - K) = 1 := by ring
    rw [hexp, Real.rpow_one]
  calc
    (n : ℝ) * b ^ K * ((r : ℝ) * b ^ (1 - K) / (q : ℝ))
        = (b ^ K * b ^ (1 - K)) * ((n : ℝ) * (r : ℝ) / (q : ℝ)) := by ring
    _ = b * ((n : ℝ) * (r : ℝ) / (q : ℝ)) := by rw [hpow]
    _ = (r : ℝ) * (b * (n : ℝ) / (q : ℝ)) := by ring

private theorem divisibilityProjectorP_int_mul_tau_tc068_aux {k q : ℕ} (hk : 1 ≤ k) (hq : 1 ≤ q)
    (K : ℝ) (n : ℕ) :
    divisibilityProjectorP ((k : ℝ) * RiemannScope.tau) q K n = if q ∣ k * n then 1 else 0 := by
  have hb : 0 < (k : ℝ) * RiemannScope.tau :=
    mul_pos (Nat.cast_pos.mpr (by omega)) tau_pos
  rw [divisibilityProjectorP_eq_cancel_K_tc068_aux hb]
  set α : ℝ := ((k : ℝ) * RiemannScope.tau) * (n : ℝ) / (q : ℝ)
  have hiff : Complex.exp (Complex.I * (α : ℂ)) = 1 ↔ q ∣ k * n := by
    rw [exp_I_mul_eq_one_iff_tau_tc068_aux]
    have hq_pos : (0 : ℝ) < (q : ℝ) := Nat.cast_pos.mpr (by omega)
    constructor
    · rintro ⟨m, hm⟩
      have h1 : ((k * n : ℕ) : ℝ) = ((m : ℝ) * (q : ℝ)) := by
        apply mul_right_cancel₀ tau_pos.ne'
        have hm' : ((k : ℝ) * RiemannScope.tau * (n : ℝ)) = (m : ℝ) * RiemannScope.tau * (q : ℝ) := by
          have := congr_arg (fun t : ℝ => t * (q : ℝ)) hm
          dsimp only [α] at this
          rw [div_mul_cancel₀ _ hq_pos.ne'] at this
          exact this
        push_cast
        linarith
      have h2 : ((k * n : ℕ) : ℤ) = m * (q : ℤ) := by exact_mod_cast h1
      have hm_nn : 0 ≤ m := by
        nlinarith [Int.natCast_nonneg (k * n), (show (0 : ℤ) < (q : ℤ) by exact_mod_cast (show 0 < q by omega))]
      refine ⟨m.toNat, ?_⟩
      have hmt : ((m.toNat : ℕ) : ℤ) = m := Int.toNat_of_nonneg hm_nn
      have h3 : ((k * n : ℕ) : ℤ) = ((q * m.toNat : ℕ) : ℤ) := by
        rw [Nat.cast_mul, Nat.cast_mul, hmt]
        rw [Nat.cast_mul] at h2
        linarith
      exact_mod_cast h3
    · rintro ⟨m, hm⟩
      refine ⟨(m : ℤ), ?_⟩
      dsimp only [α]
      rw [div_eq_iff hq_pos.ne']
      have hm' : (k : ℝ) * (n : ℝ) = (q : ℝ) * (m : ℝ) := by exact_mod_cast hm
      calc
        (k : ℝ) * RiemannScope.tau * (n : ℝ) = ((k : ℝ) * (n : ℝ)) * RiemannScope.tau := by ring
        _ = ((q : ℝ) * (m : ℝ)) * RiemannScope.tau := by rw [hm']
        _ = ((m : ℤ) : ℝ) * RiemannScope.tau * (q : ℝ) := by push_cast; ring
  split_ifs with hdvd
  · exact mean_exp_eq_one_of_eq_one_tc068_aux hq (hiff.mpr hdvd)
  · have hne : Complex.exp (Complex.I * (α : ℂ)) ≠ 1 := fun h => hdvd (hiff.mp h)
    have hpow : (Complex.exp (Complex.I * (α : ℂ))) ^ q = 1 := by
      rw [← exp_I_mul_nat_eq_pow_tc068_aux, exp_I_mul_eq_one_iff_tau_tc068_aux]
      refine ⟨((k * n : ℕ) : ℤ), ?_⟩
      dsimp only [α]
      have hq_ne : (q : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
      field_simp [hq_ne]
      push_cast
      ring
    exact mean_exp_eq_zero_of_ne_one_pow_eq_one_tc068_aux hne hpow

private theorem exp_I_tau_int_sum_tc068_aux {q : ℕ} (hq : 1 ≤ q) (z : ℤ) :
    ∑ r ∈ Finset.range q, Complex.exp (Complex.I * ((RiemannScope.tau * (z : ℝ) * (r : ℝ) / (q : ℝ) : ℝ) : ℂ)) =
      if (q : ℤ) ∣ z then (q : ℂ) else 0 := by
  set α : ℝ := RiemannScope.tau * (z : ℝ) / (q : ℝ)
  have hrew : ∀ r : ℕ,
      Complex.exp (Complex.I * ((RiemannScope.tau * (z : ℝ) * (r : ℝ) / (q : ℝ) : ℝ) : ℂ)) =
        Complex.exp (Complex.I * (((r : ℝ) * α : ℝ) : ℂ)) := by
    intro r
    congr 3
    dsimp only [α]
    ring
  simp_rw [hrew]
  have hq0 : (q : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hq_r0 : (q : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hiff : Complex.exp (Complex.I * (α : ℂ)) = 1 ↔ (q : ℤ) ∣ z := by
    rw [exp_I_mul_eq_one_iff_tau_tc068_aux]
    constructor
    · rintro ⟨m, hm⟩
      refine ⟨m, ?_⟩
      have hm' : RiemannScope.tau * (z : ℝ) = (m : ℝ) * RiemannScope.tau * (q : ℝ) := by
        have := congr_arg (fun t : ℝ => t * (q : ℝ)) hm
        dsimp only [α] at this
        rw [div_mul_cancel₀ _ hq_r0] at this
        exact this
      have hz' : (z : ℝ) = ((q : ℤ) * m : ℤ) := by
        apply mul_left_cancel₀ tau_pos.ne'
        push_cast
        linarith
      exact_mod_cast hz'
    · rintro ⟨m, hm⟩
      refine ⟨m, ?_⟩
      dsimp only [α]
      rw [div_eq_iff hq_r0]
      have hm' : (z : ℝ) = (q : ℝ) * (m : ℝ) := by exact_mod_cast hm
      rw [hm']
      ring
  split_ifs with hdvd
  · have hmean := mean_exp_eq_one_of_eq_one_tc068_aux hq (hiff.mpr hdvd)
    have hmul := congr_arg (fun w : ℂ => (q : ℂ) * w) hmean
    dsimp only at hmul
    rw [← mul_assoc, mul_one_div_cancel hq0, one_mul, mul_one] at hmul
    exact hmul
  · have hne : Complex.exp (Complex.I * (α : ℂ)) ≠ 1 := fun h => hdvd (hiff.mp h)
    have hpow : (Complex.exp (Complex.I * (α : ℂ))) ^ q = 1 := by
      rw [← exp_I_mul_nat_eq_pow_tc068_aux, exp_I_mul_eq_one_iff_tau_tc068_aux]
      refine ⟨z, ?_⟩
      dsimp only [α]
      field_simp [hq_r0]
      ring
    have hmean := mean_exp_eq_zero_of_ne_one_pow_eq_one_tc068_aux hne hpow
    have hmul := congr_arg (fun w : ℂ => (q : ℂ) * w) hmean
    dsimp only at hmul
    rw [← mul_assoc, mul_one_div_cancel hq0, one_mul, mul_zero] at hmul
    exact hmul

private theorem tau_rpow_ne_rat_of_transcendental_tc068_aux
    (htr : Transcendental ℚ RiemannScope.tau) (q : ℚ) (hq : q ≠ 0)
    (n m : ℕ) (hn : 1 ≤ n) (hm : 1 ≤ m) :
    RiemannScope.tau ^ (q : ℝ) ≠ (n : ℝ) / (m : ℝ) := by
  have hp3 := page3_mixed_grade_branch_separation_base13_collision_and_finite_prime_invariance_tc066r
  intro heq
  have hcoll := (hp3.1 RiemannScope.tau (q : ℝ) ((0 : ℚ) : ℝ) n m tau_pos hn hm).mpr (by simpa using heq)
  exact hp3.2.1 RiemannScope.tau tau_pos htr q 0 n m hq hn hm hcoll

private theorem periodic_int_eq_mod_tc068_aux {q : ℕ} (_hq : 1 ≤ q) {A : ℤ → ℂ}
    (hper : ∀ n : ℤ, A (n + (q : ℤ)) = A n) :
    ∀ k : ℤ, ∀ n : ℤ, A (n + k * (q : ℤ)) = A n := by
  intro k
  induction k using Int.induction_on with
  | hz => intro n; simp
  | hp i ih =>
      intro n
      have h1 : n + ((i : ℤ) + 1) * (q : ℤ) = (n + (i : ℤ) * (q : ℤ)) + (q : ℤ) := by ring
      rw [h1, hper, ih]
  | hn i ih =>
      intro n
      have h1 : n + (-(i : ℤ) - 1) * (q : ℤ) + (q : ℤ) = n + (-(i : ℤ)) * (q : ℤ) := by ring
      have h2 := hper (n + (-(i : ℤ) - 1) * (q : ℤ))
      rw [h1, ih] at h2
      exact h2.symm

private theorem cpow_pos_ofReal_eq_exp_tc068_aux {x : ℝ} (hx : 0 < x) (w : ℂ) :
    (x : ℂ) ^ w = Complex.exp (((Real.log x : ℝ) : ℂ) * w) := by
  rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr hx.ne'), ← Complex.ofReal_log hx.le]

private theorem norm_cpow_pos_ofReal_tc068_aux {x : ℝ} (hx : 0 < x) (w : ℂ) :
    ‖(x : ℂ) ^ w‖ = x ^ w.re := by
  rw [Complex.norm_eq_abs, Complex.abs_cpow_eq_rpow_re_of_pos hx]

private theorem star_cpow_pos_ofReal_tc068_aux {x : ℝ} (hx : 0 < x) (w : ℂ) :
    star ((x : ℂ) ^ w) = (x : ℂ) ^ (star w) := by
  rw [cpow_pos_ofReal_eq_exp_tc068_aux hx, cpow_pos_ofReal_eq_exp_tc068_aux hx,
    Complex.star_def, ← Complex.exp_conj]
  congr 1
  simp [map_mul, Complex.conj_ofReal]

private theorem count_multiples_Icc_tc068_aux {D M : ℕ} (hD : 1 ≤ D) :
    ((Finset.Icc 1 M).filter (fun n => D ∣ n)).card = M / D := by
  have hbij : ((Finset.Icc 1 M).filter (fun n => D ∣ n)) =
      (Finset.Icc 1 (M / D)).image (fun t => D * t) := by
    ext n
    simp only [Finset.mem_filter, Finset.mem_Icc, Finset.mem_image]
    constructor
    · rintro ⟨⟨hn1, hnM⟩, ⟨t, rfl⟩⟩
      refine ⟨t, ⟨?_, ?_⟩, rfl⟩
      · by_contra ht0
        have : t = 0 := by omega
        subst this
        omega
      · exact (Nat.le_div_iff_mul_le (by omega)).mpr (by rw [mul_comm]; exact hnM)
    · rintro ⟨t, ⟨ht1, htM⟩, rfl⟩
      refine ⟨⟨?_, ?_⟩, ⟨t, rfl⟩⟩
      · exact Nat.one_le_iff_ne_zero.mpr (mul_ne_zero (by omega) (by omega))
      · have := (Nat.le_div_iff_mul_le (by omega)).mp htM
        linarith
  rw [hbij, Finset.card_image_of_injective _ (fun a b hab => Nat.eq_of_mul_eq_mul_left (by omega) hab),
    Nat.card_Icc]
  exact Nat.add_sub_cancel (M / D) 1

private theorem nestedDivisibilityInnerM_eq_tc068_aux {p M : ℕ} (hp : 2 ≤ p) (_hM : 1 ≤ M) (j k : ℕ) :
    nestedDivisibilityInnerM p M j k =
      (p : ℝ) ^ (((j + k : ℕ) : ℝ) / 2) * ((M / p ^ max j k : ℕ) : ℝ) / (M : ℝ) := by
  unfold nestedDivisibilityInnerM nestedDivisibilityVecV
  have hp_pos : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr (by omega)
  have hterm : ∀ n : ℕ,
      (if p ^ j ∣ n then (p : ℝ) ^ ((j : ℝ) / 2) else 0) *
        (if p ^ k ∣ n then (p : ℝ) ^ ((k : ℝ) / 2) else 0) =
      if p ^ max j k ∣ n then (p : ℝ) ^ (((j + k : ℕ) : ℝ) / 2) else 0 := by
    intro n
    have hdvd_iff : (p ^ j ∣ n ∧ p ^ k ∣ n) ↔ p ^ max j k ∣ n := by
      rcases le_total j k with hjk | hkj
      · rw [max_eq_right hjk]
        exact ⟨fun h => h.2, fun h => ⟨dvd_trans (Nat.pow_dvd_pow p hjk) h, h⟩⟩
      · rw [max_eq_left hkj]
        exact ⟨fun h => h.1, fun h => ⟨h, dvd_trans (Nat.pow_dvd_pow p hkj) h⟩⟩
    by_cases h1 : p ^ j ∣ n <;> by_cases h2 : p ^ k ∣ n
    · have hm : p ^ max j k ∣ n := hdvd_iff.mp ⟨h1, h2⟩
      simp only [h1, h2, hm, ↓reduceIte]
      rw [← Real.rpow_add hp_pos]
      congr 1; push_cast; ring
    · have hm : ¬p ^ max j k ∣ n := fun h => h2 (hdvd_iff.mpr h).2
      simp [h1, h2, hm]
    · have hm : ¬p ^ max j k ∣ n := fun h => h1 (hdvd_iff.mpr h).1
      simp [h1, h2, hm]
    · have hm : ¬p ^ max j k ∣ n := fun h => h1 (hdvd_iff.mpr h).1
      simp [h1, h2, hm]
  simp_rw [hterm]
  rw [Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const, nsmul_eq_mul]
  have hD : 1 ≤ p ^ max j k := Nat.one_le_pow _ _ (by omega)
  rw [count_multiples_Icc_tc068_aux hD]
  ring

private theorem nestedDivisibilityInnerM_exact_div_tc068_aux {p M : ℕ} (hp : 2 ≤ p) (hM : 1 ≤ M)
    {j k : ℕ} (hdvd : p ^ max j k ∣ M) :
    nestedDivisibilityInnerM p M j k =
      (p : ℝ) ^ (-((Int.natAbs ((j : ℤ) - (k : ℤ)) : ℝ) / 2)) := by
  rw [nestedDivisibilityInnerM_eq_tc068_aux hp hM j k]
  have hp_pos : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr (by omega)
  have hM_pos : (0 : ℝ) < (M : ℝ) := Nat.cast_pos.mpr (by omega)
  have hD_pos : (0 : ℝ) < ((p ^ max j k : ℕ) : ℝ) := by exact_mod_cast (Nat.pow_pos (by omega : 0 < p))
  have hdiv_eq : ((M / p ^ max j k : ℕ) : ℝ) = (M : ℝ) / ((p ^ max j k : ℕ) : ℝ) := by
    rw [eq_div_iff hD_pos.ne']
    have hmul : (M / p ^ max j k) * p ^ max j k = M := Nat.div_mul_cancel hdvd
    exact_mod_cast hmul
  rw [hdiv_eq]
  have hcancel : (p : ℝ) ^ (((j + k : ℕ) : ℝ) / 2) * ((M : ℝ) / ((p ^ max j k : ℕ) : ℝ)) / (M : ℝ) =
      (p : ℝ) ^ (((j + k : ℕ) : ℝ) / 2) / (p : ℝ) ^ ((max j k : ℕ) : ℝ) := by
    rw [Nat.cast_pow, Real.rpow_natCast]
    field_simp [hM_pos.ne', (pow_pos hp_pos _).ne']
    ring
  rw [hcancel, ← Real.rpow_sub hp_pos]
  congr 1
  have habs : ((Int.natAbs ((j : ℤ) - (k : ℤ)) : ℕ) : ℝ) = 2 * ((max j k : ℕ) : ℝ) - ((j + k : ℕ) : ℝ) := by
    rcases le_total j k with hjk | hkj
    · rw [max_eq_right hjk]
      have hsub : (j : ℤ) - (k : ℤ) = -((k - j : ℕ) : ℤ) := by omega
      rw [hsub, Int.natAbs_neg, Int.natAbs_ofNat]
      have hkj' : ((k - j : ℕ) : ℝ) = (k : ℝ) - (j : ℝ) := Nat.cast_sub hjk
      rw [hkj']; push_cast; ring
    · rw [max_eq_left hkj]
      have hsub : (j : ℤ) - (k : ℤ) = ((j - k : ℕ) : ℤ) := by omega
      rw [hsub, Int.natAbs_ofNat]
      have hjk' : ((j - k : ℕ) : ℝ) = (j : ℝ) - (k : ℝ) := Nat.cast_sub hkj
      rw [hjk']; push_cast; ring
  rw [habs]
  ring

private theorem strong_cutoff_79_lt_one_tc068_aux :
    4 * ((79 : ℝ) ^ (-(2 / 5 : ℝ)) + (79 : ℝ) ^ (-(3 / 5 : ℝ))) < 1 := by
  set u : ℝ := (79 : ℝ) ^ (1 / 5 : ℝ)
  have hu_pos : 0 < u := Real.rpow_pos_of_pos (by norm_num) _
  have hu5 : u ^ 5 = 79 := by
    dsimp only [u]
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
    norm_num
  have hq_lt_u : (239 / 100 : ℝ) < u := by
    by_contra hle
    push_neg at hle
    have hpow : u ^ 5 ≤ (239 / 100 : ℝ) ^ 5 := pow_le_pow_left hu_pos.le hle 5
    rw [hu5] at hpow
    norm_num at hpow
  have hq_pos : (0 : ℝ) < 239 / 100 := by norm_num
  have hinv_lt : u⁻¹ < (239 / 100 : ℝ)⁻¹ := inv_lt_inv_of_lt hq_pos hq_lt_u
  have h2 : (79 : ℝ) ^ (-(2 / 5 : ℝ)) = (u⁻¹) ^ 2 := by
    dsimp only [u]
    rw [inv_pow, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), ← Real.rpow_neg (by norm_num)]
    congr 1; norm_num
  have h3 : (79 : ℝ) ^ (-(3 / 5 : ℝ)) = (u⁻¹) ^ 3 := by
    dsimp only [u]
    rw [inv_pow, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), ← Real.rpow_neg (by norm_num)]
    congr 1; norm_num
  rw [h2, h3]
  have hsq : (u⁻¹) ^ 2 < ((239 / 100 : ℝ)⁻¹) ^ 2 :=
    pow_lt_pow_left hinv_lt (inv_nonneg.mpr hu_pos.le) (by norm_num)
  have hcb : (u⁻¹) ^ 3 < ((239 / 100 : ℝ)⁻¹) ^ 3 :=
    pow_lt_pow_left hinv_lt (inv_nonneg.mpr hu_pos.le) (by norm_num)
  have hnum : 4 * (((239 / 100 : ℝ)⁻¹) ^ 2 + ((239 / 100 : ℝ)⁻¹) ^ 3) < 1 := by norm_num
  linarith

private theorem strong_cutoff_359_lt_one_tc068_aux :
    8 * ((359 : ℝ) ^ (-(2 / 5 : ℝ)) + (359 : ℝ) ^ (-(3 / 5 : ℝ))) < 1 := by
  set u : ℝ := (359 : ℝ) ^ (1 / 5 : ℝ)
  have hu_pos : 0 < u := Real.rpow_pos_of_pos (by norm_num) _
  have hu5 : u ^ 5 = 359 := by
    dsimp only [u]
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
    norm_num
  have hq_lt_u : (81 / 25 : ℝ) < u := by
    by_contra hle
    push_neg at hle
    have hpow : u ^ 5 ≤ (81 / 25 : ℝ) ^ 5 := pow_le_pow_left hu_pos.le hle 5
    rw [hu5] at hpow
    norm_num at hpow
  have hq_pos : (0 : ℝ) < 81 / 25 := by norm_num
  have hinv_lt : u⁻¹ < (81 / 25 : ℝ)⁻¹ := inv_lt_inv_of_lt hq_pos hq_lt_u
  have h2 : (359 : ℝ) ^ (-(2 / 5 : ℝ)) = (u⁻¹) ^ 2 := by
    dsimp only [u]
    rw [inv_pow, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), ← Real.rpow_neg (by norm_num)]
    congr 1; norm_num
  have h3 : (359 : ℝ) ^ (-(3 / 5 : ℝ)) = (u⁻¹) ^ 3 := by
    dsimp only [u]
    rw [inv_pow, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), ← Real.rpow_neg (by norm_num)]
    congr 1; norm_num
  rw [h2, h3]
  have hsq : (u⁻¹) ^ 2 < ((81 / 25 : ℝ)⁻¹) ^ 2 :=
    pow_lt_pow_left hinv_lt (inv_nonneg.mpr hu_pos.le) (by norm_num)
  have hcb : (u⁻¹) ^ 3 < ((81 / 25 : ℝ)⁻¹) ^ 3 :=
    pow_lt_pow_left hinv_lt (inv_nonneg.mpr hu_pos.le) (by norm_num)
  have hnum : 8 * (((81 / 25 : ℝ)⁻¹) ^ 2 + ((81 / 25 : ℝ)⁻¹) ^ 3) < 1 := by norm_num
  linarith

private theorem prime_ge_79_of_gt_73_tc068_aux {p : ℕ} (hp : p.Prime) (hgt : 73 < p) : 79 ≤ p := by
  by_contra hlt
  push_neg at hlt
  interval_cases p <;> norm_num at hp

private theorem prime_ge_359_of_gt_353_tc068_aux {p : ℕ} (hp : p.Prime) (hgt : 353 < p) : 359 ≤ p := by
  by_contra hlt
  push_neg at hlt
  interval_cases p <;> norm_num at hp

private theorem strongAlteredPrimeA_bounds_tc068_aux {P ℓ : ℕ} (t : ℝ)
    (hcase : (ℓ = 1 ∧ 73 ≤ P) ∨ (ℓ = 2 ∧ 353 ≤ P)) {p : ℕ} (hp : p.Prime) :
    0 < strongAlteredPrimeA P ℓ t p ∧ strongAlteredPrimeA P ℓ t p ≤ 1 := by
  unfold strongAlteredPrimeA
  split_ifs with hgt
  · have hp_pos : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr hp.pos
    have hcos_ge : 0 ≤ 1 + Real.cos (t * Real.log (p : ℝ)) := by linarith [Real.neg_one_le_cos (t * Real.log (p : ℝ))]
    have hcos_le : 1 + Real.cos (t * Real.log (p : ℝ)) ≤ 2 := by linarith [Real.cos_le_one (t * Real.log (p : ℝ))]
    have hrpow_nn : 0 ≤ (p : ℝ) ^ (-(2 / 5 : ℝ)) + (p : ℝ) ^ (-(3 / 5 : ℝ)) :=
      add_nonneg (Real.rpow_nonneg hp_pos.le _) (Real.rpow_nonneg hp_pos.le _)
    have hB_nn : 0 ≤ strongAlteredPrimeB t p := by
      unfold strongAlteredPrimeB
      exact mul_nonneg (mul_nonneg (by norm_num) hrpow_nn) hcos_ge
    have hB_le : strongAlteredPrimeB t p ≤ 4 * ((p : ℝ) ^ (-(2 / 5 : ℝ)) + (p : ℝ) ^ (-(3 / 5 : ℝ))) := by
      unfold strongAlteredPrimeB
      nlinarith
    refine ⟨?_, ?_⟩
    · rcases hcase with ⟨rfl, hP⟩ | ⟨rfl, hP⟩
      · have hp79 : (79 : ℝ) ≤ (p : ℝ) := by exact_mod_cast prime_ge_79_of_gt_73_tc068_aux hp (by omega)
        have h2 : (p : ℝ) ^ (-(2 / 5 : ℝ)) ≤ (79 : ℝ) ^ (-(2 / 5 : ℝ)) :=
          Real.rpow_le_rpow_of_nonpos (by norm_num) hp79 (by norm_num)
        have h3 : (p : ℝ) ^ (-(3 / 5 : ℝ)) ≤ (79 : ℝ) ^ (-(3 / 5 : ℝ)) :=
          Real.rpow_le_rpow_of_nonpos (by norm_num) hp79 (by norm_num)
        have hlt := strong_cutoff_79_lt_one_tc068_aux
        push_cast
        linarith
      · have hp359 : (359 : ℝ) ≤ (p : ℝ) := by exact_mod_cast prime_ge_359_of_gt_353_tc068_aux hp (by omega)
        have h2 : (p : ℝ) ^ (-(2 / 5 : ℝ)) ≤ (359 : ℝ) ^ (-(2 / 5 : ℝ)) :=
          Real.rpow_le_rpow_of_nonpos (by norm_num) hp359 (by norm_num)
        have h3 : (p : ℝ) ^ (-(3 / 5 : ℝ)) ≤ (359 : ℝ) ^ (-(3 / 5 : ℝ)) :=
          Real.rpow_le_rpow_of_nonpos (by norm_num) hp359 (by norm_num)
        have hlt := strong_cutoff_359_lt_one_tc068_aux
        push_cast
        linarith
    · have hprod_nn : 0 ≤ (ℓ : ℝ) * strongAlteredPrimeB t p := mul_nonneg (Nat.cast_nonneg ℓ) hB_nn
      linarith
  · exact ⟨zero_lt_one, le_rfl⟩

private theorem strongAlteredMultA_complete_mul_tc068_aux (P ℓ : ℕ) (t : ℝ) :
    strongAlteredMultA P ℓ t 1 = 1 ∧
    (∀ m n : ℕ, 1 ≤ m → 1 ≤ n →
      strongAlteredMultA P ℓ t (m * n) =
        strongAlteredMultA P ℓ t m * strongAlteredMultA P ℓ t n) ∧
    (∀ p j : ℕ, p.Prime →
      strongAlteredMultA P ℓ t (p ^ j) = (strongAlteredPrimeA P ℓ t p) ^ j) := by
  refine ⟨?_, ?_, ?_⟩
  · unfold strongAlteredMultA
    simp
  · intro m n hm hn
    have hm0 : m ≠ 0 := by omega
    have hn0 : n ≠ 0 := by omega
    have hmn0 : m * n ≠ 0 := mul_ne_zero hm0 hn0
    unfold strongAlteredMultA
    simp only [hm0, hn0, hmn0, ↓reduceIte]
    rw [Nat.factorization_mul hm0 hn0]
    exact Finsupp.prod_add_index' (fun _ => pow_zero _) (fun _ _ _ => pow_add _ _ _)
  · intro p j hp
    have hne : p ^ j ≠ 0 := pow_ne_zero j hp.ne_zero
    unfold strongAlteredMultA
    simp only [hne, ↓reduceIte, hp.factorization_pow]
    exact Finsupp.prod_single_index (pow_zero _)

private theorem strongAlteredMultA_bounds_tc068_aux {P ℓ : ℕ} (t : ℝ)
    (hcase : (ℓ = 1 ∧ 73 ≤ P) ∨ (ℓ = 2 ∧ 353 ≤ P)) {n : ℕ} (hn : 1 ≤ n) :
    0 < strongAlteredMultA P ℓ t n ∧ strongAlteredMultA P ℓ t n ≤ 1 := by
  have hn0 : n ≠ 0 := by omega
  unfold strongAlteredMultA
  simp only [hn0, ↓reduceIte, Finsupp.prod]
  refine ⟨Finset.prod_pos ?_, Finset.prod_le_one ?_ ?_⟩
  · intro p hp
    have hprime : p.Prime := Nat.prime_of_mem_primeFactors (Nat.support_factorization n ▸ hp)
    exact pow_pos (strongAlteredPrimeA_bounds_tc068_aux t hcase hprime).1 _
  · intro p hp
    have hprime : p.Prime := Nat.prime_of_mem_primeFactors (Nat.support_factorization n ▸ hp)
    exact (pow_pos (strongAlteredPrimeA_bounds_tc068_aux t hcase hprime).1 _).le
  · intro p hp
    have hprime : p.Prime := Nat.prime_of_mem_primeFactors (Nat.support_factorization n ▸ hp)
    have hb := strongAlteredPrimeA_bounds_tc068_aux t hcase hprime
    exact pow_le_one _ hb.1.le hb.2

/-! ### Public Theorems (`TASK-TC-068`) -/

/-- **Theorem 1 (`§2A–B` — Primitive Turn `tau` Selection, Fixed `n = 13` Prime-Power Uniqueness,
    Integer Multiples `b = k*tau`, 13-Chain Admission of `2*tau`, Shifted Window, & Conditional
    Rational-Grade Closure)**.

    Derivation summary:
    1. In `P_{b, q, K}(n)`, the product `b^K * b^(1 - K) = b` cancels `K` identically, reducing
       the sum to `(1 / q) ∑_{r=0}^{q-1} exp(i b n r / q)`.
    2. For `b = k * tau` (`k ≥ 1`), the phase `exp(i k tau n / q)` is a `q`-th root of unity equal
       to `1` iff `q | k n`, giving `P_{k*tau, q, K}(n) = 1_{q | k n}` and `W_{k*tau}(n) = log(k n)`.
    3. Requiring `P_{b, q, K}(n) = 1_{q | n}` for all `n ≥ 1` & primes `q` — OR at fixed `n = 13`
       for all prime powers `q = p^j` (`j ≥ 1`) — forces `b = tau` uniquely among `b > 0`; by
       contrast, primes alone at `n = 13` allow `b = 13 * tau`, and the `13`-chain `q = 13^j`
       allows doubled turn `b = 2 * tau` identically (while `q = 2` leaks `+log 2` into `W_{2*tau}(13)`).
    4. Shifting the sampling window `r ↦ r + 1` telescopes to `(exp(i b n) - 1) / d`, which vanishes
       for all `n ≥ 1` iff `b ∈ tau ℤ`.
    5. Conditional on `Transcendental ℚ tau` (reusing TC-066R Theorem 3; zero custom axiom),
       `exp(i n tau^(q + 1)) = 1` (`n ≠ 0, q ∈ ℚ`) forces `q = 0` (i.e., `K + J = 1`). -/
theorem sec2ab_divisibility_projector_tau_uniqueness_and_multiples_tc068 :
    (∀ (b : ℝ), 0 < b → ∀ (q : ℕ) (K : ℝ) (n : ℕ),
      divisibilityProjectorP b q K n =
        (1 / (q : ℂ)) *
          ∑ r ∈ Finset.range q, Complex.exp (Complex.I * (((r : ℝ) * (b * (n : ℝ) / (q : ℝ)) : ℝ) : ℂ))) ∧
    (∀ (q : ℕ), 1 ≤ q → ∀ (K : ℝ) (n : ℕ),
      divisibilityProjectorP RiemannScope.tau q K n = if q ∣ n then 1 else 0) ∧
    (∀ (b : ℝ), 0 < b →
      ((∀ (n q : ℕ), 1 ≤ n → q.Prime → ∀ K : ℝ,
        divisibilityProjectorP b q K n = if q ∣ n then 1 else 0) ↔ b = RiemannScope.tau)) ∧
    (∀ (b : ℝ), 0 < b →
      ((∀ (p j : ℕ), p.Prime → 1 ≤ j → ∀ K : ℝ,
        divisibilityProjectorP b (p ^ j) K 13 = if p ^ j ∣ 13 then 1 else 0) ↔
          b = RiemannScope.tau)) ∧
    (∀ (p : ℕ), p.Prime → ∀ K : ℝ,
      divisibilityProjectorP (13 * RiemannScope.tau) p K 13 = if p ∣ 13 then 1 else 0) ∧
    (∀ (k q : ℕ), 1 ≤ k → 1 ≤ q → ∀ (K : ℝ) (n : ℕ),
      divisibilityProjectorP ((k : ℝ) * RiemannScope.tau) q K n = if q ∣ k * n then 1 else 0) ∧
    (∀ (k n N : ℕ), 1 ≤ k → 1 ≤ n → k * n ≤ N → ∀ K : ℝ,
      finiteDivisorWeightW ((k : ℝ) * RiemannScope.tau) K N n =
        ((Real.log ((k * n : ℕ) : ℝ) : ℝ) : ℂ)) ∧
    ((∀ (j : ℕ), 1 ≤ j → ∀ (K : ℝ) (n : ℕ),
      divisibilityProjectorP (2 * RiemannScope.tau) (13 ^ j) K n = if 13 ^ j ∣ n then 1 else 0) ∧
     (∀ K : ℝ, divisibilityProjectorP (2 * RiemannScope.tau) 2 K 13 = 1) ∧
     (∀ (N : ℕ), 26 ≤ N → ∀ K : ℝ,
      finiteDivisorWeightW (2 * RiemannScope.tau) K N 13 =
        ((Real.log (13 : ℝ) + Real.log (2 : ℝ) : ℝ) : ℂ))) ∧
    (∀ (b : ℝ), 0 < b → ∀ (d : ℕ), 1 ≤ d → ∀ (K : ℝ) (n : ℕ),
      shiftedDivisibilityProjectorP b d K n - divisibilityProjectorP b d K n =
        (Complex.exp (Complex.I * ((b * (n : ℝ) : ℝ) : ℂ)) - 1) / (d : ℂ)) ∧
    (∀ (b : ℝ), 0 < b →
      ((∀ (d n : ℕ), 1 ≤ d → 1 ≤ n → ∀ K : ℝ,
        shiftedDivisibilityProjectorP b d K n = divisibilityProjectorP b d K n) ↔
        ∃ k : ℕ, 1 ≤ k ∧ b = (k : ℝ) * RiemannScope.tau)) ∧
    (Transcendental ℚ RiemannScope.tau →
      ∀ (q : ℚ) (n : ℤ), n ≠ 0 →
        (Complex.exp (Complex.I * (((n : ℝ) * RiemannScope.tau ^ ((q : ℝ) + 1) : ℝ) : ℂ)) = 1 ↔
          q = 0)) := by
  refine ⟨fun b hb q K n => divisibilityProjectorP_eq_cancel_K_tc068_aux hb q K n,
    ?_, ?_, ?_, ?_,
    fun k q hk hq K n => divisibilityProjectorP_int_mul_tau_tc068_aux hk hq K n,
    ?_, ?_, ?_, ?_, ?_⟩
  · -- Native `b = tau`.
    intro q hq K n
    simpa using divisibilityProjectorP_int_mul_tau_tc068_aux (k := 1) le_rfl hq K n
  · -- Exact iff across all `n ≥ 1` & primes `q`.
    intro b hb
    constructor
    · intro hall
      have h22 := hall 2 2 (by norm_num) Nat.prime_two 0
      simp only [dvd_refl, ↓reduceIte] at h22
      rw [divisibilityProjectorP_eq_cancel_K_tc068_aux hb] at h22
      have hexp := exp_eq_one_of_mean_exp_eq_one_tc068_aux (q := 2) le_rfl h22
      have harg : b * ((2 : ℕ) : ℝ) / ((2 : ℕ) : ℝ) = b := by norm_num
      rw [harg, exp_I_mul_eq_one_iff_tau_tc068_aux] at hexp
      obtain ⟨k_int, hk_eq⟩ := hexp
      have hk_pos : 0 < k_int := by
        have h1 : (0 : ℝ) < (k_int : ℝ) := by nlinarith [tau_pos]
        exact_mod_cast h1
      set k : ℕ := k_int.toNat
      have hk_nat_eq : ((k : ℕ) : ℤ) = k_int := Int.toNat_of_nonneg hk_pos.le
      have hk1 : 1 ≤ k := by omega
      have hb_eq : b = (k : ℝ) * RiemannScope.tau := by
        rw [hk_eq]
        congr 1
        exact_mod_cast hk_nat_eq.symm
      by_cases hk_one : k = 1
      · rw [hb_eq, hk_one, Nat.cast_one, one_mul]
      · obtain ⟨p, hp, hpdvd⟩ := Nat.exists_prime_and_dvd (show k ≠ 1 by omega)
        have h1p := hall 1 p le_rfl hp 0
        rw [hb_eq, divisibilityProjectorP_int_mul_tau_tc068_aux hk1 hp.one_lt.le 0 1, mul_one] at h1p
        have hnot : ¬p ∣ 1 := mt Nat.dvd_one.mp hp.ne_one
        simp only [hpdvd, hnot, ↓reduceIte] at h1p
        exact absurd h1p one_ne_zero
    · rintro rfl n q _ hq K
      simpa using divisibilityProjectorP_int_mul_tau_tc068_aux (k := 1) le_rfl hq.one_lt.le K n
  · -- Exact iff at fixed `n = 13` across all prime powers `p^j` (`j ≥ 1`).
    intro b hb
    constructor
    · intro hall
      have hp13 : Nat.Prime 13 := by norm_num
      have h13 := hall 13 1 hp13 le_rfl 0
      simp only [pow_one, dvd_refl, ↓reduceIte] at h13
      rw [divisibilityProjectorP_eq_cancel_K_tc068_aux hb] at h13
      have hexp := exp_eq_one_of_mean_exp_eq_one_tc068_aux (q := 13) (by norm_num) h13
      have harg : b * ((13 : ℕ) : ℝ) / ((13 : ℕ) : ℝ) = b := by norm_num
      rw [harg, exp_I_mul_eq_one_iff_tau_tc068_aux] at hexp
      obtain ⟨k_int, hk_eq⟩ := hexp
      have hk_pos : 0 < k_int := by
        have h1 : (0 : ℝ) < (k_int : ℝ) := by nlinarith [tau_pos]
        exact_mod_cast h1
      set k : ℕ := k_int.toNat
      have hk_nat_eq : ((k : ℕ) : ℤ) = k_int := Int.toNat_of_nonneg hk_pos.le
      have hk1 : 1 ≤ k := by omega
      have hb_eq : b = (k : ℝ) * RiemannScope.tau := by
        rw [hk_eq]
        congr 1
        exact_mod_cast hk_nat_eq.symm
      by_cases hk_one : k = 1
      · rw [hb_eq, hk_one, Nat.cast_one, one_mul]
      · obtain ⟨p, hp, hpdvd⟩ := Nat.exists_prime_and_dvd (show k ≠ 1 by omega)
        by_cases hp_eq : p = 13
        · subst hp_eq
          have h169 := hall 13 2 hp (by norm_num) 0
          rw [hb_eq, divisibilityProjectorP_int_mul_tau_tc068_aux hk1 (by norm_num) 0 13] at h169
          have hdvd169 : 13 ^ 2 ∣ k * 13 := by
            obtain ⟨m, hm⟩ := hpdvd
            exact ⟨m, by rw [hm]; ring⟩
          have hnot169 : ¬13 ^ 2 ∣ 13 := by norm_num
          simp only [hdvd169, hnot169, ↓reduceIte] at h169
          exact absurd h169 one_ne_zero
        · have hp1 := hall p 1 hp le_rfl 0
          rw [hb_eq, divisibilityProjectorP_int_mul_tau_tc068_aux hk1 (by simp; exact hp.one_lt.le) 0 13] at hp1
          have hdvd_k13 : p ^ 1 ∣ k * 13 := by simpa using dvd_mul_of_dvd_left hpdvd 13
          have hnot_13 : ¬p ^ 1 ∣ 13 := by
            rw [pow_one]
            intro h
            have := (Nat.prime_dvd_prime_iff_eq hp hp13).mp h
            exact hp_eq this
          simp only [hdvd_k13, hnot_13, ↓reduceIte] at hp1
          exact absurd hp1 one_ne_zero
    · rintro rfl p j hp _hj K
      have hge1 : 1 ≤ p ^ j := Nat.one_le_pow j p hp.pos
      simpa using divisibilityProjectorP_int_mul_tau_tc068_aux (k := 1) le_rfl hge1 K 13
  · -- Primes alone at `n = 13` allow `b = 13 * tau`!
    intro p hp K
    have h13 : (13 : ℝ) * RiemannScope.tau = ((13 : ℕ) : ℝ) * RiemannScope.tau := by norm_num
    rw [h13, divisibilityProjectorP_int_mul_tau_tc068_aux (by norm_num) hp.one_lt.le K 13]
    have hiff : p ∣ 13 * 13 ↔ p ∣ 13 := ⟨fun h => (hp.dvd_mul.mp h).elim id id, fun h => dvd_mul_of_dvd_left h 13⟩
    simp [hiff]
  · -- Exact finite sum `W_{k * tau}(n) = log(k * n)`.
    intro k n N hk hn hN K
    unfold finiteDivisorWeightW
    have hterm : ∀ d ∈ Finset.Icc 1 N,
        ((ArithmeticFunction.vonMangoldt d : ℝ) : ℂ) *
          divisibilityProjectorP ((k : ℝ) * RiemannScope.tau) d K n =
        if d ∣ k * n then ((ArithmeticFunction.vonMangoldt d : ℝ) : ℂ) else 0 := by
      intro d hd
      have hd1 : 1 ≤ d := (Finset.mem_Icc.mp hd).1
      rw [divisibilityProjectorP_int_mul_tau_tc068_aux hk hd1 K n]
      split_ifs <;> simp
    rw [Finset.sum_congr rfl hterm, Finset.sum_ite, Finset.sum_const_zero, add_zero]
    have hfilt : (Finset.Icc 1 N).filter (fun d => d ∣ k * n) = (k * n).divisors := by
      ext d
      simp only [Finset.mem_filter, Finset.mem_Icc, Nat.mem_divisors]
      have hkn0 : k * n ≠ 0 := mul_ne_zero (by omega) (by omega)
      constructor
      · rintro ⟨_, hdvd⟩; exact ⟨hdvd, hkn0⟩
      · rintro ⟨hdvd, _⟩
        have hd_pos : 0 < d := Nat.pos_of_dvd_of_pos hdvd (Nat.pos_of_ne_zero hkn0)
        exact ⟨⟨hd_pos, le_trans (Nat.le_of_dvd (Nat.pos_of_ne_zero hkn0) hdvd) hN⟩, hdvd⟩
    rw [hfilt, ← Complex.ofReal_sum, ArithmeticFunction.vonMangoldt_sum]
  · -- 13-chain admits `b = 2 * tau`, while `q = 2` leaks `+log 2`.
    have h2 : (2 : ℝ) * RiemannScope.tau = ((2 : ℕ) : ℝ) * RiemannScope.tau := by norm_num
    refine ⟨?_, ?_, ?_⟩
    · intro j _hj K n
      rw [h2, divisibilityProjectorP_int_mul_tau_tc068_aux (by norm_num) (Nat.one_le_pow j 13 (by norm_num)) K n]
      have hcop : Nat.Coprime (13 ^ j) 2 := (by norm_num : Nat.Coprime 13 2).pow_left j
      simp [hcop.dvd_mul_left]
    · intro K
      rw [h2, divisibilityProjectorP_int_mul_tau_tc068_aux (by norm_num) (by norm_num) K 13]
      simp
    · intro N hN K
      have hW : finiteDivisorWeightW (((2 : ℕ) : ℝ) * RiemannScope.tau) K N 13 =
          ((Real.log ((2 * 13 : ℕ) : ℝ) : ℝ) : ℂ) := by
        unfold finiteDivisorWeightW
        have hterm : ∀ d ∈ Finset.Icc 1 N,
            ((ArithmeticFunction.vonMangoldt d : ℝ) : ℂ) *
              divisibilityProjectorP (((2 : ℕ) : ℝ) * RiemannScope.tau) d K 13 =
            if d ∣ 2 * 13 then ((ArithmeticFunction.vonMangoldt d : ℝ) : ℂ) else 0 := by
          intro d hd
          rw [divisibilityProjectorP_int_mul_tau_tc068_aux (by norm_num) (Finset.mem_Icc.mp hd).1 K 13]
          split_ifs <;> simp
        rw [Finset.sum_congr rfl hterm, Finset.sum_ite, Finset.sum_const_zero, add_zero]
        have hfilt : (Finset.Icc 1 N).filter (fun d => d ∣ 2 * 13) = (2 * 13).divisors := by
          ext d
          simp only [Finset.mem_filter, Finset.mem_Icc, Nat.mem_divisors]
          constructor
          · rintro ⟨_, hdvd⟩; exact ⟨hdvd, by norm_num⟩
          · rintro ⟨hdvd, _⟩
            exact ⟨⟨Nat.pos_of_dvd_of_pos hdvd (by norm_num),
              le_trans (Nat.le_of_dvd (by norm_num) hdvd) (by omega)⟩, hdvd⟩
        rw [hfilt, ← Complex.ofReal_sum, ArithmeticFunction.vonMangoldt_sum]
      rw [h2, hW]
      congr 1
      have h26 : ((2 * 13 : ℕ) : ℝ) = (13 : ℝ) * (2 : ℝ) := by norm_num
      rw [h26, Real.log_mul (by norm_num) (by norm_num)]
  · -- Shifted sampling window telescoping identity.
    intro b hb d hd K n
    unfold shiftedDivisibilityProjectorP
    rw [divisibilityProjectorP_eq_cancel_K_tc068_aux hb]
    set α : ℝ := b * (n : ℝ) / (d : ℝ)
    set w : ℂ := Complex.exp (Complex.I * (α : ℂ))
    have hpow : b ^ K * b ^ (1 - K) = b := by
      rw [← Real.rpow_add hb]
      have : K + (1 - K) = 1 := by ring
      rw [this, Real.rpow_one]
    have hsh : ∑ r ∈ Finset.range d,
        Complex.exp (Complex.I * ((((n : ℝ) * b ^ K) * (((r + 1 : ℕ) : ℝ) * b ^ (1 - K) / (d : ℝ)) : ℝ) : ℂ)) =
        ∑ r ∈ Finset.range d, w ^ (r + 1) := by
      refine Finset.sum_congr rfl ?_
      intro r _
      have harg : (n : ℝ) * b ^ K * (((r + 1 : ℕ) : ℝ) * b ^ (1 - K) / (d : ℝ)) =
          (((r + 1 : ℕ) : ℝ) * α) := by
        dsimp only [α]
        calc
          (n : ℝ) * b ^ K * (((r + 1 : ℕ) : ℝ) * b ^ (1 - K) / (d : ℝ))
              = (b ^ K * b ^ (1 - K)) * ((n : ℝ) * ((r + 1 : ℕ) : ℝ) / (d : ℝ)) := by ring
          _ = b * ((n : ℝ) * ((r + 1 : ℕ) : ℝ) / (d : ℝ)) := by rw [hpow]
          _ = ((r + 1 : ℕ) : ℝ) * (b * (n : ℝ) / (d : ℝ)) := by ring
      rw [harg, exp_I_mul_nat_eq_pow_tc068_aux]
    have horig : ∑ r ∈ Finset.range d, Complex.exp (Complex.I * (((r : ℝ) * α : ℝ) : ℂ)) =
        ∑ r ∈ Finset.range d, w ^ r := by
      refine Finset.sum_congr rfl ?_
      intro r _
      exact exp_I_mul_nat_eq_pow_tc068_aux α r
    rw [hsh, horig, ← mul_sub, ← Finset.sum_sub_distrib, Finset.sum_range_sub (fun r => w ^ r) d, pow_zero]
    have hwd : w ^ d = Complex.exp (Complex.I * ((b * (n : ℝ) : ℝ) : ℂ)) := by
      dsimp only [w]
      rw [← exp_I_mul_nat_eq_pow_tc068_aux]
      congr 2
      dsimp only [α]
      have hd_ne : (d : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
      field_simp [hd_ne]
    rw [hwd, one_div, div_eq_mul_inv, mul_comm]
  · -- Shifted window vanishes iff `b = k * tau`.
    intro b hb
    constructor
    · intro hall
      have h1 := hall 1 1 le_rfl le_rfl 0
      have hsub : shiftedDivisibilityProjectorP b 1 0 1 - divisibilityProjectorP b 1 0 1 = 0 :=
        sub_eq_zero.mpr h1
      have htel : shiftedDivisibilityProjectorP b 1 0 1 - divisibilityProjectorP b 1 0 1 =
          (Complex.exp (Complex.I * ((b * (1 : ℝ) : ℝ) : ℂ)) - 1) / ((1 : ℕ) : ℂ) := by
        unfold shiftedDivisibilityProjectorP divisibilityProjectorP
        simp [Finset.range_one]
      rw [htel, Nat.cast_one, div_one, mul_one, sub_eq_zero, exp_I_mul_eq_one_iff_tau_tc068_aux] at hsub
      obtain ⟨k_int, hk_eq⟩ := hsub
      have hk_pos : 0 < k_int := by
        have h1' : (0 : ℝ) < (k_int : ℝ) := by nlinarith [tau_pos]
        exact_mod_cast h1'
      have hk_nat_eq : ((k_int.toNat : ℕ) : ℤ) = k_int := Int.toNat_of_nonneg hk_pos.le
      refine ⟨k_int.toNat, by omega, ?_⟩
      rw [hk_eq]
      congr 1
      exact_mod_cast hk_nat_eq.symm
    · rintro ⟨k, hk, rfl⟩ d n hd _hn K
      apply sub_eq_zero.mp
      have htel : shiftedDivisibilityProjectorP ((k : ℝ) * RiemannScope.tau) d K n -
          divisibilityProjectorP ((k : ℝ) * RiemannScope.tau) d K n =
          (Complex.exp (Complex.I * ((((k : ℝ) * RiemannScope.tau) * (n : ℝ) : ℝ) : ℂ)) - 1) / (d : ℂ) := by
        have hb' : 0 < (k : ℝ) * RiemannScope.tau := mul_pos (Nat.cast_pos.mpr (by omega)) tau_pos
        unfold shiftedDivisibilityProjectorP
        rw [divisibilityProjectorP_eq_cancel_K_tc068_aux hb']
        set α : ℝ := ((k : ℝ) * RiemannScope.tau) * (n : ℝ) / (d : ℝ)
        set w : ℂ := Complex.exp (Complex.I * (α : ℂ))
        have hpow : ((k : ℝ) * RiemannScope.tau) ^ K * ((k : ℝ) * RiemannScope.tau) ^ (1 - K) =
            (k : ℝ) * RiemannScope.tau := by
          rw [← Real.rpow_add hb']
          have h1 : K + (1 - K) = 1 := by ring
          rw [h1, Real.rpow_one]
        have hsh : ∑ r ∈ Finset.range d,
            Complex.exp (Complex.I * ((((n : ℝ) * ((k : ℝ) * RiemannScope.tau) ^ K) *
              (((r + 1 : ℕ) : ℝ) * ((k : ℝ) * RiemannScope.tau) ^ (1 - K) / (d : ℝ)) : ℝ) : ℂ)) =
            ∑ r ∈ Finset.range d, w ^ (r + 1) := by
          refine Finset.sum_congr rfl fun r _ => ?_
          have harg : (n : ℝ) * ((k : ℝ) * RiemannScope.tau) ^ K *
              (((r + 1 : ℕ) : ℝ) * ((k : ℝ) * RiemannScope.tau) ^ (1 - K) / (d : ℝ)) =
              ((r + 1 : ℕ) : ℝ) * α := by
            dsimp only [α]
            calc
              (n : ℝ) * ((k : ℝ) * RiemannScope.tau) ^ K *
                  (((r + 1 : ℕ) : ℝ) * ((k : ℝ) * RiemannScope.tau) ^ (1 - K) / (d : ℝ))
                  = (((k : ℝ) * RiemannScope.tau) ^ K * ((k : ℝ) * RiemannScope.tau) ^ (1 - K)) *
                      ((n : ℝ) * ((r + 1 : ℕ) : ℝ) / (d : ℝ)) := by ring
              _ = ((k : ℝ) * RiemannScope.tau) * ((n : ℝ) * ((r + 1 : ℕ) : ℝ) / (d : ℝ)) := by rw [hpow]
              _ = ((r + 1 : ℕ) : ℝ) * (((k : ℝ) * RiemannScope.tau) * (n : ℝ) / (d : ℝ)) := by ring
          rw [harg, exp_I_mul_nat_eq_pow_tc068_aux]
        have horig : ∑ r ∈ Finset.range d, Complex.exp (Complex.I * (((r : ℝ) * α : ℝ) : ℂ)) =
            ∑ r ∈ Finset.range d, w ^ r :=
          Finset.sum_congr rfl fun r _ => exp_I_mul_nat_eq_pow_tc068_aux α r
        rw [hsh, horig, ← mul_sub, ← Finset.sum_sub_distrib, Finset.sum_range_sub (fun r => w ^ r) d, pow_zero]
        have hwd : w ^ d = Complex.exp (Complex.I * ((((k : ℝ) * RiemannScope.tau) * (n : ℝ) : ℝ) : ℂ)) := by
          dsimp only [w]; rw [← exp_I_mul_nat_eq_pow_tc068_aux]; congr 2; dsimp only [α]
          have hd_ne : (d : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
          field_simp [hd_ne]
        rw [hwd, one_div, div_eq_mul_inv, mul_comm]
      rw [htel]
      have hexp1 : Complex.exp (Complex.I * ((((k : ℝ) * RiemannScope.tau) * (n : ℝ) : ℝ) : ℂ)) = 1 := by
        rw [exp_I_mul_eq_one_iff_tau_tc068_aux]
        exact ⟨((k * n : ℕ) : ℤ), by push_cast; ring⟩
      rw [hexp1, sub_self, zero_div]
  · -- Rational-grade closure conditional on `Transcendental ℚ tau`.
    intro htr q n hn
    rw [exp_I_mul_eq_one_iff_tau_tc068_aux]
    constructor
    · rintro ⟨k, hk⟩
      by_contra hq0
      have hpow_add : RiemannScope.tau ^ ((q : ℝ) + 1) = RiemannScope.tau ^ (q : ℝ) * RiemannScope.tau := by
        rw [Real.rpow_add tau_pos, Real.rpow_one]
      rw [hpow_add] at hk
      have htau_q : (n : ℝ) * RiemannScope.tau ^ (q : ℝ) = (k : ℝ) := by
        apply mul_right_cancel₀ tau_pos.ne'
        linarith
      have htau_pos : 0 < RiemannScope.tau ^ (q : ℝ) := Real.rpow_pos_of_pos tau_pos _
      have hk0 : k ≠ 0 := by
        intro h0
        rw [h0, Int.cast_zero] at htau_q
        rcases mul_eq_zero.mp htau_q with hn0 | htp0
        · exact hn (by exact_mod_cast hn0)
        · exact htau_pos.ne' htp0
      have habs : RiemannScope.tau ^ (q : ℝ) = ((Int.natAbs k : ℕ) : ℝ) / ((Int.natAbs n : ℕ) : ℝ) := by
        have h1 : |((n : ℝ) * RiemannScope.tau ^ (q : ℝ))| = |(k : ℝ)| := congr_arg abs htau_q
        rw [abs_mul, abs_of_pos htau_pos] at h1
        have hn_abs : |(n : ℝ)| = ((Int.natAbs n : ℕ) : ℝ) := by
          rw [← Int.cast_abs, Int.abs_eq_natAbs, Int.cast_natCast]
        have hk_abs : |(k : ℝ)| = ((Int.natAbs k : ℕ) : ℝ) := by
          rw [← Int.cast_abs, Int.abs_eq_natAbs, Int.cast_natCast]
        rw [hn_abs, hk_abs] at h1
        have hn_pos : (0 : ℝ) < ((Int.natAbs n : ℕ) : ℝ) :=
          Nat.cast_pos.mpr (Int.natAbs_pos.mpr hn)
        rw [eq_div_iff hn_pos.ne', mul_comm]
        exact h1
      exact tau_rpow_ne_rat_of_transcendental_tc068_aux htr q hq0
        (Int.natAbs k) (Int.natAbs n) (Int.natAbs_pos.mpr hk0) (Int.natAbs_pos.mpr hn) habs
    · rintro rfl
      refine ⟨n, ?_⟩
      simp

/-- **Theorem 2 (`§2C–D` — Representation Controls, Centred Family vs Group-Law Uniqueness,
    Repaired §2D Prefactor `tau^((K-1)/2)`, Fixed-`θ` Quotient Cancellation, & Periodic
    Discrete-Fourier Rigidity)**.

    Derivation summary:
    1. For every `b > 1`, `K^*_b = log_b(tau) - K` is an involution satisfying `b^K * b^(K^*_b) = tau`.
    2. The centred family `u^{cent}_{b,K} = √tau * b^(K - 1/2)` satisfies `u_K u_{1-K} = tau` for
       EVERY `b > 0`, whereas demanding simultaneously `u(0) = 1`, `u(K+J) = u(K) u(J)`, and
       `u(K) u(1-K) = tau` uniquely forces `u(1) = tau` (and `u^{cent}_{b,0} = 1 ↔ b = tau`).
    3. Reciprocal unit scaling `(c b^K, tau / (c b^K))` cancels `c > 0` identically.
    4. Exact repaired §2D prefactor: `√(tau^K / tau) = tau^((K - 1)/2) = (tau^(1 - K))^(-1/2)`,
       which equals `tau^(K - 1/2)` IF AND ONLY IF `K = 0` (explicitly disagreeing at `K = 1/2`
       and `K = 1`).
    5. The §3 fixed-mark mismatch `(b / tau)^(z - 1/2)` satisfies
       `B_{1-K}(1-z) * tau^(1/2-z) = (b/tau)^(z-1/2) * B_K(z)` and cancels completely upon dividing
       by the unmarked trace `B_K(z)`.
    6. Genuine discrete Fourier inversion: any `q`-periodic sequence `A : ℤ → ℂ` (`q ≥ 1`) whose
       discrete Fourier coefficients vanish at every nonzero frequency `1 ≤ r < q` is identically
       constant (`A n = A 0`, hence `A n = 1` when `A 0 = 1`). -/
theorem sec2cd_representation_controls_repaired_prefactor_and_periodic_rigidity_tc068 :
    (∀ (b : ℝ), 1 < b → ∀ K : ℝ,
      b ^ K * b ^ (correctedDualGrade b K) = RiemannScope.tau ∧
      correctedDualGrade b (correctedDualGrade b K) = K) ∧
    (∀ (b : ℝ), 0 < b → ∀ K : ℝ,
      centredGradeScale b K * centredGradeScale b (1 - K) = RiemannScope.tau) ∧
    ((∀ (u : ℝ → ℝ), u 0 = 1 → (∀ K J : ℝ, u (K + J) = u K * u J) →
        (∀ K : ℝ, u K * u (1 - K) = RiemannScope.tau) → u 1 = RiemannScope.tau) ∧
     (∀ (b : ℝ), 0 < b → (centredGradeScale b 0 = 1 ↔ b = RiemannScope.tau))) ∧
    (∀ (c b : ℝ), 0 < c → 0 < b → ∀ (K : ℝ) (n m : ℤ),
      ((n : ℝ) * (c * b ^ K)) * ((m : ℝ) * (RiemannScope.tau / (c * b ^ K))) =
        (n : ℝ) * (m : ℝ) * RiemannScope.tau) ∧
    ((∀ K : ℝ,
      Real.sqrt (RiemannScope.tau ^ K / RiemannScope.tau) = dualCombMassPrefactor K ∧
      dualCombMassPrefactor K = (RiemannScope.tau ^ (1 - K)) ^ (-(1 / 2 : ℝ)) ∧
      (dualCombMassPrefactor K = RiemannScope.tau ^ (K - 1 / 2) ↔ K = 0)) ∧
     dualCombMassPrefactor (1 / 2) ≠ 1 ∧
     dualCombMassPrefactor 1 ≠ Real.sqrt RiemannScope.tau) ∧
    (∀ (b : ℝ), 0 < b → ∀ (K : ℝ) (z : ℂ),
      unmarkedTraceFactorB b (1 - K) (1 - z) * ((RiemannScope.tau : ℂ) ^ (1 / 2 - z)) =
        fixedThetaMismatchRatio b z * unmarkedTraceFactorB b K z ∧
      fixedThetaMismatchRatio RiemannScope.tau z = 1 ∧
      ∀ (cV cC ζ1 ζ0 : ℂ),
        (unmarkedTraceFactorB b (1 - K) (1 - z) * cV) /
            (unmarkedTraceFactorB b (1 - K) (1 - z) * ζ1) = cV / ζ1 ∧
        (unmarkedTraceFactorB b K z * cC) / (unmarkedTraceFactorB b K z * ζ0) = cC / ζ0) ∧
    (∀ (q : ℕ), 1 ≤ q → ∀ (A : ℤ → ℂ),
      (∀ n : ℤ, A (n + (q : ℤ)) = A n) →
      (∀ r ∈ Finset.Ico 1 q,
        ∑ m ∈ Finset.range q,
          A (m : ℤ) *
            Complex.exp (-Complex.I * ((RiemannScope.tau * (m : ℝ) * (r : ℝ) / (q : ℝ) : ℝ) : ℂ)) = 0) →
      (∀ n : ℤ, A n = A 0) ∧ (A 0 = 1 → ∀ n : ℤ, A n = 1)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- Corrected dual spacing & involution.
    intro b hb K
    have hb0 : 0 < b := lt_trans zero_lt_one hb
    have hlogb : Real.log b ≠ 0 := (Real.log_pos hb).ne'
    unfold correctedDualGrade
    refine ⟨?_, by ring⟩
    rw [← Real.rpow_add hb0]
    have hexp : K + (Real.log RiemannScope.tau / Real.log b - K) = Real.log RiemannScope.tau / Real.log b := by ring
    rw [hexp, Real.rpow_def_of_pos hb0, mul_div_cancel₀ _ hlogb, Real.exp_log tau_pos]
  · -- Centred family complementarity for every `b > 0`.
    intro b hb K
    unfold centredGradeScale
    have hpow : b ^ (K - 1 / 2) * b ^ (1 - K - 1 / 2) = 1 := by
      rw [← Real.rpow_add hb]
      have : K - 1 / 2 + (1 - K - 1 / 2) = 0 := by ring
      rw [this, Real.rpow_zero]
    calc
      Real.sqrt RiemannScope.tau * b ^ (K - 1 / 2) *
          (Real.sqrt RiemannScope.tau * b ^ (1 - K - 1 / 2))
          = (Real.sqrt RiemannScope.tau * Real.sqrt RiemannScope.tau) *
              (b ^ (K - 1 / 2) * b ^ (1 - K - 1 / 2)) := by ring
      _ = RiemannScope.tau * 1 := by rw [Real.mul_self_sqrt tau_pos.le, hpow]
      _ = RiemannScope.tau := mul_one _
  · -- Group-law uniqueness of `b = tau` and `u^{cent}_{b,0} = 1 ↔ b = tau`.
    refine ⟨?_, ?_⟩
    · intro u hu0 _hadd hdual
      have h0 := hdual 0
      rw [hu0, sub_zero, one_mul] at h0
      exact h0
    · intro b hb
      unfold centredGradeScale
      rw [zero_sub, Real.rpow_neg hb.le, ← Real.sqrt_eq_rpow]
      have hsb : 0 < Real.sqrt b := Real.sqrt_pos.mpr hb
      have hst : 0 < Real.sqrt RiemannScope.tau := Real.sqrt_pos.mpr tau_pos
      constructor
      · intro h
        have h1 : Real.sqrt RiemannScope.tau = Real.sqrt b := by
          have := congr_arg (fun x => x * Real.sqrt b) h
          dsimp only at this
          rw [mul_assoc, inv_mul_cancel hsb.ne', mul_one, one_mul] at this
          exact this
        have h2 := congr_arg (fun x => x ^ 2) h1
        dsimp only at h2
        rw [Real.sq_sqrt tau_pos.le, Real.sq_sqrt hb.le] at h2
        exact h2.symm
      · rintro rfl
        exact mul_inv_cancel hst.ne'
  · -- Reciprocal unit scaling cancels `c > 0`.
    intro c b hc hb K n m
    have hcb : c * b ^ K ≠ 0 := mul_ne_zero hc.ne' (Real.rpow_pos_of_pos hb K).ne'
    field_simp [hcb]
    ring
  · -- Exact repaired §2D prefactor `tau^((K-1)/2)`.
    have htau1 : 1 < RiemannScope.tau := tau_gt_one_tc068_aux
    have hmain : ∀ K : ℝ,
        Real.sqrt (RiemannScope.tau ^ K / RiemannScope.tau) = dualCombMassPrefactor K ∧
        dualCombMassPrefactor K = (RiemannScope.tau ^ (1 - K)) ^ (-(1 / 2 : ℝ)) ∧
        (dualCombMassPrefactor K = RiemannScope.tau ^ (K - 1 / 2) ↔ K = 0) := by
      intro K
      unfold dualCombMassPrefactor
      refine ⟨?_, ?_, ?_⟩
      · rw [Real.sqrt_eq_rpow, div_eq_mul_inv, ← Real.rpow_neg_one, ← Real.rpow_add tau_pos,
          ← Real.rpow_mul tau_pos.le]
        congr 1; ring
      · rw [← Real.rpow_mul tau_pos.le]
        congr 1; ring
      · constructor
        · intro heq
          have hexp : (K - 1) / 2 = K - 1 / 2 := (Real.strictMono_rpow_of_base_gt_one htau1).injective heq
          linarith
        · rintro rfl
          congr 1; ring
    refine ⟨hmain, ?_, ?_⟩
    · intro h
      have h0 : (1 / 2 : ℝ) = 0 := (hmain (1 / 2)).2.2.mp (by simpa using h)
      norm_num at h0
    · intro h
      have h1 : Real.sqrt RiemannScope.tau = RiemannScope.tau ^ ((1 : ℝ) - 1 / 2) := by
        rw [Real.sqrt_eq_rpow]; congr 1; norm_num
      rw [h1] at h
      have h0 : (1 : ℝ) = 0 := (hmain 1).2.2.mp h
      norm_num at h0
  · -- §3 fixed-`θ` mismatch `(b/tau)^(z - 1/2)` and unmarked-trace cancellation.
    intro b hb K z
    unfold unmarkedTraceFactorB fixedThetaMismatchRatio
    have h1 : ((b ^ (1 - K) : ℝ) : ℂ) ^ (1 / 2 - (1 - z)) * ((RiemannScope.tau : ℂ) ^ (1 / 2 - z)) =
        ((b / RiemannScope.tau : ℝ) : ℂ) ^ (z - 1 / 2) * ((b ^ K : ℝ) : ℂ) ^ (1 / 2 - z) := by
      have hb1K : 0 < b ^ (1 - K) := Real.rpow_pos_of_pos hb _
      have hbK : 0 < b ^ K := Real.rpow_pos_of_pos hb _
      have hbt : 0 < b / RiemannScope.tau := div_pos hb tau_pos
      rw [cpow_pos_ofReal_eq_exp_tc068_aux hb1K, cpow_pos_ofReal_eq_exp_tc068_aux tau_pos,
        cpow_pos_ofReal_eq_exp_tc068_aux hbt, cpow_pos_ofReal_eq_exp_tc068_aux hbK,
        ← Complex.exp_add, ← Complex.exp_add]
      congr 1
      rw [Real.log_rpow hb, Real.log_rpow hb, Real.log_div hb.ne' tau_pos.ne']
      push_cast
      ring
    have h2 : ((RiemannScope.tau / RiemannScope.tau : ℝ) : ℂ) ^ (z - 1 / 2) = 1 := by
      rw [div_self tau_pos.ne', Complex.ofReal_one, Complex.one_cpow]
    refine ⟨h1, h2, ?_⟩
    intro cV cC ζ1 ζ0
    have hne1 : ((b ^ (1 - K) : ℝ) : ℂ) ^ (1 / 2 - (1 - z)) ≠ 0 := by
      rw [cpow_pos_ofReal_eq_exp_tc068_aux (Real.rpow_pos_of_pos hb _)]
      exact Complex.exp_ne_zero _
    have hne2 : ((b ^ K : ℝ) : ℂ) ^ (1 / 2 - z) ≠ 0 := by
      rw [cpow_pos_ofReal_eq_exp_tc068_aux (Real.rpow_pos_of_pos hb _)]
      exact Complex.exp_ne_zero _
    exact ⟨mul_div_mul_left cV ζ1 hne1, mul_div_mul_left cC ζ0 hne2⟩
  · -- Discrete Fourier inversion for `q`-periodic `A : ℤ → ℂ`.
    intro q hq A hper hzero
    have hq_pos : (0 : ℤ) < (q : ℤ) := by exact_mod_cast (show 0 < q by omega)
    have hq_c0 : (q : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    have hconst : ∀ n : ℤ, (q : ℂ) * A n = ∑ m ∈ Finset.range q, A (m : ℤ) := by
      intro n
      have hLHS : ∑ r ∈ Finset.range q,
          (∑ m ∈ Finset.range q,
            A (m : ℤ) *
              Complex.exp (-Complex.I * ((RiemannScope.tau * (m : ℝ) * (r : ℝ) / (q : ℝ) : ℝ) : ℂ))) *
            Complex.exp (Complex.I * ((RiemannScope.tau * (n : ℝ) * (r : ℝ) / (q : ℝ) : ℝ) : ℂ)) =
          ∑ m ∈ Finset.range q, A (m : ℤ) := by
        rw [Finset.sum_eq_single 0]
        · simp
        · intro r hr hr0
          have hr_mem : r ∈ Finset.Ico 1 q :=
            Finset.mem_Ico.mpr ⟨Nat.one_le_iff_ne_zero.mpr hr0, Finset.mem_range.mp hr⟩
          rw [hzero r hr_mem, zero_mul]
        · intro hnot
          exact (hnot (Finset.mem_range.mpr (by omega))).elim
      have hRHS : ∑ r ∈ Finset.range q,
          (∑ m ∈ Finset.range q,
            A (m : ℤ) *
              Complex.exp (-Complex.I * ((RiemannScope.tau * (m : ℝ) * (r : ℝ) / (q : ℝ) : ℝ) : ℂ))) *
            Complex.exp (Complex.I * ((RiemannScope.tau * (n : ℝ) * (r : ℝ) / (q : ℝ) : ℝ) : ℂ)) =
          (q : ℂ) * A n := by
        simp_rw [Finset.sum_mul]
        rw [Finset.sum_comm]
        have hinner : ∀ m ∈ Finset.range q,
            (∑ r ∈ Finset.range q,
              A (m : ℤ) *
                Complex.exp (-Complex.I * ((RiemannScope.tau * (m : ℝ) * (r : ℝ) / (q : ℝ) : ℝ) : ℂ)) *
                Complex.exp (Complex.I * ((RiemannScope.tau * (n : ℝ) * (r : ℝ) / (q : ℝ) : ℝ) : ℂ))) =
            if (q : ℤ) ∣ n - (m : ℤ) then (q : ℂ) * A (m : ℤ) else 0 := by
          intro m _
          have hcomb : ∀ r : ℕ,
              A (m : ℤ) *
                Complex.exp (-Complex.I * ((RiemannScope.tau * (m : ℝ) * (r : ℝ) / (q : ℝ) : ℝ) : ℂ)) *
                Complex.exp (Complex.I * ((RiemannScope.tau * (n : ℝ) * (r : ℝ) / (q : ℝ) : ℝ) : ℂ)) =
              A (m : ℤ) *
                Complex.exp (Complex.I * ((RiemannScope.tau * ((n - (m : ℤ) : ℤ) : ℝ) * (r : ℝ) / (q : ℝ) : ℝ) : ℂ)) := by
            intro r
            rw [mul_assoc, ← Complex.exp_add]
            congr 2
            push_cast
            ring
          simp_rw [hcomb]
          rw [← Finset.mul_sum, exp_I_tau_int_sum_tc068_aux hq (n - (m : ℤ))]
          split_ifs <;> ring
        rw [Finset.sum_congr rfl hinner]
        set m₀ : ℕ := (n % (q : ℤ)).toNat
        have hm₀_nn : 0 ≤ n % (q : ℤ) := Int.emod_nonneg n hq_pos.ne'
        have hm₀_lt : n % (q : ℤ) < (q : ℤ) := Int.emod_lt_of_pos n hq_pos
        have hm₀_eq : ((m₀ : ℕ) : ℤ) = n % (q : ℤ) := Int.toNat_of_nonneg hm₀_nn
        have hm₀_mem : m₀ ∈ Finset.range q := Finset.mem_range.mpr (by omega)
        have hdvd₀ : (q : ℤ) ∣ n - (m₀ : ℤ) := by
          refine ⟨n / (q : ℤ), ?_⟩
          have hdiv := Int.emod_add_ediv n (q : ℤ)
          rw [← hm₀_eq] at hdiv
          linarith
        rw [Finset.sum_eq_single m₀]
        · simp only [hdvd₀, ↓reduceIte]
          congr 1
          have hn_eq : (m₀ : ℤ) + (n / (q : ℤ)) * (q : ℤ) = n := by
            have hdiv := Int.emod_add_ediv n (q : ℤ)
            rw [← hm₀_eq] at hdiv
            linarith
          rw [← hn_eq, periodic_int_eq_mod_tc068_aux hq hper]
        · intro m hm hne
          have hnot : ¬(q : ℤ) ∣ n - (m : ℤ) := by
            intro hdvd
            have hdiff : (q : ℤ) ∣ (m₀ : ℤ) - (m : ℤ) := by
              have : (m₀ : ℤ) - (m : ℤ) = (n - (m : ℤ)) - (n - (m₀ : ℤ)) := by ring
              rw [this]
              exact dvd_sub hdvd hdvd₀
            have hm_lt : m < q := Finset.mem_range.mp hm
            obtain ⟨t, ht⟩ := hdiff
            have ht0 : t = 0 := by nlinarith
            subst ht0
            omega
          simp [hnot]
        · intro hnot
          exact (hnot hm₀_mem).elim
      exact hRHS.symm.trans hLHS
    have hall : ∀ n : ℤ, A n = A 0 := by
      intro n
      exact mul_left_cancel₀ hq_c0 ((hconst n).trans (hconst 0).symm)
    exact ⟨hall, fun h0 n => (hall n).trans h0⟩

private theorem single_constituent_func_eq_tc068_aux {b : ℝ} (hb : 0 < b)
    (K : ℝ) {n : ℕ} (hn : 1 ≤ n) (ρ : ℂ) :
    normalizedConstituentRC b K n ρ = normalizedConstituentRV b (1 - K) n (1 - ρ) := by
  unfold normalizedConstituentRC normalizedConstituentRV
  have hbh : 0 < b ^ (K - 1 / 2) := Real.rpow_pos_of_pos hb _
  have hbmh : 0 < b ^ (1 - K - 1 / 2) := Real.rpow_pos_of_pos hb _
  have hn_pos : (0 : ℝ) < (n : ℝ) := Nat.cast_pos.mpr (by omega)
  rw [cpow_pos_ofReal_eq_exp_tc068_aux hbh, cpow_pos_ofReal_eq_exp_tc068_aux hbmh,
    ← Complex.ofReal_natCast, cpow_pos_ofReal_eq_exp_tc068_aux hn_pos,
    cpow_pos_ofReal_eq_exp_tc068_aux hn_pos]
  congr 1
  · congr 1
    rw [Real.log_rpow hb, Real.log_rpow hb]
    push_cast; ring
  · congr 1; ring

private theorem single_constituent_core_tc068_aux {b : ℝ} (hb : 0 < b)
    (K : ℝ) {n : ℕ} (hn : 1 ≤ n) (ρ : ℂ) :
    let h := K - 1 / 2
    let δ := ρ.re - 1 / 2
    let A := normalizedConstituentRC b K n ρ
    let B := normalizedConstituentRV b (1 - K) n (star ρ)
    B = normalizedConstituentRC b K n (zeroPartnerSharp ρ) ∧
    A ≠ 0 ∧ B ≠ 0 ∧
    A / B = (((n : ℝ) * b ^ h : ℝ) : ℂ) ^ ((-(2 * δ) : ℝ) : ℂ) ∧
    A * star B = ((n : ℂ))⁻¹ ∧
    ‖A‖ ^ 2 + ‖B‖ ^ 2 - 2 / (n : ℝ) = ‖A - B‖ ^ 2 ∧
    ‖A - B‖ ^ 2 = (4 / (n : ℝ)) * (Real.sinh (δ * Real.log ((n : ℝ) * b ^ h))) ^ 2 := by
  dsimp only
  set h := K - 1 / 2
  set δ := ρ.re - 1 / 2
  set A := normalizedConstituentRC b K n ρ
  set B := normalizedConstituentRV b (1 - K) n (star ρ)
  have hbh : 0 < b ^ h := Real.rpow_pos_of_pos hb h
  have hn_pos : (0 : ℝ) < (n : ℝ) := Nat.cast_pos.mpr (by omega)
  have hnbh_pos : 0 < (n : ℝ) * b ^ h := mul_pos hn_pos hbh
  have hB_sharp : B = normalizedConstituentRC b K n (zeroPartnerSharp ρ) := by
    have h1 := single_constituent_func_eq_tc068_aux hb K hn (zeroPartnerSharp ρ)
    have h2 : 1 - zeroPartnerSharp ρ = star ρ := by unfold zeroPartnerSharp; ring
    rw [h2] at h1
    exact h1.symm
  have hA_exp : A = Complex.exp ((((Real.log ((n : ℝ) * b ^ h) : ℝ) : ℂ)) * (-(ρ - 1 / 2)) -
      ((Real.log (n : ℝ) : ℝ) : ℂ) * (1 / 2 : ℂ)) := by
    dsimp only [A]
    unfold normalizedConstituentRC
    rw [cpow_pos_ofReal_eq_exp_tc068_aux hbh, ← Complex.ofReal_natCast,
      cpow_pos_ofReal_eq_exp_tc068_aux hn_pos, ← Complex.exp_add, Real.log_mul hn_pos.ne' hbh.ne']
    congr 1; push_cast; ring
  have hB_exp : B = Complex.exp ((((Real.log ((n : ℝ) * b ^ h) : ℝ) : ℂ)) * (star ρ - 1 / 2) -
      ((Real.log (n : ℝ) : ℝ) : ℂ) * (1 / 2 : ℂ)) := by
    rw [hB_sharp]
    unfold normalizedConstituentRC zeroPartnerSharp
    rw [cpow_pos_ofReal_eq_exp_tc068_aux hbh, ← Complex.ofReal_natCast,
      cpow_pos_ofReal_eq_exp_tc068_aux hn_pos, ← Complex.exp_add, Real.log_mul hn_pos.ne' hbh.ne']
    congr 1; push_cast; ring
  have hA_ne : A ≠ 0 := by rw [hA_exp]; exact Complex.exp_ne_zero _
  have hB_ne : B ≠ 0 := by rw [hB_exp]; exact Complex.exp_ne_zero _
  have hdiv : A / B = (((n : ℝ) * b ^ h : ℝ) : ℂ) ^ ((-(2 * δ) : ℝ) : ℂ) := by
    rw [hA_exp, hB_exp, ← Complex.exp_sub, cpow_pos_ofReal_eq_exp_tc068_aux hnbh_pos]
    congr 1
    have hre : (-(ρ - 1 / 2) - (star ρ - 1 / 2)) = ((-(2 * δ) : ℝ) : ℂ) := by
      dsimp only [δ]
      apply Complex.ext
      · simp [Complex.star_def]; ring
      · simp [Complex.star_def]
    calc
      ((Real.log ((n : ℝ) * b ^ h) : ℝ) : ℂ) * -(ρ - 1 / 2) -
          ((Real.log (n : ℝ) : ℝ) : ℂ) * (1 / 2 : ℂ) -
          (((Real.log ((n : ℝ) * b ^ h) : ℝ) : ℂ) * (star ρ - 1 / 2) -
            ((Real.log (n : ℝ) : ℝ) : ℂ) * (1 / 2 : ℂ))
          = ((Real.log ((n : ℝ) * b ^ h) : ℝ) : ℂ) * (-(ρ - 1 / 2) - (star ρ - 1 / 2)) := by ring
      _ = ((Real.log ((n : ℝ) * b ^ h) : ℝ) : ℂ) * ((-(2 * δ) : ℝ) : ℂ) := by rw [hre]
  have hprod : A * star B = ((n : ℂ))⁻¹ := by
    rw [hA_exp, hB_exp, Complex.star_def, ← Complex.exp_conj, ← Complex.exp_add]
    have hconj_arg :
        starRingEnd ℂ (((Real.log ((n : ℝ) * b ^ h) : ℝ) : ℂ) * ((starRingEnd ℂ) ρ - 1 / 2) -
          ((Real.log (n : ℝ) : ℝ) : ℂ) * (1 / 2 : ℂ)) =
        ((Real.log ((n : ℝ) * b ^ h) : ℝ) : ℂ) * (ρ - 1 / 2) -
          ((Real.log (n : ℝ) : ℝ) : ℂ) * (1 / 2 : ℂ) := by
      rw [map_sub, map_mul, map_mul, Complex.conj_ofReal, Complex.conj_ofReal,
        map_sub, Complex.conj_conj, map_div₀, map_one, map_ofNat]
    rw [hconj_arg]
    have hsum_arg :
        ((Real.log ((n : ℝ) * b ^ h) : ℝ) : ℂ) * -(ρ - 1 / 2) -
          ((Real.log (n : ℝ) : ℝ) : ℂ) * (1 / 2 : ℂ) +
        (((Real.log ((n : ℝ) * b ^ h) : ℝ) : ℂ) * (ρ - 1 / 2) -
          ((Real.log (n : ℝ) : ℝ) : ℂ) * (1 / 2 : ℂ)) =
        -((Real.log (n : ℝ) : ℝ) : ℂ) := by ring
    rw [hsum_arg, Complex.exp_neg, ← Complex.ofReal_exp, Real.exp_log hn_pos, Complex.ofReal_natCast]
  have hnorm_sub : ‖A‖ ^ 2 + ‖B‖ ^ 2 - 2 / (n : ℝ) = ‖A - B‖ ^ 2 := by
    have hnorm_sq : ∀ w : ℂ, (‖w‖ ^ 2 : ℝ) = (w * star w).re := by
      intro w
      rw [Complex.norm_eq_abs, Complex.sq_abs, Complex.star_def, Complex.mul_conj, Complex.ofReal_re]
    have h1 : (‖A - B‖ ^ 2 : ℝ) = ‖A‖ ^ 2 + ‖B‖ ^ 2 - 2 * (A * star B).re := by
      rw [hnorm_sq (A - B), hnorm_sq A, hnorm_sq B]
      have hexp : (A - B) * star (A - B) = A * star A + B * star B - A * star B - star (A * star B) := by
        rw [star_sub, star_mul, star_star]
        ring
      rw [hexp]
      simp only [Complex.sub_re, Complex.add_re, Complex.star_def, Complex.conj_re]
      ring
    rw [h1, hprod]
    have hinv_re : ((n : ℂ)⁻¹).re = (n : ℝ)⁻¹ := by
      rw [← Complex.ofReal_natCast, ← Complex.ofReal_inv, Complex.ofReal_re]
    rw [hinv_re, div_eq_mul_inv]
  have hsinh : ‖A - B‖ ^ 2 = (4 / (n : ℝ)) * (Real.sinh (δ * Real.log ((n : ℝ) * b ^ h))) ^ 2 := by
    rw [← hnorm_sub]
    have hnormA : ‖A‖ ^ 2 = (n : ℝ)⁻¹ * Real.exp (-2 * (δ * Real.log ((n : ℝ) * b ^ h))) := by
      rw [hA_exp, Complex.norm_eq_abs, Complex.abs_exp, ← Real.exp_nat_mul]
      have hreA : (((Real.log ((n : ℝ) * b ^ h) : ℝ) : ℂ) * -(ρ - 1 / 2) -
          ((Real.log (n : ℝ) : ℝ) : ℂ) * (1 / 2 : ℂ)).re =
          -(δ * Real.log ((n : ℝ) * b ^ h)) - Real.log (n : ℝ) / 2 := by
        dsimp only [δ]
        simp only [Complex.sub_re, Complex.mul_re, Complex.neg_re, Complex.neg_im,
          Complex.ofReal_re, Complex.ofReal_im, Complex.div_ofNat_re, Complex.div_ofNat_im,
          Complex.one_re, Complex.one_im, zero_mul, sub_zero, zero_div]
        ring
      rw [hreA]
      have hmul2 : ((2 : ℕ) : ℝ) * (-(δ * Real.log ((n : ℝ) * b ^ h)) - Real.log (n : ℝ) / 2) =
          -Real.log (n : ℝ) + (-2 * (δ * Real.log ((n : ℝ) * b ^ h))) := by push_cast; ring
      rw [hmul2, Real.exp_add, Real.exp_neg, Real.exp_log hn_pos]
    have hnormB : ‖B‖ ^ 2 = (n : ℝ)⁻¹ * Real.exp (2 * (δ * Real.log ((n : ℝ) * b ^ h))) := by
      rw [hB_exp, Complex.norm_eq_abs, Complex.abs_exp, ← Real.exp_nat_mul]
      have hreB : (((Real.log ((n : ℝ) * b ^ h) : ℝ) : ℂ) * (star ρ - 1 / 2) -
          ((Real.log (n : ℝ) : ℝ) : ℂ) * (1 / 2 : ℂ)).re =
          (δ * Real.log ((n : ℝ) * b ^ h)) - Real.log (n : ℝ) / 2 := by
        dsimp only [δ]
        simp only [Complex.sub_re, Complex.mul_re, Complex.star_def, Complex.conj_re,
          Complex.conj_im, Complex.ofReal_re, Complex.ofReal_im, Complex.div_ofNat_re,
          Complex.div_ofNat_im, Complex.one_re, Complex.one_im, zero_mul, sub_zero, zero_div]
        ring
      rw [hreB]
      have hmul2 : ((2 : ℕ) : ℝ) * ((δ * Real.log ((n : ℝ) * b ^ h)) - Real.log (n : ℝ) / 2) =
          -Real.log (n : ℝ) + (2 * (δ * Real.log ((n : ℝ) * b ^ h))) := by push_cast; ring
      rw [hmul2, Real.exp_add, Real.exp_neg, Real.exp_log hn_pos]
    set t : ℝ := δ * Real.log ((n : ℝ) * b ^ h)
    have he1 : Real.exp (2 * t) = (Real.exp t) ^ 2 := by rw [← Real.exp_nat_mul]; push_cast; rfl
    have he2 : Real.exp (-2 * t) = (Real.exp (-t)) ^ 2 := by rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
    have he3 : Real.exp t * Real.exp (-t) = 1 := by rw [← Real.exp_add, add_neg_self, Real.exp_zero]
    have hsh_alg : 4 * ((Real.exp t - Real.exp (-t)) / 2) ^ 2 = Real.exp (2 * t) + Real.exp (-2 * t) - 2 := by
      rw [he1, he2]
      linear_combination -(2 : ℝ) * he3
    rw [hnormA, hnormB, Real.sinh_eq, div_eq_mul_inv, div_eq_mul_inv]
    linear_combination -(n : ℝ)⁻¹ * hsh_alg
  exact ⟨hB_sharp, hA_ne, hB_ne, hdiv, hprod, hnorm_sub, hsinh⟩

/-- **Theorem 3 (`§4C` — Single-Constituent Reflections, `A * star B = 1/n`,
    `|A - B|^2 = (4/n) sinh^2(δ log(n b^h))`, Degenerate Locus `n b^h = 1`, & TC-067 Bridge)**.

    Derivation summary:
    1. Functional-equation reflection `R^C_ρ(K, n) = R^V_{1-ρ}(1-K, n)` holds identically for ALL `δ`,
       with unnormalized `(-1)^m` sign factor coming from `(1 - z) - (1 - ρ) = -(z - ρ)`.
    2. For Schwarz-conjugation partner `B := R^V_{star ρ}(1 - K, n) = R^C_{ρ#}(K, n)`,
       `A / B = (n b^h)^(-2 δ)` (collapsing at `K = 1/2` to base-free `n^(-2 δ)`),
       `A * star B = 1 / n`, and `‖A‖^2 + ‖B‖^2 - 2/n = ‖A - B‖^2 = (4/n) sinh^2(δ log(n b^h))`.
    3. At the degenerate locus `n b^h = 1`, `A = B` with `‖A‖ = 1/√n` for ALL `δ`; off it
       (`n b^h ≠ 1`), `A = B ↔ Re(ρ) = 1/2` (and under `Transcendental ℚ tau`, `n tau^h ≠ 1` for
       every `n ≥ 2` and `h ∈ ℚ`).
    4. At `n = 1`, `2 - A - star B = normalizedReversalDefectD b ρ h`, recovering `TC-067` exactly. -/
theorem sec4c_single_constituent_reflections_AB_identity_and_tc067_bridge_tc068 :
    (∀ (b : ℝ), 0 < b → ∀ (K : ℝ) (n : ℕ), 1 ≤ n → ∀ (ρ : ℂ),
      normalizedConstituentRC b K n ρ = normalizedConstituentRV b (1 - K) n (1 - ρ)) ∧
    (∀ (m : ℕ) (z ρ : ℂ), ((1 - z) - (1 - ρ)) ^ m = (-1 : ℂ) ^ m * (z - ρ) ^ m) ∧
    (∀ (b : ℝ), 0 < b → ∀ (K : ℝ) (n : ℕ), 1 ≤ n → ∀ (ρ : ℂ),
      let h := K - 1 / 2
      let δ := ρ.re - 1 / 2
      let A := normalizedConstituentRC b K n ρ
      let B := normalizedConstituentRV b (1 - K) n (star ρ)
      B = normalizedConstituentRC b K n (zeroPartnerSharp ρ) ∧
      A ≠ 0 ∧ B ≠ 0 ∧
      A / B = (((n : ℝ) * b ^ h : ℝ) : ℂ) ^ ((-(2 * δ) : ℝ) : ℂ) ∧
      A * star B = ((n : ℂ))⁻¹ ∧
      ‖A‖ ^ 2 + ‖B‖ ^ 2 - 2 / (n : ℝ) = ‖A - B‖ ^ 2 ∧
      ‖A - B‖ ^ 2 = (4 / (n : ℝ)) * (Real.sinh (δ * Real.log ((n : ℝ) * b ^ h))) ^ 2) ∧
    (∀ (b : ℝ), 0 < b → ∀ (n : ℕ), 1 ≤ n → ∀ (ρ : ℂ),
      normalizedConstituentRC b (1 / 2) n ρ /
          normalizedConstituentRV b (1 - 1 / 2) n (star ρ) =
        (n : ℂ) ^ ((-(2 * (ρ.re - 1 / 2)) : ℝ) : ℂ)) ∧
    (∀ (b : ℝ), 0 < b → ∀ (K : ℝ) (n : ℕ), 1 ≤ n → ∀ (ρ : ℂ),
      let h := K - 1 / 2
      let A := normalizedConstituentRC b K n ρ
      let B := normalizedConstituentRV b (1 - K) n (star ρ)
      ((n : ℝ) * b ^ h = 1 → A = B ∧ ‖A‖ = (Real.sqrt (n : ℝ))⁻¹) ∧
      ((n : ℝ) * b ^ h ≠ 1 → (A = B ↔ ρ.re = 1 / 2))) ∧
    (Transcendental ℚ RiemannScope.tau →
      ∀ (n : ℕ), 2 ≤ n → ∀ (h : ℚ), (n : ℝ) * RiemannScope.tau ^ (h : ℝ) ≠ 1) ∧
    (∀ (b : ℝ), 0 < b → ∀ (K : ℝ) (ρ : ℂ),
      let h := K - 1 / 2
      let A := normalizedConstituentRC b K 1 ρ
      let B := normalizedConstituentRV b (1 - K) 1 (star ρ)
      normalizedReversalDefectD b ρ h = 2 - A - star B) := by
  refine ⟨fun b hb K n hn ρ => single_constituent_func_eq_tc068_aux hb K hn ρ, ?_,
    fun b hb K n hn ρ => single_constituent_core_tc068_aux hb K hn ρ, ?_, ?_, ?_, ?_⟩
  · -- Unnormalized `(-1)^m` sign factor.
    intro m z ρ
    have h : (1 - z) - (1 - ρ) = (-1 : ℂ) * (z - ρ) := by ring
    rw [h, mul_pow]
  · -- Base-free `K = 1/2` ratio.
    intro b hb n hn ρ
    have h := (single_constituent_core_tc068_aux hb (1 / 2) hn ρ).2.2.2.1
    simpa [sub_self, Real.rpow_zero, mul_one] using h
  · -- Degenerate `n * b^h = 1` vs non-degenerate `A = B ↔ Re ρ = 1/2`.
    intro b hb K n hn ρ
    have hc := single_constituent_core_tc068_aux hb K hn ρ
    have hn_pos : (0 : ℝ) < (n : ℝ) := Nat.cast_pos.mpr (by omega)
    have hbh : 0 < b ^ (K - 1 / 2) := Real.rpow_pos_of_pos hb _
    have hnbh_pos : 0 < (n : ℝ) * b ^ (K - 1 / 2) := mul_pos hn_pos hbh
    refine ⟨?_, ?_⟩
    · intro hdeg
      have hsinh0 : ‖normalizedConstituentRC b K n ρ -
          normalizedConstituentRV b (1 - K) n (star ρ)‖ ^ 2 = 0 := by
        rw [hc.2.2.2.2.2.2, hdeg, Real.log_one, mul_zero, Real.sinh_zero]
        ring
      have hAB : normalizedConstituentRC b K n ρ = normalizedConstituentRV b (1 - K) n (star ρ) := by
        have h0 : ‖normalizedConstituentRC b K n ρ - normalizedConstituentRV b (1 - K) n (star ρ)‖ = 0 :=
          sq_eq_zero_iff.mp hsinh0
        exact sub_eq_zero.mp (norm_eq_zero.mp h0)
      refine ⟨hAB, ?_⟩
      have hsq := hc.2.2.2.2.2.1
      rw [← hAB, sub_self, norm_zero, zero_pow (by norm_num)] at hsq
      have hnsq : ‖normalizedConstituentRC b K n ρ‖ ^ 2 = (n : ℝ)⁻¹ := by
        rw [div_eq_mul_inv] at hsq
        linarith
      have hsn_pos : 0 < (Real.sqrt (n : ℝ))⁻¹ := inv_pos.mpr (Real.sqrt_pos.mpr hn_pos)
      have hsq2 : ‖normalizedConstituentRC b K n ρ‖ ^ 2 = ((Real.sqrt (n : ℝ))⁻¹) ^ 2 := by
        rw [hnsq, inv_pow, Real.sq_sqrt hn_pos.le]
      nlinarith [norm_nonneg (normalizedConstituentRC b K n ρ), hsn_pos]
    · intro hne
      have hlog_ne : Real.log ((n : ℝ) * b ^ (K - 1 / 2)) ≠ 0 := by
        intro h0
        exact hne ((Real.log_eq_zero.mp h0).elim (fun h => absurd h hnbh_pos.ne')
          (fun h => h.elim id (fun h' => by linarith)))
      constructor
      · intro hAB
        have h0 : (4 / (n : ℝ)) *
            (Real.sinh ((ρ.re - 1 / 2) * Real.log ((n : ℝ) * b ^ (K - 1 / 2)))) ^ 2 = 0 := by
          rw [← hc.2.2.2.2.2.2, hAB, sub_self, norm_zero]; norm_num
        have h4n : (4 / (n : ℝ)) ≠ 0 := div_ne_zero (by norm_num) hn_pos.ne'
        have hsh0 : Real.sinh ((ρ.re - 1 / 2) * Real.log ((n : ℝ) * b ^ (K - 1 / 2))) = 0 :=
          sq_eq_zero_iff.mp ((mul_eq_zero.mp h0).resolve_left h4n)
        have harg0 : (ρ.re - 1 / 2) * Real.log ((n : ℝ) * b ^ (K - 1 / 2)) = 0 :=
          Real.sinh_strictMono.injective (hsh0.trans Real.sinh_zero.symm)
        have hδ0 : ρ.re - 1 / 2 = 0 := (mul_eq_zero.mp harg0).resolve_right hlog_ne
        linarith
      · intro hre
        have h0 : ‖normalizedConstituentRC b K n ρ - normalizedConstituentRV b (1 - K) n (star ρ)‖ ^ 2 = 0 := by
          rw [hc.2.2.2.2.2.2, hre, sub_self, zero_mul, Real.sinh_zero]; ring
        exact sub_eq_zero.mp (norm_eq_zero.mp (sq_eq_zero_iff.mp h0))
  · -- Rational-grade non-degeneracy conditional on `Transcendental ℚ tau`.
    intro htr n hn h heq
    by_cases hh0 : h = 0
    · rw [hh0] at heq
      simp only [Rat.cast_zero, Real.rpow_zero, mul_one] at heq
      have : n = 1 := by exact_mod_cast heq
      omega
    · have hn_pos : (0 : ℝ) < (n : ℝ) := Nat.cast_pos.mpr (by omega)
      have hr : RiemannScope.tau ^ (h : ℝ) = (1 : ℕ) / (n : ℝ) := by
        rw [Nat.cast_one, eq_div_iff hn_pos.ne', mul_comm]
        exact heq
      exact tau_rpow_ne_rat_of_transcendental_tc068_aux htr h hh0 1 n le_rfl (by omega) hr
  · -- Exact `n = 1` TC-067 bridge `normalizedReversalDefectD b ρ h = 2 - A - star B`.
    intro b hb K ρ
    dsimp only
    unfold normalizedReversalDefectD normalizedConstituentRC normalizedConstituentRV
    have hbh : 0 < b ^ (K - 1 / 2) := Real.rpow_pos_of_pos hb _
    have hbmh : 0 < b ^ (1 - K - 1 / 2) := Real.rpow_pos_of_pos hb _
    simp only [Nat.cast_one, Complex.one_cpow, mul_one]
    rw [star_cpow_pos_ofReal_tc068_aux hbmh, cpow_pos_ofReal_eq_exp_tc068_aux hbh,
      cpow_pos_ofReal_eq_exp_tc068_aux hbmh, Complex.cosh]
    have h1 : ((Real.log (b ^ (K - 1 / 2)) : ℝ) : ℂ) * -(ρ - 1 / 2) =
        -(((K - 1 / 2 : ℝ) : ℂ) * (ρ - 1 / 2) * ((Real.log b : ℝ) : ℂ)) := by
      rw [Real.log_rpow hb]; push_cast; ring
    have h2 : ((Real.log (b ^ (1 - K - 1 / 2)) : ℝ) : ℂ) * star (-(star ρ - 1 / 2)) =
        (((K - 1 / 2 : ℝ) : ℂ) * (ρ - 1 / 2) * ((Real.log b : ℝ) : ℂ)) := by
      rw [Real.log_rpow hb, Complex.star_def, map_neg, map_sub, Complex.conj_conj,
        map_div₀, map_one, map_ofNat]
      push_cast; ring
    rw [h1, h2]
    ring

/-- **Theorem 4 (`§5A & §5C` — Fourier Projector `S_d S_d^*`, Nested Divisibility Gram Matrix
    & Haar Orthogonalization, Unital-Contraction Rejection, `13/tau^2 < 1 < 13*tau^2`, and
    Conditional Subexponential Contradiction for Native `tau` & General Bases `b > 1`)**.

    Derivation summary:
    1. `fourierDilationProjectorSd d n = 1_{d | n}` and `∑_{d=1}^N Λ(d) (S_d S_d^*)(n) = log n`.
    2. Nested divisibility vectors `v_j(n) = p^(j/2) 1_{p^j | n}` satisfy exact finite inner
       product `⟨v_j, v_k⟩_M = p^((j+k)/2) ⌊M / p^(max j k)⌋ / M` with explicit error
       `0 ≤ p^(-|j-k|/2) - ⟨v_j, v_k⟩_M < p^((j+k)/2) / M` (`≤ p^N / M` for `j, k ≤ N`; zero
       when `p^(max j k) | M`), and Haar basis `w_0 = v_0`, `w_j = v_j - p^(-1/2) v_{j-1}` is
       exact orthogonal on `p^N | M` with `‖w_0‖^2 = 1` and `‖w_j‖^2 = 1 - p⁻¹` (`1 ≤ j ≤ N`).
    3. Any purported unital contraction fails on `Re(ρ) = 1/2`: `‖q^(-ρ)‖ = 1/√q ≠ 1/q` (`q ≥ 2`),
       so `q^(-ρ) ≠ 1/q`.
    4. `chainAmplitudeY b a p j ρ = (p b^a)^(-j(ρ - 1/2))`, with rigorous `13 / tau^2 < 1 < 13 * tau^2`
       (proved from `tau^2 ≥ 32`, zero banned tokens).
    5. Conditional subexponential contradiction: whenever `p b^(-a) < 1 < p b^a` (`b > 1, p ≥ 2, a > 0`),
       a subexponential upper bound at BOTH `+a` and `-a` forces `Re(ρ) = 1/2` — holding identically
       for native `(tau, 13, 2)` AND for every general base `b > 1` with `a > log p / log b`. -/
theorem sec5ac_fourier_projector_nested_gram_haar_contraction_and_chain_tc068 :
    (∀ (d : ℕ), 1 ≤ d → ∀ n : ℕ, fourierDilationProjectorSd d n = if d ∣ n then 1 else 0) ∧
    (∀ (n N : ℕ), 1 ≤ n → n ≤ N →
      ∑ d ∈ Finset.Icc 1 N,
        ((ArithmeticFunction.vonMangoldt d : ℝ) : ℂ) * fourierDilationProjectorSd d n =
        ((Real.log (n : ℝ) : ℝ) : ℂ)) ∧
    (∀ (p M j k : ℕ), 2 ≤ p → 1 ≤ M →
      let G := (p : ℝ) ^ (-((Int.natAbs ((j : ℤ) - (k : ℤ)) : ℝ) / 2))
      nestedDivisibilityInnerM p M j k =
        (p : ℝ) ^ (((j + k : ℕ) : ℝ) / 2) * ((M / p ^ max j k : ℕ) : ℝ) / (M : ℝ) ∧
      0 ≤ G - nestedDivisibilityInnerM p M j k ∧
      G - nestedDivisibilityInnerM p M j k < (p : ℝ) ^ (((j + k : ℕ) : ℝ) / 2) / (M : ℝ) ∧
      (∀ N : ℕ, j ≤ N → k ≤ N → G - nestedDivisibilityInnerM p M j k < (p : ℝ) ^ N / (M : ℝ)) ∧
      (p ^ max j k ∣ M → nestedDivisibilityInnerM p M j k = G)) ∧
    (∀ (p N M : ℕ), 2 ≤ p → 1 ≤ M → p ^ N ∣ M →
      let innerW := fun j k : ℕ =>
        (1 / (M : ℝ)) * ∑ n ∈ Finset.Icc 1 M, nestedHaarVecW p j n * nestedHaarVecW p k n
      innerW 0 0 = 1 ∧
      (∀ j : ℕ, 1 ≤ j → j ≤ N → innerW j j = 1 - (p : ℝ)⁻¹) ∧
      (∀ j k : ℕ, j ≤ N → k ≤ N → j ≠ k → innerW j k = 0)) ∧
    (∀ (q : ℕ), 2 ≤ q → ∀ (ρ : ℂ), ρ.re = 1 / 2 →
      ‖(q : ℂ) ^ (-ρ)‖ = (Real.sqrt (q : ℝ))⁻¹ ∧ (q : ℂ) ^ (-ρ) ≠ (((q : ℝ)⁻¹ : ℝ) : ℂ)) ∧
    ((13 : ℝ) / RiemannScope.tau ^ 2 < 1 ∧ (1 : ℝ) < 13 * RiemannScope.tau ^ 2) ∧
    (∀ (b : ℝ), 0 < b → ∀ (a : ℝ) (p : ℕ), 1 ≤ p → ∀ (j : ℕ) (ρ : ℂ),
      chainAmplitudeY b a p j ρ = (((p : ℝ) * b ^ a : ℝ) : ℂ) ^ (-(j : ℂ) * (ρ - 1 / 2)) ∧
      ‖chainAmplitudeY b a p j ρ‖ = ((p : ℝ) * b ^ a) ^ (-(j : ℝ) * (ρ.re - 1 / 2))) ∧
    (∀ (b : ℝ), 1 < b → ∀ (p : ℕ), 2 ≤ p → ∀ (a : ℝ),
      (p : ℝ) * b ^ (-a) < 1 → 1 < (p : ℝ) * b ^ a → ∀ (ρ : ℂ),
      (∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 < C ∧ ∀ j : ℕ,
        ‖chainAmplitudeY b a p j ρ‖ ≤ C * Real.exp (ε * (j : ℝ)) ∧
        ‖chainAmplitudeY b (-a) p j ρ‖ ≤ C * Real.exp (ε * (j : ℝ))) →
      ρ.re = 1 / 2) ∧
    (∀ (b : ℝ), 1 < b → ∀ (p : ℕ), 2 ≤ p → ∀ (a : ℝ),
      Real.log (p : ℝ) / Real.log b < a →
      (p : ℝ) * b ^ (-a) < 1 ∧ 1 < (p : ℝ) * b ^ a) := by
  have hSd : ∀ (d : ℕ), 1 ≤ d → ∀ n : ℕ, fourierDilationProjectorSd d n = if d ∣ n then 1 else 0 := by
    intro d hd n
    have h1 := divisibilityProjectorP_int_mul_tau_tc068_aux (k := 1) le_rfl hd 0 n
    rw [Nat.cast_one, one_mul, one_mul, divisibilityProjectorP_eq_cancel_K_tc068_aux tau_pos] at h1
    rw [← h1]
    unfold fourierDilationProjectorSd
    congr 1
    refine Finset.sum_congr rfl fun r _ => ?_
    congr 3; ring
  have hchain : ∀ (b : ℝ), 0 < b → ∀ (a : ℝ) (p : ℕ), 1 ≤ p → ∀ (j : ℕ) (ρ : ℂ),
      chainAmplitudeY b a p j ρ = (((p : ℝ) * b ^ a : ℝ) : ℂ) ^ (-(j : ℂ) * (ρ - 1 / 2)) ∧
      ‖chainAmplitudeY b a p j ρ‖ = ((p : ℝ) * b ^ a) ^ (-(j : ℝ) * (ρ.re - 1 / 2)) := by
    intro b hb a p hp j ρ
    have hp_pos : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr (by omega)
    have hba_pos : 0 < b ^ a := Real.rpow_pos_of_pos hb a
    have hpba_pos : 0 < (p : ℝ) * b ^ a := mul_pos hp_pos hba_pos
    have hpow_pos : 0 < (p : ℝ) ^ j := pow_pos hp_pos j
    have hbja_pos : 0 < b ^ ((1 / 2 + (j : ℝ) * a) - 1 / 2) := Real.rpow_pos_of_pos hb _
    have heq : chainAmplitudeY b a p j ρ = (((p : ℝ) * b ^ a : ℝ) : ℂ) ^ (-(j : ℂ) * (ρ - 1 / 2)) := by
      unfold chainAmplitudeY normalizedConstituentRC
      have hcast_pj : ((p ^ j : ℕ) : ℂ) = (((p : ℝ) ^ j : ℝ) : ℂ) := by push_cast; rfl
      rw [← Complex.ofReal_natCast p, hcast_pj,
        cpow_pos_ofReal_eq_exp_tc068_aux hp_pos,
        cpow_pos_ofReal_eq_exp_tc068_aux hbja_pos,
        cpow_pos_ofReal_eq_exp_tc068_aux hpow_pos,
        cpow_pos_ofReal_eq_exp_tc068_aux hpba_pos,
        ← Complex.exp_add, ← Complex.exp_add]
      congr 1
      have hja : 1 / 2 + (j : ℝ) * a - 1 / 2 = (j : ℝ) * a := by ring
      rw [hja, Real.log_rpow hb, Real.log_pow, Real.log_mul hp_pos.ne' hba_pos.ne', Real.log_rpow hb]
      push_cast
      ring
    refine ⟨heq, ?_⟩
    rw [heq, norm_cpow_pos_ofReal_tc068_aux hpba_pos]
    congr 1
    simp only [Complex.mul_re, Complex.neg_re, Complex.natCast_re, Complex.natCast_im,
      Complex.neg_im, neg_zero, zero_mul, sub_zero, Complex.sub_re, Complex.div_ofNat_re,
      Complex.one_re]
  refine ⟨hSd, ?_, ?_, ?_, ?_, ?_, hchain, ?_, ?_⟩
  · -- `∑ Λ(d) S_d S_d^*(n) = log n`.
    intro n N hn hN
    have hterm : ∀ d ∈ Finset.Icc 1 N,
        ((ArithmeticFunction.vonMangoldt d : ℝ) : ℂ) * fourierDilationProjectorSd d n =
        if d ∣ n then ((ArithmeticFunction.vonMangoldt d : ℝ) : ℂ) else 0 := by
      intro d hd
      rw [hSd d (Finset.mem_Icc.mp hd).1 n]
      split_ifs <;> simp
    rw [Finset.sum_congr rfl hterm, Finset.sum_ite, Finset.sum_const_zero, add_zero]
    have hfilt : (Finset.Icc 1 N).filter (fun d => d ∣ n) = n.divisors := by
      ext d
      simp only [Finset.mem_filter, Finset.mem_Icc, Nat.mem_divisors]
      constructor
      · rintro ⟨_, hdvd⟩; exact ⟨hdvd, by omega⟩
      · rintro ⟨hdvd, _⟩
        exact ⟨⟨Nat.pos_of_dvd_of_pos hdvd (by omega), le_trans (Nat.le_of_dvd (by omega) hdvd) hN⟩, hdvd⟩
    rw [hfilt, ← Complex.ofReal_sum, ArithmeticFunction.vonMangoldt_sum]
  · -- Nested divisibility finite Gram matrix & error bounds.
    intro p M j k hp hM
    dsimp only
    have hp_pos : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr (by omega)
    have hM_pos : (0 : ℝ) < (M : ℝ) := Nat.cast_pos.mpr (by omega)
    have hD : 1 ≤ p ^ max j k := Nat.one_le_pow _ _ (by omega)
    have hD_pos : (0 : ℝ) < ((p ^ max j k : ℕ) : ℝ) := Nat.cast_pos.mpr (by omega)
    have heq := nestedDivisibilityInnerM_eq_tc068_aux hp hM j k
    have hG_eq : (p : ℝ) ^ (-((Int.natAbs ((j : ℤ) - (k : ℤ)) : ℝ) / 2)) =
        (p : ℝ) ^ (((j + k : ℕ) : ℝ) / 2) / ((p ^ max j k : ℕ) : ℝ) := by
      rw [Nat.cast_pow, ← Real.rpow_natCast, ← Real.rpow_sub hp_pos]
      congr 1
      have habs : ((Int.natAbs ((j : ℤ) - (k : ℤ)) : ℕ) : ℝ) =
          2 * ((max j k : ℕ) : ℝ) - ((j + k : ℕ) : ℝ) := by
        rcases le_total j k with hjk | hkj
        · rw [max_eq_right hjk]
          have hsub : (j : ℤ) - (k : ℤ) = -((k - j : ℕ) : ℤ) := by omega
          rw [hsub, Int.natAbs_neg, Int.natAbs_ofNat, Nat.cast_sub hjk]; push_cast; ring
        · rw [max_eq_left hkj]
          have hsub : (j : ℤ) - (k : ℤ) = ((j - k : ℕ) : ℤ) := by omega
          rw [hsub, Int.natAbs_ofNat, Nat.cast_sub hkj]; push_cast; ring
      rw [habs]; ring
    have hdiv_le : ((M / p ^ max j k : ℕ) : ℝ) * ((p ^ max j k : ℕ) : ℝ) ≤ (M : ℝ) := by
      have := Nat.div_mul_le_self M (p ^ max j k)
      exact_mod_cast this
    have hmod_lt : (M : ℝ) - ((p ^ max j k : ℕ) : ℝ) <
        ((M / p ^ max j k : ℕ) : ℝ) * ((p ^ max j k : ℕ) : ℝ) := by
      have h1 : M = (M / p ^ max j k) * p ^ max j k + M % p ^ max j k := (Nat.div_add_mod' M _).symm
      have h2 : M % p ^ max j k < p ^ max j k := Nat.mod_lt M (by omega)
      have h1' : (M : ℝ) = ((M / p ^ max j k : ℕ) : ℝ) * ((p ^ max j k : ℕ) : ℝ) +
          ((M % p ^ max j k : ℕ) : ℝ) := by exact_mod_cast h1
      have h2' : ((M % p ^ max j k : ℕ) : ℝ) < ((p ^ max j k : ℕ) : ℝ) := by exact_mod_cast h2
      linarith
    have hdiff_eq : (p : ℝ) ^ (-((Int.natAbs ((j : ℤ) - (k : ℤ)) : ℝ) / 2)) -
        nestedDivisibilityInnerM p M j k =
        (p : ℝ) ^ (((j + k : ℕ) : ℝ) / 2) *
          ((M : ℝ) - ((M / p ^ max j k : ℕ) : ℝ) * ((p ^ max j k : ℕ) : ℝ)) /
          (((p ^ max j k : ℕ) : ℝ) * (M : ℝ)) := by
      rw [hG_eq, heq]
      field_simp [hD_pos.ne', hM_pos.ne']
      ring
    have hnn : 0 ≤ (p : ℝ) ^ (-((Int.natAbs ((j : ℤ) - (k : ℤ)) : ℝ) / 2)) -
        nestedDivisibilityInnerM p M j k := by
      rw [hdiff_eq]
      exact div_nonneg (mul_nonneg (Real.rpow_nonneg hp_pos.le _) (by linarith))
        (mul_pos hD_pos hM_pos).le
    have hlt : (p : ℝ) ^ (-((Int.natAbs ((j : ℤ) - (k : ℤ)) : ℝ) / 2)) -
        nestedDivisibilityInnerM p M j k < (p : ℝ) ^ (((j + k : ℕ) : ℝ) / 2) / (M : ℝ) := by
      rw [hdiff_eq]
      have hnum : (p : ℝ) ^ (((j + k : ℕ) : ℝ) / 2) *
          ((M : ℝ) - ((M / p ^ max j k : ℕ) : ℝ) * ((p ^ max j k : ℕ) : ℝ)) <
          (p : ℝ) ^ (((j + k : ℕ) : ℝ) / 2) * ((p ^ max j k : ℕ) : ℝ) :=
        mul_lt_mul_of_pos_left (by linarith) (Real.rpow_pos_of_pos hp_pos _)
      calc
        (p : ℝ) ^ (((j + k : ℕ) : ℝ) / 2) *
            ((M : ℝ) - ((M / p ^ max j k : ℕ) : ℝ) * ((p ^ max j k : ℕ) : ℝ)) /
            (((p ^ max j k : ℕ) : ℝ) * (M : ℝ))
            < (p : ℝ) ^ (((j + k : ℕ) : ℝ) / 2) * ((p ^ max j k : ℕ) : ℝ) /
              (((p ^ max j k : ℕ) : ℝ) * (M : ℝ)) :=
          div_lt_div_of_pos_right hnum (mul_pos hD_pos hM_pos)
        _ = (p : ℝ) ^ (((j + k : ℕ) : ℝ) / 2) / (M : ℝ) := by
          field_simp [hD_pos.ne', hM_pos.ne']
          ring
    refine ⟨heq, hnn, hlt, ?_, fun hdvd => nestedDivisibilityInnerM_exact_div_tc068_aux hp hM hdvd⟩
    intro N hjN hkN
    have hle_pN : (p : ℝ) ^ (((j + k : ℕ) : ℝ) / 2) ≤ (p : ℝ) ^ N := by
      rw [← Real.rpow_natCast]
      have hp1 : (1 : ℝ) ≤ (p : ℝ) := by exact_mod_cast (show 1 ≤ p by omega)
      have hexp : (((j + k : ℕ) : ℝ) / 2) ≤ (N : ℝ) := by
        have : (j + k : ℝ) ≤ 2 * (N : ℝ) := by
          have hj' : (j : ℝ) ≤ (N : ℝ) := by exact_mod_cast hjN
          have hk' : (k : ℝ) ≤ (N : ℝ) := by exact_mod_cast hkN
          linarith
        push_cast; linarith
      exact Real.rpow_le_rpow_of_exponent_le hp1 hexp
    exact lt_of_lt_of_le hlt (div_le_div_of_nonneg_right hle_pN hM_pos.le)
  · -- Exact Haar orthogonality on `p^N | M`.
    intro p N M hp hM hMdiv
    dsimp only
    have hp_pos : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr (by omega)
    have hV : ∀ j k : ℕ, j ≤ N → k ≤ N →
        nestedDivisibilityInnerM p M j k =
          (p : ℝ) ^ (-((Int.natAbs ((j : ℤ) - (k : ℤ)) : ℝ) / 2)) := by
      intro j k hj hk
      have hle : max j k ≤ N := max_le hj hk
      exact nestedDivisibilityInnerM_exact_div_tc068_aux hp hM (dvd_trans (Nat.pow_dvd_pow p hle) hMdiv)
    have hexp_w : ∀ j k : ℕ,
        (1 / (M : ℝ)) * ∑ n ∈ Finset.Icc 1 M, nestedHaarVecW p j n * nestedHaarVecW p k n =
        if j = 0 then
          if k = 0 then nestedDivisibilityInnerM p M 0 0
          else nestedDivisibilityInnerM p M 0 k -
            (p : ℝ) ^ (-(1 / 2 : ℝ)) * nestedDivisibilityInnerM p M 0 (k - 1)
        else
          if k = 0 then
            nestedDivisibilityInnerM p M j 0 -
              (p : ℝ) ^ (-(1 / 2 : ℝ)) * nestedDivisibilityInnerM p M (j - 1) 0
          else
            nestedDivisibilityInnerM p M j k -
              (p : ℝ) ^ (-(1 / 2 : ℝ)) * nestedDivisibilityInnerM p M (j - 1) k -
              (p : ℝ) ^ (-(1 / 2 : ℝ)) * nestedDivisibilityInnerM p M j (k - 1) +
              (p : ℝ) ^ (-(1 / 2 : ℝ)) * (p : ℝ) ^ (-(1 / 2 : ℝ)) *
                nestedDivisibilityInnerM p M (j - 1) (k - 1) := by
      intro j k
      unfold nestedHaarVecW nestedDivisibilityInnerM
      by_cases hj0 : j = 0 <;> by_cases hk0 : k = 0 <;> simp only [hj0, hk0, ↓reduceIte]
      · have h1 : ∀ n, nestedDivisibilityVecV p 0 n *
            (nestedDivisibilityVecV p k n - (p : ℝ) ^ (-(1 / 2 : ℝ)) * nestedDivisibilityVecV p (k - 1) n) =
            nestedDivisibilityVecV p 0 n * nestedDivisibilityVecV p k n -
              (p : ℝ) ^ (-(1 / 2 : ℝ)) * (nestedDivisibilityVecV p 0 n * nestedDivisibilityVecV p (k - 1) n) :=
          fun n => by ring
        simp_rw [h1, Finset.sum_sub_distrib, ← Finset.mul_sum]; ring
      · have h1 : ∀ n, (nestedDivisibilityVecV p j n -
              (p : ℝ) ^ (-(1 / 2 : ℝ)) * nestedDivisibilityVecV p (j - 1) n) *
            nestedDivisibilityVecV p 0 n =
            nestedDivisibilityVecV p j n * nestedDivisibilityVecV p 0 n -
              (p : ℝ) ^ (-(1 / 2 : ℝ)) * (nestedDivisibilityVecV p (j - 1) n * nestedDivisibilityVecV p 0 n) :=
          fun n => by ring
        simp_rw [h1, Finset.sum_sub_distrib, ← Finset.mul_sum]; ring
      · have h1 : ∀ n, (nestedDivisibilityVecV p j n -
              (p : ℝ) ^ (-(1 / 2 : ℝ)) * nestedDivisibilityVecV p (j - 1) n) *
            (nestedDivisibilityVecV p k n -
              (p : ℝ) ^ (-(1 / 2 : ℝ)) * nestedDivisibilityVecV p (k - 1) n) =
            nestedDivisibilityVecV p j n * nestedDivisibilityVecV p k n -
              (p : ℝ) ^ (-(1 / 2 : ℝ)) * (nestedDivisibilityVecV p (j - 1) n * nestedDivisibilityVecV p k n) -
              (p : ℝ) ^ (-(1 / 2 : ℝ)) * (nestedDivisibilityVecV p j n * nestedDivisibilityVecV p (k - 1) n) +
              (p : ℝ) ^ (-(1 / 2 : ℝ)) * (p : ℝ) ^ (-(1 / 2 : ℝ)) *
                (nestedDivisibilityVecV p (j - 1) n * nestedDivisibilityVecV p (k - 1) n) :=
          fun n => by ring
        simp_rw [h1, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]; ring
    have hmul_half : (p : ℝ) ^ (-(1 / 2 : ℝ)) * (p : ℝ) ^ (-(1 / 2 : ℝ)) = (p : ℝ)⁻¹ := by
      rw [← Real.rpow_add hp_pos]
      have : -(1 / 2 : ℝ) + -(1 / 2 : ℝ) = -1 := by ring
      rw [this, Real.rpow_neg_one]
    have hsymm : ∀ j k : ℕ,
        (1 / (M : ℝ)) * ∑ n ∈ Finset.Icc 1 M, nestedHaarVecW p j n * nestedHaarVecW p k n =
        (1 / (M : ℝ)) * ∑ n ∈ Finset.Icc 1 M, nestedHaarVecW p k n * nestedHaarVecW p j n := by
      intro j k
      congr 1
      exact Finset.sum_congr rfl fun n _ => mul_comm _ _
    have hlt_zero : ∀ j k : ℕ, j < k → k ≤ N →
        (1 / (M : ℝ)) * ∑ n ∈ Finset.Icc 1 M, nestedHaarVecW p j n * nestedHaarVecW p k n = 0 := by
      intro j k hjk hkN
      rw [hexp_w j k]
      have hk0 : k ≠ 0 := by omega
      by_cases hj0 : j = 0
      · subst hj0
        simp only [↓reduceIte, hk0]
        rw [hV 0 k (by omega) hkN, hV 0 (k - 1) (by omega) (by omega), ← Real.rpow_add hp_pos]
        simp only [Nat.cast_zero, zero_sub, Int.natAbs_neg, Int.natAbs_ofNat]
        rw [Nat.cast_sub (by omega : 1 ≤ k), Nat.cast_one]
        have hexp : -((k : ℝ) / 2) = -(1 / 2 : ℝ) + -(((k : ℝ) - 1) / 2) := by ring
        rw [hexp, sub_self]
      · simp only [hj0, hk0, ↓reduceIte]
        rw [hV j k (by omega) hkN, hV (j - 1) k (by omega) hkN,
          hV j (k - 1) (by omega) (by omega), hV (j - 1) (k - 1) (by omega) (by omega)]
        have ha1 : Int.natAbs ((j : ℤ) - (k : ℤ)) = k - j := by
          have : (j : ℤ) - (k : ℤ) = -((k - j : ℕ) : ℤ) := by omega
          rw [this, Int.natAbs_neg, Int.natAbs_ofNat]
        have ha2 : Int.natAbs (((j - 1 : ℕ) : ℤ) - (k : ℤ)) = k - j + 1 := by
          have : ((j - 1 : ℕ) : ℤ) - (k : ℤ) = -((k - j + 1 : ℕ) : ℤ) := by omega
          rw [this, Int.natAbs_neg, Int.natAbs_ofNat]
        have ha3 : Int.natAbs ((j : ℤ) - ((k - 1 : ℕ) : ℤ)) = k - j - 1 := by
          have : (j : ℤ) - ((k - 1 : ℕ) : ℤ) = -((k - j - 1 : ℕ) : ℤ) := by omega
          rw [this, Int.natAbs_neg, Int.natAbs_ofNat]
        have ha4 : Int.natAbs (((j - 1 : ℕ) : ℤ) - ((k - 1 : ℕ) : ℤ)) = k - j := by
          have : ((j - 1 : ℕ) : ℤ) - ((k - 1 : ℕ) : ℤ) = -((k - j : ℕ) : ℤ) := by omega
          rw [this, Int.natAbs_neg, Int.natAbs_ofNat]
        rw [ha1, ha2, ha3, ha4, ← Real.rpow_add hp_pos, ← Real.rpow_add hp_pos,
          ← Real.rpow_add hp_pos, ← Real.rpow_add hp_pos]
        have hd : 1 ≤ k - j := by omega
        have he1 : -(1 / 2 : ℝ) + -(((k - j - 1 : ℕ) : ℝ) / 2) = -(((k - j : ℕ) : ℝ) / 2) := by
          rw [Nat.cast_sub hd, Nat.cast_one]; ring
        have he2 : -(1 / 2 : ℝ) + -(1 / 2 : ℝ) + -(((k - j : ℕ) : ℝ) / 2) =
            -(1 / 2 : ℝ) + -(((k - j + 1 : ℕ) : ℝ) / 2) := by
          push_cast; ring
        rw [he1, he2]
        ring
    refine ⟨?_, ?_, ?_⟩
    · rw [hexp_w 0 0]; simp [hV 0 0 (Nat.zero_le N) (Nat.zero_le N)]
    · intro j hj1 hjN
      rw [hexp_w j j]
      have hj0 : j ≠ 0 := by omega
      simp only [hj0, ↓reduceIte]
      rw [hV j j hjN hjN, hV (j - 1) j (by omega) hjN, hV j (j - 1) hjN (by omega),
        hV (j - 1) (j - 1) (by omega) (by omega)]
      have h1 : Int.natAbs (((j - 1 : ℕ) : ℤ) - (j : ℤ)) = 1 := by
        have : ((j - 1 : ℕ) : ℤ) - (j : ℤ) = -1 := by omega
        rw [this]; norm_num
      have h2 : Int.natAbs ((j : ℤ) - ((j - 1 : ℕ) : ℤ)) = 1 := by
        have : (j : ℤ) - ((j - 1 : ℕ) : ℤ) = 1 := by omega
        rw [this]; norm_num
      simp only [sub_self, Int.natAbs_zero, Nat.cast_zero, zero_div, neg_zero, Real.rpow_zero,
        mul_one, h1, h2, Nat.cast_one]
      rw [hmul_half]
      ring
    · intro j k hjN hkN hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · exact hlt_zero j k hlt hkN
      · rw [hsymm]; exact hlt_zero k j hgt hjN
  · -- Explicit rejection of purported unital contraction.
    intro q hq ρ hre
    have hq_pos : (0 : ℝ) < (q : ℝ) := Nat.cast_pos.mpr (by omega)
    have hnorm : ‖(q : ℂ) ^ (-ρ)‖ = (Real.sqrt (q : ℝ))⁻¹ := by
      rw [← Complex.ofReal_natCast, norm_cpow_pos_ofReal_tc068_aux hq_pos, Complex.neg_re, hre,
        Real.rpow_neg hq_pos.le, ← Real.sqrt_eq_rpow]
    refine ⟨hnorm, ?_⟩
    intro heq
    have hn := congr_arg norm heq
    rw [hnorm, Complex.norm_eq_abs, Complex.abs_ofReal, abs_of_pos (inv_pos.mpr hq_pos)] at hn
    have hsq : Real.sqrt (q : ℝ) = (q : ℝ) := inv_injective hn
    have hq1 : (q : ℝ) = (q : ℝ) ^ 2 := by
      have := congr_arg (fun x => x ^ 2) hsq
      dsimp only at this
      rw [Real.sq_sqrt hq_pos.le] at this
      exact this
    have hq2 : (2 : ℝ) ≤ (q : ℝ) := by exact_mod_cast hq
    nlinarith
  · -- Rigorous `13 / tau^2 < 1 < 13 * tau^2`.
    have h32 := tau_sq_ge_32_tc068_aux
    have hpos : 0 < RiemannScope.tau ^ 2 := pow_pos tau_pos 2
    refine ⟨(div_lt_one hpos).mpr (by linarith), by linarith⟩
  · -- General conditional subexponential contradiction (works for `tau` AND any `b > 1`).
    intro b hb p hp a hlow hhigh ρ hsub
    have hb0 : 0 < b := lt_trans zero_lt_one hb
    have hp_pos : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr (by omega)
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · -- `δ < 0`: `+a` channel grows exponentially with rate `(-δ) * log(p b^a) > 0`.
      set R : ℝ := (p : ℝ) * b ^ a
      have hlogR : 0 < Real.log R := Real.log_pos hhigh
      set α : ℝ := (-(ρ.re - 1 / 2)) * Real.log R
      have hα : 0 < α := mul_pos (by linarith) hlogR
      obtain ⟨C, _hC, hCj⟩ := hsub (α / 2) (by linarith)
      obtain ⟨j, hj⟩ := exists_nat_gt (Real.log C / (α / 2))
      have hbound := (hCj j).1
      rw [(hchain b hb0 a p (by omega) j ρ).2] at hbound
      have hR_pos : 0 < R := lt_trans zero_lt_one hhigh
      have hlhs : R ^ (-(j : ℝ) * (ρ.re - 1 / 2)) = Real.exp (α * (j : ℝ)) := by
        rw [Real.rpow_def_of_pos hR_pos]
        congr 1; dsimp only [α]; ring
      rw [hlhs] at hbound
      have hdiv : Real.exp ((α / 2) * (j : ℝ)) ≤ C := by
        have hpos_e : 0 < Real.exp ((α / 2) * (j : ℝ)) := Real.exp_pos _
        have hsplit : Real.exp (α * (j : ℝ)) =
            Real.exp ((α / 2) * (j : ℝ)) * Real.exp ((α / 2) * (j : ℝ)) := by
          rw [← Real.exp_add]; congr 1; ring
        rw [hsplit] at hbound
        exact le_of_mul_le_mul_right hbound hpos_e
      have hlog_le : (α / 2) * (j : ℝ) ≤ Real.log C := by
        have := Real.log_le_log (Real.exp_pos _) hdiv
        rwa [Real.log_exp] at this
      have hj' : Real.log C < (α / 2) * (j : ℝ) := by
        have := (div_lt_iff (by linarith : 0 < α / 2)).mp hj
        linarith
      linarith
    · -- `δ > 0`: `-a` channel grows exponentially with rate `δ * (-log(p b^(-a))) > 0`.
      set r : ℝ := (p : ℝ) * b ^ (-a)
      have hr_pos : 0 < r := mul_pos hp_pos (Real.rpow_pos_of_pos hb0 (-a))
      have hlogr : Real.log r < 0 := Real.log_neg hr_pos hlow
      set α : ℝ := (ρ.re - 1 / 2) * (-Real.log r)
      have hα : 0 < α := mul_pos (by linarith) (by linarith)
      obtain ⟨C, _hC, hCj⟩ := hsub (α / 2) (by linarith)
      obtain ⟨j, hj⟩ := exists_nat_gt (Real.log C / (α / 2))
      have hbound := (hCj j).2
      rw [(hchain b hb0 (-a) p (by omega) j ρ).2] at hbound
      have hlhs : r ^ (-(j : ℝ) * (ρ.re - 1 / 2)) = Real.exp (α * (j : ℝ)) := by
        rw [Real.rpow_def_of_pos hr_pos]
        congr 1; dsimp only [α]; ring
      rw [hlhs] at hbound
      have hdiv : Real.exp ((α / 2) * (j : ℝ)) ≤ C := by
        have hpos_e : 0 < Real.exp ((α / 2) * (j : ℝ)) := Real.exp_pos _
        have hsplit : Real.exp (α * (j : ℝ)) =
            Real.exp ((α / 2) * (j : ℝ)) * Real.exp ((α / 2) * (j : ℝ)) := by
          rw [← Real.exp_add]; congr 1; ring
        rw [hsplit] at hbound
        exact le_of_mul_le_mul_right hbound hpos_e
      have hlog_le : (α / 2) * (j : ℝ) ≤ Real.log C := by
        have := Real.log_le_log (Real.exp_pos _) hdiv
        rwa [Real.log_exp] at this
      have hj' : Real.log C < (α / 2) * (j : ℝ) := by
        have := (div_lt_iff (by linarith : 0 < α / 2)).mp hj
        linarith
      linarith
  · -- General base threshold `a > log p / log b ⇒ p b^(-a) < 1 < p b^a`.
    intro b hb p hp a ha
    have hb0 : 0 < b := lt_trans zero_lt_one hb
    have hlogb : 0 < Real.log b := Real.log_pos hb
    have hp_pos : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr (by omega)
    have hlogp : 0 < Real.log (p : ℝ) := Real.log_pos (by exact_mod_cast (show 1 < p by omega))
    have halog : Real.log (p : ℝ) < a * Real.log b := (div_lt_iff hlogb).mp ha
    refine ⟨?_, ?_⟩
    · have h1 : Real.log ((p : ℝ) * b ^ (-a)) < 0 := by
        rw [Real.log_mul hp_pos.ne' (Real.rpow_pos_of_pos hb0 (-a)).ne', Real.log_rpow hb0]
        linarith
      have h2 := Real.exp_lt_exp.mpr h1
      rwa [Real.exp_log (mul_pos hp_pos (Real.rpow_pos_of_pos hb0 (-a))), Real.exp_zero] at h2
    · have h1 : 0 < Real.log ((p : ℝ) * b ^ a) := by
        rw [Real.log_mul hp_pos.ne' (Real.rpow_pos_of_pos hb0 a).ne', Real.log_rpow hb0]
        linarith
      have h2 := Real.exp_lt_exp.mpr h1
      rwa [Real.exp_log (mul_pos hp_pos (Real.rpow_pos_of_pos hb0 a)), Real.exp_zero] at h2

/-- **Theorem 5 (`§6` — Stronger Altered Control `F_A`, Exact Converse Classification,
    Sharp Cutoffs `P ≥ 73` / `353`, Simultaneous V1 & V2 Nonnegativity, and Off-Line Blowup)**.

    Derivation summary:
    1. **Exact Converse Classification**: Under `A(1) = 1` and `∀ n ≥ 1, 0 < A(n)`,
       `(∀ n ≥ 1, ∀ d | n, a(d) A(n/d) / A(n) = Λ(d))` holds IF AND ONLY IF `A` is completely
       multiplicative (`A(m n) = A(m) A(n)` for all `m, n ≥ 1`) AND `a(n) = A(n) Λ(n)` (`n ≥ 1`).
    2. For `(ℓ = 1, P ≥ 73)` and `(ℓ = 2, P ≥ 353)`, EVERY prime `p` satisfies `0 < A(p) ≤ 1`,
       every `n ≥ 1` satisfies `0 < A(n) ≤ 1` with complete multiplicativity and exact termwise
       divisor ratio `a(d) A(n/d) / A(n) = Λ(d)`, while `A(13^j) = 1` and `a(13^j) = Λ(13^j)`.
    3. Because `0 ≤ a(n) ≤ Λ(n)` everywhere, `F_A` simultaneously satisfies BOTH Version 1
       (`c_u^{(a)}(n) ≥ 0` and `H^{(a)}_{K,J,R}(X) ⪰ 0`) AND Version 2 (`V_n^{mix,(a)}(u) ≥ 0`)!
    4. Yet at `F_A`'s off-line zero `ρ_* = 3/5 + i t`, `‖Y_j(ρ_*, -2)‖ = (tau^2 / 13)^(j / 10) → +∞`
       exponentially as `j → ∞` under true `tau`. -/
theorem sec6_strong_altered_control_converse_positivity_and_blowup_tc068 :
    (∀ (A a : ℕ → ℝ), A 1 = 1 → (∀ n : ℕ, 1 ≤ n → 0 < A n) →
      ((∀ (n d : ℕ), 1 ≤ n → d ∣ n → a d * A (n / d) / A n = ArithmeticFunction.vonMangoldt d) ↔
       ((∀ m n : ℕ, 1 ≤ m → 1 ≤ n → A (m * n) = A m * A n) ∧
        (∀ n : ℕ, 1 ≤ n → a n = A n * ArithmeticFunction.vonMangoldt n)))) ∧
    (∀ (P ℓ : ℕ) (t : ℝ), ((ℓ = 1 ∧ 73 ≤ P) ∨ (ℓ = 2 ∧ 353 ≤ P)) →
      (∀ p : ℕ, p.Prime → 0 < strongAlteredPrimeA P ℓ t p ∧ strongAlteredPrimeA P ℓ t p ≤ 1) ∧
      (∀ n : ℕ, 1 ≤ n → 0 < strongAlteredMultA P ℓ t n ∧ strongAlteredMultA P ℓ t n ≤ 1) ∧
      (∀ m n : ℕ, 1 ≤ m → 1 ≤ n →
        strongAlteredMultA P ℓ t (m * n) =
          strongAlteredMultA P ℓ t m * strongAlteredMultA P ℓ t n) ∧
      (∀ n d : ℕ, 1 ≤ n → d ∣ n →
        strongAlteredWeightA P ℓ t d * strongAlteredMultA P ℓ t (n / d) /
          strongAlteredMultA P ℓ t n = ArithmeticFunction.vonMangoldt d) ∧
      (∀ j : ℕ, strongAlteredMultA P ℓ t (13 ^ j) = 1 ∧
        strongAlteredWeightA P ℓ t (13 ^ j) = ArithmeticFunction.vonMangoldt (13 ^ j)) ∧
      (∀ n : ℕ, 0 ≤ strongAlteredWeightA P ℓ t n ∧
        strongAlteredWeightA P ℓ t n ≤ ArithmeticFunction.vonMangoldt n) ∧
      (∀ (u : ℝ),
        (∀ n : ℕ, 0 ≤ pairWeightC (strongAlteredWeightA P ℓ t) u n) ∧
        (∀ (b : ℝ) (f : ℝ → ℂ) (R : ℕ) (S : Finset ℝ) (v : ℝ → ℂ) (X : ℝ),
          0 ≤ (∑ K ∈ S, ∑ J ∈ S,
            star (v K) *
              finiteQuadraticGramH b (pairWeightC (strongAlteredWeightA P ℓ t) u) f R K J X *
              v J).re ∧
          (∑ K ∈ S, ∑ J ∈ S,
            star (v K) *
              finiteQuadraticGramH b (pairWeightC (strongAlteredWeightA P ℓ t) u) f R K J X *
              v J).im = 0) ∧
        (∀ n : ℕ, 1 ≤ n → 0 ≤ mixedNativeSquareV (strongAlteredWeightA P ℓ t) u n))) ∧
    (∀ (t : ℝ),
      let ρ_star : ℂ := (3 / 5 : ℂ) + (t : ℂ) * Complex.I
      (∀ j : ℕ,
        ‖chainAmplitudeY RiemannScope.tau (-2) 13 j ρ_star‖ =
          (RiemannScope.tau ^ 2 / 13) ^ ((j : ℝ) / 10)) ∧
      Tendsto (fun j : ℕ => ‖chainAmplitudeY RiemannScope.tau (-2) 13 j ρ_star‖) atTop atTop) := by
  have hconv : ∀ (A a : ℕ → ℝ), A 1 = 1 → (∀ n : ℕ, 1 ≤ n → 0 < A n) →
      ((∀ (n d : ℕ), 1 ≤ n → d ∣ n → a d * A (n / d) / A n = ArithmeticFunction.vonMangoldt d) ↔
       ((∀ m n : ℕ, 1 ≤ m → 1 ≤ n → A (m * n) = A m * A n) ∧
        (∀ n : ℕ, 1 ≤ n → a n = A n * ArithmeticFunction.vonMangoldt n))) := by
    intro A a hA1 hApos
    constructor
    · intro hrat
      have ha_eq : ∀ n : ℕ, 1 ≤ n → a n = A n * ArithmeticFunction.vonMangoldt n := by
        intro n hn
        have h := hrat n n hn dvd_rfl
        rw [Nat.div_self (by omega), hA1, mul_one, div_eq_iff (hApos n hn).ne'] at h
        linarith
      have hprime_mul : ∀ (p m : ℕ), p.Prime → 1 ≤ m → A (p * m) = A p * A m := by
        intro p m hp hm
        have hpm1 : 1 ≤ p * m := Nat.one_le_iff_ne_zero.mpr (mul_ne_zero hp.ne_zero (by omega))
        have h := hrat (p * m) p hpm1 (dvd_mul_right p m)
        rw [Nat.mul_div_right m hp.pos, ha_eq p hp.one_lt.le,
          ArithmeticFunction.vonMangoldt_apply_prime hp] at h
        have hlogp : Real.log (p : ℝ) ≠ 0 := (Real.log_pos (by exact_mod_cast hp.one_lt)).ne'
        have hApm : A (p * m) ≠ 0 := (hApos (p * m) hpm1).ne'
        rw [div_eq_iff hApm] at h
        apply mul_right_cancel₀ hlogp
        linarith
      have hmul : ∀ m : ℕ, 1 ≤ m → ∀ n : ℕ, 1 ≤ n → A (m * n) = A m * A n := by
        intro m
        induction m using Nat.strong_induction_on with
        | h m ih =>
            intro hm n hn
            by_cases hm1 : m = 1
            · subst hm1; rw [one_mul, hA1, one_mul]
            · set p := m.minFac
              have hp : p.Prime := Nat.minFac_prime hm1
              have hpdvd : p ∣ m := Nat.minFac_dvd m
              set m' := m / p
              have hm_eq : p * m' = m := Nat.mul_div_cancel' hpdvd
              have hm'1 : 1 ≤ m' := Nat.div_pos (Nat.le_of_dvd (by omega) hpdvd) hp.pos
              have hm'_lt : m' < m := Nat.div_lt_self (by omega) hp.one_lt
              calc
                A (m * n) = A (p * (m' * n)) := by rw [← hm_eq, mul_assoc]
                _ = A p * A (m' * n) := hprime_mul p (m' * n) hp
                      (Nat.one_le_iff_ne_zero.mpr (mul_ne_zero (by omega) (by omega)))
                _ = A p * (A m' * A n) := by rw [ih m' hm'_lt hm'1 n hn]
                _ = (A p * A m') * A n := by ring
                _ = A (p * m') * A n := by rw [← hprime_mul p m' hp hm'1]
                _ = A m * A n := by rw [hm_eq]
      exact ⟨fun m n hm hn => hmul m hm n hn, ha_eq⟩
    · rintro ⟨hmul, ha_eq⟩ n d hn hdvd
      have hd1 : 1 ≤ d := Nat.pos_of_dvd_of_pos hdvd (by omega)
      have hnd1 : 1 ≤ n / d := Nat.div_pos (Nat.le_of_dvd (by omega) hdvd) (by omega)
      have hprod : A d * A (n / d) = A n := by
        rw [← hmul d (n / d) hd1 hnd1, Nat.mul_div_cancel' hdvd]
      rw [ha_eq d hd1]
      have hAn : A n ≠ 0 := (hApos n hn).ne'
      calc
        A d * ArithmeticFunction.vonMangoldt d * A (n / d) / A n
            = (A d * A (n / d)) * ArithmeticFunction.vonMangoldt d / A n := by ring
        _ = A n * ArithmeticFunction.vonMangoldt d / A n := by rw [hprod]
        _ = ArithmeticFunction.vonMangoldt d := mul_div_cancel_left₀ _ hAn
  refine ⟨hconv, ?_, ?_⟩
  · -- Full §6 properties for `(ℓ = 1, P ≥ 73)` and `(ℓ = 2, P ≥ 353)`.
    intro P ℓ t hcase
    have hcm := strongAlteredMultA_complete_mul_tc068_aux P ℓ t
    have hA_b : ∀ n : ℕ, 1 ≤ n → 0 < strongAlteredMultA P ℓ t n ∧ strongAlteredMultA P ℓ t n ≤ 1 :=
      fun n hn => strongAlteredMultA_bounds_tc068_aux t hcase hn
    have hrat : ∀ n d : ℕ, 1 ≤ n → d ∣ n →
        strongAlteredWeightA P ℓ t d * strongAlteredMultA P ℓ t (n / d) /
          strongAlteredMultA P ℓ t n = ArithmeticFunction.vonMangoldt d :=
      (hconv _ _ hcm.1 (fun n hn => (hA_b n hn).1)).mpr ⟨hcm.2.1, fun _ _ => rfl⟩
    have h13 : ∀ j : ℕ, strongAlteredMultA P ℓ t (13 ^ j) = 1 ∧
        strongAlteredWeightA P ℓ t (13 ^ j) = ArithmeticFunction.vonMangoldt (13 ^ j) := by
      intro j
      have hp13 : Nat.Prime 13 := by norm_num
      have hP13 : ¬P < 13 := by rcases hcase with ⟨_, hP⟩ | ⟨_, hP⟩ <;> omega
      have hA13 : strongAlteredMultA P ℓ t (13 ^ j) = 1 := by
        rw [hcm.2.2 13 j hp13]
        unfold strongAlteredPrimeA
        simp [hP13]
      exact ⟨hA13, by unfold strongAlteredWeightA; rw [hA13, one_mul]⟩
    have ha_bounds : ∀ n : ℕ, 0 ≤ strongAlteredWeightA P ℓ t n ∧
        strongAlteredWeightA P ℓ t n ≤ ArithmeticFunction.vonMangoldt n := by
      intro n
      unfold strongAlteredWeightA
      by_cases hn0 : n = 0
      · subst hn0; simp [strongAlteredMultA]
      · have hb := hA_b n (by omega)
        have hlam : 0 ≤ ArithmeticFunction.vonMangoldt n := ArithmeticFunction.vonMangoldt_nonneg
        exact ⟨mul_nonneg hb.1.le hlam, by nlinarith⟩
    refine ⟨fun p hp => strongAlteredPrimeA_bounds_tc068_aux t hcase hp,
      hA_b, hcm.2.1, hrat, h13, ha_bounds, ?_⟩
    intro u
    have hcu_nn : ∀ n : ℕ, 0 ≤ pairWeightC (strongAlteredWeightA P ℓ t) u n :=
      sec4b_exact_finite_divisor_pair_identity_and_Eu_prime_algebra_tc067.2.1
        (strongAlteredWeightA P ℓ t) u (fun d => (ha_bounds d).1)
    refine ⟨hcu_nn, ?_, ?_⟩
    · intro b f R S v X
      have hpsd := sec4c_finite_PSD_mellin_diagonal_scaling_nonhermitianity_and_altered_control_tc067.1
        b (pairWeightC (strongAlteredWeightA P ℓ t) u) f R S v X hcu_nn
      exact ⟨hpsd.2.1, hpsd.2.2⟩
    · -- Version 2 nonnegativity: `‖S_n^{(a)}(u)‖ ≤ ∑ Λ(d) = log n`.
      intro n _hn
      unfold mixedNativeSquareV
      have hS_le : ‖divisorPhaseSumS (strongAlteredWeightA P ℓ t) u n‖ ≤ Real.log (n : ℝ) := by
        unfold divisorPhaseSumS
        calc
          ‖∑ d ∈ n.divisors,
              ((strongAlteredWeightA P ℓ t d : ℝ) : ℂ) * (d : ℂ) ^ (-(Complex.I * (u : ℂ)))‖
              ≤ ∑ d ∈ n.divisors,
                  ‖((strongAlteredWeightA P ℓ t d : ℝ) : ℂ) * (d : ℂ) ^ (-(Complex.I * (u : ℂ)))‖ :=
            norm_sum_le _ _
          _ = ∑ d ∈ n.divisors, strongAlteredWeightA P ℓ t d := by
            refine Finset.sum_congr rfl fun d hd => ?_
            have hd_pos : (0 : ℝ) < (d : ℝ) := Nat.cast_pos.mpr (Nat.pos_of_mem_divisors hd)
            rw [norm_mul, Complex.norm_eq_abs, Complex.abs_ofReal, abs_of_nonneg (ha_bounds d).1,
              ← Complex.ofReal_natCast, norm_cpow_pos_ofReal_tc068_aux hd_pos]
            simp
          _ ≤ ∑ d ∈ n.divisors, ArithmeticFunction.vonMangoldt d :=
            Finset.sum_le_sum fun d _ => (ha_bounds d).2
          _ = Real.log (n : ℝ) := ArithmeticFunction.vonMangoldt_sum
      have hsq : ‖divisorPhaseSumS (strongAlteredWeightA P ℓ t) u n‖ ^ 2 ≤ (Real.log (n : ℝ)) ^ 2 :=
        pow_le_pow_left (norm_nonneg _) hS_le 2
      linarith
  · -- Off-line zero `ρ_* = 3/5 + i t` exponential blowup under true `tau`.
    intro t
    dsimp only
    set ρ_star : ℂ := (3 / 5 : ℂ) + (t : ℂ) * Complex.I
    have hre : ρ_star.re = 3 / 5 := by dsimp only [ρ_star]; simp
    have hnorm_j : ∀ j : ℕ,
        ‖chainAmplitudeY RiemannScope.tau (-2) 13 j ρ_star‖ =
          (RiemannScope.tau ^ 2 / 13) ^ ((j : ℝ) / 10) := by
      intro j
      have hc := (sec5ac_fourier_projector_nested_gram_haar_contraction_and_chain_tc068.2.2.2.2.2.2.1
        RiemannScope.tau tau_pos (-2) 13 (by norm_num) j ρ_star).2
      rw [hc, hre]
      simp only [Nat.cast_ofNat]
      have htau2 : 0 < RiemannScope.tau ^ 2 := pow_pos tau_pos 2
      have h13_div : (13 : ℝ) * RiemannScope.tau ^ (-(2 : ℝ)) = (RiemannScope.tau ^ 2 / 13)⁻¹ := by
        rw [Real.rpow_neg tau_pos.le, show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num,
          Real.rpow_natCast, inv_div, div_eq_mul_inv]
      rw [h13_div, Real.inv_rpow (div_nonneg htau2.le (by norm_num)),
        ← Real.rpow_neg (div_nonneg htau2.le (by norm_num))]
      congr 1; ring
    refine ⟨hnorm_j, ?_⟩
    simp_rw [hnorm_j]
    have hgt1 : (1 : ℝ) < RiemannScope.tau ^ 2 / 13 := by
      have h32 := tau_sq_ge_32_tc068_aux
      linarith
    have hlog_pos : 0 < Real.log (RiemannScope.tau ^ 2 / 13) / 10 :=
      div_pos (Real.log_pos hgt1) (by norm_num)
    have heq : (fun j : ℕ => (RiemannScope.tau ^ 2 / 13) ^ ((j : ℝ) / 10)) =
        fun j : ℕ => Real.exp ((Real.log (RiemannScope.tau ^ 2 / 13) / 10) * (j : ℝ)) := by
      funext j
      rw [Real.rpow_def_of_pos (lt_trans zero_lt_one hgt1)]
      congr 1; ring
    rw [heq]
    have hlin : Tendsto (fun j : ℕ => (Real.log (RiemannScope.tau ^ 2 / 13) / 10) * (j : ℝ)) atTop atTop :=
      Tendsto.const_mul_atTop hlog_pos tendsto_natCast_atTop_atTop
    exact Real.tendsto_exp_atTop.comp hlin

/-- **Theorem 6 (`§7` — Formal Witnesses for All Three TC-067 Page-6 Errata)**.

    Derivation summary:
    1. **Erratum 7(a) — Coherent Plancherel near-zero divergence threshold**:
       `5 - 2σ ≤ -1 ↔ 3 ≤ σ` and genuine `MeasureTheory.IntegrableOn` equivalence
       `IntegrableOn (fun X : ℝ => X ^ (5 - 2 * σ)) (Set.Ioc 0 1) ↔ σ < 3`, proving the
       full `(0, ∞)` integrand diverges near `X = 0` for all `σ ≥ 3`.
    2. **Erratum 7(b) — Explicit 1D subspace counterexample to prose false converse**:
       `P_0 = (T_1 - χ_ρ(1) I)(T_1 - χ_{ρ#}(1) I)` generates a 1D subspace `V = ℂ P_0` lying
       strictly inside `ker L_ρ ∩ ker L_{ρ#}` while `P_0^* ∉ V` (disproving the prose converse
       at `TC_067_SAME_ZERO_GRADE_REVERSAL.md:124` while confirming `SameZeroGradeReversal.lean:1579-1585`
       is sound).
    3. **Erratum 7(c-i) — Exceptional prime `A(p) = 1` & at-most-one prime uniqueness**:
       For every prime `p > N`, `t = (tau / 4) / log p > 0` yields `cos(t log p) = 0` and
       `weightedDivisorSeriesA (alteredWeightA N t) p = 1`; conversely, for any fixed `t > 0`,
       at most ONE prime `p` can satisfy `cos(t log p) = 0` (`p_1 = p_2`). -/
theorem sec7_tc067_errata_formal_witnesses_tc068 :
    (∀ sig : ℝ,
      (5 - 2 * sig ≤ -1 ↔ 3 ≤ sig) ∧
      (-1 < 5 - 2 * sig ↔ sig < 3) ∧
      (IntegrableOn (fun X : ℝ => X ^ (5 - 2 * sig)) (Set.Ioc (0 : ℝ) 1) ↔ sig < 3)) ∧
    (∀ (b : ℝ), 1 < b → ∀ (m : ℕ), 1 ≤ m → ∀ (ρ : ℂ), page3MellinJ ρ ≠ 0 →
      let P0 := errataNonInvariantPolyP0 b ρ
      let V : Set (ℝ →₀ ℂ) := {Q | ∃ c : ℂ, Q = c • P0}
      let kerL : Set (ℝ →₀ ℂ) := {P | residueFunctionalL b m ρ P = 0}
      let kerSharp : Set (ℝ →₀ ℂ) := {P | residueFunctionalL b m (zeroPartnerSharp ρ) P = 0}
      P0 ≠ 0 ∧
      V ⊆ kerL ∩ kerSharp ∧
      gradePolyRev P0 ∉ V ∧
      ¬ (∀ W : Set (ℝ →₀ ℂ), W ⊆ kerL ∩ kerSharp → ∀ P ∈ W, gradePolyRev P ∈ W)) ∧
    (∀ (N p : ℕ), p.Prime → N < p →
      let t := (RiemannScope.tau / 4) / Real.log (p : ℝ)
      0 < t ∧
      Real.cos (t * Real.log (p : ℝ)) = 0 ∧
      weightedDivisorSeriesA (alteredWeightA N t) p = 1) ∧
    (∀ (t : ℝ), 0 < t → ∀ (p₁ p₂ : ℕ), p₁.Prime → p₂.Prime →
      Real.cos (t * Real.log (p₁ : ℝ)) = 0 →
      Real.cos (t * Real.log (p₂ : ℝ)) = 0 →
      p₁ = p₂) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- Erratum 7(a): genuine `IntegrableOn` iff `sig < 3`.
    intro sig
    refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, ?_⟩
    rw [integrableOn_Ioc_iff_integrableOn_Ioo,
      intervalIntegral.integrableOn_Ioo_rpow_iff (t := 1) zero_lt_one]
    constructor <;> intro h <;> linarith
  · -- Erratum 7(b): explicit 1D subspace counterexample `V = ℂ P_0`.
    intro b hb m _hm ρ _hJ
    dsimp only
    have hb0 : 0 < b := lt_trans zero_lt_one hb
    set P0 := errataNonInvariantPolyP0 b ρ
    have hP0_2 : P0 2 = 1 := by
      dsimp only [P0]; unfold errataNonInvariantPolyP0
      simp [Finsupp.single_apply]
    have hP0_neg2 : P0 (-2) = 0 := by
      dsimp only [P0]; unfold errataNonInvariantPolyP0
      have h1 : (2 : ℝ) ≠ -2 := by norm_num
      have h2 : (1 : ℝ) ≠ -2 := by norm_num
      have h3 : (0 : ℝ) ≠ -2 := by norm_num
      simp [Finsupp.single_apply, h1, h2, h3]
    have hP0_ne : P0 ≠ 0 := by
      intro h0
      rw [h0] at hP0_2
      simp at hP0_2
    have hsym_eval : ∀ z : ℂ,
        gradePolySymbol b z P0 =
          (gradeCharacter b z 1 - gradeCharacter b ρ 1) *
            (gradeCharacter b z 1 - gradeCharacter b (zeroPartnerSharp ρ) 1) := by
      intro z
      dsimp only [P0]
      unfold errataNonInvariantPolyP0 gradePolySymbol
      have hχ0 : gradeCharacter b z 0 = 1 := by
        unfold gradeCharacter; simp
      have hχ2 : gradeCharacter b z 2 = (gradeCharacter b z 1) ^ 2 := by
        unfold gradeCharacter
        rw [cpow_pos_ofReal_eq_exp_tc068_aux hb0, cpow_pos_ofReal_eq_exp_tc068_aux hb0,
          sq, ← Complex.exp_add]
        congr 1; push_cast; ring
      have hsupp : (Finsupp.single (2 : ℝ) (1 : ℂ) -
          Finsupp.single (1 : ℝ) (gradeCharacter b ρ 1 + gradeCharacter b (zeroPartnerSharp ρ) 1) +
          Finsupp.single (0 : ℝ) (gradeCharacter b ρ 1 * gradeCharacter b (zeroPartnerSharp ρ) 1)).support ⊆
          ({0, 1, 2} : Finset ℝ) := by
        intro K hK
        have hne : (Finsupp.single (2 : ℝ) (1 : ℂ) -
            Finsupp.single (1 : ℝ) (gradeCharacter b ρ 1 + gradeCharacter b (zeroPartnerSharp ρ) 1) +
            Finsupp.single (0 : ℝ) (gradeCharacter b ρ 1 * gradeCharacter b (zeroPartnerSharp ρ) 1)) K ≠ 0 :=
          Finsupp.mem_support_iff.mp hK
        by_contra hnot
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hnot
        rcases hnot with ⟨h0, h1, h2⟩
        simp [Finsupp.single_apply, Ne.symm h0, Ne.symm h1, Ne.symm h2] at hne
      rw [Finsupp.sum_of_support_subset _ hsupp _ (fun _ _ => by simp)]
      have h01 : (0 : ℝ) ≠ 1 := by norm_num
      have h02 : (0 : ℝ) ≠ 2 := by norm_num
      have h12 : (1 : ℝ) ≠ 2 := by norm_num
      rw [Finset.sum_insert (by simp [h01, h02]), Finset.sum_insert (by simp [h12]), Finset.sum_singleton]
      simp only [Finsupp.add_apply, Finsupp.sub_apply, Finsupp.single_apply,
        h01, h02, h12, h01.symm, h02.symm, h12.symm, ↓reduceIte, sub_zero, zero_sub, zero_add, add_zero,
        hχ0, hχ2]
      ring
    have hL_P0 : residueFunctionalL b m ρ P0 = 0 := by
      unfold residueFunctionalL
      rw [hsym_eval ρ, sub_self, zero_mul, mul_zero, neg_zero]
    have hLs_P0 : residueFunctionalL b m (zeroPartnerSharp ρ) P0 = 0 := by
      unfold residueFunctionalL
      rw [hsym_eval (zeroPartnerSharp ρ), sub_self, mul_zero, mul_zero, neg_zero]
    have hV_sub : {Q : ℝ →₀ ℂ | ∃ c : ℂ, Q = c • P0} ⊆
        {P | residueFunctionalL b m ρ P = 0} ∩ {P | residueFunctionalL b m (zeroPartnerSharp ρ) P = 0} := by
      rintro Q ⟨c, rfl⟩
      have hsmul : ∀ z : ℂ, gradePolySymbol b z (c • P0) = c * gradePolySymbol b z P0 := by
        intro z
        unfold gradePolySymbol
        rw [Finsupp.sum_of_support_subset _ Finsupp.support_smul _ (fun _ _ => by simp),
          Finsupp.sum, Finset.mul_sum]
        refine Finset.sum_congr rfl fun K _ => ?_
        simp [mul_assoc]
      constructor
      · change residueFunctionalL b m ρ (c • P0) = 0
        unfold residueFunctionalL at hL_P0 ⊢
        rw [hsmul ρ]
        have : -((m : ℂ) * page3MellinJ ρ * (c * gradePolySymbol b ρ P0)) =
            c * (-((m : ℂ) * page3MellinJ ρ * gradePolySymbol b ρ P0)) := by ring
        rw [this, hL_P0, mul_zero]
      · change residueFunctionalL b m (zeroPartnerSharp ρ) (c • P0) = 0
        unfold residueFunctionalL at hLs_P0 ⊢
        rw [hsmul (zeroPartnerSharp ρ)]
        have : -((m : ℂ) * page3MellinJ (zeroPartnerSharp ρ) * (c * gradePolySymbol b (zeroPartnerSharp ρ) P0)) =
            c * (-((m : ℂ) * page3MellinJ (zeroPartnerSharp ρ) * gradePolySymbol b (zeroPartnerSharp ρ) P0)) := by ring
        rw [this, hLs_P0, mul_zero]
    have hrev_neg2 : gradePolyRev P0 (-2) = 1 := by
      unfold gradePolyRev
      simp [Finsupp.mapRange_apply, Finsupp.equivMapDomain_apply, hP0_2]
    have hnot_mem : gradePolyRev P0 ∉ ({Q : ℝ →₀ ℂ | ∃ c : ℂ, Q = c • P0}) := by
      rintro ⟨c, hc⟩
      have hval := congr_arg (fun F : ℝ →₀ ℂ => F (-2)) hc
      simp only [Finsupp.smul_apply, smul_eq_mul, hrev_neg2, hP0_neg2, mul_zero] at hval
      exact one_ne_zero hval
    refine ⟨hP0_ne, hV_sub, hnot_mem, ?_⟩
    intro hfalse
    have hmem : P0 ∈ ({Q : ℝ →₀ ℂ | ∃ c : ℂ, Q = c • P0}) := ⟨1, by simp⟩
    exact hnot_mem (hfalse _ hV_sub P0 hmem)
  · -- Erratum 7(c-i): exceptional prime `A(p) = 1` when `cos(t log p) = 0`.
    intro N p hp hNp
    dsimp only
    have hlogp : 0 < Real.log (p : ℝ) := Real.log_pos (by exact_mod_cast hp.one_lt)
    have ht_pos : 0 < (RiemannScope.tau / 4) / Real.log (p : ℝ) :=
      div_pos (by linarith [tau_pos]) hlogp
    have hcos : Real.cos (((RiemannScope.tau / 4) / Real.log (p : ℝ)) * Real.log (p : ℝ)) = 0 := by
      rw [div_mul_cancel₀ _ hlogp.ne']
      exact cos_tau_div_four_tc068_aux
    have hAp := sec3b_altered_euler_quotient_positivity_weighted_divisor_identity_and_An_pos_tc067.2.2.2.2.2.2
      N ((RiemannScope.tau / 4) / Real.log (p : ℝ)) p hp hNp
    rw [hcos, mul_zero, sub_zero] at hAp
    exact ⟨ht_pos, hcos, hAp⟩
  · -- Erratum 7(c-i): at-most-one prime uniqueness for fixed `t > 0`.
    intro t ht p₁ p₂ hp₁ hp₂ hc₁ hc₂
    rw [Real.cos_eq_zero_iff] at hc₁ hc₂
    obtain ⟨k₁, hk₁⟩ := hc₁
    obtain ⟨k₂, hk₂⟩ := hc₂
    have hlog₁ : 0 < Real.log (p₁ : ℝ) := Real.log_pos (by exact_mod_cast hp₁.one_lt)
    have hlog₂ : 0 < Real.log (p₂ : ℝ) := Real.log_pos (by exact_mod_cast hp₂.one_lt)
    have hq_pos : 0 < RiemannScope.tau / 4 := by linarith [tau_pos]
    have ht₁ : t * Real.log (p₁ : ℝ) = (2 * (k₁ : ℝ) + 1) * (RiemannScope.tau / 4) := by
      rw [hk₁]; unfold RiemannScope.tau; ring
    have ht₂ : t * Real.log (p₂ : ℝ) = (2 * (k₂ : ℝ) + 1) * (RiemannScope.tau / 4) := by
      rw [hk₂]; unfold RiemannScope.tau; ring
    have hm₁_pos : (0 : ℤ) < 2 * k₁ + 1 := by
      have : (0 : ℝ) < (2 * (k₁ : ℝ) + 1) := by nlinarith [mul_pos ht hlog₁]
      exact_mod_cast this
    have hm₂_pos : (0 : ℤ) < 2 * k₂ + 1 := by
      have : (0 : ℝ) < (2 * (k₂ : ℝ) + 1) := by nlinarith [mul_pos ht hlog₂]
      exact_mod_cast this
    set m₁ : ℕ := (2 * k₁ + 1).toNat
    set m₂ : ℕ := (2 * k₂ + 1).toNat
    have hm₁_eq : (m₁ : ℝ) = 2 * (k₁ : ℝ) + 1 := by
      have h : ((m₁ : ℕ) : ℤ) = 2 * k₁ + 1 := Int.toNat_of_nonneg hm₁_pos.le
      exact_mod_cast h
    have hm₂_eq : (m₂ : ℝ) = 2 * (k₂ : ℝ) + 1 := by
      have h : ((m₂ : ℕ) : ℤ) = 2 * k₂ + 1 := Int.toNat_of_nonneg hm₂_pos.le
      exact_mod_cast h
    rw [← hm₁_eq] at ht₁
    rw [← hm₂_eq] at ht₂
    have hcross : (m₂ : ℝ) * Real.log (p₁ : ℝ) = (m₁ : ℝ) * Real.log (p₂ : ℝ) := by
      apply mul_left_cancel₀ ht.ne'
      calc
        t * ((m₂ : ℝ) * Real.log (p₁ : ℝ)) = (m₂ : ℝ) * (t * Real.log (p₁ : ℝ)) := by ring
        _ = (m₂ : ℝ) * ((m₁ : ℝ) * (RiemannScope.tau / 4)) := by rw [ht₁]
        _ = (m₁ : ℝ) * ((m₂ : ℝ) * (RiemannScope.tau / 4)) := by ring
        _ = (m₁ : ℝ) * (t * Real.log (p₂ : ℝ)) := by rw [← ht₂]
        _ = t * ((m₁ : ℝ) * Real.log (p₂ : ℝ)) := by ring
    have hlog_pow : Real.log ((p₁ ^ m₂ : ℕ) : ℝ) = Real.log ((p₂ ^ m₁ : ℕ) : ℝ) := by
      rw [Nat.cast_pow, Nat.cast_pow, Real.log_pow, Real.log_pow]
      exact hcross
    have hpow_r : ((p₁ ^ m₂ : ℕ) : ℝ) = ((p₂ ^ m₁ : ℕ) : ℝ) := by
      have h1 : (0 : ℝ) < ((p₁ ^ m₂ : ℕ) : ℝ) := Nat.cast_pos.mpr (pow_pos hp₁.pos m₂)
      have h2 : (0 : ℝ) < ((p₂ ^ m₁ : ℕ) : ℝ) := Nat.cast_pos.mpr (pow_pos hp₂.pos m₁)
      have hexp := congr_arg Real.exp hlog_pow
      rwa [Real.exp_log h1, Real.exp_log h2] at hexp
    have hpow_nat : p₁ ^ m₂ = p₂ ^ m₁ := by exact_mod_cast hpow_r
    have hm₂_z : ((m₂ : ℕ) : ℤ) = 2 * k₂ + 1 := Int.toNat_of_nonneg hm₂_pos.le
    have hdvd : p₁ ∣ p₂ ^ m₁ := by
      rw [← hpow_nat]
      exact dvd_pow_self p₁ (by omega)
    exact (Nat.prime_dvd_prime_iff_eq hp₁ hp₂).mp (hp₁.dvd_of_dvd_pow hdvd)

end RiemannScope

end
