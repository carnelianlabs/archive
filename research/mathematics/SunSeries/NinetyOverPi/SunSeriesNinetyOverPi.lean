/- # A proof of Sun's conjectural series for 90/π

∑ (357 n + 103) C(2n,n) F_n(−324) / 2160^n = 90/π,
where F_n(x) = ∑ C(n,k) C(n+2k,2k) C(2k,k) x^(n−k), 0 ≤ k ≤ n


## Abstract
Z.-W. Sun conjectured this identity in 2011 and offered a prize for its first rigorous proof.
It is listed as open in his 2023 paper in Colloquium Mathematicum.
The 2024 paper of van Hoeij, Tsai and Ye likewise counts it among the remaining conjectures.

We prove it by writing the series as a combination of two first derivatives, taken at one point, of a double hypergeometric function in two variables.
On a rational curve through this point, the derivative across the curve vanishes because of a covector that is flat along it.
The derivative along the curve is given by a Ramanujan–Sato series of level 30.
We evaluate this Ramanujan–Sato series at a CM point by a modular parametrisation and a modular equation of degree 7.


Copyright 2026 Yerem Park. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Reader's Edition, Version 1.0.0, 2026-12-06
https://doi.org/10.5281/zenodo.24869159

All main results are formally verified.
The accompanying manuscript will be deposited separately.
Both the manuscript and code are under continuous revision.
Refer to README for more details.



## Main results
 ______ __________________________________________ __________________________________________________________________________________________________________________________________________________________
|  RN  |  THEOREM                                 |  DECLARATION                                                                                                                                             |
|——————|——————————————————————————————————————————|——————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————|
|  01  |  Main theorem                            |  Sun.series_5_1, hasSum_sunSeries_ninety_div_pi, hasSum_sunSeries_ninety_div_pi_explicit                                                                 |
|  02  |  Corollary 1.4                           |  hasSum_sunSeries_split                                                                                                                                  |
|  03  |  Proposition 2.5                         |  levelThirtyConvergence, curveRestriction                                                                                                                |
|  04  |  Proposition 3.1                         |  transversalCombination_eq_zero                                                                                                                          |
|  05  |  Proposition 4.4                         |  schwarzianForm_eq_zero, localParametrization                                                                                                            |
|  06  |  Proposition 4.7                         |  modularEquationOfDegreeSeven                                                                                                                            |
|  07  |  Corollary 4.8                           |  degreeSevenPolynomial_fixedMatrix                                                                                                                       |
|  08  |  Proposition 4.10                        |  hasSum_levelThirty_series                                                                                                                               |
|  09  |  Corollary 4.11                          |  tangentialCombination_eq_five_div_pi                                                                                                                    |
|  10  |  Proposition G1                          |  oneOverPiFormula_at_fixedPoint                                                                                                                          |
|  11  |  Valence formula                         |  sum_orderAtInfty_le_Gamma0                                                                                                                              |
|  12  |  Transformation law of η                 |  eta_multiplier_exists                                                                                                                                   |
|  13  |  Growth of η at the cusps                |  twoSided_eta_cusp                                                                                                                                       |
|  14  |  Index of Γ0(N)                          |  index_Gamma0_eq_mul_prod                                                                                                                                |
 ‾‾‾‾‾‾ ‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾ ‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾


## Structure of the proof
 ______ __________________________________________ __________________________________________________________________________________________________________________________________________________________
|  RN  |  CATEGORY                                |  STATEMENT                                                                                                                                               |
|——————|——————————————————————————————————————————|——————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————|
|  01  |  Sun's series for 90/π                   |  The file rests on Mathlib alone, and Sun's conjecture (5.1) is stated in his notation                                                                   |
|  02  |  The function U and its two operators    |  The double series U converges on a polydisc, two differential operators annihilate it, and Sun's series equals 18 R1 − 7 R2                             |
|  03  |  Proposition 3.1                         |  R2 = 0                                                                                                                                                  |
|  04  |  The 1/π formula at a fixed point        |  R1 = 5/π, by Proposition G1 and six statements proved in later sections                                                                                 |
|  05  |  Classical results                       |  The valence formula as an inequality over cosets, the index formula for Γ0(N) and the transformation law of η hold, and w^24 is invariant under Γ0(30)  |
|  06  |  The curve C1 and the level-30 function  |  F30 converges on \|X\| < 1/5, and U(C1(ν)) = (1 + 4X) F30(X) with X = (1 − ν)/(4ν) for 1 ≤ ν ≤ 5/3                                                      |
|  07  |  The functions w, X and H                |  −11 < H(τ0) < −5 with H(τ0) real, w(W15 τ) = w(τ), and w(γτ) = w(τ) for every γ in Γ0(30)                                                               |
|  08  |  The modular equation of degree 7        |  Ψ7(H(τ), H(7τ)) = 0 on the upper half plane                                                                                                             |
|  09  |  The modular parametrisation             |  q X′ = X √G(X) F30(X) on the disc \|q\| < 3/25                                                                                                          |
|  10  |  Proof of the main theorem               |  ∑ (357 n + 103) C(2n,n) F_n(−324) / 2160^n = 90/π, first under six hypotheses, then without hypotheses                                                  |
|  11  |  Axiom audit                             |  Both forms of the main theorem rest on propositional extensionality, the axiom of choice and quotient soundness alone                                   |
 ‾‾‾‾‾‾ ‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾ ‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾
-/






/-  ## [ 1 ]  Sun's series for 90/π: his conjecture (5.1) holds -/

/- ### [1.1]  Imports: the file rests on Mathlib alone -/

module
public import  Mathlib
open           Complex Filter Topology ModularForm
open scoped    Real ComplexOrder
set_option     maxRecDepth 20000
variable       {𝕜 : Type*} [RCLike 𝕜]



/- ### [1.2]  Main theorem: ∑ (357k+103)/2160^k C(2k,k) F_k(−324) = 90/π -/
namespace Sun
    @[expose] public noncomputable def F (n : ℕ) (x : ℝ) : ℝ :=
        ∑ k ∈ Finset.range (n + 1), n.choose k * (n + 2 * k).choose (2 * k) * (2 * k).choose k * x ^ (n - k)
    @[expose] public def Equation_5_1 : Prop :=
        ∑' k : ℕ, (357 * k + 103) / 2160 ^ k * (2 * k).choose k * F k (-324)  = 90 / π
    end Sun






/-  ## [ 2 ]  The function U and its two operators: Sun's series equals 18 R1 − 7 R2 -/

/- ### [2.1]  Objects: F_n, the coefficients A(j,k), the double series U and its moments -/

def sunPolynomialCoefficient (n k : ℕ) : ℕ :=
    n.choose k * (n + 2 * k).choose (2 * k) * (2 * k).choose k

noncomputable def sunPolynomial (n : ℕ) (x : ℝ) : ℝ :=
    ∑ k ∈ Finset.range (n + 1), (sunPolynomialCoefficient n k : ℝ) * x ^ (n - k)

noncomputable def generatingCoefficient (j k : ℕ) : ℚ :=
    ((2 * (j + k)).choose (j + k) : ℚ) * (j + 3 * k).factorial / ((k.factorial : ℚ) ^ 3
        * j.factorial)

noncomputable def doubleSeriesTerm (p q : 𝕜) (i : ℕ × ℕ) : 𝕜 :=
    (generatingCoefficient i.1 i.2 : 𝕜) * p ^ i.1 * q ^ i.2

noncomputable def generatingMoment (a b : ℕ) (p q : 𝕜) : 𝕜 :=
    ∑' i : ℕ × ℕ, (i.1 : 𝕜) ^ a * ((i.1 : 𝕜) + i.2) ^ b * doubleSeriesTerm p q i

noncomputable def generatingFunction (t x : ℝ) : ℝ :=
    ∑' i : ℕ × ℕ, (generatingCoefficient i.1 i.2 : ℝ) * (t * x) ^ i.1 * t ^ i.2

noncomputable def tangentialCombination : ℝ :=
    21 * (1 / 2160 * deriv (fun t => generatingFunction t (-324)) (1 / 2160))
        + 3 * generatingFunction (1 / 2160) (-324)
        + 5040 * deriv (fun x => generatingFunction (1 / 2160) x) (-324)

noncomputable def transversalCombination : ℝ :=
    3 * (1 / 2160 * deriv (fun t => generatingFunction t (-324)) (1 / 2160))
        - 7 * generatingFunction (1 / 2160) (-324)
        + 12960 * deriv (fun x => generatingFunction (1 / 2160) x) (-324)



/- ### [2.2]  Coefficients: C(2n,n) C(n,k) C(n+2k,2k) C(2k,k) = A(n − k, k) for k ≤ n -/

lemma sunPolynomialCoefficient_mul_factorial {n k : ℕ} (hk : k ≤ n) :
        sunPolynomialCoefficient n k * (k.factorial ^ 3 * (n - k).factorial) = (n + 2
            * k).factorial := by
    have h1 := Nat.choose_mul_factorial_mul_factorial hk
    have h2 := Nat.add_choose_mul_factorial_mul_factorial n (2 * k)
    have h3 : (2 * k).choose k * k.factorial * k.factorial = (2 * k).factorial := by
        have := Nat.add_choose_mul_factorial_mul_factorial k k
        rwa [← two_mul] at this
    calc sunPolynomialCoefficient n k * (k.factorial ^ 3 * (n - k).factorial)
        _ = (n.choose k * k.factorial * (n - k).factorial) * (n + 2 * k).choose (2 * k)
                * ((2 * k).choose k * k.factorial * k.factorial) := by
            unfold sunPolynomialCoefficient
            ring
        _ = (n + 2 * k).factorial := by
            rw [h1, h3, ← h2]
            ring

lemma centralBinomial_mul_sunPolynomialCoefficient {n k : ℕ} (hk : k ≤ n) :
        ((2 * n).choose n : ℚ) * sunPolynomialCoefficient n k = generatingCoefficient (n
            - k) k := by
    have h : (sunPolynomialCoefficient n k : ℚ) * ((k.factorial : ℚ) ^ 3 * (n - k).factorial) = (n
        + 2 * k).factorial := by
        exact_mod_cast sunPolynomialCoefficient_mul_factorial hk
    have hpos : ((k.factorial : ℚ) ^ 3 * (n - k).factorial) ≠ 0 := by positivity
    rw [generatingCoefficient, Nat.sub_add_cancel hk, show n - k + 3 * k = n + 2 * k by omega,
        ← h]
    field_simp



/-  ### [2.3]  Lemma 1.3: U converges absolutely on the polydisc |p| ≤ 0.152, |q| ≤ 1/2100 -/

/- #### [2.3.1]  Bound: A(j,k) ≤ [4(1+s)]^j [108((1+s)/s)^3]^k for every s > 0 -/

lemma generatingCoefficient_eq_choose (j k : ℕ) :
        generatingCoefficient j k = ((2 * (j + k)).choose (j + k) : ℚ) * (j + 3 * k).choose (3 * k)
            * (3 * k).choose k * (2 * k).choose k := by
    have h1 : ((j + 3 * k).choose (3 * k) : ℚ) * j.factorial * (3 * k).factorial = (j + 3
        * k).factorial := by
        exact_mod_cast Nat.add_choose_mul_factorial_mul_factorial j (3 * k)
    have h2 : ((3 * k).choose k : ℚ) * (2 * k).factorial * k.factorial = (3 * k).factorial := by
        have := Nat.add_choose_mul_factorial_mul_factorial (2 * k) k
        rw [show 2 * k + k = 3 * k by ring] at this
        exact_mod_cast this
    have h3 : ((2 * k).choose k : ℚ) * k.factorial * k.factorial = (2 * k).factorial := by
        have := Nat.add_choose_mul_factorial_mul_factorial k k
        rw [← two_mul] at this
        exact_mod_cast this
    have hk : (k.factorial : ℚ) ≠ 0 := by positivity
    have hj : (j.factorial : ℚ) ≠ 0 := by positivity
    rw [generatingCoefficient, ← h1, ← h2, ← h3]
    field_simp

lemma generatingCoefficient_nonneg (j k : ℕ) : 0 ≤ generatingCoefficient j k := by
    rw [generatingCoefficient]
    positivity

lemma choose_mul_pow_le_add_pow {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) {m i : ℕ} (hi : i ≤ m) :
        x ^ i * y ^ (m - i) * m.choose i ≤ (x + y) ^ m := by
    rw [add_pow]
    exact Finset.single_le_sum (f := fun l => x ^ l * y ^ (m - l) * (m.choose l : ℝ))
        (fun l _ => by positivity) (Finset.mem_range.2 (Nat.lt_succ_of_le hi))

lemma generatingCoefficient_le (s : ℝ) (hs : 0 < s) (j k : ℕ) :
        (generatingCoefficient j k : ℝ) ≤ (4 * (1 + s)) ^ j * (108 * ((1 + s) / s) ^ 3) ^ k := by
    have h1 : (((2 * (j + k)).choose (j + k) : ℕ) : ℝ) ≤ 4 ^ (j + k) := by
        have := Nat.centralBinom_le_four_pow (j + k)
        rw [Nat.centralBinom_eq_two_mul_choose] at this
        exact_mod_cast this
    have h2 : (((j + 3 * k).choose (3 * k) : ℕ) : ℝ) ≤ (s + 1) ^ (j + 3 * k) / s ^ (3 * k) := by
        have := choose_mul_pow_le_add_pow hs.le zero_le_one (m := j + 3 * k) (i := 3 * k) (by omega)
        rw [one_pow, mul_one] at this
        rw [le_div_iff₀ (by positivity)]
        linarith
    have h3 : (((3 * k).choose k : ℕ) : ℝ) ≤ 27 ^ k / 4 ^ k := by
        have := choose_mul_pow_le_add_pow zero_le_one (show (0 : ℝ) ≤ 2 by norm_num)
            (m := 3 * k) (i := k) (by omega)
        rw [one_pow, one_mul, show 3 * k - k = 2 * k by omega, show (1 : ℝ) + 2 = 3 by norm_num,
            pow_mul, pow_mul] at this
        rw [le_div_iff₀ (by positivity)]
        norm_num at this ⊢
        linarith
    have h4 : (((2 * k).choose k : ℕ) : ℝ) ≤ 4 ^ k := by
        have := Nat.centralBinom_le_four_pow k
        rw [Nat.centralBinom_eq_two_mul_choose] at this
        exact_mod_cast this
    have hA : (generatingCoefficient j k : ℝ) = (((2 * (j + k)).choose (j + k) : ℕ) : ℝ)
            * (((j + 3 * k).choose (3 * k) : ℕ) : ℝ) * (((3 * k).choose k : ℕ) : ℝ)
            * (((2 * k).choose k : ℕ) : ℝ) := by
        rw [generatingCoefficient_eq_choose]
        push_cast
        ring
    rw [hA]
    calc _ ≤ 4 ^ (j + k) * ((s + 1) ^ (j + 3 * k) / s ^ (3 * k)) * (27 ^ k / 4 ^ k) * 4 ^ k := by
            gcongr
        _ = (4 * (1 + s)) ^ j * (108 * ((1 + s) / s) ^ 3) ^ k := by
            have hs' : s ≠ 0 := hs.ne'
            have e3 : (((1 + s) / s) ^ 3) ^ k = (1 + s) ^ (3 * k) / s ^ (3 * k) := by
                rw [← pow_mul, div_pow]
            have e4 : (108 : ℝ) ^ k = 4 ^ k * 27 ^ k := by
                rw [← mul_pow]
                norm_num
            rw [mul_pow, mul_pow, e3, e4, add_comm s 1, pow_add]
            field_simp
            ring



/- #### [2.3.2]  Majorant: polynomially weighted terms have a summable majorant on the polydisc -/

noncomputable def polydiscMajorant (d : ℕ) (i : ℕ × ℕ) : ℝ :=
    ((i.1 : ℝ) + i.2 + 1) ^ d * (generatingCoefficient i.1 i.2 : ℝ)
        * (152 / 1000) ^ i.1 * (1 / 2100) ^ i.2

lemma polydiscMajorant_nonneg (d : ℕ) (i : ℕ × ℕ) : 0 ≤ polydiscMajorant d i := by
    have : (0 : ℝ) ≤ generatingCoefficient i.1 i.2 := by
        exact_mod_cast generatingCoefficient_nonneg i.1 i.2
    unfold polydiscMajorant
    positivity

lemma summable_succ_pow_mul_geometric (m : ℕ) {r : ℝ} (h0 : 0 < r) (h1 : r < 1) :
        Summable fun j : ℕ => ((j : ℝ) + 1) ^ m * r ^ j := by
    have h := summable_pow_mul_geometric_of_norm_lt_one (R := ℝ) m
        (show ‖r‖ < 1 by rwa [Real.norm_of_nonneg h0.le])
    refine (((summable_nat_add_iff 1).mpr h).mul_left r⁻¹).congr fun j => ?_
    push_cast
    rw [pow_succ]
    field_simp

lemma summable_polydiscMajorant (d : ℕ) : Summable (polydiscMajorant d) := by
    have s1 := summable_succ_pow_mul_geometric d (r := 988 / 1000) (by norm_num) (by norm_num)
    have s2 := summable_succ_pow_mul_geometric d (r := 108 * (13 / 5) ^ 3 / 2100) (by norm_num)
        (by norm_num)
    refine (s1.mul_of_nonneg s2 (fun j => by positivity) (fun k => by positivity)).of_nonneg_of_le
        (polydiscMajorant_nonneg d) fun i => ?_
    obtain ⟨j, k⟩ := i
    have hA := generatingCoefficient_le (5 / 8) (by norm_num) j k
    rw [show (4 * (1 + (5 / 8 : ℝ))) = 13 / 2 by norm_num,
        show ((1 + (5 / 8 : ℝ)) / (5 / 8)) = 13 / 5 by norm_num] at hA
    have hA0 : (0 : ℝ) ≤ generatingCoefficient j k := by
        exact_mod_cast generatingCoefficient_nonneg j k
    have hjk : ((j : ℝ) + k + 1) ^ d ≤ ((j : ℝ) + 1) ^ d * ((k : ℝ) + 1) ^ d := by
        rw [← mul_pow]
        have hj : (0 : ℝ) ≤ j := j.cast_nonneg
        have hk : (0 : ℝ) ≤ k := k.cast_nonneg
        exact pow_le_pow_left₀ (by positivity) (by nlinarith) d
    have r1 : ((988 : ℝ) / 1000) ^ j = (13 / 2) ^ j * (152 / 1000) ^ j := by
        rw [← mul_pow]
        norm_num
    have r2 : ((108 : ℝ) * (13 / 5) ^ 3 / 2100) ^ k
            = (108 * (13 / 5) ^ 3) ^ k * (1 / 2100) ^ k := by
        rw [← mul_pow]
        norm_num
    calc ((j : ℝ) + k + 1) ^ d * (generatingCoefficient j k : ℝ)
            * (152 / 1000) ^ j * (1 / 2100) ^ k
        _ ≤ (((j : ℝ) + 1) ^ d * ((k : ℝ) + 1) ^ d) * ((13 / 2) ^ j * (108 * (13 / 5) ^ 3) ^ k)
                * (152 / 1000) ^ j * (1 / 2100) ^ k := by
            gcongr
        _ = ((j : ℝ) + 1) ^ d * (988 / 1000) ^ j
                * (((k : ℝ) + 1) ^ d * (108 * (13 / 5) ^ 3 / 2100) ^ k) := by
            rw [r1, r2]
            ring

lemma norm_weighted_term_le {w : 𝕜} {C : ℝ} {d : ℕ} {i : ℕ × ℕ}
        (hw : ‖w‖ ≤ C * ((i.1 : ℝ) + i.2 + 1) ^ d) {p q : 𝕜} (hp : ‖p‖ ≤ 152 / 1000)
        (hq : ‖q‖ ≤ 1 / 2100) :
        ‖w * doubleSeriesTerm p q i‖ ≤ C * polydiscMajorant d i := by
    have hA0 : (0 : ℝ) ≤ generatingCoefficient i.1 i.2 := by
        exact_mod_cast generatingCoefficient_nonneg i.1 i.2
    have e : ‖(generatingCoefficient i.1 i.2 : 𝕜)‖ = (generatingCoefficient i.1 i.2 : ℝ) := by
        rw [← RCLike.ofReal_ratCast, RCLike.norm_ofReal, abs_of_nonneg hA0]
    have hC : 0 ≤ C * ((i.1 : ℝ) + i.2 + 1) ^ d := (norm_nonneg w).trans hw
    unfold doubleSeriesTerm polydiscMajorant
    rw [norm_mul, norm_mul, norm_mul, norm_pow, norm_pow, e]
    calc ‖w‖ * ((generatingCoefficient i.1 i.2 : ℝ) * ‖p‖ ^ i.1 * ‖q‖ ^ i.2)
        _ ≤ C * ((i.1 : ℝ) + i.2 + 1) ^ d
                * ((generatingCoefficient i.1 i.2 : ℝ) * (152 / 1000) ^ i.1
                    * (1 / 2100) ^ i.2) := by
            gcongr
        _ = _ := by ring

lemma summable_weighted_term {w : ℕ × ℕ → 𝕜} {C : ℝ} {d : ℕ}
        (hw : ∀ i, ‖w i‖ ≤ C * ((i.1 : ℝ) + i.2 + 1) ^ d) {p q : 𝕜} (hp : ‖p‖ ≤ 152 / 1000)
        (hq : ‖q‖ ≤ 1 / 2100) :
        Summable fun i => w i * doubleSeriesTerm p q i :=
    ((summable_polydiscMajorant d).mul_left C).of_norm_bounded
        fun i => norm_weighted_term_le (hw i) hp hq

lemma norm_moment_weight_le (a b : ℕ) (i : ℕ × ℕ) :
        ‖(i.1 : 𝕜) ^ a * ((i.1 : 𝕜) + i.2) ^ b‖ ≤ 1 * ((i.1 : ℝ) + i.2 + 1) ^ (a + b) := by
    have e : ‖((i.1 : 𝕜) + i.2)‖ = (i.1 : ℝ) + i.2 := by
        rw [← Nat.cast_add, RCLike.norm_natCast, Nat.cast_add]
    have h1 : (0 : ℝ) ≤ i.1 := i.1.cast_nonneg
    have h2 : (0 : ℝ) ≤ i.2 := i.2.cast_nonneg
    rw [norm_mul, norm_pow, norm_pow, RCLike.norm_natCast, e, one_mul, pow_add]
    exact mul_le_mul (pow_le_pow_left₀ h1 (by linarith) a)
        (pow_le_pow_left₀ (by positivity) (by linarith) b) (by positivity) (by positivity)

lemma summable_moment_term (a b : ℕ) {p q : 𝕜} (hp : ‖p‖ ≤ 152 / 1000) (hq : ‖q‖ ≤ 1 / 2100) :
        Summable fun i : ℕ × ℕ => (i.1 : 𝕜) ^ a * ((i.1 : 𝕜) + i.2) ^ b * doubleSeriesTerm p q i :=
    summable_weighted_term (norm_moment_weight_le a b) hp hq

lemma hasSum_generatingMoment (a b : ℕ) {p q : 𝕜} (hp : ‖p‖ ≤ 152 / 1000)
        (hq : ‖q‖ ≤ 1 / 2100) :
        HasSum (fun i : ℕ × ℕ => (i.1 : 𝕜) ^ a * ((i.1 : 𝕜) + i.2) ^ b * doubleSeriesTerm p q i)
            (generatingMoment a b p q) :=
    (summable_moment_term a b hp hq).hasSum



/-  ### [2.4]  Corollary 1.4: Sun's series equals 18 R1 − 7 R2 -/

/- #### [2.4.1]  Summation: a summable double series is summed by n = j + k -/

lemma hasSum_antidiagonal {f : ℕ × ℕ → ℝ} {s : ℝ} (h : HasSum f s) :
        HasSum (fun n => ∑ k ∈ Finset.range (n + 1), f (n - k, k)) s := by
    have e := (Finset.HasAntidiagonal.sigmaAntidiagonalEquivProd (A := ℕ)).hasSum_iff.mpr h
    refine e.sigma fun n => ?_
    have h1 := hasSum_fintype (fun c : Finset.HasAntidiagonal.antidiagonal n => f c.1)
    have h2 : ∑ c : Finset.HasAntidiagonal.antidiagonal n, f c.1
            = ∑ k ∈ Finset.range (n + 1), f (n - k, k) := by
        rw [Finset.sum_coe_sort (Finset.HasAntidiagonal.antidiagonal n) f,
            ← Finset.Nat.sum_antidiagonal_swap, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
        rfl
    rw [h2] at h1
    exact h1



/- #### [2.4.2]  Moments: on the polydisc, series in F_n and F_n′ combine U, θU and (x d_x)U -/

lemma hasDerivAt_sunPolynomial (n : ℕ) (x : ℝ) :
        HasDerivAt (sunPolynomial n)
            (∑ k ∈ Finset.range (n + 1),
                (sunPolynomialCoefficient n k : ℝ) * ((n - k : ℕ) * x ^ (n - k - 1))) x :=
    HasDerivAt.fun_sum fun k _ => (hasDerivAt_pow (n - k) x).const_mul _

lemma natCast_mul_pow_pred (m : ℕ) {x : ℝ} (hx : x ≠ 0) :
        (m : ℝ) * x ^ (m - 1) = m * x ^ m / x := by
    cases m with
    | zero => simp
    | succ m =>
        rw [Nat.add_sub_cancel, pow_succ]
        field_simp

lemma hasSum_sunSeries (α β γ : ℝ) {t x : ℝ} (hx : x ≠ 0) (hp : ‖t * x‖ ≤ 152 / 1000)
        (hq : ‖t‖ ≤ 1 / 2100) :
        HasSum (fun n : ℕ => ((2 * n).choose n : ℝ) * t ^ n
                * ((α * n + β) * sunPolynomial n x + γ * deriv (sunPolynomial n) x))
            (α * generatingMoment 0 1 (t * x) t + β * generatingMoment 0 0 (t * x) t
                + γ / x * generatingMoment 1 0 (t * x) t) := by
    have h := hasSum_antidiagonal ((((hasSum_generatingMoment 0 1 hp hq).mul_left α).add
        ((hasSum_generatingMoment 0 0 hp hq).mul_left β)).add
        ((hasSum_generatingMoment 1 0 hp hq).mul_left (γ / x)))
    convert h using 1
    funext n
    rw [(hasDerivAt_sunPolynomial n x).deriv, sunPolynomial, Finset.mul_sum, Finset.mul_sum,
        ← Finset.sum_add_distrib, Finset.mul_sum]
    refine Finset.sum_congr rfl fun k hk => ?_
    obtain ⟨m, rfl⟩ : ∃ m, n = m + k := ⟨n - k, by
        have := Finset.mem_range.mp hk
        omega⟩
    have hA : (generatingCoefficient m k : ℝ)
            = ((2 * (m + k)).choose (m + k) : ℝ) * (sunPolynomialCoefficient (m + k) k : ℝ) := by
        have := centralBinomial_mul_sunPolynomialCoefficient (Nat.le_add_left k m)
        rw [Nat.add_sub_cancel] at this
        exact_mod_cast this.symm
    simp only [doubleSeriesTerm, Nat.add_sub_cancel]
    rw [hA, natCast_mul_pow_pred m hx]
    push_cast
    field_simp
    ring



/- #### [2.4.3]  Termwise differentiation: the moments along a curve inside the polydisc -/

lemma natCast_mul_pow_pred_le {r : ℝ} (hr : 0 ≤ r) (h : 1 ≤ 2100 * r) (j : ℕ) :
        (j : ℝ) * r ^ (j - 1) ≤ 2100 * (j * r ^ j) := by
    cases j with
    | zero => simp
    | succ m =>
        rw [Nat.add_sub_cancel, pow_succ]
        have h1 : (0 : ℝ) ≤ ((m + 1 : ℕ) : ℝ) * r ^ m := by positivity
        nlinarith

lemma hasDerivAt_generatingMoment_comp (a b : ℕ) {T : Set 𝕜} (hT : IsOpen T)
        (hT' : IsPreconnected T) {p q p' q' : 𝕜 → 𝕜} {K : ℝ}
        (hp : ∀ ν ∈ T, HasDerivAt p (p' ν) ν) (hq : ∀ ν ∈ T, HasDerivAt q (q' ν) ν)
        (hpb : ∀ ν ∈ T, ‖p ν‖ ≤ 152 / 1000) (hqb : ∀ ν ∈ T, ‖q ν‖ ≤ 1 / 2100)
        (hp'b : ∀ ν ∈ T, ‖p' ν‖ ≤ K) (hq'b : ∀ ν ∈ T, ‖q' ν‖ ≤ K) {ν : 𝕜} (hν : ν ∈ T) :
        HasDerivAt (fun ν => generatingMoment a b (p ν) (q ν))
            (∑' i : ℕ × ℕ, (i.1 : 𝕜) ^ a * ((i.1 : 𝕜) + i.2) ^ b
                * (generatingCoefficient i.1 i.2 : 𝕜)
                * (i.1 * p ν ^ (i.1 - 1) * p' ν * q ν ^ i.2
                    + p ν ^ i.1 * (i.2 * q ν ^ (i.2 - 1) * q' ν))) ν := by
    have hK : 0 ≤ K := (norm_nonneg _).trans (hp'b ν hν)
    refine hasDerivAt_tsum_of_isPreconnected
        (u := fun i => 2100 * K * polydiscMajorant (a + b + 1) i)
        (g := fun (i : ℕ × ℕ) y => (i.1 : 𝕜) ^ a * ((i.1 : 𝕜) + i.2) ^ b
            * doubleSeriesTerm (p y) (q y) i)
        (g' := fun (i : ℕ × ℕ) y => (i.1 : 𝕜) ^ a * ((i.1 : 𝕜) + i.2) ^ b
            * (generatingCoefficient i.1 i.2 : 𝕜)
            * (i.1 * p y ^ (i.1 - 1) * p' y * q y ^ i.2 + p y ^ i.1 * (i.2 * q y ^ (i.2 - 1)
                * q' y)))
        ((summable_polydiscMajorant (a + b + 1)).mul_left _) hT hT' (fun i y hy => ?_)
        (fun i y hy => ?_) hν (summable_moment_term a b (hpb ν hν) (hqb ν hν)) hν
    next =>
        have h1 : HasDerivAt (fun y => p y ^ i.1) (i.1 * p y ^ (i.1 - 1) * p' y) y :=
            (hp y hy).fun_pow i.1
        have h2 : HasDerivAt (fun y => q y ^ i.2) (i.2 * q y ^ (i.2 - 1) * q' y) y :=
            (hq y hy).fun_pow i.2
        have h3 := (h1.mul h2).const_mul
            ((i.1 : 𝕜) ^ a * ((i.1 : 𝕜) + i.2) ^ b * (generatingCoefficient i.1 i.2 : 𝕜))
        refine (h3.congr_deriv rfl).congr_of_eventuallyEq (Filter.Eventually.of_forall fun y => ?_)
        simp only [doubleSeriesTerm, Pi.mul_apply]
        ring
    next =>
        have hA0 : (0 : ℝ) ≤ generatingCoefficient i.1 i.2 := by
            exact_mod_cast generatingCoefficient_nonneg i.1 i.2
        have e : ‖(generatingCoefficient i.1 i.2 : 𝕜)‖ = (generatingCoefficient i.1 i.2 : ℝ) := by
            rw [← RCLike.ofReal_ratCast, RCLike.norm_ofReal, abs_of_nonneg hA0]
        have hw := norm_moment_weight_le (𝕜 := 𝕜) a b i
        rw [one_mul] at hw
        have b1 : ‖(i.1 : 𝕜) * p y ^ (i.1 - 1) * p' y * q y ^ i.2‖
                ≤ 2100 * K * (i.1 * ((152 / 1000) ^ i.1 * (1 / 2100) ^ i.2)) := by
            rw [norm_mul, norm_mul, norm_mul, norm_pow, norm_pow, RCLike.norm_natCast]
            calc (i.1 : ℝ) * ‖p y‖ ^ (i.1 - 1) * ‖p' y‖ * ‖q y‖ ^ i.2
                _ ≤ (i.1 : ℝ) * (152 / 1000) ^ (i.1 - 1) * K * (1 / 2100) ^ i.2 := by
                    gcongr
                    · exact hpb y hy
                    · exact hp'b y hy
                    · exact hqb y hy
                _ ≤ 2100 * (i.1 * (152 / 1000) ^ i.1) * K * (1 / 2100) ^ i.2 := by
                    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
                        (natCast_mul_pow_pred_le (r := 152 / 1000) (by norm_num) (by norm_num) i.1)
                        hK) (by positivity)
                _ = _ := by ring
        have b2 : ‖p y ^ i.1 * ((i.2 : 𝕜) * q y ^ (i.2 - 1) * q' y)‖
                ≤ 2100 * K * (i.2 * ((152 / 1000) ^ i.1 * (1 / 2100) ^ i.2)) := by
            rw [norm_mul, norm_mul, norm_mul, norm_pow, norm_pow, RCLike.norm_natCast]
            calc ‖p y‖ ^ i.1 * ((i.2 : ℝ) * ‖q y‖ ^ (i.2 - 1) * ‖q' y‖)
                _ ≤ (152 / 1000) ^ i.1 * ((i.2 : ℝ) * (1 / 2100) ^ (i.2 - 1) * K) := by
                    gcongr
                    · exact hpb y hy
                    · exact hqb y hy
                    · exact hq'b y hy
                _ ≤ (152 / 1000) ^ i.1 * (2100 * (i.2 * (1 / 2100) ^ i.2) * K) := by
                    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
                        (natCast_mul_pow_pred_le (r := 1 / 2100) (by norm_num) (by norm_num) i.2)
                        hK) (by positivity)
                _ = _ := by ring
        have h1 : (0 : ℝ) ≤ i.1 := i.1.cast_nonneg
        have h2 : (0 : ℝ) ≤ i.2 := i.2.cast_nonneg
        rw [norm_mul, norm_mul, e]
        calc ‖(i.1 : 𝕜) ^ a * ((i.1 : 𝕜) + i.2) ^ b‖ * (generatingCoefficient i.1 i.2 : ℝ)
                * ‖(i.1 : 𝕜) * p y ^ (i.1 - 1) * p' y * q y ^ i.2
                    + p y ^ i.1 * ((i.2 : 𝕜) * q y ^ (i.2 - 1) * q' y)‖
            _ ≤ ((i.1 : ℝ) + i.2 + 1) ^ (a + b) * (generatingCoefficient i.1 i.2 : ℝ)
                    * (2100 * K * (i.1 * ((152 / 1000) ^ i.1 * (1 / 2100) ^ i.2))
                        + 2100 * K * (i.2 * ((152 / 1000) ^ i.1 * (1 / 2100) ^ i.2))) := by
                gcongr
                exact (norm_add_le _ _).trans (add_le_add b1 b2)
            _ ≤ 2100 * K * polydiscMajorant (a + b + 1) i := by
                unfold polydiscMajorant
                rw [pow_succ]
                have h3 : (0 : ℝ) ≤ ((i.1 : ℝ) + i.2 + 1) ^ (a + b)
                        * (generatingCoefficient i.1 i.2 : ℝ) * (2100 * K)
                        * ((152 / 1000) ^ i.1 * (1 / 2100) ^ i.2) := by positivity
                nlinarith

lemma tsum_moment_derivative (a b : ℕ) {p q : 𝕜} (hp : ‖p‖ ≤ 152 / 1000) (hq : ‖q‖ ≤ 1 / 2100)
        (hp0 : p ≠ 0) (hq0 : q ≠ 0) (p' q' : 𝕜) :
        ∑' i : ℕ × ℕ, (i.1 : 𝕜) ^ a * ((i.1 : 𝕜) + i.2) ^ b * (generatingCoefficient i.1 i.2 : 𝕜)
                * (i.1 * p ^ (i.1 - 1) * p' * q ^ i.2 + p ^ i.1 * (i.2 * q ^ (i.2 - 1) * q'))
            = p' / p * generatingMoment (a + 1) b p q
                + q' / q * (generatingMoment a (b + 1) p q - generatingMoment (a + 1) b p q) := by
    have h1 := hasSum_generatingMoment (a + 1) b hp hq
    have h2 := hasSum_generatingMoment a (b + 1) hp hq
    refine HasSum.tsum_eq ?_
    convert (h1.mul_left (p' / p)).add ((h2.sub h1).mul_left (q' / q)) using 1
    funext i
    have e1 : ∀ (m : ℕ) (x : 𝕜), x ≠ 0 → (m : 𝕜) * x ^ (m - 1) = m * x ^ m / x := by
        intro m x hx
        cases m with
        | zero => simp
        | succ m =>
            rw [Nat.add_sub_cancel, pow_succ]
            field_simp
    rw [e1 i.1 p hp0, e1 i.2 q hq0]
    simp only [doubleSeriesTerm]
    field_simp
    ring



/- #### [2.4.4]  Evaluation: at P0 = (1/2160, −324) Sun's series is 18 R1 − 7 R2 -/

lemma generatingFunction_eq (t x : ℝ) :
        generatingFunction t x = generatingMoment 0 0 (t * x) t := by
    simp [generatingFunction, generatingMoment, doubleSeriesTerm]

lemma eulerDerivative_generatingFunction :
        1 / 2160 * deriv (fun t => generatingFunction t (-324)) (1 / 2160)
            = generatingMoment 0 1 (-3 / 20 : ℝ) (1 / 2160) := by
    have h := hasDerivAt_generatingMoment_comp (𝕜 := ℝ) 0 0 (T := Set.Ioo 0 (1 / 2140)) isOpen_Ioo
        isPreconnected_Ioo (p := fun t => t * (-324)) (q := fun t => t) (p' := fun _ => -324)
        (q' := fun _ => 1) (K := 324)
        (fun t _ => by simpa using (hasDerivAt_id' t).mul_const (-324 : ℝ))
        (fun t _ => hasDerivAt_id' t)
        (fun t ht => by
            rw [Real.norm_eq_abs, abs_le]
            constructor <;> linarith [ht.1, ht.2])
        (fun t ht => by
            rw [Real.norm_eq_abs, abs_le]
            constructor <;> linarith [ht.1, ht.2])
        (fun t _ => by norm_num) (fun t _ => by norm_num) (ν := 1 / 2160)
        ⟨by norm_num, by norm_num⟩
    have e : (fun t => generatingFunction t (-324))
            = fun t => generatingMoment 0 0 (t * (-324)) t :=
        funext fun t => generatingFunction_eq t (-324)
    rw [e, h.deriv, tsum_moment_derivative 0 0 (by norm_num) (by norm_num) (by norm_num)
        (by norm_num)]
    norm_num
    ring

lemma derivative_generatingFunction :
        deriv (fun x => generatingFunction (1 / 2160) x) (-324)
            = -(1 / 324) * generatingMoment 1 0 (-3 / 20 : ℝ) (1 / 2160) := by
    have h := hasDerivAt_generatingMoment_comp (𝕜 := ℝ) 0 0 (T := Set.Ioo (-328) (-320)) isOpen_Ioo
        isPreconnected_Ioo (p := fun x => 1 / 2160 * x) (q := fun _ => 1 / 2160)
        (p' := fun _ => 1 / 2160) (q' := fun _ => 0) (K := 1)
        (fun x _ => by simpa using (hasDerivAt_id' x).const_mul (1 / 2160 : ℝ))
        (fun x _ => hasDerivAt_const x _)
        (fun x hx => by
            rw [Real.norm_eq_abs, abs_le]
            constructor <;> linarith [hx.1, hx.2])
        (fun x hx => by norm_num) (fun x _ => by norm_num) (fun x _ => by norm_num) (ν := -324)
        ⟨by norm_num, by norm_num⟩
    have e : (fun x => generatingFunction (1 / 2160) x)
            = fun x => generatingMoment 0 0 (1 / 2160 * x) (1 / 2160) :=
        funext fun x => generatingFunction_eq (1 / 2160) x
    rw [e, h.deriv, tsum_moment_derivative 0 0 (by norm_num) (by norm_num) (by norm_num)
        (by norm_num)]
    norm_num

lemma tangentialCombination_eq :
        tangentialCombination = 21 * generatingMoment 0 1 (-3 / 20 : ℝ) (1 / 2160)
            + 3 * generatingMoment 0 0 (-3 / 20 : ℝ) (1 / 2160)
            + 5040 / (-324) * generatingMoment 1 0 (-3 / 20 : ℝ) (1 / 2160) := by
    rw [tangentialCombination, eulerDerivative_generatingFunction, derivative_generatingFunction,
        generatingFunction_eq]
    norm_num
    ring

lemma transversalCombination_eq :
        transversalCombination = 3 * generatingMoment 0 1 (-3 / 20 : ℝ) (1 / 2160)
            + (-7) * generatingMoment 0 0 (-3 / 20 : ℝ) (1 / 2160)
            + 12960 / (-324) * generatingMoment 1 0 (-3 / 20 : ℝ) (1 / 2160) := by
    rw [transversalCombination, eulerDerivative_generatingFunction, derivative_generatingFunction,
        generatingFunction_eq]
    norm_num
    ring

lemma hasSum_tangentialCombination :
        HasSum (fun n : ℕ => ((2 * n).choose n : ℝ) / 2160 ^ n
            * ((21 * n + 3) * sunPolynomial n (-324) + 5040 * deriv (sunPolynomial n) (-324)))
            tangentialCombination := by
    have h := hasSum_sunSeries 21 3 5040 (t := 1 / 2160) (x := -324) (by norm_num) (by norm_num)
        (by norm_num)
    rw [tangentialCombination_eq]
    convert h using 1
    next =>
        funext n
        rw [one_div_pow]
        ring
    next => norm_num

lemma hasSum_transversalCombination :
        HasSum (fun n : ℕ => ((2 * n).choose n : ℝ) / 2160 ^ n
            * ((3 * n - 7) * sunPolynomial n (-324) + 12960 * deriv (sunPolynomial n) (-324)))
            transversalCombination := by
    have h := hasSum_sunSeries 3 (-7) 12960 (t := 1 / 2160) (x := -324) (by norm_num) (by norm_num)
        (by norm_num)
    rw [transversalCombination_eq]
    convert h using 1
    next =>
        funext n
        rw [one_div_pow]
        ring
    next => norm_num

theorem hasSum_sunSeries_split :
        HasSum (fun n : ℕ => (357 * n + 103 : ℝ) * ((2 * n).choose n) * sunPolynomial n (-324)
            / 2160 ^ n) (18 * tangentialCombination - 7 * transversalCombination) := by
    convert (hasSum_tangentialCombination.mul_left 18).sub
        (hasSum_transversalCombination.mul_left 7) using 1
    funext n
    ring



/-  ### [2.5]  Lemma 1.2: the operators ∑ L_i θ^i and X_dx d_x + ∑ X_i θ^i annihilate U -/

/- #### [2.5.1]  Recurrences: A(j,k) satisfies a recurrence in j and a recurrence in k -/

lemma centralBinomial_succ (n : ℕ) :
        ((2 * (n + 1)).choose (n + 1) : ℚ) = 2 * (2 * (n : ℚ) + 1) * (2 * n).choose n / (n
            + 1) := by
    have h := Nat.succ_mul_centralBinom_succ n
    simp only [Nat.centralBinom_eq_two_mul_choose] at h
    have h' : ((n : ℚ) + 1) * ((2 * (n + 1)).choose (n + 1) : ℚ)
            = 2 * (2 * (n : ℚ) + 1) * (2 * n).choose n := by exact_mod_cast h
    rw [eq_div_iff (by positivity)]
    linarith

lemma generatingCoefficient_succ_left (j k m : ℕ) (hm : m = j + 1) :
        ((j : ℚ) + k + 1) * ((j : ℚ) + 1) * generatingCoefficient m k
            = 2 * (2 * ((j : ℚ) + k) + 1) * ((j : ℚ) + 3 * k + 1) * generatingCoefficient j k := by
    subst hm
    have e1 : j + 1 + k = (j + k) + 1 := by ring
    have e2 : j + 1 + 3 * k = (j + 3 * k) + 1 := by ring
    rw [generatingCoefficient, generatingCoefficient, e1, e2, centralBinomial_succ,
        Nat.factorial_succ (j + 3 * k), Nat.factorial_succ j]
    push_cast
    field_simp

lemma generatingCoefficient_succ_right (j k m : ℕ) (hm : m = k + 1) :
        ((j : ℚ) + k + 1) * ((k : ℚ) + 1) ^ 3 * generatingCoefficient j m
            = 2 * (2 * ((j : ℚ) + k) + 1) * ((j : ℚ) + 3 * k + 1) * ((j : ℚ) + 3 * k + 2)
                * ((j : ℚ) + 3 * k + 3) * generatingCoefficient j k := by
    subst hm
    have e1 : j + (k + 1) = (j + k) + 1 := by ring
    have e2 : j + 3 * (k + 1) = (j + 3 * k) + 1 + 1 + 1 := by ring
    rw [generatingCoefficient, generatingCoefficient, e1, e2, centralBinomial_succ,
        Nat.factorial_succ (j + 3 * k + 1 + 1),
        Nat.factorial_succ (j + 3 * k + 1), Nat.factorial_succ (j + 3 * k), Nat.factorial_succ k]
    push_cast
    field_simp
    ring



/- #### [2.5.2]  Coefficient identity: the coefficients of (∑ L_i θ^i) U vanish -/

noncomputable def thetaMonomialCoefficient (J K : ℕ) : ℤ × ℕ × ℕ × ℕ → ℚ
    | (c, ea, eb, i) =>
        if eb ≤ J ∧ ea - eb ≤ K then
            (c : ℚ) * (((J - eb) + (K - (ea - eb)) : ℕ) : ℚ) ^ i * generatingCoefficient (J
                - eb) (K - (ea - eb))
        else 0

noncomputable def derivativeMonomialCoefficient (J K : ℕ) : ℤ × ℕ × ℕ → ℚ
    | (c, ea, eb) =>
        if eb ≤ J + 1 ∧ ea + 1 - eb ≤ K then
            (c : ℚ) * ((J + 1 - eb : ℕ) : ℚ) * generatingCoefficient (J + 1 - eb) (K - (ea + 1
                - eb))
        else 0

def operatorLMonomials : List (ℤ × ℕ × ℕ × ℕ) :=
    [(-1200, 4, 4, 0), (288, 3, 3, 0), (-24, 2, 2, 0), (-4880, 4, 4, 1), (1344, 3, 3, 1),
        (-120, 2, 2, 1), (60, 2, 1, 1), (2, 1, 1, 1), (12, 1, 0, 1), (-6560, 4, 4, 2),
        (2328, 3, 3, 2), (-228, 2, 2, 2), (120, 2, 1, 2), (14, 1, 1, 2), (78, 1, 0, 2),
        (-3520, 4, 4, 3), (1856, 3, 3, 3), (-252, 2, 2, 3), (-540, 2, 1, 3), (-2, 1, 1, 3),
        (162, 1, 0, 3), (1, 0, 0, 3), (-640, 4, 4, 4), (544, 3, 3, 4), (-168, 2, 2, 4),
        (-1080, 2, 1, 4), (22, 1, 1, 4), (108, 1, 0, 4), (-1, 0, 0, 4)]

noncomputable def operatorLCoefficient (J K : ℕ) : ℚ := (operatorLMonomials.map (thetaMonomialCoefficient J K)).sum

lemma generatingCoefficient_shift_0_1 (a b : ℕ) :
        (((b:ℚ) + 1)^3*((a:ℚ) + (b:ℚ) + 1)) * generatingCoefficient a (b + 1) = (2*((a:ℚ)
            + 3*(b:ℚ) + 1)*((a:ℚ) + 3*(b:ℚ) + 2)*((a:ℚ) + 3*(b:ℚ) + 3)*(2*(a:ℚ) + 2*(b:ℚ) + 1))
            * generatingCoefficient a b := by
    have s0 := generatingCoefficient_succ_right a b (b + 1) rfl
    linear_combination (1) * s0

lemma generatingCoefficient_shift_1_0 (a b : ℕ) :
        (((a:ℚ) + 1)*((a:ℚ) + (b:ℚ) + 1)) * generatingCoefficient (a + 1) b = (2*((a:ℚ) + 3*(b:ℚ)
            + 1)*(2*(a:ℚ) + 2*(b:ℚ) + 1)) * generatingCoefficient a b := by
    have s0 := generatingCoefficient_succ_left a b (a + 1) rfl
    linear_combination (1) * s0

lemma generatingCoefficient_shift_1_1 (a b : ℕ) :
        (((a:ℚ) + 1)*((b:ℚ) + 1)^3*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + (b:ℚ) + 2))
            * generatingCoefficient (a + 1) (b + 1) = (4*((a:ℚ) + 3*(b:ℚ) + 1)*((a:ℚ) + 3*(b:ℚ)
            + 2)*((a:ℚ) + 3*(b:ℚ) + 3)*((a:ℚ) + 3*(b:ℚ) + 4)*(2*(a:ℚ) + 2*(b:ℚ) + 1)*(2*(a:ℚ)
            + 2*(b:ℚ) + 3)) * generatingCoefficient a b := by
    have s0 := generatingCoefficient_succ_right a b (b + 1) rfl
    have s1 := generatingCoefficient_succ_left a (b + 1) (a + 1) rfl
    push_cast at s0 s1
    linear_combination (2*((a:ℚ) + 3*(b:ℚ) + 4)*(2*(a:ℚ) + 2*(b:ℚ) + 3)) * s0 + (((b:ℚ)
        + 1)^3*((a:ℚ) + (b:ℚ) + 1)) * s1

lemma generatingCoefficient_shift_2_0 (a b : ℕ) :
        (((a:ℚ) + 1)*((a:ℚ) + 2)*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + (b:ℚ) + 2))
            * generatingCoefficient (a + 2) b = (4*((a:ℚ) + 3*(b:ℚ) + 1)*((a:ℚ) + 3*(b:ℚ)
            + 2)*(2*(a:ℚ) + 2*(b:ℚ) + 1)*(2*(a:ℚ) + 2*(b:ℚ) + 3)) * generatingCoefficient a b := by
    have s0 := generatingCoefficient_succ_left a b (a + 1) rfl
    have s1 := generatingCoefficient_succ_left (a + 1) b (a + 2) rfl
    push_cast at s0 s1
    linear_combination (2*((a:ℚ) + 3*(b:ℚ) + 2)*(2*(a:ℚ) + 2*(b:ℚ) + 3)) * s0 + (((a:ℚ)
        + 1)*((a:ℚ) + (b:ℚ) + 1)) * s1

lemma generatingCoefficient_shift_2_1 (a b : ℕ) :
        (((a:ℚ) + 1)*((a:ℚ) + 2)*((b:ℚ) + 1)^3*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + (b:ℚ) + 2)*((a:ℚ)
            + (b:ℚ) + 3)) * generatingCoefficient (a + 2) (b + 1) = (8*((a:ℚ) + 3*(b:ℚ)
            + 1)*((a:ℚ) + 3*(b:ℚ) + 2)*((a:ℚ) + 3*(b:ℚ) + 3)*((a:ℚ) + 3*(b:ℚ) + 4)*((a:ℚ)
            + 3*(b:ℚ) + 5)*(2*(a:ℚ) + 2*(b:ℚ) + 1)*(2*(a:ℚ) + 2*(b:ℚ) + 3)*(2*(a:ℚ) + 2*(b:ℚ)
            + 5)) * generatingCoefficient a b := by
    have s0 := generatingCoefficient_succ_right a b (b + 1) rfl
    have s1 := generatingCoefficient_succ_left a (b + 1) (a + 1) rfl
    have s2 := generatingCoefficient_succ_left (a + 1) (b + 1) (a + 2) rfl
    push_cast at s0 s1 s2
    linear_combination (4*((a:ℚ) + 3*(b:ℚ) + 4)*((a:ℚ) + 3*(b:ℚ) + 5)*(2*(a:ℚ) + 2*(b:ℚ)
        + 3)*(2*(a:ℚ) + 2*(b:ℚ) + 5)) * s0 + (2*((b:ℚ) + 1)^3*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + 3*(b:ℚ)
        + 5)*(2*(a:ℚ) + 2*(b:ℚ) + 5)) * s1 + (((a:ℚ) + 1)*((b:ℚ) + 1)^3*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ)
        + (b:ℚ) + 2)) * s2

lemma generatingCoefficient_shift_3_0 (a b : ℕ) :
        (((a:ℚ) + 1)*((a:ℚ) + 2)*((a:ℚ) + 3)*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + (b:ℚ) + 2)*((a:ℚ)
            + (b:ℚ) + 3)) * generatingCoefficient (a + 3) b = (8*((a:ℚ) + 3*(b:ℚ) + 1)*((a:ℚ)
            + 3*(b:ℚ) + 2)*((a:ℚ) + 3*(b:ℚ) + 3)*(2*(a:ℚ) + 2*(b:ℚ) + 1)*(2*(a:ℚ) + 2*(b:ℚ)
            + 3)*(2*(a:ℚ) + 2*(b:ℚ) + 5)) * generatingCoefficient a b := by
    have s0 := generatingCoefficient_succ_left a b (a + 1) rfl
    have s1 := generatingCoefficient_succ_left (a + 1) b (a + 2) rfl
    have s2 := generatingCoefficient_succ_left (a + 2) b (a + 3) rfl
    push_cast at s0 s1 s2
    linear_combination (4*((a:ℚ) + 3*(b:ℚ) + 2)*((a:ℚ) + 3*(b:ℚ) + 3)*(2*(a:ℚ) + 2*(b:ℚ)
        + 3)*(2*(a:ℚ) + 2*(b:ℚ) + 5)) * s0 + (2*((a:ℚ) + 1)*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + 3*(b:ℚ)
        + 3)*(2*(a:ℚ) + 2*(b:ℚ) + 5)) * s1 + (((a:ℚ) + 1)*((a:ℚ) + 2)*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ)
        + (b:ℚ) + 2)) * s2

lemma generatingCoefficient_shift_3_1 (a b : ℕ) :
        (((a:ℚ) + 1)*((a:ℚ) + 2)*((a:ℚ) + 3)*((b:ℚ) + 1)^3*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + (b:ℚ)
            + 2)*((a:ℚ) + (b:ℚ) + 3)*((a:ℚ) + (b:ℚ) + 4)) * generatingCoefficient (a + 3) (b + 1)
            = (16*((a:ℚ) + 3*(b:ℚ) + 1)*((a:ℚ) + 3*(b:ℚ) + 2)*((a:ℚ) + 3*(b:ℚ) + 3)*((a:ℚ)
            + 3*(b:ℚ) + 4)*((a:ℚ) + 3*(b:ℚ) + 5)*((a:ℚ) + 3*(b:ℚ) + 6)*(2*(a:ℚ) + 2*(b:ℚ)
            + 1)*(2*(a:ℚ) + 2*(b:ℚ) + 3)*(2*(a:ℚ) + 2*(b:ℚ) + 5)*(2*(a:ℚ) + 2*(b:ℚ) + 7))
            * generatingCoefficient a b := by
    have s0 := generatingCoefficient_succ_right a b (b + 1) rfl
    have s1 := generatingCoefficient_succ_left a (b + 1) (a + 1) rfl
    have s2 := generatingCoefficient_succ_left (a + 1) (b + 1) (a + 2) rfl
    have s3 := generatingCoefficient_succ_left (a + 2) (b + 1) (a + 3) rfl
    push_cast at s0 s1 s2 s3
    linear_combination (8*((a:ℚ) + 3*(b:ℚ) + 4)*((a:ℚ) + 3*(b:ℚ) + 5)*((a:ℚ) + 3*(b:ℚ)
        + 6)*(2*(a:ℚ) + 2*(b:ℚ) + 3)*(2*(a:ℚ) + 2*(b:ℚ) + 5)*(2*(a:ℚ) + 2*(b:ℚ) + 7)) * s0
        + (4*((b:ℚ) + 1)^3*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + 3*(b:ℚ) + 5)*((a:ℚ) + 3*(b:ℚ)
        + 6)*(2*(a:ℚ) + 2*(b:ℚ) + 5)*(2*(a:ℚ) + 2*(b:ℚ) + 7)) * s1 + (2*((a:ℚ) + 1)*((b:ℚ)
        + 1)^3*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + (b:ℚ) + 2)*((a:ℚ) + 3*(b:ℚ) + 6)*(2*(a:ℚ) + 2*(b:ℚ)
        + 7)) * s2 + (((a:ℚ) + 1)*((a:ℚ) + 2)*((b:ℚ) + 1)^3*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + (b:ℚ)
        + 2)*((a:ℚ) + (b:ℚ) + 3)) * s3

lemma generatingCoefficient_shift_4_0 (a b : ℕ) :
        (((a:ℚ) + 1)*((a:ℚ) + 2)*((a:ℚ) + 3)*((a:ℚ) + 4)*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + (b:ℚ)
            + 2)*((a:ℚ) + (b:ℚ) + 3)*((a:ℚ) + (b:ℚ) + 4)) * generatingCoefficient (a + 4) b
            = (16*((a:ℚ) + 3*(b:ℚ) + 1)*((a:ℚ) + 3*(b:ℚ) + 2)*((a:ℚ) + 3*(b:ℚ) + 3)*((a:ℚ)
            + 3*(b:ℚ) + 4)*(2*(a:ℚ) + 2*(b:ℚ) + 1)*(2*(a:ℚ) + 2*(b:ℚ) + 3)*(2*(a:ℚ) + 2*(b:ℚ)
            + 5)*(2*(a:ℚ) + 2*(b:ℚ) + 7)) * generatingCoefficient a b := by
    have s0 := generatingCoefficient_succ_left a b (a + 1) rfl
    have s1 := generatingCoefficient_succ_left (a + 1) b (a + 2) rfl
    have s2 := generatingCoefficient_succ_left (a + 2) b (a + 3) rfl
    have s3 := generatingCoefficient_succ_left (a + 3) b (a + 4) rfl
    push_cast at s0 s1 s2 s3
    linear_combination (8*((a:ℚ) + 3*(b:ℚ) + 2)*((a:ℚ) + 3*(b:ℚ) + 3)*((a:ℚ) + 3*(b:ℚ)
        + 4)*(2*(a:ℚ) + 2*(b:ℚ) + 3)*(2*(a:ℚ) + 2*(b:ℚ) + 5)*(2*(a:ℚ) + 2*(b:ℚ) + 7)) * s0
        + (4*((a:ℚ) + 1)*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + 3*(b:ℚ) + 3)*((a:ℚ) + 3*(b:ℚ) + 4)*(2*(a:ℚ)
        + 2*(b:ℚ) + 5)*(2*(a:ℚ) + 2*(b:ℚ) + 7)) * s1 + (2*((a:ℚ) + 1)*((a:ℚ) + 2)*((a:ℚ) + (b:ℚ)
        + 1)*((a:ℚ) + (b:ℚ) + 2)*((a:ℚ) + 3*(b:ℚ) + 4)*(2*(a:ℚ) + 2*(b:ℚ) + 7)) * s2 + (((a:ℚ)
        + 1)*((a:ℚ) + 2)*((a:ℚ) + 3)*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + (b:ℚ) + 2)*((a:ℚ) + (b:ℚ) + 3))
        * s3

lemma generatingCoefficient_shift_4_1 (a b : ℕ) :
        (((a:ℚ) + 1)*((a:ℚ) + 2)*((a:ℚ) + 3)*((a:ℚ) + 4)*((b:ℚ) + 1)^3*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ)
            + (b:ℚ) + 2)*((a:ℚ) + (b:ℚ) + 3)*((a:ℚ) + (b:ℚ) + 4)*((a:ℚ) + (b:ℚ) + 5))
            * generatingCoefficient (a + 4) (b + 1) = (32*((a:ℚ) + 3*(b:ℚ) + 1)*((a:ℚ) + 3*(b:ℚ)
            + 2)*((a:ℚ) + 3*(b:ℚ) + 3)*((a:ℚ) + 3*(b:ℚ) + 4)*((a:ℚ) + 3*(b:ℚ) + 5)*((a:ℚ)
            + 3*(b:ℚ) + 6)*((a:ℚ) + 3*(b:ℚ) + 7)*(2*(a:ℚ) + 2*(b:ℚ) + 1)*(2*(a:ℚ) + 2*(b:ℚ)
            + 3)*(2*(a:ℚ) + 2*(b:ℚ) + 5)*(2*(a:ℚ) + 2*(b:ℚ) + 7)*(2*(a:ℚ) + 2*(b:ℚ) + 9))
            * generatingCoefficient a b := by
    have s0 := generatingCoefficient_succ_right a b (b + 1) rfl
    have s1 := generatingCoefficient_succ_left a (b + 1) (a + 1) rfl
    have s2 := generatingCoefficient_succ_left (a + 1) (b + 1) (a + 2) rfl
    have s3 := generatingCoefficient_succ_left (a + 2) (b + 1) (a + 3) rfl
    have s4 := generatingCoefficient_succ_left (a + 3) (b + 1) (a + 4) rfl
    push_cast at s0 s1 s2 s3 s4
    linear_combination (16*((a:ℚ) + 3*(b:ℚ) + 4)*((a:ℚ) + 3*(b:ℚ) + 5)*((a:ℚ) + 3*(b:ℚ)
        + 6)*((a:ℚ) + 3*(b:ℚ) + 7)*(2*(a:ℚ) + 2*(b:ℚ) + 3)*(2*(a:ℚ) + 2*(b:ℚ) + 5)*(2*(a:ℚ)
        + 2*(b:ℚ) + 7)*(2*(a:ℚ) + 2*(b:ℚ) + 9)) * s0 + (8*((b:ℚ) + 1)^3*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ)
        + 3*(b:ℚ) + 5)*((a:ℚ) + 3*(b:ℚ) + 6)*((a:ℚ) + 3*(b:ℚ) + 7)*(2*(a:ℚ) + 2*(b:ℚ)
        + 5)*(2*(a:ℚ) + 2*(b:ℚ) + 7)*(2*(a:ℚ) + 2*(b:ℚ) + 9)) * s1 + (4*((a:ℚ) + 1)*((b:ℚ)
        + 1)^3*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + (b:ℚ) + 2)*((a:ℚ) + 3*(b:ℚ) + 6)*((a:ℚ) + 3*(b:ℚ)
        + 7)*(2*(a:ℚ) + 2*(b:ℚ) + 7)*(2*(a:ℚ) + 2*(b:ℚ) + 9)) * s2 + (2*((a:ℚ) + 1)*((a:ℚ)
        + 2)*((b:ℚ) + 1)^3*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + (b:ℚ) + 2)*((a:ℚ) + (b:ℚ) + 3)*((a:ℚ)
        + 3*(b:ℚ) + 7)*(2*(a:ℚ) + 2*(b:ℚ) + 9)) * s3 + (((a:ℚ) + 1)*((a:ℚ) + 2)*((a:ℚ) + 3)*((b:ℚ)
        + 1)^3*((a:ℚ) + (b:ℚ) + 1)*((a:ℚ) + (b:ℚ) + 2)*((a:ℚ) + (b:ℚ) + 3)*((a:ℚ) + (b:ℚ) + 4)) * s4

lemma operatorLCoefficient_bulk (a b : ℕ) : operatorLCoefficient (a + 4) (b + 1) = 0 := by
    have k01 := generatingCoefficient_shift_0_1 a b
    have k11 := generatingCoefficient_shift_1_1 a b
    have k21 := generatingCoefficient_shift_2_1 a b
    have k30 := generatingCoefficient_shift_3_0 a b
    have k31 := generatingCoefficient_shift_3_1 a b
    have k40 := generatingCoefficient_shift_4_0 a b
    have k41 := generatingCoefficient_shift_4_1 a b
    have hD : (((a:ℚ) + 1)*((a:ℚ) + 2)*((a:ℚ) + 3)*((a:ℚ) + 4)*((b:ℚ) + 1)^3*((a:ℚ) + (b:ℚ)
        + 1)*((a:ℚ) + (b:ℚ) + 2)*((a:ℚ) + (b:ℚ) + 3) : ℚ) ≠ 0 := by positivity
    simp [operatorLCoefficient, operatorLMonomials, thetaMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (-80*((a:ℚ) + 1)*((a:ℚ) + 2)*((a:ℚ) + 3)*((a:ℚ)
        + 4)*((a:ℚ) + (b:ℚ) + 2)^2*((a:ℚ) + (b:ℚ) + 3)*(2*(a:ℚ) + 2*(b:ℚ) + 3)*(2*(a:ℚ) + 2*(b:ℚ)
        + 5)*(2*(a:ℚ) + 2*(b:ℚ) + 7)) * k01 + (8*((a:ℚ) + 2)*((a:ℚ) + 3)*((a:ℚ) + 4)*((a:ℚ)
        + (b:ℚ) + 3)*(2*(a:ℚ) + 2*(b:ℚ) + 5)*(2*(a:ℚ) + 2*(b:ℚ) + 7)*(17*(a:ℚ)^2 + 34*(a:ℚ)*(b:ℚ)
        + 92*(a:ℚ) + 17*(b:ℚ)^2 + 92*(b:ℚ) + 128)) * k11 + (-12*((a:ℚ) + 3)*((a:ℚ) + 4)*(2*(a:ℚ)
        + 2*(b:ℚ) + 7)*(7*(a:ℚ)^3 + 21*(a:ℚ)^2*(b:ℚ) + 70*(a:ℚ)^2 + 21*(a:ℚ)*(b:ℚ)^2
        + 140*(a:ℚ)*(b:ℚ) + 237*(a:ℚ) + 7*(b:ℚ)^3 + 70*(b:ℚ)^2 + 237*(b:ℚ) + 272)) * k21
        + (-60*((a:ℚ) + 4)*((b:ℚ) + 1)^3*((a:ℚ) + (b:ℚ) + 3)*(2*(a:ℚ) + 2*(b:ℚ) + 7)*(3*(a:ℚ)
        + 3*(b:ℚ) + 8)*(3*(a:ℚ) + 3*(b:ℚ) + 10)) * k30 + (2*((a:ℚ) + 4)*(11*(a:ℚ)^3
        + 33*(a:ℚ)^2*(b:ℚ) + 131*(a:ℚ)^2 + 33*(a:ℚ)*(b:ℚ)^2 + 262*(a:ℚ)*(b:ℚ) + 527*(a:ℚ)
        + 11*(b:ℚ)^3 + 131*(b:ℚ)^2 + 527*(b:ℚ) + 717)) * k31 + (6*((b:ℚ) + 1)^3*(2*(a:ℚ) + 2*(b:ℚ)
        + 9)*(3*(a:ℚ) + 3*(b:ℚ) + 13)*(3*(a:ℚ) + 3*(b:ℚ) + 14)) * k40 + (-((a:ℚ) + (b:ℚ) + 5)^2)
        * k41

lemma operatorLCoefficient_left_strip_0 (b : ℕ) : operatorLCoefficient (0) (b + 1) = 0 := by
    have k01 := generatingCoefficient_shift_0_1 0 b
    simp only [Nat.cast_zero] at k01
    have hD : ((b:ℚ) + 1 : ℚ) ≠ 0 := by positivity
    simp [operatorLCoefficient, operatorLMonomials, thetaMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (-(b:ℚ)) * k01

lemma operatorLCoefficient_left_strip_1 (b : ℕ) : operatorLCoefficient (1) (b + 1) = 0 := by
    have k01 := generatingCoefficient_shift_0_1 0 b
    have k10 := generatingCoefficient_shift_1_0 0 b
    have k11 := generatingCoefficient_shift_1_1 0 b
    simp only [Nat.zero_add, Nat.cast_zero] at k01 k10 k11
    have hD : (((b:ℚ) + 1)^3 : ℚ) ≠ 0 := by positivity
    simp [operatorLCoefficient, operatorLMonomials, thetaMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (2*(11*(b:ℚ)^3 + 32*(b:ℚ)^2 + 38*(b:ℚ) + 18))
        * k01 + (6*((b:ℚ) + 1)^3*(2*(b:ℚ) + 3)*(3*(b:ℚ) + 4)*(3*(b:ℚ) + 5)) * k10 + (-((b:ℚ)
        + 2)^2) * k11

lemma operatorLCoefficient_left_strip_2 (b : ℕ) : operatorLCoefficient (2) (b + 1) = 0 := by
    have k01 := generatingCoefficient_shift_0_1 0 b
    have k10 := generatingCoefficient_shift_1_0 0 b
    have k11 := generatingCoefficient_shift_1_1 0 b
    have k20 := generatingCoefficient_shift_2_0 0 b
    have k21 := generatingCoefficient_shift_2_1 0 b
    simp only [Nat.zero_add, Nat.cast_zero] at k01 k10 k11 k20 k21
    have hD : (2*((b:ℚ) + 1)^4 : ℚ) ≠ 0 := by positivity
    simp [operatorLCoefficient, operatorLMonomials, thetaMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (-24*(2*(b:ℚ) + 3)*(7*(b:ℚ)^3 + 28*(b:ℚ)^2
        + 41*(b:ℚ) + 22)) * k01 + (-120*((b:ℚ) + 1)^4*(2*(b:ℚ) + 3)*(3*(b:ℚ) + 2)*(3*(b:ℚ) + 4))
        * k10 + (4*(11*(b:ℚ)^3 + 65*(b:ℚ)^2 + 135*(b:ℚ) + 99)) * k11 + (6*((b:ℚ) + 1)^3*(2*(b:ℚ)
        + 5)*(3*(b:ℚ) + 7)*(3*(b:ℚ) + 8)) * k20 + (-((b:ℚ) + 3)^2) * k21

lemma operatorLCoefficient_left_strip_3 (b : ℕ) : operatorLCoefficient (3) (b + 1) = 0 := by
    have k01 := generatingCoefficient_shift_0_1 0 b
    have k11 := generatingCoefficient_shift_1_1 0 b
    have k20 := generatingCoefficient_shift_2_0 0 b
    have k21 := generatingCoefficient_shift_2_1 0 b
    have k30 := generatingCoefficient_shift_3_0 0 b
    have k31 := generatingCoefficient_shift_3_1 0 b
    simp only [Nat.zero_add, Nat.cast_zero] at k01 k11 k20 k21 k30 k31
    have hD : (6*((b:ℚ) + 1)^4*((b:ℚ) + 2) : ℚ) ≠ 0 := by positivity
    simp [operatorLCoefficient, operatorLMonomials, thetaMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (48*((b:ℚ) + 2)*(2*(b:ℚ) + 3)*(2*(b:ℚ)
        + 5)*(17*(b:ℚ)^2 + 58*(b:ℚ) + 53)) * k01 + (-72*(2*(b:ℚ) + 5)*(7*(b:ℚ)^3 + 49*(b:ℚ)^2
        + 118*(b:ℚ) + 98)) * k11 + (-180*((b:ℚ) + 1)^3*((b:ℚ) + 2)*(2*(b:ℚ) + 5)*(3*(b:ℚ)
        + 5)*(3*(b:ℚ) + 7)) * k20 + (6*(11*(b:ℚ)^3 + 98*(b:ℚ)^2 + 298*(b:ℚ) + 310)) * k21
        + (6*((b:ℚ) + 1)^3*(2*(b:ℚ) + 7)*(3*(b:ℚ) + 10)*(3*(b:ℚ) + 11)) * k30 + (-((b:ℚ) + 4)^2)
        * k31

lemma operatorLCoefficient_bottom_strip (a : ℕ) : operatorLCoefficient (a + 4) (0) = 0 := by
    have k10 := generatingCoefficient_shift_1_0 a 0
    have k20 := generatingCoefficient_shift_2_0 a 0
    have k30 := generatingCoefficient_shift_3_0 a 0
    have k40 := generatingCoefficient_shift_4_0 a 0
    simp only [Nat.cast_zero] at k10 k20 k30 k40
    have hD : (((a:ℚ) + 1)^2*((a:ℚ) + 2)^2*((a:ℚ) + 3) : ℚ) ≠ 0 := by positivity
    simp [operatorLCoefficient, operatorLMonomials, thetaMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (8*((a:ℚ) + 2)^2*((a:ℚ) + 3)*(2*(a:ℚ)
        + 3)*(2*(a:ℚ) + 5)*(17*(a:ℚ)^2 + 58*(a:ℚ) + 53)) * k10 + (-12*((a:ℚ) + 3)*(2*(a:ℚ)
        + 5)*(7*(a:ℚ)^3 + 49*(a:ℚ)^2 + 118*(a:ℚ) + 98)) * k20 + (2*(11*(a:ℚ)^3 + 98*(a:ℚ)^2
        + 298*(a:ℚ) + 310)) * k30 + (-(a:ℚ) - 4) * k40

lemma operatorLCoefficient_corner_0 : operatorLCoefficient (0) (0) = 0 := by
    have hD : (1 : ℚ) ≠ 0 := by positivity
    simp [operatorLCoefficient, operatorLMonomials, thetaMonomialCoefficient]

lemma operatorLCoefficient_corner_1 : operatorLCoefficient (1) (0) = 0 := by
    have k10 := generatingCoefficient_shift_1_0 0 0
    simp only [Nat.zero_add, Nat.cast_zero] at k10
    have hD : (1 : ℚ) ≠ 0 := by positivity
    simp [operatorLCoefficient, operatorLMonomials, thetaMonomialCoefficient]

lemma operatorLCoefficient_corner_2 : operatorLCoefficient (2) (0) = 0 := by
    have k10 := generatingCoefficient_shift_1_0 0 0
    have k20 := generatingCoefficient_shift_2_0 0 0
    simp only [Nat.zero_add, Nat.cast_zero] at k10 k20
    have hD : (1 : ℚ) ≠ 0 := by positivity
    simp [operatorLCoefficient, operatorLMonomials, thetaMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (36) * k10 + (-2) * k20

lemma operatorLCoefficient_corner_3 : operatorLCoefficient (3) (0) = 0 := by
    have k10 := generatingCoefficient_shift_1_0 0 0
    have k20 := generatingCoefficient_shift_2_0 0 0
    have k30 := generatingCoefficient_shift_3_0 0 0
    simp only [Nat.zero_add, Nat.cast_zero] at k10 k20 k30
    have hD : (2 : ℚ) ≠ 0 := by positivity
    simp [operatorLCoefficient, operatorLMonomials, thetaMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (-1584) * k10 + (198) * k20 + (-3) * k30

def operatorLSymbol {R : Type*} [CommRing R] (t x y : R) : R :=
    -24*t^2*x^2*(50*t^2*x^2 - 12*t*x + 1)
    + (-2*t*(2440*t^3*x^4 - 672*t^2*x^3 + 60*t*x^2 - 30*t*x - x - 6)) * y
    + (-2*t*(3280*t^3*x^4 - 1164*t^2*x^3 + 114*t*x^2 - 60*t*x - 7*x - 39)) * y ^ 2
    + (-3520*t^4*x^4 + 1856*t^3*x^3 - 252*t^2*x^2 - 540*t^2*x - 2*t*x + 162*t + 1) * y ^ 3
    + (-(10*t*x - 1)*(64*t^3*x^3 - 48*t^2*x^2 + 12*t*x + 108*t - 1)) * y ^ 4

lemma operatorLMonomials_symbol {R : Type*} [CommRing R] (t x y : R) :
        (operatorLMonomials.map fun μ => (μ.1 : R) * t ^ μ.2.1 * x ^ μ.2.2.1 * y ^ μ.2.2.2).sum
            = operatorLSymbol t x y := by
    simp [operatorLMonomials, operatorLSymbol]
    ring

lemma operatorLMonomials_shape : ∀ m ∈ operatorLMonomials, m.2.2.1 ≤ m.2.1 := by
    decide

lemma operatorLCoefficient_eq_zero (J K : ℕ) : operatorLCoefficient J K = 0 := by
    cases K with
    | zero =>
        rcases (show J < 4 ∨ 4 ≤ J by omega) with h | h
        next =>
            interval_cases J
            exacts [operatorLCoefficient_corner_0, operatorLCoefficient_corner_1,
                operatorLCoefficient_corner_2, operatorLCoefficient_corner_3]
        next =>
            obtain ⟨a, rfl⟩ : ∃ a, J = a + 4 := ⟨J - 4, by omega⟩
            exact operatorLCoefficient_bottom_strip a
    | succ b =>
        rcases (show J < 4 ∨ 4 ≤ J by omega) with h | h
        next =>
            interval_cases J
            exacts [operatorLCoefficient_left_strip_0 b, operatorLCoefficient_left_strip_1 b,
                operatorLCoefficient_left_strip_2 b,
                operatorLCoefficient_left_strip_3 b]
        next =>
            obtain ⟨a, rfl⟩ : ∃ a, J = a + 4 := ⟨J - 4, by omega⟩
            exact operatorLCoefficient_bulk a b



/- #### [2.5.3]  Coefficient identity: the coefficients of (X_dx d_x + ∑ X_i θ^i) U vanish -/

def operatorXThetaMonomials : List (ℤ × ℕ × ℕ × ℕ) :=
    [(-384, 4, 4, 0), (-32, 3, 3, 0), (40, 2, 2, 0), (120, 2, 1, 0), (-2, 1, 1, 0),
        (-12, 1, 0, 0), (-1408, 4, 4, 1), (180, 2, 2, 1), (456, 2, 1, 1), (-14, 1, 1, 1),
        (-78, 1, 0, 1), (-1536, 4, 4, 2), (288, 3, 3, 2), (144, 2, 2, 2), (-30, 1, 1, 2),
        (-162, 1, 0, 2), (-512, 4, 4, 3), (320, 3, 3, 3), (-48, 2, 2, 3), (-864, 2, 1, 3),
        (-4, 1, 1, 3), (-108, 1, 0, 3), (1, 0, 0, 3)]
def operatorXDerivativeMonomials : List (ℤ × ℕ × ℕ) :=
    [(-60, 2, 3), (-240, 2, 2), (6, 1, 2), (24, 1, 1)]

noncomputable def operatorXCoefficient (J K : ℕ) : ℚ := (operatorXThetaMonomials.map (thetaMonomialCoefficient J K)).sum
    + (operatorXDerivativeMonomials.map (derivativeMonomialCoefficient J K)).sum

lemma operatorXCoefficient_bulk (a b : ℕ) : operatorXCoefficient (a + 4) (b + 1) = 0 := by
    have k01 := generatingCoefficient_shift_0_1 a b
    have k11 := generatingCoefficient_shift_1_1 a b
    have k21 := generatingCoefficient_shift_2_1 a b
    have k30 := generatingCoefficient_shift_3_0 a b
    have k31 := generatingCoefficient_shift_3_1 a b
    have k40 := generatingCoefficient_shift_4_0 a b
    have k41 := generatingCoefficient_shift_4_1 a b
    have hD : (((a:ℚ) + 1)*((a:ℚ) + 2)*((a:ℚ) + 3)*((a:ℚ) + 4)*((b:ℚ) + 1)^3*((a:ℚ) + (b:ℚ)
        + 1)*((a:ℚ) + (b:ℚ) + 2)*((a:ℚ) + (b:ℚ) + 3)*((a:ℚ) + (b:ℚ) + 4) : ℚ) ≠ 0 := by positivity
    simp [operatorXCoefficient, operatorXThetaMonomials, operatorXDerivativeMonomials,
        thetaMonomialCoefficient, derivativeMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (-128*((a:ℚ) + 1)*((a:ℚ) + 2)*((a:ℚ) + 3)*((a:ℚ)
        + 4)*((a:ℚ) + (b:ℚ) + 2)^2*((a:ℚ) + (b:ℚ) + 3)*((a:ℚ) + (b:ℚ) + 4)*(2*(a:ℚ) + 2*(b:ℚ)
        + 3)*(2*(a:ℚ) + 2*(b:ℚ) + 5)) * k01 + (32*((a:ℚ) + 2)*((a:ℚ) + 3)*((a:ℚ) + 4)*((a:ℚ)
        + (b:ℚ) + 3)*((a:ℚ) + (b:ℚ) + 4)*(2*(a:ℚ) + 2*(b:ℚ) + 5)*(5*(a:ℚ)^2 + 10*(a:ℚ)*(b:ℚ)
        + 22*(a:ℚ) + 5*(b:ℚ)^2 + 22*(b:ℚ) + 23)) * k11 + (-4*((a:ℚ) + 3)*((a:ℚ) + 4)*((a:ℚ)
        + (b:ℚ) + 4)*(12*(a:ℚ)^3 + 36*(a:ℚ)^2*(b:ℚ) + 72*(a:ℚ)^2 + 36*(a:ℚ)*(b:ℚ)^2
        + 144*(a:ℚ)*(b:ℚ) + 78*(a:ℚ) + 12*(b:ℚ)^3 + 72*(b:ℚ)^2 + 63*(b:ℚ) - 115)) * k21
        + (-24*((a:ℚ) + 4)*((b:ℚ) + 1)^3*((a:ℚ) + (b:ℚ) + 4)*(36*(a:ℚ)^3 + 108*(a:ℚ)^2*(b:ℚ)
        + 324*(a:ℚ)^2 + 108*(a:ℚ)*(b:ℚ)^2 + 648*(a:ℚ)*(b:ℚ) + 963*(a:ℚ) + 36*(b:ℚ)^3 + 324*(b:ℚ)^2
        + 953*(b:ℚ) + 940)) * k30 + (-2*((a:ℚ) + 4)*(2*(a:ℚ)^3 + 6*(a:ℚ)^2*(b:ℚ) + 39*(a:ℚ)^2
        + 6*(a:ℚ)*(b:ℚ)^2 + 78*(a:ℚ)*(b:ℚ) + 220*(a:ℚ) + 2*(b:ℚ)^3 + 39*(b:ℚ)^2 + 223*(b:ℚ)
        + 388)) * k31 + (-6*((b:ℚ) + 1)^3*(18*(a:ℚ)^3 + 54*(a:ℚ)^2*(b:ℚ) + 243*(a:ℚ)^2
        + 54*(a:ℚ)*(b:ℚ)^2 + 486*(a:ℚ)*(b:ℚ) + 1089*(a:ℚ) + 18*(b:ℚ)^3 + 243*(b:ℚ)^2 + 1093*(b:ℚ)
        + 1622)) * k40 + (((a:ℚ) + (b:ℚ) + 5)^2) * k41

lemma operatorXCoefficient_left_strip_0 (b : ℕ) : operatorXCoefficient (0) (b + 1) = 0 := by
    have k01 := generatingCoefficient_shift_0_1 0 b
    simp only [Nat.cast_zero] at k01
    have hD : ((b:ℚ) + 1 : ℚ) ≠ 0 := by positivity
    simp [operatorXCoefficient, operatorXThetaMonomials, operatorXDerivativeMonomials,
        thetaMonomialCoefficient, derivativeMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (1) * k01

lemma operatorXCoefficient_left_strip_1 (b : ℕ) : operatorXCoefficient (1) (b + 1) = 0 := by
    have k01 := generatingCoefficient_shift_0_1 0 b
    have k10 := generatingCoefficient_shift_1_0 0 b
    have k11 := generatingCoefficient_shift_1_1 0 b
    simp only [Nat.zero_add, Nat.cast_zero] at k01 k10 k11
    have hD : (((b:ℚ) + 1)^4 : ℚ) ≠ 0 := by positivity
    simp [operatorXCoefficient, operatorXThetaMonomials, operatorXDerivativeMonomials,
        thetaMonomialCoefficient, derivativeMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (-2*(2*(b:ℚ)^3 + 21*(b:ℚ)^2 + 43*(b:ℚ) + 25))
        * k01 + (-6*((b:ℚ) + 1)^3*(18*(b:ℚ)^3 + 81*(b:ℚ)^2 + 121*(b:ℚ) + 56)) * k10 + (((b:ℚ)
        + 2)^2) * k11

lemma operatorXCoefficient_left_strip_2 (b : ℕ) : operatorXCoefficient (2) (b + 1) = 0 := by
    have k01 := generatingCoefficient_shift_0_1 0 b
    have k10 := generatingCoefficient_shift_1_0 0 b
    have k11 := generatingCoefficient_shift_1_1 0 b
    have k20 := generatingCoefficient_shift_2_0 0 b
    have k21 := generatingCoefficient_shift_2_1 0 b
    simp only [Nat.zero_add, Nat.cast_zero] at k01 k10 k11 k20 k21
    have hD : (2*((b:ℚ) + 1)^4*((b:ℚ) + 2) : ℚ) ≠ 0 := by positivity
    simp [operatorXCoefficient, operatorXThetaMonomials, operatorXDerivativeMonomials,
        thetaMonomialCoefficient, derivativeMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (-8*((b:ℚ) + 2)*(12*(b:ℚ)^3 - 81*(b:ℚ) - 79))
        * k01 + (-48*((b:ℚ) + 1)^3*((b:ℚ) + 2)*(2*(b:ℚ) + 1)*(3*(b:ℚ) + 2)*(6*(b:ℚ) + 11)) * k10
        + (-4*(2*(b:ℚ)^3 + 27*(b:ℚ)^2 + 91*(b:ℚ) + 88)) * k11 + (-6*((b:ℚ) + 1)^3*(18*(b:ℚ)^3
        + 135*(b:ℚ)^2 + 337*(b:ℚ) + 272)) * k20 + (((b:ℚ) + 3)^2) * k21

lemma operatorXCoefficient_left_strip_3 (b : ℕ) : operatorXCoefficient (3) (b + 1) = 0 := by
    have k01 := generatingCoefficient_shift_0_1 0 b
    have k11 := generatingCoefficient_shift_1_1 0 b
    have k20 := generatingCoefficient_shift_2_0 0 b
    have k21 := generatingCoefficient_shift_2_1 0 b
    have k30 := generatingCoefficient_shift_3_0 0 b
    have k31 := generatingCoefficient_shift_3_1 0 b
    simp only [Nat.zero_add, Nat.cast_zero] at k01 k11 k20 k21 k30 k31
    have hD : (6*((b:ℚ) + 1)^4*((b:ℚ) + 2)*((b:ℚ) + 3) : ℚ) ≠ 0 := by positivity
    simp [operatorXCoefficient, operatorXThetaMonomials, operatorXDerivativeMonomials,
        thetaMonomialCoefficient, derivativeMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (192*((b:ℚ) + 2)*((b:ℚ) + 3)*(2*(b:ℚ)
        + 3)*(5*(b:ℚ)^2 + 12*(b:ℚ) + 6)) * k01 + (-24*((b:ℚ) + 3)*(12*(b:ℚ)^3 + 36*(b:ℚ)^2
        - 45*(b:ℚ) - 133)) * k11 + (-72*((b:ℚ) + 1)^3*((b:ℚ) + 3)*(36*(b:ℚ)^3 + 216*(b:ℚ)^2
        + 413*(b:ℚ) + 265)) * k20 + (-6*(2*(b:ℚ)^3 + 33*(b:ℚ)^2 + 151*(b:ℚ) + 205)) * k21
        + (-6*((b:ℚ) + 1)^3*(18*(b:ℚ)^3 + 189*(b:ℚ)^2 + 661*(b:ℚ) + 758)) * k30 + (((b:ℚ) + 4)^2)
        * k31

lemma operatorXCoefficient_bottom_strip (a : ℕ) : operatorXCoefficient (a + 4) (0) = 0 := by
    have k10 := generatingCoefficient_shift_1_0 a 0
    have k20 := generatingCoefficient_shift_2_0 a 0
    have k30 := generatingCoefficient_shift_3_0 a 0
    have k40 := generatingCoefficient_shift_4_0 a 0
    simp only [Nat.cast_zero] at k10 k20 k30 k40
    have hD : (((a:ℚ) + 1)^2*((a:ℚ) + 2)^2*((a:ℚ) + 3)^2 : ℚ) ≠ 0 := by positivity
    simp [operatorXCoefficient, operatorXThetaMonomials, operatorXDerivativeMonomials,
        thetaMonomialCoefficient, derivativeMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (32*((a:ℚ) + 2)^2*((a:ℚ) + 3)^2*(2*(a:ℚ)
        + 3)*(5*(a:ℚ)^2 + 12*(a:ℚ) + 6)) * k10 + (-8*((a:ℚ) + 3)^2*(6*(a:ℚ)^3 + 18*(a:ℚ)^2
        - 15*(a:ℚ) - 59)) * k20 + (-2*(2*(a:ℚ)^3 + 33*(a:ℚ)^2 + 148*(a:ℚ) + 202)) * k30 + ((a:ℚ)
        + 4) * k40

lemma operatorXCoefficient_corner_0 : operatorXCoefficient (0) (0) = 0 := by
    have hD : (1 : ℚ) ≠ 0 := by positivity
    simp [operatorXCoefficient, operatorXThetaMonomials, operatorXDerivativeMonomials,
        thetaMonomialCoefficient, derivativeMonomialCoefficient]

lemma operatorXCoefficient_corner_1 : operatorXCoefficient (1) (0) = 0 := by
    have k10 := generatingCoefficient_shift_1_0 0 0
    simp only [Nat.zero_add, Nat.cast_zero] at k10
    have hD : (1 : ℚ) ≠ 0 := by positivity
    simp [operatorXCoefficient, operatorXThetaMonomials, operatorXDerivativeMonomials,
        thetaMonomialCoefficient, derivativeMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (1) * k10

lemma operatorXCoefficient_corner_2 : operatorXCoefficient (2) (0) = 0 := by
    have k10 := generatingCoefficient_shift_1_0 0 0
    have k20 := generatingCoefficient_shift_2_0 0 0
    simp only [Nat.zero_add, Nat.cast_zero] at k10 k20
    have hD : (1 : ℚ) ≠ 0 := by positivity
    simp [operatorXCoefficient, operatorXThetaMonomials, operatorXDerivativeMonomials,
        thetaMonomialCoefficient, derivativeMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (-44) * k10 + (2) * k20

lemma operatorXCoefficient_corner_3 : operatorXCoefficient (3) (0) = 0 := by
    have k10 := generatingCoefficient_shift_1_0 0 0
    have k20 := generatingCoefficient_shift_2_0 0 0
    have k30 := generatingCoefficient_shift_3_0 0 0
    simp only [Nat.zero_add, Nat.cast_zero] at k10 k20 k30
    have hD : (4 : ℚ) ≠ 0 := by positivity
    simp [operatorXCoefficient, operatorXThetaMonomials, operatorXDerivativeMonomials,
        thetaMonomialCoefficient, derivativeMonomialCoefficient]
    rw [← mul_right_inj' hD]; linear_combination (1024) * k10 + (-170) * k20 + (3) * k30

def operatorXSymbol {R : Type*} [CommRing R] (t x y z : R) : R :=
    -2*t*(192*t^3*x^4 + 16*t^2*x^3 - 20*t*x^2 - 60*t*x + x + 6)
    + (-2*t*(704*t^3*x^4 - 90*t*x^2 - 228*t*x + 7*x + 39)) * y
    + (-6*t*(256*t^3*x^4 - 48*t^2*x^3 - 24*t*x^2 + 5*x + 27)) * y ^ 2
    + (-(8*t*x + 1)*(64*t^3*x^3 - 48*t^2*x^2 + 12*t*x + 108*t - 1)) * y ^ 3
    + (-6*t*x*(x + 4)*(10*t*x - 1)) * z

lemma operatorXMonomials_symbol {R : Type*} [CommRing R] (t x y z : R) :
        (operatorXThetaMonomials.map fun μ => (μ.1 : R) * t ^ μ.2.1 * x ^ μ.2.2.1 * y ^ μ.2.2.2).sum
            + (operatorXDerivativeMonomials.map fun μ => (μ.1 : R) * t ^ μ.2.1 * x ^ μ.2.2 * z).sum
            = operatorXSymbol t x y z := by
    simp [operatorXThetaMonomials, operatorXDerivativeMonomials, operatorXSymbol]
    ring

lemma operatorXMonomials_shape : (∀ m ∈ operatorXThetaMonomials, m.2.2.1 ≤ m.2.1)
    ∧ (∀ m ∈ operatorXDerivativeMonomials, m.2.2 ≤ m.2.1 + 1) := by
    decide

lemma operatorXCoefficient_eq_zero (J K : ℕ) : operatorXCoefficient J K = 0 := by
    cases K with
    | zero =>
        rcases (show J < 4 ∨ 4 ≤ J by omega) with h | h
        next =>
            interval_cases J
            exacts [operatorXCoefficient_corner_0, operatorXCoefficient_corner_1,
                operatorXCoefficient_corner_2, operatorXCoefficient_corner_3]
        next =>
            obtain ⟨a, rfl⟩ : ∃ a, J = a + 4 := ⟨J - 4, by omega⟩
            exact operatorXCoefficient_bottom_strip a
    | succ b =>
        rcases (show J < 4 ∨ 4 ≤ J by omega) with h | h
        next =>
            interval_cases J
            exacts [operatorXCoefficient_left_strip_0 b, operatorXCoefficient_left_strip_1 b,
                operatorXCoefficient_left_strip_2 b,
                operatorXCoefficient_left_strip_3 b]
        next =>
            obtain ⟨a, rfl⟩ : ∃ a, J = a + 4 := ⟨J - 4, by omega⟩
            exact operatorXCoefficient_bulk a b



/- #### [2.5.4]  Consequence: θ^m of either operator annihilates U on the polydisc, every m ≥ 0 -/

noncomputable def thetaMonomialWeight (m : ℕ) (p q n : 𝕜) (μ : ℤ × ℕ × ℕ × ℕ) : 𝕜 :=
    (μ.1 : 𝕜) * p ^ μ.2.2.1 * q ^ (μ.2.1 - μ.2.2.1) * (n + μ.2.1) ^ m * n ^ μ.2.2.2

noncomputable def derivativeMonomialWeight (m : ℕ) (p q n j : 𝕜) (μ : ℤ × ℕ × ℕ) : 𝕜 :=
    (μ.1 : 𝕜) * p ^ (μ.2.2 - 1) * q ^ (μ.2.1 + 1 - μ.2.2) * (n + μ.2.1) ^ m * j

noncomputable def operatorLWeight (m : ℕ) (p q n : 𝕜) : 𝕜 :=
    (operatorLMonomials.map (thetaMonomialWeight m p q n)).sum

noncomputable def operatorXWeight (m : ℕ) (p q n j : 𝕜) : 𝕜 :=
    (operatorXThetaMonomials.map (thetaMonomialWeight m p q n)).sum
        + (operatorXDerivativeMonomials.map (derivativeMonomialWeight m p q n j)).sum

lemma norm_thetaMonomialWeight_le (m : ℕ) {p q : 𝕜} (hp : ‖p‖ ≤ 152 / 1000)
        (hq : ‖q‖ ≤ 1 / 2100) (μ : ℤ × ℕ × ℕ × ℕ) (i : ℕ × ℕ) :
        ‖thetaMonomialWeight m p q ((i.1 : 𝕜) + i.2) μ‖
            ≤ (|(μ.1 : ℝ)| * ((μ.2.1 : ℝ) + 1) ^ m) * ((i.1 : ℝ) + i.2 + 1) ^ (m + μ.2.2.2) := by
    have h1 : (0 : ℝ) ≤ i.1 := i.1.cast_nonneg
    have h2 : (0 : ℝ) ≤ i.2 := i.2.cast_nonneg
    have h3 : (0 : ℝ) ≤ μ.2.1 := μ.2.1.cast_nonneg
    have e1 : ‖(i.1 : 𝕜) + i.2 + (μ.2.1 : 𝕜)‖ = (i.1 : ℝ) + i.2 + μ.2.1 := by
        rw [← Nat.cast_add, ← Nat.cast_add, RCLike.norm_natCast]
        push_cast
        ring
    have e2 : ‖(i.1 : 𝕜) + i.2‖ = (i.1 : ℝ) + i.2 := by
        rw [← Nat.cast_add, RCLike.norm_natCast, Nat.cast_add]
    have e3 : ‖(μ.1 : 𝕜)‖ = |(μ.1 : ℝ)| := by
        rw [← RCLike.ofReal_intCast, RCLike.norm_ofReal]
    have hp1 : ‖p‖ ^ μ.2.2.1 ≤ 1 := pow_le_one₀ (norm_nonneg p) (hp.trans (by norm_num))
    have hq1 : ‖q‖ ^ (μ.2.1 - μ.2.2.1) ≤ 1 := pow_le_one₀ (norm_nonneg q) (hq.trans (by norm_num))
    have h4 : ((i.1 : ℝ) + i.2 + μ.2.1) ^ m ≤ ((μ.2.1 : ℝ) + 1) ^ m * ((i.1 : ℝ) + i.2
        + 1) ^ m := by
        rw [← mul_pow]
        exact pow_le_pow_left₀ (by positivity) (by nlinarith) m
    have h5 : ((i.1 : ℝ) + i.2) ^ μ.2.2.2 ≤ ((i.1 : ℝ) + i.2 + 1) ^ μ.2.2.2 :=
        pow_le_pow_left₀ (by positivity) (by linarith) _
    unfold thetaMonomialWeight
    rw [norm_mul, norm_mul, norm_mul, norm_mul, norm_pow, norm_pow, norm_pow, norm_pow, e1, e2, e3,
        pow_add]
    calc |(μ.1 : ℝ)| * ‖p‖ ^ μ.2.2.1 * ‖q‖ ^ (μ.2.1 - μ.2.2.1) * ((i.1 : ℝ) + i.2 + μ.2.1) ^ m
            * ((i.1 : ℝ) + i.2) ^ μ.2.2.2
        _ ≤ |(μ.1 : ℝ)| * 1 * 1 * (((μ.2.1 : ℝ) + 1) ^ m * ((i.1 : ℝ) + i.2 + 1) ^ m)
                * ((i.1 : ℝ) + i.2 + 1) ^ μ.2.2.2 := by
            gcongr
        _ = _ := by ring

lemma norm_derivativeMonomialWeight_le (m : ℕ) {p q : 𝕜} (hp : ‖p‖ ≤ 152 / 1000)
        (hq : ‖q‖ ≤ 1 / 2100) (μ : ℤ × ℕ × ℕ) (i : ℕ × ℕ) :
        ‖derivativeMonomialWeight m p q ((i.1 : 𝕜) + i.2) i.1 μ‖
            ≤ (|(μ.1 : ℝ)| * ((μ.2.1 : ℝ) + 1) ^ m) * ((i.1 : ℝ) + i.2 + 1) ^ (m + 1) := by
    have h1 : (0 : ℝ) ≤ i.1 := i.1.cast_nonneg
    have h2 : (0 : ℝ) ≤ i.2 := i.2.cast_nonneg
    have h3 : (0 : ℝ) ≤ μ.2.1 := μ.2.1.cast_nonneg
    have e1 : ‖(i.1 : 𝕜) + i.2 + (μ.2.1 : 𝕜)‖ = (i.1 : ℝ) + i.2 + μ.2.1 := by
        rw [← Nat.cast_add, ← Nat.cast_add, RCLike.norm_natCast]
        push_cast
        ring
    have e3 : ‖(μ.1 : 𝕜)‖ = |(μ.1 : ℝ)| := by
        rw [← RCLike.ofReal_intCast, RCLike.norm_ofReal]
    have hp1 : ‖p‖ ^ (μ.2.2 - 1) ≤ 1 := pow_le_one₀ (norm_nonneg p) (hp.trans (by norm_num))
    have hq1 : ‖q‖ ^ (μ.2.1 + 1 - μ.2.2) ≤ 1 :=
        pow_le_one₀ (norm_nonneg q) (hq.trans (by norm_num))
    have h4 : ((i.1 : ℝ) + i.2 + μ.2.1) ^ m ≤ ((μ.2.1 : ℝ) + 1) ^ m * ((i.1 : ℝ) + i.2
        + 1) ^ m := by
        rw [← mul_pow]
        exact pow_le_pow_left₀ (by positivity) (by nlinarith) m
    have h5 : (i.1 : ℝ) ≤ (i.1 : ℝ) + i.2 + 1 := by linarith
    unfold derivativeMonomialWeight
    rw [norm_mul, norm_mul, norm_mul, norm_mul, norm_pow, norm_pow, norm_pow, e1, e3,
        RCLike.norm_natCast, pow_succ]
    calc |(μ.1 : ℝ)| * ‖p‖ ^ (μ.2.2 - 1) * ‖q‖ ^ (μ.2.1 + 1 - μ.2.2)
            * ((i.1 : ℝ) + i.2 + μ.2.1) ^ m * (i.1 : ℝ)
        _ ≤ |(μ.1 : ℝ)| * 1 * 1 * (((μ.2.1 : ℝ) + 1) ^ m * ((i.1 : ℝ) + i.2 + 1) ^ m)
                * ((i.1 : ℝ) + i.2 + 1) := by
            gcongr
        _ = _ := by ring

lemma hasSum_thetaMonomialCoefficient (m : ℕ) {p q : 𝕜} (hp : ‖p‖ ≤ 152 / 1000)
        (hq : ‖q‖ ≤ 1 / 2100) (μ : ℤ × ℕ × ℕ × ℕ) (hμ : μ.2.2.1 ≤ μ.2.1) :
        HasSum (fun I : ℕ × ℕ => ((I.1 : 𝕜) + I.2) ^ m
                * (thetaMonomialCoefficient I.1 I.2 μ : 𝕜) * p ^ I.1 * q ^ I.2)
            (∑' i : ℕ × ℕ, thetaMonomialWeight m p q ((i.1 : 𝕜) + i.2) μ
                * doubleSeriesTerm p q i) := by
    have hs := (summable_weighted_term (norm_thetaMonomialWeight_le m hp hq μ) hp hq).hasSum
    obtain ⟨c, ea, eb, e⟩ := μ
    have hinj : Function.Injective (fun i : ℕ × ℕ => (i.1 + eb, i.2 + (ea - eb))) := by
        intro x y h
        simp only [Prod.mk.injEq] at h
        ext <;> omega
    refine (hinj.hasSum_iff fun I hI => ?_).mp ?_
    next =>
        have hno : ¬ (eb ≤ I.1 ∧ ea - eb ≤ I.2) := by
            rintro ⟨h1, h2⟩
            exact hI ⟨(I.1 - eb, I.2 - (ea - eb)), by
                ext
                next => exact Nat.sub_add_cancel h1
                next => exact Nat.sub_add_cancel h2⟩
        simp only [thetaMonomialCoefficient, hno, ↓reduceIte]
        simp
    next =>
        convert hs using 1
        funext i
        have hea : ((ea - eb : ℕ) : 𝕜) = (ea : 𝕜) - eb := Nat.cast_sub hμ
        have hyes : eb ≤ i.1 + eb ∧ ea - eb ≤ i.2 + (ea - eb) :=
            ⟨Nat.le_add_left _ _, Nat.le_add_left _ _⟩
        simp only [Function.comp, thetaMonomialCoefficient, thetaMonomialWeight, doubleSeriesTerm,
            hyes, and_self, ↓reduceIte, Nat.add_sub_cancel]
        push_cast
        rw [hea]
        ring

lemma hasSum_derivativeMonomialCoefficient (m : ℕ) {p q : 𝕜} (hp : ‖p‖ ≤ 152 / 1000)
        (hq : ‖q‖ ≤ 1 / 2100) (μ : ℤ × ℕ × ℕ) (hμ : 1 ≤ μ.2.2 ∧ μ.2.2 ≤ μ.2.1 + 1) :
        HasSum (fun I : ℕ × ℕ => ((I.1 : 𝕜) + I.2) ^ m
                * (derivativeMonomialCoefficient I.1 I.2 μ : 𝕜) * p ^ I.1 * q ^ I.2)
            (∑' i : ℕ × ℕ, derivativeMonomialWeight m p q ((i.1 : 𝕜) + i.2) i.1 μ
                * doubleSeriesTerm p q i) := by
    have hs := (summable_weighted_term (norm_derivativeMonomialWeight_le m hp hq μ) hp hq).hasSum
    obtain ⟨c, ea, eb⟩ := μ
    obtain ⟨hb1, hb2⟩ := hμ
    simp only at hb1 hb2
    have hinj : Function.Injective (fun i : ℕ × ℕ => (i.1 + (eb - 1), i.2 + (ea + 1 - eb))) := by
        intro x y h
        simp only [Prod.mk.injEq] at h
        ext <;> omega
    refine (hinj.hasSum_iff fun I hI => ?_).mp ?_
    next =>
        have hno : ¬ (eb ≤ I.1 + 1 ∧ ea + 1 - eb ≤ I.2) := by
            rintro ⟨h1, h2⟩
            exact hI ⟨(I.1 - (eb - 1), I.2 - (ea + 1 - eb)), by
                ext
                next => exact Nat.sub_add_cancel (by omega)
                next => exact Nat.sub_add_cancel h2⟩
        simp only [derivativeMonomialCoefficient, hno, ↓reduceIte]
        simp
    next =>
        convert hs using 1
        funext i
        have he1 : ((eb - 1 : ℕ) : 𝕜) = (eb : 𝕜) - 1 := by
            rw [Nat.cast_sub hb1, Nat.cast_one]
        have he2 : ((ea + 1 - eb : ℕ) : 𝕜) = (ea : 𝕜) + 1 - eb := by
            rw [Nat.cast_sub hb2, Nat.cast_add, Nat.cast_one]
        have hi1 : i.1 + (eb - 1) + 1 - eb = i.1 := by omega
        have hyes : eb ≤ i.1 + (eb - 1) + 1 ∧ ea + 1 - eb ≤ i.2 + (ea + 1 - eb) :=
            ⟨by omega, Nat.le_add_left _ _⟩
        simp only [Function.comp, derivativeMonomialCoefficient, derivativeMonomialWeight,
            doubleSeriesTerm, hyes, and_self, ↓reduceIte, Nat.add_sub_cancel, hi1]
        push_cast
        rw [he1, he2]
        ring

lemma operatorXDerivativeMonomials_shape :
        ∀ μ ∈ operatorXDerivativeMonomials, 1 ≤ μ.2.2 ∧ μ.2.2 ≤ μ.2.1 + 1 := by
    decide

lemma hasSum_list_sum {ι β : Type*} (l : List ι) (f : ι → β → 𝕜) (s : ι → 𝕜)
        (h : ∀ μ ∈ l, HasSum (f μ) (s μ)) :
        HasSum (fun b => (l.map fun μ => f μ b).sum) (l.map s).sum := by
    induction l with
    | nil => simp
    | cons μ l ih =>
        simp only [List.map_cons, List.sum_cons]
        exact (h μ List.mem_cons_self).add (ih fun ν hν => h ν (List.mem_cons_of_mem _ hν))

lemma list_sum_cast_mul {ι : Type*} (l : List ι) (f : ι → ℚ) (a b c : 𝕜) :
        (l.map fun μ => a * (f μ : 𝕜) * b * c).sum = a * ((l.map f).sum : ℚ) * b * c := by
    induction l with
    | nil => simp
    | cons μ l ih =>
        simp only [List.map_cons, List.sum_cons, ih]
        push_cast
        ring

lemma hasSum_operatorLWeight (m : ℕ) {p q : 𝕜} (hp : ‖p‖ ≤ 152 / 1000) (hq : ‖q‖ ≤ 1 / 2100) :
        HasSum (fun i : ℕ × ℕ => operatorLWeight m p q ((i.1 : 𝕜) + i.2) * doubleSeriesTerm p q i)
            0 := by
    have h1 := hasSum_list_sum operatorLMonomials
        (fun μ (I : ℕ × ℕ) => ((I.1 : 𝕜) + I.2) ^ m * (thetaMonomialCoefficient I.1 I.2 μ : 𝕜)
            * p ^ I.1 * q ^ I.2) _
        (fun μ hμ => hasSum_thetaMonomialCoefficient m hp hq μ (operatorLMonomials_shape μ hμ))
    have h0 := h1.unique (by
        convert hasSum_zero using 1
        funext I
        rw [list_sum_cast_mul, ← operatorLCoefficient, operatorLCoefficient_eq_zero]
        simp)
    have h2 := hasSum_list_sum operatorLMonomials
        (fun μ (i : ℕ × ℕ) => thetaMonomialWeight m p q ((i.1 : 𝕜) + i.2) μ
            * doubleSeriesTerm p q i) _
        (fun μ _ => (summable_weighted_term (norm_thetaMonomialWeight_le m hp hq μ) hp hq).hasSum)
    rw [h0] at h2
    convert h2 using 1
    funext i
    rw [operatorLWeight, List.sum_map_mul_right]

lemma hasSum_operatorXWeight (m : ℕ) {p q : 𝕜} (hp : ‖p‖ ≤ 152 / 1000) (hq : ‖q‖ ≤ 1 / 2100) :
        HasSum (fun i : ℕ × ℕ => operatorXWeight m p q ((i.1 : 𝕜) + i.2) i.1
            * doubleSeriesTerm p q i) 0 := by
    have h1 := (hasSum_list_sum operatorXThetaMonomials
        (fun μ (I : ℕ × ℕ) => ((I.1 : 𝕜) + I.2) ^ m * (thetaMonomialCoefficient I.1 I.2 μ : 𝕜)
            * p ^ I.1 * q ^ I.2) _
        (fun μ hμ => hasSum_thetaMonomialCoefficient m hp hq μ
            (operatorXMonomials_shape.1 μ hμ))).add
        (hasSum_list_sum operatorXDerivativeMonomials
        (fun μ (I : ℕ × ℕ) => ((I.1 : 𝕜) + I.2) ^ m * (derivativeMonomialCoefficient I.1 I.2 μ : 𝕜)
            * p ^ I.1 * q ^ I.2) _
        (fun μ hμ => hasSum_derivativeMonomialCoefficient m hp hq μ
            (operatorXDerivativeMonomials_shape μ hμ)))
    have h0 := h1.unique (by
        convert hasSum_zero using 1
        funext I
        rw [list_sum_cast_mul, list_sum_cast_mul, ← add_mul, ← add_mul, ← mul_add, ← Rat.cast_add,
            ← operatorXCoefficient, operatorXCoefficient_eq_zero]
        simp)
    have h2 := (hasSum_list_sum operatorXThetaMonomials
        (fun μ (i : ℕ × ℕ) => thetaMonomialWeight m p q ((i.1 : 𝕜) + i.2) μ
            * doubleSeriesTerm p q i) _
        (fun μ _ => (summable_weighted_term (norm_thetaMonomialWeight_le m hp hq μ)
            hp hq).hasSum)).add
        (hasSum_list_sum operatorXDerivativeMonomials
        (fun μ (i : ℕ × ℕ) => derivativeMonomialWeight m p q ((i.1 : 𝕜) + i.2) i.1 μ
            * doubleSeriesTerm p q i) _
        (fun μ _ => (summable_weighted_term (norm_derivativeMonomialWeight_le m hp hq μ)
            hp hq).hasSum))
    rw [h0] at h2
    convert h2 using 1
    funext i
    rw [operatorXWeight, List.sum_map_mul_right, List.sum_map_mul_right, add_mul]

lemma hasSum_operatorLSymbol {t x : 𝕜} (hp : ‖t * x‖ ≤ 152 / 1000) (hq : ‖t‖ ≤ 1 / 2100) :
        HasSum (fun i : ℕ × ℕ => operatorLSymbol t x ((i.1 : 𝕜) + i.2)
            * doubleSeriesTerm (t * x) t i) 0 := by
    convert hasSum_operatorLWeight 0 hp hq using 1
    funext i
    congr 1
    simp [operatorLWeight, thetaMonomialWeight, operatorLMonomials, operatorLSymbol]
    ring

lemma hasSum_operatorXSymbol {t x : 𝕜} (hx : x ≠ 0) (hp : ‖t * x‖ ≤ 152 / 1000)
        (hq : ‖t‖ ≤ 1 / 2100) :
        HasSum (fun i : ℕ × ℕ => operatorXSymbol t x ((i.1 : 𝕜) + i.2) ((i.1 : 𝕜) / x)
            * doubleSeriesTerm (t * x) t i) 0 := by
    convert hasSum_operatorXWeight 0 hp hq using 1
    funext i
    congr 1
    simp [operatorXWeight, thetaMonomialWeight, derivativeMonomialWeight, operatorXThetaMonomials,
        operatorXDerivativeMonomials, operatorXSymbol]
    field_simp
    ring






/-  ## [ 3 ]  Proposition 3.1: R2 = 0 -/

/- ### [3.1]  Objects: the curve C1 and the covector ℓ, with ℓ′ + Bᵀℓ = (h′/h) ℓ along C1 -/

noncomputable def curveT (ν : ℝ) : ℝ := (1 - ν) ^ 4 / (256 * ν)

noncomputable def curveX (ν : ℝ) : ℝ := 16 * (1 + 3 * ν) / (1 - ν) ^ 3

noncomputable def curveP (ν : ℝ) : ℝ := (1 - ν) * (1 + 3 * ν) / (16 * ν)

noncomputable def flatCovector (ν : ℝ) : Fin 4 → ℝ :=
    ![(ν - 1) * (3 * ν + 1) ^ 2
            * (27 * ν ^ 5 - 105 * ν ^ 4 + 14 * ν ^ 3 + 64 * ν ^ 2 - 13 * ν - 3),
        (ν - 1) * (ν + 1)
            * (927 * ν ^ 6 - 3090 * ν ^ 5 + 453 * ν ^ 4 + 1026 * ν ^ 3 + 79 * ν ^ 2 - 88 * ν - 11),
        12 * (ν - 1)
            * (81 * ν ^ 7 - 27 * ν ^ 6 - 405 * ν ^ 5 - 48 * ν ^ 4 + 62 * ν ^ 3 + 24 * ν ^ 2 - 6
                * ν - 1),
        4 * (2 * ν - 1) * (3 * ν ^ 2 - 4 * ν - 1) * (9 * ν ^ 2 - 2 * ν + 1) ^ 2]

noncomputable def flatCovectorDerivative (ν : ℝ) : Fin 4 → ℝ :=
    ![1944 * ν ^ 7 - 7182 * ν ^ 6 + 1836 * ν ^ 5 + 5160 * ν ^ 4 - 1096 * ν ^ 3 - 966 * ν ^ 2
            + 20 * ν + 28,
        7416 * ν ^ 7 - 21630 * ν ^ 6 - 2844 * ν ^ 5 + 20580 * ν ^ 4 - 1496 * ν ^ 3 - 3342 * ν ^ 2
            - 180 * ν + 88,
        7776 * ν ^ 7 - 9072 * ν ^ 6 - 27216 * ν ^ 5 + 21420 * ν ^ 4 + 5280 * ν ^ 3 - 1368 * ν ^ 2
            - 720 * ν + 60,
        13608 * ν ^ 6 - 26568 * ν ^ 5 + 13800 * ν ^ 4 - 4112 * ν ^ 3 + 696 * ν ^ 2 + 24 * ν - 8]

lemma hasDerivAt_flatCovector (ν : ℝ) (i : Fin 4) :
        HasDerivAt (fun ν => flatCovector ν i) (flatCovectorDerivative ν i) ν := by
    fin_cases i
    all_goals
        simp only [flatCovector, flatCovectorDerivative, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
            Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
        refine HasDerivAt.congr_deriv (DifferentiableAt.hasDerivAt (by fun_prop)) ?_
        simp (disch := fun_prop) [deriv_fun_mul, deriv_fun_add, deriv_fun_sub, deriv_fun_pow]
        ring

noncomputable def flatMultiplier (ν : ℝ) : Fin 7 → ℝ :=
    ![-2048 * (1014525 * ν ^ 14 - 9623205 * ν ^ 13 + 32019948 * ν ^ 12 - 49471740 * ν ^ 11
            + 39776559 * ν ^ 10 - 15722073 * ν ^ 9 - 3889126 * ν ^ 8 + 9172960 * ν ^ 7
            - 2035237 * ν ^ 6 - 1719047 * ν ^ 5 + 259304 * ν ^ 4 + 146332 * ν ^ 3 + 5849 * ν ^ 2
            - 635 * ν + 50),
        4096 * (3 * ν ^ 2 - 4 * ν - 1) ^ 2 * (15 * ν ^ 2 - 2 * ν - 5)
            * (2430 * ν ^ 8 - 22194 * ν ^ 7 + 27459 * ν ^ 6 - 16740 * ν ^ 5 + 7697 * ν ^ 4
                + 558 * ν ^ 3 - 1443 * ν ^ 2 + 200 * ν - 15),
        8192 * (2 * ν - 1) * (3 * ν ^ 2 - 4 * ν - 1) ^ 2 * (9 * ν ^ 2 - 2 * ν + 1) ^ 2
            * (15 * ν ^ 2 - 2 * ν - 5) ^ 2,
        -512 * (7684875 * ν ^ 14 - 62742600 * ν ^ 13 + 152653815 * ν ^ 12 - 176750334 * ν ^ 11
            + 116086473 * ν ^ 10 - 23126826 * ν ^ 9 - 44537295 * ν ^ 8 + 34129556 * ν ^ 7
            + 5278453 * ν ^ 6 - 8574364 * ν ^ 5 - 733759 * ν ^ 4 + 818890 * ν ^ 3 + 88535 * ν ^ 2
            - 13650 * ν + 375),
        512 * (15 * ν ^ 2 - 2 * ν - 5)
            * (666225 * ν ^ 12 - 6130890 * ν ^ 11 + 12914208 * ν ^ 10 - 10938156 * ν ^ 9
                + 4928979 * ν ^ 8 - 315612 * ν ^ 7 - 2370928 * ν ^ 6 + 1183904 * ν ^ 5
                + 357151 * ν ^ 4 - 177546 * ν ^ 3 - 23296 * ν ^ 2 + 4540 * ν - 275),
        -6144 * (15 * ν ^ 2 - 2 * ν - 5) ^ 2
            * (1215 * ν ^ 10 - 16362 * ν ^ 9 + 33183 * ν ^ 8 - 22473 * ν ^ 7 + 7746 * ν ^ 6
                - 499 * ν ^ 5 - 2888 * ν ^ 4 + 1001 * ν ^ 3 + 131 * ν ^ 2 - 35 * ν + 5),
        -2048 * (2 * ν - 1) * (3 * ν ^ 2 - 4 * ν - 1) * (9 * ν ^ 2 - 2 * ν + 1) ^ 2
            * (15 * ν ^ 2 - 2 * ν - 5) ^ 3]

noncomputable def flatRelationWeight (ν n j : ℝ) : ℝ :=
    flatMultiplier ν 0 * operatorLWeight 0 (curveP ν) (curveT ν) n
        + flatMultiplier ν 1 * operatorLWeight 1 (curveP ν) (curveT ν) n
        + flatMultiplier ν 2 * operatorLWeight 2 (curveP ν) (curveT ν) n
        + flatMultiplier ν 3 * operatorXWeight 0 (curveP ν) (curveT ν) n j
        + flatMultiplier ν 4 * operatorXWeight 1 (curveP ν) (curveT ν) n j
        + flatMultiplier ν 5 * operatorXWeight 2 (curveP ν) (curveT ν) n j
        + flatMultiplier ν 6 * operatorXWeight 3 (curveP ν) (curveT ν) n j

set_option maxHeartbeats 4000000 in
lemma flatRelationWeight_eq (ν n j : ℝ) (hν : ν ≠ 0) :
        2 * ν ^ 4 * flatRelationWeight ν n j
            = (ν - 5) * (ν - 1) * (15 * ν ^ 2 - 2 * ν - 5) ^ 3 * ν
                * ((2 * ν * (ν - 1) * (ν + 1) * (1 + 3 * ν) * (15 * ν ^ 2 - 2 * ν - 5))
                        * (flatCovectorDerivative ν 0 + flatCovectorDerivative ν 1 * n
                            + flatCovectorDerivative ν 2 * n ^ 2 + flatCovectorDerivative ν 3
                                * n ^ 3)
                    - ((30 * ν - 2) * (2 * ν * (ν - 1) * (ν + 1) * (1 + 3 * ν))
                            + 2 * ν * (2 * ν * (1 + 3 * ν) * (15 * ν ^ 2 - 2 * ν - 5))
                            + 5 * ((ν - 1) * (ν + 1) * (1 + 3 * ν) * (15 * ν ^ 2 - 2 * ν - 5)))
                        * (flatCovector ν 0 + flatCovector ν 1 * n + flatCovector ν 2 * n ^ 2
                            + flatCovector ν 3 * n ^ 3)
                    + (flatCovector ν 0 + flatCovector ν 1 * n + flatCovector ν 2 * n ^ 2
                            + flatCovector ν 3 * n ^ 3)
                        * (j * (-(6 * (1 + ν)) * (2 * ν * (ν + 1) * (15 * ν ^ 2 - 2 * ν - 5)))
                            + n * ((3 * ν + 1) * (2 * (ν + 1) * (1 + 3 * ν)
                                * (15 * ν ^ 2 - 2 * ν - 5))))) := by
    simp only [flatRelationWeight, flatMultiplier, flatCovector, flatCovectorDerivative,
        operatorLWeight, operatorXWeight, thetaMonomialWeight, derivativeMonomialWeight,
        operatorLMonomials, operatorXThetaMonomials, operatorXDerivativeMonomials, List.map_cons,
        List.map_nil, List.sum_cons, List.sum_nil, curveP, curveT, Fin.isValue,
            Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val]
    push_cast
    field_simp
    ring



/- ### [3.2]  Curve: C1(5/3) = P0, and C1(ν) lies in the polydisc for 9/10 < ν < 167/100 -/

lemma curve_five_thirds :
        curveT (5 / 3) = 1 / 2160 ∧ curveX (5 / 3) = -324 ∧ curveP (5 / 3) = -3 / 20 := by
    refine ⟨?_, ?_, ?_⟩ <;> norm_num [curveT, curveX, curveP]

lemma curveT_mul_curveX (ν : ℝ) : curveT ν * curveX ν = curveP ν := by
    by_cases h1 : ν = 1
    next => simp [curveT, curveX, curveP, h1]
    by_cases h0 : ν = 0
    next => simp [curveT, curveX, curveP, h0]
    have h2 : (1 : ℝ) - ν ≠ 0 := sub_ne_zero.mpr (Ne.symm h1)
    unfold curveT curveX curveP
    field_simp
    ring

lemma hasDerivAt_curveP {ν : ℝ} (hν : ν ≠ 0) :
        HasDerivAt curveP (-(3 * ν ^ 2 + 1) / (16 * ν ^ 2)) ν := by
    have h1 : HasDerivAt (fun y : ℝ => (1 - y) * (1 + 3 * y))
            (-1 * (1 + 3 * ν) + (1 - ν) * (3 * 1)) ν :=
        ((hasDerivAt_id' ν).const_sub 1).mul (((hasDerivAt_id' ν).const_mul 3).const_add 1)
    have h2 : HasDerivAt (fun y : ℝ => 16 * y) (16 * 1) ν := (hasDerivAt_id' ν).const_mul 16
    refine (h1.div h2 (by simpa using hν)).congr_deriv ?_
    field_simp
    ring

lemma hasDerivAt_curveT {ν : ℝ} (hν : ν ≠ 0) :
        HasDerivAt curveT ((ν - 1) ^ 3 * (3 * ν + 1) / (256 * ν ^ 2)) ν := by
    have h1 : HasDerivAt (fun y : ℝ => (1 - y) ^ 4) ((4 : ℕ) * (1 - ν) ^ (4 - 1) * (-1)) ν :=
        ((hasDerivAt_id' ν).const_sub 1).fun_pow 4
    have h2 : HasDerivAt (fun y : ℝ => 256 * y) (256 * 1) ν := (hasDerivAt_id' ν).const_mul 256
    refine (h1.div h2 (by simpa using hν)).congr_deriv ?_
    push_cast
    field_simp
    ring

lemma norm_curveP_le {ν : ℝ} (hν : ν ∈ Set.Ioo (9 / 10 : ℝ) (167 / 100)) :
        ‖curveP ν‖ ≤ 152 / 1000 := by
    obtain ⟨h1, h2⟩ := hν
    have hpos : (0 : ℝ) < 16 * ν := by linarith
    have h3 : 0 ≤ (ν - 9 / 10) * (167 / 100 - ν) := mul_nonneg (by linarith) (by linarith)
    have h4 : 0 ≤ (ν - 9 / 10) * ν := mul_nonneg (by linarith) (by linarith)
    rw [Real.norm_eq_abs, abs_le, curveP, le_div_iff₀ hpos, div_le_iff₀ hpos]
    constructor <;> nlinarith

lemma norm_curveT_le {ν : ℝ} (hν : ν ∈ Set.Ioo (9 / 10 : ℝ) (167 / 100)) :
        ‖curveT ν‖ ≤ 1 / 2100 := by
    obtain ⟨h1, h2⟩ := hν
    have hpos : (0 : ℝ) < 256 * ν := by linarith
    have h3 : 0 ≤ (ν - 9 / 10) * (167 / 100 - ν) := mul_nonneg (by linarith) (by linarith)
    have h4 : (1 - ν) ^ 2 ≤ 4489 / 10000 := by nlinarith
    have h5 : (1 - ν) ^ 4 ≤ 4489 / 10000 * (1 - ν) ^ 2 := by
        have := mul_le_mul_of_nonneg_right h4 (sq_nonneg (1 - ν))
        nlinarith
    have h6 : (0 : ℝ) ≤ (1 - ν) ^ 4 := by positivity
    rw [Real.norm_eq_abs, abs_le, curveT, le_div_iff₀ hpos, div_le_iff₀ hpos]
    constructor <;> nlinarith

lemma norm_curveP_derivative_le {ν : ℝ} (hν : ν ∈ Set.Ioo (9 / 10 : ℝ) (167 / 100)) :
        ‖-(3 * ν ^ 2 + 1) / (16 * ν ^ 2)‖ ≤ 1 := by
    obtain ⟨h1, h2⟩ := hν
    have hpos : (0 : ℝ) < 16 * ν ^ 2 := by positivity
    rw [Real.norm_eq_abs, abs_le, le_div_iff₀ hpos, div_le_iff₀ hpos]
    constructor <;> nlinarith

lemma norm_curveT_derivative_le {ν : ℝ} (hν : ν ∈ Set.Ioo (9 / 10 : ℝ) (167 / 100)) :
        ‖(ν - 1) ^ 3 * (3 * ν + 1) / (256 * ν ^ 2)‖ ≤ 1 := by
    obtain ⟨h1, h2⟩ := hν
    have hpos : (0 : ℝ) < 256 * ν ^ 2 := by positivity
    have h3 : |ν - 1| ≤ 1 := abs_le.mpr ⟨by linarith, by linarith⟩
    have h4 : |ν - 1| ^ 3 ≤ 1 := pow_le_one₀ (abs_nonneg _) h3
    have h5 : |3 * ν + 1| ≤ 7 := abs_le.mpr ⟨by linarith, by linarith⟩
    rw [Real.norm_eq_abs, abs_div, abs_mul, abs_pow, abs_of_pos hpos, div_le_one hpos]
    calc |ν - 1| ^ 3 * |3 * ν + 1| ≤ 1 * 7 := mul_le_mul h4 h5 (abs_nonneg _) zero_le_one
        _ ≤ 256 * ν ^ 2 := by nlinarith



/- ### [3.3]  Chain rule: the derivative of θ^b U along C1 -/

lemma hasDerivAt_curveMoment (b : ℕ) {ν : ℝ} (hν : ν ∈ Set.Ioo (9 / 10 : ℝ) (167 / 100)) :
        HasDerivAt (fun ν => generatingMoment 0 b (curveP ν) (curveT ν))
            (∑' i : ℕ × ℕ, (i.1 : ℝ) ^ 0 * ((i.1 : ℝ) + i.2) ^ b
                * (generatingCoefficient i.1 i.2 : ℝ)
                * (i.1 * curveP ν ^ (i.1 - 1) * (-(3 * ν ^ 2 + 1) / (16 * ν ^ 2)) * curveT ν ^ i.2
                    + curveP ν ^ i.1 * (i.2 * curveT ν ^ (i.2 - 1)
                        * ((ν - 1) ^ 3 * (3 * ν + 1) / (256 * ν ^ 2))))) ν :=
    hasDerivAt_generatingMoment_comp 0 b isOpen_Ioo isPreconnected_Ioo
        (fun ν h => hasDerivAt_curveP (by linarith [h.1]))
        (fun ν h => hasDerivAt_curveT (by linarith [h.1])) (fun ν h => norm_curveP_le h)
        (fun ν h => norm_curveT_le h) (fun ν h => norm_curveP_derivative_le h)
        (fun ν h => norm_curveT_derivative_le h) hν

lemma hasDerivAt_curveMoment_of_one_lt (b : ℕ) {ν : ℝ} (hν : ν ∈ Set.Ioo (1 : ℝ) (167 / 100)) :
        HasDerivAt (fun ν => generatingMoment 0 b (curveP ν) (curveT ν))
            (-(6 * (1 + ν)) / ((ν - 1) * (1 + 3 * ν)) * generatingMoment 1 b (curveP ν) (curveT ν)
                + (3 * ν + 1) / (ν * (ν - 1))
                    * generatingMoment 0 (b + 1) (curveP ν) (curveT ν)) ν := by
    obtain ⟨h1, h2⟩ := hν
    have hT : ν ∈ Set.Ioo (9 / 10 : ℝ) (167 / 100) := ⟨by linarith, h2⟩
    have h0 : ν ≠ 0 := by linarith
    have h3 : (1 : ℝ) - ν ≠ 0 := by linarith
    have h3' : ν - 1 ≠ 0 := by linarith
    have h4 : (1 : ℝ) + 3 * ν ≠ 0 := by linarith
    have hp0 : curveP ν ≠ 0 := div_ne_zero (mul_ne_zero h3 h4) (by simpa using h0)
    have hq0 : curveT ν ≠ 0 := div_ne_zero (pow_ne_zero 4 h3) (by simpa using h0)
    have h := hasDerivAt_curveMoment b hT
    rw [tsum_moment_derivative 0 b (norm_curveP_le hT) (norm_curveT_le hT) hp0 hq0] at h
    refine h.congr_deriv ?_
    simp only [zero_add]
    generalize generatingMoment 1 b (curveP ν) (curveT ν) = N
    generalize generatingMoment 0 (b + 1) (curveP ν) (curveT ν) = M
    unfold curveP curveT
    field_simp
    ring



/- ### [3.4]  Flat pairing: F = ℓ · (U, θU, θ²U, θ³U) has F′ = (h′/h) F for 1 < ν < 167/100 -/

noncomputable def flatPairing (ν : ℝ) : ℝ :=
    ∑ i : Fin 4, flatCovector ν i * generatingMoment 0 i (curveP ν) (curveT ν)

noncomputable def flatScalar (ν : ℝ) : ℝ :=
    (15 * ν ^ 2 - 2 * ν - 5) * (ν ^ 2 - 1) * ν ^ (5 / 2 : ℝ)

noncomputable def flatRate (ν : ℝ) : ℝ :=
    (30 * ν - 2) / (15 * ν ^ 2 - 2 * ν - 5) + 2 * ν / (ν ^ 2 - 1) + 5 / (2 * ν)

lemma hasSum_flatRelationWeight {ν : ℝ} (hν : ν ∈ Set.Ioo (9 / 10 : ℝ) (167 / 100)) :
        HasSum (fun i : ℕ × ℕ => flatRelationWeight ν ((i.1 : ℝ) + i.2) i.1
            * doubleSeriesTerm (curveP ν) (curveT ν) i) 0 := by
    have hp := norm_curveP_le hν
    have hq := norm_curveT_le hν
    have h := ((((((((hasSum_operatorLWeight 0 hp hq).mul_left (flatMultiplier ν 0)).add
        ((hasSum_operatorLWeight 1 hp hq).mul_left (flatMultiplier ν 1))).add
        ((hasSum_operatorLWeight 2 hp hq).mul_left (flatMultiplier ν 2))).add
        ((hasSum_operatorXWeight 0 hp hq).mul_left (flatMultiplier ν 3))).add
        ((hasSum_operatorXWeight 1 hp hq).mul_left (flatMultiplier ν 4))).add
        ((hasSum_operatorXWeight 2 hp hq).mul_left (flatMultiplier ν 5))).add
        ((hasSum_operatorXWeight 3 hp hq).mul_left (flatMultiplier ν 6)))
    convert h using 1
    next =>
        funext i
        simp only [flatRelationWeight]
        ring
    next => simp

lemma hasDerivAt_flatPairing_aux {ν : ℝ} (hν : ν ∈ Set.Ioo (1 : ℝ) (167 / 100)) :
        HasDerivAt flatPairing
            (∑ i : Fin 4, (flatCovectorDerivative ν i * generatingMoment 0 i (curveP ν) (curveT ν)
                + flatCovector ν i * (-(6 * (1 + ν)) / ((ν - 1) * (1 + 3 * ν))
                        * generatingMoment 1 i (curveP ν) (curveT ν)
                    + (3 * ν + 1) / (ν * (ν - 1))
                        * generatingMoment 0 (i + 1) (curveP ν) (curveT ν)))) ν :=
    HasDerivAt.fun_sum fun i _ =>
        (hasDerivAt_flatCovector ν i).mul (hasDerivAt_curveMoment_of_one_lt i hν)

lemma flatRelationWeight_eq_sum (ν n j T : ℝ) (h0 : ν ≠ 0) (h1 : ν - 1 ≠ 0) (h3 : 1 + 3 * ν ≠ 0)
        (h4 : 15 * ν ^ 2 - 2 * ν - 5 ≠ 0) (h6 : ν ^ 2 - 1 ≠ 0) :
        (ν - 5) * (ν - 1) * (15 * ν ^ 2 - 2 * ν - 5) ^ 3 * ν
                * (2 * ν * (ν - 1) * (ν + 1) * (1 + 3 * ν) * (15 * ν ^ 2 - 2 * ν - 5))
                * ∑ i : Fin 4, ((flatCovectorDerivative ν i - flatRate ν * flatCovector ν i)
                        * (j ^ 0 * n ^ (i : ℕ) * T)
                    + flatCovector ν i * (-(6 * (1 + ν)) / ((ν - 1) * (1 + 3 * ν))
                            * (j ^ 1 * n ^ (i : ℕ) * T)
                        + (3 * ν + 1) / (ν * (ν - 1)) * (j ^ 0 * n ^ ((i : ℕ) + 1) * T)))
            = 2 * ν ^ 4 * (flatRelationWeight ν n j * T) := by
    have hA : -(6 * (1 + ν)) / ((ν - 1) * (1 + 3 * ν)) * ((ν - 1) * (1 + 3 * ν))
            = -(6 * (1 + ν)) := div_mul_cancel₀ _ (mul_ne_zero h1 h3)
    have hB : (3 * ν + 1) / (ν * (ν - 1)) * (ν * (ν - 1)) = 3 * ν + 1 :=
        div_mul_cancel₀ _ (mul_ne_zero h0 h1)
    have hL : flatRate ν * ((15 * ν ^ 2 - 2 * ν - 5) * (ν ^ 2 - 1) * (2 * ν))
            = (30 * ν - 2) * ((ν ^ 2 - 1) * (2 * ν)) + 2 * ν * ((15 * ν ^ 2 - 2 * ν - 5) * (2 * ν))
                + 5 * ((15 * ν ^ 2 - 2 * ν - 5) * (ν ^ 2 - 1)) := by
        have e1 : (30 * ν - 2) / (15 * ν ^ 2 - 2 * ν - 5) * (15 * ν ^ 2 - 2 * ν - 5) = 30 * ν - 2 :=
            div_mul_cancel₀ _ h4
        have e2 : 2 * ν / (ν ^ 2 - 1) * (ν ^ 2 - 1) = 2 * ν := div_mul_cancel₀ _ h6
        have e3 : 5 / (2 * ν) * (2 * ν) = 5 := div_mul_cancel₀ _ (mul_ne_zero two_ne_zero h0)
        unfold flatRate
        linear_combination ((ν ^ 2 - 1) * (2 * ν)) * e1 + ((15 * ν ^ 2 - 2 * ν - 5) * (2 * ν)) * e2
            + ((15 * ν ^ 2 - 2 * ν - 5) * (ν ^ 2 - 1)) * e3
    have e3 : ((3 : Fin 4) : ℕ) = 3 := rfl
    rw [← mul_assoc (2 * ν ^ 4), flatRelationWeight_eq ν n j h0]
    simp only [Fin.sum_univ_four, Fin.val_zero, Fin.val_one, Fin.val_two, e3]
    generalize flatCovector ν 0 = a0
    generalize flatCovector ν 1 = a1
    generalize flatCovector ν 2 = a2
    generalize flatCovector ν 3 = a3
    generalize flatCovectorDerivative ν 0 = b0
    generalize flatCovectorDerivative ν 1 = b1
    generalize flatCovectorDerivative ν 2 = b2
    generalize flatCovectorDerivative ν 3 = b3
    generalize -(6 * (1 + ν)) / ((ν - 1) * (1 + 3 * ν)) = A at hA ⊢
    generalize (3 * ν + 1) / (ν * (ν - 1)) = B at hB ⊢
    generalize flatRate ν = L at hL ⊢
    linear_combination
        ((ν - 5) * (ν - 1) * (15 * ν ^ 2 - 2 * ν - 5) ^ 3 * ν * T
            * (a0 + a1 * n + a2 * n ^ 2 + a3 * n ^ 3) * j
            * (2 * ν * (ν + 1) * (15 * ν ^ 2 - 2 * ν - 5))) * hA
        + ((ν - 5) * (ν - 1) * (15 * ν ^ 2 - 2 * ν - 5) ^ 3 * ν * T
            * (a0 + a1 * n + a2 * n ^ 2 + a3 * n ^ 3) * n
            * (2 * (ν + 1) * (1 + 3 * ν) * (15 * ν ^ 2 - 2 * ν - 5))) * hB
        - ((ν - 5) * (ν - 1) * (15 * ν ^ 2 - 2 * ν - 5) ^ 3 * ν * T
            * (a0 + a1 * n + a2 * n ^ 2 + a3 * n ^ 3) * (1 + 3 * ν)) * hL

lemma hasDerivAt_flatPairing {ν : ℝ} (hν : ν ∈ Set.Ioo (1 : ℝ) (167 / 100)) :
        HasDerivAt flatPairing (flatRate ν * flatPairing ν) ν := by
    have hT : ν ∈ Set.Ioo (9 / 10 : ℝ) (167 / 100) := ⟨by linarith [hν.1], hν.2⟩
    have hp := norm_curveP_le hT
    have hq := norm_curveT_le hT
    have h0 : ν ≠ 0 := by linarith [hν.1]
    have h1 : ν - 1 ≠ 0 := by linarith [hν.1]
    have h2 : ν + 1 ≠ 0 := by linarith [hν.1]
    have h3 : 1 + 3 * ν ≠ 0 := by linarith [hν.1]
    have h4 : 15 * ν ^ 2 - 2 * ν - 5 ≠ 0 := by nlinarith [hν.1]
    have h5 : ν - 5 ≠ 0 := by linarith [hν.2]
    have h6 : ν ^ 2 - 1 ≠ 0 := by nlinarith [hν.1]
    refine (hasDerivAt_flatPairing_aux hν).congr_deriv ?_
    have S1 := hasSum_sum (s := Finset.univ) fun (i : Fin 4) _ =>
        ((hasSum_generatingMoment 0 i hp hq).mul_left
            (flatCovectorDerivative ν i - flatRate ν * flatCovector ν i)).add
        ((((hasSum_generatingMoment 1 i hp hq).mul_left
            (-(6 * (1 + ν)) / ((ν - 1) * (1 + 3 * ν)))).add
        ((hasSum_generatingMoment 0 (i + 1) hp hq).mul_left
            ((3 * ν + 1) / (ν * (ν - 1))))).mul_left (flatCovector ν i))
    have S2 := (hasSum_flatRelationWeight hT).mul_left (2 * ν ^ 4)
    have key := (S1.mul_left ((ν - 5) * (ν - 1) * (15 * ν ^ 2 - 2 * ν - 5) ^ 3 * ν
        * (2 * ν * (ν - 1) * (ν + 1) * (1 + 3 * ν) * (15 * ν ^ 2 - 2 * ν - 5)))).unique (by
        convert S2 using 1
        funext x
        exact flatRelationWeight_eq_sum ν _ _ _ h0 h1 h3 h4 h6)
    rw [mul_zero] at key
    have hc : (ν - 5) * (ν - 1) * (15 * ν ^ 2 - 2 * ν - 5) ^ 3 * ν
            * (2 * ν * (ν - 1) * (ν + 1) * (1 + 3 * ν) * (15 * ν ^ 2 - 2 * ν - 5)) ≠ 0 :=
        mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero h5 h1) (pow_ne_zero 3 h4)) h0)
            (mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero two_ne_zero h0) h1) h2)
                h3) h4)
    have key' := (mul_eq_zero.mp key).resolve_left hc
    simp only [flatPairing, Fin.sum_univ_four] at key' ⊢
    linear_combination key'



/- ### [3.5]  Initial values: F(1) = 0 and F′(1) = 0 -/

lemma generatingMoment_zero_zero (b : ℕ) :
        generatingMoment 0 b (0 : ℝ) 0 = if b = 0 then 1 else 0 := by
    rw [generatingMoment, tsum_eq_single (0, 0)]
    next => simp [doubleSeriesTerm, generatingCoefficient, zero_pow_eq]
    next =>
        intro i hi
        have h : i.1 ≠ 0 ∨ i.2 ≠ 0 := by
            by_contra hcon
            exact hi (Prod.ext (not_not.mp (not_or.mp hcon).1) (not_not.mp (not_or.mp hcon).2))
        rcases h with h | h <;> simp [doubleSeriesTerm, h]

lemma curve_one : curveP 1 = 0 ∧ curveT 1 = 0 := by
    constructor <;> norm_num [curveP, curveT]

lemma hasDerivAt_curveMoment_one (b : ℕ) :
        HasDerivAt (fun ν => generatingMoment 0 b (curveP ν) (curveT ν)) (-(1 / 2)) 1 := by
    have h := hasDerivAt_curveMoment b (ν := 1) ⟨by norm_num, by norm_num⟩
    refine h.congr_deriv ?_
    rw [curve_one.1, curve_one.2, tsum_eq_single (1, 0)]
    next => norm_num [generatingCoefficient]
    next =>
        intro i hi
        have h : i.2 ≠ 0 ∨ (i.2 = 0 ∧ i.1 ≠ 1) := by
            by_cases h2 : i.2 = 0
            next => exact Or.inr ⟨h2, fun h1 => hi (Prod.ext h1 h2)⟩
            next => exact Or.inl h2
        rcases h with h | ⟨h2, h1⟩
        next => simp [h]
        next =>
            rcases Nat.eq_zero_or_pos i.1 with h0 | h0
            next => simp [h0, h2]
            next =>
                have h3 : i.1 - 1 ≠ 0 := by omega
                simp [h2, h3]

lemma flatPairing_one : flatPairing 1 = 0 := by
    simp [flatPairing, flatCovector, curve_one.1, curve_one.2, generatingMoment_zero_zero]

lemma hasDerivAt_flatPairing_one : HasDerivAt flatPairing 0 1 := by
    have h : HasDerivAt flatPairing
            (∑ i : Fin 4, (flatCovectorDerivative 1 i * generatingMoment 0 i (curveP 1) (curveT 1)
                + flatCovector 1 i * (-(1 / 2)))) 1 :=
        HasDerivAt.fun_sum fun i _ =>
            (hasDerivAt_flatCovector 1 i).mul (hasDerivAt_curveMoment_one i)
    refine h.congr_deriv ?_
    simp [Fin.sum_univ_four, flatCovector, flatCovectorDerivative, curve_one.1, curve_one.2,
        generatingMoment_zero_zero]
    norm_num



/- ### [3.6]  Multiplier: h′ = (h′/h) h and h > 0 for ν > 1 -/

lemma hasDerivAt_flatScalar {ν : ℝ} (hν : 1 < ν) :
        HasDerivAt flatScalar (flatRate ν * flatScalar ν) ν := by
    have h0 : ν ≠ 0 := by linarith
    have h4 : 15 * ν ^ 2 - 2 * ν - 5 ≠ 0 := by nlinarith
    have h6 : ν ^ 2 - 1 ≠ 0 := by nlinarith
    have d1 : HasDerivAt (fun ν : ℝ => 15 * ν ^ 2 - 2 * ν - 5) (30 * ν - 2) ν := by
        refine HasDerivAt.congr_deriv (DifferentiableAt.hasDerivAt (by fun_prop)) ?_
        simp (disch := fun_prop) [deriv_fun_mul, deriv_fun_sub, deriv_fun_pow]
        ring
    have d2 : HasDerivAt (fun ν : ℝ => ν ^ 2 - 1) (2 * ν) ν := by
        refine HasDerivAt.congr_deriv (DifferentiableAt.hasDerivAt (by fun_prop)) ?_
        simp (disch := fun_prop) [deriv_fun_sub, deriv_fun_pow]
    have d3 : HasDerivAt (fun ν : ℝ => ν ^ (5 / 2 : ℝ)) (5 / 2 * ν ^ (5 / 2 - 1 : ℝ)) ν :=
        Real.hasDerivAt_rpow_const (Or.inl h0)
    refine ((d1.mul d2).mul d3).congr_deriv ?_
    have e1 : (30 * ν - 2) / (15 * ν ^ 2 - 2 * ν - 5) * (15 * ν ^ 2 - 2 * ν - 5) = 30 * ν - 2 :=
        div_mul_cancel₀ _ h4
    have e2 : 2 * ν / (ν ^ 2 - 1) * (ν ^ 2 - 1) = 2 * ν := div_mul_cancel₀ _ h6
    have e3 : 5 / (2 * ν) * (2 * ν) = 5 := div_mul_cancel₀ _ (mul_ne_zero two_ne_zero h0)
    have e4 : ν ^ (5 / 2 - 1 : ℝ) * ν = ν ^ (5 / 2 : ℝ) := by
        rw [Real.rpow_sub_one h0, div_mul_cancel₀ _ h0]
    simp only [Pi.mul_apply, flatRate, flatScalar]
    linear_combination (-((ν ^ 2 - 1) * ν ^ (5 / 2 : ℝ))) * e1
        - ((15 * ν ^ 2 - 2 * ν - 5) * ν ^ (5 / 2 : ℝ)) * e2
        - ((15 * ν ^ 2 - 2 * ν - 5) * (ν ^ 2 - 1) * ν ^ (5 / 2 - 1 : ℝ) / 2) * e3
        + ((15 * ν ^ 2 - 2 * ν - 5) * (ν ^ 2 - 1) * (5 / 2) * (5 / (2 * ν)) * (2 / 5)) * e4

lemma flatScalar_pos {ν : ℝ} (hν : 1 < ν) : 0 < flatScalar ν := by
    have h4 : 0 < 15 * ν ^ 2 - 2 * ν - 5 := by nlinarith
    have h6 : 0 < ν ^ 2 - 1 := by nlinarith
    have h7 : 0 < ν ^ (5 / 2 : ℝ) := Real.rpow_pos_of_pos (by linarith) _
    unfold flatScalar
    positivity



/- ### [3.7]  Constancy: F/h is constant on 1 < ν < 167/100 with limit 0 at ν = 1, so F(5/3) = 0 -/

lemma flatPairing_five_thirds : flatPairing (5 / 3) = 0 := by
    have hconst : ∀ ν ∈ Set.Ioo (1 : ℝ) (167 / 100),
            flatPairing ν / flatScalar ν = flatPairing (5 / 3) / flatScalar (5 / 3) := by
        intro ν hν
        have hd : ∀ y ∈ Set.Ioo (1 : ℝ) (167 / 100),
                HasDerivAt (fun y => flatPairing y / flatScalar y) 0 y := by
            intro y hy
            refine ((hasDerivAt_flatPairing hy).div (hasDerivAt_flatScalar hy.1)
                (flatScalar_pos hy.1).ne').congr_deriv ?_
            ring
        exact isOpen_Ioo.is_const_of_deriv_eq_zero isPreconnected_Ioo
            (fun y hy => (hd y hy).differentiableAt.differentiableWithinAt)
            (fun y hy => (hd y hy).deriv) hν ⟨by norm_num, by norm_num⟩
    have hslope : Filter.Tendsto (slope flatPairing 1) (nhdsWithin 1 (Set.Ioi 1)) (nhds 0) :=
        (hasDerivAt_iff_tendsto_slope.mp hasDerivAt_flatPairing_one).mono_left
            (nhdsWithin_mono 1 fun y hy => ne_of_gt hy)
    have hk : Filter.Tendsto (fun ν : ℝ => (15 * ν ^ 2 - 2 * ν - 5) * (ν + 1) * ν ^ (5 / 2 : ℝ))
            (nhdsWithin 1 (Set.Ioi 1)) (nhds ((15 * 1 ^ 2 - 2 * 1 - 5) * (1 + 1)
                * 1 ^ (5 / 2 : ℝ))) := by
        have hc : ContinuousAt (fun ν : ℝ => (15 * ν ^ 2 - 2 * ν - 5) * (ν + 1)) 1 := by fun_prop
        exact (hc.mul (Real.continuousAt_rpow_const 1 (5 / 2)
            (Or.inl one_ne_zero))).tendsto.mono_left nhdsWithin_le_nhds
    have hlim : Filter.Tendsto (fun ν => flatPairing ν / flatScalar ν) (nhdsWithin 1 (Set.Ioi 1))
            (nhds 0) := by
        have h := hslope.div hk (by norm_num)
        rw [zero_div] at h
        refine h.congr' ?_
        filter_upwards [self_mem_nhdsWithin] with ν hν
        simp only [Pi.div_apply, slope, flatPairing_one, vsub_eq_sub, sub_zero, smul_eq_mul,
            flatScalar]
        rw [show (15 * ν ^ 2 - 2 * ν - 5) * (ν ^ 2 - 1) * ν ^ (5 / 2 : ℝ)
            = (ν - 1) * ((15 * ν ^ 2 - 2 * ν - 5) * (ν + 1) * ν ^ (5 / 2 : ℝ)) by ring,
            inv_mul_eq_div, div_div]
    have hmem : Set.Ioo (1 : ℝ) (167 / 100) ∈ nhdsWithin 1 (Set.Ioi 1) :=
        Ioo_mem_nhdsGT (by norm_num)
    have hlim' : Filter.Tendsto (fun ν => flatPairing ν / flatScalar ν) (nhdsWithin 1 (Set.Ioi 1))
            (nhds (flatPairing (5 / 3) / flatScalar (5 / 3))) :=
        tendsto_const_nhds.congr' (by
            filter_upwards [hmem] with ν hν
            exact (hconst ν hν).symm)
    have h0 := tendsto_nhds_unique hlim' hlim
    exact (div_eq_zero_iff.mp h0).resolve_right (flatScalar_pos (by norm_num)).ne'



/- ### [3.8]  Conclusion: R2 = (729/160000) F(5/3) = 0 -/

theorem transversalCombination_eq_zero : transversalCombination = 0 := by
    have hp : ‖(-3 / 20 : ℝ)‖ ≤ 152 / 1000 := by norm_num
    have hq : ‖(1 / 2160 : ℝ)‖ ≤ 1 / 2100 := by norm_num
    have hF := flatPairing_five_thirds
    rw [flatPairing, curve_five_thirds.1, curve_five_thirds.2.2] at hF
    have S1 := (((hasSum_generatingMoment 0 1 hp hq).mul_left 3).add
        ((hasSum_generatingMoment 0 0 hp hq).mul_left (-7))).add
        ((hasSum_generatingMoment 1 0 hp hq).mul_left (12960 / (-324)))
    have S2 := hasSum_sum (s := Finset.univ) fun (i : Fin 4) _ =>
        (hasSum_generatingMoment 0 i hp hq).mul_left (729 / 160000 * flatCovector (5 / 3) i)
    have S3 := (hasSum_operatorXWeight 0 hp hq).mul_left 18
    have key := (S1.sub S2).unique (by
        convert S3 using 1
        funext x
        have e3 : ((3 : Fin 4) : ℕ) = 3 := rfl
        simp only [Fin.sum_univ_four, Fin.val_zero, Fin.val_one, Fin.val_two, e3, operatorXWeight,
            thetaMonomialWeight, derivativeMonomialWeight, operatorXThetaMonomials,
            operatorXDerivativeMonomials, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
            flatCovector, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
        norm_num
        ring)
    rw [mul_zero] at key
    rw [transversalCombination_eq]
    simp only [Fin.sum_univ_four] at key hF
    linear_combination key + (729 / 160000 : ℝ) * hF






/-   ## [ 4 ]  The 1/π formula at a fixed point: R1 = 5/π, given six statements proved later -/

/-  ### [4.1]  Proposition G1: the 1/π formula at a fixed point -/

/- #### [4.1.1]  Fixed point: c τ* + d = i √n when M τ* = τ*, tr M = 0, det M = n > 0, c > 0 -/

lemma automorphyFactor_at_fixedPoint (a b c d n : ℝ) (htr : a + d = 0) (hn_def : n = a * d - b
    * c)
    (hn : 0 < n) (hc : 0 < c) (τs : ℂ) (hτ : 0 < τs.im)
    (hfix : ((a : ℂ) * τs + b) / ((c : ℂ) * τs + d) = τs) :
    (c : ℂ) * τs + d = I * (Real.sqrt n : ℂ) := by
    have him : ((c : ℂ) * τs + d).im = c * τs.im := by simp
    have hj0 : (c : ℂ) * τs + d ≠ 0 := by
        intro h
        have h' := congrArg Complex.im h
        rw [him, zero_im] at h'
        exact (mul_pos hc hτ).ne' h'
    have hfix' : (a : ℂ) * τs + b = τs * ((c : ℂ) * τs + d) := by
        rw [div_eq_iff hj0] at hfix
        exact hfix
    have htr' : (a : ℂ) + d = 0 := by exact_mod_cast htr
    have hsq : (Real.sqrt n : ℂ) ^ 2 = n := by
        rw [← ofReal_pow, Real.sq_sqrt hn.le]
    have hj2 : ((c : ℂ) * τs + d) ^ 2 = -(n : ℂ) := by
        rw [hn_def]
        push_cast
        linear_combination (-(c : ℂ)) * hfix' + ((c : ℂ) * τs + d) * htr'
    have hprod : ((c : ℂ) * τs + d - I * Real.sqrt n) * ((c : ℂ) * τs + d + I * Real.sqrt n)
        = 0 := by
        linear_combination hj2 - I ^ 2 * hsq - (n : ℂ) * I_sq
    have hne : (c : ℂ) * τs + d + I * Real.sqrt n ≠ 0 := by
        intro h
        have h' := congrArg Complex.im h
        simp at h'
        nlinarith [Real.sqrt_nonneg n, mul_pos hc hτ]
    exact sub_eq_zero.mp ((mul_eq_zero.mp hprod).resolve_right hne)



/- #### [4.1.2]  Proposition G1: X0 F′(X0) + (κ/2) F(X0) = c / (2π √(n G(X0))) -/

theorem oneOverPiFormula_at_fixedPoint
    (a b c d : ℝ) (htr : a + d = 0) (n : ℝ) (hn_def : n = a * d - b * c) (hn : 0 < n)
    (hc : 0 < c)
    (τs : ℂ) (hτ : 0 < τs.im) (hfix : ((a : ℂ) * τs + b) / ((c : ℂ) * τs + d) = τs)
    (qs : ℂ) (hqs : qs = cexp (2 * π * I * τs))
    (Ω : Set ℂ) (hΩ : IsOpen Ω) (_hΩdisc : Ω ⊆ Metric.ball 0 1) (hqΩ : qs ∈ Ω)
    (X : ℂ → ℂ) (hX : DifferentiableOn ℂ X Ω) (X0 : ℂ) (hX0 : X0 = X qs)
    (G : ℂ → ℂ) (hG : ∃ U : Set ℂ, IsOpen U ∧ X '' Ω ⊆ U ∧ DifferentiableOn ℂ G U)
    (F : ℂ → ℂ) (hF : ∃ U : Set ℂ, IsOpen U ∧ X0 ∈ U ∧ DifferentiableOn ℂ F U)
    (φ : ℂ → ℂ) (hφ : ∃ U : Set ℂ, IsOpen U ∧ X0 ∈ U ∧ DifferentiableOn ℂ φ U)
    (_hφX0 : φ X0 = X0)
    (H1 : ∀ᶠ τ in 𝓝 τs,
        X (cexp (2 * π * I * ((a * τ + b) / (c * τ + d)))) = φ (X (cexp (2 * π * I * τ))))
    (s : ℂ → ℂ) (hs : DifferentiableOn ℂ s Ω) (hs0 : ∀ q ∈ Ω, s q ≠ 0)
    (hs2 : ∀ q ∈ Ω, s q ^ 2 = G (X q))
    (z : ℂ → ℂ) (hz : ∀ q, z q = q * deriv X q / (X q * s q))
    (H2 : ∀ᶠ q in 𝓝 qs, z q = F (X q))
    (H3X : X0 ≠ 0) (_H3G : 0 < G X0) (H3s : 0 < s qs) (H3z : z qs ≠ 0) :
    (c : ℂ) * τs + d = I * (Real.sqrt n : ℂ) ∧ deriv φ X0 = -1 ∧
        X0 * deriv F X0 + (2 - X0 * deriv (deriv φ) X0 + X0 * deriv G X0 / G X0) / 2 * F X0 =
            c / (2 * π * (Real.sqrt (n * (G X0).re) : ℂ)) := by
    have hj := automorphyFactor_at_fixedPoint a b c d n htr hn_def hn hc τs hτ hfix
    obtain ⟨UG, hUGo, hUG, hGd⟩ := hG
    obtain ⟨UF, hUFo, hUF, hFd⟩ := hF
    obtain ⟨Uφ, hUφo, hUφ, hφd⟩ := hφ
    have hn0 : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
    have ht0 : (Real.sqrt n : ℂ) ≠ 0 := by exact_mod_cast (Real.sqrt_pos.mpr hn).ne'
    have hsq : (Real.sqrt n : ℂ) ^ 2 = n := by rw [← ofReal_pow, Real.sq_sqrt hn.le]
    have hj0 : (c : ℂ) * τs + d ≠ 0 := by rw [hj]; exact mul_ne_zero I_ne_zero ht0
    have h2πI : (2 * π * I : ℂ) ≠ 0 := by simp [Real.pi_ne_zero, I_ne_zero]
    set e : ℂ → ℂ := fun τ => cexp (2 * π * I * τ) with he_def
    have he : ∀ τ, HasDerivAt e (2 * π * I * e τ) τ := by
        intro τ
        have h := ((hasDerivAt_id τ).const_mul (2 * π * I : ℂ)).cexp
        simp only [id, mul_one] at h
        exact h.congr_deriv (by simp only [he_def]; ring)
    have he_cont : Continuous e := continuous_iff_continuousAt.mpr fun τ => (he τ).continuousAt
    have hes : e τs = qs := hqs.symm
    have hte : Tendsto e (𝓝 τs) (𝓝 qs) := he_cont.tendsto' τs qs hes
    set V : Set ℂ := e ⁻¹' Ω with hV_def
    have hVo : IsOpen V := hΩ.preimage he_cont
    have hτV : τs ∈ V := by
        show e τs ∈ Ω
        rw [hes]
        exact hqΩ
    set x : ℂ → ℂ := fun τ => X (e τ) with hx_def
    have hxd : ∀ τ ∈ V, HasDerivAt x (deriv X (e τ) * (2 * π * I * e τ)) τ := by
        intro τ hτ
        exact ((hX.differentiableAt (hΩ.mem_nhds hτ)).hasDerivAt).comp τ (he τ)
    have hxD : DifferentiableOn ℂ x V := fun τ hτ =>
        (hxd τ hτ).differentiableAt.differentiableWithinAt
    have hxD2 : DifferentiableOn ℂ (deriv x) V := hxD.deriv hVo
    set A := deriv x τs with hA_def
    set B := deriv (deriv x) τs with hB_def
    have hA : HasDerivAt x A τs := (hxD.differentiableAt (hVo.mem_nhds hτV)).hasDerivAt
    have hB : HasDerivAt (deriv x) B τs := (hxD2.differentiableAt (hVo.mem_nhds hτV)).hasDerivAt
    have hAval : A = deriv X qs * (2 * π * I * qs) := by
        have h := hA.unique (hxd τs hτV)
        rw [hes] at h
        exact h
    have hxs : x τs = X0 := by
        show X (e τs) = X0
        rw [hes, hX0]
    have hxt : Tendsto x (𝓝 τs) (𝓝 X0) := by
        have h := hA.continuousAt.tendsto
        rw [hxs] at h
        exact h
    set Mob : ℂ → ℂ := fun τ => ((a : ℂ) * τ + b) / ((c : ℂ) * τ + d) with hMob_def
    have hMob : ∀ τ, (c : ℂ) * τ + d ≠ 0 → HasDerivAt Mob (n / ((c : ℂ) * τ + d) ^ 2) τ := by
        intro τ hτ
        have h1 : HasDerivAt (fun τ => (a : ℂ) * τ + b) a τ := by
            simpa using ((hasDerivAt_id τ).const_mul (a : ℂ)).add_const (b : ℂ)
        have h2 : HasDerivAt (fun τ => (c : ℂ) * τ + d) c τ := by
            simpa using ((hasDerivAt_id τ).const_mul (c : ℂ)).add_const (d : ℂ)
        refine (h1.div h2 hτ).congr_deriv ?_
        rw [hn_def]
        push_cast
        ring
    have hMob_s : Mob τs = τs := hfix
    have hMt : Tendsto Mob (𝓝 τs) (𝓝 τs) := by
        have h := (hMob τs hj0).continuousAt.tendsto
        rw [hMob_s] at h
        exact h
    have ev_V : ∀ᶠ τ in 𝓝 τs, τ ∈ V := hVo.mem_nhds hτV
    have ev_MV : ∀ᶠ τ in 𝓝 τs, Mob τ ∈ V := hMt.eventually ev_V
    have ev_j : ∀ᶠ τ in 𝓝 τs, (c : ℂ) * τ + d ≠ 0 := by
        have hcont : ContinuousAt (fun τ : ℂ => (c : ℂ) * τ + d) τs := by fun_prop
        exact hcont.eventually_ne hj0
    have ev_xU : ∀ᶠ τ in 𝓝 τs, x τ ∈ Uφ := hxt.eventually (hUφo.mem_nhds hUφ)
    have ev_x0 : ∀ᶠ τ in 𝓝 τs, x τ ≠ 0 := hxt.eventually (eventually_ne_nhds H3X)
    have H1' : (fun τ => x (Mob τ)) =ᶠ[𝓝 τs] (fun τ => φ (x τ)) := H1
    have hLR : (fun τ => deriv x (Mob τ) * (n / ((c : ℂ) * τ + d) ^ 2)) =ᶠ[𝓝 τs]
            (fun τ => deriv φ (x τ) * deriv x τ) := by
        filter_upwards [H1'.deriv, ev_MV, ev_j, ev_V, ev_xU] with τ h1 h2 h3 h4 h5
        have k1 : HasDerivAt (fun τ => x (Mob τ))
                (deriv x (Mob τ) * (n / ((c : ℂ) * τ + d) ^ 2)) τ :=
            (hxD.differentiableAt (hVo.mem_nhds h2)).hasDerivAt.comp τ (hMob τ h3)
        have k2 : HasDerivAt (fun τ => φ (x τ)) (deriv φ (x τ) * deriv x τ) τ :=
            (hφd.differentiableAt (hUφo.mem_nhds h5)).hasDerivAt.comp τ
                (hxD.differentiableAt (hVo.mem_nhds h4)).hasDerivAt
        rw [k1.deriv, k2.deriv] at h1
        exact h1
    have hfirst : A * (n / ((c : ℂ) * τs + d) ^ 2) = deriv φ X0 * A := by
        have h := hLR.eq_of_nhds
        simp only [hMob_s, hxs] at h
        exact h
    have hg0 : (n : ℂ) / ((c : ℂ) * τs + d) ^ 2 = -1 := by
        rw [hj, mul_pow, I_sq, hsq]
        field_simp
    have hA0 : A ≠ 0 := by
        intro h
        apply H3z
        have h' : (2 * π * I : ℂ) * (qs * deriv X qs) = 0 := by linear_combination h - hAval
        rw [hz, (mul_eq_zero.mp h').resolve_left h2πI, zero_div]
    have hφ1 : deriv φ X0 = -1 :=
        mul_right_cancel₀ hA0 (show deriv φ X0 * A = -1 * A by linear_combination -hfirst + A * hg0)
    set P := deriv (deriv φ) X0 with hP_def
    have hP : HasDerivAt (deriv φ) P (x τs) := by
        rw [hxs]
        exact ((hφd.deriv hUφo).differentiableAt (hUφo.mem_nhds hUφ)).hasDerivAt
    have hR' : HasDerivAt (fun τ => deriv φ (x τ) * deriv x τ)
            (P * A * A + deriv φ (x τs) * B) τs :=
        (hP.comp τs hA).mul hB
    have hg : HasDerivAt (fun τ => (n : ℂ) / ((c : ℂ) * τ + d) ^ 2)
            (-(2 * n * c) / ((c : ℂ) * τs + d) ^ 3) τs := by
        have h2 : HasDerivAt (fun τ => (c : ℂ) * τ + d) c τs := by
            simpa using ((hasDerivAt_id τs).const_mul (c : ℂ)).add_const (d : ℂ)
        refine ((hasDerivAt_const τs (n : ℂ)).div (h2.pow 2) (pow_ne_zero 2 hj0)).congr_deriv ?_
        simp only [Pi.pow_apply]
        field_simp
        ring
    have hMB : HasDerivAt (deriv x) B (Mob τs) := by
        rw [hMob_s]
        exact hB
    have hL' : HasDerivAt (fun τ => deriv x (Mob τ) * (n / ((c : ℂ) * τ + d) ^ 2))
            (B * (n / ((c : ℂ) * τs + d) ^ 2) * (n / ((c : ℂ) * τs + d) ^ 2)
                + deriv x (Mob τs) * (-(2 * n * c) / ((c : ℂ) * τs + d) ^ 3)) τs :=
        (hMB.comp τs (hMob τs hj0)).mul hg
    have hsecond := hL'.unique (hR'.congr_of_eventuallyEq hLR)
    simp only [hMob_s, hxs, hφ1, hg0] at hsecond
    set σ : ℂ → ℂ := fun τ => s (e τ) with hσ_def
    have hsq' : HasDerivAt s (deriv s qs) (e τs) := by
        rw [hes]
        exact (hs.differentiableAt (hΩ.mem_nhds hqΩ)).hasDerivAt
    obtain ⟨σ1, hσd⟩ : ∃ σ1, HasDerivAt σ σ1 τs := ⟨_, hsq'.comp τs (he τs)⟩
    have hσs : σ τs = s qs := by
        show s (e τs) = s qs
        rw [hes]
    have hFd' : HasDerivAt F (deriv F X0) (x τs) := by
        rw [hxs]
        exact (hFd.differentiableAt (hUFo.mem_nhds hUF)).hasDerivAt
    have hX0G : X0 ∈ UG := hUG ⟨qs, hqΩ, hX0.symm⟩
    have hGd' : HasDerivAt G (deriv G X0) (x τs) := by
        rw [hxs]
        exact (hGd.differentiableAt (hUGo.mem_nhds hX0G)).hasDerivAt
    have ev_H2 : ∀ᶠ τ in 𝓝 τs, z (e τ) = F (X (e τ)) := hte.eventually H2
    have hDx : deriv x =ᶠ[𝓝 τs] fun τ => 2 * π * I * (X (e τ) * s (e τ) * F (X (e τ))) := by
        filter_upwards [ev_V, ev_H2, ev_x0] with τ h1 h2 h3
        have h3' : X (e τ) ≠ 0 := h3
        have h4 : s (e τ) ≠ 0 := hs0 _ h1
        rw [(hxd τ h1).deriv, ← h2, hz]
        field_simp
    have E3 : A = 2 * π * I * (X0 * s qs * F X0) := by
        have h := hDx.eq_of_nhds
        simp only [hes, ← hX0] at h
        exact h
    have hRHS := ((hA.mul hσd).mul (hFd'.comp τs hA)).const_mul (2 * π * I : ℂ)
    have E2 := hB.unique (hRHS.congr_of_eventuallyEq hDx)
    simp only [Function.comp, Pi.mul_apply, hxs, hσs] at E2
    have hσG : (fun τ => σ τ ^ 2) =ᶠ[𝓝 τs] fun τ => G (x τ) := by
        filter_upwards [ev_V] with τ h1
        exact hs2 _ h1
    have E4 := (hσd.pow 2).unique ((hGd'.comp τs hA).congr_of_eventuallyEq hσG)
    simp only [hσs] at E4
    norm_num at E4
    rw [← hA_def] at hsecond
    obtain ⟨r, hr⟩ : ∃ r : ℝ, s qs = r :=
        ⟨(s qs).re, Complex.ext (by simp) (by simp [(Complex.pos_iff.mp H3s).2.symm])⟩
    have hr_pos : 0 < r := by
        rw [hr] at H3s
        exact Complex.zero_lt_real.mp H3s
    have hr0 : (r : ℂ) ≠ 0 := by exact_mod_cast hr_pos.ne'
    have E5 : (r : ℂ) ^ 2 = G X0 := by
        rw [← hr, hX0]
        exact hs2 qs hqΩ
    have hsqrtG : ((Real.sqrt (n * (G X0).re) : ℝ) : ℂ) = (Real.sqrt n : ℂ) * r := by
        rw [← E5, ← ofReal_pow, ofReal_re, Real.sqrt_mul hn.le, Real.sqrt_sq hr_pos.le]
        exact ofReal_mul _ _
    rw [hr] at E2 E3 E4
    rw [hj] at hsecond
    have hg1 : -(2 * (n : ℂ) * c) / (I * Real.sqrt n) ^ 3 = -2 * I * c / Real.sqrt n := by
        rw [div_eq_div_iff (pow_ne_zero 3 (mul_ne_zero I_ne_zero ht0)) ht0]
        linear_combination (2 * c * Real.sqrt n * I ^ 4) * hsq
            + (2 * c * Real.sqrt n * n * (I ^ 2 - 1)) * I_sq
    rw [hg1] at hsecond
    have hK : 2 * π * I * (2 * r ^ 2 * F X0 + X0 * deriv G X0 * F X0 + 2 * X0 * r ^ 2 * deriv F X0)
            - 2 * π * I * P * X0 * r ^ 2 * F X0 + r * (-2 * I * c / Real.sqrt n) = 0 := by
        refine (mul_eq_zero.mp ?_).resolve_left hA0
        linear_combination (-2 * (r : ℂ)) * E2 + (-2 * π * I * X0 * F X0) * E4
            + (r : ℂ) * hsecond + ((r : ℂ) * P * A) * E3
    refine ⟨hj, hφ1, ?_⟩
    rw [hsqrtG, ← E5]
    have hid : X0 * deriv F X0 + (2 - X0 * P + X0 * deriv G X0 / (r : ℂ) ^ 2) / 2 * F X0
            - c / (2 * π * (Real.sqrt n * r))
            = (2 * π * I * (2 * r ^ 2 * F X0 + X0 * deriv G X0 * F X0 + 2 * X0 * r ^ 2 * deriv F X0)
                - 2 * π * I * P * X0 * r ^ 2 * F X0 + r * (-2 * I * c / Real.sqrt n))
                / (4 * π * I * r ^ 2) := by
        field_simp
        ring
    rw [hK, zero_div, sub_eq_zero] at hid
    exact hid



/-  ### [4.2]  Corollary 4.11: R1 = 5/π, given five hypotheses of Section 4.2.2 and H(τ0) = −8 -/

/- #### [4.2.1]  Objects of level 30: T30, F30, G, w, X = w/(1 − w)², H = w + 1/w, Ψ7 and τ0 -/

def levelThirtyLeadingCoefficient : ℕ → ℚ
    | 0 => 1
    | 1 => 6
    | 2 => -11
    | 3 => -96
    | 4 => -80
    | _ => 0

def levelThirtyLowerCoefficient : ℕ → ℚ
    | 1 => -4
    | 2 => 16
    | 3 => 232
    | 4 => 300
    | _ => 0

def levelThirtyCoefficient : ℕ → ℚ
    | 0 => 1
    | n + 1 =>
        (∑ j : Fin (min (n + 1) 4),
            (((n : ℚ) + 1) - ((j : ℚ) + 1) / 2)
                * (levelThirtyLowerCoefficient (j + 1)
                    - levelThirtyLeadingCoefficient (j + 1) * ((n : ℚ) + 1) * ((n : ℚ) - j))
                * levelThirtyCoefficient (n - j)) / ((n : ℚ) + 1) ^ 3

lemma levelThirtyCoefficient_values :
        (List.range 7).map levelThirtyCoefficient = [1, -2, 8, -24, 100, -352, 1504] := by
    decide +kernel

noncomputable def levelThirtyFunction (X : ℂ) : ℂ :=
    ∑' n : ℕ, (levelThirtyCoefficient n : ℂ) * X ^ n

def levelThirtyPolynomial (X : ℂ) : ℂ := (1 + X) * (1 + 5 * X) * (1 - 4 * X) * (1 + 4 * X)

noncomputable def levelThirtyRoot (X : ℂ) : ℂ :=
    (1 + X) ^ (1 / 2 : ℂ) * (1 + 5 * X) ^ (1 / 2 : ℂ) * (1 - 4 * X) ^ (1 / 2 : ℂ)
        * (1 + 4 * X) ^ (1 / 2 : ℂ)

noncomputable def levelThirtyEtaQuotient (τ : ℂ) : ℂ :=
    η τ * η (2 * τ) * η (15 * τ) * η (30 * τ) / (η (3 * τ) * η (5 * τ) * η (6 * τ) * η (10 * τ))

noncomputable def levelThirtyHauptmodul (τ : ℂ) : ℂ :=
    levelThirtyEtaQuotient τ / (1 - levelThirtyEtaQuotient τ) ^ 2

noncomputable def levelThirtyEtaQuotientAddInv (τ : ℂ) : ℂ :=
    levelThirtyEtaQuotient τ + 1 / levelThirtyEtaQuotient τ

noncomputable def eulerFunctionTprod (q : ℂ) : ℂ := ∏' n : ℕ, (1 - q ^ (n + 1))

noncomputable def levelThirtyEtaQuotientNome (q : ℂ) : ℂ :=
    q * (eulerFunctionTprod q * eulerFunctionTprod (q ^ 2) * eulerFunctionTprod (q ^ 15) * eulerFunctionTprod (q ^ 30))
        / (eulerFunctionTprod (q ^ 3) * eulerFunctionTprod (q ^ 5) * eulerFunctionTprod (q ^ 6)
            * eulerFunctionTprod (q ^ 10))

noncomputable def levelThirtyHauptmodulNome (q : ℂ) : ℂ :=
    levelThirtyEtaQuotientNome q / (1 - levelThirtyEtaQuotientNome q) ^ 2

def degreeSevenCoefficients : List (ℤ × ℕ × ℕ) :=
    [(40370176, 0, 0), (6651904, 0, 1), (2953216, 0, 2), (-487424, 0, 3), (-46592, 0, 4),
        (-41888, 0, 5), (7588, 0, 6), (-140, 0, 7), (1, 0, 8), (6651904, 1, 0), (-38854656, 1, 1),
        (-4343808, 1, 2), (-740096, 1, 3), (394464, 1, 4), (38640, 1, 5), (-6440, 1, 6),
        (-84, 1, 7), (2953216, 2, 0), (-4343808, 2, 1), (12160512, 2, 2), (930496, 2, 3),
        (-185220, 2, 4), (-27216, 2, 5), (-2345, 2, 6), (273, 2, 7), (-487424, 3, 0),
        (-740096, 3, 1), (930496, 3, 2), (-1477280, 3, 3), (-122332, 3, 4), (19404, 3, 5),
        (2555, 3, 6), (7, 3, 7), (-46592, 4, 0), (394464, 4, 1), (-185220, 4, 2), (-122332, 4, 3),
        (132832, 4, 4), (6804, 4, 5), (-539, 4, 6), (-91, 4, 7), (-41888, 5, 0), (38640, 5, 1),
        (-27216, 5, 2), (19404, 5, 3), (6804, 5, 4), (-7952, 5, 5), (-259, 5, 6), (7, 5, 7),
        (7588, 6, 0), (-6440, 6, 1), (-2345, 6, 2), (2555, 6, 3), (-539, 6, 4), (-259, 6, 5),
        (210, 6, 6), (7, 6, 7), (-140, 7, 0), (-84, 7, 1), (273, 7, 2), (7, 7, 3), (-91, 7, 4),
        (7, 7, 5), (7, 7, 6), (-1, 7, 7), (1, 8, 0)]

def degreeSevenPolynomial (h k : ℂ) : ℂ :=
    (degreeSevenCoefficients.map fun μ => (μ.1 : ℂ) * h ^ μ.2.1 * k ^ μ.2.2).sum

noncomputable def complexMultiplicationPoint : ℂ := 1 / 2 + Real.sqrt 105 / 30 * I

noncomputable def complexMultiplicationNome : ℂ := cexp (2 * π * I * complexMultiplicationPoint)



/- #### [4.2.2]  Hypotheses: six statements assumed here and proved later, as SixHypotheses -/

def LevelThirtyConvergence : Prop :=
    ∀ X : ℂ, ‖X‖ < 1 / 5 → Summable fun n : ℕ => (levelThirtyCoefficient n : ℂ) * X ^ n

def CurveRestriction : Prop :=
    ∀ ν ∈ Set.Icc (1 : ℝ) (5 / 3), generatingFunction (curveT ν) (curveX ν)
        = (1 + 4 * ((1 - ν) / (4 * ν)))
            * ∑' n : ℕ, (levelThirtyCoefficient n : ℝ) * ((1 - ν) / (4 * ν)) ^ n

def ModularParametrization : Prop :=
    ∃ r : ℝ, ‖complexMultiplicationNome‖ < r ∧ ∀ q : ℂ, ‖q‖ < r →
        ‖q‖ < 1 ∧ ‖levelThirtyEtaQuotientNome q‖ < 1 ∧ ‖levelThirtyHauptmodulNome q‖ < 1 / 5
            ∧ levelThirtyFunction (levelThirtyHauptmodulNome q) ≠ 0
            ∧ q * deriv levelThirtyHauptmodulNome q
                = levelThirtyHauptmodulNome q * levelThirtyRoot (levelThirtyHauptmodulNome q)
                    * levelThirtyFunction (levelThirtyHauptmodulNome q)

def AtkinLehnerInvariance : Prop :=
    ∀ τ : ℂ, 0 < τ.im →
        levelThirtyEtaQuotient ((15 * τ + 7) / (30 * τ + 15)) = levelThirtyEtaQuotient τ

def ModularEquationOfDegreeSeven : Prop :=
    ∀ τ : ℂ, 0 < τ.im → degreeSevenPolynomial (levelThirtyEtaQuotientAddInv τ) (levelThirtyEtaQuotientAddInv (7 * τ)) = 0

def ComplexMultiplicationEnclosure : Prop :=
    ∃ h : ℝ, levelThirtyEtaQuotientAddInv complexMultiplicationPoint = h ∧ -11 < h ∧ h < -5

structure SixHypotheses : Prop where
    levelThirtyConvergence : LevelThirtyConvergence
    curveRestriction : CurveRestriction
    modularParametrization : ModularParametrization
    atkinLehnerInvariance : AtkinLehnerInvariance
    modularEquationOfDegreeSeven : ModularEquationOfDegreeSeven
    complexMultiplicationEnclosure : ComplexMultiplicationEnclosure



/- #### [4.2.3]  Product formula: w(τ) = q ∏ (1 − q^(δ m))^(r_δ) with q = e^(2π i τ) -/

lemma eta_natCast_mul (δ : ℕ) (τ : ℂ) :
        η (δ * τ) = cexp (2 * π * I * τ * δ / 24) * eulerFunctionTprod (cexp (2 * π * I * τ) ^ δ) := by
    have e1 : Function.Periodic.qParam 24 (δ * τ) = cexp (2 * π * I * τ * δ / 24) := by
        simp only [Function.Periodic.qParam]
        congr 1
        push_cast
        ring
    have e2 : (fun n : ℕ => 1 - eta_q n (δ * τ))
            = fun n : ℕ => 1 - (cexp (2 * π * I * τ) ^ δ) ^ (n + 1) := by
        funext n
        rw [eta_q_eq_pow, ← Complex.exp_nat_mul (2 * π * I * τ) δ]
        congr 3
        ring
    rw [ModularForm.eta, e1, e2, eulerFunctionTprod]

lemma levelThirtyEtaQuotient_eq_nome (τ : ℂ) :
        levelThirtyEtaQuotient τ = levelThirtyEtaQuotientNome (cexp (2 * π * I * τ)) := by
    have h1 := eta_natCast_mul 1 τ
    have h2 := eta_natCast_mul 2 τ
    have h3 := eta_natCast_mul 3 τ
    have h5 := eta_natCast_mul 5 τ
    have h6 := eta_natCast_mul 6 τ
    have h10 := eta_natCast_mul 10 τ
    have h15 := eta_natCast_mul 15 τ
    have h30 := eta_natCast_mul 30 τ
    simp only [Nat.cast_one, one_mul, pow_one, Nat.cast_ofNat] at h1 h2 h3 h5 h6 h10 h15 h30
    have hE : cexp (2 * π * I * τ * 1 / 24) * cexp (2 * π * I * τ * 2 / 24)
            * cexp (2 * π * I * τ * 15 / 24) * cexp (2 * π * I * τ * 30 / 24)
            = cexp (2 * π * I * τ) * (cexp (2 * π * I * τ * 3 / 24) * cexp (2 * π * I * τ * 5 / 24)
                * cexp (2 * π * I * τ * 6 / 24) * cexp (2 * π * I * τ * 10 / 24)) := by
        simp only [← Complex.exp_add]
        congr 1
        ring
    have hne : cexp (2 * π * I * τ * 3 / 24) * cexp (2 * π * I * τ * 5 / 24)
            * cexp (2 * π * I * τ * 6 / 24) * cexp (2 * π * I * τ * 10 / 24) ≠ 0 := by
        simp [Complex.exp_ne_zero]
    unfold levelThirtyEtaQuotient levelThirtyEtaQuotientNome
    rw [h1, h2, h3, h5, h6, h10, h15, h30]
    generalize eulerFunctionTprod (cexp (2 * π * I * τ)) = P1
    generalize eulerFunctionTprod (cexp (2 * π * I * τ) ^ 2) = P2
    generalize eulerFunctionTprod (cexp (2 * π * I * τ) ^ 3) = P3
    generalize eulerFunctionTprod (cexp (2 * π * I * τ) ^ 5) = P5
    generalize eulerFunctionTprod (cexp (2 * π * I * τ) ^ 6) = P6
    generalize eulerFunctionTprod (cexp (2 * π * I * τ) ^ 10) = P10
    generalize eulerFunctionTprod (cexp (2 * π * I * τ) ^ 15) = P15
    generalize eulerFunctionTprod (cexp (2 * π * I * τ) ^ 30) = P30
    have en : cexp (2 * π * I * τ * 1 / 24) * P1 * (cexp (2 * π * I * τ * 2 / 24) * P2)
            * (cexp (2 * π * I * τ * 15 / 24) * P15) * (cexp (2 * π * I * τ * 30 / 24) * P30)
            = cexp (2 * π * I * τ * 1 / 24) * cexp (2 * π * I * τ * 2 / 24)
                * cexp (2 * π * I * τ * 15 / 24) * cexp (2 * π * I * τ * 30 / 24)
                * (P1 * P2 * P15 * P30) := by
        ring
    have ed : cexp (2 * π * I * τ * 3 / 24) * P3 * (cexp (2 * π * I * τ * 5 / 24) * P5)
            * (cexp (2 * π * I * τ * 6 / 24) * P6) * (cexp (2 * π * I * τ * 10 / 24) * P10)
            = cexp (2 * π * I * τ * 3 / 24) * cexp (2 * π * I * τ * 5 / 24)
                * cexp (2 * π * I * τ * 6 / 24) * cexp (2 * π * I * τ * 10 / 24)
                * (P3 * P5 * P6 * P10) := by
        ring
    rw [en, ed, hE, mul_comm (cexp (2 * π * I * τ)), mul_assoc, mul_div_mul_left _ _ hne]

lemma levelThirtyEtaQuotient_sub_four (τ : ℂ) :
        levelThirtyEtaQuotient (τ - 4) = levelThirtyEtaQuotient τ := by
    rw [levelThirtyEtaQuotient_eq_nome, levelThirtyEtaQuotient_eq_nome]
    congr 1
    have h := Complex.exp_int_mul_two_pi_mul_I (-4)
    rw [show 2 * π * I * (τ - 4) = 2 * π * I * τ + ((-4 : ℤ) : ℂ) * (2 * π * I) by
        push_cast
        ring, Complex.exp_add, h, mul_one]



/- #### [4.2.4]  Corollary 4.8: Ψ7(H(τ), H(Mτ)) = 0, given Lemma 4.6 and Proposition 4.7 -/

lemma degreeSevenPolynomial_symm (h k : ℂ) :
        degreeSevenPolynomial h k = degreeSevenPolynomial k h := by
    simp only [degreeSevenPolynomial, degreeSevenCoefficients, List.map_cons, List.map_nil,
        List.sum_cons, List.sum_nil]
    ring

theorem degreeSevenPolynomial_fixedMatrix (hW : AtkinLehnerInvariance)
        (hΨ : ModularEquationOfDegreeSeven) {τ : ℂ} (hτ : 0 < τ.im) :
        degreeSevenPolynomial (levelThirtyEtaQuotientAddInv τ)
            (levelThirtyEtaQuotientAddInv ((15 * τ - 11) / (30 * τ - 15))) = 0 := by
    have hσ : 0 < ((τ - 4) / 7).im := by
        rw [show (τ - 4) / 7 = ((1 / 7 : ℝ) : ℂ) * (τ - 4) by
            push_cast
            ring, Complex.im_ofReal_mul]
        simp only [sub_im, im_ofNat, sub_zero]
        positivity
    have hd : 30 * τ - 15 ≠ 0 := by
        intro h
        have h' := congrArg Complex.im h
        simp at h'
        exact hτ.ne' h'
    have h1 : (15 * τ - 11) / (30 * τ - 15) = (15 * ((τ - 4) / 7) + 7) / (30 * ((τ - 4) / 7)
        + 15) := by
        have hd' : 30 * ((τ - 4) / 7) + 15 ≠ 0 := by
            rw [show 30 * ((τ - 4) / 7) + 15 = (30 * τ - 15) / 7 by ring]
            exact div_ne_zero hd (by norm_num)
        rw [div_eq_div_iff hd hd']
        ring
    have h2 : levelThirtyEtaQuotientAddInv (7 * ((τ - 4) / 7)) = levelThirtyEtaQuotientAddInv τ := by
        rw [show 7 * ((τ - 4) / 7) = τ - 4 by ring, levelThirtyEtaQuotientAddInv,
            levelThirtyEtaQuotient_sub_four, levelThirtyEtaQuotientAddInv]
    have h3 : levelThirtyEtaQuotientAddInv ((15 * ((τ - 4) / 7) + 7) / (30 * ((τ - 4) / 7) + 15))
            = levelThirtyEtaQuotientAddInv ((τ - 4) / 7) := by
        rw [levelThirtyEtaQuotientAddInv, hW _ hσ, levelThirtyEtaQuotientAddInv]
    have h4 := hΨ _ hσ
    rw [h2] at h4
    rw [h1, h3, degreeSevenPolynomial_symm]
    exact h4



/- #### [4.2.5]  Lemma 4.9: H(τ0) = −8 and X(τ0) = −1/10, given Corollary 4.8 and the enclosure -/

lemma complexMultiplicationPoint_im : 0 < complexMultiplicationPoint.im := by
    simp [complexMultiplicationPoint]

lemma levelThirtyHauptmodul_of_trace {τ : ℂ} (h : levelThirtyEtaQuotientAddInv τ = -8) :
        levelThirtyHauptmodul τ = -1 / 10 := by
    unfold levelThirtyEtaQuotientAddInv at h
    unfold levelThirtyHauptmodul
    have hw : levelThirtyEtaQuotient τ ≠ 0 := by
        intro h0
        rw [h0] at h
        norm_num at h
    have h2 : (1 - levelThirtyEtaQuotient τ) ^ 2 = -10 * levelThirtyEtaQuotient τ := by
        field_simp at h
        linear_combination h
    rw [h2]
    field_simp

lemma complexMultiplicationPoint_fixed :
        (((15 : ℝ) : ℂ) * complexMultiplicationPoint + ((-11 : ℝ) : ℂ))
            / (((30 : ℝ) : ℂ) * complexMultiplicationPoint + ((-15 : ℝ) : ℂ))
            = complexMultiplicationPoint := by
    have h105 : ((Real.sqrt 105 : ℝ) : ℂ) ^ 2 = 105 := by
        rw [← ofReal_pow, Real.sq_sqrt (by norm_num)]
        norm_num
    have hd : ((30 : ℝ) : ℂ) * complexMultiplicationPoint + ((-15 : ℝ) : ℂ) ≠ 0 := by
        intro h
        have h' := congrArg Complex.im h
        simp [complexMultiplicationPoint] at h'
    rw [div_eq_iff hd]
    unfold complexMultiplicationPoint
    push_cast
    linear_combination (-(1 / 30 : ℂ)) * I ^ 2 * h105 - (7 / 2 : ℂ) * I_sq

def ComplexMultiplicationValue : Prop := levelThirtyEtaQuotientAddInv complexMultiplicationPoint = -8

lemma degreeSevenPolynomial_diagonal (h : ℂ) :
        degreeSevenPolynomial h h = -((h - 22) * (h - 4) * (h - 2) ^ 2 * (h + 2) ^ 2 * (h + 4) ^ 2
            * (h + 8) * (h ^ 2 - 8) * (h ^ 3 - 4 * h ^ 2 + 28)) := by
    simp only [degreeSevenPolynomial, degreeSevenCoefficients, List.map_cons, List.map_nil,
        List.sum_cons, List.sum_nil]
    push_cast
    ring

lemma complexMultiplicationValue_of_enclosure (hW : AtkinLehnerInvariance)
        (hΨ : ModularEquationOfDegreeSeven) (henc : ComplexMultiplicationEnclosure) :
        ComplexMultiplicationValue := by
    obtain ⟨h, hh, h1, h2⟩ := henc
    have hfix : (15 * complexMultiplicationPoint - 11) / (30 * complexMultiplicationPoint - 15)
            = complexMultiplicationPoint := by
        have e := complexMultiplicationPoint_fixed
        push_cast at e
        rw [← sub_eq_add_neg, ← sub_eq_add_neg] at e
        exact e
    have hz := degreeSevenPolynomial_fixedMatrix hW hΨ complexMultiplicationPoint_im
    rw [hfix, hh, degreeSevenPolynomial_diagonal] at hz
    have hr : (h - 22) * (h - 4) * (h - 2) ^ 2 * (h + 2) ^ 2 * (h + 4) ^ 2 * (h + 8) * (h ^ 2 - 8)
            * (h ^ 3 - 4 * h ^ 2 + 28) = 0 := by
        have h0 := neg_eq_zero.mp hz
        exact_mod_cast h0
    have n1 : h - 22 ≠ 0 := by linarith
    have n2 : h - 4 ≠ 0 := by linarith
    have n3 : (h - 2) ^ 2 ≠ 0 := pow_ne_zero 2 (by linarith)
    have n4 : (h + 2) ^ 2 ≠ 0 := pow_ne_zero 2 (by linarith)
    have n5 : (h + 4) ^ 2 ≠ 0 := pow_ne_zero 2 (by linarith)
    have n6 : h ^ 2 - 8 ≠ 0 := by nlinarith
    have n7 : h ^ 3 - 4 * h ^ 2 + 28 ≠ 0 := by
        have h3 : 0 < -h - 5 := by linarith
        have h4 : 0 < h ^ 2 := by nlinarith
        nlinarith [mul_pos h3 h4]
    have h8 : h + 8 = 0 := by
        rcases mul_eq_zero.mp hr with h' | h'
        next =>
            rcases mul_eq_zero.mp h' with h'' | h''
            next =>
                rcases mul_eq_zero.mp h'' with h3 | h3
                next =>
                    exact absurd h3 (mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero n1 n2) n3) n4)
                        n5)
                next => exact h3
            next => exact absurd h'' n6
        next => exact absurd h' n7
    rw [ComplexMultiplicationValue, hh]
    exact_mod_cast (by linarith : h = -8)



/- #### [4.2.6]  Power series: termwise differentiation inside the disc of convergence -/

lemma hasDerivAt_tsum_pow {𝕜 : Type*} [RCLike 𝕜] (c : ℕ → 𝕜) {R : ℝ}
        (hc : ∀ x : 𝕜, ‖x‖ < R → Summable fun n : ℕ => c n * x ^ n) {x : 𝕜} (hx : ‖x‖ < R) :
        Summable (fun n : ℕ => c n * (n * x ^ (n - 1)))
            ∧ HasDerivAt (fun y => ∑' n : ℕ, c n * y ^ n) (∑' n : ℕ, c n * (n * x ^ (n
                - 1))) x := by
    obtain ⟨ρ, hρ1, hρ2⟩ := exists_between hx
    obtain ⟨ρ', hρ'1, hρ'2⟩ := exists_between hρ2
    have hρ0 : 0 < ρ := (norm_nonneg x).trans_lt hρ1
    have hρ'0 : 0 < ρ' := hρ0.trans hρ'1
    have hs := hc (ρ' : 𝕜) (by rwa [RCLike.norm_ofReal, abs_of_pos hρ'0])
    obtain ⟨B, hB⟩ := isBounded_iff_forall_norm_le.mp
        (Metric.isBounded_range_of_tendsto _ hs.tendsto_atTop_zero)
    have hθ : ‖ρ / ρ'‖ < 1 := by
        rw [Real.norm_of_nonneg (by positivity), div_lt_one hρ'0]
        exact hρ'1
    have hu := (summable_pow_mul_geometric_of_norm_lt_one 1 hθ).mul_left (B / ρ)
    have hbound : ∀ (n : ℕ) (y : 𝕜), y ∈ Metric.ball (0 : 𝕜) ρ →
            ‖c n * (n * y ^ (n - 1))‖ ≤ B / ρ * ((n : ℝ) ^ 1 * (ρ / ρ') ^ n) := by
        intro n y hy
        have hy' : ‖y‖ ≤ ρ := (mem_ball_zero_iff.mp hy).le
        cases n with
        | zero => simp
        | succ m =>
            have h1 : ‖c (m + 1)‖ ≤ B / ρ' ^ (m + 1) := by
                have h2 := hB _ ⟨m + 1, rfl⟩
                rw [norm_mul, norm_pow, RCLike.norm_ofReal, abs_of_pos hρ'0] at h2
                rwa [le_div_iff₀ (by positivity)]
            have hB0 : 0 ≤ B / ρ' ^ (m + 1) := (norm_nonneg _).trans h1
            rw [Nat.add_sub_cancel, norm_mul, norm_mul, norm_pow, RCLike.norm_natCast]
            calc ‖c (m + 1)‖ * (((m + 1 : ℕ) : ℝ) * ‖y‖ ^ m)
                _ ≤ B / ρ' ^ (m + 1) * (((m + 1 : ℕ) : ℝ) * ρ ^ m) := by gcongr
                _ = B / ρ * (((m + 1 : ℕ) : ℝ) ^ 1 * (ρ / ρ') ^ (m + 1)) := by
                    rw [div_pow, pow_succ ρ m]
                    field_simp
    exact ⟨hu.of_norm_bounded fun n => hbound n x (mem_ball_zero_iff.mpr hρ1),
        hasDerivAt_tsum_of_isPreconnected (g := fun (n : ℕ) y => c n * y ^ n)
            (g' := fun (n : ℕ) y => c n * (n * y ^ (n - 1))) hu Metric.isOpen_ball
            (convex_ball (0 : 𝕜) ρ).isPreconnected
            (fun n y _ => (hasDerivAt_pow n y).const_mul (c n)) hbound
            (mem_ball_zero_iff.mpr hρ1) (hc x hx) (mem_ball_zero_iff.mpr hρ1)⟩



/- #### [4.2.7]  Jets: the second-order jet of a holomorphic function at a point -/

def HasSecondJet (f : ℂ → ℂ) (x : ℂ) (J : ℂ × ℂ × ℂ) : Prop :=
    (∀ᶠ y in 𝓝 x, DifferentiableAt ℂ f y) ∧ f x = J.1 ∧ deriv f x = J.2.1
        ∧ HasDerivAt (deriv f) J.2.2 x

lemma HasSecondJet.of_eventually_differentiableAt {f : ℂ → ℂ} {x : ℂ}
        (h : ∀ᶠ y in 𝓝 x, DifferentiableAt ℂ f y) :
        HasSecondJet f x (f x, deriv f x, deriv (deriv f) x) := by
    refine ⟨h, rfl, rfl, ?_⟩
    have hU : DifferentiableOn ℂ f (interior {y | DifferentiableAt ℂ f y}) := fun y hy =>
        (interior_subset hy : DifferentiableAt ℂ f y).differentiableWithinAt
    exact ((hU.deriv isOpen_interior).differentiableAt
        (isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr h))).hasDerivAt

lemma HasSecondJet.congr {f g : ℂ → ℂ} {x : ℂ} {J : ℂ × ℂ × ℂ} (hf : HasSecondJet f x J)
        (h : f =ᶠ[𝓝 x] g) : HasSecondJet g x J := by
    obtain ⟨h1, h2, h3, h4⟩ := hf
    have hd : deriv f =ᶠ[𝓝 x] deriv g := h.deriv
    refine ⟨?_, ?_, ?_, ?_⟩
    next =>
        filter_upwards [h1, h.eventually_nhds] with y hy hy'
        exact hy.congr_of_eventuallyEq (Filter.EventuallyEq.symm hy')
    next => rw [← h.eq_of_nhds, h2]
    next => rw [← hd.eq_of_nhds, h3]
    next => exact h4.congr_of_eventuallyEq hd.symm

lemma HasSecondJet.unique {f : ℂ → ℂ} {x : ℂ} {J J' : ℂ × ℂ × ℂ} (hf : HasSecondJet f x J)
        (hf' : HasSecondJet f x J') : J.2.2 = J'.2.2 :=
    hf.2.2.2.unique hf'.2.2.2

lemma hasSecondJet_const (c x : ℂ) : HasSecondJet (fun _ => c) x (c, 0, 0) := by
    refine ⟨Filter.Eventually.of_forall fun y => differentiableAt_const c, rfl, by simp, ?_⟩
    have h : deriv (fun _ : ℂ => c) = fun _ => 0 := by
        funext y
        simp
    rw [h]
    exact hasDerivAt_const x 0

lemma hasSecondJet_id (x : ℂ) : HasSecondJet (fun y => y) x (x, 1, 0) := by
    refine ⟨Filter.Eventually.of_forall fun y => differentiableAt_id, rfl, by simp, ?_⟩
    have h : deriv (fun y : ℂ => y) = fun _ => 1 := by
        funext y
        simp
    rw [h]
    exact hasDerivAt_const x 1

lemma HasSecondJet.add {f g : ℂ → ℂ} {x : ℂ} {J K : ℂ × ℂ × ℂ} (hf : HasSecondJet f x J)
        (hg : HasSecondJet g x K) :
        HasSecondJet (fun y => f y + g y) x (J.1 + K.1, J.2.1 + K.2.1, J.2.2 + K.2.2) := by
    obtain ⟨f1, f2, f3, f4⟩ := hf
    obtain ⟨g1, g2, g3, g4⟩ := hg
    have hd : deriv (fun y => f y + g y) =ᶠ[𝓝 x] fun y => deriv f y + deriv g y := by
        filter_upwards [f1, g1] with y hy hy'
        exact deriv_fun_add hy hy'
    refine ⟨?_, ?_, ?_, ?_⟩
    next =>
        filter_upwards [f1, g1] with y hy hy'
        exact hy.fun_add hy'
    next =>
        show f x + g x = J.1 + K.1
        rw [f2, g2]
    next => rw [hd.eq_of_nhds, f3, g3]
    next => exact (f4.add g4).congr_of_eventuallyEq hd

lemma HasSecondJet.mul {f g : ℂ → ℂ} {x : ℂ} {J K : ℂ × ℂ × ℂ} (hf : HasSecondJet f x J)
        (hg : HasSecondJet g x K) :
        HasSecondJet (fun y => f y * g y) x
            (J.1 * K.1, J.2.1 * K.1 + J.1 * K.2.1,
                J.2.2 * K.1 + 2 * J.2.1 * K.2.1 + J.1 * K.2.2) := by
    obtain ⟨f1, f2, f3, f4⟩ := hf
    obtain ⟨g1, g2, g3, g4⟩ := hg
    have hd : deriv (fun y => f y * g y) =ᶠ[𝓝 x] fun y => deriv f y * g y + f y * deriv g y := by
        filter_upwards [f1, g1] with y hy hy'
        exact deriv_fun_mul hy hy'
    have hfx : HasDerivAt f J.2.1 x := by
        rw [← f3]
        exact f1.self_of_nhds.hasDerivAt
    have hgx : HasDerivAt g K.2.1 x := by
        rw [← g3]
        exact g1.self_of_nhds.hasDerivAt
    refine ⟨?_, ?_, ?_, ?_⟩
    next =>
        filter_upwards [f1, g1] with y hy hy'
        exact hy.fun_mul hy'
    next =>
        show f x * g x = J.1 * K.1
        rw [f2, g2]
    next => rw [hd.eq_of_nhds, f2, f3, g2, g3]
    next =>
        refine ((f4.mul hgx).add (hfx.mul g4)).congr_of_eventuallyEq hd |>.congr_deriv ?_
        rw [f2, f3, g2, g3]
        ring

lemma HasSecondJet.inv {f : ℂ → ℂ} {x : ℂ} {J : ℂ × ℂ × ℂ} (hf : HasSecondJet f x J)
        (h0 : J.1 ≠ 0) :
        HasSecondJet (fun y => (f y)⁻¹) x
            (J.1⁻¹, -J.2.1 / J.1 ^ 2, -J.2.2 / J.1 ^ 2 + 2 * J.2.1 ^ 2 / J.1 ^ 3) := by
    obtain ⟨f1, f2, f3, f4⟩ := hf
    have hfx : HasDerivAt f J.2.1 x := by
        rw [← f3]
        exact f1.self_of_nhds.hasDerivAt
    have hne : ∀ᶠ y in 𝓝 x, f y ≠ 0 := hfx.continuousAt.eventually_ne (by rwa [f2])
    have hd : deriv (fun y => (f y)⁻¹) =ᶠ[𝓝 x] fun y => -deriv f y / f y ^ 2 := by
        filter_upwards [f1, hne] with y hy hy'
        exact (hy.hasDerivAt.fun_inv hy').deriv
    refine ⟨?_, ?_, ?_, ?_⟩
    next =>
        filter_upwards [f1, hne] with y hy hy'
        exact hy.fun_inv hy'
    next =>
        show (f x)⁻¹ = J.1⁻¹
        rw [f2]
    next => rw [hd.eq_of_nhds, f2, f3]
    next =>
        have h2 : f x ^ 2 ≠ 0 := by
            rw [f2]
            exact pow_ne_zero 2 h0
        have key : HasDerivAt (fun y => -deriv f y / f y ^ 2)
                ((-J.2.2 * f x ^ 2 - -deriv f x * ((2 : ℕ) * f x ^ (2 - 1) * J.2.1))
                    / (f x ^ 2) ^ 2) x :=
            f4.neg.div (hfx.pow 2) h2
        refine (key.congr_of_eventuallyEq hd).congr_deriv ?_
        rw [f2, f3]
        norm_num
        field_simp

lemma HasSecondJet.pow {f : ℂ → ℂ} {x : ℂ} {J : ℂ × ℂ × ℂ} (hf : HasSecondJet f x J) (n : ℕ) :
        HasSecondJet (fun y => f y ^ n) x
            (J.1 ^ n, n * J.1 ^ (n - 1) * J.2.1,
                n * J.1 ^ (n - 1) * J.2.2 + n * (n - 1) * J.1 ^ (n - 2) * J.2.1 ^ 2) := by
    induction n with
    | zero => simpa using hasSecondJet_const 1 x
    | succ n ih =>
        have h := ih.mul hf
        have e : (fun y => f y ^ n * f y) = fun y => f y ^ (n + 1) := by
            funext y
            rw [pow_succ]
        have k1 : (n : ℂ) * J.1 ^ (n - 1) * J.1 = n * J.1 ^ n := by
            cases n with
            | zero => simp
            | succ m =>
                rw [Nat.add_sub_cancel, pow_succ J.1 m]
                ring
        have k2 : (n : ℂ) * (n - 1) * J.1 ^ (n - 2) * J.1 = n * (n - 1) * J.1 ^ (n - 1) := by
            rcases n with _ | _ | m
            next => simp
            next => simp
            next =>
                rw [show m + 1 + 1 - 2 = m by omega, show m + 1 + 1 - 1 = m + 1 by omega,
                    pow_succ J.1 m]
                ring
        rw [e] at h
        convert h using 1
        simp only [Nat.add_sub_cancel, show n + 1 - 2 = n - 1 by omega, Nat.cast_add, Nat.cast_one,
            Prod.mk.injEq]
        refine ⟨by rw [pow_succ], ?_, ?_⟩
        next => linear_combination (-J.2.1) * k1
        next => linear_combination (-J.2.2) * k1 - J.2.1 ^ 2 * k2

def monomialSecondCoefficient (JH JK : ℂ × ℂ × ℂ) (a b : ℕ) : ℂ :=
    (a * JH.1 ^ (a - 1) * JH.2.2 + a * (a - 1) * JH.1 ^ (a - 2) * JH.2.1 ^ 2) * JK.1 ^ b
        + 2 * (a * JH.1 ^ (a - 1) * JH.2.1) * (b * JK.1 ^ (b - 1) * JK.2.1)
        + JH.1 ^ a * (b * JK.1 ^ (b - 1) * JK.2.2 + b * (b - 1) * JK.1 ^ (b - 2) * JK.2.1 ^ 2)

lemma hasSecondJet_polynomial {H K : ℂ → ℂ} {x : ℂ} {JH JK : ℂ × ℂ × ℂ}
        (hH : HasSecondJet H x JH) (hK : HasSecondJet K x JK) (l : List (ℤ × ℕ × ℕ)) :
        ∃ J : ℂ × ℂ × ℂ,
            HasSecondJet (fun y => (l.map fun μ => (μ.1 : ℂ) * H y ^ μ.2.1 * K y ^ μ.2.2).sum) x J
                ∧ J.2.2 = (l.map fun μ => (μ.1 : ℂ)
                    * monomialSecondCoefficient JH JK μ.2.1 μ.2.2).sum := by
    induction l with
    | nil => exact ⟨_, hasSecondJet_const 0 x, by simp⟩
    | cons μ l ih =>
        obtain ⟨J, hJ, hJ2⟩ := ih
        refine ⟨_, (((hasSecondJet_const (μ.1 : ℂ) x).mul (hH.pow μ.2.1)).mul
            (hK.pow μ.2.2)).add hJ, ?_⟩
        simp only [List.map_cons, List.sum_cons, monomialSecondCoefficient, hJ2]
        ring



/- #### [4.2.8]  Branch of the modular equation: φ(X0) = X0, φ′(X0) = −1 imply φ″(X0) = −80/63 -/

lemma deriv_deriv_branch {φ : ℂ → ℂ} (hφ : ∀ᶠ y in 𝓝 (-1 / 10 : ℂ), DifferentiableAt ℂ φ y)
        (h0 : φ (-1 / 10) = -1 / 10) (h1 : deriv φ (-1 / 10) = -1)
        (hΨ : ∀ᶠ y in 𝓝 (-1 / 10 : ℂ), degreeSevenPolynomial (1 / y + 2) (1 / φ y + 2) = 0) :
        deriv (deriv φ) (-1 / 10) = -80 / 63 := by
    have jφ := HasSecondJet.of_eventually_differentiableAt hφ
    rw [h0, h1] at jφ
    have jH : HasSecondJet (fun y : ℂ => 1 / y + 2) (-1 / 10) (-8, -100, -2000) := by
        have h := ((hasSecondJet_id (-1 / 10 : ℂ)).inv (by norm_num)).add
            (hasSecondJet_const 2 (-1 / 10))
        simp only [← one_div] at h
        convert h using 1
        norm_num
    have jK : HasSecondJet (fun y : ℂ => 1 / φ y + 2) (-1 / 10)
            (-8, 100, -100 * deriv (deriv φ) (-1 / 10) - 2000) := by
        have h := (jφ.inv (by norm_num)).add (hasSecondJet_const 2 (-1 / 10))
        simp only [← one_div] at h
        convert h using 1
        norm_num
        ring
    obtain ⟨J, hJ, hJ2⟩ := hasSecondJet_polynomial jH jK degreeSevenCoefficients
    have hz : HasSecondJet (fun y : ℂ => degreeSevenPolynomial (1 / y + 2) (1 / φ y + 2))
            (-1 / 10) (0, 0, 0) :=
        (hasSecondJet_const 0 (-1 / 10)).congr (hΨ.mono fun y hy => hy.symm)
    have h := (hJ.unique hz).symm.trans hJ2
    generalize deriv (deriv φ) (-1 / 10) = P at h ⊢
    simp only [degreeSevenCoefficients, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
        monomialSecondCoefficient] at h
    norm_num at h
    linear_combination (1 / 42964992000000 : ℂ) * h



/- #### [4.2.9]  Holomorphy: X(q) = w/(1 − w)² is holomorphic where |q| < 1 and |w| < 1 -/

lemma eulerFunctionTprod_ne_zero {x : ℂ} (hx : ‖x‖ < 1) : eulerFunctionTprod x ≠ 0 := by
    have h := tprod_one_add_ne_zero_of_summable (f := fun n : ℕ => -x ^ (n + 1)) (fun n h0 => ?_) ?_
    next => simpa [eulerFunctionTprod, sub_eq_add_neg] using h
    next =>
        have h1 : x ^ (n + 1) = 1 := by linear_combination -h0
        have h2 := congrArg norm h1
        rw [norm_pow, norm_one] at h2
        exact (pow_lt_one₀ (norm_nonneg x) hx (Nat.succ_ne_zero n)).ne h2
    next =>
        simpa [norm_pow] using
            (summable_nat_add_iff 1).mpr (summable_geometric_of_lt_one (norm_nonneg x) hx)

lemma differentiableAt_eulerFunctionTprod {x : ℂ} (hx : ‖x‖ < 1) : DifferentiableAt ℂ eulerFunctionTprod x :=
    differentiableOn_tprod_one_sub_pow.differentiableAt
        (Metric.isOpen_ball.mem_nhds (mem_ball_zero_iff.mpr hx))

lemma differentiableAt_eulerFunctionTprod_pow {q : ℂ} (hq : ‖q‖ < 1) {δ : ℕ} (hδ : δ ≠ 0) :
        DifferentiableAt ℂ (fun q => eulerFunctionTprod (q ^ δ)) q :=
    (differentiableAt_eulerFunctionTprod (x := q ^ δ) (by
        rw [norm_pow]
        exact pow_lt_one₀ (norm_nonneg q) hq hδ)).comp q (differentiableAt_pow δ)

lemma eulerFunctionTprod_pow_ne_zero {q : ℂ} (hq : ‖q‖ < 1) {δ : ℕ} (hδ : δ ≠ 0) :
        eulerFunctionTprod (q ^ δ) ≠ 0 :=
    eulerFunctionTprod_ne_zero (by
        rw [norm_pow]
        exact pow_lt_one₀ (norm_nonneg q) hq hδ)

lemma differentiableAt_levelThirtyEtaQuotientNome {q : ℂ} (hq : ‖q‖ < 1) :
        DifferentiableAt ℂ levelThirtyEtaQuotientNome q := by
    have h1 := differentiableAt_eulerFunctionTprod hq
    have hP : ∀ {δ : ℕ}, δ ≠ 0 → DifferentiableAt ℂ (fun q => eulerFunctionTprod (q ^ δ)) q :=
        fun hδ => differentiableAt_eulerFunctionTprod_pow hq hδ
    have hne : ∀ {δ : ℕ}, δ ≠ 0 → eulerFunctionTprod (q ^ δ) ≠ 0 :=
        fun hδ => eulerFunctionTprod_pow_ne_zero hq hδ
    exact (differentiableAt_id.mul (((h1.mul (hP (by norm_num))).mul (hP (by norm_num))).mul
        (hP (by norm_num)))).div ((((hP (by norm_num)).mul (hP (by norm_num))).mul
        (hP (by norm_num))).mul (hP (by norm_num)))
        (mul_ne_zero (mul_ne_zero (mul_ne_zero (hne (by norm_num)) (hne (by norm_num)))
            (hne (by norm_num))) (hne (by norm_num)))

lemma levelThirtyEtaQuotientNome_ne_zero {q : ℂ} (hq : ‖q‖ < 1) (h0 : q ≠ 0) :
        levelThirtyEtaQuotientNome q ≠ 0 := by
    have hne : ∀ {δ : ℕ}, δ ≠ 0 → eulerFunctionTprod (q ^ δ) ≠ 0 :=
        fun hδ => eulerFunctionTprod_pow_ne_zero hq hδ
    have h1 : eulerFunctionTprod q ≠ 0 := eulerFunctionTprod_ne_zero hq
    exact div_ne_zero (mul_ne_zero h0 (mul_ne_zero (mul_ne_zero (mul_ne_zero h1 (hne (by norm_num)))
        (hne (by norm_num))) (hne (by norm_num))))
        (mul_ne_zero (mul_ne_zero (mul_ne_zero (hne (by norm_num)) (hne (by norm_num)))
            (hne (by norm_num))) (hne (by norm_num)))

lemma one_sub_ne_zero_of_norm_lt_one {w : ℂ} (hw : ‖w‖ < 1) : 1 - w ≠ 0 := by
    intro h
    have h1 : w = 1 := by linear_combination -h
    rw [h1, norm_one] at hw
    exact lt_irrefl 1 hw

lemma differentiableAt_levelThirtyHauptmodulNome {q : ℂ} (hq : ‖q‖ < 1)
        (hw : ‖levelThirtyEtaQuotientNome q‖ < 1) :
        DifferentiableAt ℂ levelThirtyHauptmodulNome q :=
    (differentiableAt_levelThirtyEtaQuotientNome hq).div
        (((differentiableAt_const 1).sub (differentiableAt_levelThirtyEtaQuotientNome hq)).pow 2)
        (pow_ne_zero 2 (one_sub_ne_zero_of_norm_lt_one hw))

lemma levelThirtyEtaQuotientAddInv_eq_nome {τ : ℂ} (hw : ‖levelThirtyEtaQuotientNome (cexp (2 * π * I
    * τ))‖ < 1)
        (hq : ‖cexp (2 * π * I * τ)‖ < 1) :
        levelThirtyEtaQuotientAddInv τ = 1 / levelThirtyHauptmodulNome (cexp (2 * π * I * τ)) + 2 := by
    have h0 := levelThirtyEtaQuotientNome_ne_zero hq (Complex.exp_ne_zero _)
    have h1 := one_sub_ne_zero_of_norm_lt_one hw
    rw [levelThirtyEtaQuotientAddInv, levelThirtyEtaQuotient_eq_nome, levelThirtyHauptmodulNome]
    field_simp
    ring



/- #### [4.2.10]  Square root: the square root of G(X) with value 1 at X = 0, for |X| < 1/5 -/

lemma cpow_half_sq (z : ℂ) : (z ^ (1 / 2 : ℂ)) ^ 2 = z := by
    rw [one_div]
    exact cpow_ofNat_inv_pow z 2

lemma one_add_mem_slitPlane {z : ℂ} (hz : ‖z‖ < 1) : 1 + z ∈ slitPlane := by
    refine Or.inl ?_
    have h := Complex.abs_re_le_norm z
    rw [abs_le] at h
    simp only [add_re, one_re]
    linarith [h.1]

lemma levelThirtyRoot_sq (X : ℂ) : levelThirtyRoot X ^ 2 = levelThirtyPolynomial X := by
    rw [levelThirtyRoot, levelThirtyPolynomial, mul_pow, mul_pow, mul_pow, cpow_half_sq,
        cpow_half_sq, cpow_half_sq, cpow_half_sq]

lemma levelThirtyPolynomial_ne_zero {X : ℂ} (hX : ‖X‖ < 1 / 5) : levelThirtyPolynomial X ≠ 0 := by
    have h1 : (1 : ℂ) + X ≠ 0 := slitPlane_ne_zero (one_add_mem_slitPlane (by linarith))
    have h2 : (1 : ℂ) + 5 * X ≠ 0 := slitPlane_ne_zero (one_add_mem_slitPlane (by
        rw [norm_mul]
        norm_num
        linarith))
    have h3 : (1 : ℂ) - 4 * X ≠ 0 := by
        rw [sub_eq_add_neg]
        exact slitPlane_ne_zero (one_add_mem_slitPlane (by
            rw [norm_neg, norm_mul]
            norm_num
            linarith))
    have h4 : (1 : ℂ) + 4 * X ≠ 0 := slitPlane_ne_zero (one_add_mem_slitPlane (by
        rw [norm_mul]
        norm_num
        linarith))
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero h1 h2) h3) h4

lemma differentiableAt_levelThirtyRoot {X : ℂ} (hX : ‖X‖ < 1 / 5) :
        DifferentiableAt ℂ levelThirtyRoot X := by
    have h1 : (1 : ℂ) + X ∈ slitPlane := one_add_mem_slitPlane (by linarith)
    have h2 : (1 : ℂ) + 5 * X ∈ slitPlane := one_add_mem_slitPlane (by
        rw [norm_mul]
        norm_num
        linarith)
    have h3 : (1 : ℂ) - 4 * X ∈ slitPlane := by
        rw [sub_eq_add_neg]
        exact one_add_mem_slitPlane (by
            rw [norm_neg, norm_mul]
            norm_num
            linarith)
    have h4 : (1 : ℂ) + 4 * X ∈ slitPlane := one_add_mem_slitPlane (by
        rw [norm_mul]
        norm_num
        linarith)
    exact (((DifferentiableAt.cpow (by fun_prop) (differentiableAt_const _) h1).mul
        (DifferentiableAt.cpow (by fun_prop) (differentiableAt_const _) h2)).mul
        (DifferentiableAt.cpow (by fun_prop) (differentiableAt_const _) h3)).mul
        (DifferentiableAt.cpow (by fun_prop) (differentiableAt_const _) h4)

lemma levelThirtyRoot_pos : 0 < levelThirtyRoot (-1 / 10) := by
    have e : ∀ r : ℝ, 0 < r → (r : ℂ) ^ (1 / 2 : ℂ) = ((r ^ (1 / 2 : ℝ) : ℝ) : ℂ) := by
        intro r hr
        rw [Complex.ofReal_cpow hr.le]
        norm_num
    rw [levelThirtyRoot, show (1 : ℂ) + -1 / 10 = ((9 / 10 : ℝ) : ℂ) by norm_num,
        show (1 : ℂ) + 5 * (-1 / 10) = ((1 / 2 : ℝ) : ℂ) by norm_num,
        show (1 : ℂ) - 4 * (-1 / 10) = ((7 / 5 : ℝ) : ℂ) by norm_num,
        show (1 : ℂ) + 4 * (-1 / 10) = ((3 / 5 : ℝ) : ℂ) by norm_num,
        e _ (by norm_num), e _ (by norm_num), e _ (by norm_num), e _ (by norm_num),
        ← ofReal_mul, ← ofReal_mul, ← ofReal_mul]
    exact Complex.zero_lt_real.mpr (by positivity)



/- #### [4.2.11]  Proposition 4.10: ∑ T30(n) (21n + 4) (−1/10)^n = 50/π, under five hypotheses -/

set_option maxHeartbeats 3200000 in
lemma levelThirtyFunction_formula (hconv : LevelThirtyConvergence) (hpar : ModularParametrization)
        (hW : AtkinLehnerInvariance) (hΨ : ModularEquationOfDegreeSeven)
        (hcm : ComplexMultiplicationValue) :
        (-1 / 10 : ℂ) * deriv levelThirtyFunction (-1 / 10) + 4 / 21 * levelThirtyFunction (-1 / 10)
            = 50 / (21 * π) := by
    obtain ⟨r, hq0, hr⟩ := hpar
    have hτ0 := complexMultiplicationPoint_im
    have hX0 : levelThirtyHauptmodulNome complexMultiplicationNome = -1 / 10 := by
        have h := levelThirtyHauptmodul_of_trace hcm
        rwa [levelThirtyHauptmodul, levelThirtyEtaQuotient_eq_nome] at h
    have hΩ1 : Metric.ball (0 : ℂ) r ⊆ Metric.ball 0 1 := fun q hq =>
        mem_ball_zero_iff.mpr (hr q (mem_ball_zero_iff.mp hq)).1
    have hq0Ω : complexMultiplicationNome ∈ Metric.ball (0 : ℂ) r := mem_ball_zero_iff.mpr hq0
    have hXd : DifferentiableOn ℂ levelThirtyHauptmodulNome (Metric.ball (0 : ℂ) r) := fun q hq =>
        (differentiableAt_levelThirtyHauptmodulNome (hr q (mem_ball_zero_iff.mp hq)).1
            (hr q (mem_ball_zero_iff.mp hq)).2.1).differentiableWithinAt
    have hFd : DifferentiableOn ℂ levelThirtyFunction (Metric.ball (0 : ℂ) (1 / 5)) := fun X hX =>
        (hasDerivAt_tsum_pow _ hconv (mem_ball_zero_iff.mp hX)).2.differentiableAt.differentiableWithinAt
    have hsd : DifferentiableOn ℂ (fun q => levelThirtyRoot (levelThirtyHauptmodulNome q))
            (Metric.ball (0 : ℂ) r) := fun q hq =>
        ((differentiableAt_levelThirtyRoot (hr q (mem_ball_zero_iff.mp hq)).2.2.1).comp q
            (hXd.differentiableAt (Metric.isOpen_ball.mem_nhds hq))).differentiableWithinAt
    have hs2 : ∀ q ∈ Metric.ball (0 : ℂ) r, levelThirtyRoot (levelThirtyHauptmodulNome q) ^ 2
            = levelThirtyPolynomial (levelThirtyHauptmodulNome q) := fun q _ => levelThirtyRoot_sq _
    have hs0 : ∀ q ∈ Metric.ball (0 : ℂ) r, levelThirtyRoot (levelThirtyHauptmodulNome q) ≠ 0 := by
        intro q hq h0
        have h1 := hs2 q hq
        rw [h0] at h1
        exact levelThirtyPolynomial_ne_zero (hr q (mem_ball_zero_iff.mp hq)).2.2.1 (by
            rw [← h1]
            norm_num)
    have hG : levelThirtyPolynomial (-1 / 10) = ((189 / 500 : ℝ) : ℂ) := by
        rw [levelThirtyPolynomial]
        push_cast
        norm_num
    have hrel := (hr _ hq0).2.2.2.2
    have hF0 := (hr _ hq0).2.2.2.1
    rw [hX0] at hrel hF0
    have hroot0 : levelThirtyRoot (-1 / 10) ≠ 0 := levelThirtyRoot_pos.ne'
    have hq0ne : complexMultiplicationNome ≠ 0 := Complex.exp_ne_zero _
    have hdX : deriv levelThirtyHauptmodulNome complexMultiplicationNome ≠ 0 := by
        intro h0
        rw [h0, mul_zero] at hrel
        exact mul_ne_zero (mul_ne_zero (by norm_num) hroot0) hF0 hrel.symm
    set e : ℂ → ℂ := fun τ => cexp (2 * π * I * τ) with he_def
    have he : ∀ τ, HasDerivAt e (2 * π * I * e τ) τ := by
        intro τ
        have h := ((hasDerivAt_id τ).const_mul (2 * π * I : ℂ)).cexp
        simp only [id, mul_one] at h
        exact h.congr_deriv (by
            simp only [he_def]
            ring)
    have he_cont : Continuous e := continuous_iff_continuousAt.mpr fun τ => (he τ).continuousAt
    set V : Set ℂ := e ⁻¹' Metric.ball (0 : ℂ) r with hV_def
    have hVo : IsOpen V := Metric.isOpen_ball.preimage he_cont
    have hτV : complexMultiplicationPoint ∈ V := hq0Ω
    set x : ℂ → ℂ := fun τ => levelThirtyHauptmodulNome (e τ) with hx_def
    have hxd : DifferentiableOn ℂ x V := fun τ hτ =>
        ((hXd.differentiableAt (Metric.isOpen_ball.mem_nhds hτ)).comp τ
            (he τ).differentiableAt).differentiableWithinAt
    have hx0 : x complexMultiplicationPoint = -1 / 10 := hX0
    have hes : e complexMultiplicationPoint = complexMultiplicationNome := rfl
    have hx' : HasDerivAt x (deriv levelThirtyHauptmodulNome complexMultiplicationNome
            * (2 * π * I * complexMultiplicationNome)) complexMultiplicationPoint := by
        have h : HasDerivAt x (deriv levelThirtyHauptmodulNome (e complexMultiplicationPoint)
                * (2 * π * I * e complexMultiplicationPoint)) complexMultiplicationPoint :=
            (hXd.differentiableAt (Metric.isOpen_ball.mem_nhds hτV)).hasDerivAt.comp
                complexMultiplicationPoint (he complexMultiplicationPoint)
        rwa [hes] at h
    have hx'ne : deriv levelThirtyHauptmodulNome complexMultiplicationNome
            * (2 * π * I * complexMultiplicationNome) ≠ 0 :=
        mul_ne_zero hdX (mul_ne_zero (by simp [Real.pi_ne_zero]) hq0ne)
    have hcd : ContDiffAt ℂ 1 x complexMultiplicationPoint :=
        (hxd.contDiffOn hVo).contDiffAt (hVo.mem_nhds hτV)
    have hfd : HasFDerivAt x ((ContinuousLinearEquiv.unitsEquivAut ℂ (Units.mk0 _ hx'ne) :
            ℂ ≃L[ℂ] ℂ) : ℂ →L[ℂ] ℂ) complexMultiplicationPoint := by
        have h := hx'.hasFDerivAt
        convert h using 1
        refine ContinuousLinearMap.ext_ring ?_
        simp
    set ψ : ℂ → ℂ := hcd.localInverse hfd one_ne_zero with hψ_def
    have hψ0 : ψ (-1 / 10) = complexMultiplicationPoint := by
        have h := hcd.localInverse_apply_image hfd one_ne_zero
        rwa [hx0] at h
    have hψcd : ContDiffAt ℂ 1 ψ (-1 / 10) := by
        have h := hcd.to_localInverse hfd one_ne_zero
        rwa [hx0] at h
    have hleft : ∀ᶠ τ in 𝓝 complexMultiplicationPoint, ψ (x τ) = τ :=
        (hcd.hasStrictFDerivAt hfd one_ne_zero).eventually_left_inverse
    have hright : ∀ᶠ y in 𝓝 (-1 / 10 : ℂ), x (ψ y) = y := by
        have h := (hcd.hasStrictFDerivAt hfd one_ne_zero).eventually_right_inverse
        rwa [hx0] at h
    have hψt : Tendsto ψ (𝓝 (-1 / 10)) (𝓝 complexMultiplicationPoint) := by
        have h := hψcd.continuousAt.tendsto
        rwa [hψ0] at h
    have hψdiff : ∀ᶠ y in 𝓝 (-1 / 10 : ℂ), DifferentiableAt ℂ ψ y :=
        (hψcd.eventually (by simp)).mono fun y hy => hy.differentiableAt one_ne_zero
    set mob : ℂ → ℂ := fun τ => (((15 : ℝ) : ℂ) * τ + ((-11 : ℝ) : ℂ))
        / (((30 : ℝ) : ℂ) * τ + ((-15 : ℝ) : ℂ)) with hmob_def
    have hmob0 : mob complexMultiplicationPoint = complexMultiplicationPoint :=
        complexMultiplicationPoint_fixed
    have hden0 : ((30 : ℝ) : ℂ) * complexMultiplicationPoint + ((-15 : ℝ) : ℂ) ≠ 0 := by
        intro h
        have h' := congrArg Complex.im h
        simp [complexMultiplicationPoint] at h'
    have hmobd : ∀ τ : ℂ, ((30 : ℝ) : ℂ) * τ + ((-15 : ℝ) : ℂ) ≠ 0 → DifferentiableAt ℂ mob τ :=
        fun τ hτ => DifferentiableAt.div (by fun_prop) (by fun_prop) hτ
    have hmobt : Tendsto mob (𝓝 complexMultiplicationPoint) (𝓝 complexMultiplicationPoint) := by
        have h := (hmobd _ hden0).continuousAt.tendsto
        rwa [hmob0] at h
    have ev_den : ∀ᶠ τ in 𝓝 complexMultiplicationPoint, ((30 : ℝ) : ℂ) * τ + ((-15 : ℝ) : ℂ) ≠ 0 :=
        (show ContinuousAt (fun τ : ℂ => ((30 : ℝ) : ℂ) * τ + ((-15 : ℝ) : ℂ))
            complexMultiplicationPoint by fun_prop).eventually_ne hden0
    have ev_V : ∀ᶠ τ in 𝓝 complexMultiplicationPoint, τ ∈ V := hVo.mem_nhds hτV
    have ev_im : ∀ᶠ τ in 𝓝 complexMultiplicationPoint, 0 < τ.im :=
        (isOpen_lt continuous_const Complex.continuous_im).mem_nhds hτ0
    set φ : ℂ → ℂ := fun y => x (mob (ψ y)) with hφ_def
    have hφdiff : ∀ᶠ y in 𝓝 (-1 / 10 : ℂ), DifferentiableAt ℂ φ y := by
        filter_upwards [hψdiff, hψt.eventually ev_den, hψt.eventually (hmobt.eventually ev_V)]
            with y h1 h2 h3
        exact ((hxd.differentiableAt (hVo.mem_nhds h3)).comp (ψ y) (hmobd _ h2)).comp y h1
    have hφ0 : φ (-1 / 10) = -1 / 10 := by
        show x (mob (ψ (-1 / 10))) = -1 / 10
        rw [hψ0, hmob0, hx0]
    have H1 : ∀ᶠ τ in 𝓝 complexMultiplicationPoint,
            levelThirtyHauptmodulNome (cexp (2 * π * I * ((((15 : ℝ) : ℂ) * τ + ((-11 : ℝ) : ℂ))
                / (((30 : ℝ) : ℂ) * τ + ((-15 : ℝ) : ℂ)))))
            = φ (levelThirtyHauptmodulNome (cexp (2 * π * I * τ))) := by
        filter_upwards [hleft] with τ h
        show x (mob τ) = x (mob (ψ (x τ)))
        rw [h]
    have hΨφ : ∀ᶠ y in 𝓝 (-1 / 10 : ℂ), degreeSevenPolynomial (1 / y + 2) (1 / φ y + 2) = 0 := by
        filter_upwards [hright, hψt.eventually ev_V, hψt.eventually ev_im,
            hψt.eventually (hmobt.eventually ev_V)] with y h1 h2 h3 h4
        have hc := degreeSevenPolynomial_fixedMatrix hW hΨ h3
        have hw2 := hr _ (mem_ball_zero_iff.mp h2)
        have hw4 := hr _ (mem_ball_zero_iff.mp h4)
        have e1 : levelThirtyEtaQuotientAddInv (ψ y) = 1 / y + 2 := by
            rw [levelThirtyEtaQuotientAddInv_eq_nome hw2.2.1 hw2.1]
            exact congrArg (fun t => 1 / t + 2) h1
        have e2 : (15 * ψ y - 11) / (30 * ψ y - 15) = mob (ψ y) := by
            simp only [hmob_def]
            push_cast
            ring
        have e3 : levelThirtyEtaQuotientAddInv (mob (ψ y)) = 1 / φ y + 2 :=
            levelThirtyEtaQuotientAddInv_eq_nome hw4.2.1 hw4.1
        rw [e1, e2, e3] at hc
        exact hc
    obtain ⟨hj, hφ1, hmain⟩ := oneOverPiFormula_at_fixedPoint 15 (-11) 30 (-15) (by norm_num) 105
        (by norm_num) (by norm_num) (by norm_num) complexMultiplicationPoint hτ0
        complexMultiplicationPoint_fixed complexMultiplicationNome rfl (Metric.ball (0 : ℂ) r)
        Metric.isOpen_ball hΩ1 hq0Ω levelThirtyHauptmodulNome hXd (-1 / 10) hX0.symm
        levelThirtyPolynomial
        ⟨Set.univ, isOpen_univ, Set.subset_univ _, by
            unfold levelThirtyPolynomial
            fun_prop⟩
        levelThirtyFunction
        ⟨Metric.ball 0 (1 / 5), Metric.isOpen_ball, by
            rw [mem_ball_zero_iff]
            norm_num, hFd⟩
        φ ⟨interior {y | DifferentiableAt ℂ φ y}, isOpen_interior,
            mem_interior_iff_mem_nhds.mpr hφdiff,
            fun y hy => (interior_subset hy : DifferentiableAt ℂ φ y).differentiableWithinAt⟩
        hφ0 H1 (fun q => levelThirtyRoot (levelThirtyHauptmodulNome q)) hsd hs0 hs2
        (fun q => q * deriv levelThirtyHauptmodulNome q
            / (levelThirtyHauptmodulNome q * levelThirtyRoot (levelThirtyHauptmodulNome q)))
        (fun _ => rfl)
        (by
            have hcont : ContinuousAt levelThirtyHauptmodulNome complexMultiplicationNome :=
                (hXd.differentiableAt (Metric.isOpen_ball.mem_nhds hq0Ω)).continuousAt
            filter_upwards [Metric.isOpen_ball.mem_nhds hq0Ω,
                hcont.eventually_ne (show levelThirtyHauptmodulNome complexMultiplicationNome ≠ 0 by
                    rw [hX0]
                    norm_num)] with q hq hne
            show q * deriv levelThirtyHauptmodulNome q
                / (levelThirtyHauptmodulNome q * levelThirtyRoot (levelThirtyHauptmodulNome q))
                = levelThirtyFunction (levelThirtyHauptmodulNome q)
            rw [(hr q (mem_ball_zero_iff.mp hq)).2.2.2.2,
                mul_div_cancel_left₀ _ (mul_ne_zero hne (hs0 q hq))])
        (by norm_num)
        (by
            rw [hG]
            exact Complex.zero_lt_real.mpr (by norm_num))
        (by
            rw [hX0]
            exact levelThirtyRoot_pos)
        (by
            show complexMultiplicationNome
                * deriv levelThirtyHauptmodulNome complexMultiplicationNome
                / (levelThirtyHauptmodulNome complexMultiplicationNome
                    * levelThirtyRoot (levelThirtyHauptmodulNome complexMultiplicationNome)) ≠ 0
            rw [hrel, hX0, mul_div_cancel_left₀ _ (mul_ne_zero (by norm_num) hroot0)]
            exact hF0)
    have hφ2 := deriv_deriv_branch hφdiff hφ0 hφ1 hΨφ
    have hdG : deriv levelThirtyPolynomial (-1 / 10) = 141 / 25 := by
        show deriv (fun X : ℂ => (1 + X) * (1 + 5 * X) * (1 - 4 * X) * (1 + 4 * X)) (-1 / 10)
            = 141 / 25
        simp (disch := fun_prop) [deriv_fun_mul, deriv_fun_add, deriv_fun_sub]
        norm_num
    have hsqrt : Real.sqrt (105 * (189 / 500)) = 63 / 10 := by
        rw [show (105 : ℝ) * (189 / 500) = (63 / 10) ^ 2 by norm_num,
            Real.sqrt_sq (by norm_num)]
    rw [hφ2, hdG, hG, ofReal_re, hsqrt] at hmain
    have hπ : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    push_cast at hmain
    rw [← sub_eq_zero] at hmain ⊢
    rw [← hmain]
    field_simp
    ring

lemma hasSum_series_of_derivative {𝕜 : Type*} [RCLike 𝕜] (c : ℕ → 𝕜) {R : ℝ}
        (hc : ∀ x : 𝕜, ‖x‖ < R → Summable fun n : ℕ => c n * x ^ n) {x : 𝕜} (hx : ‖x‖ < R) :
        HasSum (fun n : ℕ => c n * (21 * n + 4) * x ^ n)
            (21 * (x * deriv (fun y => ∑' n : ℕ, c n * y ^ n) x) + 4 * ∑' n : ℕ, c n * x ^ n) := by
    obtain ⟨hs1, hd⟩ := hasDerivAt_tsum_pow c hc hx
    rw [hd.deriv]
    convert ((hs1.hasSum.mul_left x).mul_left 21).add ((hc x hx).hasSum.mul_left 4) using 1
    funext n
    cases n with
    | zero => simp [mul_comm]
    | succ m =>
        rw [Nat.add_sub_cancel, pow_succ]
        ring

theorem hasSum_levelThirty_series (hconv : LevelThirtyConvergence) (hpar : ModularParametrization)
        (hW : AtkinLehnerInvariance) (hΨ : ModularEquationOfDegreeSeven)
        (hcm : ComplexMultiplicationValue) :
        HasSum (fun n : ℕ => (levelThirtyCoefficient n : ℝ) * (21 * n + 4) * (-1 / 10) ^ n)
            (50 / π) := by
    have h := levelThirtyFunction_formula hconv hpar hW hΨ hcm
    have hs := hasSum_series_of_derivative (fun n => (levelThirtyCoefficient n : ℂ)) hconv
        (x := -1 / 10) (by norm_num)
    have hπ : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    have hval : 21 * ((-1 / 10 : ℂ) * deriv levelThirtyFunction (-1 / 10))
            + 4 * levelThirtyFunction (-1 / 10) = ((50 / π : ℝ) : ℂ) := by
        push_cast
        rw [eq_div_iff hπ]
        have h' : ((-1 / 10 : ℂ) * deriv levelThirtyFunction (-1 / 10)
                + 4 / 21 * levelThirtyFunction (-1 / 10)) * (21 * π) = 50 := by
            rw [h]
            field_simp
        linear_combination h'
    rw [show (fun y => ∑' n : ℕ, (levelThirtyCoefficient n : ℂ) * y ^ n)
        = levelThirtyFunction from rfl,
        show ∑' n : ℕ, (levelThirtyCoefficient n : ℂ) * (-1 / 10 : ℂ) ^ n
            = levelThirtyFunction (-1 / 10) from rfl, hval] at hs
    refine Complex.hasSum_ofReal.mp ?_
    convert hs using 1
    funext n
    push_cast
    ring



/- #### [4.2.12]  Lemma 2.6: R1 = (1/10) ∑ T30(n) (21n + 4) (−1/10)^n, given Proposition 2.5 -/

lemma hasSum_tangentialCombination_levelThirty (hconv : LevelThirtyConvergence)
        (hcurve : CurveRestriction) :
        HasSum (fun n : ℕ => (levelThirtyCoefficient n : ℝ) * (21 * n + 4) * (-1 / 10) ^ n)
            (10 * tangentialCombination) := by
    have hconvR : ∀ x : ℝ, ‖x‖ < 1 / 5 →
            Summable fun n : ℕ => (levelThirtyCoefficient n : ℝ) * x ^ n := by
        intro x hx
        have h := hconv (x : ℂ) (by rwa [Complex.norm_real])
        refine Complex.summable_ofReal.mp ?_
        convert h using 1
        funext n
        push_cast
        ring
    have hx0 : ‖(-1 / 10 : ℝ)‖ < 1 / 5 := by norm_num
    have hs := hasSum_series_of_derivative (fun n => (levelThirtyCoefficient n : ℝ)) hconvR hx0
    obtain ⟨-, hd⟩ := hasDerivAt_tsum_pow (fun n => (levelThirtyCoefficient n : ℝ)) hconvR hx0
    rw [hd.deriv] at hs
    have hcurve' : ∀ ν ∈ Set.Icc (1 : ℝ) (5 / 3), generatingFunction (curveT ν) (curveX ν)
            = (1 + 4 * ((1 - ν) / (4 * ν)))
                * (fun y : ℝ => ∑' n : ℕ, (levelThirtyCoefficient n : ℝ) * y ^ n)
                    ((1 - ν) / (4 * ν)) := hcurve
    have hs' : HasSum (fun n : ℕ => (levelThirtyCoefficient n : ℝ) * (21 * n + 4) * (-1 / 10) ^ n)
            (21 * (-1 / 10 * ∑' n : ℕ, (levelThirtyCoefficient n : ℝ)
                    * (n * (-1 / 10 : ℝ) ^ (n - 1)))
                + 4 * (fun y : ℝ => ∑' n : ℕ, (levelThirtyCoefficient n : ℝ) * y ^ n) (-1 / 10)) :=
        hs
    generalize (fun y : ℝ => ∑' n : ℕ, (levelThirtyCoefficient n : ℝ) * y ^ n) = F
        at hd hcurve' hs'
    generalize ∑' n : ℕ, (levelThirtyCoefficient n : ℝ) * (n * (-1 / 10 : ℝ) ^ (n - 1)) = F'
        at hd hs'
    have hXν : HasDerivAt (fun ν : ℝ => (1 - ν) / (4 * ν)) (-(9 / 100)) (5 / 3) := by
        have h1 : HasDerivAt (fun ν : ℝ => 1 - ν) (-1) (5 / 3) :=
            (hasDerivAt_id' (5 / 3 : ℝ)).const_sub 1
        have h2 : HasDerivAt (fun ν : ℝ => 4 * ν) (4 * 1) (5 / 3) :=
            (hasDerivAt_id' (5 / 3 : ℝ)).const_mul 4
        refine (h1.div h2 (by norm_num)).congr_deriv ?_
        norm_num
    have hXval : (1 - (5 / 3 : ℝ)) / (4 * (5 / 3)) = -1 / 10 := by norm_num
    have hFX : HasDerivAt (fun ν : ℝ => F ((1 - ν) / (4 * ν))) (F' * -(9 / 100)) (5 / 3) := by
        have h1 : HasDerivAt F F' ((fun ν : ℝ => (1 - ν) / (4 * ν)) (5 / 3)) := by
            show HasDerivAt F F' ((1 - (5 / 3 : ℝ)) / (4 * (5 / 3)))
            rw [hXval]
            exact hd
        exact HasDerivAt.comp (h := fun ν : ℝ => (1 - ν) / (4 * ν)) (h₂ := F) (5 / 3) h1 hXν
    have hf : HasDerivAt (fun ν : ℝ => (1 + 4 * ((1 - ν) / (4 * ν))) * F ((1 - ν) / (4 * ν)))
            (4 * -(9 / 100) * F (-1 / 10) + (1 + 4 * (-1 / 10)) * (F' * -(9 / 100))) (5 / 3) := by
        have h1 := ((hXν.const_mul 4).const_add 1).mul hFX
        rw [hXval] at h1
        exact h1
    have hmem : (5 / 3 : ℝ) ∈ Set.Ioo (1 : ℝ) (167 / 100) := ⟨by norm_num, by norm_num⟩
    have hV := hasDerivAt_curveMoment_of_one_lt 0 hmem
    have hVeq : ∀ ν : ℝ, generatingFunction (curveT ν) (curveX ν)
            = generatingMoment 0 0 (curveP ν) (curveT ν) := by
        intro ν
        rw [generatingFunction_eq, curveT_mul_curveX]
    have hI : (5 / 3 : ℝ) ∈ Set.Icc (1 : ℝ) (5 / 3) := ⟨by norm_num, le_rfl⟩
    have hW : HasDerivWithinAt (fun ν => generatingMoment 0 0 (curveP ν) (curveT ν))
            (4 * -(9 / 100) * F (-1 / 10) + (1 + 4 * (-1 / 10)) * (F' * -(9 / 100)))
            (Set.Icc (1 : ℝ) (5 / 3)) (5 / 3) :=
        hf.hasDerivWithinAt.congr (fun ν hν => by rw [← hVeq, hcurve' ν hν])
            (by rw [← hVeq, hcurve' _ hI])
    have hder := ((uniqueDiffOn_Icc (by norm_num : (1 : ℝ) < 5 / 3)) _ hI).eq_deriv _
        hV.hasDerivWithinAt hW
    have hval := hcurve' _ hI
    rw [hVeq, hXval, curve_five_thirds.1, curve_five_thirds.2.2] at hval
    rw [curve_five_thirds.1, curve_five_thirds.2.2] at hder
    have hR := tangentialCombination_eq
    simp only [zero_add] at hder
    convert hs' using 1
    rw [hR]
    linear_combination (350 / 9 : ℝ) * hder + 30 * hval



/- #### [4.2.13]  Conclusion: R1 = 5/π -/

theorem tangentialCombination_eq_five_div_pi (hconv : LevelThirtyConvergence)
        (hcurve : CurveRestriction) (hpar : ModularParametrization) (hW : AtkinLehnerInvariance)
        (hΨ : ModularEquationOfDegreeSeven) (hcm : ComplexMultiplicationValue) :
        tangentialCombination = 5 / π := by
    have h := (hasSum_tangentialCombination_levelThirty hconv hcurve).unique
        (hasSum_levelThirty_series hconv hpar hW hΨ hcm)
    linear_combination (1 / 10 : ℝ) * h






/-  ## [ 5 ]  Classical results: valence inequality, index of Γ0(N), transformation law of η -/

/- ### [5.1]  Valence inequality: over the μ cosets the orders at ∞ of f ≠ 0 sum to ≤ ⌊kμ/12⌋ -/

namespace ValenceBound
    open UpperHalfPlane ModularForm SlashInvariantForm ConjAct Pointwise
    open scoped MatrixGroups Manifold
    variable {𝒢 : Subgroup (GL (Fin 2) ℝ)} [𝒢.IsArithmetic] {k : ℤ}



    /- #### [5.1.1]  Norm: the order at ∞ of a form is at most that of its norm to level one -/

    lemma isArithmetic_conj_of_mem {x : GL (Fin 2) ℝ} (hx : x ∈ 𝒮ℒ) :
            (toConjAct x • 𝒢).IsArithmetic := by
        refine ⟨(Subgroup.IsArithmetic.is_commensurable.smul (toConjAct x)).trans ?_⟩
        rw [Subgroup.conjAct_pointwise_smul_eq_self (Subgroup.le_normalizer hx)]

    lemma quotientFunc_data (f : ModularForm 𝒢 k) (q : 𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ) :
            ∃ h : ℝ, 0 < h ∧ Function.Periodic (quotientFunc f q ∘ ofComplex) h ∧
                MDiff (quotientFunc f q) ∧ IsBoundedAtImInfty (quotientFunc f q) := by
        induction q using QuotientGroup.induction_on with
        | H r =>
            have hmem : (r.val⁻¹)⁻¹ ∈ 𝒮ℒ := by simp
            have := isArithmetic_conj_of_mem (𝒢 := 𝒢) hmem
            have e : quotientFunc f (r : 𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ) =
                    ⇑(ModularForm.translate f r.val⁻¹) :=
                rfl
            rw [e]
            exact ⟨_, Subgroup.strictWidthInfty_pos _,
                SlashInvariantFormClass.periodic_comp_ofComplex _
                    (Subgroup.strictWidthInfty_mem_strictPeriods _),
                ModularFormClass.holo _, ModularFormClass.bdd_at_infty _⟩

    lemma orderAtInfty_le_orderAtInfty_norm (f : ModularForm 𝒢 k) :
            orderAtInfty f ≤ orderAtInfty (ModularForm.norm 𝒮ℒ f) := by
        let := Fintype.ofFinite (𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ)
        choose h hh hper hhol hbdd using quotientFunc_data f
        rw [ModularForm.coe_norm]
        rw [orderAtInfty_prod_of_holo (fun q _ ↦ hh q) (fun q _ ↦ hper q) (fun q _ ↦ hhol q)
            (fun q _ ↦ hbdd q)]
        have h1 : quotientFunc f ((1 : 𝒮ℒ) : 𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ) = ⇑f := by
            simp
        rw [← h1]
        exact Finset.single_le_sum (fun q _ ↦ (hbdd q).orderAtInfty_nonneg) (Finset.mem_univ _)



    /- #### [5.1.2]  Vanishing: a form of weight k with order at ∞ above max(0, ⌊kμ/12⌋) is zero -/

    lemma sturm_bound (f : ModularForm 𝒢 k)
            (hf : (((k * Nat.card (𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ)).toNat / 12 : ℕ) : EReal) <
                orderAtInfty f) :
            f = 0 := by
        have hF : ModularForm.norm 𝒮ℒ f = 0 := by
            apply ModularForm.sturm_bound_levelOne
            have e := orderAtInfty_eq_qExpansion_order (f := ModularForm.norm 𝒮ℒ f) one_pos
                (SlashInvariantFormClass.periodic_comp_ofComplex _ one_mem_strictPeriods_SL)
                (ModularFormClass.holo _) (ModularFormClass.bdd_at_infty _)
            have := hf.trans_le ((orderAtInfty_le_orderAtInfty_norm f).trans e.le)
            rw [EReal.coe_one, div_one, EReal.natCast_lt_ennrealToEReal, ← ENat.toENNReal_coe,
                ENat.toENNReal_lt] at this
            exact this
        ext τ
        simpa using congr_fun ((ModularForm.norm_eq_zero_iff 𝒮ℒ (f := f)).mp hF) τ

    lemma sturm_bound_qExpansion (h1 : (1 : ℝ) ∈ 𝒢.strictPeriods) (f : ModularForm 𝒢 k)
            (hf : (((k * Nat.card (𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ)).toNat / 12 : ℕ) : ℕ∞) <
                (qExpansion 1 f).order) :
            f = 0 := by
        apply sturm_bound f
        rw [orderAtInfty_eq_qExpansion_order one_pos
            (SlashInvariantFormClass.periodic_comp_ofComplex _ h1) (ModularFormClass.holo _)
            (ModularFormClass.bdd_at_infty _), EReal.coe_one, div_one,
            EReal.natCast_lt_ennrealToEReal, ← ENat.toENNReal_coe, ENat.toENNReal_lt]
        exact hf

    lemma card_quotient_eq_index (Γ : Subgroup SL(2, ℤ)) :
            Nat.card (𝒮ℒ ⧸ (Γ : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ) = Γ.index := by
        show (Γ : Subgroup (GL (Fin 2) ℝ)).relIndex 𝒮ℒ = Γ.index
        rw [MonoidHom.range_eq_map, Subgroup.relIndex_map_map_of_injective _ _
            Matrix.SpecialLinearGroup.mapGL_injective, Subgroup.relIndex_top_right]

    open CongruenceSubgroup in
    lemma sturm_bound_Gamma0 {N : ℕ} [NeZero N] (f : ModularForm (Gamma0 N) k)
            (hf : (((k * (Gamma0 N).index).toNat / 12 : ℕ) : ℕ∞) < (qExpansion 1 f).order) :
            f = 0 := by
        apply sturm_bound_qExpansion (by simp) f
        rwa [card_quotient_eq_index]

    open CongruenceSubgroup in
    lemma eq_of_qExpansion_coeff_eq_Gamma0 {N : ℕ} [NeZero N] {f g : ModularForm (Gamma0 N) k}
            (hfg : ∀ n ≤ (k * (Gamma0 N).index).toNat / 12,
                PowerSeries.coeff n (qExpansion 1 f) = PowerSeries.coeff n (qExpansion 1 g)) :
            f = g := by
        rw [← sub_eq_zero]
        apply sturm_bound_Gamma0
        rw [FunLike.coe_sub, ModularForm.qExpansion_sub one_pos (by simp) f g]
        refine lt_of_lt_of_le ?_
            (PowerSeries.le_order _ (((k * (Gamma0 N).index).toNat / 12 : ℕ) + 1) fun i hi ↦ ?_)
        · exact_mod_cast Nat.lt_succ_self _
        have hi' : i ≤ (k * (Gamma0 N).index).toNat / 12 :=
            Nat.lt_succ_iff.mp (by exact_mod_cast hi)
        rw [map_sub, hfg i hi', sub_self]



    /- #### [5.1.3]  Orders: the order at ∞ of a product is at least the sum of the orders -/

    lemma add_le_orderAtInfty_mul (f g : ℍ → ℂ) :
            orderAtInfty f + orderAtInfty g ≤ orderAtInfty (f * g) := by
        refine EReal.add_le_of_forall_lt fun a ha b hb ↦ ?_
        obtain ⟨x, hax, hx⟩ := EReal.lt_iff_exists_real_btwn.mp ha
        obtain ⟨y, hby, hy⟩ := EReal.lt_iff_exists_real_btwn.mp hb
        obtain ⟨s, hs, hfs⟩ := lt_orderAtInfty_iff.mp hx
        obtain ⟨t, ht, hgt⟩ := lt_orderAtInfty_iff.mp hy
        have hfg : (f * g) =O[atImInfty] fun τ ↦ Real.exp (-(2 * Real.pi * τ.im * (s + t))) := by
            refine (hfs.mul hgt).congr_right fun τ ↦ ?_
            rw [← Real.exp_add]
            ring_nf
        calc a + b ≤ (x : EReal) + y := add_le_add hax.le hby.le
            _ ≤ (s : EReal) + t := add_le_add (EReal.coe_le_coe_iff.mpr hs.le)
                (EReal.coe_le_coe_iff.mpr ht.le)
            _ = ((s + t : ℝ) : EReal) := (EReal.coe_add s t).symm
            _ ≤ _ := le_orderAtInfty_of_isBigO hfg

    lemma orderAtInfty_one_nonneg : 0 ≤ orderAtInfty (1 : ℍ → ℂ) := by
        have h : (1 : ℍ → ℂ) =O[atImInfty] fun τ ↦ Real.exp (-(2 * Real.pi * τ.im * 0)) :=
            Asymptotics.isBigO_of_le _ fun τ ↦ by simp
        simpa using le_orderAtInfty_of_isBigO h

    lemma sum_le_orderAtInfty_prod {ι : Type*} (s : Finset ι) (f : ι → ℍ → ℂ) :
            ∑ i ∈ s, orderAtInfty (f i) ≤ orderAtInfty (∏ i ∈ s, f i) := by
        classical
        induction s using Finset.induction_on with
        | empty =>
            rw [Finset.sum_empty, Finset.prod_empty]
            exact orderAtInfty_one_nonneg
        | insert i s hi ih =>
            rw [Finset.sum_insert hi, Finset.prod_insert hi]
            exact (add_le_add le_rfl ih).trans (add_le_orderAtInfty_mul _ _)

    lemma natCast_le_orderAtInfty_pow {f : ℍ → ℂ} (hf : 1 ≤ orderAtInfty f) (n : ℕ) :
            ((n : ℝ) : EReal) ≤ orderAtInfty (f ^ n) := by
        induction n with
        | zero => simpa using orderAtInfty_one_nonneg
        | succ n ih =>
            rw [pow_succ, Nat.cast_succ, EReal.coe_add, EReal.coe_one]
            exact (add_le_add ih hf).trans (add_le_orderAtInfty_mul _ _)

    lemma isBoundedAtImInfty_of_orderAtInfty_pos {f : ℍ → ℂ} (hf : 0 < orderAtInfty f) :
            IsBoundedAtImInfty f := by
        obtain ⟨s, hs, hfs⟩ := lt_orderAtInfty_iff.mp hf
        have hs' : (0 : ℝ) < s := hs
        rw [IsBoundedAtImInfty, Filter.BoundedAtFilter]
        refine hfs.trans (Asymptotics.isBigO_of_le _ fun τ ↦ ?_)
        rw [Real.norm_eq_abs, Real.abs_exp, Pi.one_apply, norm_one, Real.exp_le_one_iff]
        have := τ.im_pos
        have := Real.pi_pos
        exact neg_nonpos.mpr (by positivity)

    lemma one_le_orderAtInfty_discriminant : 1 ≤ orderAtInfty ModularForm.discriminant := by
        have h := CuspFormClass.exp_decay_atImInfty (h := 1) CuspForm.discriminant one_pos
            one_mem_strictPeriods_SL
        have h' : ModularForm.discriminant =O[atImInfty]
                fun τ ↦ Real.exp (-(2 * Real.pi * τ.im * 1)) := by
            refine h.congr_right fun τ ↦ ?_
            ring_nf
        simpa using le_orderAtInfty_of_isBigO h'



    /- #### [5.1.4]  Poles at the cusps: the inequality also holds with poles at the cusps -/

    lemma coe_norm_eq_prod (f : SlashInvariantForm 𝒢 k) [Fintype (𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ)] :
            ⇑(SlashInvariantForm.norm 𝒮ℒ f) = ∏ q : 𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ, quotientFunc f q := by
        rw [SlashInvariantForm.coe_norm]
        convert rfl

    lemma sum_orderAtInfty_le (f : SlashInvariantForm 𝒢 k) (hhol : MDiff f)
            (hmer : ∀ g ∈ 𝒮ℒ, ⊥ < orderAtInfty (f ∣[k] g)) (hf : (f : ℍ → ℂ) ≠ 0)
            [inst : Fintype (𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ)] :
            ∑ q : 𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ, orderAtInfty (quotientFunc f q) ≤
                (((k * Nat.card (𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ) / 12 : ℤ) : ℝ) : EReal) := by
        have hq : ∀ q : 𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ,
                MDiff (quotientFunc f q) ∧ ⊥ < orderAtInfty (quotientFunc f q) := by
            intro q
            induction q using QuotientGroup.induction_on with
            | H r =>
                have e : quotientFunc f (r : 𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ) = (⇑f ∣[k] r.val⁻¹) := rfl
                rw [e]
                exact ⟨MDifferentiable.slash hhol k _, hmer _ (inv_mem r.2)⟩
        choose hholq hbot using hq
        have ht : ∀ q, ∃ t : ℝ, (t : EReal) < orderAtInfty (quotientFunc f q) := fun q ↦
            (EReal.lt_iff_exists_real_btwn.mp (hbot q)).imp fun _ h ↦ h.2
        choose t ht using ht
        set d := Nat.card (𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ) with hd
        set m : ℕ := ∑ q, ⌈-t q⌉₊ + k.natAbs + 1 with hm_def
        have hm : ∀ q, -t q < m := fun q ↦ by
            have h1 : ⌈-t q⌉₊ ≤ ∑ q, ⌈-t q⌉₊ := Finset.single_le_sum (f := fun q ↦ ⌈-t q⌉₊)
                (fun _ _ ↦ Nat.zero_le _) (Finset.mem_univ q)
            have h2 : ⌈-t q⌉₊ < m := by omega
            exact (Nat.le_ceil _).trans_lt (by exact_mod_cast h2)
        let D : ModularForm 𝒮ℒ 12 := ModularFormClass.modularForm CuspForm.discriminant
        have hDfun : ⇑D = ModularForm.discriminant := rfl
        let g : (𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ) → ℍ → ℂ := fun q ↦
            ModularForm.discriminant ^ m * quotientFunc f q
        have hg_ord : ∀ q, ((m : ℝ) : EReal) + orderAtInfty (quotientFunc f q) ≤
                orderAtInfty (g q) := fun q ↦
            (add_le_add (natCast_le_orderAtInfty_pow one_le_orderAtInfty_discriminant m)
                le_rfl).trans (add_le_orderAtInfty_mul _ _)
        have hg_bdd : ∀ q, IsBoundedAtImInfty (g q) := by
            intro q
            refine isBoundedAtImInfty_of_orderAtInfty_pos ?_
            have h0 : (0 : EReal) < ((m + t q : ℝ) : EReal) :=
                EReal.coe_pos.mpr (by linarith [hm q])
            rw [EReal.coe_add] at h0
            exact (h0.trans (EReal.add_lt_add_left_coe (ht q) m)).trans_le (hg_ord q)
        let S := SlashInvariantForm.mul (D.pow (m * d)).toSlashInvariantForm
            (SlashInvariantForm.norm 𝒮ℒ f)
        have hSfun : ⇑S = ModularForm.discriminant ^ (m * d) *
                ∏ q : 𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ, quotientFunc f q := by
            rw [SlashInvariantForm.coe_mul, coe_norm_eq_prod]
            show (⇑(D.pow (m * d)) : ℍ → ℂ) * _ = _
            rw [ModularForm.coe_pow, hDfun]
        have hDhol : MDiff ModularForm.discriminant := ModularFormClass.holo D
        have hSfun' : ⇑S = ∏ q, g q := by
            rw [hSfun, hd, Nat.card_eq_fintype_card]
            show _ = ∏ q, (ModularForm.discriminant ^ m * quotientFunc f q)
            rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, ← pow_mul]
        have hS_hol : MDiff ⇑S := by
            rw [hSfun']
            exact MDifferentiable.prod fun q _ ↦ (hDhol.pow m).mul (hholq q)
        have hS_bdd : IsBoundedAtImInfty ⇑S := by
            rw [hSfun', IsBoundedAtImInfty, Filter.BoundedAtFilter,
                show (1 : ℍ → ℝ) = (fun _ ↦ ∏ (_ : 𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ), (1 : ℝ)) by ext; simp,
                Finset.prod_fn]
            exact .finsetProd fun q _ ↦ hg_bdd q
        let G := ModularForm.mk S hS_hol fun hc ↦
            (OnePoint.isBoundedAt_iff_forall_SL2Z hc).mpr fun γ _ ↦ by
                have h := slash_action_eqn S (Matrix.SpecialLinearGroup.mapGL ℝ γ)
                    (MonoidHom.mem_range.mpr ⟨γ, rfl⟩)
                exact (show ⇑S ∣[_] (γ : GL (Fin 2) ℝ) = ⇑S from h) ▸ hS_bdd
        have hP : (∏ q : 𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ, quotientFunc f q) ≠ 0 := by
            rw [Ne, UpperHalfPlane.prod_eq_zero_iff fun q _ ↦ hholq q]
            simpa [QuotientGroup.exists_mk] using hf
        have hG0 : G ≠ 0 := by
            intro h0
            have h1 : ⇑S = 0 := congr_arg (fun F : ModularForm 𝒮ℒ _ ↦ ⇑F) h0
            rw [hSfun, UpperHalfPlane.mul_eq_zero_iff (hDhol.pow _)
                (MDifferentiable.prod fun q _ ↦ hholq q)] at h1
            rcases h1 with h1 | h1
            · exact absurd (congr_fun h1 UpperHalfPlane.I)
                    (by simp [ModularForm.discriminant_ne_zero])
            · exact hP h1
        have hle := le_of_not_gt fun hlt ↦ hG0 (ModularForm.sturm_bound_levelOne hlt)
        have e := orderAtInfty_eq_qExpansion_order (f := ⇑G) one_pos
            (SlashInvariantFormClass.periodic_comp_ofComplex G one_mem_strictPeriods_SL)
            (ModularFormClass.holo G) (ModularFormClass.bdd_at_infty G)
        rw [EReal.coe_one, div_one] at e
        have hGle : orderAtInfty ⇑G ≤
                ((((↑(m * d) * 12 + k * d : ℤ).toNat / 12 : ℕ) : ℝ) : EReal) := by
            rw [e]
            have := EReal.coe_ennreal_le_coe_ennreal_iff.mpr (ENat.toENNReal_le.mpr hle)
            simpa [hd] using this
        have hGge : (((m * d : ℕ) : ℝ) : EReal) +
                ∑ q : 𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ, orderAtInfty (quotientFunc f q) ≤
                orderAtInfty ⇑G := by
            have h1 := sum_le_orderAtInfty_prod Finset.univ g
            have h2 : ∑ q, (((m : ℝ) : EReal) + orderAtInfty (quotientFunc f q)) ≤
                    ∑ q, orderAtInfty (g q) :=
                Finset.sum_le_sum fun q _ ↦ hg_ord q
            rw [Finset.sum_add_distrib] at h2
            have h3 : ∑ _q : 𝒮ℒ ⧸ 𝒢.subgroupOf 𝒮ℒ, ((m : ℝ) : EReal) =
                    (((m * d : ℕ) : ℝ) : EReal) := by
                rw [Finset.sum_const, Finset.card_univ, ← EReal.coe_nsmul, hd,
                    Nat.card_eq_fintype_card, nsmul_eq_mul]
                congr 1
                push_cast
                ring
            rw [h3] at h2
            have h4 : ⇑G = ∏ q, g q := hSfun'
            rw [h4]
            exact h2.trans h1
        have hw : (0 : ℤ) ≤ ↑(m * d) * 12 + k * d := by
            have h1 : (0 : ℤ) ≤ 12 * m + k := by omega
            have h2 : (↑(m * d) * 12 + k * d : ℤ) = d * (12 * m + k) := by
                push_cast
                ring
            rw [h2]
            positivity
        have hB : (((↑(m * d) * 12 + k * d : ℤ).toNat / 12 : ℕ) : ℤ) =
                ↑(m * d) + k * d / 12 := by
            generalize k * (d : ℤ) = K at hw ⊢
            generalize m * d = N at hw ⊢
            omega
        by_contra hcon
        rw [not_le] at hcon
        have h5 := (EReal.add_lt_add_left_coe hcon ((m * d : ℕ) : ℝ)).trans_le (hGge.trans hGle)
        rw [← EReal.coe_add, EReal.coe_lt_coe_iff] at h5
        have hB' : (((↑(m * d) * 12 + k * d : ℤ).toNat / 12 : ℕ) : ℝ) =
                ((m * d : ℕ) : ℝ) + ((k * d / 12 : ℤ) : ℝ) := by
            rw [← Int.cast_natCast, hB]
            push_cast
            ring
        linarith

    open CongruenceSubgroup in
    theorem sum_orderAtInfty_le_Gamma0 {N : ℕ} [NeZero N] (f : SlashInvariantForm (Gamma0 N) k)
            (hhol : MDiff f) (hmer : ∀ g ∈ 𝒮ℒ, ⊥ < orderAtInfty (f ∣[k] g)) (hf : (f : ℍ → ℂ) ≠ 0)
            [Fintype (𝒮ℒ ⧸ (Gamma0 N : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ)] :
            ∑ q : 𝒮ℒ ⧸ (Gamma0 N : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ,
                orderAtInfty (quotientFunc f q) ≤
                (((k * (Gamma0 N).index / 12 : ℤ) : ℝ) : EReal) := by
        have h := sum_orderAtInfty_le f hhol hmer hf
        rwa [card_quotient_eq_index] at h
    end ValenceBound



/- ### [5.2]  Index: Γ0(N) has index N ∏ (1 + 1/p) in SL(2, ℤ), p prime dividing N -/

namespace Gamma0Index
    open Matrix CongruenceSubgroup
    open scoped MatrixGroups



    /- #### [5.2.1]  Group action: SL(2, ℤ) acts on pairs mod N; (1, 0) has stabilizer Γ1(N) -/

    instance instMulAction (N : ℕ) : MulAction SL(2, ℤ) (Fin 2 → ZMod N) :=
        MulAction.compHom _ (SpecialLinearGroup.map (Int.castRingHom (ZMod N)))

    lemma smul_apply (N : ℕ) (g : SL(2, ℤ)) (v : Fin 2 → ZMod N) (i : Fin 2) :
            (g • v) i = (g i 0 : ZMod N) * v 0 + (g i 1 : ZMod N) * v 1 := by
        show (((SpecialLinearGroup.map (Int.castRingHom (ZMod N)) g) :
            Matrix (Fin 2) (Fin 2) (ZMod N)) *ᵥ v) i = _
        simp [mulVec, dotProduct, Fin.sum_univ_two]

    def basePair (N : ℕ) : Fin 2 → ZMod N :=
        ![1, 0]

    def primitivePairs (N : ℕ) : Set (Fin 2 → ZMod N) :=
        {v | IsCoprime (v 0) (v 1)}

    noncomputable def primitiveCount (N : ℕ) : ℕ :=
        Nat.card {x : ZMod N × ZMod N // IsCoprime x.1 x.2}

    lemma stabilizer_basePair (N : ℕ) : MulAction.stabilizer SL(2, ℤ) (basePair N) = Gamma1 N := by
        ext g
        rw [MulAction.mem_stabilizer_iff, Gamma1_mem]
        constructor
        next =>
            intro h
            have h0 := congrFun h 0
            have h1 := congrFun h 1
            simp only [smul_apply, basePair] at h0 h1
            simp only [Matrix.cons_val_zero, Matrix.cons_val_one, mul_one, mul_zero,
                add_zero] at h0 h1
            have hdet := congrArg (Int.cast : ℤ → ZMod N) g.2
            rw [det_fin_two] at hdet
            push_cast at hdet
            rw [h0, h1] at hdet
            exact ⟨h0, by simpa using hdet, h1⟩
        next =>
            rintro ⟨h0, -, h1⟩
            funext i
            fin_cases i <;> simp [smul_apply, basePair, h0, h1]



    /- #### [5.2.2]  Orbit: the index of Γ1(N) is the number of primitive pairs modulo N -/

    lemma exists_coprime_add_mul {a c N : ℤ} (hc : c ≠ 0) {x y z : ℤ}
            (hxyz : x * a + y * c + z * N = 1) : ∃ t : ℤ, IsCoprime (a + t * N) c := by
        classical
        let k : ℕ := ∏ p ∈ c.natAbs.primeFactors.filter (fun p : ℕ => ¬ (p : ℤ) ∣ a), p
        refine ⟨k, ?_⟩
        rw [Int.isCoprime_iff_nat_coprime]
        apply Nat.coprime_of_dvd
        intro q hq hqa hqc
        rw [← Int.natCast_dvd] at hqa hqc
        have hqZ : Prime (q : ℤ) := Nat.prime_iff_prime_int.mp hq
        by_cases hqa' : (q : ℤ) ∣ a
        next =>
            have hk : ¬ q ∣ k := by
                intro hk
                obtain ⟨p, hp, hqp⟩ := (Prime.dvd_finsetProd_iff hq.prime _).mp hk
                rw [Finset.mem_filter, Nat.mem_primeFactors] at hp
                rw [(Nat.prime_dvd_prime_iff_eq hq hp.1.1).mp hqp] at hqa'
                exact hp.2 hqa'
            have hkN : (q : ℤ) ∣ k * N := (dvd_add_right hqa').mp hqa
            rcases hqZ.dvd_or_dvd hkN with h1 | h1
            · exact hk (Int.natCast_dvd_natCast.mp h1)
            · exact hqZ.not_dvd_one (hxyz ▸ dvd_add (dvd_add (dvd_mul_of_dvd_right hqa' x)
                (dvd_mul_of_dvd_right hqc y)) (dvd_mul_of_dvd_right h1 z))
        next =>
            have hmem : q ∈ c.natAbs.primeFactors.filter (fun p : ℕ => ¬ (p : ℤ) ∣ a) := by
                rw [Finset.mem_filter, Nat.mem_primeFactors]
                exact ⟨⟨hq, Int.natCast_dvd.mp hqc, Int.natAbs_ne_zero.mpr hc⟩, hqa'⟩
            have hk : (q : ℤ) ∣ (k : ℤ) :=
                Int.natCast_dvd_natCast.mpr (Finset.dvd_prod_of_mem _ hmem)
            exact hqa' ((dvd_add_left (dvd_mul_of_dvd_left hk N)).mp hqa)

    lemma exists_SL2_lift (N : ℕ) [NeZero N] {u v : ZMod N} (h : IsCoprime u v) :
            ∃ g : SL(2, ℤ), (g 0 0 : ZMod N) = u ∧ (g 1 0 : ZMod N) = v := by
        obtain ⟨a, rfl⟩ := ZMod.intCast_surjective u
        obtain ⟨c₀, rfl⟩ := ZMod.intCast_surjective v
        obtain ⟨x₀, y₀, hxy⟩ := h
        obtain ⟨x, rfl⟩ := ZMod.intCast_surjective x₀
        obtain ⟨y, rfl⟩ := ZMod.intCast_surjective y₀
        let c : ℤ := if c₀ = 0 then N else c₀
        have hc : c ≠ 0 := by
            by_cases h0 : c₀ = 0 <;> simp [c, h0, NeZero.ne N]
        have hcc : (c : ZMod N) = c₀ := by
            by_cases h0 : c₀ = 0 <;> simp [c, h0]
        have hdvd : (N : ℤ) ∣ x * a + y * c - 1 := by
            rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
            push_cast
            rw [hcc, hxy, sub_self]
        obtain ⟨w, hw⟩ := hdvd
        obtain ⟨t, ht⟩ := exists_coprime_add_mul (a := a) (N := N) hc (x := x) (y := y) (z := -w)
            (by linear_combination hw)
        obtain ⟨g, hg0, hg1⟩ := ht.exists_SL2_col 0
        refine ⟨g, ?_, ?_⟩
        · simp [hg0]
        · rw [hg1, hcc]

    lemma orbit_basePair (N : ℕ) [NeZero N] : MulAction.orbit SL(2, ℤ) (basePair N)
        = primitivePairs N := by
        ext v
        constructor
        next =>
            rintro ⟨g, rfl⟩
            show IsCoprime ((g • basePair N) 0) ((g • basePair N) 1)
            simpa [smul_apply,
                basePair] using (SpecialLinearGroup.isCoprime_col g 0).map (Int.castRingHom (ZMod N))
        next =>
            intro hv
            obtain ⟨g, hg0, hg1⟩ := exists_SL2_lift N hv
            refine ⟨g, ?_⟩
            funext i
            fin_cases i <;> simp [smul_apply, basePair, hg0, hg1]

    lemma index_Gamma1 (N : ℕ) [NeZero N] : (Gamma1 N).index = primitiveCount N := by
        rw [← stabilizer_basePair, MulAction.index_stabilizer, orbit_basePair,
            ← Nat.card_coe_set_eq,
            primitiveCount]
        exact Nat.card_congr (Equiv.subtypeEquiv (piFinTwoEquiv fun _ => ZMod N)
            (fun v => Iff.rfl))



    /- #### [5.2.3]  Index: the index of Γ1(N) in Γ0(N) is φ(N) -/

    lemma Gamma0Map_toHomUnits_surjective (N : ℕ) [NeZero N] :
            Function.Surjective (Gamma0Map N).toHomUnits := by
        intro u
        have hd : IsCoprime (((u : ZMod N).val : ℕ) : ℤ) (N : ℤ) :=
            Nat.isCoprime_iff_coprime.mpr (ZMod.val_coe_unit_coprime u)
        obtain ⟨x, y, hxy⟩ := hd
        let γ : SL(2, ℤ) := ⟨!![x, -y; (N : ℤ), ((u : ZMod N).val : ℤ)], by
            rw [det_fin_two_of]
            linear_combination hxy⟩
        have hγ : γ ∈ Gamma0 N := by
            show ((N : ℤ) : ZMod N) = 0
            simp
        refine ⟨⟨γ, hγ⟩, Units.ext ?_⟩
        simp [Gamma0Map, γ]

    lemma subgroupOf_Gamma1 (N : ℕ) :
            (Gamma1 N).subgroupOf (Gamma0 N) = ((Gamma0Map N).toHomUnits).ker := by
        ext x
        rw [Subgroup.mem_subgroupOf, Gamma1_mem, MonoidHom.mem_ker, Units.ext_iff]
        rw [MonoidHom.coe_toHomUnits, Units.val_one, ← Gamma1_mem', Gamma1_to_Gamma0_mem]

    lemma relIndex_Gamma1 (N : ℕ) [NeZero N] :
            (Gamma1 N).relIndex (Gamma0 N) = N.totient := by
        rw [Subgroup.relIndex, subgroupOf_Gamma1, Subgroup.index_ker,
            MonoidHom.range_eq_top.mpr (Gamma0Map_toHomUnits_surjective N), Subgroup.card_top,
            Nat.card_eq_fintype_card, ZMod.card_units_eq_totient]

    lemma index_Gamma0_mul_totient (N : ℕ) [NeZero N] :
            (Gamma0 N).index * N.totient = primitiveCount N := by
        rw [← index_Gamma1, ← Subgroup.relIndex_mul_index (Gamma1_in_Gamma0 N), relIndex_Gamma1,
            mul_comm]



    /- #### [5.2.4]  Counting: the number of primitive pairs modulo N is N² ∏ (1 − 1/p²) -/

    lemma isCoprime_prod_iff {A B : Type*} [CommRing A] [CommRing B] {x y : A × B} :
            IsCoprime x y ↔ IsCoprime x.1 y.1 ∧ IsCoprime x.2 y.2 := by
        refine ⟨fun h => ⟨h.map (RingHom.fst A B), h.map (RingHom.snd A B)⟩, ?_⟩
        rintro ⟨⟨u, v, h1⟩, ⟨u', v', h2⟩⟩
        exact ⟨(u, u'), (v, v'), Prod.ext h1 h2⟩

    lemma isCoprime_ringEquiv_iff {A B : Type*} [CommRing A] [CommRing B] (e : A ≃+* B) {x y : A} :
            IsCoprime (e x) (e y) ↔ IsCoprime x y := by
        refine ⟨fun h => ?_, fun h => h.map e.toRingHom⟩
        simpa using h.map e.symm.toRingHom

    lemma primitiveCount_mul {m n : ℕ} (h : m.Coprime n) :
            primitiveCount (m * n) = primitiveCount m * primitiveCount n := by
        let e := ZMod.chineseRemainder h
        rw [primitiveCount, primitiveCount, primitiveCount, ← Nat.card_prod]
        refine Nat.card_congr ((Equiv.subtypeEquiv
            ((e.toEquiv.prodCongr e.toEquiv).trans (Equiv.prodProdProdComm _ _ _ _))
            (q := fun y => IsCoprime y.1.1 y.1.2 ∧ IsCoprime y.2.1 y.2.2) ?_).trans
            (Equiv.subtypeProdEquivProd (p := fun a : ZMod m × ZMod m => IsCoprime a.1 a.2)
            (q := fun a : ZMod n × ZMod n => IsCoprime a.1 a.2)))
        intro x
        rw [← isCoprime_ringEquiv_iff e, isCoprime_prod_iff]
        rfl

    lemma isCoprime_iff_isUnit_or {R : Type*} [CommRing R] [IsLocalRing R] {a b : R} :
            IsCoprime a b ↔ IsUnit a ∨ IsUnit b := by
        constructor
        next =>
            rintro ⟨u, v, h⟩
            rcases IsLocalRing.isUnit_or_isUnit_of_isUnit_add (h ▸ isUnit_one) with h1 | h1
            · exact Or.inl (isUnit_of_mul_isUnit_right h1)
            · exact Or.inr (isUnit_of_mul_isUnit_right h1)
        next =>
            rintro (h | h)
            · exact ⟨↑h.unit⁻¹, 0, by simp⟩
            · exact ⟨0, ↑h.unit⁻¹, by simp⟩

    noncomputable def unitsEquiv (R : Type*) [Monoid R] : Rˣ ≃ {a : R // IsUnit a} where
        toFun u := ⟨u, u.isUnit⟩
        invFun a := a.2.unit
        left_inv _ := Units.ext rfl
        right_inv _ := Subtype.ext rfl

    lemma primitiveCount_prime_pow {p : ℕ} (hp : p.Prime) (k : ℕ) :
            primitiveCount (p ^ (k + 1)) + (p ^ k) ^ 2 = (p ^ (k + 1)) ^ 2 := by
        classical
        have : Fact p.Prime := ⟨hp⟩
        have hU : Nat.card {a : ZMod (p ^ (k + 1)) // IsUnit a} = p ^ k * (p - 1) := by
            rw [← Nat.card_congr (unitsEquiv _), Nat.card_eq_fintype_card,
                ZMod.card_units_eq_totient, Nat.totient_prime_pow_succ hp]
        have hNU : Nat.card {a : ZMod (p ^ (k + 1)) // ¬ IsUnit a} = p ^ k := by
            rw [Nat.card_eq_fintype_card, Fintype.card_subtype_compl, Fintype.card_eq_nat_card,
                Fintype.card_eq_nat_card, hU, Nat.card_zmod]
            have hp1 : 1 ≤ p := hp.one_lt.le
            rw [Nat.mul_sub_one, pow_succ]
            have hle : p ^ k ≤ p ^ k * p := Nat.le_mul_of_pos_right _ hp1
            generalize p ^ k * p = A at hle ⊢
            omega
        have hC : Nat.card {x : ZMod (p ^ (k + 1)) × ZMod (p ^ (k + 1)) //
                ¬ IsCoprime x.1 x.2} = (p ^ k) ^ 2 := by
            rw [Nat.card_congr ((Equiv.subtypeEquivRight (fun x => by
                rw [isCoprime_iff_isUnit_or, not_or])).trans
                (Equiv.subtypeProdEquivProd (p := fun a => ¬ IsUnit a)
                (q := fun a => ¬ IsUnit a))), Nat.card_prod, hNU, sq]
        rw [primitiveCount, ← hC, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card,
            Fintype.card_subtype_compl, Nat.add_sub_cancel' (Fintype.card_subtype_le _),
            Fintype.card_prod, ZMod.card, sq]

    lemma primitiveCount_one : primitiveCount 1 = 1 := by
        rw [primitiveCount, Nat.card_eq_one_iff_unique]
        exact ⟨inferInstance, ⟨⟨(0, 0), isCoprime_zero_left.mpr (isUnit_of_subsingleton _)⟩⟩⟩

    lemma primitiveCount_mul_prod (N : ℕ) (hN : N ≠ 0) :
            primitiveCount N * ∏ p ∈ N.primeFactors, p =
                N.totient * N * ∏ p ∈ N.primeFactors, (p + 1) := by
        induction N using Nat.recOnPosPrimePosCoprime with
        | prime_pow p n hp hn =>
            obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hn
            rw [zero_add, Nat.primeFactors_prime_pow (Nat.succ_ne_zero k) hp,
                Finset.prod_singleton, Finset.prod_singleton, Nat.totient_prime_pow_succ hp]
            have h := primitiveCount_prime_pow hp k
            obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le hp.one_lt.le
            rw [Nat.add_sub_cancel_left]
            zify at h ⊢
            linear_combination (1 + (r : ℤ)) * h
        | zero => exact absurd rfl hN
        | one => simp [primitiveCount_one]
        | coprime a b ha hb hab iha ihb =>
            rw [primitiveCount_mul hab, hab.primeFactors_mul,
                Finset.prod_union hab.disjoint_primeFactors,
                Finset.prod_union hab.disjoint_primeFactors, Nat.totient_mul hab]
            calc primitiveCount a * primitiveCount b * ((∏ p ∈ a.primeFactors, p)
                    * ∏ p ∈ b.primeFactors, p)
                _ = (primitiveCount a * ∏ p ∈ a.primeFactors, p) *
                        (primitiveCount b * ∏ p ∈ b.primeFactors, p) := by ring
                _ = _ := by
                    rw [iha (by omega), ihb (by omega)]
                    ring



    /- #### [5.2.5]  Index: the index of Γ0(N) in SL(2, ℤ) is N ∏ (1 + 1/p) -/

    lemma index_Gamma0_mul_prod (N : ℕ) [NeZero N] :
            (Gamma0 N).index * ∏ p ∈ N.primeFactors, p = N * ∏ p ∈ N.primeFactors, (p + 1) := by
        have h := primitiveCount_mul_prod N (NeZero.ne N)
        rw [← index_Gamma0_mul_totient] at h
        have hφ : 0 < N.totient := Nat.totient_pos.mpr (Nat.pos_of_ne_zero (NeZero.ne N))
        apply Nat.eq_of_mul_eq_mul_left hφ
        calc N.totient * ((Gamma0 N).index * ∏ p ∈ N.primeFactors, p)
            _ = (Gamma0 N).index * N.totient * ∏ p ∈ N.primeFactors, p := by ring
            _ = _ := by
                rw [h]
                ring

    theorem index_Gamma0_eq_mul_prod (N : ℕ) [NeZero N] :
            ((Gamma0 N).index : ℚ) = N * ∏ p ∈ N.primeFactors, (1 + (p : ℚ)⁻¹) := by
        have h : ((Gamma0 N).index : ℚ) * ∏ p ∈ N.primeFactors, (p : ℚ) =
                N * ∏ p ∈ N.primeFactors, ((p : ℚ) + 1) := by
            have h0 := congrArg (Nat.cast : ℕ → ℚ) (index_Gamma0_mul_prod N)
            push_cast at h0
            exact h0
        have hP : ∏ p ∈ N.primeFactors, (p : ℚ) ≠ 0 :=
            Finset.prod_ne_zero_iff.mpr fun p hp => by
                exact_mod_cast (Nat.pos_of_mem_primeFactors hp).ne'
        have e : ∏ p ∈ N.primeFactors, (1 + (p : ℚ)⁻¹) =
                (∏ p ∈ N.primeFactors, ((p : ℚ) + 1)) / ∏ p ∈ N.primeFactors, (p : ℚ) := by
            rw [← Finset.prod_div_distrib]
            refine Finset.prod_congr rfl fun p hp => ?_
            have : (p : ℚ) ≠ 0 := by exact_mod_cast (Nat.pos_of_mem_primeFactors hp).ne'
            field_simp
        rw [e, mul_div_assoc', eq_div_iff hP, h]

    lemma index_Gamma0_prime {p : ℕ} (hp : p.Prime) : (Gamma0 p).index = p + 1 := by
        have : NeZero p := ⟨hp.ne_zero⟩
        have h := index_Gamma0_mul_prod p
        rw [hp.primeFactors, Finset.prod_singleton, Finset.prod_singleton, mul_comm p] at h
        exact Nat.eq_of_mul_eq_mul_right hp.pos h

    lemma index_Gamma0_of (N m : ℕ) [NeZero N]
            (h : m * ∏ p ∈ N.primeFactors, p = N * ∏ p ∈ N.primeFactors, (p + 1)) :
            (Gamma0 N).index = m :=
        Nat.eq_of_mul_eq_mul_right (Finset.prod_pos fun _ hp => Nat.pos_of_mem_primeFactors hp)
            ((index_Gamma0_mul_prod N).trans h.symm)



    /- #### [5.2.6]  Index: Γ0(30) has index 72 and Γ0(210) has index 576 -/

    lemma index_Gamma0_30 : (Gamma0 30).index = 72 :=
        index_Gamma0_of 30 72 (by simp [Nat.primeFactors, Nat.primeFactorsList_ofNat])

    lemma index_Gamma0_210 : (Gamma0 210).index = 576 :=
        index_Gamma0_of 210 576 (by simp [Nat.primeFactors, Nat.primeFactorsList_ofNat])
    end Gamma0Index



/- ### [5.3]  Coset sums: ≤ 48 in weight 8 on Γ0(30), ≤ 0 in weight 0 on Γ0(30) and Γ0(210) -/

namespace ValenceGamma0
    open UpperHalfPlane ModularForm SlashInvariantForm CongruenceSubgroup
    open scoped MatrixGroups Manifold
    variable {k : ℤ}
    attribute [local instance] Fintype.ofFinite



    /- #### [5.3.1]  Coset sum: the inequality with the index inserted -/

    lemma valence_Gamma0_of_index {N m : ℕ} [NeZero N] (hm : (Gamma0 N).index = m)
            (f : SlashInvariantForm (Gamma0 N) k) (hhol : MDiff f)
            (hmer : ∀ g ∈ 𝒮ℒ, ⊥ < orderAtInfty (f ∣[k] g)) (hf : (f : ℍ → ℂ) ≠ 0) :
            ∑ q : 𝒮ℒ ⧸ (Gamma0 N : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ,
                orderAtInfty (quotientFunc f q) ≤ (((k * m / 12 : ℤ) : ℝ) : EReal) := by
        have h := ValenceBound.sum_orderAtInfty_le_Gamma0 f hhol hmer hf
        rwa [hm] at h

    lemma valence_weightZero_of_index {N m : ℕ} [NeZero N] (hm : (Gamma0 N).index = m)
            (f : SlashInvariantForm (Gamma0 N) 0) (hhol : MDiff f)
            (hmer : ∀ g ∈ 𝒮ℒ, ⊥ < orderAtInfty (f ∣[(0 : ℤ)] g)) (hf : (f : ℍ → ℂ) ≠ 0) :
            ∑ q : 𝒮ℒ ⧸ (Gamma0 N : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ,
                orderAtInfty (quotientFunc f q) ≤ 0 := by
        have h := valence_Gamma0_of_index hm f hhol hmer hf
        simpa using h



    /- #### [5.3.2]  Weight 0: the coset sum on Γ0(30) and on Γ0(210) is at most 0 -/

    lemma valence_weightZero_Gamma0_30 (f : SlashInvariantForm (Gamma0 30) 0) (hhol : MDiff f)
            (hmer : ∀ g ∈ 𝒮ℒ, ⊥ < orderAtInfty (f ∣[(0 : ℤ)] g)) (hf : (f : ℍ → ℂ) ≠ 0) :
            ∑ q : 𝒮ℒ ⧸ (Gamma0 30 : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ,
                orderAtInfty (quotientFunc f q) ≤ 0 :=
        valence_weightZero_of_index Gamma0Index.index_Gamma0_30 f hhol hmer hf

    lemma valence_weightZero_Gamma0_210 (f : SlashInvariantForm (Gamma0 210) 0) (hhol : MDiff f)
            (hmer : ∀ g ∈ 𝒮ℒ, ⊥ < orderAtInfty (f ∣[(0 : ℤ)] g)) (hf : (f : ℍ → ℂ) ≠ 0) :
            ∑ q : 𝒮ℒ ⧸ (Gamma0 210 : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ,
                orderAtInfty (quotientFunc f q) ≤ 0 :=
        valence_weightZero_of_index Gamma0Index.index_Gamma0_210 f hhol hmer hf



    /- #### [5.3.3]  Weight 8 on Γ0(30): a form is determined by its coefficients of q^0 to q^48 -/

    lemma valence_weightEight_Gamma0_30 (f : SlashInvariantForm (Gamma0 30) 8) (hhol : MDiff f)
            (hmer : ∀ g ∈ 𝒮ℒ, ⊥ < orderAtInfty (f ∣[(8 : ℤ)] g)) (hf : (f : ℍ → ℂ) ≠ 0) :
            ∑ q : 𝒮ℒ ⧸ (Gamma0 30 : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ,
                orderAtInfty (quotientFunc f q) ≤ 48 := by
        have h := valence_Gamma0_of_index Gamma0Index.index_Gamma0_30 f hhol hmer hf
        norm_num at h
        exact_mod_cast h

    lemma sturm_weightEight_Gamma0_30 (f : ModularForm (Gamma0 30) 8)
            (hf : (48 : ℕ∞) < (qExpansion 1 f).order) : f = 0 := by
        apply ValenceBound.sturm_bound_Gamma0 f
        rw [Gamma0Index.index_Gamma0_30]
        exact_mod_cast hf

    lemma eq_of_coeff_weightEight_Gamma0_30 {f g : ModularForm (Gamma0 30) 8}
            (hfg : ∀ n ≤ 48, PowerSeries.coeff n (qExpansion 1 f) =
                PowerSeries.coeff n (qExpansion 1 g)) : f = g := by
        apply ValenceBound.eq_of_qExpansion_coeff_eq_Gamma0
        rw [Gamma0Index.index_Gamma0_30]
        exact hfg
    end ValenceGamma0



/- ### [5.4]  Transformation law of η: η(γτ) = ε (cτ + d)^(1/2) η(τ) with ε^24 = 1 -/

namespace EtaMultiplier
    open Complex ModularForm CongruenceSubgroup
    open UpperHalfPlane hiding I
    open scoped Real MatrixGroups



    /- #### [5.4.1]  Square root: for Re z > 0, z^(1/2) is the root with positive real part -/

    lemma cpow_half_eq_sqrt (z : ℂ) : z ^ (1 / 2 : ℂ) = Complex.sqrt z := by
        rw [Complex.sqrt, one_div]

    lemma re_cpow_half_pos {z : ℂ} (hz : 0 < z.re) : 0 < (z ^ (1 / 2 : ℂ)).re := by
        rw [one_div, cpow_inv_two_re]
        apply Real.sqrt_pos.mpr
        have h : 0 ≤ ‖z‖ := norm_nonneg z
        linarith

    lemma eq_cpow_half {z w : ℂ} (hz : 0 < z.re) (hw : 0 < w.re) (h : w ^ 2 = z) :
        w = z ^ (1 / 2 : ℂ) := by
        have hs := re_cpow_half_pos hz
        have hsum : w + z ^ (1 / 2 : ℂ) ≠ 0 := by
            intro h0
            have h1 := congrArg Complex.re h0
            simp only [add_re, zero_re] at h1
            linarith
        have hprod : (w - z ^ (1 / 2 : ℂ)) * (w + z ^ (1 / 2 : ℂ)) = 0 := by
            linear_combination h - cpow_half_sq z
        rcases mul_eq_zero.mp hprod with h1 | h1
        · exact sub_eq_zero.mp h1
        · exact absurd h1 hsum

    lemma re_neg_I_mul {τ : ℂ} : (-I * τ).re = τ.im := by
        simp

    lemma re_cpow_half_neg_I_mul_pos {τ : ℂ} (hτ : 0 < τ.im) :
        0 < ((-I * τ) ^ (1 / 2 : ℂ)).re := by
        apply re_cpow_half_pos
        rw [re_neg_I_mul]
        exact hτ



    /- #### [5.4.2]  Inversion: η(−1/τ) = (−iτ)^(1/2) η(τ) -/

    lemma ne_zero_of_im_pos {τ : ℂ} (hτ : 0 < τ.im) : τ ≠ 0 := by
        intro h
        rw [h, zero_im] at hτ
        exact lt_irrefl 0 hτ

    lemma log_neg_I_mul {τ : ℂ} (hτ : 0 < τ.im) : log (-I * τ) = log τ - π / 2 * I := by
        have h1 := arg_nonneg_iff.mpr hτ.le
        have h2 := arg_le_pi τ
        have hmem : arg (-I) + arg τ ∈ Set.Ioc (-π) π := by
            rw [arg_neg_I]
            exact Set.mem_Ioc.mpr ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
        rw [(log_mul_eq_add_log_iff (neg_ne_zero.mpr I_ne_zero) (ne_zero_of_im_pos hτ)).mpr hmem,
            log_neg_I]
        ring

    lemma eta_neg_inv {τ : ℂ} (hτ : 0 < τ.im) : η (-1 / τ) = (-I * τ) ^ (1 / 2 : ℂ) * η τ := by
        have h := eta_comp_eq_csqrt_I_inv hτ
        simp only [Function.comp_apply, Pi.smul_apply, Pi.mul_apply, smul_eq_mul] at h
        rw [h, ← mul_assoc]
        congr 1
        have hw : -I * τ ≠ 0 := mul_ne_zero (neg_ne_zero.mpr I_ne_zero) (ne_zero_of_im_pos hτ)
        rw [sqrt_eq_exp (ne_zero_of_im_pos hτ), sqrt_eq_exp I_ne_zero, cpow_def_of_ne_zero hw,
            log_neg_I_mul hτ, log_I, ← exp_neg, ← exp_add]
        congr 1
        ring



    /- #### [5.4.3]  Translation: η(z + n) = e^(πin/12) η(z) -/

    lemma eta_add_one (z : ℂ) : η (z + 1) = cexp (π * I / 12) * η z := by
        have hq : (fun n : ℕ => 1 - eta_q n (z + 1)) = fun n : ℕ => 1 - eta_q n z := by
            funext n
            rw [eta_q_eq_pow, eta_q_eq_pow, mul_add, mul_one, exp_add, exp_two_pi_mul_I, mul_one]
        have h24 : Function.Periodic.qParam 24 (z + 1) =
            cexp (π * I / 12) * Function.Periodic.qParam 24 z := by
            simp only [Function.Periodic.qParam]
            rw [← exp_add]
            congr 1
            push_cast
            ring
        unfold ModularForm.eta
        rw [hq, h24, mul_assoc]

    lemma eta_add_int (z : ℂ) (n : ℤ) : η (z + n) = cexp (π * I * n / 12) * η z := by
        induction n using Int.induction_on with
        | zero => simp
        | succ k ih =>
            rw [Int.cast_add, Int.cast_one, ← add_assoc, eta_add_one, ih, ← mul_assoc, ← exp_add]
            congr 2
            push_cast
            ring
        | pred k ih =>
            have h := eta_add_one (z + ((-(k : ℤ) - 1 : ℤ) : ℂ))
            rw [show z + ((-(k : ℤ) - 1 : ℤ) : ℂ) + 1 = z + ((-(k : ℤ) : ℤ) : ℂ) by push_cast; ring,
                ih] at h
            have e : η (z + ((-(k : ℤ) - 1 : ℤ) : ℂ)) =
                cexp (-(π * I / 12)) * (cexp (π * I / 12) * η (z + ((-(k : ℤ) - 1 : ℤ) : ℂ))) := by
                rw [← mul_assoc, ← exp_add, neg_add_cancel, exp_zero, one_mul]
            rw [e, ← h, ← mul_assoc, ← exp_add]
            congr 2
            push_cast
            ring

    lemma eta_natCast_mul_ne_zero {d : ℕ} (hd : 0 < d) {τ : ℂ} (hτ : 0 < τ.im) :
        η ((d : ℂ) * τ) ≠ 0 := by
        apply eta_ne_zero
        show 0 < ((d : ℂ) * τ).im
        rw [show ((d : ℂ)) = ((d : ℝ) : ℂ) by norm_cast, im_ofReal_mul]
        positivity



    /- #### [5.4.4]  Möbius map: the Möbius map of γ and the factor cτ + d -/

    noncomputable def moebiusTransformation (γ : SL(2, ℤ)) (τ : ℂ) : ℂ :=
        ((γ 0 0 : ℂ) * τ + γ 0 1) / ((γ 1 0 : ℂ) * τ + γ 1 1)

    noncomputable def automorphyFactor (γ : SL(2, ℤ)) (τ : ℂ) : ℂ := (γ 1 0 : ℂ) * τ + γ 1 1

    lemma automorphyFactor_ne_zero (γ : SL(2,
        ℤ)) {τ : ℂ} (hτ : 0 < τ.im) : automorphyFactor γ τ ≠ 0 := by
        have h := denom_ne_zero (γ : GL (Fin 2) ℝ) (UpperHalfPlane.mk τ hτ)
        rw [ModularGroup.denom_apply] at h
        simpa [automorphyFactor] using h

    lemma continuous_automorphyFactor (γ : SL(2, ℤ)) : Continuous (automorphyFactor γ) :=
        (continuous_const.mul continuous_id).add continuous_const

    lemma continuousAt_moebiusTransformation (γ : SL(2,
        ℤ)) {τ : ℂ} (hτ : 0 < τ.im) : ContinuousAt (moebiusTransformation γ) τ := by
        have h1 : Continuous fun σ : ℂ ↦ (γ 0 0 : ℂ) * σ + γ 0 1 :=
            (continuous_const.mul continuous_id).add continuous_const
        exact h1.continuousAt.div (continuous_automorphyFactor γ).continuousAt (automorphyFactor_ne_zero γ hτ)

    lemma coe_smul_eq (γ : SL(2, ℤ)) (z : ℍ) : ((γ • z : ℍ) : ℂ) = moebiusTransformation γ z := by
        rw [coe_specialLinearGroup_apply, moebiusTransformation]
        simp

    lemma moebiusTransformation_im_pos (γ : SL(2, ℤ)) {τ : ℂ} (hτ : 0 < τ.im) : 0 < (moebiusTransformation γ τ).im := by
        have h := (γ • UpperHalfPlane.mk τ hτ).im_pos
        rw [← UpperHalfPlane.coe_im, coe_smul_eq, UpperHalfPlane.coe_mk] at h
        exact h



    /- #### [5.4.5]  Transformation law: η(γτ)^24 = (cτ + d)^12 η(τ)^24 -/

    lemma eta_pow24_smul (γ : SL(2, ℤ)) (z : ℍ) :
            η ((γ • z : ℍ) : ℂ) ^ 24 = automorphyFactor γ z ^ 12 * η z ^ 24 := by
        have h := congr_fun (SlashInvariantForm.slash_action_generators_SL2Z
            discriminant_S_invariant discriminant_T_invariant γ) z
        rw [SL_slash_apply, ModularGroup.denom_apply] at h
        change η ((γ • z : ℍ) : ℂ) ^ 24 * automorphyFactor γ z ^ (-12 : ℤ) = η z ^ 24 at h
        have hd : automorphyFactor γ z ≠ 0 := automorphyFactor_ne_zero γ z.im_pos
        rw [zpow_neg, zpow_ofNat] at h
        field_simp at h
        linear_combination h



    /- #### [5.4.6]  Continuity: (cτ + d)^(1/2) is continuous and nonzero for Im τ > 0 -/

    lemma continuousAt_sqrt_automorphyFactor (γ : SL(2, ℤ)) {τ : ℂ} (hτ : 0 < τ.im) :
            ContinuousAt (fun σ ↦ automorphyFactor γ σ ^ (1 / 2 : ℂ)) τ := by
        by_cases hc : γ 1 0 = 0
        next =>
            have e : (fun σ ↦ automorphyFactor γ σ ^ (1 / 2 : ℂ))
                = fun _ ↦ (γ 1 1 : ℂ) ^ (1 / 2 : ℂ) := by
                funext σ
                simp [automorphyFactor, hc]
            rw [e]
            exact continuousAt_const
        have hs : automorphyFactor γ τ ∈ slitPlane := by
            apply mem_slitPlane_iff.mpr
            right
            simp [automorphyFactor, hc, hτ.ne']
        exact ContinuousAt.cpow (continuous_automorphyFactor γ).continuousAt continuousAt_const hs

    lemma continuousAt_eta {τ : ℂ} (hτ : 0 < τ.im) : ContinuousAt η τ :=
        (differentiableAt_eta_of_mem_upperHalfPlaneSet (z := τ) hτ).continuousAt

    lemma sqrt_automorphyFactor_ne_zero (γ : SL(2,
        ℤ)) {τ : ℂ} (hτ : 0 < τ.im) : automorphyFactor γ τ ^ (1 / 2 : ℂ) ≠ 0 := by
        rw [Ne, cpow_eq_zero_iff]
        exact fun h ↦ automorphyFactor_ne_zero γ hτ h.1

    lemma sqrt_automorphyFactor_pow24 (γ : SL(2,
        ℤ)) (τ : ℂ) : (automorphyFactor γ τ ^ (1 / 2 : ℂ)) ^ 24 = automorphyFactor γ τ ^ 12 := by
        rw [show (24 : ℕ) = 2 * 12 by norm_num, pow_mul, cpow_half_sq]

    lemma eta_moebiusTransformation_pow24 (γ : SL(2, ℤ)) {τ : ℂ} (hτ : 0 < τ.im) :
            η (moebiusTransformation γ τ) ^ 24 = automorphyFactor γ τ ^ 12 * η τ ^ 24 := by
        have h := eta_pow24_smul γ (UpperHalfPlane.mk τ hτ)
        rwa [coe_smul_eq, UpperHalfPlane.coe_mk] at h



    /- #### [5.4.7]  Multiplier: exactly one ε has η(γτ) = ε (cτ + d)^(1/2) η(τ), and ε^24 = 1 -/

    lemma finite_roots24 : {w : ℂ | w ^ 24 = 1}.Finite := by
        apply (Polynomial.nthRoots 24 (1 : ℂ)).toFinset.finite_toSet.subset
        intro w hw
        simpa [Polynomial.mem_nthRoots] using hw

    lemma exists_multiplier (γ : SL(2, ℤ)) : ∃ ε : ℂ, ε ^ 24 = 1 ∧ ∀ τ : ℂ, 0 < τ.im →
            η (moebiusTransformation γ τ) = ε * automorphyFactor γ τ ^ (1 / 2 : ℂ) * η τ := by
        have hden : ∀ τ : ℂ, 0 < τ.im → automorphyFactor γ τ ^ (1 / 2 : ℂ) * η τ ≠ 0 := fun τ hτ ↦
            mul_ne_zero (sqrt_automorphyFactor_ne_zero γ hτ) (eta_ne_zero (z := τ) hτ)
        have hmaps : Set.MapsTo (fun τ ↦ η (moebiusTransformation γ τ) / (automorphyFactor γ τ ^ (1 / 2 : ℂ)
            * η τ))
                {τ : ℂ | 0 < τ.im} {w : ℂ | w ^ 24 = 1} := by
            intro τ hτ
            have hτ' : 0 < τ.im := hτ
            have h3 : automorphyFactor γ τ ^ 12
                * η τ ^ 24 ≠ 0 := mul_ne_zero (pow_ne_zero _ (automorphyFactor_ne_zero γ hτ'))
                (pow_ne_zero _ (eta_ne_zero (z := τ) hτ'))
            show (η (moebiusTransformation γ τ) / (automorphyFactor γ τ ^ (1 / 2 : ℂ) * η τ)) ^ 24 = 1
            rw [div_pow, mul_pow, eta_moebiusTransformation_pow24 γ hτ', sqrt_automorphyFactor_pow24 γ τ]
            exact div_self h3
        have hcont : ContinuousOn (fun τ ↦ η (moebiusTransformation γ τ) / (automorphyFactor γ τ ^ (1 / 2 : ℂ)
            * η τ))
                {τ : ℂ | 0 < τ.im} := by
            intro τ hτ
            have hτ' : 0 < τ.im := hτ
            apply ContinuousAt.continuousWithinAt
            have hη : ContinuousAt (fun σ ↦ η (moebiusTransformation γ σ)) τ :=
                (continuousAt_eta (moebiusTransformation_im_pos γ hτ')).comp (continuousAt_moebiusTransformation γ hτ')
            exact hη.div ((continuousAt_sqrt_automorphyFactor γ hτ').mul (continuousAt_eta hτ')) (hden τ hτ')
        have hI : (0 : ℝ) < I.im := by simp
        refine ⟨η (moebiusTransformation γ I) / (automorphyFactor γ I ^ (1 / 2 : ℂ) * η I), hmaps hI,
            fun τ hτ ↦ ?_⟩
        have e := (convex_halfSpace_im_gt 0).isPreconnected.constant_of_mapsTo
            finite_roots24.isDiscrete hcont hmaps (show τ ∈ {τ : ℂ | 0 < τ.im} from hτ)
            (show I ∈ {τ : ℂ | 0 < τ.im} from hI)
        rw [div_eq_iff (hden τ hτ)] at e
        rw [e]
        ring

    theorem eta_multiplier_exists (γ : SL(2, ℤ)) : ∃ ε : ℂ, ε ^ 24 = 1 ∧ ∀ τ : ℂ, 0 < τ.im →
            η (((γ 0 0 : ℂ) * τ + γ 0 1) / ((γ 1 0 : ℂ) * τ + γ 1 1)) =
                ε * ((γ 1 0 : ℂ) * τ + γ 1 1) ^ (1 / 2 : ℂ) * η τ :=
        exists_multiplier γ

    lemma multiplier_unique {γ : SL(2, ℤ)} {ε ε' : ℂ}
            (h : ∀ τ : ℂ, 0 < τ.im → η (moebiusTransformation γ τ) = ε * automorphyFactor γ τ ^ (1 / 2 : ℂ) * η τ)
            (h' : ∀ τ : ℂ, 0 < τ.im → η (moebiusTransformation γ τ) = ε' * automorphyFactor γ τ ^ (1 / 2 : ℂ)
                * η τ) :
            ε = ε' := by
        have hI : (0 : ℝ) < I.im := by simp
        have e := (h I hI).symm.trans (h' I hI)
        rw [mul_assoc, mul_assoc] at e
        exact mul_right_cancel₀ (mul_ne_zero (sqrt_automorphyFactor_ne_zero γ hI) (eta_ne_zero (z := I) hI)) e

    noncomputable def etaMultiplier (γ : SL(2, ℤ)) : ℂ := Classical.choose (exists_multiplier γ)

    lemma etaMultiplier_pow24 (γ : SL(2, ℤ)) : etaMultiplier γ ^ 24 = 1 :=
        (Classical.choose_spec (exists_multiplier γ)).1

    lemma eta_moebiusTransformation_eq (γ : SL(2, ℤ)) {τ : ℂ} (hτ : 0 < τ.im) :
            η (moebiusTransformation γ τ) = etaMultiplier γ * automorphyFactor γ τ ^ (1 / 2 : ℂ) * η τ :=
        (Classical.choose_spec (exists_multiplier γ)).2 τ hτ



    /- #### [5.4.8]  Multiplier: for c > 0, η(γτ) = ε (−i(cτ + d))^(1/2) η(τ) with ε^24 = 1 -/

    lemma eta_multiplier_neg_I {γ : SL(2, ℤ)} (hc : 0 < γ 1 0) : ∃ ε : ℂ, ε ^ 24 = 1 ∧
            ∀ τ : ℂ, 0 < τ.im → η (((γ 0 0 : ℂ) * τ + γ 0 1) / ((γ 1 0 : ℂ) * τ + γ 1 1)) =
                ε * (-I * ((γ 1 0 : ℂ) * τ + γ 1 1)) ^ (1 / 2 : ℂ) * η τ := by
        have hpow : (etaMultiplier γ * cexp (π * I / 4)) ^ 24 = 1 := by
            rw [mul_pow, etaMultiplier_pow24, one_mul, ← Complex.exp_nat_mul,
                Complex.exp_eq_one_iff]
            exact ⟨3, by push_cast; ring⟩
        refine ⟨etaMultiplier γ * cexp (π * I / 4), hpow, fun τ hτ ↦ ?_⟩
        have hj : 0 < (automorphyFactor γ τ).im := by
            simp only [automorphyFactor, add_im, mul_im, intCast_re, intCast_im, zero_mul, add_zero]
            exact mul_pos (by exact_mod_cast hc) hτ
        have hlog := log_neg_I_mul hj
        have hne : -I
            * automorphyFactor γ τ ≠ 0 := mul_ne_zero (neg_ne_zero.mpr I_ne_zero) (automorphyFactor_ne_zero γ hτ)
        have e : (-I * automorphyFactor γ τ) ^ (1 / 2 : ℂ) = cexp (-(π * I / 4))
            * automorphyFactor γ τ ^ (1 / 2 : ℂ) := by
            rw [cpow_def_of_ne_zero hne, cpow_def_of_ne_zero (automorphyFactor_ne_zero γ hτ), hlog,
                ← Complex.exp_add]
            exact congrArg cexp (by ring)
        have e1 : cexp (π * I / 4) * cexp (-(π * I / 4)) = 1 := by
            rw [← Complex.exp_add]
            simp
        show η (moebiusTransformation γ τ) = etaMultiplier γ * cexp (π * I / 4) * (-I
            * automorphyFactor γ τ) ^ (1 / 2 : ℂ) * η τ
        rw [eta_moebiusTransformation_eq γ hτ, e]
        linear_combination (-(etaMultiplier γ * automorphyFactor γ τ ^ (1 / 2 : ℂ) * η τ)) * e1



    /- #### [5.4.9]  Multiplier: ε(T) = e^(πi/12) and ε(S) = e^(−πi/4) -/

    lemma etaMultiplier_T : etaMultiplier ModularGroup.T = cexp (π * I / 12) := by
        apply multiplier_unique (fun τ hτ ↦ eta_moebiusTransformation_eq ModularGroup.T hτ)
        intro τ _
        simp [moebiusTransformation, automorphyFactor, ModularGroup.T, eta_add_one]

    lemma cpow_half_I : I ^ (1 / 2 : ℂ) = cexp (π * I / 4) := by
        rw [cpow_def_of_ne_zero I_ne_zero, log_I]
        exact congrArg cexp (by ring)

    lemma etaMultiplier_S : etaMultiplier ModularGroup.S = cexp (-(π * I / 4)) := by
        apply multiplier_unique (fun τ hτ ↦ eta_moebiusTransformation_eq ModularGroup.S hτ)
        intro τ hτ
        have h := eta_comp_eq_csqrt_I_inv (show τ ∈ upperHalfPlaneSet from hτ)
        have e : moebiusTransformation ModularGroup.S τ = -1 / τ := by
            simp [moebiusTransformation, ModularGroup.S]
        have e2 : automorphyFactor ModularGroup.S τ = τ := by
            simp [automorphyFactor, ModularGroup.S]
        rw [e, e2]
        rw [show η (-1 / τ) = (η ∘ (-1 / ·)) τ from rfl, h]
        simp only [Pi.smul_apply, Pi.mul_apply, smul_eq_mul]
        rw [← cpow_half_eq_sqrt, ← cpow_half_eq_sqrt, cpow_half_I, Complex.exp_neg]
        ring



    /- #### [5.4.10]  Multiplier: ε(γ₁γ₂) = ± ε(γ₁) ε(γ₂) -/

    lemma moebiusTransformation_mul (γ₁ γ₂ : SL(2, ℤ)) {τ : ℂ} (hτ : 0 < τ.im) :
            moebiusTransformation (γ₁ * γ₂) τ = moebiusTransformation γ₁ (moebiusTransformation γ₂ τ) := by
        have h := congrArg (fun z : ℍ ↦ (z : ℂ)) (mul_smul γ₁ γ₂ (UpperHalfPlane.mk τ hτ))
        rw [coe_smul_eq, coe_smul_eq, coe_smul_eq, UpperHalfPlane.coe_mk] at h
        exact h

    lemma automorphyFactor_mul (γ₁ γ₂ : SL(2, ℤ)) {τ : ℂ} (hτ : 0 < τ.im) :
            automorphyFactor (γ₁ * γ₂) τ = automorphyFactor γ₁ (moebiusTransformation γ₂ τ)
                * automorphyFactor γ₂ τ := by
        have h := automorphyFactor_ne_zero γ₂ hτ
        simp only [automorphyFactor, moebiusTransformation] at h ⊢
        simp only [Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two]
        push_cast
        field_simp
        ring

    lemma etaMultiplier_mul (γ₁ γ₂ : SL(2, ℤ)) :
            etaMultiplier (γ₁ * γ₂) = etaMultiplier γ₁ * etaMultiplier γ₂ ∨
                etaMultiplier (γ₁ * γ₂) = -(etaMultiplier γ₁ * etaMultiplier γ₂) := by
        have hI : (0 : ℝ) < I.im := by simp
        have hw := moebiusTransformation_im_pos γ₂ hI
        have e := eta_moebiusTransformation_eq (γ₁ * γ₂) hI
        rw [moebiusTransformation_mul γ₁ γ₂ hI, eta_moebiusTransformation_eq γ₁ hw, eta_moebiusTransformation_eq γ₂ hI] at e
        have hη := eta_ne_zero (z := I) hI
        have e2 : etaMultiplier (γ₁ * γ₂) * automorphyFactor (γ₁ * γ₂) I ^ (1 / 2 : ℂ) =
                etaMultiplier γ₁ * etaMultiplier γ₂
                    * (automorphyFactor γ₁ (moebiusTransformation γ₂ I) ^ (1 / 2 : ℂ) *
                    automorphyFactor γ₂ I ^ (1 / 2 : ℂ)) := by
            apply mul_right_cancel₀ hη
            linear_combination -e
        have e3 := congrArg (· ^ 2) e2
        simp only [mul_pow, cpow_half_sq] at e3
        rw [automorphyFactor_mul γ₁ γ₂ hI] at e3
        have hj : automorphyFactor γ₁ (moebiusTransformation γ₂ I) * automorphyFactor γ₂ I ≠ 0 :=
            mul_ne_zero (automorphyFactor_ne_zero γ₁ hw) (automorphyFactor_ne_zero γ₂ hI)
        have e4 : etaMultiplier (γ₁ * γ₂) ^ 2 = (etaMultiplier γ₁ * etaMultiplier γ₂) ^ 2 := by
            apply mul_right_cancel₀ hj
            linear_combination e3
        exact sq_eq_sq_iff_eq_or_eq_neg.mp e4



    /- #### [5.4.11]  Transformation law: η(δγτ) = ε (cτ + d)^(1/2) η(δτ), ε^24 = 1, for δ ∣ c -/

    lemma eta_mul_transform (γ : SL(2, ℤ)) {δ : ℕ} (hδ : 0 < δ) (hdvd : (δ : ℤ) ∣ γ 1 0) :
            ∃ ε : ℂ, ε ^ 24 = 1 ∧ ∀ τ : ℂ, 0 < τ.im →
                η (δ * moebiusTransformation γ τ) = ε * automorphyFactor γ τ ^ (1 / 2 : ℂ) * η (δ * τ) := by
        obtain ⟨m, hm⟩ := hdvd
        have hdet : γ 0 0 * γ 1 1 - γ 0 1 * γ 1 0 = 1 := by
            rw [← Matrix.det_fin_two]
            exact γ.2
        rw [hm] at hdet
        obtain ⟨ε, hε, h⟩ := exists_multiplier ⟨!![γ 0 0, γ 0 1 * δ; m, γ 1 1], by
            rw [Matrix.det_fin_two_of]
            linear_combination hdet⟩
        refine ⟨ε, hε, fun τ hτ ↦ ?_⟩
        have hδτ : 0 < ((δ : ℂ) * τ).im := by
            rw [show ((δ : ℂ)) = ((δ : ℝ) : ℂ) by norm_cast, im_ofReal_mul]
            positivity
        have h1 := h (δ * τ) hδτ
        have e1 : (δ : ℂ) * moebiusTransformation γ τ = ((γ 0 0 : ℂ) * (δ * τ) + ((γ 0 1 * δ : ℤ) : ℂ)) /
                ((m : ℂ) * (δ * τ) + γ 1 1) := by
            simp only [moebiusTransformation, hm]
            push_cast
            rw [mul_div_assoc']
            exact congrArg₂ HDiv.hDiv (by ring) (by ring)
        have e2 : automorphyFactor γ τ = (m : ℂ) * (δ * τ) + γ 1 1 := by
            simp only [automorphyFactor, hm]
            push_cast
            ring
        rw [e1, e2]
        exact h1

    lemma dvd_of_mem_Gamma0 {N : ℕ} {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 N) {δ : ℕ}
            (hδ : δ ∣ N) : (δ : ℤ) ∣ γ 1 0 := by
        have h := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (Gamma0_mem.mp hγ)
        exact (Int.natCast_dvd_natCast.mpr hδ).trans h



    /- #### [5.4.12]  Eta quotients: under Γ0(N), a 24th root of unity times a power of √(cτ+d) -/

    noncomputable def etaQuotient (N : ℕ) (r : ℕ → ℤ) (τ : ℂ) : ℂ :=
        ∏ δ ∈ N.divisors, η (δ * τ) ^ r δ

    lemma prod_zpow_const {s : Finset ℕ} {a : ℂ} (ha : a ≠ 0) (r : ℕ → ℤ) :
            ∏ δ ∈ s, a ^ r δ = a ^ (∑ δ ∈ s, r δ) := by
        induction s using Finset.induction_on with
        | empty => simp
        | insert x s hx ih => rw [Finset.prod_insert hx, Finset.sum_insert hx, ih, zpow_add₀ ha]

    lemma etaQuotient_transform {N : ℕ} (r : ℕ → ℤ) {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 N) :
            ∃ χ : ℂ, χ ^ 24 = 1 ∧ ∀ τ : ℂ, 0 < τ.im →
                etaQuotient N r (moebiusTransformation γ τ) =
                    χ * (automorphyFactor γ τ ^ (1 / 2 : ℂ)) ^ (∑ δ ∈ N.divisors, r δ)
                        * etaQuotient N r τ := by
        have h : ∀ δ ∈ N.divisors, ∃ ε : ℂ, ε ^ 24 = 1 ∧ ∀ τ : ℂ, 0 < τ.im →
                η (δ * moebiusTransformation γ τ) = ε * automorphyFactor γ τ ^ (1 / 2 : ℂ) * η (δ
                    * τ) := fun δ hδ ↦
            eta_mul_transform γ (Nat.pos_of_mem_divisors hδ)
                (dvd_of_mem_Gamma0 hγ (Nat.dvd_of_mem_divisors hδ))
        choose! ε hε1 hε2 using h
        have hpow : (∏ δ ∈ N.divisors, ε δ ^ r δ) ^ 24 = 1 := by
            rw [← Finset.prod_pow]
            apply Finset.prod_eq_one
            intro δ hδ
            rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, hε1 δ hδ, one_zpow]
        refine ⟨∏ δ ∈ N.divisors, ε δ ^ r δ, hpow, fun τ hτ ↦ ?_⟩
        have e : ∀ δ ∈ N.divisors, η (δ * moebiusTransformation γ τ) ^ r δ =
                ε δ ^ r δ * (automorphyFactor γ τ ^ (1 / 2 : ℂ)) ^ r δ * η (δ
                    * τ) ^ r δ := fun δ hδ ↦ by
            rw [hε2 δ hδ τ hτ, mul_zpow, mul_zpow]
        unfold etaQuotient
        rw [Finset.prod_congr rfl e, Finset.prod_mul_distrib, Finset.prod_mul_distrib,
            prod_zpow_const (sqrt_automorphyFactor_ne_zero γ hτ)]

    lemma etaQuotient_transform_of_sum_zero {N : ℕ} {r : ℕ → ℤ}
            (hr : ∑ δ ∈ N.divisors, r δ = 0) {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 N) :
            ∃ χ : ℂ, χ ^ 24 = 1 ∧ ∀ τ : ℂ, 0 < τ.im →
                etaQuotient N r (((γ 0 0 : ℂ) * τ + γ 0 1) / ((γ 1 0 : ℂ) * τ + γ 1 1)) =
                    χ * etaQuotient N r τ := by
        obtain ⟨χ, hχ, h⟩ := etaQuotient_transform r hγ
        refine ⟨χ, hχ, fun τ hτ ↦ ?_⟩
        have e := h τ hτ
        rw [hr, zpow_zero, mul_one] at e
        exact e

    lemma etaQuotient_pow24_invariant {N : ℕ} {r : ℕ → ℤ}
            (hr : ∑ δ ∈ N.divisors, r δ = 0) {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 N) {τ : ℂ}
            (hτ : 0 < τ.im) :
            etaQuotient N r (((γ 0 0 : ℂ) * τ + γ 0 1) / ((γ 1 0 : ℂ) * τ + γ 1 1)) ^ 24 =
                etaQuotient N r τ ^ 24 := by
        obtain ⟨χ, hχ, h⟩ := etaQuotient_transform_of_sum_zero hr hγ
        rw [h τ hτ, mul_pow, hχ, one_mul]



    /- #### [5.4.13]  Transformation law: w(γτ) = χ w(τ) with χ^24 = 1 for γ in Γ0(30) -/

    lemma eta_mul_transform' (γ : SL(2, ℤ)) (δ : ℕ) (hδ : 0 < δ) (hdvd : (δ : ℤ) ∣ γ 1 0) :
            ∃ ε : ℂ, ε ^ 24 = 1 ∧ ε ≠ 0 ∧ ∀ τ : ℂ, 0 < τ.im →
                η (δ * moebiusTransformation γ τ) = ε * automorphyFactor γ τ ^ (1 / 2 : ℂ) * η (δ * τ) := by
        obtain ⟨ε, hε, h⟩ := eta_mul_transform γ hδ hdvd
        refine ⟨ε, hε, fun h0 ↦ ?_, h⟩
        rw [h0] at hε
        norm_num at hε

    lemma levelThirtyEtaQuotient_transform {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 30) :
            ∃ χ : ℂ, χ ^ 24 = 1 ∧ ∀ τ : ℂ, 0 < τ.im →
                levelThirtyEtaQuotient (((γ 0 0 : ℂ) * τ + γ 0 1) / ((γ 1 0 : ℂ) * τ + γ 1 1)) =
                    χ * levelThirtyEtaQuotient τ := by
        obtain ⟨e1, p1, n1,
            h1⟩ := eta_mul_transform' γ 1 one_pos (dvd_of_mem_Gamma0 hγ (by norm_num))
        obtain ⟨e2, p2, n2,
            h2⟩ := eta_mul_transform' γ 2 two_pos (dvd_of_mem_Gamma0 hγ (by norm_num))
        obtain ⟨e3, p3, n3, h3⟩ :=
            eta_mul_transform' γ 3 (by norm_num) (dvd_of_mem_Gamma0 hγ (by norm_num))
        obtain ⟨e5, p5, n5, h5⟩ :=
            eta_mul_transform' γ 5 (by norm_num) (dvd_of_mem_Gamma0 hγ (by norm_num))
        obtain ⟨e6, p6, n6, h6⟩ :=
            eta_mul_transform' γ 6 (by norm_num) (dvd_of_mem_Gamma0 hγ (by norm_num))
        obtain ⟨e10, p10, n10, h10⟩ :=
            eta_mul_transform' γ 10 (by norm_num) (dvd_of_mem_Gamma0 hγ (by norm_num))
        obtain ⟨e15, p15, n15, h15⟩ :=
            eta_mul_transform' γ 15 (by norm_num) (dvd_of_mem_Gamma0 hγ (by norm_num))
        obtain ⟨e30, p30, n30, h30⟩ :=
            eta_mul_transform' γ 30 (by norm_num) (dvd_of_mem_Gamma0 hγ (by norm_num))
        have hpow : (e1 * e2 * e15 * e30 / (e3 * e5 * e6 * e10)) ^ 24 = 1 := by
            simp only [div_pow, mul_pow, p1, p2, p3, p5, p6, p10, p15, p30]
            norm_num
        refine ⟨e1 * e2 * e15 * e30 / (e3 * e5 * e6 * e10), hpow, fun τ hτ ↦ ?_⟩
        have q1 := h1 τ hτ
        have q2 := h2 τ hτ
        have q3 := h3 τ hτ
        have q5 := h5 τ hτ
        have q6 := h6 τ hτ
        have q10 := h10 τ hτ
        have q15 := h15 τ hτ
        have q30 := h30 τ hτ
        simp only [Nat.cast_one, one_mul] at q1
        push_cast at q2 q3 q5 q6 q10 q15 q30
        have s0 := sqrt_automorphyFactor_ne_zero γ hτ
        have u3 := eta_natCast_mul_ne_zero (d := 3) (by norm_num) hτ
        have u5 := eta_natCast_mul_ne_zero (d := 5) (by norm_num) hτ
        have u6 := eta_natCast_mul_ne_zero (d := 6) (by norm_num) hτ
        have u10 := eta_natCast_mul_ne_zero (d := 10) (by norm_num) hτ
        push_cast at u3 u5 u6 u10
        show η (moebiusTransformation γ τ) * η (2 * moebiusTransformation γ τ) * η (15 * moebiusTransformation γ τ) * η (30 * moebiusTransformation γ τ) /
                (η (3 * moebiusTransformation γ τ) * η (5 * moebiusTransformation γ τ) * η (6 * moebiusTransformation γ τ) * η (10
                    * moebiusTransformation γ τ)) =
            _ * (η τ * η (2 * τ) * η (15 * τ) * η (30 * τ) /
                (η (3 * τ) * η (5 * τ) * η (6 * τ) * η (10 * τ)))
        rw [q1, q2, q3, q5, q6, q10, q15, q30]
        field_simp
    end EtaMultiplier



/- ### [5.5]  Towards Lemma 4.2: w^24 is holomorphic, invariant under Γ0(30) and not zero -/

namespace LevelThirtyInvariance
    open Complex ModularForm CongruenceSubgroup SlashInvariantForm
    open UpperHalfPlane hiding I
    open scoped MatrixGroups Manifold
    attribute [local instance] Fintype.ofFinite



    /- #### [5.5.1]  Invariant forms: a Γ0(N)-invariant function is a form of weight 0 -/

    def ofInvariant (N : ℕ) (f : ℂ → ℂ)
            (hf : ∀ γ ∈ Gamma0 N, ∀ τ : ℂ, 0 < τ.im → f (EtaMultiplier.moebiusTransformation γ τ) = f τ) :
            SlashInvariantForm (Gamma0 N) 0 where
        toFun z := f z
        slash_action_eq' γ hγ := by
            obtain ⟨g, hg, rfl⟩ := Subgroup.mem_map.mp hγ
            have h : (fun z : ℍ ↦ f z) ∣[(0 : ℤ)] g = fun z : ℍ ↦ f z := by
                funext z
                rw [SL_slash_apply, zpow_neg, zpow_zero, inv_one, mul_one,
                    EtaMultiplier.coe_smul_eq]
                exact hf g hg z z.im_pos
            exact h

    lemma coe_ofInvariant (N : ℕ) (f : ℂ → ℂ)
            (hf : ∀ γ ∈ Gamma0 N, ∀ τ : ℂ, 0 < τ.im → f (EtaMultiplier.moebiusTransformation γ τ) = f τ) (z : ℍ) :
            ofInvariant N f hf z = f z :=
        rfl

    lemma mdiff_of_differentiableOn {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f {z : ℂ | 0 < z.im}) :
            MDiff (fun z : ℍ ↦ f z) := by
        rw [UpperHalfPlane.mdifferentiable_iff]
        refine hf.congr fun z hz ↦ ?_
        simp [Function.comp_apply, ofComplex_apply_of_im_pos hz]



    /- #### [5.5.2]  Holomorphy: η(c τ) is holomorphic on the upper half plane -/

    lemma im_ofNat_mul_pos (n : ℕ) [n.AtLeastTwo] {τ : ℂ} (hτ : 0 < τ.im) :
            0 < ((OfNat.ofNat n : ℂ) * τ).im := by
        rw [show (OfNat.ofNat n : ℂ) = ((OfNat.ofNat n : ℝ) : ℂ) by norm_cast, im_ofReal_mul]
        exact mul_pos Nat.ofNat_pos hτ

    lemma differentiableAt_eta_mul {c τ : ℂ} (h : 0 < (c * τ).im) :
            DifferentiableAt ℂ (fun σ ↦ η (c * σ)) τ :=
        (differentiableAt_eta_of_mem_upperHalfPlaneSet (z := c * τ) h).comp τ
            (differentiableAt_id.const_mul c)



    /- #### [5.5.3]  Invariance: w is holomorphic, and w(γτ)^24 = w(τ)^24 for γ in Γ0(30) -/

    lemma differentiableAt_levelThirtyEtaQuotient {τ : ℂ} (hτ : 0 < τ.im) :
            DifferentiableAt ℂ levelThirtyEtaQuotient τ := by
        have h1 := differentiableAt_eta_of_mem_upperHalfPlaneSet (z := τ) hτ
        have h2 := differentiableAt_eta_mul (im_ofNat_mul_pos 2 hτ)
        have h3 := differentiableAt_eta_mul (im_ofNat_mul_pos 3 hτ)
        have h5 := differentiableAt_eta_mul (im_ofNat_mul_pos 5 hτ)
        have h6 := differentiableAt_eta_mul (im_ofNat_mul_pos 6 hτ)
        have h10 := differentiableAt_eta_mul (im_ofNat_mul_pos 10 hτ)
        have h15 := differentiableAt_eta_mul (im_ofNat_mul_pos 15 hτ)
        have h30 := differentiableAt_eta_mul (im_ofNat_mul_pos 30 hτ)
        have u3 := eta_ne_zero (z := 3 * τ) (im_ofNat_mul_pos 3 hτ)
        have u5 := eta_ne_zero (z := 5 * τ) (im_ofNat_mul_pos 5 hτ)
        have u6 := eta_ne_zero (z := 6 * τ) (im_ofNat_mul_pos 6 hτ)
        have u10 := eta_ne_zero (z := 10 * τ) (im_ofNat_mul_pos 10 hτ)
        show DifferentiableAt ℂ (fun σ ↦ η σ * η (2 * σ) * η (15 * σ) * η (30 * σ) /
            (η (3 * σ) * η (5 * σ) * η (6 * σ) * η (10 * σ))) τ
        exact (((h1.mul h2).mul h15).mul h30).div (((h3.mul h5).mul h6).mul h10)
            (mul_ne_zero (mul_ne_zero (mul_ne_zero u3 u5) u6) u10)

    lemma levelThirtyEtaQuotient_pow24_invariant :
            ∀ γ ∈ Gamma0 30, ∀ τ : ℂ, 0 < τ.im →
                levelThirtyEtaQuotient (EtaMultiplier.moebiusTransformation γ τ) ^ 24
                    = levelThirtyEtaQuotient τ ^ 24 := by
        intro γ hγ τ hτ
        obtain ⟨χ, hχ, h⟩ := EtaMultiplier.levelThirtyEtaQuotient_transform hγ
        rw [show EtaMultiplier.moebiusTransformation γ τ = ((γ 0 0 : ℂ) * τ + γ 0 1) / ((γ 1 0 : ℂ) * τ + γ 1 1)
            from rfl, h τ hτ, mul_pow, hχ, one_mul]

    noncomputable def levelThirtyEtaQuotientPower : SlashInvariantForm (Gamma0 30) 0 :=
        ofInvariant 30 (fun τ ↦ levelThirtyEtaQuotient τ ^ 24) levelThirtyEtaQuotient_pow24_invariant

    lemma mdiff_levelThirtyEtaQuotientPower : MDiff levelThirtyEtaQuotientPower :=
        mdiff_of_differentiableOn fun _ hτ ↦ ((differentiableAt_levelThirtyEtaQuotient hτ).pow 24).differentiableWithinAt

    lemma levelThirtyEtaQuotientPower_ne_zero : (levelThirtyEtaQuotientPower : ℍ → ℂ) ≠ 0 := by
        intro h
        have hI : (0 : ℝ) < I.im := by simp
        have e := congr_fun h (UpperHalfPlane.mk I hI)
        have hw : levelThirtyEtaQuotient I ≠ 0 := by
            have u := fun (d : ℕ) (hd : 0 < d) ↦ EtaMultiplier.eta_natCast_mul_ne_zero (d := d) hd hI
            have u1 := u 1 one_pos
            have u2 := u 2 two_pos
            have u3 := u 3 (by norm_num)
            have u5 := u 5 (by norm_num)
            have u6 := u 6 (by norm_num)
            have u10 := u 10 (by norm_num)
            have u15 := u 15 (by norm_num)
            have u30 := u 30 (by norm_num)
            push_cast at u1 u2 u3 u5 u6 u10 u15 u30
            rw [one_mul] at u1
            unfold levelThirtyEtaQuotient
            exact div_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero u1 u2) u15) u30)
                (mul_ne_zero (mul_ne_zero (mul_ne_zero u3 u5) u6) u10)
        exact pow_ne_zero 24 hw e

    lemma valence_levelThirtyEtaQuotientPower
            (hmer : ∀ g ∈ 𝒮ℒ, ⊥ < orderAtInfty (levelThirtyEtaQuotientPower ∣[(0 : ℤ)] g)) :
            ∑ q : 𝒮ℒ ⧸ (Gamma0 30 : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ,
                orderAtInfty (quotientFunc levelThirtyEtaQuotientPower q) ≤ 0 :=
        ValenceGamma0.valence_weightZero_Gamma0_30 levelThirtyEtaQuotientPower mdiff_levelThirtyEtaQuotientPower hmer levelThirtyEtaQuotientPower_ne_zero
    end LevelThirtyInvariance






/-   ## [ 6 ]  The curve C1 and the level-30 function: U(C1(ν)) = (1 + 4X) F30(X) on 1 ≤ ν ≤ 5/3 -/

/-  ### [6.1]  Proposition 2.5, first part: ∑ T30(n) X^n converges for |X| < 1/5 -/

/- #### [6.1.1]  Recurrence of T30: (n+4)³ T30(n+4) is a combination of T30(n), …, T30(n+3) -/

lemma levelThirtyCoefficient_succ (n : ℕ) :
        levelThirtyCoefficient (n + 1)
            = (∑ j ∈ Finset.range (min (n + 1) 4),
                (((n : ℚ) + 1) - ((j : ℚ) + 1) / 2)
                    * (levelThirtyLowerCoefficient (j + 1)
                        - levelThirtyLeadingCoefficient (j + 1) * ((n : ℚ) + 1) * ((n : ℚ) - j))
                    * levelThirtyCoefficient (n - j)) / ((n : ℚ) + 1) ^ 3 := by
    rw [levelThirtyCoefficient]
    rw [← Fin.sum_univ_eq_sum_range (fun j : ℕ => (((n : ℚ) + 1) - ((j : ℚ) + 1) / 2)
        * (levelThirtyLowerCoefficient (j + 1)
            - levelThirtyLeadingCoefficient (j + 1) * ((n : ℚ) + 1) * ((n : ℚ) - j))
        * levelThirtyCoefficient (n - j)) (min (n + 1) 4)]

lemma levelThirtyCoefficient_add_four (n : ℕ) :
        ((n : ℚ) + 4) ^ 3 * levelThirtyCoefficient (n + 4)
            = ((n : ℚ) + 4 - 1 / 2) * (-4 - 6 * ((n : ℚ) + 4) * ((n : ℚ) + 3))
                    * levelThirtyCoefficient (n + 3)
                + ((n : ℚ) + 4 - 1) * (16 + 11 * ((n : ℚ) + 4) * ((n : ℚ) + 2))
                    * levelThirtyCoefficient (n + 2)
                + ((n : ℚ) + 4 - 3 / 2) * (232 + 96 * ((n : ℚ) + 4) * ((n : ℚ) + 1))
                    * levelThirtyCoefficient (n + 1)
                + ((n : ℚ) + 4 - 2) * (300 + 80 * ((n : ℚ) + 4) * (n : ℚ))
                    * levelThirtyCoefficient n := by
    have h := levelThirtyCoefficient_succ (n + 3)
    have hmin : min (n + 3 + 1) 4 = 4 := by omega
    have hN : ((n : ℚ) + 4) ^ 3 ≠ 0 := by positivity
    rw [hmin] at h
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, levelThirtyLowerCoefficient,
        levelThirtyLeadingCoefficient, zero_add, Nat.sub_zero, Nat.add_sub_cancel] at h
    rw [show n + 3 - 1 = n + 2 by omega, show n + 3 - 2 = n + 1 by omega] at h
    rw [show n + 4 = n + 3 + 1 by omega, h]
    push_cast
    field_simp
    ring



/- #### [6.1.2]  Limit recurrence: roots −1, −5, 4, −4, defect D(n) and W(n) = ∑ |w_λ(n)| -/

def levelThirtyDefect (n : ℕ) : ℚ :=
    levelThirtyCoefficient (n + 4) + 6 * levelThirtyCoefficient (n + 3)
        - 11 * levelThirtyCoefficient (n + 2) - 96 * levelThirtyCoefficient (n + 1)
        - 80 * levelThirtyCoefficient n

def levelThirtyMode (n : ℕ) : Fin 4 → ℚ :=
    ![levelThirtyCoefficient (n + 3) + 5 * levelThirtyCoefficient (n + 2)
            - 16 * levelThirtyCoefficient (n + 1) - 80 * levelThirtyCoefficient n,
        levelThirtyCoefficient (n + 3) + levelThirtyCoefficient (n + 2)
            - 16 * levelThirtyCoefficient (n + 1) - 16 * levelThirtyCoefficient n,
        levelThirtyCoefficient (n + 3) + 10 * levelThirtyCoefficient (n + 2)
            + 29 * levelThirtyCoefficient (n + 1) + 20 * levelThirtyCoefficient n,
        levelThirtyCoefficient (n + 3) + 2 * levelThirtyCoefficient (n + 2)
            - 19 * levelThirtyCoefficient (n + 1) - 20 * levelThirtyCoefficient n]

def levelThirtyModeSum (n : ℕ) : ℚ :=
    |levelThirtyMode n 0| + |levelThirtyMode n 1| + |levelThirtyMode n 2| + |levelThirtyMode n 3|

lemma levelThirtyModeSum_nonneg (n : ℕ) : 0 ≤ levelThirtyModeSum n := by
    unfold levelThirtyModeSum
    positivity



/- #### [6.1.3]  Bound: |T30(n+k)| ≤ c_k W(n) with c = (1/24, 1/6, 25/36, 125/36) -/

lemma abs_levelThirtyCoefficient_le (n : ℕ) :
        |levelThirtyCoefficient n| ≤ 1 / 24 * levelThirtyModeSum n
            ∧ |levelThirtyCoefficient (n + 1)| ≤ 1 / 6 * levelThirtyModeSum n
            ∧ |levelThirtyCoefficient (n + 2)| ≤ 25 / 36 * levelThirtyModeSum n
            ∧ |levelThirtyCoefficient (n + 3)| ≤ 125 / 36 * levelThirtyModeSum n := by
    have e0 : levelThirtyCoefficient n = -(1 / 60) * levelThirtyMode n 0
            - 1 / 36 * levelThirtyMode n 1 + 1 / 360 * levelThirtyMode n 2
            + 1 / 24 * levelThirtyMode n 3 := by
        simp [levelThirtyMode]
        ring
    have e1 : levelThirtyCoefficient (n + 1) = 1 / 60 * levelThirtyMode n 0
            + 5 / 36 * levelThirtyMode n 1 + 4 / 360 * levelThirtyMode n 2
            - 4 / 24 * levelThirtyMode n 3 := by
        simp [levelThirtyMode]
        ring
    have e2 : levelThirtyCoefficient (n + 2) = -(1 / 60) * levelThirtyMode n 0
            - 25 / 36 * levelThirtyMode n 1 + 16 / 360 * levelThirtyMode n 2
            + 16 / 24 * levelThirtyMode n 3 := by
        simp [levelThirtyMode]
        ring
    have e3 : levelThirtyCoefficient (n + 3) = 1 / 60 * levelThirtyMode n 0
            + 125 / 36 * levelThirtyMode n 1 + 64 / 360 * levelThirtyMode n 2
            - 64 / 24 * levelThirtyMode n 3 := by
        simp [levelThirtyMode]
        ring
    have a0 := le_abs_self (levelThirtyMode n 0)
    have b0 := neg_abs_le (levelThirtyMode n 0)
    have a1 := le_abs_self (levelThirtyMode n 1)
    have b1 := neg_abs_le (levelThirtyMode n 1)
    have a2 := le_abs_self (levelThirtyMode n 2)
    have b2 := neg_abs_le (levelThirtyMode n 2)
    have a3 := le_abs_self (levelThirtyMode n 3)
    have b3 := neg_abs_le (levelThirtyMode n 3)
    unfold levelThirtyModeSum
    refine ⟨?_, ?_, ?_, ?_⟩
    next =>
        rw [e0, abs_le]
        constructor <;> linarith
    next =>
        rw [e1, abs_le]
        constructor <;> linarith
    next =>
        rw [e2, abs_le]
        constructor <;> linarith
    next =>
        rw [e3, abs_le]
        constructor <;> linarith



/- #### [6.1.4]  Bound: (n+4) |D(n)| ≤ 9|T30(n+3)| + 33|T30(n+2)| + 432|T30(n+1)| + 480|T30(n)| -/

lemma abs_levelThirtyDefect_le (n : ℕ) :
        ((n : ℚ) + 4) * |levelThirtyDefect n|
            ≤ 9 * |levelThirtyCoefficient (n + 3)| + 33 * |levelThirtyCoefficient (n + 2)|
                + 432 * |levelThirtyCoefficient (n + 1)| + 480 * |levelThirtyCoefficient n| := by
    have hn : (0 : ℚ) ≤ n := n.cast_nonneg
    have hN : (0 : ℚ) < (n : ℚ) + 4 := by linarith
    have hrec := levelThirtyCoefficient_add_four n
    have key : ((n : ℚ) + 4) ^ 3 * levelThirtyDefect n
            = (9 * ((n : ℚ) + 4) ^ 2 - 7 * ((n : ℚ) + 4) + 2) * levelThirtyCoefficient (n + 3)
                + (-33 * ((n : ℚ) + 4) ^ 2 + 38 * ((n : ℚ) + 4) - 16)
                    * levelThirtyCoefficient (n + 2)
                + (-432 * ((n : ℚ) + 4) ^ 2 + 664 * ((n : ℚ) + 4) - 348)
                    * levelThirtyCoefficient (n + 1)
                + (-480 * ((n : ℚ) + 4) ^ 2 + 940 * ((n : ℚ) + 4) - 600)
                    * levelThirtyCoefficient n := by
        unfold levelThirtyDefect
        linear_combination hrec
    have c1 : |9 * ((n : ℚ) + 4) ^ 2 - 7 * ((n : ℚ) + 4) + 2| ≤ 9 * ((n : ℚ) + 4) ^ 2 := by
        rw [abs_le]
        constructor <;> nlinarith
    have c2 : |-33 * ((n : ℚ) + 4) ^ 2 + 38 * ((n : ℚ) + 4) - 16| ≤ 33 * ((n : ℚ) + 4) ^ 2 := by
        rw [abs_le]
        constructor <;> nlinarith
    have c3 : |-432 * ((n : ℚ) + 4) ^ 2 + 664 * ((n : ℚ) + 4) - 348|
            ≤ 432 * ((n : ℚ) + 4) ^ 2 := by
        rw [abs_le]
        constructor <;> nlinarith
    have c4 : |-480 * ((n : ℚ) + 4) ^ 2 + 940 * ((n : ℚ) + 4) - 600|
            ≤ 480 * ((n : ℚ) + 4) ^ 2 := by
        rw [abs_le]
        constructor <;> nlinarith
    have h1 : ((n : ℚ) + 4) ^ 3 * |levelThirtyDefect n|
            ≤ ((n : ℚ) + 4) ^ 2 * (9 * |levelThirtyCoefficient (n + 3)|
                + 33 * |levelThirtyCoefficient (n + 2)| + 432 * |levelThirtyCoefficient (n + 1)|
                + 480 * |levelThirtyCoefficient n|) := by
        rw [← abs_of_pos (pow_pos hN 3), ← abs_mul, key]
        refine ((abs_add_le _ _).trans (add_le_add_left (abs_add_three _ _ _) _)).trans ?_
        rw [abs_mul, abs_mul, abs_mul, abs_mul]
        have m1 := mul_le_mul_of_nonneg_right c1 (abs_nonneg (levelThirtyCoefficient (n + 3)))
        have m2 := mul_le_mul_of_nonneg_right c2 (abs_nonneg (levelThirtyCoefficient (n + 2)))
        have m3 := mul_le_mul_of_nonneg_right c3 (abs_nonneg (levelThirtyCoefficient (n + 1)))
        have m4 := mul_le_mul_of_nonneg_right c4 (abs_nonneg (levelThirtyCoefficient n))
        linarith
    refine le_of_mul_le_mul_left ?_ (pow_pos hN 2)
    calc ((n : ℚ) + 4) ^ 2 * (((n : ℚ) + 4) * |levelThirtyDefect n|)
        _ = ((n : ℚ) + 4) ^ 3 * |levelThirtyDefect n| := by ring
        _ ≤ _ := h1



/- #### [6.1.5]  Bound: w_λ(n+1) = λ w_λ(n) + D(n), hence (n + 4) W(n+1) ≤ 5 (n + 121) W(n) -/

lemma levelThirtyModeSum_succ_le (n : ℕ) :
        ((n : ℚ) + 4) * levelThirtyModeSum (n + 1)
            ≤ 5 * ((n : ℚ) + 121) * levelThirtyModeSum n := by
    have hn : (0 : ℚ) ≤ n := n.cast_nonneg
    have hN : (0 : ℚ) < (n : ℚ) + 4 := by linarith
    obtain ⟨t0, t1, t2, t3⟩ := abs_levelThirtyCoefficient_le n
    have hD := abs_levelThirtyDefect_le n
    have s0 : levelThirtyMode (n + 1) 0 = -1 * levelThirtyMode n 0 + levelThirtyDefect n := by
        simp [levelThirtyMode, levelThirtyDefect]
        ring
    have s1 : levelThirtyMode (n + 1) 1 = -5 * levelThirtyMode n 1 + levelThirtyDefect n := by
        simp [levelThirtyMode, levelThirtyDefect]
        ring
    have s2 : levelThirtyMode (n + 1) 2 = 4 * levelThirtyMode n 2 + levelThirtyDefect n := by
        simp [levelThirtyMode, levelThirtyDefect]
        ring
    have s3 : levelThirtyMode (n + 1) 3 = -4 * levelThirtyMode n 3 + levelThirtyDefect n := by
        simp [levelThirtyMode, levelThirtyDefect]
        ring
    have a0 := le_abs_self (levelThirtyMode n 0)
    have b0 := neg_abs_le (levelThirtyMode n 0)
    have a1 := le_abs_self (levelThirtyMode n 1)
    have b1 := neg_abs_le (levelThirtyMode n 1)
    have a2 := le_abs_self (levelThirtyMode n 2)
    have b2 := neg_abs_le (levelThirtyMode n 2)
    have a3 := le_abs_self (levelThirtyMode n 3)
    have b3 := neg_abs_le (levelThirtyMode n 3)
    have aD := le_abs_self (levelThirtyDefect n)
    have bD := neg_abs_le (levelThirtyDefect n)
    have r0 : |levelThirtyMode (n + 1) 0| ≤ |levelThirtyMode n 0| + |levelThirtyDefect n| := by
        rw [s0, abs_le]; constructor <;> linarith
    have r1 : |levelThirtyMode (n + 1) 1| ≤ 5 * |levelThirtyMode n 1| + |levelThirtyDefect n| := by
        rw [s1, abs_le]; constructor <;> linarith
    have r2 : |levelThirtyMode (n + 1) 2| ≤ 4 * |levelThirtyMode n 2| + |levelThirtyDefect n| := by
        rw [s2, abs_le]; constructor <;> linarith
    have r3 : |levelThirtyMode (n + 1) 3| ≤ 4 * |levelThirtyMode n 3| + |levelThirtyDefect n| := by
        rw [s3, abs_le]; constructor <;> linarith
    have hW : levelThirtyModeSum (n + 1)
            ≤ 5 * levelThirtyModeSum n + 4 * |levelThirtyDefect n| := by
        have p0 := abs_nonneg (levelThirtyMode n 0)
        have p2 := abs_nonneg (levelThirtyMode n 2)
        have p3 := abs_nonneg (levelThirtyMode n 3)
        unfold levelThirtyModeSum
        linarith
    have hW0 := levelThirtyModeSum_nonneg n
    calc ((n : ℚ) + 4) * levelThirtyModeSum (n + 1)
        _ ≤ ((n : ℚ) + 4) * (5 * levelThirtyModeSum n + 4 * |levelThirtyDefect n|) :=
            mul_le_mul_of_nonneg_left hW hN.le
        _ = 5 * ((n : ℚ) + 4) * levelThirtyModeSum n
                + 4 * (((n : ℚ) + 4) * |levelThirtyDefect n|) := by ring
        _ ≤ 5 * ((n : ℚ) + 121) * levelThirtyModeSum n := by linarith



/- #### [6.1.6]  Bound: W(n) ≤ W(0) 5^n (n + 1)^117, hence |T30(n)| ≤ W(0) 5^n (n + 1)^117 -/

lemma add_succ_mul_pow_le_succ_pow {x : ℚ} (hx : 0 ≤ x) (m : ℕ) :
        (x + (m + 1)) * x ^ m ≤ (x + 1) ^ (m + 1) := by
    induction m with
    | zero => simp
    | succ m ih =>
        have h0 : 0 ≤ x ^ m := pow_nonneg hx m
        have hm : (0 : ℚ) ≤ m := m.cast_nonneg
        calc (x + ((m + 1 : ℕ) + 1)) * x ^ (m + 1)
            _ = (x + 1) * ((x + (m + 1)) * x ^ m) - (m + 1) * x ^ m := by
                push_cast
                ring
            _ ≤ (x + 1) * ((x + (m + 1)) * x ^ m) := by
                have : 0 ≤ ((m : ℚ) + 1) * x ^ m := by positivity
                linarith
            _ ≤ (x + 1) * (x + 1) ^ (m + 1) := by gcongr
            _ = (x + 1) ^ (m + 1 + 1) := by ring

lemma levelThirtyModeSum_le_pow (m : ℕ) (hm : (116 : ℚ) ≤ m) (n : ℕ) :
        levelThirtyModeSum n ≤ levelThirtyModeSum 0 * 5 ^ n * ((n : ℚ) + 1) ^ (m + 1) := by
    induction n with
    | zero => simp
    | succ n ih =>
        have hn : (0 : ℚ) ≤ n := n.cast_nonneg
        have hx : (0 : ℚ) ≤ (n : ℚ) + 1 := by linarith
        have h1 := levelThirtyModeSum_succ_le n
        have h2 := add_succ_mul_pow_le_succ_pow hx m
        have hW0 := levelThirtyModeSum_nonneg 0
        have hP : 0 ≤ ((n : ℚ) + 1) ^ m := pow_nonneg hx m
        have h3 : ((n : ℚ) + 121) * ((n : ℚ) + 1) ^ (m + 1)
                ≤ ((n : ℚ) + 4) * ((n : ℚ) + 1 + 1) ^ (m + 1) := by
            have h4 : ((n : ℚ) + 121) * ((n : ℚ) + 1)
                    ≤ ((n : ℚ) + 4) * ((n : ℚ) + 1 + ((m : ℚ) + 1)) := by
                have h5 : 0 ≤ ((n : ℚ) + 4) * ((m : ℚ) - 116) :=
                    mul_nonneg (by linarith) (by linarith)
                linarith
            calc ((n : ℚ) + 121) * ((n : ℚ) + 1) ^ (m + 1)
                _ = ((n : ℚ) + 121) * ((n : ℚ) + 1) * ((n : ℚ) + 1) ^ m := by ring
                _ ≤ ((n : ℚ) + 4) * ((n : ℚ) + 1 + ((m : ℚ) + 1)) * ((n : ℚ) + 1) ^ m :=
                    mul_le_mul_of_nonneg_right h4 hP
                _ = ((n : ℚ) + 4) * (((n : ℚ) + 1 + ((m : ℚ) + 1)) * ((n : ℚ) + 1) ^ m) := by
                    ring
                _ ≤ ((n : ℚ) + 4) * ((n : ℚ) + 1 + 1) ^ (m + 1) :=
                    mul_le_mul_of_nonneg_left h2 (by linarith)
        have h6 : (0 : ℚ) ≤ levelThirtyModeSum 0 * 5 ^ (n + 1) :=
            mul_nonneg hW0 (pow_nonneg (by norm_num) _)
        refine le_of_mul_le_mul_left ?_ (show (0 : ℚ) < (n : ℚ) + 4 by linarith)
        calc ((n : ℚ) + 4) * levelThirtyModeSum (n + 1)
            _ ≤ 5 * ((n : ℚ) + 121) * levelThirtyModeSum n := h1
            _ ≤ 5 * ((n : ℚ) + 121)
                    * (levelThirtyModeSum 0 * 5 ^ n * ((n : ℚ) + 1) ^ (m + 1)) :=
                mul_le_mul_of_nonneg_left ih (by linarith)
            _ = levelThirtyModeSum 0 * 5 ^ (n + 1)
                    * (((n : ℚ) + 121) * ((n : ℚ) + 1) ^ (m + 1)) := by
                ring
            _ ≤ levelThirtyModeSum 0 * 5 ^ (n + 1)
                    * (((n : ℚ) + 4) * ((n : ℚ) + 1 + 1) ^ (m + 1)) :=
                mul_le_mul_of_nonneg_left h3 h6
            _ = ((n : ℚ) + 4) * (levelThirtyModeSum 0 * 5 ^ (n + 1)
                    * (((n + 1 : ℕ) : ℚ) + 1) ^ (m + 1)) := by
                push_cast
                ring

lemma levelThirtyModeSum_le (n : ℕ) :
        levelThirtyModeSum n ≤ levelThirtyModeSum 0 * 5 ^ n * ((n : ℚ) + 1) ^ 117 :=
    levelThirtyModeSum_le_pow 116 (by norm_num) n

lemma abs_levelThirtyCoefficient_le_pow (n : ℕ) :
        |(levelThirtyCoefficient n : ℝ)|
            ≤ (levelThirtyModeSum 0 : ℝ) * 5 ^ n * ((n : ℝ) + 1) ^ 117 := by
    have h1 := (abs_levelThirtyCoefficient_le n).1
    have h2 := levelThirtyModeSum_le n
    have h3 := levelThirtyModeSum_nonneg n
    have h4 : |levelThirtyCoefficient n| ≤ levelThirtyModeSum 0 * 5 ^ n * ((n : ℚ) + 1) ^ 117 := by
        linarith
    exact_mod_cast h4



/- #### [6.1.7]  Convergence: ∑ T30(n) X^n converges absolutely for |X| < 1/5 -/

theorem levelThirtyConvergence : LevelThirtyConvergence := by
    intro X hX
    obtain ⟨r, hr1, hr2⟩ := exists_between (show 5 * ‖X‖ < 1 by linarith)
    have hr0 : 0 < r := lt_of_le_of_lt (by positivity) hr1
    have hW0 : (0 : ℝ) ≤ levelThirtyModeSum 0 := by
        exact_mod_cast levelThirtyModeSum_nonneg 0
    refine ((summable_succ_pow_mul_geometric 117 hr0 hr2).mul_left
        (levelThirtyModeSum 0 : ℝ)).of_norm_bounded fun n => ?_
    rw [norm_mul, norm_pow, ← Complex.ofReal_ratCast, Complex.norm_real, Real.norm_eq_abs]
    calc |(levelThirtyCoefficient n : ℝ)| * ‖X‖ ^ n
        _ ≤ (levelThirtyModeSum 0 : ℝ) * 5 ^ n * ((n : ℝ) + 1) ^ 117 * ‖X‖ ^ n :=
            mul_le_mul_of_nonneg_right (abs_levelThirtyCoefficient_le_pow n) (by positivity)
        _ = (levelThirtyModeSum 0 : ℝ) * (((n : ℝ) + 1) ^ 117 * (5 * ‖X‖) ^ n) := by
            rw [mul_pow]
            ring
        _ ≤ (levelThirtyModeSum 0 : ℝ) * (((n : ℝ) + 1) ^ 117 * r ^ n) := by
            gcongr



/-  ### [6.2]  Proposition 2.5, second part: U(C1(ν)) = (1 + 4X) F30(X) with X = (1 − ν)/(4ν) -/

/- #### [6.2.1]  Curve C1 in the variable X: (p, q) lies in the polydisc for |X| < 501/5000 -/

noncomputable def levelCurveP (X : ℂ) : ℂ := X * (X + 1) / (4 * X + 1)

noncomputable def levelCurveQ (X : ℂ) : ℂ := X ^ 4 / (4 * X + 1) ^ 3

noncomputable def levelCurveMoment (a b : ℕ) (X : ℂ) : ℂ :=
    generatingMoment a b (levelCurveP X) (levelCurveQ X)

lemma norm_four_mul_add_one_ge (X : ℂ) : 1 - 4 * ‖X‖ ≤ ‖4 * X + 1‖ := by
    have h := norm_sub_le (4 * X + 1) (4 * X)
    rw [add_sub_cancel_left, norm_one, norm_mul] at h
    have h4 : ‖(4 : ℂ)‖ = 4 := by simp
    rw [h4] at h
    linarith

lemma four_mul_add_one_ne_zero {X : ℂ} (hX : ‖X‖ < 501 / 5000) : 4 * X + 1 ≠ 0 := by
    intro h
    have h1 := norm_four_mul_add_one_ge X
    rw [h, norm_zero] at h1
    linarith

lemma norm_levelCurveP_le {X : ℂ} (hX : ‖X‖ < 501 / 5000) : ‖levelCurveP X‖ ≤ 152 / 1000 := by
    have hs := norm_four_mul_add_one_ge X
    have hs0 : (0 : ℝ) < 2996 / 5000 := by norm_num
    have hs1 : 2996 / 5000 ≤ ‖4 * X + 1‖ := by linarith
    have e : levelCurveP X = X / 4 + 3 / 4 * (X / (4 * X + 1)) := by
        have h0 := four_mul_add_one_ne_zero hX
        unfold levelCurveP
        obtain ⟨s, hs⟩ : ∃ s, s = 4 * X + 1 := ⟨_, rfl⟩
        rw [← hs] at h0 ⊢
        field_simp
        subst hs
        ring
    have h4 : ‖(4 : ℂ)‖ = 4 := by simp
    have h3 : ‖(3 : ℂ)‖ = 3 := by simp
    have h1 : ‖X‖ / ‖4 * X + 1‖ ≤ (501 / 5000) / (2996 / 5000) :=
        div_le_div₀ (by norm_num) hX.le hs0 hs1
    rw [e]
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, norm_div, norm_div, norm_div, h4, h3]
    linarith

lemma norm_levelCurveQ_le {X : ℂ} (hX : ‖X‖ < 501 / 5000) : ‖levelCurveQ X‖ ≤ 1 / 2100 := by
    have hs := norm_four_mul_add_one_ge X
    have hs0 : (0 : ℝ) < 2996 / 5000 := by norm_num
    have hs1 : 2996 / 5000 ≤ ‖4 * X + 1‖ := by linarith
    unfold levelCurveQ
    rw [norm_div, norm_pow, norm_pow]
    calc ‖X‖ ^ 4 / ‖4 * X + 1‖ ^ 3 ≤ (501 / 5000) ^ 4 / (2996 / 5000) ^ 3 :=
            div_le_div₀ (by norm_num) (pow_le_pow_left₀ (norm_nonneg X) hX.le 4) (by norm_num)
                (pow_le_pow_left₀ hs0.le hs1 3)
        _ ≤ 1 / 2100 := by norm_num

lemma hasDerivAt_levelCurveP {X : ℂ} (hX : ‖X‖ < 501 / 5000) :
        HasDerivAt levelCurveP ((4 * X ^ 2 + 2 * X + 1) / (4 * X + 1) ^ 2) X := by
    have hs := four_mul_add_one_ne_zero hX
    have h1 : HasDerivAt (fun Y : ℂ => Y * (Y + 1)) (1 * (X + 1) + X * 1) X :=
        (hasDerivAt_id' X).mul ((hasDerivAt_id' X).add_const 1)
    have h2 : HasDerivAt (fun Y : ℂ => 4 * Y + 1) (4 * 1) X :=
        ((hasDerivAt_id' X).const_mul 4).add_const 1
    refine (h1.div h2 hs).congr_deriv ?_
    obtain ⟨s, hs'⟩ : ∃ s, s = 4 * X + 1 := ⟨_, rfl⟩
    rw [← hs'] at hs ⊢
    field_simp
    subst hs'
    ring

lemma hasDerivAt_levelCurveQ {X : ℂ} (hX : ‖X‖ < 501 / 5000) :
        HasDerivAt levelCurveQ (4 * X ^ 3 * (X + 1) / (4 * X + 1) ^ 4) X := by
    have hs := four_mul_add_one_ne_zero hX
    have h1 : HasDerivAt (fun Y : ℂ => Y ^ 4) (4 * X ^ 3) X := by
        simpa using hasDerivAt_pow 4 X
    have h2 : HasDerivAt (fun Y : ℂ => (4 * Y + 1) ^ 3) (3 * (4 * X + 1) ^ 2 * (4 * 1)) X := by
        simpa using (((hasDerivAt_id' X).const_mul 4).add_const 1).fun_pow 3
    refine (h1.div h2 (pow_ne_zero 3 hs)).congr_deriv ?_
    obtain ⟨s, hs'⟩ : ∃ s, s = 4 * X + 1 := ⟨_, rfl⟩
    rw [← hs'] at hs ⊢
    field_simp
    subst hs'
    ring

lemma norm_levelCurveP_derivative_le {X : ℂ} (hX : ‖X‖ < 501 / 5000) :
        ‖(4 * X ^ 2 + 2 * X + 1) / (4 * X + 1) ^ 2‖ ≤ 4 := by
    have hs := norm_four_mul_add_one_ge X
    have hs0 : (0 : ℝ) < 2996 / 5000 := by norm_num
    have hs1 : 2996 / 5000 ≤ ‖4 * X + 1‖ := by linarith
    have h4 : ‖(4 : ℂ)‖ = 4 := by simp
    have h2 : ‖(2 : ℂ)‖ = 2 := by simp
    have hn : ‖4 * X ^ 2 + 2 * X + 1‖ ≤ 4 * (501 / 5000) ^ 2 + 2 * (501 / 5000) + 1 := by
        refine (norm_add_le _ _).trans (add_le_add ((norm_add_le _ _).trans (add_le_add ?_ ?_)) ?_)
        next =>
            rw [norm_mul, norm_pow, h4]
            have := pow_le_pow_left₀ (norm_nonneg X) hX.le 2
            linarith
        next =>
            rw [norm_mul, h2]
            linarith
        · simp
    rw [norm_div, norm_pow]
    calc ‖4 * X ^ 2 + 2 * X + 1‖ / ‖4 * X + 1‖ ^ 2
        _ ≤ (4 * (501 / 5000) ^ 2 + 2 * (501 / 5000) + 1) / (2996 / 5000) ^ 2 :=
            div_le_div₀ (by norm_num) hn (by norm_num) (pow_le_pow_left₀ hs0.le hs1 2)
        _ ≤ 4 := by norm_num

lemma norm_levelCurveQ_derivative_le {X : ℂ} (hX : ‖X‖ < 501 / 5000) :
        ‖4 * X ^ 3 * (X + 1) / (4 * X + 1) ^ 4‖ ≤ 4 := by
    have hs := norm_four_mul_add_one_ge X
    have hs0 : (0 : ℝ) < 2996 / 5000 := by norm_num
    have hs1 : 2996 / 5000 ≤ ‖4 * X + 1‖ := by linarith
    have h4 : ‖(4 : ℂ)‖ = 4 := by simp
    have hn : ‖4 * X ^ 3 * (X + 1)‖ ≤ 4 * (501 / 5000) ^ 3 * (501 / 5000 + 1) := by
        rw [norm_mul, norm_mul, norm_pow, h4]
        have h1 := pow_le_pow_left₀ (norm_nonneg X) hX.le 3
        have h2 : ‖X + 1‖ ≤ 501 / 5000 + 1 := by
            refine (norm_add_le _ _).trans ?_
            rw [norm_one]
            linarith
        exact mul_le_mul (by linarith) h2 (norm_nonneg _) (by norm_num)
    rw [norm_div, norm_pow]
    calc ‖4 * X ^ 3 * (X + 1)‖ / ‖4 * X + 1‖ ^ 4
        _ ≤ (4 * (501 / 5000) ^ 3 * (501 / 5000 + 1)) / (2996 / 5000) ^ 4 :=
            div_le_div₀ (by norm_num) hn (by norm_num) (pow_le_pow_left₀ hs0.le hs1 4)
        _ ≤ 4 := by norm_num



/- #### [6.2.2]  Chain rule: X d/dX of θ^b U along the curve, for 0 < |X| < 501/5000 -/

lemma hasDerivAt_levelCurveMoment_aux (a b : ℕ) {X : ℂ} (hX : ‖X‖ < 501 / 5000) :
        HasDerivAt (levelCurveMoment a b)
            (∑' i : ℕ × ℕ, (i.1 : ℂ) ^ a * ((i.1 : ℂ) + i.2) ^ b
                * (generatingCoefficient i.1 i.2 : ℂ)
                * (i.1 * levelCurveP X ^ (i.1 - 1) * ((4 * X ^ 2 + 2 * X + 1) / (4 * X + 1) ^ 2)
                        * levelCurveQ X ^ i.2
                    + levelCurveP X ^ i.1 * (i.2 * levelCurveQ X ^ (i.2 - 1)
                        * (4 * X ^ 3 * (X + 1) / (4 * X + 1) ^ 4)))) X :=
    hasDerivAt_generatingMoment_comp a b (T := Metric.ball (0 : ℂ) (501 / 5000)) Metric.isOpen_ball
        (convex_ball (0 : ℂ) (501 / 5000)).isPreconnected
        (fun _ h => hasDerivAt_levelCurveP (mem_ball_zero_iff.mp h))
        (fun _ h => hasDerivAt_levelCurveQ (mem_ball_zero_iff.mp h))
        (fun _ h => norm_levelCurveP_le (mem_ball_zero_iff.mp h))
        (fun _ h => norm_levelCurveQ_le (mem_ball_zero_iff.mp h))
        (fun _ h => norm_levelCurveP_derivative_le (mem_ball_zero_iff.mp h))
        (fun _ h => norm_levelCurveQ_derivative_le (mem_ball_zero_iff.mp h))
        (mem_ball_zero_iff.mpr hX)

lemma hasDerivAt_levelCurveMoment (b : ℕ) {X : ℂ} (hX : ‖X‖ < 501 / 5000) (hX0 : X ≠ 0) :
        HasDerivAt (levelCurveMoment 0 b)
            ((-(3 * (2 * X + 1)) / ((X + 1) * (4 * X + 1)) * levelCurveMoment 1 b X
                + 4 * (X + 1) / (4 * X + 1) * levelCurveMoment 0 (b + 1) X) / X) X := by
    have hs := four_mul_add_one_ne_zero hX
    have h1 : X + 1 ≠ 0 := by
        intro h
        have h2 : ‖X‖ = 1 := by
            rw [eq_neg_of_add_eq_zero_left h, norm_neg, norm_one]
        linarith
    have hp0 : levelCurveP X ≠ 0 := div_ne_zero (mul_ne_zero hX0 h1) hs
    have hq0 : levelCurveQ X ≠ 0 := div_ne_zero (pow_ne_zero 4 hX0) (pow_ne_zero 3 hs)
    have h := hasDerivAt_levelCurveMoment_aux 0 b hX
    rw [tsum_moment_derivative 0 b (norm_levelCurveP_le hX) (norm_levelCurveQ_le hX) hp0 hq0] at h
    refine h.congr_deriv ?_
    simp only [zero_add, levelCurveMoment]
    generalize generatingMoment 1 b (levelCurveP X) (levelCurveQ X) = N
    generalize generatingMoment 0 (b + 1) (levelCurveP X) (levelCurveQ X) = M
    unfold levelCurveP levelCurveQ
    obtain ⟨s, hs'⟩ : ∃ s, s = 4 * X + 1 := ⟨_, rfl⟩
    obtain ⟨t, ht'⟩ : ∃ t, t = X + 1 := ⟨_, rfl⟩
    rw [← hs'] at hs ⊢
    rw [← ht'] at h1 ⊢
    field_simp
    subst hs' ht'
    ring



/- #### [6.2.3]  Symbol criterion: a symbol identity gives X d/dX (∑ a_b θ^b U) = ∑ c_b θ^b U -/

lemma hasDerivAt_levelCurveCombination {X : ℂ} (hX : ‖X‖ < 501 / 5000) (hX0 : X ≠ 0)
        {a : Fin 4 → ℂ → ℂ} {a' : Fin 4 → ℂ} (c : Fin 4 → ℂ) (μ : Fin 7 → ℂ)
        (ha : ∀ b, HasDerivAt (a b) (a' b) X)
        (h : ∀ n j : ℂ, ∑ b : Fin 4, (X * a' b - c b) * n ^ (b : ℕ)
                + (∑ b : Fin 4, a b X * n ^ (b : ℕ))
                    * (-(3 * (2 * X + 1)) / ((X + 1) * (4 * X + 1)) * j
                        + 4 * (X + 1) / (4 * X + 1) * n)
            = μ 0 * operatorLWeight 0 (levelCurveP X) (levelCurveQ X) n
                + μ 1 * operatorLWeight 1 (levelCurveP X) (levelCurveQ X) n
                + μ 2 * operatorLWeight 2 (levelCurveP X) (levelCurveQ X) n
                + μ 3 * operatorXWeight 0 (levelCurveP X) (levelCurveQ X) n j
                + μ 4 * operatorXWeight 1 (levelCurveP X) (levelCurveQ X) n j
                + μ 5 * operatorXWeight 2 (levelCurveP X) (levelCurveQ X) n j
                + μ 6 * operatorXWeight 3 (levelCurveP X) (levelCurveQ X) n j) :
        HasDerivAt (fun Y => ∑ b : Fin 4, a b Y * levelCurveMoment 0 b Y)
            ((∑ b : Fin 4, c b * levelCurveMoment 0 b X) / X) X := by
    have hp := norm_levelCurveP_le hX
    have hq := norm_levelCurveQ_le hX
    have hd := HasDerivAt.fun_sum (u := Finset.univ) fun (b : Fin 4) _ =>
        (ha b).mul (hasDerivAt_levelCurveMoment b hX hX0)
    refine hd.congr_deriv ?_
    have S1 := hasSum_sum (s := Finset.univ) fun (b : Fin 4) _ =>
        ((hasSum_generatingMoment 0 b hp hq).mul_left (X * a' b - c b)).add
        (((hasSum_generatingMoment 1 b hp hq).mul_left
            (a b X * (-(3 * (2 * X + 1)) / ((X + 1) * (4 * X + 1))))).add
        ((hasSum_generatingMoment 0 (b + 1) hp hq).mul_left
            (a b X * (4 * (X + 1) / (4 * X + 1)))))
    have S2 := ((((((((hasSum_operatorLWeight 0 hp hq).mul_left (μ 0)).add
        ((hasSum_operatorLWeight 1 hp hq).mul_left (μ 1))).add
        ((hasSum_operatorLWeight 2 hp hq).mul_left (μ 2))).add
        ((hasSum_operatorXWeight 0 hp hq).mul_left (μ 3))).add
        ((hasSum_operatorXWeight 1 hp hq).mul_left (μ 4))).add
        ((hasSum_operatorXWeight 2 hp hq).mul_left (μ 5))).add
        ((hasSum_operatorXWeight 3 hp hq).mul_left (μ 6)))
    have key := S1.unique (by
        convert S2 using 1
        funext i
        have hi := h ((i.1 : ℂ) + i.2) i.1
        simp only [Fin.sum_univ_four] at hi ⊢
        linear_combination (doubleSeriesTerm (levelCurveP X) (levelCurveQ X) i) * hi)
    simp only [Fin.sum_univ_four, levelCurveMoment, mul_zero, add_zero] at key ⊢
    generalize -(3 * (2 * X + 1)) / ((X + 1) * (4 * X + 1)) = P1 at key ⊢
    generalize 4 * (X + 1) / (4 * X + 1) = Q1 at key ⊢
    field_simp
    linear_combination key



/- #### [6.2.4]  Data: numerators N_k,b, denominators D_k and multipliers for k = 1, 2, 3 -/

noncomputable def levelFirstNumerator (X : ℂ) : Fin 4 → ℂ :=
    ![2 * X * (192 * X ^ 7 + 432 * X ^ 6 + 60 * X ^ 5 - 452 * X ^ 4 - 402 * X ^ 3 - 116 * X ^ 2
        - 3 * X + 1),
        2 * X * (2 * X + 1) * (352 * X ^ 6 + 1432 * X ^ 5 + 1222 * X ^ 4 - 11 * X ^ 3
            - 290 * X ^ 2 - 17 * X + 3),
        6 * X * (256 * X ^ 7 + 832 * X ^ 6 + 528 * X ^ 5 - 228 * X ^ 4 - 285 * X ^ 3 + 12 * X ^ 2
            + 41 * X + 5),
        (4 * X - 1) * (4 * X + 1) * (8 * X ^ 2 + 12 * X + 1) * (2 * X ^ 2 + 1) ^ 2]

noncomputable def levelFirstDenominator (X : ℂ) : ℂ :=
    2 * X * (X + 1) * (2 * X + 1) * (4 * X + 1) ^ 2 * (5 * X + 1) * (10 * X ^ 2 + 6 * X - 1)

noncomputable def levelFirstNumeratorDerivative (X : ℂ) : Fin 4 → ℂ :=
    ![3072 * X ^ 7 + 6048 * X ^ 6 + 720 * X ^ 5 - 4520 * X ^ 4 - 3216 * X ^ 3 - 696 * X ^ 2
        - 12 * X + 2,
        11264 * X ^ 7 + 45024 * X ^ 6 + 46512 * X ^ 5 + 12000 * X ^ 4 - 4728 * X ^ 3
            - 1944 * X ^ 2 - 44 * X + 6,
        12288 * X ^ 7 + 34944 * X ^ 6 + 19008 * X ^ 5 - 6840 * X ^ 4 - 6840 * X ^ 3 + 216 * X ^ 2
            + 492 * X + 30,
        4096 * X ^ 7 + 5376 * X ^ 6 + 3264 * X ^ 5 + 3600 * X ^ 4 + 624 * X ^ 3 + 432 * X ^ 2
            + 8 * X - 12]

noncomputable def levelFirstDenominatorDerivative (X : ℂ) : ℂ :=
    25600 * X ^ 7 + 62720 * X ^ 6 + 56304 * X ^ 5 + 22620 * X ^ 4 + 3744 * X ^ 3 + 54 * X ^ 2
        - 40 * X - 2

noncomputable def levelSecondNumerator (X : ℂ) : Fin 4 → ℂ :=
    ![-2 * X * (15360 * X ^ 9 + 73248 * X ^ 8 + 125648 * X ^ 7 + 92580 * X ^ 6 + 15828 * X ^ 5
        - 17910 * X ^ 4 - 11166 * X ^ 3 - 2283 * X ^ 2 - 140 * X + 3),
        -2 * X * (2 * X + 1) * (28160 * X ^ 8 + 133488 * X ^ 7 + 204208 * X ^ 6 + 116748 * X ^ 5
            + 1131 * X ^ 4 - 21375 * X ^ 3 - 5573 * X ^ 2 - 198 * X + 35),
        -2 * (61440 * X ^ 10 + 250432 * X ^ 9 + 326464 * X ^ 8 + 107516 * X ^ 7 - 102586 * X ^ 6
            - 85935 * X ^ 5 - 7821 * X ^ 4 + 9917 * X ^ 3 + 3320 * X ^ 2 + 355 * X + 10),
        -(4 * X - 1) * (4 * X + 1) * (2 * X ^ 2 + 1) ^ 2 * (640 * X ^ 4 + 1572 * X ^ 3
            + 1198 * X ^ 2 + 309 * X + 25)]

noncomputable def levelSecondDenominator (X : ℂ) : ℂ :=
    2 * (X + 1) ^ 2 * (2 * X + 1) * (4 * X + 1) ^ 3 * (5 * X + 1) ^ 2 * (10 * X ^ 2 + 6 * X - 1)

noncomputable def levelSecondNumeratorDerivative (X : ℂ) : Fin 4 → ℂ :=
    ![-307200 * X ^ 9 - 1318464 * X ^ 8 - 2010368 * X ^ 7 - 1296120 * X ^ 6 - 189936 * X ^ 5
        + 179100 * X ^ 4 + 89328 * X ^ 3 + 13698 * X ^ 2 + 560 * X - 6,
        -1126400 * X ^ 9 - 5312448 * X ^ 8 - 8670464 * X ^ 7 - 6127856 * X ^ 6 - 1428120 * X ^ 5
            + 416190 * X ^ 4 + 260168 * X ^ 3 + 35814 * X ^ 2 + 512 * X - 70,
        -1228800 * X ^ 9 - 4507776 * X ^ 8 - 5223424 * X ^ 7 - 1505224 * X ^ 6 + 1231032 * X ^ 5
            + 859350 * X ^ 4 + 62568 * X ^ 3 - 59502 * X ^ 2 - 13280 * X - 710,
        -409600 * X ^ 9 - 905472 * X ^ 8 - 920576 * X ^ 7 - 798672 * X ^ 6 - 486960 * X ^ 5
            - 187020 * X ^ 4 - 60944 * X ^ 3 - 6408 * X ^ 2 + 1796 * X + 309]

noncomputable def levelSecondDenominatorDerivative (X : ℂ) : ℂ :=
    640000 * X ^ 9 + 2448000 * X ^ 8 + 3836160 * X ^ 7 + 3187912 * X ^ 6 + 1516296 * X ^ 5
        + 410640 * X ^ 4 + 56024 * X ^ 3 + 1488 * X ^ 2 - 480 * X - 40

noncomputable def levelThirdNumerator (X : ℂ) : Fin 4 → ℂ :=
    ![2 * X * (940800 * X ^ 12 + 5507520 * X ^ 11 + 12923856 * X ^ 10 + 15802640 * X ^ 9
        + 10552644 * X ^ 8 + 3300204 * X ^ 7 - 133978 * X ^ 6 - 439494 * X ^ 5 - 127227 * X ^ 4
        - 12902 * X ^ 3 - 54 * X ^ 2 + 12 * X - 5),
        2 * X * (2 * X + 1) * (1724800 * X ^ 11 + 9193120 * X ^ 10 + 18606936 * X ^ 9
            + 18137980 * X ^ 8 + 8019220 * X ^ 7 + 257757 * X ^ 6 - 1096681 * X ^ 5
            - 350200 * X ^ 4 - 25353 * X ^ 3 + 3176 * X ^ 2 + 254 * X - 21),
        6 * X * (1254400 * X ^ 12 + 6037760 * X ^ 11 + 10955968 * X ^ 10 + 8490048 * X ^ 9
            + 536408 * X ^ 8 - 3737210 * X ^ 7 - 2538995 * X ^ 6 - 544055 * X ^ 5 + 77948 * X ^ 4
            + 56817 * X ^ 3 + 9376 * X ^ 2 + 488 * X - 5),
        (4 * X + 1) * (2 * X ^ 2 + 1) ^ 2 * (156800 * X ^ 8 + 481120 * X ^ 7 + 534656 * X ^ 6
            + 250104 * X ^ 5 + 32226 * X ^ 4 - 8163 * X ^ 3 - 2357 * X ^ 2 - 109 * X + 7)]

noncomputable def levelThirdDenominator (X : ℂ) : ℂ :=
    2 * (X + 1) ^ 3 * (2 * X + 1) * (4 * X + 1) ^ 4 * (5 * X + 1) ^ 3 * (10 * X ^ 2 + 6 * X - 1)

noncomputable def levelFirstMultiplier (X : ℂ) : Fin 7 → ℂ :=
    ![0,
        0,
        0,
        (4 * X + 1) ^ 2 / (2 * X * (X + 1) * (2 * X + 1) * (5 * X + 1) * (10 * X ^ 2 + 6 * X - 1)),
        0,
        0,
        0]

noncomputable def levelSecondMultiplier (X : ℂ) : Fin 7 → ℂ :=
    ![-(4 * X + 1) * (204800 * X ^ 14 + 706560 * X ^ 13 + 3140864 * X ^ 12 + 16143360 * X ^ 11
        + 38065920 * X ^ 10 + 42169152 * X ^ 9 + 21863360 * X ^ 8 + 3851520 * X ^ 7
        - 944440 * X ^ 6 - 656232 * X ^ 5 - 117528 * X ^ 4 - 5376 * X ^ 3 + 128 * X ^ 2 - 12 * X
        - 1) / (4 * X ^ 2 * (X + 1) ^ 2 * (2 * X + 1) ^ 2 * (5 * X + 1) ^ 2 * (10 * X ^ 2 + 6 * X
        - 1) ^ 5),
        (4 * X + 1) * (8 * X ^ 2 + 12 * X + 1) ^ 2 * (480 * X ^ 8 - 640 * X ^ 7 + 926 * X ^ 6
            + 2370 * X ^ 5 + 651 * X ^ 4 + 96 * X ^ 3 - 87 * X ^ 2 - 17 * X + 1) / (2 * X ^ 2 * (X
            + 1) ^ 2 * (2 * X + 1) ^ 2 * (5 * X + 1) ^ 2 * (10 * X ^ 2 + 6 * X - 1) ^ 4),
        -(4 * X - 1) * (4 * X + 1) ^ 2 * (2 * X ^ 2 + 1) ^ 2 * (8 * X ^ 2 + 12 * X
            + 1) ^ 2 / (4 * X ^ 2 * (X + 1) ^ 2 * (2 * X + 1) ^ 2 * (5 * X + 1) ^ 2 * (10 * X ^ 2
            + 6 * X - 1) ^ 3),
        -(4 * X + 1) * (384000 * X ^ 14 + 249600 * X ^ 13 + 5493440 * X ^ 12 + 29317760 * X ^ 11
            + 54321664 * X ^ 10 + 45566336 * X ^ 9 + 15964720 * X ^ 8 - 151168 * X ^ 7
            - 1612560 * X ^ 6 - 455984 * X ^ 5 - 27184 * X ^ 4 + 88 * X ^ 3 - 598 * X ^ 2 + 10 * X
            + 1) / (4 * X ^ 2 * (X + 1) ^ 2 * (2 * X + 1) ^ 2 * (5 * X + 1) ^ 2 * (10 * X ^ 2
            + 6 * X - 1) ^ 5),
        (4 * X + 1) * (140800 * X ^ 12 - 78720 * X ^ 11 - 67808 * X ^ 10 + 1990848 * X ^ 9
            + 3507496 * X ^ 8 + 2015952 * X ^ 7 + 277712 * X ^ 6 - 127056 * X ^ 5 - 67246 * X ^ 4
            - 5016 * X ^ 3 + 740 * X ^ 2 - 24 * X - 3) / (4 * X ^ 2 * (X + 1) ^ 2 * (2 * X
            + 1) ^ 2 * (5 * X + 1) ^ 2 * (10 * X ^ 2 + 6 * X - 1) ^ 4),
        -3 * (4 * X + 1) * (5120 * X ^ 10 + 3840 * X ^ 9 + 2624 * X ^ 8 + 22224 * X ^ 7
            + 23588 * X ^ 6 + 7380 * X ^ 5 + 694 * X ^ 4 - 888 * X ^ 3 - 194 * X ^ 2 + 6 * X
            + 1) / (4 * X ^ 2 * (X + 1) ^ 2 * (2 * X + 1) ^ 2 * (5 * X + 1) ^ 2 * (10 * X ^ 2
            + 6 * X - 1) ^ 3),
        (4 * X - 1) * (4 * X + 1) ^ 2 * (8 * X ^ 2 + 12 * X + 1) * (2 * X ^ 2
            + 1) ^ 2 / (4 * X ^ 2 * (X + 1) ^ 2 * (2 * X + 1) ^ 2 * (5 * X + 1) ^ 2 * (10 * X ^ 2
            + 6 * X - 1) ^ 2)]

noncomputable def levelThirdMultiplier (X : ℂ) : Fin 7 → ℂ :=
    ![(16384000 * X ^ 16 + 78592000 * X ^ 15 + 331880960 * X ^ 14 + 1594752896 * X ^ 13
        + 4484197440 * X ^ 12 + 6924514560 * X ^ 11 + 6130438048 * X ^ 10 + 3100045120 * X ^ 9
        + 776114240 * X ^ 8 - 12842440 * X ^ 7 - 74265768 * X ^ 6 - 23403552 * X ^ 5
        - 3220664 * X ^ 4 - 149708 * X ^ 3 + 5582 * X ^ 2 + 131 * X - 45) / (4 * X * (2 * X
        + 1) ^ 2 * (X + 1) ^ 3 * (5 * X + 1) ^ 3 * (10 * X ^ 2 + 6 * X - 1) ^ 5),
        -(2457600 * X ^ 14 + 7086080 * X ^ 13 + 7915520 * X ^ 12 + 24644736 * X ^ 11
            + 72965088 * X ^ 10 + 100288536 * X ^ 9 + 70862340 * X ^ 8 + 26827550 * X ^ 7
            + 4174118 * X ^ 6 - 1015695 * X ^ 5 - 650295 * X ^ 4 - 123945 * X ^ 3 - 8172 * X ^ 2
            + 224 * X + 35) / (2 * X * (2 * X + 1) ^ 2 * (X + 1) ^ 3 * (5 * X
            + 1) ^ 3 * (10 * X ^ 2 + 6 * X - 1) ^ 4),
        (4 * X - 1) * (4 * X + 1) * (8 * X ^ 2 + 12 * X + 1) * (2 * X ^ 2 + 1) ^ 2 * (640 * X ^ 4
            + 1572 * X ^ 3 + 1198 * X ^ 2 + 309 * X + 25) / (4 * X * (2 * X + 1) ^ 2 * (X
            + 1) ^ 3 * (5 * X + 1) ^ 3 * (10 * X ^ 2 + 6 * X - 1) ^ 3),
        (30720000 * X ^ 16 + 1344000 * X ^ 15 + 190969600 * X ^ 14 + 2174208960 * X ^ 13
            + 6141325760 * X ^ 12 + 8311477376 * X ^ 11 + 6141243584 * X ^ 10 + 2394044048 * X ^ 9
            + 299830848 * X ^ 8 - 134329504 * X ^ 7 - 69246512 * X ^ 6 - 12777536 * X ^ 5
            - 917096 * X ^ 4 - 28562 * X ^ 3 - 6706 * X ^ 2 - 305 * X + 45) / (4 * X * (2 * X
            + 1) ^ 2 * (X + 1) ^ 3 * (5 * X + 1) ^ 3 * (10 * X ^ 2 + 6 * X - 1) ^ 5),
        -(11264000 * X ^ 14 + 7673600 * X ^ 13 - 846720 * X ^ 12 + 162574528 * X ^ 11
            + 451935952 * X ^ 10 + 499023784 * X ^ 9 + 267804648 * X ^ 8 + 60222408 * X ^ 7
            - 6899204 * X ^ 6 - 7874014 * X ^ 5 - 1767814 * X ^ 4 - 92080 * X ^ 3 + 11974 * X ^ 2
            + 253 * X - 115) / (4 * X * (2 * X + 1) ^ 2 * (X + 1) ^ 3 * (5 * X
            + 1) ^ 3 * (10 * X ^ 2 + 6 * X - 1) ^ 4),
        (1228800 * X ^ 12 + 2256640 * X ^ 11 + 2199040 * X ^ 10 + 6500368 * X ^ 9
            + 11415448 * X ^ 8 + 8962396 * X ^ 7 + 3448540 * X ^ 6 + 470918 * X ^ 5
            - 198106 * X ^ 4 - 95158 * X ^ 3 - 11458 * X ^ 2 + 317 * X + 95) / (4 * X * (2 * X
            + 1) ^ 2 * (X + 1) ^ 3 * (5 * X + 1) ^ 3 * (10 * X ^ 2 + 6 * X - 1) ^ 3),
        -(4 * X - 1) * (4 * X + 1) * (2 * X ^ 2 + 1) ^ 2 * (640 * X ^ 4 + 1572 * X ^ 3
            + 1198 * X ^ 2 + 309 * X + 25) / (4 * X * (2 * X + 1) ^ 2 * (X + 1) ^ 3 * (5 * X
            + 1) ^ 3 * (10 * X ^ 2 + 6 * X - 1) ^ 2)]



/- #### [6.2.5]  Symbol identity: the criterion applies to the data for k = 0, 1, 2 -/

lemma levelFirstStep_weight (X n j : ℂ) (h0 : X ≠ 0) (ha : X + 1 ≠ 0) (hb : 2 * X + 1 ≠ 0)
        (hs : 4 * X + 1 ≠ 0) (hc : 5 * X + 1 ≠ 0) (hd : 10 * X ^ 2 + 6 * X - 1 ≠ 0) :
        ∑ b : Fin 4, (X * (![-4 / (4 * X + 1) ^ 2, 0, 0, 0] : Fin 4 → ℂ) b
                - levelFirstNumerator X b / levelFirstDenominator X) * n ^ (b : ℕ)
            + (∑ b : Fin 4, (![1 / (4 * X + 1), 0, 0, 0] : Fin 4 → ℂ) b * n ^ (b : ℕ))
                * (-(3 * (2 * X + 1)) / ((X + 1) * (4 * X + 1)) * j + 4 * (X + 1) / (4 * X + 1) * n)
            = levelFirstMultiplier X 0 * operatorLWeight 0 (levelCurveP X) (levelCurveQ X) n
                + levelFirstMultiplier X 1 * operatorLWeight 1 (levelCurveP X) (levelCurveQ X) n
                + levelFirstMultiplier X 2 * operatorLWeight 2 (levelCurveP X) (levelCurveQ X) n
                + levelFirstMultiplier X 3 * operatorXWeight 0 (levelCurveP X) (levelCurveQ X) n j
                + levelFirstMultiplier X 4 * operatorXWeight 1 (levelCurveP X) (levelCurveQ X) n j
                + levelFirstMultiplier X 5 * operatorXWeight 2 (levelCurveP X) (levelCurveQ X) n j
                + levelFirstMultiplier X 6
                    * operatorXWeight 3 (levelCurveP X) (levelCurveQ X) n j := by
    have e3 : ((3 : Fin 4) : ℕ) = 3 := rfl
    simp only [Fin.sum_univ_four, Fin.val_zero, Fin.val_one, Fin.val_two, e3,
        levelFirstNumerator, levelFirstDenominator, levelFirstMultiplier,
        operatorLWeight, operatorXWeight, thetaMonomialWeight, derivativeMonomialWeight,
        operatorLMonomials, operatorXThetaMonomials, operatorXDerivativeMonomials, List.map_cons,
        List.map_nil, List.sum_cons, List.sum_nil, levelCurveP, levelCurveQ, Fin.isValue,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    push_cast
    obtain ⟨a, ea⟩ : ∃ a, a = X + 1 := ⟨_, rfl⟩
    obtain ⟨b, eb⟩ : ∃ b, b = 2 * X + 1 := ⟨_, rfl⟩
    obtain ⟨s, es⟩ : ∃ s, s = 4 * X + 1 := ⟨_, rfl⟩
    obtain ⟨c, ec⟩ : ∃ c, c = 5 * X + 1 := ⟨_, rfl⟩
    obtain ⟨d, ed⟩ : ∃ d, d = 10 * X ^ 2 + 6 * X - 1 := ⟨_, rfl⟩
    rw [← ea] at ha
    rw [← eb] at hb
    rw [← es] at hs
    rw [← ec] at hc
    rw [← ed] at hd
    simp only [← ea, ← eb, ← es, ← ec, ← ed]
    field_simp
    subst ea eb es ec ed
    ring

set_option maxHeartbeats 4000000 in
lemma levelSecondStep_weight (X n j : ℂ) (h0 : X ≠ 0) (ha : X + 1 ≠ 0) (hb : 2 * X + 1 ≠ 0)
        (hs : 4 * X + 1 ≠ 0) (hc : 5 * X + 1 ≠ 0) (hd : 10 * X ^ 2 + 6 * X - 1 ≠ 0) :
        ∑ b : Fin 4, (X * ((levelFirstNumeratorDerivative X b * levelFirstDenominator X
                    - levelFirstNumerator X b * levelFirstDenominatorDerivative X)
                    / levelFirstDenominator X ^ 2)
                - levelSecondNumerator X b / levelSecondDenominator X) * n ^ (b : ℕ)
            + (∑ b : Fin 4, levelFirstNumerator X b / levelFirstDenominator X * n ^ (b : ℕ))
                * (-(3 * (2 * X + 1)) / ((X + 1) * (4 * X + 1)) * j + 4 * (X + 1) / (4 * X + 1) * n)
            = levelSecondMultiplier X 0 * operatorLWeight 0 (levelCurveP X) (levelCurveQ X) n
                + levelSecondMultiplier X 1 * operatorLWeight 1 (levelCurveP X) (levelCurveQ X) n
                + levelSecondMultiplier X 2 * operatorLWeight 2 (levelCurveP X) (levelCurveQ X) n
                + levelSecondMultiplier X 3 * operatorXWeight 0 (levelCurveP X) (levelCurveQ X) n j
                + levelSecondMultiplier X 4 * operatorXWeight 1 (levelCurveP X) (levelCurveQ X) n j
                + levelSecondMultiplier X 5 * operatorXWeight 2 (levelCurveP X) (levelCurveQ X) n j
                + levelSecondMultiplier X 6
                    * operatorXWeight 3 (levelCurveP X) (levelCurveQ X) n j := by
    have e3 : ((3 : Fin 4) : ℕ) = 3 := rfl
    simp only [Fin.sum_univ_four, Fin.val_zero, Fin.val_one, Fin.val_two, e3,
        levelFirstNumerator, levelFirstDenominator, levelFirstNumeratorDerivative,
        levelFirstDenominatorDerivative, levelSecondNumerator, levelSecondDenominator,
        levelSecondMultiplier,
        operatorLWeight, operatorXWeight, thetaMonomialWeight, derivativeMonomialWeight,
        operatorLMonomials, operatorXThetaMonomials, operatorXDerivativeMonomials, List.map_cons,
        List.map_nil, List.sum_cons, List.sum_nil, levelCurveP, levelCurveQ, Fin.isValue,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    push_cast
    obtain ⟨a, ea⟩ : ∃ a, a = X + 1 := ⟨_, rfl⟩
    obtain ⟨b, eb⟩ : ∃ b, b = 2 * X + 1 := ⟨_, rfl⟩
    obtain ⟨s, es⟩ : ∃ s, s = 4 * X + 1 := ⟨_, rfl⟩
    obtain ⟨c, ec⟩ : ∃ c, c = 5 * X + 1 := ⟨_, rfl⟩
    obtain ⟨d, ed⟩ : ∃ d, d = 10 * X ^ 2 + 6 * X - 1 := ⟨_, rfl⟩
    rw [← ea] at ha
    rw [← eb] at hb
    rw [← es] at hs
    rw [← ec] at hc
    rw [← ed] at hd
    simp only [← ea, ← eb, ← es, ← ec, ← ed]
    field_simp
    subst ea eb es ec ed
    ring

set_option maxHeartbeats 4000000 in
lemma levelThirdStep_weight (X n j : ℂ) (h0 : X ≠ 0) (ha : X + 1 ≠ 0) (hb : 2 * X + 1 ≠ 0)
        (hs : 4 * X + 1 ≠ 0) (hc : 5 * X + 1 ≠ 0) (hd : 10 * X ^ 2 + 6 * X - 1 ≠ 0) :
        ∑ b : Fin 4, (X * ((levelSecondNumeratorDerivative X b * levelSecondDenominator X
                    - levelSecondNumerator X b * levelSecondDenominatorDerivative X)
                    / levelSecondDenominator X ^ 2)
                - levelThirdNumerator X b / levelThirdDenominator X) * n ^ (b : ℕ)
            + (∑ b : Fin 4, levelSecondNumerator X b / levelSecondDenominator X * n ^ (b : ℕ))
                * (-(3 * (2 * X + 1)) / ((X + 1) * (4 * X + 1)) * j + 4 * (X + 1) / (4 * X + 1) * n)
            = levelThirdMultiplier X 0 * operatorLWeight 0 (levelCurveP X) (levelCurveQ X) n
                + levelThirdMultiplier X 1 * operatorLWeight 1 (levelCurveP X) (levelCurveQ X) n
                + levelThirdMultiplier X 2 * operatorLWeight 2 (levelCurveP X) (levelCurveQ X) n
                + levelThirdMultiplier X 3 * operatorXWeight 0 (levelCurveP X) (levelCurveQ X) n j
                + levelThirdMultiplier X 4 * operatorXWeight 1 (levelCurveP X) (levelCurveQ X) n j
                + levelThirdMultiplier X 5 * operatorXWeight 2 (levelCurveP X) (levelCurveQ X) n j
                + levelThirdMultiplier X 6
                    * operatorXWeight 3 (levelCurveP X) (levelCurveQ X) n j := by
    have e3 : ((3 : Fin 4) : ℕ) = 3 := rfl
    simp only [Fin.sum_univ_four, Fin.val_zero, Fin.val_one, Fin.val_two, e3,
        levelSecondNumerator, levelSecondDenominator, levelSecondNumeratorDerivative,
        levelSecondDenominatorDerivative, levelThirdNumerator, levelThirdDenominator,
        levelThirdMultiplier,
        operatorLWeight, operatorXWeight, thetaMonomialWeight, derivativeMonomialWeight,
        operatorLMonomials, operatorXThetaMonomials, operatorXDerivativeMonomials, List.map_cons,
        List.map_nil, List.sum_cons, List.sum_nil, levelCurveP, levelCurveQ, Fin.isValue,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    push_cast
    obtain ⟨a, ea⟩ : ∃ a, a = X + 1 := ⟨_, rfl⟩
    obtain ⟨b, eb⟩ : ∃ b, b = 2 * X + 1 := ⟨_, rfl⟩
    obtain ⟨s, es⟩ : ∃ s, s = 4 * X + 1 := ⟨_, rfl⟩
    obtain ⟨c, ec⟩ : ∃ c, c = 5 * X + 1 := ⟨_, rfl⟩
    obtain ⟨d, ed⟩ : ∃ d, d = 10 * X ^ 2 + 6 * X - 1 := ⟨_, rfl⟩
    rw [← ea] at ha
    rw [← eb] at hb
    rw [← es] at hs
    rw [← ec] at hc
    rw [← ed] at hd
    simp only [← ea, ← eb, ← es, ← ec, ← ed]
    field_simp
    subst ea eb es ec ed
    ring



/- #### [6.2.6]  Derivatives: the numerators and the denominators have the stated derivatives -/

lemma hasDerivAt_levelFirstNumerator (X : ℂ) (b : Fin 4) :
        HasDerivAt (fun Y => levelFirstNumerator Y b) (levelFirstNumeratorDerivative X b) X := by
    fin_cases b
    all_goals
        simp only [levelFirstNumerator, levelFirstNumeratorDerivative, Fin.zero_eta, Fin.mk_one,
            Fin.reduceFinMk, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
        refine HasDerivAt.congr_deriv (DifferentiableAt.hasDerivAt (by fun_prop)) ?_
        simp (disch := fun_prop) [deriv_fun_mul, deriv_fun_add, deriv_fun_sub, deriv_fun_pow]
        ring

lemma hasDerivAt_levelFirstDenominator (X : ℂ) :
        HasDerivAt levelFirstDenominator (levelFirstDenominatorDerivative X) X := by
    unfold levelFirstDenominator levelFirstDenominatorDerivative
    refine HasDerivAt.congr_deriv (DifferentiableAt.hasDerivAt (by fun_prop)) ?_
    simp (disch := fun_prop) [deriv_fun_mul, deriv_fun_add, deriv_fun_sub, deriv_fun_pow]
    ring

lemma hasDerivAt_levelSecondNumerator (X : ℂ) (b : Fin 4) :
        HasDerivAt (fun Y => levelSecondNumerator Y b) (levelSecondNumeratorDerivative X b) X := by
    fin_cases b
    all_goals
        simp only [levelSecondNumerator, levelSecondNumeratorDerivative, Fin.zero_eta, Fin.mk_one,
            Fin.reduceFinMk, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
        refine HasDerivAt.congr_deriv (DifferentiableAt.hasDerivAt (by fun_prop)) ?_
        simp (disch := fun_prop) [deriv_fun_mul, deriv_fun_add, deriv_fun_sub, deriv_fun_pow]
        ring

lemma hasDerivAt_levelSecondDenominator (X : ℂ) :
        HasDerivAt levelSecondDenominator (levelSecondDenominatorDerivative X) X := by
    unfold levelSecondDenominator levelSecondDenominatorDerivative
    refine HasDerivAt.congr_deriv (DifferentiableAt.hasDerivAt (by fun_prop)) ?_
    simp (disch := fun_prop) [deriv_fun_mul, deriv_fun_add, deriv_fun_sub, deriv_fun_pow]
    ring



/- #### [6.2.7]  Nonvanishing: the factors of the D_k and of G are not zero for |X| < 1/10 -/

lemma mul_add_one_ne_zero_of_norm_lt {c X : ℂ} (h : ‖c‖ * ‖X‖ < 1) : c * X + 1 ≠ 0 := by
    intro h0
    have h1 := congrArg norm (eq_neg_of_add_eq_zero_left h0)
    rw [norm_mul, norm_neg, norm_one] at h1
    linarith

lemma levelDenominator_factors_ne_zero {X : ℂ} (hX : ‖X‖ < 1 / 10) :
        X + 1 ≠ 0 ∧ 2 * X + 1 ≠ 0 ∧ 4 * X + 1 ≠ 0 ∧ 5 * X + 1 ≠ 0 ∧ 1 - 4 * X ≠ 0
            ∧ 10 * X ^ 2 + 6 * X - 1 ≠ 0 := by
    have h0 := norm_nonneg X
    have n2 : ‖(2 : ℂ)‖ = 2 := by simp
    have n4 : ‖(4 : ℂ)‖ = 4 := by simp
    have n5 : ‖(5 : ℂ)‖ = 5 := by simp
    have n6 : ‖(6 : ℂ)‖ = 6 := by simp
    have n10 : ‖(10 : ℂ)‖ = 10 := by simp
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    next =>
        have h := mul_add_one_ne_zero_of_norm_lt (c := 1) (X := X) (by rw [norm_one]; linarith)
        rwa [one_mul] at h
    next =>
        exact mul_add_one_ne_zero_of_norm_lt (by rw [n2]; linarith)
    next =>
        exact mul_add_one_ne_zero_of_norm_lt (by rw [n4]; linarith)
    next =>
        exact mul_add_one_ne_zero_of_norm_lt (by rw [n5]; linarith)
    next =>
        have h := mul_add_one_ne_zero_of_norm_lt (c := -4) (X := X) (by rw [norm_neg, n4]; linarith)
        intro h1
        exact h (by linear_combination h1)
    next =>
        intro h
        have h1 : (1 : ℂ) = 10 * X ^ 2 + 6 * X := by linear_combination -h
        have h2 := congrArg norm h1
        rw [norm_one] at h2
        have h3 : ‖10 * X ^ 2 + 6 * X‖ ≤ 10 * ‖X‖ ^ 2 + 6 * ‖X‖ := by
            refine (norm_add_le _ _).trans ?_
            rw [norm_mul, norm_mul, norm_pow, n10, n6]
        nlinarith



/- #### [6.2.8]  Differential system: X u′ = J_1, X J_1′ = J_2, X J_2′ = J_3 for 0 < |X| < 1/10 -/

noncomputable def levelCurveFunction (X : ℂ) : ℂ := levelCurveMoment 0 0 X / (4 * X + 1)

noncomputable def levelCurveJet (N : ℂ → Fin 4 → ℂ) (D : ℂ → ℂ) (X : ℂ) : ℂ :=
    ∑ b : Fin 4, N X b / D X * levelCurveMoment 0 b X

lemma hasDerivAt_levelCurveFunction {X : ℂ} (hX : ‖X‖ < 1 / 10) (hX0 : X ≠ 0) :
        HasDerivAt levelCurveFunction
            (levelCurveJet levelFirstNumerator levelFirstDenominator X / X) X := by
    obtain ⟨ha, hb, hs, hc, -, hd⟩ := levelDenominator_factors_ne_zero hX
    have hX' : ‖X‖ < 501 / 5000 := by linarith
    have hA : ∀ b : Fin 4, HasDerivAt (fun Y : ℂ => (![1 / (4 * Y + 1), 0, 0, 0] : Fin 4 → ℂ) b)
            ((![-4 / (4 * X + 1) ^ 2, 0, 0, 0] : Fin 4 → ℂ) b) X := by
        intro b
        fin_cases b
        next =>
            have h1 : HasDerivAt (fun Y : ℂ => 4 * Y + 1) (4 * 1) X :=
                ((hasDerivAt_id' X).const_mul 4).add_const 1
            show HasDerivAt (fun Y : ℂ => 1 / (4 * Y + 1)) (-4 / (4 * X + 1) ^ 2) X
            exact ((hasDerivAt_const X (1 : ℂ)).div h1 hs).congr_deriv (by ring)
        · exact hasDerivAt_const X (0 : ℂ)
        · exact hasDerivAt_const X (0 : ℂ)
        · exact hasDerivAt_const X (0 : ℂ)
    have hf : levelCurveFunction = fun Y : ℂ => ∑ b : Fin 4,
            (![1 / (4 * Y + 1), 0, 0, 0] : Fin 4 → ℂ) b * levelCurveMoment 0 b Y := by
        funext Y
        simp [levelCurveFunction, Fin.sum_univ_four]
        ring
    rw [hf]
    exact hasDerivAt_levelCurveCombination hX' hX0
        (fun b => levelFirstNumerator X b / levelFirstDenominator X) (levelFirstMultiplier X) hA
        (fun n j => levelFirstStep_weight X n j hX0 ha hb hs hc hd)

lemma hasDerivAt_levelCurveJet_first {X : ℂ} (hX : ‖X‖ < 1 / 10) (hX0 : X ≠ 0) :
        HasDerivAt (levelCurveJet levelFirstNumerator levelFirstDenominator)
            (levelCurveJet levelSecondNumerator levelSecondDenominator X / X) X := by
    obtain ⟨ha, hb, hs, hc, -, hd⟩ := levelDenominator_factors_ne_zero hX
    have hX' : ‖X‖ < 501 / 5000 := by linarith
    have hD : levelFirstDenominator X ≠ 0 := by
        unfold levelFirstDenominator
        exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero
            two_ne_zero hX0) ha) hb) (pow_ne_zero 2 hs)) hc) hd
    exact hasDerivAt_levelCurveCombination hX' hX0
        (fun b => levelSecondNumerator X b / levelSecondDenominator X) (levelSecondMultiplier X)
        (fun b => (hasDerivAt_levelFirstNumerator X b).div (hasDerivAt_levelFirstDenominator X) hD)
        (fun n j => levelSecondStep_weight X n j hX0 ha hb hs hc hd)

lemma hasDerivAt_levelCurveJet_second {X : ℂ} (hX : ‖X‖ < 1 / 10) (hX0 : X ≠ 0) :
        HasDerivAt (levelCurveJet levelSecondNumerator levelSecondDenominator)
            (levelCurveJet levelThirdNumerator levelThirdDenominator X / X) X := by
    obtain ⟨ha, hb, hs, hc, -, hd⟩ := levelDenominator_factors_ne_zero hX
    have hX' : ‖X‖ < 501 / 5000 := by linarith
    have hD : levelSecondDenominator X ≠ 0 := by
        unfold levelSecondDenominator
        exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero
            two_ne_zero (pow_ne_zero 2 ha)) hb) (pow_ne_zero 3 hs)) (pow_ne_zero 2 hc)) hd
    exact hasDerivAt_levelCurveCombination hX' hX0
        (fun b => levelThirdNumerator X b / levelThirdDenominator X) (levelThirdMultiplier X)
        (fun b => (hasDerivAt_levelSecondNumerator X b).div (hasDerivAt_levelSecondDenominator X)
            hD)
        (fun n j => levelThirdStep_weight X n j hX0 ha hb hs hc hd)



/- #### [6.2.9]  Differential equation: L30 u = 0, as a relation between u, J_1, J_2 and J_3 -/

lemma levelThirty_relation_coefficient {X : ℂ} (hX : ‖X‖ < 1 / 10) (hX0 : X ≠ 0) (b : Fin 4) :
        levelThirtyPolynomial X * (levelThirdNumerator X b / levelThirdDenominator X)
            + (9 * X - 33 * X ^ 2 - 432 * X ^ 3 - 480 * X ^ 4)
                * (levelSecondNumerator X b / levelSecondDenominator X)
            + (7 * X - 38 * X ^ 2 - 664 * X ^ 3 - 940 * X ^ 4)
                * (levelFirstNumerator X b / levelFirstDenominator X)
            + (2 * X - 16 * X ^ 2 - 348 * X ^ 3 - 600 * X ^ 4)
                * ((![1 / (4 * X + 1), 0, 0, 0] : Fin 4 → ℂ) b) = 0 := by
    obtain ⟨ha, hb, hs, hc, -, hd⟩ := levelDenominator_factors_ne_zero hX
    obtain ⟨a, ea⟩ : ∃ a, a = X + 1 := ⟨_, rfl⟩
    obtain ⟨b', eb⟩ : ∃ b', b' = 2 * X + 1 := ⟨_, rfl⟩
    obtain ⟨s, es⟩ : ∃ s, s = 4 * X + 1 := ⟨_, rfl⟩
    obtain ⟨c, ec⟩ : ∃ c, c = 5 * X + 1 := ⟨_, rfl⟩
    obtain ⟨d, ed⟩ : ∃ d, d = 10 * X ^ 2 + 6 * X - 1 := ⟨_, rfl⟩
    rw [← ea] at ha
    rw [← eb] at hb
    rw [← es] at hs
    rw [← ec] at hc
    rw [← ed] at hd
    fin_cases b
    all_goals
        simp only [levelThirtyPolynomial, levelThirdNumerator, levelThirdDenominator,
            levelSecondNumerator, levelSecondDenominator, levelFirstNumerator,
            levelFirstDenominator, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
            Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
        simp only [← ea, ← eb, ← es, ← ec, ← ed]
        field_simp
        subst ea eb es ec ed
        ring

lemma levelThirty_relation {X : ℂ} (hX : ‖X‖ < 1 / 10) (hX0 : X ≠ 0) :
        levelThirtyPolynomial X * levelCurveJet levelThirdNumerator levelThirdDenominator X
            + (9 * X - 33 * X ^ 2 - 432 * X ^ 3 - 480 * X ^ 4)
                * levelCurveJet levelSecondNumerator levelSecondDenominator X
            + (7 * X - 38 * X ^ 2 - 664 * X ^ 3 - 940 * X ^ 4)
                * levelCurveJet levelFirstNumerator levelFirstDenominator X
            + (2 * X - 16 * X ^ 2 - 348 * X ^ 3 - 600 * X ^ 4) * levelCurveFunction X = 0 := by
    have r0 := levelThirty_relation_coefficient hX hX0 0
    have r1 := levelThirty_relation_coefficient hX hX0 1
    have r2 := levelThirty_relation_coefficient hX hX0 2
    have r3 := levelThirty_relation_coefficient hX hX0 3
    simp only [Fin.isValue, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
        at r0 r1 r2 r3
    have e3 : ((3 : Fin 4) : ℕ) = 3 := rfl
    simp only [levelCurveJet, levelCurveFunction, Fin.sum_univ_four, Fin.val_zero, Fin.val_one,
        Fin.val_two, e3]
    linear_combination (levelCurveMoment 0 0 X) * r0 + (levelCurveMoment 0 1 X) * r1
        + (levelCurveMoment 0 2 X) * r2 + (levelCurveMoment 0 3 X) * r3



/- #### [6.2.10]  Holomorphy: u is holomorphic on |X| < 501/5000, hence a power series ∑ c_n X^n -/

lemma differentiableAt_levelCurveFunction {X : ℂ} (hX : ‖X‖ < 501 / 5000) :
        DifferentiableAt ℂ levelCurveFunction X := by
    show DifferentiableAt ℂ (fun Y => levelCurveMoment 0 0 Y / (4 * Y + 1)) X
    exact (hasDerivAt_levelCurveMoment_aux 0 0 hX).differentiableAt.div (by fun_prop)
        (four_mul_add_one_ne_zero hX)

lemma exists_levelCurveFunction_series :
        ∃ c : ℕ → ℂ, ∀ X : ℂ, ‖X‖ < 1001 / 10000 →
            HasSum (fun n : ℕ => c n * X ^ n) (levelCurveFunction X) := by
    have hd : DifferentiableOn ℂ levelCurveFunction
            (Metric.closedBall 0 ((1001 / 10000 : NNReal) : ℝ)) := by
        intro X hX
        have h1 : ‖X‖ ≤ 1001 / 10000 := by simpa using hX
        exact (differentiableAt_levelCurveFunction (by linarith)).differentiableWithinAt
    have hp := hd.hasFPowerSeriesOnBall (by norm_num)
    refine ⟨fun n => (cauchyPowerSeries levelCurveFunction 0
        ((1001 / 10000 : NNReal) : ℝ)).coeff n, fun X hX => ?_⟩
    have hmem : X ∈ Metric.eball (0 : ℂ) ((1001 / 10000 : NNReal) : ENNReal) := by
        rw [Metric.eball_coe, mem_ball_zero_iff]
        simpa using hX
    have h := hp.hasSum hmem
    rw [zero_add] at h
    convert h using 1
    funext n
    rw [FormalMultilinearSeries.apply_eq_pow_smul_coeff, smul_eq_mul, mul_comm]



/- #### [6.2.11]  Power series: X d/dX of ∑ c_n X^n is ∑ n c_n X^n in the disc of convergence -/

lemma eulerDerivative_tsum_pow (c : ℕ → ℂ) {R : ℝ}
        (hc : ∀ x : ℂ, ‖x‖ < R → Summable fun n : ℕ => c n * x ^ n) {x : ℂ} (hx : ‖x‖ < R) :
        Summable (fun n : ℕ => (n : ℂ) * c n * x ^ n)
            ∧ (x ≠ 0 → HasDerivAt (fun y => ∑' n : ℕ, c n * y ^ n)
                ((∑' n : ℕ, (n : ℂ) * c n * x ^ n) / x) x) := by
    obtain ⟨hs, hd⟩ := hasDerivAt_tsum_pow c hc hx
    have e : (fun n : ℕ => (n : ℂ) * c n * x ^ n)
            = fun n : ℕ => x * (c n * (n * x ^ (n - 1))) := by
        funext n
        cases n with
        | zero => simp
        | succ m =>
            rw [Nat.add_sub_cancel, pow_succ]
            ring
    refine ⟨by rw [e]; exact hs.mul_left x, fun hx0 => hd.congr_deriv ?_⟩
    rw [e, tsum_mul_left, mul_div_cancel_left₀ _ hx0]



/- #### [6.2.12]  Power series: a series vanishing for 0 < |X| < r has all coefficients zero -/

lemma coeff_zero_eq_zero_of_hasSum_zero {r : ℝ} (hr : 0 < r) (d : ℕ → ℂ)
        (h : ∀ X : ℂ, ‖X‖ < r → X ≠ 0 → HasSum (fun n : ℕ => d n * X ^ n) 0) : d 0 = 0 := by
    have hs : ∀ X : ℂ, ‖X‖ < r → Summable fun n : ℕ => d n * X ^ n := by
        intro X hX
        by_cases hX0 : X = 0
        next =>
            subst hX0
            exact (hasSum_single 0 (fun n hn => by simp [hn])).summable
        · exact (h X hX hX0).summable
    have hcont : ContinuousAt (fun y : ℂ => ∑' n : ℕ, d n * y ^ n) 0 :=
        (hasDerivAt_tsum_pow d hs (by simpa using hr)).2.continuousAt
    have h0 : (∑' n : ℕ, d n * (0 : ℂ) ^ n) = d 0 := by
        rw [tsum_eq_single 0 (fun n hn => by simp [hn])]
        simp
    have hev : ∀ᶠ y in 𝓝[≠] (0 : ℂ), (∑' n : ℕ, d n * y ^ n) = 0 := by
        filter_upwards [nhdsWithin_le_nhds (Metric.ball_mem_nhds (0 : ℂ) hr),
            self_mem_nhdsWithin] with y hy hy0
        exact (h y (mem_ball_zero_iff.mp hy) hy0).tsum_eq
    have hlim : Tendsto (fun y : ℂ => ∑' n : ℕ, d n * y ^ n) (𝓝[≠] 0) (𝓝 (d 0)) := by
        rw [← h0]
        exact hcont.tendsto.mono_left nhdsWithin_le_nhds
    have hlim0 : Tendsto (fun y : ℂ => ∑' n : ℕ, d n * y ^ n) (𝓝[≠] 0) (𝓝 0) :=
        (tendsto_congr' hev).mpr tendsto_const_nhds
    exact tendsto_nhds_unique hlim hlim0

lemma coeff_eq_zero_of_hasSum_zero {r : ℝ} (hr : 0 < r) (n : ℕ) :
        ∀ d : ℕ → ℂ, (∀ X : ℂ, ‖X‖ < r → X ≠ 0 → HasSum (fun n : ℕ => d n * X ^ n) 0) →
            d n = 0 := by
    induction n with
    | zero => exact coeff_zero_eq_zero_of_hasSum_zero hr
    | succ n ih =>
        intro d h
        have hd0 := coeff_zero_eq_zero_of_hasSum_zero hr d h
        refine ih (fun n => d (n + 1)) fun X hX hX0 => ?_
        have h2 := ((hasSum_nat_add_iff' 1).mpr (h X hX hX0)).mul_left X⁻¹
        convert h2 using 1
        next =>
            funext n
            rw [pow_succ]
            field_simp
        · simp [hd0]



/- #### [6.2.13]  Power series: multiplication by X^i shifts the coefficients by i -/

lemma hasSum_shift_pow {f : ℕ → ℂ} {s X : ℂ} (i : ℕ) (h : HasSum (fun n : ℕ => f n * X ^ n) s) :
        HasSum (fun n : ℕ => (if i ≤ n then f (n - i) else 0) * X ^ n) (X ^ i * s) := by
    refine (hasSum_nat_add_iff' i).mp ?_
    have h0 : ∑ k ∈ Finset.range i, (if i ≤ k then f (k - i) else 0) * X ^ k = 0 :=
        Finset.sum_eq_zero fun k hk => by
            rw [ite_eq_right (not_le.mpr (Finset.mem_range.mp hk)), zero_mul]
    rw [h0, sub_zero]
    convert h.mul_left (X ^ i) using 1
    funext n
    rw [ite_eq_left (Nat.le_add_left i n), Nat.add_sub_cancel, pow_add]
    ring



/- #### [6.2.14]  Coefficient recurrence: the coefficient of X^n in L30 (∑ c_m X^m), zero for u -/

def levelThirtyRecurrenceTerm (c : ℕ → ℂ) (i : ℕ) (g α β γ : ℂ) (n : ℕ) : ℂ :=
    if i ≤ n then
        (g * ((n - i : ℕ) : ℂ) ^ 3 + α * ((n - i : ℕ) : ℂ) ^ 2 + β * ((n - i : ℕ) : ℂ) + γ)
            * c (n - i)
    else 0

def levelThirtyRecurrenceDefect (c : ℕ → ℂ) (n : ℕ) : ℂ :=
    (n : ℂ) ^ 3 * c n + levelThirtyRecurrenceTerm c 1 6 9 7 2 n
        + levelThirtyRecurrenceTerm c 2 (-11) (-33) (-38) (-16) n
        + levelThirtyRecurrenceTerm c 3 (-96) (-432) (-664) (-348) n
        + levelThirtyRecurrenceTerm c 4 (-80) (-480) (-940) (-600) n

lemma levelThirtyRecurrenceDefect_eq_zero {c : ℕ → ℂ}
        (hc : ∀ X : ℂ, ‖X‖ < 1001 / 10000 →
            HasSum (fun n : ℕ => c n * X ^ n) (levelCurveFunction X)) (n : ℕ) :
        levelThirtyRecurrenceDefect c n = 0 := by
    refine coeff_eq_zero_of_hasSum_zero (r := 1 / 10) (by norm_num) n _ fun X hX hX0 => ?_
    have hR : ‖X‖ < 1001 / 10000 := by linarith
    have hs0 : ∀ x : ℂ, ‖x‖ < 1001 / 10000 → Summable fun n : ℕ => c n * x ^ n :=
        fun x hx => (hc x hx).summable
    have hs1 := fun (x : ℂ) (hx : ‖x‖ < 1001 / 10000) => (eulerDerivative_tsum_pow c hs0 hx).1
    have hs2 := fun (x : ℂ) (hx : ‖x‖ < 1001 / 10000) =>
        (eulerDerivative_tsum_pow (fun n : ℕ => (n : ℂ) * c n) hs1 hx).1
    have hs3 := fun (x : ℂ) (hx : ‖x‖ < 1001 / 10000) =>
        (eulerDerivative_tsum_pow (fun n : ℕ => (n : ℂ) * ((n : ℂ) * c n)) hs2 hx).1
    have hU : ∀ Y : ℂ, ‖Y‖ < 1 / 10 → Y ≠ 0 → {Z : ℂ | ‖Z‖ < 1 / 10 ∧ Z ≠ 0} ∈ 𝓝 Y := by
        intro Y hY hY0
        have ho : IsOpen {Z : ℂ | ‖Z‖ < 1 / 10 ∧ Z ≠ 0} := by
            have h1 : {Z : ℂ | ‖Z‖ < 1 / 10 ∧ Z ≠ 0} = Metric.ball (0 : ℂ) (1 / 10) ∩ {0}ᶜ := by
                ext Z
                simp
            rw [h1]
            exact Metric.isOpen_ball.inter isOpen_compl_singleton
        exact ho.mem_nhds ⟨hY, hY0⟩
    have e1 : ∀ Y : ℂ, ‖Y‖ < 1 / 10 → Y ≠ 0 →
            levelCurveJet levelFirstNumerator levelFirstDenominator Y
                = ∑' n : ℕ, (n : ℂ) * c n * Y ^ n := by
        intro Y hY hY0
        have hA := hasDerivAt_levelCurveFunction hY hY0
        have hB := (eulerDerivative_tsum_pow c hs0 (show ‖Y‖ < 1001 / 10000 by linarith)).2 hY0
        have hev : levelCurveFunction =ᶠ[𝓝 Y] fun y => ∑' n : ℕ, c n * y ^ n := by
            filter_upwards [Metric.isOpen_ball.mem_nhds (mem_ball_zero_iff.mpr
                (show ‖Y‖ < 1001 / 10000 by linarith))] with Z hZ
            exact ((hc Z (mem_ball_zero_iff.mp hZ)).tsum_eq).symm
        exact (div_left_inj₀ hY0).mp (hA.unique (hB.congr_of_eventuallyEq hev))
    have e2 : ∀ Y : ℂ, ‖Y‖ < 1 / 10 → Y ≠ 0 →
            levelCurveJet levelSecondNumerator levelSecondDenominator Y
                = ∑' n : ℕ, (n : ℂ) * ((n : ℂ) * c n) * Y ^ n := by
        intro Y hY hY0
        have hA := hasDerivAt_levelCurveJet_first hY hY0
        have hB := (eulerDerivative_tsum_pow (fun n : ℕ => (n : ℂ) * c n) hs1
            (show ‖Y‖ < 1001 / 10000 by linarith)).2 hY0
        have hev : levelCurveJet levelFirstNumerator levelFirstDenominator
                =ᶠ[𝓝 Y] fun y => ∑' n : ℕ, (n : ℂ) * c n * y ^ n := by
            filter_upwards [hU Y hY hY0] with Z hZ
            exact e1 Z hZ.1 hZ.2
        exact (div_left_inj₀ hY0).mp (hA.unique (hB.congr_of_eventuallyEq hev))
    have e3 : ∀ Y : ℂ, ‖Y‖ < 1 / 10 → Y ≠ 0 →
            levelCurveJet levelThirdNumerator levelThirdDenominator Y
                = ∑' n : ℕ, (n : ℂ) * ((n : ℂ) * ((n : ℂ) * c n)) * Y ^ n := by
        intro Y hY hY0
        have hA := hasDerivAt_levelCurveJet_second hY hY0
        have hB := (eulerDerivative_tsum_pow (fun n : ℕ => (n : ℂ) * ((n : ℂ) * c n)) hs2
            (show ‖Y‖ < 1001 / 10000 by linarith)).2 hY0
        have hev : levelCurveJet levelSecondNumerator levelSecondDenominator
                =ᶠ[𝓝 Y] fun y => ∑' n : ℕ, (n : ℂ) * ((n : ℂ) * c n) * y ^ n := by
            filter_upwards [hU Y hY hY0] with Z hZ
            exact e2 Z hZ.1 hZ.2
        exact (div_left_inj₀ hY0).mp (hA.unique (hB.congr_of_eventuallyEq hev))
    have H0 := hc X hR
    have H1 : HasSum (fun n : ℕ => (n : ℂ) * c n * X ^ n)
            (levelCurveJet levelFirstNumerator levelFirstDenominator X) := by
        rw [e1 X hX hX0]
        exact (hs1 X hR).hasSum
    have H2 : HasSum (fun n : ℕ => (n : ℂ) * ((n : ℂ) * c n) * X ^ n)
            (levelCurveJet levelSecondNumerator levelSecondDenominator X) := by
        rw [e2 X hX hX0]
        exact (hs2 X hR).hasSum
    have H3 : HasSum (fun n : ℕ => (n : ℂ) * ((n : ℂ) * ((n : ℂ) * c n)) * X ^ n)
            (levelCurveJet levelThirdNumerator levelThirdDenominator X) := by
        rw [e3 X hX hX0]
        exact (hs3 X hR).hasSum
    have K : ∀ g α β γ : ℂ, HasSum (fun n : ℕ =>
            (g * (n : ℂ) ^ 3 + α * (n : ℂ) ^ 2 + β * (n : ℂ) + γ) * c n * X ^ n)
            (g * levelCurveJet levelThirdNumerator levelThirdDenominator X
                + α * levelCurveJet levelSecondNumerator levelSecondDenominator X
                + β * levelCurveJet levelFirstNumerator levelFirstDenominator X
                + γ * levelCurveFunction X) := by
        intro g α β γ
        convert (((H3.mul_left g).add (H2.mul_left α)).add (H1.mul_left β)).add
            (H0.mul_left γ) using 1
        funext n
        ring
    have S := ((((K 1 0 0 0).add (hasSum_shift_pow 1 (K 6 9 7 2))).add
        (hasSum_shift_pow 2 (K (-11) (-33) (-38) (-16)))).add
        (hasSum_shift_pow 3 (K (-96) (-432) (-664) (-348)))).add
        (hasSum_shift_pow 4 (K (-80) (-480) (-940) (-600)))
    have rel := levelThirty_relation hX hX0
    unfold levelThirtyPolynomial at rel
    convert S using 1
    next =>
        funext n
        simp only [levelThirtyRecurrenceDefect, levelThirtyRecurrenceTerm]
        ring
    · linear_combination -rel



/- #### [6.2.15]  Coefficients: u(0) = 1, hence c_0 = 1, and c_n = T30(n) for every n -/

lemma levelCurveFunction_zero : levelCurveFunction 0 = 1 := by
    have hp : levelCurveP 0 = 0 := by simp [levelCurveP]
    have hq : levelCurveQ 0 = 0 := by simp [levelCurveQ]
    have hm : generatingMoment 0 0 (0 : ℂ) 0 = 1 := by
        rw [generatingMoment, tsum_eq_single (0, 0)]
        next => simp [doubleSeriesTerm, generatingCoefficient]
        next =>
            intro i hi
            have h : i.1 ≠ 0 ∨ i.2 ≠ 0 := by
                by_contra hcon
                exact hi (Prod.ext (not_not.mp (not_or.mp hcon).1) (not_not.mp (not_or.mp hcon).2))
            rcases h with h | h <;> simp [doubleSeriesTerm, h]
    simp [levelCurveFunction, levelCurveMoment, hp, hq, hm]

lemma levelCurveFunction_coefficient {c : ℕ → ℂ}
        (hc : ∀ X : ℂ, ‖X‖ < 1001 / 10000 →
            HasSum (fun n : ℕ => c n * X ^ n) (levelCurveFunction X)) (n : ℕ) :
        c n = (levelThirtyCoefficient n : ℂ) ∧ c (n + 1) = (levelThirtyCoefficient (n + 1) : ℂ)
            ∧ c (n + 2) = (levelThirtyCoefficient (n + 2) : ℂ)
            ∧ c (n + 3) = (levelThirtyCoefficient (n + 3) : ℂ) := by
    have hD := levelThirtyRecurrenceDefect_eq_zero hc
    induction n with
    | zero =>
        have h0 : c 0 = 1 := by
            have h := hc 0 (by norm_num)
            rw [levelCurveFunction_zero] at h
            have h' := (hasSum_single 0 (f := fun n : ℕ => c n * (0 : ℂ) ^ n)
                (fun n hn => by simp [hn])).unique h
            simpa using h'
        have t0 : levelThirtyCoefficient 0 = 1 := by decide +kernel
        have t1 : levelThirtyCoefficient 1 = -2 := by decide +kernel
        have t2 : levelThirtyCoefficient 2 = 8 := by decide +kernel
        have t3 : levelThirtyCoefficient 3 = -24 := by decide +kernel
        have d1 := hD 1
        have d2 := hD 2
        have d3 := hD 3
        simp [levelThirtyRecurrenceDefect, levelThirtyRecurrenceTerm] at d1 d2 d3
        have h1 : c 1 = -2 := by linear_combination d1 - 2 * h0
        have h2 : c 2 = 8 := by linear_combination (1 / 8 : ℂ) * d2 - 3 * h1 + 2 * h0
        have h3 : c 3 = -24 := by
            linear_combination (1 / 27 : ℂ) * d3 - (100 / 27 : ℂ) * h2 + (98 / 27 : ℂ) * h1
                + (348 / 27 : ℂ) * h0
        rw [t0, t1, t2, t3]
        push_cast
        exact ⟨h0, h1, h2, h3⟩
    | succ n ih =>
        obtain ⟨i0, i1, i2, i3⟩ := ih
        refine ⟨i1, i2, i3, ?_⟩
        have d := hD (n + 4)
        have hrec := congrArg (fun q : ℚ => (q : ℂ)) (levelThirtyCoefficient_add_four n)
        simp only [levelThirtyRecurrenceDefect, levelThirtyRecurrenceTerm] at d
        rw [ite_eq_left (by omega), ite_eq_left (by omega), ite_eq_left (by omega),
            ite_eq_left (by omega), show n + 4 - 1 = n + 3 from rfl,
            show n + 4 - 2 = n + 2 from rfl, show n + 4 - 3 = n + 1 from rfl,
            show n + 4 - 4 = n from rfl, i0, i1, i2, i3] at d
        push_cast at d hrec
        have hN : ((n : ℂ) + 4) ^ 3 ≠ 0 := by
            have h4 : ((n : ℂ) + 4) = ((n + 4 : ℕ) : ℂ) := by push_cast; ring
            rw [h4]
            exact pow_ne_zero 3 (Nat.cast_ne_zero.mpr (by omega))
        refine mul_left_cancel₀ hN ?_
        linear_combination d - hrec



/- #### [6.2.16]  Conclusion: u(X) = ∑ T30(n) X^n, hence the second part of Proposition 2.5 -/

lemma hasSum_levelCurveFunction {X : ℂ} (hX : ‖X‖ < 1001 / 10000) :
        HasSum (fun n : ℕ => (levelThirtyCoefficient n : ℂ) * X ^ n) (levelCurveFunction X) := by
    obtain ⟨c, hc⟩ := exists_levelCurveFunction_series
    have h := hc X hX
    have e : c = fun n : ℕ => (levelThirtyCoefficient n : ℂ) :=
        funext fun n => (levelCurveFunction_coefficient hc n).1
    rwa [e] at h

theorem curveRestriction : CurveRestriction := by
    intro ν hν
    obtain ⟨h1, h2⟩ := hν
    have hν0 : ν ≠ 0 := by linarith
    have hνpos : 0 < ν := by linarith
    have hXle : |(1 - ν) / (4 * ν)| ≤ 1 / 10 := by
        rw [abs_le]
        constructor
        next =>
            rw [le_div_iff₀ (by linarith)]
            linarith
        next =>
            rw [div_le_iff₀ (by linarith)]
            linarith
    have hX : ‖(((1 - ν) / (4 * ν) : ℝ) : ℂ)‖ < 1001 / 10000 := by
        rw [Complex.norm_real, Real.norm_eq_abs]
        linarith
    have hS := hasSum_levelCurveFunction hX
    have hp : ((curveP ν : ℝ) : ℂ) = levelCurveP (((1 - ν) / (4 * ν) : ℝ) : ℂ) := by
        have hν' : (ν : ℂ) ≠ 0 := by exact_mod_cast hν0
        unfold curveP levelCurveP
        push_cast
        field_simp
        ring
    have hq : ((curveT ν : ℝ) : ℂ) = levelCurveQ (((1 - ν) / (4 * ν) : ℝ) : ℂ) := by
        have hν' : (ν : ℂ) ≠ 0 := by exact_mod_cast hν0
        unfold curveT levelCurveQ
        push_cast
        field_simp
        ring
    have hV : ((generatingFunction (curveT ν) (curveX ν) : ℝ) : ℂ)
            = levelCurveMoment 0 0 (((1 - ν) / (4 * ν) : ℝ) : ℂ) := by
        rw [generatingFunction_eq, curveT_mul_curveX, levelCurveMoment, ← hp, ← hq,
            generatingMoment, generatingMoment, Complex.ofReal_tsum]
        refine tsum_congr fun i => ?_
        simp [doubleSeriesTerm]
    have hs : 4 * (((1 - ν) / (4 * ν) : ℝ) : ℂ) + 1 ≠ 0 :=
        four_mul_add_one_ne_zero (by linarith)
    have hT : ((∑' n : ℕ, (levelThirtyCoefficient n : ℝ) * ((1 - ν) / (4 * ν)) ^ n : ℝ) : ℂ)
            = levelCurveFunction (((1 - ν) / (4 * ν) : ℝ) : ℂ) := by
        rw [← hS.tsum_eq, Complex.ofReal_tsum]
        refine tsum_congr fun n => ?_
        push_cast
        ring
    apply Complex.ofReal_injective
    rw [hV]
    push_cast at hT ⊢
    rw [hT, levelCurveFunction]
    field_simp
    ring






/-   ## [ 7 ]  The functions w, X and H: −11 < H(τ0) < −5; w is invariant under W15 and Γ0(30) -/

/-  ### [7.1]  Enclosure inside Lemma 4.9: H(τ0) is real and −11 < H(τ0) < −5 -/

/- #### [7.1.1]  Partial products: between (1 − 2r)/(1 − r) and its inverse, real |x| ≤ r < 1/2 -/

lemma eulerPartialProduct_enclosure {x r : ℝ} (hr : r < 1 / 2) (hx : |x| ≤ r) (N : ℕ) :
        (1 - 2 * r) / (1 - r) ≤ ∏ n ∈ Finset.range N, (1 - x ^ (n + 1))
            ∧ ∏ n ∈ Finset.range N, (1 - x ^ (n + 1)) ≤ (1 - r) / (1 - 2 * r) := by
    have hr0 : 0 ≤ r := (abs_nonneg x).trans hx
    have h1 : 0 < 1 - r := by linarith
    have h2 : 0 < 1 - 2 * r := by linarith
    have key : 0 ≤ ∏ n ∈ Finset.range N, (1 - x ^ (n + 1))
            ∧ 1 - r * (1 - r ^ N) / (1 - r) ≤ ∏ n ∈ Finset.range N, (1 - x ^ (n + 1))
            ∧ (∏ n ∈ Finset.range N, (1 - x ^ (n + 1))) * (1 - r * (1 - r ^ N) / (1 - r)) ≤ 1 := by
        induction N with
        | zero => simp
        | succ N ih =>
            obtain ⟨p0, p1, p2⟩ := ih
            rw [Finset.prod_range_succ]
            generalize ∏ n ∈ Finset.range N, (1 - x ^ (n + 1)) = P at p0 p1 p2 ⊢
            have ha0 : 0 ≤ r ^ (N + 1) := pow_nonneg hr0 _
            have ha1 : r ^ (N + 1) ≤ 1 := pow_le_one₀ hr0 (by linarith)
            have hy : |x ^ (N + 1)| ≤ r ^ (N + 1) := by
                rw [abs_pow]
                exact pow_le_pow_left₀ (abs_nonneg x) hx _
            obtain ⟨hy1, hy2⟩ := abs_le.mp hy
            have ht0 : 0 ≤ r * (1 - r ^ N) / (1 - r) :=
                div_nonneg (mul_nonneg hr0 (sub_nonneg.mpr (pow_le_one₀ hr0 (by linarith)))) h1.le
            have ht : r * (1 - r ^ (N + 1)) / (1 - r)
                    = r * (1 - r ^ N) / (1 - r) + r ^ (N + 1) := by
                field_simp
                ring
            rw [ht]
            generalize r * (1 - r ^ N) / (1 - r) = t at p1 p2 ht0 ⊢
            generalize r ^ (N + 1) = a at ha0 ha1 hy1 hy2 ⊢
            generalize x ^ (N + 1) = y at hy1 hy2 ⊢
            refine ⟨mul_nonneg p0 (by linarith), ?_, ?_⟩
            next => nlinarith [mul_nonneg p0 (sub_nonneg.mpr hy2), mul_nonneg ht0 ha0,
                mul_nonneg (sub_nonneg.mpr p1) (sub_nonneg.mpr ha1)]
            next =>
                by_cases hs : 1 - (t + a) ≤ 0
                next => nlinarith [mul_nonneg p0 (show (0 : ℝ) ≤ 1 - y by linarith)]
                next =>
                    have hs' := (not_le.mp hs).le
                    nlinarith [mul_nonneg p0 (show (0 : ℝ) ≤ y + a by linarith),
                        mul_nonneg (mul_nonneg p0 (show (0 : ℝ) ≤ y + a by linarith)) hs',
                        mul_nonneg p0 (mul_nonneg ht0 ha0), mul_nonneg p0 (mul_nonneg ha0 ha0)]
    obtain ⟨p0, p1, p2⟩ := key
    have hN0 : 0 ≤ r ^ N := pow_nonneg hr0 _
    have ht : r * (1 - r ^ N) / (1 - r) ≤ r / (1 - r) := by
        apply div_le_div_of_nonneg_right _ h1.le
        nlinarith
    have e1 : (1 - 2 * r) / (1 - r) = 1 - r / (1 - r) := by
        field_simp
        ring
    have h3 : 0 < (1 - 2 * r) / (1 - r) := div_pos h2 h1
    refine ⟨by rw [e1]; linarith, ?_⟩
    rw [le_div_iff₀ h2]
    have h4 : (∏ n ∈ Finset.range N, (1 - x ^ (n + 1))) * ((1 - 2 * r) / (1 - r)) ≤ 1 := by
        rw [e1]
        nlinarith
    rw [mul_div_assoc', div_le_one h1] at h4
    linarith



/- #### [7.1.2]  Infinite product: ∏ (1 − x^m) lies between the same bounds, real |x| ≤ r < 1/2 -/

lemma eulerFunctionTprod_ofReal_enclosure {x r : ℝ} (hr : r < 1 / 2) (hx : |x| ≤ r) :
        ∃ p : ℝ, eulerFunctionTprod (x : ℂ) = p ∧ (1 - 2 * r) / (1 - r) ≤ p
            ∧ p ≤ (1 - r) / (1 - 2 * r) := by
    have hn : ‖(x : ℂ)‖ < 1 := by
        rw [Complex.norm_real, Real.norm_eq_abs]
        linarith
    have ht := (multipliable_one_sub_pow hn).tendsto_prod_tprod_nat
    have e : (fun N : ℕ => ∏ n ∈ Finset.range N, (1 - (x : ℂ) ^ (n + 1)))
            = fun N : ℕ => ((∏ n ∈ Finset.range N, (1 - x ^ (n + 1)) : ℝ) : ℂ) := by
        funext N
        push_cast
        rfl
    rw [e] at ht
    have hre := (Complex.continuous_re.tendsto _).comp ht
    have him := (Complex.continuous_im.tendsto _).comp ht
    simp only [Function.comp_def, Complex.ofReal_re, Complex.ofReal_im] at hre him
    have h0 : (∏' n : ℕ, (1 - (x : ℂ) ^ (n + 1))).im = 0 :=
        tendsto_nhds_unique him tendsto_const_nhds
    refine ⟨(∏' n : ℕ, (1 - (x : ℂ) ^ (n + 1))).re, ?_, ?_, ?_⟩
    next => exact Complex.ext rfl (by rw [eulerFunctionTprod, h0, Complex.ofReal_im])
    next => exact ge_of_tendsto' hre fun N => (eulerPartialProduct_enclosure hr hx N).1
    next => exact le_of_tendsto' hre fun N => (eulerPartialProduct_enclosure hr hx N).2



/- #### [7.1.3]  Nome: e^(2π i τ0) = −e^(−π√105/15), and 115/1000 < e^(−π√105/15) < 12/100 -/

lemma complexMultiplicationNome_eq_ofReal :
        cexp (2 * π * I * complexMultiplicationPoint)
            = ((-Real.exp (-(π * Real.sqrt 105 / 15)) : ℝ) : ℂ) := by
    have e : 2 * π * I * complexMultiplicationPoint
            = ((-(π * Real.sqrt 105 / 15) : ℝ) : ℂ) + π * I := by
        unfold complexMultiplicationPoint
        push_cast
        linear_combination ((π : ℂ) * (Real.sqrt 105 : ℂ) / 15) * Complex.I_sq
    rw [e, Complex.exp_add, Complex.exp_pi_mul_I, ← Complex.ofReal_exp]
    push_cast
    ring

lemma complexMultiplicationRadius_bounds :
        115 / 1000 < Real.exp (-(π * Real.sqrt 105 / 15))
            ∧ Real.exp (-(π * Real.sqrt 105 / 15)) < 12 / 100 := by
    have hs1 : (1024 / 100 : ℝ) < Real.sqrt 105 := by
        rw [Real.lt_sqrt (by norm_num)]
        norm_num
    have hs2 : Real.sqrt 105 < 10247 / 1000 := by
        rw [Real.sqrt_lt' (by norm_num)]
        norm_num
    have hp1 := Real.pi_gt_d2
    have hp2 := Real.pi_lt_d4
    have ht1 : 1 + 1 + 1435 / 10000 < π * Real.sqrt 105 / 15 := by nlinarith
    have ht2 : π * Real.sqrt 105 / 15 < 1 + 1 + 1462 / 10000 := by nlinarith
    have he1 := Real.exp_one_gt_d9
    have he2 := Real.exp_one_lt_d9
    have ha1 := Real.add_one_le_exp (1435 / 10000 : ℝ)
    have ha2 := Real.exp_bound_div_one_sub_of_interval (x := 1462 / 10000) (by norm_num)
        (by norm_num)
    have ha0 := Real.exp_pos (1435 / 10000 : ℝ)
    have hlo : 844 / 100 < Real.exp (π * Real.sqrt 105 / 15) := by
        refine lt_of_le_of_lt ?_ (Real.exp_lt_exp.mpr ht1)
        rw [Real.exp_add, Real.exp_add]
        nlinarith [mul_pos (Real.exp_pos 1) (Real.exp_pos 1)]
    have hhi : Real.exp (π * Real.sqrt 105 / 15) < 866 / 100 := by
        refine lt_of_lt_of_le (Real.exp_lt_exp.mpr ht2) ?_
        rw [Real.exp_add, Real.exp_add]
        norm_num at ha2
        nlinarith [mul_pos (Real.exp_pos 1) (Real.exp_pos 1), Real.exp_pos (1462 / 10000 : ℝ)]
    have hinv : Real.exp (-(π * Real.sqrt 105 / 15)) * Real.exp (π * Real.sqrt 105 / 15) = 1 := by
        rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
    have hpos := Real.exp_pos (-(π * Real.sqrt 105 / 15))
    constructor
    next => nlinarith
    next => nlinarith



/- #### [7.1.4]  Interval arithmetic: products of enclosures, and a bound for |(−ρ)^k|, k ≥ 3 -/

lemma product_enclosure {a b la ua lb ub : ℝ} (hla : 0 ≤ la) (hlb : 0 ≤ lb)
        (ha : la ≤ a ∧ a ≤ ua) (hb : lb ≤ b ∧ b ≤ ub) : la * lb ≤ a * b ∧ a * b ≤ ua * ub :=
    ⟨mul_le_mul ha.1 hb.1 hlb (hla.trans ha.1),
        mul_le_mul ha.2 hb.2 (hlb.trans hb.1) ((hla.trans ha.1).trans ha.2)⟩

lemma abs_neg_pow_le_of_three_le {ρ : ℝ} (h0 : 0 ≤ ρ) (h1 : ρ ≤ 12 / 100) {k : ℕ} (hk : 3 ≤ k) :
        |(-ρ) ^ k| ≤ 2 / 1000 := by
    rw [abs_pow, abs_neg, abs_of_nonneg h0]
    have h3 : ρ ^ k ≤ ρ ^ 3 := pow_le_pow_of_le_one h0 (by linarith) hk
    have h4 : ρ ^ 3 ≤ (12 / 100) ^ 3 := pow_le_pow_left₀ h0 h1 3
    norm_num at h4
    linarith



/- #### [7.1.5]  Enclosure: w(τ0) = −v with 95/1000 < v < 15/100, hence −11 < H(τ0) < −5 -/

lemma complexMultiplicationEnclosure : ComplexMultiplicationEnclosure := by
    obtain ⟨hρ1, hρ2⟩ := complexMultiplicationRadius_bounds
    have hq := complexMultiplicationNome_eq_ofReal
    generalize Real.exp (-(π * Real.sqrt 105 / 15)) = ρ at hρ1 hρ2 hq
    have h0 : 0 ≤ ρ := by linarith
    obtain ⟨p1, e1, b1⟩ := eulerFunctionTprod_ofReal_enclosure (x := -ρ) (r := 12 / 100) (by norm_num)
        (by
            rw [abs_neg, abs_of_nonneg h0]
            exact hρ2.le)
    obtain ⟨p2, e2, b2⟩ := eulerFunctionTprod_ofReal_enclosure (x := (-ρ) ^ 2) (r := 144 / 10000)
        (by norm_num) (by
            rw [abs_pow, abs_neg, abs_of_nonneg h0]
            nlinarith)
    obtain ⟨p3, e3, b3⟩ := eulerFunctionTprod_ofReal_enclosure (x := (-ρ) ^ 3) (r := 2 / 1000)
        (by norm_num) (abs_neg_pow_le_of_three_le h0 hρ2.le (by norm_num))
    obtain ⟨p5, e5, b5⟩ := eulerFunctionTprod_ofReal_enclosure (x := (-ρ) ^ 5) (r := 2 / 1000)
        (by norm_num) (abs_neg_pow_le_of_three_le h0 hρ2.le (by norm_num))
    obtain ⟨p6, e6, b6⟩ := eulerFunctionTprod_ofReal_enclosure (x := (-ρ) ^ 6) (r := 2 / 1000)
        (by norm_num) (abs_neg_pow_le_of_three_le h0 hρ2.le (by norm_num))
    obtain ⟨p10, e10, b10⟩ := eulerFunctionTprod_ofReal_enclosure (x := (-ρ) ^ 10) (r := 2 / 1000)
        (by norm_num) (abs_neg_pow_le_of_three_le h0 hρ2.le (by norm_num))
    obtain ⟨p15, e15, b15⟩ := eulerFunctionTprod_ofReal_enclosure (x := (-ρ) ^ 15) (r := 2 / 1000)
        (by norm_num) (abs_neg_pow_le_of_three_le h0 hρ2.le (by norm_num))
    obtain ⟨p30, e30, b30⟩ := eulerFunctionTprod_ofReal_enclosure (x := (-ρ) ^ 30) (r := 2 / 1000)
        (by norm_num) (abs_neg_pow_le_of_three_le h0 hρ2.le (by norm_num))
    have hN := product_enclosure (by norm_num) (by norm_num)
        (product_enclosure (by norm_num) (by norm_num)
            (product_enclosure (by norm_num) (by norm_num) b1 b2) b15) b30
    have hD := product_enclosure (by norm_num) (by norm_num)
        (product_enclosure (by norm_num) (by norm_num)
            (product_enclosure (by norm_num) (by norm_num) b3 b5) b6) b10
    norm_num at hN hD
    obtain ⟨hN1, hN2⟩ := hN
    obtain ⟨hD1, hD2⟩ := hD
    have hDpos : 0 < p3 * p5 * p6 * p10 := by linarith
    have hv1 : 95 / 1000 < ρ * (p1 * p2 * p15 * p30) / (p3 * p5 * p6 * p10) := by
        rw [lt_div_iff₀ hDpos]
        nlinarith
    have hv2 : ρ * (p1 * p2 * p15 * p30) / (p3 * p5 * p6 * p10) < 15 / 100 := by
        rw [div_lt_iff₀ hDpos]
        nlinarith
    have hw : levelThirtyEtaQuotient complexMultiplicationPoint
            = ((-(ρ * (p1 * p2 * p15 * p30) / (p3 * p5 * p6 * p10)) : ℝ) : ℂ) := by
        rw [levelThirtyEtaQuotient_eq_nome, hq]
        unfold levelThirtyEtaQuotientNome
        simp only [← Complex.ofReal_pow]
        rw [e1, e2, e3, e5, e6, e10, e15, e30]
        push_cast
        ring
    generalize ρ * (p1 * p2 * p15 * p30) / (p3 * p5 * p6 * p10) = v at hv1 hv2 hw
    have hvpos : 0 < v := by linarith
    refine ⟨-v + 1 / (-v), ?_, ?_, ?_⟩
    next =>
        rw [levelThirtyEtaQuotientAddInv, hw]
        push_cast
        ring
    next =>
        have h1 : 1 / v < 1000 / 95 := by
            rw [div_lt_div_iff₀ hvpos (by norm_num)]
            linarith
        rw [one_div_neg_eq_neg_one_div]
        linarith
    next =>
        have h1 : 100 / 15 < 1 / v := by
            rw [div_lt_div_iff₀ (by norm_num) hvpos]
            linarith
        rw [one_div_neg_eq_neg_one_div]
        linarith



/-  ### [7.2]  Lemma 4.6: w((15τ + 7)/(30τ + 15)) = w(τ) on the upper half plane -/

/- #### [7.2.1]  Square root: for Re z > 0 the square root s = z^(1/2) satisfies |Im s| < Re s -/

lemma abs_im_lt_re_cpow_half {z : ℂ} (hz : 0 < z.re) :
        |(z ^ (1 / 2 : ℂ)).im| < (z ^ (1 / 2 : ℂ)).re := by
    have hs := EtaMultiplier.re_cpow_half_pos hz
    have h2 := congrArg Complex.re (cpow_half_sq z)
    rw [sq, Complex.mul_re] at h2
    apply abs_lt_of_sq_lt_sq _ hs.le
    nlinarith



/- #### [7.2.2]  Root of unity: e^(−πi/4) = (√2/2)(1 − i), and its square is −i -/

lemma exp_neg_pi_I_div_four_re_im :
        (cexp (-(π * I / 4))).re = Real.sqrt 2 / 2
            ∧ (cexp (-(π * I / 4))).im = -(Real.sqrt 2 / 2) := by
    have e : -(π * I / 4) = ((-(π / 4) : ℝ) : ℂ) * I := by
        push_cast
        ring
    rw [e, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im, Real.cos_neg, Real.sin_neg,
        Real.cos_pi_div_four, Real.sin_pi_div_four]
    exact ⟨rfl, rfl⟩

lemma exp_neg_pi_I_div_four_sq : cexp (-(π * I / 4)) ^ 2 = -I := by
    have e : ((2 : ℕ) : ℂ) * -(π * I / 4) = -(π / 2 * I) := by
        push_cast
        ring
    rw [← Complex.exp_nat_mul, e, Complex.exp_neg, Complex.exp_pi_div_two_mul_I, Complex.inv_I]



/- #### [7.2.3]  Square root: a product rule for (−i(−1/ρ + 2))^(1/2) (−iρ)^(1/2), Im ρ > 0 -/

lemma im_neg_one_div_pos {ρ : ℂ} (hρ : 0 < ρ.im) : 0 < (-1 / ρ).im := by
    rw [neg_div, one_div, Complex.neg_im, Complex.inv_im, neg_div, neg_neg]
    exact div_pos hρ (Complex.normSq_pos.mpr (EtaMultiplier.ne_zero_of_im_pos hρ))

lemma cpow_half_mul_cpow_half_of_im_pos {ρ : ℂ} (hρ : 0 < ρ.im) :
        (-I * (-1 / ρ + 2)) ^ (1 / 2 : ℂ) * (-I * ρ) ^ (1 / 2 : ℂ)
            = cexp (-(π * I / 4)) * (-I * (2 * ρ - 1)) ^ (1 / 2 : ℂ) := by
    have hρ0 := EtaMultiplier.ne_zero_of_im_pos hρ
    have hσ : 0 < (-I * (-1 / ρ + 2)).re := by
        rw [EtaMultiplier.re_neg_I_mul, Complex.add_im, Complex.im_ofNat, add_zero]
        exact im_neg_one_div_pos hρ
    have hu : 0 < (-I * (2 * ρ - 1)).re := by
        rw [EtaMultiplier.re_neg_I_mul]
        simpa using hρ
    have hA := abs_im_lt_re_cpow_half hσ
    have hB := abs_im_lt_re_cpow_half (z := -I * ρ) (by
        rw [EtaMultiplier.re_neg_I_mul]
        exact hρ)
    have hC := abs_im_lt_re_cpow_half hu
    have sA := cpow_half_sq (-I * (-1 / ρ + 2))
    have sB := cpow_half_sq (-I * ρ)
    have sC := cpow_half_sq (-I * (2 * ρ - 1))
    obtain ⟨k1, k2⟩ := exp_neg_pi_I_div_four_re_im
    have k3 := exp_neg_pi_I_div_four_sq
    generalize (-I * (-1 / ρ + 2)) ^ (1 / 2 : ℂ) = A at hA sA ⊢
    generalize (-I * ρ) ^ (1 / 2 : ℂ) = B at hB sB ⊢
    generalize (-I * (2 * ρ - 1)) ^ (1 / 2 : ℂ) = C at hC sC ⊢
    generalize cexp (-(π * I / 4)) = κ at k1 k2 k3 ⊢
    obtain ⟨a1, a2⟩ := abs_lt.mp hA
    obtain ⟨b1, b2⟩ := abs_lt.mp hB
    obtain ⟨c1, c2⟩ := abs_lt.mp hC
    have hX : 0 < (A * B).re := by
        rw [Complex.mul_re]
        nlinarith [mul_pos (sub_pos.mpr a2) (show 0 < B.re + B.im by linarith),
            mul_pos (show 0 < A.re + A.im by linarith) (sub_pos.mpr b2)]
    have hY : 0 < (κ * C).re := by
        rw [Complex.mul_re, k1, k2]
        have h2 : 0 < Real.sqrt 2 / 2 := half_pos (Real.sqrt_pos.mpr two_pos)
        nlinarith [mul_pos h2 (show 0 < C.re + C.im by linarith)]
    have hsq : (A * B) ^ 2 = (κ * C) ^ 2 := by
        rw [mul_pow, mul_pow, sA, sB, sC, k3]
        field_simp
        ring
    have hsum : A * B + κ * C ≠ 0 := by
        intro h0
        have h1 := congrArg Complex.re h0
        rw [Complex.add_re, Complex.zero_re] at h1
        linarith
    have hprod : (A * B - κ * C) * (A * B + κ * C) = 0 := by linear_combination hsq
    rcases mul_eq_zero.mp hprod with h1 | h1
    next => exact sub_eq_zero.mp h1
    next => exact absurd h1 hsum



/- #### [7.2.4]  Matrix [[a, ad − 1], [1, d]]: η(γτ) = e^(πi(a + d)/12) (−i(τ + d))^(1/2) η(τ) -/

lemma eta_moebiusTransformation_lowerLeft_one (a d : ℤ) {τ z u e : ℂ} (hτ : 0 < τ.im) (hu : u = τ + d)
        (hz : z * u = a * u - 1) (he : e = a + d) :
        η z = cexp (π * I * e / 12) * (-I * u) ^ (1 / 2 : ℂ) * η τ := by
    subst hu he
    have hρ : 0 < (τ + d).im := by simpa using hτ
    have hρ0 := EtaMultiplier.ne_zero_of_im_pos hρ
    have ez : z = -1 / (τ + d) + a := by
        rw [eq_div_of_mul_eq hρ0 hz]
        field_simp
        ring
    rw [ez, EtaMultiplier.eta_add_int, EtaMultiplier.eta_neg_inv hρ, EtaMultiplier.eta_add_int,
        show π * I * (a + d) / 12 = π * I * a / 12 + π * I * d / 12 by ring, Complex.exp_add]
    ring



/- #### [7.2.5]  Matrix [[2m−1, (2m−1)n−m], [2, 2n−1]]: the transformation of η under it -/

lemma eta_moebiusTransformation_lowerLeft_two (m n : ℤ) {τ z u e : ℂ} (hτ : 0 < τ.im)
        (hu : u = 2 * (τ + n) - 1) (hz : z * u = (2 * m - 1) * (τ + n) - m) (he : e = m + n - 1) :
        η z = cexp (π * I * e / 12) * (-I * u) ^ (1 / 2 : ℂ) * η τ := by
    subst hu he
    have hρ : 0 < (τ + n).im := by simpa using hτ
    have hρ0 := EtaMultiplier.ne_zero_of_im_pos hρ
    have hσ : 0 < (-1 / (τ + n) + 2).im := by
        rw [Complex.add_im, Complex.im_ofNat, add_zero]
        exact im_neg_one_div_pos hρ
    have hu0 : 2 * (τ + n) - 1 ≠ 0 := by
        intro h0
        have h1 := congrArg Complex.im h0
        simp at h1
        exact hτ.ne' h1
    have eσ : -1 / (τ + n) + 2 = (2 * (τ + n) - 1) / (τ + n) := by
        field_simp
        ring
    have ez : z = -1 / (-1 / (τ + n) + 2) + m := by
        rw [eq_div_of_mul_eq hu0 hz, eσ]
        field_simp
        ring
    have s1 := EtaMultiplier.eta_add_int (-1 / (-1 / (τ + n) + 2)) m
    have s2 := EtaMultiplier.eta_neg_inv hσ
    have s3 := EtaMultiplier.eta_add_int (-1 / (τ + n)) 2
    rw [Int.cast_ofNat] at s3
    have s4 := EtaMultiplier.eta_neg_inv hρ
    have s5 := EtaMultiplier.eta_add_int τ n
    have s6 := cpow_half_mul_cpow_half_of_im_pos hρ
    have ex : cexp (π * I * (m + n - 1) / 12) = cexp (π * I * m / 12) * cexp (π * I * 2 / 12)
            * cexp (π * I * n / 12) * cexp (-(π * I / 4)) := by
        simp only [← Complex.exp_add]
        congr 1
        ring
    rw [ez, s1, s2, s3, s4, s5, ex]
    linear_combination (cexp (π * I * m / 12) * cexp (π * I * 2 / 12) * cexp (π * I * n / 12)
        * η τ) * s6



/- #### [7.2.6]  Conclusion: the eight constants multiply to 1, hence w(W) = w(τ) -/

lemma atkinLehnerInvariance : AtkinLehnerInvariance := by
    intro τ hτ
    have n30 : 30 * τ + 15 ≠ 0 := by
        intro h0
        have h1 := congrArg Complex.im h0
        simp at h1
        exact hτ.ne' h1
    have m2 : 0 < (2 * τ).im := by simpa using hτ
    have m3 : 0 < (3 * τ).im := by simpa using hτ
    have m5 : 0 < (5 * τ).im := by simpa using hτ
    have m6 : 0 < (6 * τ).im := by simpa using hτ
    have m10 : 0 < (10 * τ).im := by simpa using hτ
    have m15 : 0 < (15 * τ).im := by simpa using hτ
    have m30 : 0 < (30 * τ).im := by simpa using hτ
    have hW : (15 * τ + 7) / (30 * τ + 15) * (30 * τ + 15) = 15 * τ + 7 := div_mul_cancel₀ _ n30
    generalize (15 * τ + 7) / (30 * τ + 15) = W at hW ⊢
    have h1 : η W = cexp (π * I * 8 / 12) * (-I * (30 * τ + 15)) ^ (1 / 2 : ℂ) * η (15 * τ) :=
        eta_moebiusTransformation_lowerLeft_two 1 8 m15 (by push_cast; ring)
            (by push_cast; linear_combination hW) (by push_cast; ring)
    have h2 : η (2 * W) = cexp (π * I * 16 / 12) * (-I * (30 * τ + 15)) ^ (1 / 2 : ℂ)
            * η (30 * τ) :=
        eta_moebiusTransformation_lowerLeft_one 1 15 m30 (by push_cast; ring)
            (by push_cast; linear_combination 2 * hW) (by push_cast; ring)
    have h3 : η (3 * W) = cexp (π * I * 4 / 12) * (-I * (10 * τ + 5)) ^ (1 / 2 : ℂ)
            * η (5 * τ) :=
        eta_moebiusTransformation_lowerLeft_two 2 3 m5 (by push_cast; ring)
            (by push_cast; linear_combination hW) (by push_cast; ring)
    have h5 : η (5 * W) = cexp (π * I * 4 / 12) * (-I * (6 * τ + 3)) ^ (1 / 2 : ℂ)
            * η (3 * τ) :=
        eta_moebiusTransformation_lowerLeft_two 3 2 m3 (by push_cast; ring)
            (by push_cast; linear_combination hW) (by push_cast; ring)
    have h6 : η (6 * W) = cexp (π * I * 8 / 12) * (-I * (10 * τ + 5)) ^ (1 / 2 : ℂ)
            * η (10 * τ) :=
        eta_moebiusTransformation_lowerLeft_one 3 5 m10 (by push_cast; ring)
            (by push_cast; linear_combination 2 * hW) (by push_cast; ring)
    have h10 : η (10 * W) = cexp (π * I * 8 / 12) * (-I * (6 * τ + 3)) ^ (1 / 2 : ℂ)
            * η (6 * τ) :=
        eta_moebiusTransformation_lowerLeft_one 5 3 m6 (by push_cast; ring)
            (by push_cast; linear_combination 2 * hW) (by push_cast; ring)
    have h15 : η (15 * W) = cexp (π * I * 8 / 12) * (-I * (2 * τ + 1)) ^ (1 / 2 : ℂ) * η τ :=
        eta_moebiusTransformation_lowerLeft_two 8 1 hτ (by push_cast; ring)
            (by push_cast; linear_combination hW) (by push_cast; ring)
    have h30 : η (30 * W) = cexp (π * I * 16 / 12) * (-I * (2 * τ + 1)) ^ (1 / 2 : ℂ)
            * η (2 * τ) :=
        eta_moebiusTransformation_lowerLeft_one 15 1 m2 (by push_cast; ring)
            (by push_cast; linear_combination 2 * hW) (by push_cast; ring)
    have q30 := cpow_half_sq (-I * (30 * τ + 15))
    have q10 := cpow_half_sq (-I * (10 * τ + 5))
    have q6 := cpow_half_sq (-I * (6 * τ + 3))
    have q2 := cpow_half_sq (-I * (2 * τ + 1))
    have hE : cexp (π * I * 8 / 12) * cexp (π * I * 16 / 12) * cexp (π * I * 8 / 12)
            * cexp (π * I * 16 / 12)
            = cexp (π * I * 4 / 12) * cexp (π * I * 4 / 12) * cexp (π * I * 8 / 12)
                * cexp (π * I * 8 / 12) := by
        simp only [← Complex.exp_add]
        rw [Complex.exp_eq_exp_iff_exists_int]
        exact ⟨1, by push_cast; ring⟩
    have hK : cexp (π * I * 4 / 12) * cexp (π * I * 4 / 12) * cexp (π * I * 8 / 12)
            * cexp (π * I * 8 / 12) ≠ 0 := by
        simp [Complex.exp_ne_zero]
    have hS : -I * (10 * τ + 5) * (-I * (6 * τ + 3)) ≠ 0 := by
        have n10 : 10 * τ + 5 ≠ 0 := by
            intro h0
            exact n30 (by linear_combination 3 * h0)
        have n6 : 6 * τ + 3 ≠ 0 := by
            intro h0
            exact n30 (by linear_combination 5 * h0)
        exact mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr I_ne_zero) n10)
            (mul_ne_zero (neg_ne_zero.mpr I_ne_zero) n6)
    unfold levelThirtyEtaQuotient
    rw [h1, h2, h3, h5, h6, h10, h15, h30]
    generalize (-I * (30 * τ + 15)) ^ (1 / 2 : ℂ) = s30 at q30 ⊢
    generalize (-I * (10 * τ + 5)) ^ (1 / 2 : ℂ) = s10 at q10 ⊢
    generalize (-I * (6 * τ + 3)) ^ (1 / 2 : ℂ) = s6 at q6 ⊢
    generalize (-I * (2 * τ + 1)) ^ (1 / 2 : ℂ) = s2 at q2 ⊢
    have eN : cexp (π * I * 8 / 12) * s30 * η (15 * τ) * (cexp (π * I * 16 / 12) * s30 * η (30 * τ))
            * (cexp (π * I * 8 / 12) * s2 * η τ) * (cexp (π * I * 16 / 12) * s2 * η (2 * τ))
            = cexp (π * I * 8 / 12) * cexp (π * I * 16 / 12) * cexp (π * I * 8 / 12)
                * cexp (π * I * 16 / 12)
                * (s30 ^ 2 * s2 ^ 2 * (η τ * η (2 * τ) * η (15 * τ) * η (30 * τ))) := by
        ring
    have eD : cexp (π * I * 4 / 12) * s10 * η (5 * τ) * (cexp (π * I * 4 / 12) * s6 * η (3 * τ))
            * (cexp (π * I * 8 / 12) * s10 * η (10 * τ)) * (cexp (π * I * 8 / 12) * s6 * η (6 * τ))
            = cexp (π * I * 4 / 12) * cexp (π * I * 4 / 12) * cexp (π * I * 8 / 12)
                * cexp (π * I * 8 / 12)
                * (s10 ^ 2 * s6 ^ 2 * (η (3 * τ) * η (5 * τ) * η (6 * τ) * η (10 * τ))) := by
        ring
    rw [eN, eD, hE, q30, q10, q6, q2, mul_div_mul_left _ _ hK,
        show -I * (30 * τ + 15) * (-I * (2 * τ + 1)) = -I * (10 * τ + 5) * (-I * (6 * τ + 3)) by
            ring, mul_div_mul_left _ _ hS]



/- ### [7.3]  Lemma 4.2, the exact invariance: w(γτ) = w(τ) for every γ in Γ0(30) -/

namespace ExactInvariance
    open Complex ModularForm CongruenceSubgroup EtaMultiplier
    open UpperHalfPlane hiding I
    open scoped Real MatrixGroups



    /- #### [7.3.1]  Square roots: (xy)^(1/2) for Re x, Re y > 0, and (−ix)^(1/2) for Im x > 0 -/

    lemma cpow_half_mul {x y : ℂ} (hx : 0 < x.re) (hy : 0 < y.re) :
            x ^ (1 / 2 : ℂ) * y ^ (1 / 2 : ℂ) = (x * y) ^ (1 / 2 : ℂ) := by
        have hx0 : x ≠ 0 := fun h ↦ by simp [h] at hx
        have hy0 : y ≠ 0 := fun h ↦ by simp [h] at hy
        have ax := abs_lt.mp (abs_arg_lt_pi_div_two_iff.mpr (Or.inl hx))
        have ay := abs_lt.mp (abs_arg_lt_pi_div_two_iff.mpr (Or.inl hy))
        have hmem : arg x + arg y ∈ Set.Ioc (-π) π :=
            Set.mem_Ioc.mpr ⟨by linarith [ax.1, ay.1], by linarith [ax.2, ay.2]⟩
        rw [cpow_def_of_ne_zero hx0, cpow_def_of_ne_zero hy0,
            cpow_def_of_ne_zero (mul_ne_zero hx0 hy0),
            (log_mul_eq_add_log_iff hx0 hy0).mpr hmem, ← exp_add]
        congr 1
        ring

    lemma cpow_half_neg_I_mul {x : ℂ} (hx : 0 < x.im) :
            (-I * x) ^ (1 / 2 : ℂ) = cexp (-(π * I / 4)) * x ^ (1 / 2 : ℂ) := by
        have hx0 : x ≠ 0 := ne_zero_of_im_pos hx
        have hw : -I * x ≠ 0 := mul_ne_zero (neg_ne_zero.mpr I_ne_zero) hx0
        rw [cpow_def_of_ne_zero hw, cpow_def_of_ne_zero hx0, log_neg_I_mul hx, ← exp_add]
        congr 1
        ring



    /- #### [7.3.2]  Transformation law: g(τ) = η(τ) η(2τ) under τ ↦ τ + n and τ ↦ τ/(2τ + 1) -/

    noncomputable def etaTwo (τ : ℂ) : ℂ := η τ * η (2 * τ)

    lemma etaTwo_add_int (τ : ℂ) (n : ℤ) : etaTwo (τ + n) = cexp (π * I * n / 4) * etaTwo τ := by
        have h1 := eta_add_int τ n
        have h2 := eta_add_int (2 * τ) (2 * n)
        unfold etaTwo
        rw [show 2 * (τ + n) = 2 * τ + ((2 * n : ℤ) : ℂ) by push_cast; ring, h1, h2,
            show cexp (π * I * n / 4)
                = cexp (π * I * n / 12) * cexp (π * I * ((2 * n : ℤ) : ℂ) / 12) by
                rw [← exp_add]
                congr 1
                push_cast
                ring]
        ring

    lemma etaTwo_ne_zero {τ : ℂ} (hτ : 0 < τ.im) : etaTwo τ ≠ 0 := by
        have h2 := eta_natCast_mul_ne_zero (d := 2) two_pos hτ
        push_cast at h2
        exact mul_ne_zero (eta_ne_zero (z := τ) hτ) h2

    lemma two_mul_add_one_ne_zero {τ : ℂ} (hτ : 0 < τ.im) : 2 * τ + 1 ≠ 0 := by
        intro h
        have h' := congrArg Complex.im h
        simp at h'
        exact hτ.ne' h'

    lemma etaTwo_lower {τ : ℂ} (hτ : 0 < τ.im) :
            etaTwo (τ / (2 * τ + 1)) = cexp (-(π * I / 4)) * (2 * τ + 1) * etaTwo τ := by
        have hτ0 : τ ≠ 0 := ne_zero_of_im_pos hτ
        have hd : 2 * τ + 1 ≠ 0 := two_mul_add_one_ne_zero hτ
        have hd' : 0 < (2 * τ + 1).im := by
            simp only [add_im, mul_im, re_ofNat, im_ofNat, zero_mul, add_zero, one_im]
            linarith
        have hσ : 0 < (-1 / τ).im := by
            rw [show -1 / τ = -τ⁻¹ by ring, neg_im, inv_im]
            have := normSq_pos.mpr hτ0
            have : 0 < τ.im / normSq τ := div_pos hτ this
            rw [neg_div]
            linarith
        have hρ : 0 < (-1 / τ + ((-2 : ℤ) : ℂ)).im := by
            simpa using hσ
        have hne : -1 / τ + ((-2 : ℤ) : ℂ) ≠ 0 := ne_zero_of_im_pos hρ
        have e1 : τ / (2 * τ + 1) = -1 / (-1 / τ + ((-2 : ℤ) : ℂ)) := by
            rw [eq_div_iff hne, div_mul_eq_mul_div, div_eq_iff hd]
            push_cast
            field_simp
            ring
        have e2 : 2 * (τ / (2 * τ + 1)) = -1 / (2 * τ + 1) + ((1 : ℤ) : ℂ) := by
            push_cast
            field_simp
            ring
        have e3 : 2 * τ + 1 = 2 * τ + ((1 : ℤ) : ℂ) := by
            push_cast
            ring
        have a1 : η (τ / (2 * τ + 1)) = (-I * (-1 / τ + ((-2 : ℤ) : ℂ))) ^ (1 / 2 : ℂ)
                * (cexp (π * I * ((-2 : ℤ) : ℂ) / 12) * ((-I * τ) ^ (1 / 2 : ℂ) * η τ)) := by
            rw [e1, eta_neg_inv hρ, eta_add_int (-1 / τ) (-2), eta_neg_inv hτ]
        have a3 : η (2 * τ + 1) = cexp (π * I * ((1 : ℤ) : ℂ) / 12) * η (2 * τ) := by
            rw [e3]
            exact eta_add_int (2 * τ) 1
        have a2 : η (2 * (τ / (2 * τ + 1))) = cexp (π * I * ((1 : ℤ) : ℂ) / 12)
                * ((-I * (2 * τ + 1)) ^ (1 / 2 : ℂ)
                    * (cexp (π * I * ((1 : ℤ) : ℂ) / 12) * η (2 * τ))) := by
            rw [e2, eta_add_int (-1 / (2 * τ + 1)) 1, eta_neg_inv hd', a3]
        have r1 : 0 < (-I * (-1 / τ + ((-2 : ℤ) : ℂ))).re := by
            rw [re_neg_I_mul]
            exact hρ
        have r2 : 0 < (-I * τ).re := by
            rw [re_neg_I_mul]
            exact hτ
        have s1 : (-I * (-1 / τ + ((-2 : ℤ) : ℂ))) ^ (1 / 2 : ℂ) * (-I * τ) ^ (1 / 2 : ℂ)
                = (2 * τ + 1) ^ (1 / 2 : ℂ) := by
            rw [cpow_half_mul r1 r2]
            congr 1
            push_cast
            field_simp
            ring_nf
            rw [I_sq]
            ring
        have s2 : (2 * τ + 1) ^ (1 / 2 : ℂ) * (-I * (2 * τ + 1)) ^ (1 / 2 : ℂ)
                = cexp (-(π * I / 4)) * (2 * τ + 1) := by
            rw [cpow_half_neg_I_mul hd']
            linear_combination cexp (-(π * I / 4)) * cpow_half_sq (2 * τ + 1)
        have s3 : cexp (π * I * ((-2 : ℤ) : ℂ) / 12) * cexp (π * I * ((1 : ℤ) : ℂ) / 12)
                * cexp (π * I * ((1 : ℤ) : ℂ) / 12) = 1 := by
            rw [← exp_add, ← exp_add, ← exp_zero]
            congr 1
            push_cast
            ring
        unfold etaTwo
        rw [a1, a2]
        linear_combination (cexp (π * I * ((-2 : ℤ) : ℂ) / 12) * cexp (π * I * ((1 : ℤ) : ℂ) / 12)
            * cexp (π * I * ((1 : ℤ) : ℂ) / 12) * η τ * η (2 * τ)
            * (-I * (2 * τ + 1)) ^ (1 / 2 : ℂ)) * s1
            + (cexp (π * I * ((-2 : ℤ) : ℂ) / 12) * cexp (π * I * ((1 : ℤ) : ℂ) / 12)
            * cexp (π * I * ((1 : ℤ) : ℂ) / 12) * η τ * η (2 * τ)) * s2
            + (cexp (-(π * I / 4)) * (2 * τ + 1) * η τ * η (2 * τ)) * s3



    /- #### [7.3.3]  Exponent: on Γ0(2), F(γ) changes mod 16 by ±2 under γ ↦ γT and γ ↦ γR -/

    def etaTwoExponent (γ : SL(2, ℤ)) : ℤ :=
        γ 1 0 * (γ 0 0 - 2 * γ 1 1) + 2 * γ 0 1 * γ 1 1 - γ 0 1 * γ 1 1 * γ 1 0 ^ 2 + 4 * γ 1 1
            + γ 1 1 ^ 2 - 5

    def exponentPolynomial (a b c d : ZMod 16) : ZMod 16 :=
        c * (a - 2 * d) + 2 * b * d - b * d * c ^ 2 + 4 * d + d ^ 2 - 5

    lemma exponentPolynomial_step : ∀ a b k d : ZMod 16, a * d - b * (2 * k) = 1 →
            exponentPolynomial a (a + b) (2 * k) (2 * k + d) = exponentPolynomial a b (2 * k) d + 2
            ∧ exponentPolynomial a (b - a) (2 * k) (d - 2 * k)
                = exponentPolynomial a b (2 * k) d - 2
            ∧ exponentPolynomial (a + 2 * b) b (2 * k + 2 * d) d
                = exponentPolynomial a b (2 * k) d - 2
            ∧ exponentPolynomial (a - 2 * b) b (2 * k - 2 * d) d
                = exponentPolynomial a b (2 * k) d + 2 := by
        decide +kernel

    def stepT : SL(2, ℤ) := ⟨!![1, 1; 0, 1], by simp [Matrix.det_fin_two_of]⟩

    def stepTInv : SL(2, ℤ) := ⟨!![1, -1; 0, 1], by simp [Matrix.det_fin_two_of]⟩

    def stepR : SL(2, ℤ) := ⟨!![1, 0; 2, 1], by simp [Matrix.det_fin_two_of]⟩

    def stepRInv : SL(2, ℤ) := ⟨!![1, 0; -2, 1], by simp [Matrix.det_fin_two_of]⟩

    lemma mul_apply_entries (γ g : SL(2, ℤ)) :
            (γ * g) 0 0 = γ 0 0 * g 0 0 + γ 0 1 * g 1 0
            ∧ (γ * g) 0 1 = γ 0 0 * g 0 1 + γ 0 1 * g 1 1
            ∧ (γ * g) 1 0 = γ 1 0 * g 0 0 + γ 1 1 * g 1 0
            ∧ (γ * g) 1 1 = γ 1 0 * g 0 1 + γ 1 1 * g 1 1 := by
        simp [Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two]

    lemma eq_one_of_entries {γ : SL(2, ℤ)} (h1 : γ 0 0 = 1) (h2 : γ 0 1 = 0) (h3 : γ 1 0 = 0)
            (h4 : γ 1 1 = 1) : γ = 1 := by
        ext i j
        fin_cases i <;> fin_cases j <;> simp [h1, h2, h3, h4]

    lemma stepTInv_mul : stepTInv * stepT = 1 := by
        obtain ⟨h1, h2, h3, h4⟩ := mul_apply_entries stepTInv stepT
        refine eq_one_of_entries (h1.trans ?_) (h2.trans ?_) (h3.trans ?_) (h4.trans ?_) <;>
            simp [stepT, stepTInv]

    lemma stepRInv_mul : stepRInv * stepR = 1 := by
        obtain ⟨h1, h2, h3, h4⟩ := mul_apply_entries stepRInv stepR
        refine eq_one_of_entries (h1.trans ?_) (h2.trans ?_) (h3.trans ?_) (h4.trans ?_) <;>
            simp [stepR, stepRInv]

    lemma det_eq_one (γ : SL(2, ℤ)) : γ 0 0 * γ 1 1 - γ 0 1 * γ 1 0 = 1 := by
        rw [← Matrix.det_fin_two]
        exact γ.2

    lemma even_of_mem_Gamma0_two {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 2) : ∃ k : ℤ, γ 1 0 = 2 * k :=
        (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (Gamma0_mem.mp hγ)

    lemma etaTwoExponent_step {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 2) :
            (16 : ℤ) ∣ etaTwoExponent (γ * stepT) - etaTwoExponent γ - 2
            ∧ (16 : ℤ) ∣ etaTwoExponent (γ * stepTInv) - etaTwoExponent γ - (-2)
            ∧ (16 : ℤ) ∣ etaTwoExponent (γ * stepR) - etaTwoExponent γ - (-2)
            ∧ (16 : ℤ) ∣ etaTwoExponent (γ * stepRInv) - etaTwoExponent γ - 2 := by
        obtain ⟨k, hk⟩ := even_of_mem_Gamma0_two hγ
        have hdet := det_eq_one γ
        rw [hk] at hdet
        have hz : ((γ 0 0 : ℤ) : ZMod 16) * ((γ 1 1 : ℤ) : ZMod 16)
                - ((γ 0 1 : ℤ) : ZMod 16) * (2 * ((k : ℤ) : ZMod 16)) = 1 := by
            exact_mod_cast congrArg (Int.cast : ℤ → ZMod 16) hdet
        obtain ⟨s1, s2, s3, s4⟩ := exponentPolynomial_step _ _ _ _ hz
        have hd : ∀ x : ℤ, ((x : ℤ) : ZMod 16) = 0 → (16 : ℤ) ∣ x := fun x hx ↦
            (ZMod.intCast_zmod_eq_zero_iff_dvd x 16).mp hx
        obtain ⟨t1, t2, t3, t4⟩ := mul_apply_entries γ stepT
        obtain ⟨u1, u2, u3, u4⟩ := mul_apply_entries γ stepTInv
        obtain ⟨v1, v2, v3, v4⟩ := mul_apply_entries γ stepR
        obtain ⟨w1, w2, w3, w4⟩ := mul_apply_entries γ stepRInv
        simp only [exponentPolynomial] at s1 s2 s3 s4
        refine ⟨hd _ ?_, hd _ ?_, hd _ ?_, hd _ ?_⟩
        next =>
            simp only [etaTwoExponent, t1, t2, t3, t4, hk]
            simp only [stepT, Matrix.of_apply, Matrix.cons_val',
                Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one]
            push_cast
            linear_combination s1
        next =>
            simp only [etaTwoExponent, u1, u2, u3, u4, hk]
            simp only [stepTInv, Matrix.of_apply, Matrix.cons_val',
                Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one]
            push_cast
            linear_combination s2
        next =>
            simp only [etaTwoExponent, v1, v2, v3, v4, hk]
            simp only [stepR, Matrix.of_apply, Matrix.cons_val',
                Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one]
            push_cast
            linear_combination s3
        next =>
            simp only [etaTwoExponent, w1, w2, w3, w4, hk]
            simp only [stepRInv, Matrix.of_apply, Matrix.cons_val',
                Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one]
            push_cast
            linear_combination s4



    /- #### [7.3.4]  Transformation law: g(γτ) = e^(πi F(γ)/8) (cτ + d) g(τ) for γ in Γ0(2) -/

    def EtaTwoLaw (γ : SL(2, ℤ)) (e : ℤ) : Prop :=
        ∀ τ : ℂ, 0 < τ.im →
            etaTwo (moebiusTransformation γ τ) = cexp (π * I * e / 8) * automorphyFactor γ τ * etaTwo τ

    lemma EtaTwoLaw.mul {γ g : SL(2, ℤ)} {e : ℤ} (hγ : EtaTwoLaw γ (etaTwoExponent γ))
            (hg : EtaTwoLaw g e)
            (hF : (16 : ℤ) ∣ etaTwoExponent (γ * g) - etaTwoExponent γ - e) :
            EtaTwoLaw (γ * g) (etaTwoExponent (γ * g)) := by
        intro τ hτ
        obtain ⟨m, hm⟩ := hF
        have e1 : cexp (π * I * (etaTwoExponent (γ * g) : ℤ) / 8)
                = cexp (π * I * (etaTwoExponent γ : ℤ) / 8) * cexp (π * I * (e : ℤ) / 8) := by
            have h1 : etaTwoExponent (γ * g) = etaTwoExponent γ + e + 16 * m := by linarith
            rw [h1, ← exp_add, ← mul_one (cexp (_ + _)), ← Complex.exp_int_mul_two_pi_mul_I m,
                ← exp_add]
            congr 1
            push_cast
            ring
        rw [moebiusTransformation_mul γ g hτ, hγ _ (moebiusTransformation_im_pos g hτ), hg τ hτ, automorphyFactor_mul γ g hτ,
            e1]
        ring

    lemma etaTwoLaw_stepT : EtaTwoLaw stepT 2 := by
        intro τ hτ
        have h := etaTwo_add_int τ 1
        simp only [moebiusTransformation, automorphyFactor, stepT,
            Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_fin_one]
        push_cast at h ⊢
        rw [show (1 * τ + 1) / (0 * τ + 1) = τ + 1 by ring, h]
        rw [show π * I * 2 / 8 = π * I * 1 / 4 by ring]
        ring

    lemma etaTwoLaw_stepTInv : EtaTwoLaw stepTInv (-2) := by
        intro τ hτ
        have h := etaTwo_add_int τ (-1)
        simp only [moebiusTransformation, automorphyFactor, stepTInv,
            Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_fin_one]
        push_cast at h ⊢
        rw [show (1 * τ + -1) / (0 * τ + 1) = τ + -1 by ring, h]
        rw [show π * I * -2 / 8 = π * I * -1 / 4 by ring]
        ring

    lemma etaTwoLaw_stepR : EtaTwoLaw stepR (-2) := by
        intro τ hτ
        have h := etaTwo_lower hτ
        simp only [moebiusTransformation, automorphyFactor, stepR,
            Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_fin_one]
        push_cast
        rw [show (1 * τ + 0) / (2 * τ + 1) = τ / (2 * τ + 1) by ring, h]
        rw [show π * I * -2 / 8 = -(π * I / 4) by ring]

    lemma etaTwoLaw_stepRInv : EtaTwoLaw stepRInv 2 := by
        intro τ hτ
        have hσ := moebiusTransformation_im_pos stepRInv hτ
        have h := etaTwo_lower hσ
        have hj := automorphyFactor_ne_zero stepRInv hτ
        simp only [moebiusTransformation, automorphyFactor, stepRInv,
            Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_fin_one] at h hj ⊢
        push_cast at h hj ⊢
        have es : (1 * τ + 0) / (-2 * τ + 1) = τ / (-2 * τ + 1) := by ring
        rw [es] at h ⊢
        obtain ⟨d, hd⟩ : ∃ d : ℂ, d = -2 * τ + 1 := ⟨_, rfl⟩
        have hrel : 2 * τ + d = 1 := by
            rw [hd]
            ring
        rw [← hd] at h hj ⊢
        have e2 : 2 * (τ / d) + 1 = 1 / d := by
            rw [eq_div_iff hj]
            field_simp
            linear_combination hrel
        have e1 : τ / d / (2 * (τ / d) + 1) = τ := by
            rw [e2]
            field_simp
        rw [e1, e2] at h
        have e3 : cexp (π * I * 2 / 8) * cexp (-(π * I / 4)) = 1 := by
            rw [← exp_add, ← exp_zero]
            congr 1
            ring
        have e4 : d * (1 / d) = 1 := mul_one_div_cancel hj
        rw [h]
        linear_combination (-etaTwo (τ / d) * (d * (1 / d))) * e3 + (-etaTwo (τ / d)) * e4

    lemma etaTwoLaw_of_lower_zero {γ : SL(2, ℤ)} (hc : γ 1 0 = 0) :
            EtaTwoLaw γ (etaTwoExponent γ) := by
        intro τ hτ
        have hdet := det_eq_one γ
        rw [hc, mul_zero, sub_zero] at hdet
        have h := etaTwo_add_int τ (γ 0 1 * γ 1 1)
        rcases Int.eq_one_or_neg_one_of_mul_eq_one' hdet with ⟨ha, hd⟩ | ⟨ha, hd⟩
        next =>
            have e1 : moebiusTransformation γ τ = τ + ((γ 0 1 * γ 1 1 : ℤ) : ℂ) := by
                simp only [moebiusTransformation, hc, ha, hd]
                push_cast
                ring
            have e2 : automorphyFactor γ τ = 1 := by
                simp [automorphyFactor, hc, hd]
            have e3 : cexp (π * I * (etaTwoExponent γ : ℤ) / 8)
                    = cexp (π * I * ((γ 0 1 * γ 1 1 : ℤ) : ℂ) / 4) := by
                simp only [etaTwoExponent, hc, ha, hd]
                congr 1
                push_cast
                ring
            rw [e1, e2, e3, h]
            ring
        next =>
            have e1 : moebiusTransformation γ τ = τ + ((γ 0 1 * γ 1 1 : ℤ) : ℂ) := by
                simp only [moebiusTransformation, hc, ha, hd]
                push_cast
                ring
            have e2 : automorphyFactor γ τ = -1 := by
                simp [automorphyFactor, hc, hd]
            have e3 : cexp (π * I * (etaTwoExponent γ : ℤ) / 8)
                    = -cexp (π * I * ((γ 0 1 * γ 1 1 : ℤ) : ℂ) / 4) := by
                simp only [etaTwoExponent, hc, ha, hd]
                rw [show -cexp (π * I * ((γ 0 1 * -1 : ℤ) : ℂ) / 4)
                    = cexp (π * I * ((γ 0 1 * -1 : ℤ) : ℂ) / 4) * (cexp (π * I))⁻¹ by
                        rw [exp_pi_mul_I]
                        ring, ← exp_neg, ← exp_add]
                congr 1
                push_cast
                ring
            rw [e1, e2, e3, h]
            ring

    lemma stepT_mul : stepT * stepTInv = 1 := by
        obtain ⟨h1, h2, h3, h4⟩ := mul_apply_entries stepT stepTInv
        refine eq_one_of_entries (h1.trans ?_) (h2.trans ?_) (h3.trans ?_) (h4.trans ?_) <;>
            simp [stepT, stepTInv]

    lemma stepR_mul : stepR * stepRInv = 1 := by
        obtain ⟨h1, h2, h3, h4⟩ := mul_apply_entries stepR stepRInv
        refine eq_one_of_entries (h1.trans ?_) (h2.trans ?_) (h3.trans ?_) (h4.trans ?_) <;>
            simp [stepR, stepRInv]

    lemma lower_row_steps (γ : SL(2, ℤ)) :
            ((γ * stepT) 1 0 = γ 1 0 ∧ (γ * stepT) 1 1 = γ 1 0 + γ 1 1)
            ∧ ((γ * stepTInv) 1 0 = γ 1 0 ∧ (γ * stepTInv) 1 1 = γ 1 1 - γ 1 0)
            ∧ ((γ * stepR) 1 0 = γ 1 0 + 2 * γ 1 1 ∧ (γ * stepR) 1 1 = γ 1 1)
            ∧ ((γ * stepRInv) 1 0 = γ 1 0 - 2 * γ 1 1 ∧ (γ * stepRInv) 1 1 = γ 1 1) := by
        obtain ⟨-, -, t3, t4⟩ := mul_apply_entries γ stepT
        obtain ⟨-, -, u3, u4⟩ := mul_apply_entries γ stepTInv
        obtain ⟨-, -, v3, v4⟩ := mul_apply_entries γ stepR
        obtain ⟨-, -, w3, w4⟩ := mul_apply_entries γ stepRInv
        refine ⟨⟨t3.trans ?_, t4.trans ?_⟩, ⟨u3.trans ?_, u4.trans ?_⟩, ⟨v3.trans ?_, v4.trans ?_⟩,
            ⟨w3.trans ?_, w4.trans ?_⟩⟩ <;> simp [stepT, stepTInv, stepR, stepRInv] <;> ring

    lemma steps_mem_Gamma0_two :
            stepT ∈ Gamma0 2 ∧ stepTInv ∈ Gamma0 2 ∧ stepR ∈ Gamma0 2 ∧ stepRInv ∈ Gamma0 2 := by
        refine ⟨Gamma0_mem.mpr ?_, Gamma0_mem.mpr ?_, Gamma0_mem.mpr ?_, Gamma0_mem.mpr ?_⟩ <;>
            simp [stepT, stepTInv, stepR, stepRInv] <;> decide

    lemma etaTwoLaw_of_mem_Gamma0_two :
            ∀ γ ∈ Gamma0 2, EtaTwoLaw γ (etaTwoExponent γ) := by
        suffices h : ∀ n : ℕ, ∀ γ ∈ Gamma0 2, (γ 1 0).natAbs + (γ 1 1).natAbs = n →
                EtaTwoLaw γ (etaTwoExponent γ) from fun γ hγ ↦ h _ γ hγ rfl
        intro n
        induction n using Nat.strong_induction_on with
        | _ n ih =>
            intro γ hγ hn
            by_cases hc : γ 1 0 = 0
            · exact etaTwoLaw_of_lower_zero hc
            obtain ⟨k, hk⟩ := even_of_mem_Gamma0_two hγ
            have hdet := det_eq_one γ
            obtain ⟨m, hm⟩ : Odd (γ 1 1) := by
                have h1 : Odd (γ 0 0 * γ 1 1) := ⟨γ 0 1 * k, by
                    rw [hk] at hdet
                    linarith⟩
                exact (Int.odd_mul.mp h1).2
            obtain ⟨mT, mTInv, mR, mRInv⟩ := steps_mem_Gamma0_two
            obtain ⟨⟨t3, t4⟩, ⟨u3, u4⟩, ⟨v3, v4⟩, ⟨w3, w4⟩⟩ := lower_row_steps γ
            have key : ∀ (g ginv : SL(2, ℤ)) (e : ℤ), ginv * g = 1 → ginv ∈ Gamma0 2 →
                    EtaTwoLaw g e →
                    ((16 : ℤ) ∣ etaTwoExponent (γ * ginv * g) - etaTwoExponent (γ * ginv) - e) →
                    ((γ * ginv) 1 0).natAbs + ((γ * ginv) 1 1).natAbs < n →
                    EtaTwoLaw γ (etaTwoExponent γ) := by
                intro g ginv e hinv hmem hg hF hlt
                have h1 := ih _ hlt (γ * ginv) (mul_mem hγ hmem) rfl
                have h2 := h1.mul hg hF
                rwa [mul_assoc, hinv, mul_one] at h2
            by_cases hlt : (γ 1 0).natAbs < (γ 1 1).natAbs
            next =>
                by_cases hs : (0 < γ 1 0 ∧ 0 < γ 1 1) ∨ (γ 1 0 < 0 ∧ γ 1 1 < 0)
                next =>
                    refine key stepT stepTInv 2 stepTInv_mul mTInv etaTwoLaw_stepT
                        (etaTwoExponent_step (mul_mem hγ mTInv)).1 ?_
                    rw [u3, u4]
                    omega
                next =>
                    refine key stepTInv stepT (-2) stepT_mul mT etaTwoLaw_stepTInv
                        (etaTwoExponent_step (mul_mem hγ mT)).2.1 ?_
                    rw [t3, t4]
                    omega
            next =>
                by_cases hs : (0 < γ 1 0 ∧ 0 < γ 1 1) ∨ (γ 1 0 < 0 ∧ γ 1 1 < 0)
                next =>
                    refine key stepR stepRInv (-2) stepRInv_mul mRInv etaTwoLaw_stepR
                        (etaTwoExponent_step (mul_mem hγ mRInv)).2.2.1 ?_
                    rw [w3, w4]
                    omega
                next =>
                    refine key stepRInv stepR 2 stepR_mul mR etaTwoLaw_stepRInv
                        (etaTwoExponent_step (mul_mem hγ mR)).2.2.2 ?_
                    rw [v3, v4]
                    omega



    /- #### [7.3.5]  Conclusion: w = g(τ) g(15τ) / (g(3τ) g(5τ)), so w(γτ) = w(τ) on Γ0(30) -/

    lemma levelThirtyEtaQuotient_eq_etaTwo (τ : ℂ) :
            levelThirtyEtaQuotient τ
                = etaTwo τ * etaTwo (15 * τ) / (etaTwo (3 * τ) * etaTwo (5 * τ)) := by
        unfold levelThirtyEtaQuotient etaTwo
        rw [show 2 * (15 * τ) = 30 * τ by ring, show 2 * (3 * τ) = 6 * τ by ring,
            show 2 * (5 * τ) = 10 * τ by ring]
        ring

    lemma etaTwo_mul_transform (γ : SL(2, ℤ)) {δ : ℕ} (hδ : 0 < δ) {m : ℤ}
            (hm : γ 1 0 = δ * (2 * m)) {τ : ℂ} (hτ : 0 < τ.im) :
            etaTwo (δ * moebiusTransformation γ τ)
                = cexp (π * I * ((2 * m * (γ 0 0 - 2 * γ 1 1) + 2 * (γ 0 1 * δ) * γ 1 1
                    - γ 0 1 * δ * γ 1 1 * (2 * m) ^ 2 + 4 * γ 1 1 + γ 1 1 ^ 2 - 5 : ℤ) : ℂ) / 8)
                    * automorphyFactor γ τ * etaTwo (δ * τ) := by
        have hdet := det_eq_one γ
        rw [hm] at hdet
        let γ' : SL(2, ℤ) := ⟨!![γ 0 0, γ 0 1 * δ; 2 * m, γ 1 1], by
            rw [Matrix.det_fin_two_of]
            linear_combination hdet⟩
        have hγ' : γ' ∈ Gamma0 2 := by
            apply Gamma0_mem.mpr
            show (((2 * m : ℤ) : ℤ) : ZMod 2) = 0
            rw [ZMod.intCast_zmod_eq_zero_iff_dvd]
            exact ⟨m, by push_cast; ring⟩
        have hδτ : 0 < ((δ : ℂ) * τ).im := by
            rw [show ((δ : ℂ)) = ((δ : ℝ) : ℂ) by norm_cast, im_ofReal_mul]
            positivity
        have h := etaTwoLaw_of_mem_Gamma0_two γ' hγ' (δ * τ) hδτ
        have e1 : (δ : ℂ) * moebiusTransformation γ τ = moebiusTransformation γ' (δ * τ) := by
            show (δ : ℂ) * moebiusTransformation γ τ = ((γ 0 0 : ℂ) * (δ * τ) + ((γ 0 1 * δ : ℤ) : ℂ)) /
                (((2 * m : ℤ) : ℂ) * (δ * τ) + γ 1 1)
            simp only [moebiusTransformation, hm]
            push_cast
            rw [mul_div_assoc']
            exact congrArg₂ HDiv.hDiv (by ring) (by ring)
        have e2 : automorphyFactor γ τ = automorphyFactor γ' (δ * τ) := by
            show automorphyFactor γ τ = ((2 * m : ℤ) : ℂ) * (δ * τ) + γ 1 1
            simp only [automorphyFactor, hm]
            push_cast
            ring
        rw [e1, e2, h]
        rfl

    lemma levelThirtyEtaQuotient_invariant {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 30) {τ : ℂ}
            (hτ : 0 < τ.im) :
            levelThirtyEtaQuotient (moebiusTransformation γ τ) = levelThirtyEtaQuotient τ := by
        obtain ⟨n, hn⟩ := dvd_of_mem_Gamma0 hγ (dvd_refl 30)
        have q1 := etaTwo_mul_transform γ (δ := 1) one_pos (m := 15 * n) (by
            rw [hn]
            push_cast
            ring) hτ
        have q3 := etaTwo_mul_transform γ (δ := 3) (by norm_num) (m := 5 * n) (by
            rw [hn]
            push_cast
            ring) hτ
        have q5 := etaTwo_mul_transform γ (δ := 5) (by norm_num) (m := 3 * n) (by
            rw [hn]
            push_cast
            ring) hτ
        have q15 := etaTwo_mul_transform γ (δ := 15) (by norm_num) (m := n) (by
            rw [hn]
            push_cast
            ring) hτ
        simp only [Nat.cast_one, one_mul, Nat.cast_ofNat] at q1 q3 q5 q15
        have hx : cexp (π * I * ((2 * (15 * n) * (γ 0 0 - 2 * γ 1 1) + 2 * (γ 0 1 * 1) * γ 1 1
                    - γ 0 1 * 1 * γ 1 1 * (2 * (15 * n)) ^ 2 + 4 * γ 1 1 + γ 1 1 ^ 2 - 5 : ℤ) : ℂ)
                        / 8)
                * cexp (π * I * ((2 * n * (γ 0 0 - 2 * γ 1 1) + 2 * (γ 0 1 * 15) * γ 1 1
                    - γ 0 1 * 15 * γ 1 1 * (2 * n) ^ 2 + 4 * γ 1 1 + γ 1 1 ^ 2 - 5 : ℤ) : ℂ) / 8)
                = cexp (π * I * ((2 * (5 * n) * (γ 0 0 - 2 * γ 1 1) + 2 * (γ 0 1 * 3) * γ 1 1
                    - γ 0 1 * 3 * γ 1 1 * (2 * (5 * n)) ^ 2 + 4 * γ 1 1 + γ 1 1 ^ 2 - 5 : ℤ) : ℂ)
                        / 8)
                * cexp (π * I * ((2 * (3 * n) * (γ 0 0 - 2 * γ 1 1) + 2 * (γ 0 1 * 5) * γ 1 1
                    - γ 0 1 * 5 * γ 1 1 * (2 * (3 * n)) ^ 2 + 4 * γ 1 1 + γ 1 1 ^ 2 - 5 : ℤ) : ℂ)
                        / 8) := by
            rw [← exp_add, ← exp_add, Complex.exp_eq_exp_iff_exists_int]
            refine ⟨n * (γ 0 0 - 2 * γ 1 1) + γ 0 1 * γ 1 1 - 30 * γ 0 1 * γ 1 1 * n ^ 2, ?_⟩
            push_cast
            ring
        have u1 := etaTwo_ne_zero hτ
        have u3 := etaTwo_ne_zero (LevelThirtyInvariance.im_ofNat_mul_pos 3 hτ)
        have u5 := etaTwo_ne_zero (LevelThirtyInvariance.im_ofNat_mul_pos 5 hτ)
        have u15 := etaTwo_ne_zero (LevelThirtyInvariance.im_ofNat_mul_pos 15 hτ)
        have hj := automorphyFactor_ne_zero γ hτ
        rw [levelThirtyEtaQuotient_eq_etaTwo, levelThirtyEtaQuotient_eq_etaTwo, q1, q3, q5, q15,
            div_eq_div_iff (mul_ne_zero (mul_ne_zero (mul_ne_zero (exp_ne_zero _) hj) u3)
                (mul_ne_zero (mul_ne_zero (exp_ne_zero _) hj) u5)) (mul_ne_zero u3 u5)]
        linear_combination (automorphyFactor γ τ ^ 2 * etaTwo τ * etaTwo (15 * τ) * etaTwo (3 * τ)
            * etaTwo (5 * τ)) * hx
    end ExactInvariance






/-  ## [ 8 ]  The modular equation of degree 7: Ψ7(H(τ), H(7τ)) = 0 on the upper half plane -/

/- ### [8.1]  Ligozat's formula: the growth of |η(δγτ)| for large Im τ at every cusp -/

namespace CuspGrowth
    open Complex ModularForm CongruenceSubgroup EtaMultiplier
    open UpperHalfPlane hiding I
    open scoped Real MatrixGroups



    /- #### [8.1.1]  Two-sided bounds c e^(−2π o Im τ): stable under products, quotients, powers -/

    def TwoSided (A : ℂ → ℝ) (o : ℝ) : Prop :=
        ∃ C₁ C₂ Y : ℝ, 0 < C₁ ∧ 0 < C₂ ∧ ∀ τ : ℂ, Y ≤ τ.im →
            C₁ * rexp (-(2 * π * o * τ.im)) ≤ A τ ∧ A τ ≤ C₂ * rexp (-(2 * π * o * τ.im))

    lemma TwoSided.congr {A B : ℂ → ℝ} {o : ℝ} (hA : TwoSided A o) {Y' : ℝ}
            (h : ∀ τ : ℂ, Y' ≤ τ.im → A τ = B τ) : TwoSided B o := by
        obtain ⟨C₁, C₂, Y, h1, h2, hA⟩ := hA
        refine ⟨C₁, C₂, max Y Y', h1, h2, fun τ hτ ↦ ?_⟩
        rw [← h τ ((le_max_right _ _).trans hτ)]
        exact hA τ ((le_max_left _ _).trans hτ)

    lemma TwoSided.of_eq {A : ℂ → ℝ} {o o' : ℝ} (hA : TwoSided A o) (h : o = o') :
            TwoSided A o' :=
        h ▸ hA

    lemma TwoSided.mul {A B : ℂ → ℝ} {o p : ℝ} (hA : TwoSided A o) (hB : TwoSided B p) :
            TwoSided (fun τ ↦ A τ * B τ) (o + p) := by
        obtain ⟨C₁, C₂, Y, h1, h2, hA⟩ := hA
        obtain ⟨D₁, D₂, Z, k1, k2, hB⟩ := hB
        refine ⟨C₁ * D₁, C₂ * D₂, max Y Z, mul_pos h1 k1, mul_pos h2 k2, fun τ hτ ↦ ?_⟩
        obtain ⟨a1, a2⟩ := hA τ ((le_max_left _ _).trans hτ)
        obtain ⟨b1, b2⟩ := hB τ ((le_max_right _ _).trans hτ)
        have e : rexp (-(2 * π * (o + p) * τ.im))
                = rexp (-(2 * π * o * τ.im)) * rexp (-(2 * π * p * τ.im)) := by
            rw [← Real.exp_add]
            congr 1
            ring
        have p1 : 0 ≤ C₁ * rexp (-(2 * π * o * τ.im)) := by positivity
        have p2 : 0 ≤ D₁ * rexp (-(2 * π * p * τ.im)) := by positivity
        rw [e]
        constructor
        next =>
            have h3 := mul_le_mul a1 b1 p2 (p1.trans a1)
            linarith
        next =>
            have h3 := mul_le_mul a2 b2 (p2.trans b1) (p1.trans (a1.trans a2))
            linarith

    lemma TwoSided.inv {A : ℂ → ℝ} {o : ℝ} (hA : TwoSided A o) :
            TwoSided (fun τ ↦ (A τ)⁻¹) (-o) := by
        obtain ⟨C₁, C₂, Y, h1, h2, hA⟩ := hA
        refine ⟨C₂⁻¹, C₁⁻¹, Y, inv_pos.mpr h2, inv_pos.mpr h1, fun τ hτ ↦ ?_⟩
        obtain ⟨a1, a2⟩ := hA τ hτ
        have e : rexp (-(2 * π * -o * τ.im)) = (rexp (-(2 * π * o * τ.im)))⁻¹ := by
            rw [← Real.exp_neg]
            congr 1
            ring
        have p1 : 0 < C₁ * rexp (-(2 * π * o * τ.im)) := by positivity
        rw [e, ← mul_inv, ← mul_inv]
        exact ⟨inv_anti₀ (p1.trans_le a1) a2, inv_anti₀ p1 a1⟩

    lemma TwoSided.div {A B : ℂ → ℝ} {o p : ℝ} (hA : TwoSided A o) (hB : TwoSided B p) :
            TwoSided (fun τ ↦ A τ / B τ) (o - p) := by
        simp only [div_eq_mul_inv, sub_eq_add_neg]
        exact hA.mul hB.inv

    lemma TwoSided.pow {A : ℂ → ℝ} {o : ℝ} (hA : TwoSided A o) (n : ℕ) :
            TwoSided (fun τ ↦ A τ ^ n) (n * o) := by
        induction n with
        | zero =>
            refine ⟨1, 1, 0, one_pos, one_pos, fun τ _ ↦ ?_⟩
            simp
        | succ n ih =>
            simp only [pow_succ]
            exact (ih.mul hA).of_eq (by push_cast; ring)

    lemma TwoSided.pos {A : ℂ → ℝ} {o : ℝ} (hA : TwoSided A o) :
            ∃ Y : ℝ, ∀ τ : ℂ, Y ≤ τ.im → 0 < A τ := by
        obtain ⟨C₁, C₂, Y, h1, h2, hA⟩ := hA
        exact ⟨Y, fun τ hτ ↦ lt_of_lt_of_le (by positivity) (hA τ hτ).1⟩



    /- #### [8.1.2]  Bound: |η(z)| e^(π Im z/12) lies between 1/2 and 2 for large Im z -/

    lemma eulerFunctionTprod_zero : eulerFunctionTprod 0 = 1 := by
        simp [eulerFunctionTprod]

    lemma continuousAt_eulerFunctionTprod_zero : ContinuousAt eulerFunctionTprod 0 :=
        (differentiableOn_tprod_one_sub_pow.continuousOn).continuousAt
            (Metric.ball_mem_nhds 0 one_pos)

    lemma exists_eulerFunctionTprod_bounds :
            ∃ r : ℝ, 0 < r ∧ ∀ q : ℂ, ‖q‖ < r →
                1 / 2 ≤ ‖eulerFunctionTprod q‖ ∧ ‖eulerFunctionTprod q‖ ≤ 2 := by
        have h := continuousAt_eulerFunctionTprod_zero
        rw [Metric.continuousAt_iff] at h
        obtain ⟨r, hr, h⟩ := h (1 / 2) (by norm_num)
        refine ⟨r, hr, fun q hq ↦ ?_⟩
        have h' := h (by simpa using hq)
        rw [eulerFunctionTprod_zero, dist_eq_norm] at h'
        have t1 := norm_sub_norm_le (1 : ℂ) (1 - eulerFunctionTprod q)
        have t2 := norm_add_le (eulerFunctionTprod q - 1) 1
        rw [sub_sub_cancel] at t1
        rw [sub_add_cancel] at t2
        rw [norm_sub_rev] at t1
        rw [norm_one] at t1 t2
        constructor
        · linarith
        · linarith

    lemma norm_eta (z : ℂ) :
            ‖η z‖ = rexp (-(π * z.im / 12)) * ‖eulerFunctionTprod (cexp (2 * π * I * z))‖ := by
        have h := eta_natCast_mul 1 z
        simp only [Nat.cast_one, one_mul, pow_one, mul_one] at h
        rw [h, norm_mul, Complex.norm_exp]
        congr 2
        simp
        ring

    lemma exists_eta_bounds :
            ∃ Y : ℝ, ∀ z : ℂ, Y ≤ z.im → rexp (-(π * z.im / 12)) / 2 ≤ ‖η z‖
                ∧ ‖η z‖ ≤ 2 * rexp (-(π * z.im / 12)) := by
        obtain ⟨r, hr, h⟩ := exists_eulerFunctionTprod_bounds
        refine ⟨-Real.log r / (2 * π) + 1, fun z hz ↦ ?_⟩
        have hq : ‖cexp (2 * π * I * z)‖ < r := by
            rw [Complex.norm_exp]
            have e : (2 * π * I * z).re = -(2 * π * z.im) := by
                simp
            rw [e, ← Real.lt_log_iff_exp_lt hr]
            have h1 : -Real.log r / (2 * π) < z.im := by linarith
            rw [div_lt_iff₀ (by positivity)] at h1
            linarith
        obtain ⟨b1, b2⟩ := h _ hq
        have hp : 0 < rexp (-(π * z.im / 12)) := Real.exp_pos _
        rw [norm_eta]
        constructor
        · nlinarith
        · nlinarith



    /- #### [8.1.3]  Decomposition: δγτ = γ′((gτ + B)/D) with g = gcd(c, δ) and gD = δ -/

    lemma exists_cusp_decomposition (γ : SL(2, ℤ)) {δ : ℕ} (hδ : 0 < δ) :
            ∃ (D : ℕ) (B : ℤ) (γ' : SL(2, ℤ)), 0 < D ∧ Int.gcd (γ 1 0) δ * D = δ
                ∧ γ' 1 0 * (Int.gcd (γ 1 0) δ : ℤ) = γ 1 0
                ∧ ∀ τ : ℂ, 0 < τ.im →
                    (δ : ℂ) * moebiusTransformation γ τ
                        = moebiusTransformation γ' (((Int.gcd (γ 1 0) δ : ℂ) * τ + B) / D)
                    ∧ automorphyFactor γ' (((Int.gcd (γ 1 0) δ : ℂ) * τ + B) / D)
                        = automorphyFactor γ τ / D := by
        have hg : 0 < Int.gcd (γ 1 0) δ :=
            Int.gcd_pos_of_ne_zero_right _ (by exact_mod_cast hδ.ne')
        obtain ⟨c', hc'⟩ := Int.gcd_dvd_left (γ 1 0) (δ : ℤ)
        obtain ⟨D, hD⟩ := Int.gcd_dvd_right (γ 1 0) (δ : ℤ)
        set g : ℕ := Int.gcd (γ 1 0) δ with hgdef
        have hg' : (0 : ℤ) < g := by exact_mod_cast hg
        have hDpos : 0 < D := by
            have h1 : (0 : ℤ) < g * D := by
                rw [← hD]
                exact_mod_cast hδ
            exact (mul_pos_iff_of_pos_left hg').mp h1
        have hcop : IsCoprime c' D := by
            rw [Int.isCoprime_iff_gcd_eq_one]
            have h1 : Int.gcd ((g : ℤ) * c') ((g : ℤ) * D) = g := by
                rw [← hc', ← hD]
            rw [Int.gcd_mul_left, Int.natAbs_natCast] at h1
            exact Nat.eq_of_mul_eq_mul_left hg (by rw [h1, mul_one])
        obtain ⟨u, v, huv⟩ := hcop
        have hdet : γ 0 0 * γ 1 1 - γ 0 1 * γ 1 0 = 1 := by
            rw [← Matrix.det_fin_two]
            exact γ.2
        refine ⟨D.toNat, u * γ 1 1,
            ⟨!![D * γ 0 0, g * γ 0 1 - γ 0 0 * (u * γ 1 1); c', v * γ 1 1], ?_⟩, ?_, ?_, ?_, ?_⟩
        next =>
            rw [Matrix.det_fin_two_of]
            rw [hc'] at hdet
            linear_combination (γ 0 0 * γ 1 1) * huv + hdet
        · exact Int.pos_iff_toNat_pos.mp hDpos
        next =>
            have h1 : ((g * D.toNat : ℕ) : ℤ) = (δ : ℤ) := by
                rw [Nat.cast_mul, Int.toNat_of_nonneg hDpos.le, ← hD]
            exact_mod_cast h1
        next =>
            show c' * (g : ℤ) = γ 1 0
            rw [hc']
            ring
        next =>
            intro τ hτ
            have hDc : ((D.toNat : ℕ) : ℂ) = (D : ℂ) := by
                have h1 : ((D.toNat : ℕ) : ℤ) = D := Int.toNat_of_nonneg hDpos.le
                exact_mod_cast congrArg (Int.cast : ℤ → ℂ) h1
            have hD0 : (D : ℂ) ≠ 0 := by exact_mod_cast hDpos.ne'
            have hj := automorphyFactor_ne_zero γ hτ
            have hcC : (γ 1 0 : ℂ) = (g : ℂ) * c' := by
                exact_mod_cast congrArg (Int.cast : ℤ → ℂ) hc'
            have hδC : (δ : ℂ) = (g : ℂ) * D := by exact_mod_cast congrArg (Int.cast : ℤ → ℂ) hD
            have huvC : (u : ℂ) * c' + v * D = 1 := by
                exact_mod_cast congrArg (Int.cast : ℤ → ℂ) huv
            have hdetC : (γ 0 0 : ℂ) * γ 1 1 - γ 0 1 * γ 1 0 = 1 := by
                exact_mod_cast congrArg (Int.cast : ℤ → ℂ) hdet
            rw [hDc]
            simp only [automorphyFactor, moebiusTransformation] at hj ⊢
            simp only [Matrix.of_apply, Matrix.cons_val',
                Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one]
            push_cast
            have e2 : (c' : ℂ) * (((g : ℂ) * τ + u * γ 1 1) / D) + v * γ 1 1
                    = ((γ 1 0 : ℂ) * τ + γ 1 1) / D := by
                rw [hcC]
                field_simp
                linear_combination (γ 1 1 : ℂ) * huvC
            refine ⟨?_, e2⟩
            rw [e2, hδC]
            field_simp
            ring



    /- #### [8.1.4]  Two-sided bound: |η(δγτ)| |cτ + d|^(−1/2) ≍ e^(−2π (g²/(24δ)) Im τ) -/

    lemma norm_eta_moebiusTransformation (γ : SL(2, ℤ)) {z : ℂ} (hz : 0 < z.im) :
            ‖η (moebiusTransformation γ z)‖ = ‖automorphyFactor γ z‖ ^ (1 / 2 : ℝ) * ‖η z‖ := by
        rw [eta_moebiusTransformation_eq γ hz, norm_mul, norm_mul,
            norm_eq_one_of_pow_eq_one (etaMultiplier_pow24 γ) (by norm_num), one_mul,
            show (1 / 2 : ℂ) = ((1 / 2 : ℝ) : ℂ) by push_cast; ring, norm_cpow_real]

    theorem twoSided_eta_cusp (γ : SL(2, ℤ)) {δ : ℕ} (hδ : 0 < δ) :
            TwoSided (fun τ ↦ ‖η (δ * moebiusTransformation γ τ)‖ / ‖automorphyFactor γ τ‖ ^ (1 / 2 : ℝ))
                ((Int.gcd (γ 1 0) δ : ℝ) ^ 2 / (24 * δ)) := by
        obtain ⟨D, B, γ', hD, hgD, -, h⟩ := exists_cusp_decomposition γ hδ
        obtain ⟨Y, hY⟩ := exists_eta_bounds
        set g : ℕ := Int.gcd (γ 1 0) δ with hg
        have hgpos : 0 < g := Int.gcd_pos_of_ne_zero_right _ (by exact_mod_cast hδ.ne')
        have hgR : (0 : ℝ) < g := by exact_mod_cast hgpos
        have hDR : (0 : ℝ) < D := by exact_mod_cast hD
        have hδR : (δ : ℝ) = g * D := by exact_mod_cast hgD.symm
        refine ⟨(D : ℝ) ^ (-(1 / 2 : ℝ)) / 2, 2 * (D : ℝ) ^ (-(1 / 2 : ℝ)), max 1 (Y * D / g),
            by positivity, by positivity, fun τ hτ ↦ ?_⟩
        have hτ1 : 1 ≤ τ.im := (le_max_left _ _).trans hτ
        have hτ0 : 0 < τ.im := by linarith
        obtain ⟨e1, e2⟩ := h τ hτ0
        have hzim : ((((g : ℕ) : ℂ) * τ + B) / D).im = g / D * τ.im := by
            rw [show (((g : ℕ) : ℂ) * τ + B) / D
                = (((1 / D : ℝ) : ℝ) : ℂ) * (((g : ℝ) : ℂ) * τ + ((B : ℝ) : ℂ)) by
                push_cast
                ring, im_ofReal_mul, add_im, im_ofReal_mul, ofReal_im]
            ring
        have hz0 : 0 < ((((g : ℕ) : ℂ) * τ + B) / D).im := by
            rw [hzim]
            positivity
        have hYz : Y ≤ ((((g : ℕ) : ℂ) * τ + B) / D).im := by
            rw [hzim]
            have h1 : Y * D / g ≤ τ.im := (le_max_right _ _).trans hτ
            rw [div_le_iff₀ hgR] at h1
            rw [div_mul_eq_mul_div, le_div_iff₀ hDR]
            linarith
        obtain ⟨b1, b2⟩ := hY _ hYz
        have hj : 0 < ‖automorphyFactor γ τ‖ := norm_pos_iff.mpr (automorphyFactor_ne_zero γ hτ0)
        have hjr : 0 < ‖automorphyFactor γ τ‖ ^ (1 / 2 : ℝ) := Real.rpow_pos_of_pos hj _
        have key : ‖η (δ * moebiusTransformation γ τ)‖ / ‖automorphyFactor γ τ‖ ^ (1 / 2 : ℝ)
                = (D : ℝ) ^ (-(1 / 2 : ℝ)) * ‖η ((((g : ℕ) : ℂ) * τ + B) / D)‖ := by
            rw [e1, norm_eta_moebiusTransformation γ' hz0, e2, norm_div, Complex.norm_natCast,
                Real.div_rpow hj.le hDR.le, Real.rpow_neg hDR.le]
            field_simp
        have hexp : rexp (-(π * ((((g : ℕ) : ℂ) * τ + B) / D).im / 12))
                = rexp (-(2 * π * ((g : ℝ) ^ 2 / (24 * δ)) * τ.im)) := by
            congr 1
            rw [hzim, hδR]
            field_simp
            norm_num
        have hDp : 0 < (D : ℝ) ^ (-(1 / 2 : ℝ)) := Real.rpow_pos_of_pos hDR _
        show (D : ℝ) ^ (-(1 / 2 : ℝ)) / 2 * rexp (-(2 * π * ((g : ℝ) ^ 2 / (24 * δ)) * τ.im))
                ≤ ‖η (δ * moebiusTransformation γ τ)‖ / ‖automorphyFactor γ τ‖ ^ (1 / 2 : ℝ)
            ∧ ‖η (δ * moebiusTransformation γ τ)‖ / ‖automorphyFactor γ τ‖ ^ (1 / 2 : ℝ)
                ≤ 2 * (D : ℝ) ^ (-(1 / 2 : ℝ)) * rexp (-(2 * π * ((g : ℝ) ^ 2 / (24 * δ)) * τ.im))
        rw [key, ← hexp]
        constructor
        · nlinarith
        · nlinarith



    /- #### [8.1.5]  Two-sided bound: |w(γτ)| ≍ e^(−2π o Im τ) with |o| = gcd(c, 30)/30 -/

    noncomputable def levelThirtyOrder (c : ℤ) : ℝ :=
        (Int.gcd c 1 : ℝ) ^ 2 / (24 * 1) + (Int.gcd c 2 : ℝ) ^ 2 / (24 * 2)
            + (Int.gcd c 15 : ℝ) ^ 2 / (24 * 15) + (Int.gcd c 30 : ℝ) ^ 2 / (24 * 30)
            - ((Int.gcd c 3 : ℝ) ^ 2 / (24 * 3) + (Int.gcd c 5 : ℝ) ^ 2 / (24 * 5)
                + (Int.gcd c 6 : ℝ) ^ 2 / (24 * 6) + (Int.gcd c 10 : ℝ) ^ 2 / (24 * 10))

    lemma twoSided_levelThirtyEtaQuotient (γ : SL(2, ℤ)) :
            TwoSided (fun τ ↦ ‖levelThirtyEtaQuotient (moebiusTransformation γ τ)‖)
                (levelThirtyOrder (γ 1 0)) := by
        have h1 := twoSided_eta_cusp γ (δ := 1) one_pos
        have h2 := twoSided_eta_cusp γ (δ := 2) two_pos
        have h3 := twoSided_eta_cusp γ (δ := 3) (by norm_num)
        have h5 := twoSided_eta_cusp γ (δ := 5) (by norm_num)
        have h6 := twoSided_eta_cusp γ (δ := 6) (by norm_num)
        have h10 := twoSided_eta_cusp γ (δ := 10) (by norm_num)
        have h15 := twoSided_eta_cusp γ (δ := 15) (by norm_num)
        have h30 := twoSided_eta_cusp γ (δ := 30) (by norm_num)
        have h := (((h1.mul h2).mul h15).mul h30).div (((h3.mul h5).mul h6).mul h10)
        refine (h.congr (Y' := 1) fun τ hτ ↦ ?_).of_eq ?_
        next =>
            have hτ0 : 0 < τ.im := by linarith
            have hj : 0 < ‖automorphyFactor γ τ‖ :=
                norm_pos_iff.mpr (automorphyFactor_ne_zero γ hτ0)
            have hjr : ‖automorphyFactor γ τ‖ ^ (1 / 2 : ℝ) ≠ 0 := (Real.rpow_pos_of_pos hj _).ne'
            simp only [levelThirtyEtaQuotient, norm_div, norm_mul, Nat.cast_one, one_mul,
                Nat.cast_ofNat]
            field_simp
        · simp only [levelThirtyOrder, Nat.cast_one, Nat.cast_ofNat]

    lemma gcd_eq_gcd_gcd (c : ℤ) {d N : ℤ} (h : d ∣ N) :
            Int.gcd c d = Nat.gcd (Int.gcd c N) d.natAbs := by
        rw [Int.gcd, Int.gcd, Nat.gcd_assoc, Nat.gcd_eq_right (Int.natAbs_dvd_natAbs.mpr h)]

    lemma abs_levelThirtyOrder (c : ℤ) : |levelThirtyOrder c| = (Int.gcd c 30 : ℝ) / 30 := by
        have hmem : Int.gcd c 30 ∈ Nat.divisors 30 :=
            Nat.mem_divisors.mpr ⟨Int.gcd_dvd_natAbs_right c 30, by norm_num⟩
        rw [show Nat.divisors 30 = {1, 2, 3, 5, 6, 10, 15, 30} by decide] at hmem
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
        unfold levelThirtyOrder
        rw [gcd_eq_gcd_gcd c (show (1 : ℤ) ∣ 30 by norm_num),
            gcd_eq_gcd_gcd c (show (2 : ℤ) ∣ 30 by norm_num),
            gcd_eq_gcd_gcd c (show (3 : ℤ) ∣ 30 by norm_num),
            gcd_eq_gcd_gcd c (show (5 : ℤ) ∣ 30 by norm_num),
            gcd_eq_gcd_gcd c (show (6 : ℤ) ∣ 30 by norm_num),
            gcd_eq_gcd_gcd c (show (10 : ℤ) ∣ 30 by norm_num),
            gcd_eq_gcd_gcd c (show (15 : ℤ) ∣ 30 by norm_num)]
        rcases hmem with h | h | h | h | h | h | h | h <;> rw [h] <;>
            norm_num [abs_of_pos, abs_of_neg]



    /- #### [8.1.6]  Growth: H(γτ) and H(7γτ) are O(e^(2π a Im τ)) with explicit a -/

    def GrowthLE (A : ℂ → ℝ) (a : ℝ) : Prop :=
        ∃ C Y : ℝ, 0 < C ∧ ∀ τ : ℂ, Y ≤ τ.im → A τ ≤ C * rexp (2 * π * a * τ.im)

    lemma TwoSided.growthLE_add_inv {A : ℂ → ℝ} {o : ℝ} (hA : TwoSided A o) :
            GrowthLE (fun τ ↦ A τ + (A τ)⁻¹) |o| := by
        obtain ⟨C₁, C₂, Y, h1, h2, hA⟩ := hA
        refine ⟨C₂ + C₁⁻¹, max Y 0, by positivity, fun τ hτ ↦ ?_⟩
        obtain ⟨a1, a2⟩ := hA τ ((le_max_left _ _).trans hτ)
        have hτ0 : 0 ≤ τ.im := (le_max_right _ _).trans hτ
        have p1 : 0 < C₁ * rexp (-(2 * π * o * τ.im)) := by positivity
        have e1 : rexp (-(2 * π * o * τ.im)) ≤ rexp (2 * π * |o| * τ.im) := by
            apply Real.exp_le_exp.mpr
            have := neg_abs_le o
            have hp : 0 ≤ 2 * π * τ.im := by positivity
            nlinarith
        have e2 : (rexp (-(2 * π * o * τ.im)))⁻¹ ≤ rexp (2 * π * |o| * τ.im) := by
            rw [← Real.exp_neg]
            apply Real.exp_le_exp.mpr
            have := le_abs_self o
            have hp : 0 ≤ 2 * π * τ.im := by positivity
            nlinarith
        have a3 : (A τ)⁻¹ ≤ C₁⁻¹ * (rexp (-(2 * π * o * τ.im)))⁻¹ := by
            rw [← mul_inv]
            exact inv_anti₀ p1 a1
        have q1 : C₂ * rexp (-(2 * π * o * τ.im)) ≤ C₂ * rexp (2 * π * |o| * τ.im) :=
            mul_le_mul_of_nonneg_left e1 h2.le
        have q2 : C₁⁻¹ * (rexp (-(2 * π * o * τ.im)))⁻¹ ≤ C₁⁻¹ * rexp (2 * π * |o| * τ.im) :=
            mul_le_mul_of_nonneg_left e2 (inv_pos.mpr h1).le
        show A τ + (A τ)⁻¹ ≤ (C₂ + C₁⁻¹) * rexp (2 * π * |o| * τ.im)
        linarith

    lemma TwoSided.growthLE_neg {A : ℂ → ℝ} {o : ℝ} (hA : TwoSided A o) : GrowthLE A (-o) := by
        obtain ⟨C₁, C₂, Y, h1, h2, hA⟩ := hA
        refine ⟨C₂, Y, h2, fun τ hτ ↦ (hA τ hτ).2.trans (le_of_eq ?_)⟩
        congr 2
        ring

    lemma levelThirtyEtaQuotient_ne_zero {τ : ℂ} (hτ : 0 < τ.im) :
            levelThirtyEtaQuotient τ ≠ 0 := by
        have u := fun (d : ℕ) (hd : 0 < d) ↦ eta_natCast_mul_ne_zero (d := d) hd hτ
        have u1 := u 1 one_pos
        have u2 := u 2 two_pos
        have u3 := u 3 (by norm_num)
        have u5 := u 5 (by norm_num)
        have u6 := u 6 (by norm_num)
        have u10 := u 10 (by norm_num)
        have u15 := u 15 (by norm_num)
        have u30 := u 30 (by norm_num)
        push_cast at u1 u2 u3 u5 u6 u10 u15 u30
        rw [one_mul] at u1
        unfold levelThirtyEtaQuotient
        exact div_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero u1 u2) u15) u30)
            (mul_ne_zero (mul_ne_zero (mul_ne_zero u3 u5) u6) u10)

    lemma growthLE_levelThirtyEtaQuotientAddInv (γ : SL(2, ℤ)) :
            GrowthLE (fun τ ↦ ‖levelThirtyEtaQuotientAddInv (moebiusTransformation γ τ)‖)
                ((Int.gcd (γ 1 0) 30 : ℝ) / 30) := by
        obtain ⟨C, Y, hC, h⟩ := (twoSided_levelThirtyEtaQuotient γ).growthLE_add_inv
        rw [abs_levelThirtyOrder] at h
        refine ⟨C, Y, hC, fun τ hτ ↦ (le_trans ?_ (h τ hτ))⟩
        unfold levelThirtyEtaQuotientAddInv
        refine (norm_add_le _ _).trans ?_
        rw [norm_div, norm_one, one_div]

    lemma growthLE_levelThirtyEtaQuotientAddInv_seven (γ : SL(2, ℤ)) :
            GrowthLE (fun τ ↦ ‖levelThirtyEtaQuotientAddInv (7 * moebiusTransformation γ τ)‖)
                ((Int.gcd (γ 1 0) 30 : ℝ) / 30 * ((Int.gcd (γ 1 0) 7 : ℝ) ^ 2 / 7)) := by
        obtain ⟨D, B, γ', hD, hgD, hc', h⟩ := exists_cusp_decomposition γ (δ := 7) (by norm_num)
        obtain ⟨C, Y, hC, hH⟩ := growthLE_levelThirtyEtaQuotientAddInv γ'
        simp only [Nat.cast_ofNat] at hgD hc' h
        set g : ℕ := Int.gcd (γ 1 0) 7 with hg
        have hgpos : 0 < g := Int.gcd_pos_of_ne_zero_right _ (by norm_num)
        have hgR : (0 : ℝ) < g := by exact_mod_cast hgpos
        have hDR : (0 : ℝ) < D := by exact_mod_cast hD
        have h7 : (7 : ℝ) = g * D := by exact_mod_cast hgD.symm
        have hcop : Nat.Coprime g 30 := by
            have h1 : g ∣ 7 := Dvd.intro _ hgD
            exact Nat.Coprime.coprime_dvd_left h1 (by norm_num)
        have hgcd : Int.gcd (γ' 1 0) 30 = Int.gcd (γ 1 0) 30 := by
            rw [← hc', Int.gcd, Int.gcd, Int.natAbs_mul, Int.natAbs_natCast,
                show Int.natAbs 30 = 30 from rfl, Nat.Coprime.gcd_mul_right_cancel _ hcop]
        rw [hgcd] at hH
        refine ⟨C, max 1 (Y * D / g), hC, fun τ hτ ↦ ?_⟩
        have hτ1 : 1 ≤ τ.im := (le_max_left _ _).trans hτ
        have hτ0 : 0 < τ.im := by linarith
        obtain ⟨e1, -⟩ := h τ hτ0
        have hzim : ((((g : ℕ) : ℂ) * τ + B) / D).im = g / D * τ.im := by
            rw [show (((g : ℕ) : ℂ) * τ + B) / D
                = (((1 / D : ℝ) : ℝ) : ℂ) * (((g : ℝ) : ℂ) * τ + ((B : ℝ) : ℂ)) by
                push_cast
                ring, im_ofReal_mul, add_im, im_ofReal_mul, ofReal_im]
            ring
        have hYz : Y ≤ ((((g : ℕ) : ℂ) * τ + B) / D).im := by
            rw [hzim]
            have h1 : Y * D / g ≤ τ.im := (le_max_right _ _).trans hτ
            rw [div_le_iff₀ hgR] at h1
            rw [div_mul_eq_mul_div, le_div_iff₀ hDR]
            linarith
        have h2 := hH _ hYz
        show ‖levelThirtyEtaQuotientAddInv (7 * moebiusTransformation γ τ)‖ ≤ _
        rw [e1]
        refine h2.trans (le_of_eq ?_)
        congr 2
        rw [hzim, h7]
        field_simp
    end CuspGrowth



/- ### [8.2]  The valence inequality, applied: ∑ (gcd(c, δ)²/δ − 1) = 0 over the cosets of Γ0(N) -/

namespace CosetSum
    open UpperHalfPlane ModularForm SlashInvariantForm CongruenceSubgroup EtaMultiplier CuspGrowth
    open scoped MatrixGroups Manifold
    attribute [local instance] Fintype.ofFinite



    /- #### [8.2.1]  Order at ∞: |F(τ)| ≤ C e^(2π a Im τ) for large Im τ gives order at least −a -/

    lemma neg_le_orderAtInfty_of_growthLE {F : ℍ → ℂ} {A : ℂ → ℝ} {a : ℝ} (hA : GrowthLE A a)
            (h : ∀ z : ℍ, ‖F z‖ = A z) : ((-a : ℝ) : EReal) ≤ orderAtInfty F := by
        obtain ⟨C, Y, -, hb⟩ := hA
        apply le_orderAtInfty_of_isBigO
        refine Asymptotics.IsBigO.of_bound C ?_
        rw [Filter.eventually_iff, atImInfty_mem]
        refine ⟨Y, fun z hz ↦ ?_⟩
        have h1 := hb z hz
        rw [Set.mem_ofPred_eq, h z, Real.norm_eq_abs, Real.abs_exp]
        refine h1.trans (le_of_eq ?_)
        rw [UpperHalfPlane.coe_im]
        ring_nf

    lemma coe_sum_ereal {ι : Type*} (s : Finset ι) (f : ι → ℝ) :
            ((∑ i ∈ s, f i : ℝ) : EReal) = ∑ i ∈ s, (f i : EReal) := by
        classical
        induction s using Finset.induction_on with
        | empty => simp
        | insert i s hi ih => rw [Finset.sum_insert hi, Finset.sum_insert hi, EReal.coe_add, ih]



    /- #### [8.2.2]  Coset representatives: the translate of f at a coset is f ∣_k γ -/

    noncomputable def cosetRepresentative (N : ℕ)
            (q : 𝒮ℒ ⧸ (Gamma0 N : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ) : SL(2, ℤ) :=
        Classical.choose (MonoidHom.mem_range.mp (q.out⁻¹).2)

    lemma quotientFunc_eq_slash {N : ℕ} {k : ℤ} (F : SlashInvariantForm (Gamma0 N) k)
            (q : 𝒮ℒ ⧸ (Gamma0 N : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ) :
            quotientFunc F q = ⇑F ∣[k] cosetRepresentative N q := by
        have h1 : quotientFunc F q = ⇑F ∣[k] (q.out).val⁻¹ := by
            conv_lhs => rw [← QuotientGroup.out_eq' q]
            rfl
        have h2 : (Matrix.SpecialLinearGroup.mapGL ℝ (cosetRepresentative N q) : GL (Fin 2) ℝ)
                = (q.out).val⁻¹ :=
            Classical.choose_spec (MonoidHom.mem_range.mp (q.out⁻¹).2)
        rw [h1, ← h2]
        rfl

    lemma slash_weightZero_apply (F : ℍ → ℂ) (γ : SL(2, ℤ)) (z : ℍ) :
            (F ∣[(0 : ℤ)] γ) z = F (γ • z) := by
        rw [SL_slash_apply, zpow_neg, zpow_zero, inv_one, mul_one]



    /- #### [8.2.3]  Coset sum: the exponents L(γ) of the representatives sum to at most 0 -/

    lemma sum_le_zero_of_growth {N m : ℕ} [NeZero N] (hm : (Gamma0 N).index = m) (f : ℂ → ℂ)
            (hf : ∀ γ ∈ Gamma0 N, ∀ τ : ℂ, 0 < τ.im → f (moebiusTransformation γ τ) = f τ)
            (hdiff : DifferentiableOn ℂ f {z : ℂ | 0 < z.im})
            (hne : ∃ τ : ℂ, 0 < τ.im ∧ f τ ≠ 0) (L : SL(2, ℤ) → ℝ)
            (hL : ∀ γ : SL(2, ℤ), GrowthLE (fun τ ↦ ‖f (moebiusTransformation γ τ)‖) (-(L γ))) :
            ∑ q : 𝒮ℒ ⧸ (Gamma0 N : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ,
                L (cosetRepresentative N q) ≤ 0 := by
        set F : SlashInvariantForm (Gamma0 N) 0 := LevelThirtyInvariance.ofInvariant N f hf with hF
        have hFz : ∀ z : ℍ, F z = f z := fun z ↦ rfl
        have hhol : MDiff F := LevelThirtyInvariance.mdiff_of_differentiableOn hdiff
        have hF0 : (F : ℍ → ℂ) ≠ 0 := by
            obtain ⟨τ, hτ, hfτ⟩ := hne
            intro h0
            exact hfτ (congr_fun h0 (UpperHalfPlane.mk τ hτ))
        have hord : ∀ γ : SL(2, ℤ), ((L γ : ℝ) : EReal) ≤ orderAtInfty (⇑F ∣[(0 : ℤ)] γ) := by
            intro γ
            have h := neg_le_orderAtInfty_of_growthLE (F := ⇑F ∣[(0 : ℤ)] γ) (hL γ) (fun z ↦ by
                rw [slash_weightZero_apply, hFz, coe_smul_eq])
            rwa [neg_neg] at h
        have hmer : ∀ g ∈ 𝒮ℒ, ⊥ < orderAtInfty (⇑F ∣[(0 : ℤ)] g) := by
            intro g hg
            obtain ⟨γ, rfl⟩ := MonoidHom.mem_range.mp hg
            exact lt_of_lt_of_le (EReal.bot_lt_coe _) (hord γ)
        have hval := ValenceGamma0.valence_weightZero_of_index hm F hhol hmer hF0
        have hsum : ∑ q : 𝒮ℒ ⧸ (Gamma0 N : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ,
                ((L (cosetRepresentative N q) : ℝ) : EReal)
                ≤ ∑ q : 𝒮ℒ ⧸ (Gamma0 N : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ,
                    orderAtInfty (quotientFunc F q) :=
            Finset.sum_le_sum fun q _ ↦ by
                rw [quotientFunc_eq_slash]
                exact hord _
        have h := hsum.trans hval
        rw [← coe_sum_ereal] at h
        exact_mod_cast h



    /- #### [8.2.4]  Test functions: u = (η(δτ)/η(τ))^24 for δ dividing N, with two-sided bounds -/

    noncomputable def etaUnit (δ : ℕ) (τ : ℂ) : ℂ := (η (δ * τ) / η τ) ^ 24

    lemma im_natCast_mul_pos {δ : ℕ} (hδ : 0 < δ) {τ : ℂ} (hτ : 0 < τ.im) :
            0 < ((δ : ℂ) * τ).im := by
        rw [show ((δ : ℂ)) = ((δ : ℝ) : ℂ) by norm_cast, im_ofReal_mul]
        positivity

    lemma etaUnit_ne_zero {δ : ℕ} (hδ : 0 < δ) {τ : ℂ} (hτ : 0 < τ.im) : etaUnit δ τ ≠ 0 :=
        pow_ne_zero _ (div_ne_zero (eta_natCast_mul_ne_zero hδ hτ) (eta_ne_zero (z := τ) hτ))

    lemma differentiableOn_etaUnit {δ : ℕ} (hδ : 0 < δ) :
            DifferentiableOn ℂ (etaUnit δ) {z : ℂ | 0 < z.im} := by
        intro τ hτ
        have hτ' : 0 < τ.im := hτ
        have h1 := LevelThirtyInvariance.differentiableAt_eta_mul (im_natCast_mul_pos hδ hτ')
        have h2 := differentiableAt_eta_of_mem_upperHalfPlaneSet (z := τ) hτ'
        exact ((h1.div h2 (eta_ne_zero (z := τ) hτ')).pow 24).differentiableWithinAt

    lemma etaUnit_invariant {N δ : ℕ} (hδ : 0 < δ) (hdvd : δ ∣ N) :
            ∀ γ ∈ Gamma0 N, ∀ τ : ℂ, 0 < τ.im → etaUnit δ (moebiusTransformation γ τ) = etaUnit δ τ := by
        intro γ hγ τ hτ
        obtain ⟨ε, hε, h⟩ := eta_mul_transform γ hδ (dvd_of_mem_Gamma0 hγ hdvd)
        have h1 := eta_moebiusTransformation_eq γ hτ
        have s0 := sqrt_automorphyFactor_ne_zero γ hτ
        have u1 := eta_ne_zero (z := τ) hτ
        have hm : etaMultiplier γ ≠ 0 := fun h0 ↦ by
            have h24 := etaMultiplier_pow24 γ
            rw [h0] at h24
            norm_num at h24
        unfold etaUnit
        rw [h τ hτ, h1, show ε * automorphyFactor γ τ ^ (1 / 2 : ℂ) * η (δ * τ)
            / (etaMultiplier γ * automorphyFactor γ τ ^ (1 / 2 : ℂ) * η τ)
                = ε / etaMultiplier γ * (η (δ * τ) / η τ) by
                    field_simp, mul_pow, div_pow, hε, etaMultiplier_pow24, div_one, one_mul]

    lemma twoSided_etaUnit (γ : SL(2, ℤ)) {δ : ℕ} (hδ : 0 < δ) :
            TwoSided (fun τ ↦ ‖etaUnit δ (moebiusTransformation γ τ)‖)
                ((Int.gcd (γ 1 0) δ : ℝ) ^ 2 / δ - 1) := by
        have h1 := twoSided_eta_cusp γ (δ := 1) one_pos
        have hδ' := twoSided_eta_cusp γ hδ
        have hδR : (0 : ℝ) < δ := by exact_mod_cast hδ
        refine (((hδ'.div h1).pow 24).congr (Y' := 1) fun τ hτ ↦ ?_).of_eq ?_
        next =>
            have hτ0 : 0 < τ.im := by linarith
            have hj : 0 < ‖automorphyFactor γ τ‖ :=
                norm_pos_iff.mpr (automorphyFactor_ne_zero γ hτ0)
            have hjr : ‖automorphyFactor γ τ‖ ^ (1 / 2 : ℝ) ≠ 0 := (Real.rpow_pos_of_pos hj _).ne'
            simp only [etaUnit, norm_pow, norm_div, Nat.cast_one, one_mul]
            congr 1
            field_simp
        next =>
            simp only [Nat.cast_one, Int.gcd_one]
            field_simp
            ring



    /- #### [8.2.5]  Conclusion: ∑ (gcd(c, δ)²/δ − 1) = 0 over the cosets of Γ0(N), δ dividing N -/

    lemma sum_gcd_sq_div_sub_one {N m : ℕ} [NeZero N] (hm : (Gamma0 N).index = m) {δ : ℕ}
            (hδ : 0 < δ) (hdvd : δ ∣ N) :
            ∑ q : 𝒮ℒ ⧸ (Gamma0 N : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ,
                ((Int.gcd ((cosetRepresentative N q) 1 0) δ : ℝ) ^ 2 / δ - 1) = 0 := by
        have hI : (0 : ℝ) < Complex.I.im := by simp
        have h1 := sum_le_zero_of_growth hm (etaUnit δ) (etaUnit_invariant hδ hdvd)
            (differentiableOn_etaUnit hδ) ⟨Complex.I, hI, etaUnit_ne_zero hδ hI⟩
            (fun γ ↦ (Int.gcd (γ 1 0) δ : ℝ) ^ 2 / δ - 1)
            (fun γ ↦ (twoSided_etaUnit γ hδ).growthLE_neg)
        have h2 := sum_le_zero_of_growth hm (fun τ ↦ (etaUnit δ τ)⁻¹)
            (fun γ hγ τ hτ ↦ by rw [etaUnit_invariant hδ hdvd γ hγ τ hτ])
            (fun τ hτ ↦ ((differentiableOn_etaUnit hδ).differentiableAt
                ((isOpen_lt continuous_const Complex.continuous_im).mem_nhds hτ)).inv
                    (etaUnit_ne_zero hδ hτ) |>.differentiableWithinAt)
            ⟨Complex.I, hI, inv_ne_zero (etaUnit_ne_zero hδ hI)⟩
            (fun γ ↦ -((Int.gcd (γ 1 0) δ : ℝ) ^ 2 / δ - 1))
            (fun γ ↦ by
                have h := (twoSided_etaUnit γ hδ).inv.growthLE_neg
                simpa only [norm_inv] using h)
        rw [Finset.sum_neg_distrib] at h2
        linarith
    end CosetSum



/- ### [8.3]  Certificate by one evaluation: order P at q = 0 from one value modulo 2^(KP) -/

namespace SeriesCheck
    open Polynomial Asymptotics



    /- #### [8.3.1]  Divisibility: X^P divides A if 2^(KP) divides A(2^K) and |a_n| < 2^K, n < P -/

    lemma X_pow_dvd_of_eval_dvd {A : ℤ[X]} {K P : ℕ} (hb : ∀ n < P, |A.coeff n| < 2 ^ K)
            (hd : (2 : ℤ) ^ (K * P) ∣ A.eval (2 ^ K)) : X ^ P ∣ A := by
        suffices h : ∀ m ≤ P, X ^ m ∣ A from h P le_rfl
        intro m
        induction m with
        | zero => exact fun _ ↦ one_dvd _
        | succ m ih =>
            intro hm
            obtain ⟨Q, hQ⟩ := ih (Nat.le_of_succ_le hm)
            have hcoeff : A.coeff m = Q.coeff 0 := by
                have h := coeff_X_pow_mul Q m 0
                rw [zero_add] at h
                rw [hQ, h]
            have hx : ((2 : ℤ) ^ K) ^ m ≠ 0 := pow_ne_zero _ (pow_ne_zero _ two_ne_zero)
            have h1 : ((2 : ℤ) ^ K) ^ m * (2 ^ K) ^ (P - m)
                    ∣ ((2 : ℤ) ^ K) ^ m * Q.eval (2 ^ K) := by
                rw [← pow_add, Nat.add_sub_cancel' (Nat.le_of_succ_le hm), ← pow_mul]
                rw [hQ, eval_mul, eval_pow, eval_X] at hd
                exact hd
            have h2 : ((2 : ℤ) ^ K) ^ (P - m) ∣ Q.eval (2 ^ K) := (mul_dvd_mul_iff_left hx).mp h1
            have h3 : (2 : ℤ) ^ K ∣ Q.eval (2 ^ K) :=
                (dvd_pow_self _ (Nat.sub_ne_zero_of_lt hm)).trans h2
            have h4 : Q.eval ((2 : ℤ) ^ K) = Q.divX.eval (2 ^ K) * 2 ^ K + Q.coeff 0 := by
                conv_lhs => rw [← divX_mul_X_add Q]
                simp
            have h5 : (2 : ℤ) ^ K ∣ Q.coeff 0 := by
                rw [h4] at h3
                exact (Int.dvd_add_right (Dvd.intro_left _ rfl)).mp h3
            have h6 : A.coeff m = 0 := by
                rw [hcoeff]
                refine Int.eq_zero_of_abs_lt_dvd h5 ?_
                rw [← hcoeff]
                exact hb m hm
            rw [X_pow_dvd_iff]
            intro d hd'
            rcases Nat.lt_succ_iff_lt_or_eq.mp hd' with h | h
            · exact (X_pow_dvd_iff.mp ⟨Q, hQ⟩) d h
            next =>
                rw [h]
                exact h6



    /- #### [8.3.2]  Coefficient bounds: |a_n| ≤ b 2^n passes to sums, products, X^e and X ↦ X^k -/

    def Dominated (P : ℕ) (A : ℤ[X]) (b : ℕ) : Prop :=
        ∀ n < P, |A.coeff n| ≤ b * 2 ^ n

    lemma Dominated.mono {P : ℕ} {A : ℤ[X]} {b b' : ℕ} (h : Dominated P A b) (hb : b ≤ b') :
            Dominated P A b' := fun n hn ↦
        (h n hn).trans (mul_le_mul_of_nonneg_right (by exact_mod_cast hb) (by positivity))

    lemma Dominated.add {P : ℕ} {A B : ℤ[X]} {a b : ℕ} (hA : Dominated P A a)
            (hB : Dominated P B b) : Dominated P (A + B) (a + b) := by
        intro n hn
        rw [coeff_add]
        have h := abs_add_le (A.coeff n) (B.coeff n)
        have h1 := hA n hn
        have h2 := hB n hn
        push_cast
        linarith

    lemma Dominated.mul {P : ℕ} {A B : ℤ[X]} {a b : ℕ} (hA : Dominated P A a)
            (hB : Dominated P B b) : Dominated P (A * B) (P * a * b) := by
        intro n hn
        rw [coeff_mul]
        have h1 : ∀ x ∈ Finset.HasAntidiagonal.antidiagonal n,
                |A.coeff x.1 * B.coeff x.2| ≤ (a : ℤ) * b * 2 ^ n := by
            intro x hx
            have hx' := Finset.HasAntidiagonal.mem_antidiagonal.mp hx
            have ha := hA x.1 (by omega)
            have hb := hB x.2 (by omega)
            rw [abs_mul, ← hx', pow_add]
            calc |A.coeff x.1| * |B.coeff x.2|
                _ ≤ ((a : ℤ) * 2 ^ x.1) * ((b : ℤ) * 2 ^ x.2) :=
                    mul_le_mul ha hb (abs_nonneg _) (by positivity)
                _ = (a : ℤ) * b * (2 ^ x.1 * 2 ^ x.2) := by ring
        have h2 := (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_card_nsmul _ _ _ h1)
        rw [Finset.Nat.card_antidiagonal, nsmul_eq_mul] at h2
        refine h2.trans ?_
        have h3 : ((n + 1 : ℕ) : ℤ) ≤ (P : ℤ) := by exact_mod_cast hn
        have h4 : (0 : ℤ) ≤ (a : ℤ) * b * 2 ^ n := by positivity
        push_cast
        nlinarith

    lemma Dominated.one (P : ℕ) : Dominated P 1 1 := by
        intro n _
        rw [coeff_one]
        split_ifs with h
        next =>
            rw [h]
            simp
        · simp

    lemma Dominated.pow {P : ℕ} {A : ℤ[X]} {a : ℕ} (hA : Dominated P A a) (n : ℕ) :
            Dominated P (A ^ n) (P ^ n * a ^ n) := by
        induction n with
        | zero => simpa using Dominated.one P
        | succ n ih =>
            rw [pow_succ]
            exact (ih.mul hA).mono (le_of_eq (by ring))

    lemma Dominated.const (P : ℕ) (c : ℤ) : Dominated P (Polynomial.C c) c.natAbs := by
        intro n _
        rw [coeff_C]
        split_ifs with h
        next =>
            rw [h, Int.natCast_natAbs]
            simp
        · simp

    lemma Dominated.monomial (P e : ℕ) : Dominated P (X ^ e) 1 := by
        intro n _
        rw [coeff_X_pow]
        split_ifs with h
        next =>
            simp
            exact one_le_pow₀ (by norm_num)
        · simp

    lemma Dominated.monomial_mul {P : ℕ} {A : ℤ[X]} {a : ℕ} (hA : Dominated P A a) (e : ℕ) :
            Dominated P (X ^ e * A) a := by
        intro n hn
        rw [coeff_X_pow_mul']
        split_ifs with h
        next =>
            refine (hA (n - e) (by omega)).trans ?_
            exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num) (Nat.sub_le n e))
                (by positivity)
        · simp

    lemma Dominated.const_mul {P : ℕ} {A : ℤ[X]} {a : ℕ} (hA : Dominated P A a) (c : ℤ) :
            Dominated P (Polynomial.C c * A) (c.natAbs * a) := by
        intro n hn
        rw [coeff_C_mul, abs_mul]
        have h := hA n hn
        have hc : |c| = (c.natAbs : ℤ) := (Int.natCast_natAbs c).symm
        rw [hc]
        push_cast
        nlinarith [abs_nonneg (A.coeff n), Int.natCast_nonneg c.natAbs]



    /- #### [8.3.3]  Agreement to order n: F − A = O(q^n) at q = 0, kept by sums and products -/

    def Approx (F : ℂ → ℂ) (A : ℤ[X]) (n : ℕ) : Prop :=
        (fun q : ℂ ↦ F q - aeval q A) =O[𝓝 0] fun q : ℂ ↦ q ^ n

    lemma isBigO_one_aeval (A : ℤ[X]) :
            (fun q : ℂ ↦ aeval q A) =O[𝓝 0] fun _ : ℂ ↦ (1 : ℂ) :=
        (A.continuous_aeval.tendsto 0).isBigO_one ℂ

    lemma isBigO_one_pow (n : ℕ) : (fun q : ℂ ↦ q ^ n) =O[𝓝 0] fun _ : ℂ ↦ (1 : ℂ) :=
        ((continuous_pow n).tendsto 0).isBigO_one ℂ

    lemma Approx.isBigO_one {F : ℂ → ℂ} {A : ℤ[X]} {n : ℕ} (h : Approx F A n) :
            F =O[𝓝 0] fun _ : ℂ ↦ (1 : ℂ) := by
        have h1 := (h.trans (isBigO_one_pow n)).add (isBigO_one_aeval A)
        simpa using h1

    lemma Approx.add {F G : ℂ → ℂ} {A B : ℤ[X]} {n : ℕ} (hF : Approx F A n) (hG : Approx G B n) :
            Approx (fun q ↦ F q + G q) (A + B) n := by
        have h := IsBigO.add hF hG
        refine h.congr_left fun q ↦ ?_
        rw [map_add]
        ring

    lemma Approx.mul {F G : ℂ → ℂ} {A B : ℤ[X]} {n : ℕ} (hF : Approx F A n) (hG : Approx G B n) :
            Approx (fun q ↦ F q * G q) (A * B) n := by
        have h1 : (fun q : ℂ ↦ (F q - aeval q A) * G q) =O[𝓝 0] fun q : ℂ ↦ q ^ n :=
            (IsBigO.mul hF hG.isBigO_one).congr_right fun q ↦ mul_one _
        have h2 : (fun q : ℂ ↦ aeval q A * (G q - aeval q B)) =O[𝓝 0] fun q : ℂ ↦ q ^ n :=
            (IsBigO.mul (isBigO_one_aeval A) hG).congr_right fun q ↦ one_mul _
        refine (h1.add h2).congr_left fun q ↦ ?_
        rw [map_mul]
        ring

    lemma Approx.one (n : ℕ) : Approx (fun _ ↦ (1 : ℂ)) 1 n := by
        have e : ∀ q : ℂ, (1 : ℂ) - aeval q (1 : ℤ[X]) = 0 := fun q ↦ by
            rw [map_one, sub_self]
        exact (isBigO_zero (fun q : ℂ ↦ q ^ n) (𝓝 0)).congr_left fun q ↦ (e q).symm

    lemma Approx.const (c : ℤ) (n : ℕ) : Approx (fun _ ↦ (c : ℂ)) (Polynomial.C c) n := by
        have e : ∀ q : ℂ, (c : ℂ) - aeval q (Polynomial.C c : ℤ[X]) = 0 := fun q ↦ by
            rw [aeval_C, eq_intCast, sub_self]
        exact (isBigO_zero (fun q : ℂ ↦ q ^ n) (𝓝 0)).congr_left fun q ↦ (e q).symm

    lemma Approx.X (n : ℕ) : Approx (fun q ↦ q) Polynomial.X n := by
        have e : ∀ q : ℂ, q - aeval q (Polynomial.X : ℤ[X]) = 0 := fun q ↦ by
            rw [aeval_X, sub_self]
        exact (isBigO_zero (fun q : ℂ ↦ q ^ n) (𝓝 0)).congr_left fun q ↦ (e q).symm

    lemma Approx.self (A : ℤ[X]) (n : ℕ) : Approx (fun q ↦ aeval q A) A n :=
        (isBigO_zero (fun q : ℂ ↦ q ^ n) (𝓝 0)).congr_left fun _ ↦ (sub_self _).symm

    lemma Approx.pow {F : ℂ → ℂ} {A : ℤ[X]} {n : ℕ} (hF : Approx F A n) (m : ℕ) :
            Approx (fun q ↦ F q ^ m) (A ^ m) n := by
        induction m with
        | zero => simpa only [pow_zero] using Approx.one n
        | succ m ih =>
            simp only [pow_succ]
            exact ih.mul hF

    lemma Approx.mono {F : ℂ → ℂ} {A : ℤ[X]} {m n : ℕ} (hF : Approx F A n) (hmn : m ≤ n) :
            Approx F A m := by
        refine hF.trans (IsBigO.of_bound 1 ?_)
        filter_upwards [Metric.ball_mem_nhds (0 : ℂ) one_pos] with q hq
        have hq' : ‖q‖ ≤ 1 := by
            have h := Metric.mem_ball.mp hq
            rw [dist_zero_right] at h
            exact h.le
        rw [one_mul, norm_pow, norm_pow]
        exact pow_le_pow_of_le_one (norm_nonneg q) hq' hmn

    lemma Approx.isBigO_of_dvd {F : ℂ → ℂ} {A : ℤ[X]} {n : ℕ} (hF : Approx F A n)
            (hA : Polynomial.X ^ n ∣ A) : F =O[𝓝 0] fun q : ℂ ↦ q ^ n := by
        obtain ⟨Q, hQ⟩ := hA
        have e : ∀ q : ℂ, aeval q A = q ^ n * aeval q Q := fun q ↦ by
            rw [hQ, map_mul, map_pow, aeval_X]
        have h1 : (fun q : ℂ ↦ q ^ n * aeval q Q) =O[𝓝 0] fun q : ℂ ↦ q ^ n :=
            ((isBigO_refl (fun q : ℂ ↦ q ^ n) (𝓝 0)).mul (isBigO_one_aeval Q)).congr_right
                fun q ↦ mul_one _
        have h2 : (fun q : ℂ ↦ (F q - aeval q A) + q ^ n * aeval q Q) =O[𝓝 0]
                fun q : ℂ ↦ q ^ n :=
            IsBigO.add hF h1
        refine h2.congr_left fun q ↦ ?_
        rw [e q]
        ring



    /- #### [8.3.4]  Tail of the Euler product: |∏_{m>M} (1 − y^m) − 1| ≤ 2|y|^(M+1), |y| ≤ 1/4 -/

    lemma norm_tail_sub_one_le {y : ℂ} (hy : ‖y‖ ≤ 1 / 4) (M : ℕ) :
            ‖∏' n : ℕ, (1 - y ^ (n + M + 1)) - 1‖ ≤ 2 * ‖y‖ ^ (M + 1) := by
        have hr0 : 0 ≤ ‖y‖ := norm_nonneg y
        have hr1 : ‖y‖ < 1 := by linarith
        have hsum : HasSum (fun n : ℕ ↦ ‖-y ^ (n + M + 1)‖) (‖y‖ ^ (M + 1) * (1 - ‖y‖)⁻¹) := by
            have h := (hasSum_geometric_of_lt_one hr0 hr1).mul_left (‖y‖ ^ (M + 1))
            refine h.congr_fun fun n ↦ ?_
            rw [norm_neg, norm_pow]
            ring
        have hmul : Multipliable fun n : ℕ ↦ 1 + -y ^ (n + M + 1) :=
            multipliable_one_add_of_summable hsum.summable
        have hs1 : ‖y‖ ^ (M + 1) * (1 - ‖y‖)⁻¹ ≤ 4 / 3 * ‖y‖ ^ (M + 1) := by
            have h1 : (1 - ‖y‖)⁻¹ ≤ 4 / 3 := by
                rw [inv_le_comm₀ (by linarith) (by norm_num)]
                linarith
            have h2 : 0 ≤ ‖y‖ ^ (M + 1) := by positivity
            nlinarith
        have hp : ‖y‖ ^ (M + 1) ≤ 1 / 4 :=
            (pow_le_of_le_one hr0 hr1.le (Nat.succ_ne_zero M)).trans hy
        have hs0 : 0 ≤ ‖y‖ ^ (M + 1) * (1 - ‖y‖)⁻¹ :=
            mul_nonneg (by positivity) (inv_nonneg.mpr (by linarith))
        have hpart : ∀ N : ℕ, ‖∏ n ∈ Finset.range N, (1 + -y ^ (n + M + 1)) - 1‖
                ≤ rexp (‖y‖ ^ (M + 1) * (1 - ‖y‖)⁻¹) - 1 := by
            intro N
            refine (Finset.norm_prod_one_add_sub_one_le _ _).trans ?_
            have h := hsum.summable.sum_le_tsum (Finset.range N) (fun n _ ↦ norm_nonneg _)
            rw [hsum.tsum_eq] at h
            linarith [Real.exp_le_exp.mpr h]
        have hlim : Tendsto (fun N : ℕ ↦ ‖∏ n ∈ Finset.range N, (1 + -y ^ (n + M + 1)) - 1‖) atTop
                (𝓝 ‖∏' n : ℕ, (1 + -y ^ (n + M + 1)) - 1‖) :=
            ((hmul.hasProd.tendsto_prod_nat).sub_const 1).norm
        have h1 := le_of_tendsto' hlim hpart
        have h2 := Real.exp_bound_div_one_sub_of_interval hs0 (by linarith)
        have h3 : 1 / (1 - ‖y‖ ^ (M + 1) * (1 - ‖y‖)⁻¹) - 1 ≤ 2 * ‖y‖ ^ (M + 1) := by
            have hd : 0 < 1 - ‖y‖ ^ (M + 1) * (1 - ‖y‖)⁻¹ := by linarith
            rw [sub_le_iff_le_add, div_le_iff₀ hd]
            have hq : 0 ≤ ‖y‖ ^ (M + 1) := by positivity
            nlinarith
        simp only [← sub_eq_add_neg] at h1
        linarith

    lemma norm_eulerFunctionTprod_sub_le {y : ℂ} (hy : ‖y‖ ≤ 1 / 4) (M : ℕ) :
            ‖eulerFunctionTprod y - ∏ m ∈ Finset.range M, (1 - y ^ (m + 1))‖
                ≤ 2 ^ (M + 1) * ‖y‖ ^ (M + 1) := by
        have hr1 : ‖y‖ < 1 := by linarith
        have hmul : Multipliable fun n : ℕ ↦ 1 - y ^ (n + M + 1) := by
            have h := (multipliable_one_sub_pow hr1)
            have hs : Summable fun n : ℕ ↦ ‖-y ^ (n + M + 1)‖ := by
                have h := (summable_geometric_of_lt_one (norm_nonneg y) hr1).mul_left
                    (‖y‖ ^ (M + 1))
                refine h.congr fun n ↦ ?_
                rw [norm_neg, norm_pow]
                ring
            simpa [sub_eq_add_neg] using multipliable_one_add_of_summable hs
        have hsplit : eulerFunctionTprod y = (∏ m ∈ Finset.range M, (1 - y ^ (m + 1)))
                * ∏' n : ℕ, (1 - y ^ (n + M + 1)) :=
            (Multipliable.prod_mul_tprod_nat_mul' (f := fun n : ℕ ↦ 1 - y ^ (n + 1)) (k := M)
                hmul).symm
        have hP : ‖∏ m ∈ Finset.range M, (1 - y ^ (m + 1))‖ ≤ 2 ^ M := by
            rw [norm_prod]
            have h : ∀ m ∈ Finset.range M, ‖1 - y ^ (m + 1)‖ ≤ 2 := by
                intro m _
                have h1 := norm_sub_le (1 : ℂ) (y ^ (m + 1))
                rw [norm_one, norm_pow] at h1
                have h2 : ‖y‖ ^ (m + 1) ≤ 1 := pow_le_one₀ (norm_nonneg y) hr1.le
                linarith
            have h2 := Finset.prod_le_prod₀ (fun m _ ↦ norm_nonneg (1 - y ^ (m + 1))) h
            simpa using h2
        have ht := norm_tail_sub_one_le hy M
        rw [hsplit, show (∏ m ∈ Finset.range M, (1 - y ^ (m + 1))) * ∏' n : ℕ, (1 - y ^ (n + M + 1))
            - ∏ m ∈ Finset.range M, (1 - y ^ (m + 1))
                = (∏ m ∈ Finset.range M, (1 - y ^ (m + 1)))
                    * (∏' n : ℕ, (1 - y ^ (n + M + 1)) - 1) by ring, norm_mul]
        calc ‖∏ m ∈ Finset.range M, (1 - y ^ (m + 1))‖ * ‖∏' n : ℕ, (1 - y ^ (n + M + 1)) - 1‖
            _ ≤ 2 ^ M * (2 * ‖y‖ ^ (M + 1)) :=
                mul_le_mul hP ht (norm_nonneg _) (by positivity)
            _ = 2 ^ (M + 1) * ‖y‖ ^ (M + 1) := by ring



    /- #### [8.3.5]  Truncation: ∏ (1 − q^(km)) agrees with its first M factors to order k(M+1) -/

    noncomputable def eulerFunctionPartialProd (k M : ℕ) : ℤ[X] :=
        ∏ m ∈ Finset.range M, (1 - Polynomial.X ^ (k * (m + 1)))

    lemma approx_eulerFunctionTprod {k : ℕ} (hk : 0 < k) (M : ℕ) :
            Approx (fun q ↦ eulerFunctionTprod (q ^ k)) (eulerFunctionPartialProd k M) (k * (M + 1)) := by
        refine IsBigO.of_bound (2 ^ (M + 1)) ?_
        filter_upwards [Metric.ball_mem_nhds (0 : ℂ) (show (0 : ℝ) < 1 / 4 by norm_num)] with q hq
        have hq' : ‖q‖ < 1 / 4 := by
            have h := Metric.mem_ball.mp hq
            rwa [dist_zero_right] at h
        have hy : ‖q ^ k‖ ≤ 1 / 4 := by
            rw [norm_pow]
            exact (pow_le_of_le_one (norm_nonneg q) (by linarith) hk.ne').trans hq'.le
        have h := norm_eulerFunctionTprod_sub_le hy M
        have e : aeval q (eulerFunctionPartialProd k M) = ∏ m ∈ Finset.range M, (1 - (q ^ k) ^ (m + 1)) := by
            simp only [eulerFunctionPartialProd, map_prod, map_sub, map_one, map_pow, aeval_X, pow_mul]
        rw [e, norm_pow, pow_mul, ← norm_pow]
        exact h



    /- #### [8.3.6]  Coefficient bounds: ∏_{m≤M} (1 − X^(km)) has coefficients |a_n| ≤ 3 · 2^n -/

    lemma coeff_eulerFunctionPartialProd_bound {k : ℕ} (hk : 0 < k) (M : ℕ) (hM : 1 ≤ M) (n : ℕ) :
            |(eulerFunctionPartialProd k M).coeff n| * 2 ^ M ≤ 3 * (2 ^ M - 1) * 2 ^ n := by
        induction M, hM using Nat.le_induction generalizing n with
        | base =>
            have e : eulerFunctionPartialProd k 1 = 1 - Polynomial.X ^ k := by
                simp [eulerFunctionPartialProd]
            rw [e, coeff_sub, coeff_one, coeff_X_pow]
            have h2 : n ≠ 0 → (2 : ℤ) ≤ 2 ^ n := fun h0 ↦ by
                calc (2 : ℤ) = 2 ^ 1 := by norm_num
                    _ ≤ 2 ^ n := pow_le_pow_right₀ (by norm_num) (Nat.pos_of_ne_zero h0)
            split_ifs with h0 h1 h1
            · omega
            next =>
                rw [h0]
                norm_num
            next =>
                have := h2 h0
                norm_num
                linarith
            · norm_num
        | succ M hM ih =>
            have e : eulerFunctionPartialProd k (M + 1)
                    = eulerFunctionPartialProd k M - eulerFunctionPartialProd k M * Polynomial.X ^ (k * (M + 1)) := by
                rw [eulerFunctionPartialProd, Finset.prod_range_succ, ← eulerFunctionPartialProd]
                ring
            have hp : (2 : ℤ) ≤ 2 ^ M := by
                calc (2 : ℤ) = 2 ^ 1 := by norm_num
                    _ ≤ 2 ^ M := pow_le_pow_right₀ (by norm_num) hM
            have he : (0 : ℤ) < 2 ^ n := by positivity
            rw [e, coeff_sub, coeff_mul_X_pow']
            split_ifs with hs
            next =>
                have h1 := ih n
                have h2 := ih (n - k * (M + 1))
                have h3 := abs_sub ((eulerFunctionPartialProd k M).coeff n)
                    ((eulerFunctionPartialProd k M).coeff (n - k * (M + 1)))
                have h4 : (2 : ℤ) ^ n = 2 ^ (n - k * (M + 1)) * 2 ^ (k * (M + 1)) := by
                    rw [← pow_add, Nat.sub_add_cancel hs]
                have h5 : (2 : ℤ) * 2 ^ M ≤ 2 ^ (k * (M + 1)) := by
                    rw [← pow_succ']
                    exact pow_le_pow_right₀ (by norm_num) (Nat.le_mul_of_pos_left _ hk)
                have h6 : (0 : ℤ) < 2 ^ (n - k * (M + 1)) := by positivity
                have h7 := mul_le_mul_of_nonneg_left h5 h6.le
                rw [pow_succ]
                nlinarith
            next =>
                have h1 := ih n
                rw [sub_zero, pow_succ]
                nlinarith

    lemma dominated_eulerFunctionPartialProd (P : ℕ) {k : ℕ} (hk : 0 < k) (M : ℕ) :
            Dominated P (eulerFunctionPartialProd k M) 3 := by
        rcases Nat.eq_zero_or_pos M with h0 | h0
        next =>
            rw [h0]
            have e : eulerFunctionPartialProd k 0 = 1 := by
                simp [eulerFunctionPartialProd]
            rw [e]
            exact (Dominated.one P).mono (by norm_num)
        next =>
            intro n _
            have h := coeff_eulerFunctionPartialProd_bound hk M h0 n
            have hp : (0 : ℤ) < 2 ^ M := by positivity
            have he : (0 : ℤ) < 2 ^ n := by positivity
            have h1 : |(eulerFunctionPartialProd k M).coeff n| * 2 ^ M ≤ (3 * 2 ^ n) * 2 ^ M := by
                nlinarith
            exact_mod_cast le_of_mul_le_mul_right h1 hp



    /- #### [8.3.7]  Expressions: in q and Euler products, with three kinds of values -/

    inductive QExpr where
        | euler (k M : ℕ) : QExpr
        | const (c : ℤ) : QExpr
        | add (a b : QExpr) : QExpr
        | mul (a b : QExpr) : QExpr
        | pow (a : QExpr) (n : ℕ) : QExpr
        | shift (n : ℕ) (a : QExpr) : QExpr
        | scale (c : ℤ) (a : QExpr) : QExpr
        | dpoly (j : ℕ) (l : List ℤ) : QExpr

    noncomputable def polyFrom (j : ℕ) : ℕ → List ℤ → ℤ[X]
        | _, [] => 0
        | s, c :: l => Polynomial.C ((s : ℤ) ^ j * c) * Polynomial.X ^ s + polyFrom j (s + 1) l

    def natFrom (modulus x j : ℕ) : ℕ → List ℤ → ℕ
        | _, [] => 0
        | s, c :: l => ((((s : ℤ) ^ j * c) % (modulus : ℤ)).toNat * (x ^ s % modulus)
            + natFrom modulus x j (s + 1) l) % modulus

    def boundFrom (j : ℕ) : ℕ → List ℤ → ℕ
        | _, [] => 0
        | s, c :: l => ((s : ℤ) ^ j * c).natAbs + boundFrom j (s + 1) l

    noncomputable def QExpr.toFun : QExpr → ℂ → ℂ
        | .euler k _ => fun q ↦ eulerFunctionTprod (q ^ k)
        | .const c => fun _ ↦ (c : ℂ)
        | .add a b => fun q ↦ a.toFun q + b.toFun q
        | .mul a b => fun q ↦ a.toFun q * b.toFun q
        | .pow a n => fun q ↦ a.toFun q ^ n
        | .shift n a => fun q ↦ q ^ n * a.toFun q
        | .scale c a => fun q ↦ (c : ℂ) * a.toFun q
        | .dpoly j l => fun q ↦ aeval q (polyFrom j 0 l)

    noncomputable def QExpr.toPoly : QExpr → ℤ[X]
        | .euler k M => eulerFunctionPartialProd k M
        | .const c => Polynomial.C c
        | .add a b => a.toPoly + b.toPoly
        | .mul a b => a.toPoly * b.toPoly
        | .pow a n => a.toPoly ^ n
        | .shift n a => Polynomial.X ^ n * a.toPoly
        | .scale c a => Polynomial.C c * a.toPoly
        | .dpoly j l => polyFrom j 0 l

    def eulerNat (modulus y : ℕ) : ℕ → ℕ
        | 0 => 1 % modulus
        | m + 1 => (eulerNat modulus y m
            + (modulus - (eulerNat modulus y m * (y ^ (m + 1) % modulus)) % modulus)) % modulus

    def QExpr.toNat (modulus x : ℕ) : QExpr → ℕ
        | .euler k M => eulerNat modulus (x ^ k % modulus) M
        | .const c => (c % (modulus : ℤ)).toNat
        | .add a b => (a.toNat modulus x + b.toNat modulus x) % modulus
        | .mul a b => (a.toNat modulus x * b.toNat modulus x) % modulus
        | .pow a n => (a.toNat modulus x ^ n) % modulus
        | .shift n a => (x ^ n % modulus * a.toNat modulus x) % modulus
        | .scale c a => ((c % (modulus : ℤ)).toNat * a.toNat modulus x) % modulus
        | .dpoly j l => natFrom modulus x j 0 l

    def QExpr.bound (P : ℕ) : QExpr → ℕ
        | .euler _ _ => 3
        | .const c => c.natAbs
        | .add a b => a.bound P + b.bound P
        | .mul a b => P * a.bound P * b.bound P
        | .pow a n => P ^ n * a.bound P ^ n
        | .shift _ a => a.bound P
        | .scale c a => c.natAbs * a.bound P
        | .dpoly j l => boundFrom j 0 l

    def QExpr.valid (P : ℕ) : QExpr → Bool
        | .euler k M => decide (0 < k) && decide (P ≤ k * (M + 1))
        | .const _ => true
        | .add a b => a.valid P && b.valid P
        | .mul a b => a.valid P && b.valid P
        | .pow a _ => a.valid P
        | .shift _ a => a.valid P
        | .scale _ a => a.valid P
        | .dpoly _ _ => true



    /- #### [8.3.8]  Soundness: the polynomial approximates the function and gives the residue -/

    lemma QExpr.approx {P : ℕ} : ∀ e : QExpr, e.valid P = true → Approx e.toFun e.toPoly P
        | .euler k M, h => by
            simp only [QExpr.valid, Bool.and_eq_true, decide_eq_true_eq] at h
            exact (approx_eulerFunctionTprod h.1 M).mono h.2
        | .const c, _ => Approx.const c P
        | .add a b, h => by
            simp only [QExpr.valid, Bool.and_eq_true] at h
            exact (QExpr.approx a h.1).add (QExpr.approx b h.2)
        | .mul a b, h => by
            simp only [QExpr.valid, Bool.and_eq_true] at h
            exact (QExpr.approx a h.1).mul (QExpr.approx b h.2)
        | .pow a n, h => by
            simp only [QExpr.valid] at h
            exact (QExpr.approx a h).pow n
        | .shift n a, h => by
            simp only [QExpr.valid] at h
            exact ((Approx.X P).pow n).mul (QExpr.approx a h)
        | .scale c a, h => by
            simp only [QExpr.valid] at h
            exact (Approx.const c P).mul (QExpr.approx a h)
        | .dpoly j l, _ => Approx.self (polyFrom j 0 l) P

    lemma dominated_polyFrom (P j : ℕ) :
            ∀ (l : List ℤ) (s : ℕ), Dominated P (polyFrom j s l) (boundFrom j s l)
        | [], _ => fun n _ ↦ by simp [polyFrom, boundFrom]
        | c :: l, s =>
            ((((Dominated.monomial P s).const_mul ((s : ℤ) ^ j * c)).mono
                (le_of_eq (mul_one _))).add (dominated_polyFrom P j l (s + 1)))

    lemma QExpr.dominated {P : ℕ} :
            ∀ e : QExpr, e.valid P = true → Dominated P e.toPoly (e.bound P)
        | .euler k M, h => by
            simp only [QExpr.valid, Bool.and_eq_true, decide_eq_true_eq] at h
            exact dominated_eulerFunctionPartialProd P h.1 M
        | .const c, _ => Dominated.const P c
        | .add a b, h => by
            simp only [QExpr.valid, Bool.and_eq_true] at h
            exact (QExpr.dominated a h.1).add (QExpr.dominated b h.2)
        | .mul a b, h => by
            simp only [QExpr.valid, Bool.and_eq_true] at h
            exact (QExpr.dominated a h.1).mul (QExpr.dominated b h.2)
        | .pow a n, h => by
            simp only [QExpr.valid] at h
            exact (QExpr.dominated a h).pow n
        | .shift n a, h => by
            simp only [QExpr.valid] at h
            exact (QExpr.dominated a h).monomial_mul n
        | .scale c a, h => by
            simp only [QExpr.valid] at h
            exact (QExpr.dominated a h).const_mul c
        | .dpoly j l, _ => dominated_polyFrom P j l 0

    lemma eulerNat_modEq {modulus : ℕ} (hm : 0 < modulus) (y : ℕ) (z : ℤ)
            (hy : (y : ℤ) ≡ z [ZMOD modulus]) (M : ℕ) :
            (eulerNat modulus y M : ℤ)
                ≡ ∏ m ∈ Finset.range M, (1 - z ^ (m + 1)) [ZMOD modulus] := by
        induction M with
        | zero =>
            simp only [eulerNat, Finset.range_zero, Finset.prod_empty]
            push_cast
            exact Int.mod_modEq 1 modulus
        | succ M ih =>
            rw [Finset.prod_range_succ, eulerNat]
            have hlt : (eulerNat modulus y M * (y ^ (M + 1) % modulus)) % modulus ≤ modulus :=
                (Nat.mod_lt _ hm).le
            push_cast [Nat.cast_sub hlt]
            refine (Int.mod_modEq _ _).trans ?_
            have h1 : ((eulerNat modulus y M : ℤ) * ((y : ℤ) ^ (M + 1) % modulus)) % modulus
                    ≡ (∏ m ∈ Finset.range M, (1 - z ^ (m + 1))) * z ^ (M + 1) [ZMOD modulus] :=
                (Int.mod_modEq _ _).trans (ih.mul ((Int.mod_modEq _ _).trans (hy.pow _)))
            have h2 : (modulus : ℤ) ≡ 0 [ZMOD modulus] := Int.emod_self
            have h3 := ih.add (h2.sub h1)
            rw [show (∏ m ∈ Finset.range M, (1 - z ^ (m + 1))) * (1 - z ^ (M + 1))
                = (∏ m ∈ Finset.range M, (1 - z ^ (m + 1)))
                    + (0 - (∏ m ∈ Finset.range M, (1 - z ^ (m + 1))) * z ^ (M + 1)) by ring]
            exact h3

    lemma natFrom_modEq {modulus : ℕ} (hm : 0 < modulus) (x j : ℕ) :
            ∀ (l : List ℤ) (s : ℕ),
                (natFrom modulus x j s l : ℤ) ≡ (polyFrom j s l).eval (x : ℤ) [ZMOD modulus]
        | [], _ => by simp [natFrom, polyFrom, Int.ModEq]
        | c :: l, s => by
            simp only [natFrom, polyFrom, eval_add, eval_mul, eval_C, eval_pow, eval_X]
            push_cast
            rw [Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast hm.ne'))]
            exact (Int.mod_modEq _ _).trans
                (((Int.mod_modEq _ _).mul (Int.mod_modEq _ _)).add (natFrom_modEq hm x j l (s + 1)))

    lemma QExpr.toNat_modEq {modulus : ℕ} (hm : 0 < modulus) (x : ℕ) :
            ∀ e : QExpr, (e.toNat modulus x : ℤ) ≡ e.toPoly.eval (x : ℤ) [ZMOD modulus]
        | .euler k M => by
            have hy : ((x ^ k % modulus : ℕ) : ℤ) ≡ (x : ℤ) ^ k [ZMOD modulus] := by
                push_cast
                exact Int.mod_modEq _ _
            have h := eulerNat_modEq hm (x ^ k % modulus) ((x : ℤ) ^ k) hy M
            simp only [QExpr.toNat, QExpr.toPoly, eulerFunctionPartialProd, eval_prod, eval_sub, eval_one,
                eval_pow, eval_X, pow_mul]
            exact h
        | .const c => by
            simp only [QExpr.toNat, QExpr.toPoly, eval_C]
            rw [Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast hm.ne'))]
            exact Int.mod_modEq _ _
        | .add a b => by
            simp only [QExpr.toNat, QExpr.toPoly, eval_add]
            push_cast
            exact (Int.mod_modEq _ _).trans
                ((QExpr.toNat_modEq hm x a).add (QExpr.toNat_modEq hm x b))
        | .mul a b => by
            simp only [QExpr.toNat, QExpr.toPoly, eval_mul]
            push_cast
            exact (Int.mod_modEq _ _).trans
                ((QExpr.toNat_modEq hm x a).mul (QExpr.toNat_modEq hm x b))
        | .pow a n => by
            simp only [QExpr.toNat, QExpr.toPoly, eval_pow]
            push_cast
            exact (Int.mod_modEq _ _).trans ((QExpr.toNat_modEq hm x a).pow n)
        | .shift n a => by
            simp only [QExpr.toNat, QExpr.toPoly, eval_mul, eval_pow, eval_X]
            push_cast
            exact (Int.mod_modEq _ _).trans
                ((Int.mod_modEq _ _).mul (QExpr.toNat_modEq hm x a))
        | .scale c a => by
            simp only [QExpr.toNat, QExpr.toPoly, eval_mul, eval_C]
            push_cast
            rw [Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast hm.ne'))]
            exact (Int.mod_modEq _ _).trans
                ((Int.mod_modEq _ _).mul (QExpr.toNat_modEq hm x a))
        | .dpoly j l => natFrom_modEq hm x j l 0



    /- #### [8.3.9]  Criterion: residue 0 at 2^K mod 2^(KP) and bound · 2^P ≤ 2^K give O(q^P) -/

    lemma QExpr.dvd_of_check {e : QExpr} {K P : ℕ} (hv : e.valid P = true)
            (hK : e.bound P * 2 ^ P ≤ 2 ^ K) (hz : e.toNat (2 ^ (K * P)) (2 ^ K) = 0) :
            Polynomial.X ^ P ∣ e.toPoly := by
        refine X_pow_dvd_of_eval_dvd (K := K) ?_ ?_
        next =>
            intro n hn
            have h1 := QExpr.dominated e hv n hn
            have h2 : (2 : ℤ) ^ P = 2 ^ n * 2 ^ (P - n) := by
                rw [← pow_add, Nat.add_sub_cancel' hn.le]
            have h3 : (2 : ℤ) ≤ 2 ^ (P - n) := by
                calc (2 : ℤ) = 2 ^ 1 := by norm_num
                    _ ≤ 2 ^ (P - n) := pow_le_pow_right₀ (by norm_num) (by omega)
            have h4 : ((e.bound P : ℕ) : ℤ) * 2 ^ P ≤ 2 ^ K := by exact_mod_cast hK
            have h5 : (0 : ℤ) ≤ (e.bound P : ℤ) * 2 ^ n := by positivity
            have h6 : (0 : ℤ) < 2 ^ K := by positivity
            rw [h2] at h4
            nlinarith
        next =>
            have h := QExpr.toNat_modEq (modulus := 2 ^ (K * P)) (by positivity) (2 ^ K) e
            rw [hz] at h
            have h1 := (Int.modEq_zero_iff_dvd.mp h.symm)
            push_cast at h1
            exact h1

    lemma QExpr.isBigO_of_check {e : QExpr} {K P : ℕ} (hv : e.valid P = true)
            (hK : e.bound P * 2 ^ P ≤ 2 ^ K) (hz : e.toNat (2 ^ (K * P)) (2 ^ K) = 0) :
            e.toFun =O[𝓝 0] fun q : ℂ ↦ q ^ P :=
        (QExpr.approx e hv).isBigO_of_dvd (QExpr.dvd_of_check hv hK hz)
    end SeriesCheck



/- ### [8.4]  Proposition 4.7, the q-coefficients: Ψ7(H(τ), H(7τ)) = O(q^841) at ∞ -/

namespace DegreeSevenSeries
    open Polynomial Asymptotics SeriesCheck CuspGrowth



    /- #### [8.4.1]  Expression: Ψ7(H(q), H(q^7)) cleared of denominators -/

    def eulerFactor (P k : ℕ) : QExpr := .euler k (P / k)

    def numerator (P s : ℕ) : QExpr :=
        .mul (.mul (eulerFactor P s) (eulerFactor P (2 * s)))
            (.mul (eulerFactor P (15 * s)) (eulerFactor P (30 * s)))

    def denominator (P s : ℕ) : QExpr :=
        .mul (.mul (eulerFactor P (3 * s)) (eulerFactor P (5 * s)))
            (.mul (eulerFactor P (6 * s)) (eulerFactor P (10 * s)))

    def traceNumerator (P s : ℕ) : QExpr :=
        .add (.shift (2 * s) (.pow (numerator P s) 2)) (.pow (denominator P s) 2)

    def traceDenominator (P s : ℕ) : QExpr := .mul (numerator P s) (denominator P s)

    def sumExpr : List QExpr → QExpr
        | [] => .const 0
        | a :: l => .add a (sumExpr l)

    def clearedTerm (P : ℕ) (μ : ℤ × ℕ × ℕ) : QExpr :=
        .scale μ.1 (.shift (56 - μ.2.1 - 7 * μ.2.2)
            (.mul (.mul (.pow (traceNumerator P 1) μ.2.1) (.pow (traceDenominator P 1) (8 - μ.2.1)))
                (.mul (.pow (traceNumerator P 7) μ.2.2) (.pow (traceDenominator P 7) (8 - μ.2.2)))))

    def clearedEquation (P : ℕ) : QExpr :=
        sumExpr (degreeSevenCoefficients.map (clearedTerm P))



    /- #### [8.4.2]  Certificate: value 0 at q = 2^2560 modulo 2^(2560 · 897), hence O(q^897) -/

    set_option maxRecDepth 100000 in
    lemma clearedEquation_check :
            (clearedEquation 897).toNat (2 ^ (2560 * 897)) (2 ^ 2560) = 0 := by
        decide +kernel

    lemma clearedEquation_valid : (clearedEquation 897).valid 897 = true := by
        decide +kernel

    lemma clearedEquation_bound : (clearedEquation 897).bound 897 * 2 ^ 897 ≤ 2 ^ 2560 := by
        decide +kernel

    lemma clearedEquation_isBigO :
            (clearedEquation 897).toFun =O[𝓝 0] fun q : ℂ ↦ q ^ 897 :=
        QExpr.isBigO_of_check clearedEquation_valid clearedEquation_bound clearedEquation_check



    /- #### [8.4.3]  Value: Ψ7(S/(qT), S₇/(q^7 T₇)) q^56 T^8 T₇^8 is the value of the expression -/

    lemma toFun_sumExpr (l : List QExpr) (q : ℂ) :
            (sumExpr l).toFun q = (l.map fun e ↦ e.toFun q).sum := by
        induction l with
        | nil => simp [sumExpr, QExpr.toFun]
        | cons a l ih => simp [sumExpr, QExpr.toFun, ih]

    lemma cleared_term_identity {S T S' T' q : ℂ} (hq : q ≠ 0) (hT : T ≠ 0) (hT' : T' ≠ 0)
            (c : ℂ) {i j : ℕ} (hi : i ≤ 8) (hj : j ≤ 8) (hij : i + 7 * j ≤ 56) :
            c * (S / (q * T)) ^ i * (S' / (q ^ 7 * T')) ^ j * (q ^ 56 * T ^ 8 * T' ^ 8)
                = c * (q ^ (56 - i - 7 * j)
                    * ((S ^ i * T ^ (8 - i)) * (S' ^ j * T' ^ (8 - j)))) := by
        have hq56 : q ^ 56 = q ^ (56 - i - 7 * j) * q ^ i * (q ^ 7) ^ j := by
            rw [← pow_mul, ← pow_add, ← pow_add]
            congr 1
            omega
        have hT8 : T ^ 8 = T ^ (8 - i) * T ^ i := by
            rw [← pow_add]
            congr 1
            omega
        have hT8' : T' ^ 8 = T' ^ (8 - j) * T' ^ j := by
            rw [← pow_add]
            congr 1
            omega
        rw [hq56, hT8, hT8', div_pow, div_pow, mul_pow, mul_pow]
        field_simp

    lemma cleared_sum_identity {S T S' T' q : ℂ} (hq : q ≠ 0) (hT : T ≠ 0) (hT' : T' ≠ 0)
            (l : List (ℤ × ℕ × ℕ))
            (hl : ∀ μ ∈ l, μ.2.1 ≤ 8 ∧ μ.2.2 ≤ 8 ∧ μ.2.1 + 7 * μ.2.2 ≤ 56) :
            (l.map fun μ ↦ (μ.1 : ℂ) * (S / (q * T)) ^ μ.2.1 * (S' / (q ^ 7 * T')) ^ μ.2.2).sum
                    * (q ^ 56 * T ^ 8 * T' ^ 8)
                = (l.map fun μ ↦ (μ.1 : ℂ) * (q ^ (56 - μ.2.1 - 7 * μ.2.2)
                    * ((S ^ μ.2.1 * T ^ (8 - μ.2.1)) * (S' ^ μ.2.2 * T' ^ (8 - μ.2.2))))).sum := by
        induction l with
        | nil => simp
        | cons μ l ih =>
            have h1 := hl μ (List.mem_cons_self)
            rw [List.map_cons, List.sum_cons, List.map_cons, List.sum_cons, add_mul,
                ih fun ν hν ↦ hl ν (List.mem_cons_of_mem _ hν),
                cleared_term_identity hq hT hT' _ h1.1 h1.2.1 h1.2.2]

    lemma degreeSevenCoefficients_degrees :
            ∀ μ ∈ degreeSevenCoefficients, μ.2.1 ≤ 8 ∧ μ.2.2 ≤ 8 ∧ μ.2.1 + 7 * μ.2.2 ≤ 56 := by
        decide

    lemma toFun_clearedEquation (P : ℕ) (q : ℂ) :
            (clearedEquation P).toFun q
                = (degreeSevenCoefficients.map fun μ ↦ (μ.1 : ℂ) * (q ^ (56 - μ.2.1 - 7 * μ.2.2)
                    * (((traceNumerator P 1).toFun q ^ μ.2.1
                            * (traceDenominator P 1).toFun q ^ (8 - μ.2.1))
                        * ((traceNumerator P 7).toFun q ^ μ.2.2
                            * (traceDenominator P 7).toFun q ^ (8 - μ.2.2))))).sum := by
        rw [clearedEquation, toFun_sumExpr, List.map_map]
        rfl



    /- #### [8.4.4]  Trace H in q: H(sτ) = S/(q^s T), S = q^(2s) N² + D², T = N D at q^s -/

    lemma eulerFunctionTprod_exp_pow_ne_zero {k : ℕ} (hk : 0 < k) {τ : ℂ} (hτ : 0 < τ.im) :
            eulerFunctionTprod (cexp (2 * π * I * τ) ^ k) ≠ 0 := by
        have h := eta_natCast_mul k τ
        have h0 := EtaMultiplier.eta_natCast_mul_ne_zero hk hτ
        rw [h] at h0
        exact right_ne_zero_of_mul h0

    lemma levelThirtyEtaQuotientAddInv_natCast_mul (P : ℕ) {s : ℕ} (hs : 0 < s) {τ : ℂ} (hτ : 0 < τ.im) :
            levelThirtyEtaQuotientAddInv (s * τ)
                    = (traceNumerator P s).toFun (cexp (2 * π * I * τ))
                        / (cexp (2 * π * I * τ) ^ s
                            * (traceDenominator P s).toFun (cexp (2 * π * I * τ)))
                ∧ (traceDenominator P s).toFun (cexp (2 * π * I * τ)) ≠ 0 := by
        have hq : cexp (2 * π * I * τ) ^ s ≠ 0 := pow_ne_zero _ (exp_ne_zero _)
        have e1 := eulerFunctionTprod_exp_pow_ne_zero hs hτ
        have e2 := eulerFunctionTprod_exp_pow_ne_zero (k := 2 * s) (by positivity) hτ
        have e3 := eulerFunctionTprod_exp_pow_ne_zero (k := 3 * s) (by positivity) hτ
        have e5 := eulerFunctionTprod_exp_pow_ne_zero (k := 5 * s) (by positivity) hτ
        have e6 := eulerFunctionTprod_exp_pow_ne_zero (k := 6 * s) (by positivity) hτ
        have e10 := eulerFunctionTprod_exp_pow_ne_zero (k := 10 * s) (by positivity) hτ
        have e15 := eulerFunctionTprod_exp_pow_ne_zero (k := 15 * s) (by positivity) hτ
        have e30 := eulerFunctionTprod_exp_pow_ne_zero (k := 30 * s) (by positivity) hτ
        have hexp : cexp (2 * π * I * (s * τ)) = cexp (2 * π * I * τ) ^ s := by
            rw [← Complex.exp_nat_mul]
            congr 1
            ring
        have hp : ∀ m : ℕ, (cexp (2 * π * I * τ) ^ s) ^ m = cexp (2 * π * I * τ) ^ (m * s) :=
            fun m ↦ by rw [← pow_mul, mul_comm s m]
        refine ⟨?_, mul_ne_zero (mul_ne_zero (mul_ne_zero e1 e2) (mul_ne_zero e15 e30))
            (mul_ne_zero (mul_ne_zero e3 e5) (mul_ne_zero e6 e10))⟩
        rw [levelThirtyEtaQuotientAddInv, levelThirtyEtaQuotient_eq_nome, hexp, levelThirtyEtaQuotientNome,
            hp 2, hp 3, hp 5, hp 6, hp 10, hp 15, hp 30]
        show _ = (cexp (2 * π * I * τ) ^ (2 * s)
                * ((eulerFunctionTprod (cexp (2 * π * I * τ) ^ s)
                    * eulerFunctionTprod (cexp (2 * π * I * τ) ^ (2 * s)))
                * (eulerFunctionTprod (cexp (2 * π * I * τ) ^ (15 * s))
                    * eulerFunctionTprod (cexp (2 * π * I * τ) ^ (30 * s)))) ^ 2
            + ((eulerFunctionTprod (cexp (2 * π * I * τ) ^ (3 * s))
                    * eulerFunctionTprod (cexp (2 * π * I * τ) ^ (5 * s)))
                * (eulerFunctionTprod (cexp (2 * π * I * τ) ^ (6 * s))
                    * eulerFunctionTprod (cexp (2 * π * I * τ) ^ (10 * s)))) ^ 2)
            / (cexp (2 * π * I * τ) ^ s
                * (((eulerFunctionTprod (cexp (2 * π * I * τ) ^ s)
                    * eulerFunctionTprod (cexp (2 * π * I * τ) ^ (2 * s)))
                * (eulerFunctionTprod (cexp (2 * π * I * τ) ^ (15 * s))
                    * eulerFunctionTprod (cexp (2 * π * I * τ) ^ (30 * s))))
                * ((eulerFunctionTprod (cexp (2 * π * I * τ) ^ (3 * s))
                    * eulerFunctionTprod (cexp (2 * π * I * τ) ^ (5 * s)))
                * (eulerFunctionTprod (cexp (2 * π * I * τ) ^ (6 * s))
                    * eulerFunctionTprod (cexp (2 * π * I * τ) ^ (10 * s))))))
        rw [show cexp (2 * π * I * τ) ^ (2 * s) = (cexp (2 * π * I * τ) ^ s) ^ 2 by
            rw [← pow_mul, mul_comm s 2]]
        field_simp



    /- #### [8.4.5]  Conclusion: |Ψ7(H(τ), H(7τ))| ≤ C e^(−2π · 841 Im τ) for large Im τ -/

    lemma norm_traceDenominator_ge (P : ℕ) {s : ℕ} (hs : 0 < s) {r : ℝ}
            (hr : ∀ q : ℂ, ‖q‖ < r → 1 / 2 ≤ ‖eulerFunctionTprod q‖ ∧ ‖eulerFunctionTprod q‖ ≤ 2) {q : ℂ}
            (hq : ‖q‖ < r) (hq1 : ‖q‖ ≤ 1) :
            (1 / 2 : ℝ) ^ 8 ≤ ‖(traceDenominator P s).toFun q‖ := by
        have h : ∀ k : ℕ, 0 < k → 1 / 2 ≤ ‖eulerFunctionTprod (q ^ k)‖ := fun k hk ↦ by
            refine (hr _ ?_).1
            rw [norm_pow]
            exact lt_of_le_of_lt (pow_le_of_le_one (norm_nonneg q) hq1 hk.ne') hq
        have h1 := h s hs
        have h2 := h (2 * s) (by positivity)
        have h3 := h (3 * s) (by positivity)
        have h5 := h (5 * s) (by positivity)
        have h6 := h (6 * s) (by positivity)
        have h10 := h (10 * s) (by positivity)
        have h15 := h (15 * s) (by positivity)
        have h30 := h (30 * s) (by positivity)
        show (1 / 2 : ℝ) ^ 8 ≤ ‖((eulerFunctionTprod (q ^ s) * eulerFunctionTprod (q ^ (2 * s)))
                * (eulerFunctionTprod (q ^ (15 * s)) * eulerFunctionTprod (q ^ (30 * s))))
            * ((eulerFunctionTprod (q ^ (3 * s)) * eulerFunctionTprod (q ^ (5 * s)))
                * (eulerFunctionTprod (q ^ (6 * s)) * eulerFunctionTprod (q ^ (10 * s))))‖
        rw [show (1 / 2 : ℝ) ^ 8 = ((1 / 2 * (1 / 2)) * (1 / 2 * (1 / 2)))
            * ((1 / 2 * (1 / 2)) * (1 / 2 * (1 / 2))) by norm_num]
        simp only [norm_mul]
        gcongr

    lemma growthLE_degreeSeven :
            GrowthLE (fun τ ↦ ‖degreeSevenPolynomial (levelThirtyEtaQuotientAddInv τ)
                (levelThirtyEtaQuotientAddInv (7 * τ))‖) (-841) := by
        obtain ⟨C, hC⟩ := clearedEquation_isBigO.bound
        obtain ⟨r, hr, hb⟩ := Metric.eventually_nhds_iff.mp hC
        obtain ⟨r', hr', hE⟩ := exists_eulerFunctionTprod_bounds
        refine ⟨(|C| + 1) * 2 ^ 128, max 1 (-Real.log (min r r') / (2 * π) + 1), by positivity,
            fun τ hτ ↦ ?_⟩
        have hτ1 : 1 ≤ τ.im := (le_max_left _ _).trans hτ
        have hτ0 : 0 < τ.im := by linarith
        have hqn : ‖cexp (2 * π * I * τ)‖ = rexp (-(2 * π * τ.im)) := by
            rw [Complex.norm_exp]
            congr 1
            simp
        have hqlt : ‖cexp (2 * π * I * τ)‖ < min r r' := by
            rw [hqn, ← Real.lt_log_iff_exp_lt (lt_min hr hr')]
            have h1 : -Real.log (min r r') / (2 * π) < τ.im := by
                have := (le_max_right _ _).trans hτ
                linarith
            rw [div_lt_iff₀ (by positivity)] at h1
            linarith
        have hq1 : ‖cexp (2 * π * I * τ)‖ ≤ 1 := by
            rw [hqn]
            apply Real.exp_le_one_iff.mpr
            have := Real.pi_pos
            nlinarith
        have hq0 : cexp (2 * π * I * τ) ≠ 0 := exp_ne_zero _
        obtain ⟨t1, T1⟩ := levelThirtyEtaQuotientAddInv_natCast_mul 897 (s := 1) one_pos hτ0
        obtain ⟨t7, T7⟩ := levelThirtyEtaQuotientAddInv_natCast_mul 897 (s := 7) (by norm_num) hτ0
        simp only [Nat.cast_one, one_mul, pow_one, Nat.cast_ofNat] at t1 t7
        have hG := hb (y := cexp (2 * π * I * τ)) (by
            rw [dist_zero_right]
            exact lt_of_lt_of_le hqlt (min_le_left _ _))
        have hval : degreeSevenPolynomial (levelThirtyEtaQuotientAddInv τ) (levelThirtyEtaQuotientAddInv (7 * τ))
                * (cexp (2 * π * I * τ) ^ 56
                    * (traceDenominator 897 1).toFun (cexp (2 * π * I * τ)) ^ 8
                    * (traceDenominator 897 7).toFun (cexp (2 * π * I * τ)) ^ 8)
                = (clearedEquation 897).toFun (cexp (2 * π * I * τ)) := by
            rw [toFun_clearedEquation, ← cleared_sum_identity hq0 T1 T7 degreeSevenCoefficients
                degreeSevenCoefficients_degrees, t1, t7]
            rfl
        have hT := norm_traceDenominator_ge 897 (s := 1) one_pos hE
            (lt_of_lt_of_le hqlt (min_le_right _ _)) hq1
        have hT' := norm_traceDenominator_ge 897 (s := 7) (by norm_num) hE
            (lt_of_lt_of_le hqlt (min_le_right _ _)) hq1
        have hnorm := congrArg norm hval
        rw [norm_mul, norm_mul, norm_mul, norm_pow, norm_pow, norm_pow] at hnorm
        rw [norm_pow] at hG
        have hx : 0 < ‖cexp (2 * π * I * τ)‖ := norm_pos_iff.mpr hq0
        have hF : 0 ≤ ‖degreeSevenPolynomial (levelThirtyEtaQuotientAddInv τ) (levelThirtyEtaQuotientAddInv (7 * τ))‖ :=
            norm_nonneg _
        have ha : ((1 / 2 : ℝ) ^ 8) ^ 8
                ≤ ‖(traceDenominator 897 1).toFun (cexp (2 * π * I * τ))‖ ^ 8 :=
            pow_le_pow_left₀ (by positivity) hT 8
        have hb' : ((1 / 2 : ℝ) ^ 8) ^ 8
                ≤ ‖(traceDenominator 897 7).toFun (cexp (2 * π * I * τ))‖ ^ 8 :=
            pow_le_pow_left₀ (by positivity) hT' 8
        have hab : ((1 / 2 : ℝ) ^ 8) ^ 8 * ((1 / 2 : ℝ) ^ 8) ^ 8
                ≤ ‖(traceDenominator 897 1).toFun (cexp (2 * π * I * τ))‖ ^ 8
                    * ‖(traceDenominator 897 7).toFun (cexp (2 * π * I * τ))‖ ^ 8 :=
            mul_le_mul ha hb' (by positivity) (by positivity)
        have h56 : 0 < ‖cexp (2 * π * I * τ)‖ ^ 56 := by positivity
        have hC1 : C * ‖cexp (2 * π * I * τ)‖ ^ 897
                ≤ (|C| + 1) * (‖cexp (2 * π * I * τ)‖ ^ 56 * ‖cexp (2 * π * I * τ)‖ ^ 841) := by
            rw [← pow_add]
            exact mul_le_mul_of_nonneg_right (by linarith [le_abs_self C]) (by positivity)
        have key : ‖degreeSevenPolynomial (levelThirtyEtaQuotientAddInv τ) (levelThirtyEtaQuotientAddInv (7 * τ))‖
                * (‖cexp (2 * π * I * τ)‖ ^ 56 * (((1 / 2 : ℝ) ^ 8) ^ 8 * ((1 / 2 : ℝ) ^ 8) ^ 8))
                ≤ ((|C| + 1) * 2 ^ 128 * ‖cexp (2 * π * I * τ)‖ ^ 841)
                    * (‖cexp (2 * π * I * τ)‖ ^ 56
                        * (((1 / 2 : ℝ) ^ 8) ^ 8 * ((1 / 2 : ℝ) ^ 8) ^ 8)) := by
            have h1 : ‖degreeSevenPolynomial (levelThirtyEtaQuotientAddInv τ) (levelThirtyEtaQuotientAddInv (7 * τ))‖
                    * (‖cexp (2 * π * I * τ)‖ ^ 56
                        * (((1 / 2 : ℝ) ^ 8) ^ 8 * ((1 / 2 : ℝ) ^ 8) ^ 8))
                    ≤ ‖degreeSevenPolynomial (levelThirtyEtaQuotientAddInv τ) (levelThirtyEtaQuotientAddInv (7 * τ))‖
                        * (‖cexp (2 * π * I * τ)‖ ^ 56
                            * (‖(traceDenominator 897 1).toFun (cexp (2 * π * I * τ))‖ ^ 8
                            * ‖(traceDenominator 897 7).toFun (cexp (2 * π * I * τ))‖ ^ 8)) :=
                mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hab h56.le) hF
            have h2 : ((|C| + 1) * 2 ^ 128 * ‖cexp (2 * π * I * τ)‖ ^ 841)
                    * (‖cexp (2 * π * I * τ)‖ ^ 56
                        * (((1 / 2 : ℝ) ^ 8) ^ 8 * ((1 / 2 : ℝ) ^ 8) ^ 8))
                    = (|C| + 1) * (‖cexp (2 * π * I * τ)‖ ^ 56 * ‖cexp (2 * π * I * τ)‖ ^ 841) := by
                rw [show ((1 / 2 : ℝ) ^ 8) ^ 8 * ((1 / 2 : ℝ) ^ 8) ^ 8 = (2 ^ 128)⁻¹ by norm_num]
                field_simp
            rw [h2]
            linarith
        have hfin := le_of_mul_le_mul_right key (by positivity)
        refine hfin.trans (le_of_eq ?_)
        rw [hqn, ← Real.exp_nat_mul]
        congr 2
        push_cast
        ring
    end DegreeSevenSeries



/- ### [8.5]  Proposition 4.7: Ψ7(H(τ), H(7τ)) = 0, by the valence inequality on Γ0(210) -/

namespace DegreeSevenEquation
    open UpperHalfPlane ModularForm SlashInvariantForm CongruenceSubgroup EtaMultiplier CuspGrowth
    open CosetSum
    open scoped MatrixGroups Manifold
    attribute [local instance] Fintype.ofFinite



    /- #### [8.5.1]  Invariance: f(τ) = Ψ7(H(τ), H(7τ)) is Γ0(210)-invariant and holomorphic -/

    noncomputable def degreeSevenFunction (τ : ℂ) : ℂ :=
        degreeSevenPolynomial (levelThirtyEtaQuotientAddInv τ) (levelThirtyEtaQuotientAddInv (7 * τ))

    lemma levelThirtyEtaQuotientAddInv_invariant {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 30) {τ : ℂ}
            (hτ : 0 < τ.im) : levelThirtyEtaQuotientAddInv (moebiusTransformation γ τ) = levelThirtyEtaQuotientAddInv τ := by
        unfold levelThirtyEtaQuotientAddInv
        rw [ExactInvariance.levelThirtyEtaQuotient_invariant hγ hτ]

    lemma mem_Gamma0_of_dvd {N : ℕ} {γ : SL(2, ℤ)} (h : (N : ℤ) ∣ γ 1 0) : γ ∈ Gamma0 N :=
        Gamma0_mem.mpr ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr h)

    lemma degreeSevenFunction_invariant :
            ∀ γ ∈ Gamma0 210, ∀ τ : ℂ, 0 < τ.im →
                degreeSevenFunction (moebiusTransformation γ τ) = degreeSevenFunction τ := by
        intro γ hγ τ hτ
        obtain ⟨m, hm⟩ := dvd_of_mem_Gamma0 hγ (dvd_refl 210)
        have h30 : γ ∈ Gamma0 30 := mem_Gamma0_of_dvd ⟨7 * m, by
            rw [hm]
            push_cast
            ring⟩
        have hdet := ExactInvariance.det_eq_one γ
        rw [hm] at hdet
        let γ' : SL(2, ℤ) := ⟨!![γ 0 0, γ 0 1 * 7; 30 * m, γ 1 1], by
            rw [Matrix.det_fin_two_of]
            push_cast at hdet
            linear_combination hdet⟩
        have hγ' : γ' ∈ Gamma0 30 := mem_Gamma0_of_dvd ⟨m, rfl⟩
        have h7τ : 0 < ((7 : ℂ) * τ).im := LevelThirtyInvariance.im_ofNat_mul_pos 7 hτ
        have e1 : (7 : ℂ) * moebiusTransformation γ τ = moebiusTransformation γ' (7 * τ) := by
            show (7 : ℂ) * moebiusTransformation γ τ = ((γ 0 0 : ℂ) * (7 * τ) + ((γ 0 1 * 7 : ℤ) : ℂ)) /
                (((30 * m : ℤ) : ℂ) * (7 * τ) + γ 1 1)
            simp only [moebiusTransformation, hm]
            push_cast
            rw [mul_div_assoc']
            exact congrArg₂ HDiv.hDiv (by ring) (by ring)
        unfold degreeSevenFunction
        rw [levelThirtyEtaQuotientAddInv_invariant h30 hτ, e1, levelThirtyEtaQuotientAddInv_invariant hγ' h7τ]

    lemma differentiableAt_levelThirtyEtaQuotientAddInv {τ : ℂ} (hτ : 0 < τ.im) :
            DifferentiableAt ℂ levelThirtyEtaQuotientAddInv τ := by
        have h := LevelThirtyInvariance.differentiableAt_levelThirtyEtaQuotient hτ
        show DifferentiableAt ℂ (fun σ ↦ levelThirtyEtaQuotient σ + 1 / levelThirtyEtaQuotient σ) τ
        exact h.add ((differentiableAt_const (1 : ℂ)).div h (levelThirtyEtaQuotient_ne_zero hτ))

    lemma differentiableAt_polynomial_list {A B : ℂ → ℂ} {τ : ℂ} (hA : DifferentiableAt ℂ A τ)
            (hB : DifferentiableAt ℂ B τ) (l : List (ℤ × ℕ × ℕ)) :
            DifferentiableAt ℂ
                (fun σ ↦ (l.map fun μ ↦ (μ.1 : ℂ) * A σ ^ μ.2.1 * B σ ^ μ.2.2).sum) τ := by
        induction l with
        | nil => simp
        | cons μ l ih =>
            simp only [List.map_cons, List.sum_cons]
            exact (((differentiableAt_const _).mul (hA.pow _)).mul (hB.pow _)).add ih

    lemma differentiableOn_degreeSevenFunction :
            DifferentiableOn ℂ degreeSevenFunction {z : ℂ | 0 < z.im} := by
        intro τ hτ
        have hτ' : 0 < τ.im := hτ
        have h1 := differentiableAt_levelThirtyEtaQuotientAddInv hτ'
        have h7 : DifferentiableAt ℂ (fun σ ↦ levelThirtyEtaQuotientAddInv (7 * σ)) τ :=
            (differentiableAt_levelThirtyEtaQuotientAddInv
                (LevelThirtyInvariance.im_ofNat_mul_pos 7 hτ')).comp τ
                    (differentiableAt_id.const_mul 7)
        exact (differentiableAt_polynomial_list h1 h7
            degreeSevenCoefficients).differentiableWithinAt



    /- #### [8.5.2]  Growth at cosets: f(γτ) = O(e^(2π L Im τ)), L = 8 gcd(c, 7) gcd(c, 30)/30 -/

    lemma growthLE_polynomial_list {A B : ℂ → ℂ} {a b L : ℝ} (hA : GrowthLE (fun τ ↦ ‖A τ‖) a)
            (hB : GrowthLE (fun τ ↦ ‖B τ‖) b) (l : List (ℤ × ℕ × ℕ))
            (hl : ∀ μ ∈ l, μ.2.1 * a + μ.2.2 * b ≤ L) :
            GrowthLE (fun τ ↦ ‖(l.map fun μ ↦ (μ.1 : ℂ) * A τ ^ μ.2.1 * B τ ^ μ.2.2).sum‖) L := by
        obtain ⟨C, Y, hC, hA⟩ := hA
        obtain ⟨C', Y', hC', hB⟩ := hB
        refine ⟨(l.map fun μ ↦ |(μ.1 : ℝ)| * C ^ μ.2.1 * C' ^ μ.2.2).sum + 1, max (max Y Y') 0, ?_,
            fun τ hτ ↦ ?_⟩
        next =>
            have h : 0 ≤ (l.map fun μ ↦ |(μ.1 : ℝ)| * C ^ μ.2.1 * C' ^ μ.2.2).sum :=
                List.sum_nonneg fun x hx ↦ by
                    obtain ⟨μ, -, rfl⟩ := List.mem_map.mp hx
                    positivity
            linarith
        next =>
            have hτA := hA τ (((le_max_left _ _).trans (le_max_left _ _)).trans hτ)
            have hτB := hB τ (((le_max_right _ _).trans (le_max_left _ _)).trans hτ)
            have hτ0 : 0 ≤ τ.im := (le_max_right _ _).trans hτ
            have hE : 0 < rexp (2 * π * L * τ.im) := Real.exp_pos _
            suffices h : ‖(l.map fun μ ↦ (μ.1 : ℂ) * A τ ^ μ.2.1 * B τ ^ μ.2.2).sum‖
                    ≤ (l.map fun μ ↦ |(μ.1 : ℝ)| * C ^ μ.2.1 * C' ^ μ.2.2).sum
                        * rexp (2 * π * L * τ.im) by
                show ‖(l.map fun μ ↦ (μ.1 : ℂ) * A τ ^ μ.2.1 * B τ ^ μ.2.2).sum‖ ≤ _
                linarith
            induction l with
            | nil => simp
            | cons μ l ih =>
                have ih' := ih fun ν hν ↦ hl ν (List.mem_cons_of_mem _ hν)
                have hμ := hl μ List.mem_cons_self
                simp only [List.map_cons, List.sum_cons]
                refine (norm_add_le _ _).trans ?_
                rw [add_mul]
                refine add_le_add ?_ ih'
                rw [norm_mul, norm_mul, norm_pow, norm_pow, Complex.norm_intCast]
                have h1 : ‖A τ‖ ^ μ.2.1 ≤ (C * rexp (2 * π * a * τ.im)) ^ μ.2.1 :=
                    pow_le_pow_left₀ (norm_nonneg _) hτA _
                have h2 : ‖B τ‖ ^ μ.2.2 ≤ (C' * rexp (2 * π * b * τ.im)) ^ μ.2.2 :=
                    pow_le_pow_left₀ (norm_nonneg _) hτB _
                have h3 : (C * rexp (2 * π * a * τ.im)) ^ μ.2.1
                        * (C' * rexp (2 * π * b * τ.im)) ^ μ.2.2
                        ≤ C ^ μ.2.1 * C' ^ μ.2.2 * rexp (2 * π * L * τ.im) := by
                    rw [mul_pow, mul_pow, ← Real.exp_nat_mul, ← Real.exp_nat_mul,
                        show C ^ μ.2.1 * rexp (μ.2.1 * (2 * π * a * τ.im))
                            * (C' ^ μ.2.2 * rexp (μ.2.2 * (2 * π * b * τ.im)))
                            = C ^ μ.2.1 * C' ^ μ.2.2 * (rexp (μ.2.1 * (2 * π * a * τ.im))
                                * rexp (μ.2.2 * (2 * π * b * τ.im))) by ring, ← Real.exp_add]
                    refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (by positivity)
                    have hp : 0 ≤ 2 * π * τ.im := by positivity
                    nlinarith
                have h4 := mul_le_mul h1 h2 (by positivity) (by positivity)
                have h5 := mul_le_mul_of_nonneg_left (h4.trans h3) (abs_nonneg (μ.1 : ℝ))
                calc |(μ.1 : ℝ)| * ‖A τ‖ ^ μ.2.1 * ‖B τ‖ ^ μ.2.2
                    _ = |(μ.1 : ℝ)| * (‖A τ‖ ^ μ.2.1 * ‖B τ‖ ^ μ.2.2) := by ring
                    _ ≤ |(μ.1 : ℝ)| * (C ^ μ.2.1 * C' ^ μ.2.2 * rexp (2 * π * L * τ.im)) := h5
                    _ = |(μ.1 : ℝ)| * C ^ μ.2.1 * C' ^ μ.2.2 * rexp (2 * π * L * τ.im) := by ring

    lemma degreeSevenCoefficients_weights :
            ∀ μ ∈ degreeSevenCoefficients, 7 * μ.2.1 + μ.2.2 ≤ 56 ∧ μ.2.1 + 7 * μ.2.2 ≤ 56 := by
        decide

    lemma growthLE_degreeSevenFunction (γ : SL(2, ℤ)) :
            GrowthLE (fun τ ↦ ‖degreeSevenFunction (moebiusTransformation γ τ)‖)
                (8 * (Int.gcd (γ 1 0) 7 : ℝ) * ((Int.gcd (γ 1 0) 30 : ℝ) / 30)) := by
        refine growthLE_polynomial_list (growthLE_levelThirtyEtaQuotientAddInv γ)
            (growthLE_levelThirtyEtaQuotientAddInv_seven γ) degreeSevenCoefficients fun μ hμ ↦ ?_
        obtain ⟨h1, h2⟩ := degreeSevenCoefficients_weights μ hμ
        have h1' : (7 : ℝ) * μ.2.1 + μ.2.2 ≤ 56 := by exact_mod_cast h1
        have h2' : (μ.2.1 : ℝ) + 7 * μ.2.2 ≤ 56 := by exact_mod_cast h2
        have hα : (0 : ℝ) ≤ (Int.gcd (γ 1 0) 30 : ℝ) / 30 := by positivity
        have h7 : Int.gcd (γ 1 0) 7 ∣ 7 := Int.gcd_dvd_natAbs_right (γ 1 0) 7
        rcases (Nat.dvd_prime (by norm_num : Nat.Prime 7)).mp h7 with h | h
        next =>
            rw [h]
            push_cast
            nlinarith
        next =>
            rw [h]
            push_cast
            nlinarith



    /- #### [8.5.3]  Lower bound: L(c) = 1/576 + a combination of the gcd(c, δ)²/δ − 1, δ ∣ 210 -/

    noncomputable def lowerOrder (c : ℤ) : ℝ :=
        if Int.gcd c 210 = 210 then 841
        else -(8 * (Int.gcd c 7 : ℝ) * ((Int.gcd c 30 : ℝ) / 30))

    lemma lowerOrder_eq (c : ℤ) :
            lowerOrder c = 1 / 576
                + (-83 / 512) * ((Int.gcd c 2 : ℝ) ^ 2 / 2 - 1)
                + (-1793 / 9216) * ((Int.gcd c 3 : ℝ) ^ 2 / 3 - 1)
                + (-797 / 3072) * ((Int.gcd c 5 : ℝ) ^ 2 / 5 - 1)
                + (449 / 4608) * ((Int.gcd c 6 : ℝ) ^ 2 / 6 - 1)
                + (-2989 / 9216) * ((Int.gcd c 7 : ℝ) ^ 2 / 7 - 1)
                + (349 / 1536) * ((Int.gcd c 10 : ℝ) ^ 2 / 10 - 1)
                + (1645 / 4608) * ((Int.gcd c 14 : ℝ) ^ 2 / 14 - 1)
                + (3589 / 9216) * ((Int.gcd c 15 : ℝ) ^ 2 / 15 - 1)
                + (5383 / 9216) * ((Int.gcd c 21 : ℝ) ^ 2 / 21 - 1)
                + (-4933 / 4608) * ((Int.gcd c 30 : ℝ) ^ 2 / 30 - 1)
                + (9569 / 9216) * ((Int.gcd c 35 : ℝ) ^ 2 / 35 - 1)
                + (-6727 / 4608) * ((Int.gcd c 42 : ℝ) ^ 2 / 42 - 1)
                + (-10913 / 4608) * ((Int.gcd c 70 : ℝ) ^ 2 / 70 - 1)
                + (-32291 / 9216) * ((Int.gcd c 105 : ℝ) ^ 2 / 105 - 1)
                + (30947 / 4608) * ((Int.gcd c 210 : ℝ) ^ 2 / 210 - 1) := by
        have hmem : Int.gcd c 210 ∈ Nat.divisors 210 :=
            Nat.mem_divisors.mpr ⟨Int.gcd_dvd_natAbs_right c 210, by norm_num⟩
        rw [show Nat.divisors 210
            = {1, 2, 3, 5, 6, 7, 10, 14, 15, 21, 30, 35, 42, 70, 105, 210} by decide] at hmem
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
        unfold lowerOrder
        rw [gcd_eq_gcd_gcd c (show (2 : ℤ) ∣ 210 by norm_num),
            gcd_eq_gcd_gcd c (show (3 : ℤ) ∣ 210 by norm_num),
            gcd_eq_gcd_gcd c (show (5 : ℤ) ∣ 210 by norm_num),
            gcd_eq_gcd_gcd c (show (6 : ℤ) ∣ 210 by norm_num),
            gcd_eq_gcd_gcd c (show (7 : ℤ) ∣ 210 by norm_num),
            gcd_eq_gcd_gcd c (show (10 : ℤ) ∣ 210 by norm_num),
            gcd_eq_gcd_gcd c (show (14 : ℤ) ∣ 210 by norm_num),
            gcd_eq_gcd_gcd c (show (15 : ℤ) ∣ 210 by norm_num),
            gcd_eq_gcd_gcd c (show (21 : ℤ) ∣ 210 by norm_num),
            gcd_eq_gcd_gcd c (show (30 : ℤ) ∣ 210 by norm_num),
            gcd_eq_gcd_gcd c (show (35 : ℤ) ∣ 210 by norm_num),
            gcd_eq_gcd_gcd c (show (42 : ℤ) ∣ 210 by norm_num),
            gcd_eq_gcd_gcd c (show (70 : ℤ) ∣ 210 by norm_num),
            gcd_eq_gcd_gcd c (show (105 : ℤ) ∣ 210 by norm_num)]
        rcases hmem with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h <;>
            rw [h] <;> norm_num

    lemma growthLE_lowerOrder (γ : SL(2, ℤ)) :
            GrowthLE (fun τ ↦ ‖degreeSevenFunction (moebiusTransformation γ τ)‖) (-lowerOrder (γ 1 0)) := by
        unfold lowerOrder
        split_ifs with h
        next =>
            have hdvd : ((210 : ℕ) : ℤ) ∣ γ 1 0 := by
                have h1 := Int.gcd_dvd_left (γ 1 0) 210
                rw [h] at h1
                exact h1
            have hγ : γ ∈ Gamma0 210 := mem_Gamma0_of_dvd hdvd
            obtain ⟨C, Y, hC, hb⟩ := DegreeSevenSeries.growthLE_degreeSeven
            refine ⟨C, max Y 1, hC, fun τ hτ ↦ ?_⟩
            have hτ0 : 0 < τ.im := lt_of_lt_of_le one_pos ((le_max_right _ _).trans hτ)
            show ‖degreeSevenFunction (moebiusTransformation γ τ)‖ ≤ _
            rw [degreeSevenFunction_invariant γ hγ τ hτ0]
            exact hb τ ((le_max_left _ _).trans hτ)
        next =>
            rw [neg_neg]
            exact growthLE_degreeSevenFunction γ



    /- #### [8.5.4]  Proposition 4.7: Ψ7(H(τ), H(7τ)) = 0 on the upper half plane -/

    lemma degreeSevenFunction_eq_zero {τ : ℂ} (hτ : 0 < τ.im) : degreeSevenFunction τ = 0 := by
        by_contra hne
        have hsum := sum_le_zero_of_growth Gamma0Index.index_Gamma0_210 degreeSevenFunction
            degreeSevenFunction_invariant differentiableOn_degreeSevenFunction ⟨τ, hτ, hne⟩
            (fun γ ↦ lowerOrder (γ 1 0)) growthLE_lowerOrder
        have s2 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_210 (δ := 2)
            (by norm_num) (by norm_num)
        have s3 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_210 (δ := 3)
            (by norm_num) (by norm_num)
        have s5 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_210 (δ := 5)
            (by norm_num) (by norm_num)
        have s6 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_210 (δ := 6)
            (by norm_num) (by norm_num)
        have s7 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_210 (δ := 7)
            (by norm_num) (by norm_num)
        have s10 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_210 (δ := 10)
            (by norm_num) (by norm_num)
        have s14 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_210 (δ := 14)
            (by norm_num) (by norm_num)
        have s15 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_210 (δ := 15)
            (by norm_num) (by norm_num)
        have s21 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_210 (δ := 21)
            (by norm_num) (by norm_num)
        have s30 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_210 (δ := 30)
            (by norm_num) (by norm_num)
        have s35 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_210 (δ := 35)
            (by norm_num) (by norm_num)
        have s42 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_210 (δ := 42)
            (by norm_num) (by norm_num)
        have s70 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_210 (δ := 70)
            (by norm_num) (by norm_num)
        have s105 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_210 (δ := 105)
            (by norm_num) (by norm_num)
        have s210 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_210 (δ := 210)
            (by norm_num) (by norm_num)
        simp only [Nat.cast_ofNat] at s2 s3 s5 s6 s7 s10 s14 s15 s21 s30 s35 s42 s70 s105 s210
        have hcard : Fintype.card
                (𝒮ℒ ⧸ (Gamma0 210 : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ) = 576 := by
            rw [← Nat.card_eq_fintype_card, ValenceBound.card_quotient_eq_index,
                Gamma0Index.index_Gamma0_210]
        simp only [lowerOrder_eq, Finset.sum_add_distrib, ← Finset.mul_sum, s2, s3, s5, s6, s7, s10,
            s14, s15, s21, s30, s35, s42, s70, s105, s210, mul_zero, add_zero, Finset.sum_const,
            Finset.card_univ, hcard] at hsum
        norm_num at hsum
    end DegreeSevenEquation






/-  ## [ 9 ]  The modular parametrisation: q X′ = X √G(X) F30(X) on a disc that contains q0 -/

/- ### [9.1]  Lemma 4.5: |q| < 3/25 contains q0, and there |w| < 1, |X| < 1/5 and X′(q) ≠ 0 -/

namespace ParametrizationDisc
    open Complex Metric



    /- #### [9.1.1]  Bound: |∏ (1 − y^m) − 1| ≤ t/(1 − 2t) for |y| ≤ t < 1/2 -/

    lemma norm_eulerFunctionTprod_sub_one_le {y : ℂ} {t : ℝ} (hy : ‖y‖ ≤ t) (ht : t < 1 / 2) :
            ‖eulerFunctionTprod y - 1‖ ≤ t / (1 - 2 * t) := by
        have hr0 : 0 ≤ ‖y‖ := norm_nonneg y
        have hr1 : ‖y‖ < 1 := by linarith
        have hsum : HasSum (fun n : ℕ ↦ ‖-y ^ (n + 1)‖) (‖y‖ * (1 - ‖y‖)⁻¹) := by
            have h := (hasSum_geometric_of_lt_one hr0 hr1).mul_left ‖y‖
            refine h.congr_fun fun n ↦ ?_
            rw [norm_neg, norm_pow]
            ring
        have hmul : Multipliable fun n : ℕ ↦ 1 + -y ^ (n + 1) :=
            multipliable_one_add_of_summable hsum.summable
        have hpart : ∀ N : ℕ, ‖∏ n ∈ Finset.range N, (1 + -y ^ (n + 1)) - 1‖
                ≤ rexp (‖y‖ * (1 - ‖y‖)⁻¹) - 1 := by
            intro N
            refine (Finset.norm_prod_one_add_sub_one_le _ _).trans ?_
            have h := hsum.summable.sum_le_tsum (Finset.range N) (fun n _ ↦ norm_nonneg _)
            rw [hsum.tsum_eq] at h
            linarith [Real.exp_le_exp.mpr h]
        have hlim : Tendsto (fun N : ℕ ↦ ‖∏ n ∈ Finset.range N, (1 + -y ^ (n + 1)) - 1‖) atTop
                (𝓝 ‖∏' n : ℕ, (1 + -y ^ (n + 1)) - 1‖) :=
            ((hmul.hasProd.tendsto_prod_nat).sub_const 1).norm
        have h1 := le_of_tendsto' hlim hpart
        have hs0 : 0 ≤ ‖y‖ * (1 - ‖y‖)⁻¹ := mul_nonneg hr0 (inv_nonneg.mpr (by linarith))
        have hs1 : ‖y‖ * (1 - ‖y‖)⁻¹ < 1 := by
            rw [← div_eq_mul_inv, div_lt_one (by linarith)]
            linarith
        have h2 := Real.exp_bound_div_one_sub_of_interval hs0 hs1
        have h3 : 1 / (1 - ‖y‖ * (1 - ‖y‖)⁻¹) - 1 = ‖y‖ / (1 - 2 * ‖y‖) := by
            have ha : 1 - ‖y‖ ≠ 0 := by linarith
            have hb : 1 - 2 * ‖y‖ ≠ 0 := by linarith
            have e1 : 1 - ‖y‖ * (1 - ‖y‖)⁻¹ = (1 - 2 * ‖y‖) / (1 - ‖y‖) := by
                field_simp
                ring
            rw [e1, one_div_div, div_sub_one hb]
            congr 1
            ring
        have h4 : ‖y‖ / (1 - 2 * ‖y‖) ≤ t / (1 - 2 * t) := by
            rw [div_le_div_iff₀ (by linarith) (by linarith)]
            nlinarith
        have h5 : eulerFunctionTprod y = ∏' n : ℕ, (1 + -y ^ (n + 1)) := by
            simp only [eulerFunctionTprod, sub_eq_add_neg]
        rw [h5]
        linarith

    lemma norm_eulerFunctionTprod_pow_sub_one_le {q : ℂ} {t : ℝ} (hq : ‖q‖ ≤ t) (ht1 : t ≤ 1)
            {k m : ℕ} (hmk : m ≤ k) {β : ℝ} (hm : t ^ m < 1 / 2)
            (hβ : t ^ m / (1 - 2 * t ^ m) ≤ β) : ‖eulerFunctionTprod (q ^ k) - 1‖ ≤ β := by
        have ht0 : 0 ≤ t := (norm_nonneg q).trans hq
        have h1 : ‖q ^ k‖ ≤ t ^ m := by
            rw [norm_pow]
            exact (pow_le_pow_left₀ (norm_nonneg q) hq k).trans (pow_le_pow_of_le_one ht0 ht1 hmk)
        exact (norm_eulerFunctionTprod_sub_one_le h1 hm).trans hβ

    lemma norm_mul_sub_one_le {a b : ℂ} {α β : ℝ} (ha : ‖a - 1‖ ≤ α) (hb : ‖b - 1‖ ≤ β) :
            ‖a * b - 1‖ ≤ (1 + α) * (1 + β) - 1 := by
        have e : a * b - 1 = (a - 1) * (b - 1) + (a - 1) + (b - 1) := by ring
        have h1 := norm_add_le ((a - 1) * (b - 1) + (a - 1)) (b - 1)
        have h2 := norm_add_le ((a - 1) * (b - 1)) (a - 1)
        have h3 := norm_mul (a - 1) (b - 1)
        have h4 := mul_le_mul ha hb (norm_nonneg _) ((norm_nonneg _).trans ha)
        rw [e]
        nlinarith [norm_nonneg (a - 1), norm_nonneg (b - 1)]



    /- #### [9.1.2]  Bounds: w = q N/D with |N − 1| ≤ 9/50 and |D − 1| ≤ 1/100 for |q| ≤ 3/25 -/

    noncomputable def nomeNumerator (q : ℂ) : ℂ :=
        eulerFunctionTprod q * eulerFunctionTprod (q ^ 2) * eulerFunctionTprod (q ^ 15) * eulerFunctionTprod (q ^ 30)

    noncomputable def nomeDenominator (q : ℂ) : ℂ :=
        eulerFunctionTprod (q ^ 3) * eulerFunctionTprod (q ^ 5) * eulerFunctionTprod (q ^ 6) * eulerFunctionTprod (q ^ 10)

    noncomputable def nomeQuotient (q : ℂ) : ℂ := nomeNumerator q / nomeDenominator q

    lemma levelThirtyEtaQuotientNome_eq (q : ℂ) :
            levelThirtyEtaQuotientNome q = q * nomeQuotient q := by
        unfold levelThirtyEtaQuotientNome nomeQuotient nomeNumerator nomeDenominator
        rw [mul_div_assoc]

    lemma norm_nome_sub_one_small {q : ℂ} (hq : ‖q‖ ≤ 3 / 25) :
            ‖nomeNumerator q - 1‖ ≤ 9 / 50 ∧ ‖nomeDenominator q - 1‖ ≤ 1 / 100 := by
        have e1 : ‖eulerFunctionTprod q - 1‖ ≤ 3 / 19 :=
            (norm_eulerFunctionTprod_sub_one_le hq (by norm_num)).trans (by norm_num)
        have e2 : ‖eulerFunctionTprod (q ^ 2) - 1‖ ≤ 9 / 607 :=
            norm_eulerFunctionTprod_pow_sub_one_le hq (by norm_num) (le_refl 2) (by norm_num)
                (by norm_num)
        have e : ∀ k : ℕ, 3 ≤ k → ‖eulerFunctionTprod (q ^ k) - 1‖ ≤ 1 / 500 := fun k hk ↦
            norm_eulerFunctionTprod_pow_sub_one_le hq (by norm_num) hk (by norm_num) (by norm_num)
        constructor
        next =>
            exact (norm_mul_sub_one_le (norm_mul_sub_one_le (norm_mul_sub_one_le e1 e2)
                (e 15 (by norm_num))) (e 30 (by norm_num))).trans (by norm_num)
        next =>
            exact (norm_mul_sub_one_le (norm_mul_sub_one_le (norm_mul_sub_one_le
                (e 3 (by norm_num)) (e 5 (by norm_num))) (e 6 (by norm_num)))
                    (e 10 (by norm_num))).trans (by norm_num)

    lemma norm_nome_sub_one_large {q : ℂ} (hq : ‖q‖ ≤ 3 / 10) :
            ‖nomeNumerator q - 1‖ ≤ 953 / 1000 ∧ ‖nomeDenominator q - 1‖ ≤ 37 / 1000 := by
        have e1 : ‖eulerFunctionTprod q - 1‖ ≤ 3 / 4 :=
            (norm_eulerFunctionTprod_sub_one_le hq (by norm_num)).trans (by norm_num)
        have e2 : ‖eulerFunctionTprod (q ^ 2) - 1‖ ≤ 11 / 100 :=
            norm_eulerFunctionTprod_pow_sub_one_le hq (by norm_num) (le_refl 2) (by norm_num)
                (by norm_num)
        have e3 : ‖eulerFunctionTprod (q ^ 3) - 1‖ ≤ 29 / 1000 :=
            norm_eulerFunctionTprod_pow_sub_one_le hq (by norm_num) (le_refl 3) (by norm_num)
                (by norm_num)
        have e : ∀ k : ℕ, 5 ≤ k → ‖eulerFunctionTprod (q ^ k) - 1‖ ≤ 1 / 400 := fun k hk ↦
            norm_eulerFunctionTprod_pow_sub_one_le hq (by norm_num) hk (by norm_num) (by norm_num)
        constructor
        next =>
            exact (norm_mul_sub_one_le (norm_mul_sub_one_le (norm_mul_sub_one_le e1 e2)
                (e 15 (by norm_num))) (e 30 (by norm_num))).trans (by norm_num)
        next =>
            exact (norm_mul_sub_one_le (norm_mul_sub_one_le (norm_mul_sub_one_le
                e3 (e 5 (by norm_num))) (e 6 (by norm_num)))
                    (e 10 (by norm_num))).trans (by norm_num)

    lemma norm_le_of_sub_one {a : ℂ} {α : ℝ} (h : ‖a - 1‖ ≤ α) : ‖a‖ ≤ 1 + α ∧ 1 - α ≤ ‖a‖ := by
        have h1 := norm_add_le (a - 1) 1
        have h2 := norm_sub_norm_le (1 : ℂ) (1 - a)
        rw [sub_add_cancel, norm_one] at h1
        rw [sub_sub_cancel, norm_one, norm_sub_rev] at h2
        constructor <;> linarith



    /- #### [9.1.3]  Bounds: |w| ≤ 18/125 and |X| < 1/5 for |q| < 3/25 -/

    lemma norm_nome_le {q : ℂ} (hq : ‖q‖ < 3 / 25) :
            ‖levelThirtyEtaQuotientNome q‖ ≤ 18 / 125 := by
        obtain ⟨hN, hD⟩ := norm_nome_sub_one_small hq.le
        have hN' := (norm_le_of_sub_one hN).1
        have hD' := (norm_le_of_sub_one hD).2
        have hD0 : 0 < ‖nomeDenominator q‖ := by linarith
        rw [levelThirtyEtaQuotientNome_eq, nomeQuotient, norm_mul, norm_div, mul_div_assoc',
            div_le_iff₀ hD0]
        have h1 : ‖q‖ * ‖nomeNumerator q‖ ≤ 3 / 25 * (1 + 9 / 50) :=
            mul_le_mul hq.le hN' (norm_nonneg _) (by norm_num)
        nlinarith

    lemma norm_hauptmodul_lt {q : ℂ} (hq : ‖q‖ < 3 / 25) :
            ‖levelThirtyHauptmodulNome q‖ < 1 / 5 := by
        have hw := norm_nome_le hq
        have h1 := norm_sub_norm_le (1 : ℂ) (levelThirtyEtaQuotientNome q)
        rw [norm_one] at h1
        have h2 : (107 / 125 : ℝ) ≤ ‖1 - levelThirtyEtaQuotientNome q‖ := by linarith
        have h3 : (107 / 125 : ℝ) ^ 2 ≤ ‖1 - levelThirtyEtaQuotientNome q‖ ^ 2 :=
            pow_le_pow_left₀ (by norm_num) h2 2
        rw [levelThirtyHauptmodulNome, norm_div, norm_pow, div_lt_iff₀ (by positivity)]
        nlinarith



    /- #### [9.1.4]  Nonvanishing: w′(q) ≠ 0 and X′(q) ≠ 0 for |q| < 3/25 -/

    lemma differentiableAt_nomeQuotient {q : ℂ} (hq : ‖q‖ < 1) :
            DifferentiableAt ℂ nomeQuotient q := by
        have h1 := differentiableAt_eulerFunctionTprod hq
        have hP : ∀ {δ : ℕ}, δ ≠ 0 → DifferentiableAt ℂ (fun q ↦ eulerFunctionTprod (q ^ δ)) q :=
            fun hδ ↦ differentiableAt_eulerFunctionTprod_pow hq hδ
        have hne : ∀ {δ : ℕ}, δ ≠ 0 → eulerFunctionTprod (q ^ δ) ≠ 0 :=
            fun hδ ↦ eulerFunctionTprod_pow_ne_zero hq hδ
        exact (((h1.mul (hP (by norm_num))).mul (hP (by norm_num))).mul (hP (by norm_num))).div
            ((((hP (by norm_num)).mul (hP (by norm_num))).mul (hP (by norm_num))).mul
                (hP (by norm_num)))
            (mul_ne_zero (mul_ne_zero (mul_ne_zero (hne (by norm_num)) (hne (by norm_num)))
                (hne (by norm_num))) (hne (by norm_num)))

    lemma norm_nomeQuotient_sub_one_le {q : ℂ} (hq : ‖q‖ ≤ 3 / 10) :
            ‖nomeQuotient q - 1‖ ≤ 103 / 100 := by
        obtain ⟨hN, hD⟩ := norm_nome_sub_one_large hq
        have hD' := (norm_le_of_sub_one hD).2
        have hD0 : 0 < ‖nomeDenominator q‖ := by linarith
        have hD1 : nomeDenominator q ≠ 0 := norm_pos_iff.mp hD0
        have e : nomeQuotient q - 1
                = ((nomeNumerator q - 1) - (nomeDenominator q - 1)) / nomeDenominator q := by
            rw [nomeQuotient]
            field_simp
            ring
        have h1 := norm_sub_le (nomeNumerator q - 1) (nomeDenominator q - 1)
        rw [e, norm_div, div_le_iff₀ hD0]
        nlinarith

    lemma norm_deriv_nomeQuotient_le {q : ℂ} (hq : ‖q‖ < 3 / 25) :
            ‖deriv nomeQuotient q‖ ≤ 103 / 100 / (9 / 50) := by
        have hsub : closedBall q (9 / 50) ⊆ ball (0 : ℂ) 1 := by
            intro z hz
            have h1 := mem_closedBall.mp hz
            rw [dist_eq_norm] at h1
            have h2 := norm_add_le (z - q) q
            rw [sub_add_cancel] at h2
            rw [mem_ball_zero_iff]
            linarith
        have hd : DifferentiableOn ℂ (fun z ↦ nomeQuotient z - 1) (ball (0 : ℂ) 1) := fun z hz ↦
            ((differentiableAt_nomeQuotient
                (mem_ball_zero_iff.mp hz)).sub_const 1).differentiableWithinAt
        have h := Complex.norm_deriv_le_of_forall_mem_sphere_norm_le (c := q) (R := 9 / 50)
            (C := 103 / 100) (f := fun z ↦ nomeQuotient z - 1) (by norm_num)
            (hd.diffContOnCl_ball hsub) (fun z hz ↦ by
                have h1 := mem_sphere.mp hz
                rw [dist_eq_norm] at h1
                have h2 := norm_add_le (z - q) q
                rw [sub_add_cancel] at h2
                exact norm_nomeQuotient_sub_one_le (by linarith))
        rwa [deriv_sub_const] at h

    lemma deriv_nome_ne_zero {q : ℂ} (hq : ‖q‖ < 3 / 25) :
            deriv levelThirtyEtaQuotientNome q ≠ 0 := by
        have hq1 : ‖q‖ < 1 := by linarith
        have hP := (differentiableAt_nomeQuotient hq1).hasDerivAt
        have hw : HasDerivAt levelThirtyEtaQuotientNome
                (1 * nomeQuotient q + q * deriv nomeQuotient q) q := by
            have h := (hasDerivAt_id q).mul hP
            refine h.congr_of_eventuallyEq (Eventually.of_forall fun z ↦ ?_)
            rw [levelThirtyEtaQuotientNome_eq]
            rfl
        rw [hw.deriv, one_mul]
        obtain ⟨hN, hD⟩ := norm_nome_sub_one_small hq.le
        have hN' := (norm_le_of_sub_one hN).2
        have hD' := (norm_le_of_sub_one hD).1
        have hD0 : 0 < ‖nomeDenominator q‖ := by linarith [(norm_le_of_sub_one hD).2]
        have hPn : (81 / 100 : ℝ) ≤ ‖nomeQuotient q‖ := by
            rw [nomeQuotient, norm_div, le_div_iff₀ hD0]
            nlinarith
        have hP' := norm_deriv_nomeQuotient_le hq
        have h2 : ‖q * deriv nomeQuotient q‖ ≤ 3 / 25 * (103 / 100 / (9 / 50)) := by
            rw [norm_mul]
            exact mul_le_mul hq.le hP' (norm_nonneg _) (by norm_num)
        intro h0
        have h3 : nomeQuotient q = -(q * deriv nomeQuotient q) := by linear_combination h0
        have h4 := congrArg norm h3
        rw [norm_neg] at h4
        have h5 : (3 / 25 * (103 / 100 / (9 / 50)) : ℝ) < 81 / 100 := by norm_num
        linarith

    lemma deriv_hauptmodul_ne_zero {q : ℂ} (hq : ‖q‖ < 3 / 25) :
            deriv levelThirtyHauptmodulNome q ≠ 0 := by
        have hq1 : ‖q‖ < 1 := by linarith
        have hw1 : ‖levelThirtyEtaQuotientNome q‖ < 1 :=
            lt_of_le_of_lt (norm_nome_le hq) (by norm_num)
        have h1 := one_sub_ne_zero_of_norm_lt_one hw1
        have hw := (differentiableAt_levelThirtyEtaQuotientNome hq1).hasDerivAt
        have hX : HasDerivAt levelThirtyHauptmodulNome
                ((deriv levelThirtyEtaQuotientNome q * (1 - levelThirtyEtaQuotientNome q) ^ 2
                    - levelThirtyEtaQuotientNome q
                        * (2 * (1 - levelThirtyEtaQuotientNome q) ^ (2 - 1)
                            * (0 - deriv levelThirtyEtaQuotientNome q)))
                    / ((1 - levelThirtyEtaQuotientNome q) ^ 2) ^ 2) q :=
            hw.div (((hasDerivAt_const q (1 : ℂ)).sub hw).pow 2) (pow_ne_zero 2 h1)
        rw [hX.deriv]
        have h2 : 1 + levelThirtyEtaQuotientNome q ≠ 0 := by
            intro h0
            have h3 : levelThirtyEtaQuotientNome q = -1 := by linear_combination h0
            rw [h3, norm_neg, norm_one] at hw1
            exact lt_irrefl 1 hw1
        have e : deriv levelThirtyEtaQuotientNome q * (1 - levelThirtyEtaQuotientNome q) ^ 2
                - levelThirtyEtaQuotientNome q * (2 * (1 - levelThirtyEtaQuotientNome q) ^ (2 - 1)
                    * (0 - deriv levelThirtyEtaQuotientNome q))
                = deriv levelThirtyEtaQuotientNome q * (1 - levelThirtyEtaQuotientNome q)
                    * (1 + levelThirtyEtaQuotientNome q) := by
            norm_num
            ring
        rw [e]
        exact div_ne_zero (mul_ne_zero (mul_ne_zero (deriv_nome_ne_zero hq) h1) h2)
            (pow_ne_zero 2 (pow_ne_zero 2 h1))



    /- #### [9.1.5]  Nome: |q0| = e^(−π √105/15) < 3/25 -/

    lemma norm_complexMultiplicationNome_lt : ‖complexMultiplicationNome‖ < 3 / 25 := by
        have hre : (2 * π * I * complexMultiplicationPoint).re = -(π * Real.sqrt 105 / 15) := by
            simp only [complexMultiplicationPoint]
            simp
            ring
        rw [complexMultiplicationNome, Complex.norm_exp, hre, Real.exp_neg]
        have h1 : (10.24 : ℝ) < Real.sqrt 105 := by
            rw [Real.lt_sqrt (by norm_num)]
            norm_num
        have h2 := Real.pi_gt_d2
        have h3 : (2.14 : ℝ) ≤ π * Real.sqrt 105 / 15 := by nlinarith
        have h4 : rexp 2.14 ≤ rexp (π * Real.sqrt 105 / 15) := Real.exp_le_exp.mpr h3
        have h5 : rexp 2.14 = rexp 1 * rexp 1 * rexp 0.14 := by
            rw [← Real.exp_add, ← Real.exp_add]
            norm_num
        have h6 := Real.exp_one_gt_d9
        have h7 := Real.add_one_le_exp (0.14 : ℝ)
        have h8 : (25 / 3 : ℝ) < rexp 1 * rexp 1 * rexp 0.14 := by
            have h9 : (2.718 : ℝ) < rexp 1 := lt_trans (by norm_num) h6
            have h10 : (2.718 : ℝ) * 2.718 < rexp 1 * rexp 1 :=
                mul_lt_mul h9 h9.le (by norm_num) (by positivity)
            nlinarith
        have h9 : (25 / 3 : ℝ) < rexp (π * Real.sqrt 105 / 15) := by linarith
        rw [inv_lt_comm₀ (by positivity) (by norm_num)]
        linarith



    /- #### [9.1.6]  Continuation: q X′ = X √G(X) F30(X) extends from a small disc to |q| < 3/25 -/

    def LocalParametrization : Prop :=
        ∃ ε : ℝ, 0 < ε ∧ ∀ q : ℂ, ‖q‖ < ε →
            q * deriv levelThirtyHauptmodulNome q
                = levelThirtyHauptmodulNome q * levelThirtyRoot (levelThirtyHauptmodulNome q)
                    * levelThirtyFunction (levelThirtyHauptmodulNome q)

    lemma levelThirtyFunction_zero : levelThirtyFunction 0 = 1 := by
        rw [levelThirtyFunction, tsum_eq_single 0 fun n hn ↦ by
            rw [zero_pow hn, mul_zero]]
        simp [levelThirtyCoefficient]

    lemma levelThirtyHauptmodulNome_zero : levelThirtyHauptmodulNome 0 = 0 := by
        simp [levelThirtyHauptmodulNome, levelThirtyEtaQuotientNome]

    lemma modularParametrization_of_local (hconv : LevelThirtyConvergence)
            (hloc : LocalParametrization) : ModularParametrization := by
        obtain ⟨ε, hε, hloc⟩ := hloc
        have hb : ∀ q ∈ ball (0 : ℂ) (3 / 25), ‖q‖ < 1 ∧ ‖levelThirtyEtaQuotientNome q‖ < 1
                ∧ ‖levelThirtyHauptmodulNome q‖ < 1 / 5 := fun q hq ↦
            ⟨by linarith [mem_ball_zero_iff.mp hq],
                lt_of_le_of_lt (norm_nome_le (mem_ball_zero_iff.mp hq)) (by norm_num),
                norm_hauptmodul_lt (mem_ball_zero_iff.mp hq)⟩
        have hXd : DifferentiableOn ℂ levelThirtyHauptmodulNome (ball (0 : ℂ) (3 / 25)) :=
            fun q hq ↦ (differentiableAt_levelThirtyHauptmodulNome (hb q hq).1
                (hb q hq).2.1).differentiableWithinAt
        have hFd : ∀ X : ℂ, ‖X‖ < 1 / 5 → DifferentiableAt ℂ levelThirtyFunction X := fun X hX ↦
            (hasDerivAt_tsum_pow _ hconv hX).2.differentiableAt
        have h1 : DifferentiableOn ℂ (fun q ↦ q * deriv levelThirtyHauptmodulNome q)
                (ball (0 : ℂ) (3 / 25)) :=
            differentiableOn_id.mul (hXd.deriv isOpen_ball)
        have h2 : DifferentiableOn ℂ (fun q ↦ levelThirtyHauptmodulNome q
                * levelThirtyRoot (levelThirtyHauptmodulNome q)
                * levelThirtyFunction (levelThirtyHauptmodulNome q)) (ball (0 : ℂ) (3 / 25)) :=
            fun q hq ↦ by
                have hX := hXd.differentiableAt (isOpen_ball.mem_nhds hq)
                exact ((hX.mul ((differentiableAt_levelThirtyRoot (hb q hq).2.2).comp q hX)).mul
                    ((hFd _ (hb q hq).2.2).comp q hX)).differentiableWithinAt
        have heq := AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq
            ((Complex.analyticOnNhd_iff_differentiableOn isOpen_ball).mpr h1)
            ((Complex.analyticOnNhd_iff_differentiableOn isOpen_ball).mpr h2)
            (convex_ball (0 : ℂ) (3 / 25)).isPreconnected
            (mem_ball_self (by norm_num : (0 : ℝ) < 3 / 25))
            (Filter.eventually_of_mem (ball_mem_nhds (0 : ℂ) hε) fun q hq ↦
                hloc q (mem_ball_zero_iff.mp hq))
        refine ⟨3 / 25, norm_complexMultiplicationNome_lt, fun q hq ↦ ?_⟩
        have hq' : q ∈ ball (0 : ℂ) (3 / 25) := mem_ball_zero_iff.mpr hq
        obtain ⟨b1, b2, b3⟩ := hb q hq'
        have hrel := heq hq'
        refine ⟨b1, b2, b3, ?_, hrel⟩
        by_cases h0 : q = 0
        next =>
            rw [h0, levelThirtyHauptmodulNome_zero, levelThirtyFunction_zero]
            exact one_ne_zero
        next =>
            intro hF
            simp only at hrel
            rw [hF, mul_zero] at hrel
            exact mul_ne_zero h0 (deriv_hauptmodul_ne_zero hq) hrel
    end ParametrizationDisc



/- ### [9.2]  Towards Proposition 4.4: the Schwarzian form A(f), its covariance and growth -/

namespace SchwarzianForm
    open Complex Metric CongruenceSubgroup EtaMultiplier CuspGrowth
    open UpperHalfPlane hiding I
    open scoped MatrixGroups



    /- #### [9.2.1]  Polynomial identity: covariance of Φ = den(x)(2y₁y₃ − 3y₂²) − num(x) y₁^4 -/

    def listPolynomial {R : Type*} [CommRing R] (l : List (ℤ × ℕ)) (x : R) : R :=
        (l.map fun μ ↦ (μ.1 : R) * x ^ μ.2).sum

    def numeratorList : List (ℤ × ℕ) :=
        [(-1, 0), (6, 1), (-27, 2), (-50, 3), (-327, 4), (396, 5), (46, 6), (396, 7), (-327, 8),
            (-50, 9), (-27, 10), (6, 11), (-1, 12)]

    def denominatorList : List (ℤ × ℕ) :=
        [(1, 2), (-8, 3), (-8, 4), (116, 5), (40, 6), (-152, 7), (422, 8), (-152, 9), (40, 10),
            (116, 11), (-8, 12), (-8, 13), (1, 14)]

    def schwarzianPolynomial {R : Type*} [CommRing R] (x y₁ y₂ y₃ : R) : R :=
        listPolynomial denominatorList x * (((2 : ℤ) : R) * (y₁ * y₃) + ((-3 : ℤ) : R) * y₂ ^ 2)
            + ((-1 : ℤ) : R) * (listPolynomial numeratorList x * y₁ ^ 4)

    lemma schwarzianPolynomial_chain {R : Type*} [CommRing R] (x y₁ y₂ y₃ m₁ m₂ m₃ : R)
            (hm : 2 * m₁ * m₃ = 3 * m₂ ^ 2) :
            schwarzianPolynomial x (y₁ * m₁) (y₂ * m₁ ^ 2 + y₁ * m₂)
                (y₃ * m₁ ^ 3 + 3 * y₂ * m₁ * m₂ + y₁ * m₃)
                = m₁ ^ 4 * schwarzianPolynomial x y₁ y₂ y₃ := by
        unfold schwarzianPolynomial
        generalize listPolynomial denominatorList x = d
        generalize listPolynomial numeratorList x = n
        push_cast
        linear_combination (d * y₁ ^ 2) * hm

    noncomputable def schwarzianForm (f : ℂ → ℂ) (τ : ℂ) : ℂ :=
        schwarzianPolynomial (f τ) (deriv f τ) (deriv (deriv f) τ) (deriv (deriv (deriv f)) τ)



    /- #### [9.2.2]  Chain rule to order three: the derivatives (f ∘ m)′, (f ∘ m)″ and (f ∘ m)‴ -/

    lemma deriv_comp_three {U V : Set ℂ} (hU : IsOpen U) (hV : IsOpen V) {f m m₁ m₂ m₃ : ℂ → ℂ}
            (hf : DifferentiableOn ℂ f V) (hmV : Set.MapsTo m U V)
            (h1 : ∀ τ ∈ U, HasDerivAt m (m₁ τ) τ) (h2 : ∀ τ ∈ U, HasDerivAt m₁ (m₂ τ) τ)
            (h3 : ∀ τ ∈ U, HasDerivAt m₂ (m₃ τ) τ) {τ : ℂ} (hτ : τ ∈ U) :
            deriv (fun σ ↦ f (m σ)) τ = deriv f (m τ) * m₁ τ
            ∧ deriv (deriv (fun σ ↦ f (m σ))) τ
                = deriv (deriv f) (m τ) * m₁ τ ^ 2 + deriv f (m τ) * m₂ τ
            ∧ deriv (deriv (deriv (fun σ ↦ f (m σ)))) τ
                = deriv (deriv (deriv f)) (m τ) * m₁ τ ^ 3
                    + 3 * deriv (deriv f) (m τ) * m₁ τ * m₂ τ + deriv f (m τ) * m₃ τ := by
        have hf1 : DifferentiableOn ℂ (deriv f) V := hf.deriv hV
        have hf2 : DifferentiableOn ℂ (deriv (deriv f)) V := hf1.deriv hV
        have d0 : ∀ σ ∈ U, HasDerivAt f (deriv f (m σ)) (m σ) := fun σ hσ ↦
            (hf.differentiableAt (hV.mem_nhds (hmV hσ))).hasDerivAt
        have d1 : ∀ σ ∈ U, HasDerivAt (deriv f) (deriv (deriv f) (m σ)) (m σ) := fun σ hσ ↦
            (hf1.differentiableAt (hV.mem_nhds (hmV hσ))).hasDerivAt
        have d2 : ∀ σ ∈ U, HasDerivAt (deriv (deriv f)) (deriv (deriv (deriv f)) (m σ)) (m σ) :=
            fun σ hσ ↦ (hf2.differentiableAt (hV.mem_nhds (hmV hσ))).hasDerivAt
        have A1 : ∀ σ ∈ U, HasDerivAt (fun ρ ↦ f (m ρ)) (deriv f (m σ) * m₁ σ) σ := fun σ hσ ↦
            (d0 σ hσ).comp σ (h1 σ hσ)
        have B1 : ∀ σ ∈ U, HasDerivAt (fun ρ ↦ deriv f (m ρ)) (deriv (deriv f) (m σ) * m₁ σ) σ :=
            fun σ hσ ↦ (d1 σ hσ).comp σ (h1 σ hσ)
        have B2 : ∀ σ ∈ U, HasDerivAt (fun ρ ↦ deriv (deriv f) (m ρ))
                (deriv (deriv (deriv f)) (m σ) * m₁ σ) σ := fun σ hσ ↦ (d2 σ hσ).comp σ (h1 σ hσ)
        have E1 : ∀ σ ∈ U, deriv (fun ρ ↦ f (m ρ)) =ᶠ[𝓝 σ] fun ρ ↦ deriv f (m ρ) * m₁ ρ :=
            fun σ hσ ↦ Filter.eventually_of_mem (hU.mem_nhds hσ) fun ρ hρ ↦ (A1 ρ hρ).deriv
        have A2 : ∀ σ ∈ U, HasDerivAt (fun ρ ↦ deriv f (m ρ) * m₁ ρ)
                (deriv (deriv f) (m σ) * m₁ σ * m₁ σ + deriv f (m σ) * m₂ σ) σ := fun σ hσ ↦
            (B1 σ hσ).mul (h2 σ hσ)
        have E2 : ∀ σ ∈ U, deriv (deriv (fun ρ ↦ f (m ρ)))
                =ᶠ[𝓝 σ] fun ρ ↦ deriv (deriv f) (m ρ) * m₁ ρ * m₁ ρ + deriv f (m ρ) * m₂ ρ :=
            fun σ hσ ↦ Filter.eventually_of_mem (hU.mem_nhds hσ) fun ρ hρ ↦ by
                rw [(E1 ρ hρ).deriv_eq]
                exact (A2 ρ hρ).deriv
        have A3 : HasDerivAt
                (fun ρ ↦ deriv (deriv f) (m ρ) * m₁ ρ * m₁ ρ + deriv f (m ρ) * m₂ ρ)
                ((deriv (deriv (deriv f)) (m τ) * m₁ τ * m₁ τ + deriv (deriv f) (m τ) * m₂ τ) * m₁ τ
                    + deriv (deriv f) (m τ) * m₁ τ * m₂ τ
                    + (deriv (deriv f) (m τ) * m₁ τ * m₂ τ + deriv f (m τ) * m₃ τ)) τ :=
            (((B2 τ hτ).mul (h2 τ hτ)).mul (h2 τ hτ)).add ((B1 τ hτ).mul (h3 τ hτ))
        refine ⟨(A1 τ hτ).deriv, ?_, ?_⟩
        next =>
            rw [(E1 τ hτ).deriv_eq, (A2 τ hτ).deriv]
            ring
        next =>
            rw [(E2 τ hτ).deriv_eq, A3.deriv]
            ring



    /- #### [9.2.3]  Covariance: A(f ∘ γ)(τ) = (cτ + d)^(−8) A(f)(γτ) for γ in SL(2, ℤ) -/

    lemma hasDerivAt_inv_automorphyFactor (γ : SL(2, ℤ)) {τ : ℂ} (hτ : 0 < τ.im) (n : ℕ) :
            HasDerivAt (fun σ ↦ (automorphyFactor γ σ)⁻¹ ^ (n + 1))
                (-((n + 1 : ℕ) : ℂ) * (γ 1 0 : ℂ) * (automorphyFactor γ τ)⁻¹ ^ (n + 2)) τ := by
        have hj := automorphyFactor_ne_zero γ hτ
        have h0 : HasDerivAt (fun σ : ℂ ↦ (γ 1 0 : ℂ) * σ + γ 1 1) (γ 1 0 : ℂ) τ := by
            simpa using ((hasDerivAt_id τ).const_mul (γ 1 0 : ℂ)).add_const (γ 1 1 : ℂ)
        have h1 : HasDerivAt (fun σ ↦ (automorphyFactor γ σ)⁻¹)
                (-(γ 1 0 : ℂ) / automorphyFactor γ τ ^ 2) τ := h0.inv hj
        have h2 := h1.pow (n + 1)
        refine h2.congr_deriv ?_
        rw [Nat.add_sub_cancel]
        ring

    lemma hasDerivAt_moebiusTransformation (γ : SL(2, ℤ)) {τ : ℂ} (hτ : 0 < τ.im) :
            HasDerivAt (moebiusTransformation γ) ((automorphyFactor γ τ)⁻¹ ^ 2) τ := by
        have hj := automorphyFactor_ne_zero γ hτ
        have hdet : (γ 0 0 : ℂ) * γ 1 1 - γ 0 1 * γ 1 0 = 1 := by
            exact_mod_cast congrArg (Int.cast : ℤ → ℂ) (ExactInvariance.det_eq_one γ)
        have hn : HasDerivAt (fun σ : ℂ ↦ (γ 0 0 : ℂ) * σ + γ 0 1) (γ 0 0 : ℂ) τ := by
            simpa using ((hasDerivAt_id τ).const_mul (γ 0 0 : ℂ)).add_const (γ 0 1 : ℂ)
        have hd : HasDerivAt (fun σ : ℂ ↦ (γ 1 0 : ℂ) * σ + γ 1 1) (γ 1 0 : ℂ) τ := by
            simpa using ((hasDerivAt_id τ).const_mul (γ 1 0 : ℂ)).add_const (γ 1 1 : ℂ)
        have h := hn.div hd hj
        refine h.congr_deriv ?_
        simp only [automorphyFactor] at hj ⊢
        field_simp
        linear_combination hdet

    lemma schwarzianForm_moebiusTransformation (γ : SL(2, ℤ)) {f : ℂ → ℂ}
            (hf : DifferentiableOn ℂ f {z : ℂ | 0 < z.im}) {τ : ℂ} (hτ : 0 < τ.im) :
            schwarzianForm (fun σ ↦ f (moebiusTransformation γ σ)) τ
                = (automorphyFactor γ τ)⁻¹ ^ 8 * schwarzianForm f (moebiusTransformation γ τ) := by
        have hU : IsOpen {z : ℂ | 0 < z.im} := isOpen_lt continuous_const Complex.continuous_im
        obtain ⟨e1, e2, e3⟩ := deriv_comp_three hU hU (m := moebiusTransformation γ)
            (m₁ := fun σ ↦ (automorphyFactor γ σ)⁻¹ ^ 2)
            (m₂ := fun σ ↦ -2 * (γ 1 0 : ℂ) * (automorphyFactor γ σ)⁻¹ ^ 3)
            (m₃ := fun σ ↦ 6 * (γ 1 0 : ℂ) ^ 2 * (automorphyFactor γ σ)⁻¹ ^ 4) hf
            (fun σ hσ ↦ moebiusTransformation_im_pos γ hσ) (fun σ hσ ↦ hasDerivAt_moebiusTransformation γ hσ)
            (fun σ hσ ↦ (hasDerivAt_inv_automorphyFactor γ hσ 1).congr_deriv (by
                push_cast
                ring))
            (fun σ hσ ↦ ((hasDerivAt_inv_automorphyFactor γ hσ 2).const_mul
                (-2 * (γ 1 0 : ℂ))).congr_deriv (by
                    push_cast
                    ring)) hτ
        unfold schwarzianForm
        rw [e1, e2, e3, schwarzianPolynomial_chain _ _ _ _ _ _ _ (by ring)]
        ring



    /- #### [9.2.4]  Change of variable: A(F ∘ q)(τ) = (2πi)^4 Φ(F, DF, D²F, D³F)(q), D = q d/dq -/

    noncomputable def eulerDerivative (F : ℂ → ℂ) (q : ℂ) : ℂ := q * deriv F q

    lemma eulerDerivative_iterate {F : ℂ → ℂ} (hF : DifferentiableOn ℂ F (ball (0 : ℂ) 1))
            {q : ℂ} (hq : q ∈ ball (0 : ℂ) 1) :
            eulerDerivative (eulerDerivative F) q = q * deriv F q + q ^ 2 * deriv (deriv F) q
            ∧ eulerDerivative (eulerDerivative (eulerDerivative F)) q
                = q * deriv F q + 3 * q ^ 2 * deriv (deriv F) q
                    + q ^ 3 * deriv (deriv (deriv F)) q := by
        have hF1 : DifferentiableOn ℂ (deriv F) (ball (0 : ℂ) 1) := hF.deriv isOpen_ball
        have hF2 : DifferentiableOn ℂ (deriv (deriv F)) (ball (0 : ℂ) 1) := hF1.deriv isOpen_ball
        have d1 : ∀ z ∈ ball (0 : ℂ) 1, HasDerivAt (deriv F) (deriv (deriv F) z) z := fun z hz ↦
            (hF1.differentiableAt (isOpen_ball.mem_nhds hz)).hasDerivAt
        have d2 : ∀ z ∈ ball (0 : ℂ) 1,
                HasDerivAt (deriv (deriv F)) (deriv (deriv (deriv F)) z) z := fun z hz ↦
            (hF2.differentiableAt (isOpen_ball.mem_nhds hz)).hasDerivAt
        have A1 : ∀ z ∈ ball (0 : ℂ) 1, HasDerivAt (eulerDerivative F)
                (1 * deriv F z + z * deriv (deriv F) z) z := fun z hz ↦
            (hasDerivAt_id z).mul (d1 z hz)
        have E1 : ∀ z ∈ ball (0 : ℂ) 1, eulerDerivative (eulerDerivative F)
                =ᶠ[𝓝 z] fun y ↦ y * (1 * deriv F y + y * deriv (deriv F) y) := fun z hz ↦
            Filter.eventually_of_mem (isOpen_ball.mem_nhds hz) fun y hy ↦ by
                rw [eulerDerivative, (A1 y hy).deriv]
        have A2 : HasDerivAt (fun y ↦ y * (1 * deriv F y + y * deriv (deriv F) y))
                (1 * (1 * deriv F q + q * deriv (deriv F) q)
                    + q * (1 * deriv (deriv F) q
                        + (1 * deriv (deriv F) q + q * deriv (deriv (deriv F)) q))) q :=
            (hasDerivAt_id q).mul (((d1 q hq).const_mul 1).add ((hasDerivAt_id q).mul (d2 q hq)))
        constructor
        next =>
            rw [eulerDerivative, (A1 q hq).deriv]
            ring
        next =>
            rw [eulerDerivative, (E1 q hq).deriv_eq, A2.deriv]
            ring

    lemma hasDerivAt_exp_mul (c : ℂ) (τ : ℂ) :
            HasDerivAt (fun σ ↦ c * cexp (2 * π * I * σ))
                (2 * π * I * c * cexp (2 * π * I * τ)) τ := by
        have h := (((hasDerivAt_id τ).const_mul (2 * π * I : ℂ)).cexp).const_mul c
        simp only [id, mul_one] at h
        exact h.congr_deriv (by ring)

    lemma schwarzianForm_exp {F : ℂ → ℂ} (hF : DifferentiableOn ℂ F (ball (0 : ℂ) 1)) {τ : ℂ}
            (hτ : 0 < τ.im) :
            schwarzianForm (fun σ ↦ F (cexp (2 * π * I * σ))) τ
                = (2 * π * I) ^ 4 * schwarzianPolynomial (F (cexp (2 * π * I * τ)))
                    (eulerDerivative F (cexp (2 * π * I * τ)))
                    (eulerDerivative (eulerDerivative F) (cexp (2 * π * I * τ)))
                    (eulerDerivative (eulerDerivative (eulerDerivative F))
                        (cexp (2 * π * I * τ))) := by
        have hU : IsOpen {z : ℂ | 0 < z.im} := isOpen_lt continuous_const Complex.continuous_im
        have hmaps : Set.MapsTo (fun σ : ℂ ↦ cexp (2 * π * I * σ)) {z : ℂ | 0 < z.im}
                (ball (0 : ℂ) 1) := fun σ hσ ↦ by
            have hσ' : 0 < σ.im := hσ
            rw [mem_ball_zero_iff, Complex.norm_exp]
            have e : (2 * π * I * σ).re = -(2 * π * σ.im) := by simp
            rw [e, ← Real.exp_zero]
            apply Real.exp_lt_exp.mpr
            have := Real.pi_pos
            nlinarith
        have hq := hmaps hτ
        obtain ⟨e1, e2, e3⟩ := deriv_comp_three hU isOpen_ball
            (m := fun σ ↦ cexp (2 * π * I * σ))
            (m₁ := fun σ ↦ (2 * π * I) * cexp (2 * π * I * σ))
            (m₂ := fun σ ↦ (2 * π * I) ^ 2 * cexp (2 * π * I * σ))
            (m₃ := fun σ ↦ (2 * π * I) ^ 3 * cexp (2 * π * I * σ)) hF hmaps
            (fun σ _ ↦ by simpa using hasDerivAt_exp_mul 1 σ)
            (fun σ _ ↦ (hasDerivAt_exp_mul (2 * π * I) σ).congr_deriv (by ring))
            (fun σ _ ↦ (hasDerivAt_exp_mul ((2 * π * I) ^ 2) σ).congr_deriv (by ring)) hτ
        obtain ⟨i2, i3⟩ := eulerDerivative_iterate hF hq
        unfold schwarzianForm
        rw [e1, e2, e3, i2, i3, ← schwarzianPolynomial_chain _ _ _ _ (2 * π * I) 0 0 (by ring)]
        congr 1 <;> simp only [eulerDerivative] <;> ring



    /- #### [9.2.5]  Agreement to order n: it passes from F and A to q F′ and X A′ -/

    lemma approx_eulerDerivative {F : ℂ → ℂ} {A : Polynomial ℤ} {n : ℕ}
            (hF : SeriesCheck.Approx F A n) (hd : DifferentiableOn ℂ F (ball (0 : ℂ) 1)) :
            SeriesCheck.Approx (eulerDerivative F) (Polynomial.X * Polynomial.derivative A) n := by
        obtain ⟨C, hC⟩ := Asymptotics.IsBigO.bound hF
        obtain ⟨ρ, hρ, hb⟩ := Metric.eventually_nhds_iff.mp hC
        have hG : DifferentiableOn ℂ (fun q ↦ F q - Polynomial.aeval q A) (ball (0 : ℂ) 1) :=
            hd.sub (Polynomial.differentiable_aeval A).differentiableOn
        refine Asymptotics.IsBigO.of_bound (|C| * 2 ^ n) ?_
        filter_upwards [ball_mem_nhds (0 : ℂ) (show (0 : ℝ) < min ρ 1 / 2 by positivity)] with q hq
        have hq' : ‖q‖ < min ρ 1 / 2 := mem_ball_zero_iff.mp hq
        have hq1 : q ∈ ball (0 : ℂ) 1 := by
            rw [mem_ball_zero_iff]
            linarith [min_le_right ρ 1, norm_nonneg q]
        have e : eulerDerivative F q - Polynomial.aeval q (Polynomial.X * Polynomial.derivative A)
                = q * deriv (fun z ↦ F z - Polynomial.aeval z A) q := by
            have h1 := deriv_sub (hd.differentiableAt (isOpen_ball.mem_nhds hq1))
                (Polynomial.differentiable_aeval A).differentiableAt (x := q)
            have h2 : deriv (fun z ↦ F z - Polynomial.aeval z A) q
                    = deriv F q - Polynomial.aeval q (Polynomial.derivative A) := by
                rw [← Polynomial.deriv_aeval]
                exact h1
            rw [h2, eulerDerivative, map_mul, Polynomial.aeval_X]
            ring
        rw [e, norm_mul, norm_pow]
        rcases eq_or_ne q 0 with h0 | h0
        next =>
            rw [h0, norm_zero, zero_mul]
            positivity
        next =>
            have hr : 0 < ‖q‖ := norm_pos_iff.mpr h0
            have hsub : closedBall q ‖q‖ ⊆ ball (0 : ℂ) 1 := by
                intro z hz
                have h1 := mem_closedBall.mp hz
                rw [dist_eq_norm] at h1
                have h2 := norm_add_le (z - q) q
                rw [sub_add_cancel] at h2
                rw [mem_ball_zero_iff]
                linarith [min_le_right ρ 1]
            have hsph : ∀ z ∈ sphere q ‖q‖,
                    ‖F z - Polynomial.aeval z A‖ ≤ |C| * (2 * ‖q‖) ^ n := by
                intro z hz
                have h1 := mem_sphere.mp hz
                rw [dist_eq_norm] at h1
                have h2 := norm_add_le (z - q) q
                rw [sub_add_cancel] at h2
                have h3 : ‖z‖ ≤ 2 * ‖q‖ := by linarith
                have h4 := hb (y := z) (by
                    rw [dist_zero_right]
                    linarith [min_le_left ρ 1])
                rw [norm_pow] at h4
                calc ‖F z - Polynomial.aeval z A‖ ≤ C * ‖z‖ ^ n := h4
                    _ ≤ |C| * ‖z‖ ^ n :=
                        mul_le_mul_of_nonneg_right (le_abs_self C) (by positivity)
                    _ ≤ |C| * (2 * ‖q‖) ^ n :=
                        mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg z) h3 n)
                            (abs_nonneg C)
            have h5 := Complex.norm_deriv_le_of_forall_mem_sphere_norm_le hr
                (hG.diffContOnCl_ball hsub) hsph
            calc ‖q‖ * ‖deriv (fun z ↦ F z - Polynomial.aeval z A) q‖
                _ ≤ ‖q‖ * (|C| * (2 * ‖q‖) ^ n / ‖q‖) :=
                    mul_le_mul_of_nonneg_left h5 hr.le
                _ = |C| * 2 ^ n * ‖q‖ ^ n := by
                    field_simp
                    ring

    lemma polyFrom_succ (j : ℕ) : ∀ (l : List ℤ) (s : ℕ),
            SeriesCheck.polyFrom (j + 1) s l
                = Polynomial.X * Polynomial.derivative (SeriesCheck.polyFrom j s l)
        | [], _ => by simp [SeriesCheck.polyFrom]
        | c :: l, s => by
            rw [SeriesCheck.polyFrom, SeriesCheck.polyFrom, polyFrom_succ j l (s + 1), map_add,
                mul_add, Polynomial.derivative_C_mul_X_pow]
            congr 1
            rcases Nat.eq_zero_or_pos s with h0 | h0
            next =>
                rw [h0]
                simp
            next =>
                obtain ⟨t, rfl⟩ := Nat.exists_eq_succ_of_ne_zero h0.ne'
                rw [Nat.succ_sub_one, ← mul_assoc, mul_comm Polynomial.X, mul_assoc, ← pow_succ']
                congr 2
                push_cast
                ring



    /- #### [9.2.6]  Agreement to order 113: w(q) and the polynomial of its first coefficients -/

    def nomeCoefficients : List ℤ :=
        [0, 1, -1, -2, 2, -1, 1, 4, -5, -2, 5, 0, -2, 3, -6, -7, 16, -1, -11, 15, -12, -7, 24,
            -17, -11, 24, -10, -14, 30, -14, -25, 60, -31, -51, 74, -39, -20, 98, -80, -55, 117,
            -38, -58, 120, -92, -109, 238, -77, -152, 253, -165, -120, 344, -210, -173, 373,
            -178, -214, 442, -240, -304, 680, -336, -472, 806, -423, -336, 1003, -680, -555,
            1170, -490, -611, 1278, -810, -917, 1972, -817, -1198, 2176, -1286, -1091, 2758,
            -1599, -1438, 3066, -1522, -1719, 3568, -1916, -2245, 4887, -2430, -3091, 5674,
            -3000, -2681, 6824, -4193, -3753, 7878, -3628, -4194, 8788, -5130, -5648, 12018,
            -5491, -7052, 13430, -7560, -6907, 16334]

    def nomeCheck : SeriesCheck.QExpr :=
        .add (.shift 1 (DegreeSevenSeries.numerator 113 1))
            (.scale (-1) (.mul (.dpoly 0 nomeCoefficients) (DegreeSevenSeries.denominator 113 1)))

    lemma nomeCheck_isBigO : nomeCheck.toFun =O[𝓝 0] fun q : ℂ ↦ q ^ 113 :=
        SeriesCheck.QExpr.isBigO_of_check (K := 640) (by decide +kernel) (by decide +kernel)
            (by decide +kernel)

    lemma approx_nome : SeriesCheck.Approx levelThirtyEtaQuotientNome
            (SeriesCheck.polyFrom 0 0 nomeCoefficients) 113 := by
        have hD : Tendsto (fun q : ℂ ↦ (ParametrizationDisc.nomeDenominator q)⁻¹) (𝓝 0)
                (𝓝 1⁻¹) := by
            have hc : ContinuousAt ParametrizationDisc.nomeDenominator 0 := by
                have hP : ∀ {δ : ℕ}, δ ≠ 0 →
                        ContinuousAt (fun q : ℂ ↦ eulerFunctionTprod (q ^ δ)) 0 := fun hδ ↦
                    (differentiableAt_eulerFunctionTprod_pow (q := 0) (by simp) hδ).continuousAt
                exact (((hP (by norm_num)).mul (hP (by norm_num))).mul (hP (by norm_num))).mul
                    (hP (by norm_num))
            have h1 : ParametrizationDisc.nomeDenominator 0 = 1 := by
                simp [ParametrizationDisc.nomeDenominator, CuspGrowth.eulerFunctionTprod_zero]
            have ht : Tendsto ParametrizationDisc.nomeDenominator (𝓝 0) (𝓝 1) := by
                have h2 := hc.tendsto
                rwa [h1] at h2
            exact ht.inv₀ one_ne_zero
        have h := (nomeCheck_isBigO.mul (hD.isBigO_one ℂ)).congr_right fun q ↦ mul_one _
        refine h.congr' ?_ Filter.EventuallyEq.rfl
        filter_upwards [ball_mem_nhds (0 : ℂ) one_pos] with q hq
        have hq1 : ‖q‖ < 1 := mem_ball_zero_iff.mp hq
        have h3 : eulerFunctionTprod (q ^ 3) ≠ 0 := eulerFunctionTprod_pow_ne_zero hq1 (by norm_num)
        have h5 : eulerFunctionTprod (q ^ 5) ≠ 0 := eulerFunctionTprod_pow_ne_zero hq1 (by norm_num)
        have h6 : eulerFunctionTprod (q ^ 6) ≠ 0 := eulerFunctionTprod_pow_ne_zero hq1 (by norm_num)
        have h10 : eulerFunctionTprod (q ^ 10) ≠ 0 := eulerFunctionTprod_pow_ne_zero hq1 (by norm_num)
        rw [ParametrizationDisc.levelThirtyEtaQuotientNome_eq, ParametrizationDisc.nomeQuotient]
        show (q ^ 1 * ((eulerFunctionTprod (q ^ 1) * eulerFunctionTprod (q ^ (2 * 1)))
                    * (eulerFunctionTprod (q ^ (15 * 1)) * eulerFunctionTprod (q ^ (30 * 1))))
                + ((-1 : ℤ) : ℂ) * (Polynomial.aeval q (SeriesCheck.polyFrom 0 0 nomeCoefficients)
                    * ((eulerFunctionTprod (q ^ (3 * 1)) * eulerFunctionTprod (q ^ (5 * 1)))
                        * (eulerFunctionTprod (q ^ (6 * 1)) * eulerFunctionTprod (q ^ (10 * 1))))))
                * (ParametrizationDisc.nomeDenominator q)⁻¹
            = q * (ParametrizationDisc.nomeNumerator q / ParametrizationDisc.nomeDenominator q)
                - Polynomial.aeval q (SeriesCheck.polyFrom 0 0 nomeCoefficients)
        simp only [ParametrizationDisc.nomeNumerator, ParametrizationDisc.nomeDenominator, pow_one,
            mul_one]
        field_simp
        push_cast
        ring



    /- #### [9.2.7]  Certificate: Φ(w, Dw, D²w, D³w) = O(q^113) at q = 0 -/

    lemma approx_intCast (c : ℤ) (n : ℕ) :
            SeriesCheck.Approx (fun _ ↦ ((c : ℤ) : ℂ)) ((c : ℤ) : Polynomial ℤ) n := by
        rw [← eq_intCast (Polynomial.C : ℤ →+* Polynomial ℤ) c]
        exact SeriesCheck.Approx.const c n

    lemma approx_listPolynomial {F : ℂ → ℂ} {A : Polynomial ℤ} {n : ℕ}
            (h : SeriesCheck.Approx F A n) (l : List (ℤ × ℕ)) :
            SeriesCheck.Approx (fun q ↦ listPolynomial l (F q)) (listPolynomial l A) n := by
        induction l with
        | nil =>
            simp only [listPolynomial, List.map_nil, List.sum_nil]
            simpa using approx_intCast 0 n
        | cons μ l ih =>
            simp only [listPolynomial, List.map_cons, List.sum_cons] at ih ⊢
            exact ((approx_intCast μ.1 n).mul (h.pow μ.2)).add ih

    lemma approx_schwarzianPolynomial {F₀ F₁ F₂ F₃ : ℂ → ℂ} {A₀ A₁ A₂ A₃ : Polynomial ℤ} {n : ℕ}
            (h0 : SeriesCheck.Approx F₀ A₀ n) (h1 : SeriesCheck.Approx F₁ A₁ n)
            (h2 : SeriesCheck.Approx F₂ A₂ n) (h3 : SeriesCheck.Approx F₃ A₃ n) :
            SeriesCheck.Approx (fun q ↦ schwarzianPolynomial (F₀ q) (F₁ q) (F₂ q) (F₃ q))
                (schwarzianPolynomial A₀ A₁ A₂ A₃) n :=
        ((approx_listPolynomial h0 denominatorList).mul
            (((approx_intCast 2 n).mul (h1.mul h3)).add
                ((approx_intCast (-3) n).mul (h2.pow 2)))).add
                ((approx_intCast (-1) n).mul
                    ((approx_listPolynomial h0 numeratorList).mul (h1.pow 4)))

    def listExpr (l : List (ℤ × ℕ)) (a : SeriesCheck.QExpr) : SeriesCheck.QExpr :=
        DegreeSevenSeries.sumExpr (l.map fun μ ↦ .scale μ.1 (.pow a μ.2))

    lemma toPoly_listExpr (l : List (ℤ × ℕ)) (a : SeriesCheck.QExpr) :
            (listExpr l a).toPoly = listPolynomial l a.toPoly := by
        induction l with
        | nil =>
            simp [listExpr, listPolynomial, DegreeSevenSeries.sumExpr, SeriesCheck.QExpr.toPoly]
        | cons μ l ih =>
            simp only [listExpr, listPolynomial, List.map_cons, List.sum_cons,
                DegreeSevenSeries.sumExpr, SeriesCheck.QExpr.toPoly] at ih ⊢
            rw [ih, eq_intCast]

    def schwarzianExpr (l : List ℤ) : SeriesCheck.QExpr :=
        .add (.mul (listExpr denominatorList (.dpoly 0 l))
                (.add (.scale 2 (.mul (.dpoly 1 l) (.dpoly 3 l)))
                    (.scale (-3) (.pow (.dpoly 2 l) 2))))
            (.scale (-1) (.mul (listExpr numeratorList (.dpoly 0 l)) (.pow (.dpoly 1 l) 4)))

    lemma toPoly_schwarzianExpr (l : List ℤ) :
            (schwarzianExpr l).toPoly = schwarzianPolynomial (SeriesCheck.polyFrom 0 0 l)
                (SeriesCheck.polyFrom 1 0 l) (SeriesCheck.polyFrom 2 0 l)
                (SeriesCheck.polyFrom 3 0 l) := by
        simp only [schwarzianExpr, schwarzianPolynomial, SeriesCheck.QExpr.toPoly, toPoly_listExpr,
            eq_intCast]

    lemma schwarzianExpr_dvd :
            Polynomial.X ^ 113 ∣ (schwarzianExpr nomeCoefficients).toPoly :=
        SeriesCheck.QExpr.dvd_of_check (K := 640) (by decide +kernel) (by decide +kernel)
            (by decide +kernel)

    lemma differentiableOn_eulerDerivative {F : ℂ → ℂ}
            (hF : DifferentiableOn ℂ F (ball (0 : ℂ) 1)) :
            DifferentiableOn ℂ (eulerDerivative F) (ball (0 : ℂ) 1) :=
        differentiableOn_id.mul (hF.deriv isOpen_ball)

    lemma schwarzianPolynomial_nome_isBigO :
            (fun q ↦ schwarzianPolynomial (levelThirtyEtaQuotientNome q)
                (eulerDerivative levelThirtyEtaQuotientNome q)
                (eulerDerivative (eulerDerivative levelThirtyEtaQuotientNome) q)
                (eulerDerivative (eulerDerivative (eulerDerivative levelThirtyEtaQuotientNome)) q))
                =O[𝓝 0] fun q : ℂ ↦ q ^ 113 := by
        have hW : DifferentiableOn ℂ levelThirtyEtaQuotientNome (ball (0 : ℂ) 1) := fun q hq ↦
            (differentiableAt_levelThirtyEtaQuotientNome
                (mem_ball_zero_iff.mp hq)).differentiableWithinAt
        have hW1 := differentiableOn_eulerDerivative hW
        have hW2 := differentiableOn_eulerDerivative hW1
        have a0 := approx_nome
        have a1 := approx_eulerDerivative a0 hW
        rw [← polyFrom_succ] at a1
        have a2 := approx_eulerDerivative a1 hW1
        rw [← polyFrom_succ] at a2
        have a3 := approx_eulerDerivative a2 hW2
        rw [← polyFrom_succ] at a3
        have h := approx_schwarzianPolynomial a0 a1 a2 a3
        rw [← toPoly_schwarzianExpr] at h
        exact h.isBigO_of_dvd schwarzianExpr_dvd



    /- #### [9.2.8]  Conclusion: |A(w)(τ)| ≤ C e^(−2π · 113 Im τ) for large Im τ -/

    lemma growthLE_schwarzianForm :
            GrowthLE (fun τ ↦ ‖schwarzianForm levelThirtyEtaQuotient τ‖) (-113) := by
        obtain ⟨C, hC⟩ := Asymptotics.IsBigO.bound schwarzianPolynomial_nome_isBigO
        obtain ⟨ρ, hρ, hb⟩ := Metric.eventually_nhds_iff.mp hC
        have hW : DifferentiableOn ℂ levelThirtyEtaQuotientNome (ball (0 : ℂ) 1) := fun q hq ↦
            (differentiableAt_levelThirtyEtaQuotientNome
                (mem_ball_zero_iff.mp hq)).differentiableWithinAt
        refine ⟨(2 * π) ^ 4 * (|C| + 1), max 1 (-Real.log ρ / (2 * π) + 1), by positivity,
            fun τ hτ ↦ ?_⟩
        have hτ1 : 1 ≤ τ.im := (le_max_left _ _).trans hτ
        have hτ0 : 0 < τ.im := by linarith
        have hqn : ‖cexp (2 * π * I * τ)‖ = rexp (-(2 * π * τ.im)) := by
            rw [Complex.norm_exp]
            congr 1
            simp
        have hqlt : ‖cexp (2 * π * I * τ)‖ < ρ := by
            rw [hqn, ← Real.lt_log_iff_exp_lt hρ]
            have h1 : -Real.log ρ / (2 * π) < τ.im := by
                have := (le_max_right _ _).trans hτ
                linarith
            rw [div_lt_iff₀ (by positivity)] at h1
            linarith
        have hG := hb (y := cexp (2 * π * I * τ)) (by rwa [dist_zero_right])
        have hfun : levelThirtyEtaQuotient
                = fun σ ↦ levelThirtyEtaQuotientNome (cexp (2 * π * I * σ)) :=
            funext levelThirtyEtaQuotient_eq_nome
        have h2π : ‖(2 * π * I : ℂ) ^ 4‖ = (2 * π) ^ 4 := by
            rw [norm_pow, norm_mul, norm_mul, Complex.norm_I, mul_one, Complex.norm_ofNat,
                Complex.norm_real, Real.norm_of_nonneg Real.pi_pos.le]
        show ‖schwarzianForm levelThirtyEtaQuotient τ‖ ≤ _
        rw [hfun, schwarzianForm_exp hW hτ0, norm_mul, h2π]
        rw [norm_pow, hqn] at hG
        have h3 : rexp (-(2 * π * τ.im)) ^ 113 = rexp (2 * π * -113 * τ.im) := by
            rw [← Real.exp_nat_mul]
            congr 1
            push_cast
            ring
        rw [h3] at hG
        have h4 : C * rexp (2 * π * -113 * τ.im) ≤ (|C| + 1) * rexp (2 * π * -113 * τ.im) :=
            mul_le_mul_of_nonneg_right (by linarith [le_abs_self C]) (Real.exp_pos _).le
        calc (2 * π) ^ 4 * _ ≤ (2 * π) ^ 4 * ((|C| + 1) * rexp (2 * π * -113 * τ.im)) :=
                mul_le_mul_of_nonneg_left (hG.trans h4) (by positivity)
            _ = (2 * π) ^ 4 * (|C| + 1) * rexp (2 * π * -113 * τ.im) := by ring



    /- #### [9.2.9]  Growth of the derivative: a bound C e^(2π a Im τ) passes from F to F′ -/

    lemma growthLE_deriv {F : ℂ → ℂ} {a : ℝ} (ha : 0 ≤ a)
            (hF : DifferentiableOn ℂ F {z : ℂ | 0 < z.im}) (h : GrowthLE (fun τ ↦ ‖F τ‖) a) :
            GrowthLE (fun τ ↦ ‖deriv F τ‖) a := by
        obtain ⟨C, Y, hC, hb⟩ := h
        refine ⟨C * rexp (2 * π * a * (1 / 2)) / (1 / 2), max Y 0 + 1, by positivity, fun τ hτ ↦ ?_⟩
        have hτY : Y + 1 ≤ τ.im := by linarith [le_max_left Y 0]
        have hτ0 : 1 ≤ τ.im := by linarith [le_max_right Y 0]
        have him : ∀ z : ℂ, ‖z - τ‖ ≤ 1 / 2 → τ.im - 1 / 2 ≤ z.im ∧ z.im ≤ τ.im + 1 / 2 := by
            intro z hz
            have h1 := (Complex.abs_im_le_norm (z - τ)).trans hz
            rw [Complex.sub_im, abs_le] at h1
            constructor <;> linarith [h1.1, h1.2]
        have hsub : closedBall τ (1 / 2) ⊆ {z : ℂ | 0 < z.im} := by
            intro z hz
            have h1 := mem_closedBall.mp hz
            rw [dist_eq_norm] at h1
            have h2 := (him z h1).1
            show 0 < z.im
            linarith
        have hsph : ∀ z ∈ sphere τ (1 / 2),
                ‖F z‖ ≤ C * rexp (2 * π * a * (1 / 2)) * rexp (2 * π * a * τ.im) := by
            intro z hz
            have h1 := mem_sphere.mp hz
            rw [dist_eq_norm] at h1
            obtain ⟨h2, h3⟩ := him z h1.le
            refine (hb z (by linarith)).trans ?_
            rw [show C * rexp (2 * π * a * (1 / 2)) * rexp (2 * π * a * τ.im)
                = C * rexp (2 * π * a * (1 / 2) + 2 * π * a * τ.im) by
                    rw [Real.exp_add]
                    ring]
            refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) hC.le
            have hp : 0 ≤ 2 * π * a := by positivity
            nlinarith
        have h5 := Complex.norm_deriv_le_of_forall_mem_sphere_norm_le
            (by norm_num : (0 : ℝ) < 1 / 2)
            (hF.diffContOnCl_ball hsub) hsph
        refine h5.trans (le_of_eq ?_)
        ring



    /- #### [9.2.10]  Bound: |Φ(x, y₁, y₂, y₃)| ≤ 7020 M^16 when |x|, |y_i| ≤ M and M ≥ 1 -/

    lemma norm_listPolynomial_le {x : ℂ} {M : ℝ} (hx : ‖x‖ ≤ M) (hM : 1 ≤ M) (d : ℕ) :
            ∀ l : List (ℤ × ℕ), (∀ μ ∈ l, μ.2 ≤ d) →
                ‖listPolynomial l x‖ ≤ (l.map fun μ ↦ |(μ.1 : ℝ)|).sum * M ^ d
        | [], _ => by simp [listPolynomial]
        | μ :: l, hl => by
            have ih := norm_listPolynomial_le hx hM d l fun ν hν ↦ hl ν (List.mem_cons_of_mem _ hν)
            have hμ := hl μ List.mem_cons_self
            simp only [listPolynomial, List.map_cons, List.sum_cons] at ih ⊢
            refine (norm_add_le _ _).trans ?_
            rw [add_mul, norm_mul, norm_pow, Complex.norm_intCast]
            refine add_le_add (mul_le_mul_of_nonneg_left ?_ (abs_nonneg _)) ih
            exact (pow_le_pow_left₀ (norm_nonneg x) hx _).trans (pow_le_pow_right₀ hM hμ)

    lemma norm_schwarzianPolynomial_le {x y₁ y₂ y₃ : ℂ} {M : ℝ} (hM : 1 ≤ M) (hx : ‖x‖ ≤ M)
            (h1 : ‖y₁‖ ≤ M) (h2 : ‖y₂‖ ≤ M) (h3 : ‖y₃‖ ≤ M) :
            ‖schwarzianPolynomial x y₁ y₂ y₃‖ ≤ 7020 * M ^ 16 := by
        have hM0 : 0 ≤ M := by linarith
        have hd := norm_listPolynomial_le hx hM 14 denominatorList (by decide)
        have hn := norm_listPolynomial_le hx hM 12 numeratorList (by decide)
        have ed : (denominatorList.map fun μ ↦ |(μ.1 : ℝ)|).sum = 1072 := by
            simp [denominatorList]
            norm_num
        have en : (numeratorList.map fun μ ↦ |(μ.1 : ℝ)|).sum = 1660 := by
            simp [numeratorList]
            norm_num
        rw [ed] at hd
        rw [en] at hn
        have hS : ‖((2 : ℤ) : ℂ) * (y₁ * y₃) + ((-3 : ℤ) : ℂ) * y₂ ^ 2‖ ≤ 5 * M ^ 2 := by
            refine (norm_add_le _ _).trans ?_
            rw [norm_mul, norm_mul, norm_mul, norm_pow, Complex.norm_intCast, Complex.norm_intCast]
            have h13 := mul_le_mul h1 h3 (norm_nonneg _) hM0
            have h22 := pow_le_pow_left₀ (norm_nonneg y₂) h2 2
            norm_num
            nlinarith
        have hQ : ‖y₁ ^ 4‖ ≤ M ^ 4 := by
            rw [norm_pow]
            exact pow_le_pow_left₀ (norm_nonneg _) h1 4
        unfold schwarzianPolynomial
        refine (norm_add_le _ _).trans ?_
        have e1 : |((-1 : ℤ) : ℝ)| = 1 := by norm_num
        rw [norm_mul, norm_mul, norm_mul, Complex.norm_intCast, e1, one_mul]
        have t1 := mul_le_mul hd hS (norm_nonneg _) (by positivity)
        have t2 := mul_le_mul hn hQ (norm_nonneg _) (by positivity)
        refine (add_le_add t1 t2).trans (le_of_eq ?_)
        ring



    /- #### [9.2.11]  Growth at every coset: A(w ∘ γ) = O(e^(2π · 16a Im τ)) with a = max(0, −o) -/

    lemma differentiableOn_comp_moebiusTransformation (γ : SL(2, ℤ)) {f : ℂ → ℂ}
            (hf : DifferentiableOn ℂ f {z : ℂ | 0 < z.im}) :
            DifferentiableOn ℂ (fun σ ↦ f (moebiusTransformation γ σ)) {z : ℂ | 0 < z.im} := by
        intro τ hτ
        have hτ' : 0 < τ.im := hτ
        have hU : IsOpen {z : ℂ | 0 < z.im} := isOpen_lt continuous_const Complex.continuous_im
        have h1 : DifferentiableAt ℂ f (moebiusTransformation γ τ) :=
            hf.differentiableAt (hU.mem_nhds (show moebiusTransformation γ τ ∈ {z : ℂ | 0 < z.im} from
                moebiusTransformation_im_pos γ hτ'))
        have h2 : DifferentiableAt ℂ (moebiusTransformation γ) τ := (hasDerivAt_moebiusTransformation γ hτ').differentiableAt
        exact (h1.comp τ h2).differentiableWithinAt

    lemma differentiableOn_levelThirtyEtaQuotient :
            DifferentiableOn ℂ levelThirtyEtaQuotient {z : ℂ | 0 < z.im} := fun _ hτ ↦
        (LevelThirtyInvariance.differentiableAt_levelThirtyEtaQuotient hτ).differentiableWithinAt

    lemma growthLE_schwarzianForm_of_growthLE {f : ℂ → ℂ} {a : ℝ} (ha : 0 ≤ a)
            (hf : DifferentiableOn ℂ f {z : ℂ | 0 < z.im}) (g0 : GrowthLE (fun τ ↦ ‖f τ‖) a) :
            GrowthLE (fun τ ↦ ‖schwarzianForm f τ‖) (16 * a) := by
        have hU : IsOpen {z : ℂ | 0 < z.im} := isOpen_lt continuous_const Complex.continuous_im
        have d1 : DifferentiableOn ℂ (deriv f) {z : ℂ | 0 < z.im} := hf.deriv hU
        have d2 : DifferentiableOn ℂ (deriv (deriv f)) {z : ℂ | 0 < z.im} := d1.deriv hU
        have g1 : GrowthLE (fun τ ↦ ‖deriv f τ‖) a := growthLE_deriv ha hf g0
        have g2 : GrowthLE (fun τ ↦ ‖deriv (deriv f) τ‖) a := growthLE_deriv ha d1 g1
        have g3 : GrowthLE (fun τ ↦ ‖deriv (deriv (deriv f)) τ‖) a := growthLE_deriv ha d2 g2
        obtain ⟨C₀, Y₀, hC₀, b0⟩ := g0
        obtain ⟨C₁, Y₁, hC₁, b1⟩ := g1
        obtain ⟨C₂, Y₂, hC₂, b2⟩ := g2
        obtain ⟨C₃, Y₃, hC₃, b3⟩ := g3
        refine ⟨7020 * (C₀ + C₁ + C₂ + C₃ + 1) ^ 16, max (max (max Y₀ Y₁) (max Y₂ Y₃)) 0,
            by positivity, fun τ hτ ↦ ?_⟩
        have hτ0 : 0 ≤ τ.im := (le_max_right _ _).trans hτ
        have hY := (le_max_left _ _).trans hτ
        have h0 : ‖f τ‖ ≤ C₀ * rexp (2 * π * a * τ.im) :=
            b0 τ (((le_max_left _ _).trans (le_max_left _ _)).trans hY)
        have h1 : ‖deriv f τ‖ ≤ C₁ * rexp (2 * π * a * τ.im) :=
            b1 τ (((le_max_right _ _).trans (le_max_left _ _)).trans hY)
        have h2 : ‖deriv (deriv f) τ‖ ≤ C₂ * rexp (2 * π * a * τ.im) :=
            b2 τ (((le_max_left _ _).trans (le_max_right _ _)).trans hY)
        have h3 : ‖deriv (deriv (deriv f)) τ‖ ≤ C₃ * rexp (2 * π * a * τ.im) :=
            b3 τ (((le_max_right _ _).trans (le_max_right _ _)).trans hY)
        have hE : 1 ≤ rexp (2 * π * a * τ.im) := Real.one_le_exp (by positivity)
        have hE0 : 0 < rexp (2 * π * a * τ.im) := Real.exp_pos _
        have hM : 1 ≤ (C₀ + C₁ + C₂ + C₃ + 1) * rexp (2 * π * a * τ.im) := by nlinarith
        have k0 : ‖f τ‖ ≤ (C₀ + C₁ + C₂ + C₃ + 1) * rexp (2 * π * a * τ.im) := by nlinarith
        have k1 : ‖deriv f τ‖ ≤ (C₀ + C₁ + C₂ + C₃ + 1) * rexp (2 * π * a * τ.im) := by nlinarith
        have k2 : ‖deriv (deriv f) τ‖ ≤ (C₀ + C₁ + C₂ + C₃ + 1) * rexp (2 * π * a * τ.im) := by
            nlinarith
        have k3 : ‖deriv (deriv (deriv f)) τ‖
                ≤ (C₀ + C₁ + C₂ + C₃ + 1) * rexp (2 * π * a * τ.im) := by
            nlinarith
        have hfin := norm_schwarzianPolynomial_le hM k0 k1 k2 k3
        have e : ((C₀ + C₁ + C₂ + C₃ + 1) * rexp (2 * π * a * τ.im)) ^ 16
                = (C₀ + C₁ + C₂ + C₃ + 1) ^ 16 * rexp (2 * π * (16 * a) * τ.im) := by
            rw [mul_pow, ← Real.exp_nat_mul]
            congr 2
            push_cast
            ring
        rw [e, ← mul_assoc] at hfin
        exact hfin

    lemma growthLE_schwarzianForm_moebiusTransformation (γ : SL(2, ℤ)) :
            GrowthLE (fun τ ↦ ‖schwarzianForm (fun σ ↦ levelThirtyEtaQuotient (moebiusTransformation γ σ)) τ‖)
                (16 * max 0 (-levelThirtyOrder (γ 1 0))) := by
        have g0 : GrowthLE (fun τ ↦ ‖levelThirtyEtaQuotient (moebiusTransformation γ τ)‖)
                (max 0 (-levelThirtyOrder (γ 1 0))) := by
            obtain ⟨C, Y, hC, hb⟩ := (twoSided_levelThirtyEtaQuotient γ).growthLE_neg
            refine ⟨C, max Y 0, hC, fun τ hτ ↦ (hb τ ((le_max_left _ _).trans hτ)).trans ?_⟩
            have hτ0 : 0 ≤ τ.im := (le_max_right _ _).trans hτ
            refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) hC.le
            have hp : 0 ≤ 2 * π * τ.im := by positivity
            nlinarith [le_max_right 0 (-levelThirtyOrder (γ 1 0))]
        exact growthLE_schwarzianForm_of_growthLE (le_max_left _ _)
            (differentiableOn_comp_moebiusTransformation γ differentiableOn_levelThirtyEtaQuotient) g0
    end SchwarzianForm



/- ### [9.3]  Schwarzian identity of Proposition 4.4: den(w) (2 w′ w‴ − 3 (w″)²) = num(w) (w′)^4 -/

namespace SchwarzianIdentity
    open UpperHalfPlane ModularForm SlashInvariantForm CongruenceSubgroup EtaMultiplier CuspGrowth
    open CosetSum SchwarzianForm
    open scoped MatrixGroups Manifold
    attribute [local instance] Fintype.ofFinite



    /- #### [9.3.1]  Weight 8: A(w)(γτ) = (cτ + d)^8 A(w)(τ) on Γ0(30), and A(w) is holomorphic -/

    lemma schwarzianForm_congr {f g : ℂ → ℂ} {τ : ℂ} (h : f =ᶠ[𝓝 τ] g) :
            schwarzianForm f τ = schwarzianForm g τ := by
        unfold schwarzianForm
        rw [h.eq_of_nhds, h.deriv_eq, h.deriv.deriv_eq, h.deriv.deriv.deriv_eq]

    lemma isOpen_upperHalfPlaneSet : IsOpen {z : ℂ | 0 < z.im} :=
        isOpen_lt continuous_const Complex.continuous_im

    lemma schwarzianForm_comp_of_mem {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 30) {τ : ℂ}
            (hτ : 0 < τ.im) :
            schwarzianForm (fun σ ↦ levelThirtyEtaQuotient (moebiusTransformation γ σ)) τ
                = schwarzianForm levelThirtyEtaQuotient τ :=
        schwarzianForm_congr (Filter.eventually_of_mem (isOpen_upperHalfPlaneSet.mem_nhds hτ)
            fun _ hσ ↦ ExactInvariance.levelThirtyEtaQuotient_invariant hγ hσ)

    lemma schwarzianForm_slash (γ : SL(2, ℤ)) {τ : ℂ} (hτ : 0 < τ.im) :
            schwarzianForm levelThirtyEtaQuotient (moebiusTransformation γ τ) * automorphyFactor γ τ ^ (-8 : ℤ)
                = schwarzianForm (fun σ ↦ levelThirtyEtaQuotient (moebiusTransformation γ σ)) τ := by
        rw [schwarzianForm_moebiusTransformation γ differentiableOn_levelThirtyEtaQuotient hτ, zpow_neg,
            zpow_ofNat, inv_pow]
        ring

    noncomputable def schwarzianModularForm : SlashInvariantForm (Gamma0 30) 8 where
        toFun z := schwarzianForm levelThirtyEtaQuotient z
        slash_action_eq' γ hγ := by
            obtain ⟨g, hg, rfl⟩ := Subgroup.mem_map.mp hγ
            have h : (fun z : ℍ ↦ schwarzianForm levelThirtyEtaQuotient z) ∣[(8 : ℤ)] g
                    = fun z : ℍ ↦ schwarzianForm levelThirtyEtaQuotient z := by
                funext z
                rw [SL_slash_apply, coe_smul_eq, ModularGroup.denom_apply]
                exact (schwarzianForm_slash g z.im_pos).trans
                    (schwarzianForm_comp_of_mem hg z.im_pos)
            exact h

    lemma slash_schwarzianModularForm (γ : SL(2, ℤ)) (z : ℍ) :
            (⇑schwarzianModularForm ∣[(8 : ℤ)] γ) z
                = schwarzianForm (fun σ ↦ levelThirtyEtaQuotient (moebiusTransformation γ σ)) z := by
        rw [SL_slash_apply]
        show schwarzianForm levelThirtyEtaQuotient ((γ • z : ℍ) : ℂ) * denom _ z ^ (-8 : ℤ) = _
        rw [coe_smul_eq, ModularGroup.denom_apply]
        exact schwarzianForm_slash γ z.im_pos

    lemma differentiableAt_listPolynomial {f : ℂ → ℂ} {τ : ℂ} (hf : DifferentiableAt ℂ f τ)
            (l : List (ℤ × ℕ)) : DifferentiableAt ℂ (fun σ ↦ listPolynomial l (f σ)) τ := by
        induction l with
        | nil => simp [listPolynomial]
        | cons μ l ih =>
            simp only [listPolynomial, List.map_cons, List.sum_cons] at ih ⊢
            exact ((differentiableAt_const _).mul (hf.pow _)).add ih

    lemma differentiableOn_schwarzianForm {f : ℂ → ℂ}
            (hf : DifferentiableOn ℂ f {z : ℂ | 0 < z.im}) :
            DifferentiableOn ℂ (schwarzianForm f) {z : ℂ | 0 < z.im} := by
        intro τ hτ
        have hn := isOpen_upperHalfPlaneSet.mem_nhds hτ
        have d1 := hf.deriv isOpen_upperHalfPlaneSet
        have d2 := d1.deriv isOpen_upperHalfPlaneSet
        have d3 := d2.deriv isOpen_upperHalfPlaneSet
        have h0 := hf.differentiableAt hn
        have h1 := d1.differentiableAt hn
        have h2 := d2.differentiableAt hn
        have h3 := d3.differentiableAt hn
        show DifferentiableWithinAt ℂ (fun σ ↦ schwarzianPolynomial (f σ) (deriv f σ)
            (deriv (deriv f) σ) (deriv (deriv (deriv f)) σ)) _ τ
        unfold schwarzianPolynomial
        exact (((differentiableAt_listPolynomial h0 denominatorList).mul
            (((differentiableAt_const _).mul (h1.mul h3)).add
                ((differentiableAt_const _).mul (h2.pow 2)))).add
            ((differentiableAt_const _).mul
                ((differentiableAt_listPolynomial h0 numeratorList).mul
                    (h1.pow 4)))).differentiableWithinAt



    /- #### [9.3.2]  Lower bound: L(c) = 49/72 + a combination of the gcd(c, δ)²/δ − 1, δ ∣ 30 -/

    noncomputable def lowerOrder (c : ℤ) : ℝ :=
        if Int.gcd c 30 = 30 then 113 else -(16 * max 0 (-levelThirtyOrder c))

    lemma lowerOrder_eq (c : ℤ) :
            lowerOrder c = 49 / 72
                + (59 / 96) * ((Int.gcd c 2 : ℝ) ^ 2 / 2 - 1)
                + (83 / 576) * ((Int.gcd c 3 : ℝ) ^ 2 / 3 - 1)
                + (103 / 192) * ((Int.gcd c 5 : ℝ) ^ 2 / 5 - 1)
                + (-467 / 288) * ((Int.gcd c 6 : ℝ) ^ 2 / 6 - 1)
                + (-77 / 32) * ((Int.gcd c 10 : ℝ) ^ 2 / 10 - 1)
                + (-1567 / 576) * ((Int.gcd c 15 : ℝ) ^ 2 / 15 - 1)
                + (1759 / 288) * ((Int.gcd c 30 : ℝ) ^ 2 / 30 - 1) := by
        have hmem : Int.gcd c 30 ∈ Nat.divisors 30 :=
            Nat.mem_divisors.mpr ⟨Int.gcd_dvd_natAbs_right c 30, by norm_num⟩
        rw [show Nat.divisors 30 = {1, 2, 3, 5, 6, 10, 15, 30} by decide] at hmem
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
        unfold lowerOrder levelThirtyOrder
        rw [gcd_eq_gcd_gcd c (show (1 : ℤ) ∣ 30 by norm_num),
            gcd_eq_gcd_gcd c (show (2 : ℤ) ∣ 30 by norm_num),
            gcd_eq_gcd_gcd c (show (3 : ℤ) ∣ 30 by norm_num),
            gcd_eq_gcd_gcd c (show (5 : ℤ) ∣ 30 by norm_num),
            gcd_eq_gcd_gcd c (show (6 : ℤ) ∣ 30 by norm_num),
            gcd_eq_gcd_gcd c (show (10 : ℤ) ∣ 30 by norm_num),
            gcd_eq_gcd_gcd c (show (15 : ℤ) ∣ 30 by norm_num)]
        rcases hmem with h | h | h | h | h | h | h | h <;> rw [h] <;> norm_num [max_def]

    lemma growthLE_lowerOrder (γ : SL(2, ℤ)) :
            GrowthLE (fun τ ↦ ‖schwarzianForm (fun σ ↦ levelThirtyEtaQuotient (moebiusTransformation γ σ)) τ‖)
                (-lowerOrder (γ 1 0)) := by
        unfold lowerOrder
        split_ifs with h
        next =>
            have hdvd : ((30 : ℕ) : ℤ) ∣ γ 1 0 := by
                have h1 := Int.gcd_dvd_left (γ 1 0) 30
                rw [h] at h1
                exact h1
            have hγ : γ ∈ Gamma0 30 := DegreeSevenEquation.mem_Gamma0_of_dvd hdvd
            obtain ⟨C, Y, hC, hb⟩ := growthLE_schwarzianForm
            refine ⟨C, max Y 1, hC, fun τ hτ ↦ ?_⟩
            have hτ0 : 0 < τ.im := lt_of_lt_of_le one_pos ((le_max_right _ _).trans hτ)
            show ‖schwarzianForm (fun σ ↦ levelThirtyEtaQuotient (moebiusTransformation γ σ)) τ‖ ≤ _
            rw [schwarzianForm_comp_of_mem hγ hτ0]
            exact hb τ ((le_max_left _ _).trans hτ)
        next =>
            rw [neg_neg]
            exact growthLE_schwarzianForm_moebiusTransformation γ



    /- #### [9.3.3]  Schwarzian identity: den(w)(2 w′ w‴ − 3 (w″)²) = num(w)(w′)^4 for Im τ > 0 -/

    theorem schwarzianForm_eq_zero {τ : ℂ} (hτ : 0 < τ.im) :
            schwarzianForm levelThirtyEtaQuotient τ = 0 := by
        by_contra hne
        have hhol : MDiff schwarzianModularForm := LevelThirtyInvariance.mdiff_of_differentiableOn
            (differentiableOn_schwarzianForm differentiableOn_levelThirtyEtaQuotient)
        have hF0 : (schwarzianModularForm : ℍ → ℂ) ≠ 0 := fun h0 ↦
            hne (congr_fun h0 (UpperHalfPlane.mk τ hτ))
        have hord : ∀ γ : SL(2, ℤ), ((lowerOrder (γ 1 0) : ℝ) : EReal)
                ≤ orderAtInfty (⇑schwarzianModularForm ∣[(8 : ℤ)] γ) := by
            intro γ
            have h := neg_le_orderAtInfty_of_growthLE (F := ⇑schwarzianModularForm ∣[(8 : ℤ)] γ)
                (growthLE_lowerOrder γ) (fun z ↦ by rw [slash_schwarzianModularForm])
            rwa [neg_neg] at h
        have hmer : ∀ g ∈ 𝒮ℒ, ⊥ < orderAtInfty (⇑schwarzianModularForm ∣[(8 : ℤ)] g) := by
            intro g hg
            obtain ⟨γ, rfl⟩ := MonoidHom.mem_range.mp hg
            exact lt_of_lt_of_le (EReal.bot_lt_coe _) (hord γ)
        have hval := ValenceGamma0.valence_Gamma0_of_index Gamma0Index.index_Gamma0_30
            schwarzianModularForm hhol hmer hF0
        have hsum : ∑ q : 𝒮ℒ ⧸ (Gamma0 30 : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ,
                ((lowerOrder ((cosetRepresentative 30 q) 1 0) : ℝ) : EReal)
                ≤ ∑ q : 𝒮ℒ ⧸ (Gamma0 30 : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ,
                    orderAtInfty (quotientFunc schwarzianModularForm q) :=
            Finset.sum_le_sum fun q _ ↦ by
                rw [quotientFunc_eq_slash]
                exact hord _
        have h := hsum.trans hval
        rw [← coe_sum_ereal] at h
        have h48 : ∑ q : 𝒮ℒ ⧸ (Gamma0 30 : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ,
                lowerOrder ((cosetRepresentative 30 q) 1 0) ≤ 48 := by
            have h1 := EReal.coe_le_coe_iff.mp h
            norm_num at h1
            exact h1
        have s2 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_30 (δ := 2)
            (by norm_num) (by norm_num)
        have s3 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_30 (δ := 3)
            (by norm_num) (by norm_num)
        have s5 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_30 (δ := 5)
            (by norm_num) (by norm_num)
        have s6 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_30 (δ := 6)
            (by norm_num) (by norm_num)
        have s10 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_30 (δ := 10)
            (by norm_num) (by norm_num)
        have s15 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_30 (δ := 15)
            (by norm_num) (by norm_num)
        have s30 := sum_gcd_sq_div_sub_one Gamma0Index.index_Gamma0_30 (δ := 30)
            (by norm_num) (by norm_num)
        simp only [Nat.cast_ofNat] at s2 s3 s5 s6 s10 s15 s30
        have hcard : Fintype.card
                (𝒮ℒ ⧸ (Gamma0 30 : Subgroup (GL (Fin 2) ℝ)).subgroupOf 𝒮ℒ) = 72 := by
            rw [← Nat.card_eq_fintype_card, ValenceBound.card_quotient_eq_index,
                Gamma0Index.index_Gamma0_30]
        simp only [lowerOrder_eq, Finset.sum_add_distrib, ← Finset.mul_sum, s2, s3, s5, s6, s10,
            s15, s30, mul_zero, add_zero, Finset.sum_const, Finset.card_univ, hcard] at h48
        norm_num at h48
    end SchwarzianIdentity



/-  ### [9.4]  Hypotheses proved: Proposition 4.7, and the parametrisation given two inputs -/

/- #### [9.4.1]  Proposition 4.7: Ψ7(H(τ), H(7τ)) = 0 for every τ in the upper half plane -/

theorem modularEquationOfDegreeSeven : ModularEquationOfDegreeSeven :=
    fun _ hτ ↦ DegreeSevenEquation.degreeSevenFunction_eq_zero hτ



/- #### [9.4.2]  Modular parametrisation: given that F30 converges and Proposition 4.4 near 0 -/

lemma modularParametrization (hconv : LevelThirtyConvergence)
        (hloc : ParametrizationDisc.LocalParametrization) : ModularParametrization :=
    ParametrizationDisc.modularParametrization_of_local hconv hloc



/- ### [9.5]  Proposition 4.4 on a small disc: q X′ = X √G(X) F30(X) near q = 0 -/

namespace LocalParametrizationProof
    open Complex Metric



    /- #### [9.5.1]  Constancy: zero derivative off the centre of a disc forces a constant -/

    lemma eq_of_deriv_eq_zero_punctured {f : ℂ → ℂ} {r : ℝ}
            (hf : DifferentiableOn ℂ f (ball (0 : ℂ) r))
            (h : ∀ q ∈ ball (0 : ℂ) r, q ≠ 0 → deriv f q = 0) {q : ℂ} (hq : q ∈ ball (0 : ℂ) r) :
            f q = f 0 := by
        have hr : 0 < r := lt_of_le_of_lt (norm_nonneg q) (mem_ball_zero_iff.mp hq)
        have h0 : (0 : ℂ) ∈ ball (0 : ℂ) r := mem_ball_self hr
        have hc : ContinuousAt (deriv f) 0 :=
            ((hf.deriv isOpen_ball).differentiableAt (isOpen_ball.mem_nhds h0)).continuousAt
        have hd0 : deriv f 0 = 0 := by
            have h1 : Tendsto (deriv f) (𝓝[≠] 0) (𝓝 (deriv f 0)) :=
                hc.tendsto.mono_left nhdsWithin_le_nhds
            have h2 : Tendsto (deriv f) (𝓝[≠] 0) (𝓝 0) := by
                refine tendsto_const_nhds.congr' ?_
                filter_upwards [nhdsWithin_le_nhds (isOpen_ball.mem_nhds h0),
                    self_mem_nhdsWithin] with p hp hp0
                exact (h p hp (Set.mem_compl_singleton_iff.mp hp0)).symm
            exact tendsto_nhds_unique h1 h2
        refine IsOpen.is_const_of_deriv_eq_zero isOpen_ball (convex_ball (0 : ℂ) r).isPreconnected
            hf (fun p hp ↦ ?_) hq h0
        by_cases hp0 : p = 0
        next =>
            rw [hp0]
            exact hd0
        next => exact h p hp hp0



    /- #### [9.5.2]  Uniqueness: zero-free solutions of 2 Z ϑ²Z − (ϑZ)² − K Z² = 0 agreeing at 0 -/

    noncomputable def thetaOp (ξ Z : ℂ → ℂ) (q : ℂ) : ℂ := ξ q * deriv Z q

    lemma firstIntegral_algebra (ξ Z1 Z2 a1 a2 b1 b2 d1 d2 f1 f2 K : ℂ) (r1 : ξ * d1 = a1)
            (r2 : ξ * d2 = a2) (r3 : ξ * f1 = b1) (r4 : ξ * f2 = b2)
            (r5 : 2 * Z1 * b1 - a1 ^ 2 - K * Z1 ^ 2 = 0)
            (r6 : 2 * Z2 * b2 - a2 ^ 2 - K * Z2 ^ 2 = 0) :
            ξ * (2 * (Z1 * a2 - Z2 * a1) * (d1 * a2 + Z1 * f2 - (d2 * a1 + Z2 * f1)) * (Z1 * Z2)
                - (Z1 * a2 - Z2 * a1) ^ 2 * (d1 * Z2 + Z1 * d2)) = 0 := by
        linear_combination
            (2 * (Z1 * a2 - Z2 * a1) * Z1 * Z2 * a2 - (Z1 * a2 - Z2 * a1) ^ 2 * Z2) * r1
            + (-2 * (Z1 * a2 - Z2 * a1) * Z1 * Z2 * a1 - (Z1 * a2 - Z2 * a1) ^ 2 * Z1) * r2
            + (-2 * (Z1 * a2 - Z2 * a1) * Z1 * Z2 ^ 2) * r3
            + (2 * (Z1 * a2 - Z2 * a1) * Z1 ^ 2 * Z2) * r4 + ((Z1 * a2 - Z2 * a1) * Z1 ^ 2) * r6
            + (-(Z1 * a2 - Z2 * a1) * Z2 ^ 2) * r5

    lemma eq_of_firstIntegral {ξ K Z₁ Z₂ : ℂ → ℂ} {r : ℝ}
            (hξ : DifferentiableOn ℂ ξ (ball (0 : ℂ) r)) (hξ0 : ξ 0 = 0)
            (hξne : ∀ q ∈ ball (0 : ℂ) r, q ≠ 0 → ξ q ≠ 0)
            (h1 : DifferentiableOn ℂ Z₁ (ball (0 : ℂ) r))
            (h2 : DifferentiableOn ℂ Z₂ (ball (0 : ℂ) r))
            (n1 : ∀ q ∈ ball (0 : ℂ) r, Z₁ q ≠ 0) (n2 : ∀ q ∈ ball (0 : ℂ) r, Z₂ q ≠ 0)
            (e1 : ∀ q ∈ ball (0 : ℂ) r, q ≠ 0 →
                2 * Z₁ q * thetaOp ξ (thetaOp ξ Z₁) q - thetaOp ξ Z₁ q ^ 2 - K q * Z₁ q ^ 2 = 0)
            (e2 : ∀ q ∈ ball (0 : ℂ) r, q ≠ 0 →
                2 * Z₂ q * thetaOp ξ (thetaOp ξ Z₂) q - thetaOp ξ Z₂ q ^ 2 - K q * Z₂ q ^ 2 = 0)
            (h0 : Z₁ 0 = Z₂ 0) {q : ℂ} (hq : q ∈ ball (0 : ℂ) r) : Z₁ q = Z₂ q := by
        have hr : 0 < r := lt_of_le_of_lt (norm_nonneg q) (mem_ball_zero_iff.mp hq)
        have hB0 : (0 : ℂ) ∈ ball (0 : ℂ) r := mem_ball_self hr
        have da1 : DifferentiableOn ℂ (thetaOp ξ Z₁) (ball (0 : ℂ) r) :=
            hξ.mul (h1.deriv isOpen_ball)
        have da2 : DifferentiableOn ℂ (thetaOp ξ Z₂) (ball (0 : ℂ) r) :=
            hξ.mul (h2.deriv isOpen_ball)
        have hd : ∀ {F : ℂ → ℂ}, DifferentiableOn ℂ F (ball (0 : ℂ) r) →
                ∀ p ∈ ball (0 : ℂ) r, HasDerivAt F (deriv F p) p := fun hF p hp ↦
            (hF.differentiableAt (isOpen_ball.mem_nhds hp)).hasDerivAt
        have hV : ∀ p ∈ ball (0 : ℂ) r, HasDerivAt
                (fun x ↦ Z₁ x * thetaOp ξ Z₂ x - Z₂ x * thetaOp ξ Z₁ x)
                (deriv Z₁ p * thetaOp ξ Z₂ p + Z₁ p * deriv (thetaOp ξ Z₂) p
                    - (deriv Z₂ p * thetaOp ξ Z₁ p + Z₂ p * deriv (thetaOp ξ Z₁) p)) p :=
            fun p hp ↦ ((hd h1 p hp).mul (hd da2 p hp)).sub ((hd h2 p hp).mul (hd da1 p hp))
        have hN : ∀ p ∈ ball (0 : ℂ) r, HasDerivAt
                (fun x ↦ (Z₁ x * thetaOp ξ Z₂ x - Z₂ x * thetaOp ξ Z₁ x) ^ 2 / (Z₁ x * Z₂ x))
                ((2 * (Z₁ p * thetaOp ξ Z₂ p - Z₂ p * thetaOp ξ Z₁ p) ^ (2 - 1)
                    * (deriv Z₁ p * thetaOp ξ Z₂ p + Z₁ p * deriv (thetaOp ξ Z₂) p
                        - (deriv Z₂ p * thetaOp ξ Z₁ p + Z₂ p * deriv (thetaOp ξ Z₁) p))
                    * (Z₁ p * Z₂ p)
                    - (Z₁ p * thetaOp ξ Z₂ p - Z₂ p * thetaOp ξ Z₁ p) ^ 2
                        * (deriv Z₁ p * Z₂ p + Z₁ p * deriv Z₂ p)) / (Z₁ p * Z₂ p) ^ 2) p :=
            fun p hp ↦ ((hV p hp).pow 2).div ((hd h1 p hp).mul (hd h2 p hp))
                (mul_ne_zero (n1 p hp) (n2 p hp))
        have hNc : ∀ p ∈ ball (0 : ℂ) r,
                (Z₁ p * thetaOp ξ Z₂ p - Z₂ p * thetaOp ξ Z₁ p) ^ 2 / (Z₁ p * Z₂ p) = 0 := by
            intro p hp
            have hc := eq_of_deriv_eq_zero_punctured
                (f := fun x ↦ (Z₁ x * thetaOp ξ Z₂ x - Z₂ x * thetaOp ξ Z₁ x) ^ 2 / (Z₁ x * Z₂ x))
                (fun x hx ↦ (hN x hx).differentiableAt.differentiableWithinAt)
                (fun x hx hx0 ↦ by
                    rw [(hN x hx).deriv, div_eq_zero_iff]
                    left
                    have ha := firstIntegral_algebra (ξ x) (Z₁ x) (Z₂ x) (thetaOp ξ Z₁ x)
                        (thetaOp ξ Z₂ x) (thetaOp ξ (thetaOp ξ Z₁) x) (thetaOp ξ (thetaOp ξ Z₂) x)
                        (deriv Z₁ x) (deriv Z₂ x) (deriv (thetaOp ξ Z₁) x) (deriv (thetaOp ξ Z₂) x)
                        (K x) rfl rfl rfl rfl (e1 x hx hx0) (e2 x hx hx0)
                    refine (mul_eq_zero.mp ?_).resolve_left (hξne x hx hx0)
                    linear_combination ha) hp
            refine hc.trans ?_
            simp [thetaOp, hξ0]
        have hV0 : ∀ p ∈ ball (0 : ℂ) r, Z₁ p * thetaOp ξ Z₂ p - Z₂ p * thetaOp ξ Z₁ p = 0 := by
            intro p hp
            have h3 := hNc p hp
            rw [div_eq_zero_iff] at h3
            rcases h3 with h3 | h3
            next => exact pow_eq_zero_iff (two_ne_zero) |>.mp h3
            next => exact absurd h3 (mul_ne_zero (n1 p hp) (n2 p hp))
        have hρ : ∀ p ∈ ball (0 : ℂ) r, HasDerivAt (fun x ↦ Z₂ x / Z₁ x)
                ((deriv Z₂ p * Z₁ p - Z₂ p * deriv Z₁ p) / Z₁ p ^ 2) p := fun p hp ↦
            (hd h2 p hp).div (hd h1 p hp) (n1 p hp)
        have hc := eq_of_deriv_eq_zero_punctured (f := fun x ↦ Z₂ x / Z₁ x)
            (fun x hx ↦ (hρ x hx).differentiableAt.differentiableWithinAt)
            (fun x hx hx0 ↦ by
                rw [(hρ x hx).deriv, div_eq_zero_iff]
                left
                refine (mul_eq_zero.mp ?_).resolve_left (hξne x hx hx0)
                have h3 := hV0 x hx
                simp only [thetaOp] at h3
                linear_combination h3) hq
        rw [h0, div_self (h0 ▸ n1 0 hB0), div_eq_one_iff_eq (n1 q hq)] at hc
        exact hc.symm



    /- #### [9.5.3]  Polynomials: θG = X G′, θ²G and Hc, their derivatives, the derivative of √G -/

    def thetaG (Y : ℂ) : ℂ := 6 * Y - 22 * Y ^ 2 - 288 * Y ^ 3 - 320 * Y ^ 4

    def thetaThetaG (Y : ℂ) : ℂ := 6 * Y - 44 * Y ^ 2 - 864 * Y ^ 3 - 1280 * Y ^ 4

    def potential (Y : ℂ) : ℂ := -4 * Y + 16 * Y ^ 2 + 232 * Y ^ 3 + 300 * Y ^ 4

    lemma hasDerivAt_quartic (c₁ c₂ c₃ c₄ Y : ℂ) :
            HasDerivAt (fun Z : ℂ ↦ c₁ * Z + c₂ * Z ^ 2 + c₃ * Z ^ 3 + c₄ * Z ^ 4)
                (c₁ + 2 * c₂ * Y + 3 * c₃ * Y ^ 2 + 4 * c₄ * Y ^ 3) Y := by
        have h := ((((hasDerivAt_id Y).const_mul c₁).add
            (((hasDerivAt_id Y).pow 2).const_mul c₂)).add
            (((hasDerivAt_id Y).pow 3).const_mul c₃)).add (((hasDerivAt_id Y).pow 4).const_mul c₄)
        refine h.congr_deriv ?_
        simp only [id_eq]
        norm_num
        ring

    lemma hasDerivAt_levelThirtyPolynomial (Y : ℂ) :
            HasDerivAt levelThirtyPolynomial (6 - 22 * Y - 288 * Y ^ 2 - 320 * Y ^ 3) Y := by
        have h := (hasDerivAt_quartic 6 (-11) (-96) (-80) Y).const_add 1
        refine (h.congr_deriv (by ring)).congr_of_eventuallyEq (Eventually.of_forall fun Z ↦ ?_)
        simp only [levelThirtyPolynomial]
        ring

    lemma hasDerivAt_thetaG (Y : ℂ) :
            HasDerivAt thetaG (6 - 44 * Y - 864 * Y ^ 2 - 1280 * Y ^ 3) Y := by
        have h := hasDerivAt_quartic 6 (-22) (-288) (-320) Y
        refine (h.congr_deriv (by ring)).congr_of_eventuallyEq (Eventually.of_forall fun Z ↦ ?_)
        simp only [thetaG]
        ring

    lemma hasDerivAt_potential (Y : ℂ) :
            HasDerivAt potential (-4 + 32 * Y + 696 * Y ^ 2 + 1200 * Y ^ 3) Y := by
        have h := hasDerivAt_quartic (-4) 16 232 300 Y
        refine (h.congr_deriv (by ring)).congr_of_eventuallyEq (Eventually.of_forall fun Z ↦ ?_)
        simp only [potential]

    lemma levelThirtyRoot_ne_zero {Y : ℂ} (hY : ‖Y‖ < 1 / 5) : levelThirtyRoot Y ≠ 0 := by
        intro h0
        have h1 := levelThirtyRoot_sq Y
        rw [h0] at h1
        exact levelThirtyPolynomial_ne_zero hY (by
            rw [← h1]
            norm_num)

    lemma hasDerivAt_levelThirtyRoot {Y : ℂ} (hY : ‖Y‖ < 1 / 5) :
            HasDerivAt levelThirtyRoot
                ((6 - 22 * Y - 288 * Y ^ 2 - 320 * Y ^ 3) / (2 * levelThirtyRoot Y)) Y := by
        have hs := (differentiableAt_levelThirtyRoot hY).hasDerivAt
        have hs0 := levelThirtyRoot_ne_zero hY
        have h2 : HasDerivAt levelThirtyPolynomial
                (2 * levelThirtyRoot Y ^ (2 - 1) * deriv levelThirtyRoot Y) Y :=
            (hs.pow 2).congr_of_eventuallyEq (Eventually.of_forall fun Z ↦
                (levelThirtyRoot_sq Z).symm)
        have hu := h2.unique (hasDerivAt_levelThirtyPolynomial Y)
        have e : deriv levelThirtyRoot Y
                = (6 - 22 * Y - 288 * Y ^ 2 - 320 * Y ^ 3) / (2 * levelThirtyRoot Y) := by
            rw [eq_div_iff (mul_ne_zero two_ne_zero hs0)]
            linear_combination hu
        rw [← e]
        exact hs



    /- #### [9.5.4]  First integral: 2u (G θ²u + (θG/2) θu) − G (θu)² − Hc u² = 0 for |X| < 1/10 -/

    lemma thetaU_eq {Y : ℂ} (hY : ‖Y‖ < 1 / 10) (h0 : Y ≠ 0) :
            thetaOp id levelCurveFunction Y
                = levelCurveJet levelFirstNumerator levelFirstDenominator Y := by
        simp only [thetaOp, id_eq]
        rw [(hasDerivAt_levelCurveFunction hY h0).deriv]
        field_simp

    lemma mem_nhds_punctured {Y : ℂ} (hY : ‖Y‖ < 1 / 10) (h0 : Y ≠ 0) :
            {Z : ℂ | ‖Z‖ < 1 / 10 ∧ Z ≠ 0} ∈ 𝓝 Y := by
        have ho : IsOpen {Z : ℂ | ‖Z‖ < 1 / 10 ∧ Z ≠ 0} :=
            (isOpen_lt continuous_norm continuous_const).inter isOpen_ne
        exact ho.mem_nhds ⟨hY, h0⟩

    lemma hasDerivAt_thetaU {Y : ℂ} (hY : ‖Y‖ < 1 / 10) (h0 : Y ≠ 0) :
            HasDerivAt (thetaOp id levelCurveFunction)
                (levelCurveJet levelSecondNumerator levelSecondDenominator Y / Y) Y :=
        (hasDerivAt_levelCurveJet_first hY h0).congr_of_eventuallyEq
            (Filter.eventually_of_mem (mem_nhds_punctured hY h0) fun _ hZ ↦ thetaU_eq hZ.1 hZ.2)

    lemma thetaThetaU_eq {Y : ℂ} (hY : ‖Y‖ < 1 / 10) (h0 : Y ≠ 0) :
            thetaOp id (thetaOp id levelCurveFunction) Y
                = levelCurveJet levelSecondNumerator levelSecondDenominator Y := by
        rw [thetaOp, (hasDerivAt_thetaU hY h0).deriv, id_eq]
        field_simp

    lemma hasDerivAt_thetaThetaU {Y : ℂ} (hY : ‖Y‖ < 1 / 10) (h0 : Y ≠ 0) :
            HasDerivAt (thetaOp id (thetaOp id levelCurveFunction))
                (levelCurveJet levelThirdNumerator levelThirdDenominator Y / Y) Y :=
        (hasDerivAt_levelCurveJet_second hY h0).congr_of_eventuallyEq
            (Filter.eventually_of_mem (mem_nhds_punctured hY h0) fun _ hZ ↦
                thetaThetaU_eq hZ.1 hZ.2)

    noncomputable def firstIntegral (Y : ℂ) : ℂ :=
        2 * levelCurveFunction Y * (levelThirtyPolynomial Y
                * thetaOp id (thetaOp id levelCurveFunction) Y
            + thetaG Y / 2 * thetaOp id levelCurveFunction Y)
            - levelThirtyPolynomial Y * thetaOp id levelCurveFunction Y ^ 2
            - potential Y * levelCurveFunction Y ^ 2

    lemma differentiableOn_levelCurveFunction :
            DifferentiableOn ℂ levelCurveFunction (ball (0 : ℂ) (1 / 10)) := fun Y hY ↦
        (differentiableAt_levelCurveFunction (by
            have := mem_ball_zero_iff.mp hY
            linarith)).differentiableWithinAt

    lemma differentiableOn_thetaOp_id {F : ℂ → ℂ} {r : ℝ}
            (hF : DifferentiableOn ℂ F (ball (0 : ℂ) r)) :
            DifferentiableOn ℂ (thetaOp id F) (ball (0 : ℂ) r) :=
        differentiableOn_id.mul (hF.deriv isOpen_ball)

    lemma differentiableOn_firstIntegral :
            DifferentiableOn ℂ firstIntegral (ball (0 : ℂ) (1 / 10)) := by
        have hu := differentiableOn_levelCurveFunction
        have h1 := differentiableOn_thetaOp_id hu
        have h2 := differentiableOn_thetaOp_id h1
        have hG : DifferentiableOn ℂ levelThirtyPolynomial (ball (0 : ℂ) (1 / 10)) := fun Y _ ↦
            (hasDerivAt_levelThirtyPolynomial Y).differentiableAt.differentiableWithinAt
        have hT : DifferentiableOn ℂ thetaG (ball (0 : ℂ) (1 / 10)) := fun Y _ ↦
            (hasDerivAt_thetaG Y).differentiableAt.differentiableWithinAt
        have hP : DifferentiableOn ℂ potential (ball (0 : ℂ) (1 / 10)) := fun Y _ ↦
            (hasDerivAt_potential Y).differentiableAt.differentiableWithinAt
        exact ((((differentiableOn_const 2).mul hu).mul ((hG.mul h2).add
            ((hT.div_const 2).mul h1))).sub (hG.mul (h1.pow 2))).sub (hP.mul (hu.pow 2))

    lemma deriv_firstIntegral {Y : ℂ} (hY : ‖Y‖ < 1 / 10) (h0 : Y ≠ 0) :
            deriv firstIntegral Y = 0 := by
        have hu := hasDerivAt_levelCurveFunction hY h0
        have h1 := hasDerivAt_thetaU hY h0
        have h2 := hasDerivAt_thetaThetaU hY h0
        have hG := hasDerivAt_levelThirtyPolynomial Y
        have hT := hasDerivAt_thetaG Y
        have hP := hasDerivAt_potential Y
        have hI := ((((hu.const_mul 2).mul ((hG.mul h2).add ((hT.div_const 2).mul h1))).sub
            (hG.mul (h1.pow 2))).sub (hP.mul (hu.pow 2)))
        have rel := levelThirty_relation hY h0
        obtain ⟨v1, hv1⟩ : ∃ v, levelCurveJet levelFirstNumerator levelFirstDenominator Y = Y * v :=
            ⟨levelCurveJet levelFirstNumerator levelFirstDenominator Y / Y, by field_simp⟩
        obtain ⟨v2, hv2⟩ :
                ∃ v, levelCurveJet levelSecondNumerator levelSecondDenominator Y = Y * v :=
            ⟨levelCurveJet levelSecondNumerator levelSecondDenominator Y / Y, by field_simp⟩
        obtain ⟨v3, hv3⟩ : ∃ v, levelCurveJet levelThirdNumerator levelThirdDenominator Y = Y * v :=
            ⟨levelCurveJet levelThirdNumerator levelThirdDenominator Y / Y, by field_simp⟩
        rw [hv1, hv2, hv3] at rel
        have rel' : levelThirtyPolynomial Y * v3
                + (9 * Y - 33 * Y ^ 2 - 432 * Y ^ 3 - 480 * Y ^ 4) * v2
                + (7 * Y - 38 * Y ^ 2 - 664 * Y ^ 3 - 940 * Y ^ 4) * v1
                + (2 - 16 * Y - 348 * Y ^ 2 - 600 * Y ^ 3) * levelCurveFunction Y = 0 := by
            apply mul_left_cancel₀ h0
            linear_combination rel
        have hI' : HasDerivAt firstIntegral _ Y := hI
        rw [hI'.deriv]
        simp only [Pi.mul_apply, Pi.add_apply, Pi.pow_apply, thetaU_eq hY h0,
            thetaThetaU_eq hY h0, hv1, hv2, hv3, mul_div_cancel_left₀ _ h0, thetaG, potential]
        linear_combination (2 * levelCurveFunction Y) * rel'

    lemma firstIntegral_eq_zero {Y : ℂ} (hY : ‖Y‖ < 1 / 10) : firstIntegral Y = 0 := by
        have h := eq_of_deriv_eq_zero_punctured differentiableOn_firstIntegral
            (fun Z hZ hZ0 ↦ deriv_firstIntegral (mem_ball_zero_iff.mp hZ) hZ0)
            (mem_ball_zero_iff.mpr hY)
        rw [h]
        simp [firstIntegral, thetaOp, potential]



    /- #### [9.5.5]  Equation for χ: χ = √G u solves 2 χ θ²χ − (θχ)² − K χ² = 0 for |X| < 1/10 -/

    noncomputable def rootSeries (Y : ℂ) : ℂ := levelThirtyRoot Y * levelCurveFunction Y

    noncomputable def coefficientK (Y : ℂ) : ℂ :=
        (4 * levelThirtyPolynomial Y * potential Y + 4 * levelThirtyPolynomial Y * thetaThetaG Y
            - 3 * thetaG Y ^ 2) / (4 * levelThirtyPolynomial Y ^ 2)

    lemma thetaRootSeries_eq {Y : ℂ} (hY : ‖Y‖ < 1 / 10) :
            thetaOp id rootSeries Y = thetaG Y / (2 * levelThirtyRoot Y) * levelCurveFunction Y
                + levelThirtyRoot Y * thetaOp id levelCurveFunction Y := by
        have hs := hasDerivAt_levelThirtyRoot (Y := Y) (by linarith)
        have hs0 := levelThirtyRoot_ne_zero (Y := Y) (by linarith)
        have hu := (differentiableAt_levelCurveFunction (X := Y) (by linarith)).hasDerivAt
        have hχ : HasDerivAt rootSeries _ Y := hs.mul hu
        simp only [thetaOp, id_eq, hχ.deriv, thetaG]
        field_simp

    lemma thetaThetaRootSeries_eq {Y : ℂ} (hY : ‖Y‖ < 1 / 10) :
            thetaOp id (thetaOp id rootSeries) Y
                = levelThirtyRoot Y * thetaOp id (thetaOp id levelCurveFunction) Y
                    + thetaG Y / levelThirtyRoot Y * thetaOp id levelCurveFunction Y
                    + (thetaThetaG Y / (2 * levelThirtyRoot Y)
                        - thetaG Y ^ 2 / (4 * levelThirtyRoot Y ^ 3)) * levelCurveFunction Y := by
        have hs := hasDerivAt_levelThirtyRoot (Y := Y) (by linarith)
        have hs0 := levelThirtyRoot_ne_zero (Y := Y) (by linarith)
        have hB := mem_ball_zero_iff.mpr hY
        have hu := (differentiableAt_levelCurveFunction (X := Y) (by linarith)).hasDerivAt
        have h1 := ((differentiableOn_thetaOp_id
            differentiableOn_levelCurveFunction).differentiableAt
                (isOpen_ball.mem_nhds hB)).hasDerivAt
        have hT := hasDerivAt_thetaG Y
        have hF : HasDerivAt (fun Z ↦ thetaG Z / (2 * levelThirtyRoot Z) * levelCurveFunction Z
                + levelThirtyRoot Z * thetaOp id levelCurveFunction Z) _ Y :=
            ((hT.div (hs.const_mul 2) (mul_ne_zero two_ne_zero hs0)).mul hu).add (hs.mul h1)
        have he : thetaOp id rootSeries =ᶠ[𝓝 Y] fun Z ↦
                thetaG Z / (2 * levelThirtyRoot Z) * levelCurveFunction Z
                    + levelThirtyRoot Z * thetaOp id levelCurveFunction Z :=
            Filter.eventually_of_mem (isOpen_ball.mem_nhds hB) fun Z hZ ↦
                thetaRootSeries_eq (mem_ball_zero_iff.mp hZ)
        rw [thetaOp, he.deriv_eq, hF.deriv]
        simp only [thetaOp, id_eq, thetaG, thetaThetaG, Pi.div_apply]
        field_simp
        ring

    lemma rootSeries_algebra (S U T1 T2 tg ttg pot : ℂ) (hS : S ≠ 0) :
            2 * (S * U) * (S * T2 + tg / S * T1 + (ttg / (2 * S) - tg ^ 2 / (4 * S ^ 3)) * U)
                - (tg / (2 * S) * U + S * T1) ^ 2
                - (4 * S ^ 2 * pot + 4 * S ^ 2 * ttg - 3 * tg ^ 2) / (4 * (S ^ 2) ^ 2) * (S * U) ^ 2
                = 2 * U * (S ^ 2 * T2 + tg / 2 * T1) - S ^ 2 * T1 ^ 2 - pot * U ^ 2 := by
        field_simp
        ring

    lemma rootSeries_equation {Y : ℂ} (hY : ‖Y‖ < 1 / 10) :
            2 * rootSeries Y * thetaOp id (thetaOp id rootSeries) Y - thetaOp id rootSeries Y ^ 2
                - coefficientK Y * rootSeries Y ^ 2 = 0 := by
        have hs0 := levelThirtyRoot_ne_zero (Y := Y) (by linarith)
        have hI := firstIntegral_eq_zero hY
        rw [firstIntegral, ← levelThirtyRoot_sq] at hI
        rw [thetaRootSeries_eq hY, thetaThetaRootSeries_eq hY, coefficientK, rootSeries,
            ← levelThirtyRoot_sq, rootSeries_algebra _ _ _ _ _ _ _ hs0]
        exact hI



    /- #### [9.5.6]  Derivatives: three derivatives of f(w) = w/(1 − w)² and of X = f(w) -/

    lemma hasDerivAt_linear_div_pow (a b : ℂ) (n : ℕ) {w : ℂ} (hw : 1 - w ≠ 0) :
            HasDerivAt (fun z : ℂ ↦ (a + b * z) / (1 - z) ^ (n + 1))
                ((b + (n + 1) * a + n * b * w) / (1 - w) ^ (n + 2)) w := by
        have h1 : HasDerivAt (fun z : ℂ ↦ a + b * z) b w := by
            simpa using ((hasDerivAt_id w).const_mul b).const_add a
        have h2 : HasDerivAt (fun z : ℂ ↦ (1 - z) ^ (n + 1))
                (((n + 1 : ℕ) : ℂ) * (1 - w) ^ n * (0 - 1)) w :=
            ((hasDerivAt_const w (1 : ℂ)).sub (hasDerivAt_id w)).pow (n + 1)
        have h := h1.div h2 (pow_ne_zero _ hw)
        refine h.congr_deriv ?_
        field_simp
        push_cast
        ring

    noncomputable def hauptmodulOfEtaQuotient (w : ℂ) : ℂ := w / (1 - w) ^ 2

    lemma one_sub_ne_zero_of_mem_ball {w : ℂ} (hw : w ∈ ball (0 : ℂ) 1) : 1 - w ≠ 0 :=
        one_sub_ne_zero_of_norm_lt_one (mem_ball_zero_iff.mp hw)

    lemma hasDerivAt_hauptmodulOfEtaQuotient {z : ℂ} (hz : z ∈ ball (0 : ℂ) 1) :
            HasDerivAt hauptmodulOfEtaQuotient ((1 + z) / (1 - z) ^ 3) z := by
        have h := hasDerivAt_linear_div_pow 0 1 1 (one_sub_ne_zero_of_mem_ball hz)
        refine (h.congr_deriv ?_).congr_of_eventuallyEq (Eventually.of_forall fun y ↦ ?_)
        next =>
            push_cast
            ring
        next => simp [hauptmodulOfEtaQuotient]

    lemma deriv_hauptmodulOfEtaQuotient {w : ℂ} (hw : w ∈ ball (0 : ℂ) 1) :
            deriv hauptmodulOfEtaQuotient w = (1 + w) / (1 - w) ^ 3
            ∧ deriv (deriv hauptmodulOfEtaQuotient) w = (4 + 2 * w) / (1 - w) ^ 4
            ∧ deriv (deriv (deriv hauptmodulOfEtaQuotient)) w = (18 + 6 * w) / (1 - w) ^ 5 := by
        have h1 : ∀ z ∈ ball (0 : ℂ) 1, HasDerivAt hauptmodulOfEtaQuotient ((1 + z) / (1 - z) ^ 3) z := fun _ hz ↦
            hasDerivAt_hauptmodulOfEtaQuotient hz
        have h2 : ∀ z ∈ ball (0 : ℂ) 1,
                HasDerivAt (fun y : ℂ ↦ (1 + y) / (1 - y) ^ 3) ((4 + 2 * z) / (1 - z) ^ 4) z :=
            fun z hz ↦ by
                have h := hasDerivAt_linear_div_pow 1 1 2 (one_sub_ne_zero_of_mem_ball hz)
                refine (h.congr_deriv ?_).congr_of_eventuallyEq (Eventually.of_forall fun y ↦ ?_)
                next =>
                    push_cast
                    ring
                next => simp
        have h3 : ∀ z ∈ ball (0 : ℂ) 1,
                HasDerivAt (fun y : ℂ ↦ (4 + 2 * y) / (1 - y) ^ 4) ((18 + 6 * z) / (1 - z) ^ 5) z :=
            fun z hz ↦ by
                have h := hasDerivAt_linear_div_pow 4 2 3 (one_sub_ne_zero_of_mem_ball hz)
                refine h.congr_deriv ?_
                push_cast
                ring
        have E1 : deriv hauptmodulOfEtaQuotient =ᶠ[𝓝 w] fun y : ℂ ↦ (1 + y) / (1 - y) ^ 3 :=
            Filter.eventually_of_mem (isOpen_ball.mem_nhds hw) fun z hz ↦ (h1 z hz).deriv
        have E2 : deriv (deriv hauptmodulOfEtaQuotient) =ᶠ[𝓝 w] fun y : ℂ ↦ (4 + 2 * y) / (1 - y) ^ 4 :=
            Filter.eventually_of_mem (isOpen_ball.mem_nhds hw) fun z hz ↦ by
                have e : deriv hauptmodulOfEtaQuotient =ᶠ[𝓝 z] fun y : ℂ ↦ (1 + y) / (1 - y) ^ 3 :=
                    Filter.eventually_of_mem (isOpen_ball.mem_nhds hz) fun y hy ↦ (h1 y hy).deriv
                rw [e.deriv_eq]
                exact (h2 z hz).deriv
        refine ⟨(h1 w hw).deriv, ?_, ?_⟩
        next =>
            rw [E1.deriv_eq]
            exact (h2 w hw).deriv
        next =>
            rw [E2.deriv_eq]
            exact (h3 w hw).deriv

    lemma differentiableOn_nome :
            DifferentiableOn ℂ levelThirtyEtaQuotientNome (ball (0 : ℂ) 1) := fun _ hq ↦
        (differentiableAt_levelThirtyEtaQuotientNome
            (mem_ball_zero_iff.mp hq)).differentiableWithinAt

    lemma deriv_hauptmodul_three {q : ℂ} (hq : q ∈ ball (0 : ℂ) (3 / 25)) :
            deriv levelThirtyHauptmodulNome q
                = (1 + levelThirtyEtaQuotientNome q) / (1 - levelThirtyEtaQuotientNome q) ^ 3
                    * deriv levelThirtyEtaQuotientNome q
            ∧ deriv (deriv levelThirtyHauptmodulNome) q
                = (4 + 2 * levelThirtyEtaQuotientNome q) / (1 - levelThirtyEtaQuotientNome q) ^ 4
                        * deriv levelThirtyEtaQuotientNome q ^ 2
                    + (1 + levelThirtyEtaQuotientNome q) / (1 - levelThirtyEtaQuotientNome q) ^ 3
                        * deriv (deriv levelThirtyEtaQuotientNome) q
            ∧ deriv (deriv (deriv levelThirtyHauptmodulNome)) q
                = (18 + 6 * levelThirtyEtaQuotientNome q) / (1 - levelThirtyEtaQuotientNome q) ^ 5
                        * deriv levelThirtyEtaQuotientNome q ^ 3
                    + 3 * ((4 + 2 * levelThirtyEtaQuotientNome q)
                        / (1 - levelThirtyEtaQuotientNome q) ^ 4)
                        * deriv levelThirtyEtaQuotientNome q
                        * deriv (deriv levelThirtyEtaQuotientNome) q
                    + (1 + levelThirtyEtaQuotientNome q) / (1 - levelThirtyEtaQuotientNome q) ^ 3
                        * deriv (deriv (deriv levelThirtyEtaQuotientNome)) q := by
        have hsub : ball (0 : ℂ) (3 / 25) ⊆ ball (0 : ℂ) 1 := ball_subset_ball (by norm_num)
        have hW := differentiableOn_nome
        have hW1 := hW.deriv isOpen_ball
        have hW2 := hW1.deriv isOpen_ball
        have hf : DifferentiableOn ℂ hauptmodulOfEtaQuotient (ball (0 : ℂ) 1) := fun _ hz ↦
            (hasDerivAt_hauptmodulOfEtaQuotient hz).differentiableAt.differentiableWithinAt
        have hmaps : Set.MapsTo levelThirtyEtaQuotientNome (ball (0 : ℂ) (3 / 25))
                (ball (0 : ℂ) 1) := fun z hz ↦ by
            rw [mem_ball_zero_iff]
            exact lt_of_le_of_lt (ParametrizationDisc.norm_nome_le (mem_ball_zero_iff.mp hz))
                (by norm_num)
        obtain ⟨e1, e2, e3⟩ := SchwarzianForm.deriv_comp_three isOpen_ball isOpen_ball hf hmaps
            (fun z hz ↦ (hW.differentiableAt (isOpen_ball.mem_nhds (hsub hz))).hasDerivAt)
            (fun z hz ↦ (hW1.differentiableAt (isOpen_ball.mem_nhds (hsub hz))).hasDerivAt)
            (fun z hz ↦ (hW2.differentiableAt (isOpen_ball.mem_nhds (hsub hz))).hasDerivAt) hq
        obtain ⟨f1, f2, f3⟩ := deriv_hauptmodulOfEtaQuotient (hmaps hq)
        rw [f1] at e1
        rw [f2, f1] at e2
        rw [f3, f2, f1] at e3
        exact ⟨e1, e2, e3⟩



    /- #### [9.5.7]  Schwarzian identity in q: the identity of 9.3.3 in the variable q -/

    lemma schwarzian_nome {q : ℂ} (hq : q ∈ ball (0 : ℂ) 1) (hq0 : q ≠ 0) :
            SchwarzianForm.listPolynomial SchwarzianForm.denominatorList
                    (levelThirtyEtaQuotientNome q)
                    * (q ^ 2 * (2 * deriv levelThirtyEtaQuotientNome q
                            * deriv (deriv (deriv levelThirtyEtaQuotientNome)) q
                        - 3 * deriv (deriv levelThirtyEtaQuotientNome) q ^ 2)
                    - deriv levelThirtyEtaQuotientNome q ^ 2)
                = SchwarzianForm.listPolynomial SchwarzianForm.numeratorList
                    (levelThirtyEtaQuotientNome q) * q ^ 2
                    * deriv levelThirtyEtaQuotientNome q ^ 4 := by
        have hqn : ‖q‖ < 1 := mem_ball_zero_iff.mp hq
        have hτ : 0 < (Complex.log q / (2 * π * I)).im := by
            rw [show Complex.log q / (2 * π * I) = ((-(1 / (2 * π)) : ℝ) : ℂ) * I * Complex.log q by
                push_cast
                field_simp
                rw [I_sq]
                ring]
            rw [mul_assoc, Complex.im_ofReal_mul, Complex.I_mul_im, Complex.log_re]
            have h1 : Real.log ‖q‖ < 0 := Real.log_neg (norm_pos_iff.mpr hq0) hqn
            have := Real.pi_pos
            have h2 : 0 < 1 / (2 * π) := by positivity
            nlinarith
        have he : cexp (2 * π * I * (Complex.log q / (2 * π * I))) = q := by
            rw [mul_div_cancel₀ _ (by simp [Real.pi_ne_zero] : (2 * π * I : ℂ) ≠ 0),
                Complex.exp_log hq0]
        have h0 := SchwarzianIdentity.schwarzianForm_eq_zero hτ
        rw [show levelThirtyEtaQuotient
                = fun σ ↦ levelThirtyEtaQuotientNome (cexp (2 * π * I * σ)) from
            funext levelThirtyEtaQuotient_eq_nome,
            SchwarzianForm.schwarzianForm_exp differentiableOn_nome hτ, he] at h0
        obtain ⟨i2, i3⟩ := SchwarzianForm.eulerDerivative_iterate differentiableOn_nome hq
        have h1 := (mul_eq_zero.mp h0).resolve_left
            (pow_ne_zero 4 (by simp [Real.pi_ne_zero] : (2 * π * I : ℂ) ≠ 0))
        rw [i2, i3, SchwarzianForm.eulerDerivative, SchwarzianForm.schwarzianPolynomial] at h1
        have h2 : q ^ 2 * (SchwarzianForm.listPolynomial SchwarzianForm.denominatorList
                    (levelThirtyEtaQuotientNome q)
                    * (q ^ 2 * (2 * deriv levelThirtyEtaQuotientNome q
                            * deriv (deriv (deriv levelThirtyEtaQuotientNome)) q
                        - 3 * deriv (deriv levelThirtyEtaQuotientNome) q ^ 2)
                    - deriv levelThirtyEtaQuotientNome q ^ 2)
                - SchwarzianForm.listPolynomial SchwarzianForm.numeratorList
                    (levelThirtyEtaQuotientNome q) * q ^ 2
                        * deriv levelThirtyEtaQuotientNome q ^ 4) = 0 := by
            push_cast at h1
            linear_combination h1
        exact sub_eq_zero.mp ((mul_eq_zero.mp h2).resolve_left (pow_ne_zero 2 hq0))



    /- #### [9.5.8]  Rational identities: for q X′/X, for the Schwarzian of X = f(w), and for K -/

    lemma logarithmic_algebra (q X X1 X2 X3 K : ℂ) (hX : X ≠ 0) (hX1 : X1 ≠ 0) :
            (2 * (q * X1 / X) * (X / X1 * ((X2 + q * X3) / X1 - q * X2 ^ 2 / X1 ^ 2
                    - (X1 + q * X2) / X + q * X1 ^ 2 / X ^ 2))
                - (1 + q * X2 / X1 - q * X1 / X) ^ 2 - K * (q * X1 / X) ^ 2) * (X1 ^ 2 * X ^ 2)
                = X ^ 2 * (q ^ 2 * (2 * X1 * X3 - 3 * X2 ^ 2) - X1 ^ 2)
                    - (K - 1) * q ^ 2 * X1 ^ 4 := by
        field_simp
        ring

    lemma schwarzian_combination (q X G Knum Kv den num d1 d2 d3 W1 W2 W3 : ℂ)
            (hW : den * (q ^ 2 * (2 * W1 * W3 - 3 * W2 ^ 2) - W1 ^ 2) = num * q ^ 2 * W1 ^ 4)
            (hS : den * ((Knum - 4 * G ^ 2) * d1 ^ 4
                    - 4 * G ^ 2 * X ^ 2 * (2 * d1 * d3 - 3 * d2 ^ 2))
                = 4 * G ^ 2 * X ^ 2 * d1 ^ 2 * num)
            (hK : Kv * (4 * G ^ 2) = Knum) :
            (X ^ 2 * (q ^ 2 * (2 * (d1 * W1) * (d3 * W1 ^ 3 + 3 * d2 * W1 * W2 + d1 * W3)
                    - 3 * (d2 * W1 ^ 2 + d1 * W2) ^ 2) - (d1 * W1) ^ 2)
                - (Kv - 1) * q ^ 2 * (d1 * W1) ^ 4) * (4 * G ^ 2 * den) = 0 := by
        linear_combination (4 * G ^ 2 * X ^ 2 * d1 ^ 2) * hW - (q ^ 2 * W1 ^ 4) * hS
            - (q ^ 2 * d1 ^ 4 * W1 ^ 4 * den) * hK

    lemma coefficientK_relation {W : ℂ} (hW : 1 - W ≠ 0) :
            SchwarzianForm.listPolynomial SchwarzianForm.denominatorList W
                    * ((4 * levelThirtyPolynomial (W / (1 - W) ^ 2) * potential (W / (1 - W) ^ 2)
                            + 4 * levelThirtyPolynomial (W / (1 - W) ^ 2)
                                * thetaThetaG (W / (1 - W) ^ 2)
                            - 3 * thetaG (W / (1 - W) ^ 2) ^ 2
                            - 4 * levelThirtyPolynomial (W / (1 - W) ^ 2) ^ 2)
                        * ((1 + W) / (1 - W) ^ 3) ^ 4
                    - 4 * levelThirtyPolynomial (W / (1 - W) ^ 2) ^ 2 * (W / (1 - W) ^ 2) ^ 2
                        * (2 * ((1 + W) / (1 - W) ^ 3) * ((18 + 6 * W) / (1 - W) ^ 5)
                            - 3 * ((4 + 2 * W) / (1 - W) ^ 4) ^ 2))
                = 4 * levelThirtyPolynomial (W / (1 - W) ^ 2) ^ 2 * (W / (1 - W) ^ 2) ^ 2
                    * ((1 + W) / (1 - W) ^ 3) ^ 2
                    * SchwarzianForm.listPolynomial SchwarzianForm.numeratorList W := by
        simp only [SchwarzianForm.listPolynomial, SchwarzianForm.denominatorList,
            SchwarzianForm.numeratorList, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
            levelThirtyPolynomial, thetaG, thetaThetaG, potential]
        push_cast
        field_simp
        ring



    /- #### [9.5.9]  Nonvanishing: den(w) ≠ 0 for 0 < |w| ≤ 18/125 -/

    lemma quadratic_ne_zero {W a : ℂ} (hW : ‖W‖ ≤ 18 / 125) (ha : ‖a‖ ≤ 6) :
            W ^ 2 + a * W + 1 ≠ 0 := by
        intro h
        have h1 : (1 : ℂ) = -(W ^ 2 + a * W) := by linear_combination h
        have h2 := congrArg norm h1
        rw [norm_one, norm_neg] at h2
        have h3 := norm_add_le (W ^ 2) (a * W)
        rw [norm_pow, norm_mul] at h3
        have h4 := mul_le_mul ha hW (norm_nonneg W) (by norm_num)
        nlinarith [norm_nonneg W]

    lemma denominator_ne_zero {W : ℂ} (hW : ‖W‖ ≤ 18 / 125) (h0 : W ≠ 0) :
            SchwarzianForm.listPolynomial SchwarzianForm.denominatorList W ≠ 0 := by
        have e : SchwarzianForm.listPolynomial SchwarzianForm.denominatorList W
                = W ^ 2 * ((W ^ 2 + (-6) * W + 1) ^ 2 * ((W ^ 2 + (-1) * W + 1) ^ 2
                    * (W ^ 2 + 3 * W + 1) ^ 2)) := by
            simp only [SchwarzianForm.listPolynomial, SchwarzianForm.denominatorList, List.map_cons,
                List.map_nil, List.sum_cons, List.sum_nil]
            push_cast
            ring
        rw [e]
        exact mul_ne_zero (pow_ne_zero 2 h0) (mul_ne_zero
            (pow_ne_zero 2 (quadratic_ne_zero hW (by norm_num)))
            (mul_ne_zero (pow_ne_zero 2 (quadratic_ne_zero hW (by norm_num)))
                (pow_ne_zero 2 (quadratic_ne_zero hW (by norm_num)))))



    /- #### [9.5.10]  Equation for ψ: ψ = q X′/X solves the equation of 9.5.2 for 0 < |q| < 3/25 -/

    noncomputable def hauptmodulRatio (q : ℂ) : ℂ :=
        levelThirtyHauptmodulNome q / deriv levelThirtyHauptmodulNome q

    noncomputable def logarithmicFactor (q : ℂ) : ℂ :=
        deriv levelThirtyHauptmodulNome q * (1 - levelThirtyEtaQuotientNome q) ^ 2
            / ParametrizationDisc.nomeQuotient q

    lemma facts_on_disc {q : ℂ} (hq : q ∈ ball (0 : ℂ) (3 / 25)) :
            ‖q‖ < 1 ∧ ‖levelThirtyEtaQuotientNome q‖ ≤ 18 / 125
            ∧ 1 - levelThirtyEtaQuotientNome q ≠ 0 ∧ ‖levelThirtyHauptmodulNome q‖ < 1 / 5
            ∧ deriv levelThirtyHauptmodulNome q ≠ 0 := by
        have h := mem_ball_zero_iff.mp hq
        have hw := ParametrizationDisc.norm_nome_le h
        exact ⟨by linarith, hw, one_sub_ne_zero_of_norm_lt_one (lt_of_le_of_lt hw (by norm_num)),
            ParametrizationDisc.norm_hauptmodul_lt h,
            ParametrizationDisc.deriv_hauptmodul_ne_zero h⟩

    lemma differentiableOn_hauptmodul :
            DifferentiableOn ℂ levelThirtyHauptmodulNome (ball (0 : ℂ) (3 / 25)) := fun q hq ↦ by
        obtain ⟨h1, h2, -, -, -⟩ := facts_on_disc hq
        exact (differentiableAt_levelThirtyHauptmodulNome h1
            (lt_of_le_of_lt h2 (by norm_num))).differentiableWithinAt

    lemma nomeQuotient_ne_zero {q : ℂ} (hq : ‖q‖ < 1) :
            ParametrizationDisc.nomeQuotient q ≠ 0 := by
        have hne : ∀ {δ : ℕ}, δ ≠ 0 → eulerFunctionTprod (q ^ δ) ≠ 0 :=
            fun hδ ↦ eulerFunctionTprod_pow_ne_zero hq hδ
        have h1 : eulerFunctionTprod q ≠ 0 := eulerFunctionTprod_ne_zero hq
        exact div_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero h1 (hne (by norm_num)))
            (hne (by norm_num))) (hne (by norm_num)))
            (mul_ne_zero (mul_ne_zero (mul_ne_zero (hne (by norm_num)) (hne (by norm_num)))
                (hne (by norm_num))) (hne (by norm_num)))

    lemma hauptmodul_ne_zero {q : ℂ} (hq : q ∈ ball (0 : ℂ) (3 / 25)) (h0 : q ≠ 0) :
            levelThirtyHauptmodulNome q ≠ 0 := by
        obtain ⟨h1, -, h3, -, -⟩ := facts_on_disc hq
        exact div_ne_zero (levelThirtyEtaQuotientNome_ne_zero h1 h0) (pow_ne_zero 2 h3)

    lemma logarithmicFactor_eq {q : ℂ} (hq : q ∈ ball (0 : ℂ) (3 / 25)) (h0 : q ≠ 0) :
            logarithmicFactor q
                = q * deriv levelThirtyHauptmodulNome q / levelThirtyHauptmodulNome q := by
        obtain ⟨h1, -, h3, -, -⟩ := facts_on_disc hq
        have hP := nomeQuotient_ne_zero h1
        rw [logarithmicFactor, levelThirtyHauptmodulNome,
            ParametrizationDisc.levelThirtyEtaQuotientNome_eq]
        rw [ParametrizationDisc.levelThirtyEtaQuotientNome_eq] at h3
        field_simp

    lemma mem_nhds_punctured_disc {q : ℂ} (hq : q ∈ ball (0 : ℂ) (3 / 25)) (h0 : q ≠ 0) :
            {p : ℂ | p ∈ ball (0 : ℂ) (3 / 25) ∧ p ≠ 0} ∈ 𝓝 q :=
        (isOpen_ball.inter isOpen_ne).mem_nhds ⟨hq, h0⟩

    lemma thetaOp_logarithmicFactor {q : ℂ} (hq : q ∈ ball (0 : ℂ) (3 / 25)) (h0 : q ≠ 0) :
            thetaOp hauptmodulRatio logarithmicFactor q
                = 1 + q * deriv (deriv levelThirtyHauptmodulNome) q
                        / deriv levelThirtyHauptmodulNome q
                    - q * deriv levelThirtyHauptmodulNome q / levelThirtyHauptmodulNome q := by
        obtain ⟨-, -, -, -, h5⟩ := facts_on_disc hq
        have hX0 := hauptmodul_ne_zero hq h0
        have hXd := differentiableOn_hauptmodul
        have hX := (hXd.differentiableAt (isOpen_ball.mem_nhds hq)).hasDerivAt
        have hX1 := ((hXd.deriv isOpen_ball).differentiableAt (isOpen_ball.mem_nhds hq)).hasDerivAt
        have hF : HasDerivAt (fun p ↦ p * deriv levelThirtyHauptmodulNome p
                / levelThirtyHauptmodulNome p) _ q := ((hasDerivAt_id q).mul hX1).div hX hX0
        have he : logarithmicFactor =ᶠ[𝓝 q] fun p ↦ p * deriv levelThirtyHauptmodulNome p
                / levelThirtyHauptmodulNome p :=
            Filter.eventually_of_mem (mem_nhds_punctured_disc hq h0) fun p hp ↦
                logarithmicFactor_eq hp.1 hp.2
        rw [thetaOp, he.deriv_eq, hF.deriv, hauptmodulRatio]
        simp only [id_eq, Pi.mul_apply]
        field_simp

    lemma thetaOp_thetaOp_logarithmicFactor {q : ℂ} (hq : q ∈ ball (0 : ℂ) (3 / 25))
            (h0 : q ≠ 0) :
            thetaOp hauptmodulRatio (thetaOp hauptmodulRatio logarithmicFactor) q
                = levelThirtyHauptmodulNome q / deriv levelThirtyHauptmodulNome q
                    * ((deriv (deriv levelThirtyHauptmodulNome) q
                            + q * deriv (deriv (deriv levelThirtyHauptmodulNome)) q)
                            / deriv levelThirtyHauptmodulNome q
                        - q * deriv (deriv levelThirtyHauptmodulNome) q ^ 2
                            / deriv levelThirtyHauptmodulNome q ^ 2
                        - (deriv levelThirtyHauptmodulNome q
                            + q * deriv (deriv levelThirtyHauptmodulNome) q)
                            / levelThirtyHauptmodulNome q
                        + q * deriv levelThirtyHauptmodulNome q ^ 2
                            / levelThirtyHauptmodulNome q ^ 2) := by
        obtain ⟨-, -, -, -, h5⟩ := facts_on_disc hq
        have hX0 := hauptmodul_ne_zero hq h0
        have hXd := differentiableOn_hauptmodul
        have hXd1 := hXd.deriv isOpen_ball
        have hXd2 := hXd1.deriv isOpen_ball
        have hX := (hXd.differentiableAt (isOpen_ball.mem_nhds hq)).hasDerivAt
        have hX1 := (hXd1.differentiableAt (isOpen_ball.mem_nhds hq)).hasDerivAt
        have hX2 := (hXd2.differentiableAt (isOpen_ball.mem_nhds hq)).hasDerivAt
        have hF : HasDerivAt (fun p ↦ 1 + p * deriv (deriv levelThirtyHauptmodulNome) p
                    / deriv levelThirtyHauptmodulNome p
                - p * deriv levelThirtyHauptmodulNome p / levelThirtyHauptmodulNome p) _ q :=
            ((((hasDerivAt_id q).mul hX2).div hX1 h5).const_add 1).sub
                (((hasDerivAt_id q).mul hX1).div hX hX0)
        have he : thetaOp hauptmodulRatio logarithmicFactor =ᶠ[𝓝 q] fun p ↦
                1 + p * deriv (deriv levelThirtyHauptmodulNome) p
                        / deriv levelThirtyHauptmodulNome p
                    - p * deriv levelThirtyHauptmodulNome p / levelThirtyHauptmodulNome p :=
            Filter.eventually_of_mem (mem_nhds_punctured_disc hq h0) fun p hp ↦
                thetaOp_logarithmicFactor hp.1 hp.2
        rw [thetaOp, he.deriv_eq, hF.deriv, hauptmodulRatio]
        simp only [id_eq, Pi.mul_apply]
        field_simp
        ring

    lemma logarithmicFactor_equation {q : ℂ} (hq : q ∈ ball (0 : ℂ) (3 / 25)) (h0 : q ≠ 0) :
            2 * logarithmicFactor q
                    * thetaOp hauptmodulRatio (thetaOp hauptmodulRatio logarithmicFactor) q
                - thetaOp hauptmodulRatio logarithmicFactor q ^ 2
                - coefficientK (levelThirtyHauptmodulNome q) * logarithmicFactor q ^ 2 = 0 := by
        obtain ⟨h1, h2, h3, h4, h5⟩ := facts_on_disc hq
        have hX0 := hauptmodul_ne_zero hq h0
        have hW0 := levelThirtyEtaQuotientNome_ne_zero h1 h0
        have hG := levelThirtyPolynomial_ne_zero h4
        have hden := denominator_ne_zero h2 hW0
        obtain ⟨c1, c2, c3⟩ := deriv_hauptmodul_three hq
        have hWs := schwarzian_nome (mem_ball_zero_iff.mpr h1) h0
        have hK : coefficientK (levelThirtyHauptmodulNome q)
                * (4 * levelThirtyPolynomial (levelThirtyHauptmodulNome q) ^ 2)
                = 4 * levelThirtyPolynomial (levelThirtyHauptmodulNome q)
                        * potential (levelThirtyHauptmodulNome q)
                    + 4 * levelThirtyPolynomial (levelThirtyHauptmodulNome q)
                        * thetaThetaG (levelThirtyHauptmodulNome q)
                    - 3 * thetaG (levelThirtyHauptmodulNome q) ^ 2 := by
            rw [coefficientK, div_mul_cancel₀ _ (mul_ne_zero four_ne_zero (pow_ne_zero 2 hG))]
        have hcomb := schwarzian_combination q (levelThirtyHauptmodulNome q)
            (levelThirtyPolynomial (levelThirtyHauptmodulNome q)) _
            (coefficientK (levelThirtyHauptmodulNome q)) _ _ _ _ _ _ _ _ hWs (coefficientK_relation h3) hK
        have hS := (mul_eq_zero.mp hcomb).resolve_right
            (mul_ne_zero (mul_ne_zero four_ne_zero (pow_ne_zero 2 hG)) hden)
        have la := logarithmic_algebra q (levelThirtyHauptmodulNome q)
            (deriv levelThirtyHauptmodulNome q) (deriv (deriv levelThirtyHauptmodulNome) q)
            (deriv (deriv (deriv levelThirtyHauptmodulNome)) q)
            (coefficientK (levelThirtyHauptmodulNome q)) hX0 h5
        rw [logarithmicFactor_eq hq h0, thetaOp_logarithmicFactor hq h0,
            thetaOp_thetaOp_logarithmicFactor hq h0]
        refine (mul_eq_zero.mp (la.trans ?_)).resolve_right
            (mul_ne_zero (pow_ne_zero 2 h5) (pow_ne_zero 2 hX0))
        rw [c3, c2, c1]
        exact hS



    /- #### [9.5.11]  Conclusion: Proposition 4.4 on a small disc, q X′ = X √G(X) F30(X) -/

    lemma thetaOp_comp {F : ℂ → ℂ} {q : ℂ} (hq : q ∈ ball (0 : ℂ) (3 / 25))
            (hF : DifferentiableAt ℂ F (levelThirtyHauptmodulNome q)) :
            thetaOp hauptmodulRatio (fun p ↦ F (levelThirtyHauptmodulNome p)) q
                = thetaOp id F (levelThirtyHauptmodulNome q) := by
        obtain ⟨-, -, -, -, h5⟩ := facts_on_disc hq
        have hX := (differentiableOn_hauptmodul.differentiableAt
            (isOpen_ball.mem_nhds hq)).hasDerivAt
        have h : HasDerivAt (fun p ↦ F (levelThirtyHauptmodulNome p))
                (deriv F (levelThirtyHauptmodulNome q) * deriv levelThirtyHauptmodulNome q) q :=
            hF.hasDerivAt.comp q hX
        rw [thetaOp, thetaOp, hauptmodulRatio, id_eq, h.deriv]
        field_simp

    lemma differentiableOn_rootSeries :
            DifferentiableOn ℂ rootSeries (ball (0 : ℂ) (1 / 10)) := fun Y hY ↦ by
        have h := mem_ball_zero_iff.mp hY
        exact ((differentiableAt_levelThirtyRoot (X := Y) (by linarith)).mul
            (differentiableAt_levelCurveFunction (X := Y) (by linarith))).differentiableWithinAt

    lemma rootSeries_zero : rootSeries 0 = 1 := by
        simp [rootSeries, levelThirtyRoot, levelCurveFunction_zero]

    lemma nomeQuotient_zero : ParametrizationDisc.nomeQuotient 0 = 1 := by
        simp [ParametrizationDisc.nomeQuotient, ParametrizationDisc.nomeNumerator,
            ParametrizationDisc.nomeDenominator, CuspGrowth.eulerFunctionTprod_zero]

    lemma logarithmicFactor_zero : logarithmicFactor 0 = 1 := by
        have h0 : (0 : ℂ) ∈ ball (0 : ℂ) (3 / 25) := mem_ball_self (by norm_num)
        have hP := (ParametrizationDisc.differentiableAt_nomeQuotient (q := 0) (by simp)).hasDerivAt
        have hw : HasDerivAt levelThirtyEtaQuotientNome
                (1 * ParametrizationDisc.nomeQuotient 0
                    + 0 * deriv ParametrizationDisc.nomeQuotient 0) 0 := by
            have h := (hasDerivAt_id (0 : ℂ)).mul hP
            refine h.congr_of_eventuallyEq (Eventually.of_forall fun z ↦ ?_)
            rw [ParametrizationDisc.levelThirtyEtaQuotientNome_eq]
            rfl
        have hW0 : levelThirtyEtaQuotientNome 0 = 0 := by
            rw [ParametrizationDisc.levelThirtyEtaQuotientNome_eq, zero_mul]
        rw [logarithmicFactor, (deriv_hauptmodul_three h0).1, hw.deriv, hW0, nomeQuotient_zero]
        norm_num

    lemma localParametrization : ParametrizationDisc.LocalParametrization := by
        have h00 : (0 : ℂ) ∈ ball (0 : ℂ) (3 / 25) := mem_ball_self (by norm_num)
        have hX0 := ParametrizationDisc.levelThirtyHauptmodulNome_zero
        have hXd := differentiableOn_hauptmodul
        have hXc : ContinuousAt levelThirtyHauptmodulNome 0 :=
            (hXd.differentiableAt (isOpen_ball.mem_nhds h00)).continuousAt
        have hRc : ContinuousAt (fun q ↦ rootSeries (levelThirtyHauptmodulNome q)) 0 := by
            have h1 : ContinuousAt rootSeries (levelThirtyHauptmodulNome 0) := by
                rw [hX0]
                exact (differentiableOn_rootSeries.differentiableAt (isOpen_ball.mem_nhds
                    (mem_ball_self (by norm_num : (0 : ℝ) < 1 / 10)))).continuousAt
            exact h1.comp hXc
        have hev1 : ∀ᶠ q in 𝓝 (0 : ℂ), levelThirtyHauptmodulNome q ∈ ball (0 : ℂ) (1 / 10) :=
            hXc.eventually (isOpen_ball.mem_nhds (by
                rw [hX0]
                exact mem_ball_self (by norm_num : (0 : ℝ) < 1 / 10)))
        have hev2 : ∀ᶠ q in 𝓝 (0 : ℂ), rootSeries (levelThirtyHauptmodulNome q) ≠ 0 :=
            hRc.eventually_ne (by
                rw [hX0, rootSeries_zero]
                exact one_ne_zero)
        have hev3 : ∀ᶠ q in 𝓝 (0 : ℂ), q ∈ ball (0 : ℂ) (3 / 25) := isOpen_ball.mem_nhds h00
        obtain ⟨ε, hε, hb⟩ := Metric.eventually_nhds_iff.mp (hev1.and (hev2.and hev3))
        have hB : ∀ p ∈ ball (0 : ℂ) ε, levelThirtyHauptmodulNome p ∈ ball (0 : ℂ) (1 / 10)
                ∧ rootSeries (levelThirtyHauptmodulNome p) ≠ 0 ∧ p ∈ ball (0 : ℂ) (3 / 25) :=
            fun p hp ↦ hb (mem_ball.mp hp)
        have hsub : ∀ {F : ℂ → ℂ}, DifferentiableOn ℂ F (ball (0 : ℂ) (3 / 25)) →
                DifferentiableOn ℂ F (ball (0 : ℂ) ε) := fun hF p hp ↦
            (hF.differentiableAt (isOpen_ball.mem_nhds (hB p hp).2.2)).differentiableWithinAt
        have hXd1 := hXd.deriv isOpen_ball
        have hξ : DifferentiableOn ℂ hauptmodulRatio (ball (0 : ℂ) (3 / 25)) :=
            hXd.div hXd1 fun p hp ↦ (facts_on_disc hp).2.2.2.2
        have hψ : DifferentiableOn ℂ logarithmicFactor (ball (0 : ℂ) (3 / 25)) := by
            have hW : DifferentiableOn ℂ levelThirtyEtaQuotientNome (ball (0 : ℂ) (3 / 25)) :=
                differentiableOn_nome.mono (ball_subset_ball (by norm_num))
            have hP : DifferentiableOn ℂ ParametrizationDisc.nomeQuotient (ball (0 : ℂ) (3 / 25)) :=
                fun p hp ↦ (ParametrizationDisc.differentiableAt_nomeQuotient
                    (facts_on_disc hp).1).differentiableWithinAt
            exact (hXd1.mul (((differentiableOn_const 1).sub hW).pow 2)).div hP fun p hp ↦
                nomeQuotient_ne_zero (facts_on_disc hp).1
        have hZ2 : DifferentiableOn ℂ (fun p ↦ rootSeries (levelThirtyHauptmodulNome p))
                (ball (0 : ℂ) ε) := fun p hp ↦
            ((differentiableOn_rootSeries.differentiableAt
                (isOpen_ball.mem_nhds (hB p hp).1)).comp p (hXd.differentiableAt
                    (isOpen_ball.mem_nhds (hB p hp).2.2))).differentiableWithinAt
        have hθ : ∀ p ∈ ball (0 : ℂ) ε,
                thetaOp hauptmodulRatio (fun p ↦ rootSeries (levelThirtyHauptmodulNome p)) p
                    = thetaOp id rootSeries (levelThirtyHauptmodulNome p) := fun p hp ↦
            thetaOp_comp (hB p hp).2.2
                (differentiableOn_rootSeries.differentiableAt (isOpen_ball.mem_nhds (hB p hp).1))
        have hθθ : ∀ p ∈ ball (0 : ℂ) ε,
                thetaOp hauptmodulRatio (thetaOp hauptmodulRatio
                    (fun p ↦ rootSeries (levelThirtyHauptmodulNome p))) p
                    = thetaOp id (thetaOp id rootSeries) (levelThirtyHauptmodulNome p) := by
            intro p hp
            have he : thetaOp hauptmodulRatio (fun p ↦ rootSeries (levelThirtyHauptmodulNome p))
                    =ᶠ[𝓝 p] fun p ↦ thetaOp id rootSeries (levelThirtyHauptmodulNome p) :=
                Filter.eventually_of_mem (isOpen_ball.mem_nhds hp) hθ
            rw [thetaOp, he.deriv_eq]
            exact thetaOp_comp (hB p hp).2.2
                ((differentiableOn_thetaOp_id differentiableOn_rootSeries).differentiableAt
                    (isOpen_ball.mem_nhds (hB p hp).1))
        refine ⟨ε, hε, fun q hq ↦ ?_⟩
        have hqB : q ∈ ball (0 : ℂ) ε := mem_ball_zero_iff.mpr hq
        have key := eq_of_firstIntegral (ξ := hauptmodulRatio)
            (K := fun p ↦ coefficientK (levelThirtyHauptmodulNome p)) (Z₁ := logarithmicFactor)
            (Z₂ := fun p ↦ rootSeries (levelThirtyHauptmodulNome p)) (r := ε) (hsub hξ)
            (by rw [hauptmodulRatio, hX0, zero_div])
            (fun p hp hp0 ↦ div_ne_zero (hauptmodul_ne_zero (hB p hp).2.2 hp0)
                (facts_on_disc (hB p hp).2.2).2.2.2.2)
            (hsub hψ) hZ2
            (fun p hp ↦ by
                obtain ⟨h1, -, h3, -, h5⟩ := facts_on_disc (hB p hp).2.2
                exact div_ne_zero (mul_ne_zero h5 (pow_ne_zero 2 h3)) (nomeQuotient_ne_zero h1))
            (fun p hp ↦ (hB p hp).2.1)
            (fun p hp hp0 ↦ logarithmicFactor_equation (hB p hp).2.2 hp0)
            (fun p hp _ ↦ by
                rw [hθθ p hp, hθ p hp]
                exact rootSeries_equation (mem_ball_zero_iff.mp (hB p hp).1))
            (by rw [logarithmicFactor_zero, hX0, rootSeries_zero]) hqB
        by_cases hq0 : q = 0
        next =>
            rw [hq0, hX0]
            simp
        next =>
            obtain ⟨hX1, -, hq3⟩ := hB q hqB
            have hXne := hauptmodul_ne_zero hq3 hq0
            have hu := (hasSum_levelCurveFunction (X := levelThirtyHauptmodulNome q) (by
                have := mem_ball_zero_iff.mp hX1
                linarith)).tsum_eq
            rw [logarithmicFactor_eq hq3 hq0, div_eq_iff hXne] at key
            rw [levelThirtyFunction, hu, key, rootSeries]
            ring
    end LocalParametrizationProof



/- ### [9.6]  Proposition 4.4: q X′ = X √G(X) F30(X) on some disc around q = 0 -/

theorem localParametrization : ParametrizationDisc.LocalParametrization :=
    LocalParametrizationProof.localParametrization






/-  ## [ 10 ]  Proof of the main theorem: four stages remove the six hypotheses of Stage 1 -/

/- ### [10.1]  Stage 1 of 4: the main theorem follows from the six hypotheses of Section 4.2.2 -/

lemma hasSum_sunSeries_ninety_div_pi_of_sixHypotheses (h : SixHypotheses) :
        HasSum (fun n : ℕ => (357 * n + 103 : ℝ) * ((2 * n).choose n) * sunPolynomial n (-324)
            / 2160 ^ n) (90 / Real.pi) := by
    have h1 := hasSum_sunSeries_split
    rw [tangentialCombination_eq_five_div_pi h.levelThirtyConvergence h.curveRestriction
        h.modularParametrization h.atkinLehnerInvariance h.modularEquationOfDegreeSeven
        (complexMultiplicationValue_of_enclosure h.atkinLehnerInvariance
            h.modularEquationOfDegreeSeven h.complexMultiplicationEnclosure),
        transversalCombination_eq_zero] at h1
    convert h1 using 1
    ring

lemma tsum_sunSeries_ninety_div_pi_of_sixHypotheses (h : SixHypotheses) :
        ∑' n : ℕ, (357 * n + 103 : ℝ) * ((2 * n).choose n) * sunPolynomial n (-324) / 2160 ^ n
            = 90 / Real.pi :=
    (hasSum_sunSeries_ninety_div_pi_of_sixHypotheses h).tsum_eq



/- ### [10.2]  Stage 2 of 4: four of the six hypotheses are proved, two remain -/

lemma hasSum_sunSeries_ninety_div_pi_of_modularParametrization_of_modularEquationOfDegreeSeven (h3 : ModularParametrization)
        (h5 : ModularEquationOfDegreeSeven) :
        HasSum (fun n : ℕ => (357 * n + 103 : ℝ) * ((2 * n).choose n) * sunPolynomial n (-324)
            / 2160 ^ n) (90 / Real.pi) :=
    hasSum_sunSeries_ninety_div_pi_of_sixHypotheses ⟨levelThirtyConvergence, curveRestriction, h3, atkinLehnerInvariance, h5,
        complexMultiplicationEnclosure⟩



/- ### [10.3]  Stage 3 of 4: the modular equation is proved; the parametrisation near 0 remains -/

lemma hasSum_sunSeries_ninety_div_pi_of_localParametrization
        (h : ParametrizationDisc.LocalParametrization) :
        HasSum (fun n : ℕ => (357 * n + 103 : ℝ) * ((2 * n).choose n) * sunPolynomial n (-324)
            / 2160 ^ n) (90 / Real.pi) :=
    hasSum_sunSeries_ninety_div_pi_of_modularParametrization_of_modularEquationOfDegreeSeven (modularParametrization levelThirtyConvergence h)
        modularEquationOfDegreeSeven



/- ### [10.4]  Stage 4 of 4: the last hypothesis is proved, so the main theorem holds -/

theorem  hasSum_sunSeries_ninety_div_pi :
        HasSum (fun n : ℕ => (357 * n + 103 : ℝ) * ((2 * n).choose n) * sunPolynomial n (-324)
            / 2160 ^ n) (90 / Real.pi) :=
    hasSum_sunSeries_ninety_div_pi_of_localParametrization localParametrization



/- ### [10.5]  Convergence form with F_n written out: the series converges and its sum is 90/π -/

theorem  hasSum_sunSeries_ninety_div_pi_explicit :
    HasSum (fun n : ℕ => (357 * n + 103 : ℝ) * ((2 * n).choose n : ℝ)
        * (∑ k ∈ Finset.range (n + 1),
        ((n.choose k * (n + 2 * k).choose (2 * k) * (2 * k).choose k : ℕ) : ℝ) * (-324 : ℝ) ^ (n - k))
        / 2160 ^ n) (90 / Real.pi) :=
    hasSum_sunSeries_ninety_div_pi



/- ### [10.6]  Main theorem: ∑ (357k+103)/2160^k C(2k,k) F_k(−324) = 90/π, as in Section 1.2 -/

namespace Sun
    public theorem  series_5_1 : Equation_5_1 := by
        show ∑' k : ℕ, (357 * k + 103) / 2160 ^ k * (2 * k).choose k * F k (-324) = 90 / π
        rw [← hasSum_sunSeries_ninety_div_pi.tsum_eq]
        congr 1
        funext k
        simp only [F, sunPolynomial, sunPolynomialCoefficient]
        push_cast
        ring
    end Sun






/- ## [ 11 ]  Axiom audit: both forms of the main theorem rest on Lean's three standard axioms -/
#print axioms  hasSum_sunSeries_ninety_div_pi_explicit
#print axioms  Sun.series_5_1
