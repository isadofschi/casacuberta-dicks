/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/LangActualInvolutionReduction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.LangNormOneDescent
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.ExactNormalFormE
public import CFSG.LieType.Chevalley.GraphFixedF4GroupDescent
public import CFSG.LieType.Chevalley.GraphFixedF4GroupRestriction
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.IntrinsicSimplePairs
public import CFSG.LieType.Chevalley.LangFiniteRootCentralizer
public import CFSG.LieType.Chevalley.LangFrobeniusFixedDerived
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OppositeBorel
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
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
public import Mathlib.Algebra.BigOperators.Group.List.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Submonoid.Operations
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
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Finset.Attr
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.Separable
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
public import Mathlib.GroupTheory.NoncommPiCoprod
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Adjugate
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
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.GroupTheory

theorem map_baseChangeGL_adjointGroup_le
    {τ : Tag} {K L : Type} [Field K] [Field L]
    (f : K →+* L) : (adjointGroup τ K).map (baseChangeGL f) ≤ adjointGroup τ L := by
  rintro _ ⟨g, hg, rfl⟩
  exact baseChangeGL_mem_adjointGroup f hg

variable (τ : Tag) (K L : Type) [Field K] [Field L] [Algebra K L]

abbrev langRationalImage :
    Subgroup (adjointGroup τ L) :=
  ((adjointGroup τ K).map (baseChangeGL (algebraMap K L))).subgroupOf (adjointGroup τ L)

variable {τ K L}

theorem mem_langRationalImage
    {g : adjointGroup τ L} :
    g ∈ langRationalImage τ K L ↔
      (g : ModGL τ L) ∈ (adjointGroup τ K).map (baseChangeGL (algebraMap K L)) :=
  Subgroup.mem_subgroupOf

theorem entrywise_frobenius_langRationalImage
    [Finite K] (Fr : L →+* L)
    (hFr : ∀ c, Fr c = c ^ Nat.card K) (u : langRationalImage τ K L) :
    Units.map (entrywiseHom Fr) ((u : adjointGroup τ L) : ModGL τ L) = u := by
  obtain ⟨g, -, hg⟩ := mem_langRationalImage.1 u.2
  rw [← hg]
  exact units_map_entrywiseHom_baseChangeGL_algebraMap Fr hFr g

theorem exceptional_Lang_actual_involution_conjugacy_reduction
    [Finite K]
    (hK : Odd (Nat.card K)) [IsAlgClosure K L] (Fr : L →+* L) (hFr : ∀ c, Fr c = c ^ Nat.card K)
    (S : MulAut (adjointGroup τ L))
    (hSH : (langRationalImage τ K L).map S.toMonoidHom = langRationalImage τ K L)
    (hS2 : ∀ g : adjointGroup τ L,
      ((S (S g) : adjointGroup τ L) : ModGL τ L) = Units.map (entrywiseHom Fr) (g : ModGL τ L))
    (hLang : ∀ y : adjointGroup τ L, ∃ h : adjointGroup τ L, y = h⁻¹ * S h)
    (x : adjointGroup τ L)
    (hx : x ∈ Subgroup.normalizer (langRationalImage τ K L : Set (adjointGroup τ L))) :
    (∃ α : MulAut (langRationalImage τ K L), ∀ u, (α u : adjointGroup τ L) = x * S u * x⁻¹) ∧
    ∀ α : MulAut (langRationalImage τ K L), (∀ u, (α u : adjointGroup τ L) = x * S u * x⁻¹) →
      α * α = 1 →
      ∃ h : adjointGroup τ L, Units.map (entrywiseHom Fr) (h : ModGL τ L) = h ∧
        ∃ ψ : MulAut (langRationalImage τ K L), (∀ u, (ψ u : adjointGroup τ L) = h * u * h⁻¹) ∧
          (∀ u, ((ψ * α * ψ⁻¹) u : adjointGroup τ L) = S u) ∧
          (α.toMonoidHom.eqLocus (MonoidHom.id _)).map ψ.toMonoidHom =
            (S.toMonoidHom.comp (langRationalImage τ K L).subtype).eqLocus
              (langRationalImage τ K L).subtype ∧
          ∃ e : ↥(α.toMonoidHom.eqLocus (MonoidHom.id _)) ≃*
              ↥((S.toMonoidHom.comp (langRationalImage τ K L).subtype).eqLocus
                (langRationalImage τ K L).subtype),
            ∀ u, (e u : langRationalImage τ K L) = ψ u := by
  set H := langRationalImage τ K L with hHdef
  have hSS : ∀ u : H, S (S u) = u := fun u =>
    Subtype.ext ((hS2 u).trans (entrywise_frobenius_langRationalImage Fr hFr u))
  have hαmap : H.map (MulAut.conj x * S).toMonoidHom = H := by
    rw [map_toMonoidHom_mul_mulAut, hSH]
    exact map_conj_eq_of_mem_normalizer hx
  refine ⟨⟨mulAutRestrict H (MulAut.conj x * S) hαmap, fun u => ?_⟩, fun α hα hα2 => ?_⟩
  · rw [coe_mulAutRestrict, MulAut.mul_apply, MulAut.conj_apply]
  have hcomm : ∀ u : H, x * S x * u = u * (x * S x) := by
    intro u
    have h1 : (α (α u) : adjointGroup τ L) = u := by
      rw [← MulAut.mul_apply, hα2, MulAut.one_apply]
    rw [hα, hα u, map_mul, map_mul, map_inv, hSS u] at h1
    calc x * S x * u = (x * (S x * u * (S x)⁻¹) * x⁻¹) * (x * S x) := by group
      _ = u * (x * S x) := by rw [h1]
  have hz : x * S x = 1 := by
    obtain ⟨-, -, hC, -⟩ :=
      exceptional_Lang_finite_root_centralizer_faithfulness τ K hK L (algebraMap K L)
    refine Subtype.ext (hC _ (x * S x).2 fun g hg => ?_)
    have := hcomm ⟨⟨g, map_baseChangeGL_adjointGroup_le _ hg⟩, mem_langRationalImage.2 hg⟩
    exact congrArg Subtype.val this
  obtain ⟨h, hhR, hxh, -⟩ := exceptional_Lang_norm_one_descent S.toMonoidHom (m := 2)
    (by norm_num) hLang x (by simpa [List.range_succ] using hz)
  have hSh : S (S h) = h := hhR
  have hhF : Units.map (entrywiseHom Fr) (h : ModGL τ L) = h := by
    rw [← hS2, hSh]
  obtain ⟨-, -, hRN, -⟩ :=
    exceptional_Lang_Frobenius_fixed_derived_root_group τ K hK L Fr hFr
  have hhN₀ := hRN ⟨h.2, hhF⟩
  have hhN : h ∈ Subgroup.normalizer (H : Set (adjointGroup τ L)) := by
    rw [Subgroup.mem_normalizer_iff]
    intro g
    rw [hHdef, mem_langRationalImage, mem_langRationalImage]
    exact Subgroup.mem_normalizer_iff.1 hhN₀ g
  set ψ : MulAut H := mulAutRestrict H (MulAut.conj h) (map_conj_eq_of_mem_normalizer hhN)
    with hψdef
  have hψ : ∀ u : H, (ψ u : adjointGroup τ L) = h * u * h⁻¹ := fun u => by
    rw [hψdef, coe_mulAutRestrict, MulAut.conj_apply]
  have hψinv : ∀ u : H, (ψ⁻¹ u : adjointGroup τ L) = h⁻¹ * u * h := fun u => by
    have h1 : (ψ (ψ⁻¹ u) : adjointGroup τ L) = u := by
      rw [MulAut.apply_inv_self]
    rw [hψ] at h1
    rw [← h1]
    group
  have hconj : ∀ u : H, ((ψ * α * ψ⁻¹) u : adjointGroup τ L) = S u := by
    intro u
    rw [MulAut.mul_apply, MulAut.mul_apply, hψ, hα, hψinv, map_mul, map_mul, map_inv, hxh]
    change h * (h⁻¹ * S h * ((S h)⁻¹ * S u * S h) * (h⁻¹ * S h)⁻¹) * h⁻¹ = S u
    group
  have hmap : (α.toMonoidHom.eqLocus (MonoidHom.id _)).map ψ.toMonoidHom =
      (S.toMonoidHom.comp H.subtype).eqLocus H.subtype := by
    ext w
    rw [Subgroup.mem_map]
    constructor
    · rintro ⟨u, hu, rfl⟩
      have hu' : α u = u := hu
      have h1 := hconj (ψ u)
      rw [MulAut.mul_apply, MulAut.mul_apply, MulAut.inv_apply_self, hu'] at h1
      exact h1.symm
    · intro hw
      have hw' : S (w : adjointGroup τ L) = w := hw
      refine ⟨ψ⁻¹ w, ?_, MulAut.apply_inv_self _ ψ w⟩
      have h1 : (ψ * α * ψ⁻¹) w = w := Subtype.ext ((hconj w).trans hw')
      rw [MulAut.mul_apply, MulAut.mul_apply] at h1
      have h2 : ψ⁻¹ (ψ (α (ψ⁻¹ w))) = ψ⁻¹ w := by rw [h1]
      rwa [MulAut.inv_apply_self] at h2
  refine ⟨h, hhF, ψ, hψ, hconj, hmap,
    ((α.toMonoidHom.eqLocus (MonoidHom.id _)).equivMapOfInjective ψ.toMonoidHom
      ψ.injective).trans (MulEquiv.subgroupCongr hmap), fun u => rfl⟩

end CFSG.LieType.Chevalley
