/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Ree/Thompson2/BaseRel/Card.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Certificates.CosetFacts
public import CFSG.Certificates.PresentationLetters
public import CFSG.Walter.J1Recog.Pres
public import CFSG.Walter.Ree.Thompson2.BaseRel.G3024Check
public import CFSG.Walter.Ree.Thompson2.BaseRel.G3024Data
public import CFSG.Walter.Ree.Thompson2.BaseRel.P1512Check
public import CFSG.Walter.Ree.Thompson2.BaseRel.P1512Data
public import CFSG.Walter.Ree.Thompson2.BaseRel.Pres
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
public import Mathlib.Algebra.Order.Ring.Star

public section

namespace CFSG.Walter.Ree.T2.BaseRel

open CFSG.Certificates.CosetEnumeration CFSG.Walter.J1Recog

theorem card_pres1512_le : Finite Pres1512 ∧ Nat.card Pres1512 ≤ 1512 := by
  have h := card_le_of_facts_presented (rels := relSet rels1512) (N := 1898) (F := 7728)
    (fx := P1512Data.fx) (fc := P1512Data.fc) (fy := P1512Data.fy) (kind := P1512Data.kind)
    (wi := P1512Data.wi) (fs := P1512Data.fs) (ft := P1512Data.ft) (fo := P1512Data.fo)
    (refs := P1512Data.refs) (pl := P1512Data.pl) (ffi := P1512Data.ffi)
    (live := P1512Data.live) rels1512 P1512Data.words (fun _ hw => mk_mem_relSet hw)
    (by decide +kernel) P1512Data.live_zero (by norm_num) P1512Data.facts_all
    P1512Data.cover_all
  rw [P1512Data.liveCount_eq] at h
  exact h

theorem card_pres3024_le : Finite Pres3024 ∧ Nat.card Pres3024 ≤ 3024 := by
  have h := card_le_of_facts_presented (rels := relSet rels3024) (N := 4124) (F := 16885)
    (fx := G3024Data.fx) (fc := G3024Data.fc) (fy := G3024Data.fy) (kind := G3024Data.kind)
    (wi := G3024Data.wi) (fs := G3024Data.fs) (ft := G3024Data.ft) (fo := G3024Data.fo)
    (refs := G3024Data.refs) (pl := G3024Data.pl) (ffi := G3024Data.ffi)
    (live := G3024Data.live) rels3024 G3024Data.words (fun _ hw => mk_mem_relSet hw)
    (by decide +kernel) G3024Data.live_zero (by norm_num) G3024Data.facts_all
    G3024Data.cover_all
  rw [G3024Data.liveCount_eq] at h
  exact h

end CFSG.Walter.Ree.T2.BaseRel
