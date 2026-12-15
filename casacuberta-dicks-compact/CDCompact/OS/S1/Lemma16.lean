/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.Defs
import CDCompact.Shared.AlgebraicTopology.OrderComplex.HomologyModule

/-!
# [OS02, Lemma 1.6] in any dimension

Let `(A, d)` be an exact based complex of dimension `p`: the cells are in `A n` for `n ≤ p + 2`
(shifted indexing, so these are cells of dimension `≤ p`). For **any** family of cells `S`:
* `exactAt_supported_of_dim`: `H_k = 0` for `k ≥ p` (exactness at index `≥ p + 1`);
* `free_hom_top`: `H_{p-1}` (the module `Hom d _ p`) is free.

So every subcomplex of an acyclic `p`-dimensional complex is homologically `(p-1)`-dimensional
(`homDimLE_of_exact`). This generalizes `Nerve.exactAt_supported_of_ge` and `Nerve.free_hom_two`
(`p = 2`). The proof is the same: an `(p-1)`-cycle bounds a unique `p`-chain `ψ z`, and
`z ↦ (ψ z)|_{cells ∉ S}` embeds `H_{p-1}` into a free module.

The intersection clause of [OS02, Lemma 1.6] (Mayer–Vietoris) is not done here.
-/

open Finsupp CDCompact.Smith

namespace CDCompact.Nerve

variable {A : ℕ → Type} {d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)}

/-- A family of cells is homologically `k`-dimensional: reduced homology vanishes above `k` and
is free in degree `k`. (`Hom d P (j + 1)` is the reduced `H_j`.) -/
def HomDimLEFam (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)) (S : ∀ n, Set (A n)) (k : ℕ) :
    Prop :=
  (∀ j, k < j → ExactAt d (fun n => supported ℤ ℤ (S n)) (j + 1)) ∧
    Module.Free ℤ (Hom d (fun n => supported ℤ ℤ (S n)) (k + 1))

variable (hex : ∀ m, ExactAt (C := fun n => A n →₀ ℤ) d (fun _ => ⊤) m) (p : ℕ)
  (hA : ∀ n, p + 3 ≤ n → IsEmpty (A n)) (S : ∀ n, Set (A n))

include hex hA in
/-- **`H_k = 0` for `k ≥ p`** on any family of cells of a `p`-dimensional acyclic complex. -/
theorem exactAt_supported_of_dim (m : ℕ) (hm : p + 1 ≤ m) :
    ExactAt d (fun n => supported ℤ ℤ (S n)) m := by
  intro z _ hdz
  obtain ⟨w, -, hw⟩ := hex m z Submodule.mem_top hdz
  rw [eq_zero_of_isEmpty' (hA (m + 2) (by omega)) w] at hw
  exact ⟨0, zero_mem _, hw⟩

include hex hA in
/-- **`H_{p-1}` is free** for any family of cells of a `p`-dimensional acyclic complex. -/
theorem free_hom_top :
    Module.Free ℤ (Hom d (fun n => supported ℤ ℤ (S n)) p) := by
  classical
  set P : ∀ n, Submodule ℤ (A n →₀ ℤ) := fun n => supported ℤ ℤ (S n)
  have hinj : Function.Injective (d (p + 1)) := by
    rw [← LinearMap.ker_eq_bot, eq_bot_iff]
    intro w hw
    obtain ⟨v, -, hv⟩ := hex (p + 1) w Submodule.mem_top (LinearMap.mem_ker.mp hw)
    rw [eq_zero_of_isEmpty' (hA (p + 3) le_rfl) v, map_zero] at hv
    rw [Submodule.mem_bot, ← hv]
  have hrange : cyc d P p ≤ LinearMap.range (d (p + 1)) := fun z hz => by
    obtain ⟨w, -, hw⟩ := hex p z Submodule.mem_top (LinearMap.mem_ker.mp hz.2)
    exact ⟨w, hw⟩
  let e := LinearEquiv.ofInjective (d (p + 1)) hinj
  let ψ : cyc d P p →ₗ[ℤ] (A (p + 2) →₀ ℤ) := e.symm.toLinearMap ∘ₗ Submodule.inclusion hrange
  have hψ : ∀ z : cyc d P p, d (p + 1) (ψ z) = z := fun z => by
    have := e.apply_symm_apply (Submodule.inclusion hrange z)
    exact congrArg Subtype.val this
  let Θ : cyc d P p →ₗ[ℤ] (↥(S (p + 2))ᶜ →₀ ℤ) := Finsupp.lsubtypeDomain (S (p + 2))ᶜ ∘ₗ ψ
  have hker : LinearMap.ker Θ = (bdy d P p).comap (cyc d P p).subtype := by
    ext z
    rw [LinearMap.mem_ker, Submodule.mem_comap]
    constructor
    · intro h
      refine ⟨ψ z, ?_, hψ z⟩
      show ψ z ∈ supported ℤ ℤ (S (p + 2))
      rw [mem_supported']
      intro x hx
      have := congrArg (fun f => f ⟨x, hx⟩) h
      simpa [Θ, Finsupp.lsubtypeDomain_apply] using this
    · rintro ⟨v, hv, hvz⟩
      have hψv : ψ z = v := hinj (by rw [hψ z, hvz]; rfl)
      ext ⟨x, hx⟩
      simp only [Θ, LinearMap.comp_apply, Finsupp.lsubtypeDomain_apply,
        Finsupp.subtypeDomain_apply, Finsupp.coe_zero, Pi.zero_apply]
      rw [hψv]
      exact (mem_supported' _ v).mp hv x hx
  have e2 : Hom d P p ≃ₗ[ℤ] LinearMap.range Θ :=
    (Submodule.quotEquivOfEq _ _ hker.symm).trans Θ.quotKerEquivRange
  have := Submodule.free_of_isPrincipalIdealRing (LinearMap.range Θ)
  exact Module.Free.of_equiv e2.symm

include hex in
/-- **[OS02, Lemma 1.6], first clause.** Every family of cells of an acyclic complex of
dimension `p + 1` is homologically `p`-dimensional. -/
theorem homDimLE_of_exact' (hA' : ∀ n, p + 4 ≤ n → IsEmpty (A n)) :
    HomDimLEFam d S p :=
  ⟨fun j hj => exactAt_supported_of_dim hex (p + 1) hA' S (j + 1) (by omega),
    free_hom_top hex (p + 1) hA' S⟩

end CDCompact.Nerve

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G] {C : PermComplex.{0} G ℤ}

/-- **[OS02, Lemma 1.6], first clause, for chain-level `G`-complexes.** If `C` is acyclic of
dimension `≤ p + 1`, then every family of cells (in particular every fixed subcomplex `C^K`) is
homologically `p`-dimensional. -/
theorem homDimLE_of_exact (hC : C.Exact) {p : ℕ} (hdim : C.DimLE (p + 1))
    (S : ∀ n, Set (C.S n)) : Nerve.HomDimLEFam C.d S p :=
  Nerve.homDimLE_of_exact' (d := C.d) hC p S hdim

end CDCompact.Smith.PermComplex
