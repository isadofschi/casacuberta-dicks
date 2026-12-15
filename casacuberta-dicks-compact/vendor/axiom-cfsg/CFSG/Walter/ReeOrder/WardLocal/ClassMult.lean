/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/WardLocal/ClassMult.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.Assembly.Defs
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BimoduleTrace
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BlockOrthogonality
public import CFSG.CharacterTheory.BlockSectionOrthogonality.Characters
public import CFSG.CharacterTheory.BlockSectionOrthogonality.GroupAlgebraSpectral
public import CFSG.CharacterTheory.BlockSectionOrthogonality.LocalCoefficients
public import CFSG.CharacterTheory.BlockSectionOrthogonality.PermutationTrace
public import CFSG.CharacterTheory.Blocks.Defs
public import CFSG.CharacterTheory.Blocks.VirtualCharacterRing
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.LocalCoefficientRing
public import CFSG.CharacterTheory.PSL2Table.Basic
public import CFSG.CharacterTheory.PSL2Table.Complete
public import CFSG.CharacterTheory.SmallDefect.Basic
public import CFSG.CharacterTheory.SmallDefect.ClassMultiplication
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.FixedPointComplementAction
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.NormalPQuotientNilpotent
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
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
public import CFSG.Walter.ReeOrder.Ward.Columns4
public import CFSG.Walter.ReeOrder.Ward.Eta
public import CFSG.Walter.ReeOrder.Ward.LSums
public import CFSG.Walter.ReeOrder.Ward.PBlock
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.ReeOrder.WardLocal.Block
public import CFSG.Walter.ReeOrder.WardLocal.Three
public import Mathlib
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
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
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Rat
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.IsFormallyReal
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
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
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.PosDef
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
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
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
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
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
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical

namespace CFSG.Walter.WardLocal

open CFSG.Walter.Ward CFSG.SmallDefect CFSG.BlockSectionOrthogonality.Helpers CFSG.DirectProduct

variable {G : Type} [Group G] [Fintype G]

@[expose] noncomputable def cls (x : G) : Finset G := Finset.univ.filter fun g => IsConj g x

theorem mem_cls {x g : G} : g ∈ cls x ↔ IsConj g x := by simp [cls]

theorem cls_invariant (x : G) : ∀ g ∈ cls x, ∀ c : G, c * g * c⁻¹ ∈ cls x := by
  intro g hg c
  rw [mem_cls] at hg ⊢
  exact (isConj_iff.mpr ⟨c, rfl⟩).symm.trans hg

theorem sum_cls {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) (x : G) :
    ∑ g ∈ cls x, χ g = (Nat.card (ConjClasses.mk x).carrier : ℂ) * χ x := by
  have h := sum_isConj_mul (blocksVChar_isClassFunction (AddSubgroup.subset_closure hχ)) x
  rw [← h, cls, Finset.sum_filter]
  refine Finset.sum_congr rfl fun g _ => ?_
  split_ifs <;> simp

theorem class_mult (x y z : G) :
    (((cls x ×ˢ cls y).filter fun p => p.1 * p.2 = z).card : ℂ) *
        Nat.card (Subgroup.centralizer ({x} : Set G)) *
        Nat.card (Subgroup.centralizer ({y} : Set G)) =
      Nat.card G * ∑ χ ∈ (irreducibles_finite G).toFinset,
        χ x * χ y * starRingEnd ℂ (χ z) / χ 1 := by
  rw [card_mul_eq _ _ (cls_invariant x) (cls_invariant y)]
  have hsum : ∀ χ ∈ (irreducibles_finite G).toFinset,
      (∑ g ∈ cls x, χ g) * (∑ g ∈ cls y, χ g) * starRingEnd ℂ (χ z) / χ 1 =
        (Nat.card (ConjClasses.mk x).carrier : ℂ) * Nat.card (ConjClasses.mk y).carrier *
          (χ x * χ y * starRingEnd ℂ (χ z) / χ 1) := by
    intro χ hχ
    rw [Set.Finite.mem_toFinset] at hχ
    rw [sum_cls hχ, sum_cls hχ]
    ring
  rw [Finset.sum_congr rfl hsum, ← Finset.mul_sum]
  have hx : (Nat.card (ConjClasses.mk x).carrier : ℂ) *
      Nat.card (Subgroup.centralizer ({x} : Set G)) = Nat.card G := by
    exact_mod_cast card_conjClass_mul_card_centralizer x
  have hy : (Nat.card (ConjClasses.mk y).carrier : ℂ) *
      Nat.card (Subgroup.centralizer ({y} : Set G)) = Nat.card G := by
    exact_mod_cast card_conjClass_mul_card_centralizer y
  have hG0 : (Nat.card G : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
  set Sm := ∑ χ ∈ (irreducibles_finite G).toFinset, χ x * χ y * starRingEnd ℂ (χ z) / χ 1
  calc (Nat.card G : ℂ)⁻¹ * ((Nat.card (ConjClasses.mk x).carrier : ℂ) *
          Nat.card (ConjClasses.mk y).carrier * Sm) *
        Nat.card (Subgroup.centralizer ({x} : Set G)) *
        Nat.card (Subgroup.centralizer ({y} : Set G))
      = (Nat.card G : ℂ)⁻¹ * Sm * ((Nat.card (ConjClasses.mk x).carrier : ℂ) *
          Nat.card (Subgroup.centralizer ({x} : Set G))) *
          ((Nat.card (ConjClasses.mk y).carrier : ℂ) *
          Nat.card (Subgroup.centralizer ({y} : Set G))) := by ring
    _ = Nat.card G * Sm := by rw [hx, hy]; field_simp

theorem sum_normSq_le (x : G) {X : Finset (G → ℂ)} (hX : X ⊆ (irreducibles_finite G).toFinset) :
    ∑ χ ∈ X, Complex.normSq (χ x) ≤ Nat.card (Subgroup.centralizer ({x} : Set G)) := by
  have h := sum_irr_mul_conj x x
  simp only [IsConj.refl, ↓reduceIte] at h
  have h' : ∑ χ ∈ (irreducibles_finite G).toFinset, Complex.normSq (χ x) =
      Nat.card (Subgroup.centralizer ({x} : Set G)) := by
    have := congrArg Complex.re h
    simp only [Complex.re_sum, Complex.mul_conj, Complex.ofReal_re, Complex.natCast_re] at this
    exact this
  rw [← h']
  exact Finset.sum_le_sum_of_subset_of_nonneg hX fun χ _ _ => Complex.normSq_nonneg _

namespace Block

variable {L : Type} [Group L] [Fintype L] {q : ℕ} {S : WardSetup G L q (-1)} {D : S.EtaData}
  {m : ℕ} (B : Block S D m) {k : ℕ} (hq : q = 3 ^ (2 * k + 1))
  (hG : Nat.card G = q ^ 3 * (q ^ 3 + 1) * (q - 1))
include hq hG

omit hq hG in
theorem xi_one : B.ξ₂ 1 = (q : ℂ) ^ 2 - q + 1 ∧ B.ξ₃ 1 = (q : ℂ) ^ 3 ∧
    B.ξ₄ 1 = (q : ℂ) * ((q : ℂ) ^ 2 - q + 1) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [← deg_eq B.irr_2, B.deg_2]; push_cast; ring
  · rw [← deg_eq B.irr_3, B.deg_3]; push_cast; ring
  · rw [← deg_eq B.irr_4, B.deg_4]; push_cast; ring

theorem sum_R {x y : G} (hx : Odd (orderOf x)) (hx3 : 3 ∣ orderOf x) (hy : Odd (orderOf y))
    (hy3 : 3 ∣ orderOf y) {r : L} (hr : r ∈ S.W.Ro) (hr1 : r ≠ 1) :
    ∑ χ ∈ (irreducibles_finite G).toFinset, χ x * χ y * starRingEnd ℂ (χ (S.κ r)) / χ 1 =
      1 + B.ξ₂ x * B.ξ₂ y / ((q : ℂ) ^ 2 - q + 1) +
        B.ξ₄ x * B.ξ₄ y / ((q : ℂ) * ((q : ℂ) ^ 2 - q + 1)) - 2 / ((q : ℂ) ^ 3 + 1) := by
  rw [D.sum_split]
  have hθ : ∀ j : S.W.RFam, starRingEnd ℂ (j.1 r) = j.1 r := fun j => by
    have := congrFun (S.W.conj_R j.1 j.2) r
    simpa using this
  have hsumθ : ∑ j : S.W.RFam, j.1 r = -1 := by
    rw [Finset.sum_coe_sort S.W.RFam (fun θ => θ r), S.W.sum_R_Ro hr hr1]
    simp
  have hη1 : ∀ j, D.η j 1 = (q : ℂ) ^ 3 + 1 := fun j => by
    rw [D.η_one j, B.dη_eq]; push_cast; ring
  have hη1' : ∀ j, D.η' j 1 = (q : ℂ) ^ 3 + 1 := fun j => by
    rw [D.η'_one j, B.dη_eq]; push_cast; ring
  have e1 : ∑ j, D.η j x * D.η j y * starRingEnd ℂ (D.η j (S.κ r)) / D.η j 1 =
      -1 / ((q : ℂ) ^ 3 + 1) := by
    simp only [fun j => (B.eta_eq_one hq hG hx hx3 j).1, fun j => (B.eta_eq_one hq hG hy hy3 j).1,
      fun j => WardSetup.EtaData.τ_η_eq D j hr hr1, B.ε_eq, Int.cast_one, one_mul, hθ, hη1,
      mul_one, ← Finset.sum_div, hsumθ]
  have e2 : ∑ j, D.η' j x * D.η' j y * starRingEnd ℂ (D.η' j (S.κ r)) / D.η' j 1 =
      -1 / ((q : ℂ) ^ 3 + 1) := by
    simp only [fun j => (B.eta_eq_one hq hG hx hx3 j).2.1,
      fun j => (B.eta_eq_one hq hG hy hy3 j).2.1, fun j => WardSetup.EtaData.τ_η'_eq D j hr hr1,
      B.ε_eq, Int.cast_one, one_mul, hθ, hη1', mul_one, ← Finset.sum_div, hsumθ]
  have e3 : ∑ χ ∈ D.NE, χ x * χ y * starRingEnd ℂ (χ (S.κ r)) / χ 1 =
      1 + B.ξ₂ x * B.ξ₂ y / ((q : ℂ) ^ 2 - q + 1) +
        B.ξ₄ x * B.ξ₄ y / ((q : ℂ) * ((q : ℂ) ^ 2 - q + 1)) := by
    have hsub : S.S1 ⊆ D.NE := fun χ hχ => D.S1_NE hχ
    rw [← Finset.sum_subset hsub (fun χ hχ hnot => by
      rw [D.τ_NE hχ hr hr1, D.z_off hχ hnot]; simp), B.sum_S1]
    obtain ⟨h2, h3, h4⟩ := B.xi_one
    simp only [D.τ_NE (D.S1_NE (show (1 : G → ℂ) ∈ S.S1 from S.one_S1)) hr hr1,
      D.τ_NE (D.S1_NE (show B.ξ₂ ∈ S.S1 by rw [B.hS1]; simp)) hr hr1,
      D.τ_NE (D.S1_NE (show B.ξ₃ ∈ S.S1 by rw [B.hS1]; simp)) hr hr1,
      D.τ_NE (D.S1_NE (show B.ξ₄ ∈ S.S1 by rw [B.hS1]; simp)) hr hr1,
      WardSetup.EtaData.z_one (S := S), B.z_2, B.z_3, B.z_4, B.xi3_eq_zero hq hG hx3, h2, h4]
    simp
  rw [e1, e2, e3]
  ring

end Block

end CFSG.Walter.WardLocal
