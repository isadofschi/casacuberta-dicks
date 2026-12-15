/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ZStar/CharacterKernel.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.ZStar.ClassSums
public import CFSG.LocalAnalysis.ZStar.Helpers
public import CFSG.LocalAnalysis.ZStar.PadicBlockField
public import CFSG.LocalAnalysis.ZStar.TwoAdicWedderburn
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.Normed.Field.Instances
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.ENatToNat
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
public import Std.Tactic.BVDecide.Normalize.Prop
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.TotallySplit

public section

namespace CFSG

namespace ZStar.CharacterKernel

open ZStar.TwoAdicWedderburn
open ZStar.PadicBlockField

noncomputable section

universe u

private theorem matrix_eq_one_of_mul_self_eq_one_of_trace_eq
    {K : Type u} [Field K] [CharZero K] (n : ℕ)
    (A : Matrix (Fin n) (Fin n) K)
    (hA2 : A * A = 1) (htrace : Matrix.trace A = (n : K)) :
    A = 1 := by
  let E : Matrix (Fin n) (Fin n) K :=
    (2 : K)⁻¹ • (1 - A)
  have htwo : (2 : K) ≠ 0 := by norm_num
  have hsub2 :
      ((1 : Matrix (Fin n) (Fin n) K) - A) * (1 - A) =
        (2 : K) • (1 - A) := by
    calc
      (1 - A) * (1 - A) = 1 - A - A + A * A := by noncomm_ring
      _ = (2 : K) • (1 - A) := by
        rw [hA2]
        rw [two_smul K]
        noncomm_ring
  have hE2 : E * E = E := by
    dsimp only [E]
    rw [smul_mul_smul, hsub2, smul_smul]
    congr 1
    field_simp
  let e : Module.End K (Fin n → K) := Matrix.toLinAlgEquiv' E
  have he2 : IsIdempotentElem e := by
    rw [IsIdempotentElem, ← map_mul, hE2]
  have hetrace : LinearMap.trace K (Fin n → K) e = 0 := by
    change LinearMap.trace K (Fin n → K) (Matrix.toLin' E) = 0
    rw [Matrix.trace_toLin'_eq]
    dsimp only [E]
    rw [Matrix.trace_smul, Matrix.trace_sub, Matrix.trace_one, htrace]
    simp
  have hezero : e = 0 :=
    LinearMap.IsIdempotentElem.eq_zero_of_trace_eq_zero he2 hetrace
  have hEzero : E = 0 := by
    exact Matrix.toLinAlgEquiv'.injective (by simpa [e] using hezero)
  dsimp only [E] at hEzero
  have hone_sub : (1 : Matrix (Fin n) (Fin n) K) - A = 0 := by
    exact (smul_eq_zero.mp hEzero).resolve_left (inv_ne_zero htwo)
  exact sub_eq_zero.mp hone_sub |>.symm

variable {G : Type u} [Group G] [Fintype G]

theorem component_eq_one_of_character_eq_degree
    (D : Decomposition G) (i : Fin D.blockCount) (t : G)
    (ht2 : t * t = 1)
    (hchar : (componentRepresentation D i).character t =
      (D.blockSize i : TwoAdicComplex)) :
    D.equiv (MonoidAlgebra.single t 1) i = 1 := by
  apply matrix_eq_one_of_mul_self_eq_one_of_trace_eq
  · rw [← Pi.mul_apply, ← map_mul,
      MonoidAlgebra.single_mul_single, ht2, one_mul,
      ← MonoidAlgebra.one_def, map_one]
    rfl
  · rw [componentCharacter_eq_matrixTrace] at hchar
    exact hchar

end

end ZStar.CharacterKernel

end CFSG
