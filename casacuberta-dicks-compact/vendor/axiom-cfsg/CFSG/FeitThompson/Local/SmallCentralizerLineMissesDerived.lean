/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SmallCentralizerLineMissesDerived.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.SecondCenterPlaneCharacteristicCentralizer
import CFSG.FeitThompson.Local.SecondCenterTorsionNoncyclic
import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.Order.Setoid.Partition
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Positivity.Finset

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {p a : ℕ} {P : Type*} [Group P] {X : Subgroup P}

theorem inf_eq_bot_of_natCard_eq_prime_of_not_le [Finite P] (hp : p.Prime) (hX : Nat.card X = p)
    {S : Subgroup P} (hXS : ¬ X ≤ S) : X ⊓ S = ⊥ := by
  have hdvd : Nat.card (X ⊓ S : Subgroup P) ∣ p :=
    hX ▸ Subgroup.card_dvd_of_le (inf_le_left : X ⊓ S ≤ X)
  rcases (Nat.dvd_prime hp).1 hdvd with h | h
  · exact Subgroup.card_eq_one.1 h
  · exact absurd (inf_eq_left.1
      (Subgroup.eq_of_le_of_card_ge (inf_le_left : X ⊓ S ≤ X) (by rw [hX, h]))) hXS

theorem inf_commutator_eq_bot_of_elementaryAbelianPRank_centralizer_le [Finite P] (hp : p.Prime)
    (hodd : Odd p) (hPp : IsPGroup p P) (hrank : 3 ≤ elementaryAbelianPRank p P)
    (hX : Nat.card X = p) (hCX : elementaryAbelianPRank p (centralizer (X : Set P)) ≤ 2) :
    X ⊓ commutator P = ⊥ := by
  have hfp := Fact.mk hp
  obtain ⟨a, hPa⟩ := hPp.exists_card_eq
  have ha : 1 ≤ a := by
    rcases Nat.eq_zero_or_pos a with rfl | h
    · exfalso
      have : Subsingleton P := (Nat.card_eq_one_iff_unique.1 (by simpa using hPa)).1
      rw [elementaryAbelianPRank_eq_zero_of_subsingleton hp.one_lt] at hrank
      omega
    · exact h
  obtain ⟨Z, hZ, hZc⟩ := exists_le_center_natCard_eq hp hPa ha
  have hmax : Maximal (fun A : Subgroup P => IsMulCommutative ↥A ∧ ∀ x ∈ A, x ^ p = 1) (X ⊔ Z) :=
    maximal_isElementaryAbelian_iff_maximal.1
      (maximal_isElementaryAbelian_sup hp hrank hCX hX hZ hZc)
  have hplane : Nat.card (X ⊔ Z : Subgroup P) = p ^ 2 :=
    natCard_sup_eq_sq_of_elementaryAbelianPRank_centralizer_le hp hrank hCX hX hZ hZc
  obtain ⟨hTchar, hTidx⟩ :=
    characteristic_and_index_centralizer_secondCenterTorsion hp hodd hPp hmax hplane hrank
  have hAT := not_le_centralizer_secondCenterTorsion hp hodd hPp hmax hplane hrank
  set T := centralizer ((secondCenterTorsion p P : Subgroup P) : Set P) with hT
  have : T.Characteristic := hTchar
  have hZT : Z ≤ T := hZ.trans (center_le_centralizer _)
  have hXT : ¬ X ≤ T := fun h => hAT (sup_le h hZT)
  have hcard : Nat.card (P ⧸ T) = p := by rw [← Subgroup.index_eq_card]; exact hTidx
  have : IsCyclic (P ⧸ T) := isCyclic_of_prime_card hcard
  have hcomm : commutator P ≤ T :=
    Subgroup.Normal.quotient_commutative_iff_commutator_le.1 inferInstance
  exact inf_eq_bot_of_natCard_eq_prime_of_not_le hp hX fun h => hXT (h.trans hcomm)

theorem inf_commutator_eq_bot_of_natCard_eq_pow (hp : p.Prime) (hodd : Odd p)
    (hPa : Nat.card P = p ^ a) (hrank : 3 ≤ elementaryAbelianPRank p P) (hX : Nat.card X = p)
    (hCX : elementaryAbelianPRank p (centralizer (X : Set P)) ≤ 2) :
    X ⊓ commutator P = ⊥ := by
  have : Finite P := Nat.finite_of_card_ne_zero (by rw [hPa]; exact pow_ne_zero _ hp.ne_zero)
  exact inf_commutator_eq_bot_of_elementaryAbelianPRank_centralizer_le hp hodd
    (IsPGroup.of_card hPa) hrank hX hCX

end

end CFSG.FeitThompson
