/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.Homology
import CDCompact.Shared.Algebra.Module.Projective
import CDCompact.Shared.RepresentationTheory.ProjectiveLattice.Exact
import TauCeti.Algebra.Module.Projective.Schanuel
import TauCeti.LinearAlgebra.FreeModule.PID

/-!
# [OS02, Prop. C.2], projective form

Let `C` be a bounded chain complex of projective `ℤ[G]`-modules (`G` finite) that are free over
`ℤ`, with differentials `d n : C (n + 1) → C n`. Write `Z n` for the cycles (`Z 0 = C 0`),
`B n` for the boundaries and `H n = Z n / B n`. If `H n` is projective for `n ≠ k` and `H k` is
free over `ℤ`, then `H k` is projective (`osPropC2_projective`).

* Upward induction (`proj_cycZ_of_le`): `Z i` is projective for `i ≤ k`, since
  `0 → B i → Z i → H i → 0` and `0 → Z (i+1) → C (i+1) → B i → 0` split
  (TauCeti `LinearMap.projective_ker_of_surjective`).
* Downward induction (`proj_bdyB_of_ge`): `B j` is projective for `j ≥ k`. Here `Z (j+1)` is an
  extension of projectives (`Module.Projective.of_ker_of_surjective`), and `B j` is the quotient
  `C (j+1) / Z (j+1)` of projective lattices (`Representation.projective_of_exact_lattice`).
* At `k`, `H k = Z k / B k` is a quotient of projective lattices.

`cycZ`, `bdyB`, `HomC` are defined in `Shared/Algebra/ChainComplex/Homology.lean`.
-/

open LinearMap

open CDCompact.ChainComplex

namespace CDCompact.OSChain

variable {G : Type} [Group G] [Finite G]
variable {C : ℕ → Type} [∀ n, AddCommGroup (C n)] [∀ n, Module (MonoidAlgebra ℤ G) (C n)]
  (d : ∀ n, C (n + 1) →ₗ[MonoidAlgebra ℤ G] C n)

variable {d}

/-- `B n` and its copy inside `Z n` are isomorphic. -/
noncomputable def bdyEquiv (dd : ∀ n x, d n (d (n + 1) x) = 0) (n : ℕ) :
    ↥((bdyB d n).comap (cycZ d n).subtype) ≃ₗ[MonoidAlgebra ℤ G] ↥(bdyB d n) :=
  Submodule.comapSubtypeEquivOfLe (bdyB_le dd n)

/-- `B n` is projective iff its copy inside `Z n` is. -/
lemma proj_bdy_iff (dd : ∀ n x, d n (d (n + 1) x) = 0) (n : ℕ) :
    Module.Projective (MonoidAlgebra ℤ G) ((bdyB d n).comap (cycZ d n).subtype) ↔
      Module.Projective (MonoidAlgebra ℤ G) (bdyB d n) :=
  ⟨fun _ => Module.Projective.of_equiv (bdyEquiv dd n),
    fun _ => Module.Projective.of_equiv (bdyEquiv dd n).symm⟩

/-- `Z (n + 1)` is the kernel of `C (n + 1) ↠ B n`. -/
lemma ker_rangeRestrict_eq (n : ℕ) : ker (d n).rangeRestrict = cycZ d (n + 1) :=
  ker_rangeRestrict (d n)

/-- If `Z n` and `H n` are projective, so is `B n` (the kernel of `Z n ↠ H n`). -/
lemma proj_bdy_of_cyc (dd : ∀ n x, d n (d (n + 1) x) = 0) (n : ℕ)
    [Module.Projective (MonoidAlgebra ℤ G) (cycZ d n)]
    [Module.Projective (MonoidAlgebra ℤ G) (HomC d n)] :
    Module.Projective (MonoidAlgebra ℤ G) (bdyB d n) := by
  have h := LinearMap.projective_ker_of_surjective
    ((bdyB d n).comap (cycZ d n).subtype).mkQ (Submodule.mkQ_surjective _)
  rw [Submodule.ker_mkQ] at h
  exact (proj_bdy_iff dd n).mp h

/-- If `C (n + 1)` and `B n` are projective, so is `Z (n + 1)`. -/
lemma proj_cyc_succ (n : ℕ) [Module.Projective (MonoidAlgebra ℤ G) (C (n + 1))]
    [Module.Projective (MonoidAlgebra ℤ G) (bdyB d n)] :
    Module.Projective (MonoidAlgebra ℤ G) (cycZ d (n + 1)) := by
  have : Module.Projective (MonoidAlgebra ℤ G) (range (d n)) :=
    inferInstanceAs (Module.Projective _ (bdyB d n))
  have h := LinearMap.projective_ker_of_surjective (d n).rangeRestrict
    (d n).surjective_rangeRestrict
  rw [ker_rangeRestrict_eq] at h
  exact h

/-- If `B n` and `H n` are projective, so is `Z n`. -/
lemma proj_cyc_of_bdy (dd : ∀ n x, d n (d (n + 1) x) = 0) (n : ℕ)
    [Module.Projective (MonoidAlgebra ℤ G) (bdyB d n)]
    [Module.Projective (MonoidAlgebra ℤ G) (HomC d n)] :
    Module.Projective (MonoidAlgebra ℤ G) (cycZ d n) := by
  have : Module.Projective (MonoidAlgebra ℤ G)
      (ker ((bdyB d n).comap (cycZ d n).subtype).mkQ) := by
    rw [Submodule.ker_mkQ]
    exact (proj_bdy_iff dd n).mpr inferInstance
  exact Module.Projective.of_ker_of_surjective ((bdyB d n).comap (cycZ d n).subtype).mkQ
    (Submodule.mkQ_surjective _)

/-- If `C (n + 1)` and `Z (n + 1)` are projective and `C n` is `ℤ`-free, then `B n` is
projective (a quotient of projective lattices). -/
lemma proj_bdy_of_lattice (n : ℕ) [Module.Projective (MonoidAlgebra ℤ G) (C (n + 1))]
    [Module.Projective (MonoidAlgebra ℤ G) (cycZ d (n + 1))] [Module.Free ℤ (C n)] :
    Module.Projective (MonoidAlgebra ℤ G) (bdyB d n) := by
  have hfree : Module.Free ℤ (bdyB d n) := by
    have := Submodule.free_of_isPrincipalIdealRing ((bdyB d n).restrictScalars ℤ)
    exact Module.Free.of_equiv (AddEquiv.toIntLinearEquiv
      (AddEquiv.refl _ : ↥((bdyB d n).restrictScalars ℤ) ≃+ ↥(bdyB d n)))
  refine Representation.projective_of_exact_lattice hfree (d := (cycZ d (n + 1)).subtype)
    (q := (d n).rangeRestrict) Subtype.val_injective (fun y => ?_) (d n).surjective_rangeRestrict
  rw [Set.mem_range]
  constructor
  · intro hy
    have : d n y = 0 := congrArg Subtype.val hy
    exact ⟨⟨y, this⟩, rfl⟩
  · rintro ⟨z, rfl⟩
    exact Subtype.ext z.2

variable (dd : ∀ n x, d n (d (n + 1) x) = 0)
  [hC : ∀ n, Module.Projective (MonoidAlgebra ℤ G) (C n)] [hCZ : ∀ n, Module.Free ℤ (C n)]
  {k : ℕ} (hH : ∀ n, n ≠ k → Module.Projective (MonoidAlgebra ℤ G) (HomC d n))

include dd hH in
/-- **Upward induction**: `Z i` is projective for `i ≤ k`. -/
theorem proj_cycZ_of_le : ∀ i, i ≤ k → Module.Projective (MonoidAlgebra ℤ G) (cycZ d i)
  | 0, _ => Module.Projective.of_equiv (LinearEquiv.ofTop (⊤ : Submodule _ (C 0)) rfl).symm
  | i + 1, hi => by
    have := proj_cycZ_of_le i (by omega)
    have := hH i (by omega)
    have := proj_bdy_of_cyc dd i
    exact proj_cyc_succ i

include dd hH in
/-- **Downward induction**: `B j` is projective for `k ≤ j`, if `C` vanishes from `N` on. -/
theorem proj_bdyB_of_ge {N : ℕ} (hN : ∀ n, N ≤ n → Subsingleton (C n)) :
    ∀ t j, j + t = N → k ≤ j → Module.Projective (MonoidAlgebra ℤ G) (bdyB d j)
  | 0, j, hj, _ => by
    haveI := hN j (by omega)
    haveI : Subsingleton (bdyB d j) := inferInstance
    have : Module.Free (MonoidAlgebra ℤ G) (bdyB d j) := Module.Free.of_subsingleton _ _
    exact Module.Projective.of_free
  | t + 1, j, hj, hkj => by
    have := proj_bdyB_of_ge hN t (j + 1) (by omega) (by omega)
    have := hH (j + 1) (by omega)
    have := proj_cyc_of_bdy dd (j + 1)
    exact proj_bdy_of_lattice j

include dd hH in
/-- **[OS02, Prop. C.2], projective form.** -/
theorem osPropC2_projective {N : ℕ} (hN : ∀ n, N ≤ n → Subsingleton (C n))
    (hk : Module.Free ℤ (HomC d k)) : Module.Projective (MonoidAlgebra ℤ G) (HomC d k) := by
  have hZ := proj_cycZ_of_le dd hH k le_rfl
  have hB : Module.Projective (MonoidAlgebra ℤ G) (bdyB d k) := by
    by_cases hkN : k ≤ N
    · exact proj_bdyB_of_ge dd hH hN (N - k) k (by omega) le_rfl
    · haveI := hN k (by omega)
      have : Module.Free (MonoidAlgebra ℤ G) (bdyB d k) := Module.Free.of_subsingleton _ _
      exact Module.Projective.of_free
  have hB' := (proj_bdy_iff dd k).mpr hB
  set Q := (bdyB d k).comap (cycZ d k).subtype
  have hinj : Function.Injective Q.subtype := Q.injective_subtype
  have hex : Function.Exact Q.subtype Q.mkQ := fun y => by
    rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero, Set.mem_range]
    exact ⟨fun hy => ⟨⟨y, hy⟩, rfl⟩, by rintro ⟨z, rfl⟩; exact z.2⟩
  exact Representation.projective_of_exact_lattice (P₀ := ↥(cycZ d k)) (P₁ := ↥Q) hk hinj hex
    (Submodule.mkQ_surjective _)

end CDCompact.OSChain
