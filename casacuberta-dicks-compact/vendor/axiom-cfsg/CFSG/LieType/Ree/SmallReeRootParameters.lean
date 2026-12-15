/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/SmallReeRootParameters.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroups
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ExceptionalAutomorphismData
public import CFSG.LieType.Ree.FixedMonomialQuotient
public import CFSG.LieType.Ree.FixedPositiveBlocks
public import CFSG.LieType.Ree.G2PrimeFieldWords
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Ree.SmallReeCollection
public import CFSG.LieType.Ree.SmallReeCoordinateData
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
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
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

namespace CFSG.LieType.Ree

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley

namespace ReeTag

variable {K : Type} [Field K] [Finite K] [CharP K G2.prime] {a : ℕ}

theorem G2_relationExponent :
    G2.relationExponent a ⟨0, by decide⟩ = 3 ^ a ∧
      G2.relationExponent a ⟨1, by decide⟩ = 3 * 3 ^ a := by
  refine ⟨?_, ?_⟩
  · rw [relationExponent, ite_eq_left (by decide)]
    rfl
  · rw [relationExponent, ite_eq_right (by decide), pow_succ, mul_comm]
    rfl

theorem finiteReeAut_pinnedX_single
    (j : Fin G2.tag.rank) (c : K) :
    G2.finiteReeAut K a ⟨pinnedX G2.tag K (Pi.single j 1) c, pinnedX_mem_adjointGroup _ c⟩ =
      ⟨pinnedX G2.tag K (Pi.single (G2.perm j) 1) (c ^ G2.relationExponent a j),
        pinnedX_mem_adjointGroup _ _⟩ :=
  finiteReeAut_pinnedX (pinnedData_single j) (by rw [pinnedData_single]; rfl) c

theorem small_Ree_positive_root_F_parameters
    (K : Type) [Field K] [Finite K] [CharP K G2.prime]
    (a : ℕ) (t : K) :
    G2.finiteReeAut K a ⟨smallReeX K 0 t, pinnedX_mem_adjointGroup _ t⟩ =
        ⟨smallReeX K 1 (smallReeSigma a t), pinnedX_mem_adjointGroup _ _⟩ ∧
      G2.finiteReeAut K a ⟨smallReeX K 1 t, pinnedX_mem_adjointGroup _ t⟩ =
        ⟨smallReeX K 0 (t ^ 3 ^ a), pinnedX_mem_adjointGroup _ _⟩ ∧
      G2.finiteReeAut K a ⟨smallReeX K 2 t, pinnedX_mem_adjointGroup _ t⟩ =
        ⟨smallReeX K 4 (smallReeSigma a t), pinnedX_mem_adjointGroup _ _⟩ ∧
      G2.finiteReeAut K a ⟨smallReeX K 4 t, pinnedX_mem_adjointGroup _ t⟩ =
        ⟨smallReeX K 2 (t ^ 3 ^ a), pinnedX_mem_adjointGroup _ _⟩ ∧
      G2.finiteReeAut K a ⟨smallReeX K 3 t, pinnedX_mem_adjointGroup _ t⟩ =
        ⟨smallReeX K 5 (smallReeSigma a t), pinnedX_mem_adjointGroup _ _⟩ ∧
      G2.finiteReeAut K a ⟨smallReeX K 5 t, pinnedX_mem_adjointGroup _ t⟩ =
        ⟨smallReeX K 3 (t ^ 3 ^ a), pinnedX_mem_adjointGroup _ _⟩ := by
  obtain ⟨e0, e1⟩ := G2_relationExponent (a := a)
  have h1 := finiteReeAut_pinnedX_single (K := K) (a := a) ⟨1, by decide⟩ t
  have h0 := finiteReeAut_pinnedX_single (K := K) (a := a) ⟨0, by decide⟩ t
  have h3 := finiteReeAut_pinnedX (K := K) (a := a) (β := g2Root13) pinnedData_g2Root11
    (by rw [pinnedData_g2Root13]; rfl) t
  have h5 := finiteReeAut_pinnedX (K := K) (a := a) (β := g2Root11) pinnedData_g2Root13
    (by rw [pinnedData_g2Root11]; rfl) t
  have h4 := finiteReeAut_pinnedX (K := K) (a := a) (β := g2Root23) pinnedData_g2Root12
    (by rw [pinnedData_g2Root23]; rfl) t
  have h6 := finiteReeAut_pinnedX (K := K) (a := a) (β := g2Root12) pinnedData_g2Root23
    (by rw [pinnedData_g2Root12]; rfl) t
  have s0 : (Pi.single ⟨1, by decide⟩ 1 : Fin G2.tag.rank → ℤ) = smallReeRoot 0 := by
    funext i
    fin_cases i <;> rfl
  have s1 : (Pi.single ⟨0, by decide⟩ 1 : Fin G2.tag.rank → ℤ) = smallReeRoot 1 := by
    funext i
    fin_cases i <;> rfl
  have p1 : G2.perm ⟨1, by decide⟩ = ⟨0, by decide⟩ := by decide
  have p0 : G2.perm ⟨0, by decide⟩ = ⟨1, by decide⟩ := by decide
  rw [e1, p1, s0, s1] at h1
  rw [e0, p0, s0, s1] at h0
  rw [e1] at h3 h4
  rw [e0] at h5 h6
  exact ⟨h1, h0, h3, h5, h4, h6⟩

end ReeTag

end CFSG.LieType.Ree
