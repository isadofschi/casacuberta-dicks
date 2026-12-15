/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/EvenD4.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: TauCeti `D.TripledWeight` split into `TripledWeight.Basic` + `TripledWeight.Dominance`.

public import CFSG.Adapters.TauCetiExceptional.EvenBlockEndgame
public import CFSG.Adapters.TauCetiExceptional.EvenInterface
public import CFSG.Adapters.TauCetiExceptional.EvenMono
public import CFSG.Adapters.TauCetiExceptional.MinusculeMatch
public import CFSG.Adapters.TauCetiExceptional.TwistedBlock
public import CFSG.Adapters.TauCetiExceptional.TwistedD4Block
public import CFSG.Adapters.TauCetiExceptional.TwistedD4Bridge
public import CFSG.Adapters.TauCetiExceptional.TwistedD4Carrier
public import CFSG.Adapters.TauCetiExceptional.TwistedD4Match
public import CFSG.Adapters.TauCetiExceptional.TwistedD4Push
public import CFSG.Adapters.TauCetiExceptional.TwistedEndgame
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
public import CFSG.LieType.Chevalley.D4TripleA2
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
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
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
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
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
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Cast.Order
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
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.HopfAlgebra.HopfIdeal.Basic
public import TauCeti.Algebra.Lie.D4.Tripled.Generation
public import TauCeti.Algebra.Lie.E6.Minuscule.Generation
public import TauCeti.Algebra.Lie.E7.Minuscule.Carrier
public import TauCeti.Algebra.Lie.E7.Minuscule.Generation
public import TauCeti.Algebra.Lie.Presentation.MinusculeWeightTable.Basic
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Basis.DiagonalTorus.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
public import TauCeti.LinearAlgebra.TensorProduct.Separation
import all TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.D.TripledWeight.Basic
import all TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.D.TripledWeight.Dominance
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.GraphTwisted

public noncomputable section

namespace CFSG.TauCetiBridge.Even

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley TauCeti BigCell Twisted
open TauCeti.DynkinType

theorem d4Wt_refl (i : Fin (Tag.rank .D4)) (b : Fin 24) :
    d4Wt (d4TripledReflection (d4Node.symm i) b) i = -d4Wt b i := by
  rw [d4Wt, d4Wt, d4TripledWeight_reflection_apply]
  have h2 : CartanMatrix.D 4 (d4Node.symm i) (d4Node.symm i) = 2 := by
    rw [CartanMatrix.D_four]
    revert i
    decide
  rw [h2]
  ring

@[expose] def d4Mono (L : Type) [Field L] : MonoRoots L 24 (Tag.rank .D4) where
  E := d4E L
  F := d4F L
  wt := d4Wt
  refl i := d4TripledReflection (d4Node.symm i)
  E_apply i a b := by
    rw [d4E, Matrix.map_apply, D4Tripled.raisingMatrix_apply, d4Wt]
    split_ifs <;> simp
  F_apply i a b := by
    rw [d4F, Matrix.map_apply, D4Tripled.loweringMatrix_apply, d4Wt]
    split_ifs <;> simp
  refl_refl i b := d4TripledReflection_apply_apply _ b
  wt_refl := d4Wt_refl

theorem d4_isDiag_of_commute_two {L : Type} [Field L] {z : Matrix (Fin 24) (Fin 24) L}
    (hE : ∀ i, z * d4E L i = d4E L i * z) (hF : ∀ i, z * d4F L i = d4F L i * z) {a b : Fin 24}
    (hab : a ≠ b) : z a b = 0 :=
  (d4Mono L).isDiag_of_commute d4Wt_injective d4Wt_mem hE hF hab

theorem d4_heads : ∀ h : Fin 24, (∀ i, d4Wt h i ≠ -1) →
    ∀ b, d4Blk b = d4Blk h → b ≠ h → ∃ i, d4Wt b i = -1 := by
  decide +kernel

theorem d4_head_excl : ∀ π' : Equiv.Perm (Fin (Tag.rank .D4)),
    (∀ ij : Fin (Tag.rank .D4) × Fin (Tag.rank .D4),
      Tag.cartan .D4 (π' ij.1) (π' ij.2) = Tag.cartan .D4 ij.1 ij.2) →
    (∀ h : Fin 24, (∀ i, d4Wt h i ≠ -1) → ∀ j, (d4Wt h j = 1 ↔ d4Wt h (π' j) = 1)) →
      π' = 1 := by
  decide +kernel

namespace D4PushDown

variable {L : Type} [Field L] (P : Twisted.D4PushDown L)

theorem mem_center_of_commute_two
    {z : ↥(D4Tripled.points L)}
    (h : ∀ i, ((z : Matrix.GeneralLinearGroup (Fin 24) L) : Matrix (Fin 24) (Fin 24) L) *
        d4E L i = d4E L i * ((z : Matrix.GeneralLinearGroup (Fin 24) L) :
          Matrix (Fin 24) (Fin 24) L) ∧
      ((z : Matrix.GeneralLinearGroup (Fin 24) L) : Matrix (Fin 24) (Fin 24) L) * d4F L i =
        d4F L i * ((z : Matrix.GeneralLinearGroup (Fin 24) L) : Matrix (Fin 24) (Fin 24) L)) :
    z ∈ Subgroup.center ↥(D4Tripled.points L) := by
  have hdiag : ∀ a b, a ≠ b →
      ((z : Matrix.GeneralLinearGroup (Fin 24) L) : Matrix (Fin 24) (Fin 24) L) a b = 0 :=
    fun a b hab => d4_isDiag_of_commute_two (fun i => (h i).1) (fun i => (h i).2) hab
  rw [Subgroup.mem_center_iff]
  intro w
  refine Subtype.ext (Units.ext ?_)
  simp only [Subgroup.coe_mul, Units.val_mul]
  exact (commute_of_diag d4Blk hdiag
    (fun a b hab => d4_diag_eq_of_commute hdiag (fun i => (h i).1) (fun i => (h i).2) hab)
    (d4_points_isBlockDiag L _ w.2)).symm

@[expose] def blockCarrierTwo :
    BlockCarrier .D4 L 24 3 where
  C := D4Tripled.points L
  π := P.π
  u := Twisted.D4PushDown.u
  v := Twisted.D4PushDown.v
  E := d4E L
  F := d4F L
  coe_u := Twisted.D4PushDown.coe_u
  coe_v := Twisted.D4PushDown.coe_v
  u_add i c d := by simp only [Twisted.D4PushDown.u, ofAdd_add, map_mul]
  v_add i c d := by simp only [Twisted.D4PushDown.v, ofAdd_add, map_mul]
  π_u i c := by rw [P.π_u, Equiv.apply_symm_apply]
  π_v i c := by rw [P.π_v, Equiv.apply_symm_apply]
  blk := d4Blk
  block z := d4_points_isBlockDiag L _ z.2
  ker_diag z hz _ _ hab :=
    d4_isDiag_of_commute_two (fun i => ((P.ker_iff z).1 hz i).1)
      (fun i => ((P.ker_iff z).1 hz i).2) hab
  ker_center z hz := mem_center_of_commute_two ((P.ker_iff z).1 hz)
  wt := d4Wt
  wt_mem := d4Wt_mem
  comm := d4E_comm L
  comm_HE := d4E_commH L
  E_ne := d4E_ne_zero L
  cartan_off := cartan_D4_off
  excl := d4_excl

end D4PushDown

theorem exclTwo_d4
    {L : Type} [Field L] (P : Twisted.D4PushDown L) :
    ExclTwo (D4PushDown.blockCarrierTwo P) := by
  intro z π' c hc hcart hE hF
  refine d4_head_excl π' (fun ij => hcart ij.1 ij.2) fun h hh j => ?_
  exact (d4Mono L).wt_eq_one_iff_of_conj d4Blk ((D4PushDown.blockCarrierTwo P).mat_inv_mul z)
    ((D4PushDown.blockCarrierTwo P).block z) π' hc hE hF hh (d4_heads h hh) j

variable {q : PrimePower} {hv : (LieTypeIndex.trialityD4 q).Valid}

theorem isTwistedIsogeny_steinberg_two
    (P : Twisted.D4PushDown (d4Closure q hv)) (hp2 : q.p = 2) :
    IsTwistedIsogeny .D4 (d4Closure q hv) (d4Fr q hv) (d4Index q hv).steinberg P.π := by
  have hp2' : d4Char q hv = 2 := by rw [d4Char_eq]; exact hp2
  refine isTwistedIsogeny_two (t := .D4) (D4PushDown.blockCarrierTwo P) (p := d4Char q hv) hp2'
    (by decide) (exclTwo_d4 P) P.zeros (d4Index q hv).steinberg (d4Fr q hv) d4_steinberg_u
    d4_steinberg_v fun k hk => ?_
  apply P.π_eq_one_of_mem_center
  have hc := Subgroup.mem_center_iff.1 ((D4PushDown.blockCarrierTwo P).ker_center k hk)
  refine Subgroup.mem_center_iff.2 fun w => ?_
  obtain ⟨w', rfl⟩ := d4_steinberg_surjective w
  exact ((map_mul _ w' k).symm.trans (congrArg (d4Index q hv).steinberg (hc w'))).trans
    (map_mul _ k w')

theorem nonempty_mulEquiv_group_trialityD4_two
    (P : Twisted.D4PushDown (d4Closure q hv))
    (hp2 : q.p = 2) (K : Type) [Field K] [Finite K]
    (hK : Nat.card K = q.card ^ TwistTag.D4.order) (σ : K →+* K) (hσ : ∀ x, σ x = x ^ q.card) :
    Nonempty (CFSG.Blueprint.DerivedCentralQuotient (twistedFixedGroup .D4 K σ) ≃*
      ValidLieTypeIndex.Group ⟨LieTypeIndex.trialityD4 q, hv⟩) := by
  set p := d4Char q hv with hpdef
  set f := ValidLieTypeIndex.fieldExponent ⟨_, hv⟩ with hfdef
  have hq : q.card = p ^ f := by
    rw [← LieTypeIndex.fieldOrder_trialityD4 q]
    exact ValidLieTypeIndex.fieldOrder_eq_characteristic_pow ⟨_, hv⟩
  have hp : p.Prime := Fact.out
  have hf : 1 ≤ f := ValidLieTypeIndex.fieldExponent_pos ⟨_, hv⟩
  have hK' : Nat.card K = (p ^ f) ^ TwistTag.D4.order := by rw [hK, hq]
  have hσ' : ∀ c, σ c = c ^ (p ^ f) := fun c => by rw [hσ, hq]
  have : CharP K p :=
    CFSG.LocalAnalysis.ComponentInitial.finite_field_prime_power_characteristic hp
      (k := f * 3) (by omega) (by rw [hK', pow_mul]; rfl)
  let : Algebra (ZMod p) K := ZMod.algebra K p
  have : Algebra.IsAlgebraic (ZMod p) K := Algebra.IsAlgebraic.of_finite (ZMod p) K
  let ι : K →ₐ[ZMod p] d4Closure q hv := IsAlgClosed.lift
  let : Algebra K (d4Closure q hv) := ι.toRingHom.toAlgebra
  have : IsScalarTower (ZMod p) K (d4Closure q hv) :=
    IsScalarTower.of_algebraMap_eq fun x => (ι.commutes x).symm
  have : Algebra.IsAlgebraic K (d4Closure q hv) :=
    Algebra.IsAlgebraic.tower_top (K := ZMod p) K
  have : IsAlgClosure K (d4Closure q hv) := ⟨inferInstance, inferInstance⟩
  have hFr : ∀ c, d4Fr q hv c = c ^ (p ^ f) := fun c => by rw [iterateFrobenius_def]
  obtain ⟨e⟩ := nonempty_derivedCentralQuotient_equiv (t := .D4) (d4Closure q hv) (d4Fr q hv) hp
    hf hK' hσ' hFr (isTwistedIsogeny_steinberg_two P hp2)
  exact ⟨e.symm⟩

theorem twistedBridgeEven_trialityD4
    : TwistedBridgeEven .D4 LieTypeIndex.trialityD4 :=
  fun q hv hp2 K _ _ hK σ hσ =>
    nonempty_mulEquiv_group_trialityD4_two (d4PushDown (d4Closure q hv)) hp2 K hK σ hσ

end CFSG.TauCetiBridge.Even
