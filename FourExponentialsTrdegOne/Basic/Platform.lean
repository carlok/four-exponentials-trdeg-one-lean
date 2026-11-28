/-
Origin: `Diaz/Platform.lean` in https://github.com/carlok/diaz-modulus-lean
(commit c369262ca67aebd1b5bf5ba6a5157ee0f29fd591), Apache-2.0.

Copied verbatim except for what the Lean module system needs (`module`, `public import`,
`@[expose] public section`) and the renames of the import paths and of the namespaces
`Diaz`, `Transcendence` to `FourExponentialsTrdegOne`,
`FourExponentialsTrdegOne.Transcendence`. The header of the origin file follows; the paths
and names it gives are those of diaz-modulus-lean.

# Platform vocabulary not otherwise present in the library

The Prove2Me mission preamble names two propositions differently from, or in addition
to, the library. Mirrored proofs are stated in the platform's names, so they are
supplied here. `HermiteLindemann` is definitionally the library's
`HermiteLindemannProp`, so the two are interchangeable.
-/
module

public import Mathlib
public import FourExponentialsTrdegOne.Basic.Multipliers
public import FourExponentialsTrdegOne.Basic.SFE
public import FourExponentialsTrdegOne.Basic.HermiteLindemann

@[expose] public section

open scoped Cardinal

namespace FourExponentialsTrdegOne

/-- The platform's name for `HermiteLindemannProp`. -/
abbrev HermiteLindemann : Prop := HermiteLindemannProp

/-- **Schanuel's conjecture**, as the platform states it. -/
def SchanuelConjecture : Prop :=
  ∀ (n : ℕ) (x : Fin n → ℂ), LinearIndependent ℚ x →
    (n : Cardinal) ≤ Algebra.trdeg ℚ
      (IntermediateField.adjoin ℚ (Set.range x ∪ Set.range (fun i => Complex.exp (x i))))

end FourExponentialsTrdegOne
