/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/ToralCentralizerQuotient.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.D4TripleA2Lemmas
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitCollection
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OppositeBorel
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.ToralCentralizerBruhat
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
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
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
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
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LocalAnalysis.ComponentInitial
  CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
open scoped Pointwise

variable {τ : Tag} {K : Type} [Field K]

variable (τ K) in
@[expose] def toralRootGroup
    (a : Fin τ.rank → Kˣ) : Subgroup (ModGL τ K) :=
  torusGroup τ K ⊔ rootSpan τ K (rootCharKernel a)

@[expose] def rootCharStabilizerSubgroup
    (a : Fin τ.rank → Kˣ) : Subgroup (WeylGroup τ) where
  carrier := rootCharStabilizer a
  one_mem' v := by rw [one_smul]
  mul_mem' {w w'} hw hw' v := by rw [mul_smul, hw, hw']
  inv_mem' {w} hw v := by rw [← hw (w⁻¹ • v), smul_inv_smul]

theorem mem_rootCharStabilizerSubgroup
    {a : Fin τ.rank → Kˣ} {w : WeylGroup τ} :
    w ∈ rootCharStabilizerSubgroup a ↔ w ∈ rootCharStabilizer a :=
  Iff.rfl

@[expose] def kernelReflectionGroup
    (a : Fin τ.rank → Kˣ) : Subgroup (WeylGroup τ) :=
  Subgroup.closure {r | ∃ (w : WeylGroup τ) (i : Fin τ.rank),
    w • (Pi.single i 1 : Fin τ.rank → ℤ) ∈ rootCharKernel a ∧ r = w * simple τ i * w⁻¹}

theorem torusGroup_le_toralCentralizer
    (a : Fin τ.rank → Kˣ) :
    torusGroup τ K ≤ toralCentralizer τ K a := fun _ hh =>
  mem_toralCentralizer.2 ⟨((triangular_borel_structure.{0, 0} τ K).2.2.2.2.2.2.2.2.2.2.2 K).1
    (Subgroup.mem_sup_left hh), conj_rootDiagUnit_of_mem_torusGroup a hh⟩

theorem toralRootGroup_le
    (a : Fin τ.rank → Kˣ) :
    toralRootGroup τ K a ≤ toralCentralizer τ K a :=
  sup_le (torusGroup_le_toralCentralizer a) fun _ hu =>
    Subgroup.mem_inf.2 ⟨rootSpan_le_adjointGroup K _ hu, rootSpan_le_centralizer a le_rfl hu⟩

theorem canonicalRep_mem_toralCentralizer
    {a : Fin τ.rank → Kˣ} {w : WeylGroup τ}
    (hw : w ∈ rootCharStabilizer a) :
    canonicalRep (coxeterSystem τ) K w ∈ toralCentralizer τ K a :=
  mem_toralCentralizer.2 ⟨canonicalRep_mem_adjointGroup _ K w,
    (conj_canonicalRep_eq_iff a w).2 hw⟩

theorem image_rootCharKernel
    {a : Fin τ.rank → Kˣ} {w : WeylGroup τ}
    (hw : w ∈ rootCharStabilizer a) : (fun α => w • α) '' rootCharKernel a = rootCharKernel a := by
  have hw' : w⁻¹ ∈ rootCharStabilizer a := (rootCharStabilizerSubgroup a).inv_mem hw
  ext β
  constructor
  · rintro ⟨α, ⟨hα, hαa⟩, rfl⟩
    exact ⟨IsRoot.smul hα w, (hw α).trans hαa⟩
  · rintro ⟨hβ, hβa⟩
    exact ⟨w⁻¹ • β, ⟨IsRoot.smul hβ w⁻¹, (hw' β).trans hβa⟩, smul_inv_smul w β⟩

theorem canonicalRep_mem_normalizer_toralRootGroup
    {a : Fin τ.rank → Kˣ} {w : WeylGroup τ}
    (hw : w ∈ rootCharStabilizer a) :
    canonicalRep (coxeterSystem τ) K w ∈
      Subgroup.normalizer (toralRootGroup τ K a : Set (ModGL τ K)) := by
  have hT := map_conj_eq_of_mem_normalizer (canonicalRep_mem_normalizer (R := K) w)
  have hS := (canonical_weyl_root_transport τ K).1 w (rootCharKernel a) fun α hα => hα.1
  rw [image_rootCharKernel hw] at hS
  have hmap : (toralRootGroup τ K a).map
      (MulAut.conj (canonicalRep (coxeterSystem τ) K w)).toMonoidHom = toralRootGroup τ K a := by
    rw [toralRootGroup, Subgroup.map_sup, hT, hS]
  rw [Subgroup.mem_normalizer_iff_conj_image_eq]
  have h := congrArg SetLike.coe hmap
  rw [Subgroup.coe_map] at h
  exact h

theorem toralCentralizer_le_normalizer
    (a : Fin τ.rank → Kˣ) :
    toralCentralizer τ K a ≤ Subgroup.normalizer (toralRootGroup τ K a : Set (ModGL τ K)) := by
  rw [(Chevalley_toral_centralizer_Bruhat_factors τ K a).2.2.2]
  refine sup_le (sup_le ?_ ?_) ?_
  · exact le_sup_left.trans Subgroup.le_normalizer
  · exact le_sup_right.trans Subgroup.le_normalizer
  · refine (Subgroup.closure_le _).2 ?_
    rintro _ ⟨w, hw, rfl⟩
    exact canonicalRep_mem_normalizer_toralRootGroup hw

instance toralRootGroup_normal
    (a : Fin τ.rank → Kˣ) :
    ((toralRootGroup τ K a).subgroupOf (toralCentralizer τ K a)).Normal :=
  (Subgroup.normal_subgroupOf_iff_le_normalizer (toralRootGroup_le a)).2
    (toralCentralizer_le_normalizer a)

theorem exists_conj_simple_smul
    (w : WeylGroup τ) (i : Fin τ.rank) (v : Fin τ.rank → ℤ) :
    ∃ c : ℤ, (w * simple τ i * w⁻¹) • v = v - c • (w • (Pi.single i 1 : Fin τ.rank → ℤ)) := by
  refine ⟨∑ j, τ.cartan i j * (w⁻¹ • v) j, ?_⟩
  rw [mul_smul, mul_smul, simple_smul]
  change w • (w⁻¹ • v - (∑ j, τ.cartan i j * (w⁻¹ • v) j) • Pi.single i 1) = _
  rw [smul_sub, smul_inv_smul, smul_comm]

theorem kernelReflectionGroup_le
    (a : Fin τ.rank → Kˣ) :
    kernelReflectionGroup a ≤ rootCharStabilizerSubgroup a := by
  refine (Subgroup.closure_le _).2 ?_
  rintro _ ⟨w, i, ⟨-, hα⟩, rfl⟩ v
  obtain ⟨c, hc⟩ := exists_conj_simple_smul w i v
  rw [hc, rootChar_sub, rootChar_zsmul, hα, one_zpow, inv_one, mul_one]

theorem conj_mem_kernelReflectionGroup
    {a : Fin τ.rank → Kˣ} {v : WeylGroup τ}
    (hv : v ∈ rootCharStabilizer a) {x : WeylGroup τ} (hx : x ∈ kernelReflectionGroup a) :
    v * x * v⁻¹ ∈ kernelReflectionGroup a := by
  induction hx using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨w, i, ⟨hα, hαa⟩, rfl⟩ := hx
    refine Subgroup.subset_closure ⟨v * w, i, ⟨?_, ?_⟩, by group⟩
    · rw [mul_smul]
      exact IsRoot.smul hα v
    · rw [mul_smul, hv, hαa]
  | one => simp
  | mul x y _ _ hx hy =>
    have e : v * (x * y) * v⁻¹ = (v * x * v⁻¹) * (v * y * v⁻¹) := by group
    rw [e]
    exact mul_mem hx hy
  | inv x _ hx =>
    have e : v * x⁻¹ * v⁻¹ = (v * x * v⁻¹)⁻¹ := by group
    rw [e]
    exact inv_mem hx

instance kernelReflectionGroup_normal (a : Fin τ.rank → Kˣ) :
    ((kernelReflectionGroup a).subgroupOf (rootCharStabilizerSubgroup a)).Normal := by
  refine (Subgroup.normal_subgroupOf_iff_le_normalizer (kernelReflectionGroup_le a)).2 ?_
  intro v hv
  rw [Subgroup.mem_normalizer_iff]
  intro x
  refine ⟨conj_mem_kernelReflectionGroup hv, fun h => ?_⟩
  have hv' : v⁻¹ ∈ rootCharStabilizer a := (rootCharStabilizerSubgroup a).inv_mem hv
  have := conj_mem_kernelReflectionGroup hv' h
  rwa [show v⁻¹ * (v * x * v⁻¹) * v⁻¹⁻¹ = x by group] at this

theorem mem_torusGroup_of_mapsRootLines_one
    {g : ModGL τ K} (hg : g ∈ monomialSubgroup τ K)
    (h1 : MapsRootLines g 1) : g ∈ torusGroup τ K := by
  obtain ⟨w, k, hk, hgk⟩ := monomialSubgroup_le_torusWeylCosets hg
  have hmaps : MapsRootLines g w := by
    rw [hgk]
    simpa using (mapsRootLines_of_mem_torusGroup hk).mul (mapsRootLines_canonicalRep w)
  have hw : w = 1 := hmaps.unique h1
  rw [hgk, hw, canonicalRep_one, mul_one]
  exact hk

theorem canonicalRep_conj_simple_mem
    {a : Fin τ.rank → Kˣ} {w : WeylGroup τ} {i : Fin τ.rank}
    (hα : w • (Pi.single i 1 : Fin τ.rank → ℤ) ∈ rootCharKernel a) :
    canonicalRep (coxeterSystem τ) K (w * simple τ i * w⁻¹) ∈ toralRootGroup τ K a := by
  set n := canonicalRep (coxeterSystem τ) K w
  set α : Fin τ.rank → ℤ := w • (Pi.single i 1 : Fin τ.rank → ℤ)
  have hnegα : -α ∈ rootCharKernel a := by
    refine ⟨IsRoot.neg hα.1, ?_⟩
    rw [← zero_sub, rootChar_sub, rootChar_zero, hα.2, inv_one, mul_one]
  have hmapx := (canonical_weyl_root_transport τ K).2.1 w _ (isRoot_single τ i)
  have hmapy := (canonical_weyl_root_transport τ K).2.1 w _ (IsRoot.neg (isRoot_single τ i))
  rw [smul_neg] at hmapy
  have hU : ∀ β ∈ rootCharKernel a, rootSubgroup τ K β ≤ toralRootGroup τ K a := fun β hβ =>
    (le_iSup₂_of_le (f := fun γ (_ : γ ∈ rootCharKernel a) => rootSubgroup τ K γ) β hβ
      le_rfl).trans le_sup_right
  have hx : ∀ c : K, n * xUnit τ K i c * n⁻¹ ∈ toralRootGroup τ K a := fun c => by
    refine hU α hα ?_
    rw [← hmapx]
    exact ⟨_, xUnit_mem_rootSubgroup i c, rfl⟩
  have hy : ∀ c : K, n * yUnit τ K i c * n⁻¹ ∈ toralRootGroup τ K a := fun c => by
    refine hU (-α) hnegα ?_
    rw [← hmapy]
    exact ⟨_, yUnit_mem_rootSubgroup i c, rfl⟩
  have hm : n * weylElt τ K i 1 * n⁻¹ ∈ toralRootGroup τ K a := by
    rw [weylElt_eq_xUnit_mul]
    have e : n * (xUnit τ K i ((1 : Kˣ) : K) * yUnit τ K i (-(((1 : Kˣ)⁻¹ : Kˣ) : K)) *
        xUnit τ K i ((1 : Kˣ) : K)) * n⁻¹ = (n * xUnit τ K i ((1 : Kˣ) : K) * n⁻¹) *
          (n * yUnit τ K i (-(((1 : Kˣ)⁻¹ : Kˣ) : K)) * n⁻¹) *
            (n * xUnit τ K i ((1 : Kˣ) : K) * n⁻¹) := by group
    rw [e]
    exact mul_mem (mul_mem (hx _) (hy _)) (hx _)
  have hN : (canonicalRep (coxeterSystem τ) K (w * simple τ i * w⁻¹))⁻¹ *
      (n * weylElt τ K i 1 * n⁻¹) ∈ monomialSubgroup τ K :=
    mul_mem (inv_mem (canonicalRep_mem_monomialSubgroup K _))
      (mul_mem (mul_mem (canonicalRep_mem_monomialSubgroup K w) (weylElt_mem_monomialSubgroup i))
        (inv_mem (canonicalRep_mem_monomialSubgroup K w)))
  have hmaps : MapsRootLines ((canonicalRep (coxeterSystem τ) K (w * simple τ i * w⁻¹))⁻¹ *
      (n * weylElt τ K i 1 * n⁻¹)) 1 := by
    have := (mapsRootLines_canonicalRep (R := K) (w * simple τ i * w⁻¹)).inv.mul
      (((mapsRootLines_canonicalRep (R := K) w).mul (mapsRootLines_weylElt i)).mul
        (mapsRootLines_canonicalRep (R := K) w).inv)
    rwa [inv_mul_cancel] at this
  have hT := mem_torusGroup_of_mapsRootLines_one hN hmaps
  have e : canonicalRep (coxeterSystem τ) K (w * simple τ i * w⁻¹) =
      (n * weylElt τ K i 1 * n⁻¹) *
        ((canonicalRep (coxeterSystem τ) K (w * simple τ i * w⁻¹))⁻¹ *
          (n * weylElt τ K i 1 * n⁻¹))⁻¹ := by group
  rw [e]
  exact mul_mem hm (inv_mem (le_sup_left (a := torusGroup τ K) hT))

variable (K) in
@[expose] def weylToralQuotientHom
    (a : Fin τ.rank → Kˣ) :
    rootCharStabilizerSubgroup a →*
      toralCentralizer τ K a ⧸ (toralRootGroup τ K a).subgroupOf (toralCentralizer τ K a) where
  toFun w := QuotientGroup.mk ⟨canonicalRep (coxeterSystem τ) K w,
    canonicalRep_mem_toralCentralizer w.2⟩
  map_one' := by
    rw [← QuotientGroup.mk_one]
    congr 1
    exact Subtype.ext (by simp [canonicalRep_one])
  map_mul' w v := by
    obtain ⟨k, hk, hkv⟩ := canonicalRep_mul_mem (R := K) (w : WeylGroup τ) (v : WeylGroup τ)
    rw [← QuotientGroup.mk_mul, QuotientGroup.eq, Subgroup.mem_subgroupOf]
    simp only [Subgroup.coe_mul, Subgroup.coe_inv]
    rw [hkv]
    have hT := (Subgroup.mem_normalizer_iff.1 (inv_mem (canonicalRep_mem_normalizer (R := K)
      ((w : WeylGroup τ) * (v : WeylGroup τ)))) k).1 hk
    rw [inv_inv] at hT
    rw [← mul_assoc]
    exact le_sup_left (a := torusGroup τ K) hT

theorem weylToralQuotientHom_apply
    (a : Fin τ.rank → Kˣ) (w : rootCharStabilizerSubgroup a) :
    weylToralQuotientHom K a w = QuotientGroup.mk ⟨canonicalRep (coxeterSystem τ) K w,
      canonicalRep_mem_toralCentralizer w.2⟩ :=
  rfl

theorem kernelReflectionGroup_le_ker
    (a : Fin τ.rank → Kˣ) :
    (kernelReflectionGroup a).subgroupOf (rootCharStabilizerSubgroup a) ≤
      (weylToralQuotientHom K a).ker := by
  rintro ⟨x, hxa⟩ hx
  rw [Subgroup.mem_subgroupOf] at hx
  change x ∈ kernelReflectionGroup a at hx
  revert hxa
  induction hx using Subgroup.closure_induction with
  | mem x hx =>
    intro hxa
    obtain ⟨w, i, hα, rfl⟩ := hx
    rw [MonoidHom.mem_ker, weylToralQuotientHom_apply, QuotientGroup.eq_one_iff,
      Subgroup.mem_subgroupOf]
    exact canonicalRep_conj_simple_mem hα
  | one => intro hxa; exact one_mem _
  | mul x y hx hy ihx ihy =>
    intro hxa
    have h := mul_mem (ihx (kernelReflectionGroup_le a hx)) (ihy (kernelReflectionGroup_le a hy))
    exact h
  | inv x hx ihx =>
    intro hxa
    exact inv_mem (ihx (kernelReflectionGroup_le a hx))

theorem Chevalley_toral_centralizer_root_generated_quotient
    (τ : Tag) (K : Type) [Field K]
    (a : Fin τ.rank → Kˣ) :
    toralRootGroup τ K a ≤ toralCentralizer τ K a ∧
    ((toralRootGroup τ K a).subgroupOf (toralCentralizer τ K a)).Normal ∧
    kernelReflectionGroup a ≤ rootCharStabilizerSubgroup a ∧
    ((kernelReflectionGroup a).subgroupOf (rootCharStabilizerSubgroup a)).Normal ∧
    ∃ φ : rootCharStabilizerSubgroup a ⧸
        (kernelReflectionGroup a).subgroupOf (rootCharStabilizerSubgroup a) →*
          toralCentralizer τ K a ⧸ (toralRootGroup τ K a).subgroupOf (toralCentralizer τ K a),
      Function.Surjective φ ∧
      ∀ w : rootCharStabilizerSubgroup a, φ (QuotientGroup.mk w) =
        QuotientGroup.mk ⟨canonicalRep (coxeterSystem τ) K w,
          canonicalRep_mem_toralCentralizer w.2⟩ := by
  refine ⟨toralRootGroup_le a, inferInstance, kernelReflectionGroup_le a, inferInstance,
    QuotientGroup.lift _ (weylToralQuotientHom K a) (kernelReflectionGroup_le_ker a), ?_,
    fun w => rfl⟩
  intro q
  obtain ⟨⟨g, hg⟩, rfl⟩ := QuotientGroup.mk_surjective q
  obtain ⟨w, hw, h, hh, u, hu, v, hv, rfl⟩ :=
    (Chevalley_toral_centralizer_Bruhat_factors τ K a).1 g hg
  have hM : ∀ {S : Set (Fin τ.rank → ℤ)}, S ⊆ rootCharKernel a →
      rootSpan τ K S ≤ toralRootGroup τ K a := fun hS =>
    (rootSpan_mono hS).trans le_sup_right
  have huM : h * u ∈ toralRootGroup τ K a :=
    mul_mem (le_sup_left (a := torusGroup τ K) hh) (hM Set.inter_subset_left hu)
  have hvM : v ∈ toralRootGroup τ K a := hM Set.inter_subset_left hv
  refine ⟨QuotientGroup.mk ⟨w, hw⟩, ?_⟩
  change weylToralQuotientHom K a ⟨w, hw⟩ = _
  rw [weylToralQuotientHom_apply, QuotientGroup.eq, Subgroup.mem_subgroupOf]
  simp only [Subgroup.coe_mul, Subgroup.coe_inv]
  set n := canonicalRep (coxeterSystem τ) K w
  have e : n⁻¹ * (h * u * n * v) = (n⁻¹ * (h * u) * n) * v := by group
  rw [e]
  refine mul_mem ?_ hvM
  have hn := inv_mem (canonicalRep_mem_normalizer_toralRootGroup (K := K) hw)
  have := (Subgroup.mem_normalizer_iff.1 hn (h * u)).1 huM
  simpa using this

end CFSG.LieType.Chevalley
