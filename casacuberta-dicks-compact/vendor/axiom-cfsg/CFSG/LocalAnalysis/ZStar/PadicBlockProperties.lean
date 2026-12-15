/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ZStar/PadicBlockProperties.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.ZStar.ClassSums
public import CFSG.LocalAnalysis.ZStar.GroupAlgebraTwistedTrace
public import CFSG.LocalAnalysis.ZStar.Helpers
public import CFSG.LocalAnalysis.ZStar.PadicBlockLift
public import Mathlib.Algebra.Group.ConjFinite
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
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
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

public section

namespace CFSG

namespace ZStar.PadicBlockProperties

open ZStar.PadicBlockLift
open ZStar.GroupAlgebraTwistedTrace

noncomputable section

universe u

variable {G : Type u} [Group G] [Fintype G]

theorem principalBlockPadic_idempotent :
    principalBlockPadic (G := G) * principalBlockPadic (G := G) =
      principalBlockPadic (G := G) := by
  refine MonoidAlgebra.ext (Finsupp.ext fun g => ?_)
  apply PadicInt.ext_of_toZModPow.mp
  intro n
  have hred :
      reducePadic n
          (principalBlockPadic (G := G) * principalBlockPadic (G := G)) =
        reducePadic n (principalBlockPadic (G := G)) := by
    rw [map_mul, reducePadic_principalBlockPadic,
      principalBlockMod_idempotent]
  exact congrArg (fun x : ModularGroupAlgebra (G := G) n => x.coeff g) hred

theorem principalBlockPadic_central :
    principalBlockPadic (G := G) ∈
      Submonoid.center (MonoidAlgebra ℤ_[2] G) := by
  rw [Submonoid.mem_center_iff]
  intro z
  refine MonoidAlgebra.ext (Finsupp.ext fun g => ?_)
  apply PadicInt.ext_of_toZModPow.mp
  intro n
  have hcomm :=
    (Submonoid.mem_center_iff.mp (principalBlockMod_central (G := G) n))
      (reducePadic n z)
  have hred :
      reducePadic n (z * principalBlockPadic (G := G)) =
        reducePadic n (principalBlockPadic (G := G) * z) := by
    simpa only [map_mul, reducePadic_principalBlockPadic] using hcomm
  exact congrArg (fun x : ModularGroupAlgebra (G := G) n => x.coeff g) hred

theorem reducePadic_one_principalBlockPadic :
    reducePadic 1 (principalBlockPadic (G := G)) =
      ZStar.Helpers.principalBlockCandidate G := by
  rw [reducePadic_principalBlockPadic]
  rfl

@[simp]
theorem toZModPow_one_principalBlockPadic_coeff (g : G) :
    PadicInt.toZModPow 1 ((principalBlockPadic (G := G)).coeff g) =
      (ZStar.Helpers.principalBlockCandidate G).coeff g := by
  have h := congrArg
    (fun x : ModularGroupAlgebra (G := G) 1 => x.coeff g)
    (reducePadic_one_principalBlockPadic (G := G))
  simpa only [reducePadic_coeff] using h

theorem sum_principalBlockPadic_coeff_twoSidedTwist_eq_zero
    [DecidableEq G]
    (a b : G) (ha : a * a = 1) (hb : b * b = 1)
    (hnconj : ¬IsConj a b) :
    (∑ g : G,
      (principalBlockPadic (G := G)).coeff (g⁻¹ * a * g * b⁻¹)) = 0 := by
  exact sum_coeff_twoSidedTwist_eq_zero a b ha hb hnconj
    (principalBlockPadic (G := G))
    (principalBlockPadic_idempotent (G := G))
    (principalBlockPadic_central (G := G))

theorem sum_principalBlockCandidate_coeff_twoSidedTwist_eq_zero
    [DecidableEq G]
    (a b : G) (ha : a * a = 1) (hb : b * b = 1)
    (hnconj : ¬IsConj a b) :
    (∑ g : G,
      (ZStar.Helpers.principalBlockCandidate G).coeff
        (g⁻¹ * a * g * b⁻¹)) = 0 := by
  have h := congrArg (PadicInt.toZModPow 1)
    (sum_principalBlockPadic_coeff_twoSidedTwist_eq_zero
      (G := G) a b ha hb hnconj)
  simpa only [map_sum, map_zero,
    toZModPow_one_principalBlockPadic_coeff] using h

end

end ZStar.PadicBlockProperties

end CFSG
