/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Prop511Sub
import CDCompact.Shared.GroupTheory.Subgroup.Basic
import CDCompact.Shared.GroupTheory.Sylow

/-!
# [OS02, Prop. 5.11], chain level

Write `P = F_{>1}`, `A` the edge chains of `Δ(P)/G` modulo boundaries, and `ε H K ∈ A` the class
of the edge `H < K` (`Prop511Orbit`). `H₁(Δ(P)/G) = 0` follows from a conjugation-invariant
potential `π` with `ε H K = π K - π H` (`exact_two_of_pot`). It is built on the increasing
families `R i` (members of `P` below an even order maximal member or a conjugate of `M_j`,
`j < i`), following [OS02]:

* **Step 1** (`R 0`). `Δ(F_{[2]})/G` has a potential `π₂` (`pot_of_sub`). For `H ≤ K ∈ F_{[2]}` put
  `Γ H K = π₂ K - ε H K` (monotone in `K`, conjugation invariant). For `C = ⟨x⟩` of odd prime order
  in an even order maximal `M`, `Γ C M = Γ C (C T_C)` with `T_C` a maximal `2`-subgroup of
  `N_G(C)`: under (1a) through `C⟨t⟩` (`t` an involution of `N_M(C)`, conjugated into `T_C` by
  Sylow, `gammaA`), under (1b) through `⟨x, y⟩⟨t⟩` (`gammaB`). Hence `Γ H M` does not depend on
  the even order maximal `M ⊇ H` (`gamma_indep`), and `π₀ H = Γ H M_H` is a potential.
* **Step 2** (`R i → R (i+1)`, `M = M_i`). `ε H (gMg⁻¹)` does not depend on `g` with
  `H ≤ gMg⁻¹`, by the potential of `Δ(F_{[p]})/G`, `p ∣ |H|` (`eps_conj_indep`). By (2),
  `κ H = π H + ε H M` is constant `= c` on `(F'_i)_{>1}` (`const_of_image`), and
  `π' H = c - ε H (gMg⁻¹)` extends `π`.

Connectivity is carried along the same induction, and `Δ(F_{[2]})/G` gives the base vertex.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_conjugateBy_inv conjugateBy_eq_of_mem_normalizer conjugateBy_inv_conjugateBy conjugateBy_mono conjugateBy_mul conjugateBy_one conjugateBy_sup mem_normalizer_of_conjugateBy_eq)
open Finsupp Set CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve

namespace CDCompact.OS5.P511

variable {G : Type} [Group G]

/-! ### Group-theoretic helpers -/
lemma maximal_cj {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {M : Subgroup G}
    (hM : Maximal (· ∈ F) M) (g : G) : Maximal (· ∈ F) (conjugateBy g M) := by
  refine ⟨hF.conj_mem M hM.1 g, fun K hK hle => ?_⟩
  have h1 : M ≤ conjugateBy g⁻¹ K := by
    have := conjugateBy_mono (g := g⁻¹) hle
    rwa [conjugateBy_inv_conjugateBy] at this
  have h2 := hM.2 (hF.conj_mem K hK g⁻¹) h1
  have := conjugateBy_mono (g := g) h2
  rwa [conjugateBy_conjugateBy_inv] at this

lemma maximal_ne_bot {F : Set (Subgroup G)} {M X : Subgroup G} (hM : Maximal (· ∈ F) M)
    (hX : X ∈ F) (hXne : X ≠ ⊥) : M ≠ ⊥ := by
  rintro rfl
  exact hXne (le_bot_iff.mp (hM.2 hX bot_le))

/-- A maximal `2`-subgroup of `N_G(C)`. -/
noncomputable def T2 [Finite G] (C : Subgroup G) : Subgroup G :=
  have : Finite (Subgroup G) :=
    Finite.of_injective (fun H : Subgroup G => (H : Set G)) SetLike.coe_injective
  ((Set.toFinite {R : Subgroup G | R ≤ Subgroup.normalizer (C : Set G) ∧ IsPGroup 2 R}).exists_le_maximal
    (a := ⊥) ⟨bot_le, IsPGroup.of_bot⟩).choose

lemma T2_spec [Finite G] (C : Subgroup G) :
    Maximal (· ∈ {R : Subgroup G | R ≤ Subgroup.normalizer (C : Set G) ∧ IsPGroup 2 R}) (T2 C) :=
  have : Finite (Subgroup G) :=
    Finite.of_injective (fun H : Subgroup G => (H : Set G)) SetLike.coe_injective
  ((Set.toFinite {R : Subgroup G | R ≤ Subgroup.normalizer (C : Set G) ∧ IsPGroup 2 R}).exists_le_maximal
    (a := ⊥) ⟨bot_le, IsPGroup.of_bot⟩).choose_spec.2

/-! ### The setting -/

section Main

variable [Finite G] {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
  (hP : ∀ H ∈ famAbove F ⊥, ∀ g : G, conjugateBy g H ∈ famAbove F ⊥)


include hF in
lemma memP_of_le {H K : Subgroup G} (hK : K ∈ F) (hle : H ≤ K) (hne : H ≠ ⊥) :
    H ∈ famAbove F ⊥ :=
  ⟨hF.le_mem K hK H hle, bot_lt_iff_ne_bot.mpr hne⟩

lemma famDiv_sub {p : ℕ} (hp : p.Prime) : famDiv F p ⊆ famAbove F ⊥ := by
  rintro H ⟨hH, hd⟩
  refine ⟨hH, bot_lt_iff_ne_bot.mpr fun e => ?_⟩
  subst e
  rw [Subgroup.card_bot] at hd
  exact hp.one_lt.ne' (Nat.dvd_one.mp hd)

include hF in
lemma famDiv_conj (p : ℕ) : ∀ H ∈ famDiv F p, ∀ g : G, conjugateBy g H ∈ famDiv F p :=
  fun H h g => ⟨hF.conj_mem H h.1 g, by rw [card_conjugateBy]; exact h.2⟩

/-- The hypothesis taken from [OS02, Cor. 5.7]. -/
def HypCor57 (F : Set (Subgroup G)) : Prop :=
  ∀ p : ℕ, p.Prime → p ∣ Nat.card G → ∀ hQ : IsConjClosed (famDiv F p),
    NerveOrbitConnH1 (famDiv F p) hQ

include hF in
lemma potp (hC : HypCor57 F) {p : ℕ} (hp : p.Prime) (hd : p ∣ Nat.card G) :
    ∃ π : Subgroup G → Aq (famAbove F ⊥) hP, IsPot (famAbove F ⊥) hP π (famDiv F p) ∧
      (∀ H ∈ famDiv F p, ∀ K ∈ famDiv F p,
        vtx (famAbove F ⊥) hP H - vtx (famAbove F ⊥) hP K ∈
          LinearMap.range (oD (famAbove F ⊥) hP 2)) ∧ (famDiv F p).Nonempty :=
  pot_of_sub hP (famDiv_conj hF p) (famDiv_sub hp) (hC p hp hd (famDiv_conj hF p))

include hF in
/-- **`ε H (gXg⁻¹)` does not depend on `g` with `H ≤ gXg⁻¹`.** -/
lemma eps_conj_indep (hC : HypCor57 F) {H X : Subgroup G} (hH : H ∈ famAbove F ⊥) (hX : X ∈ F)
    {g g' : G} (h1 : H ≤ conjugateBy g X) (h2 : H ≤ conjugateBy g' X) : ε (famAbove F ⊥) hP H (conjugateBy g X) = ε (famAbove F ⊥) hP H (conjugateBy g' X) := by
  have hne : Nat.card H ≠ 1 := fun h => (bot_lt_iff_ne_bot.mp hH.2) (Subgroup.card_eq_one.mp h)
  obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd hne
  have hpG : p ∣ Nat.card G := hpd.trans (Subgroup.card_subgroup_dvd_card H)
  obtain ⟨π, hπ, -, -⟩ := potp hF hP hC hp hpG
  have hdX : p ∣ Nat.card X := by
    have := Subgroup.card_dvd_of_le h1
    rw [card_conjugateBy] at this
    exact hpd.trans this
  have hX0 : X ∈ famDiv F p := ⟨hX, hdX⟩
  have hXd : ∀ g, conjugateBy g X ∈ famDiv F p := fun g => famDiv_conj hF p X hX0 g
  have hHd : H ∈ famDiv F p := ⟨hH.1, hpd⟩
  rw [hπ.2 H _ hHd (hXd g) h1, hπ.2 H _ hHd (hXd g') h2, hπ.1 X hX0 g (hXd g),
    hπ.1 X hX0 g' (hXd g')]

include hF in
lemma eps_conj_indep' (hC : HypCor57 F) {H X : Subgroup G} (hH : H ∈ famAbove F ⊥) (hX : X ∈ F)
    {g : G} (h1 : H ≤ X) (h2 : H ≤ conjugateBy g X) : ε (famAbove F ⊥) hP H X = ε (famAbove F ⊥) hP H (conjugateBy g X) := by
  have := eps_conj_indep hF hP hC hH hX (g := 1) (g' := g) (by rwa [conjugateBy_one]) h2
  rwa [conjugateBy_one] at this

/-! ### Step 1 -/

section Step1

variable (π₂ : Subgroup G → Aq (famAbove F ⊥) hP)

/-- `Γ H K = π₂ K - ε H K`. -/
noncomputable def Γ (H K : Subgroup G) : Aq (famAbove F ⊥) hP := π₂ K - ε (famAbove F ⊥) hP H K

variable {π₂} (hπ₂ : IsPot (famAbove F ⊥) hP π₂ (famDiv F 2))

include hπ₂ in
lemma Γ_mono {H K K' : Subgroup G} (hH : H ∈ famAbove F ⊥) (hK : K ∈ famDiv F 2)
    (hK' : K' ∈ famDiv F 2) (h1 : H ≤ K) (h2 : K ≤ K') : Γ hP π₂ H K = Γ hP π₂ H K' := by
  unfold Γ
  rw [ε_tri hH (famDiv_sub Nat.prime_two hK) (famDiv_sub Nat.prime_two hK') h1 h2,
    hπ₂.2 K K' hK hK' h2]
  abel

include hF hπ₂ in
lemma Γ_conj {H K : Subgroup G} (hH : H ∈ famAbove F ⊥) (hK : K ∈ famDiv F 2) (g : G) :
    Γ hP π₂ (conjugateBy g H) (conjugateBy g K) = Γ hP π₂ H K := by
  unfold Γ
  rw [ε_conj hH (famDiv_sub Nat.prime_two hK), hπ₂.1 K hK g (famDiv_conj hF 2 K hK g)]

lemma Γ_red {C H K : Subgroup G} (hC : C ∈ famAbove F ⊥) (hH : H ∈ famAbove F ⊥)
    (hK : K ∈ famDiv F 2) (h1 : C ≤ H) (h2 : H ≤ K) :
    Γ hP π₂ H K = Γ hP π₂ C K + ε (famAbove F ⊥) hP C H := by
  unfold Γ
  rw [ε_tri hC hH (famDiv_sub Nat.prime_two hK) h1 h2]
  abel

include hπ₂ in
lemma Γ_two {C K : Subgroup G} (hC : C ∈ famDiv F 2) (hK : K ∈ famDiv F 2) (h : C ≤ K) :
    Γ hP π₂ C K = π₂ C := by
  unfold Γ
  rw [hπ₂.2 C K hC hK h]
  abel

variable (π₂) in
/-- `Γ_* C = Γ C (C T_C)`. -/
noncomputable def Γs (C : Subgroup G) : Aq (famAbove F ⊥) hP := Γ hP π₂ C (C ⊔ T2 C)

include hF hπ₂ in
/-- **(1a)**: an involution `t ∈ K` normalizing `C` gives `Γ C K = Γ_* C`. -/
lemma gammaA {C K : Subgroup G} {t : G} (hC : C ∈ famAbove F ⊥) (hK : K ∈ famDiv F 2)
    (hCK : C ≤ K) (htK : t ∈ K) (htN : t ∈ Subgroup.normalizer (C : Set G))
    (ht : orderOf t = 2) : Γ hP π₂ C K = Γs hP π₂ C := by
  set H := C ⊔ Subgroup.zpowers t with hHdef
  have hHK : H ≤ K := sup_le hCK (Subgroup.zpowers_le.mpr htK)
  have htH : t ∈ H := Subgroup.mem_sup_right (Subgroup.mem_zpowers t)
  have h2H : 2 ∣ Nat.card H := ht ▸ Subgroup.orderOf_dvd_natCard H htH
  have hH2 : H ∈ famDiv F 2 := ⟨hF.le_mem K hK.1 H hHK, h2H⟩
  have hCH : C ≤ H := le_sup_left
  have e1 : Γ hP π₂ C K = Γ hP π₂ C H := (Γ_mono hP hπ₂ hC hH2 hK hCH hHK).symm
  have hT := T2_spec C
  have hmax : ∀ R : Subgroup G, T2 C < R → R ≤ Subgroup.normalizer (C : Set G) →
      ¬ IsPGroup 2 R := fun R hlt hRN hRp => hlt.not_ge (hT.2 ⟨hRN, hRp⟩ hlt.le)
  obtain ⟨g, hg, hle⟩ := IsPGroup.exists_le_conjugateBy_of_maximal (St := Subgroup.normalizer (C : Set G))
    (P := T2 C) (Q := Subgroup.zpowers t) hT.1.1 hT.1.2 hmax (IsPGroup.zpowers_of_orderOf_eq ht)
    (Subgroup.zpowers_le.mpr htN)
  have hle' : Subgroup.zpowers t ≤ conjugateBy g (T2 C) := hle
  have hCg : conjugateBy g⁻¹ C = C := conjugateBy_eq_of_mem_normalizer (inv_mem hg)
  have hHle : conjugateBy g⁻¹ H ≤ C ⊔ T2 C := by
    rw [hHdef, conjugateBy_sup, hCg]
    refine sup_le_sup_left ?_ C
    have := conjugateBy_mono (g := g⁻¹) hle'
    rwa [conjugateBy_inv_conjugateBy] at this
  have hHg2 : conjugateBy g⁻¹ H ∈ famDiv F 2 := famDiv_conj hF 2 H hH2 g⁻¹
  have hT2 : C ⊔ T2 C ∈ famDiv F 2 := by
    refine ⟨sup_mem_of_isPGroup hF hC.1 hT.1.1 hT.1.2, ?_⟩
    exact hHg2.2.trans (Subgroup.card_dvd_of_le hHle)
  have hCHg : C ≤ conjugateBy g⁻¹ H := by
    have := conjugateBy_mono (g := g⁻¹) hCH
    rwa [hCg] at this
  rw [e1, ← Γ_conj hF hP hπ₂ hC hH2 g⁻¹, hCg, Γs]
  exact Γ_mono hP hπ₂ hC hHg2 hT2 hCHg hHle

/-- The (1a)/(1b) hypothesis of [OS02, Prop. 5.11]. -/
def Hyp1 (F : Set (Subgroup G)) : Prop :=
  ∀ M : Subgroup G, Maximal (· ∈ F) M → Even (Nat.card M) →
    ∀ x ∈ M, (orderOf x).Prime → Odd (orderOf x) →
      Even (Nat.card ↥(M ⊓ Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G))) ∨
      ∃ y ∈ M, (orderOf y).Prime ∧ Odd (orderOf y) ∧
        Even (Nat.card ↥(Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G) ⊓
          Subgroup.normalizer ((Subgroup.zpowers y : Subgroup G) : Set G))) ∧
        Even (Nat.card ↥(M ⊓ Subgroup.normalizer ((Subgroup.zpowers y : Subgroup G) : Set G)))

include hF hπ₂ in
/-- **Step 1 of [OS02, Prop. 5.11]**: `Γ ⟨x⟩ M = Γ_* ⟨x⟩` for `x` of odd prime order in an even
order maximal `M`. -/
lemma gammaB (h1 : Hyp1 F) {M : Subgroup G} (hM : Maximal (· ∈ F) M) (hMe : Even (Nat.card M))
    {x : G} (hx : x ∈ M) (hxp : (orderOf x).Prime) (hxo : Odd (orderOf x)) :
    Γ hP π₂ (Subgroup.zpowers x) M = Γs hP π₂ (Subgroup.zpowers x) := by
  have hM2 : M ∈ famDiv F 2 := ⟨hM.1, even_iff_two_dvd.mp hMe⟩
  set C := Subgroup.zpowers x
  have hCM : C ≤ M := Subgroup.zpowers_le.mpr hx
  have hCne : C ≠ ⊥ := Subgroup.zpowers_ne_bot_of_prime_orderOf hxp
  have hCP : C ∈ famAbove F ⊥ := memP_of_le hF hM.1 hCM hCne
  rcases h1 M hM hMe x hx hxp hxo with ha | ⟨y, hy, hyp, -, hb1, hb2⟩
  · obtain ⟨t, ht, hto⟩ := Subgroup.exists_mem_orderOf_eq_two_of_even_card _ ha
    exact gammaA hF hP hπ₂ hCP hM2 hCM ht.1 ht.2 hto
  · set D := Subgroup.zpowers y
    have hDM : D ≤ M := Subgroup.zpowers_le.mpr hy
    have hDP : D ∈ famAbove F ⊥ := memP_of_le hF hM.1 hDM (Subgroup.zpowers_ne_bot_of_prime_orderOf
        hyp)
    obtain ⟨t, ⟨htC, htD⟩, hto⟩ := Subgroup.exists_mem_orderOf_eq_two_of_even_card _ hb1
    obtain ⟨t', ⟨ht'M, ht'D⟩, ht'o⟩ := Subgroup.exists_mem_orderOf_eq_two_of_even_card _ hb2
    set L := C ⊔ D
    have hLM : L ≤ M := sup_le hCM hDM
    have hLP : L ∈ famAbove F ⊥ := memP_of_le hF hM.1 hLM (ne_bot_of_le_ne_bot hCne le_sup_left)
    have htL : t ∈ Subgroup.normalizer (L : Set G) := Subgroup.mem_normalizer_sup htC htD
    set K := L ⊔ Subgroup.zpowers t
    have hKF : K ∈ F := sup_mem_of_isPGroup hF hLP.1 (Subgroup.zpowers_le.mpr htL)
      (IsPGroup.zpowers_of_orderOf_eq hto)
    have htK : t ∈ K := Subgroup.mem_sup_right (Subgroup.mem_zpowers t)
    have hK2 : K ∈ famDiv F 2 := ⟨hKF, hto ▸ Subgroup.orderOf_dvd_natCard K htK⟩
    have hLK : L ≤ K := le_sup_left
    have hCL : C ≤ L := le_sup_left
    have hDL : D ≤ L := le_sup_right
    have e1 := Γ_red hP (π₂ := π₂) hCP hLP hM2 hCL hLM
    have e2 := Γ_red hP (π₂ := π₂) hDP hLP hM2 hDL hLM
    have e3 := Γ_red hP (π₂ := π₂) hCP hLP hK2 hCL hLK
    have e4 := Γ_red hP (π₂ := π₂) hDP hLP hK2 hDL hLK
    have a1 := gammaA hF hP hπ₂ hDP hM2 hDM ht'M ht'D ht'o
    have a2 := gammaA hF hP hπ₂ hDP hK2 (hDL.trans hLK) htK htD hto
    have a3 := gammaA hF hP hπ₂ hCP hK2 (hCL.trans hLK) htK htC hto
    have hx : Γ hP π₂ C M + ε (famAbove F ⊥) hP C L = Γ hP π₂ C K + ε (famAbove F ⊥) hP C L := by
      rw [← e1, ← e3, e2, e4, a1, a2]
    rw [← a3]
    exact add_right_cancel hx

include hF hπ₂ in
/-- **`Γ H M` does not depend on the even order maximal `M ⊇ H`.** -/
lemma gamma_indep (h1 : Hyp1 F) {H M M' : Subgroup G} (hH : H ∈ famAbove F ⊥)
    (hM : Maximal (· ∈ F) M) (hMe : Even (Nat.card M)) (hM' : Maximal (· ∈ F) M')
    (hMe' : Even (Nat.card M')) (hHM : H ≤ M) (hHM' : H ≤ M') :
    Γ hP π₂ H M = Γ hP π₂ H M' := by
  have hM2 : M ∈ famDiv F 2 := ⟨hM.1, even_iff_two_dvd.mp hMe⟩
  have hM2' : M' ∈ famDiv F 2 := ⟨hM'.1, even_iff_two_dvd.mp hMe'⟩
  obtain ⟨x, hx, hxp⟩ := Subgroup.exists_mem_prime_orderOf_of_ne_bot (bot_lt_iff_ne_bot.mp hH.2)
  set C := Subgroup.zpowers x
  have hCH : C ≤ H := Subgroup.zpowers_le.mpr hx
  have hCP : C ∈ famAbove F ⊥ := memP_of_le hF hH.1 hCH (Subgroup.zpowers_ne_bot_of_prime_orderOf
      hxp)
  rw [Γ_red hP (π₂ := π₂) hCP hH hM2 hCH hHM, Γ_red hP (π₂ := π₂) hCP hH hM2' hCH hHM']
  congr 1
  by_cases h2 : orderOf x = 2
  · have hC2 : C ∈ famDiv F 2 := ⟨hCP.1, by rw [Nat.card_zpowers, h2]⟩
    rw [Γ_two hP hπ₂ hC2 hM2 (hCH.trans hHM), Γ_two hP hπ₂ hC2 hM2' (hCH.trans hHM')]
  · have hodd : Odd (orderOf x) := hxp.odd_of_ne_two h2
    rw [gammaB hF hP hπ₂ h1 hM hMe (hHM hx) hxp hodd,
      gammaB hF hP hπ₂ h1 hM' hMe' (hHM' hx) hxp hodd]

end Step1

/-! ### The families `R i` -/

section R

variable {k : ℕ} (Mo : Fin k → Subgroup G)

variable (F) in
/-- `R i`: members of `F_{>1}` below an even order maximal member or a conjugate of `M_j`,
`j < i`. -/
def R (i : ℕ) : Set (Subgroup G) :=
  {H | H ∈ famAbove F ⊥ ∧ ((∃ M, Maximal (· ∈ F) M ∧ Even (Nat.card M) ∧ H ≤ M) ∨
    ∃ j : Fin k, j.val < i ∧ ∃ g : G, H ≤ conjugateBy g (Mo j))}

variable {Mo}

lemma R_down {i : ℕ} {H K : Subgroup G} (hH : H ∈ famAbove F ⊥) (hK : K ∈ R F Mo i) (h : H ≤ K) :
    H ∈ R F Mo i := by
  refine ⟨hH, hK.2.imp (fun ⟨M, hM, hMe, hKM⟩ => ⟨M, hM, hMe, h.trans hKM⟩)
    (fun ⟨j, hj, g, hg⟩ => ⟨j, hj, g, h.trans hg⟩)⟩

include hF hP in
lemma R_conj {i : ℕ} {H : Subgroup G} (hH : H ∈ R F Mo i) (g : G) : conjugateBy g H ∈ R F Mo i := by
  refine ⟨hP H hH.1 g, hH.2.imp (fun ⟨M, hM, hMe, hKM⟩ => ⟨conjugateBy g M, maximal_cj hF hM g,
    by rw [card_conjugateBy]; exact hMe, conjugateBy_mono hKM⟩) (fun ⟨j, hj, g', hg⟩ => ⟨j, hj, g * g', ?_⟩)⟩
  rw [conjugateBy_mul]
  exact conjugateBy_mono hg

lemma R_succ {i : ℕ} (hi : i < k) {H : Subgroup G} :
    H ∈ R F Mo (i + 1) ↔ H ∈ R F Mo i ∨ (H ∈ famAbove F ⊥ ∧ ∃ g : G, H ≤ conjugateBy g (Mo ⟨i, hi⟩)) := by
  constructor
  · rintro ⟨hH, h | ⟨j, hj, g, hg⟩⟩
    · exact Or.inl ⟨hH, Or.inl h⟩
    · rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | hj
      · exact Or.inl ⟨hH, Or.inr ⟨j, hj, g, hg⟩⟩
      · have : j = ⟨i, hi⟩ := Fin.ext hj
        subst this
        exact Or.inr ⟨hH, g, hg⟩
  · rintro (⟨hH, h | ⟨j, hj, g, hg⟩⟩ | ⟨hH, g, hg⟩)
    · exact ⟨hH, Or.inl h⟩
    · exact ⟨hH, Or.inr ⟨j, Nat.lt_succ_of_lt hj, g, hg⟩⟩
    · exact ⟨hH, Or.inr ⟨⟨i, hi⟩, Nat.lt_succ_self i, g, hg⟩⟩

end R

/-- The sets `F'_i` of the statement (with `> 1`). -/
def Qi {k : ℕ} (Mo : Fin k → Subgroup G) (i : Fin k) : Set (Subgroup G) :=
  famAbove {H : Subgroup G | H ≤ Mo i ∧
    ((∃ M' : Subgroup G, Maximal (· ∈ F) M' ∧ Even (Nat.card M') ∧ H ≤ M') ∨
      ∃ j < i, ∃ g : G, H ≤ (Mo j).map (MulAut.conj g).toMonoidHom)} ⊥

lemma mem_Qi_iff {k : ℕ} {Mo : Fin k → Subgroup G} {i : ℕ} (hi : i < k) {H : Subgroup G}
    (hH : H ∈ famAbove F ⊥) :
    H ∈ Qi (F := F) Mo ⟨i, hi⟩ ↔ H ∈ R F Mo i ∧ H ≤ Mo ⟨i, hi⟩ := by
  constructor
  · rintro ⟨⟨hHM, h⟩, -⟩
    exact ⟨⟨hH, h.imp id fun ⟨j, hj, g, hg⟩ => ⟨j, hj, g, hg⟩⟩, hHM⟩
  · rintro ⟨⟨-, h⟩, hHM⟩
    exact ⟨⟨hHM, h.imp id fun ⟨j, hj, g, hg⟩ => ⟨j, hj, g, hg⟩⟩, hH.2⟩

/-! ### Step 2 -/

/-- The inductive statement: a potential on `R i`, and `R i` connected to `H₀`. -/
def Good {k : ℕ} (Mo : Fin k → Subgroup G) (H₀ : Subgroup G) (i : ℕ) : Prop :=
  (∃ π : Subgroup G → Aq (famAbove F ⊥) hP, IsPot (famAbove F ⊥) hP π (R F Mo i)) ∧
    ∀ H ∈ R F Mo i, vtx (famAbove F ⊥) hP H - vtx (famAbove F ⊥) hP H₀ ∈
      LinearMap.range (oD (famAbove F ⊥) hP 2)

include hF in
lemma good_zero (hC : HypCor57 F) (h1 : Hyp1 F) (hev : Even (Nat.card G)) {k : ℕ}
    (Mo : Fin k → Subgroup G) :
    ∃ H₀ ∈ famDiv F 2, Good hP Mo H₀ 0 := by
  classical
  obtain ⟨π₂, hπ₂, hconn₂, ⟨H₀, hH₀⟩⟩ := potp hF hP hC Nat.prime_two (even_iff_two_dvd.mp hev)
  have hR0 : ∀ H ∈ R F Mo 0, ∃ M, (Maximal (· ∈ F) M ∧ Even (Nat.card M)) ∧ H ≤ M := by
    rintro H ⟨-, ⟨M, hM, hMe, hHM⟩ | ⟨j, hj, -⟩⟩
    · exact ⟨M, ⟨hM, hMe⟩, hHM⟩
    · exact absurd hj (Nat.not_lt_zero _)
  let MH : Subgroup G → Subgroup G := fun H =>
    if h : ∃ M, (Maximal (· ∈ F) M ∧ Even (Nat.card M)) ∧ H ≤ M then h.choose else ⊤
  have hMH : ∀ H ∈ R F Mo 0, (Maximal (· ∈ F) (MH H) ∧ Even (Nat.card (MH H))) ∧ H ≤ MH H := by
    intro H hH
    have hex := hR0 H hH
    simp only [MH, dif_pos hex]
    exact hex.choose_spec
  refine ⟨H₀, hH₀, ⟨fun H => Γ hP π₂ H (MH H), ?_, ?_⟩, ?_⟩
  · intro H hH g hg
    obtain ⟨⟨hM, hMe⟩, hHM⟩ := hMH H hH
    obtain ⟨⟨hM', hMe'⟩, hHM'⟩ := hMH _ hg
    change Γ hP π₂ (conjugateBy g H) (MH (conjugateBy g H)) = Γ hP π₂ H (MH H)
    rw [gamma_indep hF hP hπ₂ h1 hg.1 hM' hMe' (maximal_cj hF hM g) (by rw [card_conjugateBy]; exact hMe)
      hHM' (conjugateBy_mono hHM)]
    exact Γ_conj hF hP hπ₂ hH.1 ⟨hM.1, even_iff_two_dvd.mp hMe⟩ g
  · intro H K hH hK hle
    obtain ⟨⟨hM, hMe⟩, hHM⟩ := hMH H hH
    obtain ⟨⟨hK', hKe⟩, hKM⟩ := hMH K hK
    change ε (famAbove F ⊥) hP H K = Γ hP π₂ K (MH K) - Γ hP π₂ H (MH H)
    rw [gamma_indep hF hP hπ₂ h1 hH.1 hM hMe hK' hKe hHM (hle.trans hKM)]
    unfold Γ
    have hMP := famDiv_sub Nat.prime_two (show MH K ∈ famDiv F 2 from ⟨hK'.1, even_iff_two_dvd.mp hKe⟩)
    rw [ε_tri hH.1 hK.1 hMP hle hKM]
    abel
  · intro H hH
    obtain ⟨⟨hM, hMe⟩, hHM⟩ := hMH H hH
    have hM2 : MH H ∈ famDiv F 2 := ⟨hM.1, even_iff_two_dvd.mp hMe⟩
    have := add_mem (conn_le (hP := hP) hH.1 (famDiv_sub Nat.prime_two hM2) hHM) (hconn₂ _ hM2 H₀ hH₀)
    rwa [sub_add_sub_cancel] at this

include hF in
lemma good_succ (hC : HypCor57 F) {k : ℕ} {Mo : Fin k → Subgroup G}
    (hMo : ∀ i, Maximal (· ∈ F) (Mo i)) {H₀ : Subgroup G} (hH₀ : H₀ ∈ famAbove F ⊥)
    {i : ℕ} (hi : i < k)
    (h2 : NerveOrbitImageConnected (famAbove F ⊥) hP (Qi (F := F) Mo ⟨i, hi⟩))
    (hgood : Good hP Mo H₀ i) : Good hP Mo H₀ (i + 1) := by
  classical
  obtain ⟨⟨π, hπ⟩, hconn⟩ := hgood
  set M := Mo ⟨i, hi⟩ with hMdef
  have hMF : M ∈ F := (hMo _).1
  have hMP : M ∈ famAbove F ⊥ :=
    ⟨hMF, bot_lt_iff_ne_bot.mpr (maximal_ne_bot (hMo _) hH₀.1 (bot_lt_iff_ne_bot.mp hH₀.2))⟩
  -- `κ H = π H + ε H M` is constant on `F'_i`
  obtain ⟨⟨L₀, hL₀P, hL₀Q⟩, hconst⟩ := const_of_image hP h2 (fun H => π H + ε (famAbove F ⊥) hP H M)
    (fun H K hH hK hHQ hKQ hlt => by
      obtain ⟨hHR, hHM⟩ := (mem_Qi_iff hi hH).mp hHQ
      obtain ⟨hKR, hKM⟩ := (mem_Qi_iff hi hK).mp hKQ
      change π H + ε (famAbove F ⊥) hP H M = π K + ε (famAbove F ⊥) hP K M
      rw [ε_tri hH hK hMP hlt.le hKM, hπ.2 H K hHR hKR hlt.le]
      abel)
    (fun H hH hHQ g hgQ => by
      obtain ⟨hHR, hHM⟩ := (mem_Qi_iff hi hH).mp hHQ
      obtain ⟨hgR, hgM⟩ := (mem_Qi_iff hi (hP H hH g)).mp hgQ
      change π (conjugateBy g H) + ε (famAbove F ⊥) hP (conjugateBy g H) M = π H + ε (famAbove F ⊥) hP H M
      rw [hπ.1 H hHR g hgR]
      congr 1
      have e1 : ε (famAbove F ⊥) hP (conjugateBy g H) M = ε (famAbove F ⊥) hP H (conjugateBy g⁻¹ M) := by
        rw [← ε_conj (hP H hH g) hMP g⁻¹, conjugateBy_inv_conjugateBy]
      have hHM' : H ≤ conjugateBy g⁻¹ M := by
        have := conjugateBy_mono (g := g⁻¹) hgM
        rwa [conjugateBy_inv_conjugateBy] at this
      rw [e1, ← eps_conj_indep' hF hP hC hH hMF hHM hHM'])
  have hL₀ := (mem_Qi_iff hi hL₀P).mp hL₀Q
  set c : Aq (famAbove F ⊥) hP := π L₀ + ε (famAbove F ⊥) hP L₀ M with hc
  -- the extension
  let gM : Subgroup G → G := fun H => if h : ∃ g : G, H ≤ conjugateBy g M then h.choose else 1
  let π' : Subgroup G → Aq (famAbove F ⊥) hP := fun H => if H ∈ R F Mo i then π H else c - ε (famAbove F ⊥) hP H (conjugateBy (gM H) M)
  have key : ∀ H ∈ famAbove F ⊥, ∀ g : G, H ≤ conjugateBy g M → π' H = c - ε (famAbove F ⊥) hP H (conjugateBy g M) := by
    intro H hH g hg
    by_cases hR : H ∈ R F Mo i
    · change (if H ∈ R F Mo i then π H else _) = _
      rw [if_pos hR]
      set L := conjugateBy g⁻¹ H
      have hLM : L ≤ M := by
        have := conjugateBy_mono (g := g⁻¹) hg
        rwa [conjugateBy_inv_conjugateBy] at this
      have hLP : L ∈ famAbove F ⊥ := hP H hH g⁻¹
      have hLR : L ∈ R F Mo i := R_conj hF hP hR g⁻¹
      have hLQ := (mem_Qi_iff hi hLP).mpr ⟨hLR, hLM⟩
      have hk := hconst L₀ L hL₀P hLP hL₀Q hLQ
      change π L₀ + ε (famAbove F ⊥) hP L₀ M = π L + ε (famAbove F ⊥) hP L M at hk
      rw [hc, hk, hπ.1 H hR g⁻¹ hLR]
      have : ε (famAbove F ⊥) hP L M = ε (famAbove F ⊥) hP H (conjugateBy g M) := by
        rw [← ε_conj hLP hMP g, conjugateBy_conjugateBy_inv]
      rw [this]
      abel
    · have hex : ∃ g : G, H ≤ conjugateBy g M := ⟨g, hg⟩
      change (if H ∈ R F Mo i then π H else c - ε (famAbove F ⊥) hP H (conjugateBy (gM H) M)) = _
      rw [if_neg hR]
      have hspec : H ≤ conjugateBy (gM H) M := by
        simp only [gM, dif_pos hex]
        exact hex.choose_spec
      rw [eps_conj_indep hF hP hC hH hMF hspec hg]
  have hπ'R : ∀ H ∈ R F Mo i, π' H = π H := fun H hH => if_pos hH
  refine ⟨⟨π', ?_, ?_⟩, ?_⟩
  · intro H hH g hg
    by_cases hR : H ∈ R F Mo i
    · rw [hπ'R _ hR, hπ'R _ (R_conj hF hP hR g)]
      exact hπ.1 H hR g (R_conj hF hP hR g)
    · obtain ⟨hHP, g₀, hg₀⟩ := ((R_succ hi).mp hH).resolve_left hR
      have h1 : conjugateBy g H ≤ conjugateBy (g * g₀) M := by rw [conjugateBy_mul]; exact conjugateBy_mono hg₀
      rw [key _ (hP H hHP g) _ h1, key H hHP g₀ hg₀, conjugateBy_mul, ε_conj hHP (hP M hMP g₀)]
  · intro H K hH hK hle
    have hHP : H ∈ famAbove F ⊥ := ((R_succ hi).mp hH).elim (·.1) (·.1)
    by_cases hKR : K ∈ R F Mo i
    · have hHR := R_down hHP hKR hle
      rw [hπ'R _ hKR, hπ'R _ hHR]
      exact hπ.2 H K hHR hKR hle
    · obtain ⟨hKP, g, hg⟩ := ((R_succ hi).mp hK).resolve_left hKR
      rw [key K hKP g hg, key H hHP g (hle.trans hg), ε_tri hHP hKP (hP M hMP g) hle hg]
      abel
  · intro H hH
    rcases (R_succ hi).mp hH with hR | ⟨hHP, g, hg⟩
    · exact hconn H hR
    · have a1 := conn_le (hP := hP) hHP (hP M hMP g) hg
      rw [vtx_conj hMP g] at a1
      have a2 := conn_le (hP := hP) hL₀P hMP hL₀.2
      have a3 := hconn L₀ hL₀.1
      have := add_mem (sub_mem a1 a2) a3
      convert this using 1
      abel

end Main

/-! ### The theorem -/

/-- **[OS02, Prop. 5.11]**, chain level. Let `|G|` be even and `F`
separating. Assume, for each even order maximal `M ∈ F` and each `x ∈ M` of odd prime order,
(1a) `|N_M(⟨x⟩)|` is even, or (1b) some `y ∈ M` of odd prime order has `|N_G(⟨x⟩) ∩ N_G(⟨y⟩)|`
and `|N_M(⟨y⟩)|` even. Let `M₀, …, M_{k-1}` (`Mo`) represent the conjugacy classes of odd order
maximal members, and `F'_i` the subgroups of `M_i` contained in an even order maximal member or
in a conjugate of some `M_j`, `j < i`; assume (2) the image of `Δ((F'_i)_{>1})` in
`Δ(F_{>1})/G` is connected and nonempty for each `i`. Then `Δ(F_{>1})/G` is connected with
`H₁ = 0`.

Here `N_M(⟨x⟩) = M ∩ N_G(⟨x⟩)`; "odd prime order" is `orderOf x` prime and odd; the indexing
of the classes is `Fin k` with its order (OS: `1, …, k`).

The first hypothesis (`Δ(F_{[p]})/G` connected with `H₁ = 0` for each prime `p ∣ |G|`) is
the conclusion of [OS02, Cor. 5.7] used in the proof. Here it is a hypothesis; in every use it
comes from `osCor57AcyclicPerm` (under `𝒰`) or is transferred via [OS02, Prop. 5.12]
(`osProp512Chain`, `𝓗` the subgroups of order `p`, `F_{≥𝓗} = F_{[p]}`).

**[OS02, Prop. 5.11], chain level.** -/
theorem osProp511Chain :
    ∀ (G : Type) [Group G] [Finite G] (F : Set (Subgroup G)), Even (Nat.card G) →
      IsSeparatingFamily F →
      (∀ p : ℕ, p.Prime → p ∣ Nat.card G → ∀ hQ : IsConjClosed (famDiv F p),
        NerveOrbitConnH1 (famDiv F p) hQ) →
      (∀ M : Subgroup G, Maximal (· ∈ F) M → Even (Nat.card M) →
        ∀ x ∈ M, (orderOf x).Prime → Odd (orderOf x) →
          Even (Nat.card ↥(M ⊓ Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G))) ∨
          ∃ y ∈ M, (orderOf y).Prime ∧ Odd (orderOf y) ∧
            Even (Nat.card ↥(Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G) ⊓
              Subgroup.normalizer ((Subgroup.zpowers y : Subgroup G) : Set G))) ∧
            Even (Nat.card ↥(M ⊓ Subgroup.normalizer ((Subgroup.zpowers y : Subgroup G) : Set G)))) →
      ∀ (k : ℕ) (Mo : Fin k → Subgroup G),
        (∀ i, Maximal (· ∈ F) (Mo i) ∧ Odd (Nat.card (Mo i))) →
        (∀ i j : Fin k, ∀ g : G, (Mo i).map (MulAut.conj g).toMonoidHom = Mo j → i = j) →
        (∀ M : Subgroup G, Maximal (· ∈ F) M → Odd (Nat.card M) →
          ∃ (i : Fin k) (g : G), (Mo i).map (MulAut.conj g).toMonoidHom = M) →
        ∀ hP : IsConjClosed (famAbove F ⊥),
        (∀ i : Fin k, NerveOrbitImageConnected (famAbove F ⊥) hP
          (famAbove {H : Subgroup G | H ≤ Mo i ∧
            ((∃ M' : Subgroup G, Maximal (· ∈ F) M' ∧ Even (Nat.card M') ∧ H ≤ M') ∨
              ∃ j < i, ∃ g : G, H ≤ (Mo j).map (MulAut.conj g).toMonoidHom)} ⊥)) →
        NerveOrbitConnH1 (famAbove F ⊥) hP := by
  intro G _ _ F hev hF hC h1 k Mo hMo _hdist hcover hP h2
  obtain ⟨H₀, hH₀, hg0⟩ := good_zero hF hP hC h1 hev Mo
  have hH₀P : H₀ ∈ famAbove F ⊥ := famDiv_sub Nat.prime_two hH₀
  have hgood : ∀ i ≤ k, Good hP Mo H₀ i := by
    intro i
    induction i with
    | zero => intro _; exact hg0
    | succ i ih =>
      intro hi
      exact good_succ hF hP hC (fun j => (hMo j).1) hH₀P (by omega) (h2 ⟨i, by omega⟩)
        (ih (by omega))
  obtain ⟨⟨π, hπ⟩, hconn⟩ := hgood k le_rfl
  have hRk : R F Mo k = famAbove F ⊥ := by
    ext H
    refine ⟨fun h => h.1, fun hH => ⟨hH, ?_⟩⟩
    have : Finite (Subgroup G) :=
      Finite.of_injective (fun H : Subgroup G => (H : Set G)) SetLike.coe_injective
    obtain ⟨M, hHM, hM⟩ := (Set.toFinite F).exists_le_maximal hH.1
    rcases Nat.even_or_odd (Nat.card M) with he | ho
    · exact Or.inl ⟨M, hM, he, hHM⟩
    · obtain ⟨j, g, hg⟩ := hcover M hM ho
      exact Or.inr ⟨j, j.2, g, by rw [show conjugateBy g (Mo j) = M from hg]; exact hHM⟩
  rw [hRk] at hπ hconn
  intro m hm
  interval_cases m
  · exact exact_zero_of_mem hH₀P
  · exact exact_one_of_conn hH₀P hconn
  · exact exact_two_of_pot hπ

end CDCompact.OS5.P511
