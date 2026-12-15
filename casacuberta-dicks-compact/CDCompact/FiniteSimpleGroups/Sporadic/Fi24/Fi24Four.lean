/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi24.Fi24Collapse
import CDCompact.FiniteSimpleGroups.Sporadic.Fi24.Fi24Kill
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup

/-!
# A four-subgroup family for `Fi₂₄′`, with no model of `Fi₂₄′`

`D = [A, A]` for TauCeti's Hall–Soicher group `A` (`≅` the `Fi₂₄′` carrier by
`fi24PrimeGroupMulEquivCommutator`). Split the Schreier generators `y x = a x` by `x`:
`C₁ = {d, g}`, `C₂ = {b, c}`, `C₃ = {e, i, j, k, l}`, `C₄ = {f, h}`. The member `K j` is the image
of the even block group `E j` under `ψ j` (`Fi24Paths`), whose domain `P j` is the product of the
symmetric groups of the path components of `Γ_j = {a} ∪ (nodes ∉ C_j)`. Then:
* `generate`: for `x ∉ C_j`, `y x = ψ_j (s_a s_x) ∈ K j`, so `y x` lies in the triple
  intersection of its own label, and the `y x` generate `D` (`closure_y`);
* `noWitnessFreeQuotient`: `K j` is a surjective image of `E j` (`noWitnessFreeQuotient_E1` … in `Fi24Kill`);
* `ne_top` (by Lagrange, no model): `D` contains `g11D` of order `11` (`orderOf_g11`, needs
  `Nontrivial D`), but `11 ∤ |P j|` (all blocks have at most 8 points).
This is a Coxeter-parabolic family on the 3-transposition presentation, not the `p`-local family
of [AS, (6.4)].
-/

namespace CDCompact.Fi24

open Equiv TauCeti TauCeti.Sporadic TauCeti.BraidGroup

/-! ### Generic members -/

/-- `ψ` restricted to `E`, with values in `D`. -/
noncomputable def memberHom {P : Type} [Group P] (E : Subgroup P) (ψ : P →* A)
    (h : ∀ x ∈ E, ψ x ∈ D) : E →* D :=
  (ψ.comp E.subtype).codRestrict D fun x => h x x.2

theorem mem_range_memberHom {P : Type} [Group P] {E : Subgroup P} {ψ : P →* A}
    {h : ∀ x ∈ E, ψ x ∈ D} {z : D} :
    z ∈ (memberHom E ψ h).range ↔ ∃ x ∈ E, ψ x = z := by
  constructor
  · rintro ⟨⟨x, hx⟩, rfl⟩
    exact ⟨x, hx, rfl⟩
  · rintro ⟨x, hx, hz⟩
    exact ⟨⟨x, hx⟩, Subtype.ext hz⟩

theorem y_mem_range {P : Type} [Group P] (sgn : P →* ℤˣ) (ψ : P →* A)
    (h : ∀ x ∈ sgn.ker, ψ x ∈ D) {x : Fin 12} (u v : P) (hu : ψ u = s 0) (hv : ψ v = s x)
    (su : sgn u = -1) (sv : sgn v = -1) : y x ∈ (memberHom sgn.ker ψ h).range := by
  rw [mem_range_memberHom]
  refine ⟨u * v, ?_, ?_⟩
  · rw [MonoidHom.mem_ker, map_mul, su, sv]
    decide
  · rw [map_mul, hu, hv]
    rfl

theorem ne_top_memberHom {P : Type} [Group P] [Fintype P] (E : Subgroup P) (ψ : P →* A)
    (h : ∀ x ∈ E, ψ x ∈ D) (hcard : ¬ 11 ∣ Fintype.card P) (hD : Nontrivial D) :
    (memberHom E ψ h).range ≠ ⊤ := by
  intro htop
  have hg : g11D ∈ (memberHom E ψ h).range := htop ▸ Subgroup.mem_top _
  obtain ⟨x, -, hx⟩ := mem_range_memberHom.mp hg
  apply hcard
  have h11 : orderOf (ψ x) = 11 := by
    rw [hx, Subgroup.orderOf_coe, orderOf_g11 hD]
  rw [← h11]
  exact (orderOf_map_dvd ψ x).trans orderOf_dvd_card

theorem sign_transposition {m : ℕ} (i : Fin (m - 1)) :
    Perm.sign (transposition i : Perm (Fin m)) = -1 := by
  rw [transposition_eq_swap, Perm.sign_swap (strand_ne_strandSucc i)]

/-! ### The four members -/

/-- `K₁ = ψ₁(E₁)`. -/
noncomputable def K1 : Subgroup D := (memberHom E1 psi1 psi1_mem).range
/-- `K₂ = ψ₂(E₂)`. -/
noncomputable def K2 : Subgroup D := (memberHom E2 psi2 psi2_mem).range
/-- `K₃ = ψ₃(E₃)`. -/
noncomputable def K3 : Subgroup D := (memberHom E3 psi3 psi3_mem).range
/-- `K₄ = ψ₄(E₄)`. -/
noncomputable def K4 : Subgroup D := (memberHom E4 psi4 psi4_mem).range

theorem noWitnessFreeQuotient_K1 : ∀ (N : Subgroup K1) [N.Normal], ¬ IsWitnessFreeSimple (K1 ⧸ N) :=
  noWitnessFreeQuotient_of_surjective _ (MonoidHom.rangeRestrict_surjective _) noWitnessFreeQuotient_E1
theorem noWitnessFreeQuotient_K2 : ∀ (N : Subgroup K2) [N.Normal], ¬ IsWitnessFreeSimple (K2 ⧸ N) :=
  noWitnessFreeQuotient_of_surjective _ (MonoidHom.rangeRestrict_surjective _) noWitnessFreeQuotient_E2
theorem noWitnessFreeQuotient_K3 : ∀ (N : Subgroup K3) [N.Normal], ¬ IsWitnessFreeSimple (K3 ⧸ N) :=
  noWitnessFreeQuotient_of_surjective _ (MonoidHom.rangeRestrict_surjective _) noWitnessFreeQuotient_E3
theorem noWitnessFreeQuotient_K4 : ∀ (N : Subgroup K4) [N.Normal], ¬ IsWitnessFreeSimple (K4 ⧸ N) :=
  noWitnessFreeQuotient_of_surjective _ (MonoidHom.rangeRestrict_surjective _) noWitnessFreeQuotient_E4

/-- Evaluates the order of a block group. -/
macro "card_decide" : tactic =>
  `(tactic| (simp only [Fintype.card_prod, Fintype.card_perm, Fintype.card_fin, Nat.factorial] <;>
    decide))

theorem K1_ne_top (hD : Nontrivial D) : K1 ≠ ⊤ :=
  ne_top_memberHom _ _ _ (by card_decide) hD
theorem K2_ne_top (hD : Nontrivial D) : K2 ≠ ⊤ :=
  ne_top_memberHom _ _ _ (by card_decide) hD
theorem K3_ne_top (hD : Nontrivial D) : K3 ≠ ⊤ :=
  ne_top_memberHom _ _ _ (by card_decide) hD
theorem K4_ne_top (hD : Nontrivial D) : K4 ≠ ⊤ :=
  ne_top_memberHom _ _ _ (by card_decide) hD

/-! ### Generators of the members

`gen j x ∈ P j` is the adjacent transposition of the node `x` in its path component (`1` for
`x ∉ Γ_j`), indexed `a, …, l`. -/

/-- On `l-k-a-b-c`, `e-f`, `j`, `h-i`. -/
def gen1 : Fin 12 → P1 :=
  ![(transposition 2, 1, 1, 1), (transposition 3, 1, 1, 1), (transposition 4, 1, 1, 1), 1,
    (1, transposition 0, 1, 1), (1, transposition 1, 1, 1), 1, (1, 1, 1, transposition 0),
    (1, 1, 1, transposition 1), (1, 1, transposition 0, 1), (transposition 1, 1, 1, 1),
    (transposition 0, 1, 1, 1)]

/-- On `l-k-a`, `j-g-f-e-d-h-i`. -/
def gen2 : Fin 12 → P2 :=
  ![(transposition 2, 1), 1, 1, (1, transposition 4), (1, transposition 3), (1, transposition 2),
    (1, transposition 1), (1, transposition 5), (1, transposition 6), (1, transposition 0),
    (transposition 1, 1), (transposition 0, 1)]

/-- On `a-b-c-d-h`, `f-g`. -/
def gen3 : Fin 12 → P3 :=
  ![(transposition 0, 1), (transposition 1, 1), (transposition 2, 1), (transposition 3, 1), 1,
    (1, transposition 0), (1, transposition 1), (transposition 4, 1), 1, 1, 1, 1]

/-- On `l-k-a-b-c-d-e`, `g-j`, `i`. -/
def gen4 : Fin 12 → P4 :=
  ![(transposition 2, 1, 1), (transposition 3, 1, 1), (transposition 4, 1, 1),
    (transposition 5, 1, 1), (transposition 6, 1, 1), 1, (1, transposition 0, 1), 1,
    (1, 1, transposition 0), (1, transposition 1, 1), (transposition 1, 1, 1),
    (transposition 0, 1, 1)]

theorem gen1_spec (x : Fin 12) (hx : x ∈ [0, 1, 2, 4, 5, 7, 8, 9, 10, 11]) :
    psi1 (gen1 x) = s x ∧ sign1 (gen1 x) = -1 := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [gen1, psi1, sign1, q6, qEF, qJ, qHI, sign_transposition]

theorem gen2_spec (x : Fin 12) (hx : x ∈ [0, 3, 4, 5, 6, 7, 8, 9, 10, 11]) :
    psi2 (gen2 x) = s x ∧ sign2 (gen2 x) = -1 := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [gen2, psi2, sign2, qLKA, qJI, sign_transposition]

theorem gen3_spec (x : Fin 12) (hx : x ∈ [0, 1, 2, 3, 5, 6, 7]) :
    psi3 (gen3 x) = s x ∧ sign3 (gen3 x) = -1 := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [gen3, psi3, sign3, qAH, qFG, sign_transposition]

theorem gen4_spec (x : Fin 12) (hx : x ∈ [0, 1, 2, 3, 4, 6, 8, 9, 10, 11]) :
    psi4 (gen4 x) = s x ∧ sign4 (gen4 x) = -1 := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [gen4, psi4, sign4, qLE, qGJ, qI, sign_transposition]

theorem y_mem_K1 (x : Fin 12) (hx : x ∈ [1, 2, 4, 5, 7, 8, 9, 10, 11]) : y x ∈ K1 :=
  have h0 := gen1_spec 0 (by decide)
  have hx := gen1_spec x (List.mem_cons_of_mem _ hx)
  y_mem_range sign1 psi1 psi1_mem _ _ h0.1 hx.1 h0.2 hx.2

theorem y_mem_K2 (x : Fin 12) (hx : x ∈ [3, 4, 5, 6, 7, 8, 9, 10, 11]) : y x ∈ K2 :=
  have h0 := gen2_spec 0 (by decide)
  have hx := gen2_spec x (List.mem_cons_of_mem _ hx)
  y_mem_range sign2 psi2 psi2_mem _ _ h0.1 hx.1 h0.2 hx.2

theorem y_mem_K3 (x : Fin 12) (hx : x ∈ [1, 2, 3, 5, 6, 7]) : y x ∈ K3 :=
  have h0 := gen3_spec 0 (by decide)
  have hx := gen3_spec x (List.mem_cons_of_mem _ hx)
  y_mem_range sign3 psi3 psi3_mem _ _ h0.1 hx.1 h0.2 hx.2

theorem y_mem_K4 (x : Fin 12) (hx : x ∈ [1, 2, 3, 4, 6, 8, 9, 10, 11]) : y x ∈ K4 :=
  have h0 := gen4_spec 0 (by decide)
  have hx := gen4_spec x (List.mem_cons_of_mem _ hx)
  y_mem_range sign4 psi4 psi4_mem _ _ h0.1 hx.1 h0.2 hx.2

/-! ### The family -/

/-- The members, indexed `0, …, 3`. -/
noncomputable def K : Fin 4 → Subgroup D := ![K1, K2, K3, K4]

/-- The label of `y (i + 1)`: `b, c ↦ C₂`, `d, g ↦ C₁`, `e, i, j, k, l ↦ C₃`, `f, h ↦ C₄`. -/
def label : Fin 11 → Fin 4 := ![1, 1, 0, 2, 3, 0, 3, 2, 2, 2, 2]

theorem y_mem_K (i : Fin 11) (j : Fin 4) (hj : j ≠ label i) : y i.succ ∈ K j := by
  fin_cases i <;> fin_cases j <;>
    first
    | exact (hj (by decide)).elim
    | exact y_mem_K1 _ (by decide)
    | exact y_mem_K2 _ (by decide)
    | exact y_mem_K3 _ (by decide)
    | exact y_mem_K4 _ (by decide)

/-- **A four-subgroup family for `D = [A, A] ≅ Fi₂₄′`** ([AS, (6.1)] form; Coxeter-parabolic
members, no model of `Fi₂₄′`). `hD : Nontrivial D` holds at the call site because `D` is
isomorphic to a simple group. -/
noncomputable def fourSubgroupData (hD : Nontrivial D) : FourSubgroupData D where
  K := K
  ne_top i := by
    fin_cases i
    exacts [K1_ne_top hD, K2_ne_top hD, K3_ne_top hD, K4_ne_top hD]
  noWitnessFreeQuotient i := by
    fin_cases i
    exacts [noWitnessFreeQuotient_K1, noWitnessFreeQuotient_K2, noWitnessFreeQuotient_K3, noWitnessFreeQuotient_K4]
  generate := by
    rw [eq_top_iff, ← closure_y, Subgroup.closure_le]
    rintro _ ⟨i, rfl⟩
    refine Subgroup.mem_iSup_of_mem (label i) ?_
    simp only [Subgroup.mem_iInf]
    exact fun j hj => y_mem_K i j hj

end CDCompact.Fi24
