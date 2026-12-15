/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Ree/Thompson2/Alg/Eq211.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.Walter.Ree.T2Interface
public import CFSG.Walter.Ree.Thompson2.Alg.Defs
public import CFSG.Walter.Ree.Thompson2.Alg.Formula
public import CFSG.Walter.Ree.Thompson2.Alg.Unique
public import CFSG.Walter.Ree.ThompsonN
public import CFSG.Walter.ReeOrder.Ward.Defs
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Ring.Aut
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar

public section

namespace CFSG.Walter.Ree.T2.Alg

variable {k : Type} [Field k]

@[expose] noncomputable def c211 (σ : k ≃+* k) (a : ℕ) (z y u : k) : k :=
  psi3 σ a u * (σ z * z ^ 2) - psi3 σ a (-u) * (σ y * y ^ 2) - s2F σ a (-u) * (σ y * y) -
    σ (s1F a (-u) * y) - s1F a (-u) * y + (s1F a (-u) * y) ^ 2 + 1

variable {a : ℕ} {σ : k ≃+* k} {d : k} {S : k → k × k × k}

theorem coef211_eq (ha : Even a) (z y u : k) :
    coef211 σ a z y u = σ y * y ^ 2 * phi3 a (-u) - σ z * z ^ 2 * phi3 a u + 1 := by
  have he : Even (2 + a) := even_two.add ha
  rw [coef211, phi3, phi3, s1F, s1F, show -u - 1 = -(u + 1) by ring, he.neg_pow, he.neg_pow,
    neg_sq]
  ring

variable [CharP k 3]

theorem eq211_of (ha : Even a) (haσ : ∀ x : k, (σ x * x) ^ a = x ^ 2) (h1 : FE1C a S)
    (h2 : FE2C σ d S) (h3 : GF3C d S) (hT : T81C3 σ d S) :
    ∀ z y u : k, (z, y, u) ∈ hopkinsE σ → z * y * u ≠ 0 →
      u ^ (2 + a) - (u ^ 2 - 1) ^ (2 + a) ≠ 0 → coef211 σ a z y u * d = c211 σ a z y u := by
  intro z y u hE hzyu hD
  have hz : z ≠ 0 := left_ne_zero_of_mul (left_ne_zero_of_mul hzyu)
  have hy : y ≠ 0 := right_ne_zero_of_mul (left_ne_zero_of_mul hzyu)
  have hD' : (-u) ^ (2 + a) - ((-u) ^ 2 - 1) ^ (2 + a) ≠ 0 := by
    rwa [(even_two.add ha).neg_pow, neg_sq]
  have e := hT z y u hz hy hE
  rw [s3_eq ha haσ h1 h2 h3 hD, s3_eq ha haσ h1 h2 h3 hD', sFormula_thd, sFormula_thd,
    s2_eq ha haσ h1 h2 h3, fst_eq_s1F ha haσ h1 h2 h3] at e
  rw [coef211_eq ha, c211]
  linear_combination -e

end CFSG.Walter.Ree.T2.Alg
