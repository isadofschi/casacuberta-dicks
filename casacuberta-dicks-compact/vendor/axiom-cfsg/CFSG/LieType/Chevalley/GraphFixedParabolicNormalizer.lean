/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/GraphFixedParabolicNormalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyUnits
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedBorelOvergroups
public import CFSG.LieType.Chevalley.GraphFixedBorelSelfNormalizer
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMinimalBorel
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedParabolicLevi
public import CFSG.LieType.Chevalley.GraphFixedParabolicRootFactors
public import CFSG.LieType.Chevalley.GraphFixedRankOneScalar
public import CFSG.LieType.Chevalley.GraphFixedRootBruhat
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedStandardParabolic
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.ParabolicRadicalLeviRoots
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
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
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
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
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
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

open CFSG.Blueprint CFSG.Blueprint.Chevalley

variable {t : TwistTag} {K : Type} [Field K] {σ : K →+* K}

theorem orbitX_mem_graphFixedParabolicRadical
    {J : Set (Fin t.foldedTag.rank)}
    {a : Fin t.foldedTag.rank} (ha : a ∉ J) (c : orbitField t K σ a) :
    (orbitX t K σ a c : ModGL t.tag K) ∈ graphFixedParabolicRadical t K σ J := by
  obtain ⟨h1, h2⟩ := Subgroup.mem_inf.1 (orbitX_mem t σ a c)
  refine Subgroup.mem_inf.2 ⟨rootSpan_mono ?_ h1, h2⟩
  rintro _ ⟨i, hi, rfl⟩
  refine mem_parabolicRadicalRoots_iff.2 ⟨isRoot_single _ i, by rw [height_single]; exact one_pos,
    i, fun hiA => ha ?_, by simp⟩
  obtain ⟨b, hb, hib⟩ := (t.mem_orbitUnion).1 hiA
  have hab : a = b := ((t.mem_orbit_iff).1 hi).symm.trans ((t.mem_orbit_iff).1 hib)
  exact hab ▸ hb

theorem diagram_fixed_parabolic_root_radical_normalizers
    (t : TwistTag) (K : Type) [Field K]
    (σ : K ≃+* K) (J : Set (Fin t.foldedTag.rank)) :
    graphFixedRootGroup t K σ.toRingHom ⊓
        Subgroup.normalizer (graphFixedParabolicRadical t K σ.toRingHom J : Set (ModGL t.tag K)) =
      graphFixedParabolic t K σ.toRingHom J := by
  have hσ : Function.Surjective σ.toRingHom := σ.surjective
  have hLevi := diagram_fixed_parabolic_root_radical_Levi_factors t K σ J
  have hPN : graphFixedParabolic t K σ.toRingHom J ≤ Subgroup.normalizer
      (graphFixedParabolicRadical t K σ.toRingHom J : Set (ModGL t.tag K)) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hLevi.2.2.2.2.2.2.2.2.1).1
      hLevi.2.2.2.2.2.2.2.2.2.1
  have hPC := le_inf (graphFixedParabolic_le t K σ.toRingHom J) hPN
  refine le_antisymm ?_ hPC
  rw [eq_graphFixedParabolic_of_le hσ
    ((graphFixedRootBorel_le_graphFixedParabolic t K σ.toRingHom J).trans hPC) inf_le_left]
  refine (graphFixedParabolic_le_iff hσ).2 fun a ha => ?_
  by_contra haJ
  have hnN := (Subgroup.mem_inf.1 ha).2
  have hx := orbitX_mem_graphFixedParabolicRadical (σ := σ.toRingHom) haJ 1
  have e : canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) *
      (orbitX t K σ.toRingHom a 1 : ModGL t.tag K) *
        (canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a))⁻¹ =
          orbitY t K σ.toRingHom a (-1) := by
    rw [← canonicalRep_orbitReflection_conj_orbitX t σ.toRingHom a (-1), neg_neg]
  have hy := (Subgroup.mem_normalizer_iff.1 hnN _).1 hx
  rw [e] at hy
  have h1 : (orbitY t K σ.toRingHom a (-1) : ModGL t.tag K) ∈
      graphFixedRootBorel t K σ.toRingHom ⊓ graphFixedNegUnipotent t K σ.toRingHom :=
    Subgroup.mem_inf.2 ⟨graphFixedPosUnipotent_le_graphFixedRootBorel
      (graphFixedParabolicRadical_le_graphFixedPosUnipotent J hy),
      orbitY_mem_graphFixedNegUnipotent t σ.toRingHom a (-1)⟩
  rw [graphFixedRootBorel_inf_graphFixedNegUnipotent, Subgroup.mem_bot, ← e, conj_eq_one_iff] at h1
  exact one_ne_zero (orbitX_injective σ.toRingHom a
    ((Subtype.ext h1).trans (orbitX_zero t σ.toRingHom a).symm))

end CFSG.LieType.Chevalley
