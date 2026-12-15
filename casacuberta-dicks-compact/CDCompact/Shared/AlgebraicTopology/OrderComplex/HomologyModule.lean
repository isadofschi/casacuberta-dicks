/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.OrderComplex.QIso
import TauCeti.LinearAlgebra.FreeModule.PID

/-!
# Homology modules of based chain complexes

For a based complex `(A, d)` (shifted indexing: `A (k + 2)` are the `k`-cells, `A 1` the
augmentation) and a family of submodules `P`, `Hom d P m` is the homology at `A (m + 1)`:
cycles in `P (m + 1)` modulo boundaries of `P (m + 2)`. So `Hom d P (k + 1)` is the reduced
`H_k`, and `ExactAt d P m` says `Hom d P m = 0` (`exactAt_iff_subsingleton`).

`homEquivOfQIsoAt`: a chain map that is a homology isomorphism (`QIsoAt`) and respects the
submodules induces a linear equivalence of homology modules.
-/

open Finsupp CDCompact.Smith

namespace CDCompact.Nerve

variable {A : ℕ → Type} (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
  (P : ∀ n, Submodule ℤ (A n →₀ ℤ))

/-- Cycles at `A (m + 1)`. -/
noncomputable def cyc (m : ℕ) : Submodule ℤ (A (m + 1) →₀ ℤ) := P (m + 1) ⊓ LinearMap.ker (d m)

/-- Boundaries at `A (m + 1)`. -/
noncomputable def bdy (m : ℕ) : Submodule ℤ (A (m + 1) →₀ ℤ) := (P (m + 2)).map (d (m + 1))

/-- **The homology module** at `A (m + 1)`. -/
abbrev Hom (m : ℕ) := ↥(cyc d P m) ⧸ (bdy d P m).comap (cyc d P m).subtype

variable {d P}

lemma exactAt_iff_subsingleton (m : ℕ) : ExactAt d (fun n => P n) m ↔ Subsingleton (Hom d P m) := by
  rw [Submodule.Quotient.subsingleton_iff, eq_top_iff]
  constructor
  · rintro h ⟨z, hz, hdz⟩ -
    obtain ⟨w, hw, hwz⟩ := h z hz hdz
    exact ⟨w, hw, hwz⟩
  · intro h z hz hdz
    obtain ⟨w, hw, hwz⟩ := h (show (⟨z, hz, hdz⟩ : cyc d P m) ∈ ⊤ from trivial)
    exact ⟨w, hw, hwz⟩

variable {B : ℕ → Type} {dB : ∀ n, (B (n + 1) →₀ ℤ) →ₗ[ℤ] (B n →₀ ℤ)}
  {PB : ∀ n, Submodule ℤ (B n →₀ ℤ)}

/-- **A homology isomorphism induces an isomorphism of homology modules.** -/
noncomputable def homEquivOfQIsoAt {m : ℕ} (f : ∀ n, (A n →₀ ℤ) →ₗ[ℤ] (B n →₀ ℤ))
    (h : QIsoAt d dB (fun n => P n) (fun n => PB n) f m)
    (hf1 : ∀ x ∈ P (m + 1), f (m + 1) x ∈ PB (m + 1))
    (hf2 : ∀ v ∈ P (m + 2), f (m + 2) v ∈ PB (m + 2))
    (hfc1 : ∀ x ∈ P (m + 1), dB m (f (m + 1) x) = f m (d m x))
    (hfc2 : ∀ v ∈ P (m + 2), dB (m + 1) (f (m + 2) v) = f (m + 1) (d (m + 1) v)) :
    Hom d P m ≃ₗ[ℤ] Hom dB PB m := by
  let fz : cyc d P m →ₗ[ℤ] cyc dB PB m :=
    { toFun := fun x => ⟨f (m + 1) x, hf1 x x.2.1, by
        show dB m (f (m + 1) x) = 0
        rw [hfc1 x x.2.1, show d m x = 0 from x.2.2, map_zero]⟩
      map_add' := fun x y => Subtype.ext (map_add _ _ _)
      map_smul' := fun c x => Subtype.ext (map_smul _ _ _) }
  have hle : (bdy d P m).comap (cyc d P m).subtype ≤
      ((bdy dB PB m).comap (cyc dB PB m).subtype).comap fz := by
    rintro x ⟨v, hv, hvx⟩
    exact ⟨f (m + 2) v, hf2 v hv, by rw [hfc2 v hv, hvx]; rfl⟩
  let φ := Submodule.mapQ _ _ fz hle
  refine LinearEquiv.ofBijective φ ⟨?_, ?_⟩
  · rw [← LinearMap.ker_eq_bot, eq_bot_iff]
    intro q hq
    obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ q
    rw [LinearMap.mem_ker, Submodule.mapQ_apply, Submodule.Quotient.mk_eq_zero] at hq
    obtain ⟨w, hw, hwx⟩ := hq
    obtain ⟨v, hv, hvx⟩ := h.2 x x.2.1 x.2.2 w hw hwx.symm
    rw [Submodule.mem_bot, Submodule.Quotient.mk_eq_zero]
    exact ⟨v, hv, hvx⟩
  · intro q
    obtain ⟨z, rfl⟩ := Submodule.Quotient.mk_surjective _ q
    obtain ⟨x, hx, hdx, w, hw, hzw⟩ := h.1 z z.2.1 z.2.2
    refine ⟨Submodule.Quotient.mk ⟨x, hx, hdx⟩, ?_⟩
    rw [Submodule.mapQ_apply, eq_comm, Submodule.Quotient.eq]
    exact ⟨w, hw, by show _ = (z : B (m + 1) →₀ ℤ) - f (m + 1) x; exact hzw.symm⟩

/-! ### Subcomplexes of a `2`-dimensional acyclic complex -/

section TwoDim

variable {A : ℕ → Type} {d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)}
  (hex : ∀ m, ExactAt (C := fun n => A n →₀ ℤ) d (fun _ => ⊤) m)
  (hA : ∀ n, 5 ≤ n → IsEmpty (A n)) (S : ∀ n, Set (A n))

lemma eq_zero_of_isEmpty' {n : ℕ} (h : IsEmpty (A n)) (x : A n →₀ ℤ) : x = 0 :=
  Finsupp.ext fun a => h.elim a

include hex hA in
/-- **`H_k = 0` for `k ≥ 2`** on any family of cells of a `2`-dimensional acyclic complex. -/
theorem exactAt_supported_of_ge (m : ℕ) (hm : 3 ≤ m) :
    ExactAt d (fun n => supported ℤ ℤ (S n)) m := by
  intro z _ hdz
  obtain ⟨w, -, hw⟩ := hex m z Submodule.mem_top hdz
  rw [eq_zero_of_isEmpty' (hA (m + 2) (by omega)) w] at hw
  exact ⟨0, zero_mem _, hw⟩

include hex hA in
/-- **`H_1` is free** for any family of cells of a `2`-dimensional acyclic complex
(used for the free half of [OS02, Lemma 1.6] when `m = 2`): a `1`-cycle `z` bounds a unique
`2`-chain `w`, and `z ↦ w|_{cells ∉ S}` embeds `H_1` into a free module. Submodules of free
`ℤ`-modules are free in any rank (TauCeti `Submodule.free_of_isPrincipalIdealRing`). -/
theorem free_hom_two :
    Module.Free ℤ (Hom d (fun n => supported ℤ ℤ (S n)) 2) := by
  classical
  set P : ∀ n, Submodule ℤ (A n →₀ ℤ) := fun n => supported ℤ ℤ (S n)
  have hinj : Function.Injective (d 3) := by
    rw [← LinearMap.ker_eq_bot, eq_bot_iff]
    intro w hw
    obtain ⟨v, -, hv⟩ := hex 3 w Submodule.mem_top (LinearMap.mem_ker.mp hw)
    rw [eq_zero_of_isEmpty' (hA 5 le_rfl) v, map_zero] at hv
    rw [Submodule.mem_bot, ← hv]
  have hrange : cyc d P 2 ≤ LinearMap.range (d 3) := fun z hz => by
    obtain ⟨w, -, hw⟩ := hex 2 z Submodule.mem_top (LinearMap.mem_ker.mp hz.2)
    exact ⟨w, hw⟩
  let e := LinearEquiv.ofInjective (d 3) hinj
  let ψ : cyc d P 2 →ₗ[ℤ] (A 4 →₀ ℤ) := e.symm.toLinearMap ∘ₗ Submodule.inclusion hrange
  have hψ : ∀ z : cyc d P 2, d 3 (ψ z) = z := fun z => by
    have := e.apply_symm_apply (Submodule.inclusion hrange z)
    exact congrArg Subtype.val this
  let Θ : cyc d P 2 →ₗ[ℤ] (↥(S 4)ᶜ →₀ ℤ) := Finsupp.lsubtypeDomain (S 4)ᶜ ∘ₗ ψ
  have hker : LinearMap.ker Θ = (bdy d P 2).comap (cyc d P 2).subtype := by
    ext z
    rw [LinearMap.mem_ker, Submodule.mem_comap]
    constructor
    · intro h
      refine ⟨ψ z, ?_, hψ z⟩
      show ψ z ∈ supported ℤ ℤ (S 4)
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
  have e2 : Hom d P 2 ≃ₗ[ℤ] LinearMap.range Θ :=
    (Submodule.quotEquivOfEq _ _ hker.symm).trans Θ.quotKerEquivRange
  have := Submodule.free_of_isPrincipalIdealRing (LinearMap.range Θ)
  exact Module.Free.of_equiv e2.symm

end TwoDim

end CDCompact.Nerve
