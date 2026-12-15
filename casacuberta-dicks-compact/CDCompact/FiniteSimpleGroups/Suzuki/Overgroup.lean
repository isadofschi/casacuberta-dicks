/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Subgroups

/-!
# `Sz(q)`: subgroups `≅ Sz(q₁)` are conjugate to subfield subgroups

`G = G n = Sz(2^(2n+1))`, `n ≥ 1`. The two `SzSubgroupData` clauses that need the conjugacy of
`Sz(q₁)`-subgroups:

* **`overgroup`**: a proper subgroup `M` containing some `H ≅ Sz(2^(2j+1))` is conjugate to a
  subfield subgroup `G0 n i`, `1 ≤ i < n`, `2i+1 ∣ 2n+1`;
* **`G0_R_over`**: a subgroup containing `R₀ = Z(S₀)T₀` lies in `B` or contains `B₀`.

Route (no field-subspace argument). By the vendored `le_normalizer_or_isSz` (Klein four groups in
`Z(S₀)`) such an `M` lies in some `N(Q)` (solvable, resp. `= B` by TI) or is an `IsSz` group, hence
the range of an injective `ψ : G i →* G n`. Conjugating, `ψ(S_i) ≤ S` and `ψ(T_i) ≤ T`
(`exists_conj_normal`: Sylow conjugacy, then `exists_le_cj_T` — odd subgroups of `B` lie in an
`S`-conjugate of `T`, by the partition of `Sz(q)`). Then `ψ(w_i) ∈ N(T) ∖ T`, so `ψ(w_i) = h(λ) w`,
and conjugating by `h(μ)`, `μ² = λ⁻¹`, gives `ψ(w_i) = w` (`exists_mul_w`, `conj_h_w`). Now
(`range_eq_range_incl`):
* `ψ(T_i) = T₀` (subgroups of the cyclic `T` of equal order);
* `ψ(u_i(0,1)) = u(0,1)`: apply `ψ` to the Bruhat relation `w u(0,1) w = u(1,1) w u(1,0)` of
  `Sz(q₁)` and compare with `w u(0,c) w = u(c^{1-θ}, c⁻¹) h(c^θ) w u(c^{1-θ}, 0)` in `Sz(q)`
  (uniqueness of `β w s`, `β ∈ B`, `s ∈ S`: `eq_of_mul_w_mul`) — so `h(c^θ) ∈ S`, `c = 1`;
* hence `ψ(G i) ∩ G0` contains `T₀`, `Z₀` and `w`, so it is `G0` (`eq_top_of_Z_le` for `Sz(q₁)`:
  a subgroup containing `Z` and `w` is everything), and `ψ(G i) = G0` by orders.

For `G0_R_over` the normalization is done by precomposition (inner automorphisms of `G i`), which
keeps `M` fixed: `M = h(μ)⁻¹ G0 n i h(μ)` with `u(0,1) ∈ M` forcing `μ ∈ 𝔽_{q₁}`, so `M = G0 n i`
and `Z₀ ≤ M` gives `𝔽_{q₀} ⊆ 𝔽_{q₁}`, whence `B₀ ≤ M`.
-/

open Subgroup (conjugateBy conjugateBy_inv_conjugateBy conjugateBy_mul isSolvable_conjugateBy mem_conjugateBy)
open Subgroup (isSolvable_of_le)
open TauCeti TauCeti.Suzuki
open CDCompact.Suzuki.Points (nz tor mem_nz le_nz tor_comm cj_tor)

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.Suzuki

variable {n : ℕ}

/-! ### Klein four subgroups of `Z` -/

/-- `|Z| = q`. -/
theorem card_Z (hn : 1 ≤ n) : Nat.card (Z n) = 2 ^ (2 * n + 1) := by
  have e : Nat.card (Fq n) = Nat.card (Z n) := by
    refine Nat.card_eq_of_bijective (fun b => ⟨u n 0 b, u_zero_mem_Z hn b⟩) ⟨?_, ?_⟩
    · intro b d hbd
      exact (u_inj.mp (congrArg Subtype.val hbd)).2
    · rintro ⟨x, hx⟩
      obtain ⟨b, rfl⟩ := (mem_Z hn).mp hx
      exact ⟨b, rfl⟩
  rw [← e, card_Fq]

/-- Images of elementary abelian subgroups are elementary abelian. -/
theorem isElemAbelian_map {X Y : Type*} [Group X] [Group Y] (f : X →* Y) {E : Subgroup X}
    (hE : CFSG.Open.IsElemAbelian 2 E) : CFSG.Open.IsElemAbelian 2 (E.map f) := by
  obtain ⟨hc, hp⟩ := hE
  refine ⟨⟨⟨fun a b => ?_⟩⟩, ?_⟩
  · obtain ⟨_, x, hx, rfl⟩ := a
    obtain ⟨_, y, hy, rfl⟩ := b
    apply Subtype.ext
    change f x * f y = f y * f x
    rw [← map_mul, ← map_mul]
    exact congrArg (fun z : E => f z) (hc.is_comm.comm ⟨x, hx⟩ ⟨y, hy⟩)
  · rintro _ ⟨x, hx, rfl⟩
    rw [← map_pow, hp x hx, map_one]

/-- `Z` contains a Klein four group. -/
theorem exists_klein (hn : 1 ≤ n) : ∃ E : Subgroup (G n), E ≤ Z n ∧
    CFSG.Open.IsElemAbelian 2 E ∧ Nat.card E = 4 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨K, hK⟩ := Sylow.exists_subgroup_card_pow_prime 2 (n := 2) (G := Z n)
    (by rw [card_Z hn]; exact pow_dvd_pow 2 (by omega))
  have hle : K.map (Z n).subtype ≤ Z n := by
    rintro _ ⟨x, -, rfl⟩
    exact x.2
  refine ⟨K.map (Z n).subtype, hle, ⟨⟨⟨fun a b => ?_⟩⟩, ?_⟩, ?_⟩
  · apply Subtype.ext
    exact (Subgroup.mem_centralizer_iff.mp (hle a.2).2 b (hle b.2).1).symm
  · intro x hx
    obtain ⟨b, rfl⟩ := (mem_Z hn).mp (hle hx)
    rw [sq, u_sq, zero_mul, u_zero_zero]
  · rw [Subgroup.card_map_of_injective (Subgroup.subtype_injective _), hK]
    norm_num

/-- `2^N` does not divide `|Sz(2^k)|` for a proper divisor `k` of the odd number `N`. -/
theorem two_pow_not_dvd_card_sz {N k : ℕ} (hk1 : 1 ≤ k) (hk : k ∣ N) (hkN : k < N) (hN : Odd N)
    (hdvd : 2 ^ N ∣ ((2 ^ k) ^ 2 + 1) * (2 ^ k) ^ 2 * (2 ^ k - 1)) : False := by
  have h2k : 2 ^ k = 2 * 2 ^ (k - 1) := by
    rw [← pow_succ']
    congr 1
    omega
  have ho1 : Odd ((2 ^ k) ^ 2 + 1) := by
    rw [h2k]
    exact ⟨2 * (2 ^ (k - 1)) ^ 2, by ring⟩
  have ho2 : Odd (2 ^ k - 1) := by
    have : 1 ≤ 2 ^ (k - 1) := Nat.one_le_two_pow
    rw [h2k]
    exact ⟨2 ^ (k - 1) - 1, by omega⟩
  have hc : Nat.Coprime (2 ^ N) (((2 ^ k) ^ 2 + 1) * (2 ^ k - 1)) :=
    Nat.Coprime.pow_left _ (Nat.coprime_two_left.mpr (ho1.mul ho2))
  have h' : 2 ^ N ∣ 2 ^ (k * 2) := by
    rw [pow_mul]
    refine hc.dvd_of_dvd_mul_right ?_
    calc 2 ^ N ∣ ((2 ^ k) ^ 2 + 1) * (2 ^ k) ^ 2 * (2 ^ k - 1) := hdvd
      _ = (2 ^ k) ^ 2 * (((2 ^ k) ^ 2 + 1) * (2 ^ k - 1)) := by ring
  have hle := (Nat.pow_dvd_pow_iff_le_right (by norm_num : 1 < 2)).mp h'
  obtain ⟨t, rfl⟩ := hk
  have ht3 : 3 ≤ t := by
    rcases Nat.lt_or_ge t 3 with ht | ht
    · interval_cases t
      · omega
      · omega
      · exact absurd hN (by rw [Nat.not_odd_iff_even]; exact ⟨k, by ring⟩)
    · exact ht
  have := Nat.mul_le_mul_left k ht3
  omega

/-- **A subgroup of `Sz(q)` containing `Z` and `w` is all of `Sz(q)`** ([Sz, Thm 9]: it contains a
Klein four group; it lies in no `N(Q)`, since `u(0,1) ∈ S ⊓ N(Q)` forces `Q = S` (TI) and
`w ∉ B`; and it is no proper subfield `Sz(2^k)`, since `q` divides its order). -/
theorem eq_top_of_Z_le (hn : 1 ≤ n) {X : Subgroup (G n)} (hZ : Z n ≤ X) (hw : w n ∈ X) :
    X = ⊤ := by
  by_contra htop
  obtain ⟨E, hEZ, hE, hE4⟩ := exists_klein hn
  rcases CFSG.LieType.SuzukiSubgroups.le_normalizer_or_isSz (isSz hn) htop (hEZ.trans hZ) hE hE4
    with ⟨Q, hQ⟩ | ⟨k, hk, hkn, hSz⟩
  · have hQS : Q = sylowS hn := by
      by_contra hne
      have hmem : u n 0 1 ∈ ((sylowS hn : Sylow 2 (G n)) : Subgroup (G n)) ⊓ nz Q :=
        ⟨u_mem_S 0 1, hQ (hZ (u_zero_mem_Z hn 1))⟩
      rw [Points.inf_nz_eq_bot (torusData hn) hne, Subgroup.mem_bot] at hmem
      exact u_zero_one_ne_one hmem
    apply w_not_mem_B (n := n)
    rw [B_eq_nz hn, ← hQS]
    exact hQ hw
  · have hdvd : Nat.card (Z n) ∣ Nat.card X := Subgroup.card_dvd_of_le hZ
    rw [card_Z hn, CFSG.Quasithin.card_of_isSz hSz] at hdvd
    have hk3 := (Ovoid.odd_three_le hSz).2
    exact two_pow_not_dvd_card_sz (by omega) hk hkn (odd_two_mul_add_one n) hdvd

/-! ### Bruhat cells -/

/-- The rank-one Bruhat relation `w u(0,b) w = u(b^{1-θ}, b⁻¹) h(b^θ) w u(b^{1-θ}, 0)` in `G n`. -/
theorem w_u_zero_w (b : Fq n) (hb : b ≠ 0) :
    w n * u n 0 b * w n = u n (b / b ^ 2 ^ (n + 1)) b⁻¹ *
      h n (Units.mk0 (b ^ 2 ^ (n + 1)) (pow_ne_zero _ hb)) * w n * u n (b / b ^ 2 ^ (n + 1)) 0 :=
  Subtype.ext (weyl_mul_unipotent_zero_mul_weyl n b hb)

/-- `w u(0,1) w = u(1,1) w u(1,0)`. -/
theorem w_u_zero_one_w : w n * u n 0 1 * w n = u n 1 1 * w n * u n 1 0 := by
  have e := w_u_zero_w (n := n) 1 one_ne_zero
  have hm : Units.mk0 ((1 : Fq n) ^ 2 ^ (n + 1)) (pow_ne_zero _ one_ne_zero) = 1 :=
    Units.ext (by simp)
  rw [hm, h_one, mul_one] at e
  simp only [one_pow, div_one, inv_one] at e
  exact e

/-- **Uniqueness in the big cell**: `β w s = β' w s'` with `β, β' ∈ B`, `s, s' ∈ S` forces
`β = β'` (`β'⁻¹β ∈ B ⊓ S^w = 1`, TI). -/
theorem eq_of_mul_w_mul (hn : 1 ≤ n) {β β' s s' : G n} (hβ : β ∈ B n) (hβ' : β' ∈ B n)
    (hs : s ∈ S n) (hs' : s' ∈ S n) (he : β * w n * s = β' * w n * s') : β = β' := by
  have key : β'⁻¹ * β = w n * (s' * s⁻¹) * (w n)⁻¹ :=
    calc β'⁻¹ * β = β'⁻¹ * (β * w n * s) * s⁻¹ * (w n)⁻¹ := by group
      _ = β'⁻¹ * (β' * w n * s') * s⁻¹ * (w n)⁻¹ := by rw [he]
      _ = w n * (s' * s⁻¹) * (w n)⁻¹ := by group
  have h1 : β'⁻¹ * β ∈ ((sylowS' hn : Sylow 2 (G n)) : Subgroup (G n)) := by
    rw [sylowS', ← Points.cj_sylow, key]
    exact ⟨s' * s⁻¹, (S n).mul_mem hs' ((S n).inv_mem hs), rfl⟩
  have h2 : β'⁻¹ * β ∈ nz (sylowS hn) := by
    rw [← B_eq_nz hn]
    exact (B n).mul_mem ((B n).inv_mem hβ') hβ
  have h3 : β'⁻¹ * β ∈ ((sylowS' hn : Sylow 2 (G n)) : Subgroup (G n)) ⊓ nz (sylowS hn) :=
    ⟨h1, h2⟩
  rw [Points.inf_nz_eq_bot (torusData hn) (sylowS'_ne hn).symm, Subgroup.mem_bot] at h3
  exact (inv_mul_eq_one.mp h3).symm

/-! ### Odd subgroups of `B` -/

/-- **An odd-order subgroup `1 ≠ W ≤ B` lies in `sTs⁻¹` for some `s ∈ S`** (by the partition:
`W` lies in a two-point stabilizer `tor P P'` or an anisotropic torus; it fixes `S`). -/
theorem exists_le_cj_T (hn : 1 ≤ n) {W : Subgroup (G n)} (hWB : W ≤ B n)
    (hW : Odd (Nat.card W)) (hne : W ≠ ⊥) : ∃ s ∈ S n, W ≤ conjugateBy s (T n) := by
  obtain ⟨⟨t, htW⟩, ht1⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp hne
  have ht1' : t ≠ 1 := fun e => ht1 (Subtype.ext e)
  have htS : t • sylowS hn = sylowS hn := by
    have : t ∈ nz (sylowS hn) := by rw [← B_eq_nz hn]; exact hWB htW
    exact mem_nz.mp this
  have key : ∀ P' : Sylow 2 (G n), P' ≠ sylowS hn → W ≤ tor (sylowS hn) P' →
      ∃ s ∈ S n, W ≤ conjugateBy s (T n) := by
    intro P' hP' hWP
    obtain ⟨⟨s, hs⟩, hs', -⟩ := (torusData hn).regular (sylowS hn) (sylowS' hn) P'
      (sylowS'_ne hn) hP'
    change s • sylowS' hn = P' at hs'
    refine ⟨s, hs, ?_⟩
    rw [T_eq_tor hn, cj_tor, mem_nz.mp (le_nz _ hs), hs']
    exact hWP
  rcases Ovoid.odd_subgroup_le (isSz hn) hW with hb | ⟨P, P', hPP', hWP⟩ | ⟨A, hA, hWA⟩
  · exact absurd hb hne
  · rcases Points.eq_or_eq_of_fix (torusData hn) hPP' (hWP htW) ht1' htS with e | e
    · rw [← e] at hWP hPP'
      exact key P' hPP'.symm hWP
    · rw [← e, tor_comm] at hWP
      rw [← e] at hPP'
      exact key P hPP' hWP
  · exact absurd htS (hA.fpf (isSz hn) (hWA htW) ht1' _)

/-! ### Embeddings `Sz(q₁) → Sz(q)` -/

theorem conj_comp_apply {X : Type*} [Group X] (g : G n) (ψ : X →* G n) (x : X) :
    (MulAut.conj g).toMonoidHom.comp ψ x = g * ψ x * g⁻¹ := rfl

theorem range_conj_comp {X : Type*} [Group X] (g : G n) (ψ : X →* G n) :
    ((MulAut.conj g).toMonoidHom.comp ψ).range = conjugateBy g ψ.range :=
  MonoidHom.range_comp _ _

/-- Precomposing with an automorphism does not change the range. -/
theorem range_comp_conj {X : Type*} [Group X] (c : X) (ψ : X →* G n) :
    (ψ.comp (MulAut.conj c).toMonoidHom).range = ψ.range := by
  rw [MonoidHom.range_comp, MonoidHom.range_eq_top.mpr (MulAut.conj c).surjective,
    ← MonoidHom.range_eq_map]

/-- An `IsSz` subgroup `M` of `Sz(q)` is the range of an injective `G a →* G n`. -/
theorem exists_embedding_of_isSz {M : Subgroup (G n)} {k : ℕ}
    (hSz : CFSG.Quasithin.IsSz k M) :
    ∃ a, 1 ≤ a ∧ k = 2 * a + 1 ∧ ∃ ψ : G a →* G n, Function.Injective ψ ∧ ψ.range = M := by
  obtain ⟨a, ha, rfl, ⟨e⟩⟩ := CFSG.LieType.SuzukiSubgroups.exists_mulEquiv_sz hSz
  let e' : G a ≃* M := (e.trans (mulEquivSz a).symm).symm
  refine ⟨a, ha, rfl, M.subtype.comp e'.toMonoidHom, M.subtype_injective.comp e'.injective, ?_⟩
  rw [MonoidHom.range_comp, MonoidHom.range_eq_top.mpr e'.surjective, ← MonoidHom.range_eq_map,
    Subgroup.range_subtype]

section Embedding

variable {i : ℕ} (hi : 1 ≤ i) (hn : 1 ≤ n) {ψ : G i →* G n} (hψ : Function.Injective ψ)
include hi hn hψ

theorem not_range_le_of_isSolvable {X : Subgroup (G n)} (hX : Group.IsSolvable X) :
    ¬ ψ.range ≤ X := by
  intro hle
  exact not_isSolvable hi (Group.isSolvable_of_isSolvable_injective
    (f := ψ.codRestrict X fun x => hle ⟨x, rfl⟩) fun x y e => hψ (congrArg Subtype.val e))

theorem comap_B_eq (hB : ∀ x ∈ B i, ψ x ∈ B n) : (B n).comap ψ = B i := by
  have hle : B i ≤ (B n).comap ψ := fun x hx => Subgroup.mem_comap.mpr (hB x hx)
  rcases (B_isCoatom hi).le_iff.mp hle with e | e
  · exfalso
    have hsol : Group.IsSolvable (B n) := B_solvable
    refine not_range_le_of_isSolvable hi hn hψ hsol ?_
    rintro _ ⟨x, rfl⟩
    have : x ∈ (B n).comap ψ := by rw [e]; exact Subgroup.mem_top x
    exact Subgroup.mem_comap.mp this
  · exact e

/-- If `ψ(S_i) ≤ S`, then `ψ(B_i) ≤ B` (`B_i = N(S_i)` and `N(P) ≤ N(S)` for `1 ≠ P ≤ S`). -/
theorem B_of_S (hS : ∀ x ∈ S i, ψ x ∈ S n) : ∀ x ∈ B i, ψ x ∈ B n := by
  intro x hx
  have hP : (S i).map ψ ≤ S n := by
    rintro _ ⟨y, hy, rfl⟩
    exact hS y hy
  have hne : (S i).map ψ ≠ ⊥ := by
    intro e
    have : ψ (u i 0 1) ∈ (S i).map ψ := ⟨_, u_mem_S 0 1, rfl⟩
    rw [e, Subgroup.mem_bot, ← map_one ψ] at this
    exact u_zero_one_ne_one (hψ this)
  have hx' : x ∈ Subgroup.normalizer ((S i : Subgroup (G i)) : Set (G i)) := by
    rw [← B_eq_normalizer hi]
    exact hx
  have hxN : ψ x ∈ Subgroup.normalizer (((S i).map ψ : Subgroup (G n)) : Set (G n)) :=
    Subgroup.le_normalizer_map ψ ⟨x, hx', rfl⟩
  rw [B_eq_normalizer hn]
  exact normalizer_le_normalizer hn (sylowS hn) hP hne hxN

theorem card_map_T : Nat.card ((T i).map ψ) = 2 ^ (2 * i + 1) - 1 := by
  rw [Subgroup.card_map_of_injective hψ, card_T]

theorem map_T_ne_bot : (T i).map ψ ≠ ⊥ := by
  intro e
  have h1 := card_map_T hi hn hψ
  rw [e, Subgroup.card_bot] at h1
  have := eight_le_q hi
  omega

/-- If `ψ(S_i) ≤ S` and `ψ(T_i) ≤ T`, then `ψ(w_i) = h(λ) w` (`ψ(w_i)` normalizes `ψ(T_i)`,
so lies in `N = T ∪ T w`; not in `T`, else `ψ(G i) ≤ B`). -/
theorem exists_mul_w (hS : ∀ x ∈ S i, ψ x ∈ S n) (hT : ∀ x ∈ T i, ψ x ∈ T n) :
    ∃ l : (Fq n)ˣ, ψ (w i) = h n l * w n := by
  have hTle : (T i).map ψ ≤ T n := by
    rintro _ ⟨y, hy, rfl⟩
    exact hT y hy
  have hwN : ψ (w i) ∈ N n := by
    have h1 : ψ (w i) ∈ Subgroup.normalizer (((T i).map ψ : Subgroup (G n)) : Set (G n)) :=
      Subgroup.le_normalizer_map ψ ⟨w i, w_mem_normalizer_T, rfl⟩
    have h2 := Points.normalizer_le_normalizer_tor (torusData hn) (three_le_q hn)
      (sylowS'_ne hn).symm (T₀ := (T i).map ψ) (by rw [← T_eq_tor hn]; exact hTle)
      (map_T_ne_bot hi hn hψ) h1
    rwa [← T_eq_tor hn] at h2
  rcases N_dihedral hn _ hwN with hw | hw
  · exfalso
    have hc := comap_B_eq hi hn hψ (B_of_S hi hn hψ hS)
    have : w i ∈ (B n).comap ψ := T_le_B hw
    rw [hc] at this
    exact w_not_mem_B this
  · obtain ⟨l, hl⟩ := mem_T.mp hw
    refine ⟨l, ?_⟩
    rw [hl, mul_assoc, w_mul_w, mul_one]

omit hi hn hψ in
theorem exists_sq_eq (l : (Fq n)ˣ) : ∃ m : (Fq n)ˣ, m * m * l = 1 := by
  obtain ⟨κ, hκ⟩ := exists_unit_pow_theta (n := n) l⁻¹
  have hk : κ ^ 2 ^ (n + 1) = l⁻¹ := Units.ext (by rw [Units.val_pow_eq_pow_val, hκ])
  refine ⟨κ ^ 2 ^ n, ?_⟩
  rw [← pow_add, show 2 ^ n + 2 ^ n = 2 ^ (n + 1) by rw [pow_succ]; ring, hk, inv_mul_cancel]

omit hi hn hψ in
theorem conj_h_w (m l : (Fq n)ˣ) (hml : m * m * l = 1) :
    h n m * (h n l * w n) * (h n m)⁻¹ = w n := by
  have hw : w n * (h n m)⁻¹ = h n m * w n :=
    calc w n * (h n m)⁻¹ = (w n * h n m⁻¹ * w n) * w n := by
          rw [h_inv, mul_assoc (w n * _) (w n) (w n), w_mul_w, mul_one]
      _ = h n m * w n := by rw [w_mul_h_mul_w, inv_inv]
  calc h n m * (h n l * w n) * (h n m)⁻¹ = h n m * h n l * (w n * (h n m)⁻¹) := by group
    _ = h n (m * l * m) * w n := by rw [hw, h_mul, h_mul]; group
    _ = w n := by rw [show m * l * m = m * m * l from mul_right_comm m l m, hml, h_one, one_mul]

/-- **Lemma C.** If `ψ(T_i) = T₀ = G₀ ⊓ T`, `ψ(u_i(0,1)) = u(0,1)` and `ψ(w_i) = w`, then
`ψ(G i) = G₀` (`ψ(G i) ∩ G₀ ⊇ T₀, Z₀, w`, and `eq_top_of_Z_le` in `Sz(q₁)`). -/
theorem range_eq_range_incl (φ : Fq i →+* Fq n) (hφ : ∀ a, φ (a ^ 2 ^ (i + 1)) = φ a ^ 2 ^ (n + 1))
    (hT0 : (T i).map ψ = (incl φ hφ).range ⊓ T n) (hu : ψ (u i 0 1) = u n 0 1)
    (hw : ψ (w i) = w n) : ψ.range = (incl φ hφ).range := by
  have hTY : T i ≤ ψ.range.comap (incl φ hφ) := by
    intro t ht
    have : incl φ hφ t ∈ (incl φ hφ).range ⊓ T n := ⟨⟨t, rfl⟩, incl_mem_T φ hφ hi ht⟩
    rw [← hT0] at this
    obtain ⟨y, -, hy⟩ := this
    exact ⟨y, hy⟩
  have huY : u i 0 1 ∈ ψ.range.comap (incl φ hφ) := by
    show incl φ hφ (u i 0 1) ∈ ψ.range
    rw [incl_u, map_zero, map_one]
    exact ⟨u i 0 1, hu⟩
  have hwY : w i ∈ ψ.range.comap (incl φ hφ) := by
    show incl φ hφ (w i) ∈ ψ.range
    rw [incl_w]
    exact ⟨w i, hw⟩
  have hY : ψ.range.comap (incl φ hφ) = ⊤ :=
    eq_top_of_Z_le hi (Z_le_of_mem hi hTY one_ne_zero huY) hwY
  have hle : (incl φ hφ).range ≤ ψ.range := by
    rintro _ ⟨y, rfl⟩
    have : y ∈ ψ.range.comap (incl φ hφ) := hY ▸ Subgroup.mem_top y
    exact this
  have h1 : Nat.card ψ.range = Nat.card (G i) := by
    rw [MonoidHom.range_eq_map, Subgroup.card_map_of_injective hψ, Subgroup.card_top]
  refine (Subgroup.eq_of_le_of_card_ge hle ?_).symm
  rw [h1, card_range_incl]

/-- **Lemma BC.** If `ψ(S_i) ≤ S`, `ψ(T_i) ≤ T`, `ψ(w_i) = w`, then `ψ(G i) = G0 n i`. -/
theorem range_eq_G0 (hd : (2 * i + 1) ∣ (2 * n + 1)) (hS : ∀ x ∈ S i, ψ x ∈ S n)
    (hT : ∀ x ∈ T i, ψ x ∈ T n) (hw : ψ (w i) = w n) : ψ.range = G0 n i := by
  have hTle : (T i).map ψ ≤ T n := by
    rintro _ ⟨y, hy, rfl⟩
    exact hT y hy
  -- `ψ(T_i) = T₀`: equal orders in the cyclic group `T`
  have hT0 : (T i).map ψ = G0 n i ⊓ T n := by
    have := T_cyclic hn
    have e := (IsCyclic.subgroup_eq_iff_card_eq (H := ((T i).map ψ).subgroupOf (T n))
      (K := (G0 n i ⊓ T n).subgroupOf (T n))).mpr (by
        rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hTle).toEquiv,
          Nat.card_congr (Subgroup.subgroupOfEquivOfLe inf_le_right).toEquiv,
          card_map_T hi hn hψ, card_G0_T' hn i hi hd])
    have e' := Subgroup.subgroupOf_inj.mp e
    rwa [inf_of_le_left hTle, inf_of_le_left inf_le_right] at e'
  -- `ψ(u_i(0,1)) = u(0,1)`
  have hu : ψ (u i 0 1) = u n 0 1 := by
    have hx := hS _ (u_mem_S 0 1)
    have hxx : ψ (u i 0 1) * ψ (u i 0 1) = 1 := by
      rw [← map_mul, u_zero_mul_u_zero, add_self, u_zero_zero, map_one]
    obtain ⟨c, hc⟩ := (mem_Z hn).mp (involution_mem_Z hn hx hxx)
    have hc0 : c ≠ 0 := by
      rintro rfl
      rw [u_zero_zero, ← map_one ψ] at hc
      exact u_zero_one_ne_one (hψ hc.symm)
    have e1 := congrArg ψ (w_u_zero_one_w (n := i))
    simp only [map_mul] at e1
    rw [hw, ← hc, w_u_zero_w c hc0] at e1
    have hβ := eq_of_mul_w_mul hn ((B n).mul_mem (u_mem_B _ _) (h_mem_B _))
      (S_le_B (hS _ (u_mem_S 1 1))) (u_mem_S _ _) (hS _ (u_mem_S 1 0)) e1
    have hhS : h n (Units.mk0 (c ^ 2 ^ (n + 1)) (pow_ne_zero _ hc0)) ∈ S n := by
      have : h n (Units.mk0 (c ^ 2 ^ (n + 1)) (pow_ne_zero _ hc0)) =
          (u n (c / c ^ 2 ^ (n + 1)) c⁻¹)⁻¹ * ψ (u i 1 1) := by
        rw [← hβ]; group
      rw [this]
      exact (S n).mul_mem ((S n).inv_mem (u_mem_S _ _)) (hS _ (u_mem_S 1 1))
    have h1 := congrArg Units.val (h_mem_S_iff.mp hhS)
    rw [Units.val_mk0, Units.val_one] at h1
    have hc1 : c = 1 := theta_bijective.injective
      (show c ^ 2 ^ (n + 1) = (1 : Fq n) ^ 2 ^ (n + 1) by rw [h1, one_pow])
    rw [← hc, hc1]
  rw [G0_eq hd] at hT0 ⊢
  exact range_eq_range_incl hi hn hψ _ _ hT0 hu hw

/-- **Lemma BC'.** If `ψ(S_i) ≤ S` and `ψ(T_i) ≤ T`, then `h(μ) ψ(G i) h(μ)⁻¹ = G0 n i` for
some `μ`. -/
theorem exists_cj_range_eq_G0 (hd : (2 * i + 1) ∣ (2 * n + 1)) (hS : ∀ x ∈ S i, ψ x ∈ S n)
    (hT : ∀ x ∈ T i, ψ x ∈ T n) : ∃ m : (Fq n)ˣ, conjugateBy (h n m) ψ.range = G0 n i := by
  obtain ⟨l, hl⟩ := exists_mul_w hi hn hψ hS hT
  obtain ⟨m, hm⟩ := exists_sq_eq l
  have hψ' : Function.Injective ((MulAut.conj (h n m)).toMonoidHom.comp ψ) :=
    (MulAut.conj (h n m)).injective.comp hψ
  have hS' : ∀ x ∈ S i, (MulAut.conj (h n m)).toMonoidHom.comp ψ x ∈ S n := fun x hx => by
    rw [conj_comp_apply]
    exact (Subgroup.mem_normalizer_iff.mp (T_le_normalizer_S (h_mem_T m)) _).mp (hS x hx)
  have hT' : ∀ x ∈ T i, (MulAut.conj (h n m)).toMonoidHom.comp ψ x ∈ T n := fun x hx => by
    rw [conj_comp_apply]
    exact (T n).mul_mem ((T n).mul_mem (h_mem_T m) (hT x hx)) ((T n).inv_mem (h_mem_T m))
  have hw' : (MulAut.conj (h n m)).toMonoidHom.comp ψ (w i) = w n := by
    rw [conj_comp_apply, hl]
    exact conj_h_w m l hm
  refine ⟨m, ?_⟩
  rw [← range_eq_G0 hi hn hψ' hd hS' hT' hw', range_conj_comp]

/-- **Normalization by conjugation**: some conjugate of `ψ` maps `S_i` into `S` and `T_i` into
`T` (Sylow conjugacy, then `exists_le_cj_T`). -/
theorem exists_conj_normal : ∃ g : G n,
    (∀ x ∈ S i, (MulAut.conj g).toMonoidHom.comp ψ x ∈ S n) ∧
      (∀ x ∈ T i, (MulAut.conj g).toMonoidHom.comp ψ x ∈ T n) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨P, hP⟩ := ((isPGroup_unipotentSubgroupOf i).map ψ).exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq (G n) P (sylowS hn)
  have hψ₁ : Function.Injective ((MulAut.conj g).toMonoidHom.comp ψ) :=
    (MulAut.conj g).injective.comp hψ
  have hS₁ : ∀ x ∈ S i, (MulAut.conj g).toMonoidHom.comp ψ x ∈ S n := fun x hx => by
    have hx' : ψ x ∈ (P : Subgroup (G n)) := hP ⟨x, hx, rfl⟩
    have : (MulAut.conj g).toMonoidHom.comp ψ x ∈ conjugateBy g (P : Subgroup (G n)) := ⟨ψ x, hx', rfl⟩
    rwa [Points.cj_sylow, hg] at this
  have hB₁ := B_of_S hi hn hψ₁ hS₁
  have hW : (T i).map ((MulAut.conj g).toMonoidHom.comp ψ) ≤ B n := by
    rintro _ ⟨y, hy, rfl⟩
    exact hB₁ y (T_le_B hy)
  have hodd : Odd (Nat.card ((T i).map ((MulAut.conj g).toMonoidHom.comp ψ))) := by
    rw [card_map_T hi hn hψ₁]
    exact odd_q_sub_one
  obtain ⟨s, hs, hsT⟩ := exists_le_cj_T hn hW hodd (map_T_ne_bot hi hn hψ₁)
  have e : ∀ x, (MulAut.conj (s⁻¹ * g)).toMonoidHom.comp ψ x =
      s⁻¹ * (MulAut.conj g).toMonoidHom.comp ψ x * s := fun x => by
    rw [conj_comp_apply, conj_comp_apply]
    group
  refine ⟨s⁻¹ * g, fun x hx => ?_, fun x hx => ?_⟩
  · rw [e]
    exact (S n).mul_mem ((S n).mul_mem ((S n).inv_mem hs) (hS₁ x hx)) hs
  · rw [e]
    exact mem_conjugateBy.mp (hsT ⟨x, hx, rfl⟩)

end Embedding

/-! ### `overgroup` -/

/-- **Suzuki, overgroup form** (`SzSubgroupData.overgroup`): a proper subgroup `M` of `Sz(q)`
containing some `H ≅ Sz(2^(2j+1))` is conjugate to a subfield subgroup `G0 n i`, `1 ≤ i < n`,
`2i+1 ∣ 2n+1`. -/
theorem overgroup (hn : 1 ≤ n) : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) →
    ∀ H M : Subgroup (G n), H ≤ M → M ≠ ⊤ → Nonempty (H ≃* TauCeti.suzukiGroup j) →
      ∃ g : G n, ∃ i : ℕ, 1 ≤ i ∧ (2 * i + 1) ∣ (2 * n + 1) ∧ i < n ∧ conjugateBy g M = G0 n i := by
  intro j hj _ H M hHM hM ⟨e⟩
  obtain ⟨E₀, -, hE₀, hE₀4⟩ := exists_klein hj
  have hf : Function.Injective (H.subtype.comp e.symm.toMonoidHom) :=
    H.subtype_injective.comp e.symm.injective
  have hEM : E₀.map (H.subtype.comp e.symm.toMonoidHom) ≤ M := by
    rintro _ ⟨x, -, rfl⟩
    exact hHM (e.symm x).2
  have hE4 : Nat.card (E₀.map (H.subtype.comp e.symm.toMonoidHom)) = 4 := by
    rw [Subgroup.card_map_of_injective hf, hE₀4]
  rcases CFSG.LieType.SuzukiSubgroups.le_normalizer_or_isSz (isSz hn) hM hEM
    (isElemAbelian_map _ hE₀) hE4 with ⟨Q, hQ⟩ | ⟨k, hk, hkn, hSz⟩
  · exfalso
    obtain ⟨g, hg⟩ := nz_eq_cj_B hn Q
    have hsol : Group.IsSolvable (nz Q) := by
      rw [hg]
      exact isSolvable_conjugateBy g B_solvable
    have hHs : Group.IsSolvable H := isSolvable_of_le (hHM.trans hQ) hsol
    exact not_isSolvable hj
      (Group.isSolvable_of_isSolvable_injective (f := e.symm.toMonoidHom) e.symm.injective)
  · obtain ⟨a, ha, rfl, ψ, hψ, hψM⟩ := exists_embedding_of_isSz hSz
    obtain ⟨g, hgS, hgT⟩ := exists_conj_normal ha hn hψ
    obtain ⟨m, hm⟩ := exists_cj_range_eq_G0 ha hn ((MulAut.conj g).injective.comp hψ) hk hgS hgT
    refine ⟨h n m * g, a, ha, hk, by omega, ?_⟩
    rw [conjugateBy_mul, ← hψM, ← hm, range_conj_comp]

/-! ### `G0_R_over` -/

/-- `x^θ`-inverses: if `1 / x^θ ∈ φ(𝔽_{q₁})`, then `x ∈ φ(𝔽_{q₁})`. -/
theorem mem_range_of_inv_theta {a : ℕ} (φ : Fq a →+* Fq n) {x : Fq n}
    (hx : 1 / x ^ 2 ^ (n + 1) ∈ Set.range φ) : x ∈ Set.range φ := by
  obtain ⟨z, hz⟩ := hx
  refine ⟨(z⁻¹) ^ (2 ^ (n + 1) * 2 ^ (2 * n)), ?_⟩
  rw [map_pow, map_inv₀, hz, one_div, inv_inv, pow_mul, theta_theta, ← pow_mul, ← pow_succ',
    pow_q]

/-- **`G0_R_over`, for an explicit embedding `φ`**. -/
theorem R_over_aux (hn : 1 ≤ n) {j : ℕ} (hj : 1 ≤ j) (φj : Fq j →+* Fq n)
    (hφj : ∀ a, φj (a ^ 2 ^ (j + 1)) = φj a ^ 2 ^ (n + 1)) {M : Subgroup (G n)}
    (hRM : (R j).map (incl φj hφj) ≤ M) (htop : M ≠ ⊤) :
    M ≤ B n ∨ (incl φj hφj).range ⊓ B n ≤ M := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hZ0 : ∀ d, u n 0 (φj d) ∈ M := fun d =>
    hRM ⟨u j 0 d, Z_le_R (u_zero_mem_Z hj d), by rw [incl_u, map_zero]⟩
  have hu1 : u n 0 1 ∈ M := by simpa using hZ0 1
  have hT0M : (incl φj hφj).range ⊓ T n ≤ M := by
    rw [range_inf_eq_map, comap_T φj hφj hj]
    exact (Subgroup.map_mono T_le_R).trans hRM
  obtain ⟨E₀, hE₀Z, hE₀, hE₀4⟩ := exists_klein hj
  have hEM : E₀.map (incl φj hφj) ≤ M :=
    (Subgroup.map_mono (hE₀Z.trans Z_le_R)).trans hRM
  have hE4 : Nat.card (E₀.map (incl φj hφj)) = 4 := by
    rw [Subgroup.card_map_of_injective (incl_injective φj hφj), hE₀4]
  rcases CFSG.LieType.SuzukiSubgroups.le_normalizer_or_isSz (isSz hn) htop hEM
    (isElemAbelian_map _ hE₀) hE4 with ⟨Q, hQ⟩ | ⟨k, hk, hkn, hSz⟩
  · left
    have hQS : Q = sylowS hn := by
      by_contra hne
      have hmem : u n 0 1 ∈ ((sylowS hn : Sylow 2 (G n)) : Subgroup (G n)) ⊓ nz Q :=
        ⟨u_mem_S 0 1, hQ hu1⟩
      rw [Points.inf_nz_eq_bot (torusData hn) hne, Subgroup.mem_bot] at hmem
      exact u_zero_one_ne_one hmem
    rw [B_eq_nz hn, ← hQS]
    exact hQ
  right
  obtain ⟨a, ha, rfl, ψ₀, hψ₀, hψ₀M⟩ := exists_embedding_of_isSz hSz
  -- precompose so that `ψ₁(u_a(0,1)) = u(0,1)`
  obtain ⟨x₀, hx₀⟩ : u n 0 1 ∈ ψ₀.range := by rw [hψ₀M]; exact hu1
  have hx₀2 : orderOf x₀ = 2 := by
    rw [← orderOf_injective ψ₀ hψ₀ x₀, hx₀, orderOf_u_zero_one]
  obtain ⟨c, hc⟩ := exists_conj_u_zero_one ha hx₀2
  obtain ⟨ψ₁, hψ₁def⟩ : ∃ f : G a →* G n, f = ψ₀.comp (MulAut.conj c⁻¹).toMonoidHom := ⟨_, rfl⟩
  have hψ₁ : Function.Injective ψ₁ := by rw [hψ₁def]; exact hψ₀.comp (MulAut.conj c⁻¹).injective
  have hψ₁M : ψ₁.range = M := by rw [hψ₁def, range_comp_conj, hψ₀M]
  have hψ₁u : ψ₁ (u a 0 1) = u n 0 1 := by
    rw [hψ₁def]
    show ψ₀ (c⁻¹ * u a 0 1 * c⁻¹⁻¹) = u n 0 1
    rw [← hc, ← hx₀]
    congr 1
    group
  -- `ψ₁(S_a) ≤ S`
  have hS₁ : ∀ x ∈ S a, ψ₁ x ∈ S n := by
    obtain ⟨P, hP⟩ := ((isPGroup_unipotentSubgroupOf a).map ψ₁).exists_le_sylow
    have hPS : P = sylowS hn := by
      by_contra hne
      have hmem : u n 0 1 ∈ ((sylowS hn : Sylow 2 (G n)) : Subgroup (G n)) ⊓ (P : Subgroup (G n)) :=
        ⟨u_mem_S 0 1, hP ⟨u a 0 1, u_mem_S 0 1, hψ₁u⟩⟩
      rw [Points.inf_eq_bot (torusData hn) hne, Subgroup.mem_bot] at hmem
      exact u_zero_one_ne_one hmem
    intro x hx
    have := hP ⟨x, hx, rfl⟩
    rw [hPS] at this
    exact this
  have hB₁ := B_of_S ha hn hψ₁ hS₁
  have hcomap := comap_B_eq ha hn hψ₁ hB₁
  -- `T₀ = ψ₁(W)` with `W ≤ B_a` odd
  set T₀ := (incl φj hφj).range ⊓ T n with hT₀def
  have hT0range : T₀ ≤ ψ₁.range := by rw [hψ₁M]; exact hT0M
  have hWmap : (T₀.comap ψ₁).map ψ₁ = T₀ := Subgroup.map_comap_eq_self hT0range
  have hcardW : Nat.card (T₀.comap ψ₁) = 2 ^ (2 * j + 1) - 1 := by
    rw [← Subgroup.card_map_of_injective hψ₁, hWmap, hT₀def, card_G0_T φj hφj hj]
  have hWB : T₀.comap ψ₁ ≤ B a := by
    intro x hx
    rw [← hcomap]
    exact T_le_B (show ψ₁ x ∈ T₀ from hx).2
  have hWne : T₀.comap ψ₁ ≠ ⊥ := by
    intro e0
    rw [e0, Subgroup.card_bot] at hcardW
    have := eight_le_q hj
    omega
  have hWodd : Odd (Nat.card (T₀.comap ψ₁)) := by rw [hcardW]; exact odd_q_sub_one
  obtain ⟨s, hs, hWs⟩ := exists_le_cj_T ha hWB hWodd hWne
  obtain ⟨ψ, hψdef⟩ : ∃ f : G a →* G n, f = ψ₁.comp (MulAut.conj s).toMonoidHom := ⟨_, rfl⟩
  have hψ : Function.Injective ψ := by rw [hψdef]; exact hψ₁.comp (MulAut.conj s).injective
  have hψM : ψ.range = M := by rw [hψdef, range_comp_conj, hψ₁M]
  have hψapp : ∀ x, ψ x = ψ₁ (s * x * s⁻¹) := fun _ => by rw [hψdef]; rfl
  have hS : ∀ x ∈ S a, ψ x ∈ S n := fun x hx => by
    rw [hψapp]
    exact hS₁ _ ((S a).mul_mem ((S a).mul_mem hs hx) ((S a).inv_mem hs))
  have hT0le : T₀ ≤ (T a).map ψ := by
    intro t ht
    rw [← hWmap] at ht
    obtain ⟨y, hyW, rfl⟩ := ht
    refine ⟨s⁻¹ * y * s, mem_conjugateBy.mp (hWs hyW), ?_⟩
    rw [hψapp]
    congr 1
    group
  have hT0ne : T₀ ≠ ⊥ := by
    intro e0
    have := card_G0_T φj hφj hj
    rw [← hT₀def, e0, Subgroup.card_bot] at this
    have := eight_le_q hj
    omega
  have hT : ∀ x ∈ T a, ψ x ∈ T n := by
    intro x hx
    have hxB : ψ x ∈ B n := by
      rw [hψapp]
      exact hB₁ _ ((B a).mul_mem ((B a).mul_mem (S_le_B hs) (T_le_B hx))
        ((B a).inv_mem (S_le_B hs)))
    have hnorm : (T a).map ψ ≤ Subgroup.normalizer ((T₀ : Subgroup (G n)) : Set (G n)) := by
      refine Subgroup.le_normalizer_of_forall_conj_mem fun g hg t ht => ?_
      obtain ⟨x', hx', rfl⟩ := hg
      obtain ⟨t', ht', rfl⟩ := hT0le ht
      have : ψ x' * ψ t' * (ψ x')⁻¹ = ψ t' := by
        rw [← map_mul, T_comm x' t' hx' ht', map_mul, mul_inv_cancel_right]
      rw [this]
      exact ht
    have hxN : ψ x ∈ N n := by
      have h2 := Points.normalizer_le_normalizer_tor (torusData hn) (three_le_q hn)
        (sylowS'_ne hn).symm (T₀ := T₀) (by rw [← T_eq_tor hn]; exact inf_le_right) hT0ne
        (hnorm ⟨x, hx, rfl⟩)
      rwa [← T_eq_tor hn] at h2
    rw [← B_inf_N hn]
    exact ⟨hxB, hxN⟩
  obtain ⟨m, hm⟩ := exists_cj_range_eq_G0 ha hn hψ hk hS hT
  rw [hψM] at hm
  obtain ⟨φa, hφa, hG0a⟩ : ∃ (φa : Fq a →+* Fq n)
      (hφa : ∀ x, φa (x ^ 2 ^ (a + 1)) = φa x ^ 2 ^ (n + 1)), G0 n a = (incl φa hφa).range :=
    ⟨_, _, G0_eq hk⟩
  rw [hG0a] at hm
  -- `μ ∈ 𝔽_{q₁}`, so `M = G0 n a`
  have hconj : h n m * u n 0 1 * (h n m)⁻¹ ∈ (incl φa hφa).range := by
    rw [← hm]
    exact ⟨u n 0 1, hu1, rfl⟩
  rw [h_conj_u_zero] at hconj
  have hinv := (exists_of_u_mem φa hφa ha hconj).2
  have hmem := mem_range_of_inv_theta φa (x := (m : Fq n)) (by
    obtain ⟨z, hz⟩ := hinv
    exact ⟨z, hz⟩)
  obtain ⟨z, hz⟩ := hmem
  have hhm : h n m ∈ (incl φa hφa).range := by
    refine mem_range_of_h φa hφa ⟨z ^ 2 ^ (n + 1) / z ^ 2, ?_⟩ ⟨(z ^ 2 ^ (n + 1))⁻¹, ?_⟩
    · rw [map_div₀, map_pow, map_pow, hz]
    · rw [map_inv₀, map_pow, hz, one_div]
  have hMeq : M = (incl φa hφa).range := by
    rw [← conjugateBy_inv_conjugateBy (h n m) M, hm]
    exact Subgroup.conjugateBy_eq_of_mem_normalizer
      (Subgroup.le_normalizer (Subgroup.inv_mem _ hhm))
  -- `𝔽_{q₀} ⊆ 𝔽_{q₁}`, so `B₀ ≤ G0 n a`
  have hsub : ∀ d, φj d ∈ Set.range φa := fun d => by
    have := hZ0 d
    rw [hMeq] at this
    exact (exists_of_u_mem φa hφa ha this).2
  rw [range_inf_eq_map, comap_B φj hφj hj]
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨κ, c', d', rfl⟩ := mem_B.mp hy
  rw [map_mul, incl_h, incl_u]
  refine M.mul_mem (hT0M ⟨⟨h j κ, incl_h φj hφj κ⟩, h_mem_T _⟩) ?_
  obtain ⟨c'', hc''⟩ := hsub c'
  obtain ⟨d'', hd''⟩ := hsub d'
  rw [hMeq]
  exact ⟨u a c'' d'', by rw [incl_u, hc'', hd'']⟩

/-- **`G0_R_over`** (`SzSubgroupData` form): a subgroup containing `R₀ = Z(S₀)T₀` lies in `B` or
contains `B₀ = G0 n j ⊓ B`. -/
theorem G0_R_over (hn : 1 ≤ n) : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) →
    ∀ M : Subgroup (G n), RankOne.szR (S n) (T n) (G0 n j) ≤ M → M ≤ B n ∨ G0 n j ⊓ B n ≤ M := by
  intro j hj hdj M hRM
  by_cases htop : M = ⊤
  · exact Or.inr (htop ▸ le_top)
  rw [G0_eq hdj] at hRM ⊢
  rw [szR_eq _ _ hj] at hRM
  exact R_over_aux hn hj _ _ hRM htop

end CDCompact.Suzuki
