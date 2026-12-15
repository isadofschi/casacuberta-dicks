/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.Kunneth.TensorFinite

/-!
# Künneth for `C ⊗ C̃[1]`

* `exists_homotopy_proj`: a complex of free ℤ-modules (`S 0 = ∅`) that is exact except in one
  degree `m₀`, where its homology is free, has maps `h` and a projection `π` in degree `m₀`. Here
  `π` kills boundaries and lands in cycles, with `d h + h d = id` away from `m₀` and `= id − π` at
  `m₀`. It generalizes `exists_homotopy_raw`; the projection comes from splitting
  `Z ↠ Z/B` (free) and `S ↠ B` (`B` free, a submodule of a free ℤ-module).
-/

open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex

open CDCompact.ChainComplex

namespace CDCompact.Smith.PermComplex.Tensor

section Proj

variable {S : ℕ → Type} {d : ∀ n, (S (n + 1) →₀ ℤ) →ₗ[ℤ] (S n →₀ ℤ)}

/-- The boundaries inside the cycles at `S (n + 1)`. -/
noncomputable abbrev Br (d : ∀ n, (S (n + 1) →₀ ℤ) →ₗ[ℤ] (S n →₀ ℤ)) (n : ℕ) :
    Submodule ℤ (Zr d n) := (LinearMap.range (d (n + 1))).comap (Zr d n).subtype

/-- The homology at `S (n + 1)`. -/
abbrev Hr (d : ∀ n, (S (n + 1) →₀ ℤ) →ₗ[ℤ] (S n →₀ ℤ)) (n : ℕ) : Type := Zr d n ⧸ Br d n

/-- **Sections of `d` onto the boundaries, up to a projection.** For every `n` there is a
projection `ρ` of the cycles onto the boundaries (`ρ = id` where the complex is exact) and a map
`s` with `d ∘ s = ρ`. -/
lemma exists_section_proj (dd : ∀ n x, d n (d (n + 1) x) = 0) (n : ℕ)
    (hfree : Module.Free ℤ (Hr d n)) :
    ∃ (ρ : Zr d n →ₗ[ℤ] Zr d n) (s : Zr d n →ₗ[ℤ] (S (n + 2) →₀ ℤ)),
      (∀ y, d (n + 1) (s y) = ρ y) ∧ (∀ y, y ∈ Br d n → ρ y = y) ∧
      (∀ y, Submodule.Quotient.mk (p := Br d n) (y - ρ y) = Submodule.Quotient.mk y) ∧
      (∀ y, ρ y ∈ Br d n) := by
  -- split `Z ↠ Z/B`
  obtain ⟨σ, hσ⟩ := Module.projective_lifting_property (Br d n).mkQ LinearMap.id
    (Submodule.mkQ_surjective _)
  let ρ : Zr d n →ₗ[ℤ] Zr d n := LinearMap.id - σ ∘ₗ (Br d n).mkQ
  have hρB : ∀ y, ρ y ∈ Br d n := fun y => by
    rw [← Submodule.Quotient.mk_eq_zero]
    show (Br d n).mkQ (y - σ ((Br d n).mkQ y)) = 0
    rw [map_sub, show (Br d n).mkQ (σ ((Br d n).mkQ y)) = (Br d n).mkQ y from
      LinearMap.congr_fun hσ _, sub_self]
  -- split `S (n + 2) ↠ B`
  let f : (S (n + 2) →₀ ℤ) →ₗ[ℤ] Br d n :=
    LinearMap.codRestrict (Br d n)
      ((d (n + 1)).codRestrict (Zr d n) fun w => LinearMap.mem_ker.mpr (dd n w))
      fun w => ⟨w, rfl⟩
  have hf : Function.Surjective f := fun y => by
    obtain ⟨w, hw⟩ := y.2
    exact ⟨w, Subtype.ext (Subtype.ext hw)⟩
  have : Module.Free ℤ (Zr d n) := Submodule.free_of_isPrincipalIdealRing _
  have : Module.Free ℤ (Br d n) := Submodule.free_of_isPrincipalIdealRing _
  obtain ⟨t, ht⟩ := Module.projective_lifting_property f LinearMap.id hf
  refine ⟨ρ, t ∘ₗ ρ.codRestrict (Br d n) hρB, fun y => ?_, fun y hy => ?_, fun y => ?_, hρB⟩
  · have := congrArg (fun z : Br d n => ((z : Zr d n) : S (n + 1) →₀ ℤ))
      (LinearMap.congr_fun ht ⟨ρ y, hρB y⟩)
    exact this
  · show y - σ ((Br d n).mkQ y) = y
    rw [Submodule.mkQ_apply, (Submodule.Quotient.mk_eq_zero _).mpr hy, map_zero, sub_zero]
  · show Submodule.Quotient.mk (y - (y - σ ((Br d n).mkQ y))) = Submodule.Quotient.mk y
    rw [sub_sub_cancel]
    exact LinearMap.congr_fun hσ _

/-- Exactness at `n` makes the homology there trivial. -/
lemma subsingleton_Hr_of_exactAt {n : ℕ}
    (hex : ExactAt (C := fun n => S n →₀ ℤ) d (fun _ => ⊤) n) : Subsingleton (Hr d n) := by
  refine ⟨fun a b => ?_⟩
  induction a using Submodule.Quotient.induction_on with
  | H y =>
  induction b using Submodule.Quotient.induction_on with
  | H y' =>
  rw [Submodule.Quotient.eq]
  obtain ⟨w, -, hw⟩ := hex (y - y').1 Submodule.mem_top (LinearMap.mem_ker.mp (y - y').2)
  exact ⟨w, hw⟩

/-- **Homotopy with a projection.** A complex with `S 0 = ∅`, exact except in degree `m₀`, where
its homology is free, has maps `h` and a chain projection `π` in degree `m₀` with
`d h + h d = id` away from `m₀` and `d h + h d = id − π` at `m₀`. -/
theorem exists_homotopy_proj (dd : ∀ n x, d n (d (n + 1) x) = 0) (h0 : IsEmpty (S 0)) (m₀ : ℕ)
    (hex : ∀ m, m ≠ m₀ → ExactAt (C := fun n => S n →₀ ℤ) d (fun _ => ⊤) m)
    (hfree : Module.Free ℤ (Hr d m₀)) :
    ∃ (h : ∀ n, (S n →₀ ℤ) →ₗ[ℤ] (S (n + 1) →₀ ℤ))
      (π : (S (m₀ + 1) →₀ ℤ) →ₗ[ℤ] (S (m₀ + 1) →₀ ℤ)),
      (∀ n (x : S (n + 1) →₀ ℤ), n ≠ m₀ → d (n + 1) (h (n + 1) x) + h n (d n x) = x) ∧
      (∀ x, d (m₀ + 1) (h (m₀ + 1) x) + h m₀ (d m₀ x) = x - π x) ∧
      (∀ x, d m₀ (π x) = 0) ∧ (∀ y, π (d (m₀ + 1) y) = 0) := by
  have hfr : ∀ n, Module.Free ℤ (Hr d n) := fun n => by
    by_cases hn : n = m₀
    · subst hn; exact hfree
    · haveI := subsingleton_Hr_of_exactAt (hex n hn)
      exact Module.Free.of_subsingleton _ _
  choose ρ s hs hρB hρcls hρmem using fun n => exists_section_proj dd n (hfr n)
  -- away from `m₀`, `ρ` is the identity
  have hρid : ∀ n, n ≠ m₀ → ∀ y, ρ n y = y := fun n hn y => hρB n y (by
    obtain ⟨w, -, hw⟩ := hex n hn y.1 Submodule.mem_top (LinearMap.mem_ker.mp y.2)
    exact ⟨w, hw⟩)
  -- boundaries are fixed by `ρ`
  have hρd : ∀ m (y : S (m + 2) →₀ ℤ),
      ρ m ⟨d (m + 1) y, LinearMap.mem_ker.mpr (dd m y)⟩ =
        ⟨d (m + 1) y, LinearMap.mem_ker.mpr (dd m y)⟩ := fun m y => hρB m _ ⟨y, rfl⟩
  have hz0 : ∀ x : S 1 →₀ ℤ, d 0 x = 0 := fun x => Finsupp.ext fun a => (h0.false a).elim
  let p : ∀ n, (S (n + 1) →₀ ℤ) →ₗ[ℤ] Zr d n := fun n => match n with
    | 0 => LinearMap.codRestrict (Zr d 0) LinearMap.id fun x => LinearMap.mem_ker.mpr (hz0 x)
    | m + 1 => LinearMap.codRestrict (Zr d (m + 1))
        (LinearMap.id - (s m).comp ((d (m + 1)).codRestrict (Zr d m)
          fun w => LinearMap.mem_ker.mpr (dd m w)))
        fun x => by
          rw [LinearMap.mem_ker, LinearMap.sub_apply, map_sub, LinearMap.id_apply,
            LinearMap.comp_apply, hs]
          show d (m + 1) x - ((ρ m ⟨d (m + 1) x, LinearMap.mem_ker.mpr (dd m x)⟩ : Zr d m) :
            S (m + 1) →₀ ℤ) = 0
          rw [hρd m x, sub_self]
  -- `p` is the identity on boundaries
  have hp_d : ∀ m (y : S (m + 2) →₀ ℤ),
      (p m (d (m + 1) y) : S (m + 1) →₀ ℤ) = d (m + 1) y := fun m y => by
    rcases m with _ | k
    · rfl
    · show d (k + 2) y - s k ⟨d (k + 1) (d (k + 2) y), _⟩ = d (k + 2) y
      have : (⟨d (k + 1) (d (k + 2) y), LinearMap.mem_ker.mpr (dd k _)⟩ : Zr d k) = 0 :=
        Subtype.ext (dd (k + 1) y)
      rw [this, map_zero, sub_zero]
  let h : ∀ n, (S n →₀ ℤ) →ₗ[ℤ] (S (n + 1) →₀ ℤ) := fun n => match n with
    | 0 => 0
    | m + 1 => (s m).comp (p m)
  -- the general identity `d h x + h d x = ρ (p x) + (x − p x)`
  have key : ∀ n (x : S (n + 1) →₀ ℤ),
      d (n + 1) (h (n + 1) x) + h n (d n x) = (ρ n (p n x) : S (n + 1) →₀ ℤ) + (x - p n x) := by
    intro n x
    rcases n with _ | m
    · have hp0 : (p 0 x : S 1 →₀ ℤ) = x := rfl
      show d 1 (s 0 (p 0 x)) + 0 = _
      rw [hs, add_zero, hp0, sub_self, add_zero]
    · show d (m + 2) (s (m + 1) (p (m + 1) x)) +
          s m (p m (d (m + 1) x)) = _
      rw [hs]
      have hpe : p m (d (m + 1) x) = ⟨d (m + 1) x, LinearMap.mem_ker.mpr (dd m x)⟩ :=
        Subtype.ext (hp_d m x)
      rw [hpe]
      have hpx : (p (m + 1) x : S (m + 2) →₀ ℤ) =
          x - s m ⟨d (m + 1) x, LinearMap.mem_ker.mpr (dd m x)⟩ := rfl
      rw [hpx, sub_sub_cancel]
  refine ⟨h, (Zr d m₀).subtype ∘ₗ (LinearMap.id - ρ m₀) ∘ₗ p m₀, fun n x hn => ?_, fun x => ?_,
    fun x => ?_, fun y => ?_⟩
  · rw [key, hρid n hn, add_sub_cancel]
  · rw [key]
    simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.id_apply,
      Submodule.subtype_apply, Submodule.coe_sub]
    abel
  · exact LinearMap.mem_ker.mp (((LinearMap.id - ρ m₀ : Zr d m₀ →ₗ[ℤ] Zr d m₀)) (p m₀ x)).2
  · simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.id_apply,
      Submodule.subtype_apply]
    have hpe : p m₀ (d (m₀ + 1) y) = ⟨d (m₀ + 1) y, LinearMap.mem_ker.mpr (dd m₀ y)⟩ :=
      Subtype.ext (hp_d m₀ y)
    rw [hpe, hρd, sub_self, ZeroMemClass.coe_zero]

end Proj

/-! ### Raw versus `ℤ[G]`-module homology -/

section HomCompare

variable {G : Type} [Group G] (C : PermComplex.{0} G ℤ) (m : ℕ)

/-- Cycles in the two models. -/
noncomputable def zrEquivCycZ : Zr C.d m ≃ₗ[ℤ] cycZ C.dG (m + 1) where
  toFun z := ⟨(permRep G (C.S (m + 1))).asModuleEquiv.symm z.1, by
    show C.dG m _ = 0
    apply (permRep G (C.S m)).asModuleEquiv.injective
    rw [dG_apply, LinearEquiv.apply_symm_apply, map_zero]
    exact LinearMap.mem_ker.mp z.2⟩
  invFun z := ⟨(permRep G (C.S (m + 1))).asModuleEquiv z.1, by
    rw [LinearMap.mem_ker, ← dG_apply]
    have : C.dG m z.1 = 0 := z.2
    rw [this, map_zero]⟩
  map_add' x y := Subtype.ext (map_add _ _ _)
  map_smul' c x := Subtype.ext (by
    show (permRep G (C.S (m + 1))).asModuleEquiv.symm (c • x.1) = c • _
    exact map_zsmul _ c x.1)
  left_inv z := Subtype.ext (LinearEquiv.apply_symm_apply _ _)
  right_inv z := Subtype.ext (LinearEquiv.symm_apply_apply _ _)

lemma map_Br_zrEquivCycZ :
    (Br C.d m).map (zrEquivCycZ C m : Zr C.d m →ₗ[ℤ] cycZ C.dG (m + 1)) =
      ((bdyB C.dG (m + 1)).comap (cycZ C.dG (m + 1)).subtype).restrictScalars ℤ := by
  ext y
  simp only [Submodule.mem_map, Submodule.restrictScalars_mem, Submodule.mem_comap,
    Submodule.subtype_apply]
  constructor
  · rintro ⟨x, ⟨w, hw⟩, rfl⟩
    refine ⟨(permRep G (C.S (m + 2))).asModuleEquiv.symm w, ?_⟩
    apply (permRep G (C.S (m + 1))).asModuleEquiv.injective
    rw [dG_apply, LinearEquiv.apply_symm_apply, hw]
    exact (LinearEquiv.apply_symm_apply _ _).symm
  · rintro ⟨w, hw⟩
    refine ⟨(zrEquivCycZ C m).symm y, ⟨(permRep G (C.S (m + 2))).asModuleEquiv w, ?_⟩,
      LinearEquiv.apply_symm_apply _ _⟩
    show C.d (m + 1) _ = (permRep G (C.S (m + 1))).asModuleEquiv y.1
    rw [← dG_apply, hw]

/-- **Raw homology is the `ℤ[G]`-module homology**, as abelian groups. -/
noncomputable def hrEquivHomC : Hr C.d m ≃ₗ[ℤ] HomC C.dG (m + 1) :=
  (Submodule.Quotient.equiv _ _ (zrEquivCycZ C m) (map_Br_zrEquivCycZ C m)).trans
    (Submodule.Quotient.restrictScalarsEquiv ℤ _)

end HomCompare

end CDCompact.Smith.PermComplex.Tensor
