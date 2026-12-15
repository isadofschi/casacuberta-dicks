/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/GeckF4.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.GeckAssembly
public import CFSG.Adapters.TauCetiExceptional.GeckEntries
public import CFSG.Adapters.TauCetiExceptional.GeckRoots
public import CFSG.Adapters.TauCetiExceptional.Interface
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Certificates.Certificate113
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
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
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.RootSubgroup.Scheme.ClosedImmersion
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.GeckLattice.GroupScheme
public import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.LieAlgebra.Basic

public noncomputable section

namespace CFSG.TauCetiBridge

open TauCeti CFSG.Blueprint.Chevalley Matrix

namespace GeckF4

@[expose] def cartanInv : Matrix (Fin 4) (Fin 4) ℤ :=
  !![2, 3, 4, 2; 3, 6, 8, 4; 2, 4, 6, 3; 1, 2, 3, 2]

theorem cartanInv_mul : cartanInv * CartanMatrix.F₄ = 1 := by
  decide

@[expose] def coord (j : Fin 48) : Fin 4 → ℤ :=
  DynkinType.f4Root j ᵥ* cartanInv

@[expose] def certIndex : List ℕ :=
  [0, 1, 2, 3, 10, 8, 17, 7, 25, 15, 5, 16, 24, 13, 31, 22, 21, 36, 30, 40, 44, 35, 39, 43, 4, 6,
    9, 11, 19, 18, 27, 14, 33, 23, 12, 26, 32, 20, 37, 29, 28, 41, 34, 45, 47, 38, 42, 46]

theorem coordCheck_eq_true : GeckRoots.coordCheck f4Certificate certIndex coord = true := by
  decide +kernel

theorem root_eq (j : Fin 48) (l : Fin 4) :
    (DynkinType.F4.simplyConnectedRootDatum DynkinType.valid_F4).root j l =
      ∑ k, coord j k * DynkinType.F4.cartanMatrix k l := by
  rw [DynkinType.simplyConnectedRootDatum_F4, DynkinType.f4SimplyConnectedRootDatum_root,
    DynkinType.cartanMatrix_F4]
  have h : DynkinType.f4Root j l = (coord j ᵥ* CartanMatrix.F₄) l := by
    rw [coord, Matrix.vecMul_vecMul, cartanInv_mul, Matrix.vecMul_one]
  exact h

theorem cartan_eq (i j : Fin 4) : Tag.F4.cartan j i = DynkinType.F4.cartanMatrix i j := by
  rw [DynkinType.cartanMatrix_F4]
  fin_cases i <;> fin_cases j <;> rfl

@[expose] def rootData :
    GeckRoots.RootData .F4 .F4 DynkinType.valid_F4 where
  node := Equiv.refl _
  coord := coord
  root_eq := root_eq
  isRoot := GeckRoots.isRoot_of_coordCheck f4Certificate_check coordCheck_eq_true
  card := rfl
  cartan := cartan_eq

end GeckF4

def geckMatchF4
    : GeckMatch .F4 .F4 DynkinType.valid_F4 :=
  GeckF4.rootData.toGeckMatch

end CFSG.TauCetiBridge
