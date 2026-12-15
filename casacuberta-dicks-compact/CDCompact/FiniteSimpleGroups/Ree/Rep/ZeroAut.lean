/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Rep.PSL28
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.SzMain

/-!
# `ReeRep.pgaml_aut`

`²G₂(3) ≅ PΓL₂(8)`: `M5 0` (any `M` with `ReePGaml28 M`) has a normal `L ≅ L₂(8)` of index `3`
with trivial centralizer. Then
1. `autPrimeIndexL2Sz` (with `G' = ⊤`, `p = 2`) gives the data `L2FieldAutData (M5 0) 2 3` with
   `D.L = L` (transported along `⊤ ≃* M5 0`);
2. a nonsolvable `H ≤ M5 0` has `H ∩ L` nonsolvable (`H/(H ∩ L) ↪ M5 0 / L ≅ C₃`), so
   `H ∩ L = L` by Dickson for `L₂(8)` (`psl28_eq_top_of_not_isSolvable`).
-/

open scoped MatrixGroups
open CDCompact.RankOne

namespace CDCompact.ReeRep

variable {G : Type} [Group G] {m : ℕ}

/-- In `K` with a normal subgroup `L` of prime index, if `H ∩ L` is solvable then so is `H`. -/
lemma isSolvable_of_inf {K : Type} [Group K] [Finite K] (L : Subgroup K) [L.Normal]
    (hp : L.index.Prime) (H : Subgroup K) (hs : Group.IsSolvable (H.subgroupOf L)) :
    Group.IsSolvable H := by
  have : Fact L.index.Prime := ⟨hp⟩
  have hcyc : IsCyclic (K ⧸ L) :=
    isCyclic_of_prime_card (p := L.index) (Subgroup.index_eq_card L).symm
  have hQ : Group.IsSolvable (K ⧸ L) := Group.isSolvable_of_comm hcyc.commGroup.mul_comm
  let φ : (L.subgroupOf H) →* (H.subgroupOf L) :=
    { toFun := fun x => ⟨⟨x.1.1, x.2⟩, by simp [Subgroup.mem_subgroupOf]⟩
      map_one' := rfl
      map_mul' := fun _ _ => rfl }
  have hφ : Function.Injective φ := by
    intro a b hab
    have := congrArg (fun y : H.subgroupOf L => ((y : L) : K)) hab
    exact Subtype.ext (Subtype.ext this)
  have : Group.IsSolvable (L.subgroupOf H) := Group.isSolvable_of_isSolvable_injective hφ
  refine Group.isSolvable_of_ker_le_range (L.subgroupOf H).subtype
    ((QuotientGroup.mk' L).comp H.subtype) ?_
  intro x hx
  rw [MonoidHom.mem_ker, MonoidHom.comp_apply, QuotientGroup.mk'_apply,
    QuotientGroup.eq_one_iff] at hx
  exact ⟨⟨x, hx⟩, rfl⟩

/-- **`ReeRep.pgaml_aut`** for every `ReeStd`, from `autPrimeIndexL2Sz`. -/
theorem m5ZeroAut (S : ReeStd G m) : ∀ M : Subgroup G, ReePGaml28 M →
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    ∃ D : L2FieldAutData M 2 3,
      ∀ H : Subgroup M, ¬ Group.IsSolvable H → D.L ≤ H := by
  intro M h0
  have := S.finite
  obtain ⟨L, hLle, hLn, hcard, hcent, ⟨eL⟩⟩ := h0
  set K := M with hK
  set L' : Subgroup K := L.subgroupOf K with hL'
  have : L'.Normal := hLn
  have hcent' : Subgroup.centralizer (L' : Set K) = ⊥ := by
    rw [eq_bot_iff]
    intro h hh
    rw [Subgroup.mem_bot]
    have hG : (h : G) ∈ K ⊓ Subgroup.centralizer (L : Set G) := by
      refine ⟨h.2, Subgroup.mem_centralizer_iff.mpr ?_⟩
      intro y hy
      have := Subgroup.mem_centralizer_iff.mp hh ⟨y, hLle hy⟩
        (by simpa [hL', Subgroup.mem_subgroupOf] using hy)
      exact congrArg Subtype.val this
    rw [hcent] at hG
    exact Subtype.ext (Subgroup.mem_bot.mp hG)
  let eL' : L' ≃* PSL(2, GaloisField 2 3) := (Subgroup.subgroupOfEquivOfLe hLle).trans eL
  have hcardL : Nat.card L = 504 := by rw [Nat.card_congr eL.toEquiv, card_psl28]
  have hcardL' : Nat.card L' = 504 := by rw [Nat.card_congr eL'.toEquiv, card_psl28]
  have hidx : L'.index = 3 := by
    have := Subgroup.card_mul_index L'
    rw [hcardL', hcard, hcardL] at this
    omega
  have hrel : (L'.relIndex ⊤).Prime := by
    rw [Subgroup.relIndex_top_right, hidx]; exact Nat.prime_three
  rcases (AutPrimeIndex.autPrimeIndexL2Sz K L' hcent').1 2 3 (by norm_num) ⟨eL'⟩ (Or.inl rfl) ⊤
      le_top hrel with
    ⟨h, _⟩ | ⟨D, hD⟩
  · exact absurd rfl h
  refine ⟨D.mapEquiv Subgroup.topEquiv, ?_⟩
  have hDL : (D.mapEquiv Subgroup.topEquiv).L = L' := by
    rw [L2FieldAutData.mapEquiv_L, hD]
    ext y
    simp [mapE, Subgroup.mem_subgroupOf]
  rw [hDL]
  intro H hH
  have hW : ¬ Group.IsSolvable (H.subgroupOf L') := fun hs =>
    hH (isSolvable_of_inf L' (by rw [hidx]; exact Nat.prime_three) H hs)
  have hW' : mapE eL' (H.subgroupOf L') = ⊤ :=
    psl28_eq_top_of_not_isSolvable _ (fun hs => hW (isSolvable_mapE.mp hs))
  rw [← mapE_top (e := eL'), mapE_eq_mapE] at hW'
  intro y hy
  have : (⟨y, hy⟩ : L') ∈ H.subgroupOf L' := by rw [hW']; trivial
  exact this

end CDCompact.ReeRep
