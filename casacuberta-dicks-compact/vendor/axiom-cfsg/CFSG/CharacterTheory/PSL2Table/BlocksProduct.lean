/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/PSL2Table/BlocksProduct.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.CharacterTheory.Blocks.Defs
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.BlockResidues
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.CentralIntegrality
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.Characters
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.LocalCoefficientRing
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.LocalRing
public import CFSG.CharacterTheory.DirectProductCharacters
public import CFSG.CharacterTheory.PSL2Table.Basic
public import CFSG.CharacterTheory.PSL2Table.BlockTools
public import CFSG.CharacterTheory.PSL2Table.Blocks
public import CFSG.CharacterTheory.PSL2Table.Complete
public import CFSG.CharacterTheory.PSL2Table.DirectProduct
public import CFSG.CharacterTheory.PSL2Table.Halves
public import CFSG.CharacterTheory.PSL2Table.Series
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import Mathlib
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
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
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.PSL2Table

open Matrix
open scoped MatrixGroups
open CFSG CFSG.BrauerThirdMainTheorem.Helpers CFSG.DirectProduct

theorem centralChar_outerProduct {Z L : Type} [Group Z] [Fintype Z] [Group L] [Fintype L]
    {ε : Z → ℂ} (hε1 : ε 1 = 1) (θ : L → ℂ) (z : Z × L → ℂ) :
    BlocksCentralChar (outerProductCharacter ε θ) z =
      ∑ a, ε a * BlocksCentralChar θ (fun x => z (a, x)) := by
  unfold BlocksCentralChar
  simp only [finsum_eq_sum_of_fintype, Fintype.sum_prod_type, outerProductCharacter,
    Prod.fst_one, Prod.snd_one, hε1, one_mul, Finset.sum_div]
  refine Finset.sum_congr rfl (fun a _ => ?_)
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl (fun x _ => ?_)
  ring

theorem centralChar_outerProduct_lift {Z L : Type} [Group Z] [Fintype Z] [DecidableEq Z]
    [Group L] [Fintype L] {ε : Z → ℂ} (hε1 : ε 1 = 1) (θ : L → ℂ) (zL : L → ℂ) :
    BlocksCentralChar (outerProductCharacter ε θ) (fun p => if p.1 = 1 then zL p.2 else 0) =
      BlocksCentralChar θ zL := by
  rw [centralChar_outerProduct hε1, Finset.sum_eq_single 1]
  · simp [hε1]
  · intro a _ ha
    simp [ha, BlocksCentralChar]
  · simp

variable (m : Ideal BlocksAlgInt)

theorem isCentralR_slice {Z L : Type} [Group Z] [Group L] {z : Z × L → ℂ}
    (hz : BlocksIsCentralR m z) (a : Z) : BlocksIsCentralR m (fun x => z (a, x)) := by
  refine ⟨fun x => hz.1 _, fun x y => ?_⟩
  have := hz.2 (a, x) (1, y)
  simpa using this

theorem isCentralR_lift (hm : m.IsMaximal) {Z L : Type} [Group Z] [DecidableEq Z] [Group L]
    {zL : L → ℂ} (hz : BlocksIsCentralR m zL) :
    BlocksIsCentralR m (fun p : Z × L => if p.1 = 1 then zL p.2 else 0) := by
  refine ⟨fun p => ?_, fun p q => ?_⟩
  · dsimp only
    split_ifs
    · exact hz.1 _
    · exact localRing_zero m hm
  · obtain ⟨a, x⟩ := p
    obtain ⟨b, y⟩ := q
    simp only [Prod.mk_mul_mk, Prod.inv_mk, conj_eq_one_iff, hz.2 x y]

section OrderTwo

variable {Z : Type} [Group Z] [Fintype Z] [DecidableEq Z]

omit [Fintype Z] in
theorem sign_values {ε : Z → ℂ} (hε : ε ∈ ({1, signChar Z} : Set (Z → ℂ))) :
    ε 1 = 1 ∧ ∀ a, ε a = 1 ∨ ε a = -1 := by
  rcases hε with rfl | rfl
  · exact ⟨rfl, fun _ => Or.inl rfl⟩
  · refine ⟨by simp [signChar], fun a => ?_⟩
    simp only [signChar]
    split_ifs
    · exact Or.inl rfl
    · exact Or.inr rfl

theorem blockOf_prod_card_two (hm : m.IsMaximal) (h2 : (2 : BlocksAlgInt) ∈ m)
    (hZ : Nat.card Z = 2) {L : Type} [Group L] [Fintype L] {ε : Z → ℂ}
    (hε : ε ∈ ({1, signChar Z} : Set (Z → ℂ))) {θ : L → ℂ} (hθ : θ ∈ BlocksIrr L) :
    BlocksBlockOf m (Z × L) (outerProductCharacter ε θ) =
      {χ | ∃ ε' ∈ ({1, signChar Z} : Set (Z → ℂ)), ∃ θ' ∈ BlocksBlockOf m L θ,
        χ = outerProductCharacter ε' θ'} := by
  obtain ⟨hIrr, -⟩ := blocksIrr_prod_card_two hZ L
  have hmem : ∀ ε' ∈ ({1, signChar Z} : Set (Z → ℂ)), ∀ θ' ∈ BlocksIrr L,
      outerProductCharacter ε' θ' ∈ BlocksIrr (Z × L) := by
    intro ε' hε' θ' hθ'
    rw [hIrr]
    rcases hε' with rfl | rfl
    · exact ⟨θ', hθ', Or.inl rfl⟩
    · exact ⟨θ', hθ', Or.inr rfl⟩
  have hχ := hmem ε hε θ hθ
  obtain ⟨hε1, hεv⟩ := sign_values hε
  ext χ
  constructor
  · intro hχ'
    have hχIrr := hχ'.1
    rw [hIrr] at hχIrr
    obtain ⟨θ', hθ', hχeq⟩ := hχIrr
    have key : ∀ ε' ∈ ({1, signChar Z} : Set (Z → ℂ)), χ = outerProductCharacter ε' θ' →
        θ' ∈ BlocksBlockOf m L θ := by
      rintro ε' hε' rfl
      obtain ⟨hε'1, -⟩ := sign_values hε'
      apply mem_blockOf_of_centralChar_congr m hm L hθ hθ'
      intro zL hzL
      have := sameBlock_centralChar_congr m hm (Z × L) hχ hχ' (isCentralR_lift m hm hzL)
      rwa [centralChar_outerProduct_lift hε'1, centralChar_outerProduct_lift hε1] at this
    rcases hχeq with h | h
    · exact ⟨1, Or.inl rfl, θ', key 1 (Or.inl rfl) h, h⟩
    · exact ⟨signChar Z, Or.inr rfl, θ', key _ (Or.inr rfl) h, h⟩
  · rintro ⟨ε', hε', θ', hθ', rfl⟩
    obtain ⟨hε'1, hε'v⟩ := sign_values hε'
    apply mem_blockOf_of_centralChar_congr m hm (Z × L) hχ (hmem ε' hε' θ' hθ'.1)
    intro z hz
    rw [centralChar_outerProduct hε'1, centralChar_outerProduct hε1, ← Finset.sum_sub_distrib]
    apply localMaxIdeal_sum m hm
    intro a _
    have hR := centralChar_localRing m hm hθ (isCentralR_slice m hz a)
    have hM := sameBlock_centralChar_congr m hm L hθ hθ' (isCentralR_slice m hz a)
    have hsplit : ε' a * BlocksCentralChar θ' (fun x => z (a, x)) -
        ε a * BlocksCentralChar θ (fun x => z (a, x)) =
        (BlocksCentralChar θ' (fun x => z (a, x)) - BlocksCentralChar θ (fun x => z (a, x))) *
          ε' a + (ε' a - ε a) * BlocksCentralChar θ (fun x => z (a, x)) := by
      ring
    rw [hsplit]
    refine localMaxIdeal_add m hm (localMaxIdeal_mul_localRing m hm hM ?_)
      (localMaxIdeal_mul_localRing m hm ?_ hR)
    · rcases hε'v a with h | h <;> rw [h]
      · exact localRing_one m hm
      · exact localRing_neg m (localRing_one m hm)
    · rcases hε'v a with h | h <;> rcases hεv a with h' | h' <;> rw [h, h']
      · simpa using localMaxIdeal_zero m hm
      · exact mem_localMaxIdeal_of_eq_two_mul m hm h2 (localRing_one m hm) (by ring)
      · exact mem_localMaxIdeal_of_eq_two_mul m hm h2 (localRing_neg m (localRing_one m hm))
          (by ring)
      · simpa using localMaxIdeal_zero m hm

theorem principalBlock_prod_card_two (hm : m.IsMaximal) (h2 : (2 : BlocksAlgInt) ∈ m)
    (hZ : Nat.card Z = 2) (L : Type) [Group L] [Fintype L] :
    BlocksPrincipalBlock m (Z × L) =
      {χ | ∃ ε' ∈ ({1, signChar Z} : Set (Z → ℂ)), ∃ θ' ∈ BlocksPrincipalBlock m L,
        χ = outerProductCharacter ε' θ'} := by
  have h1 : (fun _ => (1 : ℂ)) = outerProductCharacter (1 : Z → ℂ) (fun _ : L => (1 : ℂ)) := by
    funext p
    simp [outerProductCharacter]
  rw [BlocksPrincipalBlock, h1, blockOf_prod_card_two m hm h2 hZ (Or.inl rfl) (trivial_mem_irr L)]
  rfl

theorem blocks_prod_card_two (hm : m.IsMaximal) (h2 : (2 : BlocksAlgInt) ∈ m)
    (hZ : Nat.card Z = 2) (L : Type) [Group L] [Fintype L] :
    {B | BlocksIsBlock m (Z × L) B} =
      (fun B : Set (L → ℂ) => {χ | ∃ ε ∈ ({1, signChar Z} : Set (Z → ℂ)), ∃ θ ∈ B,
        χ = outerProductCharacter ε θ}) '' {B | BlocksIsBlock m L B} := by
  obtain ⟨hIrr, -⟩ := blocksIrr_prod_card_two hZ L
  ext B
  simp only [Set.mem_ofPred_eq, Set.mem_image]
  constructor
  · rintro ⟨χ, hχ, rfl⟩
    rw [hIrr] at hχ
    obtain ⟨θ, hθ, h | h⟩ := hχ
    · exact ⟨_, ⟨θ, hθ, rfl⟩, by rw [h, blockOf_prod_card_two m hm h2 hZ (Or.inl rfl) hθ]⟩
    · exact ⟨_, ⟨θ, hθ, rfl⟩, by rw [h, blockOf_prod_card_two m hm h2 hZ (Or.inr rfl) hθ]⟩
  · rintro ⟨B', ⟨θ, hθ, rfl⟩, rfl⟩
    refine ⟨outerProductCharacter 1 θ, ?_, (blockOf_prod_card_two m hm h2 hZ (Or.inl rfl) hθ).symm⟩
    rw [hIrr]
    exact ⟨θ, hθ, Or.inl rfl⟩

end OrderTwo

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

theorem prod_psl2_blocks_of_mod_eight_eq_three (hF : ringChar F ≠ 2) (hq : 5 ≤ Fintype.card F)
    {ν : F} (hν : ¬ IsSquare ν) {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive)
    (h8 : Fintype.card F % 8 = 3) (m : Ideal BlocksAlgInt) (hm : m.IsMaximal)
    (h2 : (2 : BlocksAlgInt) ∈ m) {Z : Type} [Group Z] [Fintype Z] [DecidableEq Z]
    (hZ : Nat.card Z = 2) :
    BlocksPrincipalBlock m (Z × PSL(2, F)) = {χ | ∃ ε ∈ ({1, signChar Z} : Set (Z → ℂ)),
      ∃ θ ∈ ({1, steinberg F, halfPlus hF ψ ν, halfMinus hF ψ ν} : Set (PSL(2, F) → ℂ)),
        χ = outerProductCharacter ε θ} ∧
    (∀ ε ∈ ({1, signChar Z} : Set (Z → ℂ)), ∀ α : splitTorus F →* ℂˣ, α ^ 2 ≠ 1 →
      BlocksBlockOf m (Z × PSL(2, F)) (outerProductCharacter ε (principal α)) =
        {outerProductCharacter 1 (principal α),
          outerProductCharacter (signChar Z) (principal α)}) ∧
    (∀ ε ∈ ({1, signChar Z} : Set (Z → ℂ)), ∀ β : nonsplitTorus ν →* ℂˣ, β ^ 2 ≠ 1 →
      BlocksBlockOf m (Z × PSL(2, F)) (outerProductCharacter ε (discrete β)) =
        {χ | ∃ ε' ∈ ({1, signChar Z} : Set (Z → ℂ)),
          ∃ θ ∈ ({discrete β, discrete (β * nonsplitQuadChar ν)} : Set (PSL(2, F) → ℂ)),
            χ = outerProductCharacter ε' θ}) := by
  obtain ⟨hP, hR, hD⟩ := psl2_blocks_of_mod_eight_eq_three hF hq hν hψ h8 m hm h2
  refine ⟨?_, fun ε hε α hα => ?_, fun ε hε β hβ => ?_⟩
  · rw [principalBlock_prod_card_two m hm h2 hZ, hP]
  · rw [blockOf_prod_card_two m hm h2 hZ hε (principal_mem_blocksIrr hF hq hν hα), hR α hα]
    ext χ
    simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff, Set.mem_insert_iff,
      exists_eq_left]
    constructor
    · rintro ⟨ε', hε' | hε', rfl⟩ <;> subst hε'
      · exact Or.inl rfl
      · exact Or.inr rfl
    · rintro (rfl | rfl)
      · exact ⟨1, Or.inl rfl, rfl⟩
      · exact ⟨signChar Z, Or.inr rfl, rfl⟩
  · rw [blockOf_prod_card_two m hm h2 hZ hε (discrete_mem_blocksIrr hF hq hν hβ),
      (hD β hβ).2.2]

theorem prod_psl2_blocks_of_mod_eight_eq_five (hF : ringChar F ≠ 2) (hq : 5 ≤ Fintype.card F)
    {ν : F} (hν : ¬ IsSquare ν) {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive)
    (h8 : Fintype.card F % 8 = 5) (m : Ideal BlocksAlgInt) (hm : m.IsMaximal)
    (h2 : (2 : BlocksAlgInt) ∈ m) {Z : Type} [Group Z] [Fintype Z] [DecidableEq Z]
    (hZ : Nat.card Z = 2) :
    BlocksPrincipalBlock m (Z × PSL(2, F)) = {χ | ∃ ε ∈ ({1, signChar Z} : Set (Z → ℂ)),
      ∃ θ ∈ ({1, steinberg F, halfPlus hF ψ ν, halfMinus hF ψ ν} : Set (PSL(2, F) → ℂ)),
        χ = outerProductCharacter ε θ} ∧
    (∀ ε ∈ ({1, signChar Z} : Set (Z → ℂ)), ∀ β : nonsplitTorus ν →* ℂˣ, β ^ 2 ≠ 1 →
      BlocksBlockOf m (Z × PSL(2, F)) (outerProductCharacter ε (discrete β)) =
        {outerProductCharacter 1 (discrete β),
          outerProductCharacter (signChar Z) (discrete β)}) ∧
    (∀ ε ∈ ({1, signChar Z} : Set (Z → ℂ)), ∀ α : splitTorus F →* ℂˣ, α ^ 2 ≠ 1 →
      BlocksBlockOf m (Z × PSL(2, F)) (outerProductCharacter ε (principal α)) =
        {χ | ∃ ε' ∈ ({1, signChar Z} : Set (Z → ℂ)),
          ∃ θ ∈ ({principal α, principal (α * splitQuadChar F)} : Set (PSL(2, F) → ℂ)),
            χ = outerProductCharacter ε' θ}) := by
  obtain ⟨hP, hD, hR⟩ := psl2_blocks_of_mod_eight_eq_five hF hq hν hψ h8 m hm h2
  refine ⟨?_, fun ε hε β hβ => ?_, fun ε hε α hα => ?_⟩
  · rw [principalBlock_prod_card_two m hm h2 hZ, hP]
  · rw [blockOf_prod_card_two m hm h2 hZ hε (discrete_mem_blocksIrr hF hq hν hβ), hD β hβ]
    ext χ
    simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff, Set.mem_insert_iff,
      exists_eq_left]
    constructor
    · rintro ⟨ε', hε' | hε', rfl⟩ <;> subst hε'
      · exact Or.inl rfl
      · exact Or.inr rfl
    · rintro (rfl | rfl)
      · exact ⟨1, Or.inl rfl, rfl⟩
      · exact ⟨signChar Z, Or.inr rfl, rfl⟩
  · rw [blockOf_prod_card_two m hm h2 hZ hε (principal_mem_blocksIrr hF hq hν hα),
      (hR α hα).2.2]

end CFSG.PSL2Table
