/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Data.Even
import CDCompact.FiniteSimpleGroups.Ree.Rep.PSL28

/-!
# (L4) Extras on `PSL₂(2ⁿ)` (common lemmas)

For a finite field `F` with `|F| = 2ⁿ ≥ 4` (on top of `Shared/GroupTheory/PSL2/*` and
`FiniteSimpleGroups/PSL2/Data/Even.lean`):

* `u3_even_card_borel`, `u3_even_card_monomial`, `u3_even_card_nonsplitNormalizer`: the three
  maximal solvable classes `B`, `N = D_{2(q−1)}`, `Np = D_{2(q+1)}` have even order;
* `u3_odd_dickson`: an odd order subgroup lies in a conjugate of `B`, `N` or `Np` (Dickson,
  `PSL2.dickson_conj`; the other Dickson classes have even order);
* `u3_odd_le_solvable_even`: an odd order subgroup lies in a solvable subgroup of even order;
* `u3_odd_le_torus`: an odd order subgroup lies in a conjugate of the split torus `T ≅ C_{q−1}`
  or of the nonsplit torus `Tp ≅ C_{q+1}`; in particular it is cyclic (`u3_odd_isCyclic`);
* `u3_involution_conj`: one class of involutions.
-/

open Subgroup (le_map_conj_iff map_conj_inv_map_conj map_conj_map_conj map_conj_one)
open scoped MatrixGroups
open PSL2

set_option linter.unusedSectionVars false

namespace CDCompact.U3EvenRep

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

lemma u3_even_of_mulEquiv {H X : Type*} [Group H] [Group X] (e : H ≃* X)
    (h : Even (Nat.card X)) : Even (Nat.card H) := by
  rwa [Nat.card_congr e.toEquiv]

lemma u3_even_card_borel {n : ℕ} (hF : Fintype.card F = 2 ^ n) (hn : n ≠ 0) :
    Even (Nat.card (borel F)) := by
  rw [card_borel_eq, hF]
  exact (Nat.even_pow.mpr ⟨even_two, hn⟩).mul_right _

lemma u3_even_card_monomial (hq : 4 ≤ Fintype.card F) : Even (Nat.card (monomial F)) := by
  rw [card_monomial hq]; exact even_two_mul _

lemma u3_even_card_nonsplitNormalizer : Even (Nat.card (nonsplitNormalizer F)) := by
  rw [card_nonsplitNormalizer]; exact even_two_mul _

lemma u3_even_card_PSL_galois (j : ℕ) (hj : j ≠ 0) :
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    Even (Nat.card PSL(2, GaloisField 2 j)) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have h := card_PSL_galois 2 j hj
  have hodd : Odd (2 ^ j - 1) := by
    have : 1 ≤ 2 ^ j := Nat.one_le_two_pow
    have he : Even (2 ^ j) := Nat.even_pow.mpr ⟨even_two, hj⟩
    obtain ⟨m, hm⟩ := he
    exact ⟨m - 1, by omega⟩
  have hg : Nat.gcd 2 (2 ^ j - 1) = 1 := Nat.coprime_two_left.mpr hodd
  rw [hg, mul_one] at h
  rw [h]
  exact (Nat.even_pow.mpr ⟨even_two, hj⟩).mul_right _

lemma u3_even_card_PGL_galois (j : ℕ) (hj : j ≠ 0) :
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    Even (Nat.card (Matrix.ProjGenLinGroup (Fin 2) (GaloisField 2 j))) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  let _ := Fintype.ofFinite (GaloisField 2 j)
  rw [card_PGL_of_card (GaloisField 2 j) (GaloisField.fintype_card 2 j hj)]
  exact (Nat.even_pow.mpr ⟨even_two, hj⟩).mul_right _

/-- **Odd order subgroups of `PSL₂(2ⁿ)`** lie in a conjugate of `B`, `N` or `Np`. -/
theorem u3_odd_dickson {n : ℕ} (hF : Fintype.card F = 2 ^ n) (hq : 4 ≤ Fintype.card F)
    {H : Subgroup PSL(2, F)} (hH : Odd (Nat.card H)) :
    (∃ g : PSL(2, F), H ≤ (borel F).map (MulAut.conj g).toMonoidHom) ∨
    (∃ g : PSL(2, F), H ≤ (monomial F).map (MulAut.conj g).toMonoidHom) ∨
    (∃ g : PSL(2, F), H ≤ (nonsplitNormalizer F).map (MulAut.conj g).toMonoidHom) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hne : ¬ Even (Nat.card H) := Nat.not_even_iff_odd.mpr hH
  rcases dickson_conj (p := 2) hF (hF ▸ hq) H with h | h | h | he | he | he |
      ⟨j, hj1, -, he | he⟩
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr h)
  · obtain ⟨e⟩ := he
    refine absurd (u3_even_of_mulEquiv e ?_) hne
    have := two_mul_nat_card_alternatingGroup (α := Fin 4)
    rw [Nat.card_perm, Nat.card_eq_fintype_card (α := Fin 4), Fintype.card_fin] at this
    rw [show Nat.factorial 4 = 24 from rfl] at this
    exact ⟨6, by omega⟩
  · obtain ⟨e⟩ := he
    refine absurd (u3_even_of_mulEquiv e ?_) hne
    rw [Nat.card_perm, Nat.card_eq_fintype_card (α := Fin 4), Fintype.card_fin]
    exact ⟨12, rfl⟩
  · obtain ⟨e⟩ := he
    refine absurd (u3_even_of_mulEquiv e ?_) hne
    have := two_mul_nat_card_alternatingGroup (α := Fin 5)
    rw [Nat.card_perm, Nat.card_eq_fintype_card (α := Fin 5), Fintype.card_fin] at this
    rw [show Nat.factorial 5 = 120 from rfl] at this
    exact ⟨30, by omega⟩
  · obtain ⟨e⟩ := he
    exact absurd (u3_even_of_mulEquiv e (u3_even_card_PSL_galois j (by omega))) hne
  · obtain ⟨e⟩ := he
    exact absurd (u3_even_of_mulEquiv e (u3_even_card_PGL_galois j (by omega))) hne

/-- An odd order subgroup of `PSL₂(2ⁿ)` lies in a solvable subgroup of even order (a conjugate of
`B`, `N` or `Np`). -/
theorem u3_odd_le_solvable_even {n : ℕ} (hF : Fintype.card F = 2 ^ n) (hq : 4 ≤ Fintype.card F)
    {H : Subgroup PSL(2, F)} (hH : Odd (Nat.card H)) :
    ∃ D : Subgroup PSL(2, F), H ≤ D ∧ Group.IsSolvable D ∧ Even (Nat.card D) := by
  have hn : n ≠ 0 := by rintro rfl; rw [hF] at hq; norm_num at hq
  rcases u3_odd_dickson hF hq hH with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩
  · exact ⟨_, hg, Subgroup.isSolvable_conjugateBy _ <| PSL2Even.isSolvable_borel,
      by rw [Subgroup.card_conjugateBy]; exact u3_even_card_borel hF hn⟩
  · exact ⟨_, hg, Subgroup.isSolvable_conjugateBy _ <| (PSL2Even.isSolvable_monomial hq),
      by rw [Subgroup.card_conjugateBy]; exact u3_even_card_monomial hq⟩
  · exact ⟨_, hg, Subgroup.isSolvable_conjugateBy _ <| PSL2Even.isSolvable_nonsplitNormalizer,
      by rw [Subgroup.card_conjugateBy]; exact u3_even_card_nonsplitNormalizer⟩

/-- In a group of odd order, `x * x = 1` forces `x = 1`. -/
lemma u3_eq_one_of_mul_self {G : Type*} [Group G] {H : Subgroup G} (hH : Odd (Nat.card H))
    {x : G} (hx : x ∈ H) (h : x * x = 1) : x = 1 := by
  have h1 : orderOf x ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [sq]; exact h)
  have h2 : orderOf x ∣ Nat.card H := Subgroup.orderOf_dvd_natCard H hx
  have h3 : orderOf x ∣ Nat.gcd 2 (Nat.card H) := Nat.dvd_gcd h1 h2
  rw [Nat.coprime_two_left.mpr hH] at h3
  exact orderOf_eq_one_iff.mp (Nat.dvd_one.mp h3)

/-- An odd order subgroup of a dihedral-type `K ⊇ A` with `x² = 1` on `K ∖ A` lies in `A`. -/
lemma u3_odd_le_of_mul_self {G : Type*} [Group G] {H K A : Subgroup G} (hH : Odd (Nat.card H))
    (hHK : H ≤ K) (hA : ∀ x ∈ K, x ∉ A → x * x = 1) : H ≤ A := by
  intro x hx
  by_contra hxA
  have := u3_eq_one_of_mul_self hH hx (hA x (hHK hx) hxA)
  exact hxA (this ▸ A.one_mem)

lemma u3_odd_le_conj_of_mul_self {G : Type*} [Group G] {H K A : Subgroup G} {g : G}
    (hH : Odd (Nat.card H)) (hHK : H ≤ K.map (MulAut.conj g).toMonoidHom)
    (hA : ∀ x ∈ K, x ∉ A → x * x = 1) : H ≤ A.map (MulAut.conj g).toMonoidHom := by
  rw [le_map_conj_iff] at hHK ⊢
  refine u3_odd_le_of_mul_self (by rwa [Subgroup.card_conjugateBy]) hHK hA

/-- **Odd order subgroups of `PSL₂(2ⁿ)` lie in a torus** `T ≅ C_{(q−1)}` or `Tp ≅ C_{q+1}`
(up to conjugacy). -/
theorem u3_odd_le_torus {n : ℕ} (hF : Fintype.card F = 2 ^ n) (hq : 4 ≤ Fintype.card F)
    {H : Subgroup PSL(2, F)} (hH : Odd (Nat.card H)) :
    (∃ g : PSL(2, F), H ≤ (splitTorus F).map (MulAut.conj g).toMonoidHom) ∨
    (∃ g : PSL(2, F), H ≤ (nonsplitTorus F).map (MulAut.conj g).toMonoidHom) := by
  have hn : n ≠ 0 := by rintro rfl; rw [hF] at hq; norm_num at hq
  have h2 : ringChar F = 2 := ringChar_eq_of_card (p := 2) (hp := ⟨Nat.prime_two⟩) hF hn
  rcases u3_odd_dickson hF hq hH with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩
  · left
    by_cases hbot : H = ⊥
    · exact ⟨1, by rw [hbot]; exact bot_le⟩
    have hg' := le_map_conj_iff.mp hg
    have hne : H.map (MulAut.conj g⁻¹).toMonoidHom ≠ ⊥ := by
      intro h; apply hbot
      rw [← map_conj_inv_map_conj H g⁻¹, inv_inv, h, Subgroup.map_bot]
    have hcop : Nat.Coprime (Nat.card (H.map (MulAut.conj g⁻¹).toMonoidHom)) (ringChar F) := by
      rw [Subgroup.card_conjugateBy, h2, Nat.coprime_two_right]; exact hH
    obtain ⟨g', hg'', -⟩ := torus_unique hne hg' hcop
    refine ⟨g * g', ?_⟩
    have := Subgroup.map_mono (f := (MulAut.conj g).toMonoidHom) hg''
    rwa [map_conj_map_conj, map_conj_map_conj, mul_inv_cancel, map_conj_one] at this
  · exact Or.inl ⟨g, u3_odd_le_conj_of_mul_self hH hg fun x hx hxT =>
      mul_self_of_mem_monomial hq hx hxT⟩
  · exact Or.inr ⟨g, u3_odd_le_conj_of_mul_self hH hg fun x hx hxT =>
      mul_self_of_mem_nonsplitNormalizer hx hxT⟩

/-- Odd order subgroups of `PSL₂(2ⁿ)` are cyclic. -/
theorem u3_odd_isCyclic {n : ℕ} (hF : Fintype.card F = 2 ^ n) (hq : 4 ≤ Fintype.card F)
    {H : Subgroup PSL(2, F)} (hH : Odd (Nat.card H)) : IsCyclic H := by
  have hcyc : ∀ (K : Subgroup PSL(2, F)) (g : PSL(2, F)), IsCyclic K →
      IsCyclic ↥(K.map (MulAut.conj g).toMonoidHom) := fun K g hK =>
    isCyclic_of_surjective ((MulAut.conj g).toMonoidHom.subgroupMap K)
      ((MulAut.conj g).toMonoidHom.subgroupMap_surjective K)
  rcases u3_odd_le_torus hF hq hH with ⟨g, hg⟩ | ⟨g, hg⟩
  · have := hcyc _ g isCyclic_splitTorus
    exact Subgroup.isCyclic_of_le hg
  · have := hcyc _ g isCyclic_nonsplitTorus
    exact Subgroup.isCyclic_of_le hg

/-- **One class of involutions** in `PSL₂(q)`. -/
theorem u3_involution_conj {x y : PSL(2, F)} (hx : orderOf x = 2) (hy : orderOf y = 2) :
    ∃ g : PSL(2, F), g * x * g⁻¹ = y :=
  involution_conj hx hy

end CDCompact.U3EvenRep
