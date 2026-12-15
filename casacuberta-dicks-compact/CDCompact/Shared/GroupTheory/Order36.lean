/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Groups of order 36 are not characteristically simple

* `CDCompact.exists_characteristic_of_natCard_eq_36`: a group of order `36` has a proper
  nontrivial characteristic subgroup. If the Sylow `3`-subgroup is normal it is such a subgroup;
  otherwise there are exactly `4` Sylow `3`-subgroups and the kernel of the conjugation action on
  them works (`36 > 24 = 4!`, and the action is transitive on `4 > 1` points).
* `CDCompact.stabilizer_ne_bot_of_natCard_eq_36`: in a preprimitive action of degree `36`, a
  transitive normal subgroup is never regular. This is the `hreg` hypothesis of TauCeti's
  `isSimpleGroup_of_normalClosure_eq_top_of_prime_dvd_card_orbit_stabilizer` in degree `36`.
-/

namespace CDCompact

open MulAction

/-- Automorphisms intertwine the conjugation action on Sylow subgroups. -/
private lemma sylow_aut_smul_conj {N : Type*} [Group N] {p : ℕ} (φ : MulAut N) (g : N)
    (P : Sylow p N) : φ • (g • P) = φ g • (φ • P) := by
  rw [Sylow.smul_def, Sylow.smul_def, smul_smul, smul_smul]
  congr 1
  ext x
  simp [MulAut.conj_apply]

/-- A group of order `36` has a proper nontrivial characteristic subgroup. -/
theorem exists_characteristic_of_natCard_eq_36 {N : Type*} [Group N] (h : Nat.card N = 36) :
    ∃ C : Subgroup N, C.Characteristic ∧ C ≠ ⊥ ∧ C ≠ ⊤ := by
  have : Finite N := Nat.finite_of_card_ne_zero (by omega)
  have : Fact (Nat.Prime 3) := ⟨by norm_num⟩
  by_cases hs : Subsingleton (Sylow 3 N)
  · let P : Sylow 3 N := default
    refine ⟨P, P.characteristic_of_normal (P.normal_of_subsingleton), P.ne_bot_of_dvd_card (by omega), ?_⟩
    intro hP
    obtain ⟨n, hn⟩ := (IsPGroup.iff_card (p := 3) (G := (P : Subgroup N))).mp P.isPGroup
    rw [hP, Subgroup.card_top, h] at hn
    have h2 : 2 ∣ 3 ^ n := hn ▸ (by norm_num : 2 ∣ 36)
    have := (Nat.prime_two.dvd_of_dvd_pow h2)
    omega
  · -- the number of Sylow `3`-subgroups is `4`
    have hcard : Nat.card (Sylow 3 N) = 4 := by
      have hdvd : Nat.card (Sylow 3 N) ∣ 36 := by
        rw [(default : Sylow 3 N).card_eq_index_normalizer, ← h]
        exact Subgroup.index_dvd_card _
      have hmod := card_sylow_modEq_one 3 N
      have hne : Nat.card (Sylow 3 N) ≠ 1 := fun h1 =>
        hs (Finite.card_le_one_iff_subsingleton.mp h1.le)
      have hle : Nat.card (Sylow 3 N) ≤ 36 := Nat.le_of_dvd (by norm_num) hdvd
      unfold Nat.ModEq at hmod
      interval_cases hc : Nat.card (Sylow 3 N) <;> simp_all
    let K : Subgroup N := (MulAction.toPermHom N (Sylow 3 N)).ker
    have hK : ∀ g : N, g ∈ K ↔ ∀ P : Sylow 3 N, g • P = P := by
      intro g
      simp only [K, MonoidHom.mem_ker, Equiv.Perm.ext_iff, MulAction.toPermHom_apply,
        MulAction.toPerm_apply, Equiv.Perm.coe_one, id_eq]
    refine ⟨K, ?_, ?_, ?_⟩
    · rw [Subgroup.characteristic_iff_comap_eq]
      intro φ
      ext g
      simp only [Subgroup.mem_comap, MulEquiv.coe_toMonoidHom, hK]
      constructor
      · intro H P
        have := H (φ • P)
        rw [← sylow_aut_smul_conj] at this
        exact smul_left_cancel φ this
      · intro H P
        have := congrArg (φ • ·) (H (φ⁻¹ • P))
        simp only [sylow_aut_smul_conj, smul_inv_smul] at this
        exact this
    · intro hK0
      have hinj : Function.Injective (MulAction.toPermHom N (Sylow 3 N)) :=
        (MonoidHom.ker_eq_bot_iff _).mp hK0
      have := Nat.card_le_card_of_injective _ hinj
      rw [Nat.card_perm, hcard, h] at this
      norm_num [Nat.factorial] at this
    · intro hKt
      apply hs
      constructor
      intro P Q
      obtain ⟨g, rfl⟩ := MulAction.exists_smul_eq N P Q
      exact ((hK g).mp (hKt ▸ Subgroup.mem_top g) P).symm

/-- In a preprimitive action of degree `36`, a transitive normal subgroup is not regular. -/
theorem stabilizer_ne_bot_of_natCard_eq_36 {G X : Type*} [Group G] [MulAction G X]
    [IsPreprimitive G X] (hX : Nat.card X = 36) (N : Subgroup G) [N.Normal]
    [MulAction.IsPretransitive N X] (x : X) : MulAction.stabilizer N x ≠ ⊥ := by
  intro hstab
  have hN : Nat.card N = 36 := by
    rw [← hX, ← Subgroup.index_bot, ← hstab, MulAction.index_stabilizer_of_transitive]
  obtain ⟨C, hCchar, hCbot, hCtop⟩ := exists_characteristic_of_natCard_eq_36 hN
  have : Finite N := Nat.finite_of_card_ne_zero (by omega)
  let D : Subgroup G := C.map N.subtype
  -- `D` moves `x`
  have hfix : fixedPoints D X ≠ Set.univ := by
    obtain ⟨⟨c, hc⟩, hc1⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp hCbot
    intro hD
    have hx : (⟨(c : G), Subgroup.mem_map_of_mem _ hc⟩ : D) • x = x :=
      (hD ▸ Set.mem_univ x : x ∈ fixedPoints D X) _
    have hcx : c ∈ MulAction.stabilizer N x := hx
    rw [hstab, Subgroup.mem_bot] at hcx
    exact hc1 (Subtype.ext hcx)
  have hDt : IsPretransitive D X := IsQuasiPreprimitive.isPretransitive_of_normal hfix
  -- hence `C` surjects onto `X`
  have hsurj : Function.Surjective fun c : C => ((c : N) : G) • x := by
    intro y
    obtain ⟨⟨d, hd⟩, hdy⟩ := MulAction.exists_smul_eq D x y
    obtain ⟨c, hc, rfl⟩ := Subgroup.mem_map.mp hd
    exact ⟨⟨c, hc⟩, hdy⟩
  have hle := Nat.card_le_card_of_surjective _ hsurj
  have hlt : Nat.card C < Nat.card N := by
    refine lt_of_le_of_ne (Subgroup.card_le_card_group C) ?_
    exact fun h => hCtop ((Subgroup.card_eq_iff_eq_top C).mp h)
  omega

end CDCompact
