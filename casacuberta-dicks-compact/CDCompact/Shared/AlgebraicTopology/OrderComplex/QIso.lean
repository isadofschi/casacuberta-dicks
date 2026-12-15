/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Abstract

/-!
# Homology equivalences of based complexes, elementwise

`QIsoAt dA dB PA PB f m` says that the chain map `f` from the family `PA` to the family `PB`
induces an isomorphism on homology in degree `m + 1`, in the elementwise style of `ExactAt`:
* (surjectivity) every cycle of `PB` is homologous to the image of a cycle of `PA`;
* (injectivity) a cycle of `PA` whose image bounds in `PB` already bounds in `PA`.

* `qisoAt_of_homotopy`: a chain homotopy equivalence is a homology equivalence.
* `exactAt_iff_of_qisoAt`: a homology equivalence transfers exactness.
* `qisoAt_trans_id`: inclusions of families compose.
-/

open Finsupp

namespace CDCompact.Nerve

open CDCompact.Smith

variable {A B : ℕ → Type*} {dA : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)}
  {dB : ∀ n, (B (n + 1) →₀ ℤ) →ₗ[ℤ] (B n →₀ ℤ)}
  {PA : ∀ n, Submodule ℤ (A n →₀ ℤ)} {PB : ∀ n, Submodule ℤ (B n →₀ ℤ)}

variable (dA dB PA PB) in
/-- `f : PA → PB` is a homology isomorphism in degree `m + 1`. -/
def QIsoAt (f : ∀ n, (A n →₀ ℤ) →ₗ[ℤ] (B n →₀ ℤ)) (m : ℕ) : Prop :=
  (∀ z ∈ PB (m + 1), dB m z = 0 →
    ∃ x ∈ PA (m + 1), dA m x = 0 ∧ ∃ w ∈ PB (m + 2), z - f (m + 1) x = dB (m + 1) w) ∧
  (∀ x ∈ PA (m + 1), dA m x = 0 → ∀ w ∈ PB (m + 2), f (m + 1) x = dB (m + 1) w →
    ∃ v ∈ PA (m + 2), dA (m + 1) v = x)

/-- **A chain homotopy equivalence is a homology equivalence.** -/
theorem qisoAt_of_homotopy (m : ℕ) (f : ∀ n, (A n →₀ ℤ) →ₗ[ℤ] (B n →₀ ℤ))
    (g : ∀ n, (B n →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
    (hA : ∀ n, (A n →₀ ℤ) →ₗ[ℤ] (A (n + 1) →₀ ℤ)) (hB : ∀ n, (B n →₀ ℤ) →ₗ[ℤ] (B (n + 1) →₀ ℤ))
    (hg1 : ∀ z ∈ PB (m + 1), g (m + 1) z ∈ PA (m + 1))
    (hg2 : ∀ w ∈ PB (m + 2), g (m + 2) w ∈ PA (m + 2))
    (hgc1 : ∀ z ∈ PB (m + 1), dA m (g (m + 1) z) = g m (dB m z))
    (hgc2 : ∀ w ∈ PB (m + 2), dA (m + 1) (g (m + 2) w) = g (m + 1) (dB (m + 1) w))
    (hhA : ∀ x ∈ PA (m + 1), hA (m + 1) x ∈ PA (m + 2))
    (hhB : ∀ z ∈ PB (m + 1), hB (m + 1) z ∈ PB (m + 2))
    (hidA : ∀ x ∈ PA (m + 1), dA (m + 1) (hA (m + 1) x) + hA m (dA m x) = x - g (m + 1) (f (m + 1) x))
    (hidB : ∀ z ∈ PB (m + 1), dB (m + 1) (hB (m + 1) z) + hB m (dB m z) = z - f (m + 1) (g (m + 1) z)) :
    QIsoAt dA dB PA PB f m := by
  refine ⟨fun z hz hdz => ⟨g (m + 1) z, hg1 z hz, by rw [hgc1 z hz, hdz, map_zero],
    hB (m + 1) z, hhB z hz, ?_⟩, fun x hx hdx w hw hfx => ⟨g (m + 2) w + hA (m + 1) x,
      add_mem (hg2 w hw) (hhA x hx), ?_⟩⟩
  · have := hidB z hz
    rw [hdz, map_zero, add_zero] at this
    exact this.symm
  · have := hidA x hx
    rw [hdx, map_zero, add_zero, hfx] at this
    rw [map_add, hgc2 w hw, this]; abel

/-- **Homology equivalences transfer exactness.** -/
theorem exactAt_iff_of_qisoAt {m : ℕ} {f : ∀ n, (A n →₀ ℤ) →ₗ[ℤ] (B n →₀ ℤ)}
    (h : QIsoAt dA dB PA PB f m)
    (hf1 : ∀ x ∈ PA (m + 1), f (m + 1) x ∈ PB (m + 1))
    (hf2 : ∀ v ∈ PA (m + 2), f (m + 2) v ∈ PB (m + 2))
    (hfc1 : ∀ x ∈ PA (m + 1), dB m (f (m + 1) x) = f m (dA m x))
    (hfc2 : ∀ v ∈ PA (m + 2), dB (m + 1) (f (m + 2) v) = f (m + 1) (dA (m + 1) v)) :
    ExactAt dA PA m ↔ ExactAt dB PB m := by
  constructor
  · intro hA z hz hdz
    obtain ⟨x, hx, hdx, w, hw, hzw⟩ := h.1 z hz hdz
    obtain ⟨v, hv, hdv⟩ := hA x hx hdx
    refine ⟨w + f (m + 2) v, add_mem hw (hf2 v hv), ?_⟩
    rw [map_add, hfc2 v hv, hdv, ← hzw]; abel
  · intro hB x hx hdx
    obtain ⟨w, hw, hdw⟩ := hB (f (m + 1) x) (hf1 x hx) (by rw [hfc1 x hx, hdx, map_zero])
    exact h.2 x hx hdx w hw hdw.symm

/-- **Inclusions of families compose.** -/
theorem qisoAt_trans_id {d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)}
    {P P' P'' : ∀ n, Submodule ℤ (A n →₀ ℤ)} {m : ℕ}
    (h1 : P (m + 1) ≤ P' (m + 1)) (h2 : P' (m + 2) ≤ P'' (m + 2))
    (h : QIsoAt d d P P' (fun _ => LinearMap.id) m)
    (h' : QIsoAt d d P' P'' (fun _ => LinearMap.id) m) :
    QIsoAt d d P P'' (fun _ => LinearMap.id) m := by
  refine ⟨fun z hz hdz => ?_, fun x hx hdx w hw hxw => ?_⟩
  · obtain ⟨x', hx', hdx', w'', hw'', hzw''⟩ := h'.1 z hz hdz
    obtain ⟨x, hx, hdx, w', hw', hxw'⟩ := h.1 x' hx' hdx'
    refine ⟨x, hx, hdx, w'' + w', add_mem hw'' (h2 hw'), ?_⟩
    simp only [LinearMap.id_apply] at hzw'' hxw' ⊢
    rw [map_add, ← hzw'', ← hxw']; abel
  · obtain ⟨v', hv', hdv'⟩ := h'.2 x (h1 hx) hdx w hw hxw
    exact h.2 x hx hdx v' hv' hdv'.symm

end CDCompact.Nerve
