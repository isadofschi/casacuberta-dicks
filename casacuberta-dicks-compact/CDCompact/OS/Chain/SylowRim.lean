/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.SylowStep
import CDCompact.Shared.Algebra.ChainComplex.PermComplex.Weyl
import CDCompact.Cited.Rim.Statement
import CDCompact.Cited.Rim.Main

/-!
# [OS02, Prop. 1.7], projective half

`osProp17_projective`: let `C` be a finite, bounded, augmented chain-level `G`-complex in which every
nontrivial `p`-subgroup has an exact fixed part, with reduced homology concentrated in one degree
and `ℤ`-free there. Then that homology is a projective `ℤ[G]`-module. By Rim's theorem (`rim`,
`Cited/Rim/Main.lean`), this is the local step (`projective_homC_step`) applied to `C.res S` for
every Sylow subgroup `S`.

The comparison `homResEquiv`: the `ℤ[S]`-homology of `C.res S` is the `ℤ[G]`-homology of `C`
viewed as a `ℤ[S]`-module (`restrictModule`). It is the identity on representatives,
semilinear along `ℤ[S] → ℤ[G]` (`incR`).

-/

open Finsupp MulAction

open CDCompact.ChainComplex

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G]

/-- The ring map `ℤ[S] → ℤ[G]`. -/
noncomputable abbrev incR (S : Subgroup G) : MonoidAlgebra ℤ S →+* MonoidAlgebra ℤ G :=
  MonoidAlgebra.mapDomainRingHom ℤ S.subtype

lemma incR_of (S : Subgroup G) (s : S) :
    incR S (MonoidAlgebra.of ℤ S s) = MonoidAlgebra.of ℤ G (s : G) := by
  simp [incR, MonoidAlgebra.of_apply, MonoidAlgebra.mapDomainRingHom]

lemma asAlg_incR (S : Subgroup G) {X : Type} [MulAction G X] (r : MonoidAlgebra ℤ S)
    (x : X →₀ ℤ) :
    (permRep S X).asAlgebraHom r x = (permRep G X).asAlgebraHom (incR S r) x := by
  induction r using MonoidAlgebra.induction_on generalizing x with
  | of s =>
    rw [Representation.asAlgebraHom_of, incR_of, Representation.asAlgebraHom_of]
    rfl
  | add a b ha hb =>
    simp only [map_add, LinearMap.add_apply, ha, hb]
  | smul c a ha =>
    rw [map_smul, LinearMap.smul_apply, ha, map_zsmul, map_smul, LinearMap.smul_apply]

variable [Finite G] (C : PermComplex.{0} G ℤ) (S : Subgroup G)

lemma mem_cycZ_res (k : ℕ) (x : (C.res S).chG k) :
    x ∈ ChainComplex.cycZ (C.res S).dG k ↔ (show C.chG k from x) ∈ ChainComplex.cycZ C.dG k := by
  cases k with
  | zero => exact ⟨fun _ => trivial, fun _ => trivial⟩
  | succ k => exact Iff.rfl

lemma mem_bdyB_res (k : ℕ) (x : (C.res S).chG k) :
    x ∈ ChainComplex.bdyB (C.res S).dG k ↔ (show C.chG k from x) ∈ ChainComplex.bdyB C.dG k :=
  ⟨fun ⟨w, hw⟩ => ⟨w, hw⟩, fun ⟨w, hw⟩ => ⟨w, hw⟩⟩

/-- Cycles of `C.res S` are cycles of `C`, semilinearly. -/
noncomputable def cycRes (k : ℕ) :
    ↥(ChainComplex.cycZ (C.res S).dG k) →ₛₗ[incR S] ↥(ChainComplex.cycZ C.dG k) where
  toFun z := ⟨show C.chG k from z.1, (mem_cycZ_res C S k z.1).mp z.2⟩
  map_add' _ _ := rfl
  map_smul' r z := Subtype.ext (asAlg_incR S r (show C.S k →₀ ℤ from z.1))

/-- **`H(C.res S) → H(C)`**, semilinear along `ℤ[S] → ℤ[G]`. -/
noncomputable def homRes (k : ℕ) :
    ChainComplex.HomC (C.res S).dG k →ₛₗ[incR S] ChainComplex.HomC C.dG k :=
  Submodule.mapQ _ _ (cycRes C S k) (fun x hx => by obtain ⟨w, hw⟩ := hx; exact ⟨w, hw⟩)

lemma homRes_bijective (k : ℕ) : Function.Bijective (homRes C S k) := by
  constructor
  · rw [← LinearMap.ker_eq_bot, eq_bot_iff]
    intro q hq
    obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ q
    rw [LinearMap.mem_ker, homRes, Submodule.mapQ_apply, Submodule.Quotient.mk_eq_zero] at hq
    rw [Submodule.mem_bot, Submodule.Quotient.mk_eq_zero]
    exact (mem_bdyB_res C S k x.1).mpr hq
  · intro q
    obtain ⟨y, rfl⟩ := Submodule.Quotient.mk_surjective _ q
    exact ⟨Submodule.Quotient.mk ⟨show (C.res S).chG k from y.1,
      (mem_cycZ_res C S k _).mpr y.2⟩, rfl⟩

/-- The two homologies are additively isomorphic. -/
noncomputable def homResAddEquiv (k : ℕ) :
    ChainComplex.HomC (C.res S).dG k ≃+ ChainComplex.HomC C.dG k :=
  AddEquiv.ofBijective (homRes C S k).toAddMonoidHom (homRes_bijective C S k)

/-- **Projectivity over `ℤ[S]` transfers to the restricted module.** -/
theorem projective_restrict_of_res (k : ℕ)
    (h : Module.Projective (MonoidAlgebra ℤ S) (ChainComplex.HomC (C.res S).dG k)) :
    letI := restrictModule S (ChainComplex.HomC C.dG k)
    Module.Projective (MonoidAlgebra ℤ S) (ChainComplex.HomC C.dG k) := by
  letI := restrictModule S (ChainComplex.HomC C.dG k)
  let f : ChainComplex.HomC (C.res S).dG k →ₗ[MonoidAlgebra ℤ S] ChainComplex.HomC C.dG k :=
    { toFun := homRes C S k
      map_add' := map_add _
      map_smul' := fun r x => (homRes C S k).map_smulₛₗ r x }
  exact Module.Projective.of_equiv (LinearEquiv.ofBijective f (homRes_bijective C S k))

/-- **[OS02, Prop. 1.7], projective half** (Rim's theorem `rim` is proved). -/
theorem osProp17_projective (hA : C.IsAug) {N : ℕ} (hb : C.Bounded N)
    (hfix : ∀ (p : ℕ) [Fact p.Prime] (P : Subgroup G), IsPGroup p P → P ≠ ⊥ →
      C.FixExact (P : Set G)) {k : ℕ}
    (hconc : ∀ j, j ≠ k + 1 → ExactAt (C := fun n => C.S n →₀ ℤ) C.d (fun _ => ⊤) j)
    (hfree : Module.Free ℤ (ChainComplex.HomC C.dG (k + 2))) :
    Module.Projective (MonoidAlgebra ℤ G) (ChainComplex.HomC C.dG (k + 2)) := by
  refine OSChain.rim G (ChainComplex.HomC C.dG (k + 2)) (fun p _ S => ?_)
  apply projective_restrict_of_res
  have hAS : (C.res S).IsAug := ⟨hA.empty0, hA.point, hA.aug⟩
  have hfixS : ∀ H : Subgroup (S : Subgroup G), H ≠ ⊥ →
      (C.res S).FixExact (H : Set (S : Subgroup G)) := by
    intro H hH
    have hP : IsPGroup p (H.map (S : Subgroup G).subtype) :=
      (S.isPGroup.to_subgroup H).of_equiv (H.equivMapOfInjective _ (S : Subgroup G).subtype_injective)
    have hne : H.map (S : Subgroup G).subtype ≠ ⊥ := by
      rwa [Ne, Subgroup.map_eq_bot_iff_of_injective _ (S : Subgroup G).subtype_injective]
    have := hfix p _ hP hne
    unfold FixExact at this ⊢
    intro m
    simp only [res_fixOf]
    have h := this m
    simp only [Subgroup.coe_map, Subgroup.coe_subtype] at h
    exact h
  have hfreeS : Module.Free ℤ (ChainComplex.HomC (C.res S).dG (k + 2)) :=
    Module.Free.of_equiv (AddEquiv.toIntLinearEquiv (homResAddEquiv C S (k + 2)).symm)
  exact projective_homC_step hAS (N := N) hb hfixS hconc hfreeS

end CDCompact.Smith.PermComplex

