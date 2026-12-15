/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.AppA.Extension
import CDCompact.CD.OSGraph.EquivariantUniqueness

/-!
# Uniqueness of the Oliver–Segev graph ([SC25, Prop. 3.4])

The statements of `CD/OSGraph/Defs`, from `universalGHomotopyEquiv` ([OS02, Prop. A.6], last
sentence) and the lemmas of `CD/OSGraph/EquivariantUniqueness.lean`.

## Source

[SC25, Prop. 3.4].
-/

open Set Topology Topology.RelCWComplex

namespace CDCompact.Equivariant

/-- **[SC25, Prop. 3.4]** (the case `k = 0`): the OS graphs of any two
OS complexes for `G` are `G`-homotopy equivalent. -/
theorem osGraph_unique :
    ∀ (G : Type) [Group G] [Finite G]
      (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C] [MulAction G C]
      (X' : Type) [TopologicalSpace X'] [T2Space X'] (C' : Set X') [CWComplex C'] [MulAction G C']
      (h : IsOSComplex G C) (h' : IsOSComplex G C'),
      @GHomotopyEquivalent G _ (osGraph C : Set X) (osGraph C' : Set X') _ _
        (osGraphAction h) (osGraphAction h') := by
  intro G _ _ X _ _ C _ _ X' _ _ C' _ _ h h'
  letI := osGraphAction h
  letI := osGraphAction h'
  exact universalGHomotopyEquiv G (SLV G \ {⊥}) X (osGraph C : Set X) X' (osGraph C' : Set X')
    (isAdmissible_sub _ h.invariant h.adm) (isAdmissible_sub _ h'.invariant h'.adm)
    h.universal h'.universal

/-- **[SC25, Prop. 3.4] for `XOS^{+J}`** (any index type `J`; `J = Fin k` gives `XOS_k`): two OS
graphs with free orbits of 1-cells indexed by the same `J` attached are `G`-homotopy equivalent. -/
theorem osGraphPlus_unique :
    ∀ (G : Type) [Group G] (J : Type)
      (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C] [MulAction G C]
      (A : CWComplex.Subcomplex C)
      (X' : Type) [TopologicalSpace X'] [T2Space X'] (C' : Set X') [CWComplex C'] [MulAction G C']
      (A' : CWComplex.Subcomplex C'),
      IsOSGraphPlus G C A J → IsOSGraphPlus G C' A' J → GHomotopyEquivalent G C C' := by
  intro G _ J X _ _ C _ _ A X' _ _ C' _ _ A' h h'
  letI := subAction A h.invariant
  letI := subAction A' h'.invariant
  have hA : IsOSGraphLike G (A : Set X) := h.osGraph
  have hA' : IsOSGraphLike G (A' : Set X') := h'.osGraph
  obtain ⟨e⟩ := universalGHomotopyEquiv G (SLV G \ {⊥}) X (A : Set X) X' (A' : Set X') hA.adm
    hA'.adm hA.universal hA'.universal
  exact gHomotopyEquivalent_of_osGraphPlus h h' e

/-- **[SC25, Prop. 3.4], faithful form**: if `C` and `C'` are `G`-graphs obtained from the OS
graphs of OS complexes `Z`, `Z'` by attaching free orbits of 1-cells indexed by `J`, then they are
`G`-homotopy equivalent. Here "obtained from the OS graph of `Z`" means: `C` contains an invariant
subcomplex `A` equivariantly homeomorphic to `osGraph Z`. Finiteness of the cells of `A` is
assumed separately: a homeomorphism does not by itself transport the cell structure. -/
theorem osGraphPlus_unique_of_homeomorph :
    ∀ (G : Type) [Group G] [Finite G] (J : Type)
      (Y : Type) [TopologicalSpace Y] [T2Space Y] (Z : Set Y) [CWComplex Z] [MulAction G Z]
      (Y' : Type) [TopologicalSpace Y'] [T2Space Y'] (Z' : Set Y') [CWComplex Z'] [MulAction G Z']
      (hZ : IsOSComplex G Z) (hZ' : IsOSComplex G Z')
      (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C] [MulAction G C]
      (A : CWComplex.Subcomplex C)
      (X' : Type) [TopologicalSpace X'] [T2Space X'] (C' : Set X') [CWComplex C'] [MulAction G C']
      (A' : CWComplex.Subcomplex C')
      (hadm : IsAdmissibleAction G C) (hadm' : IsAdmissibleAction G C')
      (hA : IsInvariantSubcomplex G A) (hA' : IsInvariantSubcomplex G A'),
      DimLE C 1 → DimLE C' 1 →
      (∀ n, Finite (cell (A : Set X) n)) → (∀ n, Finite (cell (A' : Set X') n)) →
      @GHomeomorphic G _ (A : Set X) (osGraph Z : Set Y) _ _ (subAction A hA) (osGraphAction hZ) →
      @GHomeomorphic G _ (A' : Set X') (osGraph Z' : Set Y') _ _ (subAction A' hA')
        (osGraphAction hZ') →
      (∀ i : cell C 0, openCell 0 i ⊆ (A : Set X)) →
      (∀ i : cell C' 0, openCell 0 i ⊆ (A' : Set X')) →
      (∀ x : C, (x : X) ∉ (A : Set X) → MulAction.stabilizer G x = ⊥) →
      (∀ x : C', (x : X') ∉ (A' : Set X') → MulAction.stabilizer G x = ⊥) →
      Nonempty (Quot (fun j j' : {j : cell C 1 // j ∉ A.I 1} =>
        ∃ g : G, Smith.cellSmul hadm g j.1 = j'.1) ≃ J) →
      Nonempty (Quot (fun j j' : {j : cell C' 1 // j ∉ A'.I 1} =>
        ∃ g : G, Smith.cellSmul hadm' g j.1 = j'.1) ≃ J) →
      GHomotopyEquivalent G C C' := by
  intro G _ _ J Y _ _ Z _ _ Y' _ _ Z' _ _ hZ hZ' X _ _ C _ _ A X' _ _ C' _ _ A' hadm hadm'
    hA hA' hd hd' hf hf' hh hh' hv hv' hfr hfr' ho ho'
  exact osGraphPlus_unique G J X C A X' C' A'
    (isOSGraphPlus_of_homeo hZ hadm hA hd hf hh hv hfr ho)
    (isOSGraphPlus_of_homeo hZ' hadm' hA' hd' hf' hh' hv' hfr' ho')

/-- Sanity: the `J = Empty` case of `osGraphPlus_unique` is available. -/
example {G : Type} [Group G]
    {X : Type} [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C] [MulAction G C]
    (A : CWComplex.Subcomplex C)
    {X' : Type} [TopologicalSpace X'] [T2Space X'] (C' : Set X') [CWComplex C'] [MulAction G C']
    (A' : CWComplex.Subcomplex C')
    (h : IsOSGraphPlus G C A Empty) (h' : IsOSGraphPlus G C' A' Empty) :
    GHomotopyEquivalent G C C' :=
  osGraphPlus_unique G Empty X C A X' C' A' h h'

end CDCompact.Equivariant
