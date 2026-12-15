/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S38/ActionMain.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.FeitThompson.OddOrderTheorem
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Centralizer
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.Walter.Bender1970.S38.AbelianNormal
public import CFSG.Walter.Bender1970.S38.Action
public import CFSG.Walter.Bender1970.S38.Omega
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Associated
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Defs
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.Subfield.Basic
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Hom.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.Submonoid.Units
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Chebyshev
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Rat
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.EReal.Inv
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Fintype.Lattice
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Notation
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixedPoints
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.Ring
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Dual.Defs
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Norm.Defs
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ComputeDegree
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Monotonicity.Lemmas
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop

public section

namespace CFSG.Walter

variable {A Y : Type*} [CommGroup A] [Group Y]

theorem omegaCenter_ne_bot [Finite Y] {p : ℕ} (hp : p.Prime) {D : Subgroup Y}
    (hDp : IsPGroup p D) (hD : D ≠ ⊥) : omegaCenter p D ≠ ⊥ := by
  have : Fact p.Prime := ⟨hp⟩
  have : Nontrivial D := (Subgroup.nontrivial_iff_ne_bot D).mpr hD
  have hZ := hDp.center_nontrivial
  obtain ⟨z, hz1⟩ := exists_ne (1 : Subgroup.center D)
  obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp hDp) (z : D)
  have hk0 : k ≠ 0 := by
    rintro rfl
    rw [pow_zero, orderOf_eq_one_iff] at hk
    exact hz1 (Subtype.ext hk)
  set x : Y := ((z : D) : Y) ^ p ^ (k - 1) with hx
  have hxord : orderOf x = p := by
    have h1 : orderOf ((z : D) : Y) = p ^ k := by rw [Subgroup.orderOf_coe]; exact hk
    rw [hx, orderOf_pow_of_dvd (pow_ne_zero _ hp.ne_zero) (h1 ▸ pow_dvd_pow p (Nat.sub_le k 1)),
      h1, Nat.pow_div (Nat.sub_le k 1) hp.pos, Nat.sub_sub_self (Nat.one_le_iff_ne_zero.mpr hk0),
      pow_one]
  intro hbot
  have hxP : x ∈ omegaCenter p D := by
    refine ⟨D.pow_mem (z : D).2 _, by rw [← hxord, pow_orderOf_eq_one], fun d hd => ?_⟩
    have hzd : ((z : D) : Y) * d = d * (z : D) := by
      have := (Subgroup.mem_center_iff.mp z.2) ⟨d, hd⟩
      exact (congrArg Subtype.val this).symm
    exact (Commute.pow_left hzd _).eq
  rw [hbot, Subgroup.mem_bot] at hxP
  rw [hxP, orderOf_one] at hxord
  exact hp.one_lt.ne hxord

theorem mem_pCore_of_mem_normal_nilpotent [Finite Y] {p : ℕ} (hp : p.Prime) {N : Subgroup Y}
    (hN : N.Normal) (hNnil : Group.IsNilpotent N) {x : Y} (hxN : x ∈ N) {k : ℕ}
    (hx : x ^ p ^ k = 1) : x ∈ CFSG.pCore p Y := by
  have : Fact p.Prime := ⟨hp⟩
  have hxp : IsPGroup p (Subgroup.zpowers (⟨x, hxN⟩ : N)) := by
    have hdvd : Nat.card (Subgroup.zpowers (⟨x, hxN⟩ : N)) ∣ p ^ k := by
      rw [Nat.card_zpowers, Subgroup.orderOf_mk]
      exact orderOf_dvd_of_pow_eq_one hx
    obtain ⟨j, -, hj⟩ := (Nat.dvd_prime_pow hp).mp hdvd
    exact IsPGroup.of_card hj
  obtain ⟨S, hS⟩ := hxp.exists_le_sylow
  have h1 : (⟨x, hxN⟩ : N) ∈ (S : Subgroup N) := hS (Subgroup.mem_zpowers _)
  exact Sylow.map_le_pCore hN hNnil p S ⟨⟨x, hxN⟩, h1, rfl⟩

namespace Bender38Action

variable {ρ : Y →* MulAut A} {W Q : Subgroup A} {X R : Subgroup Y}
  (hD : Bender38Action ρ W Q X R)
include hD

theorem le_fittingSubgroupOf [Finite Y] : R ≤ CFSG.fittingSubgroupOf X := by
  intro r hr
  have hRn : (R.subgroupOf X).Normal := ⟨fun n hn g => by
    rw [Subgroup.mem_subgroupOf] at hn ⊢
    exact hD.conj_mem g g.2 n hn⟩
  have hRnil : Group.IsNilpotent (R.subgroupOf X) := by
    have : IsCyclic R := hD.isCyclic
    have : IsMulCommutative R := IsCyclic.isMulCommutative
    have : Group.IsNilpotent R := CommGroup.isNilpotent
    exact Group.nilpotent_of_mulEquiv (Subgroup.subgroupOfEquivOfLe hD.le_X).symm
  have h1 : R.subgroupOf X ≤ CFSG.fittingSubgroup X := by
    rw [CFSG.fitting_eq_sup_pCore]
    exact CFSG.normal_nilpotent_le_sup_pCore hRn hRnil
  exact ⟨⟨r, hD.le_X hr⟩, h1 hr, rfl⟩

theorem pCore_inf_ne_bot [Finite A] [Finite Y] (hne : ¬ (Nat.card W = 2 ∧ Nat.card Q = 4))
    {p : ℕ} (hp : p.Prime) (hU : CFSG.pCore p Y ≠ ⊥) : CFSG.pCore p Y ⊓ X ≠ ⊥ := by
  intro hUX
  apply hne
  have : Fact p.Prime := ⟨hp⟩
  set U := CFSG.pCore p Y with hUdef
  set N := U ⊓ Subgroup.centralizer (U : Set Y) with hN
  have hUn : U.Normal := CFSG.pCore_normal
  refine hD.card_eq_of_abelian_normal (N := N) ?_ ?_ ?_ ?_
  ·
    have : Nontrivial U := (Subgroup.nontrivial_iff_ne_bot U).mpr hU
    have hZ := (CFSG.pCore_isPGroup (p := p) (G := Y)).center_nontrivial
    obtain ⟨z, hz1⟩ := exists_ne (1 : Subgroup.center U)
    intro hbot
    have hzN : ((z : U) : Y) ∈ N := by
      refine ⟨(z : U).2, Subgroup.mem_centralizer_iff.mpr fun u hu => ?_⟩
      have := (Subgroup.mem_center_iff.mp z.2) ⟨u, hu⟩
      exact congrArg Subtype.val this
    rw [hbot, Subgroup.mem_bot] at hzN
    exact hz1 (Subtype.ext (Subtype.ext hzN))
  ·
    refine ⟨⟨fun a b => Subtype.ext ?_⟩⟩
    exact Subgroup.mem_centralizer_iff.mp b.2.2 a a.2.1
  ·
    have : (Subgroup.centralizer (U : Set Y)).Normal := inferInstance
    exact inferInstance
  · rw [eq_bot_iff]
    intro x hx
    have : x ∈ U ⊓ X := ⟨hx.1.1, hx.2⟩
    rwa [hUX] at this

theorem pCore_le [Finite A] [Finite Y] (hne : ¬ (Nat.card W = 2 ∧ Nat.card Q = 4))
    {p : ℕ} (hp : p.Prime) : CFSG.pCore p Y ≤ X := by
  classical
  have : Fact p.Prime := ⟨hp⟩
  set U := CFSG.pCore p Y with hUdef
  have hUn : U.Normal := CFSG.pCore_normal
  have hUp : IsPGroup p U := CFSG.pCore_isPGroup
  by_cases hU : U = ⊥
  · rw [hU]
    exact bot_le
  have hUX := hD.pCore_inf_ne_bot hne hp hU
  set F₀ := CFSG.fittingSubgroupOf X with hF₀
  have hF₀X : F₀ ≤ X := CFSG.fittingSubgroupOf_le X
  have hF₀nil : Group.IsNilpotent F₀ := CFSG.fittingSubgroupOf_isNilpotent X
  have hRF₀ : R ≤ F₀ := hD.le_fittingSubgroupOf
  set D := (CFSG.pCore p X).map X.subtype with hDdef
  have hDp : IsPGroup p D := CFSG.pCore_isPGroup.map X.subtype
  have hDF : D ≤ F₀ := by
    refine Subgroup.map_mono ?_
    rw [CFSG.fitting_eq_sup_pCore]
    exact CFSG.normal_nilpotent_le_sup_pCore CFSG.pCore_normal CFSG.pCore_isNilpotent
  have hDX : D ≤ X := hDF.trans hF₀X
  have hpelem : ∀ x ∈ F₀, ∀ k : ℕ, x ^ p ^ k = 1 → x ∈ D := by
    rintro _ ⟨x, hx, rfl⟩ k hk
    have hk' : x ^ p ^ k = 1 := Subtype.ext (by simpa using hk)
    exact ⟨x, mem_pCore_of_mem_normal_nilpotent hp CFSG.fittingSubgroup_normal
      CFSG.fittingSubgroup_nilpotent hx hk', rfl⟩
  have hUXD : U ⊓ X ≤ D := by
    rintro u ⟨huU, huX⟩
    have hUn' : (U.subgroupOf X).Normal := hUn.subgroupOf X
    have hUp' : IsPGroup p (U.subgroupOf X) := fun g => by
      obtain ⟨k, hk⟩ := hUp ⟨((g : X) : Y), g.2⟩
      exact ⟨k, Subtype.ext (Subtype.ext (by simpa using congrArg Subtype.val hk))⟩
    have hUnil : Group.IsNilpotent (U.subgroupOf X) := hUp'.isNilpotent
    obtain ⟨k, hk⟩ := hUp ⟨u, huU⟩
    have hk' : (⟨u, huX⟩ : X) ^ p ^ k = 1 := Subtype.ext (by simpa using hk)
    exact ⟨⟨u, huX⟩, mem_pCore_of_mem_normal_nilpotent hp hUn' hUnil
      (show (⟨u, huX⟩ : X) ∈ U.subgroupOf X from huU) hk', rfl⟩
  have hDne : D ≠ ⊥ := fun h => hUX (le_bot_iff.mp (h ▸ hUXD))
  have hP := omegaCenter_ne_bot hp hDp hDne
  by_contra hUle
  have hUD : ¬ U ≤ D := fun h => hUle (h.trans hDX)
  set E := D ⊔ U with hE
  have hEp : IsPGroup p E := hDp.to_sup_of_normal_right hUp
  have hEnil : Group.IsNilpotent E := hEp.isNilpotent
  set H := D.subgroupOf E with hH
  have hHlt : H < ⊤ := by
    rw [lt_top_iff_ne_top]
    intro h
    apply hUD
    intro u hu
    have : (⟨u, (le_sup_right : U ≤ E) hu⟩ : E) ∈ H := h ▸ Subgroup.mem_top _
    exact this
  obtain ⟨u, hu, huH⟩ := IsConcreteLE.exists_of_lt (Group.normalizerCondition_of_isNilpotent H hHlt)
  have hnorm : ∀ g ∈ Subgroup.normalizer (H : Set E), ∀ d ∈ D, (g : Y) * d * (g : Y)⁻¹ ∈ D := by
    intro g hg d hd
    have h1 := (Subgroup.mem_normalizer_iff.mp hg ⟨d, (le_sup_left : D ≤ E) hd⟩).mp hd
    exact h1
  have hu1 : ∀ d ∈ D, (u : Y) * d * (u : Y)⁻¹ ∈ D := hnorm u hu
  have hu2 : ∀ d ∈ D, (u : Y)⁻¹ * d * (u : Y) ∈ D := by
    intro d hd
    have h1 := hnorm u⁻¹ (Subgroup.inv_mem _ hu) d hd
    simpa using h1
  have huX : (u : Y) ∈ X := hD.mem_X_of_normalizes hF₀X hRF₀ hF₀nil hp hDF hDp hpelem hP
    (fun z hz => conj_mem_omegaCenter hu1 hu2 hz)
  have huE : (u : Y) ∈ ((D ⊔ U : Subgroup Y) : Set Y) := u.2
  rw [Subgroup.mul_normal] at huE
  obtain ⟨d, hd, u', hu', hdu⟩ := huE
  have hu'X : u' ∈ X := by
    have : u' = d⁻¹ * u := by rw [← hdu]; group
    rw [this]
    exact X.mul_mem (X.inv_mem (hDX hd)) huX
  have hu'D : u' ∈ D := hUXD ⟨hu', hu'X⟩
  exact huH (show (u : Y) ∈ D by rw [← hdu]; exact D.mul_mem hd hu'D)

theorem card_eq_of_ne_top [Finite A] [Finite Y] (hXY : X ≠ ⊤) :
    Nat.card W = 2 ∧ Nat.card Q = 4 := by
  classical
  by_contra hne
  have hFY : CFSG.fittingSubgroup Y ≤ X := by
    rw [CFSG.fitting_eq_sup_pCore]
    exact iSup_le fun p => hD.pCore_le hne (Nat.prime_of_mem_primeFactors p.1.2)
  have hF₀X : CFSG.fittingSubgroupOf X ≤ X := CFSG.fittingSubgroupOf_le X
  have hF₀nil := CFSG.fittingSubgroupOf_isNilpotent X
  have hRF₀ := hD.le_fittingSubgroupOf
  have hFYF₀ : CFSG.fittingSubgroup Y ≤ CFSG.fittingSubgroupOf X :=
    CFSG.le_fittingSubgroupOf_of_normal_nilpotent hFY CFSG.fittingSubgroup_normal
      CFSG.fittingSubgroup_nilpotent
  have hsolv : Group.IsSolvable Y := CFSG.FeitThompson.isSolvable_of_odd_natCard _ hD.odd_card
  have hRFY : R ≤ CFSG.fittingSubgroup Y := by
    intro r hr
    apply CFSG.centralizer_fittingSubgroup_le_fittingSubgroup_of_solvable hsolv
    rw [Subgroup.mem_centralizer_iff]
    intro x hx
    exact hD.commute_of_mem hF₀X hRF₀ hF₀nil (hFYF₀ hx) hr
  obtain ⟨r, hr, hr1⟩ := hD.exists_ne_one
  have hord1 : orderOf r ≠ 1 := fun h => hr1 (orderOf_eq_one_iff.mp h)
  set p := (orderOf r).minFac with hpdef
  have hp : p.Prime := Nat.minFac_prime hord1
  have hord0 : orderOf r ≠ 0 := (isOfFinOrder_of_finite r).orderOf_pos.ne'
  set s := r ^ (orderOf r / p) with hs
  have hsord : orderOf s = p := orderOf_pow_orderOf_div hord0 (Nat.minFac_dvd _)
  set D := CFSG.pCore p Y with hDdef
  have hDp : IsPGroup p D := CFSG.pCore_isPGroup
  have hDF : D ≤ CFSG.fittingSubgroup Y := by
    rw [CFSG.fitting_eq_sup_pCore]
    by_cases hpY : p ∈ (Nat.card Y).primeFactors
    · exact le_iSup_of_le ⟨⟨p, hpY⟩, Finset.mem_attach _ _⟩ le_rfl
    · exfalso
      apply hpY
      refine Nat.mem_primeFactors.mpr ⟨hp, ?_, Nat.card_pos.ne'⟩
      exact hsord ▸ orderOf_dvd_natCard s
  have hpelem : ∀ x ∈ CFSG.fittingSubgroup Y, ∀ k : ℕ, x ^ p ^ k = 1 → x ∈ D :=
    fun x hx k hk => mem_pCore_of_mem_normal_nilpotent hp CFSG.fittingSubgroup_normal
      CFSG.fittingSubgroup_nilpotent hx hk
  have hDne : D ≠ ⊥ := by
    intro h
    have hsD : s ∈ D := hpelem s (hRFY (R.pow_mem hr _)) 1
      (by rw [pow_one, ← hsord, pow_orderOf_eq_one])
    rw [h, Subgroup.mem_bot] at hsD
    rw [hsD, orderOf_one] at hsord
    exact hp.one_lt.ne hsord
  have hP := omegaCenter_ne_bot hp hDp hDne
  have hDn : D.Normal := CFSG.pCore_normal
  apply hXY
  rw [eq_top_iff]
  intro y _
  refine hD.mem_X_of_normalizes hFY hRFY CFSG.fittingSubgroup_nilpotent hp hDF hDp hpelem hP
    fun z hz => conj_mem_omegaCenter (fun d hd => hDn.conj_mem d hd y)
      (fun d hd => by simpa using hDn.conj_mem d hd y⁻¹) hz

end Bender38Action

end CFSG.Walter
