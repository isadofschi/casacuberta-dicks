/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ZStar/TerminalAssembly.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.ZStar.AbstractStepV
public import CFSG.LocalAnalysis.ZStar.CentralizerInduction
public import CFSG.LocalAnalysis.ZStar.ClassProductValue
public import CFSG.LocalAnalysis.ZStar.ClassSums
public import CFSG.LocalAnalysis.ZStar.DihedralCentralizer
public import CFSG.LocalAnalysis.ZStar.Helpers
public import CFSG.LocalAnalysis.ZStar.InductiveTerminal
public import CFSG.LocalAnalysis.ZStar.PadicBlockField
public import CFSG.LocalAnalysis.ZStar.TerminalIndexTwo
public import CFSG.LocalAnalysis.ZStar.TransferReduction
public import CFSG.LocalAnalysis.ZStar.TwoAdicCharacterTerminal
public import CFSG.LocalAnalysis.ZStar.TwoAdicStepVII
public import CFSG.LocalAnalysis.ZStar.TwoAdicWedderburn
public import CFSG.LocalAnalysis.ZStar.WedderburnBlock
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
public import Mathlib.GroupTheory.Schreier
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
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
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

namespace ZStar.TerminalAssembly

open ZStar.AbstractStepV
open ZStar.CentralizerInduction
open ZStar.InductiveTerminal
open ZStar.PadicBlockField
open ZStar
open ZStar.TransferReduction
open ZStar.TwoAdicCharacterTerminal
open ZStar.TwoAdicWedderburn
open ZStar.WedderburnBlock
open ZStar.WedderburnCharacters

noncomputable section

universe u

variable {X : Type u} [Group X] [Fintype X]

theorem zStarConclusion_one : ZStarConclusion X (1 : X) := by
  refine ⟨⊥, inferInstance, ?_, ?_⟩
  · simp
  · intro g
    simp

private theorem zStarConclusion_of_distinct_sylow_involution
    {t sigma : X}
    (ht : Isolated t) (ht2 : t * t = 1)
    (hmin : ∀ H : Subgroup X, H.Normal → t ∈ H → H = ⊤)
    (ih :
      ∀ {Y : Type u} [Group Y] [Fintype Y] {y : Y},
        Nat.card Y < Nat.card X → Isolated y → y * y = 1 →
          ZStarConclusion Y y)
    (P : Sylow 2 X) (htP : t ∈ P) (hsigmaP : sigma ∈ P)
    (hsigma1 : sigma ≠ 1) (hsigma2 : sigma * sigma = 1)
    (hsigma_ne : sigma ≠ t)
    (hstable :
      ∀ (D : Decomposition X) (i : Fin D.blockCount),
        i ∈ selectedIndices D.equiv (principalBlockTwoAdic (G := X)) →
          CentralizerOddCoreStable (componentCharacter D.equiv i)) :
    ZStarConclusion X t := by
  have htcenter := mem_center_sylow_two ht P htP
  have htsigma : Commute t sigma := by
    have hcomm := Subgroup.mem_center_iff.mp htcenter
      (⟨sigma, hsigmaP⟩ : P)
    exact (congrArg Subtype.val hcomm).symm
  have htsigma_not_conj : ¬ IsConj t sigma := by
    intro hconj
    obtain ⟨g, hg⟩ := isConj_iff.mp hconj
    apply hsigma_ne
    have hfix : g * t * g⁻¹ = t := by
      apply ht g
      rw [hg]
      exact htsigma.eq.symm
    exact hg.symm.trans hfix
  let D : Decomposition X := decomposition
  exact zStarConclusion_of_stable_selected_components
    ht ht2 hmin ih hsigma1 hsigma2 htsigma htsigma_not_conj D
      (fun i hi ↦ hstable D i hi)

private theorem terminal_zStar_of_stable_components_and_unique_involution
    {t : X}
    (ht : Isolated t) (ht2 : t * t = 1)
    (hmin : ∀ H : Subgroup X, H.Normal → t ∈ H → H = ⊤)
    (hcomm : commutator X = ⊤ ∨ (commutator X).index = 2)
    (ih :
      ∀ {Y : Type u} [Group Y] [Fintype Y] {y : Y},
        Nat.card Y < Nat.card X → Isolated y → y * y = 1 →
          ZStarConclusion Y y)
    (hstable :
      ∀ (D : Decomposition X) (i : Fin D.blockCount),
        i ∈ selectedIndices D.equiv (principalBlockTwoAdic (G := X)) →
          CentralizerOddCoreStable (componentCharacter D.equiv i))
    (hunique :
      ∀ (P : Sylow 2 X), t ∈ P → UniqueInvolutionIn (P : Subgroup X) t →
        commutator X = ⊤ → ZStarConclusion X t) :
    ZStarConclusion X t := by
  by_cases ht1 : t = 1
  · subst t
    exact zStarConclusion_one
  have ht1' : t ≠ 1 := ht1
  have htp : IsPGroup 2 (Subgroup.zpowers t) :=
    isPGroup_zpowers_two_of_sq_eq_one t ht2
  obtain ⟨P, hP⟩ := htp.exists_le_sylow
  have htP : t ∈ (P : Subgroup X) :=
    hP (Subgroup.mem_zpowers t)
  rcases uniqueInvolutionIn_or_exists_distinct (P : Subgroup X) t with
    hPunique | ⟨sigma, hsigmaP, hsigma1, hsigma2, hsigma_ne⟩
  · rcases hcomm with hperfect | hindex
    · exact hunique P htP hPunique hperfect
    · exact zStar_of_terminal_index_two_unique
        ht ht1' ht2 hmin hindex P htP hPunique
  · exact zStarConclusion_of_distinct_sylow_involution
      ht ht2 hmin ih P htP hsigmaP hsigma1 hsigma2 hsigma_ne hstable

theorem zStar_of_stable_components_and_unique_involution
    {G : Type u} [Group G] [Fintype G] {t : G}
    (ht : Isolated t) (ht2 : t * t = 1)
    (hstable :
      ∀ {X : Type u} [Group X] [Fintype X]
        (D : Decomposition X) (i : Fin D.blockCount),
        i ∈ selectedIndices D.equiv (principalBlockTwoAdic (G := X)) →
          CentralizerOddCoreStable (componentCharacter D.equiv i))
    (hunique :
      ∀ {X : Type u} [Group X] [Fintype X] {x : X},
        Isolated x → x * x = 1 →
        (∀ H : Subgroup X, H.Normal → x ∈ H → H = ⊤) →
        ∀ (P : Sylow 2 X), x ∈ P →
          UniqueInvolutionIn (P : Subgroup X) x →
          commutator X = ⊤ → ZStarConclusion X x) :
    ZStarConclusion G t := by
  apply zStar_of_commutator_terminal_with_ih
    (ht := ht) (ht2 := ht2)
  intro X _ _ x hx hx2 hmin hcomm ih
  exact terminal_zStar_of_stable_components_and_unique_involution
    hx hx2 hmin hcomm ih
      (fun D i hi ↦ hstable D i hi)
      (fun P hxP hPunique hperfect ↦
        hunique hx hx2 hmin P hxP hPunique hperfect)

end

end ZStar.TerminalAssembly

end CFSG
