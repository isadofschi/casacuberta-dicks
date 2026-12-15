/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Fixed

/-!
# Cellular chains of a subcomplex, read inside the ambient complex

For a subcomplex `E` of a CW complex `C`, the cellular chains of `E` are the chains of `C`
supported on the cells of `E` (`subCells E`). `exactAt_subcomplex_iff` identifies exactness of
the cellular complex of `E` with exactness of the complex of chains of `C` supported on its
cells.

Also: for acyclic `C` of dimension `≤ 2`, `d` is injective on `2`-chains (`cd_three_injective`);
the cells of a fixed subcomplex are the fixed cells (`subCells_fixedSubcomplex`), and a cell fixed
by each `H i` is fixed by `⨆ i, H i` (`mem_fixedCells_iSup`).
-/

open Set Topology Topology.RelCWComplex TauCeti Finsupp

namespace CDCompact.Smith

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]

/-- Shifted cells of `C` that belong to the subcomplex `E`. -/
def subCells (E : CWComplex.Subcomplex C) (m : ℕ) : Set (cS C m) := Set.range (cι E m)

variable {k : Type} [CommRing k]

lemma mapDomain_cι_mem_subCells (E : CWComplex.Subcomplex C) (m : ℕ)
    (z : cS (E : Set X) m →₀ k) : mapDomain (cι E m) z ∈ supported k k (subCells E m) := by
  classical
  rw [mem_supported]
  intro s hs
  obtain ⟨t, -, rfl⟩ := Finset.mem_image.mp (mapDomain_support (Finset.mem_coe.mp hs))
  exact ⟨t, rfl⟩

lemma exists_eq_mapDomain_cι (E : CWComplex.Subcomplex C) (m : ℕ) {w : cS C m →₀ k}
    (hw : w ∈ supported k k (subCells E m)) :
    ∃ w' : cS (E : Set X) m →₀ k, w = mapDomain (cι E m) w' :=
  ⟨comapDomain _ w (cι_injective E m).injOn,
    (mapDomain_comapDomain _ (cι_injective E m) w fun _ hs => (mem_supported k w).mp hw hs).symm⟩

/-- In shifted indexing, degree `1` is the augmentation point, which every subcomplex contains. -/
lemma subCells_one (E : CWComplex.Subcomplex C) : subCells E 1 = univ := by
  ext s; exact ⟨fun _ => trivial, fun _ => ⟨s, rfl⟩⟩

/-- The boundary of a chain supported on a subcomplex is supported on the subcomplex. -/
lemma cd_mem_subCells (E : CWComplex.Subcomplex C) (m : ℕ) {x : cS C (m + 1) →₀ k}
    (hx : x ∈ supported k k (subCells E (m + 1))) : cd C k m x ∈ supported k k (subCells E m) := by
  obtain ⟨x', rfl⟩ := exists_eq_mapDomain_cι E _ hx
  rw [cd_mapDomain_cι]
  exact mapDomain_cι_mem_subCells E m _

/-- **Exactness of a subcomplex, read inside `C`.** -/
theorem exactAt_subcomplex_iff (E : CWComplex.Subcomplex C) (m : ℕ) :
    ExactAt (C := fun m => cS (E : Set X) m →₀ k) (cd (E : Set X) k) (fun _ => ⊤) m ↔
      ExactAt (cd C k) (fun n => supported k k (subCells E n)) m := by
  constructor
  · intro h z hz hdz
    obtain ⟨z', rfl⟩ := exists_eq_mapDomain_cι E _ hz
    have hz' : cd (E : Set X) k m z' = 0 := by
      apply mapDomain_injective (cι_injective E m)
      rw [← cd_mapDomain_cι, hdz, mapDomain_zero]
    obtain ⟨w', -, hw'⟩ := h z' Submodule.mem_top hz'
    refine ⟨mapDomain (cι E (m + 2)) w', mapDomain_cι_mem_subCells E _ w', ?_⟩
    rw [cd_mapDomain_cι, hw']
  · intro h z _ hdz
    obtain ⟨w, hw, hwz⟩ := h (mapDomain (cι E (m + 1)) z) (mapDomain_cι_mem_subCells E _ z)
      (by rw [cd_mapDomain_cι, hdz, mapDomain_zero])
    obtain ⟨w', rfl⟩ := exists_eq_mapDomain_cι E _ hw
    refine ⟨w', Submodule.mem_top, mapDomain_injective (cι_injective E (m + 1)) ?_⟩
    rw [← cd_mapDomain_cι, hwz]

section DimTwo

variable (hC : ∀ m, ExactAt (C := fun m => cS C m →₀ ℤ) (cd C ℤ) (fun _ => ⊤) m)
  (hdim : DimLE C 2)
include hC hdim

lemma cd_three_injective : Function.Injective (cd C ℤ 3) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro v hv
  obtain ⟨u, -, rfl⟩ := hC 3 v Submodule.mem_top hv
  have : IsEmpty (cell C 3) := hdim 3 (by norm_num)
  rw [show u = 0 from by ext s; exact isEmptyElim (α := cell C 3) s, map_zero]

end DimTwo

section Fixed

variable {G : Type} [Group G] [MulAction G C] (hadm : IsAdmissibleAction G C)

lemma subCells_fixedSubcomplex (H : Subgroup G) (n : ℕ) :
    subCells (fixedSubcomplex hadm H) (n + 2) = fixedCells H n := by
  ext s
  constructor
  · rintro ⟨t, rfl⟩; exact t.2
  · intro hs; exact ⟨⟨s, hs⟩, rfl⟩

include hadm in
lemma fixedCells_mono {H K : Subgroup G} (hHK : H ≤ K) {n : ℕ} {i : cell C n}
    (hi : i ∈ fixedCells K n) : i ∈ fixedCells H n :=
  (mem_fixedCells_iff' (hadm := hadm)).mpr fun h hh =>
    (mem_fixedCells_iff' (hadm := hadm)).mp hi h (hHK hh)

include hadm in
lemma mem_fixedCells_iSup {ι : Type*} (H : ι → Subgroup G) {n : ℕ} {i : cell C n}
    (hi : ∀ j, i ∈ fixedCells (H j) n) : i ∈ fixedCells (⨆ j, H j) n := by
  let _ := cellAction hadm n
  have hle : (⨆ j, H j) ≤ MulAction.stabilizer G i :=
    iSup_le fun j h hh => (mem_fixedCells_iff' (hadm := hadm)).mp (hi j) h hh
  exact (mem_fixedCells_iff' (hadm := hadm)).mpr fun h hh => hle hh

end Fixed

end CDCompact.Smith
