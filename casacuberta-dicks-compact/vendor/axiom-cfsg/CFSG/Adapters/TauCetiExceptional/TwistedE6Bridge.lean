/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/TwistedE6Bridge.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellEndgame
public import CFSG.Adapters.TauCetiExceptional.Interface
public import CFSG.Adapters.TauCetiExceptional.TwistedE6Block
public import CFSG.Adapters.TauCetiExceptional.TwistedE6Carrier
public import CFSG.Adapters.TauCetiExceptional.TwistedIsogeny
public import CFSG.Adapters.TauCetiExceptional.TwistedTransfer
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.TwistedE6NormalForm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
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
public import CFSG.LocalAnalysis.ComponentInitial.BasicFacts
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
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
public import TauCeti.Algebra.Lie.E6.DoubledMinuscule.Generation
public import TauCeti.Algebra.Lie.E6.DoubledMinuscule.IntegralMatrix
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
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.GraphTwisted

public noncomputable section

namespace CFSG.TauCetiBridge.Twisted

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley TauCeti BigCell

variable (q : PrimePower) (hv : (LieTypeIndex.twistedE6 q).Valid)

abbrev e6Index : TypeTwistedE6LieIndex := ⟨⟨_, hv⟩, by simp⟩

abbrev e6Closure : Type := ValidLieTypeIndex.Closure ⟨_, hv⟩

abbrev e6Char : ℕ := ValidLieTypeIndex.characteristic ⟨_, hv⟩

theorem e6Char_eq : e6Char q hv = q.p := LieTypeIndex.characteristic_twistedE6 q

abbrev e6Fr : e6Closure q hv →+* e6Closure q hv :=
  iterateFrobenius (e6Closure q hv) (e6Char q hv) (ValidLieTypeIndex.fieldExponent ⟨_, hv⟩)

theorem graphPermE6_eq (i : Fin 6) : graphPermE6 i = TwistTag.E6.perm i := by
  fin_cases i
  · rw [show ((fun i => i) ⟨0, by decide⟩ : Fin 6) = 0 from rfl, graphPermE6_apply_zero]; rfl
  · rw [show ((fun i => i) ⟨1, by decide⟩ : Fin 6) = 1 from rfl, graphPermE6_apply_one]; rfl
  · rw [show ((fun i => i) ⟨2, by decide⟩ : Fin 6) = 2 from rfl, graphPermE6_apply_two]; rfl
  · rw [show ((fun i => i) ⟨3, by decide⟩ : Fin 6) = 3 from rfl, graphPermE6_apply_three]; rfl
  · rw [show ((fun i => i) ⟨4, by decide⟩ : Fin 6) = 4 from rfl, graphPermE6_apply_four]; rfl
  · rw [show ((fun i => i) ⟨5, by decide⟩ : Fin 6) = 5 from rfl, graphPermE6_apply_five]; rfl

theorem e6_steinberg_rootSubgroupPoints (k : Fin 6 ⊕ Fin 6) (c : e6Closure q hv) :
    (e6Index q hv).steinberg (E6DoubledMinuscule.rootSubgroupPoints k (e6Closure q hv)
        (Multiplicative.ofAdd c)) =
      E6DoubledMinuscule.rootSubgroupPoints (E6DoubledMinuscule.graphRootPerm k) (e6Closure q hv)
        (Multiplicative.ofAdd (e6Fr q hv c)) := by
  rw [TypeTwistedE6LieIndex.steinberg_def, MonoidHom.comp_apply,
    TypeTwistedE6LieIndex.frobenius_def, E6DoubledMinuscule.frobenius_rootSubgroupPoints,
    MulEquiv.coe_toMonoidHom, TypeTwistedE6LieIndex.graphAut_def,
    E6DoubledMinuscule.graphAutomorphismPoints_rootSubgroupPoints, toAdd_ofAdd,
    iterateFrobenius_def]

variable {q hv}

theorem e6_steinberg_u (i : Fin 6) (c : e6Closure q hv) :
    (e6Index q hv).steinberg (E6PushDown.u i c) =
      E6PushDown.u (TwistTag.E6.perm i) (e6Fr q hv c) := by
  rw [E6PushDown.u, e6_steinberg_rootSubgroupPoints, E6DoubledMinuscule.graphRootPerm_inl,
    graphPermE6_eq]

theorem e6_steinberg_v (i : Fin 6) (c : e6Closure q hv) :
    (e6Index q hv).steinberg (E6PushDown.v i c) =
      E6PushDown.v (TwistTag.E6.perm i) (e6Fr q hv c) := by
  rw [E6PushDown.v, e6_steinberg_rootSubgroupPoints, E6DoubledMinuscule.graphRootPerm_inr,
    graphPermE6_eq]

theorem e6_steinberg_surjective : Function.Surjective (e6Index q hv).steinberg := by
  rw [TypeTwistedE6LieIndex.steinberg_def, MonoidHom.coe_comp]
  refine (e6Index q hv).graphAut.surjective.comp ?_
  rw [TypeTwistedE6LieIndex.frobenius_def, E6DoubledMinuscule.frobenius_eq_map]
  set e := RingEquiv.ofBijective _ (bijective_iterateFrobenius (e6Closure q hv) (e6Char q hv)
    (ValidLieTypeIndex.fieldExponent ⟨_, hv⟩))
  intro g
  refine ⟨(E6DoubledMinuscule.pointsPresentation _).map
    (E6DoubledMinuscule.pointsPresentation _) e.symm.toRingHom g, ?_⟩
  have h := congrArg (fun φ => φ g) (GeneralLinear.IntegralPointsPresentation.map_comp
    (E6DoubledMinuscule.pointsPresentation (e6Closure q hv))
    (E6DoubledMinuscule.pointsPresentation (e6Closure q hv))
    (E6DoubledMinuscule.pointsPresentation (e6Closure q hv)) e.symm.toRingHom e.toRingHom)
  simp only [MonoidHom.comp_apply] at h
  rw [show (iterateFrobenius (e6Closure q hv) (e6Char q hv)
      (ValidLieTypeIndex.fieldExponent ⟨_, hv⟩)) = e.toRingHom from rfl, ← h,
    RingEquiv.toRingHom_comp_symm_toRingHom, GeneralLinear.IntegralPointsPresentation.map_id,
    MonoidHom.id_apply]

theorem E6PushDown.isTwistedIsogeny_steinberg
    (P : E6PushDown (e6Closure q hv)) (hp2 : q.p ≠ 2) :
    IsTwistedIsogeny .E6 (e6Closure q hv) (e6Fr q hv) (e6Index q hv).steinberg P.π := by
  have hp2' : e6Char q hv ≠ 2 := by rw [e6Char_eq]; exact hp2
  have h2 : (2 : e6Closure q hv) ≠ 0 := two_ne_zero_of_charP hp2'
  refine (P.blockCarrier h2).isTwistedIsogeny (t := .E6) (p := e6Char q hv) (by decide) hp2'
    P.zeros (e6Index q hv).steinberg (e6Fr q hv) e6_steinberg_u e6_steinberg_v fun k hk => ?_
  apply P.π_eq_one_of_mem_center
  have hc := Subgroup.mem_center_iff.1 ((P.blockCarrier h2).ker_center k hk)
  refine Subgroup.mem_center_iff.2 fun w => ?_
  obtain ⟨w', rfl⟩ := e6_steinberg_surjective w
  exact ((map_mul _ w' k).symm.trans (congrArg (e6Index q hv).steinberg (hc w'))).trans
    (map_mul _ k w')

theorem nonempty_mulEquiv_group_twistedE6
    (P : E6PushDown (e6Closure q hv)) (hp2 : q.p ≠ 2)
    (K : Type) [Field K] [Finite K] (hK : Nat.card K = q.card ^ TwistTag.E6.order)
    (σ : K →+* K) (hσ : ∀ x, σ x = x ^ q.card) :
    Nonempty (CFSG.Blueprint.DerivedCentralQuotient (twistedFixedGroup .E6 K σ) ≃*
      ValidLieTypeIndex.Group ⟨LieTypeIndex.twistedE6 q, hv⟩) := by
  set p := e6Char q hv with hpdef
  set f := ValidLieTypeIndex.fieldExponent ⟨_, hv⟩ with hfdef
  have hq : q.card = p ^ f := by
    rw [← LieTypeIndex.fieldOrder_twistedE6 q]
    exact ValidLieTypeIndex.fieldOrder_eq_characteristic_pow ⟨_, hv⟩
  have hp : p.Prime := Fact.out
  have hf : 1 ≤ f := ValidLieTypeIndex.fieldExponent_pos ⟨_, hv⟩
  have hK' : Nat.card K = (p ^ f) ^ TwistTag.E6.order := by rw [hK, hq]
  have hσ' : ∀ c, σ c = c ^ (p ^ f) := fun c => by rw [hσ, hq]
  have : CharP K p :=
    CFSG.LocalAnalysis.ComponentInitial.finite_field_prime_power_characteristic hp
      (k := f * 2) (by omega) (by rw [hK', pow_mul]; rfl)
  let : Algebra (ZMod p) K := ZMod.algebra K p
  have : Algebra.IsAlgebraic (ZMod p) K := Algebra.IsAlgebraic.of_finite (ZMod p) K
  let ι : K →ₐ[ZMod p] e6Closure q hv := IsAlgClosed.lift
  let : Algebra K (e6Closure q hv) := ι.toRingHom.toAlgebra
  have : IsScalarTower (ZMod p) K (e6Closure q hv) :=
    IsScalarTower.of_algebraMap_eq fun x => (ι.commutes x).symm
  have : Algebra.IsAlgebraic K (e6Closure q hv) :=
    Algebra.IsAlgebraic.tower_top (K := ZMod p) K
  have : IsAlgClosure K (e6Closure q hv) := ⟨inferInstance, inferInstance⟩
  have hFr : ∀ c, e6Fr q hv c = c ^ (p ^ f) := fun c => by rw [iterateFrobenius_def]
  obtain ⟨e⟩ := nonempty_derivedCentralQuotient_equiv (t := .E6) (e6Closure q hv) (e6Fr q hv) hp
    hf hK' hσ' hFr (P.isTwistedIsogeny_steinberg hp2)
  exact ⟨e.symm⟩

theorem twistedBridge_twistedE6_of
    (hP : ∀ (q : PrimePower) (hv : (LieTypeIndex.twistedE6 q).Valid), q.p ≠ 2 →
      E6PushDown (e6Closure q hv)) :
    TwistedBridge .E6 LieTypeIndex.twistedE6 := fun q hv hp2 K _ _ hK σ hσ =>
  nonempty_mulEquiv_group_twistedE6 (hP q hv hp2) hp2 K hK σ hσ

end CFSG.TauCetiBridge.Twisted
