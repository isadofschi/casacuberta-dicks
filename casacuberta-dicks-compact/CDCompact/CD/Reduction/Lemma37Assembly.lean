/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.QuotientAction
import CDCompact.CD.Reduction.DefsLemma37
import CDCompact.OS.S4.NormalFixingSubgroup

/-!
# [SC25, Lemma 3.7]: ingredients

`stabilizer_vertices`, used by the proof of `cd1Lemma37` (`CD/Reduction/Lemma37CW.lean`), which
derives `cd1Lemma37` from
* `Segev.segevAcyclicFixedSet` (Segev, [OS02, Thm 4.1]);
* `IsAdmissibleAction.exists_fixedPoint_of_isCyclic` (the cyclic corollary of Lefschetz);
* `existsOneSkeletonModel`, `fixedEdgePaths`, `fixedVertexOfNonempty`, `forestCriterion`
  (the CW-to-graph bridges);
via the combinatorial core `IncomparableStabilizers.stab_le_stab_imp_eq`.

The three hypotheses of the core come from:
* connected fixed subgraphs: `C^H` is acyclic by Segev for `H` acting, then `fixedEdgePaths`;
* normalizer elements fix a vertex: `⟨g⟩ ≤ N(G_u)/G_u` acts admissibly on the acyclic `C^{G_u}`
  (via `isAdmissibleAction_quotient`), so Lefschetz gives a point `y` fixed by `G_u` and `g`, and
  `fixedVertexOfNonempty` applied to `G_y` gives a vertex;
* no star-forest edges: `forestCriterion` and reducedness.

## Source

[SC25, Lemma 3.7], CW form: inputs of the proof.
-/

open Set Topology Topology.RelCWComplex MulAction

namespace CDCompact

variable {X : Type} [TopologicalSpace X]

theorem stabilizer_vertices {G : Type*} [Group G] {C : Set X} [CWComplex C] [MulAction G C]
    (hadm : IsAdmissibleAction G C) (x : vertices hadm) :
    stabilizer G x = stabilizer G (x : C) := by
  ext g
  simp only [mem_stabilizer_iff]
  constructor
  · intro h; exact congrArg Subtype.val h
  · intro h; exact Subtype.ext h

end CDCompact
