/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Carrier
import CDCompact.Shared.AlgebraicTopology.OrderComplex.OrderChains
import CDCompact.Shared.AlgebraicTopology.OrderComplex.QIso

/-!
# Carriers on order complexes given by vertex sets

Acyclic carriers (`Carrier`) whose values are order complexes `Δ(T σ)` of vertex sets:

* `ptCarrier`: the carrier of the augmentation point (everything in degrees `≤ 1`, nothing
  above);
* `Kh`: the cone carrier `σ ↦ Δ(ι_{≥ σ₀})`, used for homotopies on `Δ(ι)`;
* `mkCarrier A T`: the carrier `σ ↦ Δ(T σ)` on `Δ(A)`, for acyclic `Δ(T σ)` monotone in faces;
  `carr_to` bounds the support of a homotopy carried by it.

`qisoAt_of_vretract` is the resulting retraction criterion: if a vertex-set function `R` sends
every chain of `Δ(A)` to an acyclic `Δ(R σ) ⊆ Δ(A')`, monotonically in faces, with `R σ = verts σ`
on `Δ(A')` and `Δ(R σ ∪ verts σ)` acyclic, then `Δ(A') ⊆ Δ(A)` is a homology equivalence.
-/

open Finsupp CDCompact.Smith Set

namespace CDCompact.Nerve

section Point

variable {ι : Type} [PartialOrder ι]

/-- The carrier of the augmentation point. -/
noncomputable def ptCarrier (M : ℕ → Type*) (m : ℕ) : Submodule ℤ (M m →₀ ℤ) :=
  if m ≤ 1 then ⊤ else ⊥

lemma ptCarrier_le {M : ℕ → Type*} (hM0 : IsEmpty (M 0)) {Q : ∀ m, Submodule ℤ (M m →₀ ℤ)}
    (hQ1 : Q 1 = ⊤) (m : ℕ) (hm : m ≤ 2) : ptCarrier M m ≤ Q m := by
  intro x hx
  match m, hm with
  | 0, _ => have : Subsingleton (M 0 →₀ ℤ) := ⟨fun a b => by ext t; exact hM0.elim t⟩
            rw [Subsingleton.elim x 0]; exact zero_mem _
  | 1, _ => rw [hQ1]; exact Submodule.mem_top
  | 2, _ =>
    simp only [ptCarrier, show ¬ (2 ≤ 1) by omega, ite_false, Submodule.mem_bot] at hx
    rw [hx]; exact zero_mem _

lemma mem_support_bdChain {n : ℕ} {σ : Chain ι (n + 1)} {τ : Chain ι n}
    (hτ : τ ∈ (bdChain σ).support) : ∃ i, τ = σ.face i := by
  classical
  by_contra hne
  push Not at hne
  apply Finsupp.mem_support_iff.mp hτ
  rw [bdChain, Finsupp.finsetSum_apply]
  refine Finset.sum_eq_zero fun i _ => ?_
  rw [Finsupp.smul_apply, single_apply, ite_eq_right_iff.mpr (fun h => absurd h.symm (hne i)),
    smul_zero]

lemma face_zero_ge {n : ℕ} (σ : Chain ι (n + 1)) (i : Fin (n + 2)) : σ.1 0 ≤ (σ.face i).1 0 :=
  σ.2.monotone (Fin.zero_le _)

lemma inP_mono {P Q : Set ι} (h : P ⊆ Q) : ∀ m, inP P m ⊆ inP Q m
  | 0 => fun _ _ => trivial
  | 1 => fun _ _ => trivial
  | _ + 2 => fun _ hs i => h (hs i)

end Point

section Cone

variable {ι : Type} [PartialOrder ι]

/-- Cones `Δ(ι_{≥ a₀})`. -/
noncomputable def Φh : ∀ n, oS ι n → ∀ m, Submodule ℤ (oS ι m →₀ ℤ)
  | 0, _ => fun _ => ⊥
  | 1, _ => ptCarrier (oS ι)
  | _ + 2, σ => fun m => supported ℤ ℤ (inP (Ici (σ.1 0)) m)

/-- The homotopy carrier. -/
noncomputable def Kh : Carrier (oS ι) (oS ι) where
  dS := od ι
  dT := od ι
  A := fun _ => univ
  Φ := Φh
  dS_dS := od_od
  A_closed := fun _ _ _ => by rw [supported_univ]; exact Submodule.mem_top
  exact := fun n σ _ m => exactAt_cone (a := σ.1 0) (Set.mem_Ici.mpr le_rfl) (fun _ hx => hx) m
  mono := fun n σ _ τ hτ m hm => by
    match n, σ, τ with
    | 0, _, τ => exact isEmptyElim (α := PEmpty) τ
    | 1, σ, τ =>
      exact ptCarrier_le (M := oS ι) (inferInstanceAs (IsEmpty PEmpty))
        (by change supported ℤ ℤ (inP _ 1) = ⊤; exact supported_univ) m hm
    | n + 2, σ, τ =>
      have hτ' : τ ∈ (bdChain (σ : Chain ι (n + 1))).support := by
        rwa [od_two_single, one_smul] at hτ
      obtain ⟨i, rfl⟩ := mem_support_bdChain hτ'
      exact supported_mono (inP_mono (Ici_subset_Ici.mpr (face_zero_ge σ i)) m)

end Cone

variable {α : Type} [PartialOrder α]

/-- The vertices of a chain. -/
def verts {n : ℕ} (σ : Chain α n) : Set α := range σ.1

lemma verts_face_subset {n : ℕ} (σ : Chain α (n + 1)) (i : Fin (n + 2)) :
    verts (σ.face i) ⊆ verts σ := by
  rintro _ ⟨k, rfl⟩; exact ⟨_, rfl⟩

lemma le_of_mem_verts {n : ℕ} (σ : Chain α n) {x : α} (hx : x ∈ verts σ) : σ.1 0 ≤ x := by
  obtain ⟨k, rfl⟩ := hx; exact σ.2.monotone (Fin.zero_le k)

lemma comparable_of_mem_verts {n : ℕ} (σ : Chain α n) {x y : α} (hx : x ∈ verts σ)
    (hy : y ∈ verts σ) : x < y ∨ x = y ∨ y < x := by
  obtain ⟨i, rfl⟩ := hx; obtain ⟨j, rfl⟩ := hy
  rcases lt_trichotomy i j with h | h | h
  · exact Or.inl (σ.2 h)
  · exact Or.inr (Or.inl (congrArg _ h))
  · exact Or.inr (Or.inr (σ.2 h))

/-- The carrier `σ ↦ Δ(T σ)`. -/
noncomputable def vcarr (T : ∀ n, Chain α n → Set α) : ∀ n, oS α n → ∀ m, Submodule ℤ (oS α m →₀ ℤ)
  | 0, _ => fun _ => ⊥
  | 1, _ => ptCarrier (oS α)
  | n + 2, σ => fun m => supported ℤ ℤ (inP (T n σ) m)

/-- A carrier on `Δ(A)` given by vertex sets. -/
noncomputable def mkCarrier (A : Set α) (T : ∀ n, Chain α n → Set α)
    (hex : ∀ n (σ : Chain α n), (∀ k, σ.1 k ∈ A) → ∀ m,
      ExactAt (od α) (fun j => supported ℤ ℤ (inP (T n σ) j)) m)
    (hmono : ∀ n (σ : Chain α (n + 1)), (∀ k, σ.1 k ∈ A) → ∀ i, T n (σ.face i) ⊆ T (n + 1) σ) :
    Carrier (oS α) (oS α) where
  dS := od α
  dT := od α
  A := inP A
  Φ := vcarr T
  dS_dS := od_od
  A_closed := fun n σ hσ => od_mem_inP A n (single_mem_supported ℤ 1 hσ)
  exact := fun n σ hσ m => hex n σ hσ m
  mono := fun n σ hσ τ hτ m hm => by
    match n, σ, τ with
    | 0, _, τ => exact isEmptyElim (α := PEmpty) τ
    | 1, σ, τ =>
      exact ptCarrier_le (M := oS α) (inferInstanceAs (IsEmpty PEmpty))
        (by change supported ℤ ℤ (inP _ 1) = ⊤; exact supported_univ) m hm
    | n + 2, σ, τ =>
      have hτ' : τ ∈ (bdChain (σ : Chain α (n + 1))).support := by
        rwa [od_two_single, one_smul] at hτ
      obtain ⟨i, rfl⟩ := mem_support_bdChain hτ'
      exact supported_mono (inP_mono (hmono n σ hσ i) m)

lemma carr_to (T : ∀ n, Chain α n → Set α) (A B : Set α)
    (hT : ∀ n (σ : Chain α n), (∀ k, σ.1 k ∈ A) → T n σ ⊆ B)
    (h : ∀ n, (oS α n →₀ ℤ) →ₗ[ℤ] (oS α (n + 1) →₀ ℤ))
    (hc : ∀ n (σ : oS α n), σ ∈ inP A n → h n (single σ 1) ∈ vcarr T n σ (n + 1)) (m : ℕ) :
    ∀ x ∈ supported ℤ ℤ (inP A (m + 1)), h (m + 1) x ∈ supported ℤ ℤ (inP B (m + 2)) := by
  intro x hx
  refine map_mem_of_supported (h (m + 1)) _ (fun σ hσ => ?_) x hx
  have := hc (m + 1) σ hσ
  match m, σ, hσ, this with
  | 0, _, _, this =>
    simp only [vcarr, ptCarrier, show ¬ (0 + 1 + 1 ≤ 1) by omega, ite_false,
      Submodule.mem_bot] at this
    rw [this]; exact zero_mem _
  | k + 1, σ, hσ, this => exact supported_mono (inP_mono (hT k σ hσ) (k + 3)) this

lemma qisoAt_refl {P : ∀ n, Submodule ℤ (oS α n →₀ ℤ)} (m : ℕ) :
    QIsoAt (od α) (od α) P P (fun _ => LinearMap.id) m :=
  ⟨fun z hz hdz => ⟨z, hz, hdz, 0, zero_mem _, by simp⟩,
   fun x _ _ w hw hxw => ⟨w, hw, hxw.symm⟩⟩

lemma exactAt_of_qisoAt_id {A' A : Set α} (hA'A : A' ⊆ A) {m : ℕ}
    (h : QIsoAt (od α) (od α) (fun n => supported ℤ ℤ (inP A' n))
      (fun n => supported ℤ ℤ (inP A n)) (fun _ => LinearMap.id) m) :
    ExactAt (od α) (fun n => supported ℤ ℤ (inP A' n)) m ↔
      ExactAt (od α) (fun n => supported ℤ ℤ (inP A n)) m :=
  exactAt_iff_of_qisoAt h (fun _ hx => supported_mono (inP_mono hA'A _) hx)
    (fun _ hx => supported_mono (inP_mono hA'A _) hx) (fun _ _ => rfl) (fun _ _ => rfl)

/-- **Vertex-set retractions are homology equivalences.** -/
theorem qisoAt_of_vretract (A A' : Set α) (hA'A : A' ⊆ A) (R : ∀ n, Chain α n → Set α)
    (hRsub : ∀ n (σ : Chain α n), (∀ k, σ.1 k ∈ A) → R n σ ⊆ A')
    (hRex : ∀ n (σ : Chain α n), (∀ k, σ.1 k ∈ A) → ∀ m,
      ExactAt (od α) (fun j => supported ℤ ℤ (inP (R n σ) j)) m)
    (hRmono : ∀ n (σ : Chain α (n + 1)), (∀ k, σ.1 k ∈ A) → ∀ i, R n (σ.face i) ⊆ R (n + 1) σ)
    (hRid : ∀ n (σ : Chain α n), (∀ k, σ.1 k ∈ A') → R n σ = verts σ)
    (hRUex : ∀ n (σ : Chain α n), (∀ k, σ.1 k ∈ A) → ∀ m,
      ExactAt (od α) (fun j => supported ℤ ℤ (inP (R n σ ∪ verts σ) j)) m) (m : ℕ) :
    QIsoAt (od α) (od α) (fun n => supported ℤ ℤ (inP A' n))
      (fun n => supported ℤ ℤ (inP A n)) (fun _ => LinearMap.id) m := by
  classical
  have hT0 : IsEmpty (oS α 0) := inferInstanceAs (IsEmpty PEmpty)
  let Kr := mkCarrier A R (fun n σ hσ m => hRex n σ hσ m)
    (fun n σ hσ i => hRmono n σ hσ i)
  obtain ⟨r, hr1⟩ := Kr.exists_carriedMap hT0 LinearMap.id
    (fun σ _ => by change _ ∈ ptCarrier (oS α) 1; simp [ptCarrier])
  have hall : ∀ n (x : oS α n →₀ ℤ), x ∈ supported ℤ ℤ (inP (Set.univ : Set α) n) → True :=
    fun _ _ _ => trivial
  -- `r` lands in `Δ(S ∖ {a})`
  have hrS : ∀ n, ∀ x ∈ supported ℤ ℤ (inP A n), r.f n x ∈ supported ℤ ℤ (inP A' n) := by
    intro n x hx
    refine map_mem_of_supported (r.f n) _ (fun σ hσ => ?_) x hx
    match n, σ, hσ with
    | 0, σ, _ => exact isEmptyElim (α := PEmpty) σ
    | 1, _, _ => change _ ∈ supported ℤ ℤ univ; rw [supported_univ]; exact Submodule.mem_top
    | k + 2, σ, hσ =>
      have := r.carries (k + 2) σ hσ
      exact supported_mono (inP_mono (hRsub k σ hσ) (k + 2)) this
  -- homotopy on `Δ(S ∖ {a})`
  let K1 := mkCarrier A' (fun _ σ => verts σ)
    (fun n σ _ m => exactAt_cone (a := σ.1 0) (show σ.1 0 ∈ verts σ from ⟨0, rfl⟩) (fun x hx => le_of_mem_verts σ hx) m)
    (fun n σ _ i => verts_face_subset σ i)
  have htv : ∀ {n} (σ : Chain α n), (∀ k, σ.1 k ∈ A') → R n σ = verts σ :=
    fun σ hσ => hRid _ σ hσ
  let idMap1 : K1.CarriedMap :=
    { f := fun _ => LinearMap.id
      carries := fun n σ hσ => by
        match n, σ with
        | 0, σ => exact isEmptyElim (α := PEmpty) σ
        | 1, _ => change _ ∈ ptCarrier (oS α) 1; simp [ptCarrier]
        | n + 2, σ => exact single_mem_supported ℤ 1 fun k => (⟨k, rfl⟩ : σ.1 k ∈ verts σ)
      chain := fun n x _ => rfl }
  let rMap1 : K1.CarriedMap :=
    { f := r.f
      carries := fun n σ hσ => by
        match n, σ with
        | 0, σ => exact isEmptyElim (α := PEmpty) σ
        | 1, σ => exact r.carries 1 σ trivial
        | n + 2, σ =>
          have := r.carries (n + 2) σ (fun k => hA'A (hσ k))
          change _ ∈ supported ℤ ℤ (inP (R n σ) (n + 2)) at this
          rw [htv σ hσ] at this
          exact this
      chain := fun n x hx => r.chain n x (supported_mono (inP_mono hA'A (n + 1)) hx) }
  obtain ⟨hA, hAc, hAid⟩ := Carrier.exists_homotopy idMap1 rMap1 (fun x _ => by
    change x = r.f 1 x; rw [hr1]; rfl)
  -- homotopy on `Δ(S)`
  let K2 := mkCarrier A (fun n σ => R n σ ∪ verts σ) (fun n σ hσ m => hRUex n σ hσ m)
    (fun n σ hσ i => union_subset_union (hRmono n σ hσ i) (verts_face_subset σ i))
  let idMap2 : K2.CarriedMap :=
    { f := fun _ => LinearMap.id
      carries := fun n σ hσ => by
        match n, σ with
        | 0, σ => exact isEmptyElim (α := PEmpty) σ
        | 1, _ => change _ ∈ ptCarrier (oS α) 1; simp [ptCarrier]
        | n + 2, σ =>
          exact single_mem_supported ℤ 1 fun k => (Or.inr ⟨k, rfl⟩ : σ.1 k ∈ R n σ ∪ verts σ)
      chain := fun n x _ => rfl }
  let rMap2 : K2.CarriedMap :=
    { f := r.f
      carries := fun n σ hσ => by
        match n, σ with
        | 0, σ => exact isEmptyElim (α := PEmpty) σ
        | 1, σ => exact r.carries 1 σ hσ
        | n + 2, σ =>
          exact supported_mono (inP_mono subset_union_left (n + 2)) (r.carries (n + 2) σ hσ)
      chain := fun n x hx => r.chain n x hx }
  obtain ⟨hB, hBc, hBid⟩ := Carrier.exists_homotopy idMap2 rMap2 (fun x _ => by
    change x = r.f 1 x; rw [hr1]; rfl)
  refine qisoAt_of_homotopy m (fun _ => LinearMap.id) r.f hA hB
    (fun z hz => hrS _ z hz) (fun w hw => hrS _ w hw)
    (fun z hz => r.chain m z hz) (fun w hw => r.chain (m + 1) w hw) ?_ ?_
    (fun x hx => hAid m x hx) (fun z hz => hBid m z hz)
  · exact carr_to _ A' A' (fun n σ hσ => fun y hy => by
      obtain ⟨j, rfl⟩ := hy; exact hσ j) hA (fun n σ hσ => hAc n σ hσ) m
  · exact carr_to _ A A (fun n σ hσ => union_subset (fun y hy => hA'A (hRsub n σ hσ hy))
      (fun y hy => by obtain ⟨j, rfl⟩ := hy; exact hσ j)) hB (fun n σ hσ => hBc n σ hσ) m

end CDCompact.Nerve
