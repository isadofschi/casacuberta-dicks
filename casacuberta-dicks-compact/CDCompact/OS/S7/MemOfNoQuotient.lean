/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S7.SporadicData
import CDCompact.OS.S7.OSList

/-!
# Membership in inductive families from "no OS quotient"

A proper subgroup none of whose quotients is an `IsOSGroup` lies in every `IsOSInductiveFamily`
(`mem_of_noOSQuotient`); so does a proper subgroup none of whose quotients is witness-free simple
(`mem_of_noWitnessFreeQuotient`, via `IsOSGroup.isWitnessFreeSimple`). Hence the members of
`SporadicTable5Data`, `PBasisData` and `FourSubgroupData` lie in every such family.
-/

namespace CDCompact

variable {G : Type} [Group G]

theorem mem_of_noOSQuotient {F : Set (Subgroup G)} (hF : IsOSInductiveFamily F) {K : Subgroup G}
    (hK : K ≠ ⊤) (h : ∀ (N : Subgroup K) [N.Normal], ¬ IsOSGroup (K ⧸ N)) : K ∈ F := by
  by_contra hKF
  obtain ⟨N, hN, -, -, hOS, -⟩ := hF.2 K hK hKF
  haveI := hN
  exact h (N.subgroupOf K) hOS

theorem mem_of_noWitnessFreeQuotient {F : Set (Subgroup G)} (hF : IsOSInductiveFamily F)
    {K : Subgroup G} (hK : K ≠ ⊤)
    (h : ∀ (N : Subgroup K) [N.Normal], ¬ IsWitnessFreeSimple (K ⧸ N)) : K ∈ F :=
  mem_of_noOSQuotient hF hK (noOSQuotient_of_noWitnessFreeQuotient h)

theorem SporadicTable5Data.mem [Finite G] (D : SporadicTable5Data G) (F : Set (Subgroup G))
    (hF : IsOSInductiveFamily F) : D.K₁ ∈ F ∧ D.K₂ ∈ F ∧ D.K₃ ∈ F := by
  refine ⟨mem_of_noOSQuotient hF D.isCoatom₁.1 D.noOSQuotient₁, ?_, ?_⟩
  · refine mem_of_noOSQuotient hF ?_ D.noOSQuotient₂
    intro h
    have := D.lt₁₂
    rw [h, inf_top_eq] at this
    exact lt_irrefl _ this
  · refine mem_of_noOSQuotient hF ?_ D.noOSQuotient₃
    intro h
    have := D.lt₁₂₃
    rw [h, inf_top_eq] at this
    exact lt_irrefl _ this

theorem PBasisData.mem (D : PBasisData G) (F : Set (Subgroup G)) (hF : IsOSInductiveFamily F) :
    D.Ks D.r ∈ F ∧ D.Ks D.s ∈ F ∧ D.Ks D.t ∈ F :=
  ⟨mem_of_noWitnessFreeQuotient hF D.ne_top_r D.noWitnessFreeQuotient_r,
   mem_of_noWitnessFreeQuotient hF D.ne_top_s D.noWitnessFreeQuotient_s,
   mem_of_noWitnessFreeQuotient hF D.ne_top_t D.noWitnessFreeQuotient_t⟩

end CDCompact
