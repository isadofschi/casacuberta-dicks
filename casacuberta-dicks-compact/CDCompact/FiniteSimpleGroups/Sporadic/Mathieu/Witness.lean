/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Twelve.Simple
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.TwentyTwo.Simple
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.TwentyThree.Simple
import CDCompact.FiniteSimpleGroups.WitnessFree.Simple

/-!
# `M₁₂`, `M₂₂`, `M₂₃` have no witness-free simple quotient

Each of TauCeti's permutation models `M₁₂ = ⟨a, b⟩`, `M₂₂ = ⟨a, b⟩`, `M₂₃ = ⟨a, b⟩` is simple and
contains a witness `c, t, r` (`c⁴ = 1 ≠ c²`, `t² = 1`, `t c t⁻¹ = c⁻¹`, `r³ = 1 ≠ r`), given by
words in `a, b` and checked by `decide`; so `noWitnessFreeQuotient_of_isSimpleGroup_of_mem`
applies.
-/

namespace CDCompact.Mathieu

open TauCeti.Sporadic

/-- **No quotient of `M₁₂` is witness-free simple.** Witness: `r = b`, `t = a b a b⁻¹ a`,
`c = t u` with `u = b a b a b⁻¹ a b⁻¹`. -/
theorem noWitnessFreeQuotient_M12 :
    ∀ (N : Subgroup M12) [N.Normal], ¬ IsWitnessFreeSimple (M12 ⧸ N) := by
  have := isSimpleGroup_M12
  open M12 in
  exact noWitnessFreeQuotient_of_isSimpleGroup_of_mem
    (c := (a * b * a * b⁻¹ * a) * (b * a * b * a * b⁻¹ * a * b⁻¹))
    (t := a * b * a * b⁻¹ * a) (r := b)
    (by repeat (first | with_reducible apply Subgroup.mul_mem
                      | with_reducible apply Subgroup.inv_mem
                      | with_reducible exact a_mem | with_reducible exact b_mem))
    (by repeat (first | with_reducible apply Subgroup.mul_mem
                      | with_reducible apply Subgroup.inv_mem
                      | with_reducible exact a_mem | with_reducible exact b_mem))
    b_mem (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel)

/-- **No quotient of `M₂₂` is witness-free simple.** Witness: `r = a b a b a b⁻¹ a b⁻¹`,
`t = b a b⁻¹`, `c = t u` with `u = a b a b b a b⁻¹ a`. -/
theorem noWitnessFreeQuotient_M22 :
    ∀ (N : Subgroup M22) [N.Normal], ¬ IsWitnessFreeSimple (M22 ⧸ N) := by
  have := isSimpleGroup_M22
  open M22 in
  exact noWitnessFreeQuotient_of_isSimpleGroup_of_mem
    (c := (b * a * b⁻¹) * (a * b * a * b * b * a * b⁻¹ * a))
    (t := b * a * b⁻¹) (r := a * b * a * b * a * b⁻¹ * a * b⁻¹)
    (by repeat (first | with_reducible apply Subgroup.mul_mem
                      | with_reducible apply Subgroup.inv_mem
                      | with_reducible exact a_mem | with_reducible exact b_mem))
    (by repeat (first | with_reducible apply Subgroup.mul_mem
                      | with_reducible apply Subgroup.inv_mem
                      | with_reducible exact a_mem | with_reducible exact b_mem))
    (by repeat (first | with_reducible apply Subgroup.mul_mem
                      | with_reducible apply Subgroup.inv_mem
                      | with_reducible exact a_mem | with_reducible exact b_mem))
    (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- **No quotient of `M₂₃` is witness-free simple.** Witness: `r = a b² a b²`, `t = a`,
`c = t u` with `u = b a b b a b⁻¹`. -/
theorem noWitnessFreeQuotient_M23 :
    ∀ (N : Subgroup M23) [N.Normal], ¬ IsWitnessFreeSimple (M23 ⧸ N) := by
  have := isSimpleGroup_M23
  open M23 in
  exact noWitnessFreeQuotient_of_isSimpleGroup_of_mem
    (c := a * (b * a * b * b * a * b⁻¹)) (t := a) (r := a * b * b * a * b * b)
    (by repeat (first | with_reducible apply Subgroup.mul_mem
                      | with_reducible apply Subgroup.inv_mem
                      | with_reducible exact a_mem | with_reducible exact b_mem))
    a_mem
    (by repeat (first | with_reducible apply Subgroup.mul_mem
                      | with_reducible apply Subgroup.inv_mem
                      | with_reducible exact a_mem | with_reducible exact b_mem))
    (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

end CDCompact.Mathieu
