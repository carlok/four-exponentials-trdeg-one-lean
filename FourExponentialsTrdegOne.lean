/-
Copyright (c) 2026 Carlo Perassi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import FourExponentialsTrdegOne.Basic.four_exponentials_trdeg_one
public import FourExponentialsTrdegOne.Basic.aux_linear_system
public import FourExponentialsTrdegOne.Basic.auxiliary_construction
public import FourExponentialsTrdegOne.Basic.auxiliary_function_alg
public import FourExponentialsTrdegOne.Basic.cauchy_estimate_with_zeros
public import FourExponentialsTrdegOne.Basic.construction_core_1973
public import FourExponentialsTrdegOne.Basic.construction_count_1973
public import FourExponentialsTrdegOne.Basic.construction_growth
public import FourExponentialsTrdegOne.Basic.dvd_of_small_values
public import FourExponentialsTrdegOne.Basic.dvd_of_small_values_at_scale
public import FourExponentialsTrdegOne.Basic.exists_int_norm
public import FourExponentialsTrdegOne.Basic.exists_int_pow_repr
public import FourExponentialsTrdegOne.Basic.exists_irreducible_factor_cofactor_bound
public import FourExponentialsTrdegOne.Basic.exists_iteratedDeriv_presentation
public import FourExponentialsTrdegOne.Basic.exists_iteratedDeriv_reduced_presentation
public import FourExponentialsTrdegOne.Basic.exists_modByMonic_length_le
public import FourExponentialsTrdegOne.Basic.exists_monic_integral_model
public import FourExponentialsTrdegOne.Basic.exists_monic_integral_model_presentation
public import FourExponentialsTrdegOne.Basic.exists_pow_mul_pow_le_exp_sq_mul_sqrt_log
public import FourExponentialsTrdegOne.Basic.expPoly_grid_estimate
public import FourExponentialsTrdegOne.Basic.expPoly_iteratedDeriv_le
public import FourExponentialsTrdegOne.Basic.expPoly_ne_zero
public import FourExponentialsTrdegOne.Basic.expPoly_value_le_derivs
public import FourExponentialsTrdegOne.Basic.expPoly_zero_count
public import FourExponentialsTrdegOne.Basic.expPoly_zero_count_scaled
public import FourExponentialsTrdegOne.Basic.extrapolation
public import FourExponentialsTrdegOne.Basic.extrapolation_numbers
public import FourExponentialsTrdegOne.Basic.height_dvd_le
public import FourExponentialsTrdegOne.Basic.length_mul_le
public import FourExponentialsTrdegOne.Basic.length_sum_le
public import FourExponentialsTrdegOne.Basic.nonvanishing_derivative
public import FourExponentialsTrdegOne.Basic.norm_resultant_le_max_norm_eval
public import FourExponentialsTrdegOne.Basic.norm_to_polynomial_alg
public import FourExponentialsTrdegOne.Basic.rank_one_parametrization
public import FourExponentialsTrdegOne.Basic.siegel_aux
public import FourExponentialsTrdegOne.Basic.siegel_entrywise
public import FourExponentialsTrdegOne.Basic.small_irreducible_factor
public import FourExponentialsTrdegOne.Basic.small_polynomials_of_counterexample
public import FourExponentialsTrdegOne.Basic.transcendence_criterion
public import FourExponentialsTrdegOne.Basic.transcendence_criterion_continuous
public import FourExponentialsTrdegOne.Basic.trdeg_one_presentation
public import FourExponentialsTrdegOne.Basic.zero_count_arith
public import FourExponentialsTrdegOne.Basic.zero_count_arith_poly
public import FourExponentialsTrdegOne.Basic.zero_count_degenerate
public import FourExponentialsTrdegOne.Basic.Axioms
public import FourExponentialsTrdegOne.Basic.Closure
public import FourExponentialsTrdegOne.Basic.HermiteLindemann
public import FourExponentialsTrdegOne.Basic.Instantiation
public import FourExponentialsTrdegOne.Basic.LindemannWeierstrass
public import FourExponentialsTrdegOne.Basic.Model
public import FourExponentialsTrdegOne.Basic.Multipliers
public import FourExponentialsTrdegOne.Basic.Platform
public import FourExponentialsTrdegOne.Basic.Rigidity
public import FourExponentialsTrdegOne.Basic.SFE
public import FourExponentialsTrdegOne.Basic.Transfer

/-!
# The four exponentials theorem in transcendence degree one: the proof development

The fifty-five modules below `FourExponentialsTrdegOne/Basic/` are the import closure of
`Diaz.four_exponentials_trdeg_one` in https://github.com/carlok/diaz-modulus-lean, copied
with the changes the Lean module system needs and with the namespaces renamed. Forty-four
come from `Diaz/Mirror/` and are proofs accepted on Prove2Me; eleven are library modules
from `Diaz/`, among them Hermite–Lindemann and the Lindemann–Weierstrass development it
rests on, which is Yuyang Zhao's (Mathlib pull request #28013).

The main theorem is `FourExponentialsTrdegOne.four_exponentials_trdeg_one`. It is proved by
contradiction from `FourExponentialsTrdegOne.small_polynomials_of_counterexample`, which turns
a counterexample into integer polynomials that are too small at a transcendental number, and
`FourExponentialsTrdegOne.transcendence_criterion`, Gel'fond's criterion in Waldschmidt's
form, which says that no transcendental number admits such polynomials.
-/
