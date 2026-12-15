/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.OS.S1.Prop18.Construction
import CDCompact.OS.Chain.SylowRim
import CDCompact.OS.S1.Prop19
import CDCompact.OS.S1.Families
import CDCompact.Shared.AlgebraicTopology.CombComplex.Basic
import CDCompact.OS.S1.Lemma14
import CDCompact.Shared.AlgebraicTopology.CombComplex.Ops

/-!
# [OS02, Prop. 1.8] for `d ≤ 1`, separating families

This generalizes `CDCompact.Prop18` (the family of proper subgroups of a simple group) to an
arbitrary separating family `F` and a conjugation-invariant `F₀ ⊆ F` containing the maximal
members of `F`. Hypotheses:
* (`hup`) for `H ∈ F ∖ F₀`, `Δ(F_{>H})` is acyclic, including the augmentation;
* (`hdim`) for non-maximal `H ∈ F₀`, `Δ((F₀)_{>H})` is homologically `0`-dimensional
  (`NerveHomDimLE _ 0`; only `H̃₁ = 0` is used).

We build a finite `G`-graph:
* vertices are the maximal members of `F` (conjugation action). They are self-normalizing
  ([OS02, Lemma 1.1], `normalizer_eq_of_maximal`), so `T^K = {M | K ≤ M}` on vertices;
* edges `(K, a, b)` join `a` to `b` and have stabilizer `K`, a conjugate of a member of `F₀`;
* `T^K` is a subtree for every `K ∈ F` (`Good`).

The induction runs over the conjugacy classes of `F`, larger subgroups first. At `H`:
* `H ∈ F₀`: as in `Prop18.step`. `T^H` is a forest by the nerve lemma for the covering by the
  trees `T^K`, `K ∈ (F₀)_{>H}` (`forest_inj`). [OS02, Lemma 1.5] gives a root component
  (`exists_root`); the simplicity argument of `Prop18` is replaced by separation: the preimage of
  a nontrivial `p`-subgroup of `N(H)/H` is a solvable extension of `H`, hence in `F`. One orbit
  `G/H` of edges is added per free orbit of components;
* `H ∈ F ∖ F₀`: no edges are added. `T^H` is a tree by the nerve lemma in all degrees for the
  covering by `T^K`, `K ∈ F_{>H}` (`tree_of_notMem`).

`osProp18D1` is the result for `S = F`, and `osProp18D1Comb` packages it as a combinatorial
`G`-2-complex (no 2-cells) whose chains are an H-universal `(G, F)`-complex with isotropy in `F₀`.
-/

open Finsupp CDCompact.Tree CDCompact.Graph CDCompact.Smith CDCompact.Nerve MulAction Set
open Subgroup.ConjMulAction (smul_def mem_smul_iff smul_mem_smul smul_le_smul smul_lt_smul
  smul_eq_self_of_mem mem_normalizer_of_smul_eq card_smul smul_eq_of_le)
open CDCompact.Prop18 (Ed src tgt src_smul tgt_smul FixE FixE_anti smul_mem_FixE conn_smul
  quotAct FixE_smul exists_root_of_ker)

namespace CDCompact.OSChain.P18

attribute [local instance] Subgroup.conjMulAction

variable {G : Type} [Group G]

/-! ### Maximal members as vertices -/

/-- Vertices: the maximal members of `F`. -/
def Vs (F : Set (Subgroup G)) : Set (Subgroup G) := {M | IsMaxIn F M}

/-- Vertices fixed by `K`. -/
def FixV (F : Set (Subgroup G)) (K : Subgroup G) : Set (Subgroup G) :=
  {v | v ∈ Vs F ∧ ∀ k ∈ K, k • v = v}

lemma FixV_anti {F : Set (Subgroup G)} {K L : Subgroup G} (h : K ≤ L) : FixV F L ⊆ FixV F K :=
  fun _ hv => ⟨hv.1, fun k hk => hv.2 k (h hk)⟩

section Sep

variable {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
include hF

lemma smul_mem_fam {H : Subgroup G} (hH : H ∈ F) (g : G) : g • H ∈ F := hF.conj_mem H hH g

lemma isMaxIn_smul {M : Subgroup G} (hM : IsMaxIn F M) (g : G) : IsMaxIn F (g • M) := by
  refine ⟨smul_mem_fam hF hM.1 g, fun K hK hle => ?_⟩
  have h1 : M ≤ g⁻¹ • K := by
    have := smul_le_smul (g := g⁻¹) hle
    simpa [smul_smul] using this
  have h2 := hM.2 _ (smul_mem_fam hF hK g⁻¹) h1
  have := congrArg (g • ·) h2
  simpa [smul_smul] using this

lemma smul_eq_iff_mem {M : Subgroup G} (hM : IsMaxIn F M) {g : G} : g • M = M ↔ g ∈ M := by
  have hN := normalizer_eq_of_maximal hF hM.1 hM.2
  constructor
  · intro h
    have := mem_normalizer_of_smul_eq h
    rwa [hN] at this
  · intro h
    exact smul_eq_self_of_mem (by rw [hN]; exact h)

lemma mem_FixV_iff {K v : Subgroup G} : v ∈ FixV F K ↔ v ∈ Vs F ∧ K ≤ v :=
  ⟨fun h => ⟨h.1, fun k hk => (smul_eq_iff_mem hF h.1).mp (h.2 k hk)⟩,
   fun h => ⟨h.1, fun _ hk => (smul_eq_iff_mem hF h.1).mpr (h.2 hk)⟩⟩

omit hF in
lemma exists_isMaxIn [Finite G] {H : Subgroup G} (hH : H ∈ F) : ∃ M, IsMaxIn F M ∧ H ≤ M := by
  obtain ⟨M, hHM, hM⟩ := (Set.toFinite F).exists_le_maximal hH
  exact ⟨M, ⟨hM.1, fun K hK hle => le_antisymm (hM.2 hK hle) hle⟩, hHM⟩

lemma FixV_nonempty [Finite G] {H : Subgroup G} (hH : H ∈ F) : (FixV F H).Nonempty := by
  obtain ⟨M, hM, hHM⟩ := exists_isMaxIn hH
  exact ⟨M, (mem_FixV_iff hF).mpr ⟨hM, hHM⟩⟩

lemma smul_mem_FixV {n : G} {H : Subgroup G} (hn : n ∈ Subgroup.normalizer (H : Set G))
    {v : Subgroup G} (hv : v ∈ FixV F H) : n • v ∈ FixV F H :=
  ⟨isMaxIn_smul hF hv.1 n, fun k hk => by
    rw [show k • n • v = n • (n⁻¹ * k * n) • v by simp [smul_smul, mul_assoc],
      hv.2 _ ((Subgroup.mem_normalizer_iff''.mp hn k).mp hk)]⟩

lemma FixV_smul (g : G) (H : Subgroup G) :
    FixV F (g • H) = (MulAction.toPerm g⁻¹ : Equiv.Perm (Subgroup G)) ⁻¹' FixV F H := by
  ext v
  simp only [FixV, Vs, mem_ofPred_eq, mem_preimage, MulAction.toPerm_apply]
  constructor
  · rintro ⟨hv, hfix⟩
    refine ⟨isMaxIn_smul hF hv _, fun h hh => ?_⟩
    have := hfix _ (smul_mem_smul (g := g) hh)
    rw [show h • g⁻¹ • v = g⁻¹ • (g * h * g⁻¹) • v by simp [smul_smul, mul_assoc], this]
  · rintro ⟨hv, hfix⟩
    refine ⟨by simpa [smul_smul] using isMaxIn_smul hF hv g, fun k hk => ?_⟩
    have := hfix _ (mem_smul_iff.mp hk)
    have h2 := congrArg (g • ·) this
    simp only [smul_smul, mul_assoc, mul_inv_cancel, mul_one] at h2
    simpa [smul_smul, mul_assoc] using h2

end Sep

/-! ### Shape and invariant -/

/-- The shape of the set of processed members of `F`. -/
structure Shape (F S : Set (Subgroup G)) : Prop where
  sub : S ⊆ F
  conj : ∀ K ∈ S, ∀ g : G, g • K ∈ S
  up : ∀ K ∈ S, ∀ L ∈ F, K ≤ L → L ∈ S

/-- The invariant of the construction. -/
structure Good (F F₀ S : Set (Subgroup G)) (Es : Set (Ed G)) : Prop where
  inv : ∀ g : G, ∀ e ∈ Es, g • e ∈ Es
  cl : Closed src tgt (Vs F) Es
  stab : ∀ e ∈ Es, stabilizer G e ∈ S
  stab₀ : ∀ e ∈ Es, stabilizer G e ∈ F₀
  tree : ∀ K ∈ S, SubTree src tgt (FixV F K) (FixE Es K)

lemma closed_fix {F : Set (Subgroup G)} {Es : Set (Ed G)} (hcl : Closed src tgt (Vs F) Es)
    (K : Subgroup G) : Closed src tgt (FixV F K) (FixE Es K) := fun e he =>
  ⟨⟨(hcl e he.1).1, fun k hk => by rw [← src_smul, he.2 k hk]⟩,
   ⟨(hcl e he.1).2, fun k hk => by rw [← tgt_smul, he.2 k hk]⟩⟩

/-! ### Graphs: subtrees from exactness, and the nerve lemma in all degrees -/

section GraphNerve

variable {V E : Type} {src' tgt' : E → V}

/-- Exactness in degrees `0, 1, 2` makes a subtree. -/
theorem subTree_of_exactAt {Vs' : Set V} {Es' : Set E}
    (h : ∀ m, ExactAt (gd src' tgt') (fun n => supported ℤ ℤ (gC Vs' Es' n)) m) :
    SubTree src' tgt' Vs' Es' where
  nonempty := by
    obtain ⟨w, hw, hdw⟩ := h 0 (single PUnit.unit 1) (by
      change _ ∈ supported ℤ ℤ (univ : Set PUnit); rw [supported_univ]; exact Submodule.mem_top)
      rfl
    change gd src' tgt' 1 w = _ at hdw
    rw [gd_one_apply] at hdw
    have hw0 : w ≠ 0 := by
      rintro rfl
      have := congrArg (fun f => f PUnit.unit) hdw
      simp at this
    obtain ⟨v, hv⟩ := Finsupp.support_nonempty_iff.mpr hw0
    exact ⟨v, (mem_supported ℤ w).mp hw hv⟩
  inj := inj_of_exactAt_two (h 2)
  conn := fun z hz hz0 => by
    obtain ⟨c, hc, hbd⟩ := h 1 z hz (by
      change gd src' tgt' 1 z = 0
      rw [gd_one_apply, hz0, single_zero])
    exact ⟨c, hc, hbd⟩

/-- **The nerve lemma for coverings by subtrees, all degrees.** -/
theorem exactAt_union_of_nerve {ι : Type} [PartialOrder ι] [Nonempty ι] (Vf : ι → Set V)
    (Ef : ι → Set E) (hantiV : ∀ {α β : ι}, α ≤ β → Vf β ⊆ Vf α)
    (hantiE : ∀ {α β : ι}, α ≤ β → Ef β ⊆ Ef α) (hcl : ∀ α, Closed src' tgt' (Vf α) (Ef α))
    (hmaxV : ∀ α, ∀ v ∈ Vf α, ∃ γ, v ∈ Vf γ ∧ ∀ β, v ∈ Vf β → β ≤ γ)
    (hmaxE : ∀ α, ∀ e ∈ Ef α, ∃ γ, e ∈ Ef γ ∧ ∀ β, e ∈ Ef β → β ≤ γ)
    (htree : ∀ α, SubTree src' tgt' (Vf α) (Ef α)) (m : ℕ)
    (hΔ : ExactAt (C := fun n => Nerve.oS ι n →₀ ℤ) (Nerve.od ι) (fun _ => ⊤) m) :
    ExactAt (gd src' tgt') (fun n => supported ℤ ℤ (gC (⋃ α, Vf α) (⋃ α, Ef α) n)) m := by
  let Ec : ι → ∀ m, Set (gS V E m) := fun α => gC (Vf α) (Ef α)
  have hE : Nerve.GNerveCover (gd src' tgt') Ec :=
    { anti := fun {α β} h m => by
        match m with
        | 0 => exact subset_univ _
        | 1 => exact subset_univ _
        | 2 => exact hantiV h
        | 3 => exact hantiE h
        | _ + 4 => exact subset_univ _
      one := fun _ => rfl
      closed := fun α m σ hσ => by
        match m, σ, hσ with
        | 0, _, _ => exact (mem_supported ℤ _).mpr fun s _ => isEmptyElim (α := PEmpty) s
        | 1, _, _ =>
          rw [show Ec α 1 = univ from rfl, supported_univ]; exact Submodule.mem_top
        | 2, e, he =>
          change bd src' tgt' (single e 1) ∈ supported ℤ ℤ (Vf α)
          rw [bd_single, one_smul]
          exact sub_mem (single_mem_supported ℤ 1 (hcl α e he).2)
            (single_mem_supported ℤ 1 (hcl α e he).1)
        | k + 3, _, _ =>
          change (0 : (gS V E (k + 4) →₀ ℤ) →ₗ[ℤ] _) _ ∈ _
          rw [LinearMap.zero_apply]; exact zero_mem _
      max := fun n s hs => by
        obtain ⟨_, ⟨α, rfl⟩, hα⟩ := hs
        match n, s, hα with
        | 0, v, hv => exact hmaxV α v hv
        | 1, e, he => exact hmaxE α e he
        | _ + 2, s, _ => exact isEmptyElim (α := PEmpty) s
      acyc := fun α m => (htree α).exactAt m }
  have h := Nerve.exactAt_gnerve_rev (inferInstanceAs (IsEmpty PEmpty)) (gd_gd src' tgt') hE m hΔ
  have hcov : ∀ n, Nerve.gCov Ec n = gC (⋃ α, Vf α) (⋃ α, Ef α) n := fun n => by
    match n with
    | 0 => exact iUnion_const _
    | 1 => exact iUnion_const _
    | 2 => rfl
    | 3 => rfl
    | _ + 4 => exact iUnion_const _
  simp only [hcov] at h
  exact h

end GraphNerve

/-! ### Step A: `T^H` is a forest (`H ∈ F₀`) -/

section Step

variable [Finite G] {F F₀ : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hF₀ : F₀ ⊆ F)
  (hF₀max : ∀ M, IsMaxIn F M → M ∈ F₀) {S₀ : Set (Subgroup G)} (hS : Shape F S₀)
  {Es₀ : Set (Ed G)} (hgood : Good F F₀ S₀ Es₀) {H : Subgroup G} (hHF : H ∈ F)
  (hHS : ∀ g : G, g • H ∉ S₀) (hup : ∀ K ∈ F, H < K → K ∈ S₀)
  (hdim : ¬ IsMaxIn F H → NerveHomDimLE (famAbove F₀ H) 0)

include hF hF₀ hF₀max hS hgood hHF hHS hup hdim in
theorem forest_inj : ∀ c ∈ supported ℤ ℤ (FixE Es₀ H), bd src tgt c = 0 → c = 0 := by
  have hHS' : H ∉ S₀ := by simpa using hHS 1
  have hlt : ∀ e ∈ FixE Es₀ H, H < stabilizer G e := fun e he =>
    lt_of_le_of_ne (le_stabilizer_iff.mpr he.2) fun h => hHS' (h ▸ hgood.stab e he.1)
  by_cases hmax : IsMaxIn F H
  · intro c hc _
    have hempty : FixE Es₀ H = ∅ := eq_empty_of_forall_notMem fun e he =>
      (hlt e he).ne (hmax.2 _ (hS.sub (hgood.stab e he.1)) (hlt e he).le).symm
    rw [hempty, supported_empty, Submodule.mem_bot] at hc
    exact hc
  · have hne : ∃ K, K ∈ famAbove F₀ H := by
      obtain ⟨K, hKF, hHK, hKH⟩ : ∃ K ∈ F, H ≤ K ∧ K ≠ H := by
        by_contra h
        push Not at h
        exact hmax ⟨hHF, fun K hK hle => h K hK hle⟩
      obtain ⟨M, hM, hKM⟩ := exists_isMaxIn hKF
      exact ⟨M, hF₀max M hM, lt_of_lt_of_le (lt_of_le_of_ne hHK (Ne.symm hKH)) hKM⟩
    let ι := ↥(famAbove F₀ H)
    have : Nonempty ι := let ⟨K, hK⟩ := hne; ⟨⟨K, hK⟩⟩
    have key := inj_union_of_nerve (ι := ι) (fun K => FixV F K.1) (fun K => FixE Es₀ K.1)
      (fun h => FixV_anti h) (fun h => FixE_anti h) (fun K => closed_fix hgood.cl K.1)
      (fun K v hv => ⟨⟨v, hF₀max v hv.1, lt_of_lt_of_le K.2.2 ((mem_FixV_iff hF).mp hv).2⟩,
        (mem_FixV_iff hF).mpr ⟨hv.1, le_rfl⟩, fun β hβ => ((mem_FixV_iff hF).mp hβ).2⟩)
      (fun K e he => ⟨⟨stabilizer G e, hgood.stab₀ e he.1,
          lt_of_lt_of_le K.2.2 (le_stabilizer_iff.mpr he.2)⟩,
        ⟨he.1, le_stabilizer_iff.mp le_rfl⟩, fun β hβ => le_stabilizer_iff.mpr hβ.2⟩)
      (fun K => hgood.tree K.1 (hup K.1 (hF₀ K.2.1) K.2.2)) ((hdim hmax).1 1 one_pos)
    intro c hc hc0
    refine key c (supported_mono (fun e he => ?_) hc) hc0
    exact mem_iUnion.mpr ⟨⟨stabilizer G e, hgood.stab₀ e he.1, hlt e he⟩,
      ⟨he.1, le_stabilizer_iff.mp le_rfl⟩⟩

end Step

/-! ### Step B: the root component (`H ∈ F₀`) -/

section Step

variable [Finite G] {F F₀ : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hF₀ : F₀ ⊆ F)
  (hF₀max : ∀ M, IsMaxIn F M → M ∈ F₀) {S₀ : Set (Subgroup G)} (hS : Shape F S₀)
  {Es₀ : Set (Ed G)} (hgood : Good F F₀ S₀ Es₀) {H : Subgroup G} (hHF : H ∈ F)
  (hHS : ∀ g : G, g • H ∉ S₀) (hup : ∀ K ∈ F, H < K → K ∈ S₀)
  (hdim : ¬ IsMaxIn F H → NerveHomDimLE (famAbove F₀ H) 0)

include hF hF₀ hF₀max hS hgood hHF hHS hup hdim in
/-- **The root component** ([OS02, Lemma 1.5] applied to the components of `T^H`). -/
theorem exists_root : ∃ b ∈ FixV F H,
    (∀ n ∈ Subgroup.normalizer (H : Set G), conn src tgt (FixE Es₀ H) b (n • b)) ∧
    ∀ v ∈ FixV F H, ¬ conn src tgt (FixE Es₀ H) b v →
      ∀ n ∈ Subgroup.normalizer (H : Set G), conn src tgt (FixE Es₀ H) v (n • v) → n ∈ H := by
  classical
  set Ey := FixE Es₀ H with hEy
  set N := Subgroup.normalizer (H : Set G) with hN
  have hinj := forest_inj hF hF₀ hF₀max hS hgood hHF hHS hup hdim
  have hNE : ∀ n : N, ∀ e ∈ Ey, (n : G) • e ∈ Ey := fun n e he => smul_mem_FixE hgood.inv n.2 he
  let YV := {v // v ∈ FixV F H}
  let : MulAction N YV := subAction (G := N) (· ∈ FixV F H)
    (fun n v hv => smul_mem_FixV hF n.2 hv)
  let s : Setoid YV := ⟨fun a b => conn src tgt Ey a.1 b.1,
    ⟨fun a => conn_refl _ _, fun h => conn_symm h, fun h h' => conn_trans h h'⟩⟩
  have hs : ∀ (n : N) (a b : YV), s a b → s (n • a) (n • b) := fun n a b h =>
    conn_smul (g := (n : G)) (hNE n) h
  let := quotAct s hs
  have hmk : ∀ (n : N) (a : YV), (n • Quotient.mk s a) = Quotient.mk s (n • a) := fun _ _ => rfl
  have : Nonempty (Quotient s) := by
    obtain ⟨v, hv⟩ := FixV_nonempty hF hHF
    exact ⟨Quotient.mk s ⟨v, hv⟩⟩
  let K : Subgroup N := H.subgroupOf N
  have hK : ∀ k ∈ K, ∀ x : Quotient s, k • x = x := by
    intro k hk x
    induction x using Quotient.inductionOn with
    | h a =>
      rw [hmk]
      congr 1
      exact Subtype.ext (a.2.2 _ (Subgroup.mem_subgroupOf.mp hk))
  have hX : ∀ p : ℕ, p.Prime → ∀ P : Subgroup (N ⧸ K), IsPGroup p P → P ≠ ⊥ →
      ∃! x : Quotient s, ∀ n ∈ P.comap (QuotientGroup.mk' K), n • x = x := by
    intro p hp P hP hPb
    set Q := P.comap (QuotientGroup.mk' K)
    set Pt : Subgroup G := Q.map N.subtype with hPt
    have hHPt : H ≤ Pt := fun h hh => by
      have h1 : QuotientGroup.mk' K (⟨h, Subgroup.le_normalizer hh⟩ : N) = 1 := by
        rw [QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff]
        exact Subgroup.mem_subgroupOf.mpr hh
      exact ⟨⟨h, Subgroup.le_normalizer hh⟩, Subgroup.mem_comap.mpr (h1 ▸ one_mem P), rfl⟩
    have hPtH : Pt ≠ H := by
      intro he
      apply hPb
      rw [eq_bot_iff]
      intro w hw
      obtain ⟨n, rfl⟩ := QuotientGroup.mk'_surjective K w
      have : (n : G) ∈ H := he ▸ ⟨n, hw, rfl⟩
      exact (Subgroup.mem_bot).mpr
        ((QuotientGroup.eq_one_iff n).mpr (Subgroup.mem_subgroupOf.mpr this))
    -- separation: `Pt / H` is a `p`-group, so `Pt ∈ F`
    have hPtN : ∀ g ∈ Pt, g ∈ N := by
      rintro _ ⟨n, -, rfl⟩
      exact n.2
    have hnorm : (H.subgroupOf Pt).Normal :=
      (Subgroup.normal_subgroupOf_iff_le_normalizer hHPt).mpr hPtN
    have hPtF : Pt ∈ F := hF.ext_mem H hHF Pt hHPt hnorm (by
      have : Fact p.Prime := ⟨hp⟩
      have hpg : IsPGroup p (Pt ⧸ H.subgroupOf Pt) := by
        intro x
        obtain ⟨y, rfl⟩ := QuotientGroup.mk_surjective x
        obtain ⟨n, hn, hny⟩ := y.2
        obtain ⟨k, hk⟩ := hP ⟨QuotientGroup.mk' K n, hn⟩
        refine ⟨k, ?_⟩
        have h1 : (QuotientGroup.mk' K n) ^ (p ^ k) = 1 := congrArg Subtype.val hk
        rw [← map_pow, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff] at h1
        have h2 : ((n ^ (p ^ k) : N) : G) ∈ H := Subgroup.mem_subgroupOf.mp h1
        rw [← QuotientGroup.mk_pow, QuotientGroup.eq_one_iff, Subgroup.mem_subgroupOf]
        simpa [← hny] using h2
      have := hpg.isNilpotent
      exact IsNilpotent.to_isSolvable)
    have hPtS : Pt ∈ S₀ := hup Pt hPtF (lt_of_le_of_ne hHPt (Ne.symm hPtH))
    have htr := hgood.tree Pt hPtS
    obtain ⟨u, hu⟩ := htr.nonempty
    have huH : u ∈ FixV F H := FixV_anti hHPt hu
    refine ⟨Quotient.mk s ⟨u, huH⟩, fun n hn => ?_, fun y hy => ?_⟩
    · rw [hmk]
      congr 1
      exact Subtype.ext (hu.2 _ ⟨n, hn, rfl⟩)
    · induction y using Quotient.inductionOn with
      | h w =>
      have hwfix : ∀ g ∈ Pt, conn src tgt Ey w.1 (g • w.1) := by
        rintro _ ⟨n, hn, rfl⟩
        have := hy n hn
        rw [hmk] at this
        exact conn_symm (Quotient.exact this)
      have hcomp := subTree_component (src := src) (tgt := tgt) hinj w.2
      have hclc := closed_component (closed_fix hgood.cl H) w.1
      obtain ⟨u', hu'c, hu'fix⟩ := hcomp.exists_fixed hclc Pt (fun g e => rfl) (fun g e => rfl)
        (fun g v hv => ⟨smul_mem_FixV hF (hPtN g g.2) hv.1,
          conn_trans (hwfix g g.2) (conn_smul (g := (g : G)) (hNE ⟨g, hPtN g g.2⟩) hv.2)⟩)
        (fun g e he => ⟨hNE ⟨g, hPtN g g.2⟩ e he.1,
          conn_trans (hwfix g g.2) (conn_smul (g := (g : G)) (hNE ⟨g, hPtN g g.2⟩) he.2)⟩)
      have hu'P : u' ∈ FixV F Pt := ⟨hu'c.1.1, fun k hk => hu'fix ⟨k, hk⟩⟩
      obtain ⟨c, hc, hbd⟩ := htr.conn (single u' 1 - single u 1)
        (sub_mem (single_mem_supported ℤ 1 hu'P) (single_mem_supported ℤ 1 hu)) (by simp)
      have huu' : conn src tgt Ey u u' := conn_mono (FixE_anti hHPt) (conn_of_bd hc hbd)
      exact Quotient.sound (conn_trans hu'c.2 (conn_symm huu'))
  obtain ⟨x0, hfix, hfree⟩ := exists_root_of_ker K hK hX
  set b := x0.out with hbdef
  have hb : Quotient.mk s b = x0 := Quotient.out_eq x0
  refine ⟨b.1, b.2, fun n hn => ?_, fun v hv hbv n hn hvn => ?_⟩
  · have := hfix ⟨n, hn⟩
    rw [← hb, hmk] at this
    exact conn_symm (Quotient.exact this)
  · have hne : Quotient.mk s ⟨v, hv⟩ ≠ x0 := fun h => by
      rw [← hb] at h
      exact hbv (conn_symm (Quotient.exact h))
    have := hfree _ hne ⟨n, hn⟩ (by rw [hmk]; exact Quotient.sound (conn_symm hvn))
    exact Subgroup.mem_subgroupOf.mp this

end Step

/-! ### Step C: adding one orbit of edges per free orbit of components (`H ∈ F₀`) -/

section Step

variable [Finite G] {F F₀ : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hF₀ : F₀ ⊆ F)
  (hF₀max : ∀ M, IsMaxIn F M → M ∈ F₀)
  (hF₀conj : ∀ H ∈ F₀, ∀ g : G, H.map (MulAut.conj g).toMonoidHom ∈ F₀)
  {S₀ : Set (Subgroup G)} (hS : Shape F S₀)
  {Es₀ : Set (Ed G)} (hgood : Good F F₀ S₀ Es₀) {H : Subgroup G} (hHF0 : H ∈ F₀)
  (hHS : ∀ g : G, g • H ∉ S₀) (hup : ∀ K ∈ F, H < K → K ∈ S₀)
  (hdim : ¬ IsMaxIn F H → NerveHomDimLE (famAbove F₀ H) 0)

include hF hF₀ hF₀max hF₀conj hS hgood hHF0 hHS hup hdim in
/-- **One step of the construction at `H ∈ F₀`.** -/
theorem step : ∃ Es, Good F F₀ (S₀ ∪ {K | ∃ g : G, K = g • H}) Es := by
  classical
  have hHF : H ∈ F := hF₀ hHF0
  obtain ⟨b, hbH, hroot, hfree⟩ := exists_root hF hF₀ hF₀max hS hgood hHF hHS hup hdim
  have hinj := forest_inj hF hF₀ hF₀max hS hgood hHF hHS hup hdim
  set Ey := FixE Es₀ H with hEy
  set N := Subgroup.normalizer (H : Set G) with hN
  have hNE : ∀ n ∈ N, ∀ e ∈ Ey, n • e ∈ Ey := fun n hn e he => smul_mem_FixE hgood.inv hn he
  let YV := {v // v ∈ FixV F H}
  let R : Setoid YV := ⟨fun a w => ∃ n ∈ N, conn src tgt Ey (n • a.1) w.1,
    ⟨fun a => ⟨1, one_mem _, by rw [one_smul]; exact conn_refl _ _⟩,
     fun {a w} ⟨n, hn, h⟩ => ⟨n⁻¹, inv_mem hn, by
        have := conn_smul (g := n⁻¹) (hNE _ (inv_mem hn)) h
        rw [smul_smul, inv_mul_cancel, one_smul] at this
        exact conn_symm this⟩,
     fun {a w u} ⟨n, hn, h⟩ ⟨m, hm, h'⟩ => ⟨m * n, mul_mem hm hn, by
        have := conn_smul (g := m) (hNE _ hm) h
        rw [smul_smul] at this
        exact conn_trans this h'⟩⟩⟩
  let x : Quotient R → Ed G := fun X => (H, X.out.1, b)
  let Fn : Set (Ed G) :=
    {e | ∃ g : G, ∃ X : Quotient R, ¬ conn src tgt Ey b X.out.1 ∧ e = g • x X}
  have hstabx : ∀ X : Quotient R, ¬ conn src tgt Ey b X.out.1 → stabilizer G (x X) = H := by
    intro X hX
    ext g
    rw [mem_stabilizer_iff]
    constructor
    · intro hg
      have h1 : g • H = H := congrArg Prod.fst hg
      have h2 : g • X.out.1 = X.out.1 := congrArg (fun e : Ed G => e.2.1) hg
      have hgN : g ∈ N := mem_normalizer_of_smul_eq h1
      exact hfree _ X.out.2 hX g hgN (by rw [h2]; exact conn_refl _ _)
    · intro hg
      have hgN : g ∈ N := Subgroup.le_normalizer hg
      exact Prod.ext (smul_eq_self_of_mem hgN) (Prod.ext (X.out.2.2 g hg) (hbH.2 g hg))
  have hFstab : ∀ f ∈ Fn, ∃ g : G, stabilizer G f = g • H := by
    rintro f ⟨g, X, hX, rfl⟩
    exact ⟨g, by rw [stabilizer_smul_eq_stabilizer_map_conj, hstabx X hX]; rfl⟩
  have hFinv : ∀ g : G, ∀ f ∈ Fn, g • f ∈ Fn := by
    rintro g' f ⟨g, X, hX, rfl⟩
    exact ⟨g' * g, X, hX, by rw [mul_smul]⟩
  have hFS : ∀ K ∈ S₀, FixE Fn K = ∅ := by
    intro K hK
    refine eq_empty_of_forall_notMem fun f hf => ?_
    obtain ⟨g, hg⟩ := hFstab f hf.1
    have hle : K ≤ g • H := hg ▸ le_stabilizer_iff.mpr hf.2
    exact hHS g (hS.up K hK _ (smul_mem_fam hF hHF g) hle)
  have hFixU : ∀ K, FixE (Es₀ ∪ Fn) K = FixE Es₀ K ∪ FixE Fn K := fun K => by
    ext e; simp only [FixE, mem_union, mem_ofPred_eq]; tauto
  have htreeH : SubTree src tgt (FixV F H) (FixE (Es₀ ∪ Fn) H) := by
    rw [hFixU]
    have hFH : ∀ f ∈ FixE Fn H, ∃ g ∈ N, ∃ X : Quotient R,
        ¬ conn src tgt Ey b X.out.1 ∧ f = g • x X := by
      rintro f ⟨⟨g, X, hX, rfl⟩, hfix⟩
      have hle : H ≤ g • H := by
        have h1 : stabilizer G (g • x X) = g • H := by
          rw [stabilizer_smul_eq_stabilizer_map_conj, hstabx X hX]; rfl
        rw [← h1]; exact le_stabilizer_iff.mpr hfix
      exact ⟨g, mem_normalizer_of_smul_eq (smul_eq_of_le hle), X, hX, rfl⟩
    have hnot : ∀ g ∈ N, ∀ a, ¬ conn src tgt Ey b a → ¬ conn src tgt Ey b (g • a) := by
      intro g hg a ha h
      apply ha
      have := conn_smul (g := g⁻¹) (hNE _ (inv_mem hg)) h
      rw [smul_smul, inv_mul_cancel, one_smul] at this
      exact conn_trans (hroot _ (inv_mem hg)) this
    refine subTree_of_join hbH hinj ?_ ?_ ?_ ?_
    · intro f hf
      obtain ⟨g, hg, X, hX, rfl⟩ := hFH f hf
      exact ⟨smul_mem_FixV hF hg X.out.2, hnot g hg _ hX⟩
    · intro f hf
      obtain ⟨g, hg, X, hX, rfl⟩ := hFH f hf
      exact ⟨smul_mem_FixV hF hg hbH, hroot g hg⟩
    · intro f hf f' hf' hc
      obtain ⟨g, hg, X, hX, rfl⟩ := hFH f hf
      obtain ⟨g', hg', X', hX', rfl⟩ := hFH f' hf'
      change conn src tgt Ey (g • X.out.1) (g' • X'.out.1) at hc
      have hXX : X = X' := by
        rw [← Quotient.out_eq X, ← Quotient.out_eq X']
        refine Quotient.sound ⟨g'⁻¹ * g, mul_mem (inv_mem hg') hg, ?_⟩
        have := conn_smul (g := g'⁻¹) (hNE _ (inv_mem hg')) hc
        rwa [smul_smul, smul_smul, inv_mul_cancel, one_smul] at this
      subst hXX
      have hc' := conn_smul (g := g⁻¹) (hNE _ (inv_mem hg)) hc
      rw [smul_smul, smul_smul, inv_mul_cancel, one_smul] at hc'
      have hmem : g⁻¹ * g' ∈ H := hfree _ X.out.2 hX _ (mul_mem (inv_mem hg) hg') hc'
      have hfix : (g⁻¹ * g') • x X = x X := by
        rw [← mem_stabilizer_iff, hstabx X hX]; exact hmem
      conv_lhs => rw [← hfix]
      rw [smul_smul, mul_inv_cancel_left]
    · intro v hv hbv
      set X : Quotient R := Quotient.mk R ⟨v, hv⟩
      obtain ⟨n, hn, hnv⟩ : R X.out ⟨v, hv⟩ := Quotient.exact (Quotient.out_eq X)
      have hX : ¬ conn src tgt Ey b X.out.1 := fun h => hbv (by
        have := conn_smul (g := n) (hNE _ hn) h
        exact conn_trans (hroot n hn) (conn_trans this hnv))
      refine ⟨n • x X, ⟨⟨n, X, hX, rfl⟩, fun k hk => ?_⟩, hnv⟩
      rw [← mem_stabilizer_iff, stabilizer_smul_eq_stabilizer_map_conj, hstabx X hX]
      change k ∈ n • H
      rw [smul_eq_self_of_mem hn]; exact hk
  have hinvU : ∀ g : G, ∀ e ∈ Es₀ ∪ Fn, g • e ∈ Es₀ ∪ Fn := by
    rintro g e (he | he)
    · exact Or.inl (hgood.inv g e he)
    · exact Or.inr (hFinv g e he)
  refine ⟨Es₀ ∪ Fn, ⟨hinvU, ?_, ?_, ?_, ?_⟩⟩
  · rintro e (he | ⟨g, X, hX, rfl⟩)
    · exact hgood.cl e he
    · exact ⟨isMaxIn_smul hF X.out.2.1 g, isMaxIn_smul hF hbH.1 g⟩
  · rintro e (he | he)
    · exact Or.inl (hgood.stab e he)
    · obtain ⟨g, hg⟩ := hFstab e he
      exact Or.inr ⟨g, hg⟩
  · rintro e (he | he)
    · exact hgood.stab₀ e he
    · obtain ⟨g, hg⟩ := hFstab e he
      rw [hg]; exact hF₀conj H hHF0 g
  · rintro K (hK | ⟨g, rfl⟩)
    · rw [hFixU, hFS K hK, union_empty]
      exact hgood.tree K hK
    · rw [FixV_smul hF, FixE_smul hinvU]
      exact htreeH.preimage _ _ (fun e => rfl) (fun e => rfl)

end Step

/-! ### Step D: `H ∈ F ∖ F₀`, no new edges -/

section StepOut

variable {F F₀ : Set (Subgroup G)} (hF : IsSeparatingFamily F)
  (hF₀max : ∀ M, IsMaxIn F M → M ∈ F₀) {S₀ : Set (Subgroup G)} (hS : Shape F S₀)
  {Es₀ : Set (Ed G)} (hgood : Good F F₀ S₀ Es₀) {H : Subgroup G}
  (hH0 : H ∉ F₀) (hup : ∀ K ∈ F, H < K → K ∈ S₀)
  (hac : ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m)

include hF hF₀max hS hgood hH0 hup hac in
/-- **`T^H` is a tree for `H ∈ F ∖ F₀`**: the nerve lemma for the covering by the trees `T^K`,
`K ∈ F_{>H}`, whose nerve `Δ(F_{>H})` is acyclic. -/
theorem tree_of_notMem : SubTree src tgt (FixV F H) (FixE Es₀ H) := by
  let ι := ↥(famAbove F H)
  have : Nonempty ι := let ⟨K, hK⟩ := nonempty_of_exactAt_zero (hac 0); ⟨⟨K, hK⟩⟩
  have hΔ : ∀ m, ExactAt (C := fun n => Nerve.oS ι n →₀ ℤ) (Nerve.od ι) (fun _ => ⊤) m :=
    fun m => by
      refine exactAt_of_embed (OrderEmbedding.subtype (· ∈ famAbove F H)) m ?_
      have hr : range (OrderEmbedding.subtype (· ∈ famAbove F H)) = famAbove F H :=
        Subtype.range_coe
      rw [hr]
      exact hac m
  have hV : (⋃ α : ι, FixV F α.1) = FixV F H := by
    refine Subset.antisymm (iUnion_subset fun α => FixV_anti α.2.2.le) fun v hv => ?_
    have hv' := (mem_FixV_iff hF).mp hv
    have hHv : H < v := lt_of_le_of_ne hv'.2 fun h => hH0 (h ▸ hF₀max v hv'.1)
    exact mem_iUnion.mpr ⟨⟨v, hv'.1.1, hHv⟩, (mem_FixV_iff hF).mpr ⟨hv'.1, le_rfl⟩⟩
  have hE : (⋃ α : ι, FixE Es₀ α.1) = FixE Es₀ H := by
    refine Subset.antisymm (iUnion_subset fun α => FixE_anti α.2.2.le) fun e he => ?_
    have hHe : H < stabilizer G e := lt_of_le_of_ne (le_stabilizer_iff.mpr he.2)
      fun h => hH0 (h ▸ hgood.stab₀ e he.1)
    exact mem_iUnion.mpr ⟨⟨stabilizer G e, hS.sub (hgood.stab e he.1), hHe⟩,
      ⟨he.1, le_stabilizer_iff.mp le_rfl⟩⟩
  have h := fun m => exactAt_union_of_nerve (ι := ι) (fun K => FixV F K.1)
    (fun K => FixE Es₀ K.1) (fun h => FixV_anti h) (fun h => FixE_anti h)
    (fun K => closed_fix hgood.cl K.1)
    (fun K v hv => ⟨⟨v, hv.1.1, lt_of_lt_of_le K.2.2 ((mem_FixV_iff hF).mp hv).2⟩,
      (mem_FixV_iff hF).mpr ⟨hv.1, le_rfl⟩, fun β hβ => ((mem_FixV_iff hF).mp hβ).2⟩)
    (fun K e he => ⟨⟨stabilizer G e, hS.sub (hgood.stab e he.1),
        lt_of_lt_of_le K.2.2 (le_stabilizer_iff.mpr he.2)⟩,
      ⟨he.1, le_stabilizer_iff.mp le_rfl⟩, fun β hβ => le_stabilizer_iff.mpr hβ.2⟩)
    (fun K => hgood.tree K.1 (hup K.1 K.2.1 K.2.2)) m (hΔ m)
  rw [hV, hE] at h
  exact subTree_of_exactAt h

end StepOut

/-! ### Induction over conjugacy classes -/

section Induction

variable [Finite G] {F F₀ : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hF₀ : F₀ ⊆ F)
  (hF₀max : ∀ M, IsMaxIn F M → M ∈ F₀)
  (hF₀conj : ∀ H ∈ F₀, ∀ g : G, H.map (MulAut.conj g).toMonoidHom ∈ F₀)
  (hac : ∀ H ∈ F, H ∉ F₀ →
    ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m)
  (hdim : ∀ H ∈ F₀, ¬ IsMaxIn F H → NerveHomDimLE (famAbove F₀ H) 0)

include hF hF₀ hF₀max hF₀conj in
/-- **The induction with hypotheses only on a processed region `T`** (used for [OS02, Lemma 3.2],
where the nerve at `1` is not `0`-dimensional): every `Shape` inside `T` carries a good edge
set. -/
theorem exists_good_on {T : Set (Subgroup G)}
    (hacT : ∀ H ∈ T, H ∉ F₀ →
      ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m)
    (hdimT : ∀ H ∈ F₀, H ∈ T → ¬ IsMaxIn F H → NerveHomDimLE (famAbove F₀ H) 0) :
    ∀ n (S : Set (Subgroup G)), S.ncard = n → Shape F S → S ⊆ T → ∃ Es, Good F F₀ S Es := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro S hn hS hST
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, fun _ _ h => h.elim, fun _ h => h.elim, fun _ h => h.elim, fun _ h => h.elim,
      fun _ h => h.elim⟩
  obtain ⟨H, hHS, hmin⟩ := Set.exists_min_image S (fun K => Nat.card K) S.toFinite hne
  let O : Set (Subgroup G) := {K | ∃ g : G, K = g • H}
  have hOS : O ⊆ S := by rintro _ ⟨g, rfl⟩; exact hS.conj H hHS g
  have hnotO : ∀ (g : G) K, g • H < K → K ∉ O := by
    rintro g K hlt ⟨g', rfl⟩
    have hc : Nat.card ↥(g' • H) ≤ Nat.card ↥(g • H) := by rw [card_smul, card_smul]
    exact hlt.ne (Subgroup.eq_of_le_of_card_ge hlt.le hc)
  have hS₀ : Shape F (S \ O) :=
    { sub := fun K hK => hS.sub hK.1
      conj := fun K hK g => ⟨hS.conj K hK.1 g, fun ⟨g', hg'⟩ => hK.2 ⟨g⁻¹ * g', by
        rw [mul_smul, ← hg', smul_smul, inv_mul_cancel, one_smul]⟩⟩
      up := fun K hK L hLF hKL => ⟨hS.up K hK.1 L hLF hKL, fun ⟨g, hg⟩ => hK.2 ⟨g, by
        have hc : Nat.card L ≤ Nat.card K := by
          rw [hg, card_smul]; exact hmin K hK.1
        rw [← hg]
        exact Subgroup.eq_of_le_of_card_ge hKL hc⟩⟩ }
  have hlt : (S \ O).ncard < n := by
    rw [← hn]
    exact Set.ncard_lt_ncard (Set.sdiff_ssubset_left_iff.mpr ⟨H, hHS, ⟨1, (one_smul G H).symm⟩⟩)
      S.toFinite
  obtain ⟨Es₀, hgood⟩ := ih _ hlt (S \ O) rfl hS₀ fun K hK => hST hK.1
  have hHF : H ∈ F := hS.sub hHS
  have hupg : ∀ g : G, ∀ K ∈ F, g • H < K → K ∈ S \ O := fun g K hKF hlt =>
    ⟨hS.up _ (hS.conj H hHS g) K hKF hlt.le, hnotO g K hlt⟩
  have hHS' : ∀ g : G, g • H ∉ S \ O := fun g h => h.2 ⟨g, rfl⟩
  by_cases hH0 : H ∈ F₀
  · obtain ⟨Es, hEs⟩ := step hF hF₀ hF₀max hF₀conj hS₀ hgood hH0 hHS'
      (fun K hKF hlt => hupg 1 K hKF (by rwa [one_smul])) (hdimT H hH0 (hST hHS))
    rw [Set.sdiff_union_of_subset hOS] at hEs
    exact ⟨Es, hEs⟩
  · refine ⟨Es₀, hgood.inv, hgood.cl, fun e he => (hgood.stab e he).1, hgood.stab₀,
      fun K hK => ?_⟩
    by_cases hKO : K ∈ O
    · obtain ⟨g, rfl⟩ := hKO
      have hgH0 : g • H ∉ F₀ := fun h => hH0 (by
        have := hF₀conj _ h g⁻¹
        change g⁻¹ • g • H ∈ F₀ at this
        rwa [smul_smul, inv_mul_cancel, one_smul] at this)
      exact tree_of_notMem hF hF₀max hS₀ hgood hgH0 (hupg g)
        (hacT _ (hST (hOS ⟨g, rfl⟩)) hgH0)
    · exact hgood.tree K ⟨hK, hKO⟩

include hF hF₀ hF₀max hF₀conj hac hdim in
theorem exists_good :
    ∀ n (S : Set (Subgroup G)), S.ncard = n → Shape F S → ∃ Es, Good F F₀ S Es :=
  fun n S hn hS => exists_good_on hF hF₀ hF₀max hF₀conj (T := F) (fun H hH => hac H hH)
    (fun H hH0 _ => hdim H hH0) n S hn hS hS.sub

include hF hF₀ hF₀max hF₀conj hac hdim in
/-- **[OS02, Prop. 1.8] for `d ≤ 1`, separating families.** There is a finite `G`-graph whose
vertices are the maximal members of `F`, whose edges have isotropy in `F₀`, and whose fixed
subgraph `T^K` is a tree for every `K ∈ F`. -/
theorem osProp18D1 : ∃ Es : Set (Ed G), Good F F₀ F Es ∧ Es.Finite := by
  have hS : Shape F F := ⟨subset_rfl, fun K hK g => smul_mem_fam hF hK g, fun _ _ L hL _ => hL⟩
  obtain ⟨Es, hEs⟩ := exists_good hF hF₀ hF₀max hF₀conj hac hdim _ F rfl hS
  exact ⟨Es, hEs, Set.toFinite Es⟩

end Induction

/-! ### The combinatorial `G`-2-complex -/

section Comb

variable {F F₀ S : Set (Subgroup G)} (hF : IsSeparatingFamily F) {Es : Set (Ed G)}
  (hgood : Good F F₀ S Es)

/-- The `G`-graph of a `Good` edge set, as a combinatorial `G`-2-complex without 2-cells. -/
noncomputable def toComb : Comb.CombComplex G where
  V := {v // v ∈ Vs F}
  E := {e // e ∈ Es}
  F := PEmpty
  actV := subAction (· ∈ Vs F) (fun g _ hv => isMaxIn_smul hF hv g)
  actE := subAction (· ∈ Es) (fun g e he => hgood.inv g e he)
  actF := Comb.CombComplex.trivAct PEmpty
  src e := ⟨src e.1, (hgood.cl e.1 e.2).1⟩
  tgt e := ⟨tgt e.1, (hgood.cl e.1 e.2).2⟩
  smul_src _ _ := rfl
  smul_tgt _ _ := rfl
  base σ := σ.elim
  walk σ := σ.elim
  isWalk σ := σ.elim
  closed σ := σ.elim
  smul_base _ σ := σ.elim
  smul_walk _ σ := σ.elim

/-- The comparison map to the shifted cells of the graph `(Vs F, Ed G)`. -/
def toGS : ∀ n, (toComb hF hgood).S n → gS (Subgroup G) (Ed G) n
  | 0 => fun x => x
  | 1 => fun x => x
  | 2 => Subtype.val
  | 3 => Subtype.val
  | 4 => fun x => x.elim
  | _ + 5 => fun x => x

lemma toGS_injective : ∀ n, Function.Injective (toGS hF hgood n)
  | 0 => fun _ _ h => h
  | 1 => fun _ _ h => h
  | 2 => Subtype.val_injective
  | 3 => Subtype.val_injective
  | 4 => fun x => x.elim
  | _ + 5 => fun _ _ h => h

lemma toGS_comm : ∀ n x, gd src tgt n (mapDomain (toGS hF hgood (n + 1)) x) =
    mapDomain (toGS hF hgood n) ((toComb hF hgood).d n x)
  | 0, x => by
    change (0 : _ →ₗ[ℤ] _) _ = mapDomain _ ((0 : _ →ₗ[ℤ] _) x)
    simp
  | 1, x => by
    refine (gd_one_apply _ _ _).trans ?_
    change _ = mapDomain (fun y => y) _
    rw [mapDomain_id]
    refine Eq.trans ?_ (Comb.CombComplex.d_one_apply (toComb hF hgood) x).symm
    exact congrArg _ (aug_mapDomain' (V := {v // v ∈ Vs F}) Subtype.val x)
  | 2, x => by
    exact bd_mapDomain (src := (toComb hF hgood).src) (tgt := (toComb hF hgood).tgt)
      (fV := Subtype.val) (fE := Subtype.val) (fun _ => rfl) (fun _ => rfl) x
  | 3, x => by
    have hx : x = 0 := by ext σ; exact (σ : PEmpty).elim
    subst hx
    simp
  | _ + 4, x => by
    change (0 : _ →ₗ[ℤ] _) _ = mapDomain _ ((0 : _ →ₗ[ℤ] _) x)
    simp

lemma image_toGS_fixOf (H : Subgroup G) : ∀ n,
    toGS hF hgood n '' (toComb hF hgood).perm.FixOf (H : Set G) n = gC (FixV F H) (FixE Es H) n
  | 0 => by ext x; exact x.elim
  | 1 => by
    ext x
    exact ⟨fun _ => trivial, fun _ => ⟨x, fun _ _ => rfl, rfl⟩⟩
  | 2 => by
    ext v
    constructor
    · rintro ⟨w, hw, rfl⟩
      exact ⟨w.2, fun k hk => congrArg Subtype.val (hw k hk)⟩
    · rintro ⟨hv, hfix⟩
      exact ⟨⟨v, hv⟩, fun k hk => Subtype.ext (hfix k hk), rfl⟩
  | 3 => by
    ext e
    constructor
    · rintro ⟨w, hw, rfl⟩
      exact ⟨w.2, fun k hk => congrArg Subtype.val (hw k hk)⟩
    · rintro ⟨he, hfix⟩
      exact ⟨⟨e, he⟩, fun k hk => Subtype.ext (hfix k hk), rfl⟩
  | 4 => by ext x; exact x.elim
  | _ + 5 => by ext x; exact x.elim

/-- `K^H` is exact whenever `T^H` is a subtree. -/
theorem toComb_fixExact {H : Subgroup G} (ht : SubTree src tgt (FixV F H) (FixE Es H)) :
    (toComb hF hgood).perm.FixExact (H : Set G) := fun m => by
  have h := Comb.exactAt_iff_of_injective (dA := (toComb hF hgood).d) (dB := gd src tgt)
    (toGS hF hgood) (toGS_injective hF hgood) (toGS_comm hF hgood)
    (fun n => (toComb hF hgood).perm.FixOf (H : Set G) n) m
  simp only [image_toGS_fixOf] at h
  exact h.mpr (ht.exactAt m)

theorem toComb_isAug : (toComb hF hgood).perm.IsAug where
  empty0 := inferInstanceAs (IsEmpty PEmpty)
  point := ⟨PUnit.unit, fun _ => rfl⟩
  aug v u := by
    change (toComb hF hgood).d 1 (single v 1) = _
    rw [Comb.CombComplex.d_one_apply, aug_single]

include hF in
lemma stabilizer_vertex {M : Subgroup G} (hM : IsMaxIn F M) : stabilizer G M = M := by
  ext g
  rw [mem_stabilizer_iff]
  exact smul_eq_iff_mem hF hM

lemma stabilizer_toComb_V (v : (toComb hF hgood).V) : stabilizer G v = v.1 := by
  rw [← stabilizer_vertex hF v.2]
  ext g
  rw [mem_stabilizer_iff, mem_stabilizer_iff]
  exact ⟨fun h => congrArg Subtype.val h, fun h => Subtype.ext h⟩

lemma stabilizer_toComb_E (e : (toComb hF hgood).E) : stabilizer G e = stabilizer G e.1 := by
  ext g
  rw [mem_stabilizer_iff, mem_stabilizer_iff]
  exact ⟨fun h => congrArg Subtype.val h, fun h => Subtype.ext h⟩

theorem toComb_isFCx (hF₀max : ∀ M, IsMaxIn F M → M ∈ F₀) :
    (toComb hF hgood).perm.IsFCx F₀
  | 0, v => by
    have h : stabilizer G (v : (toComb hF hgood).V) ∈ F₀ := by
      rw [stabilizer_toComb_V]; exact hF₀max _ v.2
    exact h
  | 1, e => by
    have h : stabilizer G (e : (toComb hF hgood).E) ∈ F₀ := by
      rw [stabilizer_toComb_E]; exact hgood.stab₀ e.1 e.2
    exact h
  | 2, σ => (σ : PEmpty).elim
  | _ + 3, σ => (σ : PEmpty).elim

include hF hgood in
/-- Edge stabilizers are not maximal: `T^M = {M}` for maximal `M`, which carries no edge. -/
lemma not_isMaxIn_stabilizer {e : Ed G} (he : e ∈ Es) :
    ¬ IsMaxIn F (stabilizer G e) := by
  intro hM
  have ht := hgood.tree _ (hgood.stab e he)
  have heM : e ∈ FixE Es (stabilizer G e) := ⟨he, le_stabilizer_iff.mp le_rfl⟩
  have hv : ∀ v ∈ FixV F (stabilizer G e), v = stabilizer G e := fun v hv =>
    hM.2 v hv.1.1 ((mem_FixV_iff hF).mp hv).2
  have h0 := ht.inj (single e 1) (single_mem_supported ℤ 1 heM) (by
    rw [bd_single, hv _ (closed_fix hgood.cl _ e heM).1, hv _ (closed_fix hgood.cl _ e heM).2,
      sub_self, smul_zero])
  exact one_ne_zero (single_eq_zero.mp h0)

end Comb

section CombMain

variable [Finite G] {F F₀ : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hF₀ : F₀ ⊆ F)
  (hF₀max : ∀ M, IsMaxIn F M → M ∈ F₀)
  (hF₀conj : ∀ H ∈ F₀, ∀ g : G, H.map (MulAut.conj g).toMonoidHom ∈ F₀)
  (hac : ∀ H ∈ F, H ∉ F₀ →
    ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m)
  (hdim : ∀ H ∈ F₀, ¬ IsMaxIn F H → NerveHomDimLE (famAbove F₀ H) 0)

include hF hF₀ hF₀max hF₀conj hac hdim in
/-- **[OS02, Prop. 1.8] for `d ≤ 1`, combinatorial form.** A finite combinatorial `G`-2-complex
without 2-cells (a `G`-graph) whose chains are an H-universal `(G, F₀)`-complex, with `K^H` exact
for every `H ∈ F`, vertex stabilizers maximal in `F` and edge stabilizers non-maximal members of
`F₀`. -/
theorem osProp18D1Comb : ∃ K : Comb.CombComplex G, Finite K.V ∧ Finite K.E ∧ IsEmpty K.F ∧
    K.perm.IsAug ∧ K.perm.HUniv F₀ ∧ (∀ H ∈ F, K.perm.FixExact (H : Set G)) ∧
    (∀ v : K.V, IsMaxIn F (stabilizer G v)) ∧
    (∀ e : K.E, stabilizer G e ∈ F₀ ∧ ¬ IsMaxIn F (stabilizer G e)) := by
  obtain ⟨Es, hgood, -⟩ := osProp18D1 hF hF₀ hF₀max hF₀conj hac hdim
  refine ⟨toComb hF hgood, Subtype.finite, Subtype.finite, inferInstanceAs (IsEmpty PEmpty),
    toComb_isAug hF hgood, ⟨toComb_isFCx hF hgood hF₀max,
      fun H hH => toComb_fixExact hF hgood (hgood.tree H (hF₀ hH))⟩,
    fun H hH => toComb_fixExact hF hgood (hgood.tree H hH), fun v => ?_, fun e => ?_⟩
  · rw [stabilizer_toComb_V]; exact v.2
  · rw [stabilizer_toComb_E]
    exact ⟨hgood.stab₀ e.1 e.2, not_isMaxIn_stabilizer hF hgood e.2⟩

end CombMain

end CDCompact.OSChain.P18
