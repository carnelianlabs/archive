/- # A proof of Sun's conjectural series for 90/π

∑ (357 n + 103) C(2n,n) F_n(−324) / 2160^n = 90/π,
where F_n(x) = ∑ C(n,k) C(n+2k,2k) C(2k,k) x^(n−k), 0 ≤ k ≤ n


## Abstract
Z.-W. Sun conjectured this identity in 2011 and offered a prize for its first rigorous proof.
It is listed as open in his 2023 paper in Colloquium Mathematicum.
The 2024 paper of van Hoeij, Tsai and Ye likewise counts it among the remaining conjectures.

-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08


Copyright 2026 Yerem Park. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Reader's Edition, Version 1.0.0, 2026-12-06
https://doi.org/10.5281/zenodo.24869159

All main results are formally verified.
The accompanying manuscript will be deposited separately.
Both the manuscript and code are under continuous revision.
Refer to README for more details.



## Main results
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08



## Structure of the proof
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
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



/-  ## [ 2 ]  Embargoed until 2026-12-08 -/
/- ### [2.1]  Embargoed until 2026-12-08 -/
-- Embargoed until 2026-12-08  * approximately 9,000






/- ### [X.X]  Approximately 9,000 more lines -/
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08 
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08
-- Embargoed until 2026-12-08





/-  ## [ XX ]  Proof of the main theorem: four stages remove the six hypotheses of Stage 1 -/

/- ### [XX.X]  Main theorem: ∑ (357k+103)/2160^k C(2k,k) F_k(−324) = 90/π, as in Section 1.2 -/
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






/- ## [ XX ]  Axiom audit: both forms of the main theorem rest on Lean's three standard axioms -/
#print axioms  hasSum_sunSeries_ninety_div_pi_explicit
#print axioms  Sun.series_5_1
