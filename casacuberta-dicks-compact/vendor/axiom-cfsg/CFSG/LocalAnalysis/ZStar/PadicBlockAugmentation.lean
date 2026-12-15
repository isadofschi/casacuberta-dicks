/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ZStar/PadicBlockAugmentation.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.ZStar.ClassSums
public import CFSG.LocalAnalysis.ZStar.Helpers
public import CFSG.LocalAnalysis.ZStar.PadicBlockLift
public import CFSG.LocalAnalysis.ZStar.PadicBlockProperties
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

namespace ZStar.PadicBlockAugmentation

open ZStar.Helpers
open ZStar.PadicBlockLift
open ZStar.PadicBlockProperties

noncomputable section

universe u

variable {G : Type u} [Group G] [Fintype G]

noncomputable def augmentationPadic : MonoidAlgebra ℤ_[2] G →ₐ[ℤ_[2]] ℤ_[2] :=
  (MonoidAlgebra.lift ℤ_[2] ℤ_[2] G) (1 : G →* ℤ_[2])

theorem augmentationPadic_apply (x : MonoidAlgebra ℤ_[2] G) :
    augmentationPadic x = ∑ g : G, x.coeff g := by
  classical
  rw [augmentationPadic, MonoidAlgebra.lift_apply]
  calc
    x.coeff.sum (fun a b ↦ b • (1 : G →* ℤ_[2]) a) =
        ∑ a : G, x.coeff a • (1 : G →* ℤ_[2]) a := by
      apply Finsupp.sum_fintype
      intro i
      simp
    _ = ∑ a : G, x.coeff a := by simp

private theorem toZModPow_one_augmentationPadic (x : MonoidAlgebra ℤ_[2] G) :
    PadicInt.toZModPow 1 (augmentationPadic x) =
      augmentationHom G (reducePadic 1 x) := by
  classical
  rw [augmentationPadic_apply, map_sum, augmentationHom_apply, augmentationTwo]
  apply Finset.sum_congr rfl
  intro g hg
  exact reducePadic_coeff 1 x g

theorem principalBlockPadic_augmentation :
    augmentationPadic (principalBlockPadic (G := G)) = 1 := by
  let a := augmentationPadic (principalBlockPadic (G := G))
  have haidem : a * a = a := by
    dsimp [a]
    rw [← map_mul, principalBlockPadic_idempotent]
  have hared : PadicInt.toZModPow 1 a = 1 := by
    dsimp [a]
    rw [toZModPow_one_augmentationPadic, reducePadic_one_principalBlockPadic]
    rw [augmentationHom_apply]
    exact principalBlockCandidate_augmentation G
  have hafactor : a * (a - 1) = 0 := by
    rw [mul_sub, mul_one, haidem, sub_self]
  rcases mul_eq_zero.mp hafactor with ha0 | ha1
  · exfalso
    rw [ha0, map_zero] at hared
    have h01 : (0 : ZMod 2) ≠ 1 := zero_ne_one
    exact h01 (by simp at hared)
  · exact sub_eq_zero.mp ha1

end

end ZStar.PadicBlockAugmentation

end CFSG
