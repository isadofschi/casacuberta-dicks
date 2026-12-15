/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Lemma63
import CDCompact.OS.S6.Prop64Restrict
import CDCompact.OS.S6.Lemma61
import CDCompact.FiniteSimpleGroups.SmallIsos.PSL2FourFive
import CDCompact.FiniteSimpleGroups.PGL2.Data.Main
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.SzMain
import CDCompact.Shared.GroupTheory.Subgroup.Basic

/-!
# [OS02, Lemma 6.3]

`osLemma63Perm`, from `l2DataExt` and `autAlmostSimpleL2Sz`.

* `Sz(q) ⋊ A`, and `L₂(q) ⋊ A` with `p = 2` or `q ≡ ±3 (mod 8)`, `q ≠ 4`: `Core63.not_inUPerm`
  ([OS02, Prop. 5.3]).
* `q ≡ ±1 (mod 8)`: restrict to `L` (`inUPerm_famRes`); `(L, SLV) ∉ 𝒰` by [OS02, Lemma 6.1].
* `q = 4`: `L ≅ L₂(4) ≅ L₂(5)` (`psl2FourFiveIso`), so `G ≅ PGL₂(5)` by `autAlmostSimpleL2Sz`
  (the field-automorphism alternative needs a prime dividing `1`); [OS02, Lemma 6.1].
-/

open scoped MatrixGroups
open TauCeti

namespace CDCompact.RankOne

lemma solvable_of_mem_famEquiv_SLV {H H' : Type} [Group H] [Group H'] (e : H ≃* H')
    {K : Subgroup H'} (hK : K ∈ famEquiv e (SLV H)) : Group.IsSolvable K := by
  have h : Group.IsSolvable ↥(K.comap e.toMonoidHom) := hK
  let f : K →* ↥(K.comap e.toMonoidHom) :=
    { toFun := fun x => ⟨e.symm x, by simp⟩
      map_one' := Subtype.ext (map_one e.symm)
      map_mul' := fun a b => Subtype.ext (map_mul e.symm _ _) }
  refine Group.isSolvable_of_isSolvable_injective (f := f) fun a b hab => ?_
  have := congrArg Subtype.val hab
  exact Subtype.ext (e.symm.injective this)

/-- `(X, SLV) ∉ 𝒰` when `X ≅ L₂(q)` or `PGL₂(q)` falls under [OS02, Lemma 6.1]. -/
theorem not_inUPerm_SLV_of_iso {X H : Type} [Group X] [Finite X] [Group H]
    [Finite H] {p k : ℕ} [Fact p.Prime] {pgl : Bool} (hp : p ≠ 2) (DH : L2Data H p k pgl)
    (hcond : pgl = false → (p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) → False) (e : X ≃* H)
    (hX : ¬ Group.IsSolvable X) : ¬ OSChain.InUPerm X (SLV X) := by
  intro hU
  refine osLemma61Perm H p k pgl hp DH _ (sep_famEquiv e (isSeparatingFamily_SLV hX))
    ?_ ?_ (inUPerm_famEquiv e hU)
  · intro K hK hns
    exact absurd (solvable_of_mem_famEquiv_SLV e hK) hns
  · intro hpgl h8 _
    exact hcond hpgl h8

/-- **[OS02, Lemma 6.3]**. Let `L = L₂(q)` or `Sz(q)`, `A ≤ Aut(𝔽_q)` of
prime order and `G = L ⋊ A`. Then `(G, SLV) ∉ 𝒰`. (The case `L = L₂(4)`, `G ≅ PGL₂(5)`, which
[OS02] sends to Lemma 6.1, is included.)

**[OS02, Lemma 6.3]**, chain level. -/
theorem osLemma63Perm :
    (∀ (G : Type) [Group G] [Finite G] (p k : ℕ) [Fact p.Prime], L2FieldAutData G p k →
      ¬ OSChain.InUPerm G (SLV G)) ∧
    (∀ (G : Type) [Group G] [Finite G] (n : ℕ), SzFieldAutData G n →
      ¬ OSChain.InUPerm G (SLV G)) := by
  refine ⟨fun G _ _ p k _ D => ?_, fun G _ _ n D => D.core.not_inUPerm⟩
  have hk0 : k ≠ 0 := D.k_pos.ne'
  have hLns : ¬ Group.IsSolvable D.L := by
    intro h
    obtain ⟨e⟩ := D.iso_L
    exact not_isSolvable_PSL2 (by rw [GaloisField.card p k hk0]; exact D.four_le)
      (Group.isSolvable_of_mulEquiv e.symm h)
  have hGns : ¬ Group.IsSolvable G := fun h =>
    hLns (Group.isSolvable_of_isSolvable_injective (f := D.L.subtype) Subtype.val_injective)
  by_cases h4 : p ^ k = 4
  · -- `q = 4`: `G ≅ PGL₂(5)`
    have hp2 : p = 2 := by
      have hd : p ∣ 2 ^ 2 := by
        rw [show (2 : ℕ) ^ 2 = 4 by norm_num, ← h4]; exact dvd_pow_self p hk0
      exact (Nat.prime_dvd_prime_iff_eq (Fact.out : p.Prime) Nat.prime_two).mp
        ((Fact.out : p.Prime).dvd_of_dvd_pow hd)
    subst hp2
    have hk2 : k = 2 := Nat.pow_right_injective le_rfl (show 2 ^ k = 2 ^ 2 by rw [h4])
    subst hk2
    haveI : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩
    haveI := D.L_normal
    obtain ⟨e4⟩ := D.iso_L
    obtain ⟨e45⟩ := psl2FourFiveIso
    have hidx : (D.L.relIndex ⊤).Prime := by
      rw [Subgroup.relIndex_top_right,
          Subgroup.index_eq_card_of_inf_eq_bot_of_sup_eq_top D.L_inf_A D.L_sup_A, D.card_A]
      exact D.r_prime
    rcases (autAlmostSimpleL2Sz G D.L D.centralizer_L).2.1 5 1 (by norm_num) ⟨e4.trans e45⟩
      (Or.inr (Or.inr (by norm_num))) ⊤ le_top hidx with ⟨-, ⟨e⟩⟩ | ⟨D', -⟩
    · obtain ⟨DH⟩ := (l2DataExt 5 1 (by norm_num)).2 (by norm_num) (by norm_num)
      exact not_inUPerm_SLV_of_iso (by norm_num) DH (fun h => by cases h)
        (Subgroup.topEquiv.symm.trans e) hGns
    · exfalso
      have := Nat.le_of_dvd one_pos D'.r_dvd
      have := D'.r_prime.two_le
      omega
  by_cases hg : p = 2 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5
  · exact (D.core hg h4).not_inUPerm
  · -- `q ≡ ±1 (mod 8)`: restrict to `L`
    push_neg at hg
    intro hU
    have hU1 := inUPerm_famRes D.L (isSeparatingFamily_SLV hGns) hU
    rw [famRes_SLV] at hU1
    obtain ⟨e⟩ := D.iso_L
    obtain ⟨DH⟩ := (l2DataExt p k D.four_le).1
    exact not_inUPerm_SLV_of_iso hg.1 DH (fun _ h8 => by omega) e hLns hU1

end CDCompact.RankOne
