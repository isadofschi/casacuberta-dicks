/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Ree/Thompson2/BaseRel/P1512Check.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Certificates.CosetFacts
public import CFSG.Certificates.PresentationLetters
public import CFSG.Walter.Ree.Thompson2.BaseRel.P1512Data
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
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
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
public import Std.Tactic.BVDecide.Normalize.Bool
public import Std.Tactic.BVDecide.Normalize.Prop

public section

namespace CFSG.Walter.Ree.T2.BaseRel.P1512Data

open CFSG.Certificates.CosetEnumeration

theorem facts_0 :
    factsOK 1898 9 fx fc fy kind wi fs ft fo refs pl (invLetter 4)
      words [] 0 3000 =
      true := by
  decide +kernel

theorem facts_1 :
    factsOK 1898 9 fx fc fy kind wi fs ft fo refs pl (invLetter 4)
      words [] 3000 3000 =
      true := by
  decide +kernel

theorem facts_2 :
    factsOK 1898 9 fx fc fy kind wi fs ft fo refs pl (invLetter 4)
      words [] 6000 1728 =
      true := by
  decide +kernel

theorem facts_all :
    factsOK 1898 9 fx fc fy kind wi fs ft fo refs pl (invLetter 4)
      words [] 0 7728 =
      true := by
  rw [show (7728 : ℕ) = 3000 + 4728 from rfl, factsOK_add, facts_0,
    Bool.true_and, show (0 : ℕ) + 3000 = 3000 from rfl]
  rw [show (4728 : ℕ) = 3000 + 1728 from rfl, factsOK_add, facts_1,
    Bool.true_and, show (3000 : ℕ) + 3000 = 6000 from rfl]
  exact facts_2

theorem cover_0 : coverOK 1898 8 7728 fx fc fy (invLetter 4) ffi live 0 15184 = true := by
  decide +kernel

theorem cover_all : coverOK 1898 8 7728 fx fc fy (invLetter 4) ffi live 0 15184 = true := by
  exact cover_0

theorem liveCount_eq : liveCount live 1898 = 1512 := by
  decide +kernel

theorem live_zero : live 0 = true := by
  decide +kernel

end CFSG.Walter.Ree.T2.BaseRel.P1512Data
