/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/PFsection7/PFsection7_3.lean`.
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
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_2_b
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

@[expose] public def theorem_7_3_statement
    {G : Type u} [Group G] [Finite G]
    (A : Set G) (L : Subgroup G) (H : G → Subgroup G)
    (χ : Section1.ClassFunction G) : Prop :=
  hypothesis_7_1_statement A L H →
    Section1.IsClassFunction χ →
      weightedProjectionEnergy A L H χ ≤
        normalizedSupportEnergy (dadeProjectionSupport A H) χ ∧
          (weightedProjectionEnergy A L H χ =
              normalizedSupportEnergy (dadeProjectionSupport A H) χ ↔
            constantOnDadeFibres A H χ)

/-- Peterfalvi Hypothesis `(7.4)`. -/


private noncomputable def supportTrunc_pf73
    {G : Type u} [Group G]
    (A : Set G) (H : G → Subgroup G)
    (χ : Section1.ClassFunction G) : Section1.ClassFunction G :=
  by
    classical
    exact fun g => if g ∈ dadeProjectionSupport A H then χ g else 0

private noncomputable def subgroupTrunc_pf73
    {G : Type u} [Group G]
    (A : Set G) (L : Subgroup G)
    (χ : Section1.ClassFunction G) : Section1.ClassFunction L :=
  by
    classical
    exact fun l => if (l : G) ∈ A then χ l else 0

private theorem dadeSupport_conj_mem_iff_pf73
    {G : Type u} [Group G]
    {A : Set G} {H : G → Subgroup G} (x g : G) :
    x * g * x⁻¹ ∈ dadeProjectionSupport A H ↔
      g ∈ dadeProjectionSupport A H := by
  constructor
  · rintro ⟨a, ha, h, hh, y, hy⟩
    refine ⟨a, ha, h, hh, y * x, ?_⟩
    simpa [dadeProjectionSupport, Section2.conjBy, mul_assoc] using hy
  · rintro ⟨a, ha, h, hh, y, hy⟩
    refine ⟨a, ha, h, hh, y * x⁻¹, ?_⟩
    simpa [dadeProjectionSupport, Section2.conjBy, mul_assoc] using hy

private theorem supportTrunc_isClassFunction_pf73
    {G : Type u} [Group G]
    {A : Set G} {H : G → Subgroup G}
    (χ : Section1.ClassFunction G) (hχclass : Section1.IsClassFunction χ) :
    Section1.IsClassFunction (supportTrunc_pf73 A H χ) := by
  intro x g
  have hxiff := dadeSupport_conj_mem_iff_pf73 (A := A) (H := H) x g
  by_cases hg : g ∈ dadeProjectionSupport A H
  · have hxg : x * g * x⁻¹ ∈ dadeProjectionSupport A H := hxiff.2 hg
    simp [supportTrunc_pf73, hxg, hg, hχclass x g]
  · have hxg : x * g * x⁻¹ ∉ dadeProjectionSupport A H := fun hxg => hg (hxiff.1 hxg)
    simp [supportTrunc_pf73, hxg, hg]

private theorem subgroupTrunc_CFon_pf73
    {G : Type u} [Group G] [Finite G]
    {A : Set G} {L : Subgroup G} {H : G → Subgroup G}
    (h : Section2.Hypothesis2 A L H) (χ : Section1.ClassFunction G)
    (hχclass : Section1.IsClassFunction χ) :
    Section2.CFOn L A (subgroupTrunc_pf73 A L χ) := by
  constructor
  · intro x a
    have hxAiff : ((x * a * x⁻¹ : L) : G) ∈ A ↔ (a : G) ∈ A := by
      change Section2.conjBy (x : G) (a : G) ∈ A ↔ (a : G) ∈ A
      exact h.L_le_normalizer x.2 (a : G)
    by_cases ha : (a : G) ∈ A
    · have hxa : ((x * a * x⁻¹ : L) : G) ∈ A := hxAiff.2 ha
      have hxa' : (↑x * ↑a * (↑x)⁻¹ : G) ∈ A := by
        simpa using hxa
      simp [subgroupTrunc_pf73, hxa', ha, hχclass x a]
    · have hxa : ((x * a * x⁻¹ : L) : G) ∉ A := fun hmem => ha (hxAiff.1 hmem)
      have hxa' : (↑x * ↑a * (↑x)⁻¹ : G) ∉ A := by
        simpa using hxa
      simp [subgroupTrunc_pf73, hxa', ha]
  · intro a ha
    simp [subgroupTrunc_pf73, ha]

private theorem mem_dadeProjectionSupport_mul_pf73
    {G : Type u} [Group G]
    {A : Set G} {H : G → Subgroup G}
    {a h : G} (ha : a ∈ A) (hh : h ∈ H a) :
    a * h ∈ dadeProjectionSupport A H := by
  refine ⟨a, ha, h, hh, 1, ?_⟩
  simp [Section2.conjBy]

private theorem mem_dadeProjectionSupport_self_pf73
    {G : Type u} [Group G]
    {A : Set G} {H : G → Subgroup G}
    {a : G} (ha : a ∈ A) :
    a ∈ dadeProjectionSupport A H := by
  simpa using mem_dadeProjectionSupport_mul_pf73 (A := A) (H := H) ha
    ((H a).one_mem)

private theorem dadeProjectionOn_supportTrunc_eq_pf73
    {G : Type u} [Group G] [Finite G]
    (A : Set G) (L : Subgroup G) (H : G → Subgroup G)
    (χ : Section1.ClassFunction G) :
    dadeProjectionOn A L H (supportTrunc_pf73 A H χ) =
      dadeProjectionOn A L H χ := by
  ext a
  by_cases ha : (a : G) ∈ A
  · unfold dadeProjectionOn dadeProjection Section2.dadeAveragingFunction supportTrunc_pf73
    simp only [ha, ↓reduceIte]
    congr 1
    refine Finset.sum_congr rfl ?_
    intro x _hx
    have hxS : (a : G) * (x : G) ∈ dadeProjectionSupport A H :=
      mem_dadeProjectionSupport_mul_pf73 (A := A) (H := H) ha x.2
    simp [hxS]
  · simp [dadeProjectionOn, ha]

private theorem cfNormSq_eq_inv_card_mul_sum_normSq_pf73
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

private theorem supportTrunc_pf73_eq_normalizedSupportEnergy
    {G : Type u} [Group G] [Finite G]
    (A : Set G) (H : G → Subgroup G) (χ : Section1.ClassFunction G) :
    Section5.cfNormSq (supportTrunc_pf73 A H χ) =
      normalizedSupportEnergy (dadeProjectionSupport A H) χ := by
  rw [cfNormSq_eq_inv_card_mul_sum_normSq_pf73, normalizedSupportEnergy, supportEnergy]
  unfold supportTrunc_pf73
  congr 1
  refine Finset.sum_congr rfl ?_
  intro g _hg
  by_cases hg : g ∈ dadeProjectionSupport A H <;> simp [hg]

private theorem supportTrunc_image_iff_constant_pf73
    {G : Type u} [Group G] [Finite G]
    {A : Set G} {L : Subgroup G} {H : G → Subgroup G}
    (h : Section2.Hypothesis2 A L H) (hAL : ∀ a ∈ A, a ∈ L)
    (χ : Section1.ClassFunction G) (hχclass : Section1.IsClassFunction χ) :
    (∃ α : Section1.ClassFunction L,
        Section2.CFOn L A α ∧ supportTrunc_pf73 A H χ = Section2.dadeTransform H hAL α) ↔
      constantOnDadeFibres A H χ := by
  constructor
  · rintro ⟨α, hα, hχimage⟩ a h₀ ha hh₀
    have hmem_ah : a * h₀ ∈ dadeProjectionSupport A H :=
      mem_dadeProjectionSupport_mul_pf73 (A := A) (H := H) ha hh₀
    have hmem_a : a ∈ dadeProjectionSupport A H :=
      mem_dadeProjectionSupport_self_pf73 (A := A) (H := H) ha
    have htrans_ah :
        Section2.dadeTransform H hAL α (a * h₀) = α ⟨a, hAL a ha⟩ := by
      exact ((Section2.definition_2_5 A L H h hAL α hα).1)
        (g := a * h₀) (a := a) (h' := h₀) ha hh₀
        ⟨1, by simp [Section2.conjBy]⟩
    have htrans_a :
        Section2.dadeTransform H hAL α a = α ⟨a, hAL a ha⟩ := by
      have hconj : Section2.conjugateIn a (a * 1) := ⟨1, by simp [Section2.conjBy]⟩
      exact ((Section2.definition_2_5 A L H h hAL α hα).1)
        (g := a) (a := a) (h' := 1) ha (H a).one_mem hconj
    calc
      χ (a * h₀) = supportTrunc_pf73 A H χ (a * h₀) := by
        simp [supportTrunc_pf73, hmem_ah]
      _ = Section2.dadeTransform H hAL α (a * h₀) := by
        rw [hχimage]
      _ = α ⟨a, hAL a ha⟩ := htrans_ah
      _ = Section2.dadeTransform H hAL α a := htrans_a.symm
      _ = supportTrunc_pf73 A H χ a := by
        rw [hχimage]
      _ = χ a := by
        simp [supportTrunc_pf73, hmem_a]
  · intro hconst
    let α : Section1.ClassFunction L := subgroupTrunc_pf73 A L χ
    have hα : Section2.CFOn L A α :=
      subgroupTrunc_CFon_pf73 h χ hχclass
    refine ⟨α, hα, ?_⟩
    ext g
    by_cases hg : g ∈ dadeProjectionSupport A H
    · have hgS : g ∈ dadeProjectionSupport A H := hg
      rcases hg with ⟨a, ha, h₀, hh₀, hconj⟩
      have hleft : supportTrunc_pf73 A H χ g = χ g := by
        simp [supportTrunc_pf73, hgS]
      have hright :
          Section2.dadeTransform H hAL α g = α ⟨a, hAL a ha⟩ := by
        exact ((Section2.definition_2_5 A L H h hAL α hα).1)
          (g := g) (a := a) (h' := h₀) ha hh₀ hconj
      have hχga : χ g = χ a := by
        rcases hconj with ⟨x, hx⟩
        have hclass : χ (Section2.conjBy x g) = χ g := by
          simpa [Section2.conjBy] using hχclass x g
        have hgh : χ g = χ (a * h₀) := hclass.symm.trans (congrArg χ hx)
        exact hgh.trans (hconst ha hh₀)
      calc
        supportTrunc_pf73 A H χ g = χ g := hleft
        _ = χ a := hχga
        _ = α ⟨a, hAL a ha⟩ := by
          simp [α, subgroupTrunc_pf73, ha]
        _ = Section2.dadeTransform H hAL α g := hright.symm
    · have hleft : supportTrunc_pf73 A H χ g = 0 := by
        simp [supportTrunc_pf73, hg]
      have hright : Section2.dadeTransform H hAL α g = 0 :=
        (Section2.definition_2_5 A L H h hAL α hα).2 g (by
          simpa [dadeProjectionSupport] using hg)
      rw [hleft, hright]

public theorem theorem_7_3
    {G : Type u} [Group G] [Finite G]
    (A : Set G) (L : Subgroup G) (H : G → Subgroup G)
    (χ : Section1.ClassFunction G) :
    theorem_7_3_statement A L H χ := by
  intro h71 hχclass
  let hAL : ∀ a ∈ A, a ∈ L := fun a ha => h71.subset_L a ha
  let χ₁ : Section1.ClassFunction G := supportTrunc_pf73 A H χ
  have hχ₁class : Section1.IsClassFunction χ₁ :=
    supportTrunc_isClassFunction_pf73 χ hχclass
  have hproj :
      dadeProjectionOn A L H χ₁ = dadeProjectionOn A L H χ := by
    simpa [χ₁] using dadeProjectionOn_supportTrunc_eq_pf73 A L H χ
  have hχ₁norm :
      Section5.cfNormSq χ₁ =
        normalizedSupportEnergy (dadeProjectionSupport A H) χ := by
    simpa [χ₁] using supportTrunc_pf73_eq_normalizedSupportEnergy A H χ
  have h72 := theorem_7_2_b A L H hAL h71 χ₁ hχ₁class
  constructor
  · simpa [weightedProjectionEnergy, hproj, hχ₁norm] using h72.1
  · constructor
    · intro heq
      have heq' :
          Section5.cfNormSq (dadeProjectionOn A L H χ₁) = Section5.cfNormSq χ₁ := by
        simpa [weightedProjectionEnergy, hproj, hχ₁norm] using heq
      exact (supportTrunc_image_iff_constant_pf73 h71 hAL χ hχclass).1 (h72.2.1 heq')
    · intro hconst
      have himage :
          ∃ α : Section1.ClassFunction L,
            Section2.CFOn L A α ∧ χ₁ = Section2.dadeTransform H hAL α := by
        simpa [χ₁] using
          (supportTrunc_image_iff_constant_pf73 h71 hAL χ hχclass).2 hconst
      have heq' :
          Section5.cfNormSq (dadeProjectionOn A L H χ₁) = Section5.cfNormSq χ₁ :=
        h72.2.2 himage
      simpa [weightedProjectionEnergy, hproj, hχ₁norm] using heq'

end CFSG.Section7
