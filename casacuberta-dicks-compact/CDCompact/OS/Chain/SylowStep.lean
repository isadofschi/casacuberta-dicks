/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.Sylow
import CDCompact.OS.AppC.LemmaC1

/-!
# [OS02, Prop. 1.7], local step: projectivity over a group with exact nontrivial fixed parts

Let `P` be a finite group and `C` a finite, bounded, augmented chain-level `P`-complex such that:
* the fixed part of every nontrivial subgroup is exact;
* the reduced homology is concentrated in one degree and `ℤ`-free there.

Then that homology is a projective `ℤ[P]`-module (`projective_homC_step`). In [OS02] this is applied
to a Sylow subgroup `P = S`. The argument:
* the singular part `X' = ⋃_{H ≠ 1} X^H` is exact (`singFam_exact`), so `H(X) ≅ H(X, X')`
  (`relHomEquiv`);
* `P` acts freely off `X'`, so the relative chains are free `ℤ[P]`-modules ([OS02, Lemma C.1]);
* [OS02, Prop. C.2] gives projectivity.

For the trivial group, Prop. C.2 is applied to `C` itself.
-/

open Set Finsupp MulAction

open CDCompact.ChainComplex

namespace CDCompact.Smith.PermComplex

variable {P : Type} [Group P] [Finite P]

/-- **[OS02, Prop. C.2] for a free chain-level complex.** -/
theorem projective_of_free_complex (D : PermComplex.{0} P ℤ)
    (hfreeAct : ∀ n (s : D.S n) (g : P), g • s = s → g = 1) {N : ℕ} (hb : D.Bounded N)
    {k : ℕ} (hvan : ∀ i, i ≠ k → Subsingleton (ChainComplex.HomC D.dG i))
    (hfree : Module.Free ℤ (ChainComplex.HomC D.dG k)) :
    Module.Projective (MonoidAlgebra ℤ P) (ChainComplex.HomC D.dG k) := by
  haveI hC : ∀ n, Module.Projective (MonoidAlgebra ℤ P) (D.chG n) := fun n =>
    have := free_permRep_of_free (G := P) (S := D.S n) (fun g s h => hfreeAct n s g h)
    Module.Projective.of_free
  exact OSChain.osPropC2_projective (d := D.dG) (fun n x => D.dG_dG n x)
    (fun i hi => by haveI := hvan i hi; infer_instance)
    (fun n hn => subsingleton_chG_of_isEmpty D (hb n hn)) hfree

variable {C : PermComplex.{0} P ℤ}

/-- **The local step of [OS02, Prop. 1.7].** -/
theorem projective_homC_step (hA : C.IsAug) {N : ℕ} (hb : C.Bounded N)
    (hfix : ∀ H : Subgroup P, H ≠ ⊥ → C.FixExact (H : Set P)) {k : ℕ}
    (hconc : ∀ j, j ≠ k + 1 → ExactAt (C := fun n => C.S n →₀ ℤ) C.d (fun _ => ⊤) j)
    (hfree : Module.Free ℤ (ChainComplex.HomC C.dG (k + 2))) :
    Module.Projective (MonoidAlgebra ℤ P) (ChainComplex.HomC C.dG (k + 2)) := by
  -- vanishing of the other homology modules of `C`
  have hvanC : ∀ i, i ≠ k + 2 → Subsingleton (ChainComplex.HomC C.dG i) := by
    intro i hi
    rcases i with _ | j
    · exact subsingleton_homC_of_isEmpty C hA.empty0
    · exact C.subsingleton_homC_of_exactAt (hconc j (by omega))
  by_cases hG : (⊤ : Subgroup P) = ⊥
  · -- trivial group: every action is free
    refine projective_of_free_complex C (fun n s g _ => ?_) hb hvanC hfree
    have : g ∈ (⊤ : Subgroup P) := Subgroup.mem_top g
    rwa [hG, Subgroup.mem_bot] at this
  · have hX := singFam_exact hA hG hfix
    let D := C.rel (singFam_isGSub (C := C))
    have e := fun j => relHomEquiv (C := C) singFam_isGSub j (hX j) (hX (j + 1))
    have hvanD : ∀ i, i ≠ k + 2 → Subsingleton (ChainComplex.HomC D.dG i) := by
      intro i hi
      rcases i with _ | _ | j
      · refine subsingleton_homC_of_isEmpty D ⟨fun s => hA.empty0.elim s.1⟩
      · refine subsingleton_homC_of_isEmpty D ⟨fun s => s.2 ?_⟩
        obtain ⟨H, hH⟩ : ∃ H : Subgroup P, H ≠ ⊥ := ⟨⊤, hG⟩
        exact mem_iUnion.mpr ⟨⟨H, hH⟩, by rw [fixCov, fixOf_one hA]; trivial⟩
      · haveI := hvanC (j + 2) hi
        exact (e j).symm.toEquiv.subsingleton
    have hfreeD : Module.Free ℤ (ChainComplex.HomC D.dG (k + 2)) :=
      Module.Free.of_equiv (AddEquiv.toIntLinearEquiv (e k).toAddEquiv)
    have hbD : D.Bounded N := fun n hn => ⟨fun s => (hb n hn).elim s.1⟩
    have hproj := projective_of_free_complex D
      (fun n s g hg => free_off_singFam s.1 s.2 g (congrArg Subtype.val hg)) hbD hvanD hfreeD
    exact Module.Projective.of_equiv (e k).symm

end CDCompact.Smith.PermComplex
