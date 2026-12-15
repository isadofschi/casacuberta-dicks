/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ZStar/TwoAdicCharacterTerminal.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.ZStar.AbstractStepV
public import CFSG.LocalAnalysis.ZStar.CentralizerInduction
public import CFSG.LocalAnalysis.ZStar.CharacterKernel
public import CFSG.LocalAnalysis.ZStar.ClassProductValue
public import CFSG.LocalAnalysis.ZStar.ClassSums
public import CFSG.LocalAnalysis.ZStar.DihedralCentralizer
public import CFSG.LocalAnalysis.ZStar.Helpers
public import CFSG.LocalAnalysis.ZStar.PadicBlockField
public import CFSG.LocalAnalysis.ZStar.StepVI
public import CFSG.LocalAnalysis.ZStar.TransferReduction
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

namespace ZStar.TwoAdicCharacterTerminal

open ZStar.AbstractStepV
open ZStar.CentralizerInduction
open ZStar.CharacterKernel
open ZStar.PadicBlockField
open ZStar.StepVI
open ZStar.TransferReduction
open ZStar.TwoAdicStepVII
open ZStar.TwoAdicWedderburn
open ZStar.WedderburnBlock
open ZStar.WedderburnCharacters

noncomputable section

universe u

variable {X : Type u} [Group X] [Fintype X]

private theorem eq_trivialIndex_of_group_component_eq_one
    (D : Decomposition X) (i : Fin D.blockCount)
    (hgroup : ∀ g : X, D.equiv (MonoidAlgebra.single g 1) i = 1) :
    i = trivialIndex D := by
  classical
  by_contra hne
  let p : Fin (D.blockSize i) :=
    ⟨0, Nat.pos_of_ne_zero (D.blockSize_neZero i).out⟩
  let q : Fin (D.blockSize (trivialIndex D)) :=
    ⟨0, Nat.pos_of_ne_zero (D.blockSize_neZero (trivialIndex D)).out⟩
  let y : BlockProduct TwoAdicComplex D.blockSize := Pi.single i 1
  let x : MonoidAlgebra TwoAdicComplex X := D.equiv.symm y
  have hi := congrArg
    (fun M : Matrix (Fin (D.blockSize i)) (Fin (D.blockSize i))
      TwoAdicComplex ↦ M p p)
    (component_eq_augmentation_smul_one D i hgroup x)
  have htriv := congrArg
    (fun M : Matrix (Fin (D.blockSize (trivialIndex D)))
      (Fin (D.blockSize (trivialIndex D))) TwoAdicComplex ↦ M q q)
    (component_eq_augmentation_smul_one D (trivialIndex D)
      (trivialIndex_group_component D) x)
  have hi' : (1 : TwoAdicComplex) = augmentationTwoAdic x := by
    simpa [x, y, p] using hi
  have htriv' : (0 : TwoAdicComplex) = augmentationTwoAdic x := by
    simpa [x, y, q, hne] using htriv
  exact one_ne_zero (hi'.trans htriv'.symm)

private theorem eq_trivialIndex_of_componentCharacter_eq_degree
    (D : Decomposition X) (i : Fin D.blockCount) (t : X)
    (ht2 : t * t = 1)
    (hmin : ∀ H : Subgroup X, H.Normal → t ∈ H → H = ⊤)
    (hchar : componentCharacter D.equiv i t =
      (D.blockSize i : TwoAdicComplex)) :
    i = trivialIndex D := by
  have hchar' :
      (componentRepresentation D i).character t =
        (D.blockSize i : TwoAdicComplex) := by
    rw [componentCharacter_eq_matrixTrace]
    exact hchar
  have htcomponent :
      D.equiv (MonoidAlgebra.single t 1) i = 1 :=
    component_eq_one_of_character_eq_degree D i t ht2 hchar'
  let ρ := componentRepresentation D i
  have htker : t ∈ ρ.ker := by
    rw [MonoidHom.mem_ker]
    change componentRepresentation D i t = 1
    rw [componentRepresentation_apply, htcomponent, map_one]
  have hkertop : ρ.ker = ⊤ := hmin ρ.ker inferInstance htker
  apply eq_trivialIndex_of_group_component_eq_one D i
  intro g
  have hgker : g ∈ ρ.ker := by
    rw [hkertop]
    trivial
  have hρg : ρ g = 1 := MonoidHom.mem_ker.mp hgker
  apply Matrix.toLinAlgEquiv'.injective
  simpa only [map_one] using
    (componentRepresentation_apply D i g).symm.trans hρg

theorem zStarConclusion_of_stable_selected_components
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
    (D : Decomposition X)
    (hstable :
      ∀ i ∈ selectedIndices D.equiv (principalBlockTwoAdic (G := X)),
        CentralizerOddCoreStable (componentCharacter D.equiv i)) :
    ZStarConclusion X t := by
  classical
  by_contra hZ
  apply stepVII_contradiction D t sigma ht2 hsigma2 hsigma1
    (fun h ↦ htsigma_not_conj h.symm)
  intro i hi hine
  by_cases hcharsigma : componentCharacter D.equiv i sigma = 0
  · exact Or.inl hcharsigma
  · right
    have hchart : componentCharacter D.equiv i t ≠
        (D.blockSize i : TwoAdicComplex) := by
      intro hdegree
      exact hine
        (eq_trivialIndex_of_componentCharacter_eq_degree
          D i t ht2 hmin hdegree)
    rcases component_character_eq_neg_degree_or_zStar
        ht ht2 hmin ih hsigma1 hsigma2 htsigma htsigma_not_conj
        D i (hstable i hi) hcharsigma hchart with hZ' | hneg
    · exact (hZ hZ').elim
    · exact hneg

end

end ZStar.TwoAdicCharacterTerminal

end CFSG
