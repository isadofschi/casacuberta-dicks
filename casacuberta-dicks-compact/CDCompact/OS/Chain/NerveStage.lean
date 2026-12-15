/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.NervePartial
import CDCompact.OS.Chain.Freeness

/-!
# The fixed part at a stage versus the nerve, on homology modules

At the stage of [OS02, Prop. 1.8] where the class of `H` is processed:
* every cell has isotropy in `F` and none has isotropy exactly `H`;
* `C^L` is exact for all `L ∈ F`, `L > H`.

Then `C^H` and `Δ(F_{>H})` have isomorphic homology modules (`stage_homEquiv`). Consequently, if
`Δ(F_{>H})` is homologically `1`-dimensional:
* `C^H` has no `2`-cycles (`exactAt3_of_nerve`);
* `H_1(C^H)` is torsion-free (`torsionFreeFix_of_nerve`).

These are the hypotheses of `stage2`.
-/

open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve

namespace CDCompact.OSChain

variable {G : Type} [Group G] {C : PermComplex.{0} G ℤ} {F : Set (Subgroup G)} {H : Subgroup G}

/-- **Homology modules of `C^H` and of `Δ(F_{>H})` agree.** -/
noncomputable def stage_homEquiv (hA : C.IsAug) (hF : C.IsFCx F)
    (hH : ∀ n (s : C.S (n + 2)), stabilizer G s ≠ H)
    (hex : ∀ L ∈ F, H < L → C.FixExact (L : Set G)) (hne : (famGe F {L | H < L}).Nonempty)
    (m : ℕ) :
    Hom (od (famGe F {L | H < L})) (fun _ => ⊤) m ≃ₗ[ℤ]
      Hom C.d (fun n => supported ℤ ℤ (C.FixOf (H : Set G) n)) m := by
  haveI : Nonempty (famGe F {L | H < L}) := hne.to_subtype
  have hu := hA.point
  haveI : Unique (C.S 1) := ⟨⟨hu.choose⟩, hu.choose_spec⟩
  have hex' : ∀ L ∈ famGe F {L | H < L}, C.FixExact (L : Set G) := fun L hL => by
    obtain ⟨hLF, H', hH', hle⟩ := hL
    exact hex L hLF (lt_of_lt_of_le hH' hle)
  have hfam : ∀ n, gCov (famCov C F {L | H < L}) n = C.FixOf (H : Set G) n := fun n =>
    (fixOf_eq_gCov_above hA hF hH hne n).symm
  have hq := gnerve_qiso hA.empty0 C.dd (gNerveCover_famCov' hA hF _ hex')
  have hP : (fun n => supported ℤ ℤ (C.FixOf (H : Set G) n)) =
      fun n => supported ℤ ℤ (gCov (famCov C F {L | H < L}) n) := funext fun n => by rw [hfam]
  rw [hP]
  exact homEquivOfQIsoAt (P := fun _ => ⊤) hq.choose (hq.choose_spec.2.2 m)
    (fun x _ => hq.choose_spec.1 _ x) (fun v _ => hq.choose_spec.1 _ v)
    (fun x _ => hq.choose_spec.2.1 _ x) (fun v _ => hq.choose_spec.2.1 _ v)

/-- **No `2`-cycles in `C^H`** when `Δ(F_{>H})` is homologically `1`-dimensional. -/
theorem exactAt3_of_nerve (hA : C.IsAug) (hF : C.IsFCx F)
    (hH : ∀ n (s : C.S (n + 2)), stabilizer G s ≠ H)
    (hex : ∀ L ∈ F, H < L → C.FixExact (L : Set G)) (hne : (famGe F {L | H < L}).Nonempty)
    (hN : NerveHomDimLE (famAbove F H) 1) :
    ExactAt C.d (fun n => supported ℤ ℤ (C.FixOf (H : Set G) n)) 3 := by
  rw [famAbove_eq_famGe] at hN
  exact (exactAt_fixOf_iff_nerve hA hF hH hex hne 3).mp (hN.1 2 (by norm_num))

/-- **`H_1(C^H)` is torsion-free** when `Δ(F_{>H})` is homologically `1`-dimensional. -/
theorem torsionFreeFix_of_nerve (hA : C.IsAug) (hF : C.IsFCx F)
    (hH : ∀ n (s : C.S (n + 2)), stabilizer G s ≠ H)
    (hex : ∀ L ∈ F, H < L → C.FixExact (L : Set G)) (hne : (famGe F {L | H < L}).Nonempty)
    (hN : NerveHomDimLE (famAbove F H) 1) : TorsionFreeFix C H := by
  rw [famAbove_eq_famGe] at hN
  have := hN.2
  exact torsionFreeFix_of_free (Module.Free.of_equiv (stage_homEquiv hA hF hH hex hne 2))

end CDCompact.OSChain
