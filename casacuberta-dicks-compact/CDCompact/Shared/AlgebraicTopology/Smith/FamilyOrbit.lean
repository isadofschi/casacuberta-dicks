/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Integral
import CDCompact.Shared.AlgebraicTopology.Smith.RelExact
import TauCeti.Data.Finsupp.MapDomain

/-!
# Cell families of a cellular `G`-complex and their orbit complexes

For `C : PermComplex G ℤ`, a *cell family* `Y` (a set of cells in each degree) stands for a
subcomplex: `FamClosed C.d Y`. For a subgroup `H` keeping `Y` invariant, `OExact C H Y` is
exactness of the `H`-orbit chains `ℤ[Y / H]`, viewed inside `ℤ[S / H]`: this is the
chain-level statement "`Y/H` is acyclic".

* `fixIn Y P`: the `P`-fixed cells of `Y`. `famIn Y Fam`: cells fixed by some member of `Fam`, i.e.
  the subcomplex `Y^Fam = ⋃_{P ∈ Fam} Y^P`.
* **`oExact_of_fExact`**: Smith's orbit theorem for a family. If `Y` is exact, so is `Y/H` for
  every subgroup `H` of the finite group `G`. The proof builds the sub-`PermComplex`
  (`subRes`) of `H` acting on `Y`, applies `orbitComplex_top_exact_int`, and transports the
  result along the injective map `Y/H → S/H`.
-/

open Finsupp Set

namespace CDCompact.Smith.PermComplex

universe u v

variable {G : Type v} [Group G] (C : PermComplex.{u} G ℤ)

/-- The `P`-fixed cells of `Y`. -/
def fixIn (Y : ∀ n, Set (C.S n)) (P : Subgroup G) (n : ℕ) : Set (C.S n) :=
  {s | s ∈ Y n ∧ ∀ h ∈ P, h • s = s}

/-- The cells of `Y` fixed by some member of `Fam`. -/
def famIn (Y : ∀ n, Set (C.S n)) (Fam : Set (Subgroup G)) (n : ℕ) : Set (C.S n) :=
  {s | s ∈ Y n ∧ ∃ P ∈ Fam, ∀ h ∈ P, h • s = s}

/-- `Y` is `H`-invariant. -/
def FInv (H : Subgroup G) (Y : ∀ n, Set (C.S n)) : Prop :=
  ∀ h ∈ H, ∀ n (s : C.S n), s ∈ Y n → h • s ∈ Y n

/-- `Y` is exact. -/
def FExact (Y : ∀ n, Set (C.S n)) : Prop :=
  ∀ m, ExactAt C.d (fun n => supported ℤ ℤ (Y n)) m

/-- The `H`-orbits of `Y`. -/
def oFam (H : Subgroup G) (Y : ∀ n, Set (C.S n)) (n : ℕ) : Set (OrbitQ H (C.S n)) :=
  omk H '' Y n

/-- `Y / H` is exact. -/
def OExact (H : Subgroup G) (Y : ∀ n, Set (C.S n)) : Prop :=
  ∀ m, ExactAt (C.orbitD H) (fun n => supported ℤ ℤ (C.oFam H Y n)) m

variable {C}

lemma famClosed_fixIn {Y : ∀ n, Set (C.S n)} (hcl : FamClosed C.d Y) (P : Subgroup G) :
    FamClosed C.d (C.fixIn Y P) := by
  intro n z hz
  have h1 : C.d n z ∈ supported ℤ ℤ (Y n) :=
    hcl n z (supported_mono (fun s (h : s ∈ C.fixIn Y P (n + 1)) => h.1) hz)
  have h2 : C.d n z ∈ supported ℤ ℤ (C.FixOf (P : Set G) n) :=
    C.d_mem_fixOf _ (supported_mono (fun s (h : s ∈ C.fixIn Y P (n + 1)) => h.2) hz)
  rw [mem_supported] at h1 h2 ⊢
  exact fun s hs => ⟨h1 hs, h2 hs⟩

lemma famClosed_famIn {Y : ∀ n, Set (C.S n)} (hcl : FamClosed C.d Y) (Fam : Set (Subgroup G)) :
    FamClosed C.d (C.famIn Y Fam) := by
  intro n z hz
  refine map_mem_of_supported _ _ (fun s hs => ?_) z hz
  obtain ⟨hsY, P, hP, hfix⟩ := hs
  exact supported_mono (fun t (ht : t ∈ C.fixIn Y P n) => (⟨ht.1, P, hP, ht.2⟩ : t ∈ C.famIn Y Fam n))
    (famClosed_fixIn hcl P n _ (single_mem_supported ℤ 1 ⟨hsY, hfix⟩))

lemma fInv_fixIn {H : Subgroup G} {Y : ∀ n, Set (C.S n)} (hinv : C.FInv H Y) {P : Subgroup G}
    (hP : ∀ h ∈ H, ∀ x ∈ P, h⁻¹ * x * h ∈ P) : C.FInv H (C.fixIn Y P) := by
  intro h hh n s hs
  refine ⟨hinv h hh n s hs.1, fun x hx => ?_⟩
  rw [show x • h • s = h • (h⁻¹ * x * h) • s by simp [mul_smul], hs.2 _ (hP h hh x hx)]

lemma fInv_famIn {H : Subgroup G} {Y : ∀ n, Set (C.S n)} (hinv : C.FInv H Y)
    {Fam : Set (Subgroup G)} (hFam : ∀ P ∈ Fam, ∀ h ∈ H, P.map (MulAut.conj h).toMonoidHom ∈ Fam) :
    C.FInv H (C.famIn Y Fam) := by
  intro h hh n s hs
  obtain ⟨hsY, P, hP, hfix⟩ := hs
  refine ⟨hinv h hh n s hsY, _, hFam P hP h hh, fun x hx => ?_⟩
  obtain ⟨y, hy, rfl⟩ := Subgroup.mem_map.mp hx
  simp [mul_smul, hfix y hy]

lemma mem_oFam {H : Subgroup G} {Y : ∀ n, Set (C.S n)} (hinv : C.FInv H Y) {n : ℕ}
    (s : C.S n) : omk H s ∈ C.oFam H Y n ↔ s ∈ Y n := by
  constructor
  · rintro ⟨t, ht, hts⟩
    obtain ⟨k, hk, hks⟩ := omk_eq_iff.mp hts
    have : s = k⁻¹ • t := by rw [← hks, inv_smul_smul]
    rw [this]; exact hinv _ (inv_mem hk) n t ht
  · intro hs; exact ⟨s, hs, rfl⟩

lemma famClosed_oFam {H : Subgroup G} {Y : ∀ n, Set (C.S n)} (hinv : C.FInv H Y)
    (hcl : FamClosed C.d Y) : FamClosed (C.orbitD H) (C.oFam H Y) := by
  intro n z hz
  refine map_mem_of_supported _ _ (fun q hq => ?_) z hz
  obtain ⟨s, hs, rfl⟩ := hq
  rw [← proj_single, orbitD_proj]
  have := hcl n _ (single_mem_supported ℤ 1 hs)
  refine map_mem_of_supported _ _ (fun t ht => ?_) _ this
  rw [proj_single]
  exact single_mem_supported ℤ _ ⟨t, ht, rfl⟩

/-! ### The sub-complex of a family, restricted to a subgroup -/

section Sub

variable (H : Subgroup G) (Y : ∀ n, Set (C.S n)) (hinv : C.FInv H Y) (hcl : FamClosed C.d Y)

/-- The differential on `ℤ[Y]`. -/
noncomputable def subD (n : ℕ) : (Y (n + 1) →₀ ℤ) →ₗ[ℤ] (Y n →₀ ℤ) :=
  lsubtypeDomain (Y n) ∘ₗ C.d n ∘ₗ lmapDomain ℤ ℤ Subtype.val

include hcl in
lemma val_subD (n : ℕ) (x : Y (n + 1) →₀ ℤ) :
    mapDomain Subtype.val (subD Y n x) = C.d n (mapDomain Subtype.val x) := by
  change mapDomain Subtype.val ((C.d n (mapDomain Subtype.val x)).subtypeDomain (· ∈ Y n)) = _
  exact mapDomain_subtypeDomain_subtype (hcl n _ (mapDomain_mem_supported' x))
where
  mapDomain_mem_supported' (x : Y (n + 1) →₀ ℤ) :
      mapDomain Subtype.val x ∈ supported ℤ ℤ (Y (n + 1)) := by
    classical
    rw [mem_supported]; intro a ha
    obtain ⟨b, -, rfl⟩ := Finset.mem_image.mp (mapDomain_support ha)
    exact b.2

lemma val_mem_supported' {n : ℕ} (x : Y n →₀ ℤ) :
    mapDomain Subtype.val x ∈ supported ℤ ℤ (Y n) := by
  classical
  rw [mem_supported]; intro a ha
  obtain ⟨b, -, rfl⟩ := Finset.mem_image.mp (mapDomain_support ha)
  exact b.2

/-- The action of `H` on `Y`. -/
@[reducible] def subAct (n : ℕ) : MulAction H (Y n) where
  smul h s := ⟨(h : G) • s.1, hinv h h.2 n s.1 s.2⟩
  one_smul s := Subtype.ext (one_smul G s.1)
  mul_smul g h s := Subtype.ext (mul_smul (g : G) (h : G) s.1)

lemma val_act (n : ℕ) (h : H) (x : Y n →₀ ℤ) :
    mapDomain Subtype.val (@act H _ (Y n) (subAct H Y hinv n) ℤ _ h x) =
      act ℤ (h : G) (mapDomain Subtype.val x) := by
  simp only [act, lmapDomain_apply, ← mapDomain_comp]
  rfl

include hcl in
/-- **`H` acting on the sub-complex `Y`.** -/
noncomputable abbrev subRes : PermComplex.{u} H ℤ where
  S n := Y n
  mulAction n := subAct H Y hinv n
  d := subD Y
  dd n x := mapDomain_injective Subtype.val_injective (by
    rw [val_subD Y hcl, val_subD Y hcl, C.dd, mapDomain_zero])
  equivariant n h x := mapDomain_injective Subtype.val_injective (by
    rw [val_subD Y hcl, val_act, val_act, val_subD Y hcl, C.equivariant])
  stab n h s hs := by
    have hs' : (h : G) • s.1 = s.1 := congrArg Subtype.val hs
    have h1 := C.stab n h s.1 hs'
    have h2 : mapDomain Subtype.val (subD Y n (single s 1)) ∈
        supported ℤ ℤ {t | (h : G) • t = t} := by
      rw [val_subD Y hcl, mapDomain_single]; exact h1
    rw [mem_supported] at h2 ⊢
    intro t ht
    have : mapDomain Subtype.val (subD Y n (single s 1)) t.1 ≠ 0 := by
      have := Finsupp.mapDomain_apply_of_injective Subtype.val_injective (subD Y n (single s 1)) t
      rw [this]; exact Finsupp.mem_support_iff.mp ht
    exact Subtype.ext (h2 (Finsupp.mem_support_iff.mpr this))

end Sub

/-- **Smith's orbit theorem for a family.** -/
theorem oExact_of_fExact [Finite G] {N : ℕ} (hb : C.Bounded N) (h0 : IsEmpty (C.S 0))
    (H : Subgroup G) {Y : ∀ n, Set (C.S n)} (hinv : C.FInv H Y) (hcl : FamClosed C.d Y)
    (hY : C.FExact Y) : C.OExact H Y := by
  classical
  set D := subRes H Y hinv hcl
  letI : ∀ n, MulAction H (D.S n) := D.mulAction
  have hval : ∀ n (x : D.S (n + 1) →₀ ℤ),
      C.d n (mapDomain (Subtype.val : Y (n + 1) → C.S (n + 1)) x) =
        mapDomain Subtype.val (D.d n x) := fun n x => (val_subD Y hcl n x).symm
  -- `D` is exact
  have hDex : D.Exact := by
    intro m z _ hz
    obtain ⟨w, hw, hwz⟩ := hY m (mapDomain Subtype.val z) (val_mem_supported' Y z)
      (by rw [hval, hz, mapDomain_zero])
    obtain ⟨w', rfl⟩ := exists_val Y hw
    refine ⟨w', Submodule.mem_top, mapDomain_injective Subtype.val_injective ?_⟩
    rw [← hval]; exact hwz
  have hDb : D.Bounded N := fun n hn => ⟨fun s => (hb n hn).false s.1⟩
  have hD0 : IsEmpty (D.S 0) := ⟨fun s => h0.false s.1⟩
  have hDo := PermComplex.orbitComplex_top_exact_int hD0 hDb hDex
  -- transport along `Y / H → S / H`
  let f : ∀ n, OrbitQ (⊤ : Subgroup H) (D.S n) → OrbitQ H (C.S n) := fun n =>
    Quotient.map (fun s => s.1) (fun a b hab => by
      obtain ⟨k, -, hk⟩ := omk_eq_iff.mp (Quotient.sound hab)
      exact Quotient.exact (omk_eq_iff.mpr ⟨k, k.2, congrArg Subtype.val hk⟩))
  have hfmk : ∀ n (s : D.S n), f n (omk ⊤ s) = omk H s.1 := fun _ _ => rfl
  have hfproj : ∀ n (x : D.S n →₀ ℤ),
      mapDomain (f n) (proj ℤ ⊤ (D.S n) x) = proj ℤ H (C.S n) (mapDomain Subtype.val x) := by
    intro n x
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, mapDomain_add, hx, hy, mapDomain_add, map_add]
    | single s c => rw [proj_single, mapDomain_single, hfmk, mapDomain_single, proj_single]
  refine fun m => exactAt_of_injective (d := (D.orbitComplex ⊤).d) f ?_ ?_ ?_ (hDo m)
  · intro n a b hab
    induction a using Quotient.inductionOn with | h a =>
    induction b using Quotient.inductionOn with | h b =>
    obtain ⟨k, hk, hks⟩ := omk_eq_iff.mp hab
    exact omk_eq_iff.mpr ⟨⟨k, hk⟩, trivial, Subtype.ext hks⟩
  · intro n x
    obtain ⟨y, rfl⟩ := proj_surjective (k := ℤ) (K := (⊤ : Subgroup H)) x
    change C.orbitD H n (mapDomain (f (n + 1)) (proj ℤ ⊤ _ y)) =
      mapDomain (f n) (D.orbitD ⊤ n (proj ℤ ⊤ _ y))
    rw [orbitD_proj, hfproj, hfproj, orbitD_proj, hval]
  · intro n
    ext q
    constructor
    · rintro ⟨s, hs, rfl⟩; exact ⟨omk ⊤ ⟨s, hs⟩, rfl⟩
    · rintro ⟨q', rfl⟩
      induction q' using Quotient.inductionOn with | h s =>
      exact ⟨s.1, s.2, rfl⟩
where
  exists_val (Y : ∀ n, Set (C.S n)) {n : ℕ} {w : C.S n →₀ ℤ} (hw : w ∈ supported ℤ ℤ (Y n)) :
      ∃ w' : Y n →₀ ℤ, mapDomain Subtype.val w' = w := by
    rw [show Y n = Subtype.val '' (univ : Set (Y n)) by simp, ← lmapDomain_supported] at hw
    obtain ⟨w', -, rfl⟩ := hw
    exact ⟨w', rfl⟩

end CDCompact.Smith.PermComplex
