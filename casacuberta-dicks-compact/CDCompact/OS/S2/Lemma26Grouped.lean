/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S3.Lemma32OS
import CDCompact.OS.S2.Lemma26
import CDCompact.OS.S2.Lemma24
import CDCompact.OS.S1.Prop18.Construction

/-!
# [OS02, Lemma 2.6], grouped form

`osLemma26Grouped`: `i_F(H) = -∑_j a_j i_F(K_j)`, where:
* `K_j` represent the `G`-classes of `K ∈ F` with `K ⊋ H` and `N_K(H) = H`;
* `a_j = aCount H K_j` is the number of `K_j`-classes of subgroups `L ≤ K_j` that are
  `G`-conjugate to `H` and self-normalizing in `K_j`.

It is derived from the ungrouped `osLemma26` by the counting identity `card_classR_mul`:

  `#{K ~ K₀ | N_K(H) = H} · |N(K₀)| · |H| = a(K₀) · |N(H)| · |K₀|`.

That identity comes from double counting the pairs `(g, K)` with `K ~ K₀` and `gHg⁻¹`
self-normalizing in `K` (`card_pairs_left`, `card_pairs_right`), plus two orbit counts:
* `|class of K₀| · |N(K₀)| = |G|`;
* `|S(K₀)| · |H| = a · |K₀|`, since every `K₀`-orbit in `S(K₀)` has stabilizer `L`, of order `|H|`.
-/

open Set MulAction

namespace CDCompact.OSChain

variable {G : Type} [Group G] [Finite G]

attribute [local instance] Subgroup.conjMulAction

open Subgroup.ConjMulAction (smul_def mem_smul_iff smul_mem_smul smul_le_smul smul_eq_self_of_mem
  mem_normalizer_of_smul_eq card_smul stabilizer_eq_normalizer)
open Subgroup (conjugateByOrderIso)

/-- `L` is a self-normalizing subgroup of `K`: `L ≤ K` and `N_K(L) = L`. -/
def SN (K L : Subgroup G) : Prop := L ≤ K ∧ ∀ k ∈ K, k • L = L → k ∈ L

omit [Finite G] in
lemma SN.smul {K L : Subgroup G} (h : SN K L) (g : G) : SN (g • K) (g • L) := by
  refine ⟨smul_le_smul h.1, fun k hk hkL => ?_⟩
  have hk' : g⁻¹ * k * g ∈ K := mem_smul_iff.mp hk
  have : (g⁻¹ * k * g) • L = L := by
    rw [mul_smul, mul_smul, hkL, inv_smul_smul]
  have := smul_mem_smul (g := g) (h.2 _ hk' this)
  simpa [mul_assoc] using this

omit [Finite G] in
lemma SN_smul_iff {K L : Subgroup G} (g : G) : SN (g • K) (g • L) ↔ SN K L :=
  ⟨fun h => by simpa using h.smul g⁻¹, fun h => h.smul g⟩

/-! ### The double count -/

section Count

variable (H K₀ : Subgroup G)

/-- The conjugates of `K₀`. -/
def classOf : Set (Subgroup G) := {K | ∃ g : G, g • K₀ = K}

/-- The conjugates `K` of `K₀` with `N_K(H) = H`. -/
def classR : Set (Subgroup G) := {K | K ∈ classOf K₀ ∧ SN K H}

/-- The `G`-conjugates of `H` that are self-normalizing in `K`. -/
def Sset (K : Subgroup G) : Set (Subgroup G) := {L | SN K L ∧ ∃ g : G, g • H = L}

/-- The pairs `(g, K)` with `K ~ K₀` and `gHg⁻¹` self-normalizing in `K`. -/
def Pairs : Type := {p : G × Subgroup G // p.2 ∈ classOf K₀ ∧ SN p.2 (p.1 • H)}

lemma card_pairs_left : Nat.card (Pairs H K₀) = Nat.card G * Nat.card (classR H K₀) := by
  rw [← Nat.card_prod]
  refine Nat.card_congr
    { toFun := fun p => (p.1.1, ⟨p.1.1⁻¹ • p.1.2, ?_, ?_⟩)
      invFun := fun q => ⟨(q.1, q.1 • q.2.1), ?_, ?_⟩
      left_inv := fun p => Subtype.ext (by simp)
      right_inv := fun q => by simp }
  · obtain ⟨g, hg⟩ := p.2.1
    exact ⟨p.1.1⁻¹ * g, by rw [mul_smul, hg]⟩
  · have := (SN_smul_iff p.1.1⁻¹).mpr p.2.2
    rwa [inv_smul_smul] at this
  · obtain ⟨g, hg⟩ := q.2.2.1
    exact ⟨q.1 * g, by rw [mul_smul, hg]⟩
  · exact (SN_smul_iff q.1).mpr q.2.2.2

omit [Finite G] in
/-- `S(g • K₀) ≃ S(K₀)`. -/
lemma card_Sset_smul (g : G) : Nat.card (Sset H (g • K₀)) = Nat.card (Sset H K₀) := by
  refine Nat.card_congr
    { toFun := fun L => ⟨g⁻¹ • L.1, ?_, ?_⟩
      invFun := fun L => ⟨g • L.1, (SN_smul_iff g).mpr L.2.1, ?_⟩
      left_inv := fun L => by simp
      right_inv := fun L => by simp }
  · have := (SN_smul_iff g⁻¹).mpr L.2.1
    rwa [inv_smul_smul] at this
  · obtain ⟨h, hh⟩ := L.2.2
    exact ⟨g⁻¹ * h, by rw [mul_smul, hh]⟩
  · obtain ⟨h, hh⟩ := L.2.2
    exact ⟨g * h, by rw [mul_smul, hh]⟩

lemma card_pairs_right :
    Nat.card (Pairs H K₀) =
      Nat.card (classOf K₀) * Nat.card (Sset H K₀) * Nat.card (stabilizer G H) := by
  classical
  have : Fintype (Subgroup G) := Fintype.ofFinite _
  have : Fintype G := Fintype.ofFinite G
  let e : Pairs H K₀ ≃ Σ K : classOf K₀, {g : G // g • H ∈ Sset H K.1} :=
    { toFun := fun p => ⟨⟨p.1.2, p.2.1⟩, ⟨p.1.1, p.2.2, p.1.1, rfl⟩⟩
      invFun := fun q => ⟨(q.2.1, q.1.1), q.1.2, q.2.2.1⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  rw [Nat.card_congr e, Nat.card_sigma]
  have hK : ∀ K : classOf K₀, Nat.card {g : G // g • H ∈ Sset H K.1} =
      Nat.card (Sset H K₀) * Nat.card (stabilizer G H) := fun K => by
    rw [card_smul_mem H (Sset H K.1) (fun L hL => hL.2)]
    obtain ⟨g, hg⟩ := K.2
    rw [← hg, card_Sset_smul]
  simp only [hK, Finset.sum_const, Finset.card_univ, smul_eq_mul, Nat.card_eq_fintype_card]
  ring

lemma card_classOf_mul : Nat.card (classOf K₀) * Nat.card (stabilizer G K₀) = Nat.card G := by
  rw [← card_smul_mem K₀ (classOf K₀) (fun K hK => hK)]
  exact Nat.card_congr (Equiv.subtypeUnivEquiv fun g => ⟨g, rfl⟩)

/-! ### `K₀`-classes in `S(K₀)` -/

instance smulSset : SMul K₀ (Sset H K₀) where
  smul k L := ⟨(k : G) • L.1, by
    have := (SN_smul_iff (k : G)).mpr L.2.1
    rwa [smul_eq_self_of_mem (Subgroup.le_normalizer k.2)] at this, by
    obtain ⟨g, hg⟩ := L.2.2
    exact ⟨k * g, by rw [mul_smul, hg]⟩⟩

omit [Finite G] in
lemma coe_smulSset (k : K₀) (L : Sset H K₀) : ((k • L : Sset H K₀) : Subgroup G) = (k : G) • L.1 :=
  rfl

instance mulActionSset : MulAction K₀ (Sset H K₀) where
  one_smul L := Subtype.ext (by rw [coe_smulSset]; exact one_smul G L.1)
  mul_smul k k' L := Subtype.ext (by
    rw [coe_smulSset, coe_smulSset, coe_smulSset, Subgroup.coe_mul, mul_smul])

/-- **`a(K₀)`**: the number of `K₀`-classes of `G`-conjugates of `H` that are self-normalizing
in `K₀`. -/
noncomputable def aCount : ℕ := Nat.card (orbitRel.Quotient K₀ (Sset H K₀))

lemma card_stabilizer_Sset (L : Sset H K₀) : Nat.card (stabilizer K₀ L) = Nat.card H := by
  obtain ⟨g, hg⟩ := L.2.2
  rw [← card_smul g H, hg]
  refine Nat.card_congr
    { toFun := fun k => ⟨k.1.1, L.2.1.2 _ k.1.2 (congrArg Subtype.val k.2)⟩
      invFun := fun l => ⟨⟨l.1, L.2.1.1 l.2⟩, Subtype.ext
        (smul_eq_self_of_mem (Subgroup.le_normalizer l.2))⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }

/-- `|S(K₀)| · |H| = a(K₀) · |K₀|`. -/
lemma card_Sset_mul : Nat.card (Sset H K₀) * Nat.card H = aCount H K₀ * Nat.card K₀ := by
  classical
  have : Fintype (Subgroup G) := Fintype.ofFinite _
  have : Fintype K₀ := Fintype.ofFinite K₀
  have : Fintype (Sset H K₀) := Fintype.ofFinite _
  have : Fintype (orbitRel.Quotient K₀ (Sset H K₀)) := Fintype.ofFinite _
  have : ∀ L : Sset H K₀, Fintype (stabilizer K₀ L) := fun _ => Fintype.ofFinite _
  have h := MulAction.card_eq_sum_card_group_div_card_stabilizer K₀ (Sset H K₀)
  have hst : ∀ L : Sset H K₀, Fintype.card (stabilizer K₀ L) = Nat.card H := fun L => by
    rw [← Nat.card_eq_fintype_card, card_stabilizer_Sset]
  simp only [hst, Finset.sum_const, Finset.card_univ, smul_eq_mul] at h
  rw [Nat.card_eq_fintype_card, h, aCount, Nat.card_eq_fintype_card (α := K₀),
    Nat.card_eq_fintype_card (α := orbitRel.Quotient K₀ (Sset H K₀))]
  -- `|H|` divides `|K₀|` if `S(K₀)` is nonempty; otherwise both sides vanish
  by_cases hS : Nonempty (Sset H K₀)
  · obtain ⟨L⟩ := hS
    have hdvd : Nat.card H ∣ Fintype.card K₀ := by
      obtain ⟨g, hg⟩ := L.2.2
      rw [← card_smul g H, hg, ← Nat.card_eq_fintype_card]
      exact Subgroup.card_dvd_of_le L.2.1.1
    rw [mul_assoc, Nat.div_mul_cancel hdvd]
  · have : IsEmpty (orbitRel.Quotient K₀ (Sset H K₀)) :=
      ⟨fun ω => hS ⟨ω.out⟩⟩
    simp

/-- **The counting identity.** -/
theorem card_classR_mul :
    Nat.card (classR H K₀) * Nat.card (Subgroup.normalizer (K₀ : Set G)) * Nat.card H =
      aCount H K₀ * Nat.card (Subgroup.normalizer (H : Set G)) * Nat.card K₀ := by
  have h1 := card_pairs_left H K₀
  have h2 := card_pairs_right H K₀
  have h3 := card_classOf_mul K₀
  have h4 := card_Sset_mul H K₀
  rw [stabilizer_eq_normalizer] at h2 h3
  have hpos : 0 < Nat.card (classOf K₀) :=
    Nat.card_pos_iff.mpr ⟨⟨⟨K₀, 1, one_smul G K₀⟩⟩, inferInstance⟩
  refine Nat.eq_of_mul_eq_mul_left hpos ?_
  calc Nat.card (classOf K₀) *
        (Nat.card (classR H K₀) * Nat.card (Subgroup.normalizer (K₀ : Set G)) * Nat.card H)
      = (Nat.card (classOf K₀) * Nat.card (Subgroup.normalizer (K₀ : Set G))) *
          Nat.card (classR H K₀) * Nat.card H := by ring
    _ = Nat.card G * Nat.card (classR H K₀) * Nat.card H := by rw [h3]
    _ = Nat.card (classOf K₀) * (Nat.card (Sset H K₀) * Nat.card H) *
          Nat.card (Subgroup.normalizer (H : Set G)) := by rw [← h1, h2]; ring
    _ = _ := by rw [h4]; ring

end Count

/-! ### Lemma 2.6, grouped -/

omit [Finite G] in
lemma SN_iff {K H : Subgroup G} :
    SN K H ↔ H ≤ K ∧ K ⊓ Subgroup.normalizer (H : Set G) = H := by
  constructor
  · rintro ⟨hle, h⟩
    refine ⟨hle, le_antisymm (fun k hk => h k hk.1 (smul_eq_self_of_mem hk.2)) ?_⟩
    exact le_inf hle Subgroup.le_normalizer
  · rintro ⟨hle, h⟩
    refine ⟨hle, fun k hk hkH => ?_⟩
    rw [← h]
    exact ⟨hk, mem_normalizer_of_smul_eq hkH⟩

/-- `[N(K):K] i_F(K)` is constant on conjugacy classes. -/
lemma relIndex_mul_eulerIndex_smul {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (K : Subgroup G) (g : G) :
    ((g • K).relIndex (Subgroup.normalizer ((g • K : Subgroup G) : Set G)) : ℚ) *
        eulerIndex F (g • K) =
      (K.relIndex (Subgroup.normalizer (K : Set G)) : ℚ) * eulerIndex F K := by
  rw [relIndex_mul_eulerIndex, relIndex_mul_eulerIndex]
  have h := famAbove_conj hF K g
  have e : famAbove F K ≃o famAbove F (g • K) :=
    { toFun := fun x => ⟨conjugateByOrderIso g x.1, by
        show conjugateByOrderIso g x.1 ∈ famAbove F (conjugateByOrderIso g K)
        rw [h]; exact ⟨x.1, x.2, rfl⟩⟩
      invFun := fun y => ⟨(conjugateByOrderIso g).symm y.1, by
        have : y.1 ∈ famAbove F (conjugateByOrderIso g K) := y.2
        rw [h] at this
        obtain ⟨x, hx, hxy⟩ := this
        rw [← hxy, OrderIso.symm_apply_apply]; exact hx⟩
      left_inv := fun x => Subtype.ext ((conjugateByOrderIso g).symm_apply_apply x.1)
      right_inv := fun y => Subtype.ext ((conjugateByOrderIso g).apply_symm_apply y.1)
      map_rel_iff' := (conjugateByOrderIso g).le_iff_le }
  rw [posetEuler_congr e]

/-- **[OS02, Lemma 2.6], grouped form.** Let `F` be separating, `H ∈ F` with `H < N(H) ∈ F`, and
let `T` contain exactly one representative of each `G`-class of `K ∈ F` with `K ⊋ H` and
`N_K(H) = H`. Then `i_F(H) = -∑_{K₀ ∈ T} a(K₀) i_F(K₀)`. -/
theorem osLemma26Grouped {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {H : Subgroup G}
    (hH : H ∈ F) (hNF : Subgroup.normalizer (H : Set G) ∈ F)
    (hN : H < Subgroup.normalizer (H : Set G)) (T : Finset (Subgroup G))
    (hT : ∀ K₀ ∈ T, K₀ ∈ F ∧ H < K₀ ∧ K₀ ⊓ Subgroup.normalizer (H : Set G) = H)
    (hrep : ∀ K ∈ F, H < K → K ⊓ Subgroup.normalizer (H : Set G) = H →
      ∃! K₀, K₀ ∈ T ∧ K ∈ classOf K₀) :
    eulerIndex F H = -∑ K₀ ∈ T, (aCount H K₀ : ℚ) * eulerIndex F K₀ := by
  classical
  have : Fintype (Subgroup G) := Fintype.ofFinite _
  set f : Subgroup G → ℚ := fun K =>
    (K.relIndex (Subgroup.normalizer (K : Set G)) : ℚ) * eulerIndex F K with hf
  set R := Finset.univ.filter
    (fun K => K ∈ F ∧ H < K ∧ K ⊓ Subgroup.normalizer (H : Set G) = H) with hRdef
  have h26 := osLemma26 F hF.le_mem hH hNF hN
  -- regroup the sum over `R` by the representatives
  have hsplit : ∑ K ∈ R, f K =
      ∑ K₀ ∈ T, ∑ K ∈ R, if K ∈ classOf K₀ then f K else 0 := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun K hK => ?_
    obtain ⟨hKF, hHK, hKN⟩ := (Finset.mem_filter.mp hK).2
    obtain ⟨K₀, ⟨hK₀T, hK₀⟩, huniq⟩ := hrep K hKF hHK hKN
    rw [Finset.sum_eq_single_of_mem K₀ hK₀T (fun K₁ hK₁ hne => if_neg fun h =>
      hne (huniq K₁ ⟨hK₁, h⟩)), if_pos hK₀]
  -- on each class, `f` is constant and the class meets `R` in `classR`
  have hclass : ∀ K₀ ∈ T, (∑ K ∈ R, if K ∈ classOf K₀ then f K else 0) =
      (Nat.card (classR H K₀) : ℚ) * f K₀ := by
    intro K₀ hK₀
    obtain ⟨hK₀F, hHK₀, -⟩ := hT K₀ hK₀
    have hfK : ∀ K ∈ classOf K₀, f K = f K₀ := by
      rintro K ⟨g, rfl⟩
      exact relIndex_mul_eulerIndex_smul hF K₀ g
    rw [Finset.sum_ite, Finset.sum_const_zero, add_zero,
      Finset.sum_congr rfl fun K hK => hfK K (Finset.mem_filter.mp hK).2,
      Finset.sum_const, nsmul_eq_mul]
    congr 1
    rw [← Nat.card_eq_finsetCard]
    norm_cast
    refine Nat.card_congr (Equiv.subtypeEquivRight fun K => ?_)
    simp only [Finset.mem_coe, Finset.mem_filter, hRdef, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨⟨-, hHK, hKN⟩, hK⟩
      exact ⟨hK, SN_iff.mpr ⟨hHK.le, hKN⟩⟩
    · rintro ⟨hK, hSN⟩
      obtain ⟨hle, hKN⟩ := SN_iff.mp hSN
      obtain ⟨g, rfl⟩ := hK
      refine ⟨⟨hF.conj_mem K₀ hK₀F g, lt_of_le_of_ne hle fun heq => ?_, hKN⟩, g, rfl⟩
      have h1 : Nat.card H < Nat.card K₀ := Subgroup.card_lt_of_lt hHK₀
      rw [heq, card_smul] at h1
      exact lt_irrefl _ h1
  -- the counting identity, in ℚ
  have hcount : ∀ K₀ ∈ T, (Nat.card (classR H K₀) : ℚ) * f K₀ =
      (aCount H K₀ : ℚ) * (H.relIndex (Subgroup.normalizer (H : Set G)) : ℚ) *
        eulerIndex F K₀ := by
    intro K₀ _
    have hc := card_classR_mul H K₀
    have hK₀ := congrArg (Nat.cast (R := ℚ)) (Subgroup.relIndex_normalizer_mul_card K₀)
    push_cast at hK₀
    have hH' := congrArg (Nat.cast (R := ℚ)) (Subgroup.relIndex_normalizer_mul_card H)
    push_cast at hH'
    have hpos1 : (Nat.card K₀ : ℚ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
    have hpos2 : (Nat.card H : ℚ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
    have hq : (Nat.card (classR H K₀) : ℚ) * (K₀.relIndex (Subgroup.normalizer (K₀ : Set G)) : ℚ) =
        (aCount H K₀ : ℚ) * (H.relIndex (Subgroup.normalizer (H : Set G)) : ℚ) := by
      have hc' : (Nat.card (classR H K₀) : ℚ) * Nat.card (Subgroup.normalizer (K₀ : Set G)) *
          Nat.card H = aCount H K₀ * Nat.card (Subgroup.normalizer (H : Set G)) * Nat.card K₀ := by
        exact_mod_cast hc
      rw [← hK₀, ← hH'] at hc'
      have : ((Nat.card (classR H K₀) : ℚ) * (K₀.relIndex (Subgroup.normalizer (K₀ : Set G)) : ℚ) -
          (aCount H K₀ : ℚ) * (H.relIndex (Subgroup.normalizer (H : Set G)) : ℚ)) *
          ((Nat.card K₀ : ℚ) * Nat.card H) = 0 := by linear_combination hc'
      rcases mul_eq_zero.mp this with h | h
      · linarith
      · exact absurd h (mul_ne_zero hpos1 hpos2)
    simp only [hf]
    rw [← mul_assoc, hq]
  have hrH : (H.relIndex (Subgroup.normalizer (H : Set G)) : ℚ) ≠ 0 := by
    have : H.relIndex (Subgroup.normalizer (H : Set G)) ≠ 0 :=
      Subgroup.index_ne_zero_of_finite (H := H.subgroupOf (Subgroup.normalizer (H : Set G)))
    exact_mod_cast this
  have hmain : (H.relIndex (Subgroup.normalizer (H : Set G)) : ℚ) * eulerIndex F H =
      (H.relIndex (Subgroup.normalizer (H : Set G)) : ℚ) *
        -∑ K₀ ∈ T, (aCount H K₀ : ℚ) * eulerIndex F K₀ := by
    rw [h26]
    change -(∑ K ∈ R, f K) = _
    rw [hsplit, Finset.sum_congr rfl hclass, Finset.sum_congr rfl hcount, mul_neg,
      Finset.mul_sum]
    congr 1
    refine Finset.sum_congr rfl fun K₀ _ => ?_
    ring
  exact mul_left_cancel₀ hrH hmain

end CDCompact.OSChain
