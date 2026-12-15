/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Jacobinski.LocalFree
import CDCompact.Shared.RepresentationTheory.ProjectiveLattice.Lattice
import CDCompact.Shared.RepresentationTheory.ProjectiveLattice.Trace
import TauCeti.RingTheory.IntegralOrder.Ideles.Basic
import Mathlib.NumberTheory.Padics.HeightOneSpectrum
import CDCompact.Shared.RepresentationTheory.StablyFree

/-!
# Jacobinski: locally free rank-one lattices are idele lattices

Provenance (`Cited/Jacobinski/`). The modules here prove a special case of [Jac, Thm. 4.1]
(H. Jacobinski, *Genera and decompositions of lattices over orders*, Acta Math. 121 (1968)):
rank-one cancellation of locally free (in particular stably free) lattices over a `ℤ`-order in a
finite-dimensional `ℚ`-algebra with no noncommutative `1 × 1` division-algebra block (such
algebras satisfy the Eichler condition). The proof formalized is an idelic argument in the style of
Fröhlich and Swan, not Jacobinski's genus-theoretic one.

Let `G` be a finite group, `Λ = ℤ[G] ⊆ B = ℚ[G]` (`TauCeti.IntegralOrder.groupRingSubalgebra`).

## Side convention

The modules here are **left** `MonoidAlgebra ℤ G`-modules. TauCeti's `I(α)` is a right `Λ`-lattice,
so we use TauCeti's **left lattices**: a finite idele `α` of the opposite order `Λᵒᵖ ⊆ Bᵐᵒᵖ`
defines `leftLattice ℚ Λ α ⊆ B`, the set of `x` with `op x ∈ I(α) ⊆ Bᵐᵒᵖ`. It is a left
`Λ`-module. Its completion at `v`, carried to `𝒪_v ⊗ Bᵐᵒᵖ`, is `α_v • Λᵒᵖ_v`
(`TauCeti.OrderIdeles.map_op_leftLattice` + `TauCeti.OrderIdeles.baseChange_lattice`); read in
`B` (whose multiplication is reversed), this is the classical `Λ_v α_v`.

In `FiniteIdeles ℚ Λᵒᵖ` the lattice depends on the right coset `α U_f(Λᵒᵖ)`, and principal ideles
`b ∈ (Bᵐᵒᵖ)ˣ` act on the left, by right multiplication by `b.unop` in `B`. So the isomorphism
class of the left module depends only on the double coset `B^×ᵒᵖ · α · U_f(Λᵒᵖ)`
(`CDCompact.Jacobinski.LatticeModule.nonempty_linearEquiv_of_eq`), and the module is free when
`α ∈ principal(Bᵐᵒᵖ)ˣ · U_f(Λᵒᵖ)` (`CDCompact.Jacobinski.LatticeModule.nonempty_linearEquiv_self`).

We did not use the anti-involution `g ↦ g⁻¹` of `ℤ[G]`: TauCeti already provides the opposite-order
construction, which works for any order.

## Main definitions

* `CDCompact.Jacobinski.LatticeModule α`: the left `ℤ[G]`-module `leftLattice ℚ Λ α`.
* `CDCompact.Jacobinski.IsFreeOneAt G P O`: `O ⊗ P` is free of rank one over `O[G]`, on an explicit
  generator.

## Main results

* `CDCompact.Jacobinski.exists_range_eq_leftLattice`: an injective `ℤ[G]`-semilinear map
  `f : P → ℚ[G]` with `ℚ`-spanning image and `𝒪_v ⊗ P` free of rank one over `𝒪_v[G]` for all `v`
  has image `leftLattice ℚ Λ α` for some finite idele `α` of `Λᵒᵖ`.
* `CDCompact.Jacobinski.exists_linearEquiv_latticeModule`: (outputs of `LocalFree.lean`) a `ℤ`-free, finite
  `ℤ[G]`-module `P` with `ℚ ⊗ P ≅ ℚ[G]` and `ℤ_p ⊗ P ≅ ℤ_p[G]` for all `p` is `≅ LatticeModule α`.
* `CDCompact.Jacobinski.exists_linearEquiv_latticeModule_of_prod_linearEquiv`: the same, from
  `P × ℤ[G]ᵏ ≃ ℤ[G]ᵏ⁺¹`.
* `CDCompact.Jacobinski.LatticeModule.nonempty_linearEquiv_of_eq`: if `β = b · α · u` with
  `b` principal and `u` a unit idele, then `LatticeModule α ≅ LatticeModule β`.
* `CDCompact.Jacobinski.LatticeModule.nonempty_linearEquiv_self`: if `α = b · u`, then
  `LatticeModule α ≅ ℤ[G]`.
* `MonoidAlgebra.exists_prod_linearEquiv_of_isStablyFree` (`Shared`): a finitely generated stably free
  `ℤ[G]`-module satisfies `P × ℤ[G]ᵏ ≃ ℤ[G]ᵏ⁺ʳ`.
-/

open scoped MonoidAlgebra TensorProduct Pointwise RestrictedProduct
open IsDedekindDomain TauCeti.OrderIdeles TauCeti.IntegralOrder

noncomputable section

namespace CDCompact.Jacobinski

variable (G : Type*) [Group G]

/-- The order `Λ = ℤ[G]` inside `ℚ[G]`. -/
noncomputable abbrev intGroupRing : Subalgebra ℤ (MonoidAlgebra ℚ G) :=
  groupRingSubalgebra ℤ ℚ G

/-- The inclusion `ℤ[G] → ℚ[G]`. -/
noncomputable abbrev toRat : MonoidAlgebra ℤ G →+* MonoidAlgebra ℚ G :=
  MonoidAlgebra.mapRingHom G (Int.castRingHom ℚ)

variable {G}

theorem toRat_single (g : G) (n : ℤ) :
    toRat G (MonoidAlgebra.single g n) = MonoidAlgebra.single g (n : ℚ) := by
  simp [toRat, MonoidAlgebra.mapRingHom_single]

theorem toRat_mem (a : MonoidAlgebra ℤ G) : toRat G a ∈ intGroupRing G := by
  rw [mem_groupRingSubalgebra]
  intro g
  refine ⟨a.coeff g, ?_⟩
  induction a using MonoidAlgebra.induction_linear with
  | zero => simp
  | add a b ha hb => simp [map_add, MonoidAlgebra.coeff_add]
  | single h n =>
    classical
    rw [toRat_single, MonoidAlgebra.coeff_single, MonoidAlgebra.coeff_single]
    simp only [Finsupp.single_apply]
    split_ifs <;> simp

theorem toRat_injective : Function.Injective (toRat G) := fun a b h ↦ by
  ext g
  have := congr_arg (fun x : MonoidAlgebra ℚ G ↦ x.coeff g) h
  simpa [toRat] using this

theorem range_toRat : Set.range (toRat G) = intGroupRing G := by
  refine Set.Subset.antisymm (Set.range_subset_iff.2 toRat_mem) fun x hx ↦ ?_
  obtain ⟨y, rfl⟩ := hx
  refine ⟨MonoidAlgebra.mapRingHom G (Int.castRingHom ℤ) y, ?_⟩
  ext g
  simp [toRat, MonoidAlgebra.mapAlgHom]

/-! ### Local freeness of rank one -/

section LocFree

variable (G) [Fintype G] (P : Type*) [AddCommGroup P] [Module (MonoidAlgebra ℤ G) P]

/-- **`O ⊗ P` is free of rank one over `O[G]`**, on an explicit generator `t`: the map
`c ↦ ∑_g c_g • g t` from `G → O` to `O ⊗ P` is bijective. Here `g` acts on `O ⊗[ℤ] P` by
`(ofModule' P).baseChange O`. -/
def IsFreeOneAt (O : Type*) [CommRing O] : Prop :=
  ∃ t : O ⊗[ℤ] P, Function.Bijective fun c : G → O ↦
    ∑ g, c g • ((Representation.ofModule' (k := ℤ) (G := G) P).baseChange O g) t

variable {G P}

/-- A rank-one free base change gives `IsFreeOneAt`. -/
theorem isFreeOneAt_of_linearEquiv (O : Type*) [CommRing O]
    (e : BC (G := G) O P ≃ₗ[MonoidAlgebra O G] MonoidAlgebra O G) : IsFreeOneAt G P O := by
  set ρ := (Representation.ofModule' (k := ℤ) (G := G) P).baseChange O
  refine ⟨ρ.asModuleEquiv (e.symm 1), ?_⟩
  have key : ∀ c : G → O, (∑ g, c g • ρ g (ρ.asModuleEquiv (e.symm 1))) =
      ρ.asModuleEquiv (e.symm ((MonoidAlgebra.basis G O).equivFun.symm c)) := by
    intro c
    rw [Module.Basis.equivFun_symm_apply, map_sum, map_sum]
    refine Finset.sum_congr rfl fun g _ ↦ ?_
    have h1 : c g • MonoidAlgebra.basis G O g = MonoidAlgebra.single g (c g) • (1 : O[G]) := by
      simp [MonoidAlgebra.basis_apply]
    rw [h1, map_smul, Representation.single_smul]
    rfl
  have hfun : (fun c : G → O ↦ ∑ g, c g • ρ g (ρ.asModuleEquiv (e.symm 1))) =
      ρ.asModuleEquiv ∘ e.symm ∘ (MonoidAlgebra.basis G O).equivFun.symm := by
    funext c
    exact key c
  rw [hfun]
  exact ρ.asModuleEquiv.bijective.comp (e.symm.bijective.comp
    (MonoidAlgebra.basis G O).equivFun.symm.bijective)

/-- `IsFreeOneAt` transports along isomorphisms of coefficient rings. -/
theorem IsFreeOneAt.of_ringEquiv {O O' : Type*} [CommRing O] [CommRing O'] (σ₀ : O ≃+* O')
    (h : IsFreeOneAt G P O') : IsFreeOneAt G P O := by
  let σ : O ≃ₐ[ℤ] O' := σ₀.toIntAlgEquiv
  obtain ⟨t', ht'⟩ := h
  set ρ := Representation.ofModule' (k := ℤ) (G := G) P
  let τ : O ⊗[ℤ] P ≃ₗ[ℤ] O' ⊗[ℤ] P :=
    TensorProduct.congr σ.toLinearEquiv (LinearEquiv.refl ℤ P)
  have hτs : ∀ (c : O) y, τ (c • y) = σ c • τ y := by
    intro c y
    induction y using TensorProduct.inductionOn with
    | add y₁ y₂ h₁ h₂ => rw [smul_add, map_add, h₁, h₂, map_add, smul_add]
    | tmul a x =>
      rw [TensorProduct.smul_tmul', smul_eq_mul]
      change σ (c * a) ⊗ₜ[ℤ] x = σ c • (σ a ⊗ₜ[ℤ] x)
      rw [map_mul, TensorProduct.smul_tmul', smul_eq_mul]
  have hτρ : ∀ g y, τ ((ρ.baseChange O) g y) = (ρ.baseChange O') g (τ y) := by
    intro g y
    induction y using TensorProduct.inductionOn with
    | add y₁ y₂ h₁ h₂ => rw [map_add, map_add, h₁, h₂, map_add, map_add]
    | tmul a x =>
      rw [Representation.baseChange_apply, LinearMap.baseChange_tmul]
      change σ a ⊗ₜ[ℤ] ρ g x = ((ρ g).baseChange O') (σ a ⊗ₜ[ℤ] x)
      rw [LinearMap.baseChange_tmul]
  refine ⟨τ.symm t', ?_⟩
  have hfun : (fun c : G → O ↦ ∑ g, c g • (ρ.baseChange O) g (τ.symm t')) =
      τ.symm ∘ (fun c : G → O' ↦ ∑ g, c g • (ρ.baseChange O') g t') ∘ (fun c ↦ σ ∘ c) := by
    funext c
    apply τ.injective
    simp only [Function.comp_apply, LinearEquiv.apply_symm_apply, map_sum, hτs, hτρ]
  rw [hfun]
  exact τ.symm.bijective.comp (ht'.comp σ.bijective.comp_left)

end LocFree

/-! ### The local computation -/

section Local

variable {P : Type*} [AddCommGroup P] [Module (MonoidAlgebra ℤ G) P]

local notation "B" => MonoidAlgebra ℚ G

/-- `f` followed by `op`. -/
noncomputable abbrev opMap (f : P →ₗ[ℤ] B) : P →ₗ[ℤ] Bᵐᵒᵖ :=
  (MulOpposite.opLinearEquiv ℤ : B ≃ₗ[ℤ] Bᵐᵒᵖ).toLinearMap ∘ₗ f

theorem toSubmodule_op_intGroupRing :
    Subalgebra.toSubmodule (intGroupRing G).op =
      Submodule.span ℤ (Set.range fun g : G ↦ MulOpposite.op (MonoidAlgebra.single g (1 : ℚ))) := by
  have : (Set.range fun g : G ↦ MulOpposite.op (MonoidAlgebra.single g (1 : ℚ))) =
      (MulOpposite.opLinearEquiv ℤ : B ≃ₗ[ℤ] Bᵐᵒᵖ).toLinearMap ''
        Set.range fun g : G ↦ MonoidAlgebra.single g (1 : ℚ) := by
    rw [← Set.range_comp]
    rfl
  rw [this, Submodule.span_image, ← toSubmodule_groupRingSubalgebra]
  ext x
  rw [Submodule.mem_map_equiv]
  rfl

variable (O : Type*) [CommRing O]

/-- The basis element `1 ⊗ op g` of `O ⊗ Bᵐᵒᵖ`. -/
noncomputable abbrev θ (g : G) : O ⊗[ℤ] Bᵐᵒᵖ :=
  (1 : O) ⊗ₜ[ℤ] MulOpposite.op (MonoidAlgebra.single g (1 : ℚ))

theorem mem_baseChange_op_iff [Fintype G] {x : O ⊗[ℤ] Bᵐᵒᵖ} :
    x ∈ Subalgebra.toSubmodule ((intGroupRing G).op.baseChange O) ↔
      ∃ c : G → O, ∑ g, c g • θ O g = x := by
  rw [Subalgebra.toSubmodule_baseChange, toSubmodule_op_intGroupRing, Submodule.baseChange_span,
    ← Set.range_comp, Submodule.mem_span_range_iff_exists_fun]
  rfl

/-- `m • y = (1 ⊗ op m) * y` for an integer `m`, and `1 ⊗ op m` is a unit when `m ≠ 0`. -/
theorem zsmul_eq_mul_tmul (m : ℤ) (y : O ⊗[ℤ] Bᵐᵒᵖ) :
    m • y = ((1 : O) ⊗ₜ[ℤ] MulOpposite.op (algebraMap ℚ B m)) * y := by
  rw [← smul_one_mul, Algebra.TensorProduct.one_def, ← TensorProduct.tmul_smul]
  congr 2
  rw [map_intCast, MulOpposite.op_intCast, Int.smul_one_eq_cast]

theorem eq_zero_of_zsmul_eq_zero {m : ℤ} (hm : m ≠ 0) {y : O ⊗[ℤ] Bᵐᵒᵖ} (h : m • y = 0) :
    y = 0 := by
  rw [zsmul_eq_mul_tmul] at h
  have h1 : ((1 : O) ⊗ₜ[ℤ] MulOpposite.op (algebraMap ℚ B (m : ℚ)⁻¹)) *
      ((1 : O) ⊗ₜ[ℤ] MulOpposite.op (algebraMap ℚ B m)) = 1 := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, one_mul, ← MulOpposite.op_mul, ← map_mul,
      mul_inv_cancel₀ (show (m : ℚ) ≠ 0 by exact_mod_cast hm), map_one, MulOpposite.op_one,
      Algebra.TensorProduct.one_def]
  rw [← one_mul y, ← h1, mul_assoc, h, mul_zero]

variable (f : P →ₗ[ℤ] MonoidAlgebra ℚ G)

set_option linter.unusedSectionVars false in
theorem range_baseChange_opMap :
    (LinearMap.range (opMap f)).baseChange O = LinearMap.range ((opMap f).baseChange O) := by
  refine le_antisymm ?_ ?_
  · rw [Submodule.baseChange_le_iff_le_comap]
    rintro _ ⟨x, rfl⟩
    exact ⟨1 ⊗ₜ x, by simp⟩
  · rintro _ ⟨y, rfl⟩
    induction y using TensorProduct.inductionOn with
    | add y₁ y₂ h₁ h₂ => rw [map_add]; exact add_mem h₁ h₂
    | tmul c x =>
      rw [LinearMap.baseChange_tmul]
      exact Submodule.tmul_mem_baseChange_of_mem c (LinearMap.mem_range_self _ x)

variable {f}

/-- **The local computation.** If `f : P → ℚ[G]` is injective, `ℤ[G]`-semilinear, with
`ℚ`-spanning image, and `𝒪 ⊗ P` is free of rank one over `𝒪[G]`, then the completion of the
image of `f` (in `𝒪 ⊗ Bᵐᵒᵖ`) is `a • Λᵒᵖ_𝒪` for a unit `a`. Only flatness of `𝒪` over `ℤ` is
used. -/
theorem exists_units_baseChange_eq [Fintype G] [Module.Flat ℤ O] (hinj : Function.Injective f)
    (hf : ∀ (a : MonoidAlgebra ℤ G) x, f (a • x) = toRat G a * f x)
    (hspan : Submodule.span (R := ℚ) (M := MonoidAlgebra ℚ G) (LinearMap.range f) = ⊤)
    (hO : IsFreeOneAt G P O) :
    ∃ a : (O ⊗[ℤ] Bᵐᵒᵖ)ˣ, (LinearMap.range (opMap f)).baseChange O =
      a • Subalgebra.toSubmodule ((intGroupRing G).op.baseChange O) := by
  obtain ⟨t, hF⟩ := hO
  set ρ := (Representation.ofModule' (k := ℤ) (G := G) P).baseChange O
  set F : (G → O) → O ⊗[ℤ] P := fun c ↦ ∑ g, c g • ρ g t with hFdef
  set Φ := (opMap f).baseChange O
  set w := Φ t
  have hΦρ : ∀ g y, Φ (ρ g y) = Φ y * θ O g := by
    intro g y
    induction y using TensorProduct.inductionOn with
    | add y₁ y₂ h₁ h₂ => rw [(ρ g).map_add, Φ.map_add, h₁, h₂, Φ.map_add, add_mul]
    | tmul c x =>
      simp only [ρ, Φ, Representation.baseChange_apply, LinearMap.baseChange_tmul,
        TauCeti.Representation.ofModule'_apply, Algebra.TensorProduct.tmul_mul_tmul, mul_one]
      congr 1
      simp [hf]
  have hΦF : ∀ c, Φ (F c) = w * ∑ g, c g • θ O g := by
    intro c
    simp only [hFdef, map_sum, map_smul, hΦρ, Finset.mul_sum, mul_smul_comm, w]
  have hΦinj : Function.Injective Φ := by
    have := Module.Flat.lTensor_preserves_injective_linearMap (M := O) (opMap f)
      ((MulOpposite.opLinearEquiv ℤ).injective.comp hinj)
    simpa [Φ, LinearMap.baseChange_eq_lTensor] using this
  have hW : ∀ x, x ∈ (LinearMap.range (opMap f)).baseChange O ↔
      ∃ c : G → O, w * ∑ g, c g • θ O g = x := by
    intro x
    rw [range_baseChange_opMap]
    constructor
    · rintro ⟨y, rfl⟩
      obtain ⟨c, rfl⟩ := hF.2 y
      exact ⟨c, (hΦF c).symm⟩
    · rintro ⟨c, rfl⟩
      exact ⟨F c, hΦF c⟩
  -- A nonzero integer `n` lies in the image of `f`.
  obtain ⟨n, hn0, hn⟩ := Submodule.IsLattice.exists_ne_zero_smul_mem ℚ (LinearMap.range f)
    hspan (1 : B)
  have hn' : (n : ℤ) • (1 : O ⊗[ℤ] Bᵐᵒᵖ) ∈ (LinearMap.range (opMap f)).baseChange O := by
    obtain ⟨x, hx⟩ := hn
    have : (1 : O) ⊗ₜ[ℤ] (opMap f x) ∈ (LinearMap.range (opMap f)).baseChange O :=
      Submodule.tmul_mem_baseChange_of_mem 1 (LinearMap.mem_range_self _ x)
    convert this using 1
    rw [zsmul_eq_mul_tmul, mul_one]
    congr 1
    show _ = MulOpposite.op (f x)
    rw [hx, map_intCast, Int.smul_one_eq_cast]
  obtain ⟨c₀, hc₀⟩ := (hW _).1 hn'
  set U : O ⊗[ℤ] Bᵐᵒᵖ := (1 : O) ⊗ₜ[ℤ] MulOpposite.op (algebraMap ℚ B (n : ℚ)⁻¹)
  have hUn : (n • (1 : O ⊗[ℤ] Bᵐᵒᵖ)) * U = 1 := by
    rw [zsmul_eq_mul_tmul, mul_one, Algebra.TensorProduct.tmul_mul_tmul, one_mul,
      ← MulOpposite.op_mul, ← map_mul, inv_mul_cancel₀ (show (n : ℚ) ≠ 0 by exact_mod_cast hn0),
      map_one,
      MulOpposite.op_one, Algebra.TensorProduct.one_def]
  set u := (∑ g, c₀ g • θ O g) * U
  have hwu : w * u = 1 := by rw [← mul_assoc, hc₀, hUn]
  have huw : u * w = 1 := by
    set d := u * w - 1
    have hΛspan : Submodule.span ℚ ((intGroupRing G).op : Set Bᵐᵒᵖ) = ⊤ :=
      (isOrder_op_iff.2 (groupRing_isOrder ℤ ℚ G)).span_eq_top
    obtain ⟨m, hm0, hmd⟩ :=
      (Subalgebra.toSubmodule (intGroupRing G).op).exists_ne_zero_smul_mem_baseChange ℚ hΛspan
        (T := O) d
    rw [← Subalgebra.toSubmodule_baseChange, mem_baseChange_op_iff] at hmd
    obtain ⟨c₁, hc₁⟩ := hmd
    have hwd : w * d = 0 := by
      simp only [d, mul_sub, ← mul_assoc, hwu, one_mul, mul_one, sub_self]
    have h0 : Φ (F c₁) = Φ (F 0) := by
      rw [hΦF, hΦF, hc₁, mul_smul_comm, hwd, smul_zero]
      simp
    have hc₁0 : c₁ = 0 := hF.1 (hΦinj h0)
    have hmd0 : m • d = 0 := by rw [← hc₁, hc₁0]; simp
    exact sub_eq_zero.1 (eq_zero_of_zsmul_eq_zero O hm0 hmd0)
  refine ⟨⟨w, u, hwu, huw⟩, ?_⟩
  ext x
  rw [hW]
  refine Iff.trans ?_ (Submodule.mem_pointwise_smul_iff_inv_smul_mem
    (g := (⟨w, u, hwu, huw⟩ : (O ⊗[ℤ] Bᵐᵒᵖ)ˣ))
    (N := Subalgebra.toSubmodule ((intGroupRing G).op.baseChange O)) (x := x)).symm
  change _ ↔ u * x ∈ _
  rw [mem_baseChange_op_iff]
  constructor
  · rintro ⟨c, rfl⟩
    exact ⟨c, by rw [← mul_assoc, huw, one_mul]⟩
  · rintro ⟨c, hc⟩
    exact ⟨c, by rw [hc, ← mul_assoc, hwu, one_mul]⟩

end Local

/-! ### Gluing: the image is an idele lattice -/

section Global

variable [Fintype G] {P : Type*} [AddCommGroup P] [Module (MonoidAlgebra ℤ G) P]

local notation "B" => MonoidAlgebra ℚ G

theorem span_intGroupRing_op : Submodule.span ℚ ((intGroupRing G).op : Set Bᵐᵒᵖ) = ⊤ :=
  (isOrder_op_iff.2 (groupRing_isOrder ℤ ℚ G)).span_eq_top

/-- **Lattice description.** Let `f : P → ℚ[G]` be injective and `ℤ[G]`-semilinear
(`f (a • x) = a * f x`), with image spanning `ℚ[G]` over `ℚ`, `P` finitely generated over `ℤ`,
and `𝒪_v ⊗ P` free of rank one over `𝒪_v[G]` at every finite place `v`. Then the image of `f`
is the left lattice of a finite idele of `Λᵒᵖ`. Moreover the components can be chosen to be `1`
wherever the completion of the image is already `Λᵒᵖ_v`. -/
theorem exists_range_eq_leftLattice [Module.Finite ℤ P] (f : P →ₗ[ℤ] B)
    (hinj : Function.Injective f) (hf : ∀ (a : MonoidAlgebra ℤ G) x, f (a • x) = toRat G a * f x)
    (hspan : Submodule.span ℚ (LinearMap.range f : Set B) = ⊤)
    (hloc : ∀ v : HeightOneSpectrum ℤ, IsFreeOneAt G P (v.adicCompletionIntegers ℚ)) :
    ∃ α : FiniteIdeles ℚ (intGroupRing G).op, LinearMap.range f = leftLattice ℚ (intGroupRing G) α := by
  classical
  set W := LinearMap.range (opMap f)
  set Λo := (intGroupRing G).op
  have hWfg : W.FG := by
    show (LinearMap.range (opMap f)).FG
    rw [LinearMap.range_eq_map]
    exact (Module.Finite.fg_top).map _
  have hWspan : Submodule.span ℚ (W : Set Bᵐᵒᵖ) = ⊤ := by
    have : (W : Set Bᵐᵒᵖ) = (MulOpposite.opLinearEquiv ℚ : B ≃ₗ[ℚ] Bᵐᵒᵖ).toLinearMap ''
        (LinearMap.range f : Set B) := by
      ext x
      simp [W, eq_comm]
    rw [this, Submodule.span_image, hspan, Submodule.map_top, LinearEquiv.range]
  have hΛfg : (Subalgebra.toSubmodule Λo).FG :=
    Module.Finite.iff_fg.1 (isOrder_op_iff.2 (groupRing_isOrder ℤ ℚ G)).finite
  choose a ha using fun v : HeightOneSpectrum ℤ ↦
    exists_units_baseChange_eq (v.adicCompletionIntegers ℚ) hinj hf hspan (hloc v)
  let comp : ∀ v : HeightOneSpectrum ℤ, (v.adicCompletionIntegers ℚ ⊗[ℤ] Bᵐᵒᵖ)ˣ := fun v ↦
    if W.baseChange (v.adicCompletionIntegers ℚ) =
        Subalgebra.toSubmodule (Λo.baseChange (v.adicCompletionIntegers ℚ)) then 1 else a v
  have hev : ∀ᶠ v : HeightOneSpectrum ℤ in Filter.cofinite,
      W.baseChange (v.adicCompletionIntegers ℚ) =
        Subalgebra.toSubmodule (Λo.baseChange (v.adicCompletionIntegers ℚ)) := by
    have hΛspan : Submodule.span ℚ ((Subalgebra.toSubmodule Λo : Submodule ℤ Bᵐᵒᵖ) : Set Bᵐᵒᵖ) =
        ⊤ := span_intGroupRing_op
    have e₁ := TauCeti.eventually_baseChange_le (K := ℚ) (V := Bᵐᵒᵖ) (M := W)
      (N := Subalgebra.toSubmodule Λo) hWfg hΛspan
    have e₂ := TauCeti.eventually_baseChange_le (K := ℚ) (V := Bᵐᵒᵖ)
      (M := Subalgebra.toSubmodule Λo) (N := W) hΛfg hWspan
    filter_upwards [e₁, e₂] with v h₁ h₂
    rw [Subalgebra.toSubmodule_baseChange]
    exact le_antisymm h₁ h₂
  let α : FiniteIdeles ℚ Λo := .mk comp (by
    filter_upwards [hev] with v hv
    simp only [comp, hv, ↓reduceIte]
    exact one_mem _)
  have hα : ∀ v, W.baseChange (v.adicCompletionIntegers ℚ) =
      α v • Subalgebra.toSubmodule (Λo.baseChange (v.adicCompletionIntegers ℚ)) := by
    intro v
    show _ = comp v • _
    by_cases hv : W.baseChange (v.adicCompletionIntegers ℚ) =
        Subalgebra.toSubmodule (Λo.baseChange (v.adicCompletionIntegers ℚ))
    · simp only [comp, hv, ↓reduceIte, one_smul]
    · simp only [comp, hv, ↓reduceIte]
      exact ha v
  have hlat : lattice ℚ Λo α = W := by
    rw [lattice, ← TauCeti.glueCompletions_baseChange (K := ℚ) Int.not_isField W]
    exact congrArg (TauCeti.glueCompletions ℚ) (funext fun v ↦ (hα v).symm)
  refine ⟨α, ?_⟩
  ext x
  rw [mem_leftLattice_iff, hlat]
  simp [W]

end Global

/-! ### The left `ℤ[G]`-module of an idele -/

section Module

local notation "B" => MonoidAlgebra ℚ G

/-- **The left `ℤ[G]`-module `I(α)`** of a finite idele `α` of `Λᵒᵖ`: the left lattice
`leftLattice ℚ Λ α ⊆ ℚ[G]` with `a ∈ ℤ[G]` acting by left multiplication. -/
def LatticeModule (α : FiniteIdeles ℚ (intGroupRing G).op) : Type _ :=
  leftLattice ℚ (intGroupRing G) α

namespace LatticeModule

variable {α β : FiniteIdeles ℚ (intGroupRing G).op}

instance : AddCommGroup (LatticeModule α) :=
  inferInstanceAs (AddCommGroup (leftLattice ℚ (intGroupRing G) α))

/-- The underlying element of `ℚ[G]`. -/
def val (x : LatticeModule α) : B := Subtype.val (p := (· ∈ leftLattice ℚ (intGroupRing G) α)) x

theorem val_injective : Function.Injective (val (α := α)) := Subtype.val_injective

theorem val_mem (x : LatticeModule α) : val x ∈ leftLattice ℚ (intGroupRing G) α :=
  Subtype.property (p := (· ∈ leftLattice ℚ (intGroupRing G) α)) x

/-- Make an element from a member of the lattice. -/
def mk (x : B) (hx : x ∈ leftLattice ℚ (intGroupRing G) α) : LatticeModule α :=
  (⟨x, hx⟩ : leftLattice ℚ (intGroupRing G) α)

@[simp] theorem val_mk (x : B) (hx) : val (mk (α := α) x hx) = x := rfl

@[ext] theorem ext {x y : LatticeModule α} (h : val x = val y) : x = y := val_injective h

@[simp] theorem val_add (x y : LatticeModule α) : val (x + y) = val x + val y := rfl

@[simp] theorem val_zero : val (0 : LatticeModule α) = 0 := rfl

@[simp] theorem val_neg (x : LatticeModule α) : val (-x) = -val x := rfl

instance : SMul (MonoidAlgebra ℤ G) (LatticeModule α) where
  smul a x := mk (toRat G a * val x) (mul_mem_leftLattice (toRat_mem a) (val_mem x))

@[simp] theorem val_smul (a : MonoidAlgebra ℤ G) (x : LatticeModule α) :
    val (a • x) = toRat G a * val x := rfl

instance : Module (MonoidAlgebra ℤ G) (LatticeModule α) where
  one_smul x := ext (by simp)
  mul_smul a b x := ext (by simp [mul_assoc])
  smul_zero a := ext (by simp)
  smul_add a x y := ext (by simp [mul_add])
  add_smul a b x := ext (by simp [add_mul])
  zero_smul x := ext (by simp)

/-- `val` as an additive map. -/
def valAddHom : LatticeModule α →+ B where
  toFun := val
  map_zero' := rfl
  map_add' := val_add

/-- `val` as a `ℤ`-linear map. -/
def valₗ : LatticeModule α →ₗ[ℤ] B := valAddHom.toIntLinearMap

@[simp] theorem valₗ_apply (x : LatticeModule α) : valₗ x = val x := rfl

theorem range_valₗ : LinearMap.range (valₗ (α := α)) = leftLattice ℚ (intGroupRing G) α := by
  ext x
  exact ⟨fun ⟨y, hy⟩ ↦ hy ▸ val_mem y, fun hx ↦ ⟨mk x hx, rfl⟩⟩

variable {Q : Type*} [AddCommGroup Q] [Module (MonoidAlgebra ℤ G) Q]

/-- An injective `ℤ[G]`-semilinear map `Q → ℚ[G]` with image `leftLattice α` identifies `Q` with
`LatticeModule α`. -/
noncomputable def equivOfRange (f : Q →ₗ[ℤ] B) (hinj : Function.Injective f)
    (hf : ∀ (a : MonoidAlgebra ℤ G) x, f (a • x) = toRat G a * f x)
    (h : LinearMap.range f = leftLattice ℚ (intGroupRing G) α) :
    Q ≃ₗ[MonoidAlgebra ℤ G] LatticeModule α :=
  let e : Q ≃ₗ[ℤ] LinearMap.range f := LinearEquiv.ofInjective f hinj
  { toFun x := mk (f x) (h ▸ ⟨x, rfl⟩)
    invFun y := e.symm ⟨val y, h ▸ val_mem y⟩
    left_inv x := by
      apply e.injective
      rw [LinearEquiv.apply_symm_apply]
      rfl
    right_inv y := by
      apply ext
      rw [val_mk]
      exact congr_arg Subtype.val (e.apply_symm_apply ⟨val y, h ▸ val_mem y⟩)
    map_add' x y := ext (by simp)
    map_smul' a x := ext (by simp [hf]) }

@[simp] theorem val_equivOfRange (f : Q →ₗ[ℤ] B) (hinj) (hf) (h) (x : Q) :
    val (equivOfRange (α := α) f hinj hf h x) = f x := rfl

/-- Equal lattices give isomorphic modules. -/
noncomputable def congr (h : leftLattice ℚ (intGroupRing G) α = leftLattice ℚ (intGroupRing G) β) :
    LatticeModule α ≃ₗ[MonoidAlgebra ℤ G] LatticeModule β :=
  equivOfRange valₗ val_injective (fun _ _ ↦ rfl) (range_valₗ.trans h)

variable [Fintype G]

/-- **Unit change.** `I(α) = I(αu)` for a unit idele `u`. -/
noncomputable def mulUnitEquiv {u : FiniteIdeles ℚ (intGroupRing G).op}
    (hu : u ∈ unitIdeles ℚ (intGroupRing G).op) :
    LatticeModule α ≃ₗ[MonoidAlgebra ℤ G] LatticeModule (α * u) :=
  congr (α := α) (β := α * u) <|
    (leftLattice_eq_leftLattice_iff (F := ℚ) (Λ := intGroupRing G) (α := α) (β := α * u)
      span_intGroupRing_op).2 (by rwa [inv_mul_cancel_left])

/-- **Principal change.** Right multiplication by `b.unop` maps `I(α)` onto `I(bα)`, for a unit
`b` of `Bᵐᵒᵖ`, and is `ℤ[G]`-linear. -/
noncomputable def principalMulEquiv (b : (Bᵐᵒᵖ)ˣ) :
    LatticeModule α ≃ₗ[MonoidAlgebra ℤ G]
      LatticeModule (principal ℚ (intGroupRing G).op span_intGroupRing_op b * α) :=
  equivOfRange (LinearMap.mulRight ℤ (b : Bᵐᵒᵖ).unop ∘ₗ valₗ)
    (by
      intro x y hxy
      apply val_injective
      have hb : (b : Bᵐᵒᵖ).unop * (↑b⁻¹ : Bᵐᵒᵖ).unop = 1 := by
        rw [← MulOpposite.unop_mul, Units.inv_mul, MulOpposite.unop_one]
      have := congr_arg (· * (↑b⁻¹ : Bᵐᵒᵖ).unop) hxy
      simp only [LinearMap.comp_apply, LinearMap.mulRight_apply, valₗ_apply, mul_assoc, hb,
        mul_one] at this
      exact this)
    (fun a x ↦ by
      simp only [LinearMap.comp_apply, LinearMap.mulRight_apply, valₗ_apply, val_smul, mul_assoc])
    (by rw [LinearMap.range_comp, range_valₗ, leftLattice_principal_mul])

/-- **`I(1) = Λ`.** -/
noncomputable def oneEquiv : MonoidAlgebra ℤ G ≃ₗ[MonoidAlgebra ℤ G] LatticeModule (G := G) 1 :=
  equivOfRange (toRat G).toAddMonoidHom.toIntLinearMap toRat_injective
    (fun a x ↦ by simp [smul_eq_mul])
    (by
      rw [leftLattice_one Int.not_isField]
      ext x
      simp only [LinearMap.mem_range, Subalgebra.mem_toSubmodule]
      rw [← SetLike.mem_coe, ← range_toRat]
      rfl)

/-- **Isomorphism criterion.** If `β = b α u` with `b` a principal idele and `u` a unit idele,
then `I(α) ≅ I(β)` as left `ℤ[G]`-modules. -/
theorem nonempty_linearEquiv_of_eq (b : (Bᵐᵒᵖ)ˣ) {u : FiniteIdeles ℚ (intGroupRing G).op}
    (hu : u ∈ unitIdeles ℚ (intGroupRing G).op)
    (h : β = principal ℚ (intGroupRing G).op span_intGroupRing_op b * α * u) :
    Nonempty (LatticeModule α ≃ₗ[MonoidAlgebra ℤ G] LatticeModule β) := by
  subst h
  exact ⟨principalMulEquiv b ≪≫ₗ mulUnitEquiv hu⟩

/-- **Freeness criterion.** If `α = b u` with `b` a principal idele and `u` a unit idele, then
`I(α) ≅ ℤ[G]`. -/
theorem nonempty_linearEquiv_self (b : (Bᵐᵒᵖ)ˣ) {u : FiniteIdeles ℚ (intGroupRing G).op}
    (hu : u ∈ unitIdeles ℚ (intGroupRing G).op)
    (h : α = principal ℚ (intGroupRing G).op span_intGroupRing_op b * u) :
    Nonempty (LatticeModule α ≃ₗ[MonoidAlgebra ℤ G] MonoidAlgebra ℤ G) := by
  obtain ⟨e⟩ := nonempty_linearEquiv_of_eq (α := 1) (β := α) b hu (by rw [h, mul_one])
  exact ⟨(oneEquiv ≪≫ₗ e).symm⟩

end LatticeModule

end Module

/-! ### From the outputs of `LocalFree.lean` -/

section FromLocalFree

variable [Fintype G] {P : Type*} [AddCommGroup P] [Module (MonoidAlgebra ℤ G) P]

/-- `ℤ_p ⊗ P ≅ ℤ_p[G]` for every prime `p` gives `IsFreeOneAt` at every finite place of `ℚ`,
through `𝒪_v ≅ ℤ_p` (`Rat.HeightOneSpectrum.adicCompletionIntegers.padicIntEquiv`). -/
theorem isFreeOneAt_adicCompletionIntegers
    (hpadic : ∀ (p : ℕ) [Fact p.Prime],
      Nonempty (BC (G := G) ℤ_[p] P ≃ₗ[MonoidAlgebra ℤ_[p] G] MonoidAlgebra ℤ_[p] G))
    (v : HeightOneSpectrum ℤ) : IsFreeOneAt G P (v.adicCompletionIntegers ℚ) := by
  have : Fact (Rat.HeightOneSpectrum.primesEquiv v : ℕ).Prime :=
    ⟨(Rat.HeightOneSpectrum.primesEquiv v).2⟩
  -- `padicIntEquiv` is stated for the generic `ℤ`-algebra structure on `𝒪_v`.
  let _ : Algebra ℤ (v.adicCompletionIntegers ℚ) := Ring.toIntAlgebra _
  exact IsFreeOneAt.of_ringEquiv
    (Rat.HeightOneSpectrum.adicCompletionIntegers.padicIntEquiv v).toAlgEquiv.toRingEquiv
    (isFreeOneAt_of_linearEquiv _ (hpadic _).some)

/-- The representation of `G` on `ℚ ⊗ P`. -/
abbrev ratRep (P : Type*) [AddCommGroup P] [Module (MonoidAlgebra ℤ G) P] :
    Representation ℚ G (ℚ ⊗[ℤ] P) :=
  (Representation.ofModule' (k := ℤ) (G := G) P).baseChange ℚ

/-- **The rational embedding** `P → ℚ ⊗ P ≅ ℚ[G]`, `x ↦ e (1 ⊗ x)`. -/
def ratEmbedding (e : BC (G := G) ℚ P ≃ₗ[MonoidAlgebra ℚ G] MonoidAlgebra ℚ G) :
    P →ₗ[ℤ] MonoidAlgebra ℚ G :=
  (e.toAddEquiv.toAddMonoidHom.comp
    ((ratRep (G := G) P).asModuleEquiv.symm.toAddEquiv.toAddMonoidHom.comp
      (TensorProduct.mk ℤ ℚ P 1).toAddMonoidHom)).toIntLinearMap

variable (e : BC (G := G) ℚ P ≃ₗ[MonoidAlgebra ℚ G] MonoidAlgebra ℚ G)

omit [Fintype G] in
theorem ratEmbedding_apply (x : P) :
    ratEmbedding e x = e ((ratRep (G := G) P).asModuleEquiv.symm ((1 : ℚ) ⊗ₜ[ℤ] x)) := rfl

omit [Fintype G] in
theorem ratEmbedding_smul (a : MonoidAlgebra ℤ G) (x : P) :
    ratEmbedding e (a • x) = toRat G a * ratEmbedding e x := by
  induction a using MonoidAlgebra.induction_linear with
  | zero => simp
  | add a b ha hb => rw [add_smul, map_add, ha, hb, map_add, add_mul]
  | single g n =>
    have h1 : (ratRep (G := G) P).asModuleEquiv.symm ((1 : ℚ) ⊗ₜ[ℤ] (MonoidAlgebra.single g n • x)) =
        MonoidAlgebra.single g (n : ℚ) • (ratRep (G := G) P).asModuleEquiv.symm ((1 : ℚ) ⊗ₜ[ℤ] x) := by
      rw [Representation.single_smul, LinearEquiv.apply_symm_apply, Representation.baseChange_apply,
        LinearMap.baseChange_tmul, TauCeti.Representation.ofModule'_apply]
      have hs : MonoidAlgebra.single g n = n • MonoidAlgebra.single g (1 : ℤ) := by
        simp
      rw [hs, smul_assoc, TensorProduct.tmul_smul, ← Int.cast_smul_eq_zsmul ℚ]
      rfl
    rw [ratEmbedding_apply, ratEmbedding_apply, h1, map_smul, smul_eq_mul, toRat_single]

omit [Fintype G] in
theorem ratEmbedding_injective [Module.Free ℤ P] : Function.Injective (ratEmbedding e) :=
  e.injective.comp ((ratRep (G := G) P).asModuleEquiv.symm.injective.comp
    (Representation.one_tmul_injective (P := P)))

omit [Fintype G] in
theorem span_range_ratEmbedding :
    Submodule.span (R := ℚ) (M := MonoidAlgebra ℚ G) (LinearMap.range (ratEmbedding e)) = ⊤ := by
  refine eq_top_iff.2 fun y _ ↦ ?_
  obtain ⟨N, hN, x, hx⟩ :=
    Representation.exists_nsmul_eq_one_tmul (P := P) ((ratRep (G := G) P).asModuleEquiv (e.symm y))
  have hfx : ratEmbedding e x = (N : ℚ) • y := by
    rw [ratEmbedding_apply, ← hx, map_smul, LinearEquiv.symm_apply_apply]
    exact (e.toLinearMap.map_smul_of_tower (N : ℚ) (e.symm y)).trans
      (congr_arg _ (e.apply_symm_apply y))
  have hy : y = (N : ℚ)⁻¹ • ratEmbedding e x := by
    rw [hfx, smul_smul, inv_mul_cancel₀ (by exact_mod_cast hN.ne'), one_smul]
  rw [hy]
  exact Submodule.smul_mem _ _ (Submodule.subset_span (LinearMap.mem_range_self _ x))

/-- **Lattice description from the outputs of `LocalFree.lean`.** A `ℤ`-free, `ℤ`-finite `ℤ[G]`-module `P` with
`ℚ ⊗ P ≅ ℚ[G]` and `ℤ_p ⊗ P ≅ ℤ_p[G]` for every prime `p` is isomorphic to `I(α)` for a finite
idele `α` of `Λᵒᵖ`. The image of the rational embedding `ratEmbedding e` is `leftLattice α`. -/
theorem exists_range_ratEmbedding_eq [Module.Free ℤ P] [Module.Finite ℤ P]
    (hpadic : ∀ (p : ℕ) [Fact p.Prime],
      Nonempty (BC (G := G) ℤ_[p] P ≃ₗ[MonoidAlgebra ℤ_[p] G] MonoidAlgebra ℤ_[p] G)) :
    ∃ α : FiniteIdeles ℚ (intGroupRing G).op,
      LinearMap.range (ratEmbedding e) = leftLattice ℚ (intGroupRing G) α :=
  exists_range_eq_leftLattice (ratEmbedding e) (ratEmbedding_injective e) (ratEmbedding_smul e)
    (span_range_ratEmbedding e) (isFreeOneAt_adicCompletionIntegers hpadic)

variable {e}

/-- **Lattice description.** -/
theorem exists_linearEquiv_latticeModule [Module.Free ℤ P] [Module.Finite ℤ P]
    (hrat : Nonempty (BC (G := G) ℚ P ≃ₗ[MonoidAlgebra ℚ G] MonoidAlgebra ℚ G))
    (hpadic : ∀ (p : ℕ) [Fact p.Prime],
      Nonempty (BC (G := G) ℤ_[p] P ≃ₗ[MonoidAlgebra ℤ_[p] G] MonoidAlgebra ℤ_[p] G)) :
    ∃ α : FiniteIdeles ℚ (intGroupRing G).op,
      Nonempty (P ≃ₗ[MonoidAlgebra ℤ G] LatticeModule α) := by
  obtain ⟨e⟩ := hrat
  obtain ⟨α, hα⟩ := exists_range_ratEmbedding_eq e hpadic
  exact ⟨α, ⟨LatticeModule.equivOfRange _ (ratEmbedding_injective e) (ratEmbedding_smul e) hα⟩⟩

/-- **Lattice description from a stable isomorphism** `P × ℤ[G]ᵏ ≃ ℤ[G]ᵏ⁺¹`. -/
theorem exists_linearEquiv_latticeModule_of_prod_linearEquiv (k : ℕ)
    (h : Nonempty ((P × (Fin k → MonoidAlgebra ℤ G)) ≃ₗ[MonoidAlgebra ℤ G]
      (Fin (k + 1) → MonoidAlgebra ℤ G))) :
    ∃ α : FiniteIdeles ℚ (intGroupRing G).op,
      Nonempty (P ≃ₗ[MonoidAlgebra ℤ G] LatticeModule α) := by
  obtain ⟨_, _⟩ := MonoidAlgebra.free_finite_int_of_prod_linearEquiv k 1 h
  refine exists_linearEquiv_latticeModule ?_ fun p _ ↦ ?_
  · obtain ⟨e⟩ := exists_linearEquiv_rat k 1 h
    exact ⟨e.trans (LinearEquiv.funUnique (Fin 1) _ _)⟩
  · obtain ⟨e⟩ := exists_linearEquiv_padic p k 1 h
    exact ⟨e.trans (LinearEquiv.funUnique (Fin 1) _ _)⟩

end FromLocalFree

/-! ### Sanity check: `G` trivial, `Λ = ℤ` -/

/-- For `G` trivial, `ℤ[G] = ℤ` itself is an idele lattice and `I(1) ≅ ℤ`. This exercises the full
pipeline (rational embedding, local freeness at all `p`, gluing) in the classical case. -/
example : ∃ α : FiniteIdeles ℚ (intGroupRing Unit).op,
    Nonempty (MonoidAlgebra ℤ Unit ≃ₗ[MonoidAlgebra ℤ Unit] LatticeModule α) :=
  exists_linearEquiv_latticeModule_of_prod_linearEquiv 0
    ⟨(LinearEquiv.prodUnique).trans (LinearEquiv.funUnique (Fin 1) _ _).symm⟩

example : Nonempty (LatticeModule (G := Unit) 1 ≃ₗ[MonoidAlgebra ℤ Unit] MonoidAlgebra ℤ Unit) :=
  ⟨LatticeModule.oneEquiv.symm⟩

end CDCompact.Jacobinski

end
