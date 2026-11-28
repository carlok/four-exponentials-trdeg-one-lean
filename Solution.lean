/-
Copyright (c) 2026 Carlo Perassi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib
public import FourExponentialsTrdegOne

public section

/-!
# Proved solution

The proved counterpart of the declaration stated in `Challenge.lean`. Comparator
checks that it has exactly the same name and type as its counterpart there, and
that it depends on no axiom beyond `propext`, `Quot.sound` and `Classical.choice`.

The proof is the library theorem `FourExponentialsTrdegOne.four_exponentials_trdeg_one`,
whose statement is the same term. The library proves it by contradiction, following
Waldschmidt's proof of 1973 with the tools of his 1971 paper. If neither the rows nor
the columns were dependent over `ℚ`, there would be pairs `x₁, x₂` and `y₁, y₂`, each
independent over `ℚ`, with the four numbers `exp (xᵢ yⱼ)` algebraic and
`ℚ(x₁, x₂, y₁, y₂)` of transcendence degree at most one
(`FourExponentialsTrdegOne.rank_one_parametrization`). That field is presented over
`ℚ(ω)` with `ω = x₁ y₁`, which is transcendental by Hermite–Lindemann
(`FourExponentialsTrdegOne.trdeg_one_presentation`). Siegel's lemma then gives an
auxiliary function `F(z) = ∑ c(i, j, h) zⁱ e^{(j x₁ + h x₂) z}` with many zeros, an
extrapolation extends them, and a zero count for exponential polynomials shows that some
derivative of `F` does not vanish on the grid; taking norms down to `ℚ(ω)` produces, for
every constant, integer polynomials that are too small at `ω`
(`FourExponentialsTrdegOne.small_polynomials_of_counterexample`). Gel'fond's
transcendence criterion, in Waldschmidt's form
(`FourExponentialsTrdegOne.transcendence_criterion`), then makes `ω` algebraic, which is
a contradiction.
-/

namespace FourExponentialsTrdegOne

theorem four_exponentials_trdeg_one_theorem :
    ∀ l₁₁ l₁₂ l₂₁ l₂₂ : ℂ,
      IsAlgebraic ℚ (Complex.exp l₁₁) → IsAlgebraic ℚ (Complex.exp l₁₂) →
      IsAlgebraic ℚ (Complex.exp l₂₁) → IsAlgebraic ℚ (Complex.exp l₂₂) →
      l₁₁ ≠ 0 → l₁₂ ≠ 0 → l₂₁ ≠ 0 → l₂₂ ≠ 0 →
      l₁₁ * l₂₂ = l₁₂ * l₂₁ →
      Algebra.trdeg ℚ ↥(Algebra.adjoin ℚ ({l₁₁, l₁₂, l₂₁, l₂₂} : Set ℂ)) ≤ 1 →
      (∃ a b : ℚ, ¬(a = 0 ∧ b = 0) ∧
          (a : ℂ) * l₁₁ + (b : ℂ) * l₂₁ = 0 ∧ (a : ℂ) * l₁₂ + (b : ℂ) * l₂₂ = 0)
      ∨ (∃ a b : ℚ, ¬(a = 0 ∧ b = 0) ∧
          (a : ℂ) * l₁₁ + (b : ℂ) * l₁₂ = 0 ∧ (a : ℂ) * l₂₁ + (b : ℂ) * l₂₂ = 0) :=
  four_exponentials_trdeg_one

end FourExponentialsTrdegOne
