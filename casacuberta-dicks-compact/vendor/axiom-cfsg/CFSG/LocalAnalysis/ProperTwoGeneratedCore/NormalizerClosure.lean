/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ProperTwoGeneratedCore/NormalizerClosure.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.Helpers
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.NormalizerClosure
public import CFSG.Open.AschbacherProperTwoGeneratedCoreMilestoneDefs
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.RankThreeDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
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
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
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
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public noncomputable section

namespace CFSG.ProperTwoGeneratedCore

open CFSG.Open CFSG.RankThreeCoreUniqueness.Helpers

universe u

variable {G : Type u} [Group G] [Finite G]

theorem gamma_eq_rankThreeGamma (S : Subgroup G) (k : ℕ) :
    properTwoGenCoreGamma S k = rankThreeGamma k 2 S := by
  apply le_antisymm
  · apply iSup_le
    intro Q
    apply iSup_le
    intro hQS
    apply iSup_le
    intro hrank
    exact gamma_normalizer_le k 2 S Q hQS hrank
  · apply sSup_le
    rintro N ⟨Q, hQS, hrank, rfl⟩
    exact le_iSup_of_le Q (le_iSup_of_le hQS (le_iSup_of_le hrank le_rfl))

theorem gamma_le_iff (S H : Subgroup G) (k : ℕ) :
    properTwoGenCoreGamma S k ≤ H ↔
      ∀ Q : Subgroup G, Q ≤ S → k ≤ pRank 2 Q →
        Subgroup.normalizer (Q : Set G) ≤ H := by
  rw [gamma_eq_rankThreeGamma]
  exact CFSG.RankThreeCoreUniqueness.Helpers.gamma_le_iff k 2 S H

theorem gamma_antitone (S : Subgroup G) {k l : ℕ} (hkl : k ≤ l) :
    properTwoGenCoreGamma S l ≤ properTwoGenCoreGamma S k := by
  apply (gamma_le_iff S _ l).mpr
  intro Q hQS hrank
  exact (gamma_le_iff S _ k).mp le_rfl Q hQS (hkl.trans hrank)

theorem sylow_normalizer_le_gamma (S : Sylow 2 G) {k : ℕ}
    (hrank : k ≤ pRank 2 (S : Subgroup G)) :
    Subgroup.normalizer (S : Set G) ≤ properTwoGenCoreGamma (S : Subgroup G) k :=
  (gamma_le_iff _ _ k).mp le_rfl _ le_rfl hrank

theorem sylow_le_gamma (S : Sylow 2 G) {k : ℕ}
    (hrank : k ≤ pRank 2 (S : Subgroup G)) :
    (S : Subgroup G) ≤ properTwoGenCoreGamma (S : Subgroup G) k :=
  Subgroup.le_normalizer.trans (sylow_normalizer_le_gamma S hrank)

theorem normalizer_le_overgroup (S : Sylow 2 G) (H : Subgroup G) (k : ℕ)
    (hSH : (S : Subgroup G) ≤ H)
    (hcore : properTwoGenCoreGamma (S : Subgroup G) k ≤ H)
    (Q : Subgroup G) (hQ : IsPGroup 2 Q) (hQH : Q ≤ H)
    (hrank : k ≤ pRank 2 Q) : Subgroup.normalizer (Q : Set G) ≤ H := by
  exact gamma_rank_normalizer_le_overgroup k 2 Nat.prime_two S H hSH
    ((gamma_eq_rankThreeGamma (S : Subgroup G) k) ▸ hcore) Q hQ hQH hrank

theorem pGroup_le_of_large_intersection (S : Sylow 2 G) (H : Subgroup G) (k : ℕ)
    (hSH : (S : Subgroup G) ≤ H)
    (hcore : properTwoGenCoreGamma (S : Subgroup G) k ≤ H)
    (Q : Subgroup G) (hQ : IsPGroup 2 Q)
    (hrank : k ≤ pRank 2 (Q ⊓ H)) : Q ≤ H := by
  exact gamma_pGroup_le_of_large_intersection k 2 Nat.prime_two S H hSH
    ((gamma_eq_rankThreeGamma (S : Subgroup G) k) ▸ hcore) Q hQ hrank

theorem transporter_mem (S : Sylow 2 G) (H : Subgroup G) (k : ℕ)
    (hSH : (S : Subgroup G) ≤ H)
    (hcore : properTwoGenCoreGamma (S : Subgroup G) k ≤ H)
    (Q : Subgroup G) (hQ : IsPGroup 2 Q) (hQH : Q ≤ H)
    (hrank : k ≤ pRank 2 Q) (g : G) (hg : Q.conjBy g⁻¹ ≤ H) : g ∈ H := by
  have hinverse := normalizer_closure_transporter_mem k 2 Nat.prime_two H
    (normalizer_le_overgroup S H k hSH hcore) Q hQ hQH hrank g⁻¹ hg
  exact H.inv_mem_iff.mp hinverse

theorem conjugate_intersection_rank_lt (S : Sylow 2 G) (H : Subgroup G) {k : ℕ}
    (hk : 0 < k) (hSH : (S : Subgroup G) ≤ H)
    (hcore : properTwoGenCoreGamma (S : Subgroup G) k ≤ H)
    (g : G) (hg : g ∉ H) : pRank 2 (H ⊓ H.conjBy g⁻¹) < k := by
  exact gamma_conjugate_intersection_rank_lt k 2 Nat.prime_two hk S H hSH
    ((gamma_eq_rankThreeGamma (S : Subgroup G) k) ▸ hcore) g⁻¹
    (fun hginv => hg (H.inv_mem_iff.mp hginv))

theorem gamma_le_iff_conjugate_intersection_rank_lt
    (S : Sylow 2 G) (H : Subgroup G) {k : ℕ} (hk : 0 < k)
    (hSH : (S : Subgroup G) ≤ H) :
    properTwoGenCoreGamma (S : Subgroup G) k ≤ H ↔
      ∀ g : G, g ∉ H → pRank 2 (H ⊓ H.conjBy g⁻¹) < k := by
  constructor
  · intro hcore g hg
    exact conjugate_intersection_rank_lt S H hk hSH hcore g hg
  · intro hintersection
    apply (gamma_le_iff _ H k).mpr
    intro Q hQS hrank g hg
    by_contra hgH
    have hQH : Q ≤ H := hQS.trans hSH
    have hQconj : Q ≤ H.conjBy g⁻¹ := by
      have hfixed := Subgroup.mem_normalizer_iff_map_conj_eq.mp
        ((Subgroup.normalizer (Q : Set G)).inv_mem hg)
      change Q ≤ H.map (MulAut.conj g⁻¹).toMonoidHom
      rw [← hfixed]
      exact Subgroup.map_mono hQH
    have hlarge := hrank.trans (pRank_mono 2 (by decide) (le_inf hQH hQconj))
    exact (not_lt_of_ge hlarge) (hintersection g hgH)

theorem two_generated_core_le_iff_intersection_rank_le_one
    (S : Sylow 2 G) (H : Subgroup G) (hSH : (S : Subgroup G) ≤ H) :
    properTwoGenCoreGamma (S : Subgroup G) 2 ≤ H ↔
      ∀ g : G, g ∉ H → pRank 2 (H ⊓ H.conjBy g⁻¹) ≤ 1 := by
  rw [gamma_le_iff_conjugate_intersection_rank_lt S H (by decide) hSH]
  simp only [Nat.lt_succ_iff]

end CFSG.ProperTwoGeneratedCore
