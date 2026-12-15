/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ProperTwoGeneratedCore/LocalCriterionGeometryEmbedding.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionGeometry
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.LocalEmbeddingConsequences
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.LocalEmbeddingDatum
public import CFSG.Open.FusionDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.ConjugateAction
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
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
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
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
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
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
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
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
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public noncomputable section

namespace CFSG.ProperTwoGeneratedCore.LocalCriterionGeometry

open CFSG.Open CFSG.BenderSuzuki CFSG.ShultStronglyClosedTI
open CFSG.BenderSuzuki.PFAppendixIII CFSG.BenderSuzuki.PFchapter1section1
open scoped Pointwise

universe u

variable {G : Type u} [Group G]

abbrev rightCosetSpace (H : Subgroup G) : Type u :=
  Quotient (QuotientGroup.rightRel H)

@[expose] def rightCosetMk (H : Subgroup G) (x : G) : rightCosetSpace H :=
  Quotient.mk (QuotientGroup.rightRel H) x

@[expose] def rightCosetTranslate (H : Subgroup G) (omega : rightCosetSpace H)
    (g : G) : rightCosetSpace H :=
  Quotient.map' (fun x : G => x * g) (fun a b hab => by
    rw [QuotientGroup.rightRel_apply] at hab ⊢
    simpa only [mul_inv_rev, mul_assoc, mul_inv_cancel_left] using hab) omega

theorem rightCosetTranslate_mk (H : Subgroup G) (x g : G) :
    rightCosetTranslate H (rightCosetMk H x) g = rightCosetMk H (x * g) := rfl

theorem rightCosetTranslate_one (H : Subgroup G) (omega : rightCosetSpace H) :
    rightCosetTranslate H omega 1 = omega := by
  refine Quotient.inductionOn' omega fun x => ?_
  change rightCosetMk H (x * 1) = rightCosetMk H x
  rw [mul_one]

theorem rightCosetTranslate_mul (H : Subgroup G) (omega : rightCosetSpace H)
    (g k : G) :
    rightCosetTranslate H (rightCosetTranslate H omega g) k =
      rightCosetTranslate H omega (g * k) := by
  refine Quotient.inductionOn' omega fun x => ?_
  change rightCosetMk H ((x * g) * k) = rightCosetMk H (x * (g * k))
  rw [mul_assoc]

theorem rightCosetTranslate_inversion (H : Subgroup G) (omega : rightCosetSpace H)
    (g : G) :
    QuotientGroup.quotientRightRelEquivQuotientLeftRel H
        (rightCosetTranslate H omega g) =
      g⁻¹ • QuotientGroup.quotientRightRelEquivQuotientLeftRel H omega := by
  refine Quotient.inductionOn' omega fun x => ?_
  change (QuotientGroup.mk ((x * g)⁻¹) : G ⧸ H) =
    QuotientGroup.mk (g⁻¹ * x⁻¹)
  rw [mul_inv_rev]

@[expose] def rightCosetStabilizer (H : Subgroup G) (omega : rightCosetSpace H) :
    Subgroup G :=
  MulAction.stabilizer G
    (QuotientGroup.quotientRightRelEquivQuotientLeftRel H omega)

theorem mem_rightCosetStabilizer_iff (H : Subgroup G) (omega : rightCosetSpace H)
    (g : G) :
    g ∈ rightCosetStabilizer H omega ↔ rightCosetTranslate H omega g = omega := by
  let e := QuotientGroup.quotientRightRelEquivQuotientLeftRel H
  change g • e omega = e omega ↔ rightCosetTranslate H omega g = omega
  constructor
  · intro hfix
    apply e.injective
    rw [rightCosetTranslate_inversion]
    simpa only [inv_smul_smul] using
      (congrArg (fun x : G ⧸ H => g⁻¹ • x) hfix).symm
  · intro hfix
    have hleft := congrArg e hfix
    rw [rightCosetTranslate_inversion] at hleft
    have h := congrArg (fun x : G ⧸ H => g • x) hleft
    simpa only [smul_inv_smul] using h.symm

theorem rightCosetStabilizer_base (H : Subgroup G) :
    rightCosetStabilizer H (rightCosetMk H 1) = H := by
  change MulAction.stabilizer G (QuotientGroup.mk ((1 : G)⁻¹) : G ⧸ H) = H
  simpa only [inv_one] using baseCoset_stabilizer H

theorem rightCosetStabilizer_mk (H : Subgroup G) (x : G) :
    rightCosetStabilizer H (rightCosetMk H x) = rightConjugate H x := by
  change MulAction.stabilizer G (QuotientGroup.mk x⁻¹ : conjugateCosetSpace H) =
    rightConjugate H x
  simpa only [inv_inv] using conjugateCoset_stabilizer H x⁻¹

@[expose] def rightPairFlipFiber (H : Subgroup G) (z : G)
    (beta : rightCosetSpace H) : Set G :=
  {t | t ∈ involutionPointClass z ∧
    rightCosetTranslate H (rightCosetMk H 1) t = beta}

@[expose] def rightPairFlipProducts (H : Subgroup G) (z : G)
    (beta : rightCosetSpace H) (t₀ : G) : Set G :=
  (fun t : G => t * t₀) '' rightPairFlipFiber H z beta

private theorem pointClass_eq_conjugatesOf (z : G) :
    involutionPointClass z = conjugatesOf z := by
  rw [pointClass_eq_conjAct_orbit]
  ext t
  exact ConjAct.mem_orbit_conjAct.trans ⟨IsConj.symm, IsConj.symm⟩

private theorem mem_pointClass_iff_isConj (z t : G) :
    t ∈ involutionPointClass z ↔ IsConj z t := by
  change t ∈ involutionPointClass z ↔ t ∈ conjugatesOf z
  rw [pointClass_eq_conjugatesOf]

private theorem subgroupClass_eq_conjugacyWithin (H : Subgroup G) (z : G) :
    {t : G | ∃ g : G, g ∈ H ∧ rightConjugateElem z g = t} =
      conjugacyWithin H z := by
  ext t
  constructor
  · rintro ⟨g, hg, hgt⟩
    exact ⟨⟨g, hg⟩, hgt⟩
  · rintro ⟨g, hgt⟩
    exact ⟨g, g.property, hgt⟩

private theorem rightPairFlipFiber_eq_left (H : Subgroup G) (z : G)
    (hz : orderOf z = 2) (beta : rightCosetSpace H) :
    rightPairFlipFiber H z beta =
      flipFiber z (QuotientGroup.mk 1 : conjugateCosetSpace H)
        (QuotientGroup.quotientRightRelEquivQuotientLeftRel H beta) := by
  let e := QuotientGroup.quotientRightRelEquivQuotientLeftRel H
  have hbase : e (rightCosetMk H 1) = (QuotientGroup.mk 1 : G ⧸ H) := by
    change (QuotientGroup.mk ((1 : G)⁻¹) : G ⧸ H) = QuotientGroup.mk 1
    rw [inv_one]
  ext t
  change (t ∈ involutionPointClass z ∧
    rightCosetTranslate H (rightCosetMk H 1) t = beta) ↔
    (IsConj z t ∧ t • (QuotientGroup.mk 1 : G ⧸ H) = e beta)
  constructor
  · rintro ⟨ht, htbeta⟩
    have htinv := inv_eq_self_of_orderOf_eq_two (order_two_of_mem_pointClass hz ht)
    refine ⟨(mem_pointClass_iff_isConj z t).mp ht, ?_⟩
    have hh := congrArg e htbeta
    rw [rightCosetTranslate_inversion, htinv, hbase] at hh
    exact hh
  · rintro ⟨ht, htbeta⟩
    have htclass : t ∈ involutionPointClass z :=
      (mem_pointClass_iff_isConj z t).mpr ht
    have htinv := inv_eq_self_of_orderOf_eq_two (order_two_of_mem_pointClass hz htclass)
    refine ⟨htclass, e.injective ?_⟩
    rw [rightCosetTranslate_inversion, htinv, hbase]
    exact htbeta

private theorem embedding_product_confinement [Finite G]
    {H : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z) :
    ∀ t s : G, IsConj z t → IsConj z s → t * s ≠ 1 →
      t * s ∈ Subgroup.centralizer ({z} : Set G) →
        t ∈ MulAction.stabilizer G (QuotientGroup.mk 1 : conjugateCosetSpace H) ∧
        s ∈ MulAction.stabilizer G (QuotientGroup.mk 1 : conjugateCosetSpace H) := by
  intro t s ht hs hne hcentral
  rw [baseCoset_stabilizer]
  exact pointClass_factors_mem_of_product_centralizing h
    ((mem_pointClass_iff_isConj z t).mpr ht)
    ((mem_pointClass_iff_isConj z s).mpr hs) hne
    (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hcentral)

private theorem embedding_uniform_left_flip_fibers [Finite G]
    {H : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z) :
    ∀ beta : conjugateCosetSpace H,
      Nat.card (flipFiber z (QuotientGroup.mk 1 : conjugateCosetSpace H) beta) =
        Nat.card (conjugacyWithin H z) := by
  let base : conjugateCosetSpace H := QuotientGroup.mk 1
  have hfixed : flipFiber z base base = conjugacyWithin H z := by
    ext t
    have hfix : t • base = base ↔ t ∈ H := by
      change t ∈ MulAction.stabilizer G base ↔ t ∈ H
      change t ∈ MulAction.stabilizer G (QuotientGroup.mk 1 : conjugateCosetSpace H) ↔
        t ∈ H
      rw [baseCoset_stabilizer]
    change (IsConj z t ∧ t • base = base) ↔ t ∈ conjugacyWithin H z
    rw [hfix]
    change t ∈ conjugatesOf z ∩ (H : Set G) ↔ t ∈ conjugacyWithin H z
    rw [← pointClass_eq_conjugatesOf z, pointClass_inter_eq_subgroupClass h,
      subgroupClass_eq_conjugacyWithin]
  have hclass := pointClass_card_factorization h
  rw [pointClass_eq_conjugatesOf, subgroupClass_eq_conjugacyWithin,
    H.index_eq_card] at hclass
  have hh := uniform_flip_fiber_cards base z h.distinguished_order
    (embedding_product_confinement h)
    (by rw [baseCoset_stabilizer, hfixed])
    (by simpa only [base, baseCoset_stabilizer] using hclass)
  simpa only [base, baseCoset_stabilizer] using hh

theorem involution_point_uniform_pair_flips [Finite G]
    {H : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z)
    (beta : rightCosetSpace H) (hbeta : beta ≠ rightCosetMk H 1) :
    Nat.card (rightPairFlipFiber H z beta) = Nat.card (conjugacyWithin H z) ∧
    (∀ t ∈ rightPairFlipFiber H z beta,
      rightCosetTranslate H beta t = rightCosetMk H 1) ∧
    (∀ t₀ ∈ rightPairFlipFiber H z beta,
      rightPairFlipProducts H z beta t₀ ⊆
        (rightCosetStabilizer H (rightCosetMk H 1) ⊓
          rightCosetStabilizer H beta : Subgroup G) ∧
      ∀ a : H, ∃! k : rightPairFlipProducts H z beta t₀,
        (k : G) ∈ MulOpposite.op (a : G) •
          (Subgroup.centralizer ({z} : Set G) : Set G)) := by
  let e := QuotientGroup.quotientRightRelEquivQuotientLeftRel H
  let base : conjugateCosetSpace H := QuotientGroup.mk 1
  have hbase : e (rightCosetMk H 1) = base := by
    change (QuotientGroup.mk ((1 : G)⁻¹) : G ⧸ H) = QuotientGroup.mk 1
    rw [inv_one]
  have hbetaleft : e beta ≠ base := by
    intro heq
    exact hbeta (e.injective (heq.trans hbase.symm))
  have hfiber := rightPairFlipFiber_eq_left H z h.distinguished_order beta
  have hcard := embedding_uniform_left_flip_fibers h (e beta)
  refine ⟨?_, ?_, ?_⟩
  · rw [hfiber]
    exact hcard
  · intro t ht
    have htleft : t ∈ flipFiber z base (e beta) := hfiber ▸ ht
    have htorder := order_two_of_mem_pointClass h.distinguished_order ht.1
    apply e.injective
    rw [rightCosetTranslate_inversion, inv_eq_self_of_orderOf_eq_two htorder, hbase]
    exact involution_flips_pair htorder htleft.2
  · intro t₀ ht₀
    have ht₀left : t₀ ∈ flipFiber z base (e beta) := hfiber ▸ ht₀
    have ht₀order := order_two_of_mem_pointClass h.distinguished_order ht₀.1
    refine ⟨?_, ?_⟩
    · rintro k ⟨t, ht, rfl⟩
      have htleft : t ∈ flipFiber z base (e beta) := hfiber ▸ ht
      have htorder := order_two_of_mem_pointClass h.distinguished_order ht.1
      change t * t₀ ∈ MulAction.stabilizer G (e (rightCosetMk H 1)) ⊓
        MulAction.stabilizer G (e beta)
      rw [hbase]
      exact flip_product_mem_two_point_stabilizer htorder ht₀order htleft.2 ht₀left.2
    · intro a
      have hcard' : Nat.card (flipFiber z base (e beta)) =
          Nat.card (conjugacyWithin (MulAction.stabilizer G base) z) := by
        simpa only [base, baseCoset_stabilizer] using hcard
      obtain ⟨t, ht, hunique⟩ := flip_products_class_map_bijective base (e beta) z
        h.distinguished_order hbetaleft (embedding_product_confinement h)
        hcard' t₀ ht₀left
        (⟨a, (baseCoset_stabilizer H).symm ▸ a.property⟩ : MulAction.stabilizer G base)
      have htright : (t : G) ∈ rightPairFlipFiber H z beta := hfiber.symm ▸ t.property
      refine ⟨⟨t.val * t₀, ⟨t.val, htright, rfl⟩⟩,
        (mem_rightCoset_iff (s := (Subgroup.centralizer ({z} : Set G) : Set G))
          (a : G)).mpr ht,
        ?_⟩
      rintro ⟨k, s, hs, hsk⟩ hkcoset
      change s * t₀ = k at hsk
      change k ∈ MulOpposite.op (a : G) •
        (Subgroup.centralizer ({z} : Set G) : Set G) at hkcoset
      have hsleft : s ∈ flipFiber z base (e beta) := hfiber ▸ hs
      have hscoset : s * t₀ * (a : G)⁻¹ ∈ Subgroup.centralizer ({z} : Set G) := by
        rw [hsk]
        exact (mem_rightCoset_iff
          (s := (Subgroup.centralizer ({z} : Set G) : Set G)) (a : G)).mp hkcoset
      have heq := congrArg Subtype.val (hunique ⟨s, hsleft⟩ hscoset)
      change s = t.val at heq
      apply Subtype.ext
      change k = t.val * t₀
      rw [← hsk, heq]

end CFSG.ProperTwoGeneratedCore.LocalCriterionGeometry
