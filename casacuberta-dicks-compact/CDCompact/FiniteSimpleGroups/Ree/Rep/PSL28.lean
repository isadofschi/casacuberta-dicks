/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Rep.Basic
import CDCompact.FiniteSimpleGroups.PSL2.Data.Even

/-!
# Two facts about `L₂(8) = PSL₂(𝔽₈)`

* `psl28_eq_top_of_not_isSolvable`: every nonsolvable subgroup is the whole group (Dickson,
  `PSL2.dickson_conj`: the Borel subgroup, the dihedral normalizers, `A₄`, `S₄` and `PSL₂(2)`
  are solvable, `A₅` does not divide the order `504`, and the subfield groups over `𝔽₈` have
  order `504`).
* `psl28_exists_cyclic_nine`: there is a cyclic subgroup of order `9` (the nonsplit torus).
* `card_psl28 : |L₂(8)| = 504`, `card_psl22 : |L₂(2)| = 6`.
-/

open scoped MatrixGroups
open PSL2

namespace CDCompact.ReeRep

lemma card_psl28 : Nat.card PSL(2, GaloisField 2 3) = 504 := by
  have := card_PSL_galois 2 3 (by norm_num)
  norm_num at this
  exact this

lemma card_psl22 : Nat.card PSL(2, GaloisField 2 1) = 6 := by
  have := card_PSL_galois 2 1 (by norm_num)
  norm_num at this
  exact this

/-- **Nonsolvable subgroups of `L₂(8)`** are the whole group. -/
theorem psl28_eq_top_of_not_isSolvable (H : Subgroup PSL(2, GaloisField 2 3))
    (hH : ¬ Group.IsSolvable H) : H = ⊤ := by
  classical
  let _ : Fintype (GaloisField 2 3) := Fintype.ofFinite _
  have hF : Fintype.card (GaloisField 2 3) = 2 ^ 3 := GaloisField.fintype_card 2 3 (by norm_num)
  have h2 : ringChar (GaloisField 2 3) = 2 := GaloisField.ringChar_eq 2 3
  have hq : 4 ≤ Fintype.card (GaloisField 2 3) := by rw [hF]; norm_num
  have hcard := card_psl28
  have htop : ∀ n, Nat.card H = n → n = 504 → H = ⊤ := by
    rintro n hn rfl
    exact Subgroup.eq_top_of_card_eq H (by rw [hn, hcard])
  have h6 : Nat.card H = 6 → False := by
    intro h6
    rcases PSL2Even.le_cj_of_card_six h2 hq h6 with ⟨g, hg⟩ | ⟨g, hg⟩
    · exact hH (Subgroup.isSolvable_of_le hg <| Subgroup.isSolvable_conjugateBy _ <| (PSL2Even.isSolvable_monomial hq))
    · exact hH (Subgroup.isSolvable_of_le hg <| Subgroup.isSolvable_conjugateBy _ <| PSL2Even.isSolvable_nonsplitNormalizer)
  rcases dickson_conj (p := 2) hF (by norm_num) H with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | he | he |
      he | ⟨j, hj1, hjk, he | he⟩
  · exact absurd (Subgroup.isSolvable_of_le hg <| Subgroup.isSolvable_conjugateBy _ <| PSL2Even.isSolvable_borel) hH
  · exact absurd (Subgroup.isSolvable_of_le hg <| Subgroup.isSolvable_conjugateBy _ <| (PSL2Even.isSolvable_monomial hq)) hH
  · exact absurd (Subgroup.isSolvable_of_le hg <| Subgroup.isSolvable_conjugateBy _ <| PSL2Even.isSolvable_nonsplitNormalizer) hH
  · obtain ⟨e⟩ := he
    have : Group.IsSolvable (alternatingGroup (Fin 4)) := alternatingGroup.isSolvable (by simp)
    exact absurd (Group.isSolvable_of_surjective (f := e.symm.toMonoidHom) e.symm.surjective) hH
  · obtain ⟨e⟩ := he
    have : Group.IsSolvable (Equiv.Perm (Fin 4)) := Equiv.Perm.isSolvable (by simp)
    exact absurd (Group.isSolvable_of_surjective (f := e.symm.toMonoidHom) e.symm.surjective) hH
  · obtain ⟨e⟩ := he
    exfalso
    have h60 : Nat.card H = 60 := by
      rw [Nat.card_congr e.toEquiv]
      have := two_mul_nat_card_alternatingGroup (α := Fin 5)
      rw [Nat.card_perm, Nat.card_eq_fintype_card (α := Fin 5), Fintype.card_fin] at this
      rw [show Nat.factorial 5 = 120 from rfl] at this
      omega
    have := Subgroup.card_subgroup_dvd_card H
    rw [h60, hcard] at this
    norm_num at this
  · obtain ⟨e⟩ := he
    rcases (Nat.dvd_prime Nat.prime_three).mp hjk with rfl | rfl
    · exact (h6 (by rw [Nat.card_congr e.toEquiv, card_psl22])).elim
    · exact htop _ (Nat.card_congr e.toEquiv) card_psl28
  · obtain ⟨e⟩ := he
    let _ := Fintype.ofFinite (GaloisField 2 j)
    rcases (Nat.dvd_prime Nat.prime_three).mp hjk with rfl | rfl
    · refine (h6 ?_).elim
      rw [Nat.card_congr e.toEquiv,
        card_PGL_of_card (GaloisField 2 1) (GaloisField.fintype_card 2 1 one_ne_zero)]
      norm_num
    · refine htop _ (Nat.card_congr e.toEquiv) ?_
      rw [card_PGL_of_card (GaloisField 2 3) (GaloisField.fintype_card 2 3 (by norm_num))]
      norm_num

/-- A cyclic subgroup of order `9` of `L₂(8)` (the nonsplit torus). -/
theorem psl28_exists_cyclic_nine :
    ∃ Q : Subgroup PSL(2, GaloisField 2 3), Nat.card Q = 9 ∧ IsCyclic Q := by
  classical
  let _ : Fintype (GaloisField 2 3) := Fintype.ofFinite _
  have hF : Fintype.card (GaloisField 2 3) = 2 ^ 3 := GaloisField.fintype_card 2 3 (by norm_num)
  refine ⟨nonsplitTorus (GaloisField 2 3), ?_, isCyclic_nonsplitTorus⟩
  have := card_nonsplitTorus (F := GaloisField 2 3)
  rw [hF] at this
  norm_num at this
  rwa [Nat.card_eq_fintype_card]

end CDCompact.ReeRep
