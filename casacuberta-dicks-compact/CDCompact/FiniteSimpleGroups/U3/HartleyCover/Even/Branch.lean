/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Even.Stab
import CDCompact.FiniteSimpleGroups.PSL2.KleinFour
import CDCompact.Shared.GroupTheory.Sylow
import CDCompact.Shared.GroupTheory.Subgroup.Basic

/-!
# The branches of (E) inside `G = PSUJ K 2 k`

* `listed_of_le_normalizer_two`: a subgroup normalizing a nontrivial 2-subgroup is in `M1` (G0.4).
* `three_dvd_of_klein` (branch `Sz`): let `H` normalize `N`, let `a ≠ b` be commuting involutions of
  `N ∩ conjugateBy g Qb`, and `h ∈ H` move the point `P = conjugateBy g M1E`. Move `P`, `hP` to `⟨e₀⟩, ⟨e₂⟩`.
  The Klein fours `E₁ = {1,a,b,ab}` and `E₂ = h E₁ h⁻¹` become an upper and a lower Klein four in
  `M2LE ≅ PSL₂(q)`, they do not commute elementwise (else `E₂` would fix `⟨e₀⟩`), and Dickson gives
  `3 ∣ |⟨E₁, E₂⟩|`, which divides `|N|`.
* `listed_of_L2` (branch `L₂`): if moreover `N ≤ S ⊔ hSh⁻¹` for an elementary abelian 2-subgroup
  `S ≤ N ∩ conjugateBy g Qb`, then (after the move) `N ≤ M2LE`, and every element of `H` fixes `⟨e₁⟩`
  (`mem_M2E_of_conj_t`), so `H ≤ conjugateBy x⁻¹ M2E`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mono conjugateBy_one conj_mem_conjugateBy isPGroup_conjugateBy le_conjugateBy_iff mem_conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.HartleyCover.Even

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

include hF hk in
/-- **M1 branch.** A subgroup normalizing a nontrivial 2-subgroup is listed (in `M1`). -/
theorem listed_of_le_normalizer_two {H T : Subgroup (PSUJ K 2 k)} (hT : IsPGroup 2 T) (hne : T ≠ ⊥)
    (hH : H ≤ Subgroup.normalizer (T : Set (PSUJ K 2 k))) : Listed hF hk H := by
  obtain ⟨g, hg⟩ := exists_le_conjS_Qb hF hk hT
  exact Or.inl ⟨g, hH.trans (normalizer_le_conjS_M1E hF hk hT hne
    (hg.trans (conjugateBy_mono (g := g) Qb_le_M1E)))⟩

include hF hk in
/-- Lemma for the move: after `x`, 2-subgroups of `P` lie in `Qb` and 2-subgroups of `hP` lie in
`w Qb w`, and their involutions lie in `M2LE`. -/
theorem moved_le_M2LE {x g : PSUJ K 2 k} (hx : conjugateBy x (conjugateBy g (M1E K k)) = M1E K k)
    {T : Subgroup (PSUJ K 2 k)} (hT : IsPGroup 2 T) (hTP : T ≤ conjugateBy g (M1E K k))
    (h2 : ∀ s ∈ T, s ^ 2 = 1) : conjugateBy x T ≤ Qb K k ∧ conjugateBy x T ≤ M2LE K k := by
  have hle : conjugateBy x T ≤ Qb K k :=
    le_Qb_of_le_M1E hF hk (isPGroup_conjugateBy hT x) (hx ▸ conjugateBy_mono (g := x) hTP)
  refine ⟨hle, fun s hs => mem_M2LE_of_invol_Qb hF hk (hle hs) ?_⟩
  rw [mem_conjugateBy] at hs
  have := h2 _ hs
  rw [show s = x * (x⁻¹ * s * x) * x⁻¹ by group, conj_pow, this]; group

include hF hk in
theorem moved_le_M2LE' {x : PSUJ K 2 k} {P : Subgroup (PSUJ K 2 k)}
    (hx : conjugateBy x P = conjugateBy (wb K k) (M1E K k))
    {T : Subgroup (PSUJ K 2 k)} (hT : IsPGroup 2 T) (hTP : T ≤ P)
    (h2 : ∀ s ∈ T, s ^ 2 = 1) :
    (∀ s ∈ conjugateBy x T, wb K k * s * wb K k ∈ Qb K k) ∧ conjugateBy x T ≤ M2LE K k := by
  have h1 : conjugateBy (wb K k) (conjugateBy x T) ≤ M1E K k := by
    have := le_conjugateBy_iff.mp (hx ▸ conjugateBy_mono (g := x) hTP)
    rwa [wb_inv] at this
  have hle := le_Qb_of_le_M1E hF hk (isPGroup_conjugateBy (isPGroup_conjugateBy hT x) _) h1
  have hq : ∀ s ∈ conjugateBy x T, wb K k * s * wb K k ∈ Qb K k := by
    intro s hs
    have := hle (conj_mem_conjugateBy (g := (wb K k)) hs)
    rwa [wb_inv] at this
  refine ⟨hq, fun s hs => mem_M2LE_of_invol_wQb hF hk (hq s hs) ?_⟩
  rw [mem_conjugateBy] at hs
  have := h2 _ hs
  rw [show s = x * (x⁻¹ * s * x) * x⁻¹ by group, conj_pow, this]; group

/-! ### Transport into `PSL₂(q)` -/

/-- A subgroup of `M2LE`, transported along `e : M2LE ≃* PSL₂(q)`. -/
def tr (e : M2LE K k ≃* PSL(2, GaloisField 2 k)) (T : Subgroup (PSUJ K 2 k)) :
    Subgroup PSL(2, GaloisField 2 k) :=
  (T.subgroupOf (M2LE K k)).map e.toMonoidHom

theorem card_tr (e : M2LE K k ≃* PSL(2, GaloisField 2 k)) {T : Subgroup (PSUJ K 2 k)}
    (hT : T ≤ M2LE K k) : Nat.card (tr e T) = Nat.card T := by
  rw [tr, Subgroup.card_map_of_injective e.injective]
  exact Nat.card_congr (Subgroup.subgroupOfEquivOfLe hT).toEquiv

theorem tr_mono (e : M2LE K k ≃* PSL(2, GaloisField 2 k)) {T T' : Subgroup (PSUJ K 2 k)}
    (h : T ≤ T') : tr e T ≤ tr e T' :=
  Subgroup.map_mono (Subgroup.subgroupOf_mono _ h)

theorem mem_tr (e : M2LE K k ≃* PSL(2, GaloisField 2 k)) {T : Subgroup (PSUJ K 2 k)} {s : PSUJ K 2 k}
    (hs : s ∈ T) (hsM : s ∈ M2LE K k) : e ⟨s, hsM⟩ ∈ tr e T :=
  ⟨⟨s, hsM⟩, hs, rfl⟩

theorem isPGroup_tr (e : M2LE K k ≃* PSL(2, GaloisField 2 k)) {T : Subgroup (PSUJ K 2 k)}
    (hT : IsPGroup 2 T) (hTM : T ≤ M2LE K k) : IsPGroup 2 (tr e T) :=
  (hT.of_equiv (Subgroup.subgroupOfEquivOfLe hTM).symm).map _

/-! ### Branch `Sz` -/

include hF hk in
/-- **Branch `Sz`** (Dickson in `M2LE ≅ PSL₂(q)`): `3 ∣ |N|`. -/
theorem three_dvd_of_klein {H N : Subgroup (PSUJ K 2 k)}
    (hnorm : ∀ y ∈ H, ∀ n ∈ N, y * n * y⁻¹ ∈ N) {g h a b : PSUJ K 2 k}
    (hh : h ∈ H) (hhP : h ∉ conjugateBy g (M1E K k))
    (haQ : a ∈ conjugateBy g (Qb K k)) (hbQ : b ∈ conjugateBy g (Qb K k)) (haN : a ∈ N) (hbN : b ∈ N)
    (ha : a * a = 1) (hb : b * b = 1) (hab : a * b = b * a) (ha1 : a ≠ 1) (hb1 : b ≠ 1)
    (hne : a ≠ b) : 3 ∣ Nat.card N := by
  set E₁ := Subgroup.klein a b ha hb hab
  have hE₁ : Nat.card E₁ = 4 := Subgroup.card_klein ha1 hb1 hne
  have hE₁p : IsPGroup 2 E₁ := IsPGroup.of_card (n := 2) (by rw [hE₁]; norm_num)
  have hE₁sq : ∀ s ∈ E₁, s ^ 2 = 1 := fun s hs => by rw [sq]; exact Subgroup.mul_self_of_mem_klein hs
  have hE₁Q : E₁ ≤ conjugateBy g (Qb K k) := fun s hs => by
    rcases Subgroup.mem_klein.mp hs with rfl | rfl | rfl | rfl
    · exact one_mem _
    · exact haQ
    · exact hbQ
    · exact mul_mem haQ hbQ
  have hE₁N : E₁ ≤ N := fun s hs => by
    rcases Subgroup.mem_klein.mp hs with rfl | rfl | rfl | rfl
    · exact one_mem _
    · exact haN
    · exact hbN
    · exact mul_mem haN hbN
  have hE₁P : E₁ ≤ conjugateBy g (M1E K k) := hE₁Q.trans (conjugateBy_mono (g := g) Qb_le_M1E)
  set E₂ := conjugateBy h E₁
  have hE₂p : IsPGroup 2 E₂ := isPGroup_conjugateBy hE₁p h
  have hE₂sq : ∀ s ∈ E₂, s ^ 2 = 1 := fun s hs => by
    rw [mem_conjugateBy] at hs
    rw [show s = h * (h⁻¹ * s * h) * h⁻¹ by group, conj_pow, hE₁sq _ hs]; group
  have hE₂N : E₂ ≤ N := fun s hs => by
    rw [mem_conjugateBy] at hs
    have := hnorm h hh _ (hE₁N hs)
    simpa [mul_assoc] using this
  obtain ⟨x, hx1, hx2⟩ := exists_move' hF hhP
  obtain ⟨hQ₁, hM₁⟩ := moved_le_M2LE hF hk hx1 hE₁p hE₁P hE₁sq
  obtain ⟨-, hM₂⟩ := moved_le_M2LE' hF hk hx2 hE₂p (conjugateBy_mono (g := h) hE₁P) hE₂sq
  set E₁' := conjugateBy x E₁
  set E₂' := conjugateBy x E₂
  -- `E₁'` and `E₂'` do not commute elementwise
  have hnc : ∃ a' ∈ E₁', ∃ b' ∈ E₂', a' * b' ≠ b' * a' := by
    by_contra hc
    push Not at hc
    set a₀ := x * a * x⁻¹ with ha₀def
    have ha₀ : a₀ ∈ E₁' := conj_mem_conjugateBy (g := x) (Subgroup.left_mem_klein)
    have ha₀2 : orderOf a₀ = 2 := by
      refine orderOf_eq_two_of_mul_self_eq_one ?_ ?_
      · rw [ha₀def, show x * a * x⁻¹ * (x * a * x⁻¹) = x * (a * a) * x⁻¹ by group, ha]; group
      · intro h0
        apply ha1
        have : a = x⁻¹ * a₀ * x := by rw [ha₀def]; group
        rw [this, h0]; group
    have hz : Subgroup.zpowers a₀ ≤ M1E K k :=
      (Subgroup.zpowers_le.mpr ha₀).trans (hQ₁.trans Qb_le_M1E)
    have hnz : E₂' ≤ M1E K k := by
      intro y hy
      have hn := normalizer_le_conjS_M1E hF hk (IsPGroup.zpowers_of_orderOf_eq ha₀2)
        (Subgroup.zpowers_ne_bot_of_prime_orderOf (by rw [ha₀2]; exact Nat.prime_two))
        (g := 1) (by rwa [conjugateBy_one])
      rw [conjugateBy_one] at hn
      exact hn (Subgroup.mem_normalizer_zpowers_of_commute (hc a₀ ha₀ y hy).symm)
    have hE₂'w : E₂' ≤ conjugateBy (wb K k) (M1E K k) := hx2 ▸ conjugateBy_mono (g := x) (conjugateBy_mono (g := h) hE₁P)
    have hE₂'ne : E₂' ≠ ⊥ := by
      intro hbot
      have : x * (h * a * h⁻¹) * x⁻¹ ∈ E₂' := conj_mem_conjugateBy (g := x) (conj_mem_conjugateBy (g := h) Subgroup.left_mem_klein)
      rw [hbot, Subgroup.mem_bot] at this
      apply ha1
      have e : a = h⁻¹ * (x⁻¹ * (x * (h * a * h⁻¹) * x⁻¹) * x) * h := by group
      rw [e, this]; group
    have hm := mem_M1E_of_two hF hk (isPGroup_conjugateBy hE₂p x) hE₂'ne (g := 1)
      (by rwa [conjugateBy_one]) hE₂'w
    rw [inv_one, one_mul] at hm
    exact wb_not_mem_M1E hF hk hm
  obtain ⟨a', ha', b', hb', hab'⟩ := hnc
  -- transport `L = E₁' ⊔ E₂'` into `PSL₂(q)`
  obtain ⟨e⟩ := M2LE_iso hF hk
  have hLM : E₁' ⊔ E₂' ≤ M2LE K k := sup_le hM₁ hM₂
  have h3 := three_dvd_card_of_two_subgroups (f := k) (by omega)
    (tr_mono e (le_sup_left : E₁' ≤ E₁' ⊔ E₂')) (tr_mono e (le_sup_right : E₂' ≤ E₁' ⊔ E₂'))
    (isPGroup_tr e (isPGroup_conjugateBy hE₁p x) hM₁) (isPGroup_tr e (isPGroup_conjugateBy hE₂p x) hM₂)
    (by rw [card_tr e hM₁, card_conjugateBy, hE₁]) (mem_tr e ha' (hM₁ ha')) (mem_tr e hb' (hM₂ hb'))
    (by
      intro h'
      apply hab'
      have := congrArg (fun z => ((e.symm z : M2LE K k) : PSUJ K 2 k)) h'
      simpa using this)
  rw [card_tr e hLM] at h3
  have hLN : E₁' ⊔ E₂' ≤ conjugateBy x N := sup_le (conjugateBy_mono (g := x) hE₁N) (conjugateBy_mono (g := x) hE₂N)
  exact (card_conjugateBy x N) ▸ h3.trans (Subgroup.card_dvd_of_le hLN)

/-! ### Branch `L₂` -/

include hF hk in
/-- **Branch `L₂`**: if `N ≤ S ⊔ h S h⁻¹` for an elementary abelian 2-subgroup `S ≤ conjugateBy g Qb`
containing an involution `t`, then `H` fixes a nondegenerate line (`M2`). -/
theorem listed_of_L2 {H N S : Subgroup (PSUJ K 2 k)}
    (hnorm : ∀ y ∈ H, ∀ n ∈ N, y * n * y⁻¹ ∈ N) {g h t : PSUJ K 2 k}
    (hh : h ∈ H) (hhP : h ∉ conjugateBy g (M1E K k)) (hS : IsPGroup 2 S) (hSQ : S ≤ conjugateBy g (Qb K k))
    (hSsq : ∀ s ∈ S, s ^ 2 = 1) (htS : t ∈ S) (ht1 : t ≠ 1) (hSN : S ≤ N)
    (hNS : N ≤ S ⊔ conjugateBy h S) : Listed hF hk H := by
  have hSP : S ≤ conjugateBy g (M1E K k) := hSQ.trans (conjugateBy_mono (g := g) Qb_le_M1E)
  have hS₂sq : ∀ s ∈ conjugateBy h S, s ^ 2 = 1 := fun s hs => by
    rw [mem_conjugateBy] at hs
    rw [show s = h * (h⁻¹ * s * h) * h⁻¹ by group, conj_pow, hSsq _ hs]; group
  obtain ⟨x, hx1, hx2⟩ := exists_move' hF hhP
  obtain ⟨hQ₁, hM₁⟩ := moved_le_M2LE hF hk hx1 hS hSP hSsq
  obtain ⟨hQ₂, hM₂⟩ := moved_le_M2LE' hF hk hx2 (isPGroup_conjugateBy hS h) (conjugateBy_mono (g := h) hSP) hS₂sq
  have hNM : conjugateBy x N ≤ M2LE K k := by
    refine (conjugateBy_mono (g := x) hNS).trans ?_
    rw [conjugateBy, Subgroup.map_sup]
    exact sup_le hM₁ hM₂
  have ht2 : t ^ 2 = 1 := hSsq t htS
  refine Or.inr (Or.inl ⟨x⁻¹, fun y hy => ?_⟩)
  rw [mem_conjugateBy, inv_inv]
  have hyN : ∀ n ∈ N, (x * y * x⁻¹)⁻¹ * (x * n * x⁻¹) * (x * y * x⁻¹) ∈ M2LE K k := by
    intro n hn
    have h1 : y⁻¹ * n * y ∈ N := by simpa using hnorm y⁻¹ (H.inv_mem hy) n hn
    have := hNM (conj_mem_conjugateBy (g := x) h1)
    convert this using 1
    group
  refine mem_M2E_of_conj_t hF hk (s₁ := x * t * x⁻¹) (s₂ := x * (h * t * h⁻¹) * x⁻¹)
    (hQ₁ (conj_mem_conjugateBy (g := x) htS)) (by rw [conj_pow, ht2]; group) ?_
    (hQ₂ _ (conj_mem_conjugateBy (g := x) (conj_mem_conjugateBy (g := h) htS))) (by rw [conj_pow, conj_pow, ht2]; group) ?_
    (hyN _ (hSN htS)) (hyN _ (hnorm h hh _ (hSN htS)))
  · intro h0
    apply ht1
    have e : t = x⁻¹ * (x * t * x⁻¹) * x := by group
    rw [e, h0]; group
  · intro h0
    apply ht1
    have e : t = h⁻¹ * (x⁻¹ * (x * (h * t * h⁻¹) * x⁻¹) * x) * h := by group
    rw [e, h0]; group

end CDCompact.HartleyCover.Even
