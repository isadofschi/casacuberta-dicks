/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/Ward/Symm.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BimoduleTrace
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BlockOrthogonality
public import CFSG.CharacterTheory.BlockSectionOrthogonality.GroupAlgebraSpectral
public import CFSG.CharacterTheory.BlockSectionOrthogonality.LocalCoefficients
public import CFSG.CharacterTheory.BlockSectionOrthogonality.PermutationTrace
public import CFSG.CharacterTheory.Blocks.Defs
public import CFSG.CharacterTheory.Blocks.InnerProduct
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.Characters
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.LocalCoefficientRing
public import CFSG.CharacterTheory.PSL2Table.Basic
public import CFSG.CharacterTheory.PSL2Table.Complete
public import CFSG.CharacterTheory.SmallDefect.FrobeniusSchur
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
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
public import CFSG.Walter.ReeOrder.Ward.BasicSet
public import CFSG.Walter.ReeOrder.Ward.CharTools
public import CFSG.Walter.ReeOrder.Ward.Columns
public import CFSG.Walter.ReeOrder.Ward.Columns4
public import CFSG.Walter.ReeOrder.Ward.Eta
public import CFSG.Walter.ReeOrder.Ward.FSCount
public import CFSG.Walter.ReeOrder.Ward.LTable
public import CFSG.Walter.ReeOrder.Ward.Sections
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Seven
public import CFSG.Walter.ReeOrder.Ward.Values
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
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Ring.GeomSum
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
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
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

open scoped BigOperators Classical

namespace CFSG.Walter.Ward

open CFSG.SmallDefect CFSG.BlockSectionOrthogonality.Helpers

variable {G : Type} [Group G] [Fintype G]

theorem inner_conj_left {L : Type} [Group L] [Fintype L] (f Φ : L → ℂ) :
    BlocksInnerProduct (starRingEnd ℂ ∘ f) Φ =
      starRingEnd ℂ (BlocksInnerProduct f (starRingEnd ℂ ∘ Φ)) := by
  unfold BlocksInnerProduct
  rw [map_mul, map_inv₀, Complex.conj_natCast, map_sum]
  congr 1
  refine Finset.sum_congr rfl fun y _ => ?_
  simp

theorem nu_conj {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) : nu (starRingEnd ℂ ∘ χ) = nu χ := by
  have h1 : fsIndicator (starRingEnd ℂ ∘ χ) = starRingEnd ℂ (fsIndicator χ) := by
    unfold fsIndicator
    rw [map_mul, map_inv₀, Complex.conj_natCast, map_sum]
    rfl
  have h2 : starRingEnd ℂ (fsIndicator χ) = fsIndicator χ := by
    rcases (fsIndicator_spec hχ).1 with h | h | h <;> rw [h] <;> simp
  have h3 := nu_spec (irr_conj hχ)
  rw [h1, h2, ← nu_spec hχ] at h3
  exact_mod_cast h3

theorem deg_conj {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) : deg (starRingEnd ℂ ∘ χ) = deg χ := by
  have h : ((deg (starRingEnd ℂ ∘ χ) : ℤ) : ℂ) = ((deg χ : ℤ) : ℂ) := by
    rw [deg_eq (irr_conj hχ), deg_eq hχ, Function.comp_apply, conj_one hχ]
  exact_mod_cast h

theorem nu_pow {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) {k : ℕ} (hk : (Nat.card G).Coprime k) :
    nu (fun g => χ (g ^ k)) = nu χ := by
  have h1 : fsIndicator (fun g => χ (g ^ k)) = fsIndicator χ := by
    unfold fsIndicator
    congr 1
    refine Fintype.sum_equiv (powCoprime hk) _ _ fun g => ?_
    simp only [powCoprime_apply]
    rw [(Commute.refl g).mul_pow]
  have h3 := nu_spec (irr_pow hχ hk)
  rw [h1, ← nu_spec hχ] at h3
  exact_mod_cast h3

theorem deg_pow {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) {k : ℕ} (hk : (Nat.card G).Coprime k) :
    deg (fun g => χ (g ^ k)) = deg χ := by
  have h : ((deg (fun g => χ (g ^ k)) : ℤ) : ℂ) = ((deg χ : ℤ) : ℂ) := by
    rw [deg_eq (irr_pow hχ hk), deg_eq hχ, one_pow]
  exact_mod_cast h

namespace WardSetup

variable {L : Type} [Group L] [Fintype L] {q : ℕ} {e : ℤ} (S : WardSetup G L q e)

theorem σ_conj (χ : G → ℂ) : S.σ (starRingEnd ℂ ∘ χ) = starRingEnd ℂ ∘ S.σ χ := rfl

theorem conjΦ1 : starRingEnd ℂ ∘ S.W.Φ1 = S.W.Φ1 := by
  funext y
  have h := congrFun S.W.conj_θ4 y
  simp only [Function.comp_apply] at h
  simp only [WardL.Φ1, Function.comp_apply, Pi.sub_apply, Pi.smul_apply, Pi.one_apply,
    smul_eq_mul, map_sub, map_mul, map_one, map_intCast, h]

theorem conjΦ2 : starRingEnd ℂ ∘ S.W.Φ2 = if e = -1 then S.W.Φ3 else S.W.Φ2 := by
  funext y
  have h2 := congrFun S.W.conj_θ2 y
  have h4 := congrFun S.W.conj_θ4 y
  simp only [Function.comp_apply] at h2 h4
  by_cases he : e = -1
  · rw [ite_eq_left he] at h2 ⊢
    simp only [WardL.Φ2, WardL.Φ3, Function.comp_apply, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, map_mul, map_neg, map_add, map_intCast, h2, h4]
  · rw [ite_eq_right he] at h2 ⊢
    simp only [WardL.Φ2, Function.comp_apply, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, map_mul, map_neg, map_add, map_intCast, h2, h4]

theorem conjΦ3 : starRingEnd ℂ ∘ S.W.Φ3 = if e = -1 then S.W.Φ2 else S.W.Φ3 := by
  funext y
  have h3 := congrFun S.W.conj_θ3 y
  have h4 := congrFun S.W.conj_θ4 y
  simp only [Function.comp_apply] at h3 h4
  by_cases he : e = -1
  · rw [ite_eq_left he] at h3 ⊢
    simp only [WardL.Φ2, WardL.Φ3, Function.comp_apply, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, map_mul, map_neg, map_add, map_intCast, h3, h4]
  · rw [ite_eq_right he] at h3 ⊢
    simp only [WardL.Φ3, Function.comp_apply, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, map_mul, map_neg, map_add, map_intCast, h3, h4]

theorem conj_d1 {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) : S.d1 (starRingEnd ℂ ∘ χ) = S.d1 χ := by
  have h := S.inner_Φ1 (irr_conj hχ)
  rw [S.σ_conj, inner_conj_left, S.conjΦ1, S.inner_Φ1 hχ, map_intCast] at h
  exact_mod_cast h.symm

theorem conj_d2 {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) :
    S.d2 (starRingEnd ℂ ∘ χ) = if e = -1 then S.d3 χ else S.d2 χ := by
  have h := S.inner_Φ2 (irr_conj hχ)
  rw [S.σ_conj, inner_conj_left, S.conjΦ2] at h
  by_cases he : e = -1
  · rw [ite_eq_left he] at h ⊢
    rw [S.inner_Φ3 hχ, map_intCast] at h
    exact_mod_cast h.symm
  · rw [ite_eq_right he] at h ⊢
    rw [S.inner_Φ2 hχ, map_intCast] at h
    exact_mod_cast h.symm

theorem conj_d3 {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) :
    S.d3 (starRingEnd ℂ ∘ χ) = if e = -1 then S.d2 χ else S.d3 χ := by
  have h := S.inner_Φ3 (irr_conj hχ)
  rw [S.σ_conj, inner_conj_left, S.conjΦ3] at h
  by_cases he : e = -1
  · rw [ite_eq_left he] at h ⊢
    rw [S.inner_Φ2 hχ, map_intCast] at h
    exact_mod_cast h.symm
  · rw [ite_eq_right he] at h ⊢
    rw [S.inner_Φ3 hχ, map_intCast] at h
    exact_mod_cast h.symm

noncomputable def kg : ℕ :=
  (S.W.galois (2 * Nat.card G * Nat.card L)
    (Nat.mul_pos (Nat.mul_pos two_pos Nat.card_pos) Nat.card_pos)).choose

theorem kg_spec : (S.kg).Coprime (2 * Nat.card G * Nat.card L) ∧
    (fun y => S.W.θ2 (y ^ S.kg)) = S.W.θ3 ∧ (fun y => S.W.θ3 (y ^ S.kg)) = S.W.θ2 ∧
    (fun y => S.W.θ4 (y ^ S.kg)) = S.W.θ4 :=
  (S.W.galois (2 * Nat.card G * Nat.card L)
    (Nat.mul_pos (Nat.mul_pos two_pos Nat.card_pos) Nat.card_pos)).choose_spec

theorem kg_cop_G : (Nat.card G).Coprime S.kg :=
  (Nat.Coprime.coprime_dvd_right (⟨2 * Nat.card L, by ring⟩ : Nat.card G ∣
    2 * Nat.card G * Nat.card L) S.kg_spec.1).symm

theorem kg_cop_L : (Nat.card L).Coprime S.kg :=
  (Nat.Coprime.coprime_dvd_right (⟨2 * Nat.card G, by ring⟩ : Nat.card L ∣
    2 * Nat.card G * Nat.card L) S.kg_spec.1).symm

theorem kg_odd : Odd S.kg := by
  have h := Nat.Coprime.coprime_dvd_right (⟨Nat.card G * Nat.card L, by ring⟩ : 2 ∣
    2 * Nat.card G * Nat.card L) S.kg_spec.1
  exact Nat.odd_iff.mpr (Nat.coprime_two_right.mp h |> Nat.odd_iff.mp)

@[expose] noncomputable def pw (χ : G → ℂ) : G → ℂ := fun g => χ (g ^ S.kg)

theorem pw_mem {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) : S.pw χ ∈ BlocksIrr G :=
  irr_pow hχ S.kg_cop_G

theorem σ_pw (χ : G → ℂ) (y : L) : S.σ (S.pw χ) y = S.σ χ (y ^ S.kg) := by
  simp only [σ, pw, map_pow]
  rw [(S.commJ y).mul_pow]
  obtain ⟨m, hm⟩ := S.kg_odd
  rw [hm, pow_succ, pow_mul, sq, S.J_mul, one_pow, one_mul]

theorem inner_pw (f Φ Ψ : L → ℂ) (hΦΨ : ∀ y, Ψ (y ^ S.kg) = Φ y) :
    BlocksInnerProduct (fun y => f (y ^ S.kg)) Φ = BlocksInnerProduct f Ψ := by
  unfold BlocksInnerProduct
  congr 1
  refine Fintype.sum_equiv (powCoprime S.kg_cop_L) _ _ fun y => ?_
  simp only [powCoprime_apply, ← hΦΨ y]

theorem Φ1_pw (y : L) : S.W.Φ1 (y ^ S.kg) = S.W.Φ1 y := by
  have h4 := congrFun S.kg_spec.2.2.2 y
  simp [WardL.Φ1, h4]

theorem Φ3_pw (y : L) : S.W.Φ3 (y ^ S.kg) = S.W.Φ2 y := by
  have h3 := congrFun S.kg_spec.2.2.1 y
  have h4 := congrFun S.kg_spec.2.2.2 y
  simp [WardL.Φ2, WardL.Φ3, h3, h4]

theorem Φ2_pw (y : L) : S.W.Φ2 (y ^ S.kg) = S.W.Φ3 y := by
  have h2 := congrFun S.kg_spec.2.1 y
  have h4 := congrFun S.kg_spec.2.2.2 y
  simp [WardL.Φ2, WardL.Φ3, h2, h4]

theorem pw_d1 {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) : S.d1 (S.pw χ) = S.d1 χ := by
  have h := S.inner_Φ1 (S.pw_mem hχ)
  rw [show S.σ (S.pw χ) = fun y => S.σ χ (y ^ S.kg) from funext (S.σ_pw χ),
    S.inner_pw _ _ _ S.Φ1_pw, S.inner_Φ1 hχ] at h
  exact_mod_cast h.symm

theorem pw_d2 {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) : S.d2 (S.pw χ) = S.d3 χ := by
  have h := S.inner_Φ2 (S.pw_mem hχ)
  rw [show S.σ (S.pw χ) = fun y => S.σ χ (y ^ S.kg) from funext (S.σ_pw χ),
    S.inner_pw _ _ _ S.Φ3_pw, S.inner_Φ3 hχ] at h
  exact_mod_cast h.symm

theorem pw_d3 {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) : S.d3 (S.pw χ) = S.d2 χ := by
  have h := S.inner_Φ3 (S.pw_mem hχ)
  rw [show S.σ (S.pw χ) = fun y => S.σ χ (y ^ S.kg) from funext (S.σ_pw χ),
    S.inner_pw _ _ _ S.Φ2_pw, S.inner_Φ2 hχ] at h
  exact_mod_cast h.symm

theorem pw_deg {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) : deg (S.pw χ) = deg χ := deg_pow hχ S.kg_cop_G

theorem pw_nu {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) : nu (S.pw χ) = nu χ := nu_pow hχ S.kg_cop_G

namespace EtaData

variable {S} (D : S.EtaData)

theorem conj_z {χ : G → ℂ} (h : χ ∈ D.NE) (h' : starRingEnd ℂ ∘ χ ∈ D.NE) :
    z (S := S) (starRingEnd ℂ ∘ χ) = z (S := S) χ := by
  obtain ⟨r, hr, hr1⟩ := S.exists_Ro
  have h1 := D.τ_NE h' hr hr1
  rw [Function.comp_apply, D.τ_NE h hr hr1, map_intCast] at h1
  exact_mod_cast h1.symm

theorem pw_z {χ : G → ℂ} (h : χ ∈ D.NE) (h' : S.pw χ ∈ D.NE) :
    z (S := S) (S.pw χ) = z (S := S) χ := by
  obtain ⟨r, hr, hr1⟩ := S.exists_Ro
  have h1 := D.τ_NE h' hr hr1
  have hrk : r ^ S.kg ∈ S.W.Ro := Subgroup.pow_mem _ hr _
  have hrk1 : r ^ S.kg ≠ 1 := by
    intro h1'
    apply hr1
    have hinj := (powCoprime S.kg_cop_L).injective
    apply hinj
    simp only [powCoprime_apply, one_pow]
    exact h1'
  rw [pw, ← map_pow, D.τ_NE h hrk hrk1] at h1
  exact_mod_cast h1.symm

end EtaData

end WardSetup

end CFSG.Walter.Ward
