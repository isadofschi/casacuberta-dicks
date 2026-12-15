/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Fixed
import CDCompact.Shared.AlgebraicTopology.Smith.Integral

/-!
# Smith's theorem for admissible actions on CW complexes

**Theorem** (`CDCompact.Smith.smith_fixed`). Let a finite group `G` act admissibly on a
finite-dimensional CW complex `C`, and let `P ≤ G` have order `p ^ m`. If `C` is nonempty with
vanishing reduced singular homology mod `p`, then so is the fixed set `C^P`.

The proof has four steps:
1. Re-choose the characteristic maps equivariantly (`reorientData`).
2. Form the cellular `G`-chain complex over `𝔽_p` (`cellPermComplex`). It is exact by
   `exact_cd_iff`.
3. Apply the algebraic Smith theorem (`PermComplex.fixExact_pGroup`).
4. Identify the fixed part with the cellular complex of `C^P` (`Fixed.lean`), and use
   `exact_cd_iff` again.

## References

* [Bredon] G. E. Bredon, *Introduction to compact transformation groups*, Pure and Applied
  Mathematics 46, Academic Press, 1972.
-/

open Set Metric Topology Topology.RelCWComplex CategoryTheory TauCeti Finsupp

namespace CDCompact.Smith

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X}
  {G : Type} [Group G] [MulAction G C]

section Generic

variable [CWComplex C]

/-- Smith's theorem for a CW structure on which the action carries characteristic maps to
characteristic maps. -/
theorem smith_fixed_of_charEquivariant [Finite G] {p : ℕ} [Fact p.Prime]
    (hadm : IsAdmissibleAction G C) (hc : CharEquivariant hadm) {N : ℕ}
    (hb : ∀ n, N ≤ n → IsEmpty (cell C n)) (P : Subgroup G) {m : ℕ} (hP : Nat.card P = p ^ m)
    (hC : IsAcyclicOver (ZMod p) C) : IsAcyclicOver (ZMod p) (CDCompact.fixedSet P C) := by
  have hp : p.Prime := Fact.out
  have hex : (cellPermComplex hadm (ZMod p) hc).Exact := (exact_cd_iff (ZMod p)).mpr hC
  have hbK : (cellPermComplex hadm (ZMod p) hc).Bounded (N + 2) := by
    intro n hn
    obtain ⟨n', rfl⟩ : ∃ n', n = n' + 2 := ⟨n - 2, by omega⟩
    exact hb n' (by omega)
  have hfix := PermComplex.fixExact_pGroup hp hbK hex hP
  have hE := exactAt_fixedSubcomplex_of_fixExact hc P hfix
  exact (exact_cd_iff (ZMod p) (Y := (fixedSubcomplex hadm P : Set X))).mp hE

/-- **Orbit half, chain level**. For an admissible
action of a finite group carrying characteristic maps to characteristic maps, on a
finite-dimensional `ℤ`-acyclic complex, the augmented complex of coinvariant cellular chains
`ℤ[cells / G]` is exact. Identifying its homology with `H_*(C/G)` needs the CW structure on the
orbit space; the uses in OS ch. 2, 5 only need this chain-level statement. -/
theorem smith_orbit_of_charEquivariant [Finite G] (hadm : IsAdmissibleAction G C)
    (hc : CharEquivariant hadm) {N : ℕ} (hb : ∀ n, N ≤ n → IsEmpty (cell C n))
    (hC : IsAcyclic C) : ((cellPermComplex hadm ℤ hc).orbitComplex ⊤).Exact := by
  have hex : (cellPermComplex hadm ℤ hc).Exact := (exact_cd_iff ℤ).mpr hC
  have hbK : (cellPermComplex hadm ℤ hc).Bounded (N + 2) := by
    intro n hn
    obtain ⟨n', rfl⟩ : ∃ n', n = n' + 2 := ⟨n - 2, by omega⟩
    exact hb n' (by omega)
  exact PermComplex.orbitComplex_top_exact_int (show IsEmpty PEmpty from inferInstance) hbK hex

end Generic

section Reoriented

variable [I : CWComplex C] (hadm : IsAdmissibleAction G C)

/-- The reoriented CW structure. -/
noncomputable abbrev reoriented : CWComplex C := CWComplex.reparam (reorientData hadm)

lemma openCell_reoriented (n : ℕ) (i : cell C n) :
    @openCell X _ C ∅ (@CWComplex.instRelCWComplex X _ C (reoriented hadm)) n i =
      openCell n i :=
  psi_image_ball hadm i

lemma mem_openCell_reoriented {n : ℕ} {i : cell C n} {y : X} :
    y ∈ @openCell X _ C ∅ (@CWComplex.instRelCWComplex X _ C (reoriented hadm)) n i ↔
      y ∈ openCell n i :=
  Set.ext_iff.mp (openCell_reoriented hadm n i) y

lemma isAdmissible_reoriented :
    @IsAdmissibleAction X _ G _ C _ (reoriented hadm) :=
  @IsAdmissibleAction.mk X _ G _ C _ (reoriented hadm) hadm.continuous_smul
    (fun g n i => ⟨cellSmul hadm g i, fun x hx =>
      (mem_openCell_reoriented hadm).mpr
        (cellSmul_spec hadm g i x ((mem_openCell_reoriented hadm).mp hx))⟩)
    (fun g n i x hx hx' => hadm.fix_of_smul_openCell g n i x
      ((mem_openCell_reoriented hadm).mp hx) ((mem_openCell_reoriented hadm).mp hx'))

lemma cellSmul_reoriented (g : G) {n : ℕ} (j : cell C n) :
    @cellSmul X _ C G _ (reoriented hadm) _ (isAdmissible_reoriented hadm) g n j =
      cellSmul hadm g j :=
  @cellSmul_eq X _ _ C G _ (reoriented hadm) _ (isAdmissible_reoriented hadm) g n j _
    (fun y hy => (mem_openCell_reoriented hadm).mpr
      (cellSmul_spec hadm g j y ((mem_openCell_reoriented hadm).mp hy)))

lemma charEquivariant_reoriented :
    @CharEquivariant X _ C (reoriented hadm) G _ _ (isAdmissible_reoriented hadm) := by
  intro g n j x hx hxC
  have h := smul_psi hadm g j hx
  rw [← cellSmul_reoriented hadm g j] at h
  exact h

include hadm in
/-- **Smith's theorem** ([Bredon, III.7.12]). For an
admissible action of a finite group `G` on a finite-dimensional CW complex `C` and a subgroup
`P` of order `p ^ m`: if `C` is nonempty and `𝔽_p`-acyclic, then so is the fixed set `C^P`. -/
theorem smith_fixed [Finite G] {p : ℕ} [Fact p.Prime] {d : ℕ} (hdim : DimLE C d)
    (P : Subgroup G) {m : ℕ} (hP : Nat.card P = p ^ m) (hC : IsAcyclicOver (ZMod p) C) :
    IsAcyclicOver (ZMod p) (CDCompact.fixedSet P C) := by
  exact @smith_fixed_of_charEquivariant X _ _ C G _ _ (reoriented hadm) _ p _
    (isAdmissible_reoriented hadm) (charEquivariant_reoriented hadm) (d + 1)
    (fun n hn => hdim n (by omega)) P m hP hC

end Reoriented

end CDCompact.Smith
