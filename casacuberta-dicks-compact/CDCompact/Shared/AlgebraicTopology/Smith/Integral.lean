/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Orbit

/-!
# Reduction mod `p`, the transfer, and the integral orbit theorem

## Main results

* `CDCompact.Smith.PermComplex.reduce`: base change of a cellular complex over `ℤ` to any
  commutative ring.
* `CDCompact.Smith.PermComplex.reduce_exact`: an exact complex over `ℤ` stays exact mod `p`.
  The proof is elementwise and needs no splitting: `d x = p y` forces `d y = 0`, since `ℤ[S]` is
  torsion free.
* `CDCompact.Smith.PermComplex.orbitComplex_top_exact_of`: **transfer.** Exactness of `k[S/P]`
  implies exactness of `k[S/G]` when `[G : P]` is invertible in `k`. The transfer
  `[s]_G ↦ ∑_{c ∈ G/P} [c⁻¹ s]_P` is a section of the projection up to the index.
* `CDCompact.Smith.PermComplex.orbitComplex_top_exact_int`: **Smith's orbit theorem** for a
  finite group `G` acting on an exact bounded complex over `ℤ`: the complex `ℤ[S/G]` is exact.
  The argument has three parts:
  * the transfer to `1` makes every cycle `|G|`-torsion;
  * multiplication by each prime `p` is injective on homology, because `𝔽_p[S/G]` is exact by
    the transfer to a Sylow subgroup and `orbitComplex_pGroup`;
  * so the homology is zero.
-/

namespace CDCompact.Smith

open Finsupp

universe u v w

/-! ### Reduction of coefficients -/

section Red

variable {S : Type u} (k : Type w) [CommRing k]

/-- Reduction of coefficients `ℤ → k`. -/
noncomputable def red : (S →₀ ℤ) →+ (S →₀ k) :=
  Finsupp.mapRange.addMonoidHom (Int.castAddHom k)

variable {k}

lemma red_apply (x : S →₀ ℤ) (s : S) : red k x s = (x s : k) := by simp [red]

@[simp] lemma red_single (s : S) (c : ℤ) : red k (single s c) = single s (c : k) := by
  simp only [red, Finsupp.mapRange.addMonoidHom_apply, Finsupp.mapRange_single]; rfl

lemma red_zsmul (c : ℤ) (x : S →₀ ℤ) : red k (c • x) = (c : k) • red k x := by
  ext s; simp [red_apply]

lemma red_surjective (p : ℕ) : Function.Surjective (red (ZMod p) : (S →₀ ℤ) → (S →₀ ZMod p)) :=
  mapRange_surjective _ (map_zero _) ZMod.intCast_surjective

lemma eq_smul_of_red_eq_zero (p : ℕ) {x : S →₀ ℤ} (hx : red (ZMod p) x = 0) :
    ∃ y : S →₀ ℤ, x = (p : ℤ) • y := by
  refine ⟨Finsupp.mapRange (fun c : ℤ => c / p) (by simp) x, ?_⟩
  ext s
  have h : (p : ℤ) ∣ x s := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, ← red_apply, hx, Finsupp.zero_apply]
  simp [Int.mul_ediv_cancel' h]

lemma red_act {G : Type v} [Group G] [MulAction G S] (h : G) (x : S →₀ ℤ) :
    red k (act ℤ h x) = act k h (red k x) := by
  simp only [act, lmapDomain_apply, red, mapRange.addMonoidHom_apply]
  exact (mapDomain_mapRange _ _ _ _ (fun a b => by simp)).symm

lemma red_supported {X : Set S} {x : S →₀ ℤ} (hx : x ∈ supported ℤ ℤ X) :
    red k x ∈ supported k k X := by
  rw [mem_supported'] at hx ⊢
  intro s hs; rw [red_apply, hx s hs, Int.cast_zero]

end Red

namespace PermComplex

variable {G : Type v} [Group G] (C : PermComplex.{u} G ℤ) (k : Type w) [CommRing k]

/-- The differential of the base change: `δ_s ↦ red (d δ_s)`. -/
noncomputable def reduceD (n : ℕ) : (C.S (n + 1) →₀ k) →ₗ[k] (C.S n →₀ k) :=
  Finsupp.linearCombination k (fun s => red k (C.d n (single s 1)))

variable {C k}

lemma reduceD_single (n : ℕ) (s : C.S (n + 1)) (c : k) :
    C.reduceD k n (single s c) = c • red k (C.d n (single s 1)) := by
  simp [reduceD]

lemma reduceD_red (n : ℕ) (x : C.S (n + 1) →₀ ℤ) :
    C.reduceD k n (red k x) = red k (C.d n x) := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | single s c =>
    rw [red_single, reduceD_single, ← Finsupp.smul_single_one s c, map_zsmul, red_zsmul]

variable (C k)

/-- **Base change** of a cellular complex over `ℤ` to `k`. -/
noncomputable abbrev reduce : PermComplex.{u} G k where
  S := C.S
  d := C.reduceD k
  dd n := by
    have : C.reduceD k n ∘ₗ C.reduceD k (n + 1) = 0 :=
      Finsupp.lhom_ext fun s c => by
        simp only [LinearMap.comp_apply, reduceD_single, map_smul, reduceD_red, C.dd, map_zero,
          smul_zero, LinearMap.zero_apply]
    exact fun x => congrArg (fun f => f x) this
  equivariant n h := by
    have : C.reduceD k n ∘ₗ act k h = act k h ∘ₗ C.reduceD k n :=
      Finsupp.lhom_ext fun s c => by
        simp only [LinearMap.comp_apply, act_single, reduceD_single, map_smul]
        rw [← act_single (k := ℤ), C.equivariant, red_act]
    exact fun x => congrArg (fun f => f x) this
  stab n h s hs := by
    rw [reduceD_single, one_smul]
    exact red_supported (C.stab n h s hs)

variable {C k}

/-- An exact complex over `ℤ`, with nothing in degree `0`, stays exact mod `p`. -/
theorem reduce_exact (p : ℕ) (hp : p ≠ 0) (h0 : IsEmpty (C.S 0)) (hC : C.Exact) :
    (C.reduce (ZMod p)).Exact := by
  intro m z _ hz
  obtain ⟨x, rfl⟩ := red_surjective (S := C.S (m + 1)) p z
  change C.reduceD (ZMod p) m (red (ZMod p) x) = 0 at hz
  rw [reduceD_red] at hz
  obtain ⟨y, hy⟩ := eq_smul_of_red_eq_zero p hz
  -- find `u` with `x - d u ∈ p ℤ[S]`
  obtain ⟨u, w, hu⟩ : ∃ u w, x = C.d (m + 1) u + (p : ℤ) • w := by
    cases m with
    | zero =>
      have hy0 : y = 0 := by ext s; exact isEmptyElim s
      rw [hy0, smul_zero] at hy
      obtain ⟨u, -, hu⟩ := hC 0 x Submodule.mem_top hy
      exact ⟨u, 0, by rw [hu, smul_zero, add_zero]⟩
    | succ m =>
      have hdy : C.d m y = 0 := by
        have h0 : C.d m (C.d (m + 1) x) = 0 := C.dd m x
        rw [hy, map_zsmul] at h0
        exact (smul_eq_zero.mp h0).resolve_left (by exact_mod_cast hp)
      obtain ⟨w, -, hw⟩ := hC m y Submodule.mem_top hdy
      have hcyc : C.d (m + 1) (x - (p : ℤ) • w) = 0 := by
        rw [map_sub, map_zsmul, hw, ← hy, sub_self]
      obtain ⟨u, -, hu⟩ := hC (m + 1) _ Submodule.mem_top hcyc
      exact ⟨u, w, by rw [hu, sub_add_cancel]⟩
  refine ⟨red (ZMod p) u, Submodule.mem_top, ?_⟩
  change C.reduceD (ZMod p) (m + 1) (red (ZMod p) u) = _
  rw [reduceD_red, hu, map_add, red_zsmul]
  simp

end PermComplex

/-! ### The transfer -/

namespace PermComplex

variable {G : Type v} [Group G] {k : Type w} [CommRing k] (C : PermComplex.{u} G k)
  (P : Subgroup G) [Fintype (G ⧸ P)]

/-- The transfer `[s]_G ↦ ∑_{c ∈ G/P} [c⁻¹ s]_P` on a basis vector. -/
noncomputable def trv (n : ℕ) (q : OrbitQ (⊤ : Subgroup G) (C.S n)) : OrbitQ P (C.S n) →₀ k :=
  ∑ c : G ⧸ P, single (omk P ((c.out)⁻¹ • q.out)) 1

/-- The transfer `k[S/G] → k[S/P]`. -/
noncomputable def tr (n : ℕ) :
    (OrbitQ (⊤ : Subgroup G) (C.S n) →₀ k) →ₗ[k] (OrbitQ P (C.S n) →₀ k) :=
  Finsupp.linearCombination k (C.trv P n)

/-- The projection `k[S/P] → k[S/G]`. -/
noncomputable def toTop (n : ℕ) :
    (OrbitQ P (C.S n) →₀ k) →ₗ[k] (OrbitQ (⊤ : Subgroup G) (C.S n) →₀ k) :=
  Finsupp.lmapDomain k k (qmap le_top)

variable {C P}

omit [Fintype (G ⧸ P)] in
lemma toTop_proj (n : ℕ) (x : C.S n →₀ k) :
    C.toTop P n (proj k P _ x) = proj k ⊤ _ x := by
  simp only [toTop, proj, lmapDomain_apply, ← mapDomain_comp]
  rfl

/-- Sums over `G / P` of right-`P`-invariant functions are invariant under left translation. -/
lemma sum_cosets_translate {M : Type*} [AddCommMonoid M] (F : G → M)
    (hF : ∀ g, ∀ h ∈ P, F (g * h) = F g) (k0 : G) :
    ∑ c : G ⧸ P, F (k0 * c.out) = ∑ c : G ⧸ P, F c.out := by
  have hout : ∀ g : G, F g = F (QuotientGroup.mk g : G ⧸ P).out := by
    intro g
    obtain ⟨h, hh⟩ := QuotientGroup.mk_out_eq_mul P g
    rw [hh, hF g h h.2]
  calc ∑ c : G ⧸ P, F (k0 * c.out)
      = ∑ c : G ⧸ P, F (k0 • c).out := by
        refine Finset.sum_congr rfl fun c _ => ?_
        rw [hout (k0 * c.out)]
        congr 2
        conv_rhs => rw [← QuotientGroup.out_eq' c]
        rfl
    _ = ∑ c : G ⧸ P, F c.out :=
        Fintype.sum_equiv (MulAction.toPerm k0) _ _ (fun _ => rfl)

lemma tr_proj (n : ℕ) (x : C.S n →₀ k) :
    C.tr P n (proj k ⊤ _ x) = ∑ c : G ⧸ P, proj k P _ (act k (c.out)⁻¹ x) := by
  have : C.tr P n ∘ₗ proj k ⊤ _ = ∑ c : G ⧸ P, proj k P _ ∘ₗ act k (c.out)⁻¹ := by
    refine Finsupp.lhom_ext fun s c0 => ?_
    simp only [LinearMap.comp_apply, proj_single, tr, linearCombination_single, trv,
      LinearMap.sum_apply, act_single, Finset.smul_sum]
    obtain ⟨k0, -, hk0⟩ := exists_out (K := (⊤ : Subgroup G)) s
    rw [← hk0]
    have := sum_cosets_translate (P := P)
      (fun g => single (omk P (g⁻¹ • s)) c0)
      (fun g h hh => by
        simp only [mul_inv_rev, mul_smul]
        rw [omk_smul_of_mem (P.inv_mem hh)]) k0⁻¹
    simp only [mul_inv_rev, inv_inv, mul_smul] at this
    simp only [smul_single, smul_eq_mul, mul_one]
    exact this
  simpa only [LinearMap.comp_apply, LinearMap.sum_apply] using congrArg (fun f => f x) this

lemma toTop_tr (n : ℕ) (y : OrbitQ (⊤ : Subgroup G) (C.S n) →₀ k) :
    C.toTop P n (C.tr P n y) = (Fintype.card (G ⧸ P) : k) • y := by
  obtain ⟨x, rfl⟩ := proj_surjective (k := k) (K := (⊤ : Subgroup G)) y
  rw [tr_proj, map_sum]
  simp only [toTop_proj, proj_act_of_mem (Subgroup.mem_top _), Finset.sum_const,
    Finset.card_univ]
  rw [← Nat.cast_smul_eq_nsmul k]

lemma tr_orbitD (n : ℕ) (y : OrbitQ (⊤ : Subgroup G) (C.S (n + 1)) →₀ k) :
    C.tr P n (C.orbitD ⊤ n y) = C.orbitD P n (C.tr P (n + 1) y) := by
  obtain ⟨x, rfl⟩ := proj_surjective (k := k) (K := (⊤ : Subgroup G)) y
  rw [orbitD_proj, tr_proj, tr_proj, map_sum]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [orbitD_proj, C.equivariant]

lemma toTop_orbitD (n : ℕ) (y : OrbitQ P (C.S (n + 1)) →₀ k) :
    C.orbitD ⊤ n (C.toTop P (n + 1) y) = C.toTop P n (C.orbitD P n y) := by
  obtain ⟨x, rfl⟩ := proj_surjective (k := k) (K := P) y
  rw [toTop_proj, orbitD_proj, orbitD_proj, toTop_proj]

/-- Every cycle of `k[S/G]` becomes a boundary after multiplication by `[G : P]`, if `k[S/P]` is
exact. -/
theorem index_smul_boundary (hP : (C.orbitComplex P).Exact) (m : ℕ)
    (z : OrbitQ (⊤ : Subgroup G) (C.S (m + 1)) →₀ k) (hz : C.orbitD ⊤ m z = 0) :
    ∃ w, C.orbitD ⊤ (m + 1) w = (Fintype.card (G ⧸ P) : k) • z := by
  have hcyc : C.orbitD P m (C.tr P (m + 1) z) = 0 := by rw [← tr_orbitD, hz, map_zero]
  obtain ⟨w, -, hw⟩ := hP m _ Submodule.mem_top hcyc
  refine ⟨C.toTop P (m + 2) w, ?_⟩
  rw [toTop_orbitD]

  rw [hw, toTop_tr]

/-- **Transfer**: if `[G : P]` is invertible in `k`, exactness of
`k[S/P]` gives exactness of `k[S/G]`. -/
theorem orbitComplex_top_exact_of (hunit : IsUnit (Fintype.card (G ⧸ P) : k))
    (hP : (C.orbitComplex P).Exact) : (C.orbitComplex ⊤).Exact := by
  intro m z _ hz
  obtain ⟨w, hw⟩ := index_smul_boundary hP m z hz
  obtain ⟨u, hu⟩ := hunit
  refine ⟨(↑u⁻¹ : k) • w, Submodule.mem_top, ?_⟩
  change C.orbitD ⊤ (m + 1) _ = z
  rw [map_smul, hw, ← hu, smul_smul, Units.inv_mul, one_smul]

end PermComplex

/-! ### The integral orbit theorem -/

namespace PermComplex

variable {G : Type v} [Group G] {C : PermComplex.{u} G ℤ}

lemma red_proj {k : Type w} [CommRing k] (K : Subgroup G) {S : Type u} [MulAction G S]
    (x : S →₀ ℤ) : red k (proj ℤ K S x) = proj k K S (red k x) := by
  simp only [red, proj, mapRange.addMonoidHom_apply, lmapDomain_apply]
  exact (mapDomain_mapRange _ _ _ _ (fun a b => map_add _ a b)).symm

lemma orbitD_reduce {k : Type w} [CommRing k] (K : Subgroup G) (n : ℕ)
    (y : OrbitQ K (C.S (n + 1)) →₀ ℤ) :
    (C.reduce k).orbitD K n (red k y) = red k (C.orbitD K n y) := by
  obtain ⟨x, rfl⟩ := proj_surjective (k := ℤ) (K := K) y
  rw [red_proj, orbitD_proj, orbitD_proj, red_proj]
  change proj k K _ (C.reduceD k n (red k x)) = _
  rw [reduceD_red]

/-- `𝔽_p[S/G]` is exact, by the transfer to a Sylow `p`-subgroup. -/
theorem reduce_orbitComplex_top_exact [Finite G] (p : ℕ) (hp : p.Prime) {N : ℕ}
    (h0 : IsEmpty (C.S 0)) (hb : C.Bounded N) (hC : C.Exact) :
    ((C.reduce (ZMod p)).orbitComplex ⊤).Exact := by
  classical
  have : Fact p.Prime := ⟨hp⟩
  let P : Sylow p G := Classical.arbitrary _
  let _ : Fintype (G ⧸ (P : Subgroup G)) := Fintype.ofFinite _
  have hPex : ((C.reduce (ZMod p)).orbitComplex (P : Subgroup G)).Exact :=
    orbitComplex_pGroup hp (C := C.reduce (ZMod p)) hb (reduce_exact p hp.ne_zero h0 hC)
      P.card_eq_multiplicity
  refine orbitComplex_top_exact_of (P := (P : Subgroup G)) ?_ hPex
  rw [isUnit_iff_ne_zero, Ne, ZMod.natCast_eq_zero_iff, Fintype.card_eq_nat_card,
    ← Subgroup.index_eq_card]
  exact P.not_dvd_index

/-- **Smith's orbit theorem over `ℤ`**. For a finite group `G` and an
exact bounded cellular `G`-complex over `ℤ` with nothing in degree `0`, the orbit complex
`ℤ[S/G]` is exact. -/
theorem orbitComplex_top_exact_int [Finite G] {N : ℕ} (h0 : IsEmpty (C.S 0))
    (hb : C.Bounded N) (hC : C.Exact) : (C.orbitComplex ⊤).Exact := by
  classical
  let _ : Fintype (G ⧸ (⊥ : Subgroup G)) := Fintype.ofFinite _
  -- multiplication by a prime is injective on homology
  have inj : ∀ p : ℕ, p.Prime → ∀ m (z : OrbitQ (⊤ : Subgroup G) (C.S (m + 1)) →₀ ℤ),
      C.orbitD ⊤ m z = 0 → ∀ w, C.orbitD ⊤ (m + 1) w = (p : ℤ) • z →
        ∃ v, C.orbitD ⊤ (m + 1) v = z := by
    intro p hp m z _ w hw
    have hex := reduce_orbitComplex_top_exact p hp h0 hb hC
    have hcyc : (C.reduce (ZMod p)).orbitD ⊤ (m + 1) (red (ZMod p) w) = 0 := by
      rw [orbitD_reduce, hw, red_zsmul]; simp
    obtain ⟨y, -, hy⟩ := hex (m + 1) _ Submodule.mem_top hcyc
    obtain ⟨y', rfl⟩ := red_surjective (S := OrbitQ (⊤ : Subgroup G) (C.S (m + 1 + 2))) p y
    change (C.reduce (ZMod p)).orbitD ⊤ (m + 2) (red (ZMod p) y') = _ at hy
    rw [orbitD_reduce] at hy
    have h0' : red (ZMod p) (w - C.orbitD ⊤ (m + 2) y') = 0 := by rw [map_sub, hy, sub_self]
    obtain ⟨v, hv⟩ := eq_smul_of_red_eq_zero p h0'
    refine ⟨v, ?_⟩
    have hdd : C.orbitD ⊤ (m + 1) (C.orbitD ⊤ (m + 2) y') = 0 := (C.orbitComplex ⊤).dd (m + 1) y'
    have : (p : ℤ) • (C.orbitD ⊤ (m + 1) v - z) = 0 := by
      rw [smul_sub, ← map_zsmul, ← hv, map_sub, hdd, sub_zero, hw, sub_self]
    rw [smul_eq_zero] at this
    exact sub_eq_zero.mp (this.resolve_left (by exact_mod_cast hp.ne_zero))
  intro m z _ hz
  -- `|G| z` is a boundary
  obtain ⟨w, hw⟩ := index_smul_boundary (orbitComplex_bot_exact hC) m z hz
  have hpos : 0 < Fintype.card (G ⧸ (⊥ : Subgroup G)) := Fintype.card_pos
  -- peel off the prime factors
  have peel : ∀ n : ℕ, 0 < n → ∀ z : OrbitQ (⊤ : Subgroup G) (C.S (m + 1)) →₀ ℤ,
      C.orbitD ⊤ m z = 0 → (∃ w, C.orbitD ⊤ (m + 1) w = (n : ℤ) • z) →
        ∃ w, C.orbitD ⊤ (m + 1) w = z := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro hn z hz ⟨w, hw⟩
      by_cases h1 : n = 1
      · subst h1; exact ⟨w, by rw [hw, Nat.cast_one, one_smul]⟩
      have hp : n.minFac.Prime := Nat.minFac_prime h1
      set q := n.minFac with hq
      obtain ⟨n', hn'⟩ := Nat.minFac_dvd n
      have hn'pos : 0 < n' := by
        rcases Nat.eq_zero_or_pos n' with h | h
        · rw [h, mul_zero] at hn'; omega
        · exact h
      have hlt : n' < n := by
        rw [hn']; exact lt_mul_left hn'pos hp.one_lt
      have hz' : C.orbitD ⊤ m ((n' : ℤ) • z) = 0 := by rw [map_zsmul, hz, smul_zero]
      obtain ⟨v, hv⟩ := inj _ hp m _ hz' w (by
        rw [hw]; conv_lhs => rw [hn']
        rw [Nat.cast_mul, mul_smul])
      exact ih n' hlt hn'pos z hz ⟨v, hv⟩
  obtain ⟨v, hv⟩ := peel _ hpos z hz ⟨w, hw⟩
  exact ⟨v, Submodule.mem_top, hv⟩

end PermComplex

end CDCompact.Smith
