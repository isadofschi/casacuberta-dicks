/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/BrauerSuzukiWallLinearCharacters.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionHelpers
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Congruence
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section1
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallDefs
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerPermutation
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerSuzuki
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CrossCharBrauer
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.DegreeBounds
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.PermutationBasisOrbits
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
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
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Basic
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
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixedPoints
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# Linear characters in the Brauer--Suzuki--Wall configuration

This is the first character-theoretic step of `refs/bender-bsw.tex`, lines
104--110.  When `4 < |K|`, each of the two fibers of evaluation at the
distinguished involution `t` contains a character not fixed by the inverting
involution `s`.

The existence theorem is stated using homomorphisms `K →* ℂˣ` and the stable
condition `χ ^ 2 ≠ 1`.  The final theorem converts that condition to the exact
`conjChar` inequality used by index-two induction, without putting a fragile
normalization proof in the existence statement.
-/

namespace CFSG.GorensteinWalter

open BenderGlauberman
open Theory.Character

noncomputable section

universe u

/-- The identity and `t` are the only elements of `K` whose square is one. -/
private theorem BrauerSuzukiWallHypotheses.eq_one_or_t_of_sq_eq_one
    {G : Type u} [Group G] [Finite G]
    (h : BrauerSuzukiWallHypotheses G) (x : h.K) (hx : x ^ 2 = 1) :
    x = 1 ∨ x = ⟨h.t, h.t_mem_K⟩ := by
  classical
  let Z : Subgroup G := Subgroup.zpowers h.t
  have htOrder : orderOf h.t = 2 :=
    orderOf_eq_prime h.t_involution.2 h.t_involution.1
  have hZcard : Nat.card Z = 2 := by
    simp [Z, Nat.card_zpowers, htOrder]
  have htZ : h.t ∈ Z := Subgroup.mem_zpowers h.t
  have htZne : (⟨h.t, htZ⟩ : Z) ≠ 1 := by
    intro heq
    exact h.t_involution.1 (congrArg Subtype.val heq)
  have hZeq : ∀ z : Z, z = 1 ∨ z = ⟨h.t, htZ⟩ := by
    intro z
    by_cases hz : z = 1
    · exact Or.inl hz
    · rcases (Nat.card_eq_two_iff' (1 : Z)).mp hZcard with
        ⟨z0, _hz0ne, hz0uniq⟩
      exact Or.inr
        ((hz0uniq z hz).trans (hz0uniq ⟨h.t, htZ⟩ htZne).symm)
  have hxG2 : (x : G) * (x : G) = 1 := by
    simpa [pow_two] using congrArg Subtype.val hx
  have hxInv : (x : G)⁻¹ = (x : G) :=
    inv_eq_of_mul_eq_one_right hxG2
  have hsfix : h.s * (x : G) * h.s⁻¹ = (x : G) := by
    rw [h.s_inverts_K (x : G) x.2, hxInv]
  have hxcent : (x : G) ∈ Subgroup.centralizer ({h.s} : Set G) := by
    rw [Subgroup.mem_centralizer_iff]
    intro z hz
    have hzs : z = h.s := by simpa using hz
    rw [hzs]
    have hcomm := congrArg (fun q : G => q * h.s) hsfix
    simpa [mul_assoc] using hcomm
  have hxZ : (x : G) ∈ Z := by
    have hxInf :
        (x : G) ∈ h.K ⊓ Subgroup.centralizer ({h.s} : Set G) :=
      ⟨x.2, hxcent⟩
    rw [h.fixed_subgroup_eq] at hxInf
    exact hxInf
  rcases hZeq ⟨(x : G), hxZ⟩ with hx1 | hxt
  · left
    apply Subtype.ext
    exact congrArg (fun z : Z => (z : G)) hx1
  · right
    apply Subtype.ext
    exact congrArg (fun z : Z => (z : G)) hxt

/-- If `4 < |K|`, there are linear characters `ρ, σ` of `K`, not of order
dividing two, with `ρ(t) = 1` and `σ(t) = -1` respectively.  Since `s` acts
on `K` by inversion, `χ ^ 2 ≠ 1` is the proof-independent form of saying
that `χ` is not fixed by `s`. -/
public theorem BrauerSuzukiWallHypotheses.exists_linearCharacters_of_four_lt_card_K
    {G : Type u} [Group G] [Finite G]
    (h : BrauerSuzukiWallHypotheses G)
    (hk : 4 < Nat.card h.K) :
    ∃ ρ σ : h.K →* ℂˣ,
      IsLinearCharacter (LambdaChar ρ) ∧
      IsLinearCharacter (LambdaChar σ) ∧
      LambdaChar ρ ⟨h.t, h.t_mem_K⟩ = 1 ∧
      LambdaChar σ ⟨h.t, h.t_mem_K⟩ = -1 ∧
      ρ ^ 2 ≠ 1 ∧ σ ^ 2 ≠ 1 := by
  classical
  let : Fintype h.K := Fintype.ofFinite h.K
  let : IsMulCommutative h.K := h.K_commutative
  let : CommGroup h.K := IsMulCommutative.instCommGroup
  let : Fintype (h.K →* ℂˣ) := instFintypeMonoidHomUnits
  let tK : h.K := ⟨h.t, h.t_mem_K⟩
  let positive := Finset.univ.filter
    (fun χ : h.K →* ℂˣ => ((χ tK : ℂˣ) : ℂ) = 1)
  let negative := Finset.univ.filter
    (fun χ : h.K →* ℂˣ => ((χ tK : ℂˣ) : ℂ) = -1)
  let fixed := Finset.univ.filter (fun χ : h.K →* ℂˣ => χ ^ 2 = 1)
  have htK2 : tK ^ 2 = 1 := by
    apply Subtype.ext
    exact h.t_involution.2
  have htKne : tK ≠ 1 := by
    intro heq
    exact h.t_involution.1 (congrArg Subtype.val heq)
  have hevalSq (χ : h.K →* ℂˣ) : ((χ tK : ℂˣ) : ℂ) ^ 2 = 1 := by
    have hsq : (χ tK) ^ 2 = 1 := by
      calc
        (χ tK) ^ 2 = χ (tK ^ 2) := by rw [map_pow]
        _ = 1 := by rw [htK2]; simp
    exact congrArg (fun z : ℂˣ => (z : ℂ)) hsq
  obtain ⟨χneg, hχnegUnit⟩ :=
    CommGroup.exists_apply_ne_one_of_hasEnoughRootsOfUnity h.K ℂ htKne
  have hχneg : ((χneg tK : ℂˣ) : ℂ) = -1 := by
    rcases sq_eq_one_iff.mp (hevalSq χneg) with h1 | hm1
    · exact False.elim (hχnegUnit (Units.ext h1))
    · exact hm1
  have hnegativePositive : negative.card = positive.card := by
    refine Finset.card_bij (fun χ _ => χneg * χ) ?_ ?_ ?_
    · intro χ hχ
      simp only [Finset.mem_filter, Finset.mem_univ, true_and,
        negative, positive] at hχ ⊢
      simp [hχ, hχneg]
    · intro χ₁ _hχ₁ χ₂ _hχ₂ heq
      exact mul_left_cancel heq
    · intro χ hχ
      simp only [Finset.mem_filter, Finset.mem_univ, true_and,
        positive] at hχ
      refine ⟨χneg⁻¹ * χ, ?_, ?_⟩
      · simp only [Finset.mem_filter, Finset.mem_univ, true_and,
          negative]
        simp [hχ, hχneg]
      · simp
  have hpartition : Finset.univ = positive ∪ negative := by
    ext χ
    simp only [Finset.mem_univ, true_iff, Finset.mem_union,
      Finset.mem_filter, true_and, positive, negative]
    exact sq_eq_one_iff.mp (hevalSq χ)
  have hdisjoint : Disjoint positive negative := by
    rw [Finset.disjoint_iff_ne]
    intro a ha b hb hab
    have ha1 : ((a tK : ℂˣ) : ℂ) = 1 := (Finset.mem_filter.mp ha).2
    have hb1 : ((b tK : ℂˣ) : ℂ) = -1 :=
      (Finset.mem_filter.mp hb).2
    have hcontra : (1 : ℂ) = -1 :=
      ha1.symm.trans (by simpa [hab] using hb1)
    norm_num at hcontra
  have hsum :
      positive.card + negative.card = Fintype.card (h.K →* ℂˣ) := by
    rw [← Finset.card_union_of_disjoint hdisjoint, ← hpartition]
    simp
  have hdualCard : Fintype.card (h.K →* ℂˣ) = Nat.card h.K := by
    rw [Fintype.card_eq_nat_card]
    exact CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity h.K ℂ
  have hpositiveCard : positive.card * 2 = Nat.card h.K := by
    rw [hnegativePositive] at hsum
    rw [hdualCard] at hsum
    omega
  have hpositiveGt : 2 < positive.card := by omega
  have hnegativeGt : 2 < negative.card := by omega
  let pair : Finset h.K := {1, tK}
  let dualEquiv : (h.K →* ℂˣ) ≃* h.K :=
    Classical.choice
      (CommGroup.monoidHom_mulEquiv_of_hasEnoughRootsOfUnity h.K ℂ)
  have hmaps :
      Set.MapsTo dualEquiv (fixed : Set (h.K →* ℂˣ)) (pair : Set h.K) := by
    intro χ hχ
    have hχsq : χ ^ 2 = 1 := (Finset.mem_filter.mp hχ).2
    have heχsq : (dualEquiv χ) ^ 2 = 1 := by
      rw [← map_pow dualEquiv χ 2, hχsq, map_one]
    rcases h.eq_one_or_t_of_sq_eq_one (dualEquiv χ) heχsq with he1 | het
    · simp [pair, he1]
    · simp [pair, tK, het]
  have hfixedPair : fixed.card ≤ pair.card :=
    Finset.card_le_card_of_injOn
      dualEquiv hmaps dualEquiv.injective.injOn
  have hpairCard : pair.card = 2 := by
    simp [pair, Ne.symm htKne]
  have hfixedLe : fixed.card ≤ 2 := by
    simpa [hpairCard] using hfixedPair
  obtain ⟨ρ, hρPositive, hρFixed⟩ :=
    Finset.exists_mem_notMem_of_card_lt_card
      (lt_of_le_of_lt hfixedLe hpositiveGt)
  obtain ⟨σ, hσNegative, hσFixed⟩ :=
    Finset.exists_mem_notMem_of_card_lt_card
      (lt_of_le_of_lt hfixedLe hnegativeGt)
  have hρt : LambdaChar ρ tK = 1 :=
    (Finset.mem_filter.mp hρPositive).2
  have hσt : LambdaChar σ tK = -1 :=
    (Finset.mem_filter.mp hσNegative).2
  have hρsq : ρ ^ 2 ≠ 1 := by
    intro hsq
    exact hρFixed (by simp [fixed, hsq])
  have hσsq : σ ^ 2 ≠ 1 := by
    intro hsq
    exact hσFixed (by simp [fixed, hsq])
  refine ⟨ρ, σ, ?_, ?_, hρt, hσt, hρsq, hσsq⟩
  · exact isLinearCharacter_of_hom ρ
  · exact isLinearCharacter_of_hom σ

/-- Conjugation by the distinguished involution preserves `K`. -/
public theorem BrauerSuzukiWallHypotheses.s_normalizes_K
    {G : Type u} [Group G] [Finite G]
    (h : BrauerSuzukiWallHypotheses G) :
    ∀ x : h.K, h.s * (x : G) * h.s⁻¹ ∈ h.K := by
  intro x
  rw [h.s_inverts_K (x : G) x.2]
  exact h.K.inv_mem x.2

/-- A linear character whose square is nontrivial is not fixed by the
`conjChar` action of `s`.  This is the exact non-fixed hypothesis consumed by
the index-two induction lemmas. -/
public theorem BrauerSuzukiWallHypotheses.conjChar_ne_of_sq_ne_one
    {G : Type u} [Group G] [Finite G]
    (h : BrauerSuzukiWallHypotheses G)
    (χ : h.K →* ℂˣ) (hχsq : χ ^ 2 ≠ 1) :
    conjChar h.K h.s_normalizes_K (LambdaChar χ) ≠ LambdaChar χ := by
  intro hfix
  apply hχsq
  apply MonoidHom.ext
  intro x
  have hconj :
      conjMonoidHom h.K h.s h.s_normalizes_K x = x⁻¹ := by
    apply Subtype.ext
    exact h.s_inverts_K (x : G) x.2
  have hval := congrFun hfix x
  change ((χ (conjMonoidHom h.K h.s h.s_normalizes_K x) : ℂˣ) : ℂ) =
    ((χ x : ℂˣ) : ℂ) at hval
  rw [hconj] at hval
  have hunit : χ x⁻¹ = χ x := Units.ext hval
  have hxmul : χ x * χ x = 1 := by
    nth_rw 1 [← hunit]
    rw [map_inv]
    exact inv_mul_cancel (χ x)
  simpa [pow_two] using hxmul

end

end CFSG.GorensteinWalter
