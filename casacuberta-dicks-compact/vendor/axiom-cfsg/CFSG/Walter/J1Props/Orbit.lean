/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1Props/Orbit.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Mathlib.Data.Matrix.Notation` → `Mathlib.LinearAlgebra.Matrix.Notation` (Mathlib move).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq
-- VENDOR: `Nat.strong_induction_on` case `h` → `ind`.

public import CFSG.Open.WalterAbelianSylowTwoMilestoneDefs
public import CFSG.Sporadic.Bridge.J1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.Walter.J1Props.ConjCheck
public import CFSG.Walter.J1Props.ConjData
public import CFSG.Walter.J1Props.Elt
public import CFSG.Walter.J1Recog.Bridge
public import CFSG.Walter.J1Recog.Pres
public import Mathlib
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Submonoid.Units
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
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
public import Mathlib.Tactic.FinCases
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
public import TauCeti.GroupTheory.Presentation.GroupPresentation
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Presentation

public section

namespace CFSG.Walter.J1Props

open CFSG.Walter.J1Recog CFSG.Open Word

theorem elt_eq_one_iff (w : Word 5) : elt w = 1 ↔ matWord w = 1 := by
  rw [← mat_inj, mat_elt, mat_one]

theorem elt_eq_elt_iff (v w : Word 5) : elt v = elt w ↔ matWord v = matWord w := by
  rw [← mat_inj, mat_elt, mat_elt]

@[expose] def letterWord : ℕ → Word 5
  | 0 => wt
  | 1 => wn
  | 2 => Word.inv wn
  | 3 => wm
  | 4 => Word.inv wm
  | 5 => ws
  | _ => wu

theorem matWord_letterWord (l : ℕ) : matWord (letterWord l) = ConjData.letterMat l ∧
    matWord (Word.inv (letterWord l)) = ConjData.letterInv l := by
  match l with
  | 0 => exact ⟨by decide +kernel, by decide +kernel⟩
  | 1 => exact ⟨by decide +kernel, by decide +kernel⟩
  | 2 => exact ⟨by decide +kernel, by decide +kernel⟩
  | 3 => exact ⟨by decide +kernel, by decide +kernel⟩
  | 4 => exact ⟨by decide +kernel, by decide +kernel⟩
  | 5 => exact ⟨by decide +kernel, by decide +kernel⟩
  | _ + 6 =>
    show matWord wu = matU ∧ matWord (Word.inv wu) = matU
    exact ⟨by decide +kernel, by decide +kernel⟩

theorem exists_conj_eq (j : ℕ) (hj : j < 210) :
    ∃ g : walterJ1, mat (g * tJ * g⁻¹) = ConjData.mats.getD j 1 := by
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    rcases Nat.eq_zero_or_pos j with rfl | hpos
    · refine ⟨1, ?_⟩
      rw [one_mul, inv_one, mul_one, mat_tJ, ConjData.mats_zero]
    · obtain ⟨hlt, hstep⟩ := ConjData.step j hj hpos
      obtain ⟨g, hg⟩ := ih _ hlt (hlt.trans hj)
      obtain ⟨h1, h2⟩ := matWord_letterWord (ConjData.lab.getD j 0)
      set x := elt (letterWord (ConjData.lab.getD j 0))
      refine ⟨x * g, ?_⟩
      have key : x * g * tJ * (x * g)⁻¹ = x * (g * tJ * g⁻¹) * x⁻¹ := by group
      rw [key, mat_mul, mat_mul, hg, mat_elt, mat_elt_inv, h1, h2, hstep]

theorem le_index_centralizer_tJ : 210 ≤ (Subgroup.centralizer ({tJ} : Set walterJ1)).index := by
  choose g hg using exists_conj_eq
  set C := Subgroup.centralizer ({tJ} : Set walterJ1)
  let f : Fin 210 → walterJ1 ⧸ C := fun j => (g j j.2 : walterJ1 ⧸ C)
  have hf : Function.Injective f := by
    intro i j hij
    have hmem : (g i i.2)⁻¹ * g j j.2 ∈ C := QuotientGroup.eq.mp hij
    have hc := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hmem
    have he : g i i.2 * tJ * (g i i.2)⁻¹ = g j j.2 * tJ * (g j j.2)⁻¹ := by
      calc g i i.2 * tJ * (g i i.2)⁻¹ =
            g i i.2 * (tJ * ((g i i.2)⁻¹ * g j j.2)) * (g j j.2)⁻¹ := by group
        _ = g i i.2 * (((g i i.2)⁻¹ * g j j.2) * tJ) * (g j j.2)⁻¹ := by rw [← hc]
        _ = g j j.2 * tJ * (g j j.2)⁻¹ := by group
    have hm := congrArg mat he
    rw [hg, hg, List.getD_eq_getElem _ _ (by rw [ConjData.length_mats]; exact i.2),
      List.getD_eq_getElem _ _ (by rw [ConjData.length_mats]; exact j.2)] at hm
    exact Fin.ext (ConjData.mats_nodup.getElem_inj_iff.mp hm)
  have := Nat.card_le_card_of_injective f hf
  rwa [Nat.card_eq_fintype_card, Fintype.card_fin, ← Subgroup.index_eq_card] at this

theorem card_centralizer_tJ_le :
    Nat.card (Subgroup.centralizer ({tJ} : Set walterJ1)) ≤ 836 := by
  have h := (Subgroup.centralizer ({tJ} : Set walterJ1)).card_mul_index
  rw [card_walterJ1] at h
  have h2 := le_index_centralizer_tJ
  by_contra hc
  have : 837 * 210 ≤ Nat.card (Subgroup.centralizer ({tJ} : Set walterJ1)) *
      (Subgroup.centralizer ({tJ} : Set walterJ1)).index := Nat.mul_le_mul (by omega) h2
  omega

end CFSG.Walter.J1Props
