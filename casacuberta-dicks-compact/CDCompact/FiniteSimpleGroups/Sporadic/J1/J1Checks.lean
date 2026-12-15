/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.J1.J1Model

/-!
# Kernel certificates for the `1045`-point model of `J₁`

Finite checks on the data of `J1Data`, all by `decide +kernel` on the pointwise word action
`wa` (and `sa`, `ta`, `Sa` for the words in the two generators of `C(z)`).
-/

namespace CDCompact.J1Table5

/-- The base `0, p1, p2`. -/
def base : Fin 3 → Fin 1045 := ![0, p1, p2]

/-- The action of `s`. -/
def sa (p : Fin 1045) : Fin 1045 := wa sW p

/-- The action of `t`. -/
def ta (p : Fin 1045) : Fin 1045 := wa tW p

/-- The action of `S i` (a word in `s, t`). -/
def Sa (i : Fin 30) (p : Fin 1045) : Fin 1045 := apW sa ta (wd (SW i)) p

/-! ### Transitivity and the orbits of the point stabilizer -/

theorem trans_ok : ∀ y : Fin 1045, wa (tw y) 0 = y := by decide +kernel

theorem cls_ok : ∀ y : Fin 1045, wa (clsWord y) 0 = 0 ∧ wa (clsWord y) (rep (cls y)) = y := by
  decide +kernel

theorem cls_card : ∀ i : Fin 11, (Finset.univ.filter fun y ↦ cls y = i).card = szs i := by
  decide +kernel

theorem cls_eq_zero : ∀ y : Fin 1045, cls y = 0 ↔ y = 0 := by decide +kernel

theorem cls_eq_c8 : ∀ y : Fin 1045, cls y = c8 ↔ y = p1 ∨ ∃ i, cyc i = y := by decide +kernel

theorem sum_univ_szs : ∑ i, szs i = 1045 := by decide +kernel

/-- Block sizes through `0`: a union of orbits containing `{0}` with size dividing `1045` is
`{0}` or everything. -/
theorem sum_dvd_1045 : ∀ I : Finset (Fin 11), 0 ∈ I → (∑ i ∈ I, szs i) ∣ 1045 →
    I = {0} ∨ I = Finset.univ := by
  decide +kernel

/-- The orbit of `p1` under the stabilizer of `0`. -/
theorem sum_dvd_168 : ∀ I : Finset (Fin 11), 0 ∉ I → c8 ∈ I → (∑ i ∈ I, szs i) ∣ 168 →
    I = {c8} := by
  decide +kernel

/-! ### `K₁₂`, the base, the swap -/

theorem u_ok : wa uW 0 = 0 ∧ wa uW p1 = p1 := by decide +kernel

theorem u_cyc : ∀ i j : Fin 7, ∃ n : Fin 7, (wa uW)^[n.val] (cyc i) = cyc j := by
  decide +kernel

theorem card_p1_cyc : (insert p1 (Finset.univ.image cyc)).card = 8 := by decide +kernel

theorem k12_ok : ∀ j : Fin 21, wa (k12W j) 0 = 0 ∧ wa (k12W j) p1 = p1 := by decide +kernel

theorem k12_inj : ∀ i j : Fin 21, wa (k12W i) p2 = wa (k12W j) p2 → i = j := by decide +kernel

theorem tau_ok : wa tauW 0 = p1 ∧ wa tauW p1 = 0 := by decide +kernel

theorem p1_ne_zero : p1 ≠ 0 := by decide

/-! ### `K₃ = C(z)` -/

theorem simg_ok : ∀ (i : Fin 30) (k : Fin 3), Sa i (base k) = simg i k := by decide +kernel

theorem sigS_ok : ∀ (i : Fin 30) (k : Fin 3), sa (simg i k) = simg (sigS i) k := by
  decide +kernel

theorem sigT_ok : ∀ (i : Fin 30) (k : Fin 3), ta (simg i k) = simg (sigT i) k := by
  decide +kernel

theorem sigS_surj : ∀ i : Fin 30, ∃ j, sigS j = i := by decide

theorem sigT_surj : ∀ i : Fin 30, ∃ j, sigT j = i := by decide

theorem simg_inj : ∀ i j : Fin 30, (∀ k, simg i k = simg j k) → i = j := by decide +kernel

theorem SW_zero : wd (SW 0) = [] := by decide

theorem card_K13 : (Finset.univ.filter fun i ↦ simg i 0 = 0).card = 6 := by decide

theorem card_K23 : (Finset.univ.filter fun i ↦
    (simg i 0 = 0 ∧ simg i 1 = p1) ∨ (simg i 0 = p1 ∧ simg i 1 = 0)).card = 6 := by decide

theorem card_K123 : (Finset.univ.filter fun i ↦ simg i 0 = 0 ∧ simg i 1 = p1).card = 3 := by
  decide

theorem card_S : (Finset.univ.filter fun _ : Fin 30 ↦ True).card = 30 := by decide

theorem iz_ok : simg iz 0 = 0 ∧ simg iz 1 = p1 := by decide

/-! ### Non-normality witnesses -/

theorem w1_ok : A q1 = 0 ∧ wa x1W 0 = 0 ∧ wa x1W q1 ≠ q1 := by decide +kernel

theorem w2_ok : wa k2W 0 = 0 ∧ wa k2W q2 = p1 ∧ wa uW q2 ≠ q2 := by decide +kernel

theorem w3_ok : wa x3W 0 = 0 ∧ wa x3W p1 = p1 ∧ wa x3W q3 = p2 ∧
    ∀ i : Fin 30, simg i 0 = 0 → simg i 1 = p1 → simg i 2 ≠ wa x3W (Sa iz q3) := by
  decide +kernel

end CDCompact.J1Table5
