/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/Lemma27QuotientIndex.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem4_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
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
import Mathlib.Algebra.Group.Subgroup.Ker

namespace CFSG
end CFSG
open CFSG

/-!
# Quotient index-parity infrastructure for Lemma 2.7

Generic Noether/cardinality helpers used to reduce divisibility-by-four of
subgroup indices to the D-group quotient models: image cardinality, index
decomposition across a surjective homomorphism, odd-kernel two-part
preservation, and the trivial-kernel embedding bound.
-/

namespace CFSG.GorensteinWalter

universe u

noncomputable section

open scoped Pointwise

/-! ## Quotient index-parity infrastructure for the D-group cases -/

/-- Noether's first isomorphism theorem, in cardinal form: for a subgroup
`K` of `G`, `|K| = |K.map f| * |K ⊓ f.ker|`. -/
public theorem card_map_eq_card_mul_card_ker
    {G : Type u} [Group G] [Finite G] {H : Type u} [Group H] [Finite H]
    (f : G →* H) (K : Subgroup G) :
    Nat.card (↥K) =
      Nat.card (↥(K.map f)) * Nat.card (↥(K ⊓ f.ker)) := by
  classical
  let kerK : Subgroup (↥K) := (K ⊓ f.ker).subgroupOf K
  have hkerK : kerK = (f.comp K.subtype).ker := by
    ext x
    simp [kerK, MonoidHom.mem_ker, Subgroup.mem_subgroupOf]
  have : kerK.Normal := by
    rw [hkerK]
    infer_instance
  have hrange : (f.comp K.subtype).range = K.map f := by
    ext y
    simp [MonoidHom.mem_range, Subgroup.mem_map]
  have h1 : (↥K) ⧸ kerK ≃* (↥K) ⧸ (f.comp K.subtype).ker :=
    QuotientGroup.quotientMulEquivOfEq hkerK
  have h2 : (↥K) ⧸ (f.comp K.subtype).ker ≃* (f.comp K.subtype).range :=
    QuotientGroup.quotientKerEquivRange (f.comp K.subtype)
  have h3 : (f.comp K.subtype).range ≃* K.map f :=
    MulEquiv.subgroupCongr hrange
  have hiso : Nonempty ((↥K) ⧸ kerK ≃* K.map f) :=
    ⟨h1.trans (h2.trans h3)⟩
  have hcard : Nat.card (↥K) =
      Nat.card ((↥K) ⧸ kerK) * Nat.card (↥kerK) := by
    rw [← kerK.index_mul_card, Subgroup.index_eq_card]
  have eKer : kerK ≃* ↥(K ⊓ f.ker) := by
    dsimp [kerK]
    exact Subgroup.subgroupOfEquivOfLe (H := K ⊓ f.ker) (K := K) inf_le_left
  have hcardKer : Nat.card (↥kerK) = Nat.card (↥(K ⊓ f.ker)) :=
    Nat.card_congr eKer.toEquiv
  calc
    Nat.card (↥K) = Nat.card ((↥K) ⧸ kerK) * Nat.card (↥kerK) := hcard
    _ = Nat.card (↥(K.map f)) * Nat.card (↥kerK) := by
      rw [Nat.card_congr hiso.some.toEquiv]
    _ = Nat.card (↥(K.map f)) * Nat.card (↥(K ⊓ f.ker)) := by
      rw [hcardKer]

/-- Index of a subgroup in terms of its image and its intersection with the
kernel of a surjective homomorphism:
`N.index = (N.map f).index * [f.ker : N ⊓ f.ker]`. -/
public theorem index_eq_index_map_mul_index_inf_ker
    {G : Type u} [Group G] [Finite G] {H : Type u} [Group H] [Finite H]
    (f : G →* H) (hf : Function.Surjective f) (N : Subgroup G) :
    N.index = (N.map f).index *
      ((N ⊓ f.ker).subgroupOf f.ker).index := by
  classical
  let Kidx := ((N ⊓ f.ker).subgroupOf f.ker).index
  have hcardN : Nat.card (↥N) =
      Nat.card (↥(N.map f)) * Nat.card (↥(N ⊓ f.ker)) :=
    card_map_eq_card_mul_card_ker f N
  have hcardG : Nat.card G = Nat.card H * Nat.card (↥(f.ker)) := by
    have h := (f.ker).index_mul_card
    rw [Subgroup.index_ker, MonoidHom.range_eq_top.mpr hf] at h
    simpa [Nat.card_eq_fintype_card] using h.symm
  have hprodN : N.index * Nat.card (↥N) = Nat.card G := N.index_mul_card
  have hprodNQ : (N.map f).index * Nat.card (↥(N.map f)) = Nat.card H :=
    (N.map f).index_mul_card
  have eNK : (N ⊓ f.ker).subgroupOf f.ker ≃* ↥(N ⊓ f.ker) :=
    Subgroup.subgroupOfEquivOfLe (H := N ⊓ f.ker) (K := f.ker) inf_le_right
  have hcardNK : Nat.card (↥((N ⊓ f.ker).subgroupOf f.ker)) =
      Nat.card (↥(N ⊓ f.ker)) := Nat.card_congr eNK.toEquiv
  have hprodNK : Kidx * Nat.card (↥(N ⊓ f.ker)) = Nat.card (↥(f.ker)) := by
    calc
      Kidx * Nat.card (↥(N ⊓ f.ker))
          = ((N ⊓ f.ker).subgroupOf f.ker).index *
              Nat.card (↥((N ⊓ f.ker).subgroupOf f.ker)) := by
            rw [hcardNK]
      _ = Nat.card (↥(f.ker)) := ((N ⊓ f.ker).subgroupOf f.ker).index_mul_card
  have hmul : N.index * Nat.card (↥N) =
      ((N.map f).index * Kidx) * Nat.card (↥N) := by
    calc
      N.index * Nat.card (↥N) = Nat.card G := hprodN
      _ = Nat.card H * Nat.card (↥(f.ker)) := hcardG
      _ = (N.map f).index * Nat.card (↥(N.map f)) *
          (Kidx * Nat.card (↥(N ⊓ f.ker))) := by
        rw [hprodNQ, hprodNK]
      _ = ((N.map f).index * Kidx) *
          (Nat.card (↥(N.map f)) * Nat.card (↥(N ⊓ f.ker))) := by ring
      _ = ((N.map f).index * Kidx) * Nat.card (↥N) := by
        rw [← hcardN]
  exact Nat.eq_of_mul_eq_mul_right (Nat.card_pos (α := N)) hmul

/-- If a normal kernel has odd order, a subgroup of order divisible by four
has image of order divisible by four. -/
public theorem card_dvd_four_of_map_odd_kernel
    {G : Type u} [Group G] [Finite G] {H : Type u} [Group H] [Finite H]
    (f : G →* H) (N : Subgroup G)
    (hkerOdd : Odd (Nat.card (↥(f.ker))))
    (h4 : 4 ∣ Nat.card (↥N)) :
    4 ∣ Nat.card (↥(N.map f)) := by
  classical
  have hcardN : Nat.card (↥N) =
      Nat.card (↥(N.map f)) * Nat.card (↥(N ⊓ f.ker)) :=
    card_map_eq_card_mul_card_ker f N
  have hNKodd : Odd (Nat.card (↥(N ⊓ f.ker))) := by
    exact Odd.of_dvd_nat hkerOdd (Subgroup.card_dvd_of_le inf_le_right)
  have hcop2 : Nat.Coprime 2 (Nat.card (↥(N ⊓ f.ker))) :=
    Nat.coprime_two_left.mpr hNKodd
  have hcop4 : Nat.Coprime 4 (Nat.card (↥(N ⊓ f.ker))) := by
    simpa using (Nat.coprime_pow_left_iff (by norm_num : 0 < 2) 2
      (Nat.card (↥(N ⊓ f.ker)))).2 hcop2
  have h4' : 4 ∣ Nat.card (↥(N.map f)) * Nat.card (↥(N ⊓ f.ker)) := by
    rwa [← hcardN]
  exact hcop4.dvd_of_dvd_mul_left (by simpa [mul_comm] using h4')

/-- Divisibility by four of an index is decided in the quotient by an odd
normal kernel. -/
public theorem index_not_dvd_four_of_quotient_index_not_dvd_four
    {G : Type u} [Group G] [Finite G] {H : Type u} [Group H] [Finite H]
    (f : G →* H) (hf : Function.Surjective f) (N : Subgroup G)
    (hkerOdd : Odd (Nat.card (↥(f.ker))))
    (hnot4Q : ¬ 4 ∣ (N.map f).index) :
    ¬ 4 ∣ N.index := by
  classical
  have hidx : N.index = (N.map f).index *
      ((N ⊓ f.ker).subgroupOf f.ker).index :=
    index_eq_index_map_mul_index_inf_ker f hf N
  intro h4N
  have h4N' : 4 ∣ (N.map f).index *
      ((N ⊓ f.ker).subgroupOf f.ker).index := by
    rwa [← hidx]
  have hKidOdd : Odd ((N ⊓ f.ker).subgroupOf f.ker).index := by
    have hmul := ((N ⊓ f.ker).subgroupOf f.ker).index_mul_card
    have hdvd : ((N ⊓ f.ker).subgroupOf f.ker).index ∣
        Nat.card (↥(f.ker)) :=
      ⟨Nat.card (↥((N ⊓ f.ker).subgroupOf f.ker)), hmul.symm⟩
    exact Odd.of_dvd_nat hkerOdd hdvd
  have hcop2 : Nat.Coprime 2 ((N ⊓ f.ker).subgroupOf f.ker).index :=
    Nat.coprime_two_left.mpr hKidOdd
  have hcop4 : Nat.Coprime 4 ((N ⊓ f.ker).subgroupOf f.ker).index := by
    simpa using (Nat.coprime_pow_left_iff (by norm_num : 0 < 2) 2
      ((N ⊓ f.ker).subgroupOf f.ker).index).2 hcop2
  exact hnot4Q (hcop4.dvd_of_dvd_mul_left (by simpa [mul_comm] using h4N'))

/-- If the image of a subgroup under a homomorphism with odd-order kernel has
odd order, a subgroup of order divisible by four meets the kernel in order
divisible by four. -/
public theorem card_dvd_four_of_inf_ker_odd_image
    {G : Type u} [Group G] [Finite G] {H : Type u} [Group H] [Finite H]
    (f : G →* H) (N : Subgroup G)
    (himgOdd : Odd (Nat.card (↥(N.map f))))
    (h4 : 4 ∣ Nat.card (↥N)) :
    4 ∣ Nat.card (↥(N ⊓ f.ker)) := by
  classical
  have hcardN : Nat.card (↥N) =
      Nat.card (↥(N.map f)) * Nat.card (↥(N ⊓ f.ker)) :=
    card_map_eq_card_mul_card_ker f N
  have h4' : 4 ∣ Nat.card (↥(N.map f)) * Nat.card (↥(N ⊓ f.ker)) := by
    rwa [← hcardN]
  have hcop2 : Nat.Coprime 2 (Nat.card (↥(N.map f))) :=
    Nat.coprime_two_left.mpr himgOdd
  have hcop4 : Nat.Coprime 4 (Nat.card (↥(N.map f))) := by
    simpa using (Nat.coprime_pow_left_iff (by norm_num : 0 < 2) 2
      (Nat.card (↥(N.map f)))).2 hcop2
  exact hcop4.dvd_of_dvd_mul_left h4'

/-- If the kernel-side relative index is not divisible by four and the
image-side index is odd, then the ambient index is not divisible by four. -/
public theorem index_not_dvd_four_of_inf_ker_index_not_dvd_four
    {G : Type u} [Group G] [Finite G] {H : Type u} [Group H] [Finite H]
    (f : G →* H) (hf : Function.Surjective f) (N : Subgroup G)
    (himgIndexOdd : Odd ((N.map f).index))
    (hnot4K : ¬ 4 ∣ ((N ⊓ f.ker).subgroupOf f.ker).index) :
    ¬ 4 ∣ N.index := by
  classical
  have hidx : N.index = (N.map f).index *
      ((N ⊓ f.ker).subgroupOf f.ker).index :=
    index_eq_index_map_mul_index_inf_ker f hf N
  intro h4N
  have h4N' : 4 ∣ (N.map f).index *
      ((N ⊓ f.ker).subgroupOf f.ker).index := by
    rwa [← hidx]
  have hcop2 : Nat.Coprime 2 ((N.map f).index) :=
    Nat.coprime_two_left.mpr himgIndexOdd
  have hcop4 : Nat.Coprime 4 ((N.map f).index) := by
    simpa using (Nat.coprime_pow_left_iff (by norm_num : 0 < 2) 2
      ((N.map f).index)).2 hcop2
  exact hnot4K (hcop4.dvd_of_dvd_mul_left h4N')

/-- If a subgroup meets the kernel of a homomorphism trivially, its image has
the same cardinality and is bounded by the codomain. -/
public theorem card_le_of_inf_ker_bot
    {G : Type u} [Group G] [Finite G] {H : Type u} [Group H] [Finite H]
    (f : G →* H) (M : Subgroup G)
    (hbot : M ⊓ f.ker = ⊥) :
    Nat.card (↥M) ≤ Nat.card H := by
  classical
  have hfM : Function.Bijective (f.subgroupMap M) := by
    constructor
    · rw [← MonoidHom.ker_eq_bot_iff]
      rw [Subgroup.ker_subgroupMap M f]
      have hmap : (f.ker.subgroupOf M).map M.subtype = f.ker ⊓ M :=
        Subgroup.subgroupOf_map_subtype (H := f.ker) (K := M)
      have hbot' : (f.ker.subgroupOf M).map M.subtype = ⊥ := by
        rw [hmap]
        simpa [inf_comm] using hbot
      exact (Subgroup.map_eq_bot_iff_of_injective
        (H := f.ker.subgroupOf M) (f := M.subtype) M.subtype_injective).mp hbot'
    · exact f.subgroupMap_surjective M
  have hcard : Nat.card (↥M) = Nat.card (↥(M.map f)) :=
    Nat.card_congr (Equiv.ofBijective (f.subgroupMap M) hfM)
  calc
    Nat.card (↥M) = Nat.card (↥(M.map f)) := hcard
    _ ≤ Nat.card H := by
      simpa [Subgroup.card_top] using
        Subgroup.card_le_of_le (le_top : M.map f ≤ ⊤)


end

end CFSG.GorensteinWalter
