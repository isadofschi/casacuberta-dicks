/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/MinusculeAd.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.MinusculeAdInv
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdjSigns
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdjoint
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdjointY
public import CFSG.Adapters.TauCetiExceptional.MinusculeMatch
public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyStringsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Isogeny.TwistedE6
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.Algebra.Lie.Presentation.MinusculeWeightTable.Basic
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Basis.DiagonalTorus.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.TauCetiBridge.Minuscule

open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Minuscule CFSG.LieType.Steinberg MinData

variable {τ : Tag} {D : MinData τ} (R : Type*) [CommRing R]

@[expose] def adjNormalizer (S : AdjSigns τ) (D : MinData τ) :
    Subgroup (Module.End R (Fin D.d →₀ R))ˣ where
  carrier := {g | (∀ v, ∃ w, (g : Module.End R (Fin D.d →₀ R)) * adjMap R S D v *
      ((g⁻¹ : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R)) = adjMap R S D w) ∧
    ∀ v, ∃ w, ((g⁻¹ : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R)) *
      adjMap R S D v * (g : Module.End R (Fin D.d →₀ R)) = adjMap R S D w}
  mul_mem' := by
    rintro g h ⟨hg₁, hg₂⟩ ⟨hh₁, hh₂⟩
    refine ⟨fun v => ?_, fun v => ?_⟩
    · obtain ⟨w, hw⟩ := hh₁ v
      obtain ⟨w', hw'⟩ := hg₁ w
      refine ⟨w', ?_⟩
      rw [mul_inv_rev, Units.val_mul, Units.val_mul, ← hw', ← hw]
      simp only [mul_assoc]
    · obtain ⟨w, hw⟩ := hg₂ v
      obtain ⟨w', hw'⟩ := hh₂ w
      refine ⟨w', ?_⟩
      rw [mul_inv_rev, Units.val_mul, Units.val_mul, ← hw', ← hw]
      simp only [mul_assoc]
  one_mem' := ⟨fun v => ⟨v, by simp⟩, fun v => ⟨v, by simp⟩⟩
  inv_mem' := by
    rintro g ⟨hg₁, hg₂⟩
    exact ⟨hg₂, fun v => by simpa only [inv_inv] using hg₁ v⟩

variable {R}

theorem mem_adjNormalizer {S : AdjSigns τ} {g : (Module.End R (Fin D.d →₀ R))ˣ} :
    g ∈ adjNormalizer R S D ↔
      (∀ v, ∃ w, (g : Module.End R (Fin D.d →₀ R)) * adjMap R S D v *
        ((g⁻¹ : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R)) =
          adjMap R S D w) ∧
      ∀ v, ∃ w, ((g⁻¹ : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R)) *
        adjMap R S D v * (g : Module.End R (Fin D.d →₀ R)) = adjMap R S D w :=
  Iff.rfl

@[expose] def adEnd
    (S : AdjSigns τ) (g : (Module.End R (Fin D.d →₀ R))ˣ) :
    Module.End R (RootModule τ R) :=
  adjInv R S D ∘ₗ (LinearMap.mulLeft R (g : Module.End R (Fin D.d →₀ R)) ∘ₗ
    LinearMap.mulRight R ((g⁻¹ : (Module.End R (Fin D.d →₀ R))ˣ) :
      Module.End R (Fin D.d →₀ R))) ∘ₗ adjMap R S D

theorem adEnd_apply
    (S : AdjSigns τ) (g : (Module.End R (Fin D.d →₀ R))ˣ) (v : RootModule τ R) :
    adEnd S g v = adjInv R S D ((g : Module.End R (Fin D.d →₀ R)) * adjMap R S D v *
      ((g⁻¹ : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R))) := by
  simp only [adEnd, LinearMap.comp_apply, LinearMap.mulRight_apply, LinearMap.mulLeft_apply,
    mul_assoc]

variable (hV : D.Valid) (hpd : (τ.cartan.map (Int.cast : ℤ → ℚ)).PosDef)

include hV hpd in
theorem adjMap_adEnd
    {S : AdjSigns τ} {g : (Module.End R (Fin D.d →₀ R))ˣ}
    (hg : g ∈ adjNormalizer R S D) (v : RootModule τ R) :
    adjMap R S D (adEnd S g v) = (g : Module.End R (Fin D.d →₀ R)) * adjMap R S D v *
      ((g⁻¹ : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R)) := by
  obtain ⟨w, hw⟩ := hg.1 v
  rw [adEnd_apply, hw, adjInv_adjMap R hV hpd S]

@[expose] def adHom
    (S : AdjSigns τ) :
    adjNormalizer R S D →* Module.End R (RootModule τ R) where
  toFun g := adEnd S (g : (Module.End R (Fin D.d →₀ R))ˣ)
  map_one' := LinearMap.ext fun v => by
    rw [adEnd_apply, OneMemClass.coe_one, inv_one, Units.val_one, one_mul, mul_one,
      adjInv_adjMap R hV hpd S, Module.End.one_apply]
  map_mul' g h := LinearMap.ext fun v => adjMap_injective R hV hpd S (by
    rw [Module.End.mul_apply, adjMap_adEnd hV hpd (g * h).2, adjMap_adEnd hV hpd g.2,
      adjMap_adEnd hV hpd h.2, Subgroup.coe_mul, mul_inv_rev, Units.val_mul, Units.val_mul]
    simp only [mul_assoc])

@[expose] def ad
    (S : AdjSigns τ) : adjNormalizer R S D →* (Module.End R (RootModule τ R))ˣ :=
  (adHom hV hpd S).toHomUnits

theorem coe_ad
    (S : AdjSigns τ) (g : adjNormalizer R S D) :
    ((ad hV hpd S g : (Module.End R (RootModule τ R))ˣ) : Module.End R (RootModule τ R)) =
      adEnd S (g : (Module.End R (Fin D.d →₀ R))ˣ) :=
  rfl

theorem adjMap_ad
    (S : AdjSigns τ) (g : adjNormalizer R S D) (v : RootModule τ R) :
    adjMap R S D (((ad hV hpd S g : (Module.End R (RootModule τ R))ˣ) :
      Module.End R (RootModule τ R)) v) =
      ((g : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R)) * adjMap R S D v *
        (((g : (Module.End R (Fin D.d →₀ R))ˣ)⁻¹ : (Module.End R (Fin D.d →₀ R))ˣ) :
          Module.End R (Fin D.d →₀ R)) :=
  adjMap_adEnd hV hpd g.2 v

theorem ad_apply_eq_iff
    (S : AdjSigns τ) (g : adjNormalizer R S D) (v w : RootModule τ R) :
    ((ad hV hpd S g : (Module.End R (RootModule τ R))ˣ) : Module.End R (RootModule τ R)) v = w ↔
      ((g : (Module.End R (Fin D.d →₀ R))ˣ) : Module.End R (Fin D.d →₀ R)) * adjMap R S D v *
        (((g : (Module.End R (Fin D.d →₀ R))ˣ)⁻¹ : (Module.End R (Fin D.d →₀ R))ˣ) :
          Module.End R (Fin D.d →₀ R)) = adjMap R S D w := by
  rw [← adjMap_ad hV hpd S g v]
  exact (adjMap_injective R hV hpd S).eq_iff.symm

variable (R) in
theorem rootUnit_inv
    (γ : Fin τ.rank → ℤ) (c : R) :
    (rootUnit hV R γ c)⁻¹ = rootUnit hV R γ (-c) := by
  rw [eq_comm, ← mul_eq_one_iff_eq_inv, ← rootUnit_add, neg_add_cancel, rootUnit_zero]

variable {S : AdjSigns τ} (hS : S.check D = true)

include hpd hS in
theorem rootUnit_single_mem
    (i : Fin τ.rank) (c : R) :
    rootUnit hV R (Pi.single i 1) c ∈ adjNormalizer R S D :=
  ⟨fun v => ⟨_, rootUnit_conj_adjMap R hpd hV hS i c v⟩, fun v => ⟨xOp τ R i (-c) v, by
    rw [rootUnit_inv R hV, ← rootUnit_conj_adjMap R hpd hV hS i (-c) v, rootUnit_inv R hV,
      neg_neg]⟩⟩

include hpd hS in
theorem rootUnit_neg_single_mem
    (i : Fin τ.rank) (c : R) :
    rootUnit hV R (-Pi.single i 1) c ∈ adjNormalizer R S D :=
  ⟨fun v => ⟨_, rootUnit_neg_conj_adjMap R hpd hV hS i c v⟩, fun v => ⟨yOp τ R i (-c) v, by
    rw [rootUnit_inv R hV, ← rootUnit_neg_conj_adjMap R hpd hV hS i (-c) v, rootUnit_inv R hV,
      neg_neg]⟩⟩

theorem ad_rootUnit_single
    (i : Fin τ.rank) (c : R) :
    ad hV hpd S ⟨rootUnit hV R (Pi.single i 1) c, rootUnit_single_mem hV hpd hS i c⟩ =
      xUnit τ R i c := by
  refine Units.ext (LinearMap.ext fun v => ?_)
  rw [coe_ad, adEnd_apply, rootUnit_conj_adjMap R hpd hV hS i c v, adjInv_adjMap R hV hpd S,
    coe_xUnit]

theorem ad_rootUnit_neg_single
    (i : Fin τ.rank) (c : R) :
    ad hV hpd S ⟨rootUnit hV R (-Pi.single i 1) c, rootUnit_neg_single_mem hV hpd hS i c⟩ =
      yUnit τ R i c := by
  refine Units.ext (LinearMap.ext fun v => ?_)
  rw [coe_ad, adEnd_apply, rootUnit_neg_conj_adjMap R hpd hV hS i c v, adjInv_adjMap R hV hpd S,
    coe_yUnit]

section Field

variable (K : Type*) [Field K]

include hpd hS in
theorem minGroup_le_adjNormalizer :
    hV.minGroup K ≤ adjNormalizer K S D :=
  minGroup_le_of_simple hV K fun i c =>
    ⟨rootUnit_single_mem hV hpd hS i c, rootUnit_neg_single_mem hV hpd hS i c⟩

@[expose] def adMin :
    hV.minGroup K →* ModGL τ K :=
  (ad hV hpd S).comp (Subgroup.inclusion (minGroup_le_adjNormalizer hV hpd hS K))

theorem adMin_apply
    (g : hV.minGroup K) :
    adMin hV hpd hS K g = ad hV hpd S ⟨g, minGroup_le_adjNormalizer hV hpd hS K g.2⟩ :=
  rfl

theorem adMin_xm_single
    (i : Fin τ.rank) (c : K) :
    adMin hV hpd hS K (hV.xm K (Pi.single i 1) c) = xUnit τ K i c :=
  ad_rootUnit_single hV hpd hS i c

theorem adMin_xm_neg_single
    (i : Fin τ.rank) (c : K) :
    adMin hV hpd hS K (hV.xm K (-Pi.single i 1) c) = yUnit τ K i c :=
  ad_rootUnit_neg_single hV hpd hS i c

theorem range_adMin
    : (adMin hV hpd hS K).range = adjointGroup τ K := by
  rw [MonoidHom.range_eq_map, ← Isogeny.closure_xm_simple_eq_top hV K, MonoidHom.map_closure,
    adjointGroup]
  congr 1
  ext g
  constructor
  · rintro ⟨x, ⟨i, c, rfl | rfl⟩, rfl⟩
    · exact ⟨i, c, Or.inl (by rw [adMin_xm_single, coe_xUnit])⟩
    · exact ⟨i, c, Or.inr (by rw [adMin_xm_neg_single, coe_yUnit])⟩
  · rintro ⟨i, c, h | h⟩
    · exact ⟨hV.xm K (Pi.single i 1) c, ⟨i, c, Or.inl rfl⟩,
        by rw [adMin_xm_single]; exact Units.ext h.symm⟩
    · exact ⟨hV.xm K (-Pi.single i 1) c, ⟨i, c, Or.inr rfl⟩,
        by rw [adMin_xm_neg_single]; exact Units.ext h.symm⟩

end Field

end CFSG.TauCetiBridge.Minuscule
