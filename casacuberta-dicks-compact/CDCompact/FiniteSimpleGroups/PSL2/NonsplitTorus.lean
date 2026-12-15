/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Uniqueness
import CDCompact.Shared.GroupTheory.Subgroup.Dihedral

/-!
# `PSL₂(q)`: the nonsplit torus and its normalizer

Fix an irreducible monic quadratic `f = X² - t X + n` over `F` (`PSL2.nsT`, `PSL2.nsN`; one
exists because `(r, s) ↦ (r + s, r s)` is not injective on `F × F`), and let
`E = F[X]/(f) = 𝔽_{q²}` with root `ω` (`PSL2.nsE`, `PSL2.nsω`). Then:

* `PSL2.nonsplitSL F` = the matrices `d + c C` of determinant one (`C` the companion matrix of
  `f`), i.e. `{A : A₀₁ = -n A₁₀, A₀₀ = A₁₁ + t A₁₀}`; it is the stabilizer of `ω ∈ P¹(E)` under
  `SL₂(F) ⊂ GL₂(E)` (`PSL2.smul_root_eq_iff`), the orbit of `ω` is `P¹(E) ∖ P¹(F)` of size
  `q(q-1)`, so `|nonsplitSL| = q + 1`; it embeds into `E` via the eigenvalue `c ω + d`, so it is
  cyclic;
* `PSL2.nonsplitTorus F = Tp` (its image in `PSL₂(F)`): `|Tp| · d = q + 1`, `Tp` cyclic;
* `PSL2.nonsplitNormalizer F = Np = N_G(Tp)`: `|Np| = 2 |Tp|`; an element `w'` of trace `0`
  swapping `ω, ω̄ = t - ω` inverts `Tp`, `w'² = 1`, and `Np = Tp ∪ Tp w'`;
* `Np` is the unique conjugate of `Np` containing `Tp` (`|Tp| ≥ 3`), and for `|Tp|` odd all
  involutions of `Np` are `Np`-conjugate.
-/

open Subgroup (conjugateBy_eq_of_mem)
open Matrix MulAction OnePoint Polynomial
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PSL2

variable (F : Type*) [Field F] [Fintype F] [DecidableEq F]

/-! ### An irreducible quadratic -/

theorem exists_irreducible_quadratic : ∃ t n : F, ∀ x : F, x ^ 2 - t * x + n ≠ 0 := by
  let φ : F × F → F × F := fun rs => (rs.1 + rs.2, rs.1 * rs.2)
  have hni : ¬ Function.Injective φ := by
    intro h
    have := @h (0, 1) (1, 0) (by simp [φ])
    simp at this
  have hns : ¬ Function.Surjective φ := fun hs => hni (Finite.injective_iff_surjective.mpr hs)
  simp only [Function.Surjective, not_forall, not_exists] at hns
  obtain ⟨⟨t, n⟩, h⟩ := hns
  refine ⟨t, n, fun x hx => h (x, t - x) ?_⟩
  simp only [φ, Prod.mk.injEq]
  exact ⟨by ring, by linear_combination -hx⟩

/-- Trace coefficient of the chosen irreducible quadratic. -/
noncomputable def nsT : F := (exists_irreducible_quadratic F).choose

/-- Norm coefficient of the chosen irreducible quadratic. -/
noncomputable def nsN : F := (exists_irreducible_quadratic F).choose_spec.choose

theorem nsT_spec (x : F) : x ^ 2 - nsT F * x + nsN F ≠ 0 :=
  (exists_irreducible_quadratic F).choose_spec.choose_spec x

/-- The norm form `Q(c, d) = d² + t c d + n c²` (`= det (d + c C)`). -/
def nsQ (c d : F) : F := d ^ 2 + nsT F * c * d + nsN F * c ^ 2

variable {F}

theorem nsQ_eq_zero {c d : F} (h : nsQ F c d = 0) : c = 0 ∧ d = 0 := by
  by_cases hc : c = 0
  · refine ⟨hc, ?_⟩
    rw [nsQ, hc] at h
    simpa using h
  · exfalso
    have hci : c * c⁻¹ = 1 := mul_inv_cancel₀ hc
    apply nsT_spec F (-d * c⁻¹)
    rw [nsQ] at h
    linear_combination (c⁻¹ ^ 2) * h + (-(nsT F) * d * c⁻¹ - nsN F * (c * c⁻¹ + 1)) * hci

theorem nsN_ne_zero : nsN F ≠ 0 := by
  intro h
  apply nsT_spec F 0
  rw [h]
  ring

/-- `Q` takes every value. -/
theorem nsQ_surjective (a : F) : ∃ c d : F, nsQ F c d = a := by
  by_cases h2 : ringChar F = 2
  · obtain ⟨b, hb⟩ := exists_sq_of_char_two h2 a
    exact ⟨0, b, by rw [nsQ]; linear_combination hb⟩
  · have h2' := two_ne_zero_of_ringChar h2
    obtain ⟨i, h2i⟩ : ∃ i : F, 2 * i = 1 := ⟨2⁻¹, mul_inv_cancel₀ h2'⟩
    have hδ0 : nsN F - nsT F ^ 2 * i ^ 2 ≠ 0 := by
      intro h0
      apply nsT_spec F (nsT F * i)
      linear_combination h0 + (nsT F ^ 2 * i) * h2i
    have hodd := FiniteField.odd_card_of_char_ne_two h2
    obtain ⟨u, v, huv⟩ := FiniteField.exists_root_sum_quadratic
      (f := Polynomial.X ^ 2)
      (g := Polynomial.C (nsN F - nsT F ^ 2 * i ^ 2) * Polynomial.X ^ 2 - Polynomial.C a)
      ((Polynomial.degree_X_pow 2).trans (by norm_num))
      (degree_C_mul_X_sq_sub_C _ hδ0 a)
      hodd
    simp only [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X,
      Polynomial.eval_sub] at huv
    refine ⟨v, u - nsT F * v * i, ?_⟩
    rw [nsQ]
    linear_combination huv + (nsT F ^ 2 * v ^ 2 * i - nsT F * u * v) * h2i

/-! ### The nonsplit torus of `SL₂(F)` -/

variable (F)

/-- The nonsplit torus of `SL₂(F)`: the matrices `d + c C` of determinant one. -/
def nonsplitSL : Subgroup SL(2, F) where
  carrier := {A | A 0 1 = -nsN F * A 1 0 ∧ A 0 0 = A 1 1 + nsT F * A 1 0}
  one_mem' := by simp
  mul_mem' := by
    rintro A B ⟨ha1, ha2⟩ ⟨hb1, hb2⟩
    simp only [Set.mem_setOf_eq, SL_mul_apply, ha1, ha2, hb1, hb2]
    constructor <;> ring
  inv_mem' := by
    rintro A ⟨ha1, ha2⟩
    simp only [Set.mem_setOf_eq, Matrix.SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two,
      Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.empty_val', Matrix.cons_val_fin_one, ha1, ha2]
    constructor <;> ring

variable {F}

theorem mem_nonsplitSL_iff {A : SL(2, F)} :
    A ∈ nonsplitSL F ↔ A 0 1 = -nsN F * A 1 0 ∧ A 0 0 = A 1 1 + nsT F * A 1 0 := Iff.rfl

theorem center_le_nonsplitSL : Subgroup.center SL(2, F) ≤ nonsplitSL F := by
  intro A hA
  rcases mem_center_SL_iff.mp hA with rfl | rfl
  · exact Subgroup.one_mem _
  · rw [mem_nonsplitSL_iff]
    simp

theorem det_nonsplitSL {A : SL(2, F)} (hA : A ∈ nonsplitSL F) : nsQ F (A 1 0) (A 1 1) = 1 := by
  have h := SL_det A
  rw [hA.1, hA.2] at h
  rw [nsQ]
  linear_combination h

theorem nonsplitSL_ext {A B : SL(2, F)} (hA : A ∈ nonsplitSL F) (hB : B ∈ nonsplitSL F)
    (h10 : A 1 0 = B 1 0) (h11 : A 1 1 = B 1 1) : A = B := by
  ext i j
  fin_cases i <;> fin_cases j
  · simp [hA.2, hB.2, h10, h11]
  · simp [hA.1, hB.1, h10]
  · simpa using h10
  · simpa using h11

/-! ### The quadratic extension `E = F[X]/(f)` -/

variable (F)

/-- The chosen irreducible quadratic `X² - t X + n`. -/
noncomputable def nsPoly : F[X] := X ^ 2 - C (nsT F) * X + C (nsN F)

theorem nsPoly_monic : (nsPoly F).Monic := by
  unfold nsPoly
  monicity!

theorem nsPoly_natDegree : (nsPoly F).natDegree = 2 := by
  unfold nsPoly
  compute_degree!

theorem nsPoly_irreducible : Irreducible (nsPoly F) := by
  rw [Polynomial.Monic.irreducible_iff_roots_eq_zero_of_degree_le_three (nsPoly_monic F)
    (by rw [nsPoly_natDegree]) (by rw [nsPoly_natDegree]; norm_num)]
  refine Multiset.eq_zero_of_forall_notMem fun x hx => ?_
  rw [Polynomial.mem_roots (nsPoly_monic F).ne_zero, Polynomial.IsRoot, nsPoly] at hx
  simp only [eval_add, eval_sub, eval_pow, eval_X, eval_mul, eval_C] at hx
  exact nsT_spec F x hx

instance : Fact (Irreducible (nsPoly F)) := ⟨nsPoly_irreducible F⟩

/-- `E = 𝔽_{q²}`. -/
abbrev nsE : Type _ := AdjoinRoot (nsPoly F)

/-- The root `ω` of `f` in `E`. -/
noncomputable def nsω : nsE F := AdjoinRoot.root (nsPoly F)

variable {F}

local notation "ι" => algebraMap F (nsE F)

theorem nsω_sq : nsω F ^ 2 = ι (nsT F) * nsω F - ι (nsN F) := by
  have h : AdjoinRoot.mk (nsPoly F) (X ^ 2 - C (nsT F) * X + C (nsN F)) = 0 :=
    AdjoinRoot.mk_self
  simp only [map_add, map_sub, map_pow, map_mul, AdjoinRoot.mk_X, AdjoinRoot.mk_C] at h
  rw [← AdjoinRoot.algebraMap_eq] at h
  rw [nsω]
  linear_combination h

/-- `1, ω` are linearly independent over `F`. -/
theorem nsω_indep {a b : F} (h : ι a * nsω F + ι b = 0) : a = 0 ∧ b = 0 := by
  by_cases ha : a = 0
  · refine ⟨ha, ?_⟩
    rw [ha, map_zero, zero_mul, zero_add] at h
    exact (map_eq_zero_iff _ (algebraMap F (nsE F)).injective).mp h
  · exfalso
    have hai : a * a⁻¹ = 1 := mul_inv_cancel₀ ha
    have hω : nsω F = -ι b * ι a⁻¹ := by
      have : ι a * ι a⁻¹ = 1 := by rw [← map_mul, hai, map_one]
      linear_combination (ι a⁻¹) * h - nsω F * this
    apply nsT_spec F (-b * a⁻¹)
    apply (algebraMap F (nsE F)).injective
    simp only [map_add, map_sub, map_pow, map_mul, map_neg, map_zero]
    rw [← hω, nsω_sq]
    ring

variable (F) in
/-- The conjugate root `ω̄ = t - ω`. -/
noncomputable def nsω' : nsE F :=
  algebraMap F (nsE F) (nsT F) - nsω F

theorem nsω'_sq : nsω' F ^ 2 = ι (nsT F) * nsω' F - ι (nsN F) := by
  rw [nsω']
  linear_combination nsω_sq (F := F)

theorem nsω'_indep {a b : F} (h : ι a * nsω' F + ι b = 0) : a = 0 ∧ b = 0 := by
  have h' : ι (-a) * nsω F + ι (a * nsT F + b) = 0 := by
    rw [nsω'] at h
    simp only [map_neg, map_add, map_mul]
    linear_combination h
  obtain ⟨h1, h2⟩ := nsω_indep h'
  have ha : a = 0 := neg_eq_zero.mp h1
  rw [ha, zero_mul, zero_add] at h2
  exact ⟨ha, h2⟩

theorem nsω_ne_nsω' : nsω F ≠ nsω' F := by
  intro h
  have h' : ι 2 * nsω F + ι (-nsT F) = 0 := by
    rw [nsω'] at h
    simp only [map_neg, map_ofNat]
    linear_combination h
  obtain ⟨h2, ht⟩ := nsω_indep h'
  have ht' : nsT F = 0 := neg_eq_zero.mp ht
  have hc2 : ringChar F = 2 := by
    by_contra hne
    exact two_ne_zero_of_ringChar hne h2
  obtain ⟨s, hs⟩ := exists_sq_of_char_two hc2 (nsN F)
  apply nsT_spec F s
  rw [ht', sq, ← hs]
  linear_combination s * s * h2

/-- Every element of `E` is `a ω + b`. -/
theorem nsE_decomp (z : nsE F) : ∃ a b : F, z = ι a * nsω F + ι b := by
  obtain ⟨p, rfl⟩ := AdjoinRoot.mk_surjective z
  have hdeg : (p %ₘ nsPoly F).natDegree ≤ 1 := by
    have h := Polynomial.natDegree_modByMonic_lt p (nsPoly_monic F)
      (fun h1 => by have := nsPoly_natDegree (F := F); rw [h1, natDegree_one] at this; omega)
    rw [nsPoly_natDegree] at h
    omega
  have hmk : AdjoinRoot.mk (nsPoly F) p = AdjoinRoot.mk (nsPoly F) (p %ₘ nsPoly F) := by
    rw [AdjoinRoot.mk_eq_mk]
    exact ⟨p /ₘ nsPoly F, by
      linear_combination (Polynomial.modByMonic_add_div p (nsPoly F)).symm⟩
  rw [hmk]
  refine ⟨(p %ₘ nsPoly F).coeff 1, (p %ₘ nsPoly F).coeff 0, ?_⟩
  conv_lhs => rw [Polynomial.eq_X_add_C_of_natDegree_le_one hdeg]
  simp [nsω, AdjoinRoot.algebraMap_eq]

/-! ### `SL₂(F)` acting on `P¹(E)` -/

variable (F)

/-- `SL₂(F) → GL₂(E)`. -/
noncomputable def ρ : SL(2, F) →* GL (Fin 2) (nsE F) :=
  Matrix.SpecialLinearGroup.toGL.comp
    (Matrix.SpecialLinearGroup.map (algebraMap F (nsE F)))

variable {F}

theorem ρ_apply (A : SL(2, F)) (i j : Fin 2) :
    ((ρ F A : GL (Fin 2) (nsE F)) : Matrix (Fin 2) (Fin 2) (nsE F)) i j = ι (A i j) := rfl

theorem ρ_injective : Function.Injective (ρ F) := by
  intro A B h
  ext i j
  have := congrArg (fun g : GL (Fin 2) (nsE F) => (g : Matrix (Fin 2) (Fin 2) (nsE F)) i j) h
  simp only [ρ_apply] at this
  exact (algebraMap F (nsE F)).injective this

/-- The action of `SL₂(F)` on `P¹(E)` (a local instance). -/
noncomputable def nsAction : MulAction SL(2, F) (OnePoint (nsE F)) :=
  MulAction.compHom _ (ρ F)

attribute [local instance] nsAction

theorem ns_smul_def (A : SL(2, F)) (z : OnePoint (nsE F)) : A • z = ρ F A • z := rfl

theorem ns_smul_coe (A : SL(2, F)) (z : nsE F) :
    A • (z : OnePoint (nsE F)) = if ι (A 1 0) * z + ι (A 1 1) = 0 then ∞ else
      ((ι (A 0 0) * z + ι (A 0 1)) / (ι (A 1 0) * z + ι (A 1 1)) : nsE F) := by
  rw [ns_smul_def, OnePoint.smul_some_eq_ite]
  rfl

/-- `A` fixes a root `z ∉ F` of `f` iff `A ∈ nonsplitSL`. -/
theorem smul_root_eq_iff {z : nsE F} (hz : z ^ 2 = ι (nsT F) * z - ι (nsN F))
    (hind : ∀ a b : F, ι a * z + ι b = 0 → a = 0 ∧ b = 0) (A : SL(2, F)) :
    A • (z : OnePoint (nsE F)) = z ↔ A ∈ nonsplitSL F := by
  rw [ns_smul_coe]
  constructor
  · intro h
    split_ifs at h with hd
    · exact absurd h (infty_ne_coe z)
    · rw [coe_eq_coe, div_eq_iff hd] at h
      have h' : ι (A 0 0 - nsT F * A 1 0 - A 1 1) * z + ι (A 0 1 + nsN F * A 1 0) = 0 := by
        simp only [map_sub, map_add, map_mul]
        linear_combination h + ι (A 1 0) * hz
      obtain ⟨e1, e2⟩ := hind _ _ h'
      exact ⟨by linear_combination e2, by linear_combination e1⟩
  · intro hA
    have hd : ι (A 1 0) * z + ι (A 1 1) ≠ 0 := by
      intro hd
      obtain ⟨e1, e2⟩ := hind _ _ hd
      have := det_nonsplitSL hA
      rw [e1, e2, nsQ] at this
      simp at this
    rw [if_neg hd, coe_eq_coe, div_eq_iff hd, hA.1, hA.2]
    simp only [map_add, map_mul, map_neg]
    linear_combination (-ι (A 1 0)) * hz

theorem smul_nsω_iff (A : SL(2, F)) :
    A • ((nsω F : nsE F) : OnePoint (nsE F)) = nsω F ↔ A ∈ nonsplitSL F :=
  smul_root_eq_iff nsω_sq (fun _ _ h => nsω_indep h) A

theorem smul_nsω'_iff (A : SL(2, F)) :
    A • ((nsω' F : nsE F) : OnePoint (nsE F)) = nsω' F ↔ A ∈ nonsplitSL F :=
  smul_root_eq_iff nsω'_sq (fun _ _ h => nsω'_indep h) A

theorem stabilizer_nsω :
    MulAction.stabilizer SL(2, F) ((nsω F : nsE F) : OnePoint (nsE F)) = nonsplitSL F := by
  ext A
  exact smul_nsω_iff A

/-- Points of `P¹(F) ⊂ P¹(E)` are carried to points of `P¹(F)`. -/
theorem smul_map_mem (A : SL(2, F)) (c : OnePoint F) :
    A • OnePoint.map (algebraMap F (nsE F)) c =
      OnePoint.map (algebraMap F (nsE F)) ((A : GL (Fin 2) F) • c) := by
  rw [OnePoint.map_smul, ns_smul_def]
  congr 1
  ext i j
  rfl

theorem nsω_ne_map (c : OnePoint F) :
    OnePoint.map (algebraMap F (nsE F)) c ≠ ((nsω F : nsE F) : OnePoint (nsE F)) := by
  induction c using OnePoint.rec with
  | infty => simp
  | coe x =>
    intro h
    simp only [OnePoint.map_some, coe_eq_coe] at h
    have := nsω_indep (a := 1) (b := -x) (by rw [map_one, one_mul, ← h, map_neg]; ring)
    exact one_ne_zero this.1

/-- The orbit of `ω` is `{a ω + b : a ≠ 0}`. -/
theorem orbit_nsω :
    MulAction.orbit SL(2, F) ((nsω F : nsE F) : OnePoint (nsE F)) =
      Set.range (fun p : Fˣ × F => (((ι (p.1 : F) * nsω F + ι p.2 : nsE F)) : OnePoint (nsE F))) := by
  ext z
  constructor
  · rintro ⟨A, rfl⟩
    have hne : ∀ c : OnePoint F, A • ((nsω F : nsE F) : OnePoint (nsE F)) ≠
        OnePoint.map (algebraMap F (nsE F)) c := by
      intro c h
      apply nsω_ne_map (((A⁻¹ : SL(2, F)) : GL (Fin 2) F) • c : OnePoint F)
      rw [← smul_map_mem, ← h, inv_smul_smul]
    have hinf : A • ((nsω F : nsE F) : OnePoint (nsE F)) ≠ ∞ := by
      have := hne ∞
      simpa using this
    obtain ⟨w, hw⟩ := OnePoint.ne_infty_iff_exists.mp hinf
    obtain ⟨a, b, rfl⟩ := nsE_decomp w
    have ha : a ≠ 0 := by
      rintro rfl
      apply hne (b : OnePoint F)
      rw [← hw]
      simp
    exact ⟨(Units.mk0 a ha, b), by simpa using hw⟩
  · rintro ⟨⟨a, b⟩, rfl⟩
    obtain ⟨c, d, hcd⟩ := nsQ_surjective ((a : F)⁻¹)
    have hai : (a : F) * (a : F)⁻¹ = 1 := mul_inv_cancel₀ a.ne_zero
    let A : SL(2, F) := ⟨!![b * c + a * c * nsT F + a * d, b * d - a * c * nsN F; c, d], by
      rw [det_fin_two_of]
      rw [nsQ] at hcd
      linear_combination (a : F) * hcd + hai⟩
    refine ⟨A, ?_⟩
    have e00 : A 0 0 = b * c + a * c * nsT F + a * d := rfl
    have e01 : A 0 1 = b * d - a * c * nsN F := rfl
    have e10 : A 1 0 = c := rfl
    have e11 : A 1 1 = d := rfl
    have hd : ι c * nsω F + ι d ≠ 0 := by
      intro h
      obtain ⟨e1, e2⟩ := nsω_indep h
      rw [e1, e2, nsQ] at hcd
      have : (a : F)⁻¹ = 0 := by rw [← hcd]; ring
      exact inv_ne_zero a.ne_zero this
    show A • ((nsω F : nsE F) : OnePoint (nsE F)) = _
    rw [ns_smul_coe, e00, e01, e10, e11, if_neg hd, coe_eq_coe, div_eq_iff hd]
    simp only [map_add, map_mul, map_sub]
    linear_combination (-(ι (a : F) * ι c)) * nsω_sq (F := F)

theorem ncard_orbit_nsω :
    (MulAction.orbit SL(2, F) ((nsω F : nsE F) : OnePoint (nsE F))).ncard =
      (Fintype.card F - 1) * Fintype.card F := by
  rw [orbit_nsω, ← Set.image_univ, Set.ncard_image_of_injective _ ?_, Set.ncard_univ,
    Nat.card_prod, Nat.card_units, Nat.card_eq_fintype_card]
  rintro ⟨a, b⟩ ⟨a', b'⟩ h
  simp only [coe_eq_coe] at h
  have h' : ι ((a : F) - a') * nsω F + ι (b - b') = 0 := by
    simp only [map_sub]
    linear_combination h
  obtain ⟨e1, e2⟩ := nsω_indep h'
  simp only [Prod.mk.injEq]
  exact ⟨Units.ext (sub_eq_zero.mp e1), sub_eq_zero.mp e2⟩

/-- `|nonsplitSL| = q + 1`. -/
theorem card_nonsplitSL : Nat.card (nonsplitSL F) = Fintype.card F + 1 := by
  have h := Subgroup.card_mul_index
    (MulAction.stabilizer SL(2, F) ((nsω F : nsE F) : OnePoint (nsE F)))
  rw [MulAction.index_stabilizer, ncard_orbit_nsω, stabilizer_nsω, card_SL, sq_sub_one_eq] at h
  have hq := Fintype.one_lt_card (α := F)
  apply Nat.eq_of_mul_eq_mul_right (show 0 < (Fintype.card F - 1) * Fintype.card F by
    apply Nat.mul_pos <;> omega)
  rw [h]
  ring

/-! ### Fixed points in `P¹(E)` and the normalizer -/

theorem ρ_notMem_center {A : SL(2, F)} (hA : A ∉ Subgroup.center SL(2, F)) :
    ρ F A ∉ Subgroup.center (GL (Fin 2) (nsE F)) := by
  intro hc
  apply hA
  rw [Subgroup.mem_center_iff] at hc ⊢
  intro B
  apply ρ_injective
  simpa using hc (ρ F B)

/-- A non-central element of `SL₂(F)` fixes at most two points of `P¹(E)`. -/
theorem ns_eq_of_fix_three {A : SL(2, F)} (hA : A ∉ Subgroup.center SL(2, F))
    {x y z : OnePoint (nsE F)} (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) (hx : A • x = x)
    (hy : A • y = y) (hz : A • z = z) : False := by
  have h2 := Matrix.GeneralLinearGroup.ncard_fixedBy_le_two (ρ_notMem_center hA)
  have h3 : ({x, y, z} : Set (OnePoint (nsE F))).ncard = 3 :=
    Set.ncard_eq_three.mpr ⟨x, y, z, hxy, hxz, hyz, rfl⟩
  have hsub : ({x, y, z} : Set (OnePoint (nsE F))) ⊆
      MulAction.fixedBy (OnePoint (nsE F)) (ρ F A) := by
    intro w hw
    rcases hw with rfl | rfl | rfl
    · exact hx
    · exact hy
    · exact hz
  have := (Set.ncard_le_ncard hsub
    (Matrix.GeneralLinearGroup.finite_fixedBy_of_notMem_center (ρ_notMem_center hA))).trans h2
  omega

theorem exists_mem_nonsplitSL_notMem_center :
    ∃ A ∈ nonsplitSL F, A ∉ Subgroup.center SL(2, F) := by
  by_contra h
  push_neg at h
  have hle : nonsplitSL F ≤ Subgroup.center SL(2, F) := h
  have h1 := Subgroup.card_le_of_le hle
  rw [card_nonsplitSL, card_center] at h1
  have := gcd_two_le (Fintype.card F - 1)
  have hq := Fintype.one_lt_card (α := F)
  omega

variable (F)

theorem exists_nsW : ∃ a c : F, a ^ 2 - nsT F * a * c + nsN F * c ^ 2 = -1 := by
  obtain ⟨c, d, h⟩ := nsQ_surjective (F := F) (-1)
  exact ⟨d, -c, by rw [nsQ] at h; linear_combination h⟩

/-- The trace-zero element `w' = !![a, n c - a t; c, -a]` swapping `ω` and `ω̄`. -/
noncomputable def nsWSL : SL(2, F) :=
  ⟨!![(exists_nsW F).choose, nsN F * (exists_nsW F).choose_spec.choose -
      (exists_nsW F).choose * nsT F; (exists_nsW F).choose_spec.choose, -(exists_nsW F).choose],
    by
      rw [det_fin_two_of]
      linear_combination -(exists_nsW F).choose_spec.choose_spec⟩

variable {F}

theorem nsWSL_trace : nsWSL F 0 0 + nsWSL F 1 1 = 0 := by
  simp [nsWSL]

theorem nsWSL_mul_self : nsWSL F * nsWSL F = -1 := mul_self_of_trace_eq_zero nsWSL_trace

theorem nsWSL_smul_nsω :
    nsWSL F • ((nsω F : nsE F) : OnePoint (nsE F)) = (nsω' F : nsE F) := by
  obtain ⟨a, c, hac, e00, e01, e10, e11⟩ : ∃ a c : F,
      a ^ 2 - nsT F * a * c + nsN F * c ^ 2 = -1 ∧ nsWSL F 0 0 = a ∧
      nsWSL F 0 1 = nsN F * c - a * nsT F ∧ nsWSL F 1 0 = c ∧ nsWSL F 1 1 = -a :=
    ⟨_, _, (exists_nsW F).choose_spec.choose_spec, rfl, rfl, rfl, rfl⟩
  rw [ns_smul_coe, e00, e01, e10, e11]
  have hd : ι c * nsω F + ι (-a) ≠ 0 := by
    intro h
    obtain ⟨e1, e2⟩ := nsω_indep h
    have ha : a = 0 := neg_eq_zero.mp e2
    rw [ha, e1] at hac
    have : (0 : F) = -1 := by rw [← hac]; ring
    exact one_ne_zero (neg_eq_zero.mp this.symm)
  rw [if_neg hd, coe_eq_coe, div_eq_iff hd, nsω']
  simp only [map_add, map_mul, map_sub, map_neg]
  linear_combination (ι c) * nsω_sq (F := F)

theorem neg_one_smul_ns (z : OnePoint (nsE F)) : (-1 : SL(2, F)) • z = z := by
  rw [ns_smul_def]
  have : ρ F (-1) = -1 := by
    ext i j
    rw [ρ_apply]
    fin_cases i <;> fin_cases j <;> simp
  rw [this, OnePoint.neg_smul, one_smul]

theorem nsWSL_smul_nsω' :
    nsWSL F • ((nsω' F : nsE F) : OnePoint (nsE F)) = (nsω F : nsE F) := by
  rw [← nsWSL_smul_nsω, smul_smul, nsWSL_mul_self, neg_one_smul_ns]

theorem nsWSL_notMem : nsWSL F ∉ nonsplitSL F := by
  intro h
  have := (smul_nsω_iff _).mpr h
  rw [nsWSL_smul_nsω, coe_eq_coe] at this
  exact nsω_ne_nsω' this.symm

theorem nsWSL_inv_smul_nsω :
    (nsWSL F)⁻¹ • ((nsω F : nsE F) : OnePoint (nsE F)) = (nsω' F : nsE F) := by
  rw [inv_smul_eq_iff, nsWSL_smul_nsω']

theorem nsWSL_inv_smul_nsω' :
    (nsWSL F)⁻¹ • ((nsω' F : nsE F) : OnePoint (nsE F)) = (nsω F : nsE F) := by
  rw [inv_smul_eq_iff, nsWSL_smul_nsω]

theorem nsWSL_conj_mem {s : SL(2, F)} (hs : s ∈ nonsplitSL F) :
    nsWSL F * s * (nsWSL F)⁻¹ ∈ nonsplitSL F := by
  rw [← smul_nsω_iff, mul_smul, mul_smul, nsWSL_inv_smul_nsω, (smul_nsω'_iff s).mpr hs,
    nsWSL_smul_nsω']

theorem nsWSL_inv_conj_mem {s : SL(2, F)} (hs : s ∈ nonsplitSL F) :
    (nsWSL F)⁻¹ * s * nsWSL F ∈ nonsplitSL F := by
  rw [← smul_nsω_iff, mul_smul, mul_smul, nsWSL_smul_nsω, (smul_nsω'_iff s).mpr hs,
    nsWSL_inv_smul_nsω']

theorem nsWSL_mem_normalizer : nsWSL F ∈ Subgroup.normalizer (nonsplitSL F : Set SL(2, F)) := by
  rw [Subgroup.mem_normalizer_iff]
  intro s
  refine ⟨nsWSL_conj_mem, fun h => ?_⟩
  have := nsWSL_inv_conj_mem h
  simpa [mul_assoc] using this

/-- `N(nonsplitSL) = nonsplitSL ∪ w'⁻¹ nonsplitSL`. -/
theorem mem_normalizer_nonsplitSL_iff {g : SL(2, F)} :
    g ∈ Subgroup.normalizer (nonsplitSL F : Set SL(2, F)) ↔
      g ∈ nonsplitSL F ∨ nsWSL F * g ∈ nonsplitSL F := by
  constructor
  · intro hg
    obtain ⟨A, hA, hAZ⟩ := exists_mem_nonsplitSL_notMem_center (F := F)
    have hc : g⁻¹ * A * g⁻¹⁻¹ ∈ nonsplitSL F :=
      (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hg) A).mp hA
    rw [inv_inv] at hc
    have hfix : A • (g • ((nsω F : nsE F) : OnePoint (nsE F))) =
        g • ((nsω F : nsE F) : OnePoint (nsE F)) := by
      have := (smul_nsω_iff _).mpr hc
      rw [mul_smul, mul_smul, inv_smul_eq_iff] at this
      exact this
    have h1 := (smul_nsω_iff A).mpr hA
    have h2 := (smul_nsω'_iff A).mpr hA
    by_cases e1 : g • ((nsω F : nsE F) : OnePoint (nsE F)) = (nsω F : nsE F)
    · exact Or.inl ((smul_nsω_iff g).mp e1)
    by_cases e2 : g • ((nsω F : nsE F) : OnePoint (nsE F)) = (nsω' F : nsE F)
    · right
      rw [← smul_nsω_iff, mul_smul, e2, nsWSL_smul_nsω']
    · exact (ns_eq_of_fix_three hAZ (fun h => nsω_ne_nsω' (coe_eq_coe.mp h)) (Ne.symm e1)
        (Ne.symm e2) h1 h2 hfix).elim
  · rintro (h | h)
    · exact Subgroup.le_normalizer h
    · have : g = (nsWSL F)⁻¹ * (nsWSL F * g) := by group
      rw [this]
      exact Subgroup.mul_mem _ (Subgroup.inv_mem _ nsWSL_mem_normalizer)
        (Subgroup.le_normalizer h)

theorem card_normalizer_nonsplitSL :
    Nat.card (Subgroup.normalizer (nonsplitSL F : Set SL(2, F))) =
      2 * Nat.card (nonsplitSL F) := by
  have hle : nonsplitSL F ≤ Subgroup.normalizer (nonsplitSL F : Set SL(2, F)) :=
    Subgroup.le_normalizer
  have hidx : ((nonsplitSL F).subgroupOf
      (Subgroup.normalizer (nonsplitSL F : Set SL(2, F)))).index = 2 := by
    rw [Subgroup.index_eq_two_iff']
    refine ⟨⟨nsWSL F, nsWSL_mem_normalizer⟩, fun b => ?_⟩
    rw [Subgroup.mem_subgroupOf, Subgroup.mem_subgroupOf, Subgroup.coe_mul]
    unfold Xor
    rcases mem_normalizer_nonsplitSL_iff.mp b.2 with h | h
    · refine Or.inr ⟨h, fun h' => nsWSL_notMem (F := F) ?_⟩
      have := Subgroup.mul_mem _ h' (Subgroup.inv_mem _ h)
      rwa [mul_inv_cancel_right] at this
    · refine Or.inl ⟨h, fun h' => nsWSL_notMem (F := F) ?_⟩
      have := Subgroup.mul_mem _ h (Subgroup.inv_mem _ h')
      rwa [mul_inv_cancel_right] at this
  have h := Subgroup.card_mul_index ((nonsplitSL F).subgroupOf
    (Subgroup.normalizer (nonsplitSL F : Set SL(2, F))))
  rw [hidx, Nat.card_congr (Subgroup.subgroupOfEquivOfLe hle).toEquiv] at h
  rw [← h, mul_comm]

/-! ### Cyclicity: the eigenvalue embedding `A ↦ c ω + d` -/

variable (F)

/-- The eigenvalue of `A ∈ nonsplitSL` on `(ω, 1)`. -/
noncomputable def nsEigen : nonsplitSL F →* nsE F where
  toFun A := ι ((A : SL(2, F)) 1 0) * nsω F + ι ((A : SL(2, F)) 1 1)
  map_one' := by simp
  map_mul' A B := by
    have ha := A.2
    have hb := B.2
    simp only [Subgroup.coe_mul, SL_mul_apply]
    have hb1 := congrArg (algebraMap F (nsE F)) hb.1
    have hb2 := congrArg (algebraMap F (nsE F)) hb.2
    simp only [map_add, map_mul, map_neg] at hb1 hb2
    simp only [map_add, map_mul]
    linear_combination (ι ((A : SL(2, F)) 1 0) * nsω F) * hb2 + ι ((A : SL(2, F)) 1 0) * hb1 -
      (ι ((A : SL(2, F)) 1 0) * ι ((B : SL(2, F)) 1 0)) * nsω_sq (F := F)

variable {F}

theorem nsEigen_injective : Function.Injective (nsEigen F) := by
  intro A B h
  have h' : ι ((A : SL(2, F)) 1 0 - (B : SL(2, F)) 1 0) * nsω F +
      ι ((A : SL(2, F)) 1 1 - (B : SL(2, F)) 1 1) = 0 := by
    have : nsEigen F A = nsEigen F B := h
    simp only [nsEigen, MonoidHom.coe_mk, OneHom.coe_mk] at this
    simp only [map_sub]
    linear_combination this
  obtain ⟨e1, e2⟩ := nsω_indep h'
  exact Subtype.ext (nonsplitSL_ext A.2 B.2 (sub_eq_zero.mp e1) (sub_eq_zero.mp e2))

theorem isCyclic_nonsplitSL : IsCyclic (nonsplitSL F) :=
  isCyclic_of_injective_ringHom (nsEigen F) nsEigen_injective

/-! ### The nonsplit torus `Tp` and its normalizer `Np` in `PSL₂(F)` -/

variable (F)

/-- The nonsplit torus `Tp ≤ PSL₂(F)`, of order `(q + 1)/d`. -/
def nonsplitTorus : Subgroup PSL(2, F) := (nonsplitSL F).map mk

/-- `Np = N_G(Tp)`. -/
def nonsplitNormalizer : Subgroup PSL(2, F) :=
  Subgroup.normalizer (nonsplitTorus F : Set PSL(2, F))

/-- The element `w' ∈ Np ∖ Tp`. -/
noncomputable def nsW : PSL(2, F) := (nsWSL F : PSL(2, F))

variable {F}

theorem nonsplitNormalizer_eq :
    nonsplitNormalizer F = (Subgroup.normalizer (nonsplitSL F : Set SL(2, F))).map mk :=
  normalizer_map_mk center_le_nonsplitSL

/-- `|Tp| · d = q + 1` ([Hu, II.8.4]). -/
theorem card_nonsplitTorus :
    Nat.card (nonsplitTorus F) * Nat.gcd 2 (Fintype.card F - 1) = Fintype.card F + 1 := by
  rw [nonsplitTorus, card_map_mk center_le_nonsplitSL, card_nonsplitSL]

/-- `Tp` is cyclic ([Hu, II.8.4]). -/
theorem isCyclic_nonsplitTorus : IsCyclic (nonsplitTorus F) := by
  have : IsCyclic (nonsplitSL F) := isCyclic_nonsplitSL
  exact isCyclic_of_surjective (mk.subgroupMap (nonsplitSL F))
    (mk.subgroupMap_surjective (nonsplitSL F))

/-- `|Np| = 2 |Tp|`. -/
theorem card_nonsplitNormalizer :
    Nat.card (nonsplitNormalizer F) = 2 * Nat.card (nonsplitTorus F) := by
  have hZ : Subgroup.center SL(2, F) ≤ Subgroup.normalizer (nonsplitSL F : Set SL(2, F)) :=
    center_le_nonsplitSL.trans Subgroup.le_normalizer
  have h1 := card_map_mk hZ
  have h2 := card_map_mk (center_le_nonsplitSL (F := F))
  rw [← nonsplitNormalizer_eq, card_normalizer_nonsplitSL] at h1
  rw [← nonsplitTorus] at h2
  have hpos := gcd_two_pos (Fintype.card F - 1)
  apply Nat.eq_of_mul_eq_mul_right hpos
  rw [h1, mul_assoc, h2]

/-- `|Np| · d = 2 (q + 1)`. -/
theorem card_nonsplitNormalizer' :
    Nat.card (nonsplitNormalizer F) * Nat.gcd 2 (Fintype.card F - 1) =
      2 * (Fintype.card F + 1) := by
  rw [card_nonsplitNormalizer, mul_assoc, card_nonsplitTorus]

theorem nonsplitTorus_le_normalizer : nonsplitTorus F ≤ nonsplitNormalizer F :=
  Subgroup.le_normalizer

theorem nsW_mul_self : nsW F * nsW F = 1 := by
  rw [nsW, ← QuotientGroup.mk_mul, nsWSL_mul_self, mk_eq_one_iff, mem_center_SL_iff]
  exact Or.inr rfl

theorem nsW_inv : (nsW F)⁻¹ = nsW F := inv_eq_of_mul_eq_one_right nsW_mul_self

theorem nsW_mem : nsW F ∈ nonsplitNormalizer F := by
  rw [nonsplitNormalizer_eq]
  exact ⟨nsWSL F, nsWSL_mem_normalizer, rfl⟩

theorem nsW_notMem : nsW F ∉ nonsplitTorus F := by
  rintro ⟨A, hA, hAe⟩
  apply nsWSL_notMem (F := F)
  have : A⁻¹ * nsWSL F ∈ Subgroup.center SL(2, F) := by
    rw [← mk_eq_one_iff, QuotientGroup.mk_mul, QuotientGroup.mk_inv]
    have hAe' : (A : PSL(2, F)) = nsW F := hAe
    rw [hAe', ← nsW, inv_mul_cancel]
  have := Subgroup.mul_mem _ hA (center_le_nonsplitSL this)
  rwa [mul_inv_cancel_left] at this

/-- `Np = Tp ∪ Tp w'`. -/
theorem mem_nonsplitNormalizer_iff {x : PSL(2, F)} :
    x ∈ nonsplitNormalizer F ↔ x ∈ nonsplitTorus F ∨ x * nsW F ∈ nonsplitTorus F := by
  constructor
  · intro hx
    rw [nonsplitNormalizer_eq] at hx
    obtain ⟨g, hg, rfl⟩ := hx
    rcases mem_normalizer_nonsplitSL_iff.mp hg with h | h
    · exact Or.inl ⟨g, h, rfl⟩
    · right
      refine ⟨g * nsWSL F, ?_, rfl⟩
      have := nsWSL_inv_conj_mem h
      simpa [mul_assoc] using this
  · rintro (h | h)
    · exact nonsplitTorus_le_normalizer h
    · have : x = (x * nsW F) * (nsW F)⁻¹ := by group
      rw [this]
      exact Subgroup.mul_mem _ (nonsplitTorus_le_normalizer h) (Subgroup.inv_mem _ nsW_mem)

/-- `w'` inverts `Tp`. -/
theorem nsW_conj_of_mem {t : PSL(2, F)} (ht : t ∈ nonsplitTorus F) :
    nsW F * t * (nsW F)⁻¹ = t⁻¹ := by
  obtain ⟨s, hs, rfl⟩ := ht
  rw [mk_apply, nsW, ← QuotientGroup.mk_inv, ← QuotientGroup.mk_inv, ← QuotientGroup.mk_mul,
    ← QuotientGroup.mk_mul]
  congr 1
  rw [mul_inv_eq_iff_eq_mul]
  have h1 := hs.1
  have h2 := hs.2
  ext i j
  simp only [SL_mul_apply, SL_inv_apply]
  fin_cases i <;> fin_cases j <;>
    simp [nsWSL, h1, h2] <;> ring

/-- Elements of `Np ∖ Tp` are involutions. -/
theorem mul_self_of_mem_nonsplitNormalizer {x : PSL(2, F)} (hx : x ∈ nonsplitNormalizer F)
    (hxT : x ∉ nonsplitTorus F) : x * x = 1 :=
  Subgroup.mul_self_eq_one_of_mul_mem_of_forall_conj_eq_inv
    (fun _ ht => nsW_conj_of_mem ht) nsW_mul_self
    ((mem_nonsplitNormalizer_iff.mp hx).resolve_left hxT)

/-- **`Np` is the unique conjugate of `Np` containing `Tp`** (`|Tp| ≥ 3`). -/
theorem nonsplitNormalizer_unique (h3 : 3 ≤ Nat.card (nonsplitTorus F)) {g : PSL(2, F)}
    (hg : nonsplitTorus F ≤ (nonsplitNormalizer F).map (MulAut.conj g).toMonoidHom) :
    (nonsplitNormalizer F).map (MulAut.conj g).toMonoidHom = nonsplitNormalizer F := by
  have : IsCyclic (nonsplitTorus F) := isCyclic_nonsplitTorus
  have hgN : g ∈ nonsplitNormalizer F := mem_normalizer_of_cyclic_le_conj h3
    (fun x hx hxT => mul_self_of_mem_nonsplitNormalizer hx hxT) hg
  exact conjugateBy_eq_of_mem hgN

/-- If `|Tp|` is odd, all involutions of `Np` are `Np`-conjugate. -/
theorem involution_conj_nonsplitNormalizer (hodd : Odd (Nat.card (nonsplitTorus F)))
    {x y : PSL(2, F)} (hx : x ∈ nonsplitNormalizer F) (hy : y ∈ nonsplitNormalizer F)
    (hx2 : orderOf x = 2) (hy2 : orderOf y = 2) : ∃ d ∈ nonsplitNormalizer F, d * x * d⁻¹ = y :=
  Subgroup.exists_conj_eq_of_orderOf_eq_two_of_odd_card (fun _ ht => nsW_conj_of_mem ht) hodd
    nonsplitTorus_le_normalizer
    (fun _ h => mem_nonsplitNormalizer_iff.mp h) hx hy hx2 hy2

end PSL2

end
