/-
RiemannScope.TrivialZeroArithmeticCompatibility
TASK-TC-066 (EPIC-TC-042 / SUBGATE-TC-043A):
Trivial-Zero Arithmetic Compatibility Transfer, Separate Grade Actions,
Prime-Power Sublattice Inclusion-Exclusion, Θ_1-Free Dual Reconstruction,
Reciprocal Compensation Control, Hilbert-Space Sampling Obstruction,
H_0^* Rational Downstream Reduction, and Grade-Structure Necessity Firewalls.

EPISTEMIC & SCOPE CLASSIFICATION:
1. CONCRETE_MATHLIB_ZETA_IN_LEAN:
   - Actual Mathlib `riemannZeta` complex `deriv` chain-rule scaling across all real grades `K`
     and all `w ≠ 1` (specialized to every trivial zero `-2 * (n + 1)`).
   - Actual Mathlib `riemannZeta` differentiated functional equation at every trivial zero
     `-2 * (n + 1)` proved directly from Mathlib's `riemannZeta_one_sub`,
     `differentiableAt_riemannZeta`, `Complex.differentiableAt_Gamma`, and
     `Complex.Gamma_nat_eq_factorial`, yielding the unconditional identity
       `normalizedTrivialZeroSlopeZeta (n + 1) K = riemannZeta (2 * (n + 1) + 1)`
     for every `n : ℕ` and every `K : ℝ` (upgrading TC-053's scalar placeholder).
2. CONCRETE_ANALYTIC_IN_LEAN:
   - Actual `deriv` log-derivative transformation rules for `P_K` and `G_J`, semidirect
     commutation law `P_K (G_J F) = G_{J / a_K} (P_K F)`, and finite signed-measure /
     continuous-density `intervalIntegral` binomial moment identity `M_m(q)`.
   - Actual `intervalIntegral` evaluations for the pole-correction logarithm
     `∫_0^(1/2) (1 / (j + 1 + b)) db = log((2j + 3)/(2j + 2))` and the Beta moment
     `∫_0^1 (1 - u)^m * sqrt u du = 2^(m+1) * m! / ∏_{k=0}^m (2k + 3)`.
   - Concrete `Matrix (Fin 2) (Fin 2) ℂ` reciprocal-pair invariance `V_Kᴴ * M * V_K = M`
     for all `K, δ, γ : ℝ` (including `δ ≠ 0`), indefinite Hermitian signature, direct-mode
     Hermitian eigenvector rigidity, and `Summable` `tsum` nonnegative-defect rigidity.
   - Exact double Abel summation (two-difference alternating sum) identity, all-`h` seed
     Taylor polynomial identity `h^2 (2h + 1)^2 / 4` (giving `-27/32`, `375/128`, `-9261/4096`,
     `6885/8192` at `h = 1, 2, 3, 4`), critical-line Dirichlet-eta prefactor nonvanishing
     `1 - 2^(1/2 + i*ξ) ≠ 0`, and continuous dense-support annihilator theorem.
   - Exact rational transformation `512 (c_0, ..., c_6)` of TC-042's closed-form `h_0` to
     `H_0^*(v) = v^(-5/4) h_0(v^(-1/2))`, exact zero integral `∫_0^R H_0^*(v) dv → 0` as
     `R → ∞`, exact rational finite-endpoint coefficients `-c_i / (3/2 + i)` and `X^(5/2)`
     endpoint formula, Pochhammer re-expansion identity, and circularity convergence-abscissa
     threshold `1 / 2 < x`.
3. UNCONDITIONAL_FINITE_ARITHMETIC & CONDITIONAL_IMPLICATION:
   - Exact single-prime, two-prime, and general finite prime-set dual-lattice inclusion-exclusion
     identities, finite divisor-sum rearrangement via `ArithmeticFunction.vonMangoldt_sum`,
     exact finite Möbius inversion, and exact `Θ_1`-free finite dual-lattice reconstruction
     `∑_{n=2}^N Λ(n) f(n) = -∑_{q=2}^N μ(q) (log q) ∑_{r=1}^{⌊N/q⌋} f(q r)` via
     `ArithmeticFunction.sum_moebius_mul_log_eq`.
   - Grade-0 base-change pullback (`b^K = tau^(K * log b / log tau)`), large-prime sign-flip
     altered-arithmetic control (`largePrimeFlipSeq`), and conditional transcendence-separation
     firewall showing that base separation alone supplies no implication from `H` without an
     explicit bridge.
4. ANALYTIC ARGUMENTS OUTSIDE LEAN (NOT formalized in this module):
   - Infinite prime-power Euler-product / Mellin series interchanges for `d_m` and `D_m`,
     Poisson summation and Bessel-`K` closed form for `F_τ f`, infinite Weil explicit formula,
     full Hilbert-space Bochner-Fourier distributional derivation of `η(1/2 - iξ) V̂(ξ) = 0`,
     Stirling asymptotics for `(w)_m / m!`, Lindemann / Schanuel transcendence theorems,
     and the open closure obligation `SUBGATE-TC-043A` (`rh_proved = false`).

Uses canonical circle constant `RiemannScope.tau` exclusively; zero unfinished proofs;
zero custom axioms (`#print axioms` subset of `[propext, Classical.choice, Quot.sound]`).
-/

import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.NumberTheory.ArithmeticFunction
import Mathlib.NumberTheory.VonMangoldt
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Integrals
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic
import RiemannScope.TrivialZero
import RiemannScope.CanonicalThetaCorrelationBound

open scoped ArithmeticFunction BigOperators Matrix Nat
open MeasureTheory intervalIntegral

noncomputable section

namespace RiemannScope

/-! ### Core Definitions (`TASK-TC-066`) -/

/-- Complex grade scale `a_K = (tau ^ K : ℂ)` for real grade `K : ℝ`. -/
def gradeScaleC (K : ℝ) : ℂ :=
  ((gradeScale K : ℝ) : ℂ)

/-- Power-type grade action `(P_K F)(z) := F(z / a_K)` on Dirichlet / complex functions. -/
def powerGradeAction (K : ℝ) (F : ℂ → ℂ) (z : ℂ) : ℂ :=
  F (z / gradeScaleC K)

/-- Dilation-shift grade action `(G_J F)(z) := a_J ^ (-z) * F(z)` on Dirichlet / complex functions. -/
def shiftGradeAction (J : ℝ) (F : ℂ → ℂ) (z : ℂ) : ℂ :=
  (gradeScaleC J) ^ (-z) * F z

/-- Negative logarithmic derivative `L(F)(z) := -deriv F z / F z`. -/
def negLogDeriv (F : ℂ → ℂ) (z : ℂ) : ℂ :=
  -(deriv F z) / F z

/-- Finite signed-measure binomial moment `M_m(q) := ∑_{i ∈ S} w_i * (1 - q * u_i)^m`. -/
def finiteSignedBinomialMoment {ι : Type*} (S : Finset ι) (w u : ι → ℝ) (q : ℝ) (m : ℕ) : ℝ :=
  ∑ i ∈ S, w i * (1 - q * u i) ^ m

/-- Normalized trivial-zero slope functional on Mathlib's actual `riemannZeta`:
    `S_h(K) := (2 * (-1)^h * tau^(2*h) / (2*h)!) * a_K * deriv (P_K riemannZeta) (-2*h * a_K)`. -/
def normalizedTrivialZeroSlopeZeta (h : ℕ) (K : ℝ) : ℂ :=
  (((2 : ℂ) * (-1 : ℂ) ^ h * (RiemannScope.tau : ℂ) ^ (2 * h)) / ((Nat.factorial (2 * h) : ℕ) : ℂ)) *
    gradeScaleC K * deriv (powerGradeAction K riemannZeta) (-2 * (h : ℂ) * gradeScaleC K)

/-- Finite binomial forward-difference transform `d_m = ∑_{j=0}^m (-1)^j C(m, j) L_j`. -/
def forwardBinomialDiff (L : ℕ → ℝ) (m : ℕ) : ℝ :=
  ∑ j ∈ Finset.range (m + 1), (-1 : ℝ) ^ j * (Nat.choose m j : ℝ) * L j

/-- Pole-correction density `r(u) = (1 - sqrt u) / (-log u)` on `(0, 1)`. -/
def poleCorrectionDensityR (u : ℝ) : ℝ :=
  (1 - Real.sqrt u) / (-Real.log u)

/-- Single-prime sublattice difference `R_(p,k) = Θ_(p^k) - p^(-1) Θ_(p^(k-1))`. -/
def singlePrimeSublatticeDiff (T : ℕ → ℂ) (p k : ℕ) : ℂ :=
  T (p ^ k) - (p : ℂ)⁻¹ * T (p ^ (k - 1))

/-- Two-prime common-refinement inclusion-exclusion functional
    `R_(p,k; q,l) = Θ_(p^k q^l) - p^(-1) Θ_(p^(k-1) q^l) - q^(-1) Θ_(p^k q^(l-1)) + (p q)^(-1) Θ_(p^(k-1) q^(l-1))`. -/
def twoPrimeCommonRefinement (T : ℕ → ℂ) (p k q l : ℕ) : ℂ :=
  T (p ^ k * q ^ l) -
    (p : ℂ)⁻¹ * T (p ^ (k - 1) * q ^ l) -
    (q : ℂ)⁻¹ * T (p ^ k * q ^ (l - 1)) +
    ((p * q : ℕ) : ℂ)⁻¹ * T (p ^ (k - 1) * q ^ (l - 1))

/-- TC-050 §3 reflected-pair diagonal grade-shift matrix
    `V_K = exp(i K γ log tau) * diag(tau^(K δ), tau^(-K δ))`. -/
def reflectedPairShiftMatrix (K δ γ : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=
  Complex.exp (Complex.I * ((K * γ * Real.log RiemannScope.tau : ℝ) : ℂ)) •
    Matrix.diagonal ![((RiemannScope.tau ^ (K * δ) : ℝ) : ℂ),
                      ((RiemannScope.tau ^ (-(K * δ)) : ℝ) : ℂ)]

/-- Off-diagonal reflected-pair swap Hermitian matrix `M = ![![0, 1], ![1, 0]]`. -/
def reflectedSwapMatrix : Matrix (Fin 2) (Fin 2) ℂ :=
  ![![0, 1], ![1, 0]]

/-- Nonnegative reflected-pair grade radial defect `tau^(K δ) + tau^(-K δ) - 2`. -/
def gradeRadialDefect (K δ : ℝ) : ℝ :=
  RiemannScope.tau ^ (K * δ) + RiemannScope.tau ^ (-(K * δ)) - 2

/-- First forward difference `Δ g(k) := g(k) - g(k + 1)`. -/
def fwdDiff1 {E : Type*} [AddCommGroup E] (g : ℕ → E) (k : ℕ) : E :=
  g k - g (k + 1)

/-- Second forward difference `Δ^2 g(k) := g(k) - 2 • g(k + 1) + g(k + 2)`. -/
def fwdDiff2 {E : Type*} [AddCommGroup E] (g : ℕ → E) (k : ℕ) : E :=
  g k - (2 : ℤ) • g (k + 1) + g (k + 2)

/-- Exact rational scaled coefficients `512 * (c_0, ..., c_6)` for `H_0^*(v) = v^(-5/4) h_0(v^(-1/2))`. -/
def h0StarScaledCoeffs (i : Fin 7) : ℚ :=
  match i.1 with
  | 0 => -648
  | 1 => 58380
  | 2 => -765240
  | 3 => 3440745
  | 4 => -6787935
  | 5 => 6081075
  | _ => -2027025

/-- Exact rational finite-endpoint coefficients `-c_i / (3/2 + i)` (`i : Fin 7`). -/
def h0StarEndpointCoeffs (i : Fin 7) : ℚ :=
  match i.1 with
  | 0 => 27 / 32
  | 1 => -2919 / 64
  | 2 => 13665 / 32
  | 3 => -382305 / 256
  | 4 => 617085 / 256
  | 5 => -467775 / 256
  | _ => 135135 / 256

/-- Exact real coefficient `c_i = h0StarScaledCoeffs i / 512` (`i : Fin 7`). -/
def h0StarCoeff (i : Fin 7) : ℝ :=
  ((h0StarScaledCoeffs i : ℚ) : ℝ) / 512

/-- Exact rational-power kernel `H_0^*(v) := ∑_{i=0}^6 c_i (1 + v)^(-5/2 - i)`. -/
def h0StarKernel (v : ℝ) : ℝ :=
  ∑ i : Fin 7, h0StarCoeff i * (1 + v) ^ (-(5 / 2 : ℝ) - (i.1 : ℝ))

/-- TC-042 closed-form multiplicative autocorrelation `h_0(α)` for `α > 0`. -/
def tc042AutocorrelationH0 (α : ℝ) : ℝ :=
  autocorrelationSymmetricNumerator ((α + α⁻¹) ^ 2) / (512 * (α + α⁻¹) ^ (17 / 2 : ℝ))

/-- Rising Pochhammer rational term `((b)_m) / m!` defined recursively for real `b` and `m : ℕ`. -/
def pochhammerOverFact (b : ℝ) : ℕ → ℝ
  | 0 => 1
  | m + 1 => ((b + (m : ℝ)) / ((m + 1 : ℕ) : ℝ)) * pochhammerOverFact b m

/-- Altered large-prime sign-flip multiplier beyond cutoff `P0`:
    `∏_{p ∈ n.primeFactors, P0 < p} (-1)^(n.factorization p)` for `n ≥ 1` (and `0` at `n = 0`).
    Agrees identically with `1` on all `1 ≤ n ≤ P0`, is completely multiplicative on `ℕ_{≥ 1}`,
    and flips sign at every prime `p > P0`. -/
def largePrimeFlipSeq (P0 n : ℕ) : ℤ :=
  if n = 0 then 0
  else (-1 : ℤ) ^ (∑ p ∈ n.primeFactors.filter (fun p => P0 < p), n.factorization p)

/-! ### Private Auxiliary Lemmas -/

private theorem tau_gt_one_tc066_aux : (1 : ℝ) < RiemannScope.tau := by
  have hcos : Real.cos (RiemannScope.tau / 4) = 0 := by
    unfold RiemannScope.tau
    have h4 : ∀ x : ℝ, 2 * x / 4 = x / 2 := fun x => by ring
    rw [h4]
    exact Real.cos_pi_div_two
  have hle : (0 : ℝ) ≤ RiemannScope.tau / 4 := by linarith [tau_pos]
  have hftc :
      (∫ x in (0 : ℝ)..(RiemannScope.tau / 4), Real.sin x) = 1 := by
    have h1 := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := fun x => -Real.cos x) (f' := Real.sin)
      (fun x _ => by simpa using (Real.hasDerivAt_cos x).neg)
      (Real.continuous_sin.intervalIntegrable 0 (RiemannScope.tau / 4))
    dsimp only at h1
    rw [hcos, Real.cos_zero] at h1
    linarith
  have hmono :
      (∫ x in (0 : ℝ)..(RiemannScope.tau / 4), Real.sin x) ≤
        ∫ _x in (0 : ℝ)..(RiemannScope.tau / 4), (1 : ℝ) :=
    intervalIntegral.integral_mono_on hle
      (Real.continuous_sin.intervalIntegrable 0 (RiemannScope.tau / 4))
      (continuous_const.intervalIntegrable 0 (RiemannScope.tau / 4))
      (fun x _ => Real.sin_le_one x)
  rw [hftc, intervalIntegral.integral_const, sub_zero, smul_eq_mul, mul_one] at hmono
  linarith

private theorem gradeScale_pos_tc066_aux (K : ℝ) : 0 < gradeScale K :=
  Real.rpow_pos_of_pos tau_pos K

private theorem gradeScaleC_ne_zero_tc066_aux (K : ℝ) : gradeScaleC K ≠ 0 := by
  unfold gradeScaleC
  exact Complex.ofReal_ne_zero.mpr (ne_of_gt (gradeScale_pos_tc066_aux K))

private theorem tauC_ne_zero_tc066_aux : (RiemannScope.tau : ℂ) ≠ 0 :=
  Complex.ofReal_ne_zero.mpr (ne_of_gt tau_pos)

private theorem ofReal_rpow_cpow_eq_exp_tc066_aux (J : ℝ) (z : ℂ) :
    (gradeScaleC J) ^ z =
      Complex.exp ((J : ℂ) * z * (Real.log RiemannScope.tau : ℂ)) := by
  have hpos : 0 < gradeScale J := gradeScale_pos_tc066_aux J
  have hne : gradeScaleC J ≠ 0 := gradeScaleC_ne_zero_tc066_aux J
  rw [Complex.cpow_def_of_ne_zero hne]
  unfold gradeScaleC
  rw [← Complex.ofReal_log (le_of_lt hpos)]
  dsimp [gradeScale]
  rw [Real.log_rpow tau_pos]
  push_cast
  ring_nf

private theorem tauC_cpow_eq_exp_tc066_aux (w : ℂ) :
    (RiemannScope.tau : ℂ) ^ w = Complex.exp (w * (Real.log RiemannScope.tau : ℂ)) := by
  rw [Complex.cpow_def_of_ne_zero tauC_ne_zero_tc066_aux,
    ← Complex.ofReal_log (le_of_lt tau_pos), mul_comm]

private theorem hasDerivAt_powerGradeAction_tc066_aux (K : ℝ) (F : ℂ → ℂ) (z : ℂ)
    (hF : DifferentiableAt ℂ F (z / gradeScaleC K)) :
    HasDerivAt (powerGradeAction K F) (deriv F (z / gradeScaleC K) / gradeScaleC K) z := by
  have hlin : HasDerivAt (fun w : ℂ => w / gradeScaleC K) (1 / gradeScaleC K) z :=
    (hasDerivAt_id z).div_const (gradeScaleC K)
  have hcomp := hF.hasDerivAt.comp z hlin
  simpa [powerGradeAction, Function.comp, mul_one_div] using hcomp

private theorem hasDerivAt_shiftGradeAction_tc066_aux (J : ℝ) (F : ℂ → ℂ) (z : ℂ)
    (hF : DifferentiableAt ℂ F z) :
    HasDerivAt (shiftGradeAction J F)
      ((-(J : ℂ) * (Real.log RiemannScope.tau : ℂ) * (gradeScaleC J) ^ (-z)) * F z +
        (gradeScaleC J) ^ (-z) * deriv F z) z := by
  have h_eq :
      shiftGradeAction J F =
        fun w : ℂ => Complex.exp ((-(J : ℂ) * (Real.log RiemannScope.tau : ℂ)) * w) * F w := by
    ext w
    unfold shiftGradeAction
    rw [ofReal_rpow_cpow_eq_exp_tc066_aux]
    congr 2
    ring
  rw [h_eq]
  have h_arg :
      HasDerivAt (fun w : ℂ => (-(J : ℂ) * (Real.log RiemannScope.tau : ℂ)) * w)
        (-(J : ℂ) * (Real.log RiemannScope.tau : ℂ)) z := by
    simpa using (hasDerivAt_id z).const_mul (-(J : ℂ) * (Real.log RiemannScope.tau : ℂ))
  have h_exp :
      HasDerivAt (fun w : ℂ => Complex.exp ((-(J : ℂ) * (Real.log RiemannScope.tau : ℂ)) * w))
        (Complex.exp ((-(J : ℂ) * (Real.log RiemannScope.tau : ℂ)) * z) *
          (-(J : ℂ) * (Real.log RiemannScope.tau : ℂ))) z :=
    h_arg.cexp
  have h_mul := h_exp.mul hF.hasDerivAt
  have h_cpow :
      Complex.exp ((-(J : ℂ) * (Real.log RiemannScope.tau : ℂ)) * z) = (gradeScaleC J) ^ (-z) := by
    rw [ofReal_rpow_cpow_eq_exp_tc066_aux]
    congr 1
    ring
  rw [h_cpow] at h_mul
  convert h_mul using 1
  ring

private theorem riemannZeta_one_sub_tau_tc066_aux {s : ℂ} (hs : ∀ n : ℕ, s ≠ -n) (hs' : s ≠ 1) :
    riemannZeta (1 - s) =
      2 * (RiemannScope.tau : ℂ) ^ (-s) * Complex.Gamma s *
        Complex.cos ((RiemannScope.tau : ℂ) / 2 * s / 2) * riemannZeta s := by
  have hfe := riemannZeta_one_sub hs hs'
  unfold RiemannScope.tau
  push_cast
  rw [hfe]
  congr 3
  ring

private theorem cos_odd_half_tau_eq_zero_tc066_aux (h : ℕ) :
    Complex.cos ((RiemannScope.tau : ℂ) / 2 * (2 * (h : ℂ) + 1) / 2) = 0 := by
  have h_arg :
      (RiemannScope.tau : ℂ) / 2 * (2 * (h : ℂ) + 1) / 2 =
        ((((RiemannScope.tau / 2) / 2 + (h : ℝ) * (RiemannScope.tau / 2)) : ℝ) : ℂ) := by
    push_cast
    ring
  rw [h_arg, ← Complex.ofReal_cos]
  have h_real : Real.cos ((RiemannScope.tau / 2) / 2 + (h : ℝ) * (RiemannScope.tau / 2)) = 0 := by
    unfold RiemannScope.tau
    simpa [mul_div_cancel_left₀ _ (two_ne_zero : (2 : ℝ) ≠ 0)] using
      (by rw [Real.cos_add_nat_mul_pi, Real.cos_pi_div_two, mul_zero] :
        Real.cos (_ / 2 + (h : ℝ) * _) = 0)
  rw [h_real, Complex.ofReal_zero]

private theorem sin_odd_half_tau_eq_neg_one_pow_tc066_aux (h : ℕ) :
    Complex.sin ((RiemannScope.tau : ℂ) / 2 * (2 * (h : ℂ) + 1) / 2) = (-1 : ℂ) ^ h := by
  have h_arg :
      (RiemannScope.tau : ℂ) / 2 * (2 * (h : ℂ) + 1) / 2 =
        ((((RiemannScope.tau / 2) / 2 + (h : ℝ) * (RiemannScope.tau / 2)) : ℝ) : ℂ) := by
    push_cast
    ring
  rw [h_arg, ← Complex.ofReal_sin]
  have h_real :
      Real.sin ((RiemannScope.tau / 2) / 2 + (h : ℝ) * (RiemannScope.tau / 2)) = (-1 : ℝ) ^ h := by
    unfold RiemannScope.tau
    simpa [mul_div_cancel_left₀ _ (two_ne_zero : (2 : ℝ) ≠ 0)] using
      (by rw [Real.sin_add_nat_mul_pi, Real.sin_pi_div_two, mul_one] :
        Real.sin (_ / 2 + (h : ℝ) * _) = (-1 : ℝ) ^ h)
  rw [h_real]
  push_cast
  rfl

private theorem deriv_riemannZeta_neg_two_mul_succ_tc066_aux (n : ℕ) :
    deriv riemannZeta (-2 * ((n + 1 : ℕ) : ℂ)) =
      ((-1 : ℂ) ^ (n + 1) * ((Nat.factorial (2 * (n + 1)) : ℕ) : ℂ) /
        (2 * (RiemannScope.tau : ℂ) ^ (2 * (n + 1)))) *
        riemannZeta (2 * ((n + 1 : ℕ) : ℂ) + 1) := by
  let h : ℕ := n + 1
  let s0 : ℂ := 2 * (h : ℂ) + 1
  have hs0_re : 1 < s0.re := by
    dsimp [s0, h]
    simp
    linarith [Nat.cast_nonneg (α := ℝ) n]
  have h_open : IsOpen {s : ℂ | 1 < s.re} := isOpen_lt continuous_const Complex.continuous_re
  have h_nhds : {s : ℂ | 1 < s.re} ∈ nhds s0 := h_open.mem_nhds hs0_re
  let A : ℂ → ℂ := fun s =>
    2 * (RiemannScope.tau : ℂ) ^ (-s) * Complex.Gamma s * riemannZeta s
  let B : ℂ → ℂ := fun s => Complex.cos ((RiemannScope.tau : ℂ) / 2 * s / 2)
  have h_fe_ev : (fun s => riemannZeta (1 - s)) =ᶠ[nhds s0] (fun s => A s * B s) := by
    filter_upwards [h_nhds] with s hs
    have hs_ne_neg : ∀ k : ℕ, s ≠ -(k : ℂ) := by
      intro k hk
      have hre := congr_arg Complex.re hk
      simp at hre
      linarith [Nat.cast_nonneg (α := ℝ) k]
    have hs_ne_one : s ≠ 1 := by
      intro h1
      have hre := congr_arg Complex.re h1
      simp at hre
      linarith
    have hfe := riemannZeta_one_sub_tau_tc066_aux hs_ne_neg hs_ne_one
    dsimp [A, B]
    rw [hfe]
    ring
  have h_one_sub : 1 - s0 = -2 * (h : ℂ) := by
    dsimp [s0]
    ring
  have h_lhs_deriv :
      HasDerivAt (fun s => riemannZeta (1 - s)) (-deriv riemannZeta (-2 * (h : ℂ))) s0 := by
    have h_ne1 : -2 * (h : ℂ) ≠ 1 := by
      intro h_eq
      have hre := congr_arg Complex.re h_eq
      simp [h] at hre
      linarith [Nat.cast_nonneg (α := ℝ) n]
    have h_z : DifferentiableAt ℂ riemannZeta (1 - s0) := by
      rw [h_one_sub]
      exact differentiableAt_riemannZeta h_ne1
    have h_sub : HasDerivAt (fun s : ℂ => 1 - s) (-1 : ℂ) s0 := by
      simpa using (hasDerivAt_const s0 (1 : ℂ)).sub (hasDerivAt_id s0)
    have h_comp := h_z.hasDerivAt.comp s0 h_sub
    rw [h_one_sub] at h_comp
    simpa [Function.comp] using h_comp
  have hA_diff : DifferentiableAt ℂ A s0 := by
    have h_cpow_eq :
        (fun s : ℂ => (RiemannScope.tau : ℂ) ^ (-s)) =
          fun s : ℂ => Complex.exp (-(Real.log RiemannScope.tau : ℂ) * s) := by
      ext s
      rw [tauC_cpow_eq_exp_tc066_aux]
      congr 1
      ring
    have h1 : DifferentiableAt ℂ (fun s : ℂ => (RiemannScope.tau : ℂ) ^ (-s)) s0 := by
      rw [h_cpow_eq]
      exact ((differentiableAt_id.const_mul (-(Real.log RiemannScope.tau : ℂ))).cexp)
    have h2 : DifferentiableAt ℂ Complex.Gamma s0 := by
      apply Complex.differentiableAt_Gamma
      intro m hm
      have hre := congr_arg Complex.re hm
      simp at hre
      linarith [Nat.cast_nonneg (α := ℝ) m]
    have h3 : DifferentiableAt ℂ riemannZeta s0 := by
      apply differentiableAt_riemannZeta
      intro h1
      have hre := congr_arg Complex.re h1
      simp at hre
      linarith
    exact (((differentiableAt_const (2 : ℂ)).mul h1).mul h2).mul h3
  have hB_val : B s0 = 0 := cos_odd_half_tau_eq_zero_tc066_aux h
  have hB_deriv :
      HasDerivAt B (-((RiemannScope.tau : ℂ) / 4) * (-1 : ℂ) ^ h) s0 := by
    have h_lin :
        HasDerivAt (fun s : ℂ => (RiemannScope.tau : ℂ) / 2 * s / 2)
          ((RiemannScope.tau : ℂ) / 4) s0 := by
      have h1 := ((hasDerivAt_id s0).const_mul ((RiemannScope.tau : ℂ) / 2)).div_const (2 : ℂ)
      convert h1 using 1
      ring
    have h_cos := h_lin.ccos
    dsimp [B]
    rw [sin_odd_half_tau_eq_neg_one_pow_tc066_aux h] at h_cos
    convert h_cos using 1
    ring
  have h_rhs_deriv :
      HasDerivAt (fun s => A s * B s)
        (A s0 * (-((RiemannScope.tau : ℂ) / 4) * (-1 : ℂ) ^ h)) s0 := by
    have h_prod := hA_diff.hasDerivAt.mul hB_deriv
    rw [hB_val, mul_zero, zero_add] at h_prod
    exact h_prod
  have h_rhs_lhs := h_rhs_deriv.congr_of_eventuallyEq h_fe_ev
  have h_eq := h_lhs_deriv.unique h_rhs_lhs
  have h_gam : Complex.Gamma s0 = ((Nat.factorial (2 * h) : ℕ) : ℂ) := by
    dsimp [s0]
    have h_cast : 2 * (h : ℂ) + 1 = (((2 * h : ℕ) : ℂ) + 1) := by push_cast; rfl
    rw [h_cast, Complex.Gamma_nat_eq_factorial]
  have h_cpow_s0 :
      (RiemannScope.tau : ℂ) ^ (-s0) = ((RiemannScope.tau : ℂ) ^ (2 * h + 1))⁻¹ := by
    dsimp [s0]
    have h_nat : (2 * (h : ℂ) + 1) = (((2 * h + 1 : ℕ) : ℂ)) := by push_cast; rfl
    rw [h_nat, Complex.cpow_neg, Complex.cpow_natCast]
  have htau_pow_ne : (RiemannScope.tau : ℂ) ^ (2 * h) ≠ 0 :=
    pow_ne_zero (2 * h) tauC_ne_zero_tc066_aux
  have h_neg :
      -deriv riemannZeta (-2 * (h : ℂ)) =
        -((-1 : ℂ) ^ h * ((Nat.factorial (2 * h) : ℕ) : ℂ) /
          (2 * (RiemannScope.tau : ℂ) ^ (2 * h)) * riemannZeta s0) := by
    rw [h_eq]
    dsimp [A]
    rw [h_gam, h_cpow_s0, pow_succ]
    field_simp [tauC_ne_zero_tc066_aux, htau_pow_ne]
    ring
  have h_final :
      deriv riemannZeta (-2 * (h : ℂ)) =
        ((-1 : ℂ) ^ h * ((Nat.factorial (2 * h) : ℕ) : ℂ) /
          (2 * (RiemannScope.tau : ℂ) ^ (2 * h))) * riemannZeta s0 :=
    neg_inj.mp h_neg
  simpa [h, s0] using h_final

private theorem beta_three_halves_integral_tc066_aux (m : ℕ) :
    (∫ u in (0 : ℝ)..1, (1 - u) ^ m * Real.sqrt u) =
      (2 : ℝ) ^ (m + 1) * (Nat.factorial m : ℝ) /
        (∏ k ∈ Finset.range (m + 1), (2 * (k : ℝ) + 3)) := by
  induction m with
  | zero =>
    have h_eq : (fun u : ℝ => (1 - u) ^ 0 * Real.sqrt u) = fun u : ℝ => u ^ (1 / 2 : ℝ) := by
      ext u
      rw [pow_zero, one_mul, Real.sqrt_eq_rpow]
    rw [h_eq, integral_rpow (Or.inl (by norm_num))]
    norm_num
  | succ m ihm =>
    have h_cont_f : ∀ k : ℕ, ContinuousOn (fun u : ℝ => (1 - u) ^ k * Real.sqrt u) (Set.uIcc 0 1) := by
      intro k
      exact ((continuousOn_const.sub continuousOn_id).pow k).mul Real.continuous_sqrt.continuousOn
    have h_u_step :
        ∀ u ∈ Set.uIcc (0 : ℝ) 1,
          HasDerivAt (fun x : ℝ => (1 - x) ^ (m + 1) * x ^ (3 / 2 : ℝ))
            (-((m + 1 : ℕ) : ℝ) * (1 - u) ^ m * (u * Real.sqrt u) +
              (3 / 2 : ℝ) * (1 - u) ^ (m + 1) * Real.sqrt u) u := by
      intro u hu
      rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1), Set.mem_Icc] at hu
      have h1 : HasDerivAt (fun x : ℝ => (1 - x) ^ (m + 1))
          (-((m + 1 : ℕ) : ℝ) * (1 - u) ^ m) u := by
        have hsub : HasDerivAt (fun x : ℝ => 1 - x) (-1 : ℝ) u := by
          simpa using (hasDerivAt_const u (1 : ℝ)).sub (hasDerivAt_id u)
        convert hsub.pow (m + 1) using 1
        push_cast
        ring
      have h2 : HasDerivAt (fun x : ℝ => x ^ (3 / 2 : ℝ)) ((3 / 2 : ℝ) * Real.sqrt u) u := by
        have hr : HasDerivAt (fun x : ℝ => x ^ (3 / 2 : ℝ)) ((3 / 2 : ℝ) * u ^ ((3 / 2 : ℝ) - 1)) u :=
          Real.hasDerivAt_rpow_const (Or.inr (by norm_num : (1 : ℝ) ≤ 3 / 2))
        have hsub_eq : ((3 / 2 : ℝ) - 1) = (1 / 2 : ℝ) := by norm_num
        rw [hsub_eq, ← Real.sqrt_eq_rpow] at hr
        exact hr
      have hmul := h1.mul h2
      have h_u32 : u ^ (3 / 2 : ℝ) = u * Real.sqrt u := by
        rcases eq_or_lt_of_le hu.1 with rfl | hpos
        · norm_num
        · rw [Real.sqrt_eq_rpow, ← Real.rpow_one_add' (le_of_lt hpos) (by norm_num)]
          norm_num
      rw [h_u32] at hmul
      convert hmul using 1
      ring
    have h_int_deriv :
        IntervalIntegrable
          (fun u : ℝ => -((m + 1 : ℕ) : ℝ) * (1 - u) ^ m * (u * Real.sqrt u) +
            (3 / 2 : ℝ) * (1 - u) ^ (m + 1) * Real.sqrt u) volume 0 1 := by
      have hc1 : ContinuousOn (fun u : ℝ => -((m + 1 : ℕ) : ℝ) * (1 - u) ^ m * (u * Real.sqrt u))
          (Set.uIcc 0 1) :=
        ((continuousOn_const.mul ((continuousOn_const.sub continuousOn_id).pow m)).mul
          (continuousOn_id.mul Real.continuous_sqrt.continuousOn))
      have hc2 : ContinuousOn (fun u : ℝ => (3 / 2 : ℝ) * (1 - u) ^ (m + 1) * Real.sqrt u)
          (Set.uIcc 0 1) :=
        (continuousOn_const.mul ((continuousOn_const.sub continuousOn_id).pow (m + 1))).mul
          Real.continuous_sqrt.continuousOn
      exact (hc1.add hc2).intervalIntegrable
    have h_ftc := intervalIntegral.integral_eq_sub_of_hasDerivAt h_u_step h_int_deriv
    have h_zero_rhs :
        ((1 - (1 : ℝ)) ^ (m + 1) * (1 : ℝ) ^ (3 / 2 : ℝ)) -
          ((1 - (0 : ℝ)) ^ (m + 1) * (0 : ℝ) ^ (3 / 2 : ℝ)) = 0 := by
      norm_num
    rw [h_zero_rhs] at h_ftc
    have h_alg :
        (fun u : ℝ => -((m + 1 : ℕ) : ℝ) * (1 - u) ^ m * (u * Real.sqrt u) +
          (3 / 2 : ℝ) * (1 - u) ^ (m + 1) * Real.sqrt u) =
        fun u : ℝ =>
          (((m + 1 : ℕ) : ℝ) + 3 / 2) * ((1 - u) ^ (m + 1) * Real.sqrt u) -
            ((m + 1 : ℕ) : ℝ) * ((1 - u) ^ m * Real.sqrt u) := by
      ext u
      ring
    rw [h_alg, intervalIntegral.integral_sub
        ((continuousOn_const.mul (h_cont_f (m + 1))).intervalIntegrable)
        ((continuousOn_const.mul (h_cont_f m)).intervalIntegrable),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul] at h_ftc
    have h_step_rec :
        (∫ u in (0 : ℝ)..1, (1 - u) ^ (m + 1) * Real.sqrt u) =
          (2 * ((m + 1 : ℕ) : ℝ) / (2 * ((m + 1 : ℕ) : ℝ) + 3)) *
            (∫ u in (0 : ℝ)..1, (1 - u) ^ m * Real.sqrt u) := by
      have hden_ne : (2 * ((m + 1 : ℕ) : ℝ) + 3) ≠ 0 := by positivity
      rw [div_mul_eq_mul_div, eq_div_iff hden_ne]
      linarith [h_ftc]
    rw [h_step_rec, ihm]
    have h_prod_succ :
        (∏ k ∈ Finset.range (m + 1 + 1), (2 * (k : ℝ) + 3)) =
          (∏ k ∈ Finset.range (m + 1), (2 * (k : ℝ) + 3)) * (2 * ((m + 1 : ℕ) : ℝ) + 3) :=
      Finset.prod_range_succ (fun k => 2 * (k : ℝ) + 3) (m + 1)
    rw [h_prod_succ, Nat.factorial_succ]
    have hprod_ne : (∏ k ∈ Finset.range (m + 1), (2 * (k : ℝ) + 3)) ≠ 0 :=
      Finset.prod_ne_zero_iff.mpr (fun k _ => by positivity)
    have hlast_ne : (2 * ((m + 1 : ℕ) : ℝ) + 3) ≠ 0 := by positivity
    push_cast
    rw [pow_succ]
    field_simp [hprod_ne, hlast_ne]
    ring

private theorem single_abel_alternating_tc066_aux (g : ℕ → ℂ) :
    ∀ N : ℕ, 1 ≤ N →
      2 * (∑ k ∈ Finset.range N, (-1 : ℂ) ^ k * g k) =
        g 0 + (-1 : ℂ) ^ (N - 1) * g (N - 1) +
          ∑ k ∈ Finset.range (N - 1), (-1 : ℂ) ^ k * fwdDiff1 g k := by
  intro N hN
  induction N with
  | zero => omega
  | succ m ihm =>
    cases m with
    | zero =>
      simp [fwdDiff1]
      ring
    | succ r =>
      have hm1 : 1 ≤ r + 1 := by omega
      have ih := ihm hm1
      have hsub1 : r + 1 + 1 - 1 = r + 1 := by omega
      have hsub0 : r + 1 - 1 = r := by omega
      rw [hsub0] at ih
      rw [hsub1]
      nth_rw 1 [Finset.sum_range_succ]
      rw [mul_add, ih, Finset.sum_range_succ]
      unfold fwdDiff1
      rw [pow_succ]
      ring

private theorem double_abel_alternating_tc066_aux (g : ℕ → ℂ) (N : ℕ) (hN : 2 ≤ N) :
    4 * (∑ k ∈ Finset.range N, (-1 : ℂ) ^ k * g k) =
      2 * g 0 + 2 * (-1 : ℂ) ^ (N - 1) * g (N - 1) +
        fwdDiff1 g 0 + (-1 : ℂ) ^ (N - 2) * fwdDiff1 g (N - 2) +
        ∑ k ∈ Finset.range (N - 2), (-1 : ℂ) ^ k * fwdDiff2 g k := by
  have h1 := single_abel_alternating_tc066_aux g N (by omega)
  have h2 := single_abel_alternating_tc066_aux (fwdDiff1 g) (N - 1) (by omega)
  have h_sub : N - 1 - 1 = N - 2 := by omega
  rw [h_sub] at h2
  have h_diff2 : ∀ k : ℕ, fwdDiff1 (fwdDiff1 g) k = fwdDiff2 g k := by
    intro k
    unfold fwdDiff1 fwdDiff2
    simp only [zsmul_eq_mul]
    push_cast
    ring
  simp_rw [h_diff2] at h2
  calc
    4 * (∑ k ∈ Finset.range N, (-1 : ℂ) ^ k * g k)
      = 2 * (2 * (∑ k ∈ Finset.range N, (-1 : ℂ) ^ k * g k)) := by ring
    _ = 2 * (g 0 + (-1 : ℂ) ^ (N - 1) * g (N - 1) +
          ∑ k ∈ Finset.range (N - 1), (-1 : ℂ) ^ k * fwdDiff1 g k) := by rw [h1]
    _ = 2 * g 0 + 2 * (-1 : ℂ) ^ (N - 1) * g (N - 1) +
          2 * (∑ k ∈ Finset.range (N - 1), (-1 : ℂ) ^ k * fwdDiff1 g k) := by ring
    _ = 2 * g 0 + 2 * (-1 : ℂ) ^ (N - 1) * g (N - 1) +
          (fwdDiff1 g 0 + (-1 : ℂ) ^ (N - 2) * fwdDiff1 g (N - 2) +
            ∑ k ∈ Finset.range (N - 2), (-1 : ℂ) ^ k * fwdDiff2 g k) := by rw [h2]
    _ = _ := by ring

/-! ### Theorem 1: Separate Grade Actions, Semidirect Commutation, Log-Derivatives, and Signed-Measure Control (§3) -/

/-- **Theorem 1 (`TASK-TC-066` §3, `CONCRETE_ANALYTIC_IN_LEAN`)**:
    Derivation summary:
    - `(P_K F)(z) = F(z / a_K)` agrees with `extendedContinuation F K z` and acts on Dirichlet
      bases by `n ↦ n^(1 / a_K)`, whereas `(G_J F)(z) = a_J^(-z) F(z)` shifts bases by `n ↦ a_J n`
      and power doubling `z ↦ 2 z` squares integer bases `n ↦ n^2`.
    - Direct evaluation of `P_K (G_J F)` against `G_J (P_K F)` yields the exact semidirect law
      `P_K (G_J F) = G_{J / a_K} (P_K F)` and multiplicative commutation ratio
      `tau ^ (J * z * (1 - 1 / a_K))` everywhere (extending identically to the ratio of first
      nonvanishing local coefficients at a zero of arbitrary multiplicity `m : ℕ`).
    - By Mathlib's `deriv` chain and product rules, `L(G_J F)(z) = J log tau + L(F)(z)` and
      `L(P_K F)(z) = L(F)(z / a_K) / a_K`.
    - Writing `1 - q u = (1 - q) + q (1 - u)` and expanding by `add_pow` proves the binomial
      moment transport identity `M_m(q) = ∑_{j=0}^m C(m,j) q^j (1-q)^(m-j) M_j(1)` for EVERY
      finite signed atomic sum and EVERY continuous signed density on `[0, 1]`, demonstrating
      that grade covariance at `q = tau^(-2*K)` imposes zero restriction on the signed measure. -/
theorem separate_grade_actions_semidirect_logderiv_and_signed_measure_control_tc066 :
    (∀ (K J : ℝ) (F : ℂ → ℂ) (z : ℂ),
      powerGradeAction K F z = extendedContinuation F K z ∧
        powerGradeAction K (shiftGradeAction J F) z =
          shiftGradeAction (J / gradeScale K) (powerGradeAction K F) z ∧
        powerGradeAction K (shiftGradeAction J F) z =
          (RiemannScope.tau : ℂ) ^ ((J : ℂ) * z * (1 - 1 / gradeScaleC K)) *
            shiftGradeAction J (powerGradeAction K F) z) ∧
    (∀ (K J : ℝ) (z0 : ℂ) (m : ℕ) (H : ℂ → ℂ),
      let F : ℂ → ℂ := fun w => (w - z0 / gradeScaleC K) ^ m * H w
      let c_PG : ℂ := (gradeScaleC K)⁻¹ ^ m * (gradeScaleC J) ^ (-(z0 / gradeScaleC K)) * H (z0 / gradeScaleC K)
      let c_GP : ℂ := (gradeScaleC K)⁻¹ ^ m * (gradeScaleC J) ^ (-z0) * H (z0 / gradeScaleC K)
      (∀ z : ℂ,
        powerGradeAction K (shiftGradeAction J F) z =
          (z - z0) ^ m * ((gradeScaleC K)⁻¹ ^ m * (gradeScaleC J) ^ (-(z / gradeScaleC K)) * H (z / gradeScaleC K)) ∧
        shiftGradeAction J (powerGradeAction K F) z =
          (z - z0) ^ m * ((gradeScaleC K)⁻¹ ^ m * (gradeScaleC J) ^ (-z) * H (z / gradeScaleC K))) ∧
      c_PG = (RiemannScope.tau : ℂ) ^ ((J : ℂ) * z0 * (1 - 1 / gradeScaleC K)) * c_GP) ∧
    (∀ (K J : ℝ) (n : ℕ) (hn : 1 ≤ n) (z : ℂ),
      ((n : ℂ) ^ (-(z / gradeScaleC K)) =
          (((n : ℝ) ^ (1 / gradeScale K) : ℝ) : ℂ) ^ (-z)) ∧
      ((gradeScaleC J) ^ (-z) * (n : ℂ) ^ (-z) =
          (((gradeScale J * (n : ℝ)) : ℝ) : ℂ) ^ (-z)) ∧
      ((n : ℂ) ^ (-(2 * z)) = (((n ^ 2 : ℕ) : ℂ)) ^ (-z))) ∧
    ((∀ (J : ℝ) (F : ℂ → ℂ) (z : ℂ),
        DifferentiableAt ℂ F z → F z ≠ 0 →
          negLogDeriv (shiftGradeAction J F) z =
            (J : ℂ) * (Real.log RiemannScope.tau : ℂ) + negLogDeriv F z) ∧
      (∀ (K : ℝ) (F : ℂ → ℂ) (z : ℂ),
        DifferentiableAt ℂ F (z / gradeScaleC K) → F (z / gradeScaleC K) ≠ 0 →
          negLogDeriv (powerGradeAction K F) z =
            negLogDeriv F (z / gradeScaleC K) / gradeScaleC K)) ∧
    ((∀ {ι : Type*} (S : Finset ι) (w u : ι → ℝ) (q : ℝ) (m : ℕ),
        finiteSignedBinomialMoment S w u q m =
          ∑ j ∈ Finset.range (m + 1),
            (Nat.choose m j : ℝ) * q ^ j * (1 - q) ^ (m - j) *
              finiteSignedBinomialMoment S w u 1 j) ∧
      (∀ (ρ : ℝ → ℝ), ContinuousOn ρ (Set.uIcc 0 1) → ∀ (q : ℝ) (m : ℕ),
        (∫ u in (0 : ℝ)..1, (1 - q * u) ^ m * ρ u) =
          ∑ j ∈ Finset.range (m + 1),
            (Nat.choose m j : ℝ) * q ^ j * (1 - q) ^ (m - j) *
              (∫ u in (0 : ℝ)..1, (1 - u) ^ j * ρ u))) := by
  refine ⟨?_, ?_, ?_, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · -- Part 1: P_K = extendedContinuation, semidirect law, commutation ratio
    intro K J F z
    have haK_ne : gradeScaleC K ≠ 0 := gradeScaleC_ne_zero_tc066_aux K
    refine ⟨?_, ?_, ?_⟩
    · unfold powerGradeAction extendedContinuation gradeScaleC gradeScale
      rw [div_eq_inv_mul, ← Complex.ofReal_inv, ← Real.rpow_neg (le_of_lt tau_pos)]
    · unfold powerGradeAction shiftGradeAction
      rw [ofReal_rpow_cpow_eq_exp_tc066_aux, ofReal_rpow_cpow_eq_exp_tc066_aux]
      congr 2
      unfold gradeScaleC
      push_cast
      ring
    · unfold powerGradeAction shiftGradeAction
      rw [ofReal_rpow_cpow_eq_exp_tc066_aux, ofReal_rpow_cpow_eq_exp_tc066_aux,
        tauC_cpow_eq_exp_tc066_aux, ← mul_assoc, ← Complex.exp_add]
      congr 2
      field_simp [haK_ne]
      ring
  · -- Part 2: Local nonvanishing leading-coefficient extension at zero of multiplicity m
    intro K J z0 m H F c_PG c_GP
    have haK_ne : gradeScaleC K ≠ 0 := gradeScaleC_ne_zero_tc066_aux K
    refine ⟨?_, ?_⟩
    · intro z
      have hsub : z / gradeScaleC K - z0 / gradeScaleC K = (z - z0) * (gradeScaleC K)⁻¹ := by
        field_simp [haK_ne]
      constructor
      · unfold powerGradeAction shiftGradeAction
        dsimp [F]
        rw [hsub, mul_pow]
        ring
      · unfold powerGradeAction shiftGradeAction
        dsimp [F]
        rw [hsub, mul_pow]
        ring
    · dsimp [c_PG, c_GP]
      rw [ofReal_rpow_cpow_eq_exp_tc066_aux, ofReal_rpow_cpow_eq_exp_tc066_aux,
        tauC_cpow_eq_exp_tc066_aux]
      have h_exp :
          Complex.exp ((J : ℂ) * -(z0 / gradeScaleC K) * (Real.log RiemannScope.tau : ℂ)) =
            Complex.exp ((J : ℂ) * z0 * (1 - 1 / gradeScaleC K) * (Real.log RiemannScope.tau : ℂ)) *
              Complex.exp ((J : ℂ) * -z0 * (Real.log RiemannScope.tau : ℂ)) := by
        rw [← Complex.exp_add]
        congr 1
        field_simp [haK_ne]
        ring
      rw [h_exp]
      ring
  · -- Part 3: Dirichlet summand base separation
    intro K J n hn z
    have hn_pos : (0 : ℝ) < (n : ℝ) := Nat.cast_pos.mpr hn
    have hn_ne : (n : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt hn_pos)
    have haJ_pos : 0 < gradeScale J := gradeScale_pos_tc066_aux J
    have hrpow_pos : 0 < (n : ℝ) ^ (1 / gradeScale K) := Real.rpow_pos_of_pos hn_pos _
    refine ⟨?_, ?_, ?_⟩
    · rw [Complex.cpow_def_of_ne_zero hn_ne,
        Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr (ne_of_gt hrpow_pos))]
      have hlog1 : Complex.log (n : ℂ) = (Real.log (n : ℝ) : ℂ) := by
        rw [← Complex.ofReal_natCast, Complex.ofReal_log (le_of_lt hn_pos)]
      rw [hlog1, ← Complex.ofReal_log (le_of_lt hrpow_pos), Real.log_rpow hn_pos]
      unfold gradeScaleC
      push_cast
      congr 1
      ring
    · rw [Complex.cpow_def_of_ne_zero (gradeScaleC_ne_zero_tc066_aux J),
        Complex.cpow_def_of_ne_zero hn_ne,
        Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr (ne_of_gt (mul_pos haJ_pos hn_pos))),
        ← Complex.exp_add]
      unfold gradeScaleC
      have hlogn : Complex.log (n : ℂ) = (Real.log (n : ℝ) : ℂ) := by
        rw [← Complex.ofReal_natCast, Complex.ofReal_log (le_of_lt hn_pos)]
      rw [hlogn, ← Complex.ofReal_log (le_of_lt haJ_pos),
        ← Complex.ofReal_log (le_of_lt (mul_pos haJ_pos hn_pos)),
        Real.log_mul (ne_of_gt haJ_pos) (ne_of_gt hn_pos)]
      push_cast
      congr 1
      ring
    · rw [show -(2 * z) = ((2 : ℕ) : ℂ) * (-z) by push_cast; ring,
        Complex.natCast_cpow_natCast_mul]
      push_cast
      rfl
  · -- Part 4a: Log-derivative of G_J F
    intro J F z hF hFz
    have hd := (hasDerivAt_shiftGradeAction_tc066_aux J F z hF).deriv
    have hpow_ne : (gradeScaleC J) ^ (-z) ≠ 0 := by
      rw [ofReal_rpow_cpow_eq_exp_tc066_aux]
      exact Complex.exp_ne_zero _
    unfold negLogDeriv
    rw [hd]
    unfold shiftGradeAction
    field_simp [hpow_ne, hFz]
    ring
  · -- Part 4b: Log-derivative of P_K F
    intro K F z hF _hFz
    have hd := (hasDerivAt_powerGradeAction_tc066_aux K F z hF).deriv
    unfold negLogDeriv
    rw [hd]
    unfold powerGradeAction
    rw [neg_div, div_div, div_div, mul_comm, neg_div]
  · -- Part 5a: Finite signed-measure binomial identity (atomic sum)
    intro ι S w u q m
    unfold finiteSignedBinomialMoment
    have h_each :
        ∀ i ∈ S,
          w i * (1 - q * u i) ^ m =
            ∑ j ∈ Finset.range (m + 1),
              (Nat.choose m j : ℝ) * q ^ j * (1 - q) ^ (m - j) * (w i * (1 - u i) ^ j) := by
      intro i _
      have h_id : 1 - q * u i = q * (1 - u i) + (1 - q) := by ring
      rw [h_id, add_pow, Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j _
      rw [mul_pow]
      ring
    rw [Finset.sum_congr rfl h_each, Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    ring
  · -- Part 5b: Continuous signed-density binomial identity (intervalIntegral on [0, 1])
    intro ρ hρ q m
    have h_pt :
        (fun u : ℝ => (1 - q * u) ^ m * ρ u) =
          fun u : ℝ =>
            ∑ j ∈ Finset.range (m + 1),
              ((Nat.choose m j : ℝ) * q ^ j * (1 - q) ^ (m - j)) * ((1 - u) ^ j * ρ u) := by
      ext u
      have h_id : 1 - q * u = q * (1 - u) + (1 - q) := by ring
      rw [h_id, add_pow, Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro j _
      rw [mul_pow]
      ring
    rw [h_pt, intervalIntegral.integral_finset_sum]
    · apply Finset.sum_congr rfl
      intro j _
      rw [intervalIntegral.integral_const_mul]
    · intro j _
      exact (continuousOn_const.mul
        (((continuousOn_const.sub continuousOn_id).pow j).mul hρ)).intervalIntegrable

/-! ### Theorem 2: Genuine Mathlib `riemannZeta` Trivial-Zero Slopes & Forward-Difference Moments (§4) -/

/-- **Theorem 2 (`TASK-TC-066` §4, `CONCRETE_MATHLIB_ZETA_IN_LEAN` & `CONCRETE_ANALYTIC_IN_LEAN`)**:
    Derivation summary:
    - Upgrades TC-053's scalar rearrangement (`TrivialZero.lean`) to actual theorems about
      Mathlib's `riemannZeta` and complex `deriv`:
      1. Chain rule on `P_K riemannZeta(z) = riemannZeta(z / a_K)`:
         `a_K * deriv (P_K riemannZeta) (w * a_K) = deriv riemannZeta w` for every `w ≠ 1`
         and every `K : ℝ`, specialized to every trivial zero `w = -2 * (n + 1)`.
      2. Differentiated functional equation from Mathlib's `riemannZeta_one_sub` at
         `s_0 = 2*(n+1) + 1` (`1 - s_0 = -2*(n+1)`):
         `deriv riemannZeta (-2*(n+1)) = ((-1)^(n+1) * (2*(n+1))! / (2 * tau^(2*(n+1)))) * riemannZeta (2*(n+1) + 1)`.
      3. Combining (1) and (2):
         `normalizedTrivialZeroSlopeZeta (n + 1) K = riemannZeta (2*(n+1) + 1)`
         unconditionally for every `n : ℕ` and every real grade `K : ℝ`.
    - Exact finite forward-difference binomial involution `forwardBinomialDiff (forwardBinomialDiff L) = L`,
      atomic measure moment transform `∑_j (-1)^j C(m,j) (∑_i w_i u_i^j) = ∑_i w_i (1 - u_i)^m`,
      exact `intervalIntegral` evaluation of the pole-correction logarithm
      `∫_0^(1/2) (1 / (j + 1 + b)) db = log((2j + 3)/(2j + 2))`, exact cancellation identity
      `(-log u / 2) * r(u) = 1/2 - sqrt u / 2` on `0 < u < 1`, and exact `intervalIntegral`
      evaluation of `Beta(3/2, m + 1) = ∫_0^1 (1 - u)^m sqrt u du`. -/
theorem riemannZeta_trivial_zero_slope_and_forward_difference_moments_tc066 :
    ((∀ (K : ℝ) (w : ℂ), w ≠ 1 →
        gradeScaleC K * deriv (powerGradeAction K riemannZeta) (w * gradeScaleC K) =
          deriv riemannZeta w) ∧
      (∀ (n : ℕ) (K : ℝ),
        gradeScaleC K *
            deriv (powerGradeAction K riemannZeta) (-2 * ((n + 1 : ℕ) : ℂ) * gradeScaleC K) =
          deriv riemannZeta (-2 * ((n + 1 : ℕ) : ℂ)))) ∧
    ((∀ n : ℕ,
        deriv riemannZeta (-2 * ((n + 1 : ℕ) : ℂ)) =
          ((-1 : ℂ) ^ (n + 1) * ((Nat.factorial (2 * (n + 1)) : ℕ) : ℂ) /
            (2 * (RiemannScope.tau : ℂ) ^ (2 * (n + 1)))) *
            riemannZeta (2 * ((n + 1 : ℕ) : ℂ) + 1)) ∧
      (∀ (n : ℕ) (K : ℝ),
        normalizedTrivialZeroSlopeZeta (n + 1) K = riemannZeta (2 * ((n + 1 : ℕ) : ℂ) + 1))) ∧
    ((∀ (L : ℕ → ℝ) (m : ℕ), forwardBinomialDiff (forwardBinomialDiff L) m = L m) ∧
      (∀ {ι : Type*} (S : Finset ι) (w u : ι → ℝ) (m : ℕ),
        forwardBinomialDiff (fun j => ∑ i ∈ S, w i * (u i) ^ j) m =
          ∑ i ∈ S, w i * (1 - u i) ^ m)) ∧
    ((∀ j : ℕ,
        (∫ b in (0 : ℝ)..(1 / 2), (1 : ℝ) / ((j : ℝ) + 1 + b)) =
          Real.log ((2 * (j : ℝ) + 3) / (2 * (j : ℝ) + 2))) ∧
      (∀ u : ℝ, 0 < u → u < 1 →
        (-(Real.log u) / 2) * poleCorrectionDensityR u = 1 / 2 - Real.sqrt u / 2) ∧
      (∀ m : ℕ,
        (∫ u in (0 : ℝ)..1, (1 - u) ^ m * Real.sqrt u) =
          (2 : ℝ) ^ (m + 1) * (Nat.factorial m : ℝ) /
            (∏ k ∈ Finset.range (m + 1), (2 * (k : ℝ) + 3)))) := by
  have h_chain_gen :
      ∀ (K : ℝ) (w : ℂ), w ≠ 1 →
        gradeScaleC K * deriv (powerGradeAction K riemannZeta) (w * gradeScaleC K) =
          deriv riemannZeta w := by
    intro K w hw
    have haK_ne : gradeScaleC K ≠ 0 := gradeScaleC_ne_zero_tc066_aux K
    have h_div_eq : w * gradeScaleC K / gradeScaleC K = w := mul_div_cancel_right₀ w haK_ne
    have h_diff : DifferentiableAt ℂ riemannZeta (w * gradeScaleC K / gradeScaleC K) := by
      rw [h_div_eq]
      exact differentiableAt_riemannZeta hw
    have hd := (hasDerivAt_powerGradeAction_tc066_aux K riemannZeta (w * gradeScaleC K) h_diff).deriv
    rw [hd, h_div_eq, mul_div_cancel₀ _ haK_ne]
  have h_chain_triv :
      ∀ (n : ℕ) (K : ℝ),
        gradeScaleC K *
            deriv (powerGradeAction K riemannZeta) (-2 * ((n + 1 : ℕ) : ℂ) * gradeScaleC K) =
          deriv riemannZeta (-2 * ((n + 1 : ℕ) : ℂ)) := by
    intro n K
    apply h_chain_gen
    intro h_eq
    have hre := congr_arg Complex.re h_eq
    simp at hre
    linarith [Nat.cast_nonneg (α := ℝ) n]
  refine ⟨⟨h_chain_gen, h_chain_triv⟩, ⟨deriv_riemannZeta_neg_two_mul_succ_tc066_aux, ?_⟩,
    ⟨?_, ?_⟩, ⟨?_, ?_, beta_three_halves_integral_tc066_aux⟩⟩
  · -- Part 2b: normalizedTrivialZeroSlopeZeta (n + 1) K = riemannZeta (2 * (n + 1) + 1)
    intro n K
    unfold normalizedTrivialZeroSlopeZeta
    rw [mul_assoc, h_chain_triv n K, deriv_riemannZeta_neg_two_mul_succ_tc066_aux n]
    have hfact_ne : ((Nat.factorial (2 * (n + 1)) : ℕ) : ℂ) ≠ 0 :=
      Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
    have htau_pow_ne : (RiemannScope.tau : ℂ) ^ (2 * (n + 1)) ≠ 0 :=
      pow_ne_zero _ tauC_ne_zero_tc066_aux
    have hsgn_sq : ((-1 : ℂ) ^ (n + 1)) * ((-1 : ℂ) ^ (n + 1)) = 1 := by
      rw [← pow_add, show (n + 1) + (n + 1) = 2 * (n + 1) by omega, pow_mul]
      norm_num
    set Zval : ℂ := riemannZeta (2 * ((n + 1 : ℕ) : ℂ) + 1)
    set Fval : ℂ := ((Nat.factorial (2 * (n + 1)) : ℕ) : ℂ)
    set Tval : ℂ := (RiemannScope.tau : ℂ) ^ (2 * (n + 1))
    set Sval : ℂ := (-1 : ℂ) ^ (n + 1)
    have h_alg :
        2 * Sval * Tval / Fval * (Sval * Fval / (2 * Tval) * Zval) =
          (Sval * Sval) * (Fval / Fval) * ((2 * Tval) / (2 * Tval)) * Zval := by
      ring
    have h2T_ne : (2 : ℂ) * Tval ≠ 0 := mul_ne_zero two_ne_zero htau_pow_ne
    rw [h_alg, hsgn_sq, div_self hfact_ne, div_self h2T_ne]
    ring
  · -- Part 3a: Binomial forward-difference involution
    intro L m
    unfold forwardBinomialDiff
    have h_inner :
        (∑ j ∈ Finset.range (m + 1),
            (-1 : ℝ) ^ j * (Nat.choose m j : ℝ) *
              ∑ k ∈ Finset.range (j + 1), (-1 : ℝ) ^ k * (Nat.choose j k : ℝ) * L k) =
          ∑ k ∈ Finset.range (m + 1),
            (∑ j ∈ (Finset.range (m + 1)).filter (fun j => k ≤ j),
              (-1 : ℝ) ^ j * (-1 : ℝ) ^ k * (Nat.choose m j : ℝ) * (Nat.choose j k : ℝ)) * L k := by
      have h_tri :
          ∀ j ∈ Finset.range (m + 1),
            (-1 : ℝ) ^ j * (Nat.choose m j : ℝ) *
                (∑ k ∈ Finset.range (j + 1), (-1 : ℝ) ^ k * (Nat.choose j k : ℝ) * L k) =
              ∑ k ∈ Finset.range (m + 1),
                if k ≤ j then
                  (-1 : ℝ) ^ j * (-1 : ℝ) ^ k * (Nat.choose m j : ℝ) * (Nat.choose j k : ℝ) * L k
                else 0 := by
        intro j hj
        rw [Finset.mul_sum, ← Finset.sum_filter]
        have h_filt : (Finset.range (m + 1)).filter (fun k => k ≤ j) = Finset.range (j + 1) := by
          ext k
          simp only [Finset.mem_filter, Finset.mem_range]
          have hj_le : j ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
          omega
        rw [h_filt]
        apply Finset.sum_congr rfl
        intro k _; ring
      rw [Finset.sum_congr rfl h_tri, Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro k _
      rw [← Finset.sum_filter, Finset.sum_mul]
    rw [h_inner]
    have h_kronecker :
        ∀ k ∈ Finset.range (m + 1),
          (∑ j ∈ (Finset.range (m + 1)).filter (fun j => k ≤ j),
              (-1 : ℝ) ^ j * (-1 : ℝ) ^ k * (Nat.choose m j : ℝ) * (Nat.choose j k : ℝ)) =
            if k = m then 1 else 0 := by
      intro k hk
      have hk_le : k ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
      have h_bij :
          (∑ j ∈ (Finset.range (m + 1)).filter (fun j => k ≤ j),
              (-1 : ℝ) ^ j * (-1 : ℝ) ^ k * (Nat.choose m j : ℝ) * (Nat.choose j k : ℝ)) =
            (Nat.choose m k : ℝ) *
              ∑ r ∈ Finset.range (m - k + 1), (-1 : ℝ) ^ r * (Nat.choose (m - k) r : ℝ) := by
        rw [Finset.mul_sum]
        apply Finset.sum_bij (fun j _ => j - k)
        · intro j hj
          simp only [Finset.mem_filter, Finset.mem_range] at hj ⊢
          omega
        · intro j1 hj1 j2 hj2 heq
          simp only [Finset.mem_filter, Finset.mem_range] at hj1 hj2
          omega
        · intro r hr
          simp only [Finset.mem_range] at hr
          refine ⟨k + r, ?_, by omega⟩
          simp only [Finset.mem_filter, Finset.mem_range]
          omega
        · intro j hj
          simp only [Finset.mem_filter, Finset.mem_range] at hj
          have h_choose :
              Nat.choose m j * Nat.choose j k = Nat.choose m k * Nat.choose (m - k) (j - k) := by
            have h1 := Nat.choose_mul (show j ≤ m by omega) hj.2
            simpa [Nat.mul_comm] using h1
          have h_choose_r :
              (Nat.choose m j : ℝ) * (Nat.choose j k : ℝ) =
                (Nat.choose m k : ℝ) * (Nat.choose (m - k) (j - k) : ℝ) := by
            exact_mod_cast h_choose
          have h_sgn : (-1 : ℝ) ^ j * (-1 : ℝ) ^ k = (-1 : ℝ) ^ (j - k) := by
            have h_eq_j : j = (j - k) + k := by omega
            nth_rw 1 [h_eq_j]
            rw [pow_add, mul_assoc, ← pow_add, show k + k = 2 * k by omega, pow_mul]
            norm_num
          calc
            (-1 : ℝ) ^ j * (-1 : ℝ) ^ k * (Nat.choose m j : ℝ) * (Nat.choose j k : ℝ)
              = ((-1 : ℝ) ^ j * (-1 : ℝ) ^ k) * ((Nat.choose m j : ℝ) * (Nat.choose j k : ℝ)) := by ring
            _ = (-1 : ℝ) ^ (j - k) * ((Nat.choose m k : ℝ) * (Nat.choose (m - k) (j - k) : ℝ)) := by
                rw [h_sgn, h_choose_r]
            _ = (Nat.choose m k : ℝ) * ((-1 : ℝ) ^ (j - k) * (Nat.choose (m - k) (j - k) : ℝ)) := by ring
      rw [h_bij]
      have h_bin :
          (∑ r ∈ Finset.range (m - k + 1), (-1 : ℝ) ^ r * (Nat.choose (m - k) r : ℝ)) =
            ((-1 : ℝ) + 1) ^ (m - k) := by
        rw [add_pow]
        apply Finset.sum_congr rfl
        intro r _
        rw [one_pow, mul_one]
      rw [h_bin, neg_add_self]
      by_cases hkm : k = m
      · subst hkm; simp
      · have hpos : m - k ≠ 0 := by omega
        rw [if_neg hkm, zero_pow hpos, mul_zero]
    rw [Finset.sum_congr rfl (fun k hk => by rw [h_kronecker k hk])]
    simp
  · -- Part 3b: Finite atomic binomial moment transform
    intro ι S w u m
    unfold forwardBinomialDiff
    have h_swap :
        (∑ j ∈ Finset.range (m + 1),
            (-1 : ℝ) ^ j * (Nat.choose m j : ℝ) * ∑ i ∈ S, w i * (u i) ^ j) =
          ∑ i ∈ S, w i * ∑ j ∈ Finset.range (m + 1),
            ((-u i) ^ j * (1 : ℝ) ^ (m - j) * (Nat.choose m j : ℝ)) := by
      have h1 :
          ∀ j ∈ Finset.range (m + 1),
            (-1 : ℝ) ^ j * (Nat.choose m j : ℝ) * ∑ i ∈ S, w i * (u i) ^ j =
              ∑ i ∈ S, w i * ((-u i) ^ j * (1 : ℝ) ^ (m - j) * (Nat.choose m j : ℝ)) := by
        intro j _
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro i _
        rw [neg_eq_neg_one_mul, mul_pow, one_pow]
        ring
      rw [Finset.sum_congr rfl h1, Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro i _
      rw [← Finset.mul_sum]
    rw [h_swap]
    apply Finset.sum_congr rfl
    intro i _
    rw [← add_pow, show -u i + 1 = 1 - u i by ring]
  · -- Part 4a: Exact pole-correction logarithm integral
    intro j
    have h_deriv :
        ∀ b ∈ Set.uIcc (0 : ℝ) (1 / 2),
          HasDerivAt (fun x : ℝ => Real.log ((j : ℝ) + 1 + x))
            ((1 : ℝ) / ((j : ℝ) + 1 + b)) b := by
      intro b hb
      rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1 / 2), Set.mem_Icc] at hb
      have hpos : 0 < (j : ℝ) + 1 + b := by linarith [hb.1, Nat.cast_nonneg (α := ℝ) j]
      have hlin : HasDerivAt (fun x : ℝ => (j : ℝ) + 1 + x) 1 b := by
        simpa using (hasDerivAt_const b ((j : ℝ) + 1)).add (hasDerivAt_id b)
      have hlog := hlin.log (ne_of_gt hpos)
      simpa [one_div] using hlog
    have h_int :
        IntervalIntegrable (fun b : ℝ => (1 : ℝ) / ((j : ℝ) + 1 + b)) volume 0 (1 / 2) := by
      have hc : ContinuousOn (fun b : ℝ => (1 : ℝ) / ((j : ℝ) + 1 + b)) (Set.uIcc 0 (1 / 2)) := by
        apply continuousOn_const.div (continuousOn_const.add continuousOn_id)
        intro b hb
        rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1 / 2), Set.mem_Icc] at hb
        have hpos : 0 < (j : ℝ) + 1 + b := by linarith [hb.1, Nat.cast_nonneg (α := ℝ) j]
        exact ne_of_gt hpos
      exact hc.intervalIntegrable
    have hnum_ne : (j : ℝ) + 1 + 1 / 2 ≠ 0 := by linarith [Nat.cast_nonneg (α := ℝ) j]
    have hden1 : (j : ℝ) + 1 + 0 ≠ 0 := by linarith [Nat.cast_nonneg (α := ℝ) j]
    have hden2 : 2 * (j : ℝ) + 2 ≠ 0 := by linarith [Nat.cast_nonneg (α := ℝ) j]
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt h_deriv h_int,
      ← Real.log_div hnum_ne hden1]
    congr 1
    field_simp [hden1, hden2]
    ring
  · -- Part 4b: Pointwise dnu cancellation identity on 0 < u < 1
    intro u hu0 hu1
    have hlog_neg : Real.log u < 0 := Real.log_neg hu0 hu1
    have hlog_ne : Real.log u ≠ 0 := ne_of_lt hlog_neg
    have hneg_log_ne : -Real.log u ≠ 0 := ne_of_gt (neg_pos.mpr hlog_neg)
    unfold poleCorrectionDensityR
    field_simp [hneg_log_ne, hlog_ne]
    ring

/-! ### Theorem 3: Prime-Power Sublattice Inclusion-Exclusion, Divisor-Sum Identity, Finite Möbius Inversion, and `Θ_1`-Free Dual Reconstruction (§5A & §5B) -/

/-- **Theorem 3 (`TASK-TC-066` §5A–§5B, `UNCONDITIONAL_FINITE_ARITHMETIC`)**:
    Derivation summary:
    - Single-prime dual-lattice filter identity: subtracting the `p`-scaled box sum over
      `[-L, L]` from the full box sum over `[-p*L, p*L]` isolates `¬ (p ∣ l)` identically for
      arbitrary `F : ℤ → ℂ`.
    - Two-prime common refinement: for distinct primes `p ≠ q`, both the algebraic operator
      `twoPrimeCommonRefinement` (commuting difference of `singlePrimeSublatticeDiff`) and the
      dual-lattice inclusion-exclusion over `[-p*q*L, p*q*L]` isolate `¬ (p ∣ l) ∧ ¬ (q ∣ l)`.
    - General multi-prime inclusion-exclusion over any finite set of primes `S : Finset ℕ` and
      any finite set `B : Finset ℤ`: holds for EVERY function `F : ℤ → ℂ` (demonstrating that
      common-refinement inclusion-exclusion alone imposes no prime-zero restriction).
    - Finite divisor-sum identity `∑_{d=2}^N Λ(d) ∑_{q=1}^{⌊N/d⌋} f(d q) = ∑_{n=2}^N (log n) f(n)`,
      exact finite Möbius recovery `∑_{m=1}^{⌊N/d⌋} μ(m) ∑_{r=1}^{⌊N/(d m)⌋} f(d m r) = f(d)`,
      and exact `Θ_1`-free dual-lattice prime-sum reconstruction
      `∑_{n=2}^N Λ(n) f(n) = -∑_{q=2}^N μ(q) (log q) ∑_{r=1}^{⌊N/q⌋} f(q r)` (via Mathlib's
      `ArithmeticFunction.sum_moebius_mul_log_eq`). -/
theorem prime_power_sublattice_inclusion_exclusion_divisor_sum_and_mobius_tc066 :
    (∀ (F : ℤ → ℂ) (p L : ℕ), 1 ≤ p →
      (∑ l ∈ Finset.Icc (-((p * L : ℕ) : ℤ)) ((p * L : ℕ) : ℤ), F l) -
          (∑ m ∈ Finset.Icc (-(L : ℤ)) (L : ℤ), F ((p : ℤ) * m)) =
        ∑ l ∈ (Finset.Icc (-((p * L : ℕ) : ℤ)) ((p * L : ℕ) : ℤ)).filter
            (fun l => ¬ ((p : ℤ) ∣ l)), F l) ∧
    (∀ (T : ℕ → ℂ) (p k q l : ℕ),
      twoPrimeCommonRefinement T p k q l =
        singlePrimeSublatticeDiff (fun x => T (x * q ^ l)) p k -
          (q : ℂ)⁻¹ * singlePrimeSublatticeDiff (fun x => T (x * q ^ (l - 1))) p k) ∧
    (∀ (F : ℤ → ℂ) (p q L : ℕ), Nat.Prime p → Nat.Prime q → p ≠ q →
      let B := Finset.Icc (-((p * q * L : ℕ) : ℤ)) ((p * q * L : ℕ) : ℤ)
      (∑ l ∈ B, F l) -
          (∑ m ∈ Finset.Icc (-((q * L : ℕ) : ℤ)) ((q * L : ℕ) : ℤ), F ((p : ℤ) * m)) -
          (∑ m ∈ Finset.Icc (-((p * L : ℕ) : ℤ)) ((p * L : ℕ) : ℤ), F ((q : ℤ) * m)) +
          (∑ m ∈ Finset.Icc (-(L : ℤ)) (L : ℤ), F (((p * q : ℕ) : ℤ) * m)) =
        ∑ l ∈ B.filter (fun l => ¬ ((p : ℤ) ∣ l) ∧ ¬ ((q : ℤ) ∣ l)), F l) ∧
    (∀ (S : Finset ℕ), (∀ p ∈ S, Nat.Prime p) →
      ∀ (B : Finset ℤ) (F : ℤ → ℂ),
        (∑ m ∈ B.filter (fun m => ∀ p ∈ S, ¬ ((p : ℤ) ∣ m)), F m) =
          ∑ D ∈ S.powerset,
            (-1 : ℂ) ^ D.card *
              ∑ m ∈ B.filter (fun m => (∏ p ∈ D, (p : ℤ)) ∣ m), F m) ∧
    ((∀ (N : ℕ) (f : ℕ → ℝ),
        (∑ d ∈ Finset.Icc 2 N,
            ArithmeticFunction.vonMangoldt d * ∑ q ∈ Finset.Icc 1 (N / d), f (d * q)) =
          ∑ n ∈ Finset.Icc 2 N, Real.log (n : ℝ) * f n) ∧
      (∀ (N d : ℕ) (f : ℕ → ℝ), 1 ≤ d → d ≤ N →
        (∑ m ∈ Finset.Icc 1 (N / d),
            (ArithmeticFunction.moebius m : ℝ) * ∑ r ∈ Finset.Icc 1 (N / (d * m)), f (d * m * r)) =
          f d) ∧
      (∀ (N : ℕ) (f : ℕ → ℝ),
        (∑ n ∈ Finset.Icc 2 N, ArithmeticFunction.vonMangoldt n * f n) =
          -(∑ q ∈ Finset.Icc 2 N,
              (ArithmeticFunction.moebius q : ℝ) * Real.log (q : ℝ) *
                ∑ r ∈ Finset.Icc 1 (N / q), f (q * r)))) := by
  have h_mul_img :
      ∀ (a M : ℕ), 1 ≤ a →
        (Finset.Icc (-(M : ℤ)) (M : ℤ)).image (fun m : ℤ => (a : ℤ) * m) =
          (Finset.Icc (-((a * M : ℕ) : ℤ)) ((a * M : ℕ) : ℤ)).filter (fun l => (a : ℤ) ∣ l) := by
    intro a M ha
    ext l
    simp only [Finset.mem_image, Finset.mem_Icc, Finset.mem_filter]
    constructor
    · rintro ⟨m, ⟨hm1, hm2⟩, rfl⟩
      refine ⟨⟨?_, ?_⟩, dvd_mul_right (a : ℤ) m⟩
      · push_cast; nlinarith [Int.ofNat_pos.mpr ha]
      · push_cast; nlinarith [Int.ofNat_pos.mpr ha]
    · rintro ⟨⟨hl1, hl2⟩, ⟨m, rfl⟩⟩
      refine ⟨m, ⟨?_, ?_⟩, rfl⟩
      · push_cast at hl1; nlinarith [Int.ofNat_pos.mpr ha]
      · push_cast at hl2; nlinarith [Int.ofNat_pos.mpr ha]
  have h_multi_ie :
      ∀ (S : Finset ℕ), (∀ p ∈ S, Nat.Prime p) →
        ∀ (B : Finset ℤ) (F : ℤ → ℂ),
          (∑ m ∈ B.filter (fun m => ∀ p ∈ S, ¬ ((p : ℤ) ∣ m)), F m) =
            ∑ D ∈ S.powerset,
              (-1 : ℂ) ^ D.card *
                ∑ m ∈ B.filter (fun m => (∏ p ∈ D, (p : ℤ)) ∣ m), F m := by
    intro S hS B F
    have h_prod_dvd :
        ∀ (D : Finset ℕ), D ⊆ S → ∀ (m : ℤ),
          ((∏ p ∈ D, (p : ℤ)) ∣ m) ↔ (∀ p ∈ D, (p : ℤ) ∣ m) := by
      intro D hDS m
      induction D using Finset.induction_on with
      | empty => simp
      | @insert a D ha ih =>
        have haS : a ∈ S := hDS (Finset.mem_insert_self a D)
        have hDS' : D ⊆ S := Finset.Subset.trans (Finset.subset_insert a D) hDS
        rw [Finset.prod_insert ha]
        have hcop_nat : Nat.Coprime a (∏ p ∈ D, p) := by
          apply Nat.Coprime.prod_right
          intro p hp
          have hne : a ≠ p := fun h => ha (h ▸ hp)
          exact (Nat.coprime_primes (hS a haS) (hS p (hDS' hp))).mpr hne
        have hcop_int : IsCoprime (a : ℤ) (∏ p ∈ D, (p : ℤ)) := by
          have hc := hcop_nat.isCoprime
          simpa [Nat.cast_prod] using hc
        constructor
        · intro hdvd p hp
          rcases Finset.mem_insert.mp hp with rfl | hpD
          · exact dvd_trans (dvd_mul_right _ _) hdvd
          · exact (ih hDS').mp (dvd_trans (dvd_mul_left _ _) hdvd) p hpD
        · intro hall
          have ha_dvd : (a : ℤ) ∣ m := hall a (Finset.mem_insert_self a D)
          have hD_dvd : (∏ p ∈ D, (p : ℤ)) ∣ m :=
            (ih hDS').mpr (fun p hp => hall p (Finset.mem_insert_of_mem hp))
          exact hcop_int.mul_dvd ha_dvd hD_dvd
    have h_ind_each :
        ∀ m : ℤ,
          (∑ D ∈ S.powerset,
              if (∏ p ∈ D, (p : ℤ)) ∣ m then (-1 : ℂ) ^ D.card else 0) =
            if ∀ p ∈ S, ¬ ((p : ℤ) ∣ m) then 1 else 0 := by
      intro m
      let T_m : Finset ℕ := S.filter (fun p : ℕ => (p : ℤ) ∣ m)
      have h_filt_eq :
          (S.powerset).filter (fun D : Finset ℕ => (∏ p ∈ D, (p : ℤ)) ∣ m) = T_m.powerset := by
        ext D
        simp only [Finset.mem_filter, Finset.mem_powerset]
        constructor
        · rintro ⟨hDS, hdvd⟩
          intro p hp
          exact Finset.mem_filter.mpr ⟨hDS hp, (h_prod_dvd D hDS m).mp hdvd p hp⟩
        · intro hDT
          have hDS : D ⊆ S := Finset.Subset.trans hDT (Finset.filter_subset _ _)
          refine ⟨hDS, (h_prod_dvd D hDS m).mpr (fun p hp => (Finset.mem_filter.mp (hDT hp)).2)⟩
      rw [← Finset.sum_filter, h_filt_eq]
      have h_alt_powerset :
          ∀ U : Finset ℕ, (∑ D ∈ U.powerset, (-1 : ℂ) ^ D.card) = if U = ∅ then 1 else 0 := by
        intro U
        induction U using Finset.induction_on with
        | empty => simp
        | @insert a U ha _ih =>
          rw [Finset.powerset_insert, Finset.sum_union]
          · rw [Finset.sum_image]
            · have h_step :
                  (∑ D ∈ U.powerset, (-1 : ℂ) ^ (insert a D).card) =
                    -(∑ D ∈ U.powerset, (-1 : ℂ) ^ D.card) := by
                rw [← Finset.sum_neg_distrib]
                apply Finset.sum_congr rfl
                intro D hD
                have haD : a ∉ D := fun h => ha (Finset.mem_powerset.mp hD h)
                rw [Finset.card_insert_of_not_mem haD, pow_succ]
                ring
              rw [h_step, add_neg_self, if_neg (Finset.insert_ne_empty a U)]
            · intro D1 hD1 D2 hD2 heq
              have h1 : a ∉ D1 := fun h => ha (Finset.mem_powerset.mp hD1 h)
              have h2 : a ∉ D2 := fun h => ha (Finset.mem_powerset.mp hD2 h)
              have := congr_arg (fun X => X.erase a) heq
              simpa [Finset.erase_insert h1, Finset.erase_insert h2] using this
          · rw [Finset.disjoint_left]
            intro D hD1 hD2
            rcases Finset.mem_image.mp hD2 with ⟨D', _, rfl⟩
            exact ha (Finset.mem_powerset.mp hD1 (Finset.mem_insert_self a D'))
      rw [h_alt_powerset T_m]
      have h_emp_iff : T_m = ∅ ↔ ∀ p ∈ S, ¬ ((p : ℤ) ∣ m) := by
        simp [T_m, Finset.filter_eq_empty_iff]
      simp [h_emp_iff]
    have h_rhs :
        (∑ D ∈ S.powerset,
            (-1 : ℂ) ^ D.card *
              ∑ m ∈ B.filter (fun m => (∏ p ∈ D, (p : ℤ)) ∣ m), F m) =
          ∑ m ∈ B,
            (∑ D ∈ S.powerset, if (∏ p ∈ D, (p : ℤ)) ∣ m then (-1 : ℂ) ^ D.card else 0) * F m := by
      have h1 :
          ∀ D ∈ S.powerset,
            (-1 : ℂ) ^ D.card * ∑ m ∈ B.filter (fun m => (∏ p ∈ D, (p : ℤ)) ∣ m), F m =
              ∑ m ∈ B, (if (∏ p ∈ D, (p : ℤ)) ∣ m then (-1 : ℂ) ^ D.card else 0) * F m := by
        intro D _
        rw [Finset.sum_filter, Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro m _; split_ifs <;> ring
      rw [Finset.sum_congr rfl h1, Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro m _
      rw [Finset.sum_mul]
    rw [h_rhs]
    simp_rw [h_ind_each]
    rw [Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro m _; split_ifs <;> ring
  have h_gen_div_swap :
      ∀ (N : ℕ) (a f : ℕ → ℝ),
        (∑ d ∈ Finset.Icc 1 N, a d * ∑ q ∈ Finset.Icc 1 (N / d), f (d * q)) =
          ∑ n ∈ Finset.Icc 1 N, (∑ d ∈ n.divisors, a d) * f n := by
    intro N a f
    have h_lhs :
        (∑ d ∈ Finset.Icc 1 N, a d * ∑ q ∈ Finset.Icc 1 (N / d), f (d * q)) =
          ∑ d ∈ Finset.Icc 1 N, ∑ n ∈ Finset.Icc 1 N, if d ∣ n then a d * f n else 0 := by
      apply Finset.sum_congr rfl
      intro d hd
      have hd1 : 1 ≤ d := (Finset.mem_Icc.mp hd).1
      rw [Finset.mul_sum, ← Finset.sum_filter]
      apply Finset.sum_bij (fun q _ => d * q)
      · intro q hq
        obtain ⟨hq1, hq_le⟩ := Finset.mem_Icc.mp hq
        have hdq : d * q ≤ N := by
          have := (Nat.le_div_iff_mul_le hd1).mp hq_le
          rwa [mul_comm] at this
        exact Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨Nat.mul_pos hd1 hq1, hdq⟩, dvd_mul_right d q⟩
      · intro q1 _ q2 _ heq
        exact Nat.eq_of_mul_eq_mul_left hd1 heq
      · intro n hn
        simp only [Finset.mem_filter, Finset.mem_Icc] at hn
        obtain ⟨⟨hn1, hnN⟩, ⟨q, rfl⟩⟩ := hn
        have hq1 : 1 ≤ q := by
          rcases Nat.eq_zero_or_pos q with rfl | hp; simp at hn1; exact hp
        refine ⟨q, Finset.mem_Icc.mpr ⟨hq1, (Nat.le_div_iff_mul_le hd1).mpr (by rwa [mul_comm])⟩, rfl⟩
      · intro _ _; rfl
    rw [h_lhs, Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro n hn
    obtain ⟨hn1, hnN⟩ := Finset.mem_Icc.mp hn
    rw [← Finset.sum_filter, Finset.sum_mul]
    apply Finset.sum_congr
    · ext d
      simp only [Finset.mem_filter, Finset.mem_Icc, Nat.mem_divisors]
      constructor
      · rintro ⟨_, hd⟩; exact ⟨hd, by omega⟩
      · rintro ⟨hd, _⟩
        exact ⟨⟨Nat.pos_of_dvd_of_pos hd hn1, le_trans (Nat.le_of_dvd hn1 hd) hnN⟩, hd⟩
    · intro _ _; rfl
  refine ⟨?_, ?_, ?_, h_multi_ie, ⟨?_, ?_, ?_⟩⟩
  · -- Part 1: Single-prime dual-lattice filter
    intro F p L hp
    have hp_ne : (p : ℤ) ≠ 0 := Int.ofNat_ne_zero.mpr (by omega)
    let B := Finset.Icc (-((p * L : ℕ) : ℤ)) ((p * L : ℕ) : ℤ)
    have h_img_sum :
        (∑ m ∈ Finset.Icc (-(L : ℤ)) (L : ℤ), F ((p : ℤ) * m)) =
          ∑ l ∈ B.filter (fun l => (p : ℤ) ∣ l), F l := by
      rw [← h_mul_img p L hp, Finset.sum_image]
      intro m1 _ m2 _ heq
      exact mul_left_cancel₀ hp_ne heq
    have h_part := Finset.sum_filter_add_sum_filter_not B (fun l : ℤ => (p : ℤ) ∣ l) F
    dsimp [B] at h_img_sum h_part
    rw [h_img_sum]
    linear_combination -h_part
  · -- Part 2: Algebraic twoPrimeCommonRefinement recursion
    intro T p k q l
    unfold twoPrimeCommonRefinement singlePrimeSublatticeDiff
    push_cast
    ring
  · -- Part 3: Two-prime common-refinement dual-lattice inclusion-exclusion
    intro F p q L hp hq hne B
    have hp1 : 1 ≤ p := hp.pos
    have hq1 : 1 ≤ q := hq.pos
    have hpq1 : 1 ≤ p * q := Nat.mul_pos hp1 hq1
    have hp_ne : (p : ℤ) ≠ 0 := Int.ofNat_ne_zero.mpr hp.ne_zero
    have hq_ne : (q : ℤ) ≠ 0 := Int.ofNat_ne_zero.mpr hq.ne_zero
    have hpq_ne : ((p * q : ℕ) : ℤ) ≠ 0 := Int.ofNat_ne_zero.mpr (Nat.ne_of_gt hpq1)
    have hB_pq : B = Finset.Icc (-((p * (q * L) : ℕ) : ℤ)) ((p * (q * L) : ℕ) : ℤ) := by
      dsimp [B]; rw [mul_assoc]
    have hB_qp : B = Finset.Icc (-((q * (p * L) : ℕ) : ℤ)) ((q * (p * L) : ℕ) : ℤ) := by
      dsimp [B]; rw [show p * q * L = q * (p * L) by ring]
    have h_sp :
        (∑ m ∈ Finset.Icc (-((q * L : ℕ) : ℤ)) ((q * L : ℕ) : ℤ), F ((p : ℤ) * m)) =
          ∑ l ∈ B.filter (fun l => (p : ℤ) ∣ l), F l := by
      rw [hB_pq, ← h_mul_img p (q * L) hp1, Finset.sum_image]
      intro m1 _ m2 _ heq; exact mul_left_cancel₀ hp_ne heq
    have h_sq :
        (∑ m ∈ Finset.Icc (-((p * L : ℕ) : ℤ)) ((p * L : ℕ) : ℤ), F ((q : ℤ) * m)) =
          ∑ l ∈ B.filter (fun l => (q : ℤ) ∣ l), F l := by
      rw [hB_qp, ← h_mul_img q (p * L) hq1, Finset.sum_image]
      intro m1 _ m2 _ heq; exact mul_left_cancel₀ hq_ne heq
    have h_spq :
        (∑ m ∈ Finset.Icc (-(L : ℤ)) (L : ℤ), F (((p * q : ℕ) : ℤ) * m)) =
          ∑ l ∈ B.filter (fun l => ((p * q : ℕ) : ℤ) ∣ l), F l := by
      dsimp [B]
      rw [← h_mul_img (p * q) L hpq1, Finset.sum_image]
      intro m1 _ m2 _ heq; exact mul_left_cancel₀ hpq_ne heq
    have h_ie2 := h_multi_ie ({p, q} : Finset ℕ)
      (fun r hr => by rcases Finset.mem_insert.mp hr with rfl | hr'; exact hp; rw [Finset.mem_singleton.mp hr']; exact hq)
      B F
    have h_filt_eq :
        B.filter (fun l => ∀ r ∈ ({p, q} : Finset ℕ), ¬ ((r : ℤ) ∣ l)) =
          B.filter (fun l => ¬ ((p : ℤ) ∣ l) ∧ ¬ ((q : ℤ) ∣ l)) := by
      ext l; simp
    rw [h_filt_eq] at h_ie2
    have h_ps : ({p, q} : Finset ℕ).powerset = {∅, {p}, {q}, {p, q}} := by
      ext D
      simp only [Finset.mem_powerset, Finset.mem_insert, Finset.mem_singleton]
      constructor
      · intro hD
        by_cases hpD : p ∈ D <;> by_cases hqD : q ∈ D
        · right; right; right; ext x; simp only [Finset.mem_insert, Finset.mem_singleton]
          exact ⟨fun hx => by simpa using hD hx, fun hx => by rcases hx with rfl | rfl <;> assumption⟩
        · right; left; ext x; simp only [Finset.mem_singleton]
          exact ⟨fun hx => by rcases Finset.mem_insert.mp (hD hx) with rfl | hxq; rfl; exact False.elim (hqD (Finset.mem_singleton.mp hxq ▸ hx)),
                 fun hx => hx ▸ hpD⟩
        · right; right; left; ext x; simp only [Finset.mem_singleton]
          exact ⟨fun hx => by rcases Finset.mem_insert.mp (hD hx) with rfl | hxq; exact False.elim (hpD hx); exact Finset.mem_singleton.mp hxq,
                 fun hx => hx ▸ hqD⟩
        · left; ext x; simp only [Finset.not_mem_empty, iff_false]
          intro hx; rcases Finset.mem_insert.mp (hD hx) with rfl | hxq
          · exact hpD hx
          · exact hqD (Finset.mem_singleton.mp hxq ▸ hx)
      · rintro (rfl | rfl | rfl | rfl) <;> intro x hx <;> simp at hx ⊢ <;> tauto
    rw [h_ps] at h_ie2
    have h_d1 : (∅ : Finset ℕ) ∉ ({ {p}, {q}, {p, q} } : Finset (Finset ℕ)) := by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      exact ⟨(Finset.singleton_ne_empty p).symm, (Finset.singleton_ne_empty q).symm,
        (Finset.insert_ne_empty p {q}).symm⟩
    have h_d2 : ({p} : Finset ℕ) ∉ ({ {q}, {p, q} } : Finset (Finset ℕ)) := by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      refine ⟨fun h => hne (Finset.singleton_injective h), ?_⟩
      intro h
      have hq_in : q ∈ ({p} : Finset ℕ) := h ▸ Finset.mem_insert_of_mem (Finset.mem_singleton_self q)
      exact hne (Finset.mem_singleton.mp hq_in).symm
    have h_d3 : ({q} : Finset ℕ) ∉ ({ {p, q} } : Finset (Finset ℕ)) := by
      simp only [Finset.mem_singleton]
      intro h
      have hp_in : p ∈ ({q} : Finset ℕ) := h ▸ Finset.mem_insert_self p {q}
      exact hne (Finset.mem_singleton.mp hp_in)
    rw [Finset.sum_insert h_d1, Finset.sum_insert h_d2, Finset.sum_insert h_d3, Finset.sum_singleton] at h_ie2
    have h_card2 : ({p, q} : Finset ℕ).card = 2 := Finset.card_pair hne
    have h_prod2 : (∏ r ∈ ({p, q} : Finset ℕ), (r : ℤ)) = ((p * q : ℕ) : ℤ) := by
      rw [Finset.prod_pair hne]; push_cast; rfl
    rw [h_card2, h_prod2] at h_ie2
    simp only [Finset.card_empty, pow_zero, one_mul, Finset.prod_empty, one_dvd, Finset.filter_True,
      Finset.card_singleton, pow_one, Finset.prod_singleton] at h_ie2
    rw [h_sp, h_sq, h_spq, h_ie2]
    ring
  · -- Part 5a: Finite divisor-sum rearrangement via vonMangoldt_sum
    intro N f
    have h_swap := h_gen_div_swap N (fun d => ArithmeticFunction.vonMangoldt d) f
    simp_rw [ArithmeticFunction.vonMangoldt_sum] at h_swap
    rcases Nat.eq_zero_or_pos N with rfl | hNpos
    · simp
    · have h_split : Finset.Icc 1 N = insert 1 (Finset.Icc 2 N) := by
        ext k; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
      rw [h_split, Finset.sum_insert (by simp), Finset.sum_insert (by simp)] at h_swap
      simp only [ArithmeticFunction.vonMangoldt_apply_one, zero_mul, zero_add,
        Nat.cast_one, Real.log_one] at h_swap
      exact h_swap
  · -- Part 5b: Finite Möbius inversion on sublattice sums
    intro N d f hd1 hdN
    have h_swap := h_gen_div_swap (N / d) (fun m => (ArithmeticFunction.moebius m : ℝ)) (fun k => f (d * k))
    have h_div_eq : ∀ m : ℕ, 1 ≤ m → (N / d) / m = N / (d * m) :=
      fun m _ => Nat.div_div_eq_div_mul N d m
    have h_lhs_eq :
        (∑ m ∈ Finset.Icc 1 (N / d),
            (ArithmeticFunction.moebius m : ℝ) * ∑ r ∈ Finset.Icc 1 (N / (d * m)), f (d * m * r)) =
          ∑ m ∈ Finset.Icc 1 (N / d),
            (ArithmeticFunction.moebius m : ℝ) * ∑ r ∈ Finset.Icc 1 ((N / d) / m), f (d * (m * r)) := by
      apply Finset.sum_congr rfl
      intro m hm
      rw [h_div_eq m (Finset.mem_Icc.mp hm).1]
      congr 1
      apply Finset.sum_congr rfl
      intro r _; rw [mul_assoc]
    rw [h_lhs_eq, h_swap]
    have h_mob : ∀ k : ℕ, 1 ≤ k →
        (∑ m ∈ k.divisors, (ArithmeticFunction.moebius m : ℝ)) = if k = 1 then 1 else 0 := by
      intro k hk
      have h_int : (∑ m ∈ k.divisors, ArithmeticFunction.moebius m) = if k = 1 then 1 else 0 := by
        have h1 : (ArithmeticFunction.moebius * (ArithmeticFunction.zeta : ArithmeticFunction ℤ)) k =
            ∑ m ∈ k.divisors, ArithmeticFunction.moebius m :=
          ArithmeticFunction.coe_mul_zeta_apply
        rw [← h1, ArithmeticFunction.moebius_mul_coe_zeta]
        by_cases hk1 : k = 1
        · subst hk1; simp
        · simp [ArithmeticFunction.one_apply, hk1]
      exact_mod_cast h_int
    have h_1_in : 1 ∈ Finset.Icc 1 (N / d) :=
      Finset.mem_Icc.mpr ⟨le_refl 1, (Nat.le_div_iff_mul_le hd1).mpr (by simpa using hdN)⟩
    rw [← Finset.add_sum_erase _ _ h_1_in, h_mob 1 (le_refl 1), if_pos rfl, one_mul, mul_one]
    have h_rest :
        (∑ k ∈ (Finset.Icc 1 (N / d)).erase 1,
            (∑ m ∈ k.divisors, (ArithmeticFunction.moebius m : ℝ)) * f (d * k)) = 0 := by
      apply Finset.sum_eq_zero
      intro k hk
      obtain ⟨hk_ne, hk_icc⟩ := Finset.mem_erase.mp hk
      rw [h_mob k (Finset.mem_Icc.mp hk_icc).1, if_neg hk_ne, zero_mul]
    rw [h_rest, add_zero]
  · -- Part 5c: Exact Θ_1-free dual-lattice prime-sum reconstruction via sum_moebius_mul_log_eq
    intro N f
    have h_swap := h_gen_div_swap N (fun q => (ArithmeticFunction.moebius q : ℝ) * Real.log (q : ℝ)) f
    have h_div_lam : ∀ n : ℕ,
        (∑ q ∈ n.divisors, (ArithmeticFunction.moebius q : ℝ) * Real.log (q : ℝ)) =
          -ArithmeticFunction.vonMangoldt n := by
      intro n
      simpa [ArithmeticFunction.log_apply] using ArithmeticFunction.sum_moebius_mul_log_eq (n := n)
    simp_rw [h_div_lam] at h_swap
    rcases Nat.eq_zero_or_pos N with rfl | hNpos
    · simp
    · have h_split : Finset.Icc 1 N = insert 1 (Finset.Icc 2 N) := by
        ext k; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
      rw [h_split, Finset.sum_insert (by simp), Finset.sum_insert (by simp)] at h_swap
      simp only [Nat.cast_one, Real.log_one, mul_zero, zero_mul, zero_add,
        ArithmeticFunction.vonMangoldt_apply_one, neg_zero] at h_swap
      have h_neg_sum :
          (∑ n ∈ Finset.Icc 2 N, (-ArithmeticFunction.vonMangoldt n) * f n) =
            -(∑ n ∈ Finset.Icc 2 N, ArithmeticFunction.vonMangoldt n * f n) := by
        rw [← Finset.sum_neg_distrib]
        apply Finset.sum_congr rfl; intro n _; ring
      rw [h_neg_sum] at h_swap
      linarith

/-! ### Theorem 4: Reciprocal Compensation vs. Direct-Mode Hermitian & Nonnegative-Aggregate Rigidity (§5C) -/

/-- **Theorem 4 (`TASK-TC-066` §5C, `CONCRETE_ANALYTIC_IN_LEAN` & `CONDITIONAL_IMPLICATION`)**:
    Derivation summary:
    - **Outcome (ii) Witness (Reciprocal Compensation)**: For the concrete `2 × 2` complex
      matrices `V_K = reflectedPairShiftMatrix K δ γ` and `M = reflectedSwapMatrix` (`Mᴴ = M`),
      `V_Kᴴ * M * V_K = M` holds unconditionally for ALL `K, δ, γ : ℝ` (including `δ ≠ 0`),
      while `M` is indefinite of signature `(1, 1)` (`+2` on `![1, 1]`, `-2` on `![1, -1]`,
      and `0` on the basis eigenvectors `![1, 0]`, `![0, 1]`).
    - **Outcome (i) Direct-Mode Hermitian Rigidity**: If an eigenvector `v` with multiplier
      `μ = exp((K δ + i K γ) log tau)` preserves a Hermitian form with `Q(v, v) ≠ 0`
      (`|μ|^2 Q(v, v) = Q(v, v)`), then `(tau^(2 K δ) - 1) Q(v, v) = 0`, forcing `δ = 0`
      whenever `K ≠ 0`.
    - **Outcome (iii) Invariant-Aggregate Nonnegative-Defect Rigidity**: `gradeRadialDefect K δ`
      equals `(tau^(K δ / 2) - tau^(-K δ / 2))^2 ≥ 0`, vanishing iff `K = 0 ∨ δ = 0`.
      Hence vanishing of a convergent `tsum` (or finite sum) of nonnegative weighted defects
      `∑' i, w_i * gradeRadialDefect K (δ_i) = 0` at `K ≠ 0` forces `δ_i = 0` for every index
      with `w_i > 0`. -/
theorem reciprocal_compensation_versus_hermitian_and_nonnegative_aggregate_rigidity_tc066 :
    (∀ K δ γ : ℝ,
      (reflectedPairShiftMatrix K δ γ)ᴴ * reflectedSwapMatrix * reflectedPairShiftMatrix K δ γ =
          reflectedSwapMatrix ∧
        reflectedSwapMatrixᴴ = reflectedSwapMatrix ∧
        Matrix.dotProduct (star (![1, 1] : Fin 2 → ℂ)) (reflectedSwapMatrix.mulVec ![1, 1]) = 2 ∧
        Matrix.dotProduct (star (![1, -1] : Fin 2 → ℂ)) (reflectedSwapMatrix.mulVec ![1, -1]) = -2 ∧
        Matrix.dotProduct (star (![1, 0] : Fin 2 → ℂ)) (reflectedSwapMatrix.mulVec ![1, 0]) = 0) ∧
    (∀ (K δ γ : ℝ) (q_vv : ℂ),
      let eig : ℂ := Complex.exp (((K * δ * Real.log RiemannScope.tau : ℝ) : ℂ) +
        Complex.I * ((K * γ * Real.log RiemannScope.tau : ℝ) : ℂ))
      ((Complex.abs eig : ℝ) ^ 2 : ℂ) * q_vv = q_vv →
        (((RiemannScope.tau ^ (2 * K * δ) - 1 : ℝ) : ℂ) * q_vv = 0) ∧
        (K ≠ 0 → q_vv ≠ 0 → δ = 0)) ∧
    ((∀ K δ : ℝ,
        gradeRadialDefect K δ =
            (RiemannScope.tau ^ (K * δ / 2) - RiemannScope.tau ^ (-(K * δ / 2))) ^ 2 ∧
          0 ≤ gradeRadialDefect K δ ∧
          (gradeRadialDefect K δ = 0 ↔ K = 0 ∨ δ = 0)) ∧
      (∀ {ι : Type*} (w δ : ι → ℝ) (K : ℝ),
        K ≠ 0 →
        (∀ i, 0 ≤ w i) →
        Summable (fun i => w i * gradeRadialDefect K (δ i)) →
        (∑' i, w i * gradeRadialDefect K (δ i)) = 0 →
        ∀ i, 0 < w i → δ i = 0) ∧
      (∀ {ι : Type*} (S : Finset ι) (w δ : ι → ℝ) (K : ℝ),
        K ≠ 0 →
        (∀ i ∈ S, 0 ≤ w i) →
        (∑ i ∈ S, w i * gradeRadialDefect K (δ i)) = 0 →
        ∀ i ∈ S, 0 < w i → δ i = 0)) := by
  have htau1 : (1 : ℝ) < RiemannScope.tau := tau_gt_one_tc066_aux
  have h_def_props :
      ∀ K δ : ℝ,
        gradeRadialDefect K δ =
            (RiemannScope.tau ^ (K * δ / 2) - RiemannScope.tau ^ (-(K * δ / 2))) ^ 2 ∧
          0 ≤ gradeRadialDefect K δ ∧
          (gradeRadialDefect K δ = 0 ↔ K = 0 ∨ δ = 0) := by
    intro K δ
    have h_id :
        gradeRadialDefect K δ =
          (RiemannScope.tau ^ (K * δ / 2) - RiemannScope.tau ^ (-(K * δ / 2))) ^ 2 := by
      unfold gradeRadialDefect
      have h1 : (RiemannScope.tau ^ (K * δ / 2)) ^ 2 = RiemannScope.tau ^ (K * δ) := by
        rw [sq, ← Real.rpow_add tau_pos]; ring_nf
      have h2 : (RiemannScope.tau ^ (-(K * δ / 2))) ^ 2 = RiemannScope.tau ^ (-(K * δ)) := by
        rw [sq, ← Real.rpow_add tau_pos]; ring_nf
      have h3 : RiemannScope.tau ^ (K * δ / 2) * RiemannScope.tau ^ (-(K * δ / 2)) = 1 := by
        rw [← Real.rpow_add tau_pos]; simp
      nlinarith [h1, h2, h3]
    refine ⟨h_id, by rw [h_id]; exact sq_nonneg _, ?_⟩
    rw [h_id, sq_eq_zero_iff, sub_eq_zero]
    constructor
    · intro heq
      by_contra hne
      push_neg at hne
      have h_kd_ne : K * δ / 2 ≠ -(K * δ / 2) := by
        intro h_eq_e
        have : K * δ = 0 := by linarith
        rcases mul_eq_zero.mp this with hK0 | hd0
        · exact hne.1 hK0
        · exact hne.2 hd0
      rcases lt_or_gt_of_ne h_kd_ne with hlt | hgt
      · exact ne_of_lt (Real.rpow_lt_rpow_of_exponent_lt htau1 hlt) heq
      · exact ne_of_gt (Real.rpow_lt_rpow_of_exponent_lt htau1 hgt) heq
    · rintro (rfl | rfl) <;> simp
  refine ⟨?_, ?_, ⟨h_def_props, ?_, ?_⟩⟩
  · -- Part 1: Concrete 2x2 complex matrix V_K^* M V_K = M
    intro K δ γ
    have h_phase :
        (starRingEnd ℂ) (Complex.exp (Complex.I * ((K * γ * Real.log RiemannScope.tau : ℝ) : ℂ))) *
          Complex.exp (Complex.I * ((K * γ * Real.log RiemannScope.tau : ℝ) : ℂ)) = 1 := by
      rw [← Complex.exp_conj, map_mul, Complex.conj_I, Complex.conj_ofReal, ← Complex.exp_add]
      have hz : (-Complex.I) * ((K * γ * Real.log RiemannScope.tau : ℝ) : ℂ) +
          Complex.I * ((K * γ * Real.log RiemannScope.tau : ℝ) : ℂ) = 0 := by ring
      rw [hz, Complex.exp_zero]
    have h_rad :
        ((RiemannScope.tau ^ (K * δ) : ℝ) : ℂ) * ((RiemannScope.tau ^ (-(K * δ)) : ℝ) : ℂ) = 1 := by
      rw [← Complex.ofReal_mul, ← Real.rpow_add tau_pos, add_neg_self, Real.rpow_zero,
        Complex.ofReal_one]
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · ext i j
      fin_cases i <;> fin_cases j <;>
        simp [reflectedPairShiftMatrix, reflectedSwapMatrix, Matrix.mul_apply,
          Matrix.conjTranspose_apply, Fin.sum_univ_two, Complex.conj_ofReal]
      · calc
          (starRingEnd ℂ) (Complex.exp (Complex.I * (↑K * ↑γ * ↑(Real.log RiemannScope.tau)))) *
              ↑(RiemannScope.tau ^ (K * δ)) *
              (Complex.exp (Complex.I * (↑K * ↑γ * ↑(Real.log RiemannScope.tau))) *
                ↑(RiemannScope.tau ^ (-(K * δ))))
            = ((starRingEnd ℂ) (Complex.exp (Complex.I * ((K * γ * Real.log RiemannScope.tau : ℝ) : ℂ))) *
                Complex.exp (Complex.I * ((K * γ * Real.log RiemannScope.tau : ℝ) : ℂ))) *
              (((RiemannScope.tau ^ (K * δ) : ℝ) : ℂ) * ((RiemannScope.tau ^ (-(K * δ)) : ℝ) : ℂ)) := by
                push_cast; ring
          _ = 1 * 1 := by rw [h_phase, h_rad]
          _ = 1 := one_mul 1
      · calc
          (starRingEnd ℂ) (Complex.exp (Complex.I * (↑K * ↑γ * ↑(Real.log RiemannScope.tau)))) *
              ↑(RiemannScope.tau ^ (-(K * δ))) *
              (Complex.exp (Complex.I * (↑K * ↑γ * ↑(Real.log RiemannScope.tau))) *
                ↑(RiemannScope.tau ^ (K * δ)))
            = ((starRingEnd ℂ) (Complex.exp (Complex.I * ((K * γ * Real.log RiemannScope.tau : ℝ) : ℂ))) *
                Complex.exp (Complex.I * ((K * γ * Real.log RiemannScope.tau : ℝ) : ℂ))) *
              (((RiemannScope.tau ^ (K * δ) : ℝ) : ℂ) * ((RiemannScope.tau ^ (-(K * δ)) : ℝ) : ℂ)) := by
                push_cast; ring
          _ = 1 * 1 := by rw [h_phase, h_rad]
          _ = 1 := one_mul 1
    · ext i j
      fin_cases i <;> fin_cases j <;>
        simp [reflectedSwapMatrix, Matrix.conjTranspose_apply]
    · simp [reflectedSwapMatrix, Matrix.dotProduct, Matrix.mulVec, Fin.sum_univ_two]
      ring
    · simp [reflectedSwapMatrix, Matrix.dotProduct, Matrix.mulVec, Fin.sum_univ_two]
      ring
    · simp [reflectedSwapMatrix, Matrix.dotProduct, Matrix.mulVec, Fin.sum_univ_two]
  · -- Part 2: Direct-mode Hermitian eigenvector rigidity
    intro K δ γ q_vv eig h_inv
    have h_abs_sq : (Complex.abs eig : ℝ) ^ 2 = RiemannScope.tau ^ (2 * K * δ) := by
      dsimp [eig]
      rw [Complex.abs_exp]
      have hre :
          (((K * δ * Real.log RiemannScope.tau : ℝ) : ℂ) +
              Complex.I * ((K * γ * Real.log RiemannScope.tau : ℝ) : ℂ)).re =
            K * δ * Real.log RiemannScope.tau := by
        simp [Complex.add_re, Complex.mul_re]
      rw [hre, sq, ← Real.exp_add, Real.rpow_def_of_pos tau_pos]
      congr 1
      ring
    rw [← Complex.ofReal_pow, h_abs_sq] at h_inv
    have h_sub_zero : (((RiemannScope.tau ^ (2 * K * δ) - 1 : ℝ) : ℂ) * q_vv) = 0 := by
      rw [Complex.ofReal_sub, Complex.ofReal_one]
      calc
        (((RiemannScope.tau ^ (2 * K * δ) : ℝ) : ℂ) - 1) * q_vv
          = ((RiemannScope.tau ^ (2 * K * δ) : ℝ) : ℂ) * q_vv - q_vv := by ring
        _ = q_vv - q_vv := by rw [h_inv]
        _ = 0 := sub_self q_vv
    refine ⟨h_sub_zero, ?_⟩
    intro hK hq_ne
    have h_fac_zero : ((RiemannScope.tau ^ (2 * K * δ) - 1 : ℝ) : ℂ) = 0 :=
      (mul_eq_zero.mp h_sub_zero).resolve_right hq_ne
    have h_real_zero : RiemannScope.tau ^ (2 * K * δ) - 1 = 0 :=
      Complex.ofReal_eq_zero.mp h_fac_zero
    by_contra hδ_ne
    have h_exp_ne : 2 * K * δ ≠ 0 := mul_ne_zero (mul_ne_zero two_ne_zero hK) hδ_ne
    rcases lt_or_gt_of_ne h_exp_ne with hlt | hgt
    · have h1 := Real.rpow_lt_rpow_of_exponent_lt htau1 hlt
      rw [Real.rpow_zero] at h1; linarith
    · have h1 := Real.rpow_lt_rpow_of_exponent_lt htau1 hgt
      rw [Real.rpow_zero] at h1; linarith
  · -- Part 3b: Summable infinite tsum nonnegative-defect rigidity
    intro ι w δ K hK hw hsum hzero i hwi
    have h_nn : ∀ j, 0 ≤ w j * gradeRadialDefect K (δ j) :=
      fun j => mul_nonneg (hw j) (h_def_props K (δ j)).2.1
    have h_each_zero : w i * gradeRadialDefect K (δ i) = 0 := by
      have h_le : w i * gradeRadialDefect K (δ i) ≤ ∑' j, w j * gradeRadialDefect K (δ j) :=
        le_tsum hsum i (fun j _ => h_nn j)
      linarith [h_nn i, hzero]
    have h_def_zero : gradeRadialDefect K (δ i) = 0 :=
      (mul_eq_zero.mp h_each_zero).resolve_left (ne_of_gt hwi)
    exact ((h_def_props K (δ i)).2.2.mp h_def_zero).resolve_left hK
  · -- Part 3c: Finite sum nonnegative-defect rigidity
    intro ι S w δ K hK hw hzero i hi hwi
    have h_nn : ∀ j ∈ S, 0 ≤ w j * gradeRadialDefect K (δ j) :=
      fun j hj => mul_nonneg (hw j hj) (h_def_props K (δ j)).2.1
    have h_each_zero : w i * gradeRadialDefect K (δ i) = 0 :=
      (Finset.sum_eq_zero_iff_of_nonneg h_nn).mp hzero i hi
    have h_def_zero : gradeRadialDefect K (δ i) = 0 :=
      (mul_eq_zero.mp h_each_zero).resolve_left (ne_of_gt hwi)
    exact ((h_def_props K (δ i)).2.2.mp h_def_zero).resolve_left hK

/-! ### Theorem 5: Double Abel Summation, Physical-Space Seed Series, and Hilbert Annihilator (§6) -/

/-- **Theorem 5 (`TASK-TC-066` §6, `CONCRETE_ANALYTIC_IN_LEAN`)**:
    Derivation summary:
    - Exact single-difference and double-difference (two-difference Abel summation) identities
      for alternating sums `∑_{k=0}^{N-1} (-1)^k g(k)` together with the resulting explicit
      triangle-inequality bound.
    - Exact all-`h` seed Taylor polynomial identity
      `(9/4) h + (41/4) h(h-1) + 7 h(h-1)(h-2) + h(h-1)(h-2)(h-3) = h^2 (2h + 1)^2 / 4`,
      matching `a_h = (-1)^h h^2 (2h + 1)^2 / (4 h!)` in `φ(u) = ∑_{h≥1} a_h (tau/2)^h u^(2h)`
      and giving exact physical-space coefficients `-27/32`, `375/128`, `-9261/4096`, `6885/8192`
      multiplying `tau^h ζ(2h+1) u^(2h)` at `h = 1, 2, 3, 4`.
    - Exact nonvanishing of the Dirichlet-eta critical-line prefactor
      `1 - 2^(1/2 + i*ξ) ≠ 0` for all `ξ : ℝ` (since `|2^(1/2 + i*ξ)| = sqrt 2 > 1`).
    - Continuous dense-support annihilator theorem: for any continuous `V_hat : ℝ → E` into a
      complex normed space `E`, if `η_line ξ • V_hat ξ = 0` everywhere and `{ξ | η_line ξ ≠ 0}`
      is dense in `ℝ`, then `V_hat ≡ 0` (closing distributional point-support loopholes for
      `V_hat ∈ C(ℝ; E)` by Riemann–Lebesgue).
    - Contraction squeeze: `0 ≤ x` and `∀ N ≥ 1, x ≤ C / N` forces `x = 0`. -/
theorem double_abel_alternating_tail_physical_leading_coeff_and_hilbert_annihilator_tc066 :
    ((∀ (g : ℕ → ℂ) (N : ℕ), 1 ≤ N →
        2 * (∑ k ∈ Finset.range N, (-1 : ℂ) ^ k * g k) =
          g 0 + (-1 : ℂ) ^ (N - 1) * g (N - 1) +
            ∑ k ∈ Finset.range (N - 1), (-1 : ℂ) ^ k * fwdDiff1 g k) ∧
      (∀ (g : ℕ → ℂ) (N : ℕ), 2 ≤ N →
        4 * (∑ k ∈ Finset.range N, (-1 : ℂ) ^ k * g k) =
          2 * g 0 + 2 * (-1 : ℂ) ^ (N - 1) * g (N - 1) +
            fwdDiff1 g 0 + (-1 : ℂ) ^ (N - 2) * fwdDiff1 g (N - 2) +
            ∑ k ∈ Finset.range (N - 2), (-1 : ℂ) ^ k * fwdDiff2 g k) ∧
      (∀ (g : ℕ → ℂ) (N : ℕ), 2 ≤ N →
        Complex.abs (∑ k ∈ Finset.range N, (-1 : ℂ) ^ k * g k) ≤
          (1 / 2 : ℝ) * Complex.abs (g 0) + (1 / 2 : ℝ) * Complex.abs (g (N - 1)) +
            (1 / 4 : ℝ) * Complex.abs (fwdDiff1 g 0) +
            (1 / 4 : ℝ) * Complex.abs (fwdDiff1 g (N - 2)) +
            (1 / 4 : ℝ) * ∑ k ∈ Finset.range (N - 2), Complex.abs (fwdDiff2 g k))) ∧
    ((∀ r : ℝ, seedSecondOrderPoly r = -(9 / 4 : ℝ) * r + r ^ 2 * (r ^ 2 - 7 * r + 41 / 4)) ∧
      (∀ h : ℝ,
        (9 / 4 : ℝ) * h + (41 / 4 : ℝ) * h * (h - 1) +
          7 * h * (h - 1) * (h - 2) + h * (h - 1) * (h - 2) * (h - 3) =
          h ^ 2 * (2 * h + 1) ^ 2 / 4) ∧
      ((-(9 / 4 : ℝ) * (1 / 2 : ℝ) * (3 / 4 : ℝ) = -(27 / 32 : ℝ)) ∧
        (((4 * 25 : ℚ) / (4 * 2 * 4)) * (1 - 1 / 16 : ℚ) = (375 / 128 : ℚ)) ∧
        ((-(9 * 49 : ℚ) / (4 * 6 * 8)) * (1 - 1 / 64 : ℚ) = -(9261 / 4096 : ℚ)) ∧
        (((16 * 81 : ℚ) / (4 * 24 * 16)) * (1 - 1 / 256 : ℚ) = (6885 / 8192 : ℚ))) ∧
      (∀ u : ℝ,
        -(9 / 4 : ℝ) * ((RiemannScope.tau / 2) * u ^ 2) * (1 - (2 : ℝ) ^ (-(2 : ℤ))) =
          -(27 / 32 : ℝ) * RiemannScope.tau * u ^ 2)) ∧
    (∀ ξ : ℝ, (1 : ℂ) - (2 : ℂ) ^ ((1 / 2 : ℂ) + Complex.I * (ξ : ℂ)) ≠ 0) ∧
    (∀ {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
      (V_hat : ℝ → E) (η_line : ℝ → ℂ),
      Continuous V_hat →
      (∀ ξ : ℝ, η_line ξ • V_hat ξ = 0) →
      Dense {ξ : ℝ | η_line ξ ≠ 0} →
      ∀ ξ : ℝ, V_hat ξ = 0) ∧
    (∀ (x C : ℝ), 0 ≤ x → (∀ N : ℕ, 1 ≤ N → x ≤ C / (N : ℝ)) → x = 0) := by
  refine ⟨⟨single_abel_alternating_tc066_aux, double_abel_alternating_tc066_aux, ?_⟩,
    ⟨?_, ?_, ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩, ?_⟩, ?_, ?_, ?_⟩
  · -- Part 1c: Two-difference triangle-inequality upper bound
    intro g N hN
    have h4 := double_abel_alternating_tc066_aux g N hN
    have h_abs_lhs :
        Complex.abs (4 * (∑ k ∈ Finset.range N, (-1 : ℂ) ^ k * g k)) =
          4 * Complex.abs (∑ k ∈ Finset.range N, (-1 : ℂ) ^ k * g k) := by
      rw [map_mul]
      have h4c : Complex.abs (4 : ℂ) = 4 := by norm_num
      rw [h4c]
    have h_sgn_abs : ∀ m : ℕ, Complex.abs ((-1 : ℂ) ^ m) = 1 := by
      intro m; rw [map_pow]; norm_num
    have h_sum_tri :
        Complex.abs (∑ k ∈ Finset.range (N - 2), (-1 : ℂ) ^ k * fwdDiff2 g k) ≤
          ∑ k ∈ Finset.range (N - 2), Complex.abs (fwdDiff2 g k) := by
      calc
        Complex.abs (∑ k ∈ Finset.range (N - 2), (-1 : ℂ) ^ k * fwdDiff2 g k)
          ≤ ∑ k ∈ Finset.range (N - 2), Complex.abs ((-1 : ℂ) ^ k * fwdDiff2 g k) :=
            AbsoluteValue.sum_le Complex.abs _ _
        _ = ∑ k ∈ Finset.range (N - 2), Complex.abs (fwdDiff2 g k) := by
            apply Finset.sum_congr rfl
            intro k _; rw [map_mul, h_sgn_abs, one_mul]
    have h_tri1 := Complex.abs.add_le
      (2 * g 0 + 2 * (-1 : ℂ) ^ (N - 1) * g (N - 1) + fwdDiff1 g 0 + (-1 : ℂ) ^ (N - 2) * fwdDiff1 g (N - 2))
      (∑ k ∈ Finset.range (N - 2), (-1 : ℂ) ^ k * fwdDiff2 g k)
    have h_tri2 := Complex.abs.add_le
      (2 * g 0 + 2 * (-1 : ℂ) ^ (N - 1) * g (N - 1) + fwdDiff1 g 0)
      ((-1 : ℂ) ^ (N - 2) * fwdDiff1 g (N - 2))
    have h_tri3 := Complex.abs.add_le
      (2 * g 0 + 2 * (-1 : ℂ) ^ (N - 1) * g (N - 1))
      (fwdDiff1 g 0)
    have h_tri4 := Complex.abs.add_le
      (2 * g 0)
      (2 * (-1 : ℂ) ^ (N - 1) * g (N - 1))
    have h2g0 : Complex.abs (2 * g 0) = 2 * Complex.abs (g 0) := by
      rw [map_mul]; norm_num
    have h2gN : Complex.abs (2 * (-1 : ℂ) ^ (N - 1) * g (N - 1)) = 2 * Complex.abs (g (N - 1)) := by
      rw [map_mul, map_mul, h_sgn_abs]; norm_num
    have hdN : Complex.abs ((-1 : ℂ) ^ (N - 2) * fwdDiff1 g (N - 2)) = Complex.abs (fwdDiff1 g (N - 2)) := by
      rw [map_mul, h_sgn_abs, one_mul]
    have h_bound4 :
        4 * Complex.abs (∑ k ∈ Finset.range N, (-1 : ℂ) ^ k * g k) ≤
          2 * Complex.abs (g 0) + 2 * Complex.abs (g (N - 1)) +
            Complex.abs (fwdDiff1 g 0) + Complex.abs (fwdDiff1 g (N - 2)) +
            ∑ k ∈ Finset.range (N - 2), Complex.abs (fwdDiff2 g k) := by
      rw [← h_abs_lhs, h4]
      linarith [h_tri1, h_tri2, h_tri3, h_tri4, h2g0, h2gN, hdN, h_sum_tri]
    linarith
  · -- Part 2a: seedSecondOrderPoly expansion
    intro r
    unfold seedSecondOrderPoly
    ring
  · -- Part 2b: All-h seed Taylor polynomial identity
    intro h
    ring
  · -- Part 2d: Leading physical coefficient -(27/32) * tau * u^2
    intro u
    have h2 : (1 - (2 : ℝ) ^ (-(2 : ℤ))) = (3 / 4 : ℝ) := by norm_num
    rw [h2]
    ring
  · -- Part 3: 1 - 2^(1/2 + i*ξ) ≠ 0 on all of ℝ
    intro ξ h_eq
    have h_pow_eq : (2 : ℂ) ^ ((1 / 2 : ℂ) + Complex.I * (ξ : ℂ)) = 1 :=
      (sub_eq_zero.mp h_eq).symm
    have h_abs :
        Complex.abs ((2 : ℂ) ^ ((1 / 2 : ℂ) + Complex.I * (ξ : ℂ))) = Real.sqrt 2 := by
      have h2_ne : (2 : ℂ) ≠ 0 := two_ne_zero
      rw [Complex.cpow_def_of_ne_zero h2_ne, Complex.abs_exp]
      have hlog2 : Complex.log (2 : ℂ) = (Real.log 2 : ℂ) := by
        rw [show (2 : ℂ) = ((2 : ℝ) : ℂ) by norm_num, Complex.ofReal_log (by norm_num)]
      rw [hlog2]
      have hre :
          ((Real.log 2 : ℂ) * ((1 / 2 : ℂ) + Complex.I * (ξ : ℂ))).re =
            (1 / 2 : ℝ) * Real.log 2 := by
        rw [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, Complex.add_re,
          Complex.mul_re, Complex.I_re, Complex.I_im, Complex.ofReal_re, Complex.ofReal_im]
        norm_num
        ring
      rw [hre, Real.sqrt_eq_rpow, Real.rpow_def_of_pos (by norm_num : (0 : ℝ) < 2)]
      congr 1
      ring
    have h_one : Complex.abs ((2 : ℂ) ^ ((1 / 2 : ℂ) + Complex.I * (ξ : ℂ))) = 1 := by
      rw [h_pow_eq, map_one]
    have h_sqrt2_eq1 : Real.sqrt 2 = 1 := by linarith
    have h_sq : (Real.sqrt 2) ^ 2 = 1 ^ 2 := congr_arg (fun t => t ^ 2) h_sqrt2_eq1
    rw [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)] at h_sq
    norm_num at h_sq
  · -- Part 4: Continuous dense-support annihilator theorem
    intro E _ _ V_hat η_line hcont hann hdense ξ
    have h_eq_on : Set.EqOn V_hat (fun _ => (0 : E)) {t : ℝ | η_line t ≠ 0} := by
      intro t ht
      have h0 : η_line t • V_hat t = 0 := hann t
      exact (smul_eq_zero.mp h0).resolve_left ht
    have h_fun_eq : V_hat = fun _ => (0 : E) :=
      Continuous.ext_on hdense hcont continuous_const h_eq_on
    exact congr_fun h_fun_eq ξ
  · -- Part 5: Contraction squeeze
    intro x C hx hbound
    by_contra hx_ne
    have hx_pos : 0 < x := lt_of_le_of_ne hx (Ne.symm hx_ne)
    obtain ⟨N0, hN0⟩ := exists_nat_gt (max C 0 / x)
    let N : ℕ := max N0 1
    have hN1 : 1 ≤ N := le_max_right N0 1
    have hN_pos : (0 : ℝ) < (N : ℝ) := Nat.cast_pos.mpr hN1
    have h_lt : max C 0 / x < (N : ℝ) :=
      lt_of_lt_of_le hN0 (by exact_mod_cast le_max_left N0 1)
    have h_mul : max C 0 < (N : ℝ) * x := (div_lt_iff hx_pos).mp h_lt
    have h_xN : x * (N : ℝ) ≤ C := (le_div_iff hN_pos).mp (hbound N hN1)
    have h_C_le : C ≤ max C 0 := le_max_left C 0
    linarith

/-! ### Theorem 6: `H_0^*` Exact Rational Transform, Zero Integral, Pochhammer Re-Expansion, and Circularity Threshold (§7) -/

/-- **Theorem 6 (`TASK-TC-066` §7, `CONCRETE_ANALYTIC_IN_LEAN`)**:
    Derivation summary:
    - Substituting `α = v^(-1/2)` (`W = (1 + v)^2 / v`) into TC-042's closed-form
      `h_0(α) = autocorrelationSymmetricNumerator(W) / (512 (α + α^(-1))^(17/2))` yields the
      exact polynomial identity matching `512 (c_0, ..., c_6) = (-648, 58380, -765240, 3440745,
      -6787935, 6081075, -2027025)` and `v^(-5/4) h_0(v^(-1/2)) = H_0^*(v)` for all `v > 0`.
    - The exact rational sum `∑_{i=0}^6 c_i / (3/2 + i) = 0` vanishes identically in `ℚ` and `ℝ`,
      with exact rational endpoint coefficients `-c_i / (3/2 + i) = h0StarEndpointCoeffs i`;
      integrating term-by-term via `intervalIntegral` yields
      `∫_0^R H_0^*(v) dv = ∑_{i=0}^6 (-c_i / (3/2 + i)) (1 + R)^(-3/2 - i)` for all `R > 0`,
      converging to `0` as `R → ∞`, and giving the exact `X^(5/2)` finite-endpoint correction
      `X^(5/2) * (1/2) ∫_0^1 H_0^*(X^2 u) du = (X^(1/2) / 2) ∑_{i=0}^6 (-c_i / (3/2 + i)) (1 + X^2)^(-3/2 - i)`.
    - For `q = X^2 / (1 + X^2)`, `1 + X^2 u = (1 + X^2)(1 - q(1 - u))` yields
      `(1 + X^2 u)^(-b) = (1 + X^2)^(-b) (1 - q(1 - u))^(-b)` on `u ∈ [0, 1]`.
    - Circularity threshold arithmetic: for `w = (3 - z) / 2` (`z = x + i y`),
      `(w.re - 1) - 5/4 < -1 ↔ 1/2 < x`, and `(w.re - 1) + (-5/4 + ε) < -1 ↔ 1/2 + 2 ε < x`. -/
theorem h0_star_exact_rational_transform_zero_integral_pochhammer_and_circularity_tc066 :
    ((∀ v : ℝ,
        (-648 : ℝ) * (1 + v) ^ 6 + 58380 * v * (1 + v) ^ 4 -
            706860 * v ^ 2 * (1 + v) ^ 2 + 2027025 * v ^ 3 =
          ∑ i : Fin 7, ((h0StarScaledCoeffs i : ℚ) : ℝ) * (1 + v) ^ (6 - i.1)) ∧
      (∀ v : ℝ, 0 < v →
        v ^ (-(5 / 4 : ℝ)) * tc042AutocorrelationH0 (v ^ (-(1 / 2 : ℝ))) = h0StarKernel v)) ∧
    (((∀ i : Fin 7, -(h0StarScaledCoeffs i / 512) / ((3 / 2 : ℚ) + (i.1 : ℚ)) = h0StarEndpointCoeffs i) ∧
        (∑ i : Fin 7, h0StarScaledCoeffs i / ((3 / 2 : ℚ) + (i.1 : ℚ))) = 0 ∧
        (∑ i : Fin 7, h0StarCoeff i / (3 / 2 + (i.1 : ℝ))) = 0) ∧
      (∀ R : ℝ, 0 < R →
        (∫ v in (0 : ℝ)..R, h0StarKernel v) =
          -(∑ i : Fin 7,
              (h0StarCoeff i / (3 / 2 + (i.1 : ℝ))) * (1 + R) ^ (-(3 / 2 : ℝ) - (i.1 : ℝ)))) ∧
      Filter.Tendsto (fun R : ℝ => ∫ v in (0 : ℝ)..R, h0StarKernel v) Filter.atTop (nhds 0) ∧
      (∀ X : ℝ, 0 < X →
        X ^ (5 / 2 : ℝ) * ((1 / 2 : ℝ) * (∫ u in (0 : ℝ)..1, h0StarKernel (X ^ 2 * u))) =
          (X ^ (1 / 2 : ℝ) / 2) *
            (∑ i : Fin 7,
              ((h0StarEndpointCoeffs i : ℚ) : ℝ) *
                (1 + X ^ 2) ^ (-(3 / 2 : ℝ) - (i.1 : ℝ))))) ∧
    ((∀ (X u : ℝ),
        let q := X ^ 2 / (1 + X ^ 2)
        1 + X ^ 2 * u = (1 + X ^ 2) * (1 - q * (1 - u))) ∧
      (∀ (X u b : ℝ), 0 ≤ u → u ≤ 1 →
        let q := X ^ 2 / (1 + X ^ 2)
        (1 + X ^ 2 * u) ^ (-b) = (1 + X ^ 2) ^ (-b) * (1 - q * (1 - u)) ^ (-b)) ∧
      (∀ (b : ℝ) (m : ℕ),
        pochhammerOverFact b (m + 1) =
          ((b + (m : ℝ)) / ((m + 1 : ℕ) : ℝ)) * pochhammerOverFact b m)) ∧
    (∀ (x y : ℝ),
      let z : ℂ := (x : ℂ) + (y : ℂ) * Complex.I
      let w : ℂ := (3 - z) / 2
      w.re = (3 - x) / 2 ∧
        ((w.re - 1) - 5 / 4 < -1 ↔ 1 / 2 < x) ∧
        (∀ ε : ℝ, 0 < ε → ((w.re - 1) + (-(5 / 4 : ℝ) + ε) < -1 ↔ 1 / 2 + 2 * ε < x))) := by
  have h_poly :
      ∀ v : ℝ,
        (-648 : ℝ) * (1 + v) ^ 6 + 58380 * v * (1 + v) ^ 4 -
            706860 * v ^ 2 * (1 + v) ^ 2 + 2027025 * v ^ 3 =
          ∑ i : Fin 7, ((h0StarScaledCoeffs i : ℚ) : ℝ) * (1 + v) ^ (6 - i.1) := by
    intro v
    rw [Fin.sum_univ_seven]
    change (-648 : ℝ) * (1 + v) ^ 6 + 58380 * v * (1 + v) ^ 4 -
        706860 * v ^ 2 * (1 + v) ^ 2 + 2027025 * v ^ 3 =
      ((-648 : ℚ) : ℝ) * (1 + v) ^ 6 + ((58380 : ℚ) : ℝ) * (1 + v) ^ 5 +
        ((-765240 : ℚ) : ℝ) * (1 + v) ^ 4 + ((3440745 : ℚ) : ℝ) * (1 + v) ^ 3 +
        ((-6787935 : ℚ) : ℝ) * (1 + v) ^ 2 + ((6081075 : ℚ) : ℝ) * (1 + v) ^ 1 +
        ((-2027025 : ℚ) : ℝ) * (1 + v) ^ 0
    push_cast
    ring
  have h_ep_rat :
      ∀ i : Fin 7, -(h0StarScaledCoeffs i / 512) / ((3 / 2 : ℚ) + (i.1 : ℚ)) = h0StarEndpointCoeffs i := by
    rintro ⟨i, hi⟩
    interval_cases i
    · change -((-648 : ℚ) / 512) / (3 / 2 + 0) = 27 / 32; norm_num
    · change -((58380 : ℚ) / 512) / (3 / 2 + 1) = -2919 / 64; norm_num
    · change -((-765240 : ℚ) / 512) / (3 / 2 + 2) = 13665 / 32; norm_num
    · change -((3440745 : ℚ) / 512) / (3 / 2 + 3) = -382305 / 256; norm_num
    · change -((-6787935 : ℚ) / 512) / (3 / 2 + 4) = 617085 / 256; norm_num
    · change -((6081075 : ℚ) / 512) / (3 / 2 + 5) = -467775 / 256; norm_num
    · change -((-2027025 : ℚ) / 512) / (3 / 2 + 6) = 135135 / 256; norm_num
  have h_rat_zero : (∑ i : Fin 7, h0StarScaledCoeffs i / ((3 / 2 : ℚ) + (i.1 : ℚ))) = 0 := by
    rw [Fin.sum_univ_seven]
    change (-648 : ℚ) / (3 / 2 + 0) + 58380 / (3 / 2 + 1) + (-765240) / (3 / 2 + 2) +
        3440745 / (3 / 2 + 3) + (-6787935) / (3 / 2 + 4) + 6081075 / (3 / 2 + 5) +
        (-2027025) / (3 / 2 + 6) = 0
    norm_num
  have h_real_zero : (∑ i : Fin 7, h0StarCoeff i / (3 / 2 + (i.1 : ℝ))) = 0 := by
    have h_cast : (∑ i : Fin 7, ((h0StarScaledCoeffs i : ℚ) : ℝ) / (3 / 2 + (i.1 : ℝ))) = 0 := by
      have hq := congr_arg (fun r : ℚ => (r : ℝ)) h_rat_zero
      push_cast at hq
      exact hq
    unfold h0StarCoeff
    have h_rew :
        (∑ i : Fin 7, ((h0StarScaledCoeffs i : ℚ) : ℝ) / 512 / (3 / 2 + (i.1 : ℝ))) =
          (1 / 512 : ℝ) * ∑ i : Fin 7, ((h0StarScaledCoeffs i : ℚ) : ℝ) / (3 / 2 + (i.1 : ℝ)) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _; ring
    rw [h_rew, h_cast, mul_zero]
  have h_int_R :
      ∀ R : ℝ, 0 < R →
        (∫ v in (0 : ℝ)..R, h0StarKernel v) =
          -(∑ i : Fin 7,
              (h0StarCoeff i / (3 / 2 + (i.1 : ℝ))) * (1 + R) ^ (-(3 / 2 : ℝ) - (i.1 : ℝ))) := by
    intro R hR
    have hle : (0 : ℝ) ≤ R := le_of_lt hR
    have h_term :
        ∀ i : Fin 7,
          (∫ v in (0 : ℝ)..R, h0StarCoeff i * (1 + v) ^ (-(5 / 2 : ℝ) - (i.1 : ℝ))) =
            h0StarCoeff i / (3 / 2 + (i.1 : ℝ)) -
              (h0StarCoeff i / (3 / 2 + (i.1 : ℝ))) * (1 + R) ^ (-(3 / 2 : ℝ) - (i.1 : ℝ)) := by
      intro i
      let F_i : ℝ → ℝ := fun v =>
        -(h0StarCoeff i / (3 / 2 + (i.1 : ℝ))) * (1 + v) ^ (-(3 / 2 : ℝ) - (i.1 : ℝ))
      have h_deriv :
          ∀ v ∈ Set.uIcc (0 : ℝ) R,
            HasDerivAt F_i (h0StarCoeff i * (1 + v) ^ (-(5 / 2 : ℝ) - (i.1 : ℝ))) v := by
        intro v hv
        rw [Set.uIcc_of_le hle, Set.mem_Icc] at hv
        have h1v_pos : 0 < 1 + v := by linarith
        have hlin : HasDerivAt (fun x : ℝ => 1 + x) 1 v := by
          simpa using (hasDerivAt_const v (1 : ℝ)).add (hasDerivAt_id v)
        have hrpow := hlin.rpow_const (Or.inl (ne_of_gt h1v_pos)) (p := -(3 / 2 : ℝ) - (i.1 : ℝ))
        have hmul := hrpow.const_mul (-(h0StarCoeff i / (3 / 2 + (i.1 : ℝ))))
        have hexp : -(3 / 2 : ℝ) - (i.1 : ℝ) - 1 = -(5 / 2 : ℝ) - (i.1 : ℝ) := by ring
        rw [hexp] at hmul
        have hden_ne : (3 / 2 + (i.1 : ℝ)) ≠ 0 := by positivity
        convert hmul using 1
        field_simp [hden_ne]
        ring
      have h_int_i :
          IntervalIntegrable (fun v : ℝ => h0StarCoeff i * (1 + v) ^ (-(5 / 2 : ℝ) - (i.1 : ℝ)))
            volume 0 R := by
        have hc : ContinuousOn (fun v : ℝ => h0StarCoeff i * (1 + v) ^ (-(5 / 2 : ℝ) - (i.1 : ℝ)))
            (Set.uIcc 0 R) := by
          apply continuousOn_const.mul
          apply ContinuousOn.rpow_const (continuousOn_const.add continuousOn_id)
          intro v hv
          rw [Set.uIcc_of_le hle, Set.mem_Icc] at hv
          left; simp only [id_eq]; linarith [hv.1]
        exact hc.intervalIntegrable
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt h_deriv h_int_i]
      dsimp [F_i]
      rw [add_zero, Real.one_rpow, mul_one]
      ring
    unfold h0StarKernel
    rw [intervalIntegral.integral_finset_sum]
    · rw [Finset.sum_congr rfl (fun i _ => h_term i), Finset.sum_sub_distrib, h_real_zero, zero_sub]
    · intro i _
      have hc : ContinuousOn (fun v : ℝ => h0StarCoeff i * (1 + v) ^ (-(5 / 2 : ℝ) - (i.1 : ℝ)))
          (Set.uIcc 0 R) := by
        apply continuousOn_const.mul
        apply ContinuousOn.rpow_const (continuousOn_const.add continuousOn_id)
        intro v hv
        rw [Set.uIcc_of_le hle, Set.mem_Icc] at hv
        left; simp only [id_eq]; linarith [hv.1]
      exact hc.intervalIntegrable
  refine ⟨⟨h_poly, ?_⟩, ⟨⟨h_ep_rat, h_rat_zero, h_real_zero⟩, h_int_R, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ?_⟩
  · -- Part 1b: v^(-5/4) * h_0(v^(-1/2)) = H_0^*(v) for v > 0
    intro v hv
    have hv_ne : v ≠ 0 := ne_of_gt hv
    have h1v_pos : 0 < 1 + v := by linarith
    have h_alpha_sum : v ^ (-(1 / 2 : ℝ)) + (v ^ (-(1 / 2 : ℝ)))⁻¹ = v ^ (-(1 / 2 : ℝ)) * (1 + v) := by
      rw [← Real.rpow_neg (le_of_lt hv), neg_neg]
      have h_mul_v : v ^ (-(1 / 2 : ℝ)) * v = v ^ (1 / 2 : ℝ) := by
        nth_rw 2 [← Real.rpow_one v]
        rw [← Real.rpow_add hv]
        norm_num
      linarith
    have h_W : (v ^ (-(1 / 2 : ℝ)) + (v ^ (-(1 / 2 : ℝ)))⁻¹) ^ 2 = (1 + v) ^ 2 / v := by
      rw [h_alpha_sum, mul_pow, ← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hv)]
      norm_num
      rw [Real.rpow_neg_one]
      ring
    have h_den :
        (v ^ (-(1 / 2 : ℝ)) + (v ^ (-(1 / 2 : ℝ)))⁻¹) ^ (17 / 2 : ℝ) =
          v ^ (-(17 / 4 : ℝ)) * (1 + v) ^ (17 / 2 : ℝ) := by
      rw [h_alpha_sum, Real.mul_rpow (Real.rpow_nonneg (le_of_lt hv) _) (le_of_lt h1v_pos),
        ← Real.rpow_mul (le_of_lt hv)]
      norm_num
    have h_v3 : v ^ (-(5 / 4 : ℝ)) / v ^ (-(17 / 4 : ℝ)) = v ^ 3 := by
      rw [← Real.rpow_sub hv]
      norm_num
      exact_mod_cast Real.rpow_natCast v 3
    have h_num_v3 :
        v ^ 3 * autocorrelationSymmetricNumerator ((1 + v) ^ 2 / v) =
          (-648 : ℝ) * (1 + v) ^ 6 + 58380 * v * (1 + v) ^ 4 -
            706860 * v ^ 2 * (1 + v) ^ 2 + 2027025 * v ^ 3 := by
      unfold autocorrelationSymmetricNumerator
      field_simp [hv_ne]
      ring
    unfold tc042AutocorrelationH0 h0StarKernel h0StarCoeff
    rw [h_W, h_den]
    have h_rearr :
        v ^ (-(5 / 4 : ℝ)) *
            (autocorrelationSymmetricNumerator ((1 + v) ^ 2 / v) /
              (512 * (v ^ (-(17 / 4 : ℝ)) * (1 + v) ^ (17 / 2 : ℝ)))) =
          (v ^ (-(5 / 4 : ℝ)) / v ^ (-(17 / 4 : ℝ))) *
            autocorrelationSymmetricNumerator ((1 + v) ^ 2 / v) /
              (512 * (1 + v) ^ (17 / 2 : ℝ)) := by
      have hv17_ne : v ^ (-(17 / 4 : ℝ)) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos hv _)
      have h1v17_ne : (1 + v) ^ (17 / 2 : ℝ) ≠ 0 := ne_of_gt (Real.rpow_pos_of_pos h1v_pos _)
      field_simp [hv17_ne, h1v17_ne]
      exact Or.inl (by ring)
    rw [h_rearr, h_v3, h_num_v3, h_poly v, Finset.sum_div]
    apply Finset.sum_congr rfl
    intro i _
    have h_pow_div :
        (1 + v) ^ (6 - i.1) / (1 + v) ^ (17 / 2 : ℝ) = (1 + v) ^ (-(5 / 2 : ℝ) - (i.1 : ℝ)) := by
      rw [← Real.rpow_natCast (1 + v) (6 - i.1), ← Real.rpow_sub h1v_pos]
      congr 1
      have hi_le : i.1 ≤ 6 := Nat.lt_succ_iff.mp i.2
      rw [Nat.cast_sub hi_le]
      push_cast
      ring
    calc
      ((h0StarScaledCoeffs i : ℚ) : ℝ) * (1 + v) ^ (6 - i.1) / (512 * (1 + v) ^ (17 / 2 : ℝ))
        = (((h0StarScaledCoeffs i : ℚ) : ℝ) / 512) *
            ((1 + v) ^ (6 - i.1) / (1 + v) ^ (17 / 2 : ℝ)) := by ring
      _ = (((h0StarScaledCoeffs i : ℚ) : ℝ) / 512) * (1 + v) ^ (-(5 / 2 : ℝ) - (i.1 : ℝ)) := by
          rw [h_pow_div]
  · -- Part 2c: ∫_0^R H_0^*(v) dv → 0 as R → ∞
    have h_ev :
        (fun R : ℝ => ∫ v in (0 : ℝ)..R, h0StarKernel v) =ᶠ[Filter.atTop]
          fun R : ℝ =>
            -(∑ i : Fin 7,
              (h0StarCoeff i / (3 / 2 + (i.1 : ℝ))) * (1 + R) ^ (-(3 / 2 : ℝ) - (i.1 : ℝ))) := by
      filter_upwards [Filter.eventually_gt_atTop (0 : ℝ)] with R hR
      exact h_int_R R hR
    rw [Filter.tendsto_congr' h_ev]
    have h_each :
        ∀ i : Fin 7,
          Filter.Tendsto
            (fun R : ℝ =>
              (h0StarCoeff i / (3 / 2 + (i.1 : ℝ))) * (1 + R) ^ (-(3 / 2 : ℝ) - (i.1 : ℝ)))
            Filter.atTop (nhds 0) := by
      intro i
      have h_1add : Filter.Tendsto (fun R : ℝ => 1 + R) Filter.atTop Filter.atTop :=
        Filter.tendsto_atTop_add_const_left Filter.atTop 1 Filter.tendsto_id
      have h_rpow_eq :
          (fun R : ℝ => (1 + R) ^ (-(3 / 2 : ℝ) - (i.1 : ℝ))) =
            (fun x : ℝ => x ^ (-(3 / 2 + (i.1 : ℝ)))) ∘ (fun R : ℝ => 1 + R) := by
        ext R
        simp only [Function.comp]
        congr 1
        ring
      have h_rpow :
          Filter.Tendsto (fun R : ℝ => (1 + R) ^ (-(3 / 2 : ℝ) - (i.1 : ℝ)))
            Filter.atTop (nhds 0) := by
        rw [h_rpow_eq]
        exact (tendsto_rpow_neg_atTop (show 0 < 3 / 2 + (i.1 : ℝ) by positivity)).comp h_1add
      simpa using h_rpow.const_mul (h0StarCoeff i / (3 / 2 + (i.1 : ℝ)))
    have h_sum := tendsto_finset_sum (Finset.univ : Finset (Fin 7)) (fun i _ => h_each i)
    simpa using h_sum.neg
  · -- Part 2d: Exact X^(5/2) finite-endpoint correction with exact rational coefficients
    intro X hX
    have hX2_pos : 0 < X ^ 2 := sq_pos_of_pos hX
    have hX2_ne : X ^ 2 ≠ 0 := ne_of_gt hX2_pos
    have h_sub := intervalIntegral.integral_comp_mul_left h0StarKernel hX2_ne (a := (0 : ℝ)) (b := 1)
    rw [mul_zero, mul_one, smul_eq_mul, h_int_R (X ^ 2) hX2_pos] at h_sub
    have h_coeff_eq :
        ∀ i : Fin 7,
          -(h0StarCoeff i / (3 / 2 + (i.1 : ℝ))) = ((h0StarEndpointCoeffs i : ℚ) : ℝ) := by
      intro i
      have hq := congr_arg (fun r : ℚ => (r : ℝ)) (h_ep_rat i)
      unfold h0StarCoeff
      push_cast at hq
      linarith [show -(((h0StarScaledCoeffs i : ℚ) : ℝ) / 512 / (3 / 2 + (i.1 : ℝ))) =
        -(((h0StarScaledCoeffs i : ℚ) : ℝ) / 512) / (3 / 2 + (i.1 : ℝ)) by ring]
    have h_sum_neg :
        -(∑ i : Fin 7,
            (h0StarCoeff i / (3 / 2 + (i.1 : ℝ))) * (1 + X ^ 2) ^ (-(3 / 2 : ℝ) - (i.1 : ℝ))) =
          ∑ i : Fin 7,
            ((h0StarEndpointCoeffs i : ℚ) : ℝ) * (1 + X ^ 2) ^ (-(3 / 2 : ℝ) - (i.1 : ℝ)) := by
      rw [← Finset.sum_neg_distrib]
      apply Finset.sum_congr rfl
      intro i _
      rw [← h_coeff_eq i]
      ring
    have h_X_ratio : X ^ (5 / 2 : ℝ) * (X ^ 2)⁻¹ = X ^ (1 / 2 : ℝ) := by
      rw [← Real.rpow_natCast X 2, ← Real.rpow_neg (le_of_lt hX), ← Real.rpow_add hX]
      norm_num
    rw [h_sub, h_sum_neg]
    calc
      X ^ (5 / 2 : ℝ) *
          (1 / 2 * ((X ^ 2)⁻¹ *
            ∑ i : Fin 7,
              ((h0StarEndpointCoeffs i : ℚ) : ℝ) * (1 + X ^ 2) ^ (-(3 / 2 : ℝ) - (i.1 : ℝ))))
        = (X ^ (5 / 2 : ℝ) * (X ^ 2)⁻¹ / 2) *
            ∑ i : Fin 7,
              ((h0StarEndpointCoeffs i : ℚ) : ℝ) * (1 + X ^ 2) ^ (-(3 / 2 : ℝ) - (i.1 : ℝ)) := by ring
      _ = (X ^ (1 / 2 : ℝ) / 2) *
            ∑ i : Fin 7,
              ((h0StarEndpointCoeffs i : ℚ) : ℝ) * (1 + X ^ 2) ^ (-(3 / 2 : ℝ) - (i.1 : ℝ)) := by
          rw [h_X_ratio]
  · -- Part 3a: 1 + X^2 u = (1 + X^2) (1 - q (1 - u))
    intro X u q
    have hden : 1 + X ^ 2 ≠ 0 := by positivity
    dsimp [q]
    field_simp [hden]
    ring
  · -- Part 3b: (1 + X^2 u)^(-b) = (1 + X^2)^(-b) (1 - q (1 - u))^(-b)
    intro X u b hu0 _hu1 q
    have hden_pos : 0 < 1 + X ^ 2 := by positivity
    have h1q_nonneg : 0 ≤ 1 - q * (1 - u) := by
      dsimp [q]
      have h_alg : 1 - X ^ 2 / (1 + X ^ 2) * (1 - u) = (1 + X ^ 2 * u) / (1 + X ^ 2) := by
        field_simp [ne_of_gt hden_pos]; ring
      rw [h_alg]
      exact div_nonneg (by nlinarith [sq_nonneg X]) (le_of_lt hden_pos)
    have h_id : 1 + X ^ 2 * u = (1 + X ^ 2) * (1 - q * (1 - u)) := by
      dsimp [q]; field_simp [ne_of_gt hden_pos]; ring
    rw [h_id, Real.mul_rpow (le_of_lt hden_pos) h1q_nonneg]
  · -- Part 3c: Pochhammer ratio recurrence
    intro b m
    rfl
  · -- Part 4: Circularity convergence-abscissa threshold arithmetic
    intro x y z w
    have hw_re : w.re = (3 - x) / 2 := by
      dsimp [w, z]
      simp [Complex.sub_re, Complex.add_re, Complex.mul_re]
    refine ⟨hw_re, ?_, ?_⟩
    · rw [hw_re]; constructor <;> intro h <;> linarith
    · intro ε _; rw [hw_re]; constructor <;> intro h <;> linarith

/-! ### Theorem 7: Grade-Zero Pullback, Base-Change Homogeneity, Large-Prime Sign-Flip Control, and Conditional Transcendence Firewall (§8) -/

/-- **Theorem 7 (`TASK-TC-066` §8, `UNCONDITIONAL_FINITE_ARITHMETIC` & `CONDITIONAL_IMPLICATION`)**:
    Derivation summary:
    - **Base-change / Grade-0 pullback**: For any base `b > 1` and real grade `K : ℝ`,
      `b ^ K = tau ^ (K * (log b / log tau))`. Hence any post-conversion observable `W(b^K)`
      depends on the base `b` purely through a linear grade rescaling, yielding no `tau`-specific
      rigidity.
    - **Rational vs. irrational-algebraic grade exponents**: For rational `K = p / q` (`q > 0`),
      `(tau ^ (p / q)) ^ q = tau ^ p`, so `tau ^ K` is algebraic over `ℚ(tau)`; whereas for
      irrational algebraic `K` no elementary rational power collapse occurs.
    - **Altered large-prime arithmetic control**: `largePrimeFlipSeq P0` equals `+1` on every
      `1 ≤ n ≤ P0`, is completely multiplicative on `ℕ_{≥ 1}`, and equals `-1` at every prime
      `p > P0` (modeling the altered Liouville control preserving all finite `≤ P0` identities
      while introducing a `z = 1` pole).
    - **Conditional transcendence-separation firewall**: Even assuming a universal base-separation
      property `P_sep`, separation alone is logically consistent with the existence of an
      off-critical displacement `δ ≠ 0` unless an explicit bridge implication `H → ¬ P_sep` is
      established. -/
theorem grade_zero_pullback_base_change_and_transcendence_separation_firewall_tc066 :
    (∀ (b K : ℝ), 1 < b →
      b ^ K = RiemannScope.tau ^ (K * (Real.log b / Real.log RiemannScope.tau)) ∧
        ∀ (W : ℝ → ℝ), W (b ^ K) = W (RiemannScope.tau ^ (K * (Real.log b / Real.log RiemannScope.tau)))) ∧
    (∀ (p : ℤ) (q : ℕ), 1 ≤ q →
      (RiemannScope.tau ^ ((p : ℝ) / (q : ℝ))) ^ q = RiemannScope.tau ^ (p : ℝ)) ∧
    ((∀ (P0 n : ℕ), 1 ≤ n → n ≤ P0 → largePrimeFlipSeq P0 n = 1) ∧
      (∀ (P0 p : ℕ), Nat.Prime p → P0 < p → largePrimeFlipSeq P0 p = -1) ∧
      (∀ (P0 a b : ℕ), 1 ≤ a → 1 ≤ b →
        largePrimeFlipSeq P0 (a * b) = largePrimeFlipSeq P0 a * largePrimeFlipSeq P0 b)) ∧
    ((∀ (P_sep : Prop), P_sep → ∃ δ : ℝ, δ ≠ 0 ∧ P_sep) ∧
      (∀ (H P_sep : Prop), P_sep → (H → ¬ P_sep) → ¬ H)) := by
  have hlog_tau_ne : Real.log RiemannScope.tau ≠ 0 :=
    ne_of_gt (Real.log_pos tau_gt_one_tc066_aux)
  refine ⟨?_, ?_, ⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · -- Part 1: General base b > 1 pullback to tau
    intro b K hb
    have hb_pos : 0 < b := lt_trans zero_lt_one hb
    have h_eq : b ^ K = RiemannScope.tau ^ (K * (Real.log b / Real.log RiemannScope.tau)) := by
      rw [Real.rpow_def_of_pos hb_pos, Real.rpow_def_of_pos tau_pos]
      congr 1
      field_simp [hlog_tau_ne]
      ring
    exact ⟨h_eq, fun W => by rw [h_eq]⟩
  · -- Part 2: Rational grade power collapse (tau^(p/q))^q = tau^p
    intro p q hq
    have hq_ne : (q : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt tau_pos)]
    congr 1
    field_simp [hq_ne]
  · -- Part 3a: largePrimeFlipSeq agrees with 1 on 1 ≤ n ≤ P0
    intro P0 n hn1 hnP0
    have hn_ne : n ≠ 0 := by omega
    unfold largePrimeFlipSeq
    rw [if_neg hn_ne]
    have h_emp : n.primeFactors.filter (fun p => P0 < p) = ∅ := by
      rw [Finset.filter_eq_empty_iff]
      intro p hp
      have hp_le : p ≤ n := Nat.le_of_dvd hn1 (Nat.dvd_of_mem_primeFactors hp)
      omega
    rw [h_emp, Finset.sum_empty, pow_zero]
  · -- Part 3b: largePrimeFlipSeq flips sign at every prime p > P0
    intro P0 p hp hgt
    unfold largePrimeFlipSeq
    rw [if_neg hp.ne_zero, hp.primeFactors]
    have h_filt : ({p} : Finset ℕ).filter (fun q => P0 < q) = {p} := by
      ext q; simp only [Finset.mem_filter, Finset.mem_singleton]
      exact ⟨fun h => h.1, fun h => ⟨h, h ▸ hgt⟩⟩
    rw [h_filt, Finset.sum_singleton, hp.factorization_self, pow_one]
  · -- Part 3c: largePrimeFlipSeq is completely multiplicative on ℕ_{≥ 1}
    intro P0 a b ha hb
    have ha_ne : a ≠ 0 := by omega
    have hb_ne : b ≠ 0 := by omega
    have hab_ne : a * b ≠ 0 := mul_ne_zero ha_ne hb_ne
    unfold largePrimeFlipSeq
    rw [if_neg hab_ne, if_neg ha_ne, if_neg hb_ne, ← pow_add]
    congr 1
    have h_pf : (a * b).primeFactors = a.primeFactors ∪ b.primeFactors :=
      Nat.primeFactors_mul ha_ne hb_ne
    have h_fact : (a * b).factorization = a.factorization + b.factorization :=
      Nat.factorization_mul ha_ne hb_ne
    let U := (a.primeFactors ∪ b.primeFactors).filter (fun p => P0 < p)
    have h_sub_a : a.primeFactors.filter (fun p => P0 < p) ⊆ U :=
      Finset.filter_subset_filter _ (Finset.subset_union_left a.primeFactors b.primeFactors)
    have h_sub_b : b.primeFactors.filter (fun p => P0 < p) ⊆ U :=
      Finset.filter_subset_filter _ (Finset.subset_union_right a.primeFactors b.primeFactors)
    have h_ext_a :
        (∑ p ∈ a.primeFactors.filter (fun p => P0 < p), a.factorization p) =
          ∑ p ∈ U, a.factorization p := by
      apply Finset.sum_subset h_sub_a
      intro p hpU hp_not
      simp only [U, Finset.mem_filter, Finset.mem_union] at hpU hp_not
      have hp_not_a : p ∉ a.primeFactors := fun h => hp_not ⟨h, hpU.2⟩
      exact Finsupp.not_mem_support_iff.mp (by simpa [Nat.support_factorization] using hp_not_a)
    have h_ext_b :
        (∑ p ∈ b.primeFactors.filter (fun p => P0 < p), b.factorization p) =
          ∑ p ∈ U, b.factorization p := by
      apply Finset.sum_subset h_sub_b
      intro p hpU hp_not
      simp only [U, Finset.mem_filter, Finset.mem_union] at hpU hp_not
      have hp_not_b : p ∉ b.primeFactors := fun h => hp_not ⟨h, hpU.2⟩
      exact Finsupp.not_mem_support_iff.mp (by simpa [Nat.support_factorization] using hp_not_b)
    rw [h_pf, h_fact]
    change (∑ p ∈ U, (a.factorization + b.factorization) p) = _
    simp only [Finsupp.add_apply]
    rw [Finset.sum_add_distrib, h_ext_a, h_ext_b]
  · -- Part 4a: Separation alone is consistent with δ ≠ 0
    intro P_sep hP
    exact ⟨1 / 4, by norm_num, hP⟩
  · -- Part 4b: Contradiction requires an explicit bridge H → ¬ P_sep
    intro H P_sep hP h_bridge hH
    exact h_bridge hH hP

end RiemannScope
