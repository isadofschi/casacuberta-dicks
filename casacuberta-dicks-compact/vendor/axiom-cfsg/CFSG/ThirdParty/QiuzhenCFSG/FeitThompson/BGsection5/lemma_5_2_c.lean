/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection5/lemma_5_2_c.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CriticalSubgroupLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection5.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection5.lemma_5_1_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection5.lemma_5_2_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection5.lemma_5_2_b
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
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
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
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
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
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-! # Lemma 5.2(c) from BG Section 5 -/

section

public theorem CFSG.lemma_5_2_c
    {p : ℕ} [Fact p.Prime] (hpodd : p ≠ 2)
    {R : Type*} [Group R] [Finite R] (hpR : IsPGroup p R) (hR : 3 ≤ groupRank R)
    {E : Subgroup R} (hE : E ∈ elementaryAbelianSubgroupsOfRank p 2 R)
    (hEmax : E ∈ maximalElementaryAbelianSubgroups p R) :
    (CΩ₁Z₂ p R).Characteristic ∧ (CΩ₁Z₂ p R).index = p := by
  classical
  let W : Subgroup R := Ω₁Z₂ p R
  let T : Subgroup R := CΩ₁Z₂ p R
  obtain ⟨_hZcard, hWmem⟩ := lemma_5_2_b (p := p) hpodd (R := R) hpR hR hE hEmax
  have hWchar : W.Characteristic := by
    simpa [W, Ω₁Z₂] using z2OmegaCandidate_characteristic (G := R) (p := p)
  let : W.Characteristic := hWchar
  have hTchar : T.Characteristic := by
    simpa [T, CΩ₁Z₂] using (inferInstance : T.Characteristic)
  have hWcard : Nat.card W = p ^ 2 := hWmem.1
  have hWelem : IsElementaryAbelian p W := hWmem.2
  let : IsElementaryAbelian p W := hWelem
  let : W.Normal := by infer_instance
  let φ : R →* MulAut W := (MulAut.conjNormal (H := W))
  have hker : φ.ker = T := by
    ext r
    change (φ r = 1) ↔ r ∈ T
    constructor
    · intro hr
      change r ∈ Subgroup.centralizer (W : Set R)
      rw [Subgroup.mem_centralizer_iff]
      intro w hw
      let wW : W := ⟨w, hw⟩
      have hfix : φ r wW = wW := by
        simpa using congrArg (fun f : MulAut W => f wW) hr
      have hconj : r * w * r⁻¹ = w := by
        simpa [φ, MulAut.conjNormal_apply] using congrArg Subtype.val hfix
      have hmul : w * r = r * w := by
        simpa [mul_assoc] using (congrArg (fun t : R => t * r) hconj).symm
      exact hmul
    · intro hr
      ext w
      have hrcent : r ∈ Subgroup.centralizer (W : Set R) := hr
      have hmul : ((w : W) : R) * r = r * ((w : W) : R) :=
        (Subgroup.mem_centralizer_iff.mp hrcent) ((w : W) : R) w.2
      have hconj : r * ((w : W) : R) * r⁻¹ = ((w : W) : R) := by
        calc
          r * ((w : W) : R) * r⁻¹ = ((w : W) : R) * r * r⁻¹ := by
            rw [hmul]
          _ = ((w : W) : R) := by simp [mul_assoc]
      simpa [φ, MulAut.conjNormal_apply] using hconj
  have hQp : IsPGroup p (R ⧸ φ.ker) := hpR.to_quotient (φ.ker)
  have : Fact (IsPGroup p (R ⧸ φ.ker)) := ⟨hQp⟩
  have hQodd : Odd (Nat.card (R ⧸ φ.ker)) := by
    rcases hQp.exists_card_eq with ⟨n, hn⟩
    rw [hn]
    exact (show Odd p from (Fact.out : Nat.Prime p).odd_of_ne_two hpodd).pow
  have hQle : Nat.card (R ⧸ T) ≤ p := by
    simpa [hker] using
      quotient_centralizer_card_le_p_of_elementaryAbelian_rank_two
        (p := p) (E := W) (Q := R ⧸ φ.ker) hWcard hQodd
        (i := QuotientGroup.kerLift φ) (hi := QuotientGroup.kerLift_injective (φ := φ))
  have : T.Normal := by
    rw [← hker]
    infer_instance
  have hT_ne_top : T ≠ ⊤ := by
    intro hTtop
    have hE_le_T : E ≤ T := by
      rw [hTtop]
      exact le_top
    exact lemma_5_2_a (p := p) hpodd (R := R) hpR hR hE hEmax hE_le_T
  have hQ_nontrivial : Nontrivial (R ⧸ T) := by
    simpa using (QuotientGroup.nontrivial_iff (G := R) (N := T)).2 hT_ne_top
  have hQcard_eq_p : Nat.card (R ⧸ T) = p := by
    have hQp' : IsPGroup p (R ⧸ T) := hpR.to_quotient T
    rcases hQp'.exists_card_eq with ⟨k, hk⟩
    have hk_ne_zero : k ≠ 0 := by
      intro hk0
      have hcard_one : Nat.card (R ⧸ T) = 1 := by simpa [hk0] using hk
      have : Nontrivial (R ⧸ T) := hQ_nontrivial
      exact Nat.ne_of_gt Finite.one_lt_card hcard_one
    have hk_le_one : k ≤ 1 := by
      rw [hk] at hQle
      have hpow : p ^ k ≤ p ^ 1 := by simpa using hQle
      exact (Nat.pow_le_pow_iff_right (Nat.Prime.one_lt (Fact.out : Nat.Prime p))).mp hpow
    have hk_pos : 0 < k := Nat.pos_of_ne_zero hk_ne_zero
    have hk_one : k = 1 := by omega
    simpa [hk_one] using hk
  exact ⟨hTchar, by rw [Subgroup.index_eq_card]; exact hQcard_eq_p⟩

end
