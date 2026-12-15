/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ZStar/ProductConjugacy.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.LocalAnalysis.ZStar.CentralizerInduction
public import CFSG.LocalAnalysis.ZStar.DihedralCentralizer
public import CFSG.LocalAnalysis.ZStar.TransferReduction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import Mathlib.Algebra.Group.Equiv.Finite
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Radical.NatInt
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

namespace ZStar.ProductConjugacy

open ZStar.TransferReduction ZStar.DihedralCentralizer

universe u

private theorem exists_conjugator_mem_subgroup_of_involutions_odd_product
    {X : Type u} [Group X] {a b : X}
    (K : Subgroup X) (haK : a ∈ K) (hbK : b ∈ K)
    (ha2 : a * a = 1) (hb2 : b * b = 1)
    (hodd : Odd (orderOf (a * b))) :
    ∃ c : X, c ∈ K ∧ c * a * c⁻¹ = b := by
  let aK : K := ⟨a, haK⟩
  let bK : K := ⟨b, hbK⟩
  have haK2 : aK * aK = 1 := by
    apply Subtype.ext
    exact ha2
  have hbK2 : bK * bK = 1 := by
    apply Subtype.ext
    exact hb2
  have hoddK : Odd (orderOf (aK * bK)) := by
    rw [← Subgroup.orderOf_coe (aK * bK)]
    simpa only [aK, bK, Subgroup.coe_mul, Subgroup.coe_mk] using hodd
  have hconjK : IsConj aK bK :=
    isConj_of_involutions_odd_product haK2 hbK2 hoddK
  obtain ⟨c, hc⟩ := isConj_iff.mp hconjK
  refine ⟨(c : X), c.property, ?_⟩
  exact congrArg Subtype.val hc

theorem product_isConj_of_isolated
    {X : Type u} [Group X] [Fintype X] {t σ μ : X}
    (ht : Isolated t) (ht2 : t * t = 1)
    (htσ : Commute t σ) (htμ : Commute t μ)
    (hσμ : IsConj σ μ) :
    IsConj (t * σ) (t * μ) := by
  obtain ⟨g, hg⟩ := isConj_iff.mp hσμ
  let a : X := g * t * g⁻¹
  let K : Subgroup X := Subgroup.centralizer ({μ} : Set X)
  have ha2 : a * a = 1 := by
    dsimp only [a]
    calc
      (g * t * g⁻¹) * (g * t * g⁻¹) = g * (t * t) * g⁻¹ := by
        group
      _ = 1 := by rw [ht2]; simp
  have haK : a ∈ K := by
    change a ∈ Subgroup.centralizer ({μ} : Set X)
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    dsimp only [a]
    rw [← hg]
    calc
      (g * t * g⁻¹) * (g * σ * g⁻¹) = g * (t * σ) * g⁻¹ := by group
      _ = g * (σ * t) * g⁻¹ := by rw [htσ.eq]
      _ = (g * σ * g⁻¹) * (g * t * g⁻¹) := by group
  have htK : t ∈ K := by
    change t ∈ Subgroup.centralizer ({μ} : Set X)
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact htμ.eq
  have hodd : Odd (orderOf (a * t)) := by
    simpa only [a] using odd_orderOf_conjugate_mul ht ht2 g
  obtain ⟨c, hcK, hcat⟩ :=
    exists_conjugator_mem_subgroup_of_involutions_odd_product
      K haK htK ha2 ht2 hodd
  have hcμ : Commute c μ := by
    change c ∈ Subgroup.centralizer ({μ} : Set X) at hcK
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hcK
    exact hcK
  have hcμconj : c * μ * c⁻¹ = μ := by
    calc
      c * μ * c⁻¹ = μ * c * c⁻¹ := by rw [hcμ.eq]
      _ = μ := by group
  rw [isConj_iff]
  refine ⟨c * g, ?_⟩
  calc
    (c * g) * (t * σ) * (c * g)⁻¹ =
        c * (g * t * g⁻¹) * (g * σ * g⁻¹) * c⁻¹ := by group
    _ = c * a * μ * c⁻¹ := by
      dsimp only [a]
      rw [hg]
    _ = (c * a * c⁻¹) * (c * μ * c⁻¹) := by group
    _ = t * μ := by rw [hcat, hcμconj]

end ZStar.ProductConjugacy

end CFSG
