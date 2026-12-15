/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Dickson
import CDCompact.Shared.GroupTheory.KleinFour

/-!
# `PSL₂(q)`: Klein four subgroups and `A₄`, `q ≡ ±3 (8)`

The generic facts (Klein four groups `Subgroup.klein a b`, conjugacy of subgroups of order `4`
when `8 ∤ |G|`, `Subgroup.card_normalizer_klein`) are in `CDCompact.Shared.GroupTheory.KleinFour`.

For `G = PSL₂(q)`, `q ≡ ±3 (8)` (so `q` odd and `|G| ≡ 4 (8)`), with `D₊ = Np` if `q ≡ 3 (8)`
and `D₊ = N` if `q ≡ 5 (8)` (`PSL2.dplus`):

* `PSL2.not_eight_dvd_card_PSL`: `8 ∤ |PSL₂(q)|`;
* `PSL2.klein_rows` (rows `W`, `DW`, `Tet` of `PSL2OddData`): there are `W ≤ D₊` of order `4`
  and an involution `c ∈ W` with `N(⟨c⟩) = D₊`, `|N(W)| = 12`, `D₊ ⊓ N(W) = W`, every
  conjugate of `W` inside `D₊` is `D₊`-conjugate to `W`, and `W ≤ g N(W) g⁻¹ → g N(W) g⁻¹ = N(W)`;
* `PSL2.card_normalizer_of_card_four`: every subgroup of order `4` has normalizer of order `12`
  and is conjugate to `W`;
* `PSL2.A4_one_class`: any two subgroups isomorphic to `A₄` are conjugate (each is the
  normalizer of its Klein four subgroup).
-/

open Subgroup (map_conj_map_conj mem_conjugateBy)
open MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PSL2

/-! ### `PSL₂(q)`, `q ≡ ±3 (8)` -/

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

theorem card_mod_sixteen {q : ℕ} (h8 : q % 8 = 3 ∨ q % 8 = 5) : q * (q ^ 2 - 1) % 16 = 8 := by
  have hq2 : q ^ 2 % 16 = 9 := by
    rw [Nat.pow_mod]
    have : q % 16 = 3 ∨ q % 16 = 5 ∨ q % 16 = 11 ∨ q % 16 = 13 := by omega
    rcases this with h | h | h | h <;> rw [h]
  have hq1 : 1 ≤ q ^ 2 := Nat.one_le_pow _ _ (by omega)
  have hsub : (q ^ 2 - 1) % 16 = 8 := by omega
  rw [Nat.mul_mod, hsub]
  have : q % 16 = 3 ∨ q % 16 = 5 ∨ q % 16 = 11 ∨ q % 16 = 13 := by omega
  rcases this with h | h | h | h <;> rw [h]

/-- `8 ∤ |PSL₂(q)|` for `q ≡ ±3 (8)`. -/
theorem not_eight_dvd_card_PSL (h8 : Fintype.card F % 8 = 3 ∨ Fintype.card F % 8 = 5) :
    ¬ 8 ∣ Nat.card PSL(2, F) := by
  have hc := card_PSL (F := F)
  have hd : Nat.gcd 2 (Fintype.card F - 1) = 2 := by
    rw [gcd_two_eq]; split_ifs with h
    · rfl
    · omega
  rw [hd] at hc
  have h16 := card_mod_sixteen h8
  rw [← hc] at h16
  omega

/-- `D₊ = Np` if `q ≡ 3 (8)`, else `N` (the `dplus` of `PSL2OddData`, with `Dm = N`,
`Dp = Np`). -/
def dplus (F : Type*) [Field F] [Fintype F] [DecidableEq F] : Subgroup PSL(2, F) :=
  if Fintype.card F % 8 = 3 then nonsplitNormalizer F else monomial F

/-- The dihedral frame of `D₊`: `D₊ = A ∪ A w` with `A` cyclic, `4 ∤ |A|`, `w² = 1`, and the
involution `c` of `A` has `N(⟨c⟩) = D₊`. -/
theorem dplus_frame (hq : 4 ≤ Fintype.card F)
    (h8 : Fintype.card F % 8 = 3 ∨ Fintype.card F % 8 = 5) :
    ∃ (A : Subgroup PSL(2, F)) (w c : PSL(2, F)), IsCyclic A ∧
      (∀ x ∈ A, w * x * w⁻¹ = x⁻¹) ∧ w * w = 1 ∧ w ∉ A ∧ w ∈ dplus F ∧
      (∀ x ∈ dplus F, x ∈ A ∨ x * w ∈ A) ∧ ¬ 4 ∣ Nat.card A ∧ c ∈ A ∧ orderOf c = 2 ∧
      Subgroup.normalizer (Subgroup.zpowers c : Set PSL(2, F)) = dplus F := by
  have hd : Nat.gcd 2 (Fintype.card F - 1) = 2 := by
    rw [gcd_two_eq]; split_ifs with h
    · rfl
    · omega
  rcases h8 with h3 | h5
  · have hT := card_nonsplitTorus (F := F)
    rw [hd] at hT
    obtain ⟨c, hcT, hc⟩ := Subgroup.exists_mem_orderOf_eq_two_of_even_card (H := nonsplitTorus F)
      (by rw [Nat.even_iff]; omega)
    have hD : dplus F = nonsplitNormalizer F := if_pos h3
    refine ⟨nonsplitTorus F, nsW F, c, isCyclic_nonsplitTorus, fun _ h => nsW_conj_of_mem h,
      nsW_mul_self, nsW_notMem, hD ▸ nsW_mem, fun x hx => mem_nonsplitNormalizer_iff.mp
      (hD ▸ hx), by omega, hcT, hc, ?_⟩
    rw [hD, normalizer_zpowers_of_mem_nonsplitTorus hcT hc]
  · have hT := card_splitTorus (F := F)
    rw [hd] at hT
    obtain ⟨c, hcT, hc⟩ := Subgroup.exists_mem_orderOf_eq_two_of_even_card (H := splitTorus F)
      (by rw [Nat.even_iff]; omega)
    have hD : dplus F = monomial F := if_neg (by omega)
    refine ⟨splitTorus F, weyl F, c, isCyclic_splitTorus,
      fun _ h => weyl_conj_of_mem_splitTorus h, weyl_mul_self, weyl_notMem_splitTorus,
      hD ▸ weyl_mem_monomial hq, fun x hx => (mem_monomial_iff' hq).mp (hD ▸ hx), by omega, hcT,
      hc, ?_⟩
    rw [hD, normalizer_zpowers_of_mem_splitTorus hq hcT hc]

/-- **Rows `W`, `DW`, `Tet` of `PSL2OddData`** (`q ≡ ±3 (8)`, `q ≥ 4`). -/
theorem klein_rows (hq : 4 ≤ Fintype.card F)
    (h8 : Fintype.card F % 8 = 3 ∨ Fintype.card F % 8 = 5) :
    ∃ (W : Subgroup PSL(2, F)) (c : PSL(2, F)),
      Nat.card W = 4 ∧ c ∈ W ∧ orderOf c = 2 ∧ W ≤ dplus F ∧
      Subgroup.normalizer (Subgroup.zpowers c : Set PSL(2, F)) = dplus F ∧
      Nat.card (Subgroup.normalizer (W : Set PSL(2, F))) = 12 ∧
      dplus F ⊓ Subgroup.normalizer (W : Set PSL(2, F)) = W ∧
      (∀ L : Subgroup PSL(2, F), L ≤ dplus F →
        (∃ g : PSL(2, F), L = W.map (MulAut.conj g).toMonoidHom) →
        ∃ x ∈ dplus F, W.map (MulAut.conj x).toMonoidHom = L) ∧
      (∀ g : PSL(2, F), W ≤ (Subgroup.normalizer (W : Set PSL(2, F))).map
          (MulAut.conj g).toMonoidHom →
        (Subgroup.normalizer (W : Set PSL(2, F))).map (MulAut.conj g).toMonoidHom =
          Subgroup.normalizer (W : Set PSL(2, F))) := by
  obtain ⟨A, w, c, hAc, hw, hw2, hwA, hwD, hD, h4, hcA, hc, hNc⟩ := dplus_frame hq h8
  have hcc := mul_self_eq_one_of_orderOf_eq_two hc
  have hc1 : c ≠ 1 := by rintro rfl; rw [orderOf_one] at hc; omega
  have hw1 : w ≠ 1 := by rintro rfl; exact hwA A.one_mem
  have hcw1 : c ≠ w := by rintro rfl; exact hwA hcA
  have hcw : c * w = w * c := by
    have := hw c hcA
    rw [inv_eq_of_mul_eq_one_right hcc] at this
    calc c * w = w * c * w⁻¹ * w := by rw [this]
      _ = w * c := by group
  set W := Subgroup.klein c w hcc hw2 hcw with hWdef
  have h8G := not_eight_dvd_card_PSL h8
  have hW4 : Nat.card W = 4 := Subgroup.card_klein hc1 hw1 hcw1
  have hWD : W ≤ dplus F := by
    rw [← hNc]
    intro u hu
    exact Subgroup.mem_normalizer_zpowers_of_commute (Subgroup.klein_comm hu Subgroup.left_mem_klein)
  have hDW : dplus F ⊓ Subgroup.normalizer (W : Set PSL(2, F)) ≤ W :=
    Subgroup.dihedral_inf_normalizer_klein hw hw2 hwA hD h4 hcA hcc hc1 hcw
  have h12 : Nat.card (Subgroup.normalizer (W : Set PSL(2, F))) = 12 := by
    refine Subgroup.card_normalizer_klein h8G (fun x y hx hy => involution_conj hx hy) hc1 hw1 hcw1 ?_
    rw [hNc, inf_comm]; exact hDW
  refine ⟨W, c, hW4, Subgroup.left_mem_klein, hc, hWD, hNc, h12,
    le_antisymm hDW (le_inf hWD Subgroup.le_normalizer), ?_, ?_⟩
  · rintro L hLD ⟨g, rfl⟩
    have hD8 : ¬ 8 ∣ Nat.card (dplus F) :=
      fun h => h8G (h.trans (Subgroup.card_subgroup_dvd_card _))
    have hL4 : Nat.card (W.map (MulAut.conj g).toMonoidHom) = 4 := by
      rw [Subgroup.card_map_of_injective (MulEquiv.injective _), hW4]
    obtain ⟨x, hx, hxe⟩ := Subgroup.exists_conj_of_card_four_in hD8 hWD hLD hW4 hL4
    exact ⟨x, hx, hxe.symm⟩
  · intro g hg
    set K := Subgroup.normalizer ((W.map (MulAut.conj g).toMonoidHom : Subgroup _) : Set PSL(2, F))
    have hK : (Subgroup.normalizer (W : Set PSL(2, F))).map (MulAut.conj g).toMonoidHom = K :=
      (Subgroup.normalizer_map_conj W g).symm
    rw [hK] at hg ⊢
    have hK12 : Nat.card K = 12 := by
      rw [← hK, Subgroup.card_map_of_injective (MulEquiv.injective _), h12]
    have hK8 : ¬ 8 ∣ Nat.card K := by rw [hK12]; norm_num
    have hW'4 : Nat.card (W.map (MulAut.conj g).toMonoidHom) = 4 := by
      rw [Subgroup.card_map_of_injective (MulEquiv.injective _), hW4]
    obtain ⟨x, hxK, hxe⟩ := Subgroup.exists_conj_of_card_four_in hK8 Subgroup.le_normalizer hg hW'4 hW4
    rw [Subgroup.map_conj_eq_of_mem_normalizer hxK] at hxe
    change Subgroup.normalizer ((W.map (MulAut.conj g).toMonoidHom : Subgroup _) : Set PSL(2, F)) = _
    rw [← hxe]

/-- Every subgroup of order `4` of `PSL₂(q)`, `q ≡ ±3 (8)`, has a normalizer of order `12`. -/
theorem card_normalizer_of_card_four (hq : 4 ≤ Fintype.card F)
    (h8 : Fintype.card F % 8 = 3 ∨ Fintype.card F % 8 = 5) {P : Subgroup PSL(2, F)}
    (hP : Nat.card P = 4) : Nat.card (Subgroup.normalizer (P : Set PSL(2, F))) = 12 := by
  obtain ⟨W, -, hW4, -, -, -, -, h12, -⟩ := klein_rows hq h8
  obtain ⟨g, rfl⟩ := Subgroup.exists_conj_of_card_four (not_eight_dvd_card_PSL h8) hW4 hP
  rw [Subgroup.normalizer_map_conj, Subgroup.card_map_of_injective (MulEquiv.injective _), h12]

/-- A subgroup isomorphic to `A₄` is the normalizer of its Klein four subgroup. -/
theorem eq_normalizer_of_A4 (hq : 4 ≤ Fintype.card F)
    (h8 : Fintype.card F % 8 = 3 ∨ Fintype.card F % 8 = 5) {H : Subgroup PSL(2, F)}
    (e : H ≃* alternatingGroup (Fin 4)) :
    ∃ P : Subgroup PSL(2, F), Nat.card P = 4 ∧ H = Subgroup.normalizer (P : Set PSL(2, F)) := by
  have h4 : Nat.card (Fin 4) = 4 := by simp
  set V₀ := alternatingGroup.kleinFour (Fin 4)
  set P := (V₀.map e.symm.toMonoidHom).map H.subtype
  have hP4 : Nat.card P = 4 := by
    rw [Subgroup.card_map_of_injective H.subtype_injective,
      Subgroup.card_map_of_injective e.symm.injective]
    exact alternatingGroup.kleinFour_card_of_card_eq_four h4
  have hV₀ : V₀.Normal := alternatingGroup.normal_kleinFour h4
  have key : ∀ h ∈ H, ∀ y : PSL(2, F), y ∈ P → h * y * h⁻¹ ∈ P := by
    rintro h hh _ ⟨_, ⟨v, hv, rfl⟩, rfl⟩
    exact ⟨⟨h, hh⟩ * e.symm v * ⟨h, hh⟩⁻¹, ⟨e ⟨h, hh⟩ * v * (e ⟨h, hh⟩)⁻¹,
      hV₀.conj_mem v hv _, by simp⟩, rfl⟩
  have hHP : H ≤ Subgroup.normalizer (P : Set PSL(2, F)) := by
    intro h hh
    rw [Subgroup.mem_normalizer_iff]
    intro y
    refine ⟨key h hh y, fun hy => ?_⟩
    have := key h⁻¹ (H.inv_mem hh) _ hy
    simpa [mul_assoc] using this
  refine ⟨P, hP4, Subgroup.eq_of_le_of_card_ge hHP ?_⟩
  rw [card_normalizer_of_card_four hq h8 hP4, Nat.card_congr e.toEquiv]
  rw [nat_card_alternatingGroup]; simp [Nat.factorial]

/-- **`A4_one_class`**: for `q ≡ ±3 (8)`, any two subgroups of `PSL₂(q)` isomorphic to `A₄`
are conjugate. -/
theorem A4_one_class (hq : 4 ≤ Fintype.card F)
    (h8 : Fintype.card F % 8 = 3 ∨ Fintype.card F % 8 = 5) {H K : Subgroup PSL(2, F)}
    (eH : H ≃* alternatingGroup (Fin 4)) (eK : K ≃* alternatingGroup (Fin 4)) :
    ∃ g : PSL(2, F), H.map (MulAut.conj g).toMonoidHom = K := by
  obtain ⟨P, hP, rfl⟩ := eq_normalizer_of_A4 hq h8 eH
  obtain ⟨Q, hQ, rfl⟩ := eq_normalizer_of_A4 hq h8 eK
  obtain ⟨g, rfl⟩ := Subgroup.exists_conj_of_card_four (not_eight_dvd_card_PSL h8) hP hQ
  exact ⟨g, (Subgroup.normalizer_map_conj P g).symm⟩

end PSL2

end
