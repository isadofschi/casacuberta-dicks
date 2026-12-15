/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.GroupTheory.SubgroupConj

/-!
# Normalizers and centralizers: membership criteria

* Normalizers of cyclic subgroups: `Subgroup.mem_normalizer_zpowers_of_commute`,
  `Subgroup.mem_normalizer_zpowers_of_conj_mem` (finite groups),
  `Subgroup.conj_mem_centralizer_of_mem_normalizer_zpowers`,
  `Subgroup.mem_normalizer_centralizer_of_mem_normalizer_zpowers` (`N(⟨U⟩)` normalizes `C(U)`),
  `Subgroup.mem_normalizer_zpowers_of_injective` (pull back along an injective homomorphism).
* Normalizers of finite subgroups:
  `Subgroup.mem_normalizer_of_forall_conj_mem` (in a finite group, `g M g⁻¹ ⊆ M` suffices);
  `Subgroup.mem_normalizer_of_conj_mem_of_pow_three_mem`, `Subgroup.card_sup_zpowers_of_pow_three_mem`
  (adjoining `g` with `g³ ∈ S` to a subgroup `S` it normalizes).
* `Subgroup.exists_mul_pow_eq_pow_mul_of_mem_normalizer`: `(w a)^k ∈ w^k A` for `w ∈ N(A)`, `a ∈ A`.
* `Subgroup.Normal.le_normalizer_map_subtype`: a normal subgroup of `M`, seen in `G`, is
  normalized by `M`; `Subgroup.map_le_normalizer_map`.
* `Subgroup.le_normalizer_of_le_isCyclic`: subgroups of a cyclic `C ⊴ M` are normal in `M`.
* `Subgroup.conjugateBy_eq_of_normal_subgroupOf`: `P ⊴ St` is fixed by conjugation by `St`.
* Overgroups of normalizers: `Subgroup.normalizer_le_conjugateBy_of_le_conjugateBy` (transport to
  a conjugate), `Subgroup.normalizer_le_normalizer_of_TI` (subgroups of a TI subgroup),
  `Subgroup.normalizer_le_normalizer_of_centralizer_eq` (subgroups of a self-centralizing
  commutative subgroup).
-/

namespace Subgroup

variable {G : Type*} [Group G]

/-! ### Cyclic subgroups -/

/-- An element commuting with `U` normalizes `⟨U⟩`. -/
theorem mem_normalizer_zpowers_of_commute {v U : G} (h : v * U = U * v) :
    v ∈ Subgroup.normalizer (Subgroup.zpowers U : Set G) := by
  have hc : ∀ k : ℤ, v * U ^ k * v⁻¹ = U ^ k := fun k => by
    rw [((Commute.zpow_right h k)).eq, mul_inv_cancel_right]
  rw [Subgroup.mem_normalizer_iff]
  intro x
  constructor
  · intro hx
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
    exact Subgroup.mem_zpowers_iff.mpr ⟨k, (hc k).symm⟩
  · intro hx
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp hx
    refine Subgroup.mem_zpowers_iff.mpr ⟨k, ?_⟩
    have : x = v⁻¹ * (v * x * v⁻¹) * v := by group
    rw [this, ← hk]
    conv_rhs => rw [← hc k]
    group

/-- In a finite group, `t x t⁻¹ ∈ ⟨x⟩` puts `t` in the normalizer of `⟨x⟩`. -/
theorem mem_normalizer_zpowers_of_conj_mem [Finite G] {t x : G}
    (h : t * x * t⁻¹ ∈ Subgroup.zpowers x) : t ∈ Subgroup.normalizer (Subgroup.zpowers x) := by
  apply mem_normalizer_of_conjugateBy_eq
  apply Subgroup.eq_of_le_of_card_ge
  · rw [conjugateBy, MonoidHom.map_zpowers]
    exact (Subgroup.zpowers_le).mpr h
  · rw [card_conjugateBy]

theorem conj_mem_centralizer_of_mem_normalizer_zpowers {n U c : G}
    (hn : n ∈ Subgroup.normalizer (Subgroup.zpowers U : Set G))
    (hc : c ∈ Subgroup.centralizer ({U} : Set G)) :
    n * c * n⁻¹ ∈ Subgroup.centralizer ({U} : Set G) := by
  have hn' := (Subgroup.normalizer _).inv_mem hn
  have h1 : n⁻¹ * U * n⁻¹⁻¹ ∈ Subgroup.zpowers U :=
    (Subgroup.mem_normalizer_iff.mp hn' U).mp (Subgroup.mem_zpowers U)
  obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp h1
  rw [inv_inv] at hk
  have hcU : c * U = U * c := (Subgroup.mem_centralizer_singleton_iff.mp hc).eq
  have hck : c * U ^ k = U ^ k * c := (Commute.zpow_right hcU k).eq
  rw [Subgroup.mem_centralizer_singleton_iff]
  have hU : U = n * U ^ k * n⁻¹ := by rw [hk]; group
  refine Commute.symm ?_
  show U * (n * c * n⁻¹) = n * c * n⁻¹ * U
  calc U * (n * c * n⁻¹) = n * (U ^ k * c) * n⁻¹ := by
        conv_lhs => rw [hU]
        group
    _ = n * (c * U ^ k) * n⁻¹ := by rw [hck]
    _ = n * c * n⁻¹ * U := by
        conv_rhs => rw [hU]
        group

/-- `N(⟨U⟩)` normalizes `C(U)`. -/
theorem mem_normalizer_centralizer_of_mem_normalizer_zpowers {n U : G}
    (hn : n ∈ Subgroup.normalizer (Subgroup.zpowers U : Set G)) :
    n ∈ Subgroup.normalizer (Subgroup.centralizer ({U} : Set G) : Set G) := by
  rw [Subgroup.mem_normalizer_iff]
  intro c
  refine ⟨conj_mem_centralizer_of_mem_normalizer_zpowers hn, fun h => ?_⟩
  have := conj_mem_centralizer_of_mem_normalizer_zpowers ((Subgroup.normalizer _).inv_mem hn) h
  simpa [mul_assoc] using this

/-- Normalizers of cyclic subgroups pull back along injective homomorphisms. -/
theorem mem_normalizer_zpowers_of_injective {P : Type*} [Group P] (f : P →* G)
    (hf : Function.Injective f) {w r : P}
    (h : f w ∈ Subgroup.normalizer (Subgroup.zpowers (f r) : Set G)) :
    w ∈ Subgroup.normalizer (Subgroup.zpowers r : Set P) := by
  have key : ∀ x : P, x ∈ Subgroup.zpowers r ↔ f x ∈ Subgroup.zpowers (f r) := by
    intro x
    constructor
    · intro hx
      obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
      exact Subgroup.mem_zpowers_iff.mpr ⟨k, by simp⟩
    · intro hx
      obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp hx
      exact Subgroup.mem_zpowers_iff.mpr ⟨k, hf (by rw [map_zpow, hk])⟩
  rw [Subgroup.mem_normalizer_iff]
  intro x
  rw [key, key, map_mul, map_mul, map_inv]
  exact Subgroup.mem_normalizer_iff.mp h (f x)

/-! ### Finite subgroups -/

/-- In a finite group, `g M g⁻¹ ⊆ M` puts `g` in the normalizer of `M`. -/
theorem mem_normalizer_of_forall_conj_mem [Finite G] {M : Subgroup G} {g : G}
    (h : ∀ m ∈ M, g * m * g⁻¹ ∈ M) : g ∈ Subgroup.normalizer (M : Set G) := by
  have hle : M.map (MulAut.conj g).toMonoidHom ≤ M := by
    rintro _ ⟨m, hm, rfl⟩; exact h m hm
  have heq : M.map (MulAut.conj g).toMonoidHom = M :=
    Subgroup.eq_of_le_of_card_ge hle
      (by rw [Subgroup.card_map_of_injective (MulAut.conj g).injective])
  rw [Subgroup.mem_normalizer_iff]
  intro x
  refine ⟨h x, fun hx => ?_⟩
  rw [← heq] at hx
  obtain ⟨m, hm, hme⟩ := hx
  have : m = x := by
    have hme' : g * m * g⁻¹ = g * x * g⁻¹ := hme
    simpa using hme'
  rwa [← this]

/-- `g S g⁻¹ ⊆ S` and `g³ ∈ S` put `g` in the normalizer of `S`. -/
theorem mem_normalizer_of_conj_mem_of_pow_three_mem {S : Subgroup G} {g : G}
    (hn : ∀ s ∈ S, g * s * g⁻¹ ∈ S) (h3 : g ^ 3 ∈ S) : g ∈ Subgroup.normalizer (S : Set G) := by
  rw [Subgroup.mem_normalizer_iff]
  intro s
  refine ⟨hn s, fun hs => ?_⟩
  have key : (g ^ 3)⁻¹ * (g * (g * (g * s * g⁻¹) * g⁻¹) * g⁻¹) * g ^ 3 ∈ S :=
    S.mul_mem (S.mul_mem (S.inv_mem h3) (hn _ (hn _ hs))) h3
  have e : (g ^ 3)⁻¹ * (g * (g * (g * s * g⁻¹) * g⁻¹) * g⁻¹) * g ^ 3 = s := by group
  rwa [e] at key

theorem sup_zpowers_le_normalizer_of_pow_three_mem {S : Subgroup G} {g : G}
    (hn : ∀ s ∈ S, g * s * g⁻¹ ∈ S) (h3 : g ^ 3 ∈ S) :
    S ⊔ Subgroup.zpowers g ≤ Subgroup.normalizer (S : Set G) :=
  sup_le Subgroup.le_normalizer
    ((Subgroup.zpowers_le).2 (mem_normalizer_of_conj_mem_of_pow_three_mem hn h3))

/-- If `g` normalizes `S`, `g³ ∈ S` and `g ∉ S`, then `|⟨S, g⟩| = 3 |S|`. -/
theorem card_sup_zpowers_of_pow_three_mem [Finite G] {S : Subgroup G} {g : G}
    (hn : ∀ s ∈ S, g * s * g⁻¹ ∈ S) (h3 : g ^ 3 ∈ S) (hg : g ∉ S) :
    Nat.card ↥(S ⊔ Subgroup.zpowers g) = 3 * Nat.card S := by
  set T := S ⊔ Subgroup.zpowers g
  have hTN : T ≤ Subgroup.normalizer (S : Set G) := sup_le Subgroup.le_normalizer
    ((Subgroup.zpowers_le).2 (mem_normalizer_of_conj_mem_of_pow_three_mem hn h3))
  have hST : S ≤ T := le_sup_left
  haveI : (S.subgroupOf T).Normal := Subgroup.normal_subgroupOf_of_le_normalizer hTN
  let gT : T := ⟨g, Subgroup.mem_sup_right (Subgroup.mem_zpowers g)⟩
  let gb : T ⧸ S.subgroupOf T := QuotientGroup.mk gT
  have hgb3 : gb ^ 3 = 1 := by
    rw [← QuotientGroup.mk_pow, QuotientGroup.eq_one_iff, Subgroup.mem_subgroupOf]
    exact h3
  have hgb1 : gb ≠ 1 := by
    rw [Ne, QuotientGroup.eq_one_iff, Subgroup.mem_subgroupOf]
    exact hg
  have hord : orderOf gb = 3 := orderOf_eq_prime hgb3 hgb1
  have htop : Subgroup.zpowers gb = ⊤ := by
    rw [eq_top_iff]
    rintro y -
    obtain ⟨t, rfl⟩ := QuotientGroup.mk_surjective y
    set P := (Subgroup.zpowers gb).comap (QuotientGroup.mk' (S.subgroupOf T))
    have hP : T ≤ P.map T.subtype := by
      refine sup_le (fun s hs => ⟨⟨s, hST hs⟩, ?_, rfl⟩) ((Subgroup.zpowers_le).2 ⟨gT, ?_, rfl⟩)
      · show (QuotientGroup.mk (⟨s, hST hs⟩ : T) : T ⧸ S.subgroupOf T) ∈ Subgroup.zpowers gb
        rw [(QuotientGroup.eq_one_iff (⟨s, hST hs⟩ : T)).2 (by rwa [Subgroup.mem_subgroupOf])]
        exact Subgroup.one_mem _
      · exact Subgroup.mem_zpowers gb
    obtain ⟨t', ht', hte⟩ := hP t.2
    have : t' = t := Subtype.ext hte
    rw [← this]
    exact ht'
  have hQ : Nat.card (T ⧸ S.subgroupOf T) = 3 := by
    rw [← hord, ← Nat.card_zpowers, htop, Subgroup.card_top]
  rw [Subgroup.card_eq_card_quotient_mul_card_subgroup (S.subgroupOf T), hQ,
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hST).toEquiv]

/-- `(w a)^k ∈ w^k A` for `w ∈ N(A)`, `a ∈ A`. -/
theorem exists_mul_pow_eq_pow_mul_of_mem_normalizer {A : Subgroup G} {w a : G}
    (hw : w ∈ Subgroup.normalizer (A : Set G)) (ha : a ∈ A) :
    ∀ k : ℕ, ∃ a' ∈ A, (w * a) ^ k = w ^ k * a' := by
  intro k
  induction k with
  | zero => exact ⟨1, A.one_mem, by simp⟩
  | succ k ih =>
    obtain ⟨a', ha', h⟩ := ih
    have hw' := (Subgroup.normalizer _).inv_mem hw
    have hc : w⁻¹ * a' * w⁻¹⁻¹ ∈ A := (Subgroup.mem_normalizer_iff.mp hw' a').mp ha'
    rw [inv_inv] at hc
    refine ⟨w⁻¹ * a' * w * a, A.mul_mem hc ha, ?_⟩
    rw [pow_succ, h, pow_succ]
    group

/-! ### Subgroups and images -/

/-- A normal subgroup `P` of `M`, viewed in `G`, is normalized by `M`. -/
theorem Normal.le_normalizer_map_subtype {M : Subgroup G} {P : Subgroup M} (hP : P.Normal) :
    M ≤ Subgroup.normalizer ((P.map M.subtype : Subgroup G) : Set G) := by
  intro m hm
  rw [Subgroup.mem_normalizer_iff]
  intro y
  constructor
  · rintro ⟨y', hy', rfl⟩
    exact ⟨⟨m, hm⟩ * y' * ⟨m, hm⟩⁻¹, hP.conj_mem y' hy' ⟨m, hm⟩, by simp⟩
  · rintro ⟨y', hy', hy⟩
    have hyM : y ∈ M := by
      have : y = m⁻¹ * (m * y * m⁻¹) * m := by group
      rw [this, ← hy]
      exact M.mul_mem (M.mul_mem (M.inv_mem hm) y'.2) hm
    refine ⟨⟨y, hyM⟩, ?_, rfl⟩
    have := hP.conj_mem y' hy' ⟨m, hm⟩⁻¹
    have heq : (⟨y, hyM⟩ : M) = ⟨m, hm⟩⁻¹ * y' * ⟨m, hm⟩⁻¹⁻¹ := by
      apply Subtype.ext
      simp only [Subgroup.coe_mul, Subgroup.coe_inv, inv_inv]
      rw [show (y' : G) = m * y * m⁻¹ from hy]
      group
    rw [SetLike.mem_coe, heq]
    exact this

theorem map_le_normalizer_map {G' : Type*} [Group G'] (ι : G' →* G) {E K : Subgroup G'}
    (h : K ≤ Subgroup.normalizer E) : K.map ι ≤ Subgroup.normalizer (E.map ι) :=
  (Subgroup.map_mono h).trans (Subgroup.le_normalizer_map ι)

/-- A subgroup `P` with `P ⊴ St` is fixed by conjugation by elements of `St`. -/
theorem conjugateBy_eq_of_normal_subgroupOf [Finite G] {P St : Subgroup G}
    (hn : (P.subgroupOf St).Normal) (hle : P ≤ St) {g : G} (hg : g ∈ St) : conjugateBy g P = P := by
  symm
  apply Subgroup.eq_of_le_of_card_ge
  · intro y hy
    rw [mem_conjugateBy]
    have := hn.conj_mem ⟨y, hle hy⟩ hy ⟨g, hg⟩⁻¹
    simpa [Subgroup.mem_subgroupOf] using this
  · rw [card_conjugateBy]

/-- Transport a normalizer bound to a conjugate. -/
theorem normalizer_le_conjugateBy_of_le_conjugateBy {X Y : Subgroup G}
    (h : ∀ P : Subgroup G, P ≤ X → P ≠ ⊥ → Subgroup.normalizer P ≤ Y) (g : G) {P : Subgroup G}
    (hP : P ≤ conjugateBy g X) (hP1 : P ≠ ⊥) : Subgroup.normalizer P ≤ conjugateBy g Y := by
  set P' := conjugateBy g⁻¹ P
  have hPP : conjugateBy g P' = P := by rw [← conjugateBy_mul, mul_inv_cancel, conjugateBy_one]
  have hP'X : P' ≤ X := by
    have := conjugateBy_mono (g := g⁻¹) hP
    rwa [← conjugateBy_mul, inv_mul_cancel, conjugateBy_one] at this
  have hP'1 : P' ≠ ⊥ := by
    intro h0; apply hP1; rw [← hPP, h0]; exact Subgroup.map_bot _
  rw [← hPP, normalizer_conjugateBy]
  exact conjugateBy_mono (h P' hP'X hP'1)

/-- A nontrivial subgroup of a TI subgroup `U` has normalizer inside `N(U)`. -/
theorem normalizer_le_normalizer_of_TI {U P : Subgroup G}
    (hTI : ∀ g : G, U ⊓ conjugateBy g U ≠ ⊥ → g ∈ Subgroup.normalizer (U : Set G))
    (hP : P ≤ U) (hP1 : P ≠ ⊥) : Subgroup.normalizer (P : Set G) ≤ Subgroup.normalizer (U : Set G) := by
  intro x hx
  apply hTI
  intro hb
  apply hP1
  rw [eq_bot_iff, ← hb]
  intro y hy
  have hxP : conjugateBy x P = P := conjugateBy_eq_of_mem_normalizer hx
  have hy' : y ∈ conjugateBy x P := by rw [hxP]; exact hy
  exact ⟨hP hy, conjugateBy_mono hP hy'⟩

/-- A nontrivial subgroup `P` of a commutative `A` with `C(x) = A` for `1 ≠ x ∈ A` has
`C(P) = A`, hence `N(P) ≤ N(A)`. -/
theorem normalizer_le_normalizer_of_centralizer_eq {A P : Subgroup G}
    (hc : ∀ x ∈ A, ∀ y ∈ A, x * y = y * x)
    (hC : ∀ x ∈ A, x ≠ 1 → Subgroup.centralizer {x} = A) (hPA : P ≤ A) (hP : P ≠ ⊥) :
    Subgroup.normalizer (P : Set G) ≤ Subgroup.normalizer (A : Set G) := by
  obtain ⟨⟨x₀, hx₀⟩, hx₀1⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp hP
  have hx₀1' : x₀ ≠ 1 := fun h => hx₀1 (Subtype.ext h)
  have hCP : Subgroup.centralizer (P : Set G) = A := by
    apply le_antisymm
    · rw [← hC x₀ (hPA hx₀) hx₀1']
      exact Subgroup.centralizer_le (by simpa using hx₀)
    · intro y hy
      rw [Subgroup.mem_centralizer_iff]
      intro z hz
      exact hc _ (hPA hz) _ hy
  have key : ∀ n y : G, n ∈ Subgroup.normalizer (P : Set G) → y ∈ A → n * y * n⁻¹ ∈ A := by
    intro n y hn hy
    rw [← hCP, Subgroup.mem_centralizer_iff]
    intro z hz
    have hz' : n⁻¹ * z * n ∈ P := by
      have := (Subgroup.mem_normalizer_iff.mp ((Subgroup.normalizer (P : Set G)).inv_mem hn) z).mp hz
      simpa using this
    have := hc _ (hPA hz') _ hy
    calc z * (n * y * n⁻¹) = n * ((n⁻¹ * z * n) * y) * n⁻¹ := by group
      _ = n * (y * (n⁻¹ * z * n)) * n⁻¹ := by rw [this]
      _ = n * y * n⁻¹ * z := by group
  intro n hnP
  rw [Subgroup.mem_normalizer_iff]
  intro y
  refine ⟨key n y hnP, fun hy => ?_⟩
  have := key n⁻¹ _ ((Subgroup.normalizer (P : Set G)).inv_mem hnP) hy
  simpa [mul_assoc] using this

/-- A subgroup `P` of a cyclic `C ⊴ M` is normalized by `M` (`P` is characteristic in `C`). -/
theorem le_normalizer_of_le_isCyclic [Finite G] {C M P : Subgroup G} (hC : IsCyclic C)
    (hCM : C ≤ M) (hn : (C.subgroupOf M).Normal) (hP : P ≤ C) : M ≤ Subgroup.normalizer P := by
  intro g hg
  have hCg : conjugateBy g C = C := Subgroup.conjugateBy_eq_of_normal_subgroupOf hn hCM hg
  have hPg : conjugateBy g P ≤ C := hCg ▸ conjugateBy_mono hP
  have heq : conjugateBy g P = P := by
    have h1 : (conjugateBy g P).subgroupOf C = P.subgroupOf C := by
      rw [IsCyclic.subgroup_eq_iff_card_eq,
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe hPg).toEquiv,
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe hP).toEquiv, card_conjugateBy]
    rwa [Subgroup.subgroupOf_inj, inf_of_le_left hPg, inf_of_le_left hP] at h1
  rw [Subgroup.mem_normalizer_iff]
  intro h
  constructor
  · intro hh
    rw [← heq, mem_conjugateBy]
    simpa [mul_assoc] using hh
  · intro hh
    rw [← heq, mem_conjugateBy] at hh
    simpa [mul_assoc] using hh

end Subgroup
