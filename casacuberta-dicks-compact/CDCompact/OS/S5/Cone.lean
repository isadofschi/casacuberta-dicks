/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.Smith.FamilyOrbit
import CDCompact.Shared.AlgebraicTopology.OrderComplex.QIso

/-!
# Mapping cones of equivariant chain maps, and [OS02, Prop. 5.5] (map form)

For permutation complexes `A`, `B` and an equivariant chain map `f : A → B` that sends cells
fixed by `h` to chains supported on `h`-fixed cells (`EqChainMap`), the mapping cone `coneC f`
is a permutation complex (`Cone_{n+1} = B_{n+1} ⊕ A_n`). Main results:
* `coneC_exact`: if `f` is a homology isomorphism in every degree, the cone is exact;
* **`orbit_qisoAt`** ([OS02, Prop. 5.5], second statement): then `f / G` is a homology
  isomorphism of orbit complexes. Proof: Smith's orbit theorem (`oExact_of_fExact`) on the cone,
  and the orbits of `B ⊔ A` split as `B`-orbits ⊔ `A`-orbits (`oinl`, `oinr`).
-/

open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve

namespace CDCompact.OS5

variable {G : Type} [Group G]

/-- An equivariant chain map between permutation complexes, preserving fixed cells. -/
structure EqChainMap (A B : PermComplex.{0} G ℤ) where
  f : ∀ n, (A.S n →₀ ℤ) →ₗ[ℤ] (B.S n →₀ ℤ)
  comm : ∀ n x, B.d n (f (n + 1) x) = f n (A.d n x)
  equiv : ∀ n (g : G) x, f n (act ℤ g x) = act ℤ g (f n x)
  stab : ∀ n (h : G) (a : A.S n), h • a = a → f n (single a 1) ∈ supported ℤ ℤ {t | h • t = t}

namespace EqChainMap

variable {A B : PermComplex.{0} G ℤ} (φ : EqChainMap A B)

/-- The cells of the cone. -/
@[reducible] def coneS (A B : PermComplex.{0} G ℤ) : ℕ → Type
  | 0 => B.S 0
  | n + 1 => B.S (n + 1) ⊕ A.S n

@[reducible] def coneAct (A B : PermComplex.{0} G ℤ) : ∀ n, MulAction G (coneS A B n)
  | 0 => B.mulAction 0
  | n + 1 => @Sum.instMulAction G _ _ _ (B.mulAction (n + 1)) (A.mulAction n)

attribute [instance low] coneAct

/-- `B`-part and `A`-part of cone chains. -/
noncomputable def ιB (A B : PermComplex.{0} G ℤ) (n : ℕ) :
    (B.S (n + 1) →₀ ℤ) →ₗ[ℤ] (coneS A B (n + 1) →₀ ℤ) :=
  lmapDomain ℤ ℤ (Sum.inl : B.S (n + 1) → B.S (n + 1) ⊕ A.S n)

noncomputable def ιA (A B : PermComplex.{0} G ℤ) (n : ℕ) :
    (A.S n →₀ ℤ) →ₗ[ℤ] (coneS A B (n + 1) →₀ ℤ) :=
  lmapDomain ℤ ℤ (Sum.inr : A.S n → B.S (n + 1) ⊕ A.S n)

/-- The cone differential. -/
noncomputable def dC : ∀ n, (coneS A B (n + 1) →₀ ℤ) →ₗ[ℤ] (coneS A B n →₀ ℤ)
  | 0 => linearCombination ℤ (Sum.elim (fun b => B.d 0 (single b 1)) (fun a => φ.f 0 (single a 1)))
  | n + 1 => linearCombination ℤ (Sum.elim (fun b => ιB A B n (B.d (n + 1) (single b 1)))
      (fun a => ιB A B n (φ.f (n + 1) (single a 1)) - ιA A B n (A.d n (single a 1))))

lemma exists_split (n : ℕ) (x : coneS A B (n + 1) →₀ ℤ) : ∃ u v, x = ιB A B n u + ιA A B n v := by
  induction x using Finsupp.induction_linear with
  | zero => exact ⟨0, 0, by simp⟩
  | add x y hx hy =>
    obtain ⟨u, v, rfl⟩ := hx
    obtain ⟨u', v', rfl⟩ := hy
    exact ⟨u + u', v + v', by rw [map_add, map_add]; abel⟩
  | single c m =>
    rcases c with b | a
    · exact ⟨single b m, 0, by simp [ιB, ιA]⟩
    · exact ⟨0, single a m, by simp [ιB, ιA]⟩

lemma dC_zero_ιB (u : B.S 1 →₀ ℤ) : φ.dC 0 (ιB A B 0 u) = B.d 0 u := by
  induction u using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add]
  | single b c =>
    rw [ιB, lmapDomain_apply, mapDomain_single, dC, linearCombination_single, Sum.elim_inl,
      ← map_smul, smul_single_one]

lemma dC_zero_ιA (v : A.S 0 →₀ ℤ) : φ.dC 0 (ιA A B 0 v) = φ.f 0 v := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add]
  | single a c =>
    rw [ιA, lmapDomain_apply, mapDomain_single, dC, linearCombination_single, Sum.elim_inr,
      ← map_smul, smul_single_one]

lemma dC_succ_ιB (n : ℕ) (u : B.S (n + 2) →₀ ℤ) :
    φ.dC (n + 1) (ιB A B (n + 1) u) = ιB A B n (B.d (n + 1) u) := by
  induction u using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | single b c =>
    rw [ιB, lmapDomain_apply, mapDomain_single, dC, linearCombination_single, Sum.elim_inl,
      ← map_smul, ← map_smul, smul_single_one]

lemma dC_succ_ιA (n : ℕ) (v : A.S (n + 1) →₀ ℤ) :
    φ.dC (n + 1) (ιA A B (n + 1) v) = ιB A B n (φ.f (n + 1) v) - ιA A B n (A.d n v) := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy =>
    rw [map_add, map_add, hx, hy, map_add, map_add, map_add, map_add]; abel
  | single a c =>
    rw [ιA, lmapDomain_apply, mapDomain_single, dC, linearCombination_single, Sum.elim_inr,
      smul_sub, ← map_smul, ← map_smul, ← map_smul, ← map_smul, smul_single_one]


lemma split_eq_zero {n : ℕ} {u : B.S (n + 1) →₀ ℤ} {v : A.S n →₀ ℤ}
    (h : ιB A B n u + ιA A B n v = 0) : u = 0 ∧ v = 0 := by
  constructor
  · ext b
    have := congrArg (fun x => x (Sum.inl b)) h
    simp only [ιB, ιA, lmapDomain_apply, Finsupp.add_apply, Finsupp.coe_zero, Pi.zero_apply] at this
    rwa [mapDomain_apply_of_injective Sum.inl_injective,
      mapDomain_notin_range _ _ (by rintro ⟨a, ha⟩; cases ha), add_zero] at this
  · ext a
    have := congrArg (fun x => x (Sum.inr a)) h
    simp only [ιB, ιA, lmapDomain_apply, Finsupp.add_apply, Finsupp.coe_zero, Pi.zero_apply] at this
    rwa [mapDomain_apply_of_injective Sum.inr_injective,
      mapDomain_notin_range _ _ (by rintro ⟨b, hb⟩; cases hb), zero_add] at this

theorem dC_dC (n : ℕ) (x : coneS A B (n + 2) →₀ ℤ) : φ.dC n (φ.dC (n + 1) x) = 0 := by
  obtain ⟨u, v, rfl⟩ := exists_split (n + 1) x
  rw [map_add, φ.dC_succ_ιB, φ.dC_succ_ιA]
  rcases n with _ | n
  · rw [map_add, map_sub, φ.dC_zero_ιB, φ.dC_zero_ιB, φ.dC_zero_ιA, B.dd, φ.comm, sub_self,
      zero_add]
  · rw [map_add, map_sub, φ.dC_succ_ιB, φ.dC_succ_ιB, φ.dC_succ_ιA, B.dd, A.dd, map_zero,
      map_zero, sub_zero, ← map_sub, φ.comm, sub_self, map_zero, zero_add]

lemma act_ιB (n : ℕ) (g : G) (u : B.S (n + 1) →₀ ℤ) :
    act ℤ g (ιB A B n u) = ιB A B n (act ℤ g u) := by
  simp only [act, ιB, lmapDomain_apply, ← mapDomain_comp]
  rfl

lemma act_ιA (n : ℕ) (g : G) (v : A.S n →₀ ℤ) :
    act ℤ g (ιA A B n v) = ιA A B n (act ℤ g v) := by
  simp only [act, ιA, lmapDomain_apply, ← mapDomain_comp]
  rfl

theorem dC_act_zero (g : G) (x : coneS A B 1 →₀ ℤ) :
    φ.dC 0 (act ℤ g x) = act ℤ g (φ.dC 0 x) := by
  obtain ⟨u, v, rfl⟩ := exists_split 0 x
  rw [map_add, act_ιB, act_ιA, map_add, φ.dC_zero_ιB, φ.dC_zero_ιA, map_add, φ.dC_zero_ιB,
    φ.dC_zero_ιA, B.equivariant, φ.equiv, map_add]

theorem dC_act_succ (n : ℕ) (g : G) (x : coneS A B (n + 2) →₀ ℤ) :
    φ.dC (n + 1) (act ℤ g x) = act ℤ g (φ.dC (n + 1) x) := by
  obtain ⟨u, v, rfl⟩ := exists_split (n + 1) x
  rw [map_add, act_ιB, act_ιA, map_add, φ.dC_succ_ιB, φ.dC_succ_ιA, map_add, φ.dC_succ_ιB,
    φ.dC_succ_ιA, B.equivariant, φ.equiv, A.equivariant, map_add, map_sub, act_ιB, act_ιB,
    act_ιA]

lemma ιB_mem {n : ℕ} {h : G} {u : B.S (n + 1) →₀ ℤ} (hu : u ∈ supported ℤ ℤ {t | h • t = t}) :
    ιB A B n u ∈ supported ℤ ℤ {t | h • t = t} := by
  refine map_mem_of_supported (X := {t | h • t = t}) _ _ (fun t ht => ?_) _ hu
  rw [ιB, lmapDomain_apply, mapDomain_single]
  exact single_mem_supported ℤ _ (show h • (Sum.inl t : B.S (n + 1) ⊕ A.S n) = Sum.inl t by
    rw [Sum.smul_inl, show h • t = t from ht])

lemma ιA_mem {n : ℕ} {h : G} {v : A.S n →₀ ℤ} (hv : v ∈ supported ℤ ℤ {t | h • t = t}) :
    ιA A B n v ∈ supported ℤ ℤ {t | h • t = t} := by
  refine map_mem_of_supported (X := {t | h • t = t}) _ _ (fun t ht => ?_) _ hv
  rw [ιA, lmapDomain_apply, mapDomain_single]
  exact single_mem_supported ℤ _ (show h • (Sum.inr t : B.S (n + 1) ⊕ A.S n) = Sum.inr t by
    rw [Sum.smul_inr, show h • t = t from ht])

theorem dC_stab_zero (h : G) (c : coneS A B 1) (hc : h • c = c) :
    φ.dC 0 (single c 1) ∈ supported ℤ ℤ {t | h • t = t} := by
  rcases c with b | a
  · have hb : h • b = b := Sum.inl_injective hc
    have : single (Sum.inl b : coneS A B 1) (1 : ℤ) = ιB A B 0 (single b 1) := by simp [ιB]
    rw [this, φ.dC_zero_ιB]; exact B.stab 0 h b hb
  · have ha : h • a = a := Sum.inr_injective hc
    have : single (Sum.inr a : coneS A B 1) (1 : ℤ) = ιA A B 0 (single a 1) := by simp [ιA]
    rw [this, φ.dC_zero_ιA]; exact φ.stab 0 h a ha

theorem dC_stab_succ (n : ℕ) (h : G) (c : coneS A B (n + 2)) (hc : h • c = c) :
    φ.dC (n + 1) (single c 1) ∈ supported ℤ ℤ {t | h • t = t} := by
  rcases c with b | a
  · have hb : h • b = b := Sum.inl_injective hc
    have : single (Sum.inl b : coneS A B (n + 2)) (1 : ℤ) = ιB A B (n + 1) (single b 1) := by
      simp [ιB]
    rw [this, φ.dC_succ_ιB]; exact ιB_mem (B.stab _ h b hb)
  · have ha : h • a = a := Sum.inr_injective hc
    have : single (Sum.inr a : coneS A B (n + 2)) (1 : ℤ) = ιA A B (n + 1) (single a 1) := by
      simp [ιA]
    rw [this, φ.dC_succ_ιA]
    exact sub_mem (ιB_mem (φ.stab _ h a ha)) (ιA_mem (A.stab _ h a ha))

/-- **The mapping cone**, a permutation complex. -/
@[reducible] noncomputable def coneC : PermComplex.{0} G ℤ where
  S := coneS A B
  mulAction := coneAct A B
  d := φ.dC
  dd := φ.dC_dC
  equivariant n := match n with
    | 0 => φ.dC_act_zero
    | n + 1 => φ.dC_act_succ n
  stab n := match n with
    | 0 => φ.dC_stab_zero
    | n + 1 => φ.dC_stab_succ n

/-- **The cone of a homology isomorphism is exact.** -/
theorem coneC_exact (hA0 : IsEmpty (A.S 0))
    (hq : ∀ m, QIsoAt A.d B.d (fun _ => ⊤) (fun _ => ⊤) φ.f m) : φ.coneC.Exact := by
  intro m z _ hz
  change φ.dC m z = 0 at hz
  obtain ⟨y, x, rfl⟩ := exists_split m z
  rcases m with _ | k
  · have hx : x = 0 := Subsingleton.elim _ _
    subst hx
    rw [map_zero, add_zero, φ.dC_zero_ιB] at hz
    obtain ⟨x', -, hx', w', -, hw'⟩ := (hq 0).1 y Submodule.mem_top hz
    refine ⟨ιB A B 1 w' + ιA A B 1 x', Submodule.mem_top, ?_⟩
    change φ.dC 1 _ = _
    rw [map_add, φ.dC_succ_ιB, φ.dC_succ_ιA, hx', map_zero, sub_zero, ← map_add, ← hw',
      sub_add_cancel]
    simp
  · rw [map_add, φ.dC_succ_ιB, φ.dC_succ_ιA] at hz
    have hz' : ιB A B k (B.d (k + 1) y + φ.f (k + 1) x) + ιA A B k (-A.d k x) = 0 := by
      rw [map_add, map_neg, ← hz]; abel
    obtain ⟨h1, h2⟩ := split_eq_zero hz'
    rw [neg_eq_zero] at h2
    have hfx : φ.f (k + 1) x = B.d (k + 1) (-y) := by
      rw [map_neg, eq_neg_iff_add_eq_zero, add_comm (φ.f (k + 1) x)]; exact h1
    obtain ⟨v, -, hv⟩ := (hq k).2 x Submodule.mem_top h2 (-y) Submodule.mem_top hfx
    have hy' : B.d (k + 1) (y + φ.f (k + 2) v) = 0 := by
      rw [map_add, φ.comm, hv]; exact h1
    obtain ⟨x', -, hx', w', -, hw'⟩ := (hq (k + 1)).1 _ Submodule.mem_top hy'
    refine ⟨ιB A B (k + 2) w' + ιA A B (k + 2) (x' - v), Submodule.mem_top, ?_⟩
    change φ.dC (k + 2) _ = _
    rw [map_add, φ.dC_succ_ιB, φ.dC_succ_ιA, ← hw']
    simp only [map_sub, map_add, map_neg, hx', hv, zero_sub]
    abel

end EqChainMap

end CDCompact.OS5
