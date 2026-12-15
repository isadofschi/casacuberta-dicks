/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.SubcomplexChains

/-!
# [OS02, Lemma 1.6] in dimension `2`, on cellular chains

Let `C` be an acyclic CW complex of dimension `≤ 2`.

* `exactAt_subcomplex_top`: every subcomplex has `H_n = 0` for `n ≥ 2`.
* `exactAt_two_of_iInter`: if every member of a nonempty family of subcomplexes has `H_1 = 0`,
  then so does any subcomplex whose `1`-cells lie in all of them and which contains every
  `2`-cell lying in all of them (the intersection).

So an intersection of acyclic subcomplexes is homologically `0`-dimensional, which is the form
used in [OS02, Thm. 4.1]. The proof is chain level. There are no `3`-cells, so `d` is injective on
`2`-chains of `C`. All fillers of a `1`-cycle are therefore one `2`-chain of `C`, lying in every
member of the family. No freeness argument is needed in this dimension.

`fixedSet_homDimZero` applies this to fixed sets: if the subgroups `H i` generate `G` and every
`C^{H i}` is acyclic, then `H_q(C^G) = 0` for `q ≥ 1`.
-/

open Set Topology Topology.RelCWComplex TauCeti Finsupp

namespace CDCompact.Smith

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]

section DimTwo

variable (hC : ∀ m, ExactAt (C := fun m => cS C m →₀ ℤ) (cd C ℤ) (fun _ => ⊤) m)
  (hdim : DimLE C 2)
include hC hdim

/-- **Subcomplexes of a `2`-dimensional acyclic complex have `H_n = 0` for `n ≥ 2`.** -/
theorem exactAt_subcomplex_top (E : CWComplex.Subcomplex C) (m : ℕ) (hm : 3 ≤ m) :
    ExactAt (C := fun m => cS (E : Set X) m →₀ ℤ) (cd (E : Set X) ℤ) (fun _ => ⊤) m := by
  rw [exactAt_subcomplex_iff]
  intro z _ hz
  obtain ⟨w, -, hw⟩ := hC m z Submodule.mem_top hz
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 3 := ⟨m - 3, by omega⟩
  have : IsEmpty (cell C (n + 3)) := hdim (n + 3) (by omega)
  refine ⟨0, zero_mem _, ?_⟩
  rw [← hw, show w = 0 from by ext s; exact isEmptyElim (α := cell C (n + 3)) s]

/-- **Intersections of subcomplexes with `H_1 = 0` have `H_1 = 0`** ([OS02, Lemma 1.6], `m = 2`). -/
theorem exactAt_two_of_iInter {ι : Type*} [Nonempty ι] (E : CWComplex.Subcomplex C)
    (F : ι → CWComplex.Subcomplex C) (h1 : ∀ i, subCells E 3 ⊆ subCells (F i) 3)
    (h2 : ∀ s, (∀ i, s ∈ subCells (F i) 4) → s ∈ subCells E 4)
    (hF : ∀ i, ExactAt (C := fun m => cS (F i : Set X) m →₀ ℤ) (cd (F i : Set X) ℤ)
      (fun _ => ⊤) 2) :
    ExactAt (C := fun m => cS (E : Set X) m →₀ ℤ) (cd (E : Set X) ℤ) (fun _ => ⊤) 2 := by
  rw [exactAt_subcomplex_iff]
  intro z hz hdz
  have hFi : ∀ i, ∃ w ∈ supported ℤ ℤ (subCells (F i) 4), cd C ℤ 3 w = z := fun i =>
    (exactAt_subcomplex_iff (F i) 2).mp (hF i) z (supported_mono (h1 i) hz) hdz
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  obtain ⟨w, -, hw⟩ := hFi i₀
  refine ⟨w, ?_, hw⟩
  rw [mem_supported']
  intro s hs
  by_contra hne
  apply hs
  refine h2 s fun i => ?_
  obtain ⟨wi, hwi, hwiz⟩ := hFi i
  have : wi = w := cd_three_injective hC hdim (hwiz.trans hw.symm)
  rw [this] at hwi
  by_contra hsi
  exact hne ((mem_supported' ℤ w).mp hwi s hsi)

end DimTwo

section Fixed

variable {G : Type} [Group G] [MulAction G C] (hadm : IsAdmissibleAction G C)

include hadm in
/-- **Fixed sets of a generating family** ([OS02, Lemma 1.6] as used in [OS02, Thm 4.1]). Let `C` be
`2`-dimensional and acyclic, and let `H i` generate `G`. If every `C^{H i}` is acyclic, then
`C^G` is homologically `0`-dimensional: `H̃_{q+1}(C^G) = 0` for all `q`. -/
theorem fixedSet_homDimZero (hdim : DimLE C 2) (hC : IsAcyclic C) {ι : Type*} [Nonempty ι]
    (H : ι → Subgroup G) (hgen : ⨆ i, H i = ⊤) (hH : ∀ i, IsAcyclic (CDCompact.fixedSet (H i) C))
    (q : ℕ) : Subsingleton ((reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) (q + 1)).obj
      (TopCat.of (CDCompact.fixedSet (⊤ : Subgroup G) C))) := by
  have hex : ∀ m, ExactAt (C := fun m => cS C m →₀ ℤ) (cd C ℤ) (fun _ => ⊤) m :=
    (exact_cd_iff ℤ).mpr hC
  have hE : ExactAt (C := fun m => cS (fixedSubcomplex hadm ⊤ : Set X) m →₀ ℤ)
      (cd (fixedSubcomplex hadm ⊤ : Set X) ℤ) (fun _ => ⊤) (q + 2) := by
    rcases Nat.eq_zero_or_pos q with rfl | hq
    · refine exactAt_two_of_iInter hex hdim (fixedSubcomplex hadm ⊤)
        (fun i => fixedSubcomplex hadm (H i)) (fun i => ?_) (fun s hs => ?_) (fun i => ?_)
      · rw [subCells_fixedSubcomplex, subCells_fixedSubcomplex]
        exact fun s hs => fixedCells_mono hadm le_top hs
      · simp only [subCells_fixedSubcomplex] at hs ⊢
        have := mem_fixedCells_iSup hadm H hs
        rwa [hgen] at this
      · exact (exact_cd_iff ℤ (Y := (fixedSubcomplex hadm (H i) : Set X))).mpr (hH i) 2
    · exact exactAt_subcomplex_top hex hdim _ (q + 2) (by omega)
  exact (exactAt_cd_succ_iff_reduced ℤ q (Y := (fixedSubcomplex hadm ⊤ : Set X))).mp hE

end Fixed

end CDCompact.Smith
