/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Lemma63Main
import CDCompact.OS.S6.Prop64Main
import CDCompact.OS.S3.Examples.TableEven
import CDCompact.OS.S3.Examples.TableOdd
import CDCompact.OS.S3.Examples.TableSuzuki
import CDCompact.Shared.Algebra.ChainComplex.PermComplex.WeylFacts
import CDCompact.OS.Chain.M5a
import CDCompact.OS.Chain.InUBridge
import CDCompact.OS.Chain.Realize
import CDCompact.OS.S1.Prop17Kunneth
import CDCompact.OS.AppC.PropC3
import CDCompact.FiniteSimpleGroups.Suzuki.Sz2
import CDCompact.FiniteSimpleGroups.PSL2.Data.Even
import CDCompact.FiniteSimpleGroups.PSL2.Data.Odd
import CDCompact.FiniteSimpleGroups.Suzuki.Data.Main
import CDCompact.OS.Chain.CombRealization

/-!
# [OS02, Prop. 6.4]

* `osProp64Perm`: the chain-level form `osProp64Perm`, from the group data `l2DataExt` and
  `autAlmostSimpleL2Sz`;
* `osProp64`: the topological form `osProp64` (the "if" direction uses
  `combRealization` to
  turn the combinatorial complexes of [OS02, Examples 3.4, 3.5, 3.7] into CW complexes).

Proof ([OS02]). Let `L ⊴ G`, `C_G(L) = 1`, `F` separating with `(G, F) ∈ 𝒰`. Since `G/L` is
solvable (`autAlmostSimpleL2Sz`), `L ∉ F`, so `(L, F ∩ 𝒮(L)) ∈ 𝒰` with a separating family
(`inUPerm_famRes`); by [OS02, Lemmas 6.1, 6.2] (`solvable_of_psl2`, `solvable_of_suzuki`, `G = L`
case) its members are solvable, hence so are those of `F` (`solvable_of_famRes`): `F = SLV`.
If `q ≡ ±1 (mod 8)`, Lemma 6.1 excludes `(L, SLV)`. If `L ≠ G`, pick `L < G'` of prime index
(Cauchy); `(G', SLV) ∈ 𝒰`, and `G' ≅ PGL₂(q)` (Lemma 6.1) or `G' = L ⋊ A` (Lemma 6.3).
Conversely [OS02, Examples 3.4, 3.5, 3.7] give the complexes (`q = 5` via `L₂(4) ≅ L₂(5)`).

Extra input: `sz2Solvable` (`Sz(2) = suzukiGroup 0`, the Frobenius group of order `20`, is
solvable; `FiniteSimpleGroups/Suzuki/Sz2.lean`), needed because
`IsSuzuki L 0` is allowed by the statement.
-/

open scoped MatrixGroups
open TauCeti

namespace CDCompact.RankOne

lemma famEquiv_SLV {X Y : Type} [Group X] [Group Y] (e : X ≃* Y) :
    famEquiv e (SLV X) = SLV Y := by
  ext K
  refine ⟨solvable_of_mem_famEquiv_SLV e, fun hK => ?_⟩
  have hK' : Group.IsSolvable K := hK
  show Group.IsSolvable ↥(K.comap e.toMonoidHom)
  let f : ↥(K.comap e.toMonoidHom) →* K :=
    { toFun := fun x => ⟨e x, x.2⟩
      map_one' := Subtype.ext (map_one e)
      map_mul' := fun a b => Subtype.ext (map_mul e _ _) }
  exact Group.isSolvable_of_isSolvable_injective (f := f) fun a b h =>
    Subtype.ext (e.injective (congrArg Subtype.val h))

lemma inUPerm_SLV_iso {X Y : Type} [Group X] [Group Y] (e : X ≃* Y)
    (h : OSChain.InUPerm X (SLV X)) : OSChain.InUPerm Y (SLV Y) := by
  have := inUPerm_famEquiv e h
  rwa [famEquiv_SLV] at this

lemma inUPerm_SLV_of_comb {X : Type} [Group X] (K : Comb.CombComplex X) (hV : Finite K.V)
    (hE : Finite K.E) (hF : Finite K.F) (hU : K.perm.HUniv (SLV X)) :
    OSChain.InUPerm X (SLV X) := by
  haveI := hV
  haveI := hE
  haveI := hF
  exact ⟨K.perm, Comb.CombComplex.perm_isAug K, Comb.CombComplex.perm_isFin K,
    OSChain.graphLike_perm K, Comb.CombComplex.perm_bounded K, hU⟩

section Examples


lemma inUPerm_PSL2_even (k : ℕ) (hk : 2 ≤ k) :
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    OSChain.InUPerm (PSL(2, GaloisField 2 k)) (SLV _) := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨D, K, hK⟩ := OSExamples.example34_concrete k hk
  exact inUPerm_SLV_of_comb K hK.1 hK.2.1 hK.2.2.1 hK.2.2.2.2.2.1

/-- **[OS02, Examples 3.4, 3.5]**: `(L₂(q), SLV) ∈ 𝒰` for `q = 2^k ≥ 4` or `q ≡ ±3 (mod 8)`. -/
theorem inUPerm_PSL2 (p k : ℕ) [Fact p.Prime] (h4 : 4 ≤ p ^ k)
    (hq : p = 2 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) :
    OSChain.InUPerm (PSL(2, GaloisField p k)) (SLV _) := by
  have hp : p.Prime := Fact.out
  have hk0 : k ≠ 0 := by rintro rfl; simp at h4
  by_cases hp2 : p = 2
  · subst hp2
    have hk : 2 ≤ k := by
      by_contra h
      have : k = 1 := by omega
      subst this
      simp at h4
    exact inUPerm_PSL2_even k hk
  have hq8 : p ^ k % 8 = 3 ∨ p ^ k % 8 = 5 := hq.resolve_left hp2
  by_cases h5 : p ^ k = 5
  · have hp5 : p = 5 := by
      have hd : p ∣ 5 := h5 ▸ dvd_pow_self p hk0
      exact (Nat.prime_dvd_prime_iff_eq hp Nat.prime_five).mp hd
    subst hp5
    have hk1 : k = 1 := Nat.pow_right_injective (by norm_num : 2 ≤ 5) (show 5 ^ k = 5 ^ 1 by rw [h5])
    subst hk1
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    obtain ⟨e45⟩ := psl2FourFiveIso
    exact inUPerm_SLV_iso e45 (inUPerm_PSL2_even 2 le_rfl)
  · have hq11 : 11 ≤ p ^ k := by omega
    obtain ⟨D, K, hK⟩ := OSExamples.example35_concrete p k hp hp2 hq11 hq8
    exact inUPerm_SLV_of_comb K hK.1 hK.2.1 hK.2.2.1 hK.2.2.2.2.2.1

/-- **[OS02, Example 3.7]**: `(Sz(q), SLV) ∈ 𝒰`. -/
theorem inUPerm_Sz (n : ℕ) (hn : 1 ≤ n) :
    OSChain.InUPerm (TauCeti.suzukiGroup n) (SLV _) := by
  obtain ⟨D, K, hK⟩ := OSExamples.example37_concrete n hn
  exact inUPerm_SLV_of_comb K hK.1 hK.2.1 hK.2.2.1 hK.2.2.2.2.2.1

end Examples

/-- **[OS02, Prop. 6.4], chain form**: `osProp64` with
`OSChain.InUPerm` in place of `InU`.

**[OS02, Prop. 6.4]**, chain level. -/
theorem osProp64Perm :
    ∀ (G : Type) [Group G] [Finite G] (L : Subgroup G), L.Normal →
      Subgroup.centralizer (L : Set G) = ⊥ → ∀ F : Set (Subgroup G), IsSeparatingFamily F →
      (∀ p k : ℕ, 1 ≤ k → IsPSL2 L p k →
        (OSChain.InUPerm G F ↔ L = ⊤ ∧ F = SLV G ∧ (p = 2 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5))) ∧
      (∀ n : ℕ, IsSuzuki L n → (OSChain.InUPerm G F ↔ L = ⊤ ∧ F = SLV G)) := by
  intro G _ _ L hLn hcent F hF
  haveI := hLn
  have h63 := osLemma63Perm
  obtain ⟨hGLt, hL2aut, hSzaut⟩ := autAlmostSimpleL2Sz G L hcent
  by_cases hGL : Group.IsSolvable (G ⧸ L)
  swap
  · exact ⟨fun p k hk h => absurd (hGLt (Or.inl ⟨p, k, hk, h⟩)) hGL,
      fun n h => absurd (hGLt (Or.inr ⟨n, h⟩)) hGL⟩
  have hLF : L ∉ F := not_mem_of_quot hF hGL le_rfl
  have hLns : ¬ Group.IsSolvable L := fun h => hLF (mem_of_solvable hF L h)
  have hGns : ¬ Group.IsSolvable G := fun h =>
    hLns (Group.isSolvable_of_isSolvable_injective (f := L.subtype) Subtype.val_injective)
  have hsepL := sep_famRes L hF hLF
  have hFeq : (∀ X ∈ famRes L F, Group.IsSolvable X) → F = SLV G := fun hres =>
    Set.ext fun K => ⟨fun hK => solvable_of_famRes hF hGL hres hK,
      fun hK => mem_of_solvable hF K hK⟩
  have hext : (∀ G' : Subgroup G, L ≤ G' → (L.relIndex G').Prime →
      ¬ OSChain.InUPerm G' (SLV G')) → OSChain.InUPerm G (SLV G) → L = ⊤ := by
    intro hP hU
    by_contra hL
    obtain ⟨G', hLG', hpr⟩ := Subgroup.exists_le_relIndex_prime L hL
    have := inUPerm_famRes G' (isSeparatingFamily_SLV hGns) hU
    rw [famRes_SLV] at this
    exact hP G' hLG' hpr this
  have hG'ns : ∀ G' : Subgroup G, L ≤ G' → ¬ Group.IsSolvable G' := fun G' hLG' h =>
    hLns (Group.isSolvable_of_isSolvable_injective (f := Subgroup.inclusion hLG')
      (Subgroup.inclusion_injective hLG'))
  refine ⟨fun p k hk ⟨hp, ⟨e⟩⟩ => ?_, fun n ⟨e⟩ => ?_⟩
  · haveI := Fact.mk hp
    have h4' : 4 ≤ Nat.card (GaloisField p k) := four_le_of_PSL e hLns
    have h4 : 4 ≤ p ^ k := by rwa [GaloisField.card p k (by omega)] at h4'
    constructor
    · intro hU
      have hUL := inUPerm_famRes L hF hU
      have hFS := hFeq (solvable_of_psl2 p k e h4 hsepL hUL)
      subst hFS
      rw [famRes_SLV] at hUL
      have hq : p = 2 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5 := by
        by_contra hq
        push_neg at hq
        obtain ⟨DH⟩ := (l2DataExt p k h4).1
        exact not_inUPerm_SLV_of_iso hq.1 DH (fun _ h8 => by omega) e hLns hUL
      refine ⟨hext (fun G' hLG' hpr hU' => ?_) hU, rfl, hq⟩
      rcases hL2aut p k h4 ⟨e⟩ hq G' hLG' hpr with ⟨hp2, ⟨e'⟩⟩ | ⟨D', -⟩
      · obtain ⟨DH⟩ := (l2DataExt p k h4).2 hp2 (hq.resolve_left hp2)
        exact not_inUPerm_SLV_of_iso hp2 DH (fun h => by cases h) e' (hG'ns G' hLG') hU'
      · exact h63.1 G' p k D' hU'
    · rintro ⟨rfl, rfl, hq⟩
      exact inUPerm_SLV_iso (Subgroup.topEquiv.symm.trans e).symm
        (inUPerm_PSL2 p k h4 hq)
  · have hn : 1 ≤ n := by
      by_contra h
      have : n = 0 := by omega
      subst this
      exact hLns (Group.isSolvable_of_mulEquiv e sz2Solvable)
    constructor
    · intro hU
      have hUL := inUPerm_famRes L hF hU
      have hFS := hFeq (solvable_of_suzuki n hn e hsepL hUL)
      subst hFS
      refine ⟨hext (fun G' hLG' hpr hU' => ?_) hU, rfl⟩
      obtain ⟨D', -⟩ := hSzaut n hn ⟨e⟩ G' hLG' hpr
      exact h63.2 G' n D' hU'
    · rintro ⟨rfl, rfl⟩
      exact inUPerm_SLV_iso (Subgroup.topEquiv.symm.trans e).symm
        (inUPerm_Sz n hn)


/-- For a separating family, `InU ↔ InUPerm` ([OS02, Prop. 1.7] and the realization of
combinatorial complexes). -/
theorem inU_iff_inUPerm {G : Type} [Group G] [Finite G] {F : Set (Subgroup G)}
    (hF : IsSeparatingFamily F) : InU G F ↔ OSChain.InUPerm G F := by
  refine ⟨OSChain.inUPerm_of_inU hF, fun hU => OSChain.inU_of_nerve hF
    fun H hH => (OSChain.osCor110Perm_forward ?_ hU).1 H hH⟩
  obtain ⟨H, hH⟩ := hF.nonempty
  exact hF.le_mem H hH ⊥ bot_le

/-- **[OS02, Prop. 6.4]**. Let `L ⊴ G` with `C_G(L) = 1` (that is,
`L ≤ G ≤ Aut(L)`), where `L ≅ PSL₂(q)`, `q = p^k`, or `L ≅ Sz(q)`, and let `F` be a separating
family for `G`. Then `(G, F) ∈ 𝒰` iff `G = L`, `F = SLV`, and `q` is a power of `2` or
`q ≡ ±3 (mod 8)`. (For `Sz(q)`, `q` is a power of `2`.)

**[OS02, Prop. 6.4]** (topological form). -/
theorem osProp64 :
    ∀ (G : Type) [Group G] [Finite G] (L : Subgroup G), L.Normal →
      Subgroup.centralizer (L : Set G) = ⊥ → ∀ F : Set (Subgroup G), IsSeparatingFamily F →
      (∀ p k : ℕ, 1 ≤ k → IsPSL2 L p k →
        (InU G F ↔ L = ⊤ ∧ F = SLV G ∧ (p = 2 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5))) ∧
      (∀ n : ℕ, IsSuzuki L n → (InU G F ↔ L = ⊤ ∧ F = SLV G)) := by
  intro G _ _ L hLn hcent F hF
  obtain ⟨h1, h2⟩ := osProp64Perm G L hLn hcent F hF
  rw [inU_iff_inUPerm hF]
  exact ⟨h1, h2⟩

end CDCompact.RankOne
