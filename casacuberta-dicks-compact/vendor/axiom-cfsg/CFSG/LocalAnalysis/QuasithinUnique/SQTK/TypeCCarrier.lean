/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/QuasithinUnique/SQTK/TypeCCarrier.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TypeALinearCandidate
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Catalog
public import CFSG.ClassicalGroups.Symplectic.Perfect
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Universal.Symplectic
public import CFSG.LieType.Universal.SymplecticRoots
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.FixedSubgroup
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.FieldCoordinates
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.Algebra.Lie.Symplectic.StandardCarrier.FixedPoints
import all TauCeti.Algebra.CharP.Frobenius.Fixed
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.GraphTwisted
import all TauCeti.GroupTheory.SpecificGroups.CFSG.TypeC.Basic
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Frobenius

public section

namespace CFSG.QuasithinUnique.SQTK

open TauCeti CFSG.Assembly.LowTwoRank

noncomputable section

def spStdFixedEquiv (n p k : ℕ) [Fact p.Prime] (A : Type) [Field A] [CharP A p] :
    ↥(fixedSubgroup (SpStd.frobenius n p k A)) ≃*
      GLSymplecticFin (n + 1) ↥(frobeniusFixedSubfield A p k) :=
  (SpStd.pointsMulEquivFixedSubgroupFrobenius n p k A).symm.trans
    (SpStd.pointsMulEquivGLSymplecticFin n ↥(frobeniusFixedSubfield A p k))

def spStdCandidateEquivStatedProj (n p k : ℕ) [Fact p.Prime] (A : Type) [Field A] [CharP A p]
    (hperf : Group.IsPerfect ↥(GLSymplecticFin (n + 1) ↥(frobeniusFixedSubfield A p k))) :
    FixedPointCandidate (SpStd.frobenius n p k A) ≃*
      StatedProj (StatedSp (n + 1) ↥(frobeniusFixedSubfield A p k)) :=
  letI := hperf
  (DerivedCentralQuotient.congr (spStdFixedEquiv n p k A)).trans
    ((CFSG.ClassicalModels.derivedCentralQuotientEquivCenterQuotient
        (GLSymplecticFin (n + 1) ↥(frobeniusFixedSubfield A p k))).trans
      ((QuotientGroup.congr _ _
          (CFSG.LieType.Universal.Symplectic.equivStatedSp (n + 1)
            ↥(frobeniusFixedSubfield A p k))
          (Subgroup.map_center_eq _)).trans
        (CFSG.LieType.Universal.Symplectic.centerQuotientEquiv (n + 1)
          ↥(frobeniusFixedSubfield A p k))))

theorem finite_validIndex_fixedField (d : ValidLieTypeIndex) :
    Finite ↥(ValidLieTypeIndex.fixedField d) :=
  inferInstance

def typeCGroupEquivStatedProj (r : ℕ) (q : PrimePower) (hv : (LieTypeIndex.C r q).Valid) :
    ValidLieTypeIndex.Group ⟨.C r q, hv⟩ ≃*
      StatedProj (StatedSp r ↥(ValidLieTypeIndex.fixedField ⟨.C r q, hv⟩)) := by
  have hr : 3 ≤ r :=
    ((LieTypeIndex.inStandardRange_iff _).1 ((LieTypeIndex.valid_iff _).1 hv).1).1
  cases r with
  | zero => exact absurd hr (by omega)
  | succ m =>
    exact spStdCandidateEquivStatedProj m (ValidLieTypeIndex.characteristic ⟨.C (m + 1) q, hv⟩)
      (ValidLieTypeIndex.fieldExponent ⟨.C (m + 1) q, hv⟩)
      (ValidLieTypeIndex.Closure ⟨.C (m + 1) q, hv⟩)
      ⟨CFSG.ClassicalGroups.Symplectic.commutator_GLSymplecticFin_eq_top_of_three_le _ _ hr⟩

theorem statedClassicalModel_typeC (r : ℕ) (q : PrimePower) (hv : (LieTypeIndex.C r q).Valid)
    {G : Type} [Group G] (e : G ≃* ValidLieTypeIndex.Group ⟨.C r q, hv⟩) :
    StatedClassicalModel G .PSp r q.p q.exponent := by
  have hrange := (LieTypeIndex.inStandardRange_iff _).1 ((LieTypeIndex.valid_iff _).1 hv).1
  have hr : 3 ≤ r := hrange.1
  refine ⟨⟨q.prime_p, q.exponent_pos, by omega, ?_⟩,
    ↥(ValidLieTypeIndex.fixedField ⟨.C r q, hv⟩), inferInstance,
    finite_validIndex_fixedField _, ?_, ⟨e.trans (typeCGroupEquivStatedProj r q hv)⟩⟩
  · intro h
    simp only [Prod.mk.injEq] at h
    omega
  · rw [ValidLieTypeIndex.card_fixedField]
    simp [ValidLieTypeIndex.fieldOrder]


end

end CFSG.QuasithinUnique.SQTK
