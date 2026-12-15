/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/Lemma27IndexTwo.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem4_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.NormalPComplementQuotientPGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Commute.Units
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.Defs
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Algebra.Module.Defs
public import Mathlib.Algebra.Module.Equiv.Defs
public import Mathlib.Algebra.Module.LinearMap.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Algebra.Module.Submodule.Lattice
public import Mathlib.Algebra.Module.Submodule.Range
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.Algebra.Ring.Defs
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Galois.Basic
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
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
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
public import Mathlib.GroupTheory.Perm.Support
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dimension.FreeAndStrongRankCondition
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Disjoint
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
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PrincipalIdealDomain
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
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Index-two and O²(M)-branch infrastructure for Lemma 2.7

This leaf module owns the generic normal-index-two machinery (sign of the
left regular representation, index-two overgroups, odd-index Sylow
containment) and the closure of the `t ∈ O²(M)` trichotomy cases that only
depend on index parity.  It sits below `Lemma27Infra` so those helpers can be
iterated quickly without rebuilding the whole Section-2 chain.
-/

namespace CFSG.GorensteinWalter

universe u

noncomputable section

open scoped Pointwise

/-! ## The `t ∈ O²(M)` branch: trichotomy infrastructure -/

/-- A Sylow `2`-subgroup lies in every normal odd-index subgroup (generic
version of `Theorem26Core.sylow_le_of_normal_odd_index_local`, kept local to
avoid the `Theorem26 → Lemma22 → ... → Lemma27Infra` import cycle). -/
public theorem sylow_le_of_normal_odd_index_local_27
    {Q : Type u} [Group Q] [Finite Q]
    (L : Subgroup Q) (hLnormal : L.Normal) (hLindex : Odd L.index)
    (P : Sylow 2 Q) : (P : Subgroup Q) ≤ L := by
  let : L.Normal := hLnormal
  let pi : Q →* Q ⧸ L := QuotientGroup.mk' L
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hmapP : IsPGroup 2 ((P : Subgroup Q).map pi) :=
    P.isPGroup.map pi
  rcases IsPGroup.iff_card.mp hmapP with ⟨n, hn⟩
  have hcard_dvd : Nat.card ((P : Subgroup Q).map pi) ∣ Nat.card (Q ⧸ L) :=
    Subgroup.card_subgroup_dvd_card ((P : Subgroup Q).map pi)
  have hquot_odd : Odd (Nat.card (Q ⧸ L)) := by
    simpa only [Subgroup.index_eq_card] using hLindex
  cases n with
  | zero =>
      have hmap_bot : (P : Subgroup Q).map pi = ⊥ := by
        exact Subgroup.eq_bot_of_card_eq
          ((P : Subgroup Q).map pi) (by simpa using hn)
      have hle_ker : (P : Subgroup Q) ≤ pi.ker :=
        (Subgroup.map_eq_bot_iff (H := (P : Subgroup Q)) (f := pi)).mp hmap_bot
      simpa [pi, QuotientGroup.ker_mk'] using hle_ker
  | succ n =>
      have htwo_dvd_map : 2 ∣ Nat.card ((P : Subgroup Q).map pi) := by
        rw [hn]
        exact dvd_pow_self 2 (Nat.succ_ne_zero n)
      exact False.elim
        (hquot_odd.not_two_dvd_nat (htwo_dvd_map.trans hcard_dvd))

/-- An involution of `M` lies in every normal subgroup of odd index, because
that subgroup contains a Sylow `2`-subgroup of `M` containing the involution. -/
public theorem t_mem_N_map_of_index_odd
    {G : Type u} [Group G] [Finite G]
    (M : Subgroup G) {t : G} (htM : t ∈ M) (ht : IsInvolution t)
    {N : Subgroup (↥M)} (hN : N.Normal) (hodd : Odd N.index) :
    t ∈ N.map M.subtype := by
  classical
  let tM : ↥M := ⟨t, htM⟩
  have htp : IsPGroup 2 (Subgroup.zpowers tM) := by
    apply IsPGroup.of_card (n := 1)
    have hord : orderOf tM = 2 := orderOf_eq_prime
      (by apply Subtype.ext; exact ht.2)
      (by intro h; apply ht.1; exact congrArg Subtype.val h)
    simp [Nat.card_zpowers, hord]
  obtain ⟨P, hTleP⟩ := IsPGroup.exists_le_sylow (G := ↥M) (p := 2) htp
  have hPleN : (P : Subgroup (↥M)) ≤ N :=
    sylow_le_of_normal_odd_index_local_27 N hN hodd P
  exact Subgroup.mem_map.mpr
    ⟨tM, hPleN (hTleP (Subgroup.mem_zpowers tM)), rfl⟩

/-- The odd core of a subgroup has odd order. -/
public theorem odd_card_oddCoreOf
    {G : Type u} [Group G] [Finite G] (M : Subgroup G) :
    Odd (Nat.card (↥(oddCoreOf M))) := by
  have hcard : Nat.card (↥(oddCoreOf M)) =
      Nat.card (↥(pPrimeCore 2 (↥M))) := by
    unfold oddCoreOf
    exact Nat.card_congr
      (Subgroup.equivMapOfInjective (pPrimeCore 2 (↥M)) M.subtype
        M.subtype_injective).toEquiv.symm
  rw [hcard]
  exact Nat.coprime_two_left.mp (pPrimeCore_coprime_card (p := 2) (G := ↥M))

/-- An involution cannot lie in a subgroup of odd order. -/
public theorem not_mem_odd_order_subgroup_of_involution
    {G : Type u} [Group G] [Finite G]
    {t : G} (ht : IsInvolution t) {H : Subgroup G}
    (hodd : Odd (Nat.card (↥H))) :
    t ∉ H := by
  intro htH
  have hord2 : orderOf t ∣ 2 :=
    (orderOf_dvd_iff_pow_eq_one (x := t) (n := 2)).2 ht.2
  have hordH : orderOf t ∣ Nat.card (↥H) :=
    Subgroup.orderOf_dvd_natCard H htH
  have hdvd : orderOf t ∣ (2 : ℕ).gcd (Nat.card (↥H)) :=
    Nat.dvd_gcd hord2 hordH
  have hgcd : (2 : ℕ).gcd (Nat.card (↥H)) = 1 := by
    simpa [Nat.gcd_comm] using hodd.coprime_two_left.gcd_eq_one
  have ht1 : t = 1 :=
    (orderOf_eq_one_iff).mp (Nat.dvd_one.mp (by simpa [hgcd] using hdvd))
  exact ht.1 ht1

/-- If `M/O₂'(M)` is a `2`-group (the normal-`2`-complement situation), then
`O²(M) ≤ O₂'(M)`.  Combined with the oddness of `O₂'(M)`, this makes the
`t ∈ O²(M)` branch contradictory in the index-four trichotomy case. -/
public theorem twoResidualOf_le_oddCoreOf_of_normalPComplement
    {G : Type u} [Group G] [Finite G]
    (M : Subgroup G)
    (hNPC : Glauberman.NormalPComplement 2 (↥M)) :
    twoResidualOf M ≤ oddCoreOf M := by
  classical
  have hQ : IsPGroup 2 ((↥M) ⧸ pPrimeCore 2 (↥M)) :=
    isPGroup_quotient_pPrimeCore_of_normalPComplement hNPC
  rcases IsPGroup.iff_card.mp hQ with ⟨n, hn⟩
  have hidx : (pPrimeCore 2 (↥M)).index = 2 ^ n := by
    rw [Subgroup.index_eq_card, hn]
  have hle := pResidualOf_le_of_normal_index (H := M) (p := 2)
    (N := pPrimeCore 2 (↥M)) (by infer_instance) ⟨n, hidx⟩
  change pResidualOf M 2 ≤ (pPrimeCore 2 (↥M)).map M.subtype
  exact hle

/-- If `M/O₂'(M)` is a `2`-group, then `O²(M) ≤ O₂'(M)`.  This is the
quotient-side variant of `twoResidualOf_le_oddCoreOf_of_normalPComplement`,
used to rule out the two-group quotient in the first two trichotomy cases. -/
public theorem twoResidualOf_le_oddCoreOf_of_isPGroup_quotient
    {G : Type u} [Group G] [Finite G]
    (M : Subgroup G)
    (hQ : IsPGroup 2 ((↥M) ⧸ pPrimeCore 2 (↥M))) :
    twoResidualOf M ≤ oddCoreOf M := by
  classical
  rcases IsPGroup.iff_card.mp hQ with ⟨n, hn⟩
  have hidx : (pPrimeCore 2 (↥M)).index = 2 ^ n := by
    rw [Subgroup.index_eq_card, hn]
  have hle := pResidualOf_le_of_normal_index (H := M) (p := 2)
    (N := pPrimeCore 2 (↥M)) (by infer_instance) ⟨n, hidx⟩
  change pResidualOf M 2 ≤ (pPrimeCore 2 (↥M)).map M.subtype
  exact hle

/-- A finite group of order `2 · odd` has a normal subgroup of index two
(sign of the left regular representation). -/
public theorem exists_normal_index_two_of_card_eq_two_mul_odd
    {G : Type u} [Group G] [Finite G]
    (h2 : 2 ∣ Nat.card G) (hodd : Odd (Nat.card G / 2)) :
    ∃ N : Subgroup G, N.Normal ∧ N.index = 2 := by
  classical
  let : Fintype G := Fintype.ofFinite G
  have h2' : 2 ∣ Fintype.card G := by
    simpa [Nat.card_eq_fintype_card] using h2
  obtain ⟨g, hg2⟩ := exists_prime_orderOf_dvd_card' (G := G) 2 h2
  let σ : Equiv.Perm G := MulAction.toPerm (β := G) g
  have hσ2 : σ ^ 2 = 1 := by
    ext x
    change g * (g * x) = x
    have hg2pow : g ^ 2 = 1 :=
      (orderOf_dvd_iff_pow_eq_one (x := g) (n := 2)).1 (by rw [hg2])
    rw [← mul_assoc, ← pow_two, hg2pow, one_mul]
  have hfix_empty : ∀ x : G, x ∉ Function.fixedPoints σ := by
    intro x hx
    have hx' : g * x = x := by
      exact hx
    have hg1 : g = 1 :=
      mul_right_cancel (a := g) (b := x) (c := 1) (hx'.trans (one_mul x).symm)
    have hgne : g ≠ 1 := by
      intro h
      rw [h] at hg2
      norm_num at hg2
    exact hgne hg1
  have hfix : Function.fixedPoints σ = ∅ := by
    ext x
    constructor
    · intro hx
      exact (hfix_empty x hx).elim
    · intro hx
      simp at hx
  have hfix_card : Fintype.card (Function.fixedPoints σ) = 0 := by simp [hfix]
  have hsign : Equiv.Perm.sign σ = (-1 : ℤˣ) ^ (Nat.card G / 2) := by
    rw [Equiv.Perm.sign_of_pow_two_eq_one hσ2]
    congr 1
    simp [hfix_card, Nat.card_eq_fintype_card]
  have hsignneg : Equiv.Perm.sign σ = (-1 : ℤˣ) := by
    rw [hsign]
    exact hodd.neg_one_pow
  let ρ : G →* ℤˣ := Equiv.Perm.sign.comp (MulAction.toPermHom G G)
  have hρsurj : Function.Surjective ρ := by
    intro u
    rcases Int.units_eq_one_or u with rfl | rfl
    · refine ⟨1, ?_⟩
      simp [ρ, MulAction.toPerm_one]
    · refine ⟨g, ?_⟩
      change Equiv.Perm.sign (MulAction.toPerm (β := G) g) = -1
      simpa [σ] using hsignneg
  have hindex : ρ.ker.index = 2 := by
    rw [Subgroup.index_ker, MonoidHom.range_eq_top.mpr hρsurj]
    simp [Nat.card_eq_fintype_card, Fintype.card_units_int]
  exact ⟨ρ.ker, inferInstance, hindex⟩

/-- If a normal subgroup has index `2 · odd`, its preimage structure gives a
normal index-two overgroup containing it. -/
public theorem exists_normal_index_two_containing_of_index_eq_two_mul_odd
    {A : Type u} [Group A] [Finite A]
    {N : Subgroup A} (hN : N.Normal)
    (h2 : 2 ∣ N.index) (hnot4 : ¬ 4 ∣ N.index) :
    ∃ M₂ : Subgroup A, M₂.Normal ∧ M₂.index = 2 ∧ N ≤ M₂ := by
  classical
  let : N.Normal := hN
  rcases h2 with ⟨m, hm⟩
  have hmodd : Odd m := by
    by_contra hnotodd
    have hEven : Even m := Nat.not_odd_iff_even.mp hnotodd
    rcases hEven with ⟨k, hk⟩
    have h4 : 4 ∣ N.index := by
      rw [hm, hk]
      use k
      ring
    exact hnot4 h4
  let Q : Type u := A ⧸ N
  have hQcard : Nat.card Q = 2 * m := by
    rw [← N.index_eq_card, hm]
  have hQ2 : 2 ∣ Nat.card Q := by
    rw [hQcard]
    exact dvd_mul_right 2 m
  have hQodd : Odd (Nat.card Q / 2) := by
    rw [hQcard]
    rw [Nat.mul_div_right _ (by norm_num : 0 < 2)]
    exact hmodd
  obtain ⟨M2q, hM2qN, hM2qidx⟩ :=
    exists_normal_index_two_of_card_eq_two_mul_odd (G := Q) hQ2 hQodd
  let M₂ : Subgroup A := M2q.comap (QuotientGroup.mk' N)
  have hM₂N : M₂.Normal := by
    dsimp [M₂]
    exact Subgroup.Normal.comap hM2qN (QuotientGroup.mk' N)
  have hM₂idx : M₂.index = 2 := by
    dsimp [M₂]
    rw [Subgroup.index_comap_of_surjective (H := M2q)
      (QuotientGroup.mk'_surjective N)]
    exact hM2qidx
  have hNleM₂ : N ≤ M₂ := by
    intro x hx
    dsimp [M₂]
    have hxq : QuotientGroup.mk' N x = (1 : Q) :=
      (QuotientGroup.eq_one_iff (N := N) (x := x)).mpr hx
    change QuotientGroup.mk' N x ∈ M2q
    rw [hxq]
    exact M2q.one_mem
  exact ⟨M₂, hM₂N, hM₂idx, hNleM₂⟩

/-- Closure of the `t ∈ O²(M)` branch in the trichotomy case with an
index-two but no index-four normal subgroup: the normal subgroup `N` of
index `2 · odd` sits in a normal index-two overgroup containing `O²(M)`,
and odd-index Sylow containment puts `t` inside `N`. -/
public theorem t_mem_N_of_mem_twoResidualOf_of_index_two_part
    {G : Type u} [Group G] [Finite G]
    (M : Subgroup G) {t : G} (htM : t ∈ M) (ht : IsInvolution t)
    (hO2 : t ∈ twoResidualOf M)
    {N : Subgroup (↥M)} (hN : N.Normal) (_h4 : 4 ∣ Nat.card N)
    (hNindex : ¬ 4 ∣ N.index) :
    t ∈ N.map M.subtype := by
  classical
  by_cases hodd : Odd N.index
  · exact t_mem_N_map_of_index_odd M htM ht hN hodd
  · have h2dvd : 2 ∣ N.index := by
      exact even_iff_two_dvd.mp (Nat.not_odd_iff_even.mp hodd)
    rcases exists_normal_index_two_containing_of_index_eq_two_mul_odd
      (A := ↥M) (N := N) hN h2dvd hNindex with
        ⟨M₂, hM₂N, hM₂idx, hNleM₂⟩
    have hO2leM₂ : t ∈ M₂.map M.subtype := by
      have hle := pResidualOf_le_of_normal_index (H := M) (p := 2)
        (N := M₂) hM₂N ⟨1, by simpa using hM₂idx⟩
      exact hle hO2
    let tM : ↥M := ⟨t, htM⟩
    have htM₂ : tM ∈ M₂ := by
      rcases hO2leM₂ with ⟨x, hx, hxval⟩
      have hxeq : x = tM := by
        apply Subtype.ext
        simpa [tM] using hxval
      simpa [hxeq] using hx
    have htM_inv : IsInvolution tM := by
      constructor
      · intro h
        apply ht.1
        exact congrArg Subtype.val h
      · apply Subtype.ext
        exact ht.2
    have hNsub : (N.subgroupOf M₂).Normal := by
      apply (Subgroup.normal_subgroupOf_iff hNleM₂).2
      intro x m hx hm
      exact hN.conj_mem (x : ↥M) hx (m : ↥M)
    have hprod : (N.subgroupOf M₂).index * M₂.index = N.index := by
      change N.relIndex M₂ * M₂.index = N.index
      exact Subgroup.relIndex_mul_index hNleM₂
    have hmodd : Odd ((N.subgroupOf M₂).index) := by
      rcases h2dvd with ⟨m, hm⟩
      have hmodd' : Odd m := by
        by_contra hnotodd
        have hEven : Even m := Nat.not_odd_iff_even.mp hnotodd
        rcases hEven with ⟨k, hk⟩
        have _h4 : 4 ∣ N.index := by
          rw [hm, hk]
          use k
          ring
        exact hNindex _h4
      have hprod' : (N.subgroupOf M₂).index * 2 = 2 * m := by
        calc
          (N.subgroupOf M₂).index * 2 =
              (N.subgroupOf M₂).index * M₂.index := by rw [hM₂idx]
          _ = N.index := hprod
          _ = 2 * m := hm
      have hidx : (N.subgroupOf M₂).index = m :=
        Nat.eq_of_mul_eq_mul_left (by norm_num : 0 < 2)
          (by simpa [mul_comm] using hprod')
      rwa [hidx]
    have hres : tM ∈ (N.subgroupOf M₂).map M₂.subtype :=
      t_mem_N_map_of_index_odd (M := M₂) (t := tM) htM₂ htM_inv hNsub hmodd
    have hmap : (N.subgroupOf M₂).map M₂.subtype = N :=
      Subgroup.map_subgroupOf_eq_of_le hNleM₂
    have htN : tM ∈ N := by
      simpa [hmap] using hres
    exact Subgroup.mem_map.mpr ⟨tM, htN, rfl⟩


end

end CFSG.GorensteinWalter
