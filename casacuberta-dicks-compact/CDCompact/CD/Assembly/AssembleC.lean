/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Statement.GroupListC
import CDCompact.CD.Assembly.AssembleCCore
import CDCompact.FiniteSimpleGroups.SL2.Data.Main
import CDCompact.Shared.GroupTheory.Subgroup.Basic
import CDCompact.Shared.GroupTheory.Subgroup.MulEquiv


/-!
# Assembly of Theorem C: `PSL₂(q)`, `q ≡ 13, 5 mod 24` ([PSC25])

`Ĝ = SL₂(q) = SL(2, GaloisField p k)` acts on `X = oneSkel R.reorient` (from `xos_odd_13/5` and
`figureChoices_odd_13/5`) through `π = E.π` (`E : SL2Data Ĝ D` from `sl2DataExt`); the
representation is `SuitableRepC.exists_sl2RepFacts` (degree `(q − 1)/2`, `ρ(z) = −1`); the core is
`AssembleCCore.combRepThm_of_comap`, hypothesis (D) is `cd2_prop71` (`q ≡ 13`, tree `tree13`) or
`cd2_prop72` (`q ≡ 5`, tree `tree5`, with `card_sup_le_twelve` and `SL2Data.Cp_cyclic`).

* `exists_isOSGraph_combRepThm_C_13`, `exists_isOSGraph_combRepThm_C_5`;
* `exists_isOSGraph_combRepThm_C`: every `IsThmCGroup` (group data from `psl2OddDataExt`).

## Source

[PSC25, §5] (proof of Theorem C) for `q ≡ 13, 5 mod 24`.
-/

open Subgroup (conjugateBy mem_conjugateBy)
open scoped Manifold ContDiff Matrix Matrix.Norms.Operator CDCompact.ULInst
  CDCompact.Criterion.ULShortcut MatrixGroups
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  LieGroup.minSmoothness_of_isRCLikeNormedField

open MulAction IsGGraph CDCompact.Comb CDCompact.Comb.CombComplex CDCompact.OSExamples
  CDCompact.OSChain

namespace CDCompact.AssembleC

noncomputable section

set_option synthInstance.maxHeartbeats 400000

variable {G : Type} [Group G]

/-! ### Common preparation -/

theorem finite_SL2 (p k : ℕ) [Fact p.Prime] : Finite (SL(2, GaloisField p k)) :=
  Finite.of_injective
    (fun A : SL(2, GaloisField p k) =>
      fun i j : Fin 2 => (A : Matrix (Fin 2) (Fin 2) (GaloisField p k)) i j)
    (fun A B h => Matrix.SpecialLinearGroup.ext A B fun i j => by
      have := congrFun (congrFun h i) j
      exact this)

section Prep

variable {Ĝ : Type} [Group Ĝ] {p q : ℕ} {D : PSL2OddData G p q} (E : SL2Data Ĝ D)

theorem hsc_of {m : ℕ} (ρ : Ĝ →* U m) (hz : (ρ E.z : Matrix (Fin m) (Fin m) ℂ) = -1) :
    ∀ g ∈ E.π.ker, ∃ z : ℂ, (ρ g : Matrix (Fin m) (Fin m) ℂ) = z • 1 := by
  intro g hg
  rw [E.ker_eq] at hg
  rcases Subgroup.eq_one_or_eq_of_mem_zpowers_of_orderOf_eq_two E.order_z hg with rfl | rfl
  · exact ⟨1, by rw [one_smul, map_one]; rfl⟩
  · exact ⟨-1, by rw [hz, neg_smul, one_smul]⟩

/-- `π(L) ⊆ {1, b c b⁻¹}` for `L = (conjugateBy b ⟨c⟩).comap π`. -/
theorem map_mem_of_cj_zpowers {b : G} {x : Ĝ}
    (hx : x ∈ (conjugateBy b (Subgroup.zpowers D.c)).comap E.π) :
    E.π x = 1 ∨ E.π x = b * D.c * b⁻¹ := by
  rw [Subgroup.mem_comap, mem_conjugateBy] at hx
  have e : E.π x = b * (b⁻¹ * E.π x * b) * b⁻¹ := by group
  rcases Subgroup.eq_one_or_eq_of_mem_zpowers_of_orderOf_eq_two D.order_c hx with h | h
  · left; rw [e, h]; group
  · right; rw [e, h]

end Prep

/-! ### Vertex-group covering and root irreducibility through `π` -/

theorem hconj_of [Finite G] {Ĝ : Type} [Group Ĝ] {p q : ℕ} {D : PSL2OddData G p q}
    (E : SL2Data Ĝ D) {X : CombComplex G} (c : Choices.{0, 0, 1, 0, 0} G X.GV)
    (iv : Fin 4 ≃ c.V) (hGv : ∀ i, ∃ a : G, c.Gv (iv i) = conjugateBy a (oddMax D.B D.Dm D.Dp D.Tet i)) :
    ∀ g : Ĝ, ∃ (v : c.V) (a : Ĝ), a * g * a⁻¹ ∈ (c.Gv v).comap E.π := by
  intro g
  obtain ⟨i, a, h⟩ := D.core.exists_conj_mem (E.π g)
  obtain ⟨b, hb⟩ := hGv i
  obtain ⟨x, hx⟩ := E.surj (b * a)
  refine ⟨iv i, x, ?_⟩
  rw [Subgroup.mem_comap, hb, map_mul, map_mul, map_inv, hx]
  refine Subgroup.mem_map.mpr ⟨a * E.π g * a⁻¹, h, ?_⟩
  simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
  group

/-! ### `q ≡ 13 mod 24` -/

set_option maxHeartbeats 1600000 in
/-- **[PSC25, Thm. C], combinatorial side, `PSL₂(q)`, `q ≡ 13 mod 24`.** -/
theorem exists_isOSGraph_combRepThm_C_13 [Finite G] {p k : ℕ} (h24 : p ^ k % 24 = 13)
    (hG : IsPSL2 G p k) (D : PSL2OddData G p (p ^ k)) :
    ∃ (X : CombComplex G) (_ : Finite X.V) (_ : Finite X.E), X.IsOSGraph ∧ CombRepThm G X := by
  classical
  obtain ⟨hp, -⟩ := id hG
  haveI : Fact p.Prime := ⟨hp⟩
  haveI := finite_SL2 p k
  letI : Fintype (SL(2, GaloisField p k)) := Fintype.ofFinite _
  have hĜ : IsSL2 (SL(2, GaloisField p k)) p k := ⟨hp, ⟨MulEquiv.refl _⟩⟩
  have hq : 11 ≤ p ^ k := by omega
  obtain ⟨E⟩ := sl2DataExt (SL(2, GaloisField p k)) G p k (by omega) (by omega) hĜ hG D
  obtain ⟨ρ, hρ⟩ := SuitableRepC.exists_sl2RepFacts (by omega) (by omega) hĜ E
  obtain ⟨K, hK, eT, eW, eY, ec, hE, hFig⟩ := xos_odd_13 D hq h24
  obtain ⟨vB, hvB, -⟩ := hK.stabParam.existsUnique D.B (D.core.maxSolv 0)
  obtain ⟨vm, hvm, -⟩ := hK.stabParam.existsUnique D.Dm (D.core.maxSolv 1)
  obtain ⟨vp, hvp, -⟩ := hK.stabParam.existsUnique D.Dp (D.core.maxSolv 2)
  obtain ⟨vt, hvt, -⟩ := hK.stabParam.existsUnique D.Tet (D.core.maxSolv 3)
  obtain ⟨R, hR, c₀, iv, ie, hroot, -, hGroot, hGv, hst, hpar, -, hGe⟩ :=
    figureChoices_odd_13 D hK hE hvB hvm hvp hvt (hFig vB vm vp vt hvB hvm hvp hvt)
  haveI := hR.finV
  haveI := hR.finE
  have hX : IsOSGraph (oneSkel R.reorient) := hR.isOSGraph
  refine ⟨oneSkel R.reorient, hR.finV, hR.finE, hX, ?_⟩
  let c₁ : Choices.{0, 0, 1, 0, 0} G (oneSkel R.reorient).GV := c₀
  have hrootB : c₁.Gv c₁.root = D.B := by
    show c₀.Gv c₀.root = D.B
    rw [hroot]; exact hGroot
  have htop : Criterion.charNorm ρ ⊤ = 1 := AssembleCore.charNorm_top_of_real ρ hρ.norm_top
  have hroot' : Criterion.charNorm ρ ((c₁.Gv c₁.root).comap E.π) = 1 := by
    rw [hrootB]; exact AssembleCore.charNorm_eq_one_of_real ρ _ hρ.norm_B
  refine AssembleCCore.combRepThm_of_comap E.π E.surj (oneSkel R.reorient) hX c₁ ρ
    (hsc_of E ρ hρ.z_neg) (hconj_of E c₁ iv hGv) htop hroot' ?_
  -- hypothesis (D): [PSC25, Prop. 7.1]
  intro D' _ _ κ ι SX hι hSX hroot'' hpar' hsrc' htgt' hGv' hGe' hdim
  have hsrcF : ∀ k, D'.src (ι (ie k)) = κ (iv ((![0, 1, 1, 3] : Fin 4 → Fin 4) k)) := fun k =>
    (hsrc' _).trans (congrArg κ (hst k).1)
  have htgtF : ∀ k, D'.tgt (ι (ie k)) = κ (iv ((![1, 2, 3, 0] : Fin 4 → Fin 4) k)) := fun k =>
    (htgt' _).trans (congrArg κ (hst k).2)
  have hparF : ∀ i, D'.par (κ (iv i)) = (tree13.par i).map (fun k => ι (ie k)) := fun i =>
    (hpar' (iv i)).trans (by rw [show c₁.par (iv i) = _ from hpar i, Option.map_map]; rfl)
  have hmemSX : ∀ e ∈ SX, ∃ k, e = ι (ie k) := by
    intro e he
    obtain ⟨e₀, rfl⟩ := (hSX e).1 he
    obtain ⟨k, rfl⟩ := ie.surjective e₀
    exact ⟨k, rfl⟩
  have h1 : D'.par (κ (iv 2)) = some (ι (ie 1)) := hparF 2
  have hsrc2 : ∀ e ∈ SX, D'.src e ≠ κ (iv 2) := by
    intro e he h
    obtain ⟨k, rfl⟩ := hmemSX e he
    rw [hsrcF] at h
    have key : ∀ k : Fin 4, (![0, 1, 1, 3] : Fin 4 → Fin 4) k ≠ 2 := by decide
    exact key k (iv.injective (κ.injective h))
  have htgt2 : ∀ e ∈ SX, D'.tgt e = κ (iv 2) → e = ι (ie 1) := by
    intro e he h
    obtain ⟨k, rfl⟩ := hmemSX e he
    rw [htgtF] at h
    have key : ∀ k : Fin 4, (![1, 2, 3, 0] : Fin 4 → Fin 4) k = 2 → k = 1 := by decide
    rw [key k (iv.injective (κ.injective h))]
  have hT : ∀ w e, D'.par w = some e → e ∈ SX := by
    intro w e h
    obtain ⟨w', rfl⟩ := κ.surjective w
    rw [hpar'] at h
    obtain ⟨e', -, rfl⟩ := Option.map_eq_some_iff.mp h
    exact (hSX _).2 ⟨e', rfl⟩
  have hηt : ι (ie 3) ∈ SX := (hSX _).2 ⟨ie 3, rfl⟩
  have hη : ∀ w, D'.par w ≠ some (ι (ie 3)) := by
    intro w h
    obtain ⟨w', rfl⟩ := κ.surjective w
    obtain ⟨i, rfl⟩ := iv.surjective w'
    rw [hparF] at h
    obtain ⟨k, hk, hk'⟩ := Option.map_eq_some_iff.mp h
    have hk3 : k = 3 := ie.injective (hι hk')
    subst hk3
    have key : ∀ i : Fin 4, tree13.par i ≠ some 3 := by decide
    exact key i hk
  have hp' : Comb.dimCent (ULI ((p ^ k - 1) / 2)) (toUL ρ) (D'.Gv (κ (iv 2))) = (p ^ k - 1) / 4 := by
    rw [hGv']
    obtain ⟨a, ha⟩ := hGv 2
    have ha' : c₁.Gv (iv 2) = conjugateBy a D.Dp := ha
    obtain ⟨a', ha''⟩ := E.surj a
    rw [ha', Subgroup.comap_conjugateBy E.π ha'', AssembleCCore.dimCent_cj]
    exact hρ.dimCent_p
  have hc' : Comb.dimCent (ULI ((p ^ k - 1) / 2)) (toUL ρ) (D'.Ge (ι (ie 1))) = (p ^ k - 1) ^ 2 / 8 := by
    rw [hGe']
    obtain ⟨b, hb⟩ := hGe 1
    have hb' : c₁.Ge (ie 1) = conjugateBy b (Subgroup.zpowers D.c) := hb
    obtain ⟨b', hb''⟩ := E.surj b
    rw [hb', Subgroup.comap_conjugateBy E.π hb'', AssembleCCore.dimCent_cj]
    exact hρ.dimCent_c
  exact CD2NonSurj.cd2_prop71 ρ h1 hsrc2 htgt2 hT hηt hη h24 hp' hc' hdim

/-! ### `q ≡ 5 mod 24` -/

set_option maxHeartbeats 1600000 in
/-- **[PSC25, Thm. C], combinatorial side, `PSL₂(q)`, `q ≡ 5 mod 24`, `q > 5`.** -/
theorem exists_isOSGraph_combRepThm_C_5 [Finite G] {p k : ℕ} (h24 : p ^ k % 24 = 5)
    (hq5 : 5 < p ^ k) (hG : IsPSL2 G p k) (D : PSL2OddData G p (p ^ k)) :
    ∃ (X : CombComplex G) (_ : Finite X.V) (_ : Finite X.E), X.IsOSGraph ∧ CombRepThm G X := by
  classical
  obtain ⟨hp, -⟩ := id hG
  haveI : Fact p.Prime := ⟨hp⟩
  haveI := finite_SL2 p k
  letI : Fintype (SL(2, GaloisField p k)) := Fintype.ofFinite _
  have hĜ : IsSL2 (SL(2, GaloisField p k)) p k := ⟨hp, ⟨MulEquiv.refl _⟩⟩
  have hq : 11 ≤ p ^ k := by omega
  obtain ⟨E⟩ := sl2DataExt (SL(2, GaloisField p k)) G p k (by omega) hq5 hĜ hG D
  obtain ⟨ρ, hρ⟩ := SuitableRepC.exists_sl2RepFacts (by omega) hq5 hĜ E
  obtain ⟨K, hK, eT, eW, eY, ec, hE, hFig⟩ := xos_odd_5 D hq h24
  obtain ⟨vB, hvB, -⟩ := hK.stabParam.existsUnique D.B (D.core.maxSolv 0)
  obtain ⟨vm, hvm, -⟩ := hK.stabParam.existsUnique D.Dm (D.core.maxSolv 1)
  obtain ⟨vp, hvp, -⟩ := hK.stabParam.existsUnique D.Dp (D.core.maxSolv 2)
  obtain ⟨vt, hvt, -⟩ := hK.stabParam.existsUnique D.Tet (D.core.maxSolv 3)
  obtain ⟨R, hR, c₀, iv, ie, hroot, -, hGroot, hGv, hst, hpar, -, hGe⟩ :=
    figureChoices_odd_5 D hK hE hvB hvm hvp hvt (hFig vB vm vp vt hvB hvm hvp hvt)
  haveI := hR.finV
  haveI := hR.finE
  have hX : IsOSGraph (oneSkel R.reorient) := hR.isOSGraph
  refine ⟨oneSkel R.reorient, hR.finV, hR.finE, hX, ?_⟩
  let c₁ : Choices.{0, 0, 1, 0, 0} G (oneSkel R.reorient).GV := c₀
  have hrootB : c₁.Gv c₁.root = D.B := by
    show c₀.Gv c₀.root = D.B
    rw [hroot]; exact hGroot
  have htop : Criterion.charNorm ρ ⊤ = 1 := AssembleCore.charNorm_top_of_real ρ hρ.norm_top
  have hroot' : Criterion.charNorm ρ ((c₁.Gv c₁.root).comap E.π) = 1 := by
    rw [hrootB]; exact AssembleCore.charNorm_eq_one_of_real ρ _ hρ.norm_B
  refine AssembleCCore.combRepThm_of_comap E.π E.surj (oneSkel R.reorient) hX c₁ ρ
    (hsc_of E ρ hρ.z_neg) (hconj_of E c₁ iv hGv) htop hroot' ?_
  -- hypothesis (D): [PSC25, Prop. 7.2]
  intro D' _ _ κ ι SX hι hSX hroot'' hpar' hsrc' htgt' hGv' hGe' hdim
  have hsrcF : ∀ k, D'.src (ι (ie k)) = κ (iv ((![0, 2, 1, 3] : Fin 4 → Fin 4) k)) := fun k =>
    (hsrc' _).trans (congrArg κ (hst k).1)
  have htgtF : ∀ k, D'.tgt (ι (ie k)) = κ (iv ((![1, 0, 3, 2] : Fin 4 → Fin 4) k)) := fun k =>
    (htgt' _).trans (congrArg κ (hst k).2)
  have hparF : ∀ i, D'.par (κ (iv i)) = (tree5.par i).map (fun k => ι (ie k)) := fun i =>
    (hpar' (iv i)).trans (by rw [show c₁.par (iv i) = _ from hpar i, Option.map_map]; rfl)
  have hmemSX : ∀ e ∈ SX, ∃ k, e = ι (ie k) := by
    intro e he
    obtain ⟨e₀, rfl⟩ := (hSX e).1 he
    obtain ⟨k, rfl⟩ := ie.surjective e₀
    exact ⟨k, rfl⟩
  have h3 : D'.par (κ (iv 2)) = some (ι (ie 3)) := hparF 2
  have hsrc2 : ∀ e ∈ SX, D'.src e = κ (iv 2) → e = ι (ie 1) := by
    intro e he h
    obtain ⟨k, rfl⟩ := hmemSX e he
    rw [hsrcF] at h
    have key : ∀ k : Fin 4, (![0, 2, 1, 3] : Fin 4 → Fin 4) k = 2 → k = 1 := by decide
    rw [key k (iv.injective (κ.injective h))]
  have htgt2 : ∀ e ∈ SX, D'.tgt e = κ (iv 2) → e = ι (ie 3) := by
    intro e he h
    obtain ⟨k, rfl⟩ := hmemSX e he
    rw [htgtF] at h
    have key : ∀ k : Fin 4, (![1, 0, 3, 2] : Fin 4 → Fin 4) k = 2 → k = 3 := by decide
    rw [key k (iv.injective (κ.injective h))]
  have hT : ∀ w e, D'.par w = some e → e ∈ SX := by
    intro w e h
    obtain ⟨w', rfl⟩ := κ.surjective w
    rw [hpar'] at h
    obtain ⟨e', -, rfl⟩ := Option.map_eq_some_iff.mp h
    exact (hSX _).2 ⟨e', rfl⟩
  have hηt : ι (ie 1) ∈ SX := (hSX _).2 ⟨ie 1, rfl⟩
  have hη : ∀ w, D'.par w ≠ some (ι (ie 1)) := by
    intro w h
    obtain ⟨w', rfl⟩ := κ.surjective w
    obtain ⟨i, rfl⟩ := iv.surjective w'
    rw [hparF] at h
    obtain ⟨k, hk, hk'⟩ := Option.map_eq_some_iff.mp h
    have hk1 : k = 1 := ie.injective (hι hk')
    subst hk1
    have key : ∀ i : Fin 4, tree5.par i ≠ some 1 := by decide
    exact key i hk
  -- the vertex group at `v₂`: a conjugate of `2D_{q+1}`
  obtain ⟨a, ha⟩ := hGv 2
  have ha' : c₁.Gv (iv 2) = conjugateBy a D.Dp := ha
  obtain ⟨a', ha''⟩ := E.surj a
  have hP : D'.Gv (κ (iv 2)) = conjugateBy a' (D.Dp.comap E.π) := by
    rw [hGv', ha', Subgroup.comap_conjugateBy E.π ha'']
  have hp' : Comb.dimCent (ULI ((p ^ k - 1) / 2)) (toUL ρ) (D'.Gv (κ (iv 2))) = (p ^ k - 1) / 4 := by
    rw [hP, AssembleCCore.dimCent_cj]
    exact hρ.dimCent_p
  -- the edge groups `Ĝ_{η₁} ≅ C₄`, `Ĝ_{η₃} ≅ C₆`
  obtain ⟨b, hb⟩ := hGe 1
  have hb' : c₁.Ge (ie 1) = conjugateBy b (Subgroup.zpowers D.c) := hb
  obtain ⟨b₃, hb₃⟩ := hGe 3
  have hb₃' : c₁.Ge (ie 3) = conjugateBy b₃ D.Y := hb₃
  have hL1 : D'.Ge (ι (ie 1)) = (conjugateBy b (Subgroup.zpowers D.c)).comap E.π := by rw [hGe', hb']
  have hL3 : D'.Ge (ι (ie 3)) = (conjugateBy b₃ D.Y).comap E.π := by rw [hGe', hb₃']
  have hzL : E.z ∈ D'.Ge (ι (ie 1)) := by rw [hL1]; exact E.z_mem_comap _
  have hcard : Nat.card (D'.Ge (ι (ie 1)) ⊔ D'.Ge (ι (ie 3)) : Subgroup _) ≤ 12 := by
    haveI := E.Cp_cyclic
    have hcyc : IsCyclic (conjugateBy a' E.Cp) :=
      isCyclic_of_surjective
        (E.Cp.equivMapOfInjective (MulAut.conj a').toMonoidHom
          (MulAut.conj a').injective).toMonoidHom
        (E.Cp.equivMapOfInjective (MulAut.conj a').toMonoidHom
          (MulAut.conj a').injective).surjective
    have hfour : ∀ g ∈ D'.Gv (κ (iv 2)), g ∉ conjugateBy a' E.Cp → orderOf g = 4 := by
      intro g hg hgC
      rw [hP, mem_conjugateBy] at hg
      have hn : a'⁻¹ * g * a' ∉ E.Cp := fun h => hgC (mem_conjugateBy.mpr h)
      have h4 := E.Dp_four _ hg hn
      have e : (MulAut.conj a').toMonoidHom (a'⁻¹ * g * a') = g := by
        simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]; group
      rw [← e, orderOf_injective (MulAut.conj a').toMonoidHom (MulAut.conj a').injective, h4]
    have h1P : D'.Ge (ι (ie 1)) ≤ D'.Gv (κ (iv 2)) := by
      have := D'.edge_le_src (ι (ie 1))
      rwa [hsrcF] at this
    have h3P : D'.Ge (ι (ie 3)) ≤ D'.Gv (κ (iv 2)) := by
      intro x hx
      have := D'.edge_le_tgt (ι (ie 3)) x hx
      rwa [D'.par_g h3, D'.par_tgt h3, inv_one, one_mul, mul_one] at this
    have hc3 : Nat.card (D'.Ge (ι (ie 3))) = 6 := by
      rw [hL3, E.card_comap, Subgroup.card_conjugateBy, D.card_Y]
    refine AssembleCCore.card_sup_le_twelve E.π hcyc hfour h1P h3P hc3
      (c := b * D.c * b⁻¹) ?_ (E.surj _) ?_
    · intro x hx
      rw [hL1] at hx
      exact map_mem_of_cj_zpowers E hx
    · rw [hL3]; exact Subgroup.ker_le_comap _ _
  exact CD2NonSurj.cd2_prop72 ρ h3 hsrc2 htgt2 hT hηt hη h24 hq5 rfl hp' hcard E.z_ne_one hzL
    hρ.z_neg hdim

/-! ### Every `IsThmCGroup` -/

/-- **[PSC25, Thm. C], combinatorial side**: every `G` with `IsThmCGroup G` (`PSL₂(q)`, `q > 5`,
`q ≡ 5, 13 mod 24`) has an OS graph `X` with `CombRepThm G X`. -/
theorem exists_isOSGraph_combRepThm_C [Finite G] (hG : IsThmCGroup G) :
    ∃ (X : CombComplex G) (_ : Finite X.V) (_ : Finite X.E), X.IsOSGraph ∧ CombRepThm G X := by
  obtain ⟨p, k, hq5, h24, hG⟩ := hG
  have hp2 : p ≠ 2 := by
    rintro rfl
    have hk : k ≠ 0 := by rintro rfl; norm_num at hq5
    have : 2 ∣ 2 ^ k := dvd_pow_self 2 hk
    omega
  have hq : 11 ≤ p ^ k := by omega
  obtain ⟨D⟩ := nonempty_oddData hp2 hq (by omega) hG
  rcases h24 with h | h
  · exact exists_isOSGraph_combRepThm_C_5 h hq5 hG D
  · exact exists_isOSGraph_combRepThm_C_13 h hG D

end

end CDCompact.AssembleC
