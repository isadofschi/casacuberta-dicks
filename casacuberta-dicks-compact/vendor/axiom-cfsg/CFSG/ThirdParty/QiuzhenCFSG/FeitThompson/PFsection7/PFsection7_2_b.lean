/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/PFsection7/PFsection7_2_b.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_11
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_7_11
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_2_a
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
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.MvPolynomial.Equiv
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
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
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
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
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
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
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
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

noncomputable section

open scoped BigOperators

attribute [local instance] Fintype.ofFinite

namespace CFSG.Section7

universe v
universe u

@[expose] public def theorem_7_2_b_statement
    {G : Type u} [Group G] [Finite G]
    (A : Set G) (L : Subgroup G) (H : G → Subgroup G)
    (hAL : ∀ a ∈ A, a ∈ L) : Prop :=
  hypothesis_7_1_statement A L H →
    ∀ χ : Section1.ClassFunction G,
      Section1.IsClassFunction χ →
        Section5.cfNormSq (dadeProjectionOn A L H χ) ≤ Section5.cfNormSq χ ∧
          (Section5.cfNormSq (dadeProjectionOn A L H χ) = Section5.cfNormSq χ ↔
            ∃ α : Section1.ClassFunction L,
              Section2.CFOn L A α ∧
                χ = Section2.dadeTransform H hAL α)

/-- Peterfalvi `(7.3)`. -/


private theorem scalarProduct_add_right_pf72
    {G : Type*} [Group G] [Finite G]
    (φ ψ η : Section1.ClassFunction G) :
    Section1.scalarProduct G φ (ψ + η) =
      Section1.scalarProduct G φ ψ + Section1.scalarProduct G φ η := by
  simp [Section1.scalarProduct, mul_add, Finset.sum_add_distrib]


private theorem scalarProduct_sub_right_pf72
    {G : Type*} [Group G] [Finite G]
    (φ ψ η : Section1.ClassFunction G) :
    Section1.scalarProduct G φ (ψ - η) =
      Section1.scalarProduct G φ ψ - Section1.scalarProduct G φ η := by
  rw [sub_eq_add_neg, scalarProduct_add_right_pf72]
  have hneg : Section1.scalarProduct G φ (-η) = -Section1.scalarProduct G φ η := by
    simp [Section1.scalarProduct, Finset.sum_neg_distrib]
  rw [hneg]
  ring

private theorem cfNormSq_eq_inv_card_mul_sum_normSq_pf72
    {G : Type*} [Group G] [Finite G]
    (φ : Section1.ClassFunction G) :
    Section5.cfNormSq φ = (Nat.card G : ℝ)⁻¹ * ∑ g : G, Complex.normSq (φ g) := by
  unfold Section5.cfNormSq Section1.scalarProduct
  have hcast : ((Nat.card G : ℂ)⁻¹) = (((Nat.card G : ℝ)⁻¹ : ℝ) : ℂ) := by
    simp
  rw [hcast, Complex.re_ofReal_mul, Complex.re_sum]
  congr 1
  refine Finset.sum_congr rfl ?_
  intro g _hg
  calc
    Complex.re (φ g * star (φ g)) = Complex.re (star (φ g) * φ g) := by
      rw [mul_comm]
    _ = Complex.re ((Complex.normSq (φ g) : ℝ) : ℂ) := by
          congr 1
          simpa using (Complex.normSq_eq_conj_mul_self (z := φ g)).symm
    _ = Complex.normSq (φ g) := by
          simp

private theorem cfNormSq_nonneg_pf72
    {G : Type*} [Group G] [Finite G]
    (φ : Section1.ClassFunction G) :
    0 ≤ Section5.cfNormSq φ := by
  rw [cfNormSq_eq_inv_card_mul_sum_normSq_pf72]
  exact mul_nonneg (by positivity)
    (Finset.sum_nonneg (fun g _hg => Complex.normSq_nonneg (φ g)))

private theorem cfNormSq_eq_zero_pf72
    {G : Type*} [Group G] [Finite G]
    {φ : Section1.ClassFunction G}
    (hφ : Section5.cfNormSq φ = 0) :
    φ = 0 := by
  rw [cfNormSq_eq_inv_card_mul_sum_normSq_pf72] at hφ
  have hcardNat : 0 < Nat.card G := Nat.card_pos
  have hcardReal : 0 < (Nat.card G : ℝ) := by
    exact_mod_cast hcardNat
  have hcard : 0 < (Nat.card G : ℝ)⁻¹ := inv_pos.mpr hcardReal
  have hsumZero : (∑ g : G, Complex.normSq (φ g)) = 0 := by
    nlinarith
  have hzeroAll : ∀ g ∈ (Finset.univ : Finset G), Complex.normSq (φ g) = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg
      (fun g _hg => Complex.normSq_nonneg (φ g))).1 hsumZero
  ext g
  exact Complex.normSq_eq_zero.mp (hzeroAll g (by simp))

private theorem cfNormSq_add_eq_add_of_orthogonal_pf72
    {G : Type*} [Group G] [Finite G]
    {φ ψ : Section1.ClassFunction G}
    (hφψ : Section1.scalarProduct G φ ψ = 0)
    (hψφ : Section1.scalarProduct G ψ φ = 0) :
    Section5.cfNormSq (φ + ψ) = Section5.cfNormSq φ + Section5.cfNormSq ψ := by
  unfold Section5.cfNormSq
  rw [Section1.scalarProduct_add_left, scalarProduct_add_right_pf72,
    scalarProduct_add_right_pf72]
  simp [hφψ, hψφ]

private theorem dadeProjectionOn_CFon_pf72
    {G : Type u} [Group G] [Finite G]
    {A : Set G} {L : Subgroup G} {H : G → Subgroup G}
    (h : Section2.Hypothesis2 A L H) (hAL : ∀ a ∈ A, a ∈ L)
    (χ : Section1.ClassFunction G) (hχclass : Section1.IsClassFunction χ) :
    Section2.CFOn L A (dadeProjectionOn A L H χ) := by
  constructor
  · intro x a
    have hxAiff : ((x * a * x⁻¹ : L) : G) ∈ A ↔ (a : G) ∈ A := by
      have hxAiff' := h.L_le_normalizer x.2 (a : G)
      change (↑x * ↑a * (↑x)⁻¹ : G) ∈ A ↔ (↑a : G) ∈ A at hxAiff'
      exact hxAiff'
    by_cases ha : (a : G) ∈ A
    · have hxa : ((x * a * x⁻¹ : L) : G) ∈ A := hxAiff.2 ha
      have hxa' : (↑x * ↑a * (↑x)⁻¹ : G) ∈ A := by
        simpa using hxa
      simp [dadeProjectionOn, hxa', ha, dadeProjection]
      exact Section2.dadeAveragingFunction_isClassFunction_on_A A L H h hAL χ hχclass a ha x
    · have hxa : ((x * a * x⁻¹ : L) : G) ∉ A := fun hmem => ha (hxAiff.1 hmem)
      have hxa' : (↑x * ↑a * (↑x)⁻¹ : G) ∉ A := by
        simpa using hxa
      simp [dadeProjectionOn, hxa', ha]
  · intro a ha
    simp [dadeProjectionOn, ha]

public theorem theorem_7_2_b
    {G : Type u} [Group G] [Finite G]
    (A : Set G) (L : Subgroup G) (H : G → Subgroup G)
    (hAL : ∀ a ∈ A, a ∈ L) :
    theorem_7_2_b_statement A L H hAL := by
  intro h71 χ hχclass
  let ρ : Section1.ClassFunction L := dadeProjectionOn A L H χ
  let τρ : Section1.ClassFunction G := Section2.dadeTransform H hAL ρ
  let r : Section1.ClassFunction G := χ - τρ
  have hρ : Section2.CFOn L A ρ :=
    dadeProjectionOn_CFon_pf72 h71 hAL χ hχclass
  have hiso : Section1.scalarProduct G τρ τρ = Section1.scalarProduct L ρ ρ := by
    exact (Section2.theorem_2_6 A L H h71 hAL).1 ρ ρ hρ hρ
  have hagree : ∀ ⦃a : G⦄, (ha : a ∈ A) →
      ρ ⟨a, hAL a ha⟩ = Section2.dadeAveragingFunction L H χ ⟨a, hAL a ha⟩ := by
    intro a ha
    simp [ρ, dadeProjectionOn, dadeProjection, ha]
  have hinner : Section1.scalarProduct G τρ χ = Section1.scalarProduct L ρ ρ := by
    have h27 := Section2.proposition_2_7 A L H h71 hAL ρ χ hρ hχclass ρ hρ.1 hagree
    simpa [τρ] using h27.1
  have horth : Section1.scalarProduct G τρ r = 0 := by
    dsimp [r]
    rw [scalarProduct_sub_right_pf72, hinner, hiso, sub_self]
  have horth' : Section1.scalarProduct G r τρ = 0 := by
    rw [← Section1.scalarProduct_star_swap]
    simp [horth]
  have hτnorm : Section5.cfNormSq τρ = Section5.cfNormSq ρ := by
    unfold Section5.cfNormSq
    exact congrArg Complex.re hiso
  have hχ_decomp : χ = τρ + r := by
    ext g
    simp [r]
  have hnorm_decomp : Section5.cfNormSq χ = Section5.cfNormSq ρ + Section5.cfNormSq r := by
    rw [hχ_decomp, cfNormSq_add_eq_add_of_orthogonal_pf72 horth horth', hτnorm]
  constructor
  · rw [hnorm_decomp]
    exact le_add_of_nonneg_right (cfNormSq_nonneg_pf72 r)
  · constructor
    · intro heq
      have hrnorm : Section5.cfNormSq r = 0 := by
        nlinarith [cfNormSq_nonneg_pf72 r]
      have hrzero : r = 0 := cfNormSq_eq_zero_pf72 hrnorm
      refine ⟨ρ, hρ, ?_⟩
      dsimp [r] at hrzero
      ext g
      have hg := congrArg (fun f : Section1.ClassFunction G => f g) hrzero
      simpa [sub_eq_zero] using hg
    · rintro ⟨α, hα, hχ⟩
      have hρ_eq : ρ = α := by
        ext a
        by_cases ha : (a : G) ∈ A
        · simp [ρ, hχ, dadeProjectionOn, ha, theorem_7_2_a A L H hAL h71 α hα a ha]
        · simp [ρ, hχ, dadeProjectionOn, ha, hα.2 a ha]
      have hχnorm : Section5.cfNormSq χ = Section5.cfNormSq α := by
        rw [hχ]
        unfold Section5.cfNormSq
        exact congrArg Complex.re ((Section2.theorem_2_6 A L H h71 hAL).1 α α hα hα)
      change Section5.cfNormSq ρ = Section5.cfNormSq χ
      rw [hρ_eq, hχnorm]

end CFSG.Section7
