/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.Smith.FamilyOrbit
import CDCompact.Shared.AlgebraicTopology.OrderComplex.QIso

/-!
# Sub-permutation complexes over `G`

For a permutation complex `C` over `G` and a family `Y` of cells that is `G`-invariant and closed
under the boundary (`FamClosed C.d Y`), the cells of `Y` with the restricted action and
differential form a permutation complex `subG C Y` over `G` (`subActG`: the action on `Y n`).
It inherits boundedness (`subG_bounded`), and a homology isomorphism out of the chains of `C`
supported on `Y` is one out of the chains of `subG C Y` (`qisoAt_subG`).
-/

open Finsupp Set CDCompact.Nerve

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G]

variable (C : PermComplex.{0} G ℤ) (Y : ∀ n, Set (C.S n))
  (hinv : ∀ (g : G) n (s : C.S n), s ∈ Y n → g • s ∈ Y n) (hcl : FamClosed C.d Y)

/-- `G` acting on an invariant family of cells. -/
@[reducible] def subActG (n : ℕ) : MulAction G (Y n) where
  smul g s := ⟨g • s.1, hinv g n s.1 s.2⟩
  one_smul s := Subtype.ext (one_smul G s.1)
  mul_smul g h s := Subtype.ext (mul_smul g h s.1)

lemma val_actG (n : ℕ) (g : G) (x : Y n →₀ ℤ) :
    mapDomain Subtype.val (@act G _ (Y n) (subActG C Y hinv n) ℤ _ g x) =
      act ℤ g (mapDomain Subtype.val x) := by
  simp only [act, lmapDomain_apply, ← mapDomain_comp]
  rfl

/-- **The sub-permutation complex** on a `G`-invariant closed family of cells. -/
noncomputable abbrev subG : PermComplex.{0} G ℤ where
  S n := Y n
  mulAction n := subActG C Y hinv n
  d := subD (C := C) Y
  dd n x := mapDomain_injective Subtype.val_injective (by
    rw [val_subD Y hcl, val_subD Y hcl, C.dd, mapDomain_zero])
  equivariant n g x := mapDomain_injective Subtype.val_injective (by
    rw [val_subD Y hcl, val_actG, val_actG, val_subD Y hcl, C.equivariant])
  stab n h s hs := by
    have hs' : h • s.1 = s.1 := congrArg Subtype.val hs
    have h1 := C.stab n h s.1 hs'
    have h2 : mapDomain Subtype.val (subD (C := C) Y n (single s 1)) ∈
        supported ℤ ℤ {t | h • t = t} := by
      rw [val_subD Y hcl, mapDomain_single]; exact h1
    rw [mem_supported] at h2 ⊢
    intro t ht
    have : mapDomain Subtype.val (subD (C := C) Y n (single s 1)) t.1 ≠ 0 := by
      have := Finsupp.mapDomain_apply_of_injective Subtype.val_injective
        (subD (C := C) Y n (single s 1)) t
      rw [this]; exact Finsupp.mem_support_iff.mp ht
    exact Subtype.ext (h2 (Finsupp.mem_support_iff.mpr this))

lemma subG_bounded {N : ℕ} (hb : C.Bounded N) : (subG C Y hinv hcl).Bounded N :=
  fun n hn => ⟨fun s => (hb n hn).false s.1⟩

include hcl in
/-- **Transfer of `QIsoAt`** from chains supported on `Y` to chains of the subtype. -/
theorem qisoAt_subG {T : ℕ → Type} {dT : ∀ n, (T (n + 1) →₀ ℤ) →ₗ[ℤ] (T n →₀ ℤ)}
    (φ : ∀ n, (C.S n →₀ ℤ) →ₗ[ℤ] (T n →₀ ℤ)) (m : ℕ)
    (h : QIsoAt C.d dT (fun n => supported ℤ ℤ (Y n)) (fun _ => ⊤) φ m) :
    QIsoAt (A := fun n => ↥(Y n)) (subD (C := C) Y) dT (fun _ => ⊤) (fun _ => ⊤)
      (fun n => φ n ∘ₗ lmapDomain ℤ ℤ Subtype.val) m := by
  constructor
  · intro z _ hz
    obtain ⟨x, hx, hdx, w, hw, hzw⟩ := h.1 z Submodule.mem_top hz
    refine ⟨x.subtypeDomain (· ∈ Y (m + 1)), Submodule.mem_top, ?_, w, hw, ?_⟩
    · refine mapDomain_injective Subtype.val_injective ?_
      rw [val_subD Y hcl, mapDomain_subtypeDomain_subtype hx, hdx, mapDomain_zero]
    · simp only [LinearMap.comp_apply, lmapDomain_apply, mapDomain_subtypeDomain_subtype hx]
      exact hzw
  · intro x _ hdx w hw hfw
    obtain ⟨v, hv, hdv⟩ := h.2 (mapDomain Subtype.val x) (val_mem_supported' Y x)
      (by rw [← val_subD Y hcl, hdx, mapDomain_zero]) w hw hfw
    refine ⟨v.subtypeDomain (· ∈ Y (m + 2)), Submodule.mem_top,
      mapDomain_injective Subtype.val_injective ?_⟩
    rw [val_subD Y hcl, mapDomain_subtypeDomain_subtype hv, hdv]

end CDCompact.Smith.PermComplex
