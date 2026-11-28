# The four exponentials theorem in transcendence degree one in Lean 4

This repository holds one theorem and its proof, extracted from a larger
library so that it can be checked on its own. It is registered in
[Palomar](https://palomar-registry.org/), a registry of machine-checked proofs, as
[PALOMAR-2026-11-28-000054](https://palomar-registry.org/entry?id=PALOMAR-2026-11-28-000054&version=1)
(version 1, at commit `0c87279`).

**Theorem** (Waldschmidt 1973; Brownawell 1974). Let λ₁₁, λ₁₂, λ₂₁, λ₂₂ be
non-zero logarithms of algebraic numbers with λ₁₁λ₂₂ = λ₁₂λ₂₁, generating a
field of transcendence degree at most one over ℚ. Then the two rows, or the two
columns, of the matrix (λᵢⱼ) are linearly dependent over ℚ.

```lean
theorem FourExponentialsTrdegOne.four_exponentials_trdeg_one_theorem :
    ∀ l₁₁ l₁₂ l₂₁ l₂₂ : ℂ,
      IsAlgebraic ℚ (Complex.exp l₁₁) → IsAlgebraic ℚ (Complex.exp l₁₂) →
      IsAlgebraic ℚ (Complex.exp l₂₁) → IsAlgebraic ℚ (Complex.exp l₂₂) →
      l₁₁ ≠ 0 → l₁₂ ≠ 0 → l₂₁ ≠ 0 → l₂₂ ≠ 0 →
      l₁₁ * l₂₂ = l₁₂ * l₂₁ →
      Algebra.trdeg ℚ ↥(Algebra.adjoin ℚ ({l₁₁, l₁₂, l₂₁, l₂₂} : Set ℂ)) ≤ 1 →
      (∃ a b : ℚ, ¬(a = 0 ∧ b = 0) ∧
          (a : ℂ) * l₁₁ + (b : ℂ) * l₂₁ = 0 ∧ (a : ℂ) * l₁₂ + (b : ℂ) * l₂₂ = 0)
      ∨ (∃ a b : ℚ, ¬(a = 0 ∧ b = 0) ∧
          (a : ℂ) * l₁₁ + (b : ℂ) * l₁₂ = 0 ∧ (a : ℂ) * l₂₁ + (b : ℂ) * l₂₂ = 0)
```

Without the hypothesis on the transcendence degree this is the four
exponentials conjecture, which is open.

Sources: M. Waldschmidt, Solution du huitième problème de Schneider, *J. Number
Theory* 5 (1973), 191–202, Cor. 4; W. D. Brownawell, The algebraic independence
of certain numbers related by the exponential function, *J. Number Theory* 6
(1974), 22–31, Cor. 7. D. Roy and M. Waldschmidt state the theorem, in an
equivalent form with pairs x₁, x₂ and y₁, y₂ and transcendence degree exactly
one, as Theorem 1 of Quadratic relations between logarithms of algebraic
numbers, *Proc. Japan Acad. Ser. A* 71 (1995), 151–153, and refer to the two
papers above for it. `Challenge.lean` explains how to read the Lean statement and
why "at most one" and "exactly one" give the same theorem.

## Where the proof lives

The canonical home of this proof, and of the wider library on Diaz's conjecture
it belongs to, is **https://github.com/carlok/diaz-modulus-lean**. There the
theorem is `Diaz.four_exponentials_trdeg_one`, in
[`Diaz/Mirror/four_exponentials_trdeg_one.lean`](https://github.com/carlok/diaz-modulus-lean/blob/master/Diaz/Mirror/four_exponentials_trdeg_one.lean),
since 18 September 2026. The fifty-five modules in
`FourExponentialsTrdegOne/Basic/` are its import closure at commit `c369262`,
copied verbatim apart from what the Lean module system needs (`module`,
`public import`, `public section`) and the renamed namespaces. Each file's header
names the file it came from. Corrections are made in the library first.

Forty-four of the modules come from `Diaz/Mirror/`: each is a proof submitted to
the Prove2Me platform and accepted there. The other eleven are library modules
from `Diaz/`. Two of those are used by the proof: Hermite–Lindemann, used once to
show that a product x₁y₁ is transcendental, and the Lindemann–Weierstrass
development it rests on. The other nine come in through imports:
`Diaz.HermiteLindemann` takes the definition in its statement from
`Diaz.Multipliers`, which imports six of them, and the theorem's file imports
`Diaz.Platform`, the vocabulary of the Prove2Me mission, which brings in
`Diaz.SFE`.

**Credit.** `FourExponentialsTrdegOne/Basic/LindemannWeierstrass.lean` is not our
work. It is Yuyang Zhao's Lean proof of the Lindemann–Weierstrass theorem, from
the unmerged Mathlib pull request
[leanprover-community/mathlib4#28013](https://github.com/leanprover-community/mathlib4/pull/28013),
released under Apache-2.0. diaz-modulus-lean adapted it to its Mathlib revision,
and the file keeps his copyright notices.

## What is here

| File | Contents |
| --- | --- |
| `Challenge.lean` | The statement, with `sorry`, and how to read it. Imports Mathlib only. |
| `Solution.lean` | The same declaration, proved by `FourExponentialsTrdegOne.four_exponentials_trdeg_one`. |
| `FourExponentialsTrdegOne/` | The proof development: fifty-five modules, 8,989 lines in the original. |
| `comparator.json` | Which declaration Comparator compares, and the permitted axioms. |
| `formalization.yaml` | Sources, provenance, scope, automation and review. |

The proof is Waldschmidt's of 1973, with the tools of his 1971 paper
(Indépendance algébrique des valeurs de la fonction exponentielle, *Bull. Soc.
Math. France* 99 (1971), 285–304), so it needs neither a lower bound for linear
forms in logarithms nor Philippon's zero estimate. Suppose neither the rows nor
the columns are dependent over ℚ. Then there are pairs x₁, x₂ and y₁, y₂, each
independent over ℚ, with the four numbers exp(xᵢyⱼ) algebraic and ℚ(x₁, x₂, y₁, y₂)
of transcendence degree at most one (`rank_one_parametrization`). That field is
presented over ℚ(ω) with ω = x₁y₁, which is transcendental by Hermite–Lindemann
(`trdeg_one_presentation`). Siegel's lemma gives an auxiliary function
F(z) = ∑ c(i, j, h) zⁱ e^{(j x₁ + h x₂) z} with many zeros, and an extrapolation
extends them. A zero count for exponential polynomials in a disc, with no
separation between the frequencies (1971, §4, Lemme 3), shows that some
derivative of F does not vanish on the grid. Norms down to ℚ(ω) then give, for
every constant, integer polynomials that are too small at ω
(`small_polynomials_of_counterexample`). Gel'fond's transcendence criterion, in
Waldschmidt's form (1971, §3, Lemme fondamental; `transcendence_criterion`),
makes ω algebraic, which is a contradiction. The printed 1973 proof uses
Gel'fond's bound for linear forms in two logarithms for one hypothesis of its
Lemme 2; the 1971 zero count makes that hypothesis unnecessary.

## Build and check

Lean `v4.36.0` and Mathlib `v4.36.0`, as pinned in `lean-toolchain` and
`lake-manifest.json`.

```sh
lake exe cache get                                # Mathlib build cache
lake build                                        # library, Challenge, Solution
python3 scripts/check_axioms.py                   # propext, Classical.choice, Quot.sound only
python3 scripts/check-lean-sources.py             # module headers, 10,000-line cap
ruby scripts/validate-formalization.rb formalization.yaml
./scripts/verify-comparator.sh                    # Linux only
```

`verify-comparator.sh` runs the `lake comparator` that ships with the pinned
toolchain. It checks that `Solution` proves exactly the statement of
`Challenge` with only the permitted axioms, replaying the proof through Lean's
kernel and the toolchain's independent kernels NanoDa and con-ron. Its sandbox
uses bubblewrap, which needs Linux, so this step does not run on macOS; CI runs it
on Ubuntu.

## How it was made

Claude agents (Anthropic) wrote the Lean proofs and the texts in this
repository under the direction of Carlo Perassi, who is responsible for them.
The exception is the Lindemann–Weierstrass module credited above. The
forty-four proofs from `Diaz/Mirror/` were first submitted to the Prove2Me
platform, which checked and accepted them, and then mirrored into
diaz-modulus-lean; the other eleven modules were written in, or ported to, the
library itself. No mathematician has reviewed the Lean code; its correctness
rests on Lean's kernel, and in Comparator on the independent kernels as well.

## Licence

Apache-2.0; see [`LICENSE`](LICENSE).
