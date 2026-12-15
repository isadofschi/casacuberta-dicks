/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/EvenTail.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
public import CFSG.Adapters.TauCetiExceptional.BigCellCore
public import CFSG.Adapters.TauCetiExceptional.BigCellEndgame
public import CFSG.Adapters.TauCetiExceptional.BigCellEndgameE
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.BigCellPoints
public import CFSG.Adapters.TauCetiExceptional.BigCellQuadratic
public import CFSG.Adapters.TauCetiExceptional.BigCellTail
public import CFSG.Adapters.TauCetiExceptional.EvenConj
public import CFSG.Adapters.TauCetiExceptional.EvenDegree
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyInfinitesimals
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedF4GroupDescent
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangAdjointDiagonalLift
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.TwistMap
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.TwistedE6.Generation
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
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
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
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
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin


public noncomputable section

namespace CFSG.TauCetiBridge.Even

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley TauCeti BigCell
open CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley

variable {τ : Tag}

theorem mem_adjointGroup_of_conj_entrywise_two
    {L : Type} [Field L] [IsAlgClosed L]
    (i₀ : Fin τ.rank) (hA3 : xCoeff τ L i₀ 3 = 0) (E : Subfield L) [Finite E] {k : ℕ}
    (hE : Nat.card E = 2 ^ k) (hk : 3 ≤ k) (σ : E ≃+* E) (t : Eˣ)
    (ht : ∀ m : ℤ, m ≠ 0 → m.natAbs ≤ pairBound τ → t ^ m ≠ 1) (h : ModGL τ L)
    (hz : ∀ P, VanishesOnRat τ P →
      evalMat (natMat τ L (h : Module.End L (RootModule τ L))) P = 0)
    (hσ : ∀ x ∈ adjointGroup τ E, h * baseChangeGL E.subtype x * h⁻¹ =
      baseChangeGL E.subtype (Units.map (entrywiseHom σ.toRingHom) x)) :
    h ∈ adjointGroup τ L := by
  have hxc : ∀ i (c : E), h * xUnit τ L i (c : L) * h⁻¹ = xUnit τ L i ((σ c : E) : L) := by
    intro i c
    have e := hσ _ (xUnit_mem_adjointGroup i c)
    have e2 : Units.map (entrywiseHom σ.toRingHom) (xUnit τ E i c) = xUnit τ E i (σ c) :=
      Units.ext (entrywise_xOp σ.toRingHom i c)
    rw [e2, baseChangeGL_xUnit, baseChangeGL_xUnit] at e
    exact e
  have hσid := eq_refl_of_conj_xUnit E hE hk h hA3 σ (hxc i₀)
  have hσ' : σ.toRingHom = RingHom.id E := by
    rw [hσid]
    rfl
  have hfix : ∀ x ∈ adjointGroup τ E,
      h * baseChangeGL E.subtype x = baseChangeGL E.subtype x * h := by
    intro x hx
    have e := hσ x hx
    rw [hσ', show Units.map (entrywiseHom (RingHom.id E)) x = x from
      Units.ext (entrywise_id _)] at e
    exact mul_inv_eq_iff_eq_mul.1 e
  set t' : Lˣ := Units.map E.subtype.toMonoidHom t
  have ht' : ∀ m : ℤ, m ≠ 0 → m.natAbs ≤ pairBound τ → t' ^ m ≠ 1 := by
    intro m hm hb e
    apply ht m hm hb
    have e' : Units.map E.subtype.toMonoidHom (t ^ m) = Units.map E.subtype.toMonoidHom 1 := by
      rw [map_zpow, e, map_one]
    exact Units.map_injective (f := E.subtype.toMonoidHom) E.subtype_injective e'
  have htor : ∀ j, h * torusElt τ L j t' = torusElt τ L j t' * h := by
    intro j
    have e := hfix _ (torusElt_mem_adjointGroup j t)
    rwa [baseChangeGL_torusElt] at e
  have hx1 : ∀ i, h * xUnit τ L i 1 = xUnit τ L i 1 * h := by
    intro i
    have e := hfix _ (xUnit_mem_adjointGroup i (1 : E))
    rwa [baseChangeGL_xUnit, map_one] at e
  exact mem_adjointGroup_of_isUnit_bigCellDet h hz
    (bigCellDet_ne_zero_of_diagonal h (diagonal_of_commute ht' htor hx1))

theorem mem_adjointGroup_of_conj_two
    {L : Type} [Field L] [IsAlgClosed L]
    (hτ : HasQuadraticNode τ) (E : Subfield L) [Finite E] {k : ℕ} (hE : Nat.card E = 2 ^ k)
    (hk : 3 ≤ k) (σ : E ≃+* E) (t : Eˣ)
    (ht : ∀ m : ℤ, m ≠ 0 → m.natAbs ≤ pairBound τ → t ^ m ≠ 1) {H : Subgroup (ModGL τ L)}
    (hCH : adjointGroup τ L ≤ H)
    (hH : ∀ h ∈ H, ∀ P, VanishesOnRat τ P →
      evalMat (natMat τ L (h : Module.End L (RootModule τ L))) P = 0)
    {h : ModGL τ L} (hh : h ∈ H) {g : ModGL τ L} (hg : g ∈ adjointGroup τ L)
    (hσ : ∀ x ∈ adjointGroup τ E, g⁻¹ * h * baseChangeGL E.subtype x * (g⁻¹ * h)⁻¹ =
      baseChangeGL E.subtype (Units.map (entrywiseHom σ.toRingHom) x)) :
    h ∈ adjointGroup τ L := by
  have hh' : g⁻¹ * h ∈ H := H.mul_mem (H.inv_mem (hCH hg)) hh
  obtain ⟨i₀, hA3⟩ := hτ
  have hmem := mem_adjointGroup_of_conj_entrywise_two i₀ (hA3 L) E hE hk σ t ht _ (hH _ hh') hσ
  have e : h = g * (g⁻¹ * h) := by group
  rw [e]
  exact mul_mem hg hmem

theorem mem_adjointGroup_of_inner_entrywise_two
    {L : Type} [Field L] [IsAlgClosed L]
    (hτ : HasQuadraticNode τ) (E : Subfield L) [Finite E] {k : ℕ} (hE : Nat.card E = 2 ^ k)
    (hk : 3 ≤ k) (σ : E ≃+* E) (t : Eˣ)
    (ht : ∀ m : ℤ, m ≠ 0 → m.natAbs ≤ pairBound τ → t ^ m ≠ 1) {H : Subgroup (ModGL τ L)}
    (hCH : adjointGroup τ L ≤ H)
    (hH : ∀ h ∈ H, ∀ P, VanishesOnRat τ P →
      evalMat (natMat τ L (h : Module.End L (RootModule τ L))) P = 0)
    {h : ModGL τ L} (hh : h ∈ H) (g : adjointGroup τ E) (α : MulAut (adjointGroup τ E))
    (hα : ∀ x : adjointGroup τ E,
      baseChangeGL E.subtype (α x : ModGL τ E) = h * baseChangeGL E.subtype (x : ModGL τ E) * h⁻¹)
    (hgσ : ∀ x : adjointGroup τ E, (α x : ModGL τ E) =
      (g : ModGL τ E) * Units.map (entrywiseHom σ.toRingHom) (x : ModGL τ E) *
        (g : ModGL τ E)⁻¹) :
    h ∈ adjointGroup τ L := by
  refine mem_adjointGroup_of_conj_two hτ E hE hk σ t ht hCH hH hh
    (map_baseChangeGL_adjointGroup_le E.subtype (Subgroup.mem_map.2 ⟨(g : ModGL τ E), g.2, rfl⟩))
    fun x hx => ?_
  have e : (baseChangeGL E.subtype (g : ModGL τ E))⁻¹ * h * baseChangeGL E.subtype x *
      ((baseChangeGL E.subtype (g : ModGL τ E))⁻¹ * h)⁻¹ =
      (baseChangeGL E.subtype (g : ModGL τ E))⁻¹ *
        (h * baseChangeGL E.subtype x * h⁻¹) * baseChangeGL E.subtype (g : ModGL τ E) := by
    group
  rw [e, ← hα ⟨x, hx⟩, hgσ ⟨x, hx⟩, ← map_inv, ← map_mul, ← map_mul]
  congr 1
  group

theorem mem_adjointGroup_of_diag_entrywise_two
    {L : Type} [Field L] [IsAlgClosed L]
    (hτ : τ ≠ .G2) (E : Subfield L) [Finite E] {k : ℕ} (hE : Nat.card E = 2 ^ k) (hk : 3 ≤ k)
    (σ : E ≃+* E) (t : Eˣ) (ht : ∀ m : ℤ, m ≠ 0 → m.natAbs ≤ pairBound τ → t ^ m ≠ 1)
    {H : Subgroup (ModGL τ L)} (hCH : adjointGroup τ L ≤ H)
    (hH : ∀ h ∈ H, ∀ P, VanishesOnRat τ P →
      evalMat (natMat τ L (h : Module.End L (RootModule τ L))) P = 0)
    {h : ModGL τ L} (hh : h ∈ H) (g : adjointGroup τ E) (a : Fin τ.rank → Eˣ)
    (α : MulAut (adjointGroup τ E))
    (hα : ∀ x : adjointGroup τ E,
      baseChangeGL E.subtype (α x : ModGL τ E) = h * baseChangeGL E.subtype (x : ModGL τ E) * h⁻¹)
    (hgσ : ∀ x : adjointGroup τ E, (α x : ModGL τ E) =
      (g : ModGL τ E) * rootDiagUnit τ a * Units.map (entrywiseHom σ.toRingHom) (x : ModGL τ E) *
        (rootDiagUnit τ a)⁻¹ * (g : ModGL τ E)⁻¹) :
    h ∈ adjointGroup τ L := by
  set g' : ModGL τ L := baseChangeGL E.subtype ((g : ModGL τ E) * rootDiagUnit τ a) with hg'
  have hgL : g' ∈ adjointGroup τ L := by
    rw [hg', map_mul, CFSG.TauCetiBridge.BigCell.baseChangeGL_rootDiagUnit]
    exact mul_mem (map_baseChangeGL_adjointGroup_le E.subtype
      (Subgroup.mem_map.2 ⟨(g : ModGL τ E), g.2, rfl⟩))
      (exceptional_Lang_adjoint_diagonal_lift τ L _).1
  refine mem_adjointGroup_of_conj_two (hasQuadraticNode_of_ne_G2 hτ) E hE hk σ t ht hCH hH hh
    hgL fun x hx => ?_
  have e : g'⁻¹ * h * baseChangeGL E.subtype x * (g'⁻¹ * h)⁻¹ =
      g'⁻¹ * (h * baseChangeGL E.subtype x * h⁻¹) * g' := by group
  rw [e, ← hα ⟨x, hx⟩, hgσ ⟨x, hx⟩, hg', ← map_inv, ← map_mul, ← map_mul]
  congr 1
  group

section Endgame

variable {p : ℕ} [Fact p.Prime] {L : Type} [Field L] [IsAlgClosed L] [CharP L p]
  [Algebra (ZMod p) L] [Algebra.IsAlgebraic (ZMod p) L]

theorem le_adjointGroup_of_normalForm_two
    (hp : p = 2) (hτ : HasQuadraticNode τ)
    (hNF : ∀ k, 3 ≤ k → InnerFieldNormalForm τ (frobeniusFixedSubfield L p k))
    (H : Subgroup (ModGL τ L)) (hCH : adjointGroup τ L ≤ H)
    (hH : ∀ h ∈ H, ∀ P, VanishesOnRat τ P →
      evalMat (natMat τ L (h : Module.End L (RootModule τ L))) P = 0) :
    H ≤ adjointGroup τ L := by
  subst hp
  intro h hh
  obtain ⟨k, hk, ⟨t, ht⟩, α, hα⟩ := exists_conj_mulAut_of_three_le (p := 2) H hCH hH hh
  have : Finite (frobeniusFixedSubfield L 2 k) := finite_frobeniusFixedSubfield L 2 k (by omega)
  obtain ⟨g, σ, hgσ⟩ := hNF k hk α
  exact mem_adjointGroup_of_inner_entrywise_two hτ _
    (card_frobeniusFixedSubfield L 2 k (by omega)) hk σ t ht hCH hH hh g α hα hgσ

theorem le_adjointGroup_of_diagNormalForm_two
    (hp : p = 2) (hτ : τ ≠ .G2)
    (hNF : ∀ k, 3 ≤ k → DiagFieldNormalForm τ (frobeniusFixedSubfield L p k))
    (H : Subgroup (ModGL τ L)) (hCH : adjointGroup τ L ≤ H)
    (hH : ∀ h ∈ H, ∀ P, VanishesOnRat τ P →
      evalMat (natMat τ L (h : Module.End L (RootModule τ L))) P = 0) :
    H ≤ adjointGroup τ L := by
  subst hp
  intro h hh
  obtain ⟨k, hk, ⟨t, ht⟩, α, hα⟩ := exists_conj_mulAut_of_three_le (p := 2) H hCH hH hh
  have : Finite (frobeniusFixedSubfield L 2 k) := finite_frobeniusFixedSubfield L 2 k (by omega)
  obtain ⟨g, a, σ, hgσ⟩ := hNF k hk α
  exact mem_adjointGroup_of_diag_entrywise_two hτ _
    (card_frobeniusFixedSubfield L 2 k (by omega)) hk σ t ht hCH hH hh g a α hα hgσ

theorem le_adjointGroup_G2_two
    (hp : p = 2) (H : Subgroup (ModGL .G2 L))
    (hCH : adjointGroup .G2 L ≤ H)
    (hH : ∀ h ∈ H, ∀ P, VanishesOnRat .G2 P →
      evalMat (natMat .G2 L (h : Module.End L (RootModule .G2 L))) P = 0) :
    H ≤ adjointGroup .G2 L :=
  le_adjointGroup_of_normalForm_two hp hasQuadraticNode_G2 (fun k hk α => by
    subst hp
    obtain ⟨⟨g, σ⟩, hgσ, -⟩ :=
      (CFSG.ComponentClassification.UnbalancedCatalog.even_G2_exact_automorphism_normal_form
        (by omega : 2 ≤ k) _ (card_frobeniusFixedSubfield L 2 k (by omega))).1 α
    exact ⟨g, σ, hgσ⟩) H hCH hH

theorem le_adjointGroup_E8_two
    (hp : p = 2) (H : Subgroup (ModGL .E8 L))
    (hCH : adjointGroup .E8 L ≤ H)
    (hH : ∀ h ∈ H, ∀ P, VanishesOnRat .E8 P →
      evalMat (natMat .E8 L (h : Module.End L (RootModule .E8 L))) P = 0) :
    H ≤ adjointGroup .E8 L :=
  le_adjointGroup_of_diagNormalForm_two hp (by decide) (fun k hk => by
    have := finite_frobeniusFixedSubfield L p k (by omega)
    exact diagFieldNormalForm_E7_E8 (Or.inr rfl) _) H hCH hH

end Endgame

end CFSG.TauCetiBridge.Even
