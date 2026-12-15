/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/PFsection13/PFsection13_14.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `coprime_of_root_cyclotomic` and `orderOf_root_cyclotomic_dvd` drop the `0 < n` argument.
-- VENDOR: `Nat.strong_induction_on` case `h` → `ind`.

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Mackey
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection10.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection11.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection12.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_11
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_13
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_Common
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_11
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5_to_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_c
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.PFsection8_13
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection9.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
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
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Peterfalvi, Section 13: PFsection13_14
-/

noncomputable section

open scoped BigOperators Pointwise

attribute [local instance] Fintype.ofFinite

namespace CFSG.Section13

universe v
universe u

/-! ## (13.14) -/


/-! ## Arithmetic helpers for (13.14) -/

public theorem section13_odd_geom_quotient
    {p q : ℕ} (hp : Nat.Prime p) (hpOdd : Odd p) (hqOdd : Odd q) :
    Odd ((p ^ q - 1) / (p - 1)) := by
  rw [← Nat.geomSum_eq hp.two_le q]
  have hodd_sum : ∀ m : ℕ, Odd (∑ i ∈ Finset.range m, p ^ i) ↔ Odd m := by
    intro m
    induction m with
    | zero =>
        simp
    | succ m ih =>
        rw [Finset.sum_range_succ]
        have hpown : Odd (p ^ m) := hpOdd.pow
        have hpown_not_even : ¬ Even (p ^ m) := Nat.not_even_iff_odd.mpr hpown
        rw [Nat.odd_add]
        simp [hpown_not_even, ih, Nat.odd_add_one]
  exact (hodd_sum q).mpr hqOdd

public theorem section13_geom_quotient_dvd_of_mod_eq_one
    {p q : ℕ} (hp : Nat.Prime p) (hq : Nat.Prime q) (hpmod : p % q = 1) :
    q ∣ (p ^ q - 1) / (p - 1) := by
  rw [← Nat.geomSum_eq hp.two_le q]
  have h1mod : 1 % q = 1 := Nat.mod_eq_of_lt hq.one_lt
  have hpModEq : p ≡ 1 [MOD q] := by
    rw [Nat.ModEq]
    simpa [h1mod] using hpmod
  have hsum_mod : ∀ m : ℕ, (∑ i ∈ Finset.range m, p ^ i) ≡ m [MOD q] := by
    intro m
    induction m with
    | zero =>
        simp [Nat.ModEq]
    | succ m ih =>
        rw [Finset.sum_range_succ]
        have hpow : p ^ m ≡ 1 ^ m [MOD q] := Nat.ModEq.pow m hpModEq
        have hpow1 : p ^ m ≡ 1 [MOD q] := by
          simpa using hpow
        simpa [Nat.succ_eq_add_one] using ih.add hpow1
  exact Nat.modEq_zero_iff_dvd.mp ((hsum_mod q).trans Nat.modulus_modEq_zero)

public theorem section13_geom_sum_modEq_card_of_modEq_one
    {p q r : ℕ} (hpmod : p ≡ 1 [MOD r]) :
    (∑ i ∈ Finset.range q, p ^ i) ≡ q [MOD r] := by
  induction q with
  | zero =>
      simp [Nat.ModEq]
  | succ q ih =>
      rw [Finset.sum_range_succ]
      have hpow : p ^ q ≡ 1 ^ q [MOD r] := Nat.ModEq.pow q hpmod
      have hpow1 : p ^ q ≡ 1 [MOD r] := by
        simpa using hpow
      simpa [Nat.succ_eq_add_one] using ih.add hpow1

public theorem section13_prime_not_dvd_p_sub_one_of_dvd_geom_quotient
    {p q r : ℕ} (hp : Nat.Prime p) (hq : Nat.Prime q)
    (hpmod_ne : p % q ≠ 1) (hr : Nat.Prime r)
    (hrdvd : r ∣ (p ^ q - 1) / (p - 1)) :
    ¬ r ∣ p - 1 := by
  intro hrdvd_sub
  have hpmod_r : p ≡ 1 [MOD r] := by
    have h1p : 1 ≡ p [MOD r] := (Nat.modEq_iff_dvd' hp.one_le).mpr hrdvd_sub
    exact h1p.symm
  have hsum_mod : (∑ i ∈ Finset.range q, p ^ i) ≡ q [MOD r] :=
    section13_geom_sum_modEq_card_of_modEq_one hpmod_r
  have hsum_dvd : r ∣ ∑ i ∈ Finset.range q, p ^ i := by
    simpa [Nat.geomSum_eq hp.two_le q] using hrdvd
  have hsum_zero : (∑ i ∈ Finset.range q, p ^ i) ≡ 0 [MOD r] :=
    Nat.modEq_zero_iff_dvd.mpr hsum_dvd
  have hq_zero : q ≡ 0 [MOD r] := hsum_mod.symm.trans hsum_zero
  have hr_dvd_q : r ∣ q := Nat.modEq_zero_iff_dvd.mp hq_zero
  have hr_eq_q : r = q := (Nat.prime_dvd_prime_iff_eq hr hq).mp hr_dvd_q
  have hq_dvd_sub : q ∣ p - 1 := by
    simpa [hr_eq_q] using hrdvd_sub
  have h1p_q : 1 ≡ p [MOD q] := (Nat.modEq_iff_dvd' hp.one_le).mpr hq_dvd_sub
  have hpmod : p % q = 1 := by
    have hpmodq : p ≡ 1 [MOD q] := h1p_q.symm
    rw [Nat.ModEq] at hpmodq
    have h1mod : 1 % q = 1 := Nat.mod_eq_of_lt hq.one_lt
    simpa [h1mod] using hpmodq
  exact hpmod_ne hpmod

public theorem section13_geom_quotient_coprime_p_sub_one_of_mod_ne_one
    {p q : ℕ} (hp : Nat.Prime p) (hq : Nat.Prime q)
    (hpmod_ne : p % q ≠ 1) :
    Nat.Coprime ((p ^ q - 1) / (p - 1)) (p - 1) := by
  refine Nat.coprime_of_dvd ?_
  intro r hr hrdvd
  exact section13_prime_not_dvd_p_sub_one_of_dvd_geom_quotient hp hq hpmod_ne hr hrdvd

public theorem section13_prime_dvd_geom_quotient_mod_eq_one
    {p q r : ℕ} (hp : Nat.Prime p) (hq : Nat.Prime q)
    (hpmod_ne : p % q ≠ 1) (hr : Nat.Prime r)
    (hrdvd : r ∣ (p ^ q - 1) / (p - 1)) :
    r % q = 1 := by
  have : Fact (Nat.Prime q) := ⟨hq⟩
  have : Fact (Nat.Prime r) := ⟨hr⟩
  have hroot : (Polynomial.cyclotomic q (ZMod r)).IsRoot (p : ZMod r) := by
    rw [Polynomial.cyclotomic_prime (ZMod r) q]
    rw [Polynomial.IsRoot]
    simp only [Polynomial.eval_finsetSum, Polynomial.eval_pow, Polynomial.eval_X]
    have hsum_dvd : r ∣ ∑ i ∈ Finset.range q, p ^ i := by
      simpa [Nat.geomSum_eq hp.two_le q] using hrdvd
    simpa using ((ZMod.natCast_eq_zero_iff (∑ i ∈ Finset.range q, p ^ i) r).mpr
      hsum_dvd)
  let hpcoprime : p.Coprime r := Polynomial.coprime_of_root_cyclotomic hroot
  let zunit : (ZMod r)ˣ := ZMod.unitOfCoprime p hpcoprime
  have horder_dvd_q : orderOf zunit ∣ q := by
    simpa [hpcoprime, zunit] using Polynomial.orderOf_root_cyclotomic_dvd hroot
  have hnot_dvd_sub : ¬ r ∣ p - 1 :=
    section13_prime_not_dvd_p_sub_one_of_dvd_geom_quotient hp hq hpmod_ne hr hrdvd
  have hzunit_ne_one : zunit ≠ 1 := by
    intro hzunit
    have hpcast_one : (p : ZMod r) = 1 := by
      have hcoerce := congrArg (fun z : (ZMod r)ˣ => (z : ZMod r)) hzunit
      simpa [zunit, hpcoprime] using hcoerce
    have hcast : (p : ZMod r) = (1 : ℕ) := by
      simpa using hpcast_one
    have hpmod_r : p ≡ 1 [MOD r] := (ZMod.natCast_eq_natCast_iff p 1 r).mp hcast
    have hrdvd_sub : r ∣ p - 1 :=
      (Nat.modEq_iff_dvd' hp.one_le).mp hpmod_r.symm
    exact hnot_dvd_sub hrdvd_sub
  have horder_ne_one : orderOf zunit ≠ 1 := by
    intro horder
    exact hzunit_ne_one (orderOf_eq_one_iff.mp horder)
  have horder_eq_q : orderOf zunit = q := by
    rcases (Nat.dvd_prime hq).mp horder_dvd_q with h | h
    · exact False.elim (horder_ne_one h)
    · exact h
  have hq_dvd_sub : q ∣ r - 1 := by
    simpa [horder_eq_q] using (ZMod.orderOf_units_dvd_card_sub_one zunit)
  have h1r_q : 1 ≡ r [MOD q] := (Nat.modEq_iff_dvd' hr.one_le).mpr hq_dvd_sub
  have hrmod : r % q = 1 := by
    have hrmodq : r ≡ 1 [MOD q] := h1r_q.symm
    rw [Nat.ModEq] at hrmodq
    have h1mod : 1 % q = 1 := Nat.mod_eq_of_lt hq.one_lt
    simpa [h1mod] using hrmodq
  exact hrmod

public theorem section13_divisor_geom_quotient_mod_eq_one
    {p q x : ℕ} (hp : Nat.Prime p) (hq : Nat.Prime q)
    (hpmod_ne : p % q ≠ 1) (hxpos : 0 < x)
    (hxdvd : x ∣ (p ^ q - 1) / (p - 1)) :
    x % q = 1 := by
  induction x using Nat.strong_induction_on with
  | ind x ih =>
      by_cases hxone : x = 1
      · subst x
        exact Nat.mod_eq_of_lt hq.one_lt
      · obtain ⟨r, hr, hrdvdx⟩ := Nat.exists_prime_and_dvd hxone
        have hrmod : r % q = 1 :=
          section13_prime_dvd_geom_quotient_mod_eq_one hp hq hpmod_ne hr (hrdvdx.trans hxdvd)
        let y := x / r
        have hypos : 0 < y := by
          have hrle : r ≤ x := Nat.le_of_dvd hxpos hrdvdx
          exact Nat.div_pos hrle hr.pos
        have hylt : y < x :=
          Nat.div_lt_self hxpos hr.one_lt
        have hydvd : y ∣ (p ^ q - 1) / (p - 1) :=
          (Nat.div_dvd_of_dvd hrdvdx).trans hxdvd
        have hymod : y % q = 1 := ih y hylt hypos hydvd
        have hrModEq : r ≡ 1 [MOD q] := by
          rw [Nat.ModEq]
          have h1mod : 1 % q = 1 := Nat.mod_eq_of_lt hq.one_lt
          simpa [h1mod] using hrmod
        have hyModEq : y ≡ 1 [MOD q] := by
          rw [Nat.ModEq]
          have h1mod : 1 % q = 1 := Nat.mod_eq_of_lt hq.one_lt
          simpa [h1mod] using hymod
        have hxModEq : x ≡ 1 [MOD q] := by
          have hmul : r * y ≡ 1 * 1 [MOD q] := hrModEq.mul hyModEq
          simpa [y, Nat.mul_div_cancel' hrdvdx] using hmul
        rw [Nat.ModEq] at hxModEq
        have h1mod : 1 % q = 1 := Nat.mod_eq_of_lt hq.one_lt
        simpa [h1mod] using hxModEq

/-! ## Numeric helpers for (13.11) -/

public theorem theorem_13_14
    (p q x : ℕ)
    : Nat.Prime p → Nat.Prime q → Odd p → Odd q →
      Odd ((p ^ q - 1) / (p - 1)) ∧
        (p % q = 1 → q ∣ (p ^ q - 1) / (p - 1)) ∧
        (p % q ≠ 1 →
          Nat.Coprime ((p ^ q - 1) / (p - 1)) (p - 1) ∧
            (0 < x → x ∣ (p ^ q - 1) / (p - 1) → x % q = 1)) := by
  intro hp hq hpOdd hqOdd
  refine ⟨section13_odd_geom_quotient hp hpOdd hqOdd, ?_, ?_⟩
  · intro hpmod
    exact section13_geom_quotient_dvd_of_mod_eq_one hp hq hpmod
  · intro hpmod_ne
    exact ⟨section13_geom_quotient_coprime_p_sub_one_of_mod_ne_one hp hq hpmod_ne,
      fun hxpos hxdvd =>
        section13_divisor_geom_quotient_mod_eq_one hp hq hpmod_ne hxpos hxdvd⟩
end CFSG.Section13
