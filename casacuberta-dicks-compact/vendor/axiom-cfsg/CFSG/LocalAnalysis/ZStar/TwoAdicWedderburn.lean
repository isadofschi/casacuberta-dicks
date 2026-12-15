/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ZStar/TwoAdicWedderburn.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.ZStar.ClassSums
public import CFSG.LocalAnalysis.ZStar.Helpers
public import CFSG.LocalAnalysis.ZStar.PadicBlockField
public import CFSG.LocalAnalysis.ZStar.WedderburnBlock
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
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.PicardGroup

public section

namespace CFSG

namespace ZStar.TwoAdicWedderburn

open ZStar.PadicBlockField
open ZStar.WedderburnBlock

noncomputable section

universe u

variable {G : Type u} [Group G] [Fintype G]

structure Decomposition (G : Type u) [Group G] [Fintype G] where
  blockCount : ℕ
  blockSize : Fin blockCount → ℕ
  blockSize_neZero : ∀ i, NeZero (blockSize i)
  equiv : MonoidAlgebra TwoAdicComplex G ≃ₐ[TwoAdicComplex]
    BlockProduct TwoAdicComplex blockSize

theorem exists_decomposition : Nonempty (Decomposition G) := by
  let _ : NeZero (Nat.card G : TwoAdicComplex) := by infer_instance
  obtain ⟨n, d, hd, ⟨φ⟩⟩ :=
    IsSemisimpleRing.exists_algEquiv_pi_matrix_of_isAlgClosed
      TwoAdicComplex (MonoidAlgebra TwoAdicComplex G)
  exact ⟨⟨n, d, hd, φ⟩⟩

@[expose] noncomputable def decomposition : Decomposition G :=
  Classical.choice (exists_decomposition (G := G))

@[expose] noncomputable def componentAlgHom (D : Decomposition G)
    (i : Fin D.blockCount) :
    MonoidAlgebra TwoAdicComplex G →ₐ[TwoAdicComplex]
      Matrix (Fin (D.blockSize i)) (Fin (D.blockSize i)) TwoAdicComplex :=
  (Pi.evalAlgHom TwoAdicComplex
    (fun j : Fin D.blockCount ↦
      Matrix (Fin (D.blockSize j)) (Fin (D.blockSize j)) TwoAdicComplex) i).comp
    D.equiv.toAlgHom

@[expose] noncomputable def componentRepresentation (D : Decomposition G)
    (i : Fin D.blockCount) :
    Representation TwoAdicComplex G (Fin (D.blockSize i) → TwoAdicComplex) :=
  Matrix.toLinAlgEquiv'.toMonoidHom.comp
    ((componentAlgHom D i).toMonoidHom.comp
      (MonoidAlgebra.of TwoAdicComplex G))

@[simp]
theorem componentRepresentation_apply (D : Decomposition G)
    (i : Fin D.blockCount) (g : G) :
    componentRepresentation D i g =
      Matrix.toLinAlgEquiv'
        (D.equiv (MonoidAlgebra.single g 1) i) := by
  rfl

theorem componentCharacter_eq_matrixTrace (D : Decomposition G)
    (i : Fin D.blockCount) (g : G) :
    (componentRepresentation D i).character g =
      Matrix.trace (D.equiv (MonoidAlgebra.single g 1) i) := by
  rw [Representation.character, componentRepresentation_apply]
  exact Matrix.trace_toLin_eq _
    (Pi.basisFun TwoAdicComplex (Fin (D.blockSize i)))

end

end ZStar.TwoAdicWedderburn

end CFSG
