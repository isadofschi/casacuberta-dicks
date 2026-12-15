/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/MinusculeBridgeE.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellEndgame
public import CFSG.Adapters.TauCetiExceptional.BridgeTransport
public import CFSG.Adapters.TauCetiExceptional.Interface
public import CFSG.Adapters.TauCetiExceptional.MinusculeBridge
public import CFSG.Adapters.TauCetiExceptional.MinusculeCellE
public import CFSG.Adapters.TauCetiExceptional.MinusculeClosure
public import CFSG.Adapters.TauCetiExceptional.MinusculeE6
public import CFSG.Adapters.TauCetiExceptional.MinusculeE7
public import CFSG.Adapters.TauCetiExceptional.MinusculeScalar
public import CFSG.Adapters.TauCetiExceptional.MinusculeSignsE
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.ExceptionalQuasisimple
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Form
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.Valid
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.Layer
public import CFSG.LocalAnalysis.ComponentClassification.OddCore
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.TwoResidual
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Dvd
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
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
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.Domain
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Localization.Away.Basic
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
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.HopfAlgebra.HopfIdeal.Basic
public import TauCeti.Algebra.Lie.E6.Minuscule.Generation
public import TauCeti.Algebra.Lie.E7.Minuscule.Carrier
public import TauCeti.Algebra.Lie.E7.Minuscule.Generation
public import TauCeti.Algebra.Lie.Presentation.MinusculeWeightTable.Basic
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Basis.DiagonalTorus.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
public import TauCeti.LinearAlgebra.TensorProduct.Separation
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.GraphTwisted

public noncomputable section

namespace CFSG.TauCetiBridge

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg.Minuscule
  TauCeti BigCell Minuscule

theorem e6Data_excl : ∀ π' : Equiv.Perm (Fin (Tag.rank .E6)),
    (∀ ij : Fin (Tag.rank .E6) × Fin (Tag.rank .E6),
      Tag.cartan .E6 (π' ij.1) (π' ij.2) = Tag.cartan .E6 ij.1 ij.2) →
      (∀ a : Fin e6Data.d, ∃ b : Fin e6Data.d, ∀ j, e6Data.wt b (π' j) = e6Data.wt a j) →
        π' = 1 := by
  decide +kernel

@[expose] def e7Bimp (a b : Bool) : Bool := !a || b

theorem e7Bimp_eq_true (a b : Bool) : e7Bimp a b = true ↔ (a = true → b = true) := by
  cases a <;> simp [e7Bimp]

@[expose] def e7Ok (a b i j : Fin 7) : Bool := Tag.cartanE 7 a b == Tag.cartanE 7 i j

@[expose] def e7SearchB : Bool :=
  (List.finRange 7).all fun y3 => (List.finRange 7).all fun y2 => e7Bimp (e7Ok y3 y2 3 2) <|
  (List.finRange 7).all fun y4 => e7Bimp (e7Ok y3 y4 3 4 && e7Ok y2 y4 2 4) <|
  (List.finRange 7).all fun y1 => e7Bimp (e7Ok y3 y1 3 1 && e7Ok y2 y1 2 1 && e7Ok y4 y1 4 1) <|
  (List.finRange 7).all fun y0 =>
    e7Bimp (e7Ok y2 y0 2 0 && e7Ok y3 y0 3 0 && e7Ok y4 y0 4 0 && e7Ok y1 y0 1 0) <|
  (List.finRange 7).all fun y5 =>
    e7Bimp (e7Ok y4 y5 4 5 && e7Ok y3 y5 3 5 && e7Ok y2 y5 2 5 && e7Ok y1 y5 1 5 &&
      e7Ok y0 y5 0 5) <|
  (List.finRange 7).all fun y6 =>
    e7Bimp (e7Ok y5 y6 5 6 && e7Ok y4 y6 4 6 && e7Ok y3 y6 3 6 && e7Ok y2 y6 2 6 &&
      e7Ok y1 y6 1 6 && e7Ok y0 y6 0 6)
    (y0 == 0 && y1 == 1 && y2 == 2 && y3 == 3 && y4 == 4 && y5 == 5 && y6 == 6)

theorem e7SearchB_eq : e7SearchB = true := by decide +kernel

theorem e7_cartan_search : ∀ y3 y2 : Fin 7, Tag.cartanE 7 y3 y2 = Tag.cartanE 7 3 2 →
    ∀ y4 : Fin 7, Tag.cartanE 7 y3 y4 = Tag.cartanE 7 3 4 ∧
      Tag.cartanE 7 y2 y4 = Tag.cartanE 7 2 4 →
    ∀ y1 : Fin 7, Tag.cartanE 7 y3 y1 = Tag.cartanE 7 3 1 ∧
      Tag.cartanE 7 y2 y1 = Tag.cartanE 7 2 1 ∧ Tag.cartanE 7 y4 y1 = Tag.cartanE 7 4 1 →
    ∀ y0 : Fin 7, Tag.cartanE 7 y2 y0 = Tag.cartanE 7 2 0 ∧
      Tag.cartanE 7 y3 y0 = Tag.cartanE 7 3 0 ∧ Tag.cartanE 7 y4 y0 = Tag.cartanE 7 4 0 ∧
      Tag.cartanE 7 y1 y0 = Tag.cartanE 7 1 0 →
    ∀ y5 : Fin 7, Tag.cartanE 7 y4 y5 = Tag.cartanE 7 4 5 ∧
      Tag.cartanE 7 y3 y5 = Tag.cartanE 7 3 5 ∧ Tag.cartanE 7 y2 y5 = Tag.cartanE 7 2 5 ∧
      Tag.cartanE 7 y1 y5 = Tag.cartanE 7 1 5 ∧ Tag.cartanE 7 y0 y5 = Tag.cartanE 7 0 5 →
    ∀ y6 : Fin 7, Tag.cartanE 7 y5 y6 = Tag.cartanE 7 5 6 ∧
      Tag.cartanE 7 y4 y6 = Tag.cartanE 7 4 6 ∧ Tag.cartanE 7 y3 y6 = Tag.cartanE 7 3 6 ∧
      Tag.cartanE 7 y2 y6 = Tag.cartanE 7 2 6 ∧ Tag.cartanE 7 y1 y6 = Tag.cartanE 7 1 6 ∧
      Tag.cartanE 7 y0 y6 = Tag.cartanE 7 0 6 →
    y0 = 0 ∧ y1 = 1 ∧ y2 = 2 ∧ y3 = 3 ∧ y4 = 4 ∧ y5 = 5 ∧ y6 = 6 := by
  have h := e7SearchB_eq
  simp only [e7SearchB, List.all_eq_true, List.mem_finRange, forall_const, e7Bimp_eq_true,
    Bool.and_eq_true, beq_iff_eq, e7Ok, and_assoc] at h
  exact h

theorem e7_cartan_rigid (π' : Equiv.Perm (Fin (Tag.rank .E7)))
    (h : ∀ ij : Fin (Tag.rank .E7) × Fin (Tag.rank .E7),
      Tag.cartan .E7 (π' ij.1) (π' ij.2) = Tag.cartan .E7 ij.1 ij.2) : π' = 1 := by
  have h7 : ∀ i j : Fin 7, Tag.cartanE 7 (π' i) (π' j) = Tag.cartanE 7 i j :=
    fun i j => h (i, j)
  obtain ⟨h0, h1, h2, h3, h4, h5, h6⟩ := e7_cartan_search _ _ (h7 3 2)
    _ ⟨h7 3 4, h7 2 4⟩ _ ⟨h7 3 1, h7 2 1, h7 4 1⟩
    _ ⟨h7 2 0, h7 3 0, h7 4 0, h7 1 0⟩
    _ ⟨h7 4 5, h7 3 5, h7 2 5, h7 1 5, h7 0 5⟩
    _ ⟨h7 5 6, h7 4 6, h7 3 6, h7 2 6, h7 1 6, h7 0 6⟩
  have hcases : ∀ i : Fin 7, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 := by
    decide
  refine Equiv.ext fun i => ?_
  rw [Equiv.Perm.one_apply]
  rcases hcases i with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

theorem e7Data_excl : ∀ π' : Equiv.Perm (Fin (Tag.rank .E7)),
    (∀ ij : Fin (Tag.rank .E7) × Fin (Tag.rank .E7),
      Tag.cartan .E7 (π' ij.1) (π' ij.2) = Tag.cartan .E7 ij.1 ij.2) →
      (∀ a : Fin e7Data.d, ∃ b : Fin e7Data.d, ∀ j, e7Data.wt b (π' j) = e7Data.wt a j) →
        π' = 1 :=
  fun π' h _ => e7_cartan_rigid π' h

theorem untwistedBridge_E6
    : UntwistedBridge .E6 LieTypeIndex.E6 := by
  intro q hv hp2 K _ _ hK
  have hq : ValidLieTypeIndex.fieldOrder ⟨_, hv⟩ = q.card := LieTypeIndex.fieldOrder_E6 q
  have hfin : ∀ d : ValidLieTypeIndex, Finite d.fixedField := fun _ => inferInstance
  have := hfin ⟨_, hv⟩
  have : IsAlgClosure (ValidLieTypeIndex.fixedField ⟨_, hv⟩)
      (ValidLieTypeIndex.Closure ⟨_, hv⟩) := by
    rw [ValidLieTypeIndex.fixedField_def]
    exact isAlgClosure_frobeniusFixedSubfield _
  have hFr : ∀ c, (ValidLieTypeIndex.frobeniusEquiv ⟨_, hv⟩).toRingHom c =
      c ^ Nat.card (ValidLieTypeIndex.fixedField ⟨_, hv⟩) := fun c => by
    rw [ValidLieTypeIndex.card_fixedField]
    exact ValidLieTypeIndex.frobeniusEquiv_apply _ c
  have hodd : Odd (Nat.card (ValidLieTypeIndex.fixedField ⟨_, hv⟩)) := by
    rw [ValidLieTypeIndex.card_fixedField, hq, PrimePower.card_def]
    exact (q.prime_p.odd_of_ne_two hp2).pow
  have hp2' : ValidLieTypeIndex.characteristic ⟨_, hv⟩ ≠ 2 := by
    rw [show ValidLieTypeIndex.characteristic ⟨_, hv⟩ = q.p from LieTypeIndex.characteristic_E6 q]
    exact hp2
  obtain ⟨e⟩ := nonempty_fixedPointCandidate_equiv e6Match.lab
    (ValidLieTypeIndex.Closure ⟨_, hv⟩) e6Data_valid posDef_cartan_E6 e6Signs_check
    (E6Minuscule.points _) (fun z hz P hP => e6_evalMat_eq_zero P hP _ z hz)
    (fun _ c => e6_toMat_mem_points _ ⟨_, e6Data_valid.xu_mem _ _ c⟩)
    (fun _ c => e6_toMat_mem_points _ ⟨_, e6Data_valid.xu_mem _ _ c⟩)
    e6Data_dominant e6Data_degOrdered (by decide) e6Data_excl (by decide) hp2'
    (TypeE6LieIndex.steinberg ⟨⟨_, hv⟩, by simp⟩)
    (ValidLieTypeIndex.frobeniusEquiv ⟨_, hv⟩).toRingHom
    (fun z r s => (TypeE6LieIndex.coe_steinberg_apply ⟨⟨_, hv⟩, by simp⟩ z r s).trans
      (ValidLieTypeIndex.frobeniusEquiv_apply ⟨_, hv⟩ _).symm)
    (ValidLieTypeIndex.fixedField ⟨_, hv⟩) hodd hFr
    (commutator_adjointGroup_eq e6Data_valid posDef_cartan_E6 e6Signs_check _
      (CFSG.LieType.CurtisTits.isPerfect_e6 _))
  have : Fintype K := Fintype.ofFinite K
  have : Fintype (ValidLieTypeIndex.fixedField ⟨_, hv⟩) := Fintype.ofFinite _
  have hcardK : Fintype.card K = Fintype.card (ValidLieTypeIndex.fixedField ⟨_, hv⟩) := by
    rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card, hK,
      ValidLieTypeIndex.card_fixedField, hq]
  exact ⟨(adjointQuotientCongr (FiniteField.ringEquivOfCardEq hcardK)).trans e.symm⟩

theorem untwistedBridge_E7
    : UntwistedBridge .E7 LieTypeIndex.E7 := by
  intro q hv hp2 K _ _ hK
  have hq : ValidLieTypeIndex.fieldOrder ⟨_, hv⟩ = q.card := LieTypeIndex.fieldOrder_E7 q
  have hfin : ∀ d : ValidLieTypeIndex, Finite d.fixedField := fun _ => inferInstance
  have := hfin ⟨_, hv⟩
  have : IsAlgClosure (ValidLieTypeIndex.fixedField ⟨_, hv⟩)
      (ValidLieTypeIndex.Closure ⟨_, hv⟩) := by
    rw [ValidLieTypeIndex.fixedField_def]
    exact isAlgClosure_frobeniusFixedSubfield _
  have hFr : ∀ c, (ValidLieTypeIndex.frobeniusEquiv ⟨_, hv⟩).toRingHom c =
      c ^ Nat.card (ValidLieTypeIndex.fixedField ⟨_, hv⟩) := fun c => by
    rw [ValidLieTypeIndex.card_fixedField]
    exact ValidLieTypeIndex.frobeniusEquiv_apply _ c
  have hodd : Odd (Nat.card (ValidLieTypeIndex.fixedField ⟨_, hv⟩)) := by
    rw [ValidLieTypeIndex.card_fixedField, hq, PrimePower.card_def]
    exact (q.prime_p.odd_of_ne_two hp2).pow
  have hp2' : ValidLieTypeIndex.characteristic ⟨_, hv⟩ ≠ 2 := by
    rw [show ValidLieTypeIndex.characteristic ⟨_, hv⟩ = q.p from LieTypeIndex.characteristic_E7 q]
    exact hp2
  obtain ⟨e⟩ := nonempty_fixedPointCandidate_equiv e7Match.lab
    (ValidLieTypeIndex.Closure ⟨_, hv⟩) e7Data_valid posDef_cartan_E7 e7Signs_check
    (E7Minuscule.points _) (fun z hz P hP => e7_evalMat_eq_zero P hP _ z hz)
    (fun _ c => e7_toMat_mem_points _ ⟨_, e7Data_valid.xu_mem _ _ c⟩)
    (fun _ c => e7_toMat_mem_points _ ⟨_, e7Data_valid.xu_mem _ _ c⟩)
    e7Data_dominant e7Data_degOrdered (by decide) e7Data_excl (by decide) hp2'
    (TypeE7LieIndex.steinberg ⟨⟨_, hv⟩, by simp⟩)
    (ValidLieTypeIndex.frobeniusEquiv ⟨_, hv⟩).toRingHom
    (fun z r s => (TypeE7LieIndex.coe_steinberg_apply ⟨⟨_, hv⟩, by simp⟩ z r s).trans
      (ValidLieTypeIndex.frobeniusEquiv_apply ⟨_, hv⟩ _).symm)
    (ValidLieTypeIndex.fixedField ⟨_, hv⟩) hodd hFr
    (commutator_adjointGroup_eq e7Data_valid posDef_cartan_E7 e7Signs_check _
      (CFSG.LieType.CurtisTits.isPerfect_e7 _))
  have : Fintype K := Fintype.ofFinite K
  have : Fintype (ValidLieTypeIndex.fixedField ⟨_, hv⟩) := Fintype.ofFinite _
  have hcardK : Fintype.card K = Fintype.card (ValidLieTypeIndex.fixedField ⟨_, hv⟩) := by
    rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card, hK,
      ValidLieTypeIndex.card_fixedField, hq]
  exact ⟨(adjointQuotientCongr (FiniteField.ringEquivOfCardEq hcardK)).trans e.symm⟩

end CFSG.TauCetiBridge
