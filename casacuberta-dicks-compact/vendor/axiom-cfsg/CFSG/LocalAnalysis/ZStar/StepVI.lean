/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ZStar/StepVI.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.ZStar.AbstractStepV
public import CFSG.LocalAnalysis.ZStar.CentralizerInduction
public import CFSG.LocalAnalysis.ZStar.CharacterContradiction
public import CFSG.LocalAnalysis.ZStar.ClassProductValue
public import CFSG.LocalAnalysis.ZStar.ClassSums
public import CFSG.LocalAnalysis.ZStar.DihedralCentralizer
public import CFSG.LocalAnalysis.ZStar.Helpers
public import CFSG.LocalAnalysis.ZStar.PadicBlockField
public import CFSG.LocalAnalysis.ZStar.TransferReduction
public import CFSG.LocalAnalysis.ZStar.TwoAdicWedderburn
public import CFSG.LocalAnalysis.ZStar.WedderburnCharacters
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Equiv.Finite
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Basic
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

public section

namespace CFSG

namespace ZStar.StepVI

open ZStar.TransferReduction
open ZStar.CentralizerInduction
open ZStar.AbstractStepV
open ZStar.CharacterContradiction
open ZStar.PadicBlockField
open ZStar.TwoAdicWedderburn
open ZStar.WedderburnCharacters

noncomputable section

universe u

variable {X : Type u} [Group X] [Fintype X]

theorem component_character_eq_neg_degree_or_zStar
    {t sigma : X}
    (ht : Isolated t) (ht2 : t * t = 1)
    (hmin : ∀ H : Subgroup X, H.Normal → t ∈ H → H = ⊤)
    (ih :
      ∀ {Y : Type u} [Group Y] [Fintype Y] {y : Y},
        Nat.card Y < Nat.card X → Isolated y → y * y = 1 →
          ZStarConclusion Y y)
    (hsigma1 : sigma ≠ 1) (hsigma2 : sigma * sigma = 1)
    (htsigma : Commute t sigma)
    (htsigma_not_conj : ¬ IsConj t sigma)
    (D : Decomposition X) (i : Fin D.blockCount)
    (hstable : CentralizerOddCoreStable
      (componentCharacter D.equiv i))
    (hcharsigma : componentCharacter D.equiv i sigma ≠ 0)
    (hchart : componentCharacter D.equiv i t ≠
      (D.blockSize i : TwoAdicComplex)) :
    ZStarConclusion X t ∨
      componentCharacter D.equiv i t =
        -(D.blockSize i : TwoAdicComplex) := by
  let tau : X := t * sigma
  have htau2 : tau * tau = 1 := by
    dsimp only [tau]
    calc
      (t * sigma) * (t * sigma) = t * (sigma * t) * sigma := by group
      _ = t * (t * sigma) * sigma := by rw [← htsigma.eq]
      _ = (t * t) * (sigma * sigma) := by group
      _ = 1 := by rw [ht2, hsigma2, one_mul]
  have httau : Commute t tau := by
    dsimp only [tau]
    exact (Commute.refl t).mul_right htsigma
  have htau_not_conj : ¬ IsConj t tau := by
    intro hconj
    obtain ⟨g, hg⟩ := isConj_iff.mp hconj
    have hgtcomm : Commute (g * t * g⁻¹) t := by
      rw [hg]
      exact httau.symm
    have hgt : g * t * g⁻¹ = t := ht g hgtcomm.eq
    have htau_eq : tau = t := hg.symm.trans hgt
    apply hsigma1
    apply mul_left_cancel (a := t)
    simpa only [tau, mul_one] using htau_eq
  rcases abstract_stepV ht ht2 hmin ih hsigma2 htsigma
      htsigma_not_conj (componentCharacter D.equiv i)
      (fun h ↦ componentCharacter_eq_of_isConj D.equiv i h) hstable with
    hZ | hconst
  · exact Or.inl hZ
  rcases abstract_stepV ht ht2 hmin ih htau2 httau htau_not_conj
      (componentCharacter D.equiv i)
      (fun h ↦ componentCharacter_eq_of_isConj D.equiv i h) hstable with
    hZ | hconstTau
  · exact Or.inl hZ
  right
  have hfirst :=
    componentCharacter_mul_eq_degree_mul_of_product_constancy
      D.equiv i t sigma hconst
  have hsecondRaw :=
    componentCharacter_mul_eq_degree_mul_of_product_constancy
      D.equiv i t tau hconstTau
  have htTau : t * tau = sigma := by
    dsimp only [tau]
    rw [← mul_assoc, ht2, one_mul]
  have hsecond :
      componentCharacter D.equiv i t *
          componentCharacter D.equiv i (t * sigma) =
        (D.blockSize i : TwoAdicComplex) *
          componentCharacter D.equiv i sigma := by
    simpa only [tau, htTau] using hsecondRaw
  exact character_value_eq_neg_degree
    (by
      let : NeZero (D.blockSize i) := D.blockSize_neZero i
      exact_mod_cast (NeZero.ne (D.blockSize i)))
    hfirst hsecond hcharsigma hchart

end

end ZStar.StepVI

end CFSG
