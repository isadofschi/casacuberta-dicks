/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/CentralLayerDegreeSquareDivisor.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoreDetectingNormalInducedFamily
public import CFSG.FeitThompson.Definitions.KernelFilteredIrreducibleCharacters
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
import CFSG.FeitThompson.Foundations.FittingContainsCentralizerSolvable
import CFSG.FeitThompson.Representations.CentralSubgroupBoundsDegreeSquare
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
import CFSG.FeitThompson.Representations.PGroupIrreducibleDegreePower
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.GroupTheory.Complement

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

variable {L : Type*} [Group L] {p a : ℕ} {P E Z : Subgroup L}

theorem irrChar_eq_Irr (G : Type*) [Group G] : irrChar ℂ G = Irr G := by
  ext χ; rw [mem_irrChar, mem_Irr]

theorem relIndex_mul_card_of_le (h : Z ≤ P) : Z.relIndex P * Nat.card Z = Nat.card P := by
  rw [Subgroup.relIndex, ← Nat.card_congr (Subgroup.subgroupOfEquivOfLe h).toEquiv,
    Subgroup.index_mul_card]

theorem relIndex_pos_of_le [Finite L] (h : Z ≤ P) : 0 < Z.relIndex P := by
  refine Nat.pos_of_ne_zero fun h0 => ?_
  have h1 := relIndex_mul_card_of_le h
  rw [h0, zero_mul] at h1
  exact (Nat.card_pos (α := P)).ne' h1.symm

theorem pow_two_mul_dvd_relIndex [Finite L] (hp : p.Prime) (hP : Nat.card P = p ^ a)
    (hZc : Z ≤ Subgroup.centralizer (P : Set L)) {θ : P → ℂ} (hθ : θ ∈ Irr P) {b : ℕ}
    (hb : θ 1 = (p : ℂ) ^ b) : p ^ (2 * b) ∣ Z.relIndex P := by
  obtain ⟨n, hn, hnle⟩ := exists_degree_eq_and_sq_le_index_of_le_center hθ
    (subgroupOf_le_center_of_le_centralizer le_rfl (Subgroup.le_centralizer_iff.1 hZc))
  have hnb : n = p ^ b := by
    have h : ((n : ℕ) : ℂ) = ((p ^ b : ℕ) : ℂ) := by push_cast; rw [← hn, hb]
    exact_mod_cast h
  obtain ⟨c, -, hc⟩ := (Nat.dvd_prime_pow hp).1 (hP ▸ Subgroup.relIndex_dvd_card Z P)
  rw [hc]
  refine pow_dvd_pow p ((Nat.pow_le_pow_iff_right hp.one_lt).1 ?_)
  calc p ^ (2 * b) = n ^ 2 := by rw [hnb, ← pow_mul, mul_comm]
    _ ≤ p ^ c := by rw [← hc, Subgroup.relIndex]; exact hnle

theorem index_sq_mul_relIndex_pos [Finite L] (hZP : Z ≤ P) : 0 < P.index ^ 2 * Z.relIndex P :=
  Nat.mul_pos (pow_pos (Nat.pos_of_ne_zero Subgroup.FiniteIndex.index_ne_zero) 2)
    (relIndex_pos_of_le hZP)

variable [Fintype L]

theorem indClassFun_apply_one (P : Subgroup L) (θ : P → ℂ) :
    indClassFun P θ 1 = (P.index : ℂ) * θ 1 := by
  rw [indClassFun_one]
  congr 1
  have hcard : (Nat.card P : ℂ) ≠ 0 := Nat.cast_ne_zero.2 Nat.card_pos.ne'
  field_simp
  rw [← Nat.cast_mul, Subgroup.card_mul_index]

theorem exists_degree_eq_index_mul_pow_and_sq_dvd (hp : p.Prime) (hP : Nat.card P = p ^ a)
    (hZ : Z ≤ P ⊓ Subgroup.centralizer (P : Set L)) {χ : L → ℂ}
    (hχ : χ ∈ indFamDetect P (Z.subgroupOf P)) :
    ∃ b : ℕ, χ 1 = ((P.index * p ^ b : ℕ) : ℂ) ∧
      (P.index * p ^ b) ^ 2 ∣ P.index ^ 2 * Z.relIndex P := by
  obtain ⟨θ, hθ, rfl⟩ := (mem_indFamDetect P).1 hχ
  have hθirr : θ ∈ Irr P := by rw [← irrChar_eq_Irr]; exact (mem_irrDetect.1 hθ).1
  obtain ⟨b, -, hb⟩ := Irr.exists_one_eq_pow_of_card_eq_prime_pow hp hP hθirr
  refine ⟨b, by rw [indClassFun_apply_one, hb]; push_cast; ring, ?_⟩
  have h := pow_two_mul_dvd_relIndex hp hP (hZ.trans inf_le_right) hθirr hb
  calc (P.index * p ^ b) ^ 2 = P.index ^ 2 * p ^ (2 * b) := by ring
    _ ∣ P.index ^ 2 * Z.relIndex P := mul_dvd_mul_left _ h

theorem exists_degree_eq_card_mul_pow_and_sq_dvd (_hpodd : Odd p) (hp : p.Prime) (_ha : 1 ≤ a)
    (_hLodd : Odd (Nat.card L)) [P.Normal] (hP : Nat.card P = p ^ a) (hPE : P.IsComplement' E)
    (_hE : E ≠ ⊥) [Z.Normal] (_hZ : Z ≠ ⊥) (hZP : Z ≤ P ⊓ Subgroup.centralizer (P : Set L))
    {χ : L → ℂ} (hχ : χ ∈ indFamDetect P (Z.subgroupOf P)) :
    ∃ b : ℕ, χ 1 = ((Nat.card E * p ^ b : ℕ) : ℂ) ∧
      0 < Nat.card E ^ 2 * Z.relIndex P ∧
      (Nat.card E * p ^ b) ^ 2 ∣ Nat.card E ^ 2 * Z.relIndex P := by
  have he : P.index = Nat.card E := hPE.symm.index_eq_card
  obtain ⟨b, h1, h2⟩ := exists_degree_eq_index_mul_pow_and_sq_dvd hp hP hZP hχ
  refine ⟨b, by rw [h1, he], ?_, by rw [← he]; exact h2⟩
  rw [← he]
  exact index_sq_mul_relIndex_pos (hZP.trans inf_le_left)

end CFSG.FeitThompson
