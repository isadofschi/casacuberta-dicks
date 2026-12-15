/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.LoopsA

/-!
# Attaching loops, part B: `H_1(K₁^H) ≅ H_1(K^H) × ℤ[W]^a`

`K₁ = attachLoops K H a v₀`. With `M = H_1(K^H)` and `M₁ = H_1(K₁^H)` as `ℤ[W]`-modules:
* `inlCyc`: old `H`-fixed cycles are cycles of `K₁`;
* `iotaL : M →ₗ[ℤ[W]] M₁`, induced by the inclusion (`iotaL_cls`);
* `lamL : (Fin a →₀ ℤ[W]) →ₗ[ℤ[W]] M₁`, the classes of the representative loops;
* `psiEquiv : (M × (Fin a →₀ ℤ[W])) ≃ₗ[ℤ[W]] M₁` (`psi_bijective`).

So if `M × ℤ[W]^a` is free, `M₁` is free.
-/

open Finsupp MulAction Set CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb

open CDCompact.ChainComplex

namespace CDCompact.OSChain

variable {G : Type} [Group G] [Finite G] (K : CombComplex G) (H : Subgroup G) (a : ℕ) (v₀ : K.V)
  (hv : ∀ h ∈ H, h • v₀ = v₀)

lemma oldPart_inl (x : K.E →₀ ℤ) : oldPart K H a (mapDomain Sum.inl x) = x := by
  ext e
  simp only [oldPart, comapDomain_apply]
  exact mapDomain_apply_of_injective Sum.inl_injective x e

lemma loopPart_inl (x : K.E →₀ ℤ) : loopPart K H a (mapDomain Sum.inl x) = 0 := by
  ext p
  simp only [loopPart, comapDomain_apply, Finsupp.coe_zero, Pi.zero_apply]
  exact mapDomain_notin_range _ _ (by simp)

lemma oldPart_inr (c : CosetCell H (Fin a) →₀ ℤ) :
    oldPart K H a (mapDomain Sum.inr c) = 0 := by
  ext e
  simp only [oldPart, comapDomain_apply, Finsupp.coe_zero, Pi.zero_apply]
  exact mapDomain_notin_range _ _ (by simp)

lemma loopPart_inr (c : CosetCell H (Fin a) →₀ ℤ) :
    loopPart K H a (mapDomain Sum.inr c) = c := by
  ext p
  simp only [loopPart, comapDomain_apply]
  exact mapDomain_apply_of_injective Sum.inr_injective c p

lemma oldPart_add (y z : K.E ⊕ CosetCell H (Fin a) →₀ ℤ) :
    oldPart K H a (y + z) = oldPart K H a y + oldPart K H a z := by
  ext e; simp [oldPart, comapDomain_apply]

lemma loopPart_add (y z : K.E ⊕ CosetCell H (Fin a) →₀ ℤ) :
    loopPart K H a (y + z) = loopPart K H a y + loopPart K H a z := by
  ext p; simp [loopPart, comapDomain_apply]

/-- Old `H`-fixed cycles are cycles of `K₁`. -/
noncomputable def inlCyc (x : K.perm.FixCyc H 2) : (attachLoops K H a v₀ hv).perm.FixCyc H 2 :=
  ⟨mapDomain Sum.inl x.1, by
    rw [mem_fixCyc_loops_iff, oldPart_inl, loopPart_inl]
    exact ⟨x.2, zero_mem _⟩⟩

lemma inlCyc_act (m : NH H) (x : K.perm.FixCyc H 2) :
    inlCyc K H a v₀ hv ⟨_, act_mem_fixCyc m x⟩ =
      ⟨_, act_mem_fixCyc m (inlCyc K H a v₀ hv x)⟩ :=
  Subtype.ext (Layer.act_mapDomain_inl (m : G) x.1).symm

lemma inlCyc_add (x y : K.perm.FixCyc H 2) :
    inlCyc K H a v₀ hv (x + y) = inlCyc K H a v₀ hv x + inlCyc K H a v₀ hv y :=
  Subtype.ext (mapDomain_add)

lemma cls_inlCyc_eq_zero {x : K.perm.FixCyc H 2} (hx : cls 2 x = 0) :
    cls 2 (inlCyc K H a v₀ hv x) = 0 := by
  obtain ⟨v, hv', hvx⟩ := (cls_eq_zero_iff x).mp hx
  refine (cls_eq_zero_iff _).mpr ⟨v, hv', ?_⟩
  show (attachLoops K H a v₀ hv).perm.d 3 v = mapDomain Sum.inl x.1
  rw [d3_loops, hvx]

lemma cls_inlCyc_act (m : NH H) (x : K.perm.FixCyc H 2) :
    cls 2 (inlCyc K H a v₀ hv ⟨_, act_mem_fixCyc m x⟩) =
      MonoidAlgebra.of ℤ (WH H) (QuotientGroup.mk m) • cls 2 (inlCyc K H a v₀ hv x) := by
  rw [inlCyc_act, cls_act]

/-! ### The map `ι` -/

/-- The cycles of the Weyl complex in degree `3`. -/
abbrev HomCyc (K : CombComplex G) (H : Subgroup G) : Type :=
  ↥(ChainComplex.cycZ (K.perm.weyl H).dG 3)

/-- Weyl-chain cycles as `H`-fixed cycles of `K`. -/
noncomputable def cycToFix (y : HomCyc K H) : K.perm.FixCyc H 2 :=
  ⟨K.perm.fromW H 3 ((permRep (WH H) ((K.perm.weyl H).S 3)).asModuleEquiv y.1), fromW_mem _, by
    show K.perm.d 2 _ = 0
    rw [d_fromW]
    have : (K.perm.weyl H).dG 2 y.1 = 0 := y.2
    have := congrArg (permRep (WH H) ((K.perm.weyl H).S 2)).asModuleEquiv this
    rw [dG_apply, map_zero] at this
    rw [this, map_zero]⟩

lemma cls_cycToFix (y : HomCyc K H) :
    cls 2 (cycToFix K H y) = Submodule.Quotient.mk y := by
  rw [cls_apply]
  congr 1
  apply Subtype.ext
  apply (permRep (WH H) ((K.perm.weyl H).S 3)).asModuleEquiv.injective
  rw [LinearEquiv.apply_symm_apply]
  exact toW_fromW _

lemma cycToFix_smul_of (w : WH H) (y : HomCyc K H) :
    cycToFix K H (MonoidAlgebra.of ℤ (WH H) w • y) = ⟨_, act_mem_fixCyc w.out (cycToFix K H y)⟩ := by
  apply Subtype.ext
  show K.perm.fromW H 3 ((permRep (WH H) _).asModuleEquiv (MonoidAlgebra.of ℤ (WH H) w • y.1)) = _
  rw [Representation.asModuleEquiv_map_smul, Representation.asAlgebraHom_of, permRep_apply]
  conv_lhs => rw [← QuotientGroup.out_eq' w]
  exact fromW_act _ _

lemma cycToFix_add (y y' : HomCyc K H) :
    cycToFix K H (y + y') = cycToFix K H y + cycToFix K H y' := by
  apply Subtype.ext
  show K.perm.fromW H 3 ((permRep (WH H) _).asModuleEquiv (y.1 + y'.1)) =
    K.perm.fromW H 3 ((permRep (WH H) _).asModuleEquiv y.1) +
      K.perm.fromW H 3 ((permRep (WH H) _).asModuleEquiv y'.1)
  rw [map_add, map_add]

lemma cycToFix_zsmul (n : ℤ) (y : HomCyc K H) :
    cycToFix K H (n • y) = n • cycToFix K H y := by
  apply Subtype.ext
  show K.perm.fromW H 3 ((permRep (WH H) _).asModuleEquiv (n • y.1)) =
    n • K.perm.fromW H 3 ((permRep (WH H) _).asModuleEquiv y.1)
  rw [map_zsmul, map_zsmul]

/-- The linear map on Weyl cycles. -/
noncomputable def iota0 : HomCyc K H →ₗ[MonoidAlgebra ℤ (WH H)]
    HomC ((attachLoops K H a v₀ hv).perm.weyl H).dG 3 where
  toFun y := cls 2 (inlCyc K H a v₀ hv (cycToFix K H y))
  map_add' y y' := by
    rw [cycToFix_add, inlCyc_add, map_add]
  map_smul' r y := by
    simp only [RingHom.id_apply]
    induction r using MonoidAlgebra.induction_on with
    | of w =>
      rw [cycToFix_smul_of, cls_inlCyc_act]
      congr 2
      exact QuotientGroup.out_eq' w
    | add r s hr hs =>
      rw [add_smul, add_smul, ← hr, ← hs]
      rw [cycToFix_add, inlCyc_add, map_add]
    | smul n r hr =>
      rw [smul_assoc, smul_assoc, ← hr]
      rw [cycToFix_zsmul]
      have : inlCyc K H a v₀ hv (n • cycToFix K H (r • y)) =
          n • inlCyc K H a v₀ hv (cycToFix K H (r • y)) :=
        Subtype.ext (by simp [inlCyc, mapDomain_smul])
      rw [this, map_zsmul]

/-- **`ι : M → M₁`.** -/
noncomputable def iotaL : HomC (K.perm.weyl H).dG 3 →ₗ[MonoidAlgebra ℤ (WH H)]
    HomC ((attachLoops K H a v₀ hv).perm.weyl H).dG 3 :=
  Submodule.liftQ _ (iota0 K H a v₀ hv) fun y hy => by
    show cls 2 (inlCyc K H a v₀ hv (cycToFix K H y)) = 0
    refine cls_inlCyc_eq_zero K H a v₀ hv ?_
    rw [cls_cycToFix, Submodule.Quotient.mk_eq_zero]
    exact hy

lemma iotaL_cls (x : K.perm.FixCyc H 2) :
    iotaL K H a v₀ hv (cls 2 x) = cls 2 (inlCyc K H a v₀ hv x) := by
  rw [cls_apply, iotaL, Submodule.liftQ_apply]
  show cls 2 (inlCyc K H a v₀ hv (cycToFix K H _)) = _
  congr 2
  apply Subtype.ext
  show K.perm.fromW H 3 ((permRep (WH H) _).asModuleEquiv
    ((permRep (WH H) _).asModuleEquiv.symm (K.perm.toW H 3 x.1))) = x.1
  rw [LinearEquiv.apply_symm_apply, fromW_toW x.2.1]

/-! ### The map `λ` and the isomorphism -/

/-- **`λ`**: the classes of the representative loops. -/
noncomputable def lamL : (Fin a →₀ MonoidAlgebra ℤ (WH H)) →ₗ[MonoidAlgebra ℤ (WH H)]
    HomC ((attachLoops K H a v₀ hv).perm.weyl H).dG 3 :=
  linearCombination (MonoidAlgebra ℤ (WH H)) fun s => cls 2 (zLoop K H a v₀ hv s)

lemma lamL_gam {c : CosetCell H (Fin a) →₀ ℤ} (hc : c ∈ supported ℤ ℤ (NCells H (Fin a))) :
    lamL K H a v₀ hv (gam c) = cls 2 ⟨comb (zLoop K H a v₀ hv) c, comb_mem _ hc⟩ := by
  rw [cls_comb (zLoop K H a v₀ hv) (fun s => cls 2 (zLoop K H a v₀ hv s)) (fun _ => rfl) hc,
    lamL, linearCombination_apply]

/-- `ψ = ι + λ`. -/
noncomputable def psiL : (HomC (K.perm.weyl H).dG 3 × (Fin a →₀ MonoidAlgebra ℤ (WH H))) →ₗ[MonoidAlgebra ℤ (WH H)]
    HomC ((attachLoops K H a v₀ hv).perm.weyl H).dG 3 :=
  (iotaL K H a v₀ hv).coprod (lamL K H a v₀ hv)

lemma cls_split (y : (attachLoops K H a v₀ hv).perm.FixCyc H 2) :
    cls 2 y = iotaL K H a v₀ hv (cls 2 ⟨oldPart K H a y.1,
        ((mem_fixCyc_loops_iff K H a v₀ hv y.1).mp y.2).1⟩) +
      lamL K H a v₀ hv (gam (loopPart K H a y.1)) := by
  have hy := (mem_fixCyc_loops_iff K H a v₀ hv y.1).mp y.2
  rw [iotaL_cls, lamL_gam K H a v₀ hv hy.2, ← map_add]
  congr 1
  apply Subtype.ext
  show y.1 = mapDomain Sum.inl (oldPart K H a y.1) + comb (zLoop K H a v₀ hv) (loopPart K H a y.1)
  rw [comb_zLoop]
  exact split_loops K H a y.1

/-- **`ψ` is bijective.** -/
theorem psi_bijective : Function.Bijective (psiL K H a v₀ hv) := by
  constructor
  · rw [← LinearMap.ker_eq_bot, eq_bot_iff]
    rintro ⟨m, f⟩ hmf
    rw [LinearMap.mem_ker, psiL, LinearMap.coprod_apply] at hmf
    obtain ⟨x, rfl⟩ := cls_surjective (C := K.perm) (H := H) (k := 2) m
    have hc : lam f ∈ supported ℤ ℤ (NCells H (Fin a)) := lam_mem f
    have hf : f = gam (lam f) := (gam_lam f).symm
    rw [hf, iotaL_cls, lamL_gam K H a v₀ hv hc, ← map_add, cls_eq_zero_iff] at hmf
    obtain ⟨v, hv', hvx⟩ := hmf
    have hvx' : mapDomain Sum.inl (K.perm.d 3 v) =
        mapDomain Sum.inl x.1 + mapDomain Sum.inr (lam f) := by
      rw [← d3_loops K H a v₀ hv, hvx]
      show mapDomain Sum.inl x.1 + comb (zLoop K H a v₀ hv) (lam f) = _
      rw [comb_zLoop]
    have hc0 : lam f = 0 := by
      have := congrArg (loopPart K H a) hvx'
      rw [loopPart_inl, loopPart_add, loopPart_inl, loopPart_inr, zero_add] at this
      exact this.symm
    have hx0 : cls 2 x = 0 := by
      refine (cls_eq_zero_iff x).mpr ⟨v, hv', ?_⟩
      have := congrArg (oldPart K H a) hvx'
      rw [oldPart_inl, oldPart_add, oldPart_inl, oldPart_inr, add_zero] at this
      exact this
    have hf0 : f = 0 := by rw [hf, hc0, map_zero]
    exact (Submodule.mem_bot _).mpr (Prod.ext hx0 hf0)
  · intro q
    obtain ⟨y, rfl⟩ := cls_surjective (C := (attachLoops K H a v₀ hv).perm) (H := H) (k := 2) q
    have hy := (mem_fixCyc_loops_iff K H a v₀ hv y.1).mp y.2
    refine ⟨(cls 2 ⟨oldPart K H a y.1, hy.1⟩, gam (loopPart K H a y.1)), ?_⟩
    rw [psiL, LinearMap.coprod_apply]
    exact (cls_split K H a v₀ hv y).symm

/-- **`M × ℤ[W]^a ≅ M₁`.** -/
noncomputable def psiEquiv : (HomC (K.perm.weyl H).dG 3 × (Fin a →₀ MonoidAlgebra ℤ (WH H))) ≃ₗ[MonoidAlgebra ℤ (WH H)]
    HomC ((attachLoops K H a v₀ hv).perm.weyl H).dG 3 :=
  LinearEquiv.ofBijective (psiL K H a v₀ hv) (psi_bijective K H a v₀ hv)

end CDCompact.OSChain
