/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.OSGraph.Figures.CombReorient
import CDCompact.Cited.Brown.Choices

/-!
# The `1`-skeleton of a combinatorial `G`-complex as a `G`-graph

For `K : CombComplex G`, the type synonym `K.GV := K.V` carries
* the quiver `Hom x y = ULift {e : K.E // K.src e = x ∧ K.tgt e = y}` (in `Quiver.{1}`, arrows in
  `Type 1`, the universe used by `Choices.{0, 0, 1, 0, 0}` downstream),
* the vertex action of `K`,
* the edge action, transported along `GV.edgeEquiv : Edges K.GV ≃ K.E`,

and `IsGGraph G K.GV`. The synonym avoids clashes with any other quiver structure on `K.V`.
Stabilizers agree with those of `K` (`GV.stabilizer_edges`).

## Source

Auxiliary to this formalization: the bridge from combinatorial complexes to the `G`-graphs
to which Brown's theorem ([SC25, §5]) is applied.
-/

open MulAction Quiver

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

/-- **The vertices of `K`, as a `G`-graph** (type synonym carrying the quiver of `K`'s edges). -/
def GV (K : CombComplex G) : Type := K.V

namespace GV

variable (K : CombComplex G)

instance instMulAction : MulAction G K.GV := K.actV

instance instQuiver : Quiver.{1} K.GV :=
  ⟨fun x y => ULift.{1} {e : K.E // K.src e = x ∧ K.tgt e = y}⟩

/-- The edge of `K` underlying a bundled arrow. -/
def edgeVal (x : Edges K.GV) : K.E := x.2.2.down.1

/-- The bundled arrow of an edge of `K`. -/
def edgeOf (f : K.E) : Edges K.GV := ⟨K.src f, K.tgt f, ⟨⟨f, rfl, rfl⟩⟩⟩

/-- Bundled arrows of `K.GV` are the edges of `K`. -/
def edgeEquiv : Edges K.GV ≃ K.E where
  toFun := edgeVal K
  invFun := edgeOf K
  left_inv := by
    rintro ⟨x, y, ⟨f, rfl, rfl⟩⟩
    rfl
  right_inv _ := rfl

variable {K}

@[simp] lemma edgeVal_edgeOf (f : K.E) : edgeVal K (edgeOf K f) = f := rfl

@[simp] lemma edgeOf_edgeVal (x : Edges K.GV) : edgeOf K (edgeVal K x) = x :=
  (edgeEquiv K).left_inv x

lemma edgeVal_injective : Function.Injective (edgeVal K) := (edgeEquiv K).injective

variable (K) in
instance instMulActionEdges : MulAction G (Edges K.GV) where
  smul g x := edgeOf K (g • edgeVal K x)
  one_smul x := by
    change edgeOf K ((1 : G) • edgeVal K x) = x
    rw [one_smul, edgeOf_edgeVal]
  mul_smul g h x := by
    change edgeOf K ((g * h) • edgeVal K x) = edgeOf K (g • edgeVal K (edgeOf K (h • edgeVal K x)))
    rw [mul_smul, edgeVal_edgeOf]

lemma smul_def (g : G) (x : K.GV) : g • x = (g • (x : K.V) : K.V) := rfl

lemma src_edgeOf (f : K.E) : (edgeOf K f).src = K.src f := rfl

lemma tgt_edgeOf (f : K.E) : (edgeOf K f).tgt = K.tgt f := rfl

lemma src_eq (x : Edges K.GV) : x.src = K.src (edgeVal K x) := x.2.2.down.2.1.symm

lemma tgt_eq (x : Edges K.GV) : x.tgt = K.tgt (edgeVal K x) := x.2.2.down.2.2.symm

lemma edgeVal_smul (g : G) (x : Edges K.GV) : edgeVal K (g • x) = g • edgeVal K x := rfl

lemma edgeOf_smul (g : G) (f : K.E) : edgeOf K (g • f) = g • edgeOf K f := rfl

/-- **`K.GV` is a `G`-graph.** -/
instance instIsGGraph : IsGGraph G K.GV where
  smul_src g x := by
    rw [src_eq, src_eq, edgeVal_smul, K.smul_src]
    rfl
  smul_tgt g x := by
    rw [tgt_eq, tgt_eq, edgeVal_smul, K.smul_tgt]
    rfl

lemma stabilizer_vertex (x : K.GV) :
    stabilizer G x = stabilizer G (show K.V from x) := rfl

/-- Edge stabilizers of `K.GV` are those of `K`. -/
lemma stabilizer_edges (x : Edges K.GV) : stabilizer G x = stabilizer G (edgeVal K x) := by
  ext g
  rw [mem_stabilizer_iff, mem_stabilizer_iff, ← edgeVal_smul]
  exact ⟨fun h => congrArg (edgeVal K) h, fun h => edgeVal_injective h⟩

lemma stabilizer_edgeOf (f : K.E) : stabilizer G (edgeOf K f) = stabilizer G f :=
  stabilizer_edges (edgeOf K f)

end GV

end CDCompact.Comb.CombComplex
