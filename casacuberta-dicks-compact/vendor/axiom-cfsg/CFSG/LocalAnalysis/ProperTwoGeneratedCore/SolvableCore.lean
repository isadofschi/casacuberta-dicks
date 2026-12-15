/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ProperTwoGeneratedCore/SolvableCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.TwoRankTransport
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.CentralizerSylow
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.NormalizerClosure
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.SubgroupNormalizers
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.BaerTrick
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.Helpers
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.PrimeComplementCore
public import CFSG.LocalAnalysis.SignalizerFunctor.ElementaryGeneration
public import CFSG.LocalAnalysis.SignalizerFunctor.Helpers
public import CFSG.LocalAnalysis.SignalizerFunctor.MinimalNormal
public import CFSG.Open.AschbacherProperTwoGeneratedCoreMilestoneDefs
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.X.ConjugationFamily
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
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
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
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
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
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
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Preorder.Finite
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
public import Mathlib.Tactic.Eqns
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
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public noncomputable section

namespace CFSG.ProperTwoGeneratedCore

open CFSG.Open CFSG.RankThreeCoreUniqueness.Helpers
open CFSG.SignalizerFunctor.Helpers

universe u

variable {G : Type u} [Group G] [Finite G]

theorem coprime_normal_quotient_preimage_le_overgroup
    (S : Sylow 2 G) (H : Subgroup G) (hSH : (S : Subgroup G) ≤ H)
    (hcore : properTwoGenCoreGamma (S : Subgroup G) 2 ≤ H)
    (hrank : 3 ≤ pRank 2 (S : Subgroup G))
    (Q : Subgroup G) [Q.Normal] (hQH : Q ≤ H)
    (L : Subgroup (G ⧸ Q)) [L.Normal] (hcoprime : Nat.Coprime 2 (Nat.card L)) :
    L.comap (QuotientGroup.mk' Q) ≤ H := by
  let pi := QuotientGroup.mk' Q
  obtain ⟨E, hES, hE, hEcard⟩ := pRank_attained 2 (S : Subgroup G) (by omega)
  let := hE.1
  let : CommGroup E := { E.toGroup with mul_comm := mul_comm' }
  let actionHom : E →* MulAut L :=
    (MulAut.conjNormal : (G ⧸ Q) →* MulAut L).comp (pi.comp E.subtype)
  let := MulDistribMulAction.compHom L actionHom
  have hEexponent : ∀ e : E, e ^ 2 = 1 := by
    intro e
    exact Subtype.ext (hE.2 e e.property)
  have hElarge : 2 ^ (2 + 1) ≤ Nat.card E := by
    rw [hEcard]
    exact Nat.pow_le_pow_right (by decide) hrank
  have hgenerated := elementary_abelian_order_generation 2 2 Nat.prime_two
    E hEexponent hElarge L hcoprime
  have hfixed : ∀ V : Subgroup E, Nat.card V = 2 ^ 2 →
      (FixedPoints.subgroup V L).map L.subtype ≤ H.map pi := by
    intro V hVcard y hy
    obtain ⟨x, hx, rfl⟩ := hy
    obtain ⟨l, hl⟩ := QuotientGroup.mk'_surjective Q (x : G ⧸ Q)
    let W := V.map E.subtype
    have hWE : W ≤ E := Subgroup.map_subtype_le V
    have hWrank : 2 ≤ pRank 2 W := by
      apply le_csSup (pRank_set_bddAbove 2 (by decide) W)
      refine ⟨W, le_rfl, elementary_abelian_of_le 2 hE hWE, ?_⟩
      rw [Subgroup.card_map_of_injective E.subtype_injective]
      exact hVcard
    have hcentral : pi l ∈ Subgroup.centralizer (W.map pi : Set (G ⧸ Q)) := by
      apply Subgroup.mem_centralizer_iff.mpr
      intro w hw
      obtain ⟨v, hv, rfl⟩ := hw
      obtain ⟨e, he, rfl⟩ := hv
      have hfix := congrArg (fun z : L => (z : G ⧸ Q)) (hx (⟨e, he⟩ : V))
      change pi e.val * x.val * (pi e.val)⁻¹ = x.val at hfix
      rw [← hl] at hfix
      exact mul_inv_eq_iff_eq_mul.mp hfix
    have hnormalizer : l ∈ Subgroup.normalizer ((W ⊔ Q : Subgroup G) : Set G) := by
      have hpreimage := Subgroup.le_normalizer_comap pi
        ((Subgroup.centralizer_le_normalizer (W.map pi : Set (G ⧸ Q))) hcentral)
      simpa only [Subgroup.comap_map_eq, pi, QuotientGroup.ker_mk'] using hpreimage
    have hproduct : W ⊔ Q ≤ H :=
      sup_le ((hWE.trans hES).trans hSH) hQH
    have hproductRank : 2 ≤ pRank 2 (W ⊔ Q) :=
      hWrank.trans (pRank_mono 2 (by decide) le_sup_left)
    have hlH := two_generated_core_subgroup_normalizer_le S H hSH hcore
      (W ⊔ Q) hproduct hproductRank hnormalizer
    exact ⟨l, hlH, hl⟩
  have hLimage : L ≤ H.map pi := by
    have hmapTop : (⊤ : Subgroup L).map L.subtype = L := by
      rw [← MonoidHom.range_eq_map, L.subtype_range]
    rw [← hmapTop, ← hgenerated, Subgroup.map_iSup]
    apply iSup_le
    intro V
    rw [Subgroup.map_iSup]
    exact iSup_le (hfixed V)
  apply le_trans (Subgroup.comap_mono hLimage)
  change (H.map (QuotientGroup.mk' Q)).comap (QuotientGroup.mk' Q) ≤ H
  rw [Subgroup.comap_map_eq, QuotientGroup.ker_mk']
  exact sup_le le_rfl hQH

theorem solvable_core_eq_top_of_sylow_rank [Group.IsSolvable G]
    (S : Sylow 2 G) (hrank : 3 ≤ pRank 2 (S : Subgroup G)) :
    properTwoGenCoreGamma (S : Subgroup G) 2 = ⊤ := by
  classical
  let H := properTwoGenCoreGamma (S : Subgroup G) 2
  have hSH : (S : Subgroup G) ≤ H := sylow_le_gamma S (by omega)
  by_contra hproper
  change H ≠ ⊤ at hproper
  let Q := H.normalCore
  have hQH : Q ≤ H := H.normalCore_le
  have hQproper : Q ≠ ⊤ := by
    intro htop
    exact hproper (top_le_iff.mp (htop ▸ hQH))
  let : Nontrivial (G ⧸ Q) := QuotientGroup.nontrivial_iff.mpr hQproper
  let pi := QuotientGroup.mk' Q
  obtain ⟨L, hLnormal, hLne, _, p, r, hp, _, hL, hLcard⟩ :=
    solvable_minimal_normal_exists (GroupType := G ⧸ Q)
  let := hLnormal
  have hpreimage : L.comap pi ≤ H := by
    by_cases hpTwo : p = 2
    · let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
      have hLtwo : IsPGroup 2 L := by
        rw [← hpTwo]
        exact elementary_isPGroup p L hL
      have hLS := hLtwo.le_sylow_of_normal
        (S.mapSurjective (QuotientGroup.mk'_surjective Q))
      rw [Sylow.coe_mapSurjective] at hLS
      apply le_trans (Subgroup.comap_mono hLS)
      change ((S : Subgroup G).map (QuotientGroup.mk' Q)).comap
        (QuotientGroup.mk' Q) ≤ H
      rw [Subgroup.comap_map_eq, QuotientGroup.ker_mk']
      exact sup_le hSH hQH
    · apply coprime_normal_quotient_preimage_le_overgroup S H hSH le_rfl hrank Q hQH L
      rw [hLcard]
      exact ((Nat.coprime_primes Nat.prime_two hp).mpr (Ne.symm hpTwo)).pow_right r
  have hpreimageQ : L.comap pi ≤ Q :=
    Subgroup.normal_le_normalCore.mpr hpreimage
  have hmapQ : Q.map pi = ⊥ := by
    apply (Subgroup.map_eq_bot_iff Q).mpr
    change Q ≤ (QuotientGroup.mk' Q).ker
    rw [QuotientGroup.ker_mk']
  have hLbot := Subgroup.map_mono (f := pi) hpreimageQ
  rw [Subgroup.map_comap_eq_self_of_surjective (QuotientGroup.mk'_surjective Q),
    hmapQ] at hLbot
  exact hLne (le_bot_iff.mp hLbot)

theorem solvable_rank_three_full_core [Group.IsSolvable G]
    (hrank : 3 ≤ twoRank G) (S : Sylow 2 G) :
    properTwoGenCoreGamma (S : Subgroup G) 2 = ⊤ := by
  apply solvable_core_eq_top_of_sylow_rank S
  rwa [sylow_two_rank_eq]

end CFSG.ProperTwoGeneratedCore
