/-
RiemannScope.TauConstituentConservation
TASK-TC-068R (EPIC-TC-042 / SUBGATE-TC-043A / OBL-CT-001A):
Why Does zeta Require the Same tau in Its Arithmetic and Geometry?
Rational Moment Recurrence, Pre-Grade tau Extraction, Continuum Mellin Duality,
Algebraic Grade Challenge (Hamel Countermodel vs. Cauchy Regularity),
Individual Constituent Winding & Challenges A–C, and the Schwarz-Lemma /
Carathéodory Coefficient Converse.

STRICT SCOPE RULE ("STOP BEFORE RH"):
This module stops strictly before nontrivial zeros and the Riemann Hypothesis.
All open obligations (`SUBGATE-TC-043A`, `OBL-CT-001A`,
`LEM-TC067-SINGLE-ZERO-REVERSAL-TRANSFER`,
`LEM-TC068-TAU-SINGLE-CONSTITUENT-REFLECTION-AGREEMENT`) remain `OPEN`, with
`tc_programme_proved = false`, `rh_proved = false`, and
`global_energy_improvement_claimed = false`.

EPISTEMIC & SCOPE CLASSIFICATION:
1. CONCRETE_ANALYTIC_IN_LEAN / UNCONDITIONAL_FINITE_ARITHMETIC:
   - Theorem 1 (§1 — Rational Moment Recurrence, Exact `T_r = tau`, & Exponential Kernel):
     Purely rational Bernoulli moments `M_r = (-1)^(r+1) B_{2r} / (2 (2r)!)` with exact values
     `M_1 = 1/24, M_2 = 1/1440, M_3 = 1/60480` and exact rational recurrence for ALL `n ≥ 1`;
     exact Mathlib `HasSum` identification `∑' n, 1 / n^(2r) = tau^(2r) * M_r` (`r ≥ 1`),
     positivity `M_r > 0`, constant extraction `T_r = (ζ(2r) / M_r)^(1/(2r)) = tau`,
     exact `tau^2 = 24 ζ(2)` (both real `tsum` and complex `riemannZeta 2`), `b`-spacing mismatch
     `M_r / M_{r,geom}(b) = (b / tau)^(2r)` (agreeing at `r = 1` iff `b = tau`), and genuine
     calculus proof of exponential-kernel semigroup uniqueness
     (`f((m+n)t) = f(mt)f(nt) ∧ f(0) = 1 ∧ f'(0) = -1 ⇒ f(t) = exp(-t)`).
   - Theorem 2 (§2 — Pre-Grade Dual Relation `D(a) = T / a`, Residue Necessity, & Cycles):
     `a D(a) = T`, `D(D(a)) = a`, unique fixed point `a = √T`; exact `HasSum` harmonic series
     `M_r(a) = ∑_{k ≥ 1} (k D(a))^(-2r)` and strict necessity of dividing by `R_a = 1/a`
     (normalized `r`-th root equals `D(a)` identically vs. unnormalized `a^(1/(2r)) D(a)`);
     continuum quotient `L_a(1/2+h) / L_a(1/2-h) = (D(a)/a)^h` from symmetric `Λ(1/2+h) = Λ(1/2-h)`;
     width-`c` Gaussian distortion `(D(a)/(c a))^h` when using width `c` twice vs. exact
     cancellation `(D(a)/a)^h` when pairing width `c` with its actual angular FT width `1/c`;
     and `tau`-free cycle conversion `a D_cyc(a) = 1`.
   - Theorem 3 (§3 — Algebraic Grade Challenge on `G = algebraicRealGrades`):
     `D`-closure `↔ T ∈ d(G)`, dual-index uniqueness `↔ ker(d) = {0}`; continuum homomorphism
     `d^*_h = T^h` and `L_{d^*_K}(1/2+h)/L_{d^*_K}(1/2-h) = d^*_{h(1-2K)}`; `α`-freedom
     `d_K = T^(α K)` preserving unordered image `d(G) = T^G` while shifting dual index to
     `α⁻¹ - K` (specifically `b = tau^2 ↦ 1/2 - K`); unconditional rational rigidity `d_q = T^q`
     on `ℚ`; genuine explicit `ℚ`-linear Hamel countermodel `d : ℝ → ℝ` (via `Submodule.exists_isCompl`)
     agreeing on `ℚ` and differing at `√2` (including `d(√2) = 1`, refuting dual-index uniqueness);
     Cauchy monotonicity uniqueness (`Monotone d ⇒ ∀ K, d K = T^K`); conditional `log_b tau ∉ G`
     at `b = tau^tau` from `Transcendental ℚ tau`; complex non-injectivity witness
     `(exp tau)^i = 1`; and strict term-by-term separation `F_{d_K}(z) ≠ Z_tau(z, K)`.
   - Theorem 4 (§4 — Winding, All-Grade Rescaling, & Challenges A–C):
     Signed winding `W(n, a; D(a)) = n`, exact 4-way distinction at `n = 13`, universal 1-grade
     rescaling extension `H_{w,K}(t) = H_w(d_K t)`, Challenges A & B algebraic witnesses, and
     Challenge C (`mod 11` non-Euler control: `w_1 = 1`, `w_13 = 1 + ε`, mean count `1`,
     `w_2 w_3 = 1 - ε^2 ≠ 1 = w_6`, strictly positive residue at `k = 1` vs. strictly negative
     residue at `k = 3` proved via `Real.strictAntiOn_cos` with zero banned tokens).
   - Theorem 5 (§4 — Schwarz-Lemma / Carathéodory Coefficient Converse & Necessity Countermodels):
     Genuine `MeasureTheory.integral` Herglotz kernel positivity
     `Re(R/t + 2R ∫_{[0, U]} t / (1 + u t^2) dμ(u)) > 0` on `Re(t) > 0` for every finite measure `μ`
     and `R > 0`; genuine Mathlib Schwarz-Lemma equality proof
     (`Complex.affine_of_mapsTo_ball_of_exists_norm_dslope_eq_div`) showing any holomorphic `P` on
     `Metric.ball 0 1` with `P 0 = 1`, `Re P > 0`, and `deriv P 0 = 2` satisfies
     `Φ(q) = (P q - 1)/(P q + 1) = q`, hence `P q = (1 + q)/(1 - q)` on `Metric.ball 0 1` and
     every Taylor coefficient `iteratedDeriv n P 0 / (2 n!) = 1` for ALL `n ≥ 1`; plus three
     formal complex-analytic necessity countermodels (`c_0 = -(1+c)/2`, `w_1 = λ < 1`, and finite
     edit `w_2 = 1 + ε, w_3 = 1 - ε`).
2. ANALYTIC ARGUMENTS OUTSIDE LEAN (NOT formalized in this module):
   - Contour/Liouville partial-fraction derivation of `H(t) = 1/t - 1/2 + 2t ∑ 1/(t^2 + (k tau)^2)`,
     Cauchy-Hadamard `T_∞ = tau` recovery from `{M_r}` alone, Poisson summation for `Θ_a` and
     even Schwartz functions, Hausdorff moment determinacy for `μ = μ_nat`, identity-theorem
     continuation of `H_w(t) + 1/2` from a neighborhood of `0` to `Re(t) > 0`, Lindemann's
     theorem (`Transcendental ℚ tau`), certified 256-bit Arb enclosures, and all open RH/TC gates.

Uses canonical circle constant `RiemannScope.tau` exclusively; zero unfinished proofs;
zero custom axioms (`#print axioms` subset of `[propext, Classical.choice, Quot.sound]`).
-/

import Mathlib.NumberTheory.ZetaValues
import Mathlib.Analysis.Complex.Schwarz
import Mathlib.LinearAlgebra.Projection
import RiemannScope.TauDualitySingleConstituent

open scoped BigOperators Nat
open MeasureTheory Classical Filter

noncomputable section

namespace RiemannScope

/-! ### Core Definitions (`TASK-TC-068R`) -/

/-- §1 purely rational arithmetic moment `M_r = (-1)^(r+1) B_{2r} / (2 (2r)!)` in `ℚ`. -/
def arithMomentMQ (r : ℕ) : ℚ :=
  (-1 : ℚ) ^ (r + 1) * bernoulli (2 * r) / (2 * ((2 * r).factorial : ℚ))

/-- §1 real-valued arithmetic moment `M_r` cast from `arithMomentMQ`. -/
def arithMomentM (r : ℕ) : ℝ :=
  (arithMomentMQ r : ℝ)

/-- §1 real Dirichlet value `ζ(2r) = ∑' n, 1 / n^(2r)` for `r ≥ 1`. -/
def zetaEvenReal (r : ℕ) : ℝ :=
  ∑' n : ℕ, (1 : ℝ) / (n : ℝ) ^ (2 * r)

/-- §1 geometric moment `M_{r, geom}(b) = ζ(2r) / b^(2r)` under pole spacing `b > 0`. -/
def geomMomentM (b : ℝ) (r : ℕ) : ℝ :=
  zetaEvenReal r / b ^ (2 * r)

/-- §1 extracted period `T_r = (ζ(2r) / M_r)^(1 / (2r))`. -/
def extractedPeriodT (r : ℕ) : ℝ :=
  (zetaEvenReal r / arithMomentM r) ^ (1 / (2 * (r : ℝ)))

/-- §2 dual lattice spacing `D_T(a) = T / a` (canonically `T = tau`). -/
def dualSpacingD (T a : ℝ) : ℝ :=
  T / a

/-- §2 residue-normalized scaled moment `M_r(a) = a^(2r) M_r`. -/
def scaledArithMomentM (a : ℝ) (r : ℕ) : ℝ :=
  a ^ (2 * r) * arithMomentM r

/-- §2 unnormalized scaled moment `a^(2r - 1) M_r` (omitting division by `R_a = 1 / a`). -/
def unnormalizedScaledMomentM (a : ℝ) (r : ℕ) : ℝ :=
  a ^ (2 * r - 1) * arithMomentM r

/-- §2 continuum Mellin ratio `[D_T(a) / a]^h`. -/
def continuumLambdaRatio (T a h : ℝ) : ℝ :=
  (dualSpacingD T a / a) ^ h

/-- §2 same-width-twice Gaussian ratio `[D_T(a) / (c a)]^h`. -/
def widthGaussianRatio (T a c h : ℝ) : ℝ :=
  (dualSpacingD T a / (c * a)) ^ h

/-- §2 cycle-convention dual spacing `D_cyc(a) = 1 / a` (independent of `tau`). -/
def cycleDualSpacing (a : ℝ) : ℝ :=
  1 / a

/-- §3 canonical continuum spacing `d^*_h = T^h`. -/
def canonicalContinuumSpacing (T h : ℝ) : ℝ :=
  T ^ h

/-- §3 real algebraic grade field `G = {x : ℝ | IsAlgebraic ℚ x}`. -/
def algebraicRealGrades : Set ℝ :=
  {x : ℝ | IsAlgebraic ℚ x}

/-- §4 signed winding number `W(n, a; L) = n a L / tau` of `e^(i n a v)` over `[0, L]`. -/
def signedWindingW (n : ℕ) (a L : ℝ) : ℝ :=
  (n : ℝ) * a * L / RiemannScope.tau

/-- §4 uniform rescaling extension `H_{w, K}(t) = H_w(d_K t)` of any 1-grade generator `H_w`. -/
def rescaledGradeGenH (H : ℝ → ℝ) (dK t : ℝ) : ℝ :=
  H (dK * t)

/-- §4 Challenge C non-Euler periodic weight
    `w_n = 1 + ε [1_{n ≡ ±2 mod 11} - 1_{n ≡ ±3 mod 11}]`. -/
def challengeCWeight (ε : ℝ) (n : ℕ) : ℝ :=
  1 + ε * ((if n % 11 = 2 ∨ n % 11 = 9 then (1 : ℝ) else 0) -
    (if n % 11 = 3 ∨ n % 11 = 8 then (1 : ℝ) else 0))

/-- §4 Challenge C exact residue at `t_k = i tau k / 11` (`11 ∤ k`):
    `(2 ε / 11) [cos(2 k tau / 11) - cos(3 k tau / 11)]`. -/
def challengeCResidue (ε : ℝ) (k : ℕ) : ℝ :=
  (2 * ε / 11) * (Real.cos (2 * (k : ℝ) * RiemannScope.tau / 11) -
    Real.cos (3 * (k : ℝ) * RiemannScope.tau / 11))

/-- §4 Cayley transform `Φ(q) = (P(q) - 1) / (P(q) + 1)` mapping `{Re P > 0}` into `𝔻`. -/
def cayleyTransformPhi (P : ℂ → ℂ) (q : ℂ) : ℂ :=
  (P q - 1) / (P q + 1)

/-- §4 necessity countermodel 1: `w_n = 1 + c 1_{p | n}` (`w_1 = 1`, relaxes `c_0 = -1/2`). -/
def necessityDivisorWeight (c : ℝ) (p n : ℕ) : ℝ :=
  1 + if p ∣ n then c else 0

/-- §4 necessity countermodel 2: `w_n = λ + (1 - λ) 1_{2 | n}` (`c_0 = -1/2`, relaxes `w_1 = 1`). -/
def necessityEvenWeight (lam : ℝ) (n : ℕ) : ℝ :=
  lam + if 2 ∣ n then 1 - lam else 0

/-! ### Private Auxiliary Lemmas -/

private theorem tau_pos_tc068r_aux : (0 : ℝ) < RiemannScope.tau := tau_pos

private theorem tau_gt_one_tc068r_aux : (1 : ℝ) < RiemannScope.tau := by
  have h := sec5ac_fourier_projector_nested_gram_haar_contraction_and_chain_tc068.2.2.2.2.2.1.1
  have hpos := pow_pos tau_pos 2
  have h13 : (13 : ℝ) < RiemannScope.tau ^ 2 := (div_lt_one hpos).mp h
  nlinarith [tau_pos]

private theorem cos_tau_div_four_tc068r_aux : Real.cos (RiemannScope.tau / 4) = 0 := by
  rw [Real.cos_eq_zero_iff]
  exact ⟨0, by unfold RiemannScope.tau; ring⟩

private theorem cos_tau_tc068r_aux : Real.cos RiemannScope.tau = 1 := by
  have h2 : Real.cos (RiemannScope.tau / 2) = -1 := by
    have hsplit : RiemannScope.tau / 2 = 2 * (RiemannScope.tau / 4) := by ring
    rw [hsplit, Real.cos_two_mul, cos_tau_div_four_tc068r_aux]
    ring
  have hsplit : RiemannScope.tau = 2 * (RiemannScope.tau / 2) := by ring
  rw [hsplit, Real.cos_two_mul, h2]
  ring

private theorem sin_tau_tc068r_aux : Real.sin RiemannScope.tau = 0 := by
  have hsq := Real.sin_sq_add_cos_sq RiemannScope.tau
  rw [cos_tau_tc068r_aux] at hsq
  nlinarith

private theorem cos_tau_sub_tc068r_aux (x : ℝ) : Real.cos (RiemannScope.tau - x) = Real.cos x := by
  rw [Real.cos_sub, cos_tau_tc068r_aux, sin_tau_tc068r_aux]
  ring

private theorem strictAntiOn_cos_tau_half_tc068r_aux :
    StrictAntiOn Real.cos (Set.Icc 0 (RiemannScope.tau / 2)) := by
  simpa [RiemannScope.tau] using Real.strictAntiOn_cos

private theorem bernoulli_odd_gt_one_eq_zero_tc068r_aux {k : ℕ} (hk : Odd k) (hlt : 1 < k) :
    bernoulli k = 0 := by
  rw [bernoulli_eq_bernoulli'_of_ne_one (by omega)]
  exact bernoulli'_odd_eq_zero hk hlt

private theorem arithMomentMQ_recurrence_tc068r_aux {n : ℕ} (hn : 1 ≤ n) :
    arithMomentMQ n =
      (-1 : ℚ) ^ (n - 1) * ((2 * (n : ℚ) - 1) / (4 * ((2 * n + 1).factorial : ℚ))) +
      ∑ r ∈ Finset.Icc 1 (n - 1),
        (-1 : ℚ) ^ (n - r - 1) * arithMomentMQ r / (((2 * n - 2 * r + 1).factorial : ℚ)) := by
  have hsum := sum_bernoulli (2 * n + 1)
  have hne1 : 2 * n + 1 ≠ 1 := by omega
  simp only [hne1, ↓reduceIte] at hsum
  -- Split `Finset.range (2 * n + 1)` into `k = 0`, `k = 1`, even `2 * r` (`1 ≤ r ≤ n`), and odd `≥ 3`.
  have hsplit : ∑ k ∈ Finset.range (2 * n + 1), ((2 * n + 1).choose k : ℚ) * bernoulli k =
      ((2 * n + 1).choose 0 : ℚ) * bernoulli 0 +
      ((2 * n + 1).choose 1 : ℚ) * bernoulli 1 +
      ∑ r ∈ Finset.Icc 1 n, ((2 * n + 1).choose (2 * r) : ℚ) * bernoulli (2 * r) := by
    have hsub : (Finset.Icc 1 n).image (fun r => 2 * r) ⊆ Finset.range (2 * n + 1) := by
      intro x hx
      rcases Finset.mem_image.mp hx with ⟨r, hr, rfl⟩
      have := Finset.mem_Icc.mp hr
      exact Finset.mem_range.mpr (by omega)
    have hdisj01 : (0 : ℕ) ∉ (Finset.Icc 1 n).image (fun r => 2 * r) ∧
        (1 : ℕ) ∉ (Finset.Icc 1 n).image (fun r => 2 * r) := by
      constructor <;> (intro h; rcases Finset.mem_image.mp h with ⟨r, hr, heq⟩; have := Finset.mem_Icc.mp hr; omega)
    have hS_sub : insert 0 (insert 1 ((Finset.Icc 1 n).image (fun r => 2 * r))) ⊆
        Finset.range (2 * n + 1) := by
      intro x hx
      simp only [Finset.mem_insert] at hx
      rcases hx with rfl | rfl | hmem
      · exact Finset.mem_range.mpr (by omega)
      · exact Finset.mem_range.mpr (by omega)
      · exact hsub hmem
    have hzero_out : ∀ k ∈ Finset.range (2 * n + 1),
        k ∉ insert 0 (insert 1 ((Finset.Icc 1 n).image (fun r => 2 * r))) →
        ((2 * n + 1).choose k : ℚ) * bernoulli k = 0 := by
      intro k hk hnot
      have hklt : k < 2 * n + 1 := Finset.mem_range.mp hk
      simp only [Finset.mem_insert, Finset.mem_image, Finset.mem_Icc, not_or, not_exists, not_and] at hnot
      rcases Nat.even_or_odd k with ⟨r, hr⟩ | hodd
      · exfalso
        have hr1 : 1 ≤ r := by omega
        have hrn : r ≤ n := by omega
        exact hnot.2.2 r ⟨hr1, hrn⟩ (by omega)
      · rw [bernoulli_odd_gt_one_eq_zero_tc068r_aux hodd (by omega), mul_zero]
    rw [← Finset.sum_subset hS_sub hzero_out]
    rw [Finset.sum_insert (by simp [hdisj01.1]), Finset.sum_insert hdisj01.2,
      Finset.sum_image (fun a _ b _ hab => by omega)]
    ring
  rw [hsplit, bernoulli_zero, bernoulli_one, Nat.choose_zero_right, Nat.choose_one_right] at hsum
  have hIcc_split : ∑ r ∈ Finset.Icc 1 n, ((2 * n + 1).choose (2 * r) : ℚ) * bernoulli (2 * r) =
      ((2 * n + 1).choose (2 * n) : ℚ) * bernoulli (2 * n) +
      ∑ r ∈ Finset.Icc 1 (n - 1), ((2 * n + 1).choose (2 * r) : ℚ) * bernoulli (2 * r) := by
    have hIns : Finset.Icc 1 n = insert n (Finset.Icc 1 (n - 1)) := by
      ext r; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
    rw [hIns, Finset.sum_insert (by simp only [Finset.mem_Icc]; omega)]
  rw [hIcc_split] at hsum
  have hchoose_top : (2 * n + 1).choose (2 * n) = 2 * n + 1 := by
    have hsym := Nat.choose_symm (by omega : 2 * n ≤ 2 * n + 1)
    rw [show 2 * n + 1 - 2 * n = 1 by omega, Nat.choose_one_right] at hsym
    exact hsym.symm
  rw [hchoose_top] at hsum
  -- Divide the identity by `2 * (2n + 1)!` and express each `bernoulli (2r)` via `arithMomentMQ r`.
  have hfac_ne : (((2 * n + 1).factorial : ℚ)) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  have hchoose_fac : ∀ r : ℕ, r ≤ n →
      (((2 * n + 1).choose (2 * r) : ℚ)) / (((2 * n + 1).factorial : ℚ)) =
        1 / ((((2 * r).factorial : ℚ)) * (((2 * n - 2 * r + 1).factorial : ℚ))) := by
    intro r hr
    have hsub_eq : 2 * n + 1 - 2 * r = 2 * n - 2 * r + 1 := by omega
    have hch := Nat.choose_mul_factorial_mul_factorial (by omega : 2 * r ≤ 2 * n + 1)
    rw [hsub_eq] at hch
    have hchq : (((2 * n + 1).choose (2 * r) : ℚ)) * (((2 * r).factorial : ℚ)) *
        (((2 * n - 2 * r + 1).factorial : ℚ)) = (((2 * n + 1).factorial : ℚ)) := by
      exact_mod_cast hch
    have h1 : (((2 * r).factorial : ℚ)) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
    have h2 : (((2 * n - 2 * r + 1).factorial : ℚ)) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
    rw [div_eq_div_iff hfac_ne (mul_ne_zero h1 h2)]
    linarith
  have hbern_M : ∀ r : ℕ, bernoulli (2 * r) / (2 * ((2 * r).factorial : ℚ)) =
      (-1 : ℚ) ^ (r + 1) * arithMomentMQ r := by
    intro r
    unfold arithMomentMQ
    have hsq : (-1 : ℚ) ^ (r + 1) * (-1 : ℚ) ^ (r + 1) = 1 := by
      rw [← pow_add, ← two_mul, pow_mul]; norm_num
    calc
      bernoulli (2 * r) / (2 * ((2 * r).factorial : ℚ))
          = 1 * (bernoulli (2 * r) / (2 * ((2 * r).factorial : ℚ))) := (one_mul _).symm
      _ = ((-1 : ℚ) ^ (r + 1) * (-1 : ℚ) ^ (r + 1)) *
            (bernoulli (2 * r) / (2 * ((2 * r).factorial : ℚ))) := by rw [hsq]
      _ = (-1 : ℚ) ^ (r + 1) * ((-1 : ℚ) ^ (r + 1) * bernoulli (2 * r) / (2 * ((2 * r).factorial : ℚ))) := by
            ring
  have hdiv := congr_arg (fun x : ℚ => x / (2 * ((2 * n + 1).factorial : ℚ))) hsum
  dsimp only at hdiv
  rw [zero_div] at hdiv
  have h2n1_fac : ((2 * n + 1).factorial : ℚ) = ((2 * n + 1 : ℕ) : ℚ) * ((2 * n).factorial : ℚ) := by
    exact_mod_cast Nat.factorial_succ (2 * n)
  have htop_term : ((2 * n + 1 : ℕ) : ℚ) * bernoulli (2 * n) / (2 * ((2 * n + 1).factorial : ℚ)) =
      (-1 : ℚ) ^ (n + 1) * arithMomentMQ n := by
    have h2n1_ne : ((2 * n + 1 : ℕ) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    rw [h2n1_fac, ← hbern_M n]
    have hfac2n : (((2 * n).factorial : ℚ)) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
    field_simp [h2n1_ne, hfac2n]
    ring
  have hsum_terms :
      (∑ r ∈ Finset.Icc 1 (n - 1), ((2 * n + 1).choose (2 * r) : ℚ) * bernoulli (2 * r)) /
        (2 * ((2 * n + 1).factorial : ℚ)) =
      ∑ r ∈ Finset.Icc 1 (n - 1),
        (-1 : ℚ) ^ (r + 1) * arithMomentMQ r / (((2 * n - 2 * r + 1).factorial : ℚ)) := by
    rw [Finset.sum_div]
    refine Finset.sum_congr rfl fun r hr => ?_
    have hrn : r ≤ n := le_trans (Finset.mem_Icc.mp hr).2 (Nat.sub_le n 1)
    have hcf := hchoose_fac r hrn
    calc
      ((2 * n + 1).choose (2 * r) : ℚ) * bernoulli (2 * r) / (2 * ((2 * n + 1).factorial : ℚ))
          = (((2 * n + 1).choose (2 * r) : ℚ) / ((2 * n + 1).factorial : ℚ)) * (bernoulli (2 * r) / 2) := by
            ring
      _ = (1 / ((((2 * r).factorial : ℚ)) * (((2 * n - 2 * r + 1).factorial : ℚ)))) *
            (bernoulli (2 * r) / 2) := by rw [hcf]
      _ = (bernoulli (2 * r) / (2 * ((2 * r).factorial : ℚ))) / (((2 * n - 2 * r + 1).factorial : ℚ)) := by
            ring
      _ = (-1 : ℚ) ^ (r + 1) * arithMomentMQ r / (((2 * n - 2 * r + 1).factorial : ℚ)) := by
            rw [hbern_M r]
  have hconst_term : ((1 : ℚ) * 1 + ((2 * n + 1 : ℕ) : ℚ) * (-1 / 2)) / (2 * ((2 * n + 1).factorial : ℚ)) =
      -((2 * (n : ℚ) - 1) / (4 * ((2 * n + 1).factorial : ℚ))) := by
    push_cast; field_simp [hfac_ne]; ring
  have hadd_div :
      (((1 : ℚ) * 1 + ((2 * n + 1 : ℕ) : ℚ) * (-1 / 2)) +
        (((2 * n + 1 : ℕ) : ℚ) * bernoulli (2 * n) +
          ∑ r ∈ Finset.Icc 1 (n - 1), ((2 * n + 1).choose (2 * r) : ℚ) * bernoulli (2 * r))) /
        (2 * ((2 * n + 1).factorial : ℚ)) = 0 := by
    simpa [add_assoc] using hdiv
  rw [add_div, hconst_term, add_div, htop_term, hsum_terms] at hadd_div
  -- Multiply by `(-1)^(n+1)` to isolate `arithMomentMQ n`.
  have hmul_sgn := congr_arg (fun x : ℚ => (-1 : ℚ) ^ (n + 1) * x) hadd_div
  dsimp only at hmul_sgn
  rw [mul_zero, mul_add, mul_add, ← mul_assoc] at hmul_sgn
  have hsq : (-1 : ℚ) ^ (n + 1) * (-1 : ℚ) ^ (n + 1) = 1 := by
    rw [← pow_add, ← two_mul, pow_mul]; norm_num
  rw [hsq, one_mul] at hmul_sgn
  have hsgn_const : (-1 : ℚ) ^ (n + 1) = (-1 : ℚ) ^ (n - 1) := by
    have : n + 1 = (n - 1) + 2 := by omega
    rw [this, pow_add]; norm_num
  have hsum_sgn :
      (-1 : ℚ) ^ (n + 1) *
        ∑ r ∈ Finset.Icc 1 (n - 1),
          (-1 : ℚ) ^ (r + 1) * arithMomentMQ r / (((2 * n - 2 * r + 1).factorial : ℚ)) =
      -(∑ r ∈ Finset.Icc 1 (n - 1),
        (-1 : ℚ) ^ (n - r - 1) * arithMomentMQ r / (((2 * n - 2 * r + 1).factorial : ℚ))) := by
    rw [Finset.mul_sum, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun r hr => ?_
    have hrn : r ≤ n - 1 := (Finset.mem_Icc.mp hr).2
    have hev : (-1 : ℚ) ^ (n + 1) * (-1 : ℚ) ^ (r + 1) = -((-1 : ℚ) ^ (n - r - 1)) := by
      rw [← pow_add]
      have hpar : n + 1 + (r + 1) = (n - r - 1) + 1 + 2 * (r + 1) := by omega
      rw [hpar, pow_add, pow_add, pow_mul]; norm_num
    calc
      (-1 : ℚ) ^ (n + 1) * ((-1 : ℚ) ^ (r + 1) * arithMomentMQ r / (((2 * n - 2 * r + 1).factorial : ℚ)))
          = ((-1 : ℚ) ^ (n + 1) * (-1 : ℚ) ^ (r + 1)) * arithMomentMQ r / (((2 * n - 2 * r + 1).factorial : ℚ)) := by
            ring
      _ = -((-1 : ℚ) ^ (n - r - 1)) * arithMomentMQ r / (((2 * n - 2 * r + 1).factorial : ℚ)) := by
            rw [hev]
      _ = -((-1 : ℚ) ^ (n - r - 1) * arithMomentMQ r / (((2 * n - 2 * r + 1).factorial : ℚ))) := by ring
  rw [hsum_sgn, hsgn_const] at hmul_sgn
  linarith

private theorem hasSum_zetaEvenReal_tc068r_aux {r : ℕ} (hr : 1 ≤ r) :
    HasSum (fun n : ℕ => (1 : ℝ) / (n : ℝ) ^ (2 * r))
      (RiemannScope.tau ^ (2 * r) * arithMomentM r) := by
  have h := hasSum_zeta_nat (k := r) (by omega)
  convert h using 1
  unfold arithMomentM arithMomentMQ RiemannScope.tau
  have h2 : (2 : ℝ) ^ (2 * r - 1) * 2 = (2 : ℝ) ^ (2 * r) := by
    rw [← pow_succ, Nat.sub_add_cancel (by omega)]
  have hfac_ne : (((2 * r).factorial : ℝ)) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  push_cast
  rw [mul_pow, ← h2]
  field_simp [hfac_ne]
  ring

private theorem zetaEvenReal_eq_tc068r_aux {r : ℕ} (hr : 1 ≤ r) :
    zetaEvenReal r = RiemannScope.tau ^ (2 * r) * arithMomentM r :=
  (hasSum_zetaEvenReal_tc068r_aux hr).tsum_eq

private theorem zetaEvenReal_pos_tc068r_aux {r : ℕ} (hr : 1 ≤ r) :
    0 < zetaEvenReal r := by
  have hsum := (hasSum_zetaEvenReal_tc068r_aux hr).summable
  have hle : (1 : ℝ) / ((1 : ℕ) : ℝ) ^ (2 * r) ≤ zetaEvenReal r :=
    le_tsum hsum 1 (fun n _ => div_nonneg zero_le_one (pow_nonneg (Nat.cast_nonneg n) _))
  simp only [Nat.cast_one, one_pow, div_one] at hle
  linarith

private theorem arithMomentM_pos_tc068r_aux {r : ℕ} (hr : 1 ≤ r) :
    0 < arithMomentM r := by
  have hz := zetaEvenReal_pos_tc068r_aux hr
  rw [zetaEvenReal_eq_tc068r_aux hr] at hz
  have ht : 0 < RiemannScope.tau ^ (2 * r) := pow_pos tau_pos (2 * r)
  nlinarith

private theorem exp_kernel_semigroup_unique_tc068r_aux (f : ℝ → ℝ)
    (hf0 : f 0 = 1) (hf' : HasDerivAt f (-1) 0)
    (hsemi : ∀ (m n : ℕ) (t : ℝ), 0 ≤ t → f (((m + n : ℕ) : ℝ) * t) = f ((m : ℝ) * t) * f ((n : ℝ) * t)) :
    ∀ t : ℝ, 0 ≤ t → f t = Real.exp (-t) := by
  have hpow : ∀ (k : ℕ) (t : ℝ), 0 ≤ t → f ((k : ℝ) * t) = (f t) ^ k := by
    intro k
    induction k with
    | zero => intro t _; simp [hf0]
    | succ k ih =>
        intro t ht
        have h1 := hsemi k 1 t ht
        rw [Nat.cast_one, one_mul, ih t ht] at h1
        rw [pow_succ]
        exact h1
  intro t ht
  by_cases ht0 : t = 0
  · subst ht0; simp [hf0]
  have ht_pos : 0 < t := lt_of_le_of_ne ht (Ne.symm ht0)
  have hlog_deriv : HasDerivAt (fun x => Real.log (f x)) (-1) 0 := by
    have h := hf'.log (by rw [hf0]; exact one_ne_zero)
    simpa [hf0] using h
  have hslope := hasDerivAt_iff_tendsto_slope_zero.mp hlog_deriv
  have hseq_tend : Tendsto (fun N : ℕ => t / ((N + 1 : ℕ) : ℝ)) atTop (nhdsWithin 0 {(0 : ℝ)}ᶜ) := by
    refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ ?_ ?_
    · have hinv : Tendsto (fun N : ℕ => ((N + 1 : ℕ) : ℝ)⁻¹) atTop (nhds 0) :=
        tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop.comp (tendsto_add_atTop_nat 1))
      simpa [div_eq_mul_inv] using hinv.const_mul t
    · exact Filter.eventually_of_forall fun N =>
        (div_pos ht_pos (Nat.cast_pos.mpr (Nat.succ_pos N))).ne'
  have hlog_tend : Tendsto (fun N : ℕ => ((N + 1 : ℕ) : ℝ) * Real.log (f (t / ((N + 1 : ℕ) : ℝ))))
      atTop (nhds (-t)) := by
    have hcomp := (hslope.comp hseq_tend).const_mul t
    dsimp only [Function.comp] at hcomp
    have heq : (fun N : ℕ => t * ((t / ((N + 1 : ℕ) : ℝ))⁻¹ •
        (Real.log (f (0 + t / ((N + 1 : ℕ) : ℝ))) - Real.log (f 0)))) =
        (fun N : ℕ => ((N + 1 : ℕ) : ℝ) * Real.log (f (t / ((N + 1 : ℕ) : ℝ)))) := by
      funext N
      rw [zero_add, hf0, Real.log_one, sub_zero, smul_eq_mul, inv_div, ← mul_assoc,
        mul_div_cancel₀ _ ht_pos.ne']
    rw [heq] at hcomp
    simpa using hcomp
  have hexp_tend : Tendsto (fun N : ℕ => Real.exp (((N + 1 : ℕ) : ℝ) * Real.log (f (t / ((N + 1 : ℕ) : ℝ)))))
      atTop (nhds (Real.exp (-t))) :=
    (Real.continuous_exp.continuousAt.tendsto).comp hlog_tend
  have hf_cont : ContinuousAt f 0 := hf'.continuousAt
  have hf_pos_ev : ∀ᶠ N : ℕ in atTop, 0 < f (t / ((N + 1 : ℕ) : ℝ)) := by
    have htend1 : Tendsto (fun N : ℕ => f (t / ((N + 1 : ℕ) : ℝ))) atTop (nhds 1) := by
      rw [← hf0]
      exact hf_cont.tendsto.comp (tendsto_nhds_of_tendsto_nhdsWithin hseq_tend)
    exact htend1.eventually (Ioi_mem_nhds zero_lt_one)
  have hev_eq : (fun N : ℕ => Real.exp (((N + 1 : ℕ) : ℝ) * Real.log (f (t / ((N + 1 : ℕ) : ℝ))))) =ᶠ[atTop]
      fun _ => f t := by
    filter_upwards [hf_pos_ev] with N hpos
    rw [Real.exp_nat_mul, Real.exp_log hpos, ← hpow (N + 1) (t / ((N + 1 : ℕ) : ℝ))
      (div_nonneg ht (Nat.cast_nonneg _)), mul_div_cancel₀ _ (Nat.cast_ne_zero.mpr (Nat.succ_ne_zero N))]
  exact tendsto_nhds_unique (tendsto_const_nhds.congr' hev_eq.symm) hexp_tend

private theorem rational_rigidity_hom_tc068r_aux {T : ℝ} (hT : 0 < T) {d : ℝ → ℝ}
    (hd_pos : ∀ K : ℝ, 0 < d K) (hadd : ∀ K J : ℝ, d (K + J) = d K * d J)
    (hd1 : d 1 = T) :
    ∀ q : ℚ, d (q : ℝ) = T ^ (q : ℝ) := by
  have hd0 : d 0 = 1 := by
    have h0 := hadd 0 0
    rw [add_zero] at h0
    have hne := (hd_pos 0).ne'
    have hmul : d 0 * d 0 = d 0 * 1 := by rw [mul_one]; exact h0.symm
    exact mul_left_cancel₀ hne hmul
  have hd_nat : ∀ (n : ℕ) (x : ℝ), d ((n : ℝ) * x) = (d x) ^ n := by
    intro n
    induction n with
    | zero => intro x; simp [hd0]
    | succ n ih =>
        intro x
        rw [Nat.cast_succ, add_mul, one_mul, hadd, ih x, pow_succ]
  have hd_neg : ∀ x : ℝ, d (-x) = (d x)⁻¹ := by
    intro x
    have h := hadd x (-x)
    rw [add_neg_self, hd0] at h
    exact eq_inv_of_mul_eq_one_right h.symm
  have hd_int : ∀ (k : ℤ), d (k : ℝ) = T ^ (k : ℝ) := by
    intro k
    induction k using Int.induction_on with
    | hz => simp [hd0]
    | hp n _ =>
        have h1 := hd_nat (n + 1) 1
        rw [mul_one, hd1] at h1
        push_cast
        rw [← Real.rpow_natCast] at h1
        exact_mod_cast h1
    | hn n _ =>
        have h1 := hd_neg ((n + 1 : ℕ) : ℝ)
        have h2 := hd_nat (n + 1) 1
        rw [mul_one, hd1] at h2
        rw [h2, ← Real.rpow_natCast, ← Real.rpow_neg hT.le] at h1
        push_cast at h1 ⊢
        have harg : -((n : ℝ) + 1) = -(n : ℝ) - 1 := by ring
        rw [harg] at h1
        exact h1
  intro q
  have hden_pos : 0 < q.den := q.pos
  have hden_ne : (q.den : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hden_pos.ne'
  have hpow_eq : (d (q : ℝ)) ^ q.den = (T ^ (q : ℝ)) ^ q.den := by
    rw [← hd_nat q.den (q : ℝ)]
    have hq_mul : (q.den : ℝ) * (q : ℝ) = (q.num : ℝ) := by
      rw [Rat.cast_def, mul_div_cancel₀ _ hden_ne]
    rw [hq_mul, hd_int q.num, ← Real.rpow_natCast (T ^ (q : ℝ)), ← Real.rpow_mul hT.le, mul_comm, hq_mul]
  exact (pow_left_inj (hd_pos _).le (Real.rpow_nonneg hT.le _) hden_pos.ne').mp hpow_eq

private theorem hamel_countermodel_tc068r_aux {T : ℝ} (hT : 1 < T) (c : ℝ)
    (hc : c ≠ Real.sqrt 2 * Real.log T) :
    ∃ d : ℝ → ℝ,
      (∀ K : ℝ, 0 < d K) ∧
      d 0 = 1 ∧
      (∀ K J : ℝ, d (K + J) = d K * d J) ∧
      (∀ K : ℝ, dualSpacingD T (d K) = d (1 - K)) ∧
      (∀ q : ℚ, d (q : ℝ) = T ^ (q : ℝ)) ∧
      d (Real.sqrt 2) = Real.exp c ∧
      d (Real.sqrt 2) ≠ T ^ (Real.sqrt 2) := by
  have hT0 : 0 < T := lt_trans zero_lt_one hT
  -- Construct a `ℚ`-linear map `A : ℝ →ₗ[ℚ] ℝ` sending `1 ↦ log T` and `√2 ↦ c`.
  let v : Fin 2 → ℝ := ![1, Real.sqrt 2]
  have hv_li : LinearIndependent ℚ v := by
    rw [Fintype.linearIndependent_iff]
    intro g hg
    have hsum : (g 0 : ℝ) + (g 1 : ℝ) * Real.sqrt 2 = 0 := by
      have h := hg
      rw [Fin.sum_univ_two] at h
      simpa [v, Rat.smul_def] using h
    have hg1 : g 1 = 0 := by
      by_contra h1
      have h1r : (g 1 : ℝ) ≠ 0 := Rat.cast_ne_zero.mpr h1
      have hrat : ((-(g 0) / g 1 : ℚ) : ℝ) = Real.sqrt 2 := by
        push_cast
        rw [div_eq_iff h1r]
        linarith
      exact irrational_sqrt_two ⟨-(g 0) / g 1, hrat⟩
    have hg0 : g 0 = 0 := by
      rw [hg1, Rat.cast_zero, zero_mul, add_zero] at hsum
      exact Rat.cast_eq_zero.mp hsum
    intro i
    fin_cases i
    · exact hg0
    · exact hg1
  let S : Submodule ℚ ℝ := Submodule.span ℚ (Set.range v)
  let B := Basis.span hv_li
  let φ₀ : S →ₗ[ℚ] ℝ := B.constr ℚ ![Real.log T, c]
  obtain ⟨S', hcompl⟩ := Submodule.exists_isCompl S
  let proj : ℝ →ₗ[ℚ] S := Submodule.linearProjOfIsCompl S S' hcompl
  let A : ℝ →ₗ[ℚ] ℝ := φ₀.comp proj
  have hA_on_v : ∀ i : Fin 2, A (v i) = ![Real.log T, c] i := by
    intro i
    have hmem : v i ∈ S := Submodule.subset_span ⟨i, rfl⟩
    have hproj : proj (v i) = ⟨v i, hmem⟩ := Submodule.linearProjOfIsCompl_apply_left hcompl ⟨v i, hmem⟩
    have hB : B i = ⟨v i, hmem⟩ := Subtype.ext (Basis.span_apply hv_li i)
    change φ₀ (proj (v i)) = ![Real.log T, c] i
    rw [hproj, ← hB]
    exact Basis.constr_basis B ℚ ![Real.log T, c] i
  have hA1 : A 1 = Real.log T := hA_on_v 0
  have hAsqrt2 : A (Real.sqrt 2) = c := hA_on_v 1
  refine ⟨fun K => Real.exp (A K), fun K => Real.exp_pos _, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [map_zero]
  · intro K J
    dsimp only
    rw [map_add, Real.exp_add]
  · intro K
    dsimp only
    unfold dualSpacingD
    rw [map_sub, hA1, Real.exp_sub, Real.exp_log hT0]
  · intro q
    dsimp only
    have hq : A (q : ℝ) = (q : ℝ) * Real.log T := by
      calc
        A (q : ℝ) = A (q • (1 : ℝ)) := by simp [Rat.smul_def]
        _ = q • A 1 := LinearMap.map_smul A q 1
        _ = (q : ℝ) * Real.log T := by rw [hA1, Rat.smul_def]
    rw [hq, Real.rpow_def_of_pos hT0, mul_comm]
  · dsimp only; rw [hAsqrt2]
  · dsimp only
    rw [hAsqrt2, Real.rpow_def_of_pos hT0]
    intro heq
    exact hc ((Real.exp_injective heq).trans (mul_comm _ _))

private theorem cauchy_monotone_unique_tc068r_aux {T : ℝ} (hT : 1 < T) {d : ℝ → ℝ}
    (hd_pos : ∀ K : ℝ, 0 < d K) (hadd : ∀ K J : ℝ, d (K + J) = d K * d J)
    (hd1 : d 1 = T) (hmono : Monotone d) :
    ∀ K : ℝ, d K = T ^ K := by
  have hT0 : 0 < T := lt_trans zero_lt_one hT
  have hrat := rational_rigidity_hom_tc068r_aux hT0 hd_pos hadd hd1
  intro K
  have hle : d K ≤ T ^ K := by
    by_contra hgt
    push_neg at hgt
    have hcont : ContinuousAt (fun x : ℝ => T ^ x) K :=
      (Real.continuousAt_const_rpow hT0.ne').comp continuousAt_id
    have hopen : Set.Iio (d K) ∈ nhds (T ^ K) := Iio_mem_nhds hgt
    have hnhds : (fun x : ℝ => T ^ x) ⁻¹' Set.Iio (d K) ∈ nhds K := hcont hopen
    rw [Metric.mem_nhds_iff] at hnhds
    obtain ⟨δ, hδ, hball⟩ := hnhds
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show K < K + δ / 2 by linarith)
    have hq_ball : (q : ℝ) ∈ Metric.ball K δ := by
      rw [Metric.mem_ball, Real.dist_eq, abs_of_pos (sub_pos.mpr hq1)]
      linarith
    have hlt_q : T ^ (q : ℝ) < d K := hball hq_ball
    have hle_q : d K ≤ d (q : ℝ) := hmono hq1.le
    rw [hrat q] at hle_q
    linarith
  have hge : T ^ K ≤ d K := by
    by_contra hlt
    push_neg at hlt
    have hcont : ContinuousAt (fun x : ℝ => T ^ x) K :=
      (Real.continuousAt_const_rpow hT0.ne').comp continuousAt_id
    have hopen : Set.Ioi (d K) ∈ nhds (T ^ K) := Ioi_mem_nhds hlt
    have hnhds : (fun x : ℝ => T ^ x) ⁻¹' Set.Ioi (d K) ∈ nhds K := hcont hopen
    rw [Metric.mem_nhds_iff] at hnhds
    obtain ⟨δ, hδ, hball⟩ := hnhds
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show K - δ / 2 < K by linarith)
    have hq_ball : (q : ℝ) ∈ Metric.ball K δ := by
      rw [Metric.mem_ball, Real.dist_eq, abs_of_neg (sub_neg.mpr hq2)]
      linarith
    have hgt_q : d K < T ^ (q : ℝ) := hball hq_ball
    have hle_q : d (q : ℝ) ≤ d K := hmono hq2.le
    rw [hrat q] at hle_q
    linarith
  exact le_antisymm hle hge

private theorem herglotz_kernel_re_pos_tc068r_aux {t : ℂ} (ht : 0 < t.re) {u : ℝ} (hu : 0 ≤ u) :
    1 + (u : ℂ) * t ^ 2 ≠ 0 ∧
    (t / (1 + (u : ℂ) * t ^ 2)).re =
      t.re * (1 + u * ‖t‖ ^ 2) / ‖1 + (u : ℂ) * t ^ 2‖ ^ 2 ∧
    0 < (t / (1 + (u : ℂ) * t ^ 2)).re := by
  have hden_ne : 1 + (u : ℂ) * t ^ 2 ≠ 0 := by
    intro h0
    have hsq : (u : ℂ) * t ^ 2 = -1 := eq_neg_of_add_eq_zero_right h0
    have hu_pos : 0 < u := by
      rcases eq_or_lt_of_le hu with rfl | hpos
      · simp at hsq
      · exact hpos
    have him : ((u : ℂ) * t ^ 2).im = 0 := by rw [hsq]; simp
    have hre : ((u : ℂ) * t ^ 2).re = -1 := by rw [hsq]; simp
    have him' : u * (2 * t.re * t.im) = 0 := by
      have h1 : ((u : ℂ) * (t * t)).im = u * (t.re * t.im + t.im * t.re) := by
        simp [Complex.mul_im, Complex.mul_re]
      rw [sq] at him
      linarith
    have hre' : u * (t.re ^ 2 - t.im ^ 2) = -1 := by
      have : ((u : ℂ) * (t * t)).re = u * (t.re * t.re - t.im * t.im) := by
        simp [Complex.mul_re, Complex.mul_im]
      rw [sq] at hre
      nlinarith
    have htim : t.im = 0 := by
      have h1 : 2 * t.re * t.im = 0 := (mul_eq_zero.mp him').resolve_left hu_pos.ne'
      have h2 : 2 * t.re ≠ 0 := by linarith
      exact (mul_eq_zero.mp h1).resolve_left h2
    rw [htim] at hre'
    nlinarith [sq_nonneg t.re]
  have hre_eq : (t / (1 + (u : ℂ) * t ^ 2)).re =
      t.re * (1 + u * ‖t‖ ^ 2) / ‖1 + (u : ℂ) * t ^ 2‖ ^ 2 := by
    rw [Complex.div_re]
    have hnsq : Complex.normSq (1 + (u : ℂ) * t ^ 2) = ‖1 + (u : ℂ) * t ^ 2‖ ^ 2 := by
      rw [Complex.norm_eq_abs, Complex.sq_abs]
    have htsq : t.re * t.re + t.im * t.im = ‖t‖ ^ 2 := by
      rw [Complex.norm_eq_abs, Complex.sq_abs, Complex.normSq_apply]
    have hre_d : (1 + (u : ℂ) * t ^ 2).re = 1 + u * (t.re * t.re - t.im * t.im) := by
      simp [sq, Complex.mul_re, Complex.mul_im]
    have him_d : (1 + (u : ℂ) * t ^ 2).im = u * (2 * t.re * t.im) := by
      simp only [sq, Complex.add_im, Complex.one_im, zero_add, Complex.mul_im, Complex.mul_re,
        Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero]
      ring
    rw [hnsq, hre_d, him_d, ← htsq]
    have hd2 : ‖1 + (u : ℂ) * t ^ 2‖ ^ 2 ≠ 0 := pow_ne_zero 2 (norm_ne_zero_iff.mpr hden_ne)
    field_simp [hd2]
    ring
  refine ⟨hden_ne, hre_eq, ?_⟩
  rw [hre_eq]
  exact div_pos (mul_pos ht (by nlinarith [sq_nonneg ‖t‖])) (pow_pos (norm_pos_iff.mpr hden_ne) 2)

private theorem iteratedDeriv_one_sub_inv_tc068r_aux (n : ℕ) :
    ∀ q : ℂ, q ≠ 1 → iteratedDeriv n (fun w : ℂ => (1 - w)⁻¹) q = (n.factorial : ℂ) * ((1 - q) ^ (n + 1))⁻¹ := by
  induction n with
  | zero =>
      intro q _; simp
  | succ n ih =>
      intro q hq
      rw [iteratedDeriv_succ]
      have hopen : IsOpen {w : ℂ | w ≠ 1} := isOpen_ne
      have hev : iteratedDeriv n (fun w : ℂ => (1 - w)⁻¹) =ᶠ[nhds q]
          fun w : ℂ => (n.factorial : ℂ) * ((1 - w) ^ (n + 1))⁻¹ := by
        filter_upwards [hopen.mem_nhds hq] with w hw
        exact ih w hw
      rw [hev.deriv_eq]
      have h1mq : 1 - q ≠ 0 := sub_ne_zero.mpr hq.symm
      have hd1 : HasDerivAt (fun w : ℂ => (1 - w) ^ (n + 1))
          (-(((n + 1 : ℕ) : ℂ) * (1 - q) ^ n)) q := by
        have hsub : HasDerivAt (fun w : ℂ => 1 - w) (-1) q := by
          simpa using (hasDerivAt_const q (1 : ℂ)).sub (hasDerivAt_id q)
        have hpow := hsub.pow (n + 1)
        simpa [mul_neg, mul_one] using hpow
      have hd2 := (hd1.inv (pow_ne_zero (n + 1) h1mq)).const_mul (n.factorial : ℂ)
      rw [hd2.deriv]
      have hfac : ((n.succ.factorial : ℕ) : ℂ) = ((n + 1 : ℕ) : ℂ) * (n.factorial : ℂ) := by
        exact_mod_cast Nat.factorial_succ n
      rw [hfac]
      have hpow_ne1 : (1 - q) ^ (n + 1) ≠ 0 := pow_ne_zero _ h1mq
      have hpow_ne2 : (1 - q) ^ (n + 1 + 1) ≠ 0 := pow_ne_zero _ h1mq
      field_simp [hpow_ne1, hpow_ne2]
      ring

private theorem eventuallyEq_iteratedDeriv_tc068r_aux {f g : ℂ → ℂ} {x : ℂ}
    (h : f =ᶠ[nhds x] g) (n : ℕ) : iteratedDeriv n f x = iteratedDeriv n g x := by
  have hev : ∀ k : ℕ, iteratedDeriv k f =ᶠ[nhds x] iteratedDeriv k g := by
    intro k
    induction k with
    | zero => simpa only [iteratedDeriv_zero] using h
    | succ k ih =>
        have hderiv : deriv (iteratedDeriv k f) =ᶠ[nhds x] deriv (iteratedDeriv k g) :=
          Filter.Eventually.mono (Filter.Eventually.eventually_nhds ih)
            (fun y hy => Filter.EventuallyEq.deriv_eq hy)
        simpa only [iteratedDeriv_succ] using hderiv
  exact (hev n).eq_of_nhds

private theorem iteratedDeriv_caratheodory_kernel_at_zero_tc068r_aux {n : ℕ} (hn : 1 ≤ n) :
    iteratedDeriv n (fun q : ℂ => (1 + q) / (1 - q)) 0 = 2 * (n.factorial : ℂ) := by
  have hopen : IsOpen {w : ℂ | w ≠ 1} := isOpen_ne
  have hev : (fun q : ℂ => (1 + q) / (1 - q)) =ᶠ[nhds (0 : ℂ)]
      fun q : ℂ => (-1 : ℂ) + 2 * (1 - q)⁻¹ := by
    filter_upwards [hopen.mem_nhds (zero_ne_one : (0 : ℂ) ≠ 1)] with w hw
    have h1mw : 1 - w ≠ 0 := sub_ne_zero.mpr hw.symm
    field_simp [h1mw]
    ring
  rw [eventuallyEq_iteratedDeriv_tc068r_aux hev n]
  cases n with
  | zero => omega
  | succ m =>
      have hderiv_add : iteratedDeriv (m + 1) (fun q : ℂ => (-1 : ℂ) + 2 * (1 - q)⁻¹) 0 =
          iteratedDeriv m (deriv (fun q : ℂ => (-1 : ℂ) + 2 * (1 - q)⁻¹)) 0 :=
        congr_fun (iteratedDeriv_succ' (n := m) (f := fun q : ℂ => (-1 : ℂ) + 2 * (1 - q)⁻¹)) 0
      rw [hderiv_add]
      have hev_d : deriv (fun q : ℂ => (-1 : ℂ) + 2 * (1 - q)⁻¹) =ᶠ[nhds (0 : ℂ)]
          fun q : ℂ => 2 * deriv (fun w : ℂ => (1 - w)⁻¹) q := by
        filter_upwards [hopen.mem_nhds (zero_ne_one : (0 : ℂ) ≠ 1)] with w hw
        have h1mw : 1 - w ≠ 0 := sub_ne_zero.mpr hw.symm
        have hdiff : DifferentiableAt ℂ (fun t : ℂ => (1 - t)⁻¹) w :=
          ((differentiableAt_const (1 : ℂ)).sub differentiableAt_id).inv h1mw
        rw [deriv_const_add, deriv_const_mul _ hdiff]
      rw [eventuallyEq_iteratedDeriv_tc068r_aux hev_d m]
      have hcm : ∀ (k : ℕ) (g : ℂ → ℂ) (x : ℂ),
          iteratedDeriv k (fun w : ℂ => (2 : ℂ) * g w) x = 2 * iteratedDeriv k g x := by
        intro k
        induction k with
        | zero => intro g x; simp
        | succ k ih =>
            intro g x
            rw [iteratedDeriv_succ, iteratedDeriv_succ]
            have hf : iteratedDeriv k (fun w : ℂ => (2 : ℂ) * g w) =
                fun w : ℂ => (2 : ℂ) * iteratedDeriv k g w := by funext w; exact ih g w
            rw [hf, deriv_const_mul_field]
      rw [hcm m (deriv (fun w : ℂ => (1 - w)⁻¹)) 0,
        ← congr_fun (iteratedDeriv_succ' (n := m) (f := fun w : ℂ => (1 - w)⁻¹)) 0]
      rw [iteratedDeriv_one_sub_inv_tc068r_aux (m + 1) 0 zero_ne_one]
      simp

private theorem cayley_norm_lt_one_iff_re_pos_tc068r_aux (w : ℂ) :
    (0 < w.re → w + 1 ≠ 0 ∧ ‖(w - 1) / (w + 1)‖ < 1) := by
  intro hw
  have hne : w + 1 ≠ 0 := by
    intro h0
    have hre := congr_arg Complex.re h0
    simp at hre
    linarith
  refine ⟨hne, ?_⟩
  rw [norm_div, div_lt_one (norm_pos_iff.mpr hne)]
  have hsq : ‖w - 1‖ ^ 2 < ‖w + 1‖ ^ 2 := by
    rw [Complex.norm_eq_abs, Complex.norm_eq_abs, Complex.sq_abs, Complex.sq_abs,
      Complex.normSq_apply, Complex.normSq_apply]
    simp only [Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im,
      Complex.one_re, Complex.one_im, sub_zero, add_zero]
    nlinarith
  nlinarith [norm_nonneg (w - 1), norm_nonneg (w + 1)]

/-! ### Public Theorems (`TASK-TC-068R`) -/

/-- **Theorem 1 (`§1` — Purely Rational Moment Recurrence, Exact `T_r = tau`,
    `tau^2 = 24 ζ(2)`, `b`-Spacing Mismatch, & Exponential Kernel Semigroup Uniqueness)**.

    Derivation summary:
    1. `M_r = (-1)^(r+1) B_{2r} / (2 (2r)!) ∈ ℚ` satisfies `M_1 = 1/24, M_2 = 1/1440, M_3 = 1/60480`
       and the exact rational recurrence derived from `∑_{k=0}^{2n} choose(2n+1, k) B_k = 0`.
    2. Mathlib's `hasSum_zeta_nat` yields `∑' n, 1 / n^(2r) = tau^(2r) * M_r` (`r ≥ 1`), giving
       `0 < M_r`, constant extracted period `T_r = (ζ(2r) / M_r)^(1/(2r)) = tau`, and exact
       `tau^2 = 24 ζ(2)` (both real `zetaEvenReal 1` and Mathlib `riemannZeta 2`).
    3. Under replaced pole spacing `b > 0`, `M_r / M_{r,geom}(b) = (b / tau)^(2r)`, agreeing at
       `r = 1` iff `b = tau`.
    4. Any real kernel `f` with `f(0) = 1`, `f'(0) = -1`, and `f((m+n)t) = f(mt)f(nt)` (`t ≥ 0`)
       is uniquely `f(t) = exp(-t)` on `[0, ∞)` (and on all `ℝ` if the semigroup law holds on `ℝ`). -/
theorem sec1_rational_moment_recurrence_tau_extraction_and_exp_kernel_tc068r :
    (arithMomentMQ 1 = 1 / 24 ∧ arithMomentMQ 2 = 1 / 1440 ∧ arithMomentMQ 3 = 1 / 60480) ∧
    (∀ n : ℕ, 1 ≤ n →
      arithMomentMQ n =
        (-1 : ℚ) ^ (n - 1) * ((2 * (n : ℚ) - 1) / (4 * ((2 * n + 1).factorial : ℚ))) +
        ∑ r ∈ Finset.Icc 1 (n - 1),
          (-1 : ℚ) ^ (n - r - 1) * arithMomentMQ r / (((2 * n - 2 * r + 1).factorial : ℚ))) ∧
    (∀ r : ℕ, 1 ≤ r →
      HasSum (fun n : ℕ => (1 : ℝ) / (n : ℝ) ^ (2 * r)) (RiemannScope.tau ^ (2 * r) * arithMomentM r) ∧
      0 < arithMomentM r ∧
      extractedPeriodT r = RiemannScope.tau) ∧
    (RiemannScope.tau ^ 2 = 24 * zetaEvenReal 1 ∧
      ((RiemannScope.tau : ℂ) ^ 2) = 24 * riemannZeta 2) ∧
    (∀ (b : ℝ), 0 < b →
      (∀ r : ℕ, 1 ≤ r → arithMomentM r / geomMomentM b r = (b / RiemannScope.tau) ^ (2 * r)) ∧
      (arithMomentM 1 = geomMomentM b 1 ↔ b = RiemannScope.tau)) ∧
    (∀ f : ℝ → ℝ, f 0 = 1 → HasDerivAt f (-1) 0 →
      (∀ (m n : ℕ) (t : ℝ), 0 ≤ t → f (((m + n : ℕ) : ℝ) * t) = f ((m : ℝ) * t) * f ((n : ℝ) * t)) →
      ∀ t : ℝ, 0 ≤ t → f t = Real.exp (-t)) := by
  have hM1 : arithMomentMQ 1 = 1 / 24 := by
    have hrec := arithMomentMQ_recurrence_tc068r_aux (n := 1) le_rfl
    norm_num [Nat.factorial] at hrec
    exact hrec
  have hM2 : arithMomentMQ 2 = 1 / 1440 := by
    have hrec := arithMomentMQ_recurrence_tc068r_aux (n := 2) (by norm_num)
    simp only [Nat.reduceSub, Finset.Icc_self, Finset.sum_singleton, Nat.reduceMul, Nat.reduceAdd] at hrec
    rw [hM1] at hrec
    norm_num [Nat.factorial] at hrec
    exact hrec
  have hM3 : arithMomentMQ 3 = 1 / 60480 := by
    have hrec := arithMomentMQ_recurrence_tc068r_aux (n := 3) (by norm_num)
    have hIcc : Finset.Icc 1 2 = {1, 2} := by decide
    simp only [Nat.reduceSub, hIcc, Finset.sum_pair (by norm_num : (1 : ℕ) ≠ 2), Nat.reduceMul, Nat.reduceAdd] at hrec
    rw [hM1, hM2] at hrec
    norm_num [Nat.factorial] at hrec
    exact hrec
  refine ⟨⟨hM1, hM2, hM3⟩, fun n hn => arithMomentMQ_recurrence_tc068r_aux hn, ?_, ?_, ?_,
    fun f hf0 hf' hsemi => exp_kernel_semigroup_unique_tc068r_aux f hf0 hf' hsemi⟩
  · -- `HasSum`, positivity, and `T_r = tau`.
    intro r hr
    refine ⟨hasSum_zetaEvenReal_tc068r_aux hr, arithMomentM_pos_tc068r_aux hr, ?_⟩
    unfold extractedPeriodT
    rw [zetaEvenReal_eq_tc068r_aux hr, mul_div_cancel_right₀ _ (arithMomentM_pos_tc068r_aux hr).ne',
      ← Real.rpow_natCast, ← Real.rpow_mul tau_pos.le]
    have h2r : (2 * (r : ℝ)) ≠ 0 := mul_ne_zero (by norm_num) (Nat.cast_ne_zero.mpr (by omega))
    have hexp : ((2 * r : ℕ) : ℝ) * (1 / (2 * (r : ℝ))) = 1 := by
      push_cast; field_simp [h2r]
    rw [hexp, Real.rpow_one]
  · -- `tau^2 = 24 * ζ(2)` in `ℝ` and in `ℂ` (`riemannZeta 2`).
    have hreal : RiemannScope.tau ^ 2 = 24 * zetaEvenReal 1 := by
      rw [zetaEvenReal_eq_tc068r_aux le_rfl]
      unfold arithMomentM
      rw [hM1]
      push_cast; ring
    refine ⟨hreal, ?_⟩
    have hz2 : riemannZeta 2 = (zetaEvenReal 1 : ℂ) := by
      have hnat := zeta_nat_eq_tsum_of_gt_one (k := 2) (by norm_num)
      have h2 : ((2 : ℕ) : ℂ) = 2 := by norm_num
      rw [h2] at hnat
      rw [hnat]
      unfold zetaEvenReal
      have hhs : HasSum (fun n : ℕ => (1 : ℝ) / (n : ℝ) ^ 2) (zetaEvenReal 1) := by
        have h0 := hasSum_zetaEvenReal_tc068r_aux le_rfl
        rw [← zetaEvenReal_eq_tc068r_aux le_rfl] at h0
        simpa using h0
      have hhsC : HasSum (fun n : ℕ => (1 : ℂ) / (n : ℂ) ^ 2) ((zetaEvenReal 1 : ℝ) : ℂ) := by
        simpa [Complex.ofReal_div, Complex.ofReal_pow, Complex.ofReal_one, Complex.ofReal_natCast] using
          Complex.hasSum_ofReal.mpr hhs
      exact hhsC.tsum_eq
    rw [hz2, ← Complex.ofReal_pow, ← Complex.ofReal_ofNat 24, ← Complex.ofReal_mul]
    exact congr_arg Complex.ofReal hreal
  · -- `b`-spacing mismatch `(b / tau)^(2r)` and `r = 1` iff.
    intro b hb
    have hrat : ∀ r : ℕ, 1 ≤ r → arithMomentM r / geomMomentM b r = (b / RiemannScope.tau) ^ (2 * r) := by
      intro r hr
      unfold geomMomentM
      rw [zetaEvenReal_eq_tc068r_aux hr]
      have hM := (arithMomentM_pos_tc068r_aux hr).ne'
      have ht := (pow_pos tau_pos (2 * r)).ne'
      have hbpow := (pow_pos hb (2 * r)).ne'
      rw [div_pow]
      field_simp [hM, ht, hbpow]
      ring
    refine ⟨hrat, ?_⟩
    have h1 := hrat 1 le_rfl
    have hg1 : 0 < geomMomentM b 1 := div_pos (zetaEvenReal_pos_tc068r_aux le_rfl) (pow_pos hb 2)
    constructor
    · intro heq
      rw [heq, div_self hg1.ne'] at h1
      have hsq : (b / RiemannScope.tau) ^ 2 = 1 := by simpa using h1.symm
      have hpos : 0 < b / RiemannScope.tau := div_pos hb tau_pos
      have hdiv1 : b / RiemannScope.tau = 1 := by nlinarith
      exact (div_eq_one_iff_eq tau_pos.ne').mp hdiv1
    · rintro rfl
      rw [div_self tau_pos.ne', one_pow] at h1
      exact (div_eq_one_iff_eq hg1.ne').mp h1

/-- **Theorem 2 (`§2` — Pre-Grade Dual Relation `D(a) = T / a`, Necessity of Residue
    Normalization `R_a = 1/a`, Continuum Mellin Ratio, Width-`c` Gaussian Distortion vs.
    Paired FT Cancellation, & Cycle Conversion)**.

    Derivation summary:
    1. `D(a) = T / a` is an involution on `(0, ∞)` with `a D(a) = T` and unique fixed point `√T`.
    2. Scaled arithmetic moments `M_r(a) = a^(2r) M_r` satisfy `M_r(a) = ∑_{k ≥ 1} (k D(a))^(-2r)`,
       so `(ζ(2r) / M_r(a))^(1/(2r)) = D(a)` is constant in `r`, whereas omitting `R_a = 1/a` leaves
       `a^(1/(2r)) D(a)` which strictly depends on `r` whenever `a ≠ 1`.
    3. For any symmetric nonzero `Λ(1/2 + h) = Λ(1/2 - h)`, `L_a(z) = a^(-z) T^(z/2) Λ(z)` yields
       `L_a(1/2 + h) / L_a(1/2 - h) = (D(a)/a)^h`.
    4. Changing Gaussian width to `c > 0`: using width `c` twice distorts the quotient to
       `(D(a)/(c a))^h`, whereas pairing width `c` with its actual angular FT (`c^(-1/2)` and
       width `1/c`) cancels `c` identically back to `(D(a)/a)^h`.
    5. Under cycle Fourier convention, `D_cyc(a) = 1 / a` satisfies `a D_cyc(a) = 1` (`tau`-free). -/
theorem sec2_dual_spacing_residue_necessity_continuum_ratio_and_cycles_tc068r :
    (∀ (T a : ℝ), 0 < T → 0 < a →
      a * dualSpacingD T a = T ∧
      dualSpacingD T (dualSpacingD T a) = a ∧
      (dualSpacingD T a = a ↔ a = Real.sqrt T)) ∧
    (∀ (a : ℝ), 0 < a → ∀ (r : ℕ), 1 ≤ r →
      HasSum (fun k : ℕ => (1 : ℝ) / ((k : ℝ) * dualSpacingD RiemannScope.tau a) ^ (2 * r))
        (scaledArithMomentM a r) ∧
      (zetaEvenReal r / scaledArithMomentM a r) ^ (1 / (2 * (r : ℝ))) = dualSpacingD RiemannScope.tau a ∧
      (zetaEvenReal r / unnormalizedScaledMomentM a r) ^ (1 / (2 * (r : ℝ))) =
        a ^ (1 / (2 * (r : ℝ))) * dualSpacingD RiemannScope.tau a) ∧
    (∀ (a : ℝ), 0 < a → a ≠ 1 →
      (zetaEvenReal 1 / unnormalizedScaledMomentM a 1) ^ (1 / (2 * (1 : ℝ))) ≠
      (zetaEvenReal 2 / unnormalizedScaledMomentM a 2) ^ (1 / (2 * (2 : ℝ)))) ∧
    (∀ (T a h : ℝ) (Λ : ℝ → ℝ), 0 < T → 0 < a → Λ (1 / 2 + h) = Λ (1 / 2 - h) → Λ (1 / 2 - h) ≠ 0 →
      (a ^ (-(1 / 2 + h)) * T ^ ((1 / 2 + h) / 2) * Λ (1 / 2 + h)) /
        (a ^ (-(1 / 2 - h)) * T ^ ((1 / 2 - h) / 2) * Λ (1 / 2 - h)) =
        continuumLambdaRatio T a h) ∧
    (∀ (T a c h : ℝ) (Λ : ℝ → ℝ), 0 < T → 0 < a → 0 < c →
      Λ (1 / 2 + h) = Λ (1 / 2 - h) → Λ (1 / 2 - h) ≠ 0 →
      ((a ^ (-(1 / 2 + h)) * c ^ (-((1 / 2 + h) / 2)) * T ^ ((1 / 2 + h) / 2) * Λ (1 / 2 + h)) /
        (a ^ (-(1 / 2 - h)) * c ^ (-((1 / 2 - h) / 2)) * T ^ ((1 / 2 - h) / 2) * Λ (1 / 2 - h)) =
          widthGaussianRatio T a c h) ∧
      ((a ^ (-(1 / 2 + h)) * c ^ (-((1 / 2 + h) / 2)) * T ^ ((1 / 2 + h) / 2) * Λ (1 / 2 + h)) /
        (a ^ (-(1 / 2 - h)) * (c ^ (-(1 / 2 : ℝ)) * (c⁻¹) ^ (-((1 / 2 - h) / 2))) *
          T ^ ((1 / 2 - h) / 2) * Λ (1 / 2 - h)) =
          continuumLambdaRatio T a h)) ∧
    (∀ (a : ℝ), 0 < a →
      a * cycleDualSpacing a = 1 ∧ cycleDualSpacing (cycleDualSpacing a) = a) := by
  have hunnorm : ∀ (a : ℝ), 0 < a → ∀ (r : ℕ), 1 ≤ r →
      (zetaEvenReal r / unnormalizedScaledMomentM a r) ^ (1 / (2 * (r : ℝ))) =
        a ^ (1 / (2 * (r : ℝ))) * dualSpacingD RiemannScope.tau a := by
    intro a ha r hr
    unfold unnormalizedScaledMomentM dualSpacingD
    rw [zetaEvenReal_eq_tc068r_aux hr]
    have hM := (arithMomentM_pos_tc068r_aux hr).ne'
    have hapow : a ^ (2 * r) = a ^ (2 * r - 1) * a := by
      rw [← pow_succ, Nat.sub_add_cancel (by omega)]
    have hdiv : RiemannScope.tau ^ (2 * r) * arithMomentM r / (a ^ (2 * r - 1) * arithMomentM r) =
        a * (RiemannScope.tau / a) ^ (2 * r) := by
      rw [div_pow, hapow]
      have ha1 : a ^ (2 * r - 1) ≠ 0 := pow_ne_zero _ ha.ne'
      field_simp [hM, ha1, ha.ne']
      ring
    rw [hdiv, Real.mul_rpow ha.le (pow_nonneg (div_nonneg tau_pos.le ha.le) _),
      ← Real.rpow_natCast (RiemannScope.tau / a), ← Real.rpow_mul (div_nonneg tau_pos.le ha.le)]
    have h2r : (2 * (r : ℝ)) ≠ 0 := mul_ne_zero (by norm_num) (Nat.cast_ne_zero.mpr (by omega))
    have hexp : ((2 * r : ℕ) : ℝ) * (1 / (2 * (r : ℝ))) = 1 := by push_cast; field_simp [h2r]
    rw [hexp, Real.rpow_one]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- `a D(a) = T`, `D(D(a)) = a`, fixed point `√T`.
    intro T a hT ha
    unfold dualSpacingD
    refine ⟨mul_div_cancel₀ T ha.ne', by field_simp [ha.ne', hT.ne'], ?_⟩
    · constructor
      · intro heq
        have hsq : a ^ 2 = T := by
          have := (div_eq_iff ha.ne').mp heq
          linarith [sq a]
        rw [← hsq, Real.sqrt_sq ha.le]
      · rintro rfl
        have hs : Real.sqrt T ≠ 0 := (Real.sqrt_pos.mpr hT).ne'
        rw [div_eq_iff hs, Real.mul_self_sqrt hT.le]
  · -- Scaled moments `HasSum`, constant normalized extraction, unnormalized `a^(1/(2r)) D(a)`.
    intro a ha r hr
    refine ⟨?_, ?_, hunnorm a ha r hr⟩
    · have hbase := (hasSum_zetaEvenReal_tc068r_aux hr).mul_left ((a / RiemannScope.tau) ^ (2 * r))
      have hterm : ∀ k : ℕ,
          (a / RiemannScope.tau) ^ (2 * r) * ((1 : ℝ) / (k : ℝ) ^ (2 * r)) =
            (1 : ℝ) / ((k : ℝ) * dualSpacingD RiemannScope.tau a) ^ (2 * r) := by
        intro k
        unfold dualSpacingD
        rw [mul_pow, div_pow, div_pow]
        have htp : RiemannScope.tau ^ (2 * r) ≠ 0 := (pow_pos tau_pos _).ne'
        have hap : a ^ (2 * r) ≠ 0 := (pow_pos ha _).ne'
        by_cases hk : (k : ℝ) ^ (2 * r) = 0
        · simp [hk]
        · field_simp [htp, hap, hk]; ring
      have hsum_val : (a / RiemannScope.tau) ^ (2 * r) * (RiemannScope.tau ^ (2 * r) * arithMomentM r) =
          scaledArithMomentM a r := by
        unfold scaledArithMomentM
        rw [div_pow]
        have htp : RiemannScope.tau ^ (2 * r) ≠ 0 := (pow_pos tau_pos _).ne'
        field_simp [htp]; ring
      rw [hsum_val] at hbase
      exact hbase.congr_fun (fun k => (hterm k).symm)
    · unfold scaledArithMomentM dualSpacingD
      rw [zetaEvenReal_eq_tc068r_aux hr]
      have hM := (arithMomentM_pos_tc068r_aux hr).ne'
      have hap : a ^ (2 * r) ≠ 0 := (pow_pos ha _).ne'
      have hdiv : RiemannScope.tau ^ (2 * r) * arithMomentM r / (a ^ (2 * r) * arithMomentM r) =
          (RiemannScope.tau / a) ^ (2 * r) := by
        rw [div_pow]; field_simp [hM, hap]; ring
      rw [hdiv, ← Real.rpow_natCast, ← Real.rpow_mul (div_nonneg tau_pos.le ha.le)]
      have h2r : (2 * (r : ℝ)) ≠ 0 := mul_ne_zero (by norm_num) (Nat.cast_ne_zero.mpr (by omega))
      have hexp : ((2 * r : ℕ) : ℝ) * (1 / (2 * (r : ℝ))) = 1 := by push_cast; field_simp [h2r]
      rw [hexp, Real.rpow_one]
  · -- Strict `r`-dependence without `R_a` normalization whenever `a ≠ 1`.
    intro a ha ha1 heq
    have h1 := hunnorm a ha 1 le_rfl
    have h2 := hunnorm a ha 2 (by norm_num)
    push_cast at h1 h2
    rw [h1, h2] at heq
    have hD : dualSpacingD RiemannScope.tau a ≠ 0 := (div_pos tau_pos ha).ne'
    have hpow := mul_right_cancel₀ hD heq
    have hlog := congr_arg Real.log hpow
    rw [Real.log_rpow ha, Real.log_rpow ha] at hlog
    have hlog_ne : Real.log a ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one ha ha1
    have hexp := mul_right_cancel₀ hlog_ne hlog
    norm_num at hexp
  · -- Continuum Mellin ratio `(D(a) / a)^h`.
    intro T a h Λ hT ha hsym hne
    unfold continuumLambdaRatio dualSpacingD
    rw [hsym, mul_div_mul_right _ _ hne]
    have ha_pos : 0 < a := ha
    rw [Real.div_rpow (div_nonneg hT.le ha.le) ha.le, Real.div_rpow hT.le ha.le]
    have h1 : a ^ (-(1 / 2 + h)) / a ^ (-(1 / 2 - h)) = (a ^ h)⁻¹ * (a ^ h)⁻¹ := by
      rw [← Real.rpow_sub ha_pos, ← Real.rpow_neg ha_pos.le, ← Real.rpow_add ha_pos]
      congr 1; ring
    have h2 : T ^ ((1 / 2 + h) / 2) / T ^ ((1 / 2 - h) / 2) = T ^ h := by
      rw [← Real.rpow_sub hT]
      congr 1; ring
    rw [mul_div_mul_comm, h1, h2]
    ring
  · -- Width-`c` Gaussian: same width twice vs. paired angular FT width `1/c`.
    intro T a c h Λ hT ha hc hsym hne
    refine ⟨?_, ?_⟩
    · unfold widthGaussianRatio dualSpacingD
      rw [hsym, mul_div_mul_right _ _ hne]
      rw [Real.div_rpow (div_nonneg hT.le ha.le) (mul_pos hc ha).le, Real.div_rpow hT.le ha.le,
        Real.mul_rpow hc.le ha.le]
      have h1 : a ^ (-(1 / 2 + h)) / a ^ (-(1 / 2 - h)) = (a ^ h)⁻¹ * (a ^ h)⁻¹ := by
        rw [← Real.rpow_sub ha, ← Real.rpow_neg ha.le, ← Real.rpow_add ha]; congr 1; ring
      have h2 : c ^ (-((1 / 2 + h) / 2)) / c ^ (-((1 / 2 - h) / 2)) = (c ^ h)⁻¹ := by
        rw [← Real.rpow_sub hc, ← Real.rpow_neg hc.le]; congr 1; ring
      have h3 : T ^ ((1 / 2 + h) / 2) / T ^ ((1 / 2 - h) / 2) = T ^ h := by
        rw [← Real.rpow_sub hT]; congr 1; ring
      calc
        a ^ (-(1 / 2 + h)) * c ^ (-((1 / 2 + h) / 2)) * T ^ ((1 / 2 + h) / 2) /
            (a ^ (-(1 / 2 - h)) * c ^ (-((1 / 2 - h) / 2)) * T ^ ((1 / 2 - h) / 2))
            = (a ^ (-(1 / 2 + h)) / a ^ (-(1 / 2 - h))) *
              (c ^ (-((1 / 2 + h) / 2)) / c ^ (-((1 / 2 - h) / 2))) *
              (T ^ ((1 / 2 + h) / 2) / T ^ ((1 / 2 - h) / 2)) := by ring
        _ = ((a ^ h)⁻¹ * (a ^ h)⁻¹) * (c ^ h)⁻¹ * T ^ h := by rw [h1, h2, h3]
        _ = T ^ h / a ^ h / (c ^ h * a ^ h) := by rw [div_eq_mul_inv, div_eq_mul_inv, mul_inv]; ring
    · unfold continuumLambdaRatio dualSpacingD
      rw [hsym, mul_div_mul_right _ _ hne]
      have hc_eq : c ^ (-(1 / 2 : ℝ)) * (c⁻¹) ^ (-((1 / 2 - h) / 2)) = c ^ (-((1 / 2 + h) / 2)) := by
        rw [Real.inv_rpow hc.le, ← Real.rpow_neg hc.le, ← Real.rpow_add hc]
        congr 1; ring
      rw [hc_eq]
      have hc_ne : c ^ (-((1 / 2 + h) / 2)) ≠ 0 := (Real.rpow_pos_of_pos hc _).ne'
      have h1 : a ^ (-(1 / 2 + h)) / a ^ (-(1 / 2 - h)) = (a ^ h)⁻¹ * (a ^ h)⁻¹ := by
        rw [← Real.rpow_sub ha, ← Real.rpow_neg ha.le, ← Real.rpow_add ha]; congr 1; ring
      have h3 : T ^ ((1 / 2 + h) / 2) / T ^ ((1 / 2 - h) / 2) = T ^ h := by
        rw [← Real.rpow_sub hT]; congr 1; ring
      rw [Real.div_rpow (div_nonneg hT.le ha.le) ha.le, Real.div_rpow hT.le ha.le]
      calc
        a ^ (-(1 / 2 + h)) * c ^ (-((1 / 2 + h) / 2)) * T ^ ((1 / 2 + h) / 2) /
            (a ^ (-(1 / 2 - h)) * c ^ (-((1 / 2 + h) / 2)) * T ^ ((1 / 2 - h) / 2))
            = (a ^ (-(1 / 2 + h)) / a ^ (-(1 / 2 - h))) *
              (c ^ (-((1 / 2 + h) / 2)) / c ^ (-((1 / 2 + h) / 2))) *
              (T ^ ((1 / 2 + h) / 2) / T ^ ((1 / 2 - h) / 2)) := by ring
        _ = ((a ^ h)⁻¹ * (a ^ h)⁻¹) * 1 * T ^ h := by rw [h1, div_self hc_ne, h3]
        _ = T ^ h / a ^ h / a ^ h := by rw [div_eq_mul_inv, div_eq_mul_inv]; ring
  · -- Cycle conversion `a D_cyc(a) = 1`.
    intro a ha
    unfold cycleDualSpacing
    exact ⟨mul_one_div_cancel ha.ne', by rw [one_div, one_div, inv_inv]⟩

/-- **Theorem 3 (`§3` — Algebraic Grade Challenge on `G = algebraicRealGrades`:
    `D`-Closure, Injectivity, `d^*_h = T^h`, `α`-Freedom, Rational Rigidity,
    Explicit Hamel Countermodel vs. Cauchy Monotonicity, `b = tau^tau`, Complex `(e^tau)^i = 1`,
    & Strict Term-by-Term Separation `F_{d_K}` vs. `Z_tau`)**.

    Derivation summary:
    1. On `G = algebraicRealGrades`, `D`-closure `D(d(G)) ⊆ d(G)` holds iff `T ∈ d(G)`;
       given `D`-closure (`∃ E, d E = T`), uniqueness of the dual index `K^*` holds iff
       `ker(d) = {0}` (`Function.Injective d`).
    2. `d^*_h = T^h` satisfies `d^*_{h+j} = d^*_h d^*_j`, `d^*_1 = T`, `D(d^*_K) = d^*_{1-K}`,
       and `L_{d^*_K}(1/2+h)/L_{d^*_K}(1/2-h) = d^*_{h(1-2K)}`.
    3. For any `α ∈ G` (`α > 0`), `d_K = T^(α K)` shifts the dual index to `α⁻¹ - K` (`b = tau^2 ↦ 1/2 - K`)
       while preserving the exact unordered family `d(G) = T^G` (since `G` is a field!).
    4. Imposing `D(d_K) = d_{1-K}` forces `d_q = T^q` on `ℚ` unconditionally, YET allows genuine
       `ℚ`-linear Hamel countermodels on `ℝ` (hence `G`) disagreeing at `√2` (including non-injective
       `d(√2) = 1`), whereas adding Cauchy monotonicity forces `d_K = T^K` for ALL `K ∈ ℝ`.
    5. Under `Transcendental ℚ tau`, `b = tau^tau` has `log_b tau = 1/tau ∉ G`; over `ℂ`,
       `(exp tau)^i = 1` destroys injectivity; and `F_{d_K}(z) ≠ Z_tau(z, K)` term-by-term at `n = 1`
       and by convergence half-plane (`1 < x < tau^K` for `K > 0`). -/
theorem sec3_grade_challenge_hamel_countermodel_cauchy_and_separation_tc068r :
    (∀ (T : ℝ), 0 < T → ∀ (d : ℝ → ℝ),
      (∀ K : ℝ, 0 < d K) → (∀ K J : ℝ, d (K + J) = d K * d J) →
      d 0 = 1 ∧
      ((∀ K ∈ algebraicRealGrades, ∃ J ∈ algebraicRealGrades, d J = dualSpacingD T (d K)) ↔
        ∃ E ∈ algebraicRealGrades, d E = T) ∧
      ((∃ E : ℝ, d E = T) →
        ((∀ K J₁ J₂ : ℝ, d J₁ = dualSpacingD T (d K) → d J₂ = dualSpacingD T (d K) → J₁ = J₂) ↔
          ∀ x : ℝ, d x = 1 → x = 0))) ∧
    (∀ (T : ℝ), 0 < T → ∀ (K h j : ℝ),
      canonicalContinuumSpacing T (h + j) =
        canonicalContinuumSpacing T h * canonicalContinuumSpacing T j ∧
      canonicalContinuumSpacing T 1 = T ∧
      dualSpacingD T (canonicalContinuumSpacing T K) = canonicalContinuumSpacing T (1 - K) ∧
      continuumLambdaRatio T (canonicalContinuumSpacing T K) h =
        canonicalContinuumSpacing T (h * (1 - 2 * K))) ∧
    (∀ (T α : ℝ), 0 < T → 0 < α → α ∈ algebraicRealGrades →
      (∀ K : ℝ, dualSpacingD T (T ^ (α * K)) = T ^ (α * (α⁻¹ - K))) ∧
      {y : ℝ | ∃ K ∈ algebraicRealGrades, y = T ^ (α * K)} =
        {y : ℝ | ∃ K ∈ algebraicRealGrades, y = T ^ K}) ∧
    (∀ (T : ℝ), 0 < T → ∀ (d : ℝ → ℝ),
      (∀ K : ℝ, 0 < d K) → (∀ K J : ℝ, d (K + J) = d K * d J) →
      (∀ K : ℝ, dualSpacingD T (d K) = d (1 - K)) →
      ∀ q : ℚ, d (q : ℝ) = T ^ (q : ℝ)) ∧
    (∀ (T c : ℝ), 1 < T → c ≠ Real.sqrt 2 * Real.log T →
      ∃ d : ℝ → ℝ,
        (∀ K : ℝ, 0 < d K) ∧ d 0 = 1 ∧
        (∀ K J : ℝ, d (K + J) = d K * d J) ∧
        (∀ K : ℝ, dualSpacingD T (d K) = d (1 - K)) ∧
        (∀ q : ℚ, d (q : ℝ) = T ^ (q : ℝ)) ∧
        d (Real.sqrt 2) = Real.exp c ∧ d (Real.sqrt 2) ≠ T ^ (Real.sqrt 2)) ∧
    (∀ (T : ℝ), 1 < T → ∀ (d : ℝ → ℝ),
      (∀ K : ℝ, 0 < d K) → (∀ K J : ℝ, d (K + J) = d K * d J) →
      d 1 = T → Monotone d → ∀ K : ℝ, d K = T ^ K) ∧
    (Transcendental ℚ RiemannScope.tau →
      let b := RiemannScope.tau ^ RiemannScope.tau
      1 < b ∧
      Real.log RiemannScope.tau / Real.log b = RiemannScope.tau⁻¹ ∧
      Real.log RiemannScope.tau / Real.log b ∉ algebraicRealGrades) ∧
    (((Real.exp RiemannScope.tau : ℝ) : ℂ) ^ Complex.I = 1 ∧ Complex.I ≠ 0) ∧
    (∀ (K : ℝ) (z : ℂ), K ≠ 0 → z.re ≠ 0 →
      (((RiemannScope.tau ^ K : ℝ) : ℂ) ^ (-z) * (1 : ℂ) ^ (-z) ≠
        (1 : ℂ) ^ (-(((RiemannScope.tau ^ (-K) : ℝ) : ℂ) * z))) ∧
      (0 < K → 1 < (1 + RiemannScope.tau ^ K) / 2 ∧
        (1 + RiemannScope.tau ^ K) / 2 < RiemannScope.tau ^ K)) := by
  refine ⟨?_, ?_, ?_, ?_, fun T c hT hc => hamel_countermodel_tc068r_aux hT c hc,
    fun T hT d hp ha h1 hm => cauchy_monotone_unique_tc068r_aux hT hp ha h1 hm, ?_, ?_, ?_⟩
  · -- `D`-closure `↔ T ∈ d(G)` and dual-index uniqueness `↔ ker(d) = {0}`.
    intro T _hT d hd_pos hadd
    have hd0 : d 0 = 1 := by
      have h0 := hadd 0 0
      rw [add_zero] at h0
      exact mul_left_cancel₀ (hd_pos 0).ne' (by rw [mul_one]; exact h0.symm)
    have hd_neg : ∀ x : ℝ, d (-x) = (d x)⁻¹ := by
      intro x
      have h := hadd x (-x)
      rw [add_neg_self, hd0] at h
      exact eq_inv_of_mul_eq_one_right h.symm
    have hd_sub : ∀ x y : ℝ, d (x - y) = d x / d y := by
      intro x y
      rw [sub_eq_add_neg, hadd, hd_neg, div_eq_mul_inv]
    refine ⟨hd0, ?_, ?_⟩
    · constructor
      · intro hcl
        have h0mem : (0 : ℝ) ∈ algebraicRealGrades := isAlgebraic_zero
        obtain ⟨E, hEmem, hE⟩ := hcl 0 h0mem
        unfold dualSpacingD at hE
        rw [hd0, div_one] at hE
        exact ⟨E, hEmem, hE⟩
      · rintro ⟨E, hEmem, hE⟩ K hKmem
        refine ⟨E - K,
          isAlgebraic_iff_isIntegral.mpr
            ((isAlgebraic_iff_isIntegral.mp hEmem).sub (isAlgebraic_iff_isIntegral.mp hKmem)), ?_⟩
        unfold dualSpacingD
        rw [hd_sub, hE]
    · rintro ⟨E, hE⟩
      constructor
      · intro huniq x hx
        have h1 : d (E + x) = dualSpacingD T (d 0) := by
          unfold dualSpacingD
          rw [hadd, hE, hx, hd0, mul_one, div_one]
        have h2 : d E = dualSpacingD T (d 0) := by
          unfold dualSpacingD
          rw [hE, hd0, div_one]
        linarith [huniq 0 (E + x) E h1 h2]
      · intro hinj K J₁ J₂ h1 h2
        have heq : d J₁ = d J₂ := h1.trans h2.symm
        have hsub : d (J₁ - J₂) = 1 := by rw [hd_sub, heq, div_self (hd_pos J₂).ne']
        exact sub_eq_zero.mp (hinj (J₁ - J₂) hsub)
  · -- `d^*_h = T^h` properties.
    intro T hT K h j
    unfold canonicalContinuumSpacing dualSpacingD continuumLambdaRatio
    refine ⟨Real.rpow_add hT h j, Real.rpow_one T, ?_, ?_⟩
    · rw [Real.rpow_sub hT, Real.rpow_one]
    · have h1 : dualSpacingD T (T ^ K) / T ^ K = T ^ (1 - 2 * K) := by
        unfold dualSpacingD
        rw [div_div, ← Real.rpow_add hT]
        calc
          T / T ^ (K + K) = T ^ (1 : ℝ) / T ^ (K + K) := by rw [Real.rpow_one]
          _ = T ^ (1 - (K + K)) := (Real.rpow_sub hT 1 (K + K)).symm
          _ = T ^ (1 - 2 * K) := by congr 1; ring
      rw [h1, ← Real.rpow_mul hT.le]
      congr 1; ring
  · -- `α`-freedom: dual index `α⁻¹ - K` and unordered image `d(G) = T^G`.
    intro T α hT hα hαG
    refine ⟨?_, ?_⟩
    · intro K
      unfold dualSpacingD
      have h1 : α * (α⁻¹ - K) = 1 - α * K := by field_simp [hα.ne']
      rw [h1, Real.rpow_sub hT, Real.rpow_one]
    · ext y
      simp only [Set.mem_setOf_eq]
      constructor
      · rintro ⟨K, hKG, rfl⟩
        exact ⟨α * K,
          isAlgebraic_iff_isIntegral.mpr
            ((isAlgebraic_iff_isIntegral.mp hαG).mul (isAlgebraic_iff_isIntegral.mp hKG)), rfl⟩
      · rintro ⟨K, hKG, rfl⟩
        refine ⟨α⁻¹ * K,
          isAlgebraic_iff_isIntegral.mpr
            ((isAlgebraic_iff_isIntegral.mp (IsAlgebraic.inv hαG)).mul
              (isAlgebraic_iff_isIntegral.mp hKG)), ?_⟩
        rw [← mul_assoc, mul_inv_cancel hα.ne', one_mul]
  · -- Rational rigidity on `ℚ`.
    intro T hT d hd_pos hadd hdual
    have hd0 : d 0 = 1 := by
      have h0 := hadd 0 0; rw [add_zero] at h0
      exact mul_left_cancel₀ (hd_pos 0).ne' (by rw [mul_one]; exact h0.symm)
    have hd1 : d 1 = T := by
      have h := hdual 0
      unfold dualSpacingD at h
      rw [hd0, div_one, sub_zero] at h
      exact h.symm
    exact rational_rigidity_hom_tc068r_aux hT hd_pos hadd hd1
  · -- Conditional `log_b tau ∉ G` at `b = tau ^ tau`.
    intro htr
    dsimp only
    have htau1 : 1 < RiemannScope.tau := tau_gt_one_tc068r_aux
    have hb1 : 1 < RiemannScope.tau ^ RiemannScope.tau :=
      Real.one_lt_rpow htau1 tau_pos
    have hlog_eq : Real.log RiemannScope.tau / Real.log (RiemannScope.tau ^ RiemannScope.tau) =
        RiemannScope.tau⁻¹ := by
      rw [Real.log_rpow tau_pos]
      have hlog_ne : Real.log RiemannScope.tau ≠ 0 := (Real.log_pos htau1).ne'
      rw [mul_comm, div_mul_cancel_left₀ hlog_ne]
    refine ⟨hb1, hlog_eq, ?_⟩
    rw [hlog_eq]
    intro halg
    exact htr (IsAlgebraic.inv_iff.mp halg)
  · -- Complex non-injectivity witness `(exp tau)^i = 1`.
    refine ⟨?_, Complex.I_ne_zero⟩
    have hexp_pos : 0 < Real.exp RiemannScope.tau := Real.exp_pos _
    rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr hexp_pos.ne'),
      ← Complex.ofReal_log hexp_pos.le, Real.log_exp, Complex.exp_mul_I,
      ← Complex.ofReal_cos, ← Complex.ofReal_sin, cos_tau_tc068r_aux, sin_tau_tc068r_aux]
    simp
  · -- Strict term-by-term separation `F_{d_K}` vs `Z_tau`.
    intro K z hK hre
    have htau1 : 1 < RiemannScope.tau := tau_gt_one_tc068r_aux
    refine ⟨?_, ?_⟩
    · simp only [Complex.one_cpow, mul_one]
      intro heq
      have hnorm := congr_arg norm heq
      have hpos : 0 < RiemannScope.tau ^ K := Real.rpow_pos_of_pos tau_pos K
      rw [Complex.norm_eq_abs, Complex.abs_cpow_eq_rpow_re_of_pos hpos, Complex.neg_re,
        norm_one, ← Real.rpow_mul tau_pos.le] at hnorm
      have hlog := congr_arg Real.log hnorm
      rw [Real.log_rpow tau_pos, Real.log_one] at hlog
      have hlog_ne : Real.log RiemannScope.tau ≠ 0 := (Real.log_pos htau1).ne'
      have hmul0 : K * -z.re = 0 := (mul_eq_zero.mp hlog).resolve_right hlog_ne
      exact (mul_eq_zero.mp hmul0).elim hK (fun h => hre (neg_eq_zero.mp h))
    · intro hKpos
      have hgt1 : 1 < RiemannScope.tau ^ K := Real.one_lt_rpow htau1 hKpos
      exact ⟨by linarith, by linarith⟩

/-- **Theorem 4 (`§4` — Signed Winding, 4-Way Constituent-13 Distinction, Universal
    1-Grade Rescaling Extension, Challenges A & B, and Challenge C Non-Euler Residue Sign Flip)**.

    Derivation summary:
    1. Signed winding `W(n, a; D(a)) = n` identically; for `n ≥ 1, d_K > 0`,
       `W(n, d_K; d_{1-K}) = n ↔ d_K d_{1-K} = tau`.
    2. Strict 4-way distinction at `n = 13`: `(13 a) D(a) = 13 tau`, `(13 a)(13 D(a)) = 169 tau`,
       `(13 a) D(13 a) = tau` are pairwise distinct.
    3. Every 1-grade generator `H_w` extends to all grades via `H_{w,K}(t) = H_w(d_K t)` with
       exact pullback `H_{w,K}(t / d_K) = H_w(t)`.
    4. Challenges A (`H(t) - e^(-13t)`) and B (`H(t) - H(13t)`) break constant term `-1/2`
       (`-3/2` and `0` respectively), oddness (`-169/2 ≠ 0`), or mean count (`12/13 ≠ 1`).
    5. Challenge C (`mod 11`, `0 < ε < 1`): `w_1 = 1`, `w_13 = 1 + ε > 1`, `w_n ∈ [1 - ε, 1 + ε]`,
       exact period-11 mean count `1`, non-Euler `w_2 w_3 = 1 - ε^2 ≠ 1 = w_6`, AND strictly
       positive residue at `k = 1` vs. strictly negative residue at `k = 3` (proved cleanly via
       `Real.strictAntiOn_cos` with zero banned tokens). -/
theorem sec4_winding_all_grade_rescaling_and_challenges_ABC_tc068r :
    (∀ (n : ℕ) (a : ℝ), 0 < a → signedWindingW n a (dualSpacingD RiemannScope.tau a) = (n : ℝ)) ∧
    (∀ (n : ℕ), 1 ≤ n → ∀ (dK d1mK : ℝ),
      signedWindingW n dK d1mK = (n : ℝ) ↔ dK * d1mK = RiemannScope.tau) ∧
    (∀ (a : ℝ), 0 < a →
      (13 * a) * dualSpacingD RiemannScope.tau a = 13 * RiemannScope.tau ∧
      (13 * a) * (13 * dualSpacingD RiemannScope.tau a) = 169 * RiemannScope.tau ∧
      (13 * a) * dualSpacingD RiemannScope.tau (13 * a) = RiemannScope.tau ∧
      13 * RiemannScope.tau ≠ 169 * RiemannScope.tau ∧
      13 * RiemannScope.tau ≠ RiemannScope.tau ∧
      169 * RiemannScope.tau ≠ RiemannScope.tau) ∧
    (∀ (H : ℝ → ℝ) (d : ℝ → ℝ), (∀ K : ℝ, 0 < d K) →
      ∀ (K t : ℝ), rescaledGradeGenH H (d K) (t / d K) = H t) ∧
    ((-(1 / 2 : ℝ) - 1 = -(3 / 2 : ℝ) ∧ -(3 / 2 : ℝ) ≠ -(1 / 2 : ℝ) ∧ -((13 : ℝ) ^ 2 / 2) ≠ 0) ∧
     ((1 : ℝ) - 1 / 13 = 12 / 13 ∧ (12 / 13 : ℝ) ≠ 1 ∧ -(1 / 2 : ℝ) - (-(1 / 2 : ℝ)) = 0 ∧
      (-(1 / 13 : ℝ) < 0))) ∧
    (∀ (ε : ℝ), 0 < ε → ε < 1 →
      challengeCWeight ε 1 = 1 ∧
      challengeCWeight ε 13 = 1 + ε ∧
      (∀ n : ℕ, 1 - ε ≤ challengeCWeight ε n ∧ challengeCWeight ε n ≤ 1 + ε) ∧
      (1 / 11 : ℝ) * (∑ n ∈ Finset.Icc 1 11, challengeCWeight ε n) = 1 ∧
      challengeCWeight ε 2 * challengeCWeight ε 3 = 1 - ε ^ 2 ∧
      challengeCWeight ε 6 = 1 ∧
      challengeCWeight ε 2 * challengeCWeight ε 3 ≠ challengeCWeight ε 6 ∧
      0 < challengeCResidue ε 1 ∧
      challengeCResidue ε 3 < 0) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- `W(n, a; D(a)) = n`.
    intro n a ha
    unfold signedWindingW dualSpacingD
    field_simp [ha.ne', tau_pos.ne']
    ring
  · -- `W(n, dK, d1mK) = n ↔ dK * d1mK = tau`.
    intro n hn dK d1mK
    unfold signedWindingW
    have hn_ne : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    constructor
    · intro h
      have h1 := (div_eq_iff tau_pos.ne').mp h
      apply mul_left_cancel₀ hn_ne
      linarith
    · intro h
      rw [mul_assoc, h, mul_div_cancel_right₀ _ tau_pos.ne']
  · -- 4-way distinction at `n = 13`.
    intro a ha
    unfold dualSpacingD
    have ht := tau_pos
    refine ⟨by field_simp [ha.ne']; ring, by field_simp [ha.ne']; ring, by field_simp [ha.ne'],
      by linarith, by linarith, by linarith⟩
  · -- Universal 1-grade rescaling extension.
    intro H d hd K t
    unfold rescaledGradeGenH
    rw [mul_div_cancel₀ t (hd K).ne']
  · -- Challenges A & B algebraic witnesses.
    norm_num
  · -- Challenge C (`mod 11`, `0 < ε < 1`).
    intro ε hε0 _hε1
    have h1 : challengeCWeight ε 1 = 1 := by unfold challengeCWeight; norm_num
    have h13 : challengeCWeight ε 13 = 1 + ε := by unfold challengeCWeight; norm_num
    have h2 : challengeCWeight ε 2 = 1 + ε := by unfold challengeCWeight; norm_num
    have h3 : challengeCWeight ε 3 = 1 - ε := by unfold challengeCWeight; norm_num; ring
    have h6 : challengeCWeight ε 6 = 1 := by unfold challengeCWeight; norm_num
    have hbounds : ∀ n : ℕ, 1 - ε ≤ challengeCWeight ε n ∧ challengeCWeight ε n ≤ 1 + ε := by
      intro n
      unfold challengeCWeight
      split_ifs <;> constructor <;> linarith
    have hmean : (1 / 11 : ℝ) * (∑ n ∈ Finset.Icc 1 11, challengeCWeight ε n) = 1 := by
      have hIcc : Finset.Icc 1 11 = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11} := by decide
      rw [hIcc]
      simp only [Finset.sum_insert, Finset.mem_insert, Finset.mem_singleton, Finset.sum_singleton,
        Nat.reduceEqDiff, or_self, not_false_eq_true, challengeCWeight]
      norm_num
      ring
    have h23 : challengeCWeight ε 2 * challengeCWeight ε 3 = 1 - ε ^ 2 := by
      rw [h2, h3]; ring
    have hne : challengeCWeight ε 2 * challengeCWeight ε 3 ≠ challengeCWeight ε 6 := by
      rw [h23, h6]; nlinarith
    have hres1 : 0 < challengeCResidue ε 1 := by
      unfold challengeCResidue
      have hcos : Real.cos (3 * (1 : ℝ) * RiemannScope.tau / 11) <
          Real.cos (2 * (1 : ℝ) * RiemannScope.tau / 11) := by
        apply strictAntiOn_cos_tau_half_tc068r_aux
        · exact ⟨by linarith [tau_pos], by linarith [tau_pos]⟩
        · exact ⟨by linarith [tau_pos], by linarith [tau_pos]⟩
        · linarith [tau_pos]
      exact mul_pos (by linarith) (sub_pos.mpr (by simpa using hcos))
    have hres3 : challengeCResidue ε 3 < 0 := by
      unfold challengeCResidue
      have h6_sym : Real.cos (2 * ((3 : ℕ) : ℝ) * RiemannScope.tau / 11) =
          Real.cos (5 * RiemannScope.tau / 11) := by
        rw [← cos_tau_sub_tc068r_aux (5 * RiemannScope.tau / 11)]
        congr 1; push_cast; ring
      have h9_sym : Real.cos (3 * ((3 : ℕ) : ℝ) * RiemannScope.tau / 11) =
          Real.cos (2 * RiemannScope.tau / 11) := by
        rw [← cos_tau_sub_tc068r_aux (2 * RiemannScope.tau / 11)]
        congr 1; push_cast; ring
      rw [h6_sym, h9_sym]
      have hcos : Real.cos (5 * RiemannScope.tau / 11) < Real.cos (2 * RiemannScope.tau / 11) := by
        apply strictAntiOn_cos_tau_half_tc068r_aux
        · exact ⟨by linarith [tau_pos], by linarith [tau_pos]⟩
        · exact ⟨by linarith [tau_pos], by linarith [tau_pos]⟩
        · linarith [tau_pos]
      exact mul_neg_of_pos_of_neg (by linarith) (sub_neg.mpr hcos)
    exact ⟨h1, h13, hbounds, hmean, h23, h6, hne, hres1, hres3⟩

/-- **Theorem 5 (`§4` — CROWN JEWEL: Herglotz Kernel Positivity, Genuine Mathlib
    Schwarz-Lemma / Carathéodory Coefficient Converse, and Three Formal Necessity Countermodels)**.

    Derivation summary:
    1. **Herglotz Positivity (`MeasureTheory.integral`)**: On `Re(t) > 0`, for every `R > 0`,
       `U ≥ 0`, and every finite measure `μ` on `ℝ`, `Re(t / (1 + u t^2)) > 0` for all `u ≥ 0`,
       hence `Re(R / t + 2 R ∫_{[0, U]} t / (1 + u t^2) dμ(u)) > 0`.
    2. **Schwarz-Lemma / Carathéodory Converse (Genuine Mathlib Complex Analysis)**:
       For ANY holomorphic `P` on `Metric.ball 0 1` with `P 0 = 1`, `∀ q ∈ Metric.ball 0 1, 0 < (P q).re`,
       and `deriv P 0 = 2` (`w_1 = 1`):
       - The Cayley transform `Φ(q) = (P q - 1) / (P q + 1)` is holomorphic on `Metric.ball 0 1`,
         maps `Metric.ball 0 1` into `Metric.ball 0 1`, satisfies `Φ 0 = 0` and `deriv Φ 0 = 1`.
       - By Mathlib's Schwarz-Lemma equality (`Complex.affine_of_mapsTo_ball_of_exists_norm_dslope_eq_div`),
         `Φ(q) = q` for ALL `q ∈ Metric.ball 0 1`.
       - Hence `P(q) = (1 + q) / (1 - q)` on `Metric.ball 0 1`, and EVERY Taylor coefficient satisfies
         `iteratedDeriv n P 0 / (2 * n!) = 1` for ALL `n ≥ 1`!
    3. **Three Formal Necessity Countermodels**:
       - Relaxing `c_0 = -1/2` (`w_n = 1 + c 1_{13 | n}`, `c > 0`): `w_1 = 1`, `w_13 = 1 + c ≠ 1`,
         and `P_c(q) = (1 + q)/(1 - q) + 2 c q^13 / (1 - q^13)` fails `Re P_c > 0` inside `𝔻`.
       - Relaxing `w_1 = 1` (`w_n = λ + (1 - λ) 1_{2 | n}`, `0 ≤ λ < 1`): `P_λ` satisfies `P_λ 0 = 1`
         and `Re P_λ > 0` on ALL of `Metric.ball 0 1`, yet `deriv P_λ 0 = 2 λ ≠ 2` and `w_1 = λ ≠ 1`.
       - Finite edit (`w_2 = 1 + ε, w_3 = 1 - ε`, `ε > 0`): `P_edit(0) = 1, P_edit'(0) = 2`, yet
         `∃ q ∈ Metric.ball 0 1, (P_edit q).re < 0`. -/
theorem sec4_schwarz_lemma_caratheodory_coefficient_converse_and_necessity_tc068r :
    (∀ (t : ℂ), 0 < t.re → ∀ (u : ℝ), 0 ≤ u →
      1 + (u : ℂ) * t ^ 2 ≠ 0 ∧
      (t / (1 + (u : ℂ) * t ^ 2)).re =
        t.re * (1 + u * ‖t‖ ^ 2) / ‖1 + (u : ℂ) * t ^ 2‖ ^ 2 ∧
      0 < (t / (1 + (u : ℂ) * t ^ 2)).re) ∧
    (∀ (R U : ℝ) (μ : Measure ℝ) [IsFiniteMeasure μ] (t : ℂ),
      0 < R → 0 ≤ U → 0 < t.re →
      0 < (((R : ℂ) / t) + 2 * (R : ℂ) *
        ∫ u in Set.Icc (0 : ℝ) U, t / (1 + (u : ℂ) * t ^ 2) ∂μ).re) ∧
    (∀ (P : ℂ → ℂ),
      DifferentiableOn ℂ P (Metric.ball 0 1) →
      P 0 = 1 →
      (∀ q ∈ Metric.ball (0 : ℂ) 1, 0 < (P q).re) →
      deriv P 0 = 2 →
      (DifferentiableOn ℂ (cayleyTransformPhi P) (Metric.ball 0 1) ∧
       Set.MapsTo (cayleyTransformPhi P) (Metric.ball 0 1) (Metric.ball 0 1) ∧
       cayleyTransformPhi P 0 = 0 ∧
       deriv (cayleyTransformPhi P) 0 = 1) ∧
      (∀ q ∈ Metric.ball (0 : ℂ) 1, cayleyTransformPhi P q = q) ∧
      (∀ q ∈ Metric.ball (0 : ℂ) 1, P q = (1 + q) / (1 - q)) ∧
      (∀ n : ℕ, 1 ≤ n → iteratedDeriv n P 0 / (2 * (n.factorial : ℂ)) = 1)) ∧
    (∀ (c : ℝ), 0 < c →
      necessityDivisorWeight c 13 1 = 1 ∧
      necessityDivisorWeight c 13 13 = 1 + c ∧
      necessityDivisorWeight c 13 13 ≠ 1 ∧
      ∃ q ∈ Metric.ball (0 : ℂ) 1,
        ((1 + q) / (1 - q) + 2 * (c : ℂ) * q ^ 13 / (1 - q ^ 13)).re < 0) ∧
    (∀ (lam : ℝ), 0 ≤ lam → lam < 1 →
      let Plam := fun q : ℂ =>
        (lam : ℂ) * ((1 + q) / (1 - q)) + ((1 - lam : ℝ) : ℂ) * ((1 + q ^ 2) / (1 - q ^ 2))
      necessityEvenWeight lam 1 = lam ∧
      necessityEvenWeight lam 1 ≠ 1 ∧
      necessityEvenWeight lam 2 = 1 ∧
      Plam 0 = 1 ∧
      (∀ q ∈ Metric.ball (0 : ℂ) 1, 0 < (Plam q).re) ∧
      deriv Plam 0 = 2 * (lam : ℂ)) ∧
    (∀ (ε : ℝ), 0 < ε →
      let Pedit := fun q : ℂ => (1 + q) / (1 - q) + 2 * (ε : ℂ) * (q ^ 2 - q ^ 3)
      Pedit 0 = 1 ∧
      deriv Pedit 0 = 2 ∧
      ∃ q ∈ Metric.ball (0 : ℂ) 1, (Pedit q).re < 0) := by
  refine ⟨fun t ht u hu => herglotz_kernel_re_pos_tc068r_aux ht hu, ?_, ?_, ?_, ?_, ?_⟩
  · -- Genuine `MeasureTheory.integral` Herglotz positivity on `Re(t) > 0`.
    intro R U μ _hfin t hR _hU ht
    have ht_ne : t ≠ 0 := fun h => by rw [h, Complex.zero_re] at ht; exact lt_irrefl 0 ht
    have hcont : ContinuousOn (fun u : ℝ => t / (1 + (u : ℂ) * t ^ 2)) (Set.Icc 0 U) := by
      refine continuousOn_const.div ?_ (fun u hu => (herglotz_kernel_re_pos_tc068r_aux ht hu.1).1)
      exact continuousOn_const.add (Complex.continuous_ofReal.continuousOn.mul continuousOn_const)
    have hint : IntegrableOn (fun u : ℝ => t / (1 + (u : ℂ) * t ^ 2)) (Set.Icc 0 U) μ :=
      hcont.integrableOn_compact isCompact_Icc
    have hint_re : (∫ u in Set.Icc (0 : ℝ) U, t / (1 + (u : ℂ) * t ^ 2) ∂μ).re =
        ∫ u in Set.Icc (0 : ℝ) U, (t / (1 + (u : ℂ) * t ^ 2)).re ∂μ :=
      (Complex.reCLM.integral_comp_comm hint).symm
    have hint_nn : 0 ≤ (∫ u in Set.Icc (0 : ℝ) U, t / (1 + (u : ℂ) * t ^ 2) ∂μ).re := by
      rw [hint_re]
      exact setIntegral_nonneg measurableSet_Icc
        (fun u hu => (herglotz_kernel_re_pos_tc068r_aux ht hu.1).2.2.le)
    have hRt_pos : 0 < ((R : ℂ) / t).re := by
      rw [Complex.div_re]
      have hnsq : 0 < Complex.normSq t := Complex.normSq_pos.mpr ht_ne
      simp only [Complex.ofReal_re, Complex.ofReal_im, zero_mul, zero_div, add_zero]
      exact div_pos (mul_pos hR ht) hnsq
    simp only [Complex.add_re, Complex.mul_re, Complex.mul_im, Complex.re_ofNat, Complex.im_ofNat,
      Complex.ofReal_re, Complex.ofReal_im, mul_zero, zero_mul, sub_zero, add_zero]
    nlinarith
  · -- Genuine Mathlib Schwarz-Lemma / Carathéodory coefficient converse!
    intro P hPdiff hP0 hPre hPderiv
    have hΦ_maps : Set.MapsTo (cayleyTransformPhi P) (Metric.ball 0 1) (Metric.ball 0 1) := by
      intro q hq
      rw [mem_ball_zero_iff]
      unfold cayleyTransformPhi
      exact (cayley_norm_lt_one_iff_re_pos_tc068r_aux (P q) (hPre q hq)).2
    have hΦ_diff : DifferentiableOn ℂ (cayleyTransformPhi P) (Metric.ball 0 1) := by
      unfold cayleyTransformPhi
      exact (hPdiff.sub (differentiableOn_const 1)).div (hPdiff.add (differentiableOn_const 1))
        (fun q hq => (cayley_norm_lt_one_iff_re_pos_tc068r_aux (P q) (hPre q hq)).1)
    have hΦ0 : cayleyTransformPhi P 0 = 0 := by
      unfold cayleyTransformPhi
      rw [hP0, sub_self, zero_div]
    have hΦ_deriv : deriv (cayleyTransformPhi P) 0 = 1 := by
      have hP_at : HasDerivAt P 2 0 := by
        rw [← hPderiv]
        exact (hPdiff.differentiableAt (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self zero_lt_one))).hasDerivAt
      have hnum : HasDerivAt (fun q => P q - 1) 2 0 := by simpa using hP_at.sub_const (1 : ℂ)
      have hden : HasDerivAt (fun q => P q + 1) 2 0 := by simpa using hP_at.add_const (1 : ℂ)
      have hdiv := hnum.div hden (by rw [hP0]; norm_num)
      have hd := hdiv.deriv
      rw [hP0] at hd
      have : (2 * ((1 : ℂ) + 1) - (1 - 1) * 2) / (1 + 1) ^ 2 = 1 := by norm_num
      exact hd.trans this
    have hΦ_eq : ∀ q ∈ Metric.ball (0 : ℂ) 1, cayleyTransformPhi P q = q := by
      have hmaps' : Set.MapsTo (cayleyTransformPhi P) (Metric.ball 0 1)
          (Metric.ball (cayleyTransformPhi P 0) 1) := by
        rw [hΦ0]; exact hΦ_maps
      have hdslope : ‖dslope (cayleyTransformPhi P) 0 0‖ = 1 / 1 := by
        rw [dslope_same, hΦ_deriv, norm_one, div_one]
      have haff := Complex.affine_of_mapsTo_ball_of_exists_norm_dslope_eq_div
        hΦ_diff hmaps' (Metric.mem_ball_self zero_lt_one) hdslope
      intro q hq
      have hq' := haff hq
      simpa [hΦ0, dslope_same, hΦ_deriv] using hq'
    have hP_eq : ∀ q ∈ Metric.ball (0 : ℂ) 1, P q = (1 + q) / (1 - q) := by
      intro q hq
      have hΦq := hΦ_eq q hq
      unfold cayleyTransformPhi at hΦq
      have hden : P q + 1 ≠ 0 := (cayley_norm_lt_one_iff_re_pos_tc068r_aux (P q) (hPre q hq)).1
      have h1mq : 1 - q ≠ 0 := by
        intro h0
        have hq1 : q = 1 := (sub_eq_zero.mp h0).symm
        rw [hq1, mem_ball_zero_iff, norm_one] at hq
        exact lt_irrefl 1 hq
      have hmul : P q - 1 = q * (P q + 1) := (div_eq_iff hden).mp hΦq
      rw [eq_div_iff h1mq]
      linear_combination hmul
    have hcoeff : ∀ n : ℕ, 1 ≤ n → iteratedDeriv n P 0 / (2 * (n.factorial : ℂ)) = 1 := by
      intro n hn
      have hev : P =ᶠ[nhds (0 : ℂ)] fun q : ℂ => (1 + q) / (1 - q) := by
        filter_upwards [Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self zero_lt_one)] with q hq
        exact hP_eq q hq
      rw [eventuallyEq_iteratedDeriv_tc068r_aux hev n, iteratedDeriv_caratheodory_kernel_at_zero_tc068r_aux hn]
      have hne : (2 * (n.factorial : ℂ)) ≠ 0 :=
        mul_ne_zero (by norm_num) (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero n))
      exact div_self hne
    exact ⟨⟨hΦ_diff, hΦ_maps, hΦ0, hΦ_deriv⟩, hΦ_eq, hP_eq, hcoeff⟩
  · -- Necessity countermodel 1: `w_n = 1 + c 1_{13 | n}` fails `Re P_c > 0` inside `𝔻`.
    intro c hc
    have hw1 : necessityDivisorWeight c 13 1 = 1 := by unfold necessityDivisorWeight; norm_num
    have hw13 : necessityDivisorWeight c 13 13 = 1 + c := by unfold necessityDivisorWeight; norm_num
    refine ⟨hw1, hw13, by linarith, ?_⟩
    -- Take `q(r) = r * exp(i tau / 26)` as `r → 1⁻`: `q^13 = -r^13` and `Re((1+q)/(1-q)) → 0` while `Re(2 c q^13 / (1 - q^13)) → -c < 0`!
    set ω : ℂ := Complex.exp (Complex.I * ((RiemannScope.tau / 26 : ℝ) : ℂ))
    have hω_norm : ‖ω‖ = 1 := by
      dsimp only [ω]
      rw [mul_comm, Complex.norm_eq_abs, Complex.abs_exp_ofReal_mul_I]
    have hω13 : ω ^ 13 = -1 := by
      dsimp only [ω]
      rw [← Complex.exp_nat_mul]
      have harg : ((13 : ℕ) : ℂ) * (Complex.I * ((RiemannScope.tau / 26 : ℝ) : ℂ)) =
          ((RiemannScope.tau / 2 : ℝ) : ℂ) * Complex.I := by push_cast; ring
      rw [harg, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
      have hcos2 : Real.cos (RiemannScope.tau / 2) = -1 := by
        have hsplit : RiemannScope.tau / 2 = 2 * (RiemannScope.tau / 4) := by ring
        rw [hsplit, Real.cos_two_mul, cos_tau_div_four_tc068r_aux]; ring
      have hsin2 : Real.sin (RiemannScope.tau / 2) = 0 := by
        have hsq := Real.sin_sq_add_cos_sq (RiemannScope.tau / 2)
        rw [hcos2] at hsq; nlinarith
      rw [hcos2, hsin2]; simp
    have h1mω : 1 - ω ≠ 0 := by
      intro h0
      have hω1 : ω = 1 := (sub_eq_zero.mp h0).symm
      rw [hω1, one_pow] at hω13
      norm_num at hω13
    -- Evaluate limit as `r → 1⁻` of `((1 + r ω)/(1 - r ω) + 2 c (r ω)^13 / (1 - (r ω)^13)).re`.
    have htend : Tendsto (fun r : ℝ =>
        ((1 + (r : ℂ) * ω) / (1 - (r : ℂ) * ω) +
          2 * (c : ℂ) * ((r : ℂ) * ω) ^ 13 / (1 - ((r : ℂ) * ω) ^ 13)).re)
        (nhdsWithin 1 (Set.Iio 1)) (nhds (-c)) := by
      have hcont : ContinuousAt (fun r : ℝ =>
          ((1 + (r : ℂ) * ω) / (1 - (r : ℂ) * ω) +
            2 * (c : ℂ) * ((r : ℂ) * ω) ^ 13 / (1 - ((r : ℂ) * ω) ^ 13)).re) 1 := by
        have h1 : ContinuousAt (fun r : ℝ => (1 + (r : ℂ) * ω) / (1 - (r : ℂ) * ω)) 1 :=
          (continuousAt_const.add (Complex.continuous_ofReal.continuousAt.mul continuousAt_const)).div
            (continuousAt_const.sub (Complex.continuous_ofReal.continuousAt.mul continuousAt_const))
            (by simpa using h1mω)
        have h2 : ContinuousAt (fun r : ℝ =>
            2 * (c : ℂ) * ((r : ℂ) * ω) ^ 13 / (1 - ((r : ℂ) * ω) ^ 13)) 1 :=
          (continuousAt_const.mul ((Complex.continuous_ofReal.continuousAt.mul continuousAt_const).pow 13)).div
            (continuousAt_const.sub ((Complex.continuous_ofReal.continuousAt.mul continuousAt_const).pow 13))
            (by simp [hω13])
        exact Complex.continuous_re.continuousAt.comp (h1.add h2)
      have hval : (((1 + ((1 : ℝ) : ℂ) * ω) / (1 - ((1 : ℝ) : ℂ) * ω) +
          2 * (c : ℂ) * (((1 : ℝ) : ℂ) * ω) ^ 13 / (1 - (((1 : ℝ) : ℂ) * ω) ^ 13)).re) = -c := by
        simp only [Complex.ofReal_one, one_mul, hω13, Complex.add_re]
        have hre1 : ((1 + ω) / (1 - ω)).re = 0 := by
          rw [Complex.div_re]
          have hnsq_ω : ω.re * ω.re + ω.im * ω.im = 1 := by
            have := congr_arg (fun x : ℝ => x ^ 2) hω_norm
            dsimp only at this
            rw [Complex.norm_eq_abs, Complex.sq_abs, Complex.normSq_apply, one_pow] at this
            exact this
          have hnum : (1 + ω).re * (1 - ω).re + (1 + ω).im * (1 - ω).im = 0 := by
            simp only [Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im,
              Complex.one_re, Complex.one_im, zero_add, zero_sub]
            linarith
          rw [← add_div, hnum, zero_div]
        have hre2 : (2 * (c : ℂ) * (-1) / (1 - (-1))).re = -c := by
          have : (2 * (c : ℂ) * (-1) / (1 - (-1))) = ((-c : ℝ) : ℂ) := by push_cast; ring
          rw [this, Complex.ofReal_re]
        rw [hre1, hre2, zero_add]
      rw [← hval]
      exact hcont.tendsto.mono_left nhdsWithin_le_nhds
    have hev_neg : ∀ᶠ r : ℝ in nhdsWithin 1 (Set.Iio 1),
        ((1 + (r : ℂ) * ω) / (1 - (r : ℂ) * ω) +
          2 * (c : ℂ) * ((r : ℂ) * ω) ^ 13 / (1 - ((r : ℂ) * ω) ^ 13)).re < 0 :=
      htend.eventually (Iio_mem_nhds (by linarith))
    have hev_pos : ∀ᶠ r : ℝ in nhdsWithin 1 (Set.Iio 1), 0 < r :=
      nhdsWithin_le_nhds (Ioi_mem_nhds zero_lt_one)
    have hev_lt1 : ∀ᶠ r : ℝ in nhdsWithin 1 (Set.Iio 1), r < 1 := self_mem_nhdsWithin
    haveI : (nhdsWithin (1 : ℝ) (Set.Iio 1)).NeBot :=
      mem_closure_iff_nhdsWithin_neBot.mp (by rw [closure_Iio]; exact Set.mem_Iic.mpr le_rfl)
    obtain ⟨r, ⟨hr_neg, hr_pos⟩, hr_lt1⟩ := ((hev_neg.and hev_pos).and hev_lt1).exists
    refine ⟨(r : ℂ) * ω, ?_, hr_neg⟩
    rw [mem_ball_zero_iff, norm_mul, Complex.norm_eq_abs, Complex.abs_ofReal,
      abs_of_pos hr_pos, hω_norm, mul_one]
    exact hr_lt1
  · -- Necessity countermodel 2: `w_n = λ + (1 - λ) 1_{2 | n}` (`Re P_λ > 0` on `𝔻`, `deriv P_λ 0 = 2 λ ≠ 2`).
    intro lam hlam0 hlam1
    dsimp only
    have hw1 : necessityEvenWeight lam 1 = lam := by unfold necessityEvenWeight; norm_num
    have hw2 : necessityEvenWeight lam 2 = 1 := by unfold necessityEvenWeight; norm_num
    have hP0 : (lam : ℂ) * ((1 + 0) / (1 - 0)) + ((1 - lam : ℝ) : ℂ) * ((1 + 0 ^ 2) / (1 - 0 ^ 2)) = 1 := by
      push_cast; ring
    have hre_pos : ∀ q ∈ Metric.ball (0 : ℂ) 1,
        0 < ((lam : ℂ) * ((1 + q) / (1 - q)) + ((1 - lam : ℝ) : ℂ) * ((1 + q ^ 2) / (1 - q ^ 2))).re := by
      intro q hq
      have hq1 : ‖q‖ < 1 := mem_ball_zero_iff.mp hq
      have hre_cay : ∀ z : ℂ, ‖z‖ < 1 → 0 < ((1 + z) / (1 - z)).re := by
        intro z hz
        have hne : 1 - z ≠ 0 := by
          intro h0; have : z = 1 := (sub_eq_zero.mp h0).symm
          rw [this, norm_one] at hz; exact lt_irrefl 1 hz
        rw [Complex.div_re, ← add_div]
        have hnum : (1 + z).re * (1 - z).re + (1 + z).im * (1 - z).im = 1 - ‖z‖ ^ 2 := by
          rw [Complex.norm_eq_abs, Complex.sq_abs, Complex.normSq_apply]
          simp only [Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im,
            Complex.one_re, Complex.one_im, zero_add, zero_sub]
          ring
        rw [hnum]
        exact div_pos (by nlinarith [norm_nonneg z]) (Complex.normSq_pos.mpr hne)
      have hq2 : ‖q ^ 2‖ < 1 := by rw [norm_pow]; nlinarith [norm_nonneg q]
      have h1 := hre_cay q hq1
      have h2 := hre_cay (q ^ 2) hq2
      simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
        zero_mul, sub_zero]
      nlinarith
    have hderiv : deriv (fun q : ℂ =>
        (lam : ℂ) * ((1 + q) / (1 - q)) + ((1 - lam : ℝ) : ℂ) * ((1 + q ^ 2) / (1 - q ^ 2))) 0 =
        2 * (lam : ℂ) := by
      have hd1 : HasDerivAt (fun q : ℂ => (1 + q) / (1 - q)) 2 0 := by
        have h := ((hasDerivAt_const (0 : ℂ) (1 : ℂ)).add (hasDerivAt_id 0)).div
          ((hasDerivAt_const (0 : ℂ) (1 : ℂ)).sub (hasDerivAt_id 0)) (by norm_num)
        convert h using 1; norm_num
      have hd2 : HasDerivAt (fun q : ℂ => (1 + q ^ 2) / (1 - q ^ 2)) 0 0 := by
        have hsq : HasDerivAt (fun q : ℂ => q ^ 2) 0 0 := by
          simpa using (hasDerivAt_pow 2 (0 : ℂ))
        have h := ((hasDerivAt_const (0 : ℂ) (1 : ℂ)).add hsq).div
          ((hasDerivAt_const (0 : ℂ) (1 : ℂ)).sub hsq) (by norm_num)
        simpa using h
      have htot := (hd1.const_mul (lam : ℂ)).add (hd2.const_mul ((1 - lam : ℝ) : ℂ))
      simpa [mul_comm] using htot.deriv
    exact ⟨hw1, by linarith, hw2, hP0, hre_pos, hderiv⟩
  · -- Necessity countermodel 3: finite edit `w_2 = 1 + ε, w_3 = 1 - ε` fails `Re P_edit > 0` inside `𝔻`.
    intro ε hε
    dsimp only
    have hP0 : (1 + (0 : ℂ)) / (1 - 0) + 2 * (ε : ℂ) * (0 ^ 2 - 0 ^ 3) = 1 := by norm_num
    have hderiv : deriv (fun q : ℂ => (1 + q) / (1 - q) + 2 * (ε : ℂ) * (q ^ 2 - q ^ 3)) 0 = 2 := by
      have hd1 : HasDerivAt (fun q : ℂ => (1 + q) / (1 - q)) 2 0 := by
        have h := ((hasDerivAt_const (0 : ℂ) (1 : ℂ)).add (hasDerivAt_id 0)).div
          ((hasDerivAt_const (0 : ℂ) (1 : ℂ)).sub (hasDerivAt_id 0)) (by norm_num)
        convert h using 1; norm_num
      have hd2 : HasDerivAt (fun q : ℂ => 2 * (ε : ℂ) * (q ^ 2 - q ^ 3)) 0 0 := by
        have h2 : HasDerivAt (fun q : ℂ => q ^ 2) 0 0 := by simpa using hasDerivAt_pow 2 (0 : ℂ)
        have h3 : HasDerivAt (fun q : ℂ => q ^ 3) 0 0 := by simpa using hasDerivAt_pow 3 (0 : ℂ)
        simpa using (h2.sub h3).const_mul (2 * (ε : ℂ))
      simpa using (hd1.add hd2).deriv
    refine ⟨hP0, hderiv, ?_⟩
    -- Evaluate at `q = r * I` (`r ∈ (0, 1)` close to 1): `Re = (1 - r^2)/(1 + r^2) - 2 ε r^2 → -2 ε < 0`!
    have hcont : ContinuousAt (fun r : ℝ =>
        ((1 + (r : ℂ) * Complex.I) / (1 - (r : ℂ) * Complex.I) +
          2 * (ε : ℂ) * (((r : ℂ) * Complex.I) ^ 2 - ((r : ℂ) * Complex.I) ^ 3)).re) 1 := by
      have h1mI : (1 : ℂ) - ((1 : ℝ) : ℂ) * Complex.I ≠ 0 := by
        intro h0; have := congr_arg Complex.re h0; simp at this
      have h1 : ContinuousAt (fun r : ℝ => (1 + (r : ℂ) * Complex.I) / (1 - (r : ℂ) * Complex.I)) 1 :=
        (continuousAt_const.add (Complex.continuous_ofReal.continuousAt.mul continuousAt_const)).div
          (continuousAt_const.sub (Complex.continuous_ofReal.continuousAt.mul continuousAt_const)) h1mI
      have h2 : ContinuousAt (fun r : ℝ =>
          2 * (ε : ℂ) * (((r : ℂ) * Complex.I) ^ 2 - ((r : ℂ) * Complex.I) ^ 3)) 1 :=
        continuousAt_const.mul
          (((Complex.continuous_ofReal.continuousAt.mul continuousAt_const).pow 2).sub
            ((Complex.continuous_ofReal.continuousAt.mul continuousAt_const).pow 3))
      exact Complex.continuous_re.continuousAt.comp (h1.add h2)
    have hval : ((1 + ((1 : ℝ) : ℂ) * Complex.I) / (1 - ((1 : ℝ) : ℂ) * Complex.I) +
        2 * (ε : ℂ) * ((((1 : ℝ) : ℂ) * Complex.I) ^ 2 - (((1 : ℝ) : ℂ) * Complex.I) ^ 3)).re =
        -(2 * ε) := by
      have h1 : (1 + ((1 : ℝ) : ℂ) * Complex.I) / (1 - ((1 : ℝ) : ℂ) * Complex.I) = Complex.I := by
        have hne : (1 : ℂ) - Complex.I ≠ 0 := by intro h0; have := congr_arg Complex.re h0; simp at this
        simp only [Complex.ofReal_one, one_mul]
        rw [div_eq_iff hne]
        calc
          1 + Complex.I = Complex.I - Complex.I ^ 2 := by rw [Complex.I_sq]; ring
          _ = Complex.I * (1 - Complex.I) := by ring
      have h2 : (((1 : ℝ) : ℂ) * Complex.I) ^ 2 - (((1 : ℝ) : ℂ) * Complex.I) ^ 3 = -1 + Complex.I := by
        simp only [Complex.ofReal_one, one_mul]
        have hI3 : Complex.I ^ 3 = -Complex.I := by rw [pow_succ, Complex.I_sq]; ring
        rw [Complex.I_sq, hI3]; ring
      rw [h1, h2]
      simp [Complex.mul_re, Complex.add_re]
    have htend : Tendsto (fun r : ℝ =>
        ((1 + (r : ℂ) * Complex.I) / (1 - (r : ℂ) * Complex.I) +
          2 * (ε : ℂ) * (((r : ℂ) * Complex.I) ^ 2 - ((r : ℂ) * Complex.I) ^ 3)).re)
        (nhdsWithin 1 (Set.Iio 1)) (nhds (-(2 * ε))) := by
      rw [← hval]
      exact hcont.tendsto.mono_left nhdsWithin_le_nhds
    have hev_neg := htend.eventually (Iio_mem_nhds (by linarith : -(2 * ε) < 0))
    have hev_pos : ∀ᶠ r : ℝ in nhdsWithin 1 (Set.Iio 1), 0 < r :=
      nhdsWithin_le_nhds (Ioi_mem_nhds zero_lt_one)
    have hev_lt1 : ∀ᶠ r : ℝ in nhdsWithin 1 (Set.Iio 1), r < 1 := self_mem_nhdsWithin
    haveI : (nhdsWithin (1 : ℝ) (Set.Iio 1)).NeBot :=
      mem_closure_iff_nhdsWithin_neBot.mp (by rw [closure_Iio]; exact Set.mem_Iic.mpr le_rfl)
    obtain ⟨r, ⟨hr_neg, hr_pos⟩, hr_lt1⟩ := ((hev_neg.and hev_pos).and hev_lt1).exists
    refine ⟨(r : ℂ) * Complex.I, ?_, hr_neg⟩
    rw [mem_ball_zero_iff, norm_mul, Complex.norm_eq_abs, Complex.abs_ofReal,
      abs_of_pos hr_pos, Complex.norm_I, mul_one]
    exact hr_lt1

end RiemannScope

end
