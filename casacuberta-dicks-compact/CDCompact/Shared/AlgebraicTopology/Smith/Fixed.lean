/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Bridge

/-!
# The fixed part of the cellular `G`-complex is the cellular complex of `X^P`

For a subgroup `P`, the `P`-fixed part of `cellPermComplex` is spanned by the cells of the fixed
subcomplex `X^P`, and the boundary columns there are those of `X^P`
(`cellularBoundaryColumn_subcomplex`). Hence exactness of the fixed part implies exactness of the
augmented cellular complex of `X^P` (`exactAt_fixedSubcomplex_of_fixExact`).
-/

open Set Metric Topology Topology.RelCWComplex CategoryTheory TauCeti Finsupp

namespace CDCompact.Smith

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]
  {G : Type} [Group G] [MulAction G C] {hadm : IsAdmissibleAction G C}

lemma mem_fixedCells_iff' {P : Subgroup G} {n : ℕ} {i : cell C n} :
    i ∈ fixedCells P n ↔ ∀ h ∈ P, cellSmul hadm h i = i := by
  constructor
  · intro hi h hh
    exact cellSmul_eq hadm fun x hx => by rw [hi h hh x hx]; exact hx
  · intro hi h hh x hx
    exact hadm.fix_of_smul_openCell h n i x hx
      (by have h2 := cellSmul_spec hadm h i x hx; rw [hi h hh] at h2; exact h2)

/-- The inclusion of shifted cells of a subcomplex. -/
def cι (E : CWComplex.Subcomplex C) : ∀ m, cS (E : Set X) m → cS C m
  | 0 => fun x => x
  | 1 => fun x => x
  | n + 2 => fun x => x.1

lemma cι_injective (E : CWComplex.Subcomplex C) (m : ℕ) : Function.Injective (cι E m) := by
  match m with
  | 0 => exact fun _ _ h => h
  | 1 => exact fun _ _ h => h
  | n + 2 => exact Subtype.val_injective

variable (k : Type) [CommRing k]

lemma cd_mapDomain_cι (E : CWComplex.Subcomplex C) (m : ℕ) (z : cS (E : Set X) (m + 1) →₀ k) :
    cd C k m (mapDomain (cι E (m + 1)) z) = mapDomain (cι E m) (cd (E : Set X) k m z) := by
  match m with
  | 0 => simp [cd]
  | 1 =>
    induction z using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [mapDomain_add, map_add, hx, hy, map_add, mapDomain_add]
    | single v c =>
      rw [mapDomain_single]
      change cd C k 1 (single v.1 c) = mapDomain (cι E 1) (cd (E : Set X) k 1 (single v c))
      rw [cd_one_single, cd_one_single, mapDomain_single]
  | n + 2 =>
    induction z using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [mapDomain_add, map_add, hx, hy, map_add, mapDomain_add]
    | single j c =>
      rw [mapDomain_single]
      change cd C k (n + 2) (single j.1 c) = mapDomain (cι E (n + 2)) (cd (E : Set X) k (n + 2) (single j c))
      rw [cd_succ_succ_single, cd_succ_succ_single, mapDomain_smul,
        cellularBoundaryColumn_subcomplex k E n j]
      rfl

variable {k}

section FixedPart

variable (hc : CharEquivariant hadm) (P : Subgroup G)

lemma fixedSubcomplex_I (n : ℕ) : (fixedSubcomplex hadm P).I n = fixedCells P n := rfl

lemma cι_mem_fixOf (m : ℕ) (s : cS (fixedSubcomplex hadm P : Set X) m) :
    cι (fixedSubcomplex hadm P) m s ∈ (cellPermComplex hadm k hc).FixOf (P : Set G) m := by
  match m with
  | 0 => exact isEmptyElim (α := PEmpty) s
  | 1 => intro h _; rfl
  | n + 2 =>
    intro h hh
    exact (mem_fixedCells_iff' (hadm := hadm)).mp s.2 h hh

lemma mapDomain_cι_mem (m : ℕ) (z : cS (fixedSubcomplex hadm P : Set X) m →₀ k) :
    mapDomain (cι (fixedSubcomplex hadm P) m) z ∈
      supported k k ((cellPermComplex hadm k hc).FixOf (P : Set G) m) := by
  classical
  rw [mem_supported]
  intro s hs
  obtain ⟨t, -, rfl⟩ := Finset.mem_image.mp (mapDomain_support (Finset.mem_coe.mp hs))
  exact cι_mem_fixOf hc P m t

lemma exists_mapDomain_cι (n : ℕ) {w : cS C (n + 2) →₀ k}
    (hw : w ∈ supported k k ((cellPermComplex hadm k hc).FixOf (P : Set G) (n + 2))) :
    ∃ w' : cS (fixedSubcomplex hadm P : Set X) (n + 2) →₀ k,
      w = mapDomain (cι (fixedSubcomplex hadm P) (n + 2)) w' := by
  refine ⟨comapDomain _ w (cι_injective _ (n + 2)).injOn, ?_⟩
  refine (mapDomain_comapDomain _ (cι_injective _ (n + 2)) w ?_).symm
  intro s hs
  have hfix : s ∈ fixedCells P n :=
    (mem_fixedCells_iff' (hadm := hadm)).mpr fun h hh => (mem_supported k w).mp hw hs h hh
  exact ⟨⟨s, hfix⟩, rfl⟩

/-- **Exactness of the fixed part gives exactness of the cellular complex of `X^P`.** -/
theorem exactAt_fixedSubcomplex_of_fixExact
    (hfix : (cellPermComplex hadm k hc).FixExact (P : Set G)) (m : ℕ) :
    ExactAt (C := fun m => cS (fixedSubcomplex hadm P : Set X) m →₀ k)
      (cd (fixedSubcomplex hadm P : Set X) k) (fun _ => ⊤) m := by
  intro z _ hz
  have hz' : cd C k m (mapDomain (cι (fixedSubcomplex hadm P) (m + 1)) z) = 0 := by
    rw [cd_mapDomain_cι, hz, mapDomain_zero]
  obtain ⟨w, hw, hwz⟩ := hfix m _ (mapDomain_cι_mem hc P (m + 1) z) hz'
  obtain ⟨w', rfl⟩ := exists_mapDomain_cι hc P m hw
  refine ⟨w', Submodule.mem_top, ?_⟩
  have : cd C k (m + 1) (mapDomain (cι (fixedSubcomplex hadm P) (m + 2)) w') = mapDomain (cι (fixedSubcomplex hadm P) (m + 1))
      (cd (fixedSubcomplex hadm P : Set X) k (m + 1) w') :=
    cd_mapDomain_cι k (fixedSubcomplex hadm P) (m + 1) w'
  change cd C k (m + 1) _ = _ at hwz
  rw [this] at hwz
  exact mapDomain_injective (cι_injective (fixedSubcomplex hadm P) (m + 1)) hwz

end FixedPart

end CDCompact.Smith
