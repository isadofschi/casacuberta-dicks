/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Even.Branch
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Even.Bender
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Even.Sz
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Odd.Main
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.H1.Main

/-!
# (E): proper subgroups of even order

**`listed_of_even`**: using (N) (`oddNormalizerListed`) and (H1) (`psu3NormalListed`),
every proper `H ≤ PSUJ K 2 k` of even order is `Listed`.

1. If `O(H) ≠ 1`, then `H ≤ N(O(H))` and (N) applies.
2. Otherwise take a Sylow 2-subgroup `S` of `H`, in `conjugateBy g Qb` (G0.3), with point `P = conjugateBy g M1E`.
   If `H ≤ P` we are in `M1`. Else `A = H ∩ P` is strongly embedded in `H` (G0.2).
3. Bender (`bender_noOddNormal`): a central involution gives `M1` (G0.4). Otherwise `H` has a normal
   subgroup `N ⊇ S` of odd index of type `L₂(2^f)`, `PSU₃(2^f)` or `Sz(2^{2a+1})`:
   * `L₂`: `S` is elementary abelian; `S ∩ hSh⁻¹ = 1` for `h ∈ H ∖ P`, so `|S ⊔ hSh⁻¹| ≥ 4^f` and
     Dickson gives `N = S ⊔ hSh⁻¹`; then `listed_of_L2` (`M2`);
   * `PSU₃`: (H1);
   * `Sz`: if `S` has a unique involution, Glauberman `Z*` makes it central (`M1`); else `S` has a
     Klein four and `three_dvd_of_klein` gives `3 ∣ |Sz|`, a contradiction.

## References

* G. Glauberman, *Central elements in core-free groups*, J. Algebra 4 (1966), 403–420.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_conjugateBy conjugateBy_mono mem_conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.HartleyCover.Even

section General

variable {G : Type} [Group G] [Finite G]

/-- `|A| |B| ≤ |L|` for `A, B ≤ L` with `A ∩ B = 1`. -/
theorem card_mul_card_le {A B L : Subgroup G} (hA : A ≤ L) (hB : B ≤ L) (h : A ⊓ B = ⊥) :
    Nat.card A * Nat.card B ≤ Nat.card L := by
  rw [← Nat.card_prod]
  refine Nat.card_le_card_of_injective (fun p => ⟨p.1 * p.2, L.mul_mem (hA p.1.2) (hB p.2.2)⟩) ?_
  rintro ⟨a, b⟩ ⟨a', b'⟩ hab
  have e : (a : G) * b = a' * b' := congrArg Subtype.val hab
  have hm : (a' : G)⁻¹ * a ∈ A ⊓ B := by
    refine ⟨A.mul_mem (A.inv_mem a'.2) a.2, ?_⟩
    rw [show (a' : G)⁻¹ * a = b' * (b : G)⁻¹ by
      calc (a' : G)⁻¹ * a = (a' : G)⁻¹ * (a * b) * (b : G)⁻¹ := by group
        _ = b' * (b : G)⁻¹ := by rw [e]; group]
    exact B.mul_mem b'.2 (B.inv_mem b.2)
  rw [h, Subgroup.mem_bot] at hm
  have ha : (a : G) = a' := by
    calc (a : G) = a' * ((a' : G)⁻¹ * a) := by group
      _ = a' := by rw [hm, mul_one]
  have hb : (b : G) = b' := by
    have := e
    rw [ha] at this
    exact mul_left_cancel this
  rw [Subtype.ext ha, Subtype.ext hb]

theorem commute_of_conj {a b g : G} (h : (g⁻¹ * a * g) * (g⁻¹ * b * g) = (g⁻¹ * b * g) * (g⁻¹ * a * g)) :
    a * b = b * a := by
  have := congrArg (fun z => g * z * g⁻¹) h
  simpa [mul_assoc] using this

end General

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

include hF hk in
theorem commute_of_mem_conjS_Qb {g a b : PSUJ K 2 k} (ha : a ∈ conjugateBy g (Qb K k))
    (hb : b ∈ conjugateBy g (Qb K k)) (ha2 : a ^ 2 = 1) (hb2 : b ^ 2 = 1) : a * b = b * a := by
  rw [mem_conjugateBy] at ha hb
  refine commute_of_conj (g := g) (commute_invol_Qb hF hk ha ?_ hb ?_)
  · rw [show (g⁻¹ * a * g) ^ 2 = g⁻¹ * a ^ 2 * g by rw [sq, sq]; group, ha2]; group
  · rw [show (g⁻¹ * b * g) ^ 2 = g⁻¹ * b ^ 2 * g by rw [sq, sq]; group, hb2]; group

include hF hk in
/-- **(E)** Proper subgroups of even order are listed (using (N) and (H1)). -/
theorem listed_of_even {H : Subgroup (PSUJ K 2 k)} (hH : H ≠ ⊤) (he : Even (Nat.card H)) :
    Listed hF hk H := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  -- Step 1: the odd core
  by_cases hcore : NoOddNormal H
  swap
  · simp only [NoOddNormal, not_forall] at hcore
    obtain ⟨Kx, hKn, hKo, hKne⟩ := hcore
    have hKgo : Odd (Nat.card (Kx.map H.subtype)) := by
      rwa [Subgroup.card_map_of_injective H.subtype_injective]
    have hKgne : Kx.map H.subtype ≠ ⊥ := fun h =>
      hKne ((Subgroup.map_eq_bot_iff_of_injective _ H.subtype_injective).mp h)
    have hle : H ≤ Subgroup.normalizer ((Kx.map H.subtype : Subgroup _) : Set (PSUJ K 2 k)) := by
      refine (Subgroup.normal_subgroupOf_iff_le_normalizer (Subgroup.map_subtype_le Kx)).mp ?_
      have e : (Kx.map H.subtype).subgroupOf H = Kx :=
        Subgroup.comap_map_eq_self_of_injective H.subtype_injective Kx
      rw [e]; exact hKn
    exact Listed.mono hle (oddNormalizerListed hF hk _ hKgo hKgne)
  -- Step 2: a Sylow 2-subgroup and its point
  have hcentral : ∀ z : H, orderOf z = 2 → z ∈ Subgroup.center H → Listed hF hk H := by
    intro z hz hzc
    have hz' : orderOf (z : PSUJ K 2 k) = 2 := by rw [Subgroup.orderOf_coe, hz]
    refine listed_of_le_normalizer_two hF hk (IsPGroup.zpowers_of_orderOf_eq hz')
      (Subgroup.zpowers_ne_bot_of_prime_orderOf
        (by have h2 := Nat.prime_two; rw [← hz'] at h2; exact h2)) ?_
    intro y hy
    refine Subgroup.mem_normalizer_zpowers_of_commute ?_
    have := Subgroup.mem_center_iff.mp hzc ⟨y, hy⟩
    exact congrArg Subtype.val this
  obtain ⟨t, ht⟩ := exists_prime_orderOf_dvd_card' (G := H) 2 (even_iff_two_dvd.mp he)
  obtain ⟨S₀, hS₀⟩ := (IsPGroup.zpowers_of_orderOf_eq ht).exists_le_sylow
  have htS₀ : t ∈ (S₀ : Subgroup H) := hS₀ (Subgroup.mem_zpowers t)
  set S : Subgroup (PSUJ K 2 k) := (S₀ : Subgroup H).map H.subtype with hSdef
  have hSp : IsPGroup 2 S := S₀.isPGroup.map _
  have htS : (t : PSUJ K 2 k) ∈ S := ⟨t, htS₀, rfl⟩
  have ht2 : orderOf (t : PSUJ K 2 k) = 2 := by rw [Subgroup.orderOf_coe, ht]
  have ht1 : (t : PSUJ K 2 k) ≠ 1 := fun h => by rw [h, orderOf_one] at ht2; norm_num at ht2
  obtain ⟨g, hg⟩ := exists_le_conjS_Qb hF hk hSp
  have hSP : S ≤ conjugateBy g (M1E K k) := hg.trans (conjugateBy_mono (g := g) Qb_le_M1E)
  by_cases hHP : H ≤ conjugateBy g (M1E K k)
  · exact Or.inl ⟨g, hHP⟩
  obtain ⟨h, hh, hhP⟩ := IsConcreteLE.not_le_iff_exists.mp hHP
  -- Step 3: `A = H ∩ P` is strongly embedded
  set A : Subgroup H := (conjugateBy g (M1E K k)).subgroupOf H with hAdef
  have hS₀A : (S₀ : Subgroup H) ≤ A := fun s hs => hSP ⟨s, hs, rfl⟩
  have hSE : CFSG.Open.fusionStronglyEmbedded A := by
    refine ⟨fun htop => hhP ?_, ?_, ?_⟩
    · have : (⟨h, hh⟩ : H) ∈ A := htop ▸ Subgroup.mem_top _
      exact this
    · refine even_iff_two_dvd.mpr ((?_ : 2 ∣ Nat.card (S₀ : Subgroup H)).trans
        (Subgroup.card_dvd_of_le hS₀A))
      have := Subgroup.orderOf_dvd_natCard _ htS₀
      rwa [ht] at this
    · intro y hy
      have hy' : (g⁻¹ * (y : PSUJ K 2 k)⁻¹ * g) ∉ M1E K k := by
        intro hm
        apply hy
        have := (M1E K k).inv_mem hm
        show (y : PSUJ K 2 k) ∈ conjugateBy g (M1E K k)
        rw [mem_conjugateBy]
        simpa [mul_assoc] using this
      have hodd := odd_card_M1E_inf_conjS hF hk hy'
      set f := (MulAut.conj g⁻¹).toMonoidHom.comp H.subtype
      have hf : Function.Injective f :=
        (MulAut.conj g⁻¹).injective.comp H.subtype_injective
      set B := A ⊓ A.map (MulAut.conj y⁻¹).toMonoidHom
      have hle : B.map f ≤ M1E K k ⊓ conjugateBy (g⁻¹ * (y : PSUJ K 2 k)⁻¹ * g) (M1E K k) := by
        rintro _ ⟨w, ⟨hw1, hw2⟩, rfl⟩
        obtain ⟨a, ha, rfl⟩ := hw2
        have ha' : (a : PSUJ K 2 k) ∈ conjugateBy g (M1E K k) := ha
        rw [mem_conjugateBy] at ha'
        refine ⟨?_, ?_⟩
        · have h2 : (((MulAut.conj y⁻¹).toMonoidHom a : H) : PSUJ K 2 k) ∈ conjugateBy g (M1E K k) := hw1
          rw [mem_conjugateBy] at h2
          show f _ ∈ M1E K k
          simpa [f, MulAut.conj_apply, mul_assoc] using h2
        · show f _ ∈ conjugateBy (g⁻¹ * (y : PSUJ K 2 k)⁻¹ * g) (M1E K k)
          rw [mem_conjugateBy]
          simpa [f, MulAut.conj_apply, mul_assoc] using ha'
      have hdvd := Subgroup.card_dvd_of_le hle
      rw [Subgroup.card_map_of_injective hf] at hdvd
      exact Odd.of_dvd_nat hodd hdvd
  -- Step 4: Bender
  rcases bender_noOddNormal A hSE hcore with ⟨z, hz2, hzc⟩ | ⟨N, hNn, hNi, hNB⟩
  · exact hcentral z hz2 hzc
  have : N.Normal := hNn
  set Ng : Subgroup (PSUJ K 2 k) := N.map H.subtype with hNgdef
  let eNg : N ≃* Ng := N.equivMapOfInjective H.subtype H.subtype_injective
  have hnorm : ∀ y ∈ H, ∀ n ∈ Ng, y * n * y⁻¹ ∈ Ng := by
    rintro y hy _ ⟨n, hn, rfl⟩
    exact ⟨⟨y, hy⟩ * n * ⟨y, hy⟩⁻¹, hNn.conj_mem n hn ⟨y, hy⟩, rfl⟩
  have hS₀N : (S₀ : Subgroup H) ≤ N := IsPGroup.le_of_odd_index S₀.isPGroup hNi
  have hSN : S ≤ Ng := Subgroup.map_mono hS₀N
  rcases hNB with ⟨f, hf, ⟨eN⟩⟩ | ⟨f, hf, ⟨eN⟩⟩ | ⟨a, ha, ⟨eN⟩⟩
  · -- `L₂(2^f)`
    have hf0 : f ≠ 0 := by omega
    let e' : Ng ≃* PSL(2, GaloisField 2 f) := eNg.symm.trans eN
    have hSsq : ∀ s ∈ S, s ^ 2 = 1 := by
      intro s hs
      have hsN : s ∈ Ng := hSN hs
      have hP : IsPGroup 2 ((S.subgroupOf Ng).map e'.toMonoidHom) :=
        ((hSp.of_equiv (Subgroup.subgroupOfEquivOfLe hSN).symm).map _)
      have := sq_eq_one_of_isPGroup hf0 hP (x := e' ⟨s, hsN⟩) ⟨⟨s, hsN⟩, hs, rfl⟩
      rw [← map_pow, MulEquiv.map_eq_one_iff] at this
      exact congrArg Subtype.val this
    -- `|S| ≥ 2^f`
    have hSc : 2 ^ f ∣ Nat.card S := by
      rw [hSdef, Subgroup.card_map_of_injective H.subtype_injective]
      have hNc : 2 ^ f ∣ Nat.card N := by
        rw [Nat.card_congr eN.toEquiv, card_psl2_two hf0]; exact dvd_mul_right _ _
      have hH' := (S₀ : Subgroup H).card_mul_index
      have hidx : Odd (S₀ : Subgroup H).index := by
        rw [Nat.odd_iff, ← Nat.two_dvd_ne_zero]
        exact S₀.not_dvd_index
      have hcop : Nat.Coprime (2 ^ f) (S₀ : Subgroup H).index :=
        Nat.Coprime.pow_left f (Nat.coprime_two_left.mpr hidx)
      refine hcop.dvd_of_dvd_mul_right ?_
      rw [hH']
      exact hNc.trans (Subgroup.card_subgroup_dvd_card N)
    have hS2 : S ⊓ conjugateBy h S = ⊥ := by
      by_contra hne
      have hp : IsPGroup 2 (S ⊓ conjugateBy h S : Subgroup _) := hSp.to_le inf_le_left
      have h2 : S ⊓ conjugateBy h S ≤ conjugateBy (h * g) (M1E K k) := by
        rw [← conjugateBy_conjugateBy]; exact inf_le_right.trans (conjugateBy_mono (g := h) hSP)
      have hm := mem_M1E_of_two hF hk hp hne (inf_le_left.trans hSP) h2
      apply hhP
      rw [mem_conjugateBy]
      simpa [mul_assoc] using hm
    set L := S ⊔ conjugateBy h S
    have hLN : L ≤ Ng := sup_le hSN (fun s hs => by
      rw [mem_conjugateBy] at hs
      have := hnorm h hh _ (hSN hs)
      simpa [mul_assoc] using this)
    have hLc : 2 ^ (2 * f) ≤ Nat.card L := by
      have h1 := card_mul_card_le (le_sup_left : S ≤ L) le_sup_right hS2
      rw [card_conjugateBy] at h1
      have h2 : 2 ^ f ≤ Nat.card S := Nat.le_of_dvd Nat.card_pos hSc
      calc 2 ^ (2 * f) = 2 ^ f * 2 ^ f := by rw [two_mul, pow_add]
        _ ≤ Nat.card S * Nat.card S := Nat.mul_le_mul h2 h2
        _ ≤ _ := h1
    have htop := eq_top_of_four_pow_le_card hf ((L.subgroupOf Ng).map e'.toMonoidHom) (by
      rw [Subgroup.card_map_of_injective e'.injective]
      rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hLN).toEquiv])
    have hNL : Ng ≤ L := by
      rw [← Subgroup.subgroupOf_eq_top]
      exact Subgroup.map_injective e'.injective
        (htop.trans (Subgroup.map_top_of_surjective _ e'.surjective).symm)
    exact listed_of_L2 hF hk hnorm hh hhP hSp hg hSsq htS ht1 hSN hNL
  · -- `PSU₃(2^f)`: (H1)
    refine psu3NormalListed hF hk H Ng hH (Subgroup.map_subtype_le N) ?_ f hf ⟨eNg.symm.trans eN⟩
    intro y hy
    rw [Subgroup.mem_normalizer_iff]
    intro n
    constructor
    · exact hnorm y hy n
    · intro hn
      have := hnorm y⁻¹ (H.inv_mem hy) _ hn
      simpa [mul_assoc] using this
  · -- `Sz`: a unique involution is central (Glauberman), otherwise `3 ∣ |Sz|`, impossible
    by_cases huniq : ∀ y ∈ (S₀ : Subgroup H), orderOf y = 2 → y = t
    · exact hcentral t ht (central_of_unique_involution hcore S₀ htS₀ ht huniq)
    exfalso
    push Not at huniq
    obtain ⟨y, hyS, hy2, hyt⟩ := huniq
    have hyG : (y : PSUJ K 2 k) ∈ S := ⟨y, hyS, rfl⟩
    have hy2' : orderOf (y : PSUJ K 2 k) = 2 := by rw [Subgroup.orderOf_coe, hy2]
    have hy1 : (y : PSUJ K 2 k) ≠ 1 := fun h => by rw [h, orderOf_one] at hy2'; norm_num at hy2'
    have hsq : ∀ {w : PSUJ K 2 k}, orderOf w = 2 → w ^ 2 = 1 := fun {w} hw => by
      have := pow_orderOf_eq_one w
      rwa [hw] at this
    have h3 := three_dvd_of_klein hF hk hnorm hh hhP (hg htS) (hg hyG) (hSN htS) (hSN hyG)
      (mul_self_eq_one_of_orderOf_eq_two ht2) (mul_self_eq_one_of_orderOf_eq_two hy2')
      (commute_of_mem_conjS_Qb hF hk (hg htS) (hg hyG) (hsq ht2) (hsq hy2')) ht1 hy1
      (fun h => hyt (Subtype.ext h.symm))
    rw [hNgdef, Subgroup.card_map_of_injective H.subtype_injective, Nat.card_congr eN.toEquiv] at h3
    exact not_three_dvd_card_sz a h3

end CDCompact.HartleyCover.Even

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

/-- **(E)** Proper subgroups of even order are listed. -/
theorem listed_of_even {H : Subgroup (PSUJ K 2 k)} (hH : H ≠ ⊤) (he : Even (Nat.card H)) :
    Listed hF hk H :=
  Even.listed_of_even hF hk hH he

end CDCompact.HartleyCover
