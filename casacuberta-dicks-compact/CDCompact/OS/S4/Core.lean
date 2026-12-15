/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.GroupTheory.Subgroup.Card
import CDCompact.Shared.GroupTheory.Subgroup.MapConj

/-!
# Group-theoretic core of [OS02, Prop. 4.4]

The proof of [OS02, Prop. 4.4] uses the complex only through the predicate
`Fix H :⇔ X^H ≠ ∅`, and only through the following properties:

* `Fix` is antitone, conjugation invariant, and `Fix ⊥` holds;
* [OS02, Lemma 4.3(a)]: `H ≤ N_G(K)`, `Fix H`, `Fix K` ⇒ `Fix (H ⊔ K)`;
* [OS02, Lemma 4.3(b)]: `¬ Fix H` ⇒ `Fix (C_G(H))`;
* essentiality, via [OS02, Thm. B]: a normal subgroup `M` with `Fix M` is trivial.

`prop44_core` proves the conclusion of [OS02, Prop. 4.4] from these axioms. It is instantiated for
CW complexes (`CDCompact.osProp44`) and for combinatorial complexes (`Comb.CombComplex.prop44`).

The proof does not use the structure of minimal normal subgroups. Let `L` be a minimal normal
subgroup. (1) The largest `L`-normal subgroup of `L` with fixed points is `G`-normal, so it is
trivial. (2) Hence `C_G(Q) ∩ L = 1` for every nontrivial `L`-normal `Q ≤ L` (Lemma 4.3(b)).
(3) A minimal nontrivial `L`-normal `Q ≤ L` meets each `G`-conjugate `Q'` trivially or equals it;
in the first case `[Q, Q'] = 1`, so `Q' ≤ C_G(Q) ∩ L = 1`, impossible. So `Q ⊴ G`, `Q = L`, and
`L` is simple. (4) `C_G(L) ⊴ G` has fixed points by Lemma 4.3(b), so it is trivial.
-/

namespace CDCompact.OSCore

variable {G : Type} [Group G]

/-- The axioms of the fixed-point predicate used in [OS02, §4]. -/
structure FixAxioms (Fix : Subgroup G → Prop) : Prop where
  anti : ∀ {H K : Subgroup G}, H ≤ K → Fix K → Fix H
  conj : ∀ (g : G) {H : Subgroup G}, Fix H → Fix (H.map (MulAut.conj g).toMonoidHom)
  sup : ∀ {H K : Subgroup G}, H ≤ Subgroup.normalizer (K : Set G) → Fix H → Fix K →
    Fix (H ⊔ K)
  centralizer : ∀ H : Subgroup G, ¬ Fix H → Fix (Subgroup.centralizer (H : Set G))
  bot : Fix ⊥

/-- `L` normalizes `Q` (conjugation by elements of `L` maps `Q` into itself). -/
def Stab (L Q : Subgroup G) : Prop := ∀ l ∈ L, ∀ q ∈ Q, l * q * l⁻¹ ∈ Q

lemma le_normalizer_of_stab {L Q : Subgroup G} (h : Stab L Q) :
    L ≤ Subgroup.normalizer (Q : Set G) := by
  intro l hl
  rw [Subgroup.mem_normalizer_iff]
  intro q
  refine ⟨h l hl q, fun hq => ?_⟩
  have := h l⁻¹ (L.inv_mem hl) _ hq
  simpa [mul_assoc] using this

lemma stab_iff {L Q : Subgroup G} :
    Stab L Q ↔ ∀ l ∈ L, Q.map (MulAut.conj l).toMonoidHom ≤ Q := by
  constructor
  · rintro h l hl _ ⟨q, hq, rfl⟩
    exact h l hl q hq
  · intro h l hl q hq
    exact h l hl ⟨q, hq, rfl⟩

lemma stab_sup {L A B : Subgroup G} (hA : Stab L A) (hB : Stab L B) : Stab L (A ⊔ B) := by
  rw [stab_iff] at *
  intro l hl
  rw [Subgroup.map_sup]
  exact sup_le_sup (hA l hl) (hB l hl)

lemma stab_inf {L A B : Subgroup G} (hA : Stab L A) (hB : Stab L B) : Stab L (A ⊓ B) :=
  fun l hl q hq => ⟨hA l hl q hq.1, hB l hl q hq.2⟩

lemma stab_self (L : Subgroup G) : Stab L L := fun _ hl _ hq =>
  L.mul_mem (L.mul_mem hl hq) (L.inv_mem hl)

lemma stab_map_conj {L Q : Subgroup G} (hL : L.Normal) (h : Stab L Q) (g : G) :
    Stab L (Q.map (MulAut.conj g).toMonoidHom) := by
  rintro l hl _ ⟨q, hq, rfl⟩
  have hl' : g⁻¹ * l * g ∈ L := by simpa using hL.conj_mem l hl g⁻¹
  refine ⟨(g⁻¹ * l * g) * q * (g⁻¹ * l * g)⁻¹, h _ hl' q hq, ?_⟩
  simp [MulAut.conj_apply, mul_assoc]

lemma centralizer_inf_stab {L Q : Subgroup G} (hQ : Stab L Q) :
    Stab L (Subgroup.centralizer (Q : Set G) ⊓ L) := by
  refine stab_inf ?_ (stab_self L)
  intro l hl c hc
  rw [Subgroup.mem_centralizer_iff] at hc ⊢
  intro q hq
  have hq' : l⁻¹ * q * l⁻¹⁻¹ ∈ Q := hQ l⁻¹ (L.inv_mem hl) q hq
  have := hc _ hq'
  simp only [inv_inv] at this
  calc q * (l * c * l⁻¹) = l * ((l⁻¹ * q * l) * c) * l⁻¹ := by group
    _ = l * (c * (l⁻¹ * q * l)) * l⁻¹ := by rw [this]
    _ = l * c * l⁻¹ * q := by group

lemma commute_of_inf_eq_bot {L A B : Subgroup G} (hAL : A ≤ L) (hBL : B ≤ L) (hA : Stab L A)
    (hB : Stab L B) (h : A ⊓ B = ⊥) : B ≤ Subgroup.centralizer (A : Set G) := by
  intro b hb
  rw [Subgroup.mem_centralizer_iff]
  intro a ha
  have hcomm : a * b * a⁻¹ * b⁻¹ ∈ A ⊓ B := by
    refine ⟨?_, ?_⟩
    · have : b * a⁻¹ * b⁻¹ ∈ A := hA b (hBL hb) _ (A.inv_mem ha)
      have := A.mul_mem ha this
      simpa [mul_assoc] using this
    · exact B.mul_mem (hB a (hAL ha) b hb) (B.inv_mem hb)
  rw [h, Subgroup.mem_bot] at hcomm
  have : a * b * a⁻¹ * b⁻¹ * b * a = b * a := by rw [hcomm, one_mul]
  simpa [mul_assoc] using this

variable [Finite G]

/-- **Group-theoretic core of [OS02, Prop. 4.4].** -/
theorem prop44_core [Nontrivial G] {Fix : Subgroup G → Prop} (hF : FixAxioms Fix)
    (hess : ∀ M : Subgroup G, M.Normal → Fix M → M = ⊥) :
    ∃ L : Subgroup G, L.Normal ∧ IsSimpleGroup L ∧ ¬ Fix L ∧
      Subgroup.centralizer (L : Set G) = ⊥ := by
  have := Subgroup.instFinite (G := G)
  -- a minimal normal subgroup `L`
  obtain ⟨L, hLmin⟩ := Set.Finite.exists_minimal (Set.toFinite {M : Subgroup G | M.Normal ∧ M ≠ ⊥})
    ⟨⊤, inferInstance, top_ne_bot⟩
  obtain ⟨hLn, hLne⟩ := hLmin.prop
  have hLmin' : ∀ M : Subgroup G, M.Normal → M ≠ ⊥ → M ≤ L → L ≤ M :=
    fun M hMn hMne hML => hLmin.2 ⟨hMn, hMne⟩ hML
  -- (1) an `L`-normal subgroup of `L` with fixed points is trivial
  have step1 : ∀ Q : Subgroup G, Q ≤ L → Stab L Q → Fix Q → Q = ⊥ := by
    obtain ⟨M₀, hM₀⟩ := Set.Finite.exists_maximal
      (Set.toFinite {Q : Subgroup G | Q ≤ L ∧ Stab L Q ∧ Fix Q})
      ⟨⊥, bot_le, fun _ _ q hq => by rw [Subgroup.mem_bot.mp hq]; simp, hF.bot⟩
    obtain ⟨hM₀L, hM₀s, hM₀f⟩ := hM₀.prop
    have hle : ∀ Q : Subgroup G, Q ≤ L → Stab L Q → Fix Q → Q ≤ M₀ := by
      intro Q hQL hQs hQf
      have hmem : M₀ ⊔ Q ∈ {Q : Subgroup G | Q ≤ L ∧ Stab L Q ∧ Fix Q} :=
        ⟨sup_le hM₀L hQL, stab_sup hM₀s hQs,
          hF.sup (hM₀L.trans (le_normalizer_of_stab hQs)) hM₀f hQf⟩
      exact (hM₀.2 hmem le_sup_left).trans' le_sup_right
    have hM₀n : M₀.Normal := Subgroup.normal_of_forall_map_conj_le fun g =>
      hle _ ((Subgroup.map_mono hM₀L).trans (hLn.map_conj_le g))
        (stab_map_conj hLn hM₀s g) (hF.conj g hM₀f)
    have hM₀bot : M₀ = ⊥ := hess M₀ hM₀n hM₀f
    intro Q hQL hQs hQf
    exact le_bot_iff.mp (hM₀bot ▸ hle Q hQL hQs hQf)
  -- (2) `C_G(Q) ∩ L = 1` for nontrivial `L`-normal `Q ≤ L`
  have step2 : ∀ Q : Subgroup G, Q ≤ L → Stab L Q → Q ≠ ⊥ →
      Subgroup.centralizer (Q : Set G) ⊓ L = ⊥ := by
    intro Q hQL hQs hQne
    have hnf : ¬ Fix Q := fun hf => hQne (step1 Q hQL hQs hf)
    exact step1 _ inf_le_right (centralizer_inf_stab hQs)
      (hF.anti inf_le_left (hF.centralizer Q hnf))
  -- (3) every nontrivial `L`-normal `Q ≤ L` is `L`
  have step3 : ∀ Q : Subgroup G, Q ≤ L → Stab L Q → Q ≠ ⊥ → L ≤ Q := by
    intro Q hQL hQs hQne
    obtain ⟨Q₀, hQ₀Q, hQ₀min⟩ := Set.Finite.exists_le_minimal
      (Set.toFinite {Q : Subgroup G | Q ≤ L ∧ Stab L Q ∧ Q ≠ ⊥}) ⟨hQL, hQs, hQne⟩
    obtain ⟨hQ₀L, hQ₀s, hQ₀ne⟩ := hQ₀min.prop
    refine le_trans ?_ hQ₀Q
    have hconj : ∀ g : G, Q₀.map (MulAut.conj g).toMonoidHom = Q₀ := by
      intro g
      set Q₁ := Q₀.map (MulAut.conj g).toMonoidHom
      have hinj : Function.Injective (MulAut.conj g).toMonoidHom := (MulAut.conj g).injective
      have hQ₁L : Q₁ ≤ L := (Subgroup.map_mono hQ₀L).trans (hLn.map_conj_le g)
      have hQ₁s : Stab L Q₁ := stab_map_conj hLn hQ₀s g
      have hQ₁ne : Q₁ ≠ ⊥ := by
        rw [Ne, Subgroup.map_eq_bot_iff_of_injective _ hinj]; exact hQ₀ne
      by_cases hi : Q₀ ⊓ Q₁ = ⊥
      · exfalso
        have hle : Q₁ ≤ Subgroup.centralizer (Q₀ : Set G) ⊓ L :=
          le_inf (commute_of_inf_eq_bot hQ₀L hQ₁L hQ₀s hQ₁s hi) hQ₁L
        rw [step2 Q₀ hQ₀L hQ₀s hQ₀ne] at hle
        exact hQ₁ne (le_bot_iff.mp hle)
      · have h0 : Q₀ ≤ Q₀ ⊓ Q₁ := hQ₀min.2
          ⟨inf_le_left.trans hQ₀L, stab_inf hQ₀s hQ₁s, hi⟩ inf_le_left
        have hQ₀Q₁ : Q₀ ≤ Q₁ := h0.trans inf_le_right
        have hcard : Nat.card Q₁ = Nat.card Q₀ := Subgroup.card_map_of_injective hinj
        exact (Subgroup.eq_of_le_of_card_ge hQ₀Q₁ hcard.le).symm
    have hQ₀n : Q₀.Normal := Subgroup.normal_of_forall_map_conj_le fun g => (hconj g).le
    exact hLmin' Q₀ hQ₀n hQ₀ne hQ₀L
  -- conclusions
  have hLnf : ¬ Fix L := fun hf => hLne (hess L hLn hf)
  refine ⟨L, hLn, ?_, hLnf, ?_⟩
  · haveI : Nontrivial L := (Subgroup.nontrivial_iff_ne_bot L).mpr hLne
    refine ⟨fun N hN => ?_⟩
    set Q := N.map L.subtype
    have hQL : Q ≤ L := Subgroup.map_subtype_le N
    have hQs : Stab L Q := by
      rintro l hl _ ⟨n, hn, rfl⟩
      refine ⟨⟨l, hl⟩ * n * ⟨l, hl⟩⁻¹, hN.conj_mem n hn _, ?_⟩
      simp
    by_cases hQ : Q = ⊥
    · left
      rwa [Subgroup.map_eq_bot_iff_of_injective _ L.subtype_injective] at hQ
    · right
      rw [eq_top_iff]
      intro x _
      obtain ⟨n, hn, hnx⟩ := step3 Q hQL hQs hQ x.2
      have : n = x := Subtype.ext hnx
      exact this ▸ hn
  · have := hLn
    exact hess _ inferInstance (hF.centralizer L hLnf)

end CDCompact.OSCore
