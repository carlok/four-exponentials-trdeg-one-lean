/-
Origin: `Diaz/HermiteLindemann.lean` in https://github.com/carlok/diaz-modulus-lean
(commit c369262ca67aebd1b5bf5ba6a5157ee0f29fd591), Apache-2.0.

Copied verbatim except for what the Lean module system needs (`module`, `public import`,
`public section`) and the renames of the import paths and of the namespaces
`Diaz`, `Transcendence` to `FourExponentialsTrdegOne`,
`FourExponentialsTrdegOne.Transcendence`. The header of the origin file follows; the paths
and names it gives are those of diaz-modulus-lean.

# Hermite–Lindemann, proved

Backup of `DiazModulus.hermite_lindemann_holds`, Proved on Prove2Me, stated with
the library's `HermiteLindemannProp`. The machinery lives in
`Diaz.LindemannWeierstrass`; `Diaz.Axioms` proves the same theorem in contrapositive
form, which is how the rest of the library consumes it.
-/
module

public import Mathlib
public import FourExponentialsTrdegOne.Basic.LindemannWeierstrass
public import FourExponentialsTrdegOne.Basic.Multipliers

public section

open Complex ComplexConjugate
open Finset
open scoped Polynomial
open MvPolynomial.symmetricSubalgebra
open scoped AddMonoidAlgebra
open Finset
open Complex
open Polynomial
open scoped Nat
open Complex Finset Polynomial

namespace FourExponentialsTrdegOne

/-- **Hermite--Lindemann**, proved rather than assumed: for non-zero algebraic
`a`, `exp a` is transcendental. This discharges the `Diaz.hermite_lindemann`
form proved in `Diaz.Axioms` from the same machinery. -/
theorem hermite_lindemann_holds : HermiteLindemannProp := by
  intro a ha0 ha hexp
  have h1 : IsIntegral ℚ a := isAlgebraic_iff_isIntegral.mp ha
  have h2 : IsIntegral ℚ (Complex.exp a) := isAlgebraic_iff_isIntegral.mp hexp
  refine by
    simpa [Fin.forall_fin_succ] using
      linearIndependent_exp' ![a, 0] ?_ ?_ ![1, -Complex.exp a] ?_ ?_
  · intro i; fin_cases i
    exacts [h1, isIntegral_zero]
  · intro i j; fin_cases i, j <;> simp [ha0.symm, *]
  · intro i; fin_cases i; exacts [isIntegral_one, h2.neg]
  · simp

end FourExponentialsTrdegOne
