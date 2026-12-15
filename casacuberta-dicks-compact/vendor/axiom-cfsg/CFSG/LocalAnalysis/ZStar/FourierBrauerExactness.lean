/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ZStar/FourierBrauerExactness.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Topology.Sheaves.Init

public section

namespace CFSG

namespace ZStar.FourierBrauerExactness

noncomputable section

universe u

theorem modular_exact_of_nontrivial_eigenvalue
    {k : Type u} [Field k]
    {n : Type*} [Fintype n] [DecidableEq n]
    (P Q E : Matrix n n k) (zeta : k) (hzeta : zeta ≠ 1)
    (hquotient :
      ∀ x : n → k,
        x ∈ (Matrix.toLin' (P - 1)).ker →
          (Matrix.toLin' (Q - 1)) x ∈
            (Matrix.toLin' (P - 1)).range)
    (heigen :
      ∀ y : n → k,
        (Matrix.toLin' Q) ((Matrix.toLin' E) y) =
          zeta • (Matrix.toLin' E) y) :
    (Matrix.toLin' (P - 1)).ker ⊓
        (Matrix.toLin' E).range ≤
      (Matrix.toLin' (P - 1)).range := by
  intro x hx
  have hxker : x ∈ (Matrix.toLin' (P - 1)).ker := hx.1
  obtain ⟨y, hy⟩ := hx.2
  have hdiff :
      (Matrix.toLin' (Q - 1)) x = (zeta - 1) • x := by
    subst x
    rw [map_sub, Matrix.toLin'_one]
    change (Matrix.toLin' Q) ((Matrix.toLin' E) y) -
      (Matrix.toLin' E) y = _
    rw [heigen]
    simpa only [one_smul] using
      (sub_smul zeta 1 ((Matrix.toLin' E) y)).symm
  have hmem := hquotient x hxker
  rw [hdiff] at hmem
  have hscaled := (Matrix.toLin' (P - 1)).range.smul_mem
    (zeta - 1)⁻¹ hmem
  have hzetasub : zeta - 1 ≠ 0 := sub_ne_zero.mpr hzeta
  simpa only [smul_smul, inv_mul_cancel₀ hzetasub, one_smul] using hscaled

end

end ZStar.FourierBrauerExactness

end CFSG
