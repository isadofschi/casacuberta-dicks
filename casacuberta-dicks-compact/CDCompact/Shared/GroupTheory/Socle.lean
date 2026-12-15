/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.Transfer
import TauCeti.GroupTheory.NormalSubgroup.MinimalNormal
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.FinalTheorem
import CDCompact.Shared.GroupTheory.Subgroup.Commute
import CDCompact.Shared.GroupTheory.Subgroup.Normalizer

/-!
# Minimal normal subgroups of groups without normal `p`-subgroups

A finite group `H` is *non-local* (`Group.NonLocal H`) if it has no nontrivial normal `p`-subgroup
for any prime `p`. When moreover `16 ∤ |H|`:

* `IsSimpleGroup.four_dvd_card`: a nonabelian finite simple group has order divisible by `4`
  (odd order: Feit–Thompson, vendored `CFSG.odd_order_theorem`; Sylow `2` of order `2`: Burnside's
  normal `p`-complement theorem, Mathlib `IsCyclic.isComplement'`);
* `Subgroup.IsMinimalNormal.isSimpleGroup_of_nonLocal`: every minimal normal subgroup `N` of `H`
  is a nonabelian simple group with `4 ∣ |N|` (TauCeti `IsMinimalNormal.exists_mulEquiv_pi`:
  `N ≅ S^k`; `S` is nonabelian since a solvable minimal normal subgroup is a `p`-group;
  `4^k ∣ |H|` forces `k = 1`);
* `Group.NonLocal.exists_simple_normal_centralizer_eq_bot`: `H` has a normal nonabelian simple
  subgroup `T` with `C_H(T) = 1` (a second minimal normal subgroup inside `C_H(T)` would give
  `16 ∣ |H|`);
* `Subgroup.IsNonLocalIn.exists_simple_normal_of_isCoatom`: in a finite simple group `G` with
  `16 ∤ |G|`, a coatom `M` normalizing no nontrivial `p`-subgroup (`Subgroup.IsNonLocalIn`) has a
  normal nonabelian simple subgroup `T` with `C_G(T) = 1` and `M = N_G(T)`.
-/

open Subgroup

/-- A nonabelian finite simple group has order divisible by `4`. -/
theorem IsSimpleGroup.four_dvd_card {S : Type} [Group S] [Finite S] [IsSimpleGroup S]
    (hS : ∃ x y : S, x * y ≠ y * x) : 4 ∣ Nat.card S := by
  obtain ⟨x, y, hxy⟩ := hS
  have hns : ¬ Group.IsSolvable S := fun h =>
    hxy ((IsSimpleGroup.comm_iff_isSolvable (G := S)).mpr h x y)
  by_contra h4
  by_cases h2 : 2 ∣ Nat.card S
  · -- Sylow `2` has order `2`: Burnside gives a normal complement of index `2`
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    have hmin : (Nat.card S).minFac = 2 := (Nat.minFac_eq_two_iff _).mpr h2
    obtain ⟨P⟩ : Nonempty (Sylow 2 S) := inferInstance
    have hcard0 : Nat.card S ≠ 0 := Nat.card_pos.ne'
    have hv : (Nat.card S).factorization 2 = 1 := by
      have h1 : 1 ≤ (Nat.card S).factorization 2 :=
        Nat.prime_two.factorization_pos_of_dvd hcard0 h2
      by_contra hne
      apply h4
      have : 2 ^ 2 ∣ Nat.card S :=
        (Nat.prime_two.pow_dvd_iff_le_factorization hcard0).mpr (by omega)
      simpa using this
    have hP2 : Nat.card (P : Subgroup S) = 2 := by
      have := Sylow.card_eq_multiplicity P
      rw [hv, pow_one] at this
      exact this
    have hPc : IsCyclic P := isCyclic_of_prime_card (p := 2) hP2
    have hc := IsCyclic.isComplement' hmin hPc
    set K := (MonoidHom.transferSylow P (hPc.normalizer_le_centralizer hmin)).ker
    haveI hKn : K.Normal := MonoidHom.normal_ker _
    have hKP : Nat.card K * 2 = Nat.card S := by
      rw [← hc.card_mul_card]
      congr 1
      exact hP2.symm
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal K with hK | hK
    · rw [hK, Subgroup.card_bot, one_mul] at hKP
      apply hns
      apply Group.isSolvable_of_comm
      have : IsCyclic S := isCyclic_of_prime_card (p := 2) hKP.symm
      intro a b
      letI := IsCyclic.commGroup (α := S)
      exact mul_comm a b
    · rw [hK, Subgroup.card_top] at hKP
      omega
  · -- odd order: Feit–Thompson
    have hodd : Odd (Nat.card S) := Nat.odd_iff.mpr (by omega)
    exact hns (CFSG.odd_order_theorem S hodd)

/-! ### Minimal normal subgroups of a non-local group -/

namespace Group

/-- `H` is non-local: it has no nontrivial normal `p`-subgroup, for every prime `p`. -/
def NonLocal (H : Type*) [Group H] : Prop :=
  ∀ p : ℕ, p.Prime → ∀ P : Subgroup H, P.Normal → IsPGroup p P → P = ⊥

end Group

section Abstract

variable {H : Type} [Group H] [Finite H]

open Group (NonLocal)

/-- A minimal normal subgroup of a non-local group is not solvable. -/
lemma Subgroup.IsMinimalNormal.not_isSolvable_of_nonLocal (hloc : NonLocal H) {N : Subgroup H}
    (hN : N.IsMinimalNormal) : ¬ Group.IsSolvable N := by
  intro hs
  have hp := hN.prime_exponent
  have hPG : IsPGroup (Monoid.exponent N) N := fun g => ⟨1, by rw [pow_one, Monoid.pow_exponent_eq_one]⟩
  exact hN.ne_bot (hloc _ hp N hN.normal hPG)

/-- **Minimal normal subgroups of a non-local group with `16 ∤ |H|` are nonabelian simple**, of order
divisible by `4`. -/
theorem Subgroup.IsMinimalNormal.isSimpleGroup_of_nonLocal (hloc : NonLocal H) (h16 : ¬ 16 ∣ Nat.card H)
    {N : Subgroup H} (hN : N.IsMinimalNormal) :
    IsSimpleGroup N ∧ (∃ x y : N, x * y ≠ y * x) ∧ 4 ∣ Nat.card N := by
  obtain ⟨S, -, hSs, k, ⟨e⟩⟩ := hN.exists_mulEquiv_pi
  have hns := Subgroup.IsMinimalNormal.not_isSolvable_of_nonLocal hloc hN
  -- `S` is nonabelian
  have hSnc : ∃ x y : S, x * y ≠ y * x := by
    by_contra hc
    push_neg at hc
    apply hns
    apply Group.isSolvable_of_comm
    intro a b
    apply e.injective
    rw [map_mul, map_mul]
    funext i
    exact hc _ _
  have h4S : 4 ∣ Nat.card S := IsSimpleGroup.four_dvd_card hSnc
  have hcardN : Nat.card N = Nat.card S ^ k := by
    rw [Nat.card_congr e.toEquiv, Nat.card_fun, Nat.card_fin]
  have hk1 : k = 1 := by
    rcases Nat.lt_or_ge k 2 with hk | hk
    · interval_cases k
      · exfalso
        rw [pow_zero] at hcardN
        exact hN.ne_bot (Subgroup.eq_bot_of_card_eq N hcardN)
      · rfl
    · exfalso
      apply h16
      have h1 : 4 ^ 2 ∣ Nat.card S ^ k :=
        (pow_dvd_pow_of_dvd h4S 2).trans (pow_dvd_pow _ hk)
      rw [← hcardN] at h1
      have h16eq : (16 : ℕ) = 4 ^ 2 := by norm_num
      rw [h16eq]; exact h1.trans (Subgroup.card_subgroup_dvd_card N)
  subst hk1
  let e' : N ≃* S := e.trans (MulEquiv.piUnique fun _ : Fin 1 => S)
  obtain ⟨x, y, hxy⟩ := hSnc
  refine ⟨e'.isSimpleGroup, ⟨e'.symm x, e'.symm y, fun h => hxy ?_⟩, ?_⟩
  · have := congrArg e' h
    simpa using this
  · rw [Nat.card_congr e'.toEquiv]; exact h4S

/-- In a nonabelian simple group the center is trivial. -/
lemma IsSimpleGroup.center_eq_bot {S : Type} [Group S] [IsSimpleGroup S]
    (hS : ∃ x y : S, x * y ≠ y * x) : Subgroup.center S = ⊥ := by
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal (Subgroup.center S) with h | h
  · exact h
  · exfalso
    obtain ⟨x, y, hxy⟩ := hS
    have hx : x ∈ Subgroup.center S := h ▸ Subgroup.mem_top x
    exact hxy ((Subgroup.mem_center_iff.mp hx y).symm)

/-- A finite non-local group `H ≠ 1` with `16 ∤ |H|` has a normal
nonabelian simple subgroup `T` with `C_H(T) = 1`. -/
theorem Group.NonLocal.exists_simple_normal_centralizer_eq_bot [Nontrivial H] (hloc : NonLocal H)
    (h16 : ¬ 16 ∣ Nat.card H) :
    ∃ T : Subgroup H, T.Normal ∧ IsSimpleGroup T ∧ (∃ x y : T, x * y ≠ y * x) ∧
      Subgroup.centralizer (T : Set H) = ⊥ := by
  obtain ⟨N, hN, -⟩ := Subgroup.exists_isMinimalNormal_le (M := (⊤ : Subgroup H)) top_ne_bot
  obtain ⟨hNs, hNnc, hN4⟩ := Subgroup.IsMinimalNormal.isSimpleGroup_of_nonLocal hloc h16 hN
  haveI := hN.normal
  refine ⟨N, hN.normal, hNs, hNnc, ?_⟩
  by_contra hC
  obtain ⟨N₂, hN₂, hN₂C⟩ := Subgroup.exists_isMinimalNormal_le
    (M := Subgroup.centralizer (N : Set H)) hC
  obtain ⟨-, -, hN₂4⟩ := Subgroup.IsMinimalNormal.isSimpleGroup_of_nonLocal hloc h16 hN₂
  have hcomm : ∀ a ∈ N, ∀ b ∈ N₂, a * b = b * a := fun a ha b hb =>
    (Subgroup.mem_centralizer_iff.mp (hN₂C hb) a ha)
  have hinf : N ⊓ N₂ = ⊥ := by
    rw [eq_bot_iff]
    intro z hz
    have hzc : (⟨z, hz.1⟩ : N) ∈ Subgroup.center N := by
      rw [Subgroup.mem_center_iff]
      intro w
      exact Subtype.ext (hcomm w w.2 z hz.2)
    rw [IsSimpleGroup.center_eq_bot hNnc, Subgroup.mem_bot] at hzc
    rw [Subgroup.mem_bot]
    exact congrArg Subtype.val hzc
  apply h16
  have h1 : 16 ∣ Nat.card ↥(N ⊔ N₂) := by
    rw [Subgroup.card_sup_of_commute hcomm hinf]
    have h16eq : (16 : ℕ) = 4 * 4 := by norm_num
    rw [h16eq]; exact mul_dvd_mul hN4 hN₂4
  exact h1.trans (Subgroup.card_subgroup_dvd_card _)

end Abstract

/-! ### Non-local maximal subgroups -/

namespace Subgroup

section NonLocalIn

variable {G : Type} [Group G] [Finite G]

/-- `M` is *non-local in `G`*: `M` normalizes no nontrivial `p`-subgroup of `G`. (For `P ≤ M`
this says `O_p(M) = 1`.) -/
def IsNonLocalIn (M : Subgroup G) : Prop :=
  ∀ p : ℕ, p.Prime → ∀ P : Subgroup G, P ≠ ⊥ → IsPGroup p P →
    ¬ M ≤ Subgroup.normalizer (P : Set G)

/-- A subgroup that is non-local in `G` is non-local as a group. -/
theorem IsNonLocalIn.nonLocal {M : Subgroup G} (hM : IsNonLocalIn M) : Group.NonLocal M := by
  intro p hp P hPn hPp
  by_contra hne
  apply hM p hp (P.map M.subtype) _ (hPp.map _) (Subgroup.Normal.le_normalizer_map_subtype hPn)
  rwa [Ne, Subgroup.map_eq_bot_iff_of_injective _ M.subtype_injective]

/-- **Socle of a non-local coatom.** Let `G` be a finite simple group with `16 ∤ |G|` and `M` a
non-local coatom. Then there is `T ≤ M`, normal in `M`, nonabelian simple, with `C_G(T) = 1`
and `M = N_G(T)`. -/
theorem IsNonLocalIn.exists_simple_normal_of_isCoatom [IsSimpleGroup G] (h16 : ¬ 16 ∣ Nat.card G)
    {M : Subgroup G}
    (hM : IsCoatom M) (hMb : M ≠ ⊥) (hloc : IsNonLocalIn M) :
    ∃ T : Subgroup G, T ≤ M ∧ (T.subgroupOf M).Normal ∧ IsSimpleGroup T ∧
      (∃ x y : T, x * y ≠ y * x) ∧ Subgroup.centralizer (T : Set G) = ⊥ ∧
      M = Subgroup.normalizer (T : Set G) := by
  haveI : Nontrivial M := (Subgroup.nontrivial_iff_ne_bot M).mpr hMb
  have h16M : ¬ 16 ∣ Nat.card M := fun h => h16 (h.trans (Subgroup.card_subgroup_dvd_card M))
  obtain ⟨T', hT'n, hT's, hT'nc, hT'c⟩ :=
    Group.NonLocal.exists_simple_normal_centralizer_eq_bot hloc.nonLocal h16M
  set T := T'.map M.subtype with hTdef
  let e : T' ≃* T := T'.equivMapOfInjective M.subtype M.subtype_injective
  have hTM : T ≤ M := Subgroup.map_subtype_le T'
  have hTsub : T.subgroupOf M = T' := by
    rw [hTdef, ← Subgroup.comap_subtype, Subgroup.comap_map_eq_self_of_injective M.subtype_injective]
  have hMN : M ≤ Subgroup.normalizer (T : Set G) := Subgroup.Normal.le_normalizer_map_subtype hT'n
  have hTb : T ≠ ⊥ := by
    rw [hTdef, Ne, Subgroup.map_eq_bot_iff_of_injective _ M.subtype_injective]
    intro h
    haveI := hT's
    obtain ⟨x, y, hxy⟩ := hT'nc
    apply hxy
    have hx : x = 1 := Subtype.ext ((Subgroup.eq_bot_iff_forall _).mp h x x.2)
    rw [hx, one_mul, mul_one]
  have hNT : Subgroup.normalizer (T : Set G) = M := by
    rcases hM.le_iff.mp hMN with h | h
    · exfalso
      haveI hTn : T.Normal := Subgroup.normalizer_eq_top_iff.mp h
      rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal T with h' | h'
      · exact hTb h'
      · exact hM.1 (eq_top_iff.mpr (h' ▸ hTM))
    · exact h
  refine ⟨T, hTM, hTsub ▸ hT'n, e.symm.isSimpleGroup, ?_, ?_, hNT.symm⟩
  · obtain ⟨x, y, hxy⟩ := hT'nc
    exact ⟨e x, e y, fun h => hxy (e.injective (by rw [map_mul, map_mul, h]))⟩
  · rw [eq_bot_iff]
    intro c hc
    have hcM : c ∈ M := hNT ▸ Subgroup.centralizer_le_normalizer _ hc
    have : (⟨c, hcM⟩ : M) ∈ Subgroup.centralizer (T' : Set M) := by
      rw [Subgroup.mem_centralizer_iff]
      intro t ht
      apply Subtype.ext
      exact Subgroup.mem_centralizer_iff.mp hc t ⟨t, ht, rfl⟩
    rw [hT'c, Subgroup.mem_bot] at this
    rw [Subgroup.mem_bot]
    exact congrArg Subtype.val this

end NonLocalIn

end Subgroup
