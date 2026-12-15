/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LinearAlgebra/LinearGroups/SmallFieldModels.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.LinearSmallCatalog
public import CFSG.Adapters.ProjectiveSpecialLinear
public import CFSG.Assembly.ComponentTypeDefs
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBLinearTwoModelMatrix
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinates
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoGeneralLinear
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib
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
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Nat.Even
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
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.TransferInstance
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
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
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
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Period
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
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.Fin
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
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
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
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
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Measurability.Init
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.FixedPointCandidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Candidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement

public section

namespace CFSG.LinearGroups

open CFSG.ComponentClassification.CatalogueSchreierLinearTwo CFSG.GorensteinWalter Equiv

section Three

theorem translation_one_zmod3 :
    translation (ZMod 3) 1 = swap (some 0) (some 1) * swap (some 1) (some 2) := by
  refine Equiv.ext fun x => ?_
  rcases x with _ | x
  · rfl
  · fin_cases x <;> decide

theorem translation_two_zmod3 :
    translation (ZMod 3) 2 = swap (some 0) (some 2) * swap (some 2) (some 1) := by
  refine Equiv.ext fun x => ?_
  rcases x with _ | x
  · rfl
  · fin_cases x <;> decide

theorem inversion_zmod3 :
    inversion (ZMod 3) = swap none (some 0) * swap (some 1) (some 2) := by
  refine Equiv.ext fun x => ?_
  rcases x with _ | x
  · rw [inversion_none]
    decide
  · rcases (by decide : ∀ y : ZMod 3, y = 0 ∨ y = 1 ∨ y = 2) x with rfl | rfl | rfl
    · rw [inversion_zero]
      decide
    · rw [inversion_nonzero _ _ (by decide), inv_one]
      decide
    · rw [inversion_nonzero _ _ (by decide),
        show (2 : ZMod 3)⁻¹ = 2 from inv_eq_of_mul_eq_one_right (by decide)]
      decide

theorem multiplier_neg_one_zmod3 :
    multiplier (ZMod 3) (-1) = swap (some 1) (some 2) := by
  refine Equiv.ext fun x => ?_
  rcases x with _ | x
  · rfl
  · fin_cases x <;> decide

theorem sign_swap_mul_swap {α : Type*} [DecidableEq α] [Fintype α] {a b c d : α} (hab : a ≠ b)
    (hcd : c ≠ d) : Perm.sign (swap a b * swap c d) = 1 := by
  rw [Perm.sign_mul, Perm.sign_swap hab, Perm.sign_swap hcd]
  decide

theorem coordinateG_zmod3_le_alternatingGroup :
    coordinateG (ZMod 3) ≤ alternatingGroup (Omega (ZMod 3)) := by
  rw [coordinateG, Subgroup.closure_le]
  rintro g (⟨b, rfl⟩ | hg)
  · fin_cases b
    · change translation (ZMod 3) 0 ∈ alternatingGroup _
      have : translation (ZMod 3) 0 = 1 := Equiv.ext fun x => by cases x <;> simp
      rw [this]
      exact one_mem _
    · change translation (ZMod 3) 1 ∈ alternatingGroup _
      rw [Equiv.Perm.mem_alternatingGroup, translation_one_zmod3]
      exact sign_swap_mul_swap (by decide) (by decide)
    · change translation (ZMod 3) 2 ∈ alternatingGroup _
      rw [Equiv.Perm.mem_alternatingGroup, translation_two_zmod3]
      exact sign_swap_mul_swap (by decide) (by decide)
  · rw [Set.mem_singleton_iff] at hg
    rw [hg, SetLike.mem_coe, Equiv.Perm.mem_alternatingGroup, inversion_zmod3]
    exact sign_swap_mul_swap (by decide) (by decide)

theorem coordinateG_zmod3_eq_alternatingGroup :
    coordinateG (ZMod 3) = alternatingGroup (Omega (ZMod 3)) := by
  refine Subgroup.eq_of_le_of_card_ge coordinateG_zmod3_le_alternatingGroup ?_
  rw [← Nat.card_congr (pslEquivCoordinateG (ZMod 3)).toEquiv, nat_card_psl2_zmod3,
    nat_card_alternatingGroup, Nat.card_eq_fintype_card, Fintype.card_option, ZMod.card]
  decide


theorem coordinateD_zmod3_eq_top : coordinateD (ZMod 3) = ⊤ := by
  have hμ : multiplier (ZMod 3) (-1) ∈ coordinateD (ZMod 3) :=
    Subgroup.subset_closure (Or.inr ⟨-1, rfl⟩)
  have hμsign : Perm.sign (multiplier (ZMod 3) (-1)) = -1 := by
    rw [multiplier_neg_one_zmod3, Perm.sign_swap (by decide)]
  have hAlt : alternatingGroup (Omega (ZMod 3)) ≤ coordinateD (ZMod 3) := by
    rw [← coordinateG_zmod3_eq_alternatingGroup]
    exact coordinateG_le_D (ZMod 3)
  rw [eq_top_iff]
  intro g _
  by_cases hg : Perm.sign g = 1
  · exact hAlt (Perm.mem_alternatingGroup.mpr hg)
  · have hg' : Perm.sign g = -1 := (Int.units_eq_one_or g.sign).resolve_left hg
    have hmem : g * (multiplier (ZMod 3) (-1))⁻¹ ∈ coordinateD (ZMod 3) := by
      apply hAlt
      rw [Perm.mem_alternatingGroup, Perm.sign_mul, Perm.sign_inv, hg', hμsign]
      decide
    simpa using (coordinateD (ZMod 3)).mul_mem hmem hμ

theorem coordinateE_zmod3_eq_top : coordinateE (ZMod 3) = ⊤ :=
  eq_top_iff.mpr (coordinateD_zmod3_eq_top ▸ coordinateD_le_E (ZMod 3))

theorem three_element_field_projective_actions :
    Nat.card (Omega (ZMod 3)) = 4 ∧
      coordinateG (ZMod 3) = alternatingGroup (Omega (ZMod 3)) ∧
      coordinateD (ZMod 3) = ⊤ ∧ coordinateE (ZMod 3) = ⊤ ∧
      ∀ (X : Type*) [Fintype X] [DecidableEq X], Fintype.card X = 4 →
        ∀ (H : Type*) [Group H], Nonempty (H ≃* alternatingGroup X) ∨ Nonempty (H ≃* Perm X) →
          ∃ S : Subgroup (Perm (Omega (ZMod 3))), coordinateG (ZMod 3) ≤ S ∧
            S ≤ coordinateE (ZMod 3) ∧ Nonempty (H ≃* S) := by
  have hcard : Nat.card (Omega (ZMod 3)) = 4 := by
    rw [Nat.card_eq_fintype_card, Fintype.card_option, ZMod.card]
  refine ⟨hcard, coordinateG_zmod3_eq_alternatingGroup, coordinateD_zmod3_eq_top,
    coordinateE_zmod3_eq_top, fun X _ _ hX H _ hH => ?_⟩
  have e : X ≃ Omega (ZMod 3) :=
    Fintype.equivOfCardEq (by rw [hX, ← Nat.card_eq_fintype_card, hcard])
  rcases hH with hφ | hφ
  · obtain ⟨φ⟩ := hφ
    refine ⟨coordinateG (ZMod 3), le_rfl, (coordinateG_le_D _).trans (coordinateD_le_E _), ?_⟩
    exact ⟨(φ.trans e.altCongrHom).trans
      (MulEquiv.subgroupCongr coordinateG_zmod3_eq_alternatingGroup.symm)⟩
  · obtain ⟨φ⟩ := hφ
    refine ⟨coordinateE (ZMod 3), (coordinateG_le_D _).trans (coordinateD_le_E _), le_rfl, ?_⟩
    exact ⟨((φ.trans e.permCongrHom).trans Subgroup.topEquiv.symm).trans
      (MulEquiv.subgroupCongr coordinateE_zmod3_eq_top.symm)⟩

end Three

section Five

open CFSG.Assembly CFSG.Assembly.LowTwoRank

theorem five_field_linear_two_alternating_five_model
    (K : Type) [Field K] [Finite K]
    (hK : Nat.card K = 5) :
    Nonempty (Matrix.ProjectiveSpecialLinearGroup (Fin 2) K ≃* alternatingGroup (Fin 5)) ∧
      ∀ (Y : Type) [Group Y], Nonempty (Y ≃* alternatingGroup (Fin 5)) →
        @ComponentType.ClassicalModel Y _ .PSL 2 5 1 ⟨Nat.prime_five⟩ ∧
          ComponentType.OddLieType Y := by
  have hP : ∀ (L : Type) [Field L] [Finite L], Nat.card L = 5 →
      Nonempty (Matrix.ProjectiveSpecialLinearGroup (Fin 2) L ≃* alternatingGroup (Fin 5)) := by
    intro L _ _ hL
    obtain ⟨e⟩ := CFSG.ClassicalModels.nonempty_statedLinearModel_equiv_alternating_five L
      (Or.inr hL)
    exact ⟨(projectiveSpecialLinearGroupEquivStatedProj 2 L).trans e⟩
  refine ⟨hP K hK, fun Y _ ⟨eY⟩ => ?_⟩
  have : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩
  have hGF : Nat.card (GaloisField 5 1) = 5 := by
    rw [GaloisField.card 5 1 one_ne_zero, pow_one]
  obtain ⟨eGF⟩ := hP (GaloisField 5 1) hGF
  have hmodel : ComponentType.ClassicalModel Y .PSL 2 5 1 := by
    refine ⟨?_, ⟨(eY.trans eGF.symm).trans
      (CFSG.ComponentClassification.CatalogueBLinearTwoModel.nativePSLEquivPslModel 5 1)⟩⟩
    show Nat.Prime 5 ∧ 1 ≤ 1 ∧ 2 ≤ 2 ∧ ¬(2 = 2 ∧ (5 ^ 1 = 2 ∨ 5 ^ 1 = 3))
    exact ⟨Nat.prime_five, le_rfl, le_rfl, by norm_num⟩
  exact ⟨hmodel, Or.inl ⟨.PSL, 2, 5, 1, inferInstance, by decide, hmodel⟩⟩

end Five

end CFSG.LinearGroups
