/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.Kunneth.KunnethG
import CDCompact.OS.Chain.Sylow
import CDCompact.OS.S4.Core
import CDCompact.Cited.Rim.Main
import CDCompact.OS.Chain.SylowStep
import CDCompact.OS.Chain.SylowRim
import CDCompact.OS.AppC.PropC2SF
import CDCompact.OS.AppC.PropC3
import CDCompact.OS.S1.Prop19
import CDCompact.OS.S1.Families
import CDCompact.Shared.AlgebraicTopology.CombComplex.Basic

/-!
# [OS02, Prop. 1.7], stably free half: assembly

`osProp17Chain`: [OS02, Prop. 1.7] (chain level), from [OS02, Prop. C.3] (`osPropC3`) and the
Künneth computation `Tensor.kunnethPerm`. With `D = C ⊗ C̃[1]` (OS's
`C(X × ΣX, X × x₀)`) and `R = D / D_s` (relative to the singular part):
* `D_s` is exact (`tensorC_singFam_exact`), so `H(R) ≅ H(D)` (`relHomEquiv`);
* `R` is a finite complex of free `ℤ[G]`-modules ([OS02, Lemma C.1]);
* by `Tensor.kunnethPerm`, `H(D)` is `M` in degree `k + 1`, `M ⊗ M` in degree `2k + 1`, and `0`
  elsewhere, where `M = H̃_k(C)`;
* `M ⊗ M` is stably free by [OS02, Prop. C.3] (`M` is projective by the first half of
  Prop. 1.7), so `M` is stably free by [OS02, Prop. C.2].

`Tensor.kunnethPerm` is the Künneth computation for `D`, in the form needed here, proved
from the generic Künneth computation in `Shared/Algebra/ChainComplex/Kunneth/`. `tensorC_singFam_exact` (the singular part
`D_s`, a step of the [OS02] proof) also lives here.

The generic lemmas `finite_Pg`, `tensorC_isFin`, `tensorC_bounded`, `shiftC_isFin`,
`shiftC_bounded` are in `Shared/Algebra/ChainComplex/Kunneth/TensorFinite`.
-/

open Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Smith.PermComplex.Tensor
  CDCompact.ChainComplex CategoryTheory

namespace CDCompact.OSChain

namespace Tensor

/-! ### The singular part of `C ⊗ C̃[1]` -/

section Singular

variable {G : Type} [Group G] [Finite G]

lemma singFam_eq_biUnion [DecidableEq (Subgroup G)] [Fintype (Subgroup G)]
    (D : PermComplex.{0} G ℤ) (n : ℕ) :
    D.singFam n = ⋃ H ∈ Finset.univ.filter (fun H : Subgroup G => H ≠ ⊥),
      D.FixOf (H : Set G) n := by
  ext s
  rw [mem_singFam_iff]
  simp [mem_fixOf_iff_le]

/-- **The singular part of `D = C ⊗ C̃[1]` is exact** when every nontrivial subgroup has an exact
or empty fixed part in `C`. It is the union of the exact fixed parts `D^H = C^H ⊗ C̃^H[1]`
(`H ≠ 1`), closed under joins. This replaces [OS02]'s comparison `X_s ≃ Y_s` through the nerve. -/
theorem tensorC_singFam_exact (C : PermComplex.{0} G ℤ) (hA : C.IsAug)
    (hfix : ∀ H : Subgroup G, H ≠ ⊥ →
      C.FixExact (H : Set G) ∨ ∀ n, C.FixOf (H : Set G) (n + 2) = ∅) (m : ℕ) :
    ExactAt (tensorC C (shiftC C)).d
      (fun n => supported ℤ ℤ ((tensorC C (shiftC C)).singFam n)) m := by
  classical
  have : Finite (Subgroup G) := Subgroup.instFinite
  have : Fintype (Subgroup G) := Fintype.ofFinite _
  set D := tensorC C (shiftC C)
  have h0 : IsEmpty (D.S 0) := ⟨fun s => s.2⟩
  have hex : ∀ H ∈ {H : Subgroup G | H ≠ ⊥}, ∀ m,
      ExactAt D.d (fun n => supported ℤ ℤ (D.FixOf (H : Set G) n)) m := fun H hH m' => by
    rcases hfix H hH with hC | hE
    · exact tensorC_fixExact H (shiftC_fixOf_zero C _) (shiftC_fixOf_one C hA.empty0 _)
        (shiftC_fixExact C hA.empty0 _ hC) m'
    · exact tensorC_fixExact_of_empty H hE m'
  have := exactAt_biUnion (S := D.S) (d := D.d) D.dd h0 (L := Subgroup G)
    (fun H n => D.FixOf (H : Set G) n) (fun H K n => fixOf_inter_sup D H K n)
    (fun H n c hc => D.d_mem_fixOf _ (single_mem_supported ℤ 1 hc)) {H | H ≠ ⊥}
    (fun H hH K hle hK => hH (le_bot_iff.mp (hK ▸ hle))) hex
    (Finset.univ.filter (fun H : Subgroup G => H ≠ ⊥)) (fun H hH => by simpa using hH) m
  simpa only [singFam_eq_biUnion] using this

end Singular

end Tensor

open Tensor

variable {G : Type} [Group G]

/-! ### The Künneth computation for `D` -/

namespace Tensor

/-- **Künneth for `D = C ⊗ C̃[1]`**. For a finite, bounded,
augmented chain-level `G`-complex `C` whose reduced homology is `M = H̃_k(C)` (`k ≥ 1`, `ℤ`-free):
* `H(D)` vanishes outside dimensions `k + 1` and `2k + 1` (indices `k + 3`, `2k + 3`);
* `H_{k+1}(D) ≅ M` and `H_{2k+1}(D) ≅ M ⊗ M` (diagonal action), as `ℤ[G]`-modules. -/
theorem kunnethPerm :
    ∀ (G : Type) [Group G] [Finite G] (C : PermComplex.{0} G ℤ), C.IsAug → C.IsFin →
      ∀ N : ℕ, C.Bounded N → ∀ k : ℕ, 1 ≤ k →
      (∀ j, j ≠ k + 1 → ExactAt (C := fun n => C.S n →₀ ℤ) C.d (fun _ => ⊤) j) →
      Module.Free ℤ (HomC C.dG (k + 2)) →
      (∀ i, i ≠ k + 3 → i ≠ 2 * k + 3 → Subsingleton (HomC (tensorC C (shiftC C)).dG i)) ∧
      Nonempty (HomC (tensorC C (shiftC C)).dG (k + 3) ≃ₗ[MonoidAlgebra ℤ G] HomC C.dG (k + 2)) ∧
      Nonempty (HomC (tensorC C (shiftC C)).dG (2 * k + 3) ≃ₗ[MonoidAlgebra ℤ G]
        ((Representation.ofModule' (k := ℤ) (G := G) (HomC C.dG (k + 2))).tprod
          (Representation.ofModule' (k := ℤ) (G := G) (HomC C.dG (k + 2)))).asModule) := by
  intro G _ _ C hA _ N _ k hk hconc hfree
  obtain ⟨P⟩ := exists_projData C hA k hk hconc hfree
  exact ⟨fun i hi1 hi2 => homC_tensor_subsingleton C P i hi1 hi2,
    ⟨homC_tensor_equiv_k1 P hA (hconc 0 (by omega))⟩, ⟨homC_tensor_equiv_2k1 P⟩⟩

end Tensor

/-! ### Assembly -/

/-- **[OS02, Prop. 1.7], chain level.** Let `C` be a finite, bounded, augmented chain-level
`G`-complex. Suppose that:
* every nontrivial subgroup has an exact or empty fixed part;
* every nontrivial `p`-subgroup has an exact fixed part;
* the reduced homology is concentrated in degree `k + 2` (shifted indexing), with `k ≥ 1` ([OS02]:
  `n > 0`;
  for `k = 0` the two degrees `n + 1`, `2n + 1` of the Künneth argument coincide), and is `ℤ`-free there.

Then that homology is a stably free `ℤ[G]`-module.

**[OS02, Prop. 1.7], stably free half**, from [OS02, Prop. C.3] (`osPropC3`) and the Künneth
computation (`Tensor.kunnethPerm`). -/
theorem osProp17Chain :
    ∀ (G : Type) [Group G] [Finite G] (C : PermComplex.{0} G ℤ), C.IsAug → C.IsFin →
      ∀ N : ℕ, C.Bounded N →
      (∀ H : Subgroup G, H ≠ ⊥ → C.FixExact (H : Set G) ∨ ∀ n, C.FixOf (H : Set G) (n + 2) = ∅) →
      (∀ (p : ℕ) [Fact p.Prime] (P : Subgroup G), IsPGroup p P → P ≠ ⊥ →
        C.FixExact (P : Set G)) →
      ∀ k : ℕ, 1 ≤ k → (∀ j, j ≠ k + 1 → ExactAt (C := fun n => C.S n →₀ ℤ) C.d (fun _ => ⊤) j) →
      Module.Free ℤ (HomC C.dG (k + 2)) →
      Module.IsStablyFree (MonoidAlgebra ℤ G) (HomC C.dG (k + 2)) := by
  intro G _ _ C hA hfin N hb hfixE hfixP k hk1 hconc hfree
  -- `M = H̃_k(C)` is projective and finitely generated
  have hproj : Module.Projective (MonoidAlgebra ℤ G) (HomC C.dG (k + 2)) :=
    Smith.PermComplex.osProp17_projective C hA hb hfixP hconc hfree
  have : ∀ n, Finite (C.S n) := hfin
  have : ∀ n, Module.Finite ℤ (C.chG n) := fun n => finite_int_chG C n
  have hMfin : Module.Finite (MonoidAlgebra ℤ G) (HomC C.dG (k + 2)) :=
    ChainComplex.finite_homC (d := C.dG) (k + 2)
  obtain ⟨hvan, ⟨e1⟩, ⟨e2⟩⟩ := Tensor.kunnethPerm G C hA hfin N hb k hk1 hconc hfree
  -- `M ⊗ M` is stably free ([OS02, Prop. C.3])
  let ρ := Representation.ofModule' (k := ℤ) (G := G) (HomC C.dG (k + 2))
  have hρproj : Module.Projective (MonoidAlgebra ℤ G) ρ.asModule :=
    Module.Projective.of_equiv (Representation.ofModule'AsModuleEquiv _).symm
  have hρfin : Module.Finite (MonoidAlgebra ℤ G) ρ.asModule :=
    Module.Finite.equiv (Representation.ofModule'AsModuleEquiv _).symm
  have hMM := osPropC3 G _ _ ρ ρ
    hρfin hρproj hρfin hρproj
  -- the relative complex `R = D / D_s`
  have hX := tensorC_singFam_exact C hA hfixE
  let D := tensorC C (shiftC C)
  let R := D.rel (singFam_isGSub (C := D))
  have e := fun j => relHomEquiv (C := D) singFam_isGSub j (hX j) (hX (j + 1))
  have hDfin : D.IsFin := tensorC_isFin C (shiftC C) hfin (shiftC_isFin C hfin)
  have hDb : D.Bounded (N + (N + 1)) := tensorC_bounded C (shiftC C) hb (shiftC_bounded C hb)
  have : ∀ n, Finite (R.S n) := fun n => by
    have := hDfin n
    exact Subtype.finite
  have : ∀ n, Module.Free (MonoidAlgebra ℤ G) (R.chG n) := fun n =>
    free_permRep_of_free (G := G) (S := R.S n)
      (fun g s hg => free_off_singFam s.1 s.2 g (congrArg Subtype.val hg))
  have : ∀ n, Module.Free ℤ (R.chG n) := fun n => free_int_chG R n
  have : ∀ n, Module.Finite ℤ (R.chG n) := fun n => finite_int_chG R n
  have hRb : ∀ n, N + (N + 1) ≤ n → Subsingleton (R.chG n) := fun n hn =>
    subsingleton_chG_of_isEmpty R ⟨fun s => (hDb n hn).elim s.1⟩
  -- the homology of `R`: stably free outside degree `k + 1`
  have hsf0 : ∀ n, Subsingleton (HomC R.dG n) → Module.IsStablyFree (MonoidAlgebra ℤ G) (HomC R.dG n) :=
    fun n _ =>
      have : Module.Free (MonoidAlgebra ℤ G) (HomC R.dG n) := Module.Free.of_subsingleton _ _
      inferInstance
  have hH : ∀ n, n ≠ k + 3 → Module.IsStablyFree (MonoidAlgebra ℤ G) (HomC R.dG n) := by
    intro n hn
    rcases n with _ | _ | j
    · exact hsf0 0 (subsingleton_homC_of_isEmpty R ⟨fun s => s.1.2⟩)
    · exact hsf0 1 (subsingleton_homC_of_isEmpty R ⟨fun s => s.1.2⟩)
    · by_cases hj : j + 2 = 2 * k + 3
      · obtain rfl : j = 2 * k + 1 := by omega
        show Module.IsStablyFree (MonoidAlgebra ℤ G) (HomC R.dG (2 * k + 1 + 2))
        haveI := hMM
        exact Module.IsStablyFree.equiv (e2.symm.trans (e (2 * k + 1)))
      · haveI := hvan (j + 2) (by omega) hj
        exact hsf0 (j + 2) (e j).symm.toEquiv.subsingleton
  have hRfreeZ : Module.Free ℤ (HomC R.dG (k + 1 + 2)) :=
    Module.Free.of_equiv (AddEquiv.toIntLinearEquiv ((e (k + 1)).symm.trans e1).toAddEquiv.symm)
  haveI := osPropC2_stablyFree (d := R.dG) (fun n x => R.dG_dG n x) hH hRb hRfreeZ
  exact Module.IsStablyFree.equiv ((e (k + 1)).symm.trans e1)

end CDCompact.OSChain
