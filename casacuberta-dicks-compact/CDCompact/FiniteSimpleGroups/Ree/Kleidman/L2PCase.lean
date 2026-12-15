/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.Dispatch
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.L2PPSL
import CDCompact.Shared.GroupTheory.Subgroup.Commute

/-!
# `reeSocleL2PCase` — `²G₂(q)` has no subgroup `L₂(p^f)`, `p ≥ 7`, `p^f ≡ ±3 (mod 8)`

Let `ι : L₂(p^f) → G`
be injective, `u = upperRightHom 1`, `U = ι u` (order `p`).

* `case_torus` (case `p ∣ q ± s + 1`): `U` in Ward's torus `A` (cyclic, `C(U) = A`); the
  translations lie in `A`, so `f = 1`; `y ∈ N(A)`, `|N(A) : A| = 6`, so `y³ ∈ C(U)`, `o = 3`,
  `p = 13`, but `13 ∤ q² − q + 1`.
* `case_cent` (case `p ∤ q² − q + 1`): `U ∈ C(x₀) = ⟨x₀⟩ × L`; JT Theorem A gives `C(U) ≤ C(x₀)`;
  odd-order elements of `C(x₀)` normalizing `⟨U⟩` lie in one cyclic group (`exists_cyclic`, via
  `PSL2.normalizer_le_conj_of_cyclic` in `L ≅ L₂(q)`), so `f = 1`; the `⟨y⟩`-orbit of `x₀` consists
  of `o` involutions of `C(U)`, which generate an elementary abelian group (JT), so `o ≤ 7` and
  `p ∈ {11, 13, 29}`; an involution `c ∈ L` centralizing `U` gives `p ∣ |C_L(c)| = q + 1`;
  contradiction.
* `no_L2P` (abstract, from `ReeAx`, Ward's tori, cyclic tori, `ReeJTA`) and
  `reeSocleL2PCase`.
-/

open Subgroup (conjugateBy conjugateBy_mono mem_conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep CDCompact.ReeStdProof
open Matrix Matrix.ProjectiveSpecialLinearGroup
open scoped MatrixGroups Pointwise

namespace CDCompact.ReeKleidman.L2P

variable {G : Type} [Group G] {m : ℕ}

/-- Odd-order elements of `C(x₀) = ⟨x₀⟩ × L` lie in `L`. -/
lemma mem_L_of_odd (D : InvData G m) {c : G} (hc : c ∈ Subgroup.centralizer ({D.x₀} : Set G))
    (hodd : Odd (orderOf c)) : c ∈ D.L := by
  obtain ⟨l, hl, h | h⟩ := D.decomp hc
  · rw [h]; exact hl
  · exfalso
    obtain ⟨j, hj⟩ := hodd
    have hx2 : D.x₀ ^ 2 = 1 := by rw [← D.ord]; exact pow_orderOf_eq_one _
    have hcomm : Commute D.x₀ l := D.comm_L hl
    have h1 : c ^ orderOf c = 1 := pow_orderOf_eq_one c
    rw [hj, h, hcomm.mul_pow, pow_succ D.x₀, pow_mul, hx2, one_pow, one_mul] at h1
    apply D.not_mem
    rw [eq_inv_of_mul_eq_one_left h1]
    exact D.L.inv_mem (D.L.pow_mem hl _)

/-- **The cyclic group of step (c)–(d)**: for `1 ≠ U ∈ L` of order prime to `3`, the odd-order
elements of `C(x₀)` normalizing `⟨U⟩` lie in one cyclic subgroup. -/
lemma exists_cyclic (D : InvData G m) (hm : 1 ≤ m) {U : G} (hUL : U ∈ D.L) (hU1 : U ≠ 1)
    (hU3 : Nat.Coprime (orderOf U) 3) :
    ∃ Z : Subgroup G, IsCyclic Z ∧ ∀ z ∈ Subgroup.centralizer ({D.x₀} : Set G),
      Odd (orderOf z) → z ∈ Subgroup.normalizer (Subgroup.zpowers U : Set G) → z ∈ Z := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  set r := D.φ ⟨U, hUL⟩ with hr
  have hr1 : r ≠ 1 := by
    intro h
    apply hU1
    have := congrArg Subtype.val ((MulEquiv.map_eq_one_iff D.φ).mp h)
    simpa using this
  have hro : orderOf r = orderOf U := by rw [hr, MulEquiv.orderOf_eq, Subgroup.orderOf_mk]
  have hchar : ringChar (Fq m) = 3 := ringChar.eq (Fq m) 3
  have hcop : Nat.Coprime (orderOf r) (ringChar (Fq m)) := by rw [hro, hchar]; exact hU3
  set ψ : PSL(2, Fq m) →* G := D.L.subtype.comp D.φ.symm.toMonoidHom with hψdef
  have hψ : Function.Injective ψ := D.L.subtype_injective.comp D.φ.symm.injective
  have hψr : ψ r = U := by simp [ψ, r]
  have key : ∀ (H₀ H₁ : Subgroup PSL(2, Fq m)), H₀ ≤ H₁ → Nat.card H₁ = 2 * Nat.card H₀ →
      IsCyclic H₀ → ∀ g : PSL(2, Fq m),
      Subgroup.normalizer (Subgroup.zpowers r : Set PSL(2, Fq m)) ≤
        H₁.map (MulAut.conj g).toMonoidHom →
      ∃ Z : Subgroup G, IsCyclic Z ∧ ∀ z ∈ Subgroup.centralizer ({D.x₀} : Set G),
        Odd (orderOf z) → z ∈ Subgroup.normalizer (Subgroup.zpowers U : Set G) → z ∈ Z := by
    intro H₀ H₁ hle hc hcyc g hg
    obtain ⟨hZc, hodd⟩ := odd_image_cyclic ψ H₀ H₁ hle hc g
    refine ⟨_, hZc, ?_⟩
    intro z hz hzo hzN
    have hzL := mem_L_of_odd D hz hzo
    set w := D.φ ⟨z, hzL⟩
    have hψw : ψ w = z := by simp [ψ, w]
    have hwN : w ∈ Subgroup.normalizer (Subgroup.zpowers r : Set PSL(2, Fq m)) :=
      Subgroup.mem_normalizer_zpowers_of_injective ψ hψ (by rw [hψw, hψr]; exact hzN)
    have hwo : Odd (orderOf w) := by rw [← orderOf_injective ψ hψ w, hψw]; exact hzo
    have := hodd w (hg hwN) hwo
    rwa [hψw] at this
  rcases PSL2.normalizer_le_conj_of_cyclic (four_le_Fq hm) hr1 hcop with ⟨g, hg⟩ | ⟨g, hg⟩
  · exact key _ _ PSL2.splitTorus_le_monomial (PSL2.card_monomial (four_le_Fq hm))
      PSL2.isCyclic_splitTorus g hg
  · exact key _ _ PSL2.nonsplitTorus_le_normalizer PSL2.card_nonsplitNormalizer
      PSL2.isCyclic_nonsplitTorus g hg

/-- **Step (f)**: distinct involutions of `C(U)` (`1 ≠ U` of order prime to `6`) generate an
elementary abelian `2`-group, of order `≤ 8`; so there are at most `7` of them. -/
lemma card_invols_le (hA : ReeAx G m) (hJT : ReeJTA G) {U : G} (hU1 : U ≠ 1)
    (hcop : Nat.Coprime (orderOf U) 6) {n : ℕ} (s : Fin n → G) (hs : Function.Injective s)
    (hsC : ∀ i, s i ∈ Subgroup.centralizer ({U} : Set G)) (hs2 : ∀ i, orderOf (s i) = 2) :
    n + 1 ≤ 8 := by
  have := hA.finite
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set CU := Subgroup.centralizer ({U} : Set G)
  have hcentral : ∀ a ∈ CU, orderOf a = 2 → ∀ c ∈ CU, c * a = a * c := by
    intro a ha ha2 c hc
    have hUa : U ∈ Subgroup.centralizer ({a} : Set G) :=
      Subgroup.mem_centralizer_singleton_iff.mpr (Subgroup.mem_centralizer_singleton_iff.mp ha).symm
    have hle := hJT a ha2 U hUa hU1 hcop
    exact (Subgroup.mem_centralizer_singleton_iff.mp (hle hc)).eq
  set Ω := Subgroup.closure {a : G | a ∈ CU ∧ orderOf a = 2}
  have hΩZ : Ω ≤ CU ⊓ Subgroup.centralizer (CU : Set G) := by
    rw [Subgroup.closure_le]
    rintro a ⟨ha, ha2⟩
    exact ⟨ha, Subgroup.mem_centralizer_iff.mpr (hcentral a ha ha2)⟩
  have hsqΩ : ∀ y ∈ Ω, y ^ 2 = 1 := by
    intro y hy
    induction hy using Subgroup.closure_induction with
    | mem a ha => rw [← ha.2]; exact pow_orderOf_eq_one a
    | one => exact one_pow 2
    | mul a b ha hb iha ihb =>
      have hab : Commute a b :=
        (Subgroup.mem_centralizer_iff.mp (hΩZ hb).2 a (hΩZ ha).1)
      rw [hab.mul_pow, iha, ihb, one_mul]
    | inv a ha iha => rw [inv_pow, iha, inv_one]
  have hΩ2 : IsPGroup 2 Ω := fun y => ⟨1, Subtype.ext (by
    simp only [pow_one, Subgroup.coe_pow, OneMemClass.coe_one]; exact hsqΩ y y.2)⟩
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hΩ2
  have hdvd : Nat.card Ω ∣ Nat.card G := Subgroup.card_subgroup_dvd_card Ω
  have hk3 : k ≤ 3 := by
    by_contra hk4
    apply hA.not_sixteen_dvd
    refine Dvd.dvd.trans ?_ hdvd
    rw [hk, show (16 : ℕ) = 2 ^ 4 by norm_num]
    exact Nat.pow_dvd_pow 2 (by omega)
  have hΩ8 : Nat.card Ω ≤ 8 := by
    rw [hk]
    calc 2 ^ k ≤ 2 ^ 3 := Nat.pow_le_pow_right (by norm_num) hk3
      _ = 8 := by norm_num
  let inj : Option (Fin n) → Ω := fun o =>
    o.elim 1 (fun i => ⟨s i, Subgroup.subset_closure ⟨hsC i, hs2 i⟩⟩)
  have hs1 : ∀ i, s i ≠ 1 := fun i h => by
    have := hs2 i; rw [h, orderOf_one] at this; omega
  have hinj : Function.Injective inj := by
    rintro (_ | i) (_ | j) h
    · rfl
    · exact absurd (congrArg Subtype.val h).symm (hs1 j)
    · exact absurd (congrArg Subtype.val h) (hs1 i)
    · exact congrArg some (hs (congrArg Subtype.val h))
  have := Nat.card_le_card_of_injective inj hinj
  rw [Nat.card_eq_fintype_card, Fintype.card_option, Fintype.card_fin] at this
  omega

section Cases

variable {p f : ℕ} [hpF : Fact p.Prime] {F : Type*} [Field F] [Fintype F] [DecidableEq F]
  [CharP F p]

include hpF in
lemma basic (hp7 : 7 ≤ p) (ι : PSL(2, F) →* G) (hι : Function.Injective ι) :
    orderOf (ι (upperRightHom 1)) = p ∧ ι (upperRightHom 1) ≠ 1 ∧
      Nat.Coprime (orderOf (ι (upperRightHom 1))) 6 ∧ Odd p := by
  have hp := hpF.out
  have hUo : orderOf (ι (upperRightHom (1 : F))) = p := by
    rw [orderOf_injective ι hι, orderOf_upperRightHom_one hp]
  refine ⟨hUo, ?_, ?_, hp.odd_of_ne_two (by omega)⟩
  · intro h; rw [h, orderOf_one] at hUo; omega
  · rw [hUo, hp.coprime_iff_not_dvd]
    intro h; have := Nat.le_of_dvd (by norm_num) h; omega

include hpF in
/-- The element `Y = ι y` of step (1), transported to `G`. -/
lemma exists_Y (hp7 : 7 ≤ p) (h8 : p % 8 = 3 ∨ p % 8 = 5) (hF : Fintype.card F = p)
    (ι : PSL(2, F) →* G) (hι : Function.Injective ι) :
    ∃ o : ℕ, Odd o ∧ (p = 2 * o + 1 ∨ p = 4 * o + 1) ∧ 3 ≤ o ∧ ∃ Y : G,
      Y ∈ Subgroup.normalizer (Subgroup.zpowers (ι (upperRightHom 1)) : Set G) ∧
      orderOf Y = o ∧ ∀ k : ℕ, Y ^ k * ι (upperRightHom 1) = ι (upperRightHom 1) * Y ^ k →
        Y ^ k = 1 := by
  obtain ⟨o, ho, hpo, y, hyN, hyo, hyk⟩ := exists_y hpF.out hF h8
  refine ⟨o, ho, hpo, ?_, ι y, ?_, by rw [orderOf_injective ι hι, hyo], ?_⟩
  · obtain ⟨j, rfl⟩ := ho; rcases hpo with h | h <;> omega
  · have := Subgroup.le_normalizer_map ι (Subgroup.mem_map_of_mem ι hyN)
    rwa [MonoidHom.map_zpowers] at this
  · intro k hk
    have : ι (y ^ k * upperRightHom 1) = ι (upperRightHom 1 * y ^ k) := by
      rw [map_mul, map_mul, map_pow]; exact hk
    rw [← map_pow, hyk k (hι this), map_one]

include hpF in
/-- **Case `p ∣ q ± s + 1`** (Theorem A (2)). -/
theorem case_torus [Finite G] {A W : Subgroup G}
    (hC : ∀ x ∈ A, x ≠ 1 → Subgroup.centralizer {x} = A) (hW6 : Nat.card W = 6)
    (hn : Subgroup.normalizer (A : Set G) = A ⊔ W) (hAc : IsCyclic A) (h13 : ¬ 13 ∣ Nat.card A) (hp7 : 7 ≤ p)
    (h8 : p ^ f % 8 = 3 ∨ p ^ f % 8 = 5) (hf : 0 < f) (hF : Fintype.card F = p ^ f)
    (ι : PSL(2, F) →* G) (hι : Function.Injective ι) (hx : ι (upperRightHom 1) ∈ A) : False := by
  have hp := hpF.out
  obtain ⟨hUo, hU1, -, -⟩ := basic hp7 ι hι
  set U := ι (upperRightHom (1 : F))
  have hCA : Subgroup.centralizer {U} = A := hC U hx hU1
  have hunip : ∀ x : F, ι (upperRightHom x) ∈ A := by
    intro x
    rw [← hCA, Subgroup.mem_centralizer_singleton_iff]
    show ι (upperRightHom x) * U = U * ι (upperRightHom x)
    simp only [U, ← map_mul, ← AddChar.map_add_eq_mul, add_comm]
  have hFp : Fintype.card F = p :=
    card_eq_of_dvd hp hF hf (card_dvd_of_unipotent_le_cyclic ι hι A hunip)
  have h8' := (odd_and_mod_of_pow_mod h8).2
  obtain ⟨o, ho, hpo, ho3, Y, hYN, hYo, hYk⟩ := exists_Y hp7 h8' hFp ι hι
  have hYA : Y ∈ Subgroup.normalizer (A : Set G) := by
    rw [← hCA]; exact Subgroup.mem_normalizer_centralizer_of_mem_normalizer_zpowers hYN
  -- `Y = w a`, `w ∈ W`, `a ∈ A`
  have hWN : W ≤ Subgroup.normalizer (A : Set G) := hn ▸ le_sup_right
  have hset := Subgroup.coe_mul_of_left_le_normalizer_right W A hWN
  have hs : ((Subgroup.normalizer (A : Set G) : Subgroup G) : Set G) = (W : Set G) * (A : Set G) := by
    rw [hn, sup_comm, hset]
  have hYWA : Y ∈ (W : Set G) * (A : Set G) := by rw [← hs]; exact hYA
  obtain ⟨w, hw, a, ha, hwa⟩ := Set.mem_mul.mp hYWA
  obtain ⟨a', ha', h6⟩ := Subgroup.exists_mul_pow_eq_pow_mul_of_mem_normalizer (hWN hw) ha 6
  have hw6 : w ^ 6 = 1 := by
    rw [← hW6]; exact orderOf_dvd_iff_pow_eq_one.mp (Subgroup.orderOf_dvd_natCard W hw)
  have hY6 : Y ^ 6 ∈ A := by rw [← hwa, h6, hw6, one_mul]; exact ha'
  have hY3 : Y ^ 3 ∈ A := by
    obtain ⟨j, hj⟩ := ho
    have hYo1 : Y ^ o = 1 := hYo ▸ pow_orderOf_eq_one Y
    have e : Y ^ 3 = (Y ^ 6) ^ (j + 1) := by
      rw [← pow_mul, show 6 * (j + 1) = 3 * o + 3 by omega, pow_add, pow_mul', hYo1, one_pow,
        one_mul]
    rw [e]; exact A.pow_mem hY6 _
  rw [← hCA] at hY3
  have ho3' : o ∣ 3 := by
    rw [← hYo]
    exact orderOf_dvd_of_pow_eq_one (hYk 3 (Subgroup.mem_centralizer_singleton_iff.mp hY3).eq)
  have hoeq : o = 3 := le_antisymm (Nat.le_of_dvd (by norm_num) ho3') ho3
  subst hoeq
  have hp13 : p = 13 := p_eq_13_of_o_eq_3 hp7 h8' hpo
  apply h13
  rw [← hp13, ← hUo]
  exact Subgroup.orderOf_dvd_natCard A hx

include hpF in
/-- **Case `p ∤ q² − q + 1`** (Theorem A (3)), with `U ∈ C(x₀)`. -/
theorem case_cent (hA : ReeAx G m) (hJT : ReeJTA G) (D : InvData G m) (hp7 : 7 ≤ p)
    (h8 : p ^ f % 8 = 3 ∨ p ^ f % 8 = 5) (hf : 0 < f) (hF : Fintype.card F = p ^ f)
    (ι : PSL(2, F) →* G) (hι : Function.Injective ι)
    (hx : ι (upperRightHom 1) ∈ Subgroup.centralizer ({D.x₀} : Set G)) : False := by
  have := hA.finite
  have hp := hpF.out
  obtain ⟨hUo, hU1, hcop6, hpodd⟩ := basic hp7 ι hι
  set U := ι (upperRightHom (1 : F))
  have hcop3 : Nat.Coprime (orderOf U) 3 :=
    Nat.Coprime.coprime_dvd_right (by norm_num : 3 ∣ 6) hcop6
  have hUodd : Odd (orderOf U) := hUo ▸ hpodd
  have hCU : Subgroup.centralizer {U} ≤ Subgroup.centralizer {D.x₀} := hJT D.x₀ D.ord U hx hU1 hcop6
  have hUL : U ∈ D.L := mem_L_of_odd D hx hUodd
  obtain ⟨Z, hZc, hZ⟩ := exists_cyclic D hA.one_le hUL hU1 hcop3
  have hUZ : U ∈ Z := hZ U hx hUodd (Subgroup.le_normalizer (Subgroup.mem_zpowers U))
  have hcomm : ∀ z ∈ Subgroup.centralizer ({D.x₀} : Set G), Odd (orderOf z) →
      z ∈ Subgroup.normalizer (Subgroup.zpowers U : Set G) → z * U = U * z :=
    fun z hz hzo hzN => Subgroup.mul_comm_of_isCyclic hZc (hZ z hz hzo hzN) hUZ
  -- the translations lie in `Z`: `f = 1`
  have hunip : ∀ x : F, ι (upperRightHom x) ∈ Z := by
    intro x
    have hvU : ι (upperRightHom x) * U = U * ι (upperRightHom x) := by
      simp only [U, ← map_mul, ← AddChar.map_add_eq_mul, add_comm]
    have hvC : ι (upperRightHom x) ∈ Subgroup.centralizer ({D.x₀} : Set G) :=
      hCU (Subgroup.mem_centralizer_singleton_iff.mpr hvU)
    have hvodd : Odd (orderOf (ι (upperRightHom x))) :=
      Odd.of_dvd_nat hpodd (orderOf_dvd_of_pow_eq_one
        (by rw [← map_pow, upperRightHom_pow_p, map_one]))
    exact hZ _ hvC hvodd (Subgroup.mem_normalizer_zpowers_of_commute hvU)
  have hFp : Fintype.card F = p := card_eq_of_dvd hp hF hf (card_dvd_of_unipotent_le_cyclic ι hι Z hunip)
  have h8' := (odd_and_mod_of_pow_mod h8).2
  obtain ⟨o, ho, hpo, ho3, Y, hYN, hYo, hYk⟩ := exists_Y hp7 h8' hFp ι hι
  have hYC : ∀ k : ℕ, Y ^ k ∈ Subgroup.centralizer ({D.x₀} : Set G) → o ∣ k := by
    intro k hk
    have hodd : Odd (orderOf (Y ^ k)) := Odd.of_dvd_nat (hYo ▸ ho) (orderOf_pow_dvd k)
    have := hYk k (hcomm _ hk hodd (Subgroup.pow_mem _ hYN k))
    rw [← hYo]; exact orderOf_dvd_of_pow_eq_one this
  -- the orbit `s k = Y^k x₀ Y^{-k}`
  have hxU : D.x₀ ∈ Subgroup.centralizer ({U} : Set G) :=
    Subgroup.mem_centralizer_singleton_iff.mpr (Subgroup.mem_centralizer_singleton_iff.mp hx).symm
  let s : Fin o → G := fun k => Y ^ (k : ℕ) * D.x₀ * (Y ^ (k : ℕ))⁻¹
  have hsC : ∀ i, s i ∈ Subgroup.centralizer ({U} : Set G) :=
    fun i => Subgroup.conj_mem_centralizer_of_mem_normalizer_zpowers (Subgroup.pow_mem _ hYN _) hxU
  have hs2 : ∀ i, orderOf (s i) = 2 := fun i => by
    show orderOf (Y ^ (i : ℕ) * D.x₀ * (Y ^ (i : ℕ))⁻¹) = 2
    rw [orderOf_conj, D.ord]
  have hsinj : Function.Injective s := by
    have key : ∀ i j : Fin o, (i : ℕ) ≤ j → s i = s j → i = j := by
      intro i j hij h
      have e : Y ^ (j : ℕ) = Y ^ (i : ℕ) * Y ^ ((j : ℕ) - i) := by
        rw [← pow_add, Nat.add_sub_cancel' hij]
      have h' : Y ^ (i : ℕ) * D.x₀ * (Y ^ (i : ℕ))⁻¹ =
          Y ^ (i : ℕ) * Y ^ ((j : ℕ) - i) * D.x₀ * (Y ^ (i : ℕ) * Y ^ ((j : ℕ) - i))⁻¹ := by
        have := h; simp only [s] at this; rw [this, e]
      have hx' : D.x₀ = Y ^ ((j : ℕ) - i) * D.x₀ * (Y ^ ((j : ℕ) - i))⁻¹ := by
        calc D.x₀ = (Y ^ (i : ℕ))⁻¹ * (Y ^ (i : ℕ) * D.x₀ * (Y ^ (i : ℕ))⁻¹) * Y ^ (i : ℕ) := by
              group
          _ = (Y ^ (i : ℕ))⁻¹ * (Y ^ (i : ℕ) * Y ^ ((j : ℕ) - i) * D.x₀ *
                (Y ^ (i : ℕ) * Y ^ ((j : ℕ) - i))⁻¹) * Y ^ (i : ℕ) := by rw [h']
          _ = Y ^ ((j : ℕ) - i) * D.x₀ * (Y ^ ((j : ℕ) - i))⁻¹ := by group
      have hY : Y ^ ((j : ℕ) - i) ∈ Subgroup.centralizer ({D.x₀} : Set G) := by
        rw [Subgroup.mem_centralizer_singleton_iff]
        show Y ^ ((j : ℕ) - i) * D.x₀ = D.x₀ * Y ^ ((j : ℕ) - i)
        conv_rhs => rw [hx']
        group
      have hd := hYC _ hY
      have h0 : (j : ℕ) - i = 0 := Nat.eq_zero_of_dvd_of_lt hd (by omega)
      exact Fin.ext (by omega)
    intro i j h
    rcases le_total (i : ℕ) j with hij | hij
    · exact key i j hij h
    · exact (key j i hij h.symm).symm
  have hn := card_invols_le hA hJT hU1 hcop6 s hsinj hsC hs2
  have hp3 := p_cases_of_o_le hp hp7 h8' ho hpo (by omega)
  -- `t' = s 1 ≠ x₀`, and `t' = x₀^ε l` with `l ∈ L` an involution centralizing `U`
  have h1o : 1 < o := by omega
  have ht'x : s ⟨1, h1o⟩ ≠ D.x₀ := by
    intro h
    have h0 : s ⟨1, h1o⟩ = s ⟨0, by omega⟩ := by rw [h]; simp [s]
    have := congrArg Fin.val (hsinj h0)
    simp at this
  have ht'C : s ⟨1, h1o⟩ ∈ Subgroup.centralizer ({D.x₀} : Set G) := hCU (hsC _)
  have ht'2 := hs2 ⟨1, h1o⟩
  obtain ⟨l, hl, hcase⟩ := D.decomp ht'C
  have hlU : l ∈ Subgroup.centralizer ({U} : Set G) ∧ orderOf l = 2 := by
    rcases hcase with h | h
    · rw [← h]; exact ⟨hsC _, ht'2⟩
    · have hl' : l = D.x₀⁻¹ * s ⟨1, h1o⟩ := by rw [h]; group
      refine ⟨hl' ▸ Subgroup.mul_mem _ (Subgroup.inv_mem _ hxU) (hsC _), ?_⟩
      have hc : Commute D.x₀⁻¹ (s ⟨1, h1o⟩) :=
        (Subgroup.mem_centralizer_singleton_iff.mp ht'C).symm.inv_left
      have hx2 : D.x₀ ^ 2 = 1 := by rw [← D.ord]; exact pow_orderOf_eq_one _
      have ht2 : s ⟨1, h1o⟩ ^ 2 = 1 := by rw [← ht'2]; exact pow_orderOf_eq_one _
      have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
      refine orderOf_eq_prime ?_ ?_
      · rw [hl', hc.mul_pow, inv_pow, hx2, ht2, inv_one, one_mul]
      · intro hl1
        apply ht'x
        rw [h, hl1, mul_one]
  have hUl : U ∈ D.L ⊓ Subgroup.centralizer {l} :=
    ⟨hUL, Subgroup.mem_centralizer_singleton_iff.mpr
      (Subgroup.mem_centralizer_singleton_iff.mp hlU.1).symm⟩
  have hdvd : p ∣ rq m + 1 := by
    rw [← D.card_L_cent hl hlU.2, ← hUo]
    exact Subgroup.orderOf_dvd_natCard _ hUl
  exact not_dvd_three_pow_add_one (n := 2 * m + 1) ⟨m, rfl⟩ hp3 hdvd

include hpF in
/-- Sylow step of case (2): conjugate `U` into Ward's torus. -/
theorem torus_contra [Finite G] {N k : ℕ} (hTF : TorusFacts G N)
    (hcyc : ∀ A : Subgroup G, (∀ x ∈ A, ∀ y ∈ A, x * y = y * x) → Nat.card A = N → IsCyclic A)
    (h13 : ¬ 13 ∣ N) (hG : Nat.card G = N * k) (hpk : ¬ p ∣ k) (hp7 : 7 ≤ p)
    (h8 : p ^ f % 8 = 3 ∨ p ^ f % 8 = 5) (hf : 0 < f) (hF : Fintype.card F = p ^ f)
    (ι : PSL(2, F) →* G) (hι : Function.Injective ι) : False := by
  have hp := hpF.out
  obtain ⟨hUo, -, -, -⟩ := basic hp7 ι hι
  set U := ι (upperRightHom (1 : F))
  obtain ⟨A, W, hc, hN, hC, -, hW6, -, hn, -⟩ := hTF
  have hN0 : N ≠ 0 := by rw [← hN]; exact Nat.card_pos.ne'
  obtain ⟨S⟩ : Nonempty (Sylow p A) := inferInstance
  set R := (S : Subgroup A).map A.subtype
  have hR : Nat.card R = p ^ N.factorization p := by
    rw [Subgroup.card_map_of_injective A.subtype_injective, Sylow.card_eq_multiplicity, hN]
  have hUp : IsPGroup p (Subgroup.zpowers U) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hUo, pow_one])
  obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := p) (St := ⊤) (P := R)
    (Q := Subgroup.zpowers U) le_top
    (IsPGroup.of_card hR) (k := ordCompl[p] N * k)
    (by rw [Subgroup.card_top, hG, hR, ← mul_assoc, Nat.ordProj_mul_ordCompl_eq_self])
    (by
      intro hd
      rcases (Nat.Prime.dvd_mul hp).mp hd with h | h
      · exact Nat.not_dvd_ordCompl hp hN0 h
      · exact hpk h)
    hUp le_top
  have hUA : U ∈ conjugateBy g A :=
    (hg.trans (conjugateBy_mono (Subgroup.map_subtype_le _))) (Subgroup.mem_zpowers U)
  set ι' := (MulAut.conj g⁻¹).toMonoidHom.comp ι
  have hι' : Function.Injective ι' := (MulAut.conj g⁻¹).injective.comp hι
  have hx : ι' (upperRightHom 1) ∈ A := by
    have := mem_conjugateBy.mp hUA
    simpa [ι', U] using this
  exact case_torus hC hW6 hn (hcyc A hc hN) (hN ▸ h13) hp7 h8 hf hF ι' hι' hx

include hpF in
/-- **Theorem A (abstract form)**: a group with `ReeAx`, Ward's tori, cyclic tori and JT
Theorem A has no subgroup `L₂(p^f)`, `p ≥ 7`, `p^f ≡ ±3 (mod 8)`. -/
theorem no_L2P (hA : ReeAx G m)
    (hT : TorusFacts G (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1) ∧
      TorusFacts G (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1))
    (hcyc : ∀ A : Subgroup G, (∀ x ∈ A, ∀ y ∈ A, x * y = y * x) →
      (Nat.card A = 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1 ∨
        Nat.card A = 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) → IsCyclic A)
    (hJT : ReeJTA G) (hp7 : 7 ≤ p) (h8 : p ^ f % 8 = 3 ∨ p ^ f % 8 = 5) (hf : 0 < f)
    (hF : Fintype.card F = p ^ f) (ι : PSL(2, F) →* G) (hι : Function.Injective ι) : False := by
  have := hA.finite
  have hp := hpF.out
  obtain ⟨hUo, -, -, -⟩ := basic hp7 ι hι
  set U := ι (upperRightHom (1 : F))
  have hp3 : p ≠ 3 := by omega
  by_cases hqq : p ∣ qq m
  · have h13 : ¬ 13 ∣ qq m := thirteen_not_dvd_qq m
    rcases dvd_tor hp hqq with h1 | h1
    · exact torus_contra hT.1 (fun A hc hN => hcyc A hc (Or.inl hN))
        (fun h => h13 (h.trans ⟨_, qq_eq m⟩))
        (by rw [hA.card_G]; exact card_G_eq_plus m) (not_dvd_index_plus hp hqq h1)
        hp7 h8 hf hF ι hι
    · exact torus_contra hT.2 (fun A hc hN => hcyc A hc (Or.inr hN))
        (fun h => h13 (h.trans ⟨_, (qq_eq m).trans (mul_comm _ _)⟩))
        (by rw [hA.card_G]; exact card_G_eq_minus m) (not_dvd_index_minus hp hqq h1)
        hp7 h8 hf hF ι hι
  · set D := hA.invData
    set C := Subgroup.centralizer ({D.x₀} : Set G)
    have hq1 : 1 ≤ rq m := Nat.one_le_pow _ _ (by norm_num)
    have hGC : Nat.card G = Nat.card C * (rq m ^ 2 * qq m) := by
      rw [hA.card_G, D.card_C, card_G_eq_C_mul _ hq1]; rfl
    have hpk : ¬ p ∣ rq m ^ 2 * qq m := by
      intro hd
      rcases (Nat.Prime.dvd_mul hp).mp hd with h | h
      · rw [rq, ← pow_mul] at h
        exact hp3 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp (hp.dvd_of_dvd_pow h))
      · exact hqq h
    have hC0 : Nat.card C ≠ 0 := Nat.card_pos.ne'
    obtain ⟨S⟩ : Nonempty (Sylow p C) := inferInstance
    set R := (S : Subgroup C).map C.subtype
    have hR : Nat.card R = p ^ (Nat.card C).factorization p := by
      rw [Subgroup.card_map_of_injective C.subtype_injective, Sylow.card_eq_multiplicity]
    have hUp : IsPGroup p (Subgroup.zpowers U) :=
      IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hUo, pow_one])
    obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := p) (St := ⊤) (P := R)
      (Q := Subgroup.zpowers U) le_top
      (IsPGroup.of_card hR) (k := ordCompl[p] (Nat.card C) * (rq m ^ 2 * qq m))
      (by rw [Subgroup.card_top, hGC, hR, ← mul_assoc (p ^ _), Nat.ordProj_mul_ordCompl_eq_self])
      (by
        intro hd
        rcases (Nat.Prime.dvd_mul hp).mp hd with h | h
        · exact Nat.not_dvd_ordCompl hp hC0 h
        · exact hpk h)
      hUp le_top
    have hUC : U ∈ conjugateBy g C :=
      (hg.trans (conjugateBy_mono (Subgroup.map_subtype_le _))) (Subgroup.mem_zpowers U)
    set ι' := (MulAut.conj g⁻¹).toMonoidHom.comp ι
    have hι' : Function.Injective ι' := (MulAut.conj g⁻¹).injective.comp hι
    have hx : ι' (upperRightHom 1) ∈ C := by
      have := mem_conjugateBy.mp hUC
      simpa [ι', U] using this
    exact case_cent hA hJT D hp7 h8 hf hF ι' hι' hx

end Cases

end CDCompact.ReeKleidman.L2P

namespace CDCompact.ReeKleidman

open L2P in
/-- **No `L₂(p^f)` socle** — vacuous: `²G₂(q)` has no subgroup `≅ L₂(p^f)` with `p ≥ 7`
prime and `p^f ≡ ±3 (mod 8)`. -/
theorem reeSocleL2PCase :
    ∀ (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid) (M T : Subgroup (ReeGroup m hv)), IsCoatom M →
      Subgroup.IsNonLocalIn M → T ≤ M → (T.subgroupOf M).Normal → IsSimpleGroup T →
      Subgroup.centralizer (T : Set (ReeGroup m hv)) = ⊥ → M = Subgroup.normalizer (T : Set (ReeGroup m hv)) →
      ∀ (p f : ℕ) [Fact p.Prime], 7 ≤ p → 0 < f → (p ^ f % 8 = 3 ∨ p ^ f % 8 = 5) →
        p ^ f ∣ (rq m ^ 3 + 1) * (rq m - 1) →
        Nonempty (T ≃* PSL(2, GaloisField p f)) → IsReeSubfieldType m M := by
  intro m hv M T _ _ _ _ _ _ _ p f _ hp7 hf h8 _ he
  exfalso
  obtain ⟨e⟩ := he
  classical
  letI : Fintype (GaloisField p f) := Fintype.ofFinite _
  have hF : Fintype.card (GaloisField p f) = p ^ f := by
    rw [Fintype.card_eq_nat_card, GaloisField.card p f hf.ne']
  exact no_L2P (reeAx m hv) (reeTorusFacts m hv) (fun A hA hN => reeCyclicToriExt m hv A hA hN)
    (reeJTA m hv) hp7 h8 hf hF (T.subtype.comp e.symm.toMonoidHom)
    (T.subtype_injective.comp e.symm.injective)

end CDCompact.ReeKleidman
