/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Theorem
import CDCompact.OS.S5.OrbitFamily
import CDCompact.Shared.AlgebraicTopology.Smith.SubcomplexChains
import CDCompact.Shared.AlgebraicTopology.Smith.CellularFixed

/-!
# Orbit spaces of admissible actions, chain level ([OS02, Props. 5.5, 5.6])

There is no CW structure on `X/G` for non-free actions yet (TauCeti has the free case only).
Every use of orbit spaces in [OS02, §§2, 5] concerns their homology, so the Lean statements state
acyclicity of orbit spaces on cellular chains. `OrbitAcyclic hadm 𝒫` says that the orbit chains
`ℤ[cells of X^𝒫] / G` are exact, where `X^𝒫 = ⋃_{P ∈ 𝒫} X^P`. They are computed with the
equivariantly re-chosen characteristic maps (`reoriented`). `X/G` is the case `𝒫 = {1}`.

* `smith_orbit`: `X` finite-dimensional and acyclic ⇒ `X/G` acyclic ([OS02, Prop. 5.5], first
  part; Smith theory).
* `orbitAcyclic_pFamily`: if `X^P` is acyclic for every `p`-subgroup `P`, then `X^𝒫/G` is
  acyclic for every conjugation-invariant family `𝒫` of `p`-subgroups ([OS02, Prop. 5.6]).
-/

open Subgroup (conjugateBy)
open Set Metric Topology Topology.RelCWComplex TauCeti Finsupp

namespace CDCompact.Smith

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X}
  {G : Type} [Group G] [MulAction G C]

section Generic

variable [CWComplex C] (hadm : IsAdmissibleAction G C) (hc : CharEquivariant hadm)

lemma bounded_cellPermComplex {N : ℕ} (hb : ∀ n, N ≤ n → IsEmpty (cell C n)) :
    (cellPermComplex hadm ℤ hc).Bounded (N + 2) := by
  intro n hn
  obtain ⟨n', rfl⟩ : ∃ n', n = n' + 2 := ⟨n - 2, by omega⟩
  exact hb n' (by omega)

lemma famIn_bot :
    (cellPermComplex hadm ℤ hc).famIn (fun _ => univ) {⊥} = fun _ => univ := by
  funext n; ext s
  exact ⟨fun _ => trivial, fun _ => ⟨trivial, ⊥, rfl, fun h hh => by
    rw [Subgroup.mem_bot.mp hh, one_smul]⟩⟩

theorem orbit_of_charEquivariant [Finite G] {N : ℕ} (hb : ∀ n, N ≤ n → IsEmpty (cell C n))
    (hC : IsAcyclic C) :
    (cellPermComplex hadm ℤ hc).OExact ⊤ ((cellPermComplex hadm ℤ hc).famIn (fun _ => univ) {⊥}) := by
  rw [famIn_bot]
  refine PermComplex.oExact_of_fExact (bounded_cellPermComplex hadm hc hb)
    (show IsEmpty PEmpty from inferInstance) ⊤ (fun _ _ _ _ _ => trivial)
    (fun n z _ => by rw [supported_univ]; exact Submodule.mem_top) fun m => ?_
  have := (exact_cd_iff ℤ).mpr hC m
  simpa only [supported_univ] using this

theorem pFamily_of_charEquivariant [Finite G] {p : ℕ} [Fact p.Prime] {N : ℕ}
    (hb : ∀ n, N ≤ n → IsEmpty (cell C n))
    (hfix : ∀ P : Subgroup G, IsPGroup p P → IsAcyclic (CDCompact.fixedSet P C))
    (Fam : Set (Subgroup G)) (hFam : ∀ P ∈ Fam, IsPGroup p P)
    (hconj : ∀ P ∈ Fam, ∀ g : G, conjugateBy g P ∈ Fam) :
    (cellPermComplex hadm ℤ hc).OExact ⊤ ((cellPermComplex hadm ℤ hc).famIn (fun _ => univ) Fam) :=
  PermComplex.oExact_famIn_top (bounded_cellPermComplex hadm hc hb)
    (show IsEmpty PEmpty from inferInstance)
    (fun Q hQ => fixExact_of_isAcyclic hadm hc Q (hfix Q hQ)) Fam hFam hconj

end Generic

section Reoriented

variable [I : CWComplex C] (hadm : IsAdmissibleAction G C)

/-- The cellular `G`-complex of `C`, with equivariant characteristic maps. -/
noncomputable abbrev orbitPerm : PermComplex.{0} G ℤ :=
  @cellPermComplex X _ _ C (reoriented hadm) G _ _ (isAdmissible_reoriented hadm) ℤ _
    (charEquivariant_reoriented hadm)

/-- **`X^𝒫 / G` is acyclic**, on cellular chains. -/
def OrbitAcyclic (Fam : Set (Subgroup G)) : Prop :=
  (orbitPerm hadm).OExact ⊤ ((orbitPerm hadm).famIn (fun _ => univ) Fam)

/-- **Smith's orbit theorem** ([OS02, Prop. 5.5], first part, orbit
half). If `X` is finite-dimensional and acyclic, then `X/G` is acyclic. -/
theorem smith_orbit [Finite G] {d : ℕ} (hdim : DimLE C d) (hC : IsAcyclic C) :
    OrbitAcyclic hadm {⊥} :=
  @orbit_of_charEquivariant X _ _ C G _ _ (reoriented hadm) (isAdmissible_reoriented hadm)
    (charEquivariant_reoriented hadm) _ (d + 1) (fun n hn => hdim n (by omega)) hC

/-- **[OS02, Prop. 5.6].** If `X` is finite-dimensional and `X^P` is acyclic for every
`p`-subgroup `P` (including `P = 1`), then `X^𝒫/G` is acyclic for every conjugation-invariant
family `𝒫` of `p`-subgroups. -/
theorem orbitAcyclic_pFamily [Finite G] {p : ℕ} [Fact p.Prime] {d : ℕ} (hdim : DimLE C d)
    (hfix : ∀ P : Subgroup G, IsPGroup p P → IsAcyclic (CDCompact.fixedSet P C))
    (Fam : Set (Subgroup G)) (hFam : ∀ P ∈ Fam, IsPGroup p P)
    (hconj : ∀ P ∈ Fam, ∀ g : G, conjugateBy g P ∈ Fam) : OrbitAcyclic hadm Fam :=
  @pFamily_of_charEquivariant X _ _ C G _ _ (reoriented hadm) (isAdmissible_reoriented hadm)
    (charEquivariant_reoriented hadm) _ p _ (d + 1) (fun n hn => hdim n (by omega)) hfix Fam
    hFam hconj

end Reoriented

end CDCompact.Smith
