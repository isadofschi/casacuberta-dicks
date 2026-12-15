/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.L28Rep
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.Dispatch
import CDCompact.FiniteSimpleGroups.Ree.Rep.HullBase
import CDCompact.FiniteSimpleGroups.PSL2.Intersections

/-!
# `T ≅ L₂(8)` ⇒ `N(T) ≅ PΓL₂(8)` (`reeSocleL28Case`)

Design (Lean files `L28Key` (matrix Key Lemma), `L28Rep` (the
`7`-dimensional representation, `key_group`), this file (group theory)).

Work in Axiom's `Γ = reeGamma K a`, `|K| = 3^(2a+1)`, `a ≥ 1`, with the prime-field generators
`x = (u₀, n, u₁)` (`L28.xg`), `D = ⟨u₀, n⟩` (`|D| = 504`), `H = ⟨u₀, n, u₁⟩`,
`E = ⟨e₁, e₂, e₃⟩` (`|E| = 8`, the words of `Eight.lean`), `f = wX x lf` (order `7`, normalizes
`E`), `w = wX x lw`.
1. `|E| = 8`, `E ≤ D`, `N(E) ≤ H` (`|N(E)| = 168`, as in `Eight.lean`), `H ≤ N(D)`,
   `|H| = 1512` (`card_H`: `H` is the same permutation group for every `K`; for `K = 𝔽₃`,
   `H = ²G₂(3)` by Axiom's `small_Ree_three_derived_simple`).
2. `N(D) ≤ H` (Frattini: `E` is a Sylow `2` of `D`); so `|N(D)| = 1512` (`card_nrm_D`).
3. (`eq_D_of_le`) If `T ≅ L₂(8)` and `E ≤ T`: `|T ⊓ N(E)| ≥ 56` (Borel of `L₂(8)`), which has index
   `≤ 3` in `N(E)`, so `f ∈ T`. In `L₂(8)` (`psl8_inv_three`) there are an involution `s` inverting
   `f` and `e ∈ E` with `(es)³ = 1` (conjugate `f` into the split torus, `E` onto the unipotent
   group; `s = weyl`, `e = [[1,1],[0,1]]`). `e ≠ 1`; conjugating by a power of `f` (which permutes
   `E^#` transitively) makes `e = n`. The Key Lemma (`key_group`) gives `s = f²w`, so `w ∈ T`, and
   `u₀ = w n f²` gives `D ≤ T`, `T = D`.
4. Every `T ≅ L₂(8)` is conjugate to one containing `E` (Sylow), so `|N(T)| = 1512`; with
   `C(T) = 1` this is `ReePGaml28`, row `j = 0` of `IsReeSubfieldType`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mul conjugateBy_one conj_mem_conjugateBy isPGroup_conjugateBy mem_conjugateBy normalizer_conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep CDCompact.ReeStdProof
open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree
open scoped MatrixGroups

namespace CDCompact.ReeKleidman.L28

open CDCompact.ReeKleidman.EightWords

local notation "F8" => GaloisField 2 3

/-! ### `L₂(8)` -/

section PSL

open Matrix.ProjectiveSpecialLinearGroup in
lemma upper_weyl_cube (F : Type*) [Field F] [Fintype F] [DecidableEq F] (h2 : (2 : F) = 0) :
    (upperRightHom (R := F) 1 * PSL2.weyl F) ^ 3 = 1 := by
  have hm : (-1 : F) = 1 := by linear_combination -h2
  rw [upperRightHom_apply, PSL2.weyl, ← QuotientGroup.mk_mul, ← QuotientGroup.mk_pow,
    ← QuotientGroup.mk_one]
  congr 1
  ext i j
  rw [_root_.Matrix.SpecialLinearGroup.coe_pow, _root_.Matrix.SpecialLinearGroup.coe_mul,
    pow_succ, pow_succ, pow_one]
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.SpecialLinearGroup.transvection, PSL2.weylSL, Matrix.mul_apply,
      Fin.sum_univ_two, Matrix.transvection, hm] <;> linear_combination h2

/-- In `L₂(8)`: for `x` of order `7` normalizing a subgroup `P` of order `8`, there are an
involution `s` inverting `x` and `e ∈ P` with `(es)³ = 1`. -/
theorem psl8_inv_three (x : PSL(2, F8)) (P : Subgroup PSL(2, F8)) (hP : Nat.card P = 8)
    (hx : x ∈ Subgroup.normalizer P) (hx7 : orderOf x = 7) :
    ∃ s e : PSL(2, F8), s * s = 1 ∧ s * x * s⁻¹ = x⁻¹ ∧ e ∈ P ∧ (e * s) ^ 3 = 1 := by
  classical
  let _ : Fintype F8 := Fintype.ofFinite _
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have hF : Fintype.card F8 = 8 := by rw [Fintype.card_eq_nat_card, card_F8]
  have h2 : ringChar F8 = 2 := GaloisField.ringChar_eq 2 3
  have h2' : (2 : F8) = 0 := by
    have : CharP F8 2 := ringChar.of_eq h2
    exact_mod_cast CharP.cast_eq_zero F8 2
  have hU : Nat.card (PSL2.unipotent F8) = 8 := by rw [PSL2.card_unipotent, hF]
  have hB : Nat.card (PSL2.borel F8) = 56 := by rw [PSL2.Inter.card_borel₂ h2, hF]
  have hA : Nat.card (PSL2.splitTorus F8) = 7 := by rw [PSL2.Inter.card_splitTorus₂ h2, hF]
  -- `P = k U k⁻¹`
  obtain ⟨k, -, hk⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := 2) (St := ⊤) (P := PSL2.unipotent F8)
    (Q := P) le_top (IsPGroup.of_card (n := 3) (by rw [hU]; norm_num)) (k := 63)
    (by rw [Subgroup.card_top, card_psl8, hU]) (by norm_num)
    (IsPGroup.of_card (n := 3) (by rw [hP]; norm_num)) le_top
  have hPk : P = conjugateBy k (PSL2.unipotent F8) :=
    Subgroup.eq_of_le_of_card_ge hk (by rw [card_conjugateBy, hU, hP])
  have hxB : k⁻¹ * x * k ∈ PSL2.borel F8 := by
    have h1 : x ∈ conjugateBy k (Subgroup.normalizer (PSL2.unipotent F8)) := by rw [← normalizer_conjugateBy, ← hPk]; exact hx
    rw [mem_conjugateBy] at h1
    rw [← PSL2.normalizer_unipotent]
    exact h1
  set x' := k⁻¹ * x * k with hx'def
  have hx'7 : orderOf x' = 7 := by
    have := orderOf_conj k⁻¹ x
    rw [inv_inv] at this
    exact this.trans hx7
  obtain ⟨b, hb, hbA⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := 7) (St := PSL2.borel F8)
    (P := PSL2.splitTorus F8) (Q := Subgroup.zpowers x') PSL2.splitTorus_le_borel
    (IsPGroup.of_card (n := 1) (by rw [hA]; norm_num)) (k := 8) (by rw [hB, hA]) (by norm_num)
    (IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hx'7]; norm_num))
    ((Subgroup.zpowers_le).2 hxB)
  have hx''A : b⁻¹ * x' * b ∈ PSL2.splitTorus F8 := by
    have := hbA (Subgroup.mem_zpowers x')
    rw [mem_conjugateBy] at this
    exact this
  set g := k * b
  have hxg : x = g * (b⁻¹ * x' * b) * g⁻¹ := by simp only [g, hx'def]; group
  refine ⟨g * PSL2.weyl F8 * g⁻¹,
    g * Matrix.ProjectiveSpecialLinearGroup.upperRightHom (R := F8) 1 * g⁻¹, ?_, ?_, ?_, ?_⟩
  · calc g * PSL2.weyl F8 * g⁻¹ * (g * PSL2.weyl F8 * g⁻¹)
        = g * (PSL2.weyl F8 * PSL2.weyl F8) * g⁻¹ := by group
      _ = 1 := by rw [PSL2.weyl_mul_self]; group
  · have hw := PSL2.weyl_conj_of_mem_splitTorus hx''A
    rw [hxg]
    calc g * PSL2.weyl F8 * g⁻¹ * (g * (b⁻¹ * x' * b) * g⁻¹) * (g * PSL2.weyl F8 * g⁻¹)⁻¹
        = g * (PSL2.weyl F8 * (b⁻¹ * x' * b) * (PSL2.weyl F8)⁻¹) * g⁻¹ := by group
      _ = (g * (b⁻¹ * x' * b) * g⁻¹)⁻¹ := by rw [hw]; group
  · rw [hPk, mem_conjugateBy]
    have hu := PSL2.conj_mem_unipotent hb (PSL2.upperRightHom_mem_unipotent (F := F8) 1)
    convert hu using 1
    simp only [g]; group
  · have h3 := upper_weyl_cube F8 h2'
    calc (g * Matrix.ProjectiveSpecialLinearGroup.upperRightHom (R := F8) 1 * g⁻¹ *
          (g * PSL2.weyl F8 * g⁻¹)) ^ 3
        = MulAut.conj g ((Matrix.ProjectiveSpecialLinearGroup.upperRightHom (R := F8) 1 *
            PSL2.weyl F8) ^ 3) := by
          rw [map_pow, MulAut.conj_apply]; congr 1; group
      _ = 1 := by rw [h3, map_one]

end PSL

/-! ### Words -/

/-- The eight elements of `E` as words: `Ew j = e₁^{j₀} e₂^{j₁} e₃^{j₂}`. -/
def Ew : Fin 8 → List (Fin 3) :=
  ![[], l1, l2, l1 ++ l2, l3, l1 ++ l3, l2 ++ l3, l1 ++ l2 ++ l3]

/-- Bitwise xor on `Fin 8`. -/
def xor8 (i j : Fin 8) : Fin 8 := ⟨(i.val ^^^ j.val) % 8, Nat.mod_lt _ (by norm_num)⟩

lemma Ew_mul : ∀ i j : Fin 8, wC (Ew i ++ Ew j) = wC (Ew (xor8 i j)) := by decide +kernel

lemma Ew_ne : ∀ i j : Fin 8, i ≠ j → wC (Ew i) ≠ wC (Ew j) := by decide +kernel

/-- `f` conjugates the generators of `E` into `E`. -/
lemma f_conj_E : ∀ i : Fin 3, ∃ k : Fin 8, wC (lf ++ ![l1, l2, l3] i) = wC (Ew k ++ lf) := by
  decide +kernel

/-- `y = u₁` conjugates the generators of `E` into `E`. -/
lemma y_conj_E : ∀ i : Fin 3, ∃ k : Fin 8, wC (ly ++ ![l1, l2, l3] i) = wC (Ew k ++ ly) := by
  decide +kernel

/-- `f` permutes `E^#` transitively: `fⁱ e f⁻ⁱ = n`. -/
lemma f_trans : ∀ j : Fin 8, j ≠ 0 → ∃ i : Fin 7,
    wC (List.flatten (List.replicate i lf) ++ Ew j) =
      wC ([1] ++ List.flatten (List.replicate i lf)) := by
  decide +kernel

/-- `e₂`, `e₃` as words in `u₀, n`. -/
def l2D : List (Fin 3) := [0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 0, 1, 0, 1, 0, 1, 0, 1]
def l3D : List (Fin 3) := [0, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0]

lemma l2D_eq : wC l2D = wC l2 := by decide +kernel
lemma l3D_eq : wC l3D = wC l3 := by decide +kernel
lemma u0_eq : wC [0] = wC (lw ++ [1] ++ lf ++ lf) := by decide +kernel
lemma ff_ne : wC (lf ++ lf) ≠ wC [] := by decide +kernel
lemma lf_ne : wC lf ≠ wC [] := by decide +kernel
lemma ly_ne : wC ly ≠ wC [] := by decide +kernel
lemma lf_seven : wC (List.flatten (List.replicate 7 lf)) = wC [] := by decide +kernel
lemma ly_three : wC (List.flatten (List.replicate 3 ly)) = wC [] := by decide +kernel

/-! ### Axiom's `²G₂(K)` -/

section Gamma

variable (K : Type) [Field K] [Finite K] [CharP K ReeTag.G2.prime] (a : ℕ)

/-- `E = ⟨e₁, e₂, e₃⟩`. -/
noncomputable def eE : Subgroup (ReeTag.G2.reeGamma K a) :=
  Subgroup.closure {wX (xg K a) l1, wX (xg K a) l2, wX (xg K a) l3}

/-- `D = ⟨u₀, n⟩ ≅ L₂(8)`. -/
noncomputable def dD : Subgroup (ReeTag.G2.reeGamma K a) := Subgroup.closure {xg K a 0, xg K a 1}

/-- `H = ⟨u₀, n, u₁⟩`. -/
noncomputable def hH : Subgroup (ReeTag.G2.reeGamma K a) := Subgroup.closure (Set.range (xg K a))

lemma rel {l₁ l₂ : List (Fin 3)} (h : wC l₁ = wC l₂) : wX (xg K a) l₁ = wX (xg K a) l₂ :=
  (xg_eq_iff K a l₁ l₂).2 h

lemma gen_mem_E (i : Fin 3) : wX (xg K a) (![l1, l2, l3] i) ∈ eE K a := by
  apply Subgroup.subset_closure
  fin_cases i <;> simp

lemma Ew_mem (j : Fin 8) : wX (xg K a) (Ew j) ∈ eE K a := by
  have h1 := gen_mem_E K a 0
  have h2 := gen_mem_E K a 1
  have h3 := gen_mem_E K a 2
  simp only [Fin.isValue, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons] at h1 h2 h3
  have h12 := (eE K a).mul_mem h1 h2
  have h13 := (eE K a).mul_mem h1 h3
  have h23 := (eE K a).mul_mem h2 h3
  have h123 := (eE K a).mul_mem h12 h3
  rw [← wX_append] at h12 h13 h23 h123
  rw [← wX_append] at h123
  fin_cases j
  · exact (eE K a).one_mem
  · exact h1
  · exact h2
  · exact h12
  · exact h3
  · exact h13
  · exact h23
  · exact h123

lemma mem_E {e : ReeTag.G2.reeGamma K a} (he : e ∈ eE K a) : ∃ j, e = wX (xg K a) (Ew j) := by
  induction he using Subgroup.closure_induction with
  | mem y hy =>
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hy
    rcases hy with rfl | rfl | rfl
    · exact ⟨1, rfl⟩
    · exact ⟨2, rfl⟩
    · exact ⟨4, rfl⟩
  | one => exact ⟨0, rfl⟩
  | mul y z _ _ hy hz =>
    obtain ⟨i, rfl⟩ := hy
    obtain ⟨j, rfl⟩ := hz
    exact ⟨xor8 i j, by rw [← wX_append, rel K a (Ew_mul i j)]⟩
  | inv y _ hy =>
    obtain ⟨i, rfl⟩ := hy
    refine ⟨i, inv_eq_of_mul_eq_one_right ?_⟩
    rw [← wX_append, rel K a (Ew_mul i i)]
    have hxx : ∀ i : Fin 8, xor8 i i = 0 := by decide
    rw [hxx i]; rfl

lemma card_E : Nat.card (eE K a) = 8 := by
  let v : Fin 8 → eE K a := fun j => ⟨_, Ew_mem K a j⟩
  have hv : Function.Bijective v := by
    refine ⟨fun i j hij => ?_, fun y => ?_⟩
    · by_contra hne
      exact Ew_ne i j hne ((xg_eq_iff K a _ _).1 (congrArg Subtype.val hij))
    · obtain ⟨j, hj⟩ := mem_E K a y.2
      exact ⟨j, Subtype.ext hj.symm⟩
  rw [← Nat.card_congr (Equiv.ofBijective v hv), Nat.card_eq_fintype_card, Fintype.card_fin]

lemma isPGroup_E : IsPGroup 2 (eE K a) :=
  IsPGroup.of_card (n := 3) (by rw [card_E]; norm_num)

lemma wX_mem_D : ∀ l : List (Fin 3), (∀ i ∈ l, i ≠ 2) → wX (xg K a) l ∈ dD K a
  | [] => fun _ => by rw [wX_nil]; exact (dD K a).one_mem
  | i :: l => fun h => by
    rw [wX_cons]
    refine (dD K a).mul_mem ?_ (wX_mem_D l fun j hj => h j (List.mem_cons_of_mem _ hj))
    have hi := h i List.mem_cons_self
    apply Subgroup.subset_closure
    fin_cases i
    · simp
    · simp
    · exact absurd rfl hi

lemma E_le_D : eE K a ≤ dD K a := by
  rw [eE, Subgroup.closure_le]
  intro y hy
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hy
  rcases hy with rfl | rfl | rfl
  · exact wX_mem_D K a l1 (by decide)
  · rw [← rel K a l2D_eq]; exact wX_mem_D K a l2D (by decide)
  · rw [← rel K a l3D_eq]; exact wX_mem_D K a l3D (by decide)

lemma f_mem_D : wX (xg K a) lf ∈ dD K a := wX_mem_D K a lf (by decide)

lemma D_le_H : dD K a ≤ hH K a := Subgroup.closure_mono (by
  intro y hy
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hy
  rcases hy with rfl | rfl
  · exact ⟨0, rfl⟩
  · exact ⟨1, rfl⟩)

lemma wX_mem_H (l : List (Fin 3)) : wX (xg K a) l ∈ hH K a :=
  wX_mem (xg K a) (H := hH K a) (fun i => Subgroup.subset_closure ⟨i, rfl⟩) l

lemma Dmap : (dD K a).map (ReeTag.G2.reeGamma K a).subtype =
    Subgroup.closure {ReeTag.g2U₀ K, canonicalRep (coxeterSystem ReeTag.G2.tag) K w0} := by
  rw [dD, MonoidHom.map_closure, Set.image_pair]
  rfl

lemma card_D : Nat.card (dD K a) = 504 := by
  rw [← Subgroup.card_map_of_injective (Subgroup.subtype_injective _), Dmap]
  obtain ⟨e⟩ := nonempty_srD_mulEquiv (K := K) hw0
  exact (Nat.card_congr e.toEquiv).trans card_srP

lemma H_le_nrm_D [Finite (ReeTag.G2.reeGamma K a)] : hH K a ≤ Subgroup.normalizer (dD K a) := by
  obtain ⟨hc0, hcn, -⟩ := srD_u1 (K := K) hw0
  rw [hH, Subgroup.closure_le]
  rintro _ ⟨i, rfl⟩
  fin_cases i
  · exact Subgroup.le_normalizer (Subgroup.subset_closure (by simp))
  · exact Subgroup.le_normalizer (Subgroup.subset_closure (by simp))
  · apply mem_nrm_closure
    intro y hy
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hy
    rw [← Subgroup.mem_map_iff_mem (Subgroup.subtype_injective _)]
    change _ ∈ (dD K a).map _
    rw [Dmap]
    rcases hy with rfl | rfl
    · exact hc0
    · exact hcn

lemma u1_not_mem_D : xg K a 2 ∉ dD K a := by
  obtain ⟨-, -, hu⟩ := srD_u1 (K := K) hw0
  intro h
  apply hu
  have := (Subgroup.mem_map_iff_mem (Subgroup.subtype_injective (ReeTag.G2.reeGamma K a))).2 h
  rw [Dmap] at this
  exact this

/-- `|H|` does not depend on `K`: `H` is the permutation group `⟨σ₀, σ_N, σ₁⟩`. -/
lemma card_H_eq_perm : Nat.card (hH K a) = Nat.card (Subgroup.closure (Set.range gP)) := by
  let q : Fin 3 → srGraph K := ![⟨_, srGraph_u0 K⟩, ⟨_, srGraph_n K hw0⟩, ⟨_, srGraph_u1 K⟩]
  set C := Subgroup.closure (Set.range q)
  have h1 : C.map (srFst K) = (hH K a).map (ReeTag.G2.reeGamma K a).subtype := by
    rw [hH, MonoidHom.map_closure, MonoidHom.map_closure, ← Set.range_comp, ← Set.range_comp]
    congr 2
    funext i
    fin_cases i <;> rfl
  have h2 : C.map (srSnd K) = Subgroup.closure (Set.range gP) := by
    rw [MonoidHom.map_closure, ← Set.range_comp]
    congr 2
    funext i
    fin_cases i <;> rfl
  rw [← Subgroup.card_map_of_injective (Subgroup.subtype_injective _), ← h1,
    Subgroup.card_map_of_injective (srFst_injective K),
    ← Subgroup.card_map_of_injective (srSnd_injective K), h2]

end Gamma

/-- `|⟨σ₀, σ_N, σ₁⟩| = 1512`: over `𝔽₃` it is `H = ²G₂(3)`. -/
lemma card_perm_H : Nat.card (Subgroup.closure (Set.range gP)) = 1512 := by
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  haveI : CharP (ZMod 3) ReeTag.G2.prime := ZMod.charP 3
  rw [← card_H_eq_perm (ZMod 3) 0]
  obtain ⟨hΓ, -⟩ := small_Ree_three_derived_simple (ZMod 3) (Nat.card_zmod 3) w0 hw0
  have hdvd : Nat.card (hH (ZMod 3) 0) ∣ 1512 := hΓ ▸ Subgroup.card_subgroup_dvd_card _
  have hD : 504 ∣ Nat.card (hH (ZMod 3) 0) :=
    card_D (ZMod 3) 0 ▸ Subgroup.card_dvd_of_le (D_le_H (ZMod 3) 0)
  obtain ⟨c, hc⟩ := hD
  have hc3 : c ∣ 3 := by
    rw [hc, show (1512 : ℕ) = 504 * 3 by norm_num] at hdvd
    exact Nat.dvd_of_mul_dvd_mul_left (by norm_num) hdvd
  rcases (Nat.dvd_prime Nat.prime_three).1 hc3 with rfl | rfl
  · exfalso
    apply u1_not_mem_D (ZMod 3) 0
    have : dD (ZMod 3) 0 = hH (ZMod 3) 0 :=
      Subgroup.eq_of_le_of_card_ge (D_le_H _ _) (by rw [hc, card_D])
    rw [this]
    exact Subgroup.subset_closure ⟨2, rfl⟩
  · rw [hc]

/-! ### `N(D)` and the identification `T = D` -/

section Main

variable {K : Type} [Field K] [Finite K] [CharP K ReeTag.G2.prime] {a : ℕ}

lemma conj_mem_E (l : List (Fin 3)) (hl : ∀ i : Fin 3, ∃ k : Fin 8,
    wC (l ++ ![l1, l2, l3] i) = wC (Ew k ++ l)) :
    ∀ i : Fin 3, wX (xg K a) l * wX (xg K a) (![l1, l2, l3] i) * (wX (xg K a) l)⁻¹ ∈ eE K a := by
  intro i
  obtain ⟨k, hk⟩ := hl i
  rw [← wX_append, rel K a hk, wX_append, mul_inv_cancel_right]
  exact Ew_mem K a k

lemma nrm_E_of (l : List (Fin 3)) (hl : ∀ i : Fin 3, ∃ k : Fin 8,
    wC (l ++ ![l1, l2, l3] i) = wC (Ew k ++ l)) [Finite (ReeTag.G2.reeGamma K a)] :
    wX (xg K a) l ∈ Subgroup.normalizer (eE K a) := by
  apply mem_nrm_closure
  intro y hy
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hy
  rcases hy with rfl | rfl | rfl
  · exact conj_mem_E l hl 0
  · exact conj_mem_E l hl 1
  · exact conj_mem_E l hl 2

lemma orderOf_f : orderOf (wX (xg K a) lf) = 7 := by
  haveI : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  refine orderOf_eq_prime ?_ ?_
  · rw [← wX_replicate, ← wX_nil (xg K a)]; exact rel K a lf_seven
  · intro h
    rw [← wX_nil (xg K a)] at h
    exact lf_ne ((xg_eq_iff K a _ _).1 h)

lemma orderOf_y : orderOf (wX (xg K a) ly) = 3 := by
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  refine orderOf_eq_prime ?_ ?_
  · rw [← wX_replicate, ← wX_nil (xg K a)]; exact rel K a ly_three
  · intro h
    rw [← wX_nil (xg K a)] at h
    exact ly_ne ((xg_eq_iff K a _ _).1 h)

/-- `N(E) ≤ H` (`|N(E)| = 168`). -/
lemma nrm_E_le_H (hA : ReeAx (ReeTag.G2.reeGamma K a) a) : Subgroup.normalizer (eE K a) ≤ hH K a := by
  have := hA.finite
  set N := Subgroup.normalizer (eE K a : Set (ReeTag.G2.reeGamma K a))
  have hN : Nat.card N = 168 := card_nrm_eight hA _ (card_E K a)
  set W := N ⊓ hH K a
  have hEW : eE K a ≤ W := le_inf Subgroup.le_normalizer ((E_le_D K a).trans (D_le_H K a))
  have h8 : 8 ∣ Nat.card W := card_E K a ▸ Subgroup.card_dvd_of_le hEW
  have h7 : 7 ∣ Nat.card W := (orderOf_f (K := K) (a := a)) ▸ Subgroup.orderOf_dvd_natCard W
    ⟨nrm_E_of lf f_conj_E, wX_mem_H K a lf⟩
  have h3 : 3 ∣ Nat.card W := (orderOf_y (K := K) (a := a)) ▸ Subgroup.orderOf_dvd_natCard W
    ⟨nrm_E_of ly y_conj_E, wX_mem_H K a ly⟩
  have hWle : Nat.card W ≤ 168 := hN ▸ Subgroup.card_le_of_le inf_le_left
  have hWpos : 0 < Nat.card W := Nat.card_pos
  have hW : Nat.card W = 168 := by omega
  have hWN : W = N := Subgroup.eq_of_le_of_card_ge inf_le_left (by rw [hN, hW])
  exact hWN ▸ inf_le_right

/-- Frattini: `N(D) ≤ H`. -/
lemma nrm_D_le_H (hA : ReeAx (ReeTag.G2.reeGamma K a) a) : Subgroup.normalizer (dD K a) ≤ hH K a := by
  have := hA.finite
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  intro g hg
  have hEg : conjugateBy g (eE K a) ≤ dD K a := by
    intro y hy
    rw [mem_conjugateBy] at hy
    have h := (Subgroup.mem_normalizer_iff.mp hg (g⁻¹ * y * g)).1 (E_le_D K a hy)
    simpa [mul_assoc] using h
  obtain ⟨d, hd, hdE⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := 2) (St := dD K a) (P := eE K a)
    (Q := conjugateBy g (eE K a)) (E_le_D K a) (isPGroup_E K a) (k := 63)
    (by rw [card_D, card_E]) (by norm_num) (isPGroup_conjugateBy (isPGroup_E K a) g) hEg
  have heq : conjugateBy g (eE K a) = conjugateBy d (eE K a) :=
    Subgroup.eq_of_le_of_card_ge hdE (by rw [card_conjugateBy, card_conjugateBy])
  have hc : conjugateBy (d⁻¹ * g) (eE K a) = eE K a := by
    rw [conjugateBy_mul, heq, ← conjugateBy_mul, inv_mul_cancel, conjugateBy_one]
  have hn : d⁻¹ * g ∈ Subgroup.normalizer (eE K a) := by
    rw [Subgroup.mem_normalizer_iff]
    intro y
    constructor
    · intro hy
      have := conj_mem_conjugateBy (g := d⁻¹ * g) hy
      rwa [hc] at this
    · intro hy
      rw [← hc, mem_conjugateBy] at hy
      simpa [mul_assoc] using hy
  have : g = d * (d⁻¹ * g) := by group
  rw [this]
  exact (hH K a).mul_mem (D_le_H K a hd) (nrm_E_le_H hA hn)

/-- `|N(D)| = 1512`. -/
theorem card_nrm_D (hA : ReeAx (ReeTag.G2.reeGamma K a) a) : Nat.card (Subgroup.normalizer (dD K a : Set (ReeTag.G2.reeGamma K a))) = 1512 := by
  have := hA.finite
  rw [le_antisymm (nrm_D_le_H hA) (H_le_nrm_D K a), card_H_eq_perm, card_perm_H]

/-- **Step 3**: an `L₂(8)` containing `E` is `D`. -/
theorem eq_D_of_le (hA : ReeAx (ReeTag.G2.reeGamma K a) a) (T : Subgroup (ReeTag.G2.reeGamma K a))
    (φ : T ≃* PSL(2, F8)) (hET : eE K a ≤ T) : T = dD K a := by
  have := hA.finite
  haveI : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  set x := xg K a
  set f := wX x lf with hfdef
  set E := eE K a
  have hT : Nat.card T = 504 := card_L φ
  set E' := E.subgroupOf T
  have hE' : Nat.card E' = 8 := by
    rw [← Subgroup.card_map_of_injective T.subtype_injective, Subgroup.subgroupOf_map_subtype,
      inf_eq_left.2 hET, card_E]
  have hN' : Nat.card (Subgroup.normalizer (E' : Set T)) = 56 := by
    rw [← card_nrm_map_equiv φ E']
    exact psl8_card_nrm _ (by rw [Subgroup.card_map_of_injective (MulEquiv.injective _), hE'])
  -- `X = N_T(E)`, of index `3` in `N(E)`
  set X := (Subgroup.normalizer (E' : Set T)).map T.subtype
  have hXcard : Nat.card X = 56 := by
    rw [Subgroup.card_map_of_injective T.subtype_injective, hN']
  have hXT : X ≤ T := by rintro _ ⟨y, -, rfl⟩; exact y.2
  have hXN : X ≤ Subgroup.normalizer E := by
    rintro _ ⟨y, hy, rfl⟩
    apply mem_nrm_closure
    intro z hz
    have hzE : z ∈ E := Subgroup.subset_closure hz
    have hzE' : (⟨z, hET hzE⟩ : T) ∈ E' := hzE
    exact (Subgroup.mem_normalizer_iff.mp hy _).1 hzE'
  have hNE : Nat.card (Subgroup.normalizer (E : Set (ReeTag.G2.reeGamma K a))) = 168 := card_nrm_eight hA E (card_E K a)
  have hfN : f ∈ Subgroup.normalizer E := nrm_E_of lf f_conj_E
  have hf7 : orderOf f = 7 := orderOf_f
  have hfX : f ∈ X := by
    have hri : X.relIndex (Subgroup.normalizer E) = 3 := by
      have := Subgroup.relIndex_mul_card (H := X) (K := Subgroup.normalizer E)
      rw [inf_eq_left.2 hXN, hXcard, hNE] at this
      omega
    have hZ : Subgroup.zpowers f ≤ Subgroup.normalizer E := (Subgroup.zpowers_le).2 hfN
    have h1 : X.relIndex (Subgroup.zpowers f) ≤ 3 :=
      hri ▸ Subgroup.relIndex_le_of_le_right (H := X) hZ (by rw [hri]; norm_num)
    have h2 : X.relIndex (Subgroup.zpowers f) ∣ 7 := by
      have := Subgroup.relIndex_dvd_card (H := X) (K := Subgroup.zpowers f)
      rwa [Nat.card_zpowers, hf7] at this
    have h3 : X.relIndex (Subgroup.zpowers f) = 1 := by
      rcases (Nat.dvd_prime (by norm_num)).1 h2 with h | h
      · exact h
      · omega
    exact Subgroup.relIndex_eq_one.1 h3 (Subgroup.mem_zpowers f)
  have hfT : f ∈ T := hXT hfX
  -- `s` and `e` from `L₂(8)`
  set fT : T := ⟨f, hfT⟩
  set P := E'.map φ.toMonoidHom
  have hP : Nat.card P = 8 := by rw [Subgroup.card_map_of_injective (MulEquiv.injective _), hE']
  have hfT' : fT ∈ Subgroup.normalizer E' := by
    rw [Subgroup.mem_normalizer_iff]
    intro z
    rw [Subgroup.mem_subgroupOf, Subgroup.mem_subgroupOf]
    exact Subgroup.mem_normalizer_iff.mp hfN (z : ReeTag.G2.reeGamma K a)
  have hxP : φ fT ∈ Subgroup.normalizer P := by
    have : (Subgroup.normalizer (E' : Set T)).map φ.toMonoidHom = Subgroup.normalizer P :=
      Subgroup.map_normalizer_eq_of_bijective E' (f := φ.toMonoidHom) φ.bijective
    rw [← this]
    exact Subgroup.mem_map_of_mem _ hfT'
  have hx7 : orderOf (φ fT) = 7 := by
    rw [MulEquiv.orderOf_eq, ← Subgroup.orderOf_coe]
    exact hf7
  obtain ⟨sP, eP, hs2, hsx, heP, hes⟩ := psl8_inv_three (φ fT) P hP hxP hx7
  set s : ReeTag.G2.reeGamma K a := ((φ.symm sP : T) : ReeTag.G2.reeGamma K a)
  set e : ReeTag.G2.reeGamma K a := ((φ.symm eP : T) : ReeTag.G2.reeGamma K a)
  have hsT : s ∈ T := (φ.symm sP).2
  have hφ : ((φ.symm (φ fT) : T) : ReeTag.G2.reeGamma K a) = f := by
    rw [MulEquiv.symm_apply_apply]
  have hs2' : s * s = 1 := by
    have := congrArg (fun z => ((φ.symm z : T) : ReeTag.G2.reeGamma K a)) hs2
    simpa only [map_mul, map_one, Subgroup.coe_mul, Subgroup.coe_one] using this
  have hsf : s * f * s⁻¹ = f⁻¹ := by
    have := congrArg (fun z => ((φ.symm z : T) : ReeTag.G2.reeGamma K a)) hsx
    simp only [map_mul, map_inv, Subgroup.coe_mul, Subgroup.coe_inv] at this
    rwa [hφ] at this
  have heE : e ∈ E := by
    obtain ⟨z, hz, hze⟩ := heP
    have : φ.symm eP = z := by rw [← hze]; exact φ.symm_apply_apply z
    rw [show e = ((φ.symm eP : T) : ReeTag.G2.reeGamma K a) from rfl, this]
    exact hz
  have hes' : (e * s) ^ 3 = 1 := by
    have := congrArg (fun z => ((φ.symm z : T) : ReeTag.G2.reeGamma K a)) hes
    simpa only [map_mul, map_pow, map_one, Subgroup.coe_mul, Subgroup.coe_pow,
      Subgroup.coe_one] using this
  -- `e ≠ 1`, and conjugation by a power of `f` makes `e = n`
  obtain ⟨j, hj⟩ := mem_E K a heE
  have hj0 : j ≠ 0 := by
    rintro rfl
    have he1 : e = 1 := by rw [hj]; rfl
    rw [he1, one_mul] at hes'
    have hs1 : s = 1 := by
      have h3s : s ^ 3 = s := by rw [pow_succ, pow_two, hs2', one_mul]
      rw [← h3s, hes']
    rw [hs1, one_mul, inv_one, mul_one] at hsf
    have hff : f * f = 1 := by
      calc f * f = f * f⁻¹ := by rw [← hsf]
        _ = 1 := mul_inv_cancel f
    apply ff_ne
    apply (xg_eq_iff K a _ _).1
    rw [wX_append, wX_nil]
    exact hff
  obtain ⟨i, hi⟩ := f_trans j hj0
  set g := wX x (List.flatten (List.replicate i lf)) with hgdef
  have hgpow : g = f ^ (i : ℕ) := wX_replicate x lf i
  have hg : g * e = x 1 * g := by
    rw [hj, ← wX_append, rel K a hi, wX_append, wX_cons, wX_nil, mul_one]
  have hgT : g ∈ T := hgpow ▸ T.pow_mem hfT _
  have hcomm : Commute g f := by rw [hgpow]; exact (Commute.self_pow f i).symm
  have hgf : g * f = f * g := hcomm.eq
  set s' := g * s * g⁻¹ with hs'def
  have hs'T : s' ∈ T := T.mul_mem (T.mul_mem hgT hsT) (T.inv_mem hgT)
  have h1 : s' * s' = 1 := by
    calc s' * s' = g * (s * s) * g⁻¹ := by rw [hs'def]; group
      _ = 1 := by rw [hs2']; group
  have h2 : s' * f * s'⁻¹ = f⁻¹ := by
    have hgf' : g⁻¹ * f * g = f := by
      rw [mul_assoc, ← hgf, inv_mul_cancel_left]
    have hgfi : g * f⁻¹ = f⁻¹ * g := hcomm.inv_right.eq
    calc s' * f * s'⁻¹ = g * (s * (g⁻¹ * f * g) * s⁻¹) * g⁻¹ := by rw [hs'def]; group
      _ = g * f⁻¹ * g⁻¹ := by rw [hgf', hsf]
      _ = f⁻¹ := by rw [hgfi, mul_inv_cancel_right]
  have h3 : (x 1 * s') ^ 3 = 1 := by
    have : x 1 * s' = g * (e * s) * g⁻¹ := by
      calc x 1 * s' = x 1 * g * s * g⁻¹ := by rw [hs'def]; group
        _ = g * e * s * g⁻¹ := by rw [← hg]
        _ = g * (e * s) * g⁻¹ := by group
    rw [this, conj_pow, hes', mul_one, mul_inv_cancel]
  have hkey : s' = f ^ 2 * wX x lw := key_group K a s' h1 h2 h3
  -- `w ∈ T`, `u₀ ∈ T`, `D ≤ T`
  have hwT : wX x lw ∈ T := by
    have : wX x lw = (f ^ 2)⁻¹ * s' := by rw [hkey, inv_mul_cancel_left]
    rw [this]
    exact T.mul_mem (T.inv_mem (T.pow_mem hfT 2)) hs'T
  have hnT : x 1 ∈ T := by
    have h1x : x 1 = wX x l1 := by simp [l1, wX]
    rw [h1x]
    exact hET (Subgroup.subset_closure (Set.mem_insert _ _))
  have hu0T : x 0 ∈ T := by
    have : x 0 = wX x lw * x 1 * f * f := by
      have := rel K a u0_eq
      simpa only [wX_append, wX_cons, wX_nil, mul_one] using this
    rw [this]
    exact T.mul_mem (T.mul_mem (T.mul_mem hwT hnT) hfT) hfT
  have hDT : dD K a ≤ T := by
    rw [dD, Subgroup.closure_le]
    intro y hy
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hy
    rcases hy with rfl | rfl
    · exact hu0T
    · exact hnT
  exact (Subgroup.eq_of_le_of_card_ge hDT (by rw [hT, card_D])).symm

/-- **Step 4**: every `L₂(8)` in `²G₂(K)` has normalizer of order `1512`. -/
theorem card_nrm_of_psl (hA : ReeAx (ReeTag.G2.reeGamma K a) a)
    (T : Subgroup (ReeTag.G2.reeGamma K a)) (φ : T ≃* PSL(2, F8)) :
    Nat.card (Subgroup.normalizer (T : Set (ReeTag.G2.reeGamma K a))) = 1512 := by
  classical
  have := hA.finite
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  let _ : Fintype F8 := Fintype.ofFinite _
  set U := ((PSL2.unipotent F8).map φ.symm.toMonoidHom).map T.subtype
  have hU : Nat.card U = 8 := by
    rw [Subgroup.card_map_of_injective T.subtype_injective, Subgroup.card_map_of_injective (MulEquiv.injective _), PSL2.card_unipotent,
      Fintype.card_eq_nat_card, card_F8]
  obtain ⟨k, hk, hk2⟩ := hA.card_eq_eight_mul
  obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := 2) (St := ⊤) (P := eE K a) (Q := U) le_top
    (isPGroup_E K a) (k := k) (by rw [Subgroup.card_top, hk, card_E]) hk2
    (IsPGroup.of_card (n := 3) (by rw [hU]; norm_num)) le_top
  have hUe : U = conjugateBy g (eE K a) :=
    Subgroup.eq_of_le_of_card_ge hg (by rw [card_conjugateBy, card_E, hU])
  have hUT : U ≤ T := by rintro _ ⟨y, -, rfl⟩; exact y.2
  have hET : eE K a ≤ conjugateBy g⁻¹ T := by
    intro y hy
    rw [mem_conjugateBy, inv_inv]
    apply hUT
    rw [hUe]
    exact conj_mem_conjugateBy hy
  have φ₁ : conjugateBy g⁻¹ T ≃* PSL(2, F8) :=
    (T.equivMapOfInjective _ (MulAut.conj g⁻¹).injective).symm.trans φ
  have h := eq_D_of_le hA (conjugateBy g⁻¹ T) φ₁ hET
  rw [← card_conjugateBy g⁻¹ (Subgroup.normalizer T), ← normalizer_conjugateBy, h, card_nrm_D hA]

end Main

open CFSG.LieType.Ree.ReeTag in
/-- A maximal non-local subgroup of `²G₂(3^(2m+1))` with socle
`T ≅ L₂(8)` is `N(T) ≅ PΓL₂(8)` (`j = 0` row of `IsReeSubfieldType`). -/
theorem reeSocleL28Case :
    ∀ (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid) (M T : Subgroup (ReeGroup m hv)), IsCoatom M →
      Subgroup.IsNonLocalIn M → T ≤ M → (T.subgroupOf M).Normal → IsSimpleGroup T →
      Subgroup.centralizer (T : Set (ReeGroup m hv)) = ⊥ → M = Subgroup.normalizer T →
      Nonempty (T ≃* PSL(2, GaloisField 2 3)) → IsReeSubfieldType m M := by
  intro m hv M T _ _ hTM hTn _ hC hMT ⟨φ⟩
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  haveI := charP_gf m
  obtain ⟨e⟩ := ree_equiv_gamma m hv
  have ha := one_le_of_valid hv
  have hK : Nat.card (GaloisField 3 (2 * m + 1)) = 3 ^ (2 * m + 1) :=
    GaloisField.card 3 (2 * m + 1) (by omega)
  have hA := reeAx_gamma ha hK
  have h1 := card_nrm_of_psl hA (T.map e.toMonoidHom)
    ((T.equivMapOfInjective _ e.injective).symm.trans φ)
  rw [card_nrm_map_equiv] at h1
  have hM : Nat.card M = 1512 := by rw [hMT]; exact h1
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  refine ⟨0, ⟨by simp, ha⟩, by rw [hM]; norm_num, Or.inr ⟨rfl, T, hTM, hTn, ?_, ?_, ⟨φ⟩⟩⟩
  · rw [hM, card_L φ]
  · rw [hC, inf_bot_eq]

end CDCompact.ReeKleidman.L28
