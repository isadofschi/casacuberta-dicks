/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.FamilyOrbit
import CDCompact.Shared.AlgebraicTopology.Smith.Euler

/-!
# Lefschetz numbers of finite-order elements, via Smith's orbit theorem

For an exact bounded complex `C` of finite permutation `G`-modules over `ℤ` (with nothing in
degree `0`), every `h ∈ G` has alternating fixed-cell count
`L(h) = Σ_k (-1)^k #(S_k)^h = 0` (`lefschetz_eq_zero`). For a CW complex, the augmentation
cell is fixed, so the unaugmented Lefschetz number is `1`.

The proof uses no traces:
* `euler_eq_zero`: an exact bounded complex of finite free `ℤ`-modules has Euler
  characteristic `0` (rank–nullity, telescoping).
* For `K = ⟨h⟩`, the orbit complex `C/K` is exact (`oExact_of_fExact`), so its Euler
  characteristic vanishes. Burnside's lemma turns this into `Σ_{x ∈ K} L(x) = 0`.
* `L(x)` depends only on `⟨x⟩`. Strong induction on the order then gives `L(h) = 0`.

`IsAdmissibleAction.exists_fixedPoint_of_isCyclic` (`Smith/LefschetzCW.lean`) deduces the cyclic Lefschetz
fixed point theorem.
-/

open Finsupp Set

namespace CDCompact.Smith

namespace PermComplex

universe v

variable {G : Type v} [Group G] [Finite G] (C : PermComplex.{0} G ℤ)

/-- The alternating count of `h`-fixed cells in degrees `≤ N`. -/
noncomputable def lef (N : ℕ) (h : G) : ℤ :=
  ∑ k ∈ Finset.range (N + 1), (-1 : ℤ) ^ k * (Nat.card {s : C.S k // h • s = s} : ℤ)

variable {C}

lemma lef_eq_of_zpowers_eq {N : ℕ} {x h : G} (he : Subgroup.zpowers x = Subgroup.zpowers h) :
    C.lef N x = C.lef N h := by
  have key : ∀ k (s : C.S k), x • s = s ↔ h • s = s := by
    intro k s
    have fix : ∀ a b : G, a ∈ Subgroup.zpowers b → b • s = s → a • s = s := by
      intro a b ha hb
      obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp ha
      exact (MulAction.mem_stabilizer_iff.mp
        (Subgroup.zpow_mem _ (MulAction.mem_stabilizer_iff.mpr hb) n))
    exact ⟨fix h x (he ▸ Subgroup.mem_zpowers h), fix x h (he.symm ▸ Subgroup.mem_zpowers x)⟩
  unfold lef
  refine Finset.sum_congr rfl fun k _ => ?_
  congr 2
  exact Nat.card_congr (Equiv.subtypeEquivRight (key k))

/-- **The orbit complex has Euler characteristic zero** (Smith's orbit theorem + rank–nullity). -/
lemma orbit_euler_eq_zero [∀ n, Finite (C.S n)] {N : ℕ} (hb : C.Bounded N) (h0 : IsEmpty (C.S 0))
    (hex : C.Exact) (K : Subgroup G) :
    ∑ k ∈ Finset.range (N + 1), (-1 : ℤ) ^ k * (Nat.card (OrbitQ K (C.S k)) : ℤ) = 0 := by
  classical
  have hY : C.FExact (fun _ => univ) := fun m => by simpa only [supported_univ] using hex m
  have hO := C.oExact_of_fExact hb h0 K (fun _ _ _ _ _ => trivial)
    (fun n z _ => by rw [supported_univ]; exact Submodule.mem_top) hY
  have hfam : ∀ n, C.oFam K (fun _ => univ) n = univ := fun n =>
    eq_univ_of_forall fun q => by
      obtain ⟨s, rfl⟩ := Quotient.mk_surjective q
      exact ⟨s, trivial, rfl⟩
  have hO' : ∀ m, ExactAt (C := fun n => OrbitQ K (C.S n) →₀ ℤ) (C.orbitD K) (fun _ => ⊤) m :=
    fun m => by simpa only [hfam, supported_univ] using hO m
  have hNQ : IsEmpty (OrbitQ K (C.S N)) := ⟨fun q => (hb N le_rfl).false q.out⟩
  exact euler_eq_zero (C.orbitD K) (fun n x => (C.orbitComplex K).dd n x) hO'
    ⟨fun q => h0.false q.out⟩ hNQ

/-- `Σ_{x ∈ K} L(x) = |K| · χ(C / K) = 0` for every subgroup `K`. -/
lemma sum_lef_eq_zero [∀ n, Finite (C.S n)] {N : ℕ} (hb : C.Bounded N) (h0 : IsEmpty (C.S 0))
    (hex : C.Exact) (K : Subgroup G) [Fintype K] :
    ∑ x : K, C.lef N (x : G) = 0 := by
  classical
  have : ∀ n, Fintype (C.S n) := fun n => Fintype.ofFinite _
  -- the orbit complex is exact
  have hY : C.FExact (fun _ => univ) := fun m => by simpa only [supported_univ] using hex m
  have hO := C.oExact_of_fExact hb h0 K (fun _ _ _ _ _ => trivial)
    (fun n z _ => by rw [supported_univ]; exact Submodule.mem_top) hY
  have hfam : ∀ n, C.oFam K (fun _ => univ) n = univ := fun n =>
    eq_univ_of_forall fun q => by
      obtain ⟨s, rfl⟩ := Quotient.mk_surjective q
      exact ⟨s, trivial, rfl⟩
  have hO' : ∀ m, ExactAt (C := fun n => OrbitQ K (C.S n) →₀ ℤ) (C.orbitD K) (fun _ => ⊤) m :=
    fun m => by simpa only [hfam, supported_univ] using hO m
  have hfinQ : ∀ n, Finite (OrbitQ K (C.S n)) := fun n => inferInstance
  have hNQ : IsEmpty (OrbitQ K (C.S N)) := ⟨fun q => (hb N le_rfl).false q.out⟩
  have hE := euler_eq_zero (C.orbitD K) (fun n x => (C.orbitComplex K).dd n x) hO'
    ⟨fun q => h0.false q.out⟩ hNQ
  -- Burnside in each degree
  have hB : ∀ k, (∑ x : K, (Nat.card {s : C.S k // (x : G) • s = s} : ℤ)) =
      (Nat.card K : ℤ) * Nat.card (OrbitQ K (C.S k)) := by
    intro k
    have := MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group K (C.S k)
    simp only [← Nat.card_eq_fintype_card] at this
    have h' := congrArg (Nat.cast : ℕ → ℤ) this
    push_cast at h'
    rw [mul_comm]
    exact h'
  calc ∑ x : K, C.lef N (x : G)
      = ∑ k ∈ Finset.range (N + 1), (-1 : ℤ) ^ k *
          ∑ x : K, (Nat.card {s : C.S k // (x : G) • s = s} : ℤ) := by
        unfold lef; rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun k _ => by rw [Finset.mul_sum]
    _ = (Nat.card K : ℤ) * ∑ k ∈ Finset.range (N + 1),
          (-1 : ℤ) ^ k * (Nat.card (OrbitQ K (C.S k)) : ℤ) := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun k _ => by rw [hB]; ring
    _ = 0 := by rw [hE, mul_zero]

/-- **Lefschetz numbers vanish** (augmented): `Σ_k (-1)^k #(S_k)^h = 0` for every `h`. -/
theorem lefschetz_eq_zero [∀ n, Finite (C.S n)] {N : ℕ} (hb : C.Bounded N)
    (h0 : IsEmpty (C.S 0)) (hex : C.Exact) : ∀ h : G, C.lef N h = 0 := by
  classical
  intro h
  induction hn : orderOf h using Nat.strong_induction_on generalizing h with
  | _ n ih =>
  have : Fintype (Subgroup.zpowers h) := Fintype.ofFinite _
  have hsum := sum_lef_eq_zero hb h0 hex (Subgroup.zpowers h)
  have hsplit : ∀ x : Subgroup.zpowers h,
      C.lef N (x : G) = if Subgroup.zpowers (x : G) = Subgroup.zpowers h then C.lef N h else 0 := by
    intro x
    split_ifs with he
    · exact lef_eq_of_zpowers_eq he
    · have hle : Subgroup.zpowers (x : G) ≤ Subgroup.zpowers h :=
        (Subgroup.zpowers_le).mpr x.2
      have hlt : orderOf (x : G) < n := by
        rw [← hn, ← Nat.card_zpowers, ← Nat.card_zpowers]
        exact Subgroup.card_lt_of_lt (lt_of_le_of_ne hle he)
      exact ih _ hlt _ rfl
  rw [Finset.sum_congr rfl fun x _ => hsplit x, Finset.sum_ite, Finset.sum_const_zero, add_zero,
    Finset.sum_const, nsmul_eq_mul] at hsum
  have hpos : 0 < (Finset.univ.filter fun x : Subgroup.zpowers h =>
      Subgroup.zpowers (x : G) = Subgroup.zpowers h).card :=
    Finset.card_pos.mpr ⟨⟨h, Subgroup.mem_zpowers h⟩, by simp⟩
  rcases mul_eq_zero.mp hsum with h1 | h1
  · exact absurd h1 (by exact_mod_cast hpos.ne')
  · exact h1

end PermComplex

end CDCompact.Smith
