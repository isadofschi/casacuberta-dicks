/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Basic
import CDCompact.OS.S1.Defs
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Basic
import CDCompact.OS.S1.Defs

/-!
# The Oliver–Segev graph `XOS(G)`: definitions

The notions of [SC25, Def. 3.1, Prop. 3.4, Cor. 3.5] and [OS02, Prop. A.6].

* `IsOSComplex G C`: a finite, 2-dimensional, acyclic, fixed point free `G`-complex "of the type of
  [OS02, Examples 3.4, 3.5, 3.7]": solvable isotropy, free 2-cells, and no free 0- or 1-cells.
  The OS graph is its 1-skeleton (`osGraph`), with the restricted action (`osGraphAction`).
* `IsOSGraphLike G A`: the abstract characterization used in the proofs: a finite, path connected
  `G`-graph that is a universal `(G, SLV ∖ {1})`-complex.
* `IsOSGraphPlus G C A J`: `XOS^{+J}`, i.e. an OS-like graph `A` with free orbits of 1-cells
  indexed by `J` attached (any `J`; `J = Fin k` is `XOS_k`).

The uniqueness theorems are in `CD/OSGraph/EquivariantMain.lean`. [OS02, Prop. A.6]
(`Equivariant.osPropA6Ext`, `osPropA6Uniq`, `universalGHomotopyEquiv`) is in
`OS/AppA/Extension.lean`; `treeContractible` is in
`Shared/AlgebraicTopology/GCW/Equivariant/Tree.lean`.

| source | here |
|---|---|
| [SC25, Prop. 3.4], `k = 0` | `osGraph_unique` |
| [SC25, Prop. 3.4], any `J` | `osGraphPlus_unique`, `osGraphPlus_unique_of_homeomorph` |
| [SC25, Cor. 3.5] | not formalized |
| existence ([OS02, Ex. 3.4–3.7]) | combinatorial form proved (`example34`, `example35`, `example37`) |

## Source

[SC25, Def. 3.1, Prop. 3.4, Cor. 3.5]; [OS02, Prop. A.6].
-/

open Set Topology Topology.RelCWComplex

namespace CDCompact.Equivariant

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-! ### The OS complexes and the OS graph -/

/-- **OS complex** ([SC25, Def. 3.1]): a finite, 2-dimensional, acyclic, fixed point free
`G`-complex of the type constructed in [OS02, Examples 3.4, 3.5, 3.7]: all isotropy groups are
solvable, the 2-cells are free and the 0- and 1-cells are not. -/
structure IsOSComplex (G : Type) [Group G] (C : Set X) [CWComplex C] [MulAction G C] : Prop where
  adm : IsAdmissibleAction G C
  finite : ∀ n, Finite (cell C n)
  dim : DimLE C 2
  acyclic : IsAcyclic C
  fpf : FixedPointFree G C
  solvable : ∀ x : C, Group.IsSolvable (MulAction.stabilizer G x)
  free : ∀ x : C, (x : X) ∉ (skeleton C 1 : Set X) → MulAction.stabilizer G x = ⊥
  singular : ∀ x : C, (x : X) ∈ (skeleton C 1 : Set X) → MulAction.stabilizer G x ≠ ⊥

/-- **The Oliver–Segev graph** of an OS complex: its 1-skeleton. -/
abbrev osGraph (C : Set X) [CWComplex C] : CWComplex.Subcomplex C := skeleton C 1

/-- The 1-skeleton of an OS complex is invariant: it is the set of points with nontrivial
stabilizer. -/
lemma IsOSComplex.invariant {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C]
    (h : IsOSComplex G C) : IsInvariantSubcomplex G (osGraph C) := by
  intro g x hx
  by_contra hgx
  apply h.singular x hx
  have h1 := h.free (g • x) hgx
  rw [Subgroup.eq_bot_iff_forall]
  intro k hk
  have hk' : g * k * g⁻¹ ∈ MulAction.stabilizer G (g • x) := by
    rw [MulAction.mem_stabilizer_iff] at hk ⊢
    rw [mul_smul, mul_smul, inv_smul_smul, hk]
  rw [h1, Subgroup.mem_bot] at hk'
  have := congrArg (fun y => g⁻¹ * y * g) hk'
  simpa [mul_assoc] using this

/-- The action of `G` on the OS graph `osGraph C`. -/
@[reducible] def osGraphAction {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C]
    (h : IsOSComplex G C) : MulAction G (osGraph C : Set X) :=
  subAction (osGraph C) h.invariant

/-- **Abstract OS graph**: a finite, path connected `G`-graph that is a universal
`(G, SLV ∖ {1})`-complex (its vertex and edge stabilizers are nontrivial solvable groups and
`A^H` is contractible for every nontrivial solvable `H`). -/
structure IsOSGraphLike (G : Type) [Group G] (A : Set X) [CWComplex A] [MulAction G A] :
    Prop where
  adm : IsAdmissibleAction G A
  finite : ∀ n, Finite (cell A n)
  dim : DimLE A 1
  conn : PathConnectedSpace A
  universal : IsUniversal G A (SLV G \ {⊥})

/-- `IsOSGraphLike` for an invariant subcomplex with the restricted action. -/
def IsOSGraphLikeSub (G : Type) [Group G] {C : Set X} [CWComplex C] [MulAction G C]
    (A : CWComplex.Subcomplex C) (hA : IsInvariantSubcomplex G A) : Prop :=
  letI := subAction A hA
  IsOSGraphLike G (A : Set X)

/-- **`XOS^{+J}`**: a `G`-graph `C` containing an invariant subcomplex `A` that is an abstract
OS graph, such that the cells of `C` outside `A` are free 1-cells, with orbit set in bijection
with `J`. -/
structure IsOSGraphPlus (G : Type) [Group G] (C : Set X) [CWComplex C] [MulAction G C]
    (A : CWComplex.Subcomplex C) (J : Type) : Prop where
  adm : IsAdmissibleAction G C
  dim : DimLE C 1
  invariant : IsInvariantSubcomplex G A
  osGraph : IsOSGraphLikeSub G A invariant
  vertices : ∀ i : cell C 0, openCell 0 i ⊆ (A : Set X)
  free : ∀ x : C, (x : X) ∉ (A : Set X) → MulAction.stabilizer G x = ⊥
  orbits : Nonempty
    (Quot (fun j j' : {j : cell C 1 // j ∉ A.I 1} => ∃ g : G, Smith.cellSmul adm g j.1 = j'.1) ≃ J)

/-! ### Uniqueness of the OS graph -/

end CDCompact.Equivariant
