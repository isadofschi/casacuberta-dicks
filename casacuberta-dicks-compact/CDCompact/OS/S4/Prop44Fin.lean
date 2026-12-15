/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S4.Cor42
import CDCompact.OS.S4.ThmB

/-!
# [OS02, Lemma 4.3, Prop. 4.4] for finite complexes

`osProp44` is stated for arbitrary complexes and proved only from `osCor42` (general). For a
finite complex, Cor. 4.2 is applied only to the complex itself (`Bridge.osCor42Fin`), so:

* `cor42At_fin`: `Cor42At G C` for a finite `C`;
* `lemma43_fin`: [OS02, Lemma 4.3] for a finite `C`;
* `osProp44Fin`: [OS02, Prop. 4.4] for a finite `C` (Lemma 4.3 and `Bridge.oliverSegevBFin`).
-/

open Set Topology

namespace CDCompact.ThmA

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- Cor. 4.2 for one finite complex, for the restricted actions of all subgroups. -/
theorem cor42At_fin {G : Type} [Group G] [Finite G] {C : Set X} [CWComplex C]
    [RelCWComplex.Finite C] [MulAction G C] (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2)
    (hacyc : IsAcyclic C) : Cor42At G C :=
  fun L A B hA hB hAa hBa hcov =>
    Bridge.osCor42Fin L X C (hadm.restrict L) hdim hacyc A B hA hB hAa hBa
      (by rw [fixedSet_top_subgroup]; exact hcov)

/-- **[OS02, Lemma 4.3] for finite complexes.** -/
theorem lemma43_fin {G : Type} [Group G] [Finite G] {C : Set X} [CWComplex C]
    [RelCWComplex.Finite C] [MulAction G C] (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2)
    (hacyc : IsAcyclic C) :
    (∀ H K : Subgroup G, H ≤ Subgroup.normalizer (K : Set G) →
      (fixedSet H C).Nonempty → (fixedSet K C).Nonempty → (fixedSet (H ⊔ K) C).Nonempty) ∧
    (∀ H : Subgroup G, fixedSet H C = ∅ →
      (fixedSet (Subgroup.centralizer (H : Set G)) C).Nonempty) :=
  lemma43_at hadm hdim hacyc (cor42At_fin hadm hdim hacyc)

/-- **[OS02, Prop. 4.4] for finite complexes.** -/
theorem osProp44Fin {G : Type} [Group G] [Finite G] [Nontrivial G] {C : Set X} [CWComplex C]
    [RelCWComplex.Finite C] [MulAction G C] (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2)
    (hacyc : IsAcyclic C) (hess : IsEssential G C) :
    ∃ L : Subgroup G, L.Normal ∧ IsSimpleGroup L ∧ fixedSet L C = ∅ ∧
      Subgroup.centralizer (L : Set G) = ⊥ := by
  have h43 := lemma43_fin hadm hdim hacyc
  have hfix : OSCore.FixAxioms (fun H : Subgroup G => (fixedSet H C).Nonempty) :=
    { anti := fun hHK h => h.mono (fixedSet_anti hHK C)
      conj := fun g _ h => fixedSet_map_conj_nonempty g h
      sup := fun hHK hH hK => h43.1 _ _ hHK hH hK
      centralizer := fun H hH => h43.2 H (not_nonempty_iff_eq_empty.mp hH)
      bot := by
        obtain ⟨x, hx⟩ := hacyc.1
        exact ⟨x, ⟨x, hx⟩, fun g hg => by rw [Subgroup.mem_bot.mp hg, one_smul], rfl⟩ }
  obtain ⟨-, hBess, hBabove⟩ := Bridge.oliverSegevBFin G X C hadm hdim hacyc
  have hN : normalFixingSubgroup G C = ⊥ := hBess.mp hess
  have hessF : ∀ M : Subgroup G, M.Normal → (fixedSet M C).Nonempty → M = ⊥ := by
    intro M hMn hMf
    by_contra hM
    have := hBabove M hMn (hN ▸ bot_lt_iff_ne_bot.mpr hM)
    rw [this] at hMf
    exact hMf.ne_empty rfl
  obtain ⟨L, hLn, hLs, hLf, hLc⟩ := OSCore.prop44_core hfix hessF
  exact ⟨L, hLn, hLs, not_nonempty_iff_eq_empty.mp hLf, hLc⟩

end CDCompact.ThmA
