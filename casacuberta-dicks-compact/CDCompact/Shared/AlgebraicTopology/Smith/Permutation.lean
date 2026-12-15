/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Abstract

/-!
# Permutation modules under an element of prime order

Let `g` act on a set `S`, and let `X ⊆ S` be `g`-invariant with `g ^ p` acting trivially on
`X`, for a prime `p`. On `k[S] = S →₀ k` with `k = ZMod p`, put

* `τ = 1 - g` (`CDCompact.Smith.tau`);
* `σ = 1 + g + ⋯ + g^{p-1}` (`CDCompact.Smith.norm`).

On `A = k[X]`, with fixed part `T = k[X^g]`, the two pairs `(τ, σ)` and `(σ, τ)` satisfy the
hypotheses `CDCompact.Smith.SmithPair` of the abstract chase. In particular:
* `ker τ = σ A + T`;
* `ker σ = τ A + T`;
* `σ A ∩ T = τ A ∩ T = 0`.

These are the facts about `k[ℤ/p] ≅ k[τ]/(τ^p)`, proved orbit by orbit. The kernel statements
need a choice of orbit representatives (`Reps`). The maps used, `homotopy` and `select`, are not
`g`-equivariant.

In the application `X` is the set of cells fixed by a normal subgroup `N` of a `p`-group and
`g ∈ P \ N`, so `g ^ p ∈ N` acts trivially on `X`. The abstract chase then gives one step
`X^N ↝ X^{⟨N, g⟩}` of the induction over a `p`-group.
-/

namespace CDCompact.Smith

open Finsupp

variable {G : Type*} [Group G] {S : Type*} [MulAction G S] {k : Type*} [CommRing k]

/-- Translation by `h` on `k[S]`. -/
noncomputable def act (k : Type*) [CommRing k] (h : G) : (S →₀ k) →ₗ[k] (S →₀ k) :=
  Finsupp.lmapDomain k k (h • · : S → S)

@[simp] lemma act_single (h : G) (s : S) (c : k) :
    act k h (single s c) = single (h • s) c := by
  simp [act]

lemma act_apply (h : G) (x : S →₀ k) (s : S) : act k h x s = x (h⁻¹ • s) := by
  have := Finsupp.mapDomain_apply_of_injective (MulAction.injective h) x (h⁻¹ • s)
  simpa [act] using this

lemma act_mul (h h' : G) (x : S →₀ k) : act k (h * h') x = act k h (act k h' x) := by
  simp only [act, Finsupp.lmapDomain_apply, ← Finsupp.mapDomain_comp]
  congr 1; funext s; simp [mul_smul]

@[simp] lemma act_one (x : S →₀ k) : act k (1 : G) x = x := by
  simp [act]

/-- `τ = 1 - g`. -/
noncomputable def tau (k : Type*) [CommRing k] (g : G) : (S →₀ k) →ₗ[k] (S →₀ k) :=
  LinearMap.id - act k g

/-- The norm `σ = ∑_{j < p} g ^ j`. -/
noncomputable def norm (k : Type*) [CommRing k] (g : G) (p : ℕ) : (S →₀ k) →ₗ[k] (S →₀ k) :=
  ∑ j ∈ Finset.range p, act k (g ^ j)

lemma tau_apply (g : G) (x : S →₀ k) : tau k g x = x - act k g x := rfl

lemma norm_apply (g : G) (p : ℕ) (x : S →₀ k) :
    norm k g p x = ∑ j ∈ Finset.range p, act k (g ^ j) x := by
  simp [norm, LinearMap.sum_apply]

/-- Two linear maps agreeing on the basis vectors of `X` agree on `k[X]`. -/
lemma eqOn_supported {M : Type*} [AddCommGroup M] [Module k M] {X : Set S}
    (f f' : (S →₀ k) →ₗ[k] M) (h : ∀ s ∈ X, f (single s 1) = f' (single s 1)) :
    ∀ x ∈ supported k k X, f x = f' x := by
  intro x hx
  rw [Finsupp.supported_eq_span_single] at hx
  refine LinearMap.eqOn_span' ?_ hx
  rintro _ ⟨s, hs, rfl⟩
  exact h s hs

/-! ### The cyclic situation -/

/-- `X` is `g`-invariant and `g ^ p` acts trivially on it. -/
structure Cyc (g : G) (p : ℕ) (X : Set S) : Prop where
  mem : ∀ s ∈ X, g • s ∈ X
  pow : ∀ s ∈ X, g ^ p • s = s

variable {g : G} {p : ℕ} {X : Set S}

namespace Cyc

lemma pow_mem (hc : Cyc g p X) {s : S} (hs : s ∈ X) (n : ℕ) : g ^ n • s ∈ X := by
  induction n with
  | zero => simpa using hs
  | succ n ih => rw [pow_succ', mul_smul]; exact hc.mem _ ih

lemma pow_mem_stabilizer (hc : Cyc g p X) {s : S} (hs : s ∈ X) :
    g ^ p ∈ MulAction.stabilizer G s := hc.pow s hs

/-- Integer powers reduce to powers `< p` on `X`. -/
lemma zpow_eq (hc : Cyc g p X) (hp : 0 < p) {s : S} (hs : s ∈ X) (z : ℤ) :
    ∃ j < p, g ^ z • s = g ^ j • s := by
  have hpz : (0 : ℤ) < p := by exact_mod_cast hp
  refine ⟨(z % p).toNat, ?_, ?_⟩
  · have := Int.emod_lt_of_pos z hpz
    have := Int.emod_nonneg z hpz.ne'
    omega
  · have hq : (g ^ p) ^ (z / p) ∈ MulAction.stabilizer G s :=
      Subgroup.zpow_mem _ (hc.pow_mem_stabilizer hs) _
    have hz : z = (z % p).toNat + p * (z / p) := by
      have := Int.emod_add_mul_ediv z p
      have := Int.emod_nonneg z hpz.ne'
      omega
    conv_lhs => rw [hz]
    rw [zpow_add, zpow_mul, zpow_natCast, zpow_natCast, mul_smul, hq]

lemma zpow_mem (hc : Cyc g p X) (hp : 0 < p) {s : S} (hs : s ∈ X) (z : ℤ) : g ^ z • s ∈ X := by
  obtain ⟨j, -, hj⟩ := hc.zpow_eq hp hs z
  rw [hj]; exact hc.pow_mem hs j

/-- A point of `X` fixed by some `g ^ j`, `0 < j < p`, is fixed by `g` (`p` prime). -/
lemma fixed_of_pow (hc : Cyc g p X) (hp : p.Prime) {s : S} (hs : s ∈ X) {j : ℕ}
    (hj0 : 0 < j) (hjp : j < p) (h : g ^ j • s = s) : g • s = s := by
  have hcop : Nat.Coprime j p := by
    rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd hp]
    exact fun hd => absurd (Nat.le_of_dvd hj0 hd) (by omega)
  have hj : g ^ j ∈ MulAction.stabilizer G s := h
  have hg : g = (g ^ j) ^ (Nat.gcdA j p) * (g ^ p) ^ (Nat.gcdB j p) := by
    rw [← zpow_natCast, ← zpow_natCast, ← zpow_mul, ← zpow_mul, ← zpow_add,
      ← Nat.gcd_eq_gcd_ab, hcop.gcd_eq_one, Nat.cast_one, zpow_one]
  have : g ∈ MulAction.stabilizer G s := by
    rw [hg]
    exact Subgroup.mul_mem _ (Subgroup.zpow_mem _ hj _)
      (Subgroup.zpow_mem _ (hc.pow_mem_stabilizer hs) _)
  exact this

/-- On a non-fixed point of `X`, the powers `g ^ j`, `j < p`, are distinct. -/
lemma pow_inj (hc : Cyc g p X) (hp : p.Prime) {s : S} (hs : s ∈ X) (hns : g • s ≠ s)
    {i j : ℕ} (hi : i < p) (hj : j < p) (h : g ^ i • s = g ^ j • s) : i = j := by
  wlog hij : i ≤ j generalizing i j
  · exact (this hj hi h.symm (by omega)).symm
  by_contra hne
  have hpos : 0 < j - i := by omega
  have : g ^ (j - i) • s = s := by
    have e : g ^ j = g ^ i * g ^ (j - i) := by rw [← pow_add]; congr 1; omega
    rw [e, mul_smul] at h
    exact (smul_left_cancel _ h).symm
  exact hns (hc.fixed_of_pow hp hs hpos (by omega) this)

lemma nonfixed_pow (_hc : Cyc g p X) {s : S} (hns : g • s ≠ s) (j : ℕ) :
    g • (g ^ j • s) ≠ g ^ j • s := by
  intro h
  apply hns
  rw [smul_smul, ← pow_succ', pow_succ, mul_smul] at h
  exact smul_left_cancel _ h

end Cyc

/-! ### Orbit representatives -/

/-- A choice of a representative `r s` of the `⟨g⟩`-orbit of each point of `X`, and of the
exponent `ι s < p` with `g ^ ι s • r s = s`. -/
structure Reps (g : G) (p : ℕ) (X : Set S) (r : S → S) (ι : S → ℕ) : Prop where
  mem : ∀ s ∈ X, r s ∈ X
  smul : ∀ s ∈ X, r (g • s) = r s
  lt : ∀ s ∈ X, ι s < p
  spec : ∀ s ∈ X, g ^ ι s • r s = s

theorem Cyc.exists_reps (hc : Cyc g p X) (hp : 0 < p) : ∃ r ι, Reps g p X r ι := by
  classical
  let rel := MulAction.orbitRel (Subgroup.zpowers g) S
  let r : S → S := fun s => (Quotient.mk rel s).out
  have hr : ∀ s, ∃ z : ℤ, g ^ z • s = r s := by
    intro s
    have h := Quotient.mk_out (s := rel) s
    -- `h : r s ∈ orbit s`
    obtain ⟨⟨x, hx⟩, hxs⟩ := MulAction.mem_orbit_iff.mp h
    obtain ⟨z, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
    exact ⟨z, hxs⟩
  have hex : ∀ s ∈ X, ∃ j, j < p ∧ g ^ j • r s = s := by
    intro s hs
    obtain ⟨z, hz⟩ := hr s
    have hrs : r s ∈ X := hz ▸ hc.zpow_mem hp hs z
    obtain ⟨j, hj, hj'⟩ := hc.zpow_eq hp hrs (-z)
    refine ⟨j, hj, ?_⟩
    rw [← hj', ← hz, smul_smul, ← zpow_add, neg_add_cancel, zpow_zero, one_smul]
  refine ⟨r, fun s => if h : s ∈ X then Classical.choose (hex s h) else 0, ?_, ?_, ?_, ?_⟩
  · intro s hs
    obtain ⟨z, hz⟩ := hr s
    exact hz ▸ hc.zpow_mem hp hs z
  · intro s _
    show (Quotient.mk rel (g • s)).out = (Quotient.mk rel s).out
    congr 1
    apply Quotient.sound
    exact MulAction.mem_orbit_iff.mpr ⟨⟨g, Subgroup.mem_zpowers g⟩,
      by simp [Subgroup.smul_def]⟩
  · intro s hs
    simp only [hs, ↓reduceDIte]
    exact (Classical.choose_spec (hex s hs)).1
  · intro s hs
    simp only [hs, ↓reduceDIte]
    exact (Classical.choose_spec (hex s hs)).2

/-! ### Basic facts on `k[X]` -/

lemma map_mem_of_supported {M : Type*} [AddCommGroup M] [Module k M] {X : Set S}
    (f : (S →₀ k) →ₗ[k] M) (P : Submodule k M) (h : ∀ s ∈ X, f (single s 1) ∈ P) :
    ∀ x ∈ supported k k X, f x ∈ P := by
  intro x hx
  rw [Finsupp.supported_eq_span_single] at hx
  have hle : (Submodule.span k ((fun i => single i (1 : k)) '' X)).map f ≤ P := by
    rw [Submodule.map_span, Submodule.span_le]
    rintro _ ⟨_, ⟨s, hs, rfl⟩, rfl⟩
    exact h s hs
  exact hle (Submodule.mem_map_of_mem hx)

lemma pow_smul_of_fixed {s : S} (h : g • s = s) (j : ℕ) : g ^ j • s = s := by
  induction j with
  | zero => simp
  | succ j ih => rw [pow_succ, mul_smul, h, ih]

section Cyc

variable (hc : Cyc g p X)
include hc

lemma Cyc.act_mem {x : S →₀ k} (hx : x ∈ supported k k X) (j : ℕ) :
    act k (g ^ j) x ∈ supported k k X :=
  map_mem_of_supported _ _ (fun s hs => by
    rw [act_single]; exact single_mem_supported k _ (hc.pow_mem hs j)) x hx

lemma Cyc.act_g_mem {x : S →₀ k} (hx : x ∈ supported k k X) : act k g x ∈ supported k k X := by
  simpa using hc.act_mem hx 1

lemma Cyc.act_pow_p {x : S →₀ k} (hx : x ∈ supported k k X) : act k (g ^ p) x = x :=
  eqOn_supported (X := X) (act k (g ^ p)) LinearMap.id
    (fun s hs => by rw [act_single, hc.pow s hs]; rfl) x hx

lemma Cyc.tau_mem {x : S →₀ k} (hx : x ∈ supported k k X) : tau k g x ∈ supported k k X :=
  (supported k k X).sub_mem hx (hc.act_g_mem hx)

lemma Cyc.norm_mem {x : S →₀ k} (hx : x ∈ supported k k X) : norm k g p x ∈ supported k k X := by
  rw [norm_apply]; exact Submodule.sum_mem _ fun j _ => hc.act_mem hx j

end Cyc

lemma act_norm (g : G) (p : ℕ) (x : S →₀ k) :
    act k g (norm k g p x) = norm k g p (act k g x) := by
  simp only [norm_apply, map_sum, ← act_mul, ← pow_succ', ← pow_succ]

lemma Cyc.norm_act (hc : Cyc g p X) {x : S →₀ k} (hx : x ∈ supported k k X) :
    norm k g p (act k g x) = norm k g p x := by
  simp only [norm_apply, ← act_mul, ← pow_succ]
  have h := (Finset.sum_range_succ' (fun j => act k (g ^ j) x) p).symm.trans
    (Finset.sum_range_succ (fun j => act k (g ^ j) x) p)
  simp only [pow_zero, act_one, hc.act_pow_p hx] at h
  exact add_right_cancel h

lemma Cyc.tau_norm (hc : Cyc g p X) {x : S →₀ k} (hx : x ∈ supported k k X) :
    tau k g (norm k g p x) = 0 := by
  rw [tau_apply, act_norm, hc.norm_act hx, sub_self]

lemma Cyc.norm_tau (hc : Cyc g p X) {x : S →₀ k} (hx : x ∈ supported k k X) :
    norm k g p (tau k g x) = 0 := by
  rw [tau_apply, map_sub, hc.norm_act hx, sub_self]

/-- The fixed chains `k[X^g]`. -/
def fixedSet (g : G) (X : Set S) : Set S := {s | s ∈ X ∧ g • s = s}

lemma fixedSet_subset : fixedSet g X ⊆ X := fun _ h => h.1

lemma tau_fixed {t : S →₀ k} (ht : t ∈ supported k k (fixedSet g X)) : tau k g t = 0 := by
  have : act k g t = t :=
    eqOn_supported (X := fixedSet g X) (act k g) LinearMap.id
      (fun s hs => by rw [act_single, hs.2]; rfl) t ht
  rw [tau_apply, this, sub_self]

lemma act_pow_fixed {t : S →₀ k} (ht : t ∈ supported k k (fixedSet g X)) (j : ℕ) :
    act k (g ^ j) t = t :=
  eqOn_supported (X := fixedSet g X) (act k (g ^ j)) LinearMap.id
    (fun s hs => by rw [act_single, pow_smul_of_fixed hs.2]; rfl) t ht

lemma norm_fixed [CharP k p] {t : S →₀ k} (ht : t ∈ supported k k (fixedSet g X)) :
    norm k g p t = 0 := by
  rw [norm_apply]
  simp only [act_pow_fixed ht, Finset.sum_const, Finset.card_range]
  rw [← Nat.cast_smul_eq_nsmul k, CharP.cast_eq_zero, zero_smul]

lemma act_pow_apply_fixed (x : S →₀ k) {s : S} (hs : g • s = s) (j : ℕ) :
    act k (g ^ j) x s = x s := by
  rw [act_apply, inv_smul_eq_iff.mpr (pow_smul_of_fixed hs j).symm]

lemma norm_apply_fixed [CharP k p] (x : S →₀ k) {s : S} (hs : g • s = s) :
    norm k g p x s = 0 := by
  rw [norm_apply, Finsupp.finsetSum_apply]
  simp only [act_pow_apply_fixed x hs, Finset.sum_const, Finset.card_range]
  rw [← Nat.cast_smul_eq_nsmul k, CharP.cast_eq_zero, zero_smul]

lemma tau_apply_fixed (x : S →₀ k) {s : S} (hs : g • s = s) : tau k g x s = 0 := by
  rw [tau_apply, Finsupp.sub_apply, act_apply, inv_smul_eq_iff.mpr hs.symm, sub_self]

/-- An element of `k[X^g]` vanishing on all `g`-fixed points is zero. -/
lemma eq_zero_of_fixed {t : S →₀ k} (ht : t ∈ supported k k (fixedSet g X))
    (h : ∀ s, g • s = s → t s = 0) : t = 0 := by
  ext s
  by_cases hs : g • s = s
  · exact h s hs
  · exact (Finsupp.mem_supported' k t).mp ht s (fun h' => hs h'.2)

lemma norm_disj [CharP k p] (x : S →₀ k) (h : norm k g p x ∈ supported k k (fixedSet g X)) :
    norm k g p x = 0 :=
  eq_zero_of_fixed h fun _ hs => norm_apply_fixed x hs

lemma tau_disj (x : S →₀ k) (h : tau k g x ∈ supported k k (fixedSet g X)) :
    tau k g x = 0 :=
  eq_zero_of_fixed h fun _ hs => tau_apply_fixed x hs

lemma Cyc.norm_act_pow (hc : Cyc g p X) {x : S →₀ k} (hx : x ∈ supported k k X) (j : ℕ) :
    norm k g p (act k (g ^ j) x) = norm k g p x := by
  induction j with
  | zero => simp
  | succ j ih => rw [pow_succ', act_mul, hc.norm_act (hc.act_mem hx j), ih]

lemma tau_sum_Ico (y : S) {m : ℕ} (hm : m ≤ p) :
    tau k g (∑ i ∈ Finset.Ico m p, single (g ^ i • y) (1 : k)) =
      single (g ^ m • y) 1 - single (g ^ p • y) 1 := by
  calc _ = ∑ i ∈ Finset.range (p - m),
        (single (g ^ (m + i) • y) (1 : k) - single (g ^ (m + (i + 1)) • y) 1) := by
        rw [map_sum, Finset.sum_Ico_eq_sum_range]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [tau_apply, act_single, smul_smul, ← pow_succ']
        rfl
    _ = _ := by
        rw [Finset.sum_range_sub' (fun i => single (g ^ (m + i) • y) (1 : k)), add_zero,
          Nat.add_sub_cancel' hm]

/-! ### Orbit representatives: the homotopies -/

namespace Reps

variable {r : S → S} {ι : S → ℕ}

lemma r_pow (hR : Reps g p X r ι) (hc : Cyc g p X) {s : S} (hs : s ∈ X) (j : ℕ) :
    r (g ^ j • s) = r s := by
  induction j with
  | zero => simp
  | succ j ih => rw [pow_succ', mul_smul, hR.smul _ (hc.pow_mem hs j), ih]

lemma r_nonfixed (hR : Reps g p X r ι) {s : S} (hs : s ∈ X) (hns : g • s ≠ s) :
    g • r s ≠ r s := by
  intro h
  apply hns
  have e : s = r s := by
    have := hR.spec s hs; rw [pow_smul_of_fixed h] at this; exact this.symm
  rw [e, h]

lemma iota_unique (hR : Reps g p X r ι) (hc : Cyc g p X) (hp : p.Prime) {s : S} (hs : s ∈ X)
    (hns : g • s ≠ s) {j : ℕ} (hj : j < p) (h : g ^ j • r s = s) : j = ι s :=
  hc.pow_inj hp (hR.mem s hs) (hR.r_nonfixed hs hns) hj (hR.lt s hs) (h.trans (hR.spec s hs).symm)

end Reps

section Homotopy

variable (k) (g) (p) (X)
variable (r : S → S) (ι : S → ℕ)

open Classical in
/-- The value of the homotopy on a basis vector: `δ_{g^m r} ↦ ∑_{m ≤ i < p} δ_{g^i r}`. -/
noncomputable def hvec (s : S) : S →₀ k :=
  if s ∈ X ∧ g • s ≠ s then ∑ i ∈ Finset.Ico (ι s) p, single (g ^ i • r s) 1 else 0

/-- The (non-equivariant) homotopy `h`, with `τ h = 1 - π - s₀ σ` and
`h τ = 1 - π - σ s_{p-1}` on `k[X]`. -/
noncomputable def homotopy : (S →₀ k) →ₗ[k] (S →₀ k) :=
  Finsupp.linearCombination k (hvec k g p X r ι)

open Classical in
/-- Projection onto the `g`-fixed basis vectors. -/
noncomputable def fixProj : (S →₀ k) →ₗ[k] (S →₀ k) :=
  Finsupp.linearCombination k (fun s => if g • s = s then single s (1 : k) else 0)

open Classical in
/-- Projection onto the representatives `r s = s` of the free orbits. -/
noncomputable def sel0 : (S →₀ k) →ₗ[k] (S →₀ k) :=
  Finsupp.linearCombination k (fun s => if g • s ≠ s ∧ r s = s then single s (1 : k) else 0)

open Classical in
/-- Projection onto the last points `g • s = r s` of the free orbits. -/
noncomputable def selLast : (S →₀ k) →ₗ[k] (S →₀ k) :=
  Finsupp.linearCombination k (fun s => if g • s ≠ s ∧ g • s = r s then single s (1 : k) else 0)

variable {k g p X r ι}

lemma sel0_norm_single (hR : Reps g p X r ι) (hc : Cyc g p X) (hp : p.Prime) {s : S}
    (hs : s ∈ X) (hns : g • s ≠ s) :
    sel0 k g r (norm k g p (single s 1)) = single (r s) 1 := by
  classical
  have hp0 := hp.pos
  rw [norm_apply, map_sum]
  simp only [act_single, sel0, linearCombination_single, one_smul]
  have hterm : ∀ j ∈ Finset.range p,
      (if g • g ^ j • s ≠ g ^ j • s ∧ r (g ^ j • s) = g ^ j • s
        then single (g ^ j • s) (1 : k) else 0) =
      if j = (p - ι s) % p then single (r s) (1 : k) else 0 := by
    intro j hj
    rw [Finset.mem_range] at hj
    have hj0 : g ^ ((p - ι s) % p) • s = r s := by
      have hm := hR.lt s hs
      have e : g ^ ((p - ι s) % p) • s = g ^ ((p - ι s) % p + ι s) • r s := by
        rw [pow_add, mul_smul, hR.spec s hs]
      rw [e]
      rcases Nat.eq_zero_or_pos (ι s) with h0 | h0
      · rw [h0, Nat.sub_zero, Nat.mod_self, zero_add, pow_zero, one_smul]
      · rw [Nat.mod_eq_of_lt (by omega : p - ι s < p), Nat.sub_add_cancel hm.le,
          hc.pow _ (hR.mem s hs)]
    rw [hR.r_pow hc hs j]
    by_cases hjj : j = (p - ι s) % p
    · subst hjj
      rw [ite_eq_left ⟨hc.nonfixed_pow hns _, hj0.symm⟩, ite_eq_left rfl, hj0]
    · rw [ite_eq_right hjj, ite_eq_right]
      rintro ⟨-, h⟩
      exact hjj (hc.pow_inj hp hs hns hj (Nat.mod_lt _ hp0) (h.symm.trans hj0.symm))
  rw [Finset.sum_congr rfl hterm, Finset.sum_ite_eq' (Finset.range p),
    ite_eq_left (Finset.mem_range.mpr (Nat.mod_lt _ hp0))]

lemma tau_homotopy_single [CharP k p] (hR : Reps g p X r ι) (hc : Cyc g p X) (hp : p.Prime)
    {s : S} (hs : s ∈ X) :
    tau k g (homotopy k g p X r ι (single s 1)) =
      single s 1 - fixProj k g (single s 1) - sel0 k g r (norm k g p (single s 1)) := by
  classical
  simp only [homotopy, fixProj, linearCombination_single, one_smul]
  by_cases hns : g • s = s
  · have hmem : single s (1 : k) ∈ supported k k (fixedSet g X) :=
      single_mem_supported k _ ⟨hs, hns⟩
    simp [hvec, hns, norm_fixed (p := p) hmem]
  · rw [hvec, ite_eq_left ⟨hs, hns⟩, ite_eq_right hns, sub_zero, sel0_norm_single hR hc hp hs hns,
      tau_sum_Ico _ (hR.lt s hs).le, hR.spec s hs, hc.pow _ (hR.mem s hs)]

lemma homotopy_tau_single (hR : Reps g p X r ι) (hc : Cyc g p X) (hp : p.Prime)
    {s : S} (hs : s ∈ X) :
    homotopy k g p X r ι (tau k g (single s 1)) =
      single s 1 - fixProj k g (single s 1) - norm k g p (selLast k g r (single s 1)) := by
  classical
  simp only [homotopy, fixProj, selLast, tau_apply, act_single, map_sub,
    linearCombination_single, one_smul]
  by_cases hns : g • s = s
  · simp [hns]
  have hgs : g • s ∈ X := hc.mem s hs
  have hgns : g • g • s ≠ g • s := by simpa using hc.nonfixed_pow hns 1
  have hrg : r (g • s) = r s := hR.smul s hs
  have hm := hR.lt s hs
  have hspec : g ^ (ι s + 1) • r s = g • s := by
    rw [pow_succ', mul_smul, hR.spec s hs]
  rw [ite_eq_right hns, sub_zero, hvec, hvec, ite_eq_left ⟨hs, hns⟩, ite_eq_left ⟨hgs, hgns⟩, hrg,
    Finset.sum_eq_sum_Ico_succ_bot hm, hR.spec s hs]
  by_cases hlt : ι s + 1 < p
  · have hι : ι (g • s) = ι s + 1 :=
      (hR.iota_unique hc hp hgs hgns hlt (by rw [hrg, hspec])).symm
    have hne : ¬ (g • s ≠ s ∧ g • s = r s) := by
      rintro ⟨-, h⟩
      have := hR.iota_unique hc hp hs hns hlt
      have h0 : g ^ (ι s + 1) • r s = g ^ 0 • r s := by rw [hspec, pow_zero, one_smul, h]
      have := hc.pow_inj hp (hR.mem s hs) (hR.r_nonfixed hs hns) hlt hp.pos h0
      omega
    rw [hι, ite_eq_right hne, map_zero, sub_zero, add_sub_cancel_right]
  · have hp1 : ι s + 1 = p := by omega
    have hgr : g • s = r s := by rw [← hspec, hp1, hc.pow _ (hR.mem s hs)]
    have hι : ι (g • s) = 0 :=
      (hR.iota_unique hc hp hgs hgns hp.pos (by rw [hrg, pow_zero, one_smul, hgr])).symm
    rw [hι, ite_eq_left ⟨hns, hgr⟩, hp1, Finset.Ico_self, Finset.sum_empty, add_zero]
    congr 1
    have hsingle : single s (1 : k) = act k (g ^ ι s) (single (r s) 1) := by
      rw [act_single, hR.spec s hs]
    rw [hsingle, hc.norm_act_pow (single_mem_supported k _ (hR.mem s hs)), norm_apply,
      ← Finset.range_eq_Ico]
    simp only [act_single]

end Homotopy

/-! ### The kernels of `τ` and `σ` on `k[X]` -/

section Kernels

variable {r : S → S} {ι : S → ℕ}

lemma fixProj_mem {x : S →₀ k} (hx : x ∈ supported k k X) :
    fixProj k g x ∈ supported k k (fixedSet g X) := by
  classical
  refine map_mem_of_supported _ _ (fun s hs => ?_) x hx
  simp only [fixProj, linearCombination_single, one_smul]
  split_ifs with h
  · exact single_mem_supported k _ ⟨hs, h⟩
  · exact Submodule.zero_mem _

lemma selLast_mem {x : S →₀ k} (hx : x ∈ supported k k X) :
    selLast k g r x ∈ supported k k X := by
  classical
  refine map_mem_of_supported _ _ (fun s hs => ?_) x hx
  simp only [selLast, linearCombination_single, one_smul]
  split_ifs
  · exact single_mem_supported k _ hs
  · exact Submodule.zero_mem _

lemma homotopy_mem (hR : Reps g p X r ι) (hc : Cyc g p X) {x : S →₀ k}
    (hx : x ∈ supported k k X) : homotopy k g p X r ι x ∈ supported k k X := by
  classical
  refine map_mem_of_supported _ _ (fun s hs => ?_) x hx
  simp only [homotopy, linearCombination_single, one_smul, hvec]
  split_ifs
  · exact Submodule.sum_mem _ fun i _ =>
      single_mem_supported k _ (hc.pow_mem (hR.mem s hs) i)
  · exact Submodule.zero_mem _

lemma tau_homotopy [CharP k p] (hR : Reps g p X r ι) (hc : Cyc g p X) (hp : p.Prime)
    {x : S →₀ k} (hx : x ∈ supported k k X) :
    tau k g (homotopy k g p X r ι x) = x - fixProj k g x - sel0 k g r (norm k g p x) :=
  eqOn_supported (X := X) (tau k g ∘ₗ homotopy k g p X r ι)
    (LinearMap.id - fixProj k g - sel0 k g r ∘ₗ norm k g p)
    (fun s hs => by simpa using tau_homotopy_single hR hc hp hs) x hx

lemma homotopy_tau (hR : Reps g p X r ι) (hc : Cyc g p X) (hp : p.Prime)
    {x : S →₀ k} (hx : x ∈ supported k k X) :
    homotopy k g p X r ι (tau k g x) = x - fixProj k g x - norm k g p (selLast k g r x) :=
  eqOn_supported (X := X) (homotopy k g p X r ι ∘ₗ tau k g)
    (LinearMap.id - fixProj k g - norm k g p ∘ₗ selLast k g r)
    (fun s hs => by simpa using homotopy_tau_single hR hc hp hs) x hx

end Kernels

/-- `ker τ = σ k[X] + k[X^g]` on `k[X]`. -/
theorem Cyc.ker_tau (hc : Cyc g p X) (hp : p.Prime) {x : S →₀ k}
    (hx : x ∈ supported k k X) (h : tau k g x = 0) :
    ∃ a ∈ supported k k X, ∃ t ∈ supported k k (fixedSet g X), x = norm k g p a + t := by
  obtain ⟨r, ι, hR⟩ := hc.exists_reps hp.pos
  refine ⟨selLast k g r x, selLast_mem hx, fixProj k g x, fixProj_mem hx, ?_⟩
  have := homotopy_tau hR hc hp hx
  rw [h, map_zero] at this
  rw [sub_sub, eq_comm, sub_eq_zero] at this
  conv_lhs => rw [this]
  exact add_comm _ _

/-- `ker σ = τ k[X] + k[X^g]` on `k[X]`. -/
theorem Cyc.ker_norm [CharP k p] (hc : Cyc g p X) (hp : p.Prime) {x : S →₀ k}
    (hx : x ∈ supported k k X) (h : norm k g p x = 0) :
    ∃ a ∈ supported k k X, ∃ t ∈ supported k k (fixedSet g X), x = tau k g a + t := by
  obtain ⟨r, ι, hR⟩ := hc.exists_reps hp.pos
  refine ⟨homotopy k g p X r ι x, homotopy_mem hR hc hx, fixProj k g x, fixProj_mem hx, ?_⟩
  rw [tau_homotopy hR hc hp hx, h, map_zero, sub_zero, sub_add_cancel]

end CDCompact.Smith
