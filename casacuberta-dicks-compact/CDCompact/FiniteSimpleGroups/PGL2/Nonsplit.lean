/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PGL2.Subgroups

/-!
# `PGL₂(q)`: the nonsplit torus and its normalizer

Let `E = 𝔽_{q²} = F[X]/(f)` with roots `ω, ω̄` (`PSL2.nsE`, `PSL2.nsω`, `PSL2.nsω'`), and let
`PGL₂(F)` act on `P¹(E)` through `PGLTwo.toE : PGL₂(F) → PGL₂(E)`.

* `PGLTwo.nsTorus F = Tp` is the stabilizer of `ω`; it is also the stabilizer of `ω̄`; it is cyclic
  (`A ↦ ι(A₁₀) ω + ι(A₁₁)` embeds the matrices fixing `ω` into `Eˣ`) of order `q + 1` (the orbit
  of `ω` is `P¹(E) ∖ P¹(F)`, of size `q² - q`);
* `PGLTwo.nsNormalizer F = Np = N(Tp)`: `g ∈ Np` iff `g ω ∈ {ω, ω̄}`; `|Np| = 2 (q + 1)`;
* `PGLTwo.fixes_or_mem_conj_nsTorus`: every element fixes a point of `P¹(F)` or lies in a
  conjugate of `Tp`;
* `PGLTwo.normalizer_le_conj_of_cyclic`: the normalizer of a nontrivial `p′`-element lies in a
  conjugate of `N` or of `Np`.
-/

open Matrix MulAction OnePoint
open CFSG.Glauberman.Dickson
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PGLTwo

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

local notation "ι" => algebraMap F (PSL2.nsE F)

attribute [local instance] PSL2.nsAction

variable (F) in
/-- `PGL₂(F) → PGL₂(E)`. -/
abbrev toE : PGL(2, F) →* PGL(2, PSL2.nsE F) :=
  Matrix.ProjGenLinGroup.map (algebraMap F (PSL2.nsE F))

theorem toE_mk (A : GL (Fin 2) F) :
    toE F (mk A) = mk (Matrix.GeneralLinearGroup.map (algebraMap F (PSL2.nsE F)) A) := rfl

theorem toE_mk_smul (A : GL (Fin 2) F) (z : OnePoint (PSL2.nsE F)) :
    toE F (mk A) • z = Matrix.GeneralLinearGroup.map (algebraMap F (PSL2.nsE F)) A • z := by
  rw [toE_mk, mk_smul]

theorem toE_injective : Function.Injective (toE F) := by
  have h : toE F = h826_pglMap (algebraMap F (PSL2.nsE F)) := by
    ext x
    induction x using Matrix.ProjGenLinGroup.induction_on with
    | mk g => rw [h826_pglMap_mk]; rfl
  rw [h]
  exact h826_pglMap_injective _ (algebraMap F (PSL2.nsE F)).injective

theorem toE_smul_map (x : PGL(2, F)) (c : OnePoint F) :
    toE F x • OnePoint.map (algebraMap F (PSL2.nsE F)) c =
      OnePoint.map (algebraMap F (PSL2.nsE F)) (x • c) := by
  obtain ⟨A, rfl⟩ := Matrix.ProjGenLinGroup.mk_surjective x
  rw [toE_mk_smul, mk_smul, OnePoint.map_smul]

/-- `SL₂(F)` acts on `P¹(E)` through `PGL₂(F)`. -/
theorem toE_toGL_smul (A : SL(2, F)) (z : OnePoint (PSL2.nsE F)) :
    toE F (mk (Matrix.SpecialLinearGroup.toGL A)) • z = A • z := by
  rw [toE_mk_smul, PSL2.ns_smul_def]
  congr 1
  apply Matrix.GeneralLinearGroup.ext
  intro i j
  rfl

/-- The action of `PGL₂(F)` on `P¹(E)` (a local instance). -/
def actE : MulAction PGL(2, F) (OnePoint (PSL2.nsE F)) := MulAction.compHom _ (toE F)

attribute [local instance] actE

theorem actE_smul (x : PGL(2, F)) (z : OnePoint (PSL2.nsE F)) : x • z = toE F x • z := rfl

/-! ### Matrices fixing a root of `f` -/

theorem gl_smul_root_eq_iff {z : PSL2.nsE F} (hz : z ^ 2 = ι (PSL2.nsT F) * z - ι (PSL2.nsN F))
    (hind : ∀ a b : F, ι a * z + ι b = 0 → a = 0 ∧ b = 0) (A : GL (Fin 2) F) :
    Matrix.GeneralLinearGroup.map (algebraMap F (PSL2.nsE F)) A • (z : OnePoint (PSL2.nsE F)) = z ↔
      A 0 1 = -PSL2.nsN F * A 1 0 ∧ A 0 0 = A 1 1 + PSL2.nsT F * A 1 0 := by
  rw [OnePoint.smul_some_eq_ite]
  simp only [Matrix.GeneralLinearGroup.map_apply]
  constructor
  · intro h
    split_ifs at h with hd
    · exact absurd h (infty_ne_coe z)
    · rw [coe_eq_coe, div_eq_iff hd] at h
      have h' : ι (A 0 0 - PSL2.nsT F * A 1 0 - A 1 1) * z +
          ι (A 0 1 + PSL2.nsN F * A 1 0) = 0 := by
        simp only [map_sub, map_add, map_mul]
        linear_combination h + ι (A 1 0) * hz
      obtain ⟨e1, e2⟩ := hind _ _ h'
      exact ⟨by linear_combination e2, by linear_combination e1⟩
  · rintro ⟨h1, h2⟩
    have hd : ι (A 1 0) * z + ι (A 1 1) ≠ 0 := by
      intro hd
      obtain ⟨e1, e2⟩ := hind _ _ hd
      have hdet := A.det_ne_zero
      rw [Matrix.det_fin_two, e1, e2] at hdet
      simp at hdet
    rw [if_neg hd, coe_eq_coe, div_eq_iff hd, h1, h2]
    simp only [map_add, map_mul, map_neg]
    linear_combination (-ι (A 1 0)) * hz

variable (F) in
/-- The nonsplit torus `Tp = G_ω`. -/
def nsTorus : Subgroup PGL(2, F) :=
  stabilizer PGL(2, F) ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F))

variable (F) in
/-- `Np = N(Tp)`. -/
def nsNormalizer : Subgroup PGL(2, F) := Subgroup.normalizer (nsTorus F : Set PGL(2, F))

theorem mk_mem_nsTorus_iff (A : GL (Fin 2) F) :
    mk A ∈ nsTorus F ↔ A 0 1 = -PSL2.nsN F * A 1 0 ∧ A 0 0 = A 1 1 + PSL2.nsT F * A 1 0 := by
  show toE F (mk A) • ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) = _ ↔ _
  rw [toE_mk_smul]
  exact gl_smul_root_eq_iff PSL2.nsω_sq (fun _ _ h => PSL2.nsω_indep h) A

theorem mk_smul_nsω'_iff (A : GL (Fin 2) F) :
    (mk A : PGL(2, F)) • ((PSL2.nsω' F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) = PSL2.nsω' F ↔
      mk A ∈ nsTorus F := by
  rw [mk_mem_nsTorus_iff, actE_smul, toE_mk_smul]
  exact gl_smul_root_eq_iff PSL2.nsω'_sq (fun _ _ h => PSL2.nsω'_indep h) A

theorem stabilizer_nsω' :
    stabilizer PGL(2, F) ((PSL2.nsω' F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) = nsTorus F := by
  ext x
  obtain ⟨A, rfl⟩ := Matrix.ProjGenLinGroup.mk_surjective x
  exact mk_smul_nsω'_iff A

theorem nsω_ne_nsω' :
    ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) ≠ (PSL2.nsω' F : PSL2.nsE F) := by
  rw [Ne, coe_eq_coe]; exact PSL2.nsω_ne_nsω'

/-! ### `Tp` is cyclic -/

theorem GL_mul_apply (A B : GL (Fin 2) F) (i j : Fin 2) :
    (A * B) i j = A i 0 * B 0 j + A i 1 * B 1 j := by
  rw [Matrix.GeneralLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two]

theorem eigen_ne_zero (A : GL (Fin 2) F) : ι (A 1 0) * PSL2.nsω F + ι (A 1 1) ≠ 0 := by
  intro h
  obtain ⟨e1, e2⟩ := PSL2.nsω_indep h
  have hdet := A.det_ne_zero
  rw [Matrix.det_fin_two, e1, e2] at hdet
  simp at hdet

variable (F) in
/-- The matrices fixing `ω`. -/
def stabGL : Subgroup (GL (Fin 2) F) := (nsTorus F).comap mk

variable (F) in
/-- The eigenvalue `ι(A₁₀) ω + ι(A₁₁)` of `A ∈ stabGL`. -/
def eigen : stabGL F →* (PSL2.nsE F)ˣ where
  toFun A := Units.mk0 _ (eigen_ne_zero (A : GL (Fin 2) F))
  map_one' := by ext; simp
  map_mul' A B := by
    ext
    have hA := (mk_mem_nsTorus_iff (A : GL (Fin 2) F)).mp A.2
    have hB := (mk_mem_nsTorus_iff (B : GL (Fin 2) F)).mp B.2
    simp only [Subgroup.coe_mul, Units.val_mk0, Units.val_mul, GL_mul_apply]
    rw [hB.2, hB.1]
    simp only [map_add, map_mul, map_neg]
    linear_combination (-(ι ((A : GL (Fin 2) F) 1 0) * ι ((B : GL (Fin 2) F) 1 0))) *
      PSL2.nsω_sq (F := F)

theorem eigen_injective : Function.Injective (eigen F) := by
  intro A B h
  have h' := congrArg Units.val h
  simp only [eigen, MonoidHom.coe_mk, OneHom.coe_mk, Units.val_mk0] at h'
  have h'' : ι ((A : GL (Fin 2) F) 1 0 - (B : GL (Fin 2) F) 1 0) * PSL2.nsω F +
      ι ((A : GL (Fin 2) F) 1 1 - (B : GL (Fin 2) F) 1 1) = 0 := by
    simp only [map_sub]; linear_combination h'
  obtain ⟨e1, e2⟩ := PSL2.nsω_indep h''
  have hA := (mk_mem_nsTorus_iff (A : GL (Fin 2) F)).mp A.2
  have hB := (mk_mem_nsTorus_iff (B : GL (Fin 2) F)).mp B.2
  have e1' := sub_eq_zero.mp e1
  have e2' := sub_eq_zero.mp e2
  apply Subtype.ext
  apply Matrix.GeneralLinearGroup.ext
  intro i j
  fin_cases i <;> fin_cases j
  · simp only [Fin.zero_eta, Fin.isValue]; rw [hA.2, hB.2, e1', e2']
  · simp only [Fin.zero_eta, Fin.isValue, Fin.mk_one]; rw [hA.1, hB.1, e1']
  · exact e1'
  · exact e2'

theorem isCyclic_nsTorus : IsCyclic (nsTorus F) := by
  haveI : Module.Finite F (PSL2.nsE F) :=
    (AdjoinRoot.powerBasis (PSL2.nsPoly_monic F).ne_zero).finite
  haveI : Finite (PSL2.nsE F) := Module.finite_of_finite F
  have e := MonoidHom.ofInjective (eigen_injective (F := F))
  haveI : IsCyclic (eigen F).range := Subgroup.isCyclic _
  haveI : IsCyclic (stabGL F) := isCyclic_of_surjective e.symm.toMonoidHom e.symm.surjective
  have hsurj : Function.Surjective (mk.subgroupMap (stabGL F)) := mk.subgroupMap_surjective _
  have hmap : (stabGL F).map mk = nsTorus F :=
    Subgroup.map_comap_eq_self_of_surjective Matrix.ProjGenLinGroup.mk_surjective _
  rw [← hmap]
  exact isCyclic_of_surjective _ hsurj

/-! ### The orbit of `ω` and `|Tp|` -/

theorem nsω_ne_smul_map (x : PGL(2, F)) (c : OnePoint F) :
    x • ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) ≠
      OnePoint.map (algebraMap F (PSL2.nsE F)) c := by
  intro h
  apply PSL2.nsω_ne_map (x⁻¹ • c)
  rw [← toE_smul_map, ← actE_smul, ← h, inv_smul_smul]

theorem orbit_nsω :
    orbit PGL(2, F) ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) =
      orbit SL(2, F) ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) := by
  apply le_antisymm
  · rintro _ ⟨x, rfl⟩
    rw [PSL2.orbit_nsω]
    have hinf : x • ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) ≠ ∞ := by
      have := nsω_ne_smul_map x ∞
      simpa using this
    obtain ⟨w, hw⟩ := OnePoint.ne_infty_iff_exists.mp hinf
    obtain ⟨a, b, rfl⟩ := PSL2.nsE_decomp w
    have ha : a ≠ 0 := by
      rintro rfl
      apply nsω_ne_smul_map x (b : OnePoint F)
      rw [← hw]
      simp
    exact ⟨(Units.mk0 a ha, b), by simpa using hw⟩
  · rintro _ ⟨A, rfl⟩
    exact ⟨mk (Matrix.SpecialLinearGroup.toGL A), (toE_toGL_smul A _)⟩

theorem card_nsTorus : Nat.card (nsTorus F) = Fintype.card F + 1 := by
  have h := Subgroup.card_mul_index (nsTorus F)
  rw [nsTorus, MulAction.index_stabilizer, orbit_nsω, PSL2.ncard_orbit_nsω, card_PGL,
    PSL2.sq_sub_one_eq] at h
  have hq := Fintype.one_lt_card (α := F)
  apply Nat.eq_of_mul_eq_mul_right (show 0 < (Fintype.card F - 1) * Fintype.card F by
    apply Nat.mul_pos <;> omega)
  unfold nsTorus
  rw [h]
  ring

theorem exists_smul_nsω {z : PSL2.nsE F} (hz : ∀ r : F, z ≠ ι r) :
    ∃ h : PGL(2, F), h • ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) = z := by
  obtain ⟨a, b, hab⟩ := PSL2.nsE_decomp z
  have ha : a ≠ 0 := by
    rintro rfl
    apply hz b
    rw [hab, map_zero, zero_mul, zero_add]
  have horb : ((z : PSL2.nsE F) : OnePoint (PSL2.nsE F)) ∈
      orbit PGL(2, F) ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) := by
    rw [orbit_nsω, PSL2.orbit_nsω]
    exact ⟨(Units.mk0 a ha, b), by simp [hab]⟩
  obtain ⟨h, hh⟩ := horb
  exact ⟨h, hh⟩

/-! ### The normalizer `Np` -/

variable (F) in
/-- The element swapping `ω` and `ω̄`. -/
def nsW : PGL(2, F) := mk (Matrix.SpecialLinearGroup.toGL (PSL2.nsWSL F))

theorem nsW_smul_nsω :
    nsW F • ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) = (PSL2.nsω' F : PSL2.nsE F) := by
  rw [nsW, actE_smul, toE_toGL_smul, PSL2.nsWSL_smul_nsω]

theorem nsW_smul_nsω' :
    nsW F • ((PSL2.nsω' F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) = (PSL2.nsω F : PSL2.nsE F) := by
  rw [nsW, actE_smul, toE_toGL_smul, PSL2.nsWSL_smul_nsω']

theorem exists_ne_one_nsTorus : ∃ t ∈ nsTorus F, t ≠ 1 := by
  by_contra h
  push_neg at h
  have : nsTorus F = ⊥ := (Subgroup.eq_bot_iff_forall _).mpr h
  have hc := card_nsTorus (F := F)
  rw [this, Subgroup.card_bot] at hc
  have := Fintype.one_lt_card (α := F)
  omega

/-- The fixed points of a nontrivial element of `Tp` in `P¹(E)` are `ω`, `ω̄`. -/
theorem eq_of_fix_nsTorus {t : PGL(2, F)} (ht : t ∈ nsTorus F) (ht1 : t ≠ 1)
    {z : OnePoint (PSL2.nsE F)} (hz : t • z = z) :
    z = (PSL2.nsω F : PSL2.nsE F) ∨ z = (PSL2.nsω' F : PSL2.nsE F) := by
  have ht' : t ∈ stabilizer PGL(2, F) ((PSL2.nsω' F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) := by
    rw [stabilizer_nsω']; exact ht
  have hne : toE F t ≠ 1 := fun h => ht1 (toE_injective (h.trans (map_one _).symm))
  exact eq_or_eq_of_fix_two hne nsω_ne_nsω' ht ht' hz

/-- **Elements of `Np` permute `{ω, ω̄}`.** -/
theorem mem_nsNormalizer_iff {g : PGL(2, F)} :
    g ∈ nsNormalizer F ↔
      g • ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) = (PSL2.nsω F : PSL2.nsE F) ∨
      g • ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) = (PSL2.nsω' F : PSL2.nsE F) := by
  constructor
  · intro hg
    obtain ⟨t, ht, ht1⟩ := exists_ne_one_nsTorus (F := F)
    apply eq_of_fix_nsTorus ht ht1
    have hg' : g⁻¹ ∈ nsNormalizer F := Subgroup.inv_mem _ hg
    have hc : g⁻¹ * t * g⁻¹⁻¹ ∈ nsTorus F := (Subgroup.mem_normalizer_iff.mp hg' _).mp ht
    rw [inv_inv] at hc
    have hc' : (g⁻¹ * t * g) • ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) =
      (PSL2.nsω F : PSL2.nsE F) := hc
    calc t • g • ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F))
        = g • ((g⁻¹ * t * g) • ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F))) := by
          simp only [mul_smul, smul_inv_smul]
      _ = _ := by rw [hc']
  · intro h
    apply Subgroup.mem_normalizer_of_map_conj_eq
    rw [nsTorus, ← MulAction.stabilizer_smul_eq_stabilizer_map_conj]
    rcases h with h | h
    · rw [h]
    · rw [h, stabilizer_nsω', nsTorus]

theorem nsTorus_le_nsNormalizer : nsTorus F ≤ nsNormalizer F := Subgroup.le_normalizer

theorem nsW_mem : (nsW F : PGL(2, F)) ∈ nsNormalizer F :=
  mem_nsNormalizer_iff.mpr (Or.inr nsW_smul_nsω)

theorem card_nsNormalizer : Nat.card (nsNormalizer F) = 2 * (Fintype.card F + 1) := by
  rw [← card_nsTorus]
  refine Subgroup.card_eq_two_mul_of_xor nsTorus_le_nsNormalizer (nsW_mem (F := F))
    fun b hb => ?_
  have hω := nsω_ne_nsω' (F := F)
  have hb' : b⁻¹ ∈ nsNormalizer F := Subgroup.inv_mem _ hb
  rcases mem_nsNormalizer_iff.mp hb with h | h
  · -- `b ∈ Tp`
    have hbT : b ∈ nsTorus F := h
    have h' : b • ((PSL2.nsω' F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) = (PSL2.nsω' F : PSL2.nsE F) := by
      have : b ∈ stabilizer PGL(2, F) ((PSL2.nsω' F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) := by
        rw [stabilizer_nsω']; exact hbT
      exact this
    refine Or.inr ⟨hbT, fun hw => ?_⟩
    have hw' : (b * nsW F) • ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) =
      (PSL2.nsω F : PSL2.nsE F) := hw
    rw [mul_smul, nsW_smul_nsω, h'] at hw'
    exact hω hw'.symm
  · -- `b` swaps
    have hbT : b ∉ nsTorus F := fun hT => by
      have hT' : b • ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) =
        (PSL2.nsω F : PSL2.nsE F) := hT
      rw [h] at hT'
      exact hω hT'.symm
    -- `b ω̄ = ω`
    have h2 : b • ((PSL2.nsω' F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) = (PSL2.nsω F : PSL2.nsE F) := by
      have hbw : b * nsW F ∈ nsNormalizer F := Subgroup.mul_mem _ hb nsW_mem
      rcases mem_nsNormalizer_iff.mp hbw with e | e
      · rw [mul_smul, nsW_smul_nsω] at e; exact e
      · rw [mul_smul, nsW_smul_nsω] at e
        exact absurd (smul_left_cancel b (e.trans h.symm)) hω.symm
    refine Or.inl ⟨?_, hbT⟩
    show (b * nsW F) • ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F)) = (PSL2.nsω F : PSL2.nsE F)
    rw [mul_smul, nsW_smul_nsω, h2]

/-! ### Every element fixes a point of `P¹(F)` or lies in a conjugate of `Tp` -/

theorem mem_conj_nsTorus_of_fix {g h : PGL(2, F)}
    (hfix : g • (h • ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F))) =
      h • ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F))) :
    g ∈ (nsTorus F).map (MulAut.conj h).toMonoidHom := by
  rw [Subgroup.mem_conjugateBy]
  show (h⁻¹ * g * h) • _ = _
  rw [mul_smul, mul_smul, hfix, inv_smul_smul]

/-- **Every element of `PGL₂(q)` fixes a point of `P¹(F)` or lies in a conjugate of `Tp`.** -/
theorem fixes_or_mem_conj_nsTorus (g : PGL(2, F)) :
    (∃ x : OnePoint F, g • x = x) ∨
      ∃ y : PGL(2, F), g ∈ (nsTorus F).map (MulAut.conj y).toMonoidHom := by
  obtain ⟨A, rfl⟩ := Matrix.ProjGenLinGroup.mk_surjective g
  have hdet := A.det_ne_zero
  rw [Matrix.det_fin_two] at hdet
  by_cases hc : A 1 0 = 0
  · exact Or.inl ⟨∞, by rw [mk_smul, OnePoint.smul_infty_eq_self_iff]; exact hc⟩
  by_cases hroot : ∃ x : F, A 1 0 * x ^ 2 + (A 1 1 - A 0 0) * x + (-A 0 1) = 0
  · obtain ⟨x, hx⟩ := hroot
    left
    refine ⟨(x : OnePoint F), ?_⟩
    rw [mk_smul, OnePoint.smul_some_eq_ite]
    have hd : A 1 0 * x + A 1 1 ≠ 0 := by
      intro hd
      have hb : A 0 0 * x + A 0 1 = 0 := by linear_combination x * hd - hx
      apply hdet
      have e1 : A 1 1 = -(A 1 0 * x) := by linear_combination hd
      have e2 : A 0 1 = -(A 0 0 * x) := by linear_combination hb
      rw [e1, e2]; ring
    rw [if_neg hd, coe_eq_coe, div_eq_iff hd]
    linear_combination -hx
  · right
    push_neg at hroot
    obtain ⟨z, hz⟩ := PSL2.exists_root_quadratic (e := A 1 1 - A 0 0) (f := -A 0 1) hc
    have notF : ∀ r : F, z ≠ ι r := by
      rintro r rfl
      apply hroot r
      apply (algebraMap F (PSL2.nsE F)).injective
      simp only [map_add, map_mul, map_pow, map_sub, map_neg, map_zero] at hz ⊢
      exact hz
    have hd : ι (A 1 0) * z + ι (A 1 1) ≠ 0 := by
      intro hd
      apply notF (-(A 1 1) / A 1 0)
      have hc' : ι (A 1 0) ≠ 0 := (_root_.map_ne_zero _).mpr hc
      rw [map_div₀, map_neg]
      field_simp
      linear_combination hd
    have hfix : mk A • ((z : PSL2.nsE F) : OnePoint (PSL2.nsE F)) = z := by
      rw [actE_smul, toE_mk_smul, OnePoint.smul_some_eq_ite]
      simp only [Matrix.GeneralLinearGroup.map_apply]
      rw [if_neg hd, coe_eq_coe, div_eq_iff hd]
      simp only [map_sub, map_neg] at hz
      linear_combination -hz
    obtain ⟨h, hh⟩ := exists_smul_nsω notF
    exact ⟨h, mem_conj_nsTorus_of_fix (by rw [hh]; exact hfix)⟩

/-! ### Normalizers of nontrivial cyclic `p′`-subgroups -/

/-- `g` lies in the conjugate `k N k⁻¹` iff it fixes or swaps `k 0`, `k ∞`. -/
theorem mem_conj_monomial_of_swap (hq : 3 ≤ Fintype.card F) {g k : PGL(2, F)}
    (h : (g • (k • ((0 : F) : OnePoint F)) = k • ((0 : F) : OnePoint F) ∧
        g • (k • (∞ : OnePoint F)) = k • ∞) ∨
      (g • (k • ((0 : F) : OnePoint F)) = k • ∞ ∧ g • (k • (∞ : OnePoint F)) = k • ((0 : F) : OnePoint F))) :
    g ∈ (monomial F).map (MulAut.conj k).toMonoidHom := by
  rw [Subgroup.mem_conjugateBy, mem_monomial_iff hq]
  simp only [mul_smul]
  rcases h with ⟨h0, hi⟩ | ⟨h0, hi⟩
  · left; rw [h0, hi, inv_smul_smul, inv_smul_smul]; exact ⟨rfl, rfl⟩
  · right; rw [h0, hi, inv_smul_smul, inv_smul_smul]; exact ⟨rfl, rfl⟩

/-- **The normalizer of a nontrivial `p′`-element lies in a conjugate of `N` or `Np`.** -/
theorem normalizer_le_conj_of_cyclic (hq : 3 ≤ Fintype.card F) {r : PGL(2, F)} (hr : r ≠ 1)
    (hcop : Nat.Coprime (orderOf r) (ringChar F)) :
    (∃ g : PGL(2, F), Subgroup.normalizer (Subgroup.zpowers r : Set PGL(2, F)) ≤
        (monomial F).map (MulAut.conj g).toMonoidHom) ∨
      (∃ g : PGL(2, F), Subgroup.normalizer (Subgroup.zpowers r : Set PGL(2, F)) ≤
        (nsNormalizer F).map (MulAut.conj g).toMonoidHom) := by
  rcases fixes_or_mem_conj_nsTorus r with ⟨x, hx⟩ | ⟨h, hh⟩
  · left
    -- `r` fixes a second point of `P¹(F)`
    obtain ⟨h, rfl⟩ := exists_smul_infty x
    have hrB : h⁻¹ * r * h ∈ borel F := by
      show (h⁻¹ * r * h) • (∞ : OnePoint F) = ∞
      rw [mul_smul, mul_smul, hx, inv_smul_smul]
    have hr' : h⁻¹ * r * h ≠ 1 := fun e => hr (by
      have := congrArg (fun y => h * y * h⁻¹) e
      simpa [mul_assoc] using this)
    obtain ⟨c, hc⟩ : ∃ c : F, (h⁻¹ * r * h) • (c : OnePoint F) = c := by
      rcases mem_unipotent_or_exists_fixed hrB with hS | hc
      · exfalso
        obtain ⟨b, hb⟩ := mem_unipotent_iff.mp hS
        have h1 : orderOf (h⁻¹ * r * h) = orderOf r := by
          rw [show h⁻¹ * r * h = (MulAut.conj h⁻¹).toMonoidHom r by simp]
          exact orderOf_injective _ (MulAut.conj h⁻¹).injective r
        have h2 : orderOf (h⁻¹ * r * h) ∣ ringChar F := by
          rw [← hb]; exact orderOf_dvd_of_pow_eq_one (aff_one_pow_ringChar b)
        rw [h1] at h2
        have h3 := Nat.Coprime.eq_one_of_dvd hcop h2
        exact hr (orderOf_eq_one_iff.mp h3)
      · exact hc
    have hy : r • (h • (c : OnePoint F)) = h • (c : OnePoint F) := by
      have := hc
      rw [mul_smul, mul_smul, inv_smul_eq_iff] at this
      exact this
    have hxy : h • (∞ : OnePoint F) ≠ h • (c : OnePoint F) := fun e =>
      (coe_ne_infty c) (smul_left_cancel h e).symm
    obtain ⟨k, hk0, hki⟩ := exists_smul_zero_infty hxy
    refine ⟨k, fun n hn => mem_conj_monomial_of_swap hq ?_⟩
    rw [hk0, hki]
    have f1 := smul_fixed_of_mem_normalizer' hn hx
    have f2 := smul_fixed_of_mem_normalizer' hn hy
    have e1 := eq_or_eq_of_fix_two hr hxy hx hy f1
    have e2 := eq_or_eq_of_fix_two hr hxy hx hy f2
    have hne : n • h • (∞ : OnePoint F) ≠ n • h • (c : OnePoint F) := fun e =>
      hxy (smul_left_cancel n e)
    rcases e1 with e1 | e1 <;> rcases e2 with e2 | e2
    · exact absurd (e1.trans e2.symm) hne
    · exact Or.inl ⟨e1, e2⟩
    · exact Or.inr ⟨e1, e2⟩
    · exact absurd (e1.trans e2.symm) hne
  · right
    refine ⟨h, fun n hn => ?_⟩
    rw [Subgroup.mem_conjugateBy] at hh ⊢
    have ht1 : h⁻¹ * r * h ≠ 1 := fun e => hr (by
      have := congrArg (fun y => h * y * h⁻¹) e
      simpa [mul_assoc] using this)
    set ω := ((PSL2.nsω F : PSL2.nsE F) : OnePoint (PSL2.nsE F))
    set ω' := ((PSL2.nsω' F : PSL2.nsE F) : OnePoint (PSL2.nsE F))
    have hfix : ∀ z, r • z = z → h⁻¹ • z = ω ∨ h⁻¹ • z = ω' := by
      intro z hz
      apply eq_of_fix_nsTorus hh ht1
      rw [mul_smul, mul_smul, smul_inv_smul, hz]
    have hω : r • (h • ω) = h • ω := by
      have : (h⁻¹ * r * h) • ω = ω := hh
      rw [mul_smul, mul_smul, inv_smul_eq_iff] at this
      exact this
    have hn' := smul_fixed_of_mem_normalizer (toE F) hn hω
    apply mem_nsNormalizer_iff.mpr
    have := hfix _ hn'
    rw [mul_smul, mul_smul]
    exact this

end PGLTwo

end
