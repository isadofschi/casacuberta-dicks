/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/AlgebraicGroups/RationalCentralizerCocycleComponents.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBFixedCentralQuotientComponents
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.LocalComponents
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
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
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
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
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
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
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public noncomputable section

namespace CFSG.LieType.AlgebraicGroups

open CFSG.ComponentClassification.CatalogueBFixedCentralQuotient
open CFSG.LocalAnalysis.ComponentInitial (p_component_isomorphism_transport)

variable {G : Type*} [Group G]

theorem isPComponent_subgroupOf_subgroupOf_iff {A B L : Subgroup G} [Finite A] (hAB : A ≤ B)
    (ℓ : ℕ) (hℓ : ℓ.Prime) :
    CFSG.IsPComponent ℓ ((L.subgroupOf B).subgroupOf (A.subgroupOf B)) ↔
      CFSG.IsPComponent ℓ (L.subgroupOf A) := by
  have : Finite (A.subgroupOf B) :=
    Finite.of_equiv _ (Subgroup.subgroupOfEquivOfLe hAB).symm.toEquiv
  rw [(p_component_isomorphism_transport ℓ hℓ (Subgroup.subgroupOfEquivOfLe hAB)).1]
  congr! 1
  ext ⟨x, hx⟩
  simp only [Subgroup.mem_map, Subgroup.mem_subgroupOf]
  constructor
  · rintro ⟨y, hy, hyx⟩
    have : ((y : B) : G) = x := congrArg Subtype.val hyx
    rw [← this]
    exact hy
  · intro h
    exact ⟨⟨⟨x, hAB hx⟩, Subgroup.mem_subgroupOf.2 hx⟩, h, rfl⟩

theorem isPComponent_subgroupOf_iff_of_isSolvable {A B : Subgroup G} [Finite B] (hAB : A ≤ B)
    [(A.subgroupOf B).Normal] [Group.IsSolvable (B ⧸ A.subgroupOf B)] (ℓ : ℕ) (hℓ : ℓ.Prime)
    (L : Subgroup G) :
    (L ≤ B ∧ CFSG.IsPComponent ℓ (L.subgroupOf B)) ↔
      (L ≤ A ∧ CFSG.IsPComponent ℓ (L.subgroupOf A)) := by
  have : Finite A := Finite.of_injective _ (Subgroup.inclusion_injective hAB)
  have hinv := p_components_solvable_quotient_invariance ℓ hℓ (A.subgroupOf B) (L.subgroupOf B)
  constructor
  · rintro ⟨hLB, hL⟩
    obtain ⟨hle, hL'⟩ := hinv.1 hL
    have hLA : L ≤ A := fun x hx => by
      have h := hle (show (⟨x, hLB hx⟩ : B) ∈ L.subgroupOf B from hx)
      exact h
    exact ⟨hLA, (isPComponent_subgroupOf_subgroupOf_iff hAB ℓ hℓ).1 hL'⟩
  · rintro ⟨hLA, hL⟩
    refine ⟨hLA.trans hAB, hinv.2 ⟨fun x hx => hLA hx,
      (isPComponent_subgroupOf_subgroupOf_iff hAB ℓ hℓ).2 hL⟩⟩

theorem isPComponent_subgroupOf_map_conj_iff {B B' : Subgroup G} [Finite B] (g : G)
    (hB : B.map (MulAut.conj g).toMonoidHom = B') (ℓ : ℕ) (hℓ : ℓ.Prime) (L : Subgroup G) :
    (L ≤ B ∧ CFSG.IsPComponent ℓ (L.subgroupOf B)) ↔
      (L.map (MulAut.conj g).toMonoidHom ≤ B' ∧
        CFSG.IsPComponent ℓ ((L.map (MulAut.conj g).toMonoidHom).subgroupOf B')) := by
  subst hB
  set f := (MulAut.conj g).subgroupMap B
  have : Finite (B.map (MulAut.conj g : G →* G)) := Finite.of_equiv _ f.toEquiv
  have : Finite (B.map (MulAut.conj g).toMonoidHom) := this
  have hmap : ∀ L : Subgroup G, L ≤ B → (L.subgroupOf B).map f.toMonoidHom =
      (L.map (MulAut.conj g).toMonoidHom).subgroupOf (B.map (MulAut.conj g).toMonoidHom) := by
    intro L hLB
    ext ⟨y, hy⟩
    simp only [Subgroup.mem_map, Subgroup.mem_subgroupOf]
    constructor
    · rintro ⟨x, hx, hxy⟩
      exact ⟨x, hx, congrArg Subtype.val hxy⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨x, hLB hx⟩, hx, rfl⟩
  have hinj : Function.Injective (MulAut.conj g).toMonoidHom := (MulAut.conj g).injective
  constructor
  · rintro ⟨hLB, hL⟩
    refine ⟨Subgroup.map_mono hLB, ?_⟩
    rw [← hmap L hLB]
    exact ((p_component_isomorphism_transport ℓ hℓ f).1 _).1 hL
  · rintro ⟨hLB, hL⟩
    have hLB' : L ≤ B := (Subgroup.map_le_map_iff_of_injective hinj).1 hLB
    refine ⟨hLB', ((p_component_isomorphism_transport ℓ hℓ f).1 _).2 ?_⟩
    rw [hmap L hLB']
    exact hL

theorem normal_inf_subgroupOf {H B R : Subgroup G} (hBR : B ≤ R) [hN : (H.subgroupOf R).Normal] :
    ((H ⊓ B).subgroupOf B).Normal := by
  constructor
  rintro ⟨n, hnB⟩ hn ⟨b, hbB⟩
  rw [Subgroup.mem_subgroupOf] at hn ⊢
  refine ⟨?_, B.mul_mem (B.mul_mem hbB hnB) (B.inv_mem hbB)⟩
  have h := hN.conj_mem ⟨n, hBR hnB⟩ (Subgroup.mem_subgroupOf.2 hn.1) ⟨b, hBR hbB⟩
  rw [Subgroup.mem_subgroupOf] at h
  exact h

theorem isSolvable_quotient_inf_subgroupOf {H B R : Subgroup G} (hBR : B ≤ R)
    [(H.subgroupOf R).Normal] [Group.IsSolvable (R ⧸ H.subgroupOf R)]
    [((H ⊓ B).subgroupOf B).Normal] : Group.IsSolvable (B ⧸ (H ⊓ B).subgroupOf B) := by
  let f : B →* R ⧸ H.subgroupOf R := (QuotientGroup.mk' _).comp (Subgroup.inclusion hBR)
  have hker : f.ker = (H ⊓ B).subgroupOf B := by
    ext ⟨b, hb⟩
    rw [MonoidHom.mem_ker, Subgroup.mem_subgroupOf, Subgroup.mem_inf]
    simp only [f, MonoidHom.comp_apply, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff,
      Subgroup.mem_subgroupOf, Subgroup.coe_inclusion]
    exact ⟨fun h => ⟨h, hb⟩, fun h => h.1⟩
  have : Group.IsSolvable (B ⧸ f.ker) :=
    Group.isSolvable_of_isSolvable_injective (QuotientGroup.kerLift_injective f)
  exact Group.isSolvable_of_surjective (f := (QuotientGroup.quotientMulEquivOfEq hker).toMonoidHom)
    (QuotientGroup.quotientMulEquivOfEq hker).surjective

end CFSG.LieType.AlgebraicGroups
