/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.Smith.PermComplexBasic
import CDCompact.Shared.LinearAlgebra.Finsupp.Supported

/-!
# Attaching cells to chain-level `G`-complexes

[OS02, Lemma B.1, Prop. 0.2(b)] at chain level. A `Layer` of a `PermComplex` `C` is a family of
new `G`-sets of cells `N n` whose boundaries `b n x` are cycles of `C` (so new cells are only
attached to old ones). The extension `L.ext` has cells `C.S n ⊕ N n`.

* `Layer.ext`: the extended complex; `ext_d_inl` and `ext_d_inr` compute its differential.
* `attachLayer H z`: attach orbits of type `G/H` in every degree, the `i`-th orbit in degree
  `n + 1` along the `H`-fixed cycle `z n i`. This is the operation of [OS02, Prop. 0.2].
-/

open Finsupp MulAction

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G] (C : PermComplex.{0} G ℤ)

/-- New cells attached along cycles of `C`. -/
structure Layer where
  N : ℕ → Type
  [mulAction : ∀ n, MulAction G (N n)]
  /-- The boundary of a new cell, a chain of the old complex. -/
  b : ∀ n, N (n + 1) → (C.S n →₀ ℤ)
  cyc : ∀ m x, C.d m (b (m + 1) x) = 0
  equiv : ∀ n (g : G) x, b n (g • x) = act ℤ g (b n x)
  stab : ∀ n (g : G) x, g • x = x → b n x ∈ supported ℤ ℤ {t | g • t = t}

attribute [instance] Layer.mulAction

namespace Layer

variable {C} (L : Layer C)

/-- The differential of the extended complex. -/
noncomputable def extD (n : ℕ) : (C.S (n + 1) ⊕ L.N (n + 1) →₀ ℤ) →ₗ[ℤ] (C.S n ⊕ L.N n →₀ ℤ) :=
  Finsupp.linearCombination ℤ (Sum.elim
    (fun s => mapDomain Sum.inl (C.d n (single s 1)))
    (fun y => mapDomain Sum.inl (L.b n y)))

@[simp] lemma extD_single_inl (n : ℕ) (s : C.S (n + 1)) :
    L.extD n (single (Sum.inl s) 1) = mapDomain Sum.inl (C.d n (single s 1)) := by
  simp [extD]

@[simp] lemma extD_single_inr (n : ℕ) (y : L.N (n + 1)) :
    L.extD n (single (Sum.inr y) 1) = mapDomain Sum.inl (L.b n y) := by
  simp [extD]

/-- On old chains the new differential is the old one. -/
lemma extD_mapDomain_inl (n : ℕ) (x : C.S (n + 1) →₀ ℤ) :
    L.extD n (mapDomain Sum.inl x) = mapDomain Sum.inl (C.d n x) := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [mapDomain_add, map_add, hx, hy]
  | single s c =>
    rw [mapDomain_single, show (single s c : C.S (n + 1) →₀ ℤ) = c • single s 1 by simp,
      show (single (Sum.inl s) c : C.S (n + 1) ⊕ L.N (n + 1) →₀ ℤ) = c • single (Sum.inl s) 1
        by simp, map_zsmul, map_zsmul, extD_single_inl, mapDomain_smul]

lemma act_mapDomain_inl {α β : Type} [MulAction G α] [MulAction G β] (g : G) (x : α →₀ ℤ) :
    act ℤ g (mapDomain (Sum.inl : α → α ⊕ β) x) = mapDomain Sum.inl (act ℤ g x) := by
  simp only [act, lmapDomain_apply, ← mapDomain_comp]
  rfl

/-- **The extended complex.** -/
noncomputable def ext : PermComplex.{0} G ℤ where
  S n := C.S n ⊕ L.N n
  d := L.extD
  dd n x := by
    have : (L.extD n) ∘ₗ (L.extD (n + 1)) = 0 := by
      refine Finsupp.lhom_ext' fun a => LinearMap.ext_ring ?_
      rcases a with s | y
      · simp only [LinearMap.comp_apply, lsingle_apply, extD_single_inl, extD_mapDomain_inl,
          C.dd, mapDomain_zero, LinearMap.zero_apply]
      · simp only [LinearMap.comp_apply, lsingle_apply, extD_single_inr, extD_mapDomain_inl,
          L.cyc, mapDomain_zero, LinearMap.zero_apply]
    exact LinearMap.congr_fun this x
  equivariant n h x := by
    have : (L.extD n) ∘ₗ (act ℤ h) = (act ℤ h) ∘ₗ (L.extD n) := by
      refine Finsupp.lhom_ext' fun a => LinearMap.ext_ring ?_
      rcases a with s | y
      · simp only [LinearMap.comp_apply, lsingle_apply, act_single, Sum.smul_inl,
          extD_single_inl, act_mapDomain_inl, ← C.equivariant]
      · simp only [LinearMap.comp_apply, lsingle_apply, act_single, Sum.smul_inr,
          extD_single_inr, act_mapDomain_inl, L.equiv]
    exact LinearMap.congr_fun this x
  stab n h a ha := by
    rcases a with s | y
    · have hs : h • s = s := by simpa [Sum.smul_inl] using ha
      rw [extD_single_inl]
      refine mapDomain_mem_supported Sum.inl (fun t ht => ?_) (C.stab n h s hs)
      change h • (Sum.inl t : C.S n ⊕ L.N n) = Sum.inl t
      rw [Sum.smul_inl, show h • t = t from ht]
    · have hy : h • y = y := by simpa [Sum.smul_inr] using ha
      rw [extD_single_inr]
      refine mapDomain_mem_supported Sum.inl (fun t ht => ?_) (L.stab n h y hy)
      change h • (Sum.inl t : C.S n ⊕ L.N n) = Sum.inl t
      rw [Sum.smul_inl, show h • t = t from ht]

lemma ext_S (n : ℕ) : L.ext.S n = (C.S n ⊕ L.N n) := rfl

lemma ext_d (n : ℕ) : L.ext.d n = L.extD n := rfl

end Layer

/-! ### Orbits of type `G/H` -/

section Orbits

variable (H : Subgroup G) (ι : ℕ → Type)

/-- The cells `G/H × ι n`, with `G` acting on the first factor. -/
def OrbCell (n : ℕ) : Type := (G ⧸ H) × ι n

instance (n : ℕ) : MulAction G (OrbCell H ι n) where
  smul g x := (g • x.1, x.2)
  one_smul x := Prod.ext (one_smul G x.1) rfl
  mul_smul g g' x := Prod.ext (mul_smul g g' x.1) rfl

lemma orbCell_smul {n : ℕ} (g : G) (x : OrbCell H ι n) : g • x = (g • x.1, x.2) := rfl

variable {H ι}

lemma act_eq_self_of_supported {n : ℕ} {x : C.S n →₀ ℤ} (hx : x ∈ supported ℤ ℤ (C.FixOf (H : Set G) n))
    {h : G} (hh : h ∈ H) : act ℤ h x = x := by
  rw [act, lmapDomain_apply]
  conv_rhs => rw [← mapDomain_id (v := x)]
  refine mapDomain_congr rfl fun s hs => ?_
  exact ((mem_supported ℤ x).mp hx hs) h hh

lemma act_mem_supported_fix {n : ℕ} {x : C.S n →₀ ℤ}
    (hx : x ∈ supported ℤ ℤ (C.FixOf (H : Set G) n))
    (g : G) (h : G) (hh : h ∈ (H.map (MulAut.conj g).toMonoidHom)) :
    act ℤ g x ∈ supported ℤ ℤ {t | h • t = t} := by
  obtain ⟨h₀, hh₀, rfl⟩ := Subgroup.mem_map.mp hh
  rw [act, lmapDomain_apply]
  refine mapDomain_mem_supported (g • · : C.S n → C.S n) (fun t ht => ?_) hx
  change (g * h₀ * g⁻¹) • g • t = g • t
  rw [mul_smul, mul_smul, inv_smul_smul, show h₀ • t = t from ht h₀ hh₀]

/-- **Attaching orbits of type `G/H`**: the `i`-th orbit in degree `n + 1` is attached along the
cycle `z n i`, which is supported on `H`-fixed cells. -/
noncomputable def attachLayer (z : ∀ n, ι (n + 1) → (C.S n →₀ ℤ))
    (hz : ∀ n i, z n i ∈ supported ℤ ℤ (C.FixOf (H : Set G) n))
    (hcyc : ∀ m i, C.d m (z (m + 1) i) = 0) : Layer C where
  N := OrbCell H ι
  b n x := act ℤ x.1.out (z n x.2)
  cyc m x := by rw [C.equivariant, hcyc, map_zero]
  equiv n g x := by
    have hq : (g • x).1 = ((g * x.1.out : G) : G ⧸ H) := by
      change g • x.1 = _
      conv_lhs => rw [← QuotientGroup.out_eq' x.1]
      rfl
    obtain ⟨h, hh⟩ := QuotientGroup.mk_out_eq_mul (s := H) (g * x.1.out)
    change act ℤ (g • x).1.out (z n x.2) = act ℤ g (act ℤ x.1.out (z n x.2))
    rw [hq, hh, act_mul, act_eq_self_of_supported C (hz n x.2) h.2, act_mul]
  stab n g x hx := by
    have h1 : g • x.1 = x.1 := congrArg Prod.fst hx
    refine act_mem_supported_fix C (hz n x.2) x.1.out g ?_
    have h2 : ((g * x.1.out : G) : G ⧸ H) = ((x.1.out : G) : G ⧸ H) := by
      have : ((g * x.1.out : G) : G ⧸ H) = g • x.1 := by
        conv_rhs => rw [← QuotientGroup.out_eq' x.1]
        rfl
      rw [this, h1, QuotientGroup.out_eq']
    have h3 := H.inv_mem (QuotientGroup.eq.mp h2)
    rw [Subgroup.mem_map]
    refine ⟨x.1.out⁻¹ * g * x.1.out, by simpa [mul_assoc] using h3, ?_⟩
    simp [MulAut.conj_apply, mul_assoc]

end Orbits

end CDCompact.Smith.PermComplex
