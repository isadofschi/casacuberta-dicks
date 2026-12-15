/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.Defs
import CDCompact.OS.S2.Lemma23
import CDCompact.Shared.AlgebraicTopology.Smith.Euler
import CDCompact.Shared.AlgebraicTopology.CombComplex.Ops
import CDCompact.Shared.Algebra.ChainComplex.Restrict

/-!
# [OS02, Lemma 2.3] for chain-level `G`-complexes

* `euler_supported`: a finite exact subfamily `P ⊆ A` closed under `d` (as `supported` chains)
  has Euler characteristic `0`, counted with the augmentation. It comes from `Smith.euler_eq_zero`
  applied to the restricted complex `dRes` on the subtypes `P n`.
* `euler_fixOf`: in an augmented complex, an exact fixed part `C^L` has `χ = 1`.
* **`permLemma23`**: in a finite, bounded, augmented H-universal `(G, F)`-complex `C`, for
  `H ∈ F`, `i_F(H) = ∑_n (-1)^n · #{orbits of n-cells of type G/H}`. Same proof as the CW
  `osLemma23`: count cells by isotropy (`Nat.card_subtype_comp_eq_sum`), downward induction
  (`eq_one_sub_posetEuler`), orbits of type `G/H` (`card_stab_eq_relIndex_mul`).
-/

open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex

open CDCompact.ChainComplex

namespace CDCompact.OSChain

/-! ### Euler characteristic of an exact subfamily -/

section Supported

variable {A : ℕ → Type} (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)) (P : ∀ n, Set (A n))

variable {d P}
variable (hP : ∀ n (x : A (n + 1) →₀ ℤ), x ∈ supported ℤ ℤ (P (n + 1)) →
  d n x ∈ supported ℤ ℤ (P n))

include hP in
/-- **An exact finite subfamily closed under `d` has Euler characteristic `0`.** -/
theorem euler_supported [∀ n, Finite (A n)] (hdd : ∀ n x, d n (d (n + 1) x) = 0)
    (hex : ∀ m, ExactAt d (fun n => supported ℤ ℤ (P n)) m) (h0 : IsEmpty (P 0)) {N : ℕ}
    (hN : IsEmpty (P N)) :
    ∑ k ∈ Finset.range (N + 1), (-1 : ℤ) ^ k * (Nat.card (P k) : ℤ) = 0 := by
  have hdd' : ∀ n x, dRes d P n (dRes d P (n + 1) x) = 0 := fun n x => by
    show subtypeDomain _ (d n (mapDomain Subtype.val (dRes d P (n + 1) x))) = 0
    rw [← dRes_comm hP, hdd, subtypeDomain_zero]
  have hex' : ∀ m, ExactAt (C := fun n => ↥(P n) →₀ ℤ) (dRes d P) (fun _ => ⊤) m := fun m => by
    have h := Comb.exactAt_iff_of_injective (dA := dRes d P) (dB := d)
      (fun n => (Subtype.val : ↥(P n) → A n))
      (fun _ => Subtype.val_injective) (dRes_comm hP) (fun _ => univ) m
    simp only [supported_univ, image_univ, Subtype.range_coe] at h
    exact h.mpr (hex m)
  exact euler_eq_zero (A := fun n => ↥(P n)) (dRes d P) hdd' hex' h0 hN

end Supported

/-! ### Lemma 2.3 -/

variable {G : Type} [Group G] [Finite G] (C : PermComplex.{0} G ℤ)

/-- **`χ(C^L) = 1`** for an exact fixed part of a finite augmented complex with no cells from
`S (N + 2)` on. -/
theorem euler_fixOf (hA : C.IsAug) (hfin : C.IsFin) {N : ℕ} (hN : C.Bounded (N + 2))
    (L : Set G) (hL : C.FixExact L) :
    ∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (Nat.card (C.FixOf L (n + 2)) : ℤ) = 1 := by
  have : ∀ n, Finite (C.S n) := hfin
  have h := euler_supported (A := C.S) (d := C.d) (P := C.FixOf L)
    (fun n x hx => C.d_mem_fixOf L hx) C.dd hL
    (h0 := ⟨fun s => hA.empty0.false s.1⟩) (N := N + 2) ⟨fun s => (hN (N + 2) le_rfl).false s.1⟩
  rw [Finset.sum_range_succ, Finset.sum_range_succ', Finset.sum_range_succ'] at h
  have hE : Nat.card (C.FixOf L (N + 2)) = 0 :=
    @Nat.card_of_isEmpty _ ⟨fun s => (hN (N + 2) le_rfl).false s.1⟩
  have h0 : Nat.card (C.FixOf L 0) = 0 := @Nat.card_of_isEmpty _ ⟨fun s => hA.empty0.false s.1⟩
  have h1 : Nat.card (C.FixOf L 1) = 1 := by
    obtain ⟨u, hu⟩ := hA.point
    have : Unique (C.FixOf L 1) :=
      ⟨⟨⟨u, fun g _ => hu _⟩⟩, fun s => Subtype.ext (hu s.1)⟩
    exact Nat.card_unique
  rw [hE, h0, h1] at h
  have hshift : ∀ k, (-1 : ℤ) ^ (k + 1 + 1) * (Nat.card (C.FixOf L (k + 1 + 1)) : ℤ) =
      (-1 : ℤ) ^ k * (Nat.card (C.FixOf L (k + 2)) : ℤ) := fun k => by ring
  simp only [hshift] at h
  push_cast at h
  linarith

/-- The number of cells in `S (n + 2)` with isotropy exactly `K`. -/
noncomputable def stabCountP (n : ℕ) (K : Subgroup G) : ℕ :=
  Nat.card {s : C.S (n + 2) // stabilizer G s = K}

/-- The number of orbits of `n`-cells of type `G/H`. -/
noncomputable def orbTypeCount (H : Subgroup G) (n : ℕ) : ℕ :=
  Nat.card {ω : orbitRel.Quotient G (C.S (n + 2)) //
    ∃ i : C.S (n + 2), (Quotient.mk _ i : orbitRel.Quotient G (C.S (n + 2))) = ω ∧
      IsConjSubgroup (stabilizer G i) H}

variable {C}

open Classical in
/-- `∑_n (-1)^n #{n-cells with isotropy K} = 1 - χ(N(F_{>K}))`. -/
theorem stabEulerP_eq (hA : C.IsAug) (hfin : C.IsFin) {N : ℕ} (hN : C.Bounded (N + 2))
    {F : Set (Subgroup G)} (hU : C.HUniv F) :
    ∀ K ∈ F, ∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (stabCountP C n K : ℤ) =
      1 - posetEuler (famAbove F K) := by
  have : Fintype (Subgroup G) := Fintype.ofFinite _
  refine eq_one_sub_posetEuler F _ fun L hL => ?_
  refine Eq.trans ?_ (euler_fixOf C hA hfin hN L (hU.2 L hL))
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun n _ => ?_
  haveI : Fintype (C.S (n + 2)) := @Fintype.ofFinite _ (hfin (n + 2))
  have hcount : Nat.card (C.FixOf (L : Set G) (n + 2)) =
      ∑ K ∈ Finset.univ.filter (fun K => K ∈ F ∧ L ≤ K), stabCountP C n K := by
    have e : Nat.card (C.FixOf (L : Set G) (n + 2)) =
        Nat.card {s : C.S (n + 2) // (fun K => K ∈ F ∧ L ≤ K) (stabilizer G s)} :=
      Nat.card_congr (Equiv.subtypeEquivRight fun s => by
        rw [mem_fixOf_iff_le]
        exact ⟨fun h => ⟨hU.1 n s, h⟩, fun h => h.2⟩)
    rw [e]
    exact Nat.card_subtype_comp_eq_sum (stabilizer G) (fun K => K ∈ F ∧ L ≤ K)
  rw [hcount]
  push_cast
  rw [Finset.mul_sum]

/-- **[OS02, Lemma 2.3], chain level.** -/
theorem permLemma23 (hA : C.IsAug) (hfin : C.IsFin) {N : ℕ} (hN : C.Bounded (N + 2))
    {F : Set (Subgroup G)} (hU : C.HUniv F) (H : Subgroup G) (hH : H ∈ F) :
    eulerIndex F H = ∑ n ∈ Finset.range N, (-1 : ℚ) ^ n * (orbTypeCount C H n : ℚ) := by
  have ha := stabEulerP_eq hA hfin hN hU H hH
  have hcount : ∀ n, stabCountP C n H =
      H.relIndex (Subgroup.normalizer (H : Set G)) * orbTypeCount C H n := fun n => by
    haveI := hfin (n + 2)
    exact card_stab_eq_relIndex_mul H
  have hidx : (H.relIndex (Subgroup.normalizer (H : Set G)) : ℚ) ≠ 0 := by
    have : H.relIndex (Subgroup.normalizer (H : Set G)) ≠ 0 :=
      Subgroup.index_ne_zero_of_finite (H := H.subgroupOf (Subgroup.normalizer (H : Set G)))
    exact_mod_cast this
  have ha' : (((∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (stabCountP C n H : ℤ)) : ℤ) : ℚ) =
      (H.relIndex (Subgroup.normalizer (H : Set G)) : ℚ) *
        ∑ n ∈ Finset.range N, (-1 : ℚ) ^ n * (orbTypeCount C H n : ℚ) := by
    simp only [hcount]
    push_cast
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    ring
  rw [eulerIndex, div_eq_iff hidx]
  rw [ha] at ha'
  push_cast at ha'
  linear_combination ha'

end CDCompact.OSChain
