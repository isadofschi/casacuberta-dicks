/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Brown.Surjective

/-!
# The inverse of the comparison map

`Cited.Brown.Surjective` shows `compare : Γ_presented →* Γ_top` is surjective.  This file
constructs a homomorphism the other way and shows it is a left inverse, which makes `compare` an
isomorphism — **Brown's theorem**.

## Why this route, and not a normal form

A normal-form theorem for the fundamental group of a graph of groups (the Bass–Serre route, of
which Mathlib has the two degenerate cases `PushoutI` and `HNNExtension`) is not needed here,
because we are *given* the `G`-graph: `Γ_top` is built
out of `Quiver.FreeGroupoid X`, which is **free**, so a homomorphism out of it needs no relations
checked at all — only a labelling of the edges.  The relations of Brown's presentation reappear in
exactly one place, the `G`-equivariance of that labelling, and there they are literally Brown's
relation (ii).

Concretely, a morphism of `Semi` is a pair `⟨g, p⟩`, and the two pieces are labelled separately:

* `edgeLabel f ∈ Γ` for an edge `f` of `X`, extended to all of `FreeGroupoid X` by
  `Quiver.FreeGroupoid.lift` — this is where freeness does the work;
* `transLabel g x ∈ Γ` for the translation `x ⟶ g • x`, a vertex-group element by construction.

The two conditions to check are the cocycle identity for `transLabel` and the equivariance
`edgeLabel (g • f) = transLabel g (tgt f) * edgeLabel f * (transLabel g (src f))⁻¹`.

## Choices

The construction needs, for each vertex and each edge of `X`, a presentation through the chosen
representatives.  These are choice functions (`vidx`/`velt`, `eidx`/`eelt`), normalized to be
**tautological on the representatives themselves** — `velt (vrep w) = 1`, `eelt (erep i) = 1`.  That
normalization is not cosmetic: it is what makes the tree paths carry the label `1` and hence what
makes the left-inverse identity come out as the identity rather than as conjugation by an unknown
element.
-/

universe u v w

open CategoryTheory Quiver

namespace IsGGraph.Choices

variable {G : Type u} {X : Type v} [Group G] [Quiver.{w} X]
  [MulAction G X] [MulAction G (Edges X)] [IsGGraph G X] (c : Choices G X)

/-! ### Choice of a presentation for every vertex and every edge -/

section Choice

omit [IsGGraph G X]

open Classical in
/-- The index of the chosen representative of the orbit of `x`, taken to be tautological when `x`
is itself a representative. -/
noncomputable def vidx (x : X) : c.V :=
  if h : ∃ w, c.vrep w = x then h.choose else (c.vrep_exists x).choose

open Classical in
/-- The group element carrying the chosen representative to `x`; `1` when `x` is itself a
representative. -/
noncomputable def velt (x : X) : G :=
  if _ : ∃ w, c.vrep w = x then 1 else (c.vrep_exists x).choose_spec.choose

theorem velt_smul_vrep (x : X) : c.velt x • c.vrep (c.vidx x) = x := by
  rw [velt, vidx]
  split
  · next h => rw [one_smul]; exact h.choose_spec
  · next h => exact ((c.vrep_exists x).choose_spec.choose_spec).symm

/-- The chosen presentation of a vertex, as `Rep` data. -/
noncomputable def repOf (x : X) : c.Rep x := ⟨c.vidx x, c.velt x, c.velt_smul_vrep x⟩

@[simp] theorem repOf_idx (x : X) : (c.repOf x).idx = c.vidx x := rfl
@[simp] theorem repOf_elt (x : X) : (c.repOf x).elt = c.velt x := rfl

@[simp] theorem vidx_vrep (w : c.V) : c.vidx (c.vrep w) = w := by
  rw [vidx]
  split
  · next h => exact c.vrep_unique _ _ 1 (by rw [one_smul]; exact h.choose_spec)
  · next h => exact absurd ⟨w, rfl⟩ h

@[simp] theorem velt_vrep (w : c.V) : c.velt (c.vrep w) = 1 := by
  rw [velt]
  split
  · rfl
  · next h => exact absurd ⟨w, rfl⟩ h

open Classical in
/-- The index of the chosen representative of the orbit of an edge. -/
noncomputable def eidx (ee : Edges X) : c.E :=
  if h : ∃ i, c.erep i = ee then h.choose else (c.erep_exists ee).choose

open Classical in
/-- The group element carrying the chosen edge representative to `ee`. -/
noncomputable def eelt (ee : Edges X) : G :=
  if _ : ∃ i, c.erep i = ee then 1 else (c.erep_exists ee).choose_spec.choose

theorem eelt_smul_erep (ee : Edges X) : c.eelt ee • c.erep (c.eidx ee) = ee := by
  rw [eelt, eidx]
  split
  · next h => rw [one_smul]; exact h.choose_spec
  · next h => exact ((c.erep_exists ee).choose_spec.choose_spec).symm

@[simp] theorem eidx_erep (i : c.E) : c.eidx (c.erep i) = i := by
  rw [eidx]
  split
  · next h => exact c.erep_unique _ _ 1 (by rw [one_smul]; exact h.choose_spec)
  · next h => exact absurd ⟨i, rfl⟩ h

@[simp] theorem eelt_erep (i : c.E) : c.eelt (c.erep i) = 1 := by
  rw [eelt]
  split
  · rfl
  · next h => exact absurd ⟨i, rfl⟩ h



/-! ### Comparing two presentations of the same vertex -/

/-- Two presentations of the same vertex through the *same* representative differ by an element of
the vertex group. -/
theorem mem_Gv_of_smul_eq {v : c.V} {k k' : G} {x : X} (h : k • c.vrep v = x)
    (h' : k' • c.vrep v = x) : k'⁻¹ * k ∈ c.Gv v := by
  change (k'⁻¹ * k) • c.vrep v = c.vrep v
  rw [mul_smul, h, ← h', inv_smul_smul]

/-- Any presentation of `x` uses the chosen representative index. -/
theorem vidx_eq_of_smul_eq {v : c.V} {k : G} {x : X} (h : k • c.vrep v = x) : c.vidx x = v :=
  c.vrep_unique _ _ (k⁻¹ * c.velt x) (by
    rw [mul_smul, c.velt_smul_vrep x, ← h, inv_smul_smul])

theorem velt_smul_vrep_of {v : c.V} {k : G} {x : X} (h : k • c.vrep v = x) :
    c.velt x • c.vrep v = x := by
  rw [← c.vidx_eq_of_smul_eq h]; exact c.velt_smul_vrep x

@[simp] theorem vidx_smul (g : G) (x : X) : c.vidx (g • x) = c.vidx x :=
  c.vidx_eq_of_smul_eq (v := c.vidx x) (k := g * c.velt x) (by rw [mul_smul, c.velt_smul_vrep x])

end Choice

/-! ### The label of a translation `x ⟶ g • x` -/

omit [IsGGraph G X] in
theorem transMem (g : G) (x : X) :
    (c.velt (g • x))⁻¹ * (g * c.velt x) ∈ c.Gv (c.vidx x) :=
  c.mem_Gv_of_smul_eq (by rw [mul_smul, c.velt_smul_vrep x])
    (by rw [← c.vidx_smul g x]; exact c.velt_smul_vrep (g • x))

/-- **The label of the translation `x ⟶ g • x`**: the vertex-group element comparing the chosen
presentation of `g • x` with the translate of the chosen presentation of `x`. -/
noncomputable def transLabel (g : G) (x : X) : c.toBrownData.Γ :=
  c.toBrownData.ι (c.vidx x) ⟨(c.velt (g • x))⁻¹ * (g * c.velt x), c.transMem g x⟩

/-! ### `ι`, with the index and the element as bare data -/

theorem ι_congr {v w : c.V} (h : v = w) {k : G} (hk : k ∈ c.Gv v) (hk' : k ∈ c.Gv w) :
    c.toBrownData.ι v ⟨k, hk⟩ = c.toBrownData.ι w ⟨k, hk'⟩ := by subst h; rfl

theorem ι_congr_elt (v : c.V) {k k' : G} (h : k = k') {hk : k ∈ c.Gv v} {hk' : k' ∈ c.Gv v} :
    c.toBrownData.ι v ⟨k, hk⟩ = c.toBrownData.ι v ⟨k', hk'⟩ := by subst h; rfl

theorem ι_mul (v : c.V) {k k' : G} (hk : k ∈ c.Gv v) (hk' : k' ∈ c.Gv v) :
    c.toBrownData.ι v ⟨k, hk⟩ * c.toBrownData.ι v ⟨k', hk'⟩ =
      c.toBrownData.ι v ⟨k * k', mul_mem hk hk'⟩ :=
  ((c.toBrownData.ι v).map_mul ⟨k, hk⟩ ⟨k', hk'⟩).symm

theorem ι_eq_one (v : c.V) {k : G} (h : k = 1) (hk : k ∈ c.Gv v) :
    c.toBrownData.ι v ⟨k, hk⟩ = 1 := by
  subst h
  exact (c.toBrownData.ι v).map_one

theorem ι_inv (v : c.V) {k : G} (hk : k ∈ c.Gv v) (hk' : k⁻¹ ∈ c.Gv v) :
    (c.toBrownData.ι v ⟨k, hk⟩)⁻¹ = c.toBrownData.ι v ⟨k⁻¹, hk'⟩ :=
  ((c.toBrownData.ι v).map_inv ⟨k, hk⟩).symm

/-! ### The cocycle identity -/

theorem transLabel_one (x : X) : c.transLabel 1 x = 1 := by
  refine c.ι_eq_one _ ?_ _
  rw [one_smul, one_mul, inv_mul_cancel]

theorem transLabel_mul (g h : G) (x : X) :
    c.transLabel (g * h) x = c.transLabel g (h • x) * c.transLabel h x := by
  have hmem : (c.velt (g • h • x))⁻¹ * (g * c.velt (h • x)) ∈ c.Gv (c.vidx x) := by
    rw [← c.vidx_smul h x]; exact c.transMem g (h • x)
  rw [transLabel, transLabel, transLabel,
    c.ι_congr (c.vidx_smul h x) (c.transMem g (h • x)) hmem, c.ι_mul]
  refine c.ι_congr_elt _ ?_
  rw [mul_smul]
  group

/-! ### The label of an edge

An edge of `X` is a translate `b · e` of a chosen representative, and its label is read off Brown's
generators exactly as `loop` reads it off `Γ_top`: the vertex-group corrections at the two ends,
with `x_e⁻¹` in between.  The presentation `(e, b)` is not unique — `b` is determined only modulo
the edge group — and `edgeLabelOf_eq`, the one place where **Brown's relation (ii)** is used, says
the label does not depend on it. -/

/-- The label attached to an edge presented as the translate `b · (erep i)`. -/
noncomputable def edgeLabelOf {x y : X} (i : c.E) (b : G) (hs : b • c.vrep (c.src i) = x)
    (ht : (b * c.g i) • c.vrep (c.tgt i) = y) : c.toBrownData.Γ :=
  c.toBrownData.ι (c.tgt i)
      ⟨(c.velt y)⁻¹ * (b * c.g i), c.mem_Gv_of_smul_eq ht (c.velt_smul_vrep_of ht)⟩ *
    (c.toBrownData.x i)⁻¹ *
    c.toBrownData.ι (c.src i)
      ⟨b⁻¹ * c.velt x, c.mem_Gv_of_smul_eq (c.velt_smul_vrep_of hs) hs⟩

/-- **The label does not depend on the presentation.**

This is the only place where Brown's relation (ii) is used, and it is used exactly once: changing
the presentation multiplies the two vertex-group corrections by `g_e⁻¹ u g_e` and `u⁻¹` for an
element `u` of the edge group, and relation (ii) says those two changes cancel across `x_e`. -/
theorem edgeLabelOf_eq {x y : X} {i : c.E} {b b' : G}
    (hs : b • c.vrep (c.src i) = x) (ht : (b * c.g i) • c.vrep (c.tgt i) = y)
    (hs' : b' • c.vrep (c.src i) = x) (ht' : (b' * c.g i) • c.vrep (c.tgt i) = y)
    (hu : b'⁻¹ * b ∈ c.Ge i) :
    c.edgeLabelOf i b hs ht = c.edgeLabelOf i b' hs' ht' := by
  set u : G := b'⁻¹ * b with hu_def
  have hb : b = b' * u := by rw [hu_def]; group
  set w : G := (c.g i)⁻¹ * u * c.g i with hw_def
  have hmem_t : w ∈ c.Gv (c.tgt i) := c.conj_mem_Gv_tgt i u hu
  have hmem_s : u ∈ c.Gv (c.src i) := c.Ge_le_Gv_src i hu
  have hmem_s' : u⁻¹ ∈ c.Gv (c.src i) := inv_mem hmem_s
  -- Brown's relation (ii), in the form needed here
  have hrel₀ : (c.toBrownData.x i)⁻¹ * c.toBrownData.ι (c.src i) ⟨u, hmem_s⟩ *
      c.toBrownData.x i = c.toBrownData.ι (c.tgt i) ⟨w, hmem_t⟩ :=
    c.toBrownData.x_inv_mul_ι_mul_x i ⟨u, hu⟩
  have hinv : c.toBrownData.ι (c.src i) ⟨u, hmem_s⟩ *
      c.toBrownData.ι (c.src i) ⟨u⁻¹, hmem_s'⟩ = 1 := by
    rw [c.ι_mul]
    exact c.ι_eq_one _ (mul_inv_cancel u) _
  have hrel : ∀ z : c.toBrownData.Γ,
      c.toBrownData.ι (c.tgt i) ⟨w, hmem_t⟩ *
        ((c.toBrownData.x i)⁻¹ * (c.toBrownData.ι (c.src i) ⟨u⁻¹, hmem_s'⟩ * z)) =
      (c.toBrownData.x i)⁻¹ * z := by
    intro z
    rw [← hrel₀]
    calc (c.toBrownData.x i)⁻¹ * c.toBrownData.ι (c.src i) ⟨u, hmem_s⟩ * c.toBrownData.x i *
          ((c.toBrownData.x i)⁻¹ * (c.toBrownData.ι (c.src i) ⟨u⁻¹, hmem_s'⟩ * z))
        = (c.toBrownData.x i)⁻¹ * (c.toBrownData.ι (c.src i) ⟨u, hmem_s⟩ *
            c.toBrownData.ι (c.src i) ⟨u⁻¹, hmem_s'⟩) * z := by group
      _ = (c.toBrownData.x i)⁻¹ * z := by rw [hinv, mul_one]
  -- split off the two vertex-group corrections
  have split_t : c.toBrownData.ι (c.tgt i)
        ⟨(c.velt y)⁻¹ * (b * c.g i), c.mem_Gv_of_smul_eq ht (c.velt_smul_vrep_of ht)⟩ =
      c.toBrownData.ι (c.tgt i)
          ⟨(c.velt y)⁻¹ * (b' * c.g i), c.mem_Gv_of_smul_eq ht' (c.velt_smul_vrep_of ht')⟩ *
        c.toBrownData.ι (c.tgt i) ⟨w, hmem_t⟩ := by
    rw [c.ι_mul]
    exact c.ι_congr_elt _ (by rw [hb, hw_def]; group)
  have split_s : c.toBrownData.ι (c.src i)
        ⟨b⁻¹ * c.velt x, c.mem_Gv_of_smul_eq (c.velt_smul_vrep_of hs) hs⟩ =
      c.toBrownData.ι (c.src i) ⟨u⁻¹, hmem_s'⟩ *
        c.toBrownData.ι (c.src i)
          ⟨b'⁻¹ * c.velt x, c.mem_Gv_of_smul_eq (c.velt_smul_vrep_of hs') hs'⟩ := by
    rw [c.ι_mul]
    exact c.ι_congr_elt _ (by rw [hb]; group)
  rw [edgeLabelOf, edgeLabelOf, split_t, split_s]
  simp only [mul_assoc]
  rw [hrel]

/-! ### The label of an edge, and its equivariance -/

/-- The index of the chosen edge representative that `f` is a translate of. -/
noncomputable abbrev eIdx {x y : X} (f : x ⟶ y) : c.E := c.eidx (Edges.mk f)

/-- The group element translating that representative to `f`. -/
noncomputable abbrev eElt {x y : X} (f : x ⟶ y) : G := c.eelt (Edges.mk f)

omit [IsGGraph G X] in
theorem eElt_smul_erep {x y : X} (f : x ⟶ y) : c.eElt f • c.erep (c.eIdx f) = Edges.mk f :=
  c.eelt_smul_erep (Edges.mk f)

theorem eElt_smul_src {x y : X} (f : x ⟶ y) : c.eElt f • c.vrep (c.src (c.eIdx f)) = x := by
  have h := congrArg Edges.src (c.eElt_smul_erep f)
  rw [smul_src, c.erep_src] at h
  simpa using h

theorem eElt_smul_tgt {x y : X} (f : x ⟶ y) :
    (c.eElt f * c.g (c.eIdx f)) • c.vrep (c.tgt (c.eIdx f)) = y := by
  have h := congrArg Edges.tgt (c.eElt_smul_erep f)
  rw [smul_tgt, c.erep_tgt, ← mul_smul] at h
  simpa using h

/-- **The label of an edge of `X`.** -/
noncomputable def edgeLabel {x y : X} (f : x ⟶ y) : c.toBrownData.Γ :=
  c.edgeLabelOf (c.eIdx f) (c.eElt f) (c.eElt_smul_src f) (c.eElt_smul_tgt f)

/-- The label computed from an arbitrary presentation of the edge. -/
theorem edgeLabel_eq {x y : X} (f : x ⟶ y) {i : c.E} {b : G} (h : b • c.erep i = Edges.mk f)
    (hs : b • c.vrep (c.src i) = x) (ht : (b * c.g i) • c.vrep (c.tgt i) = y) :
    c.edgeLabel f = c.edgeLabelOf i b hs ht := by
  obtain rfl : i = c.eIdx f :=
    c.erep_unique i (c.eIdx f) ((c.eElt f)⁻¹ * b) (by
      rw [mul_smul, h, ← c.eElt_smul_erep f, inv_smul_smul])
  refine c.edgeLabelOf_eq _ _ _ _ ?_
  change ((b⁻¹ * c.eElt f)) • c.erep (c.eIdx f) = c.erep (c.eIdx f)
  rw [mul_smul, c.eElt_smul_erep f, ← h, inv_smul_smul]

/-! ### Equivariance of the edge label

With `edgeLabelOf_eq` in hand — the only use of relation (ii) — equivariance is pure group algebra:
translating an edge multiplies its two vertex-group corrections by the corresponding translation
labels. -/

theorem vidx_src {x y : X} (f : x ⟶ y) : c.vidx x = c.src (c.eIdx f) :=
  c.vidx_eq_of_smul_eq (c.eElt_smul_src f)

theorem vidx_tgt {x y : X} (f : x ⟶ y) : c.vidx y = c.tgt (c.eIdx f) :=
  c.vidx_eq_of_smul_eq (c.eElt_smul_tgt f)

theorem edgeLabel_smul {x y : X} (g : G) (f : x ⟶ y) :
    c.edgeLabel (homSMul g f) = c.transLabel g y * c.edgeLabel f * (c.transLabel g x)⁻¹ := by
  have hb := c.eElt_smul_src f
  have hbt := c.eElt_smul_tgt f
  -- a presentation of the translated edge
  have hmk : (g * c.eElt f) • c.erep (c.eIdx f) = Edges.mk (homSMul g f) := by
    rw [mul_smul, c.eElt_smul_erep f, smul_edges_mk]
  have hs' : (g * c.eElt f) • c.vrep (c.src (c.eIdx f)) = g • x := by rw [mul_smul, hb]
  have ht' : (g * c.eElt f * c.g (c.eIdx f)) • c.vrep (c.tgt (c.eIdx f)) = g • y := by
    rw [show g * c.eElt f * c.g (c.eIdx f) = g * (c.eElt f * c.g (c.eIdx f)) by group,
      mul_smul, hbt]
  -- the two translation labels, transported to the edge's indices
  have hmemT : (c.velt (g • y))⁻¹ * (g * c.velt y) ∈ c.Gv (c.tgt (c.eIdx f)) := by
    rw [← c.vidx_tgt f]; exact c.transMem g y
  have hmemS : (c.velt x)⁻¹ * (g⁻¹ * c.velt (g • x)) ∈ c.Gv (c.src (c.eIdx f)) := by
    rw [← c.vidx_src f]
    have := inv_mem (c.transMem g x)
    rwa [show ((c.velt (g • x))⁻¹ * (g * c.velt x))⁻¹ =
      (c.velt x)⁻¹ * (g⁻¹ * c.velt (g • x)) by group] at this
  have hT : c.transLabel g y = c.toBrownData.ι (c.tgt (c.eIdx f)) ⟨_, hmemT⟩ :=
    c.ι_congr (c.vidx_tgt f) _ hmemT
  have hmemS0 : ((c.velt (g • x))⁻¹ * (g * c.velt x))⁻¹ ∈ c.Gv (c.src (c.eIdx f)) := by
    rw [← c.vidx_src f]; exact inv_mem (c.transMem g x)
  have hS : (c.transLabel g x)⁻¹ = c.toBrownData.ι (c.src (c.eIdx f)) ⟨_, hmemS⟩ := by
    rw [transLabel, c.ι_inv _ _ (inv_mem (c.transMem g x))]
    exact (c.ι_congr (c.vidx_src f) _ hmemS0).trans (c.ι_congr_elt _ (by group))
  rw [c.edgeLabel_eq (homSMul g f) hmk hs' ht', edgeLabel, edgeLabelOf, edgeLabelOf, hT, hS]
  -- split the two corrections off the translated label
  rw [show c.toBrownData.ι (c.tgt (c.eIdx f))
        ⟨(c.velt (g • y))⁻¹ * (g * c.eElt f * c.g (c.eIdx f)),
          c.mem_Gv_of_smul_eq ht' (c.velt_smul_vrep_of ht')⟩ =
      c.toBrownData.ι (c.tgt (c.eIdx f)) ⟨_, hmemT⟩ *
        c.toBrownData.ι (c.tgt (c.eIdx f))
          ⟨(c.velt y)⁻¹ * (c.eElt f * c.g (c.eIdx f)),
            c.mem_Gv_of_smul_eq hbt (c.velt_smul_vrep_of hbt)⟩ from by
      rw [c.ι_mul]; exact c.ι_congr_elt _ (by group),
    show c.toBrownData.ι (c.src (c.eIdx f))
        ⟨(g * c.eElt f)⁻¹ * c.velt (g • x),
          c.mem_Gv_of_smul_eq (c.velt_smul_vrep_of hs') hs'⟩ =
      c.toBrownData.ι (c.src (c.eIdx f))
          ⟨(c.eElt f)⁻¹ * c.velt x, c.mem_Gv_of_smul_eq (c.velt_smul_vrep_of hb) hb⟩ *
        c.toBrownData.ι (c.src (c.eIdx f)) ⟨_, hmemS⟩ from by
      rw [c.ι_mul]; exact c.ι_congr_elt _ (by group)]
  simp only [mul_assoc]

/-! ### The label of an edge path

`Quiver.FreeGroupoid X` is *free* on the edges of `X`, so the labelling extends to it with **no
relations to check**.  This is the step that replaces the normal-form theorem. -/

/-- The edge labelling, as a prefunctor into the one-object groupoid of `Γ`. -/
noncomputable def labelPre : X ⥤q CategoryTheory.SingleObj c.toBrownData.Γ where
  obj _ := CategoryTheory.SingleObj.star _
  map f := c.edgeLabel f

/-- The extension of the edge labelling to the fundamental groupoid, by the universal property of
the free groupoid. -/
noncomputable def Φ : Quiver.FreeGroupoid X ⥤ CategoryTheory.SingleObj c.toBrownData.Γ :=
  Quiver.FreeGroupoid.lift c.labelPre

/-- **The label of an edge path**, as an element of `Γ`.

The ascription to `Γ` is what keeps the group structure visible: the hom-type of
`CategoryTheory.SingleObj Γ` *is* `Γ`, but only definitionally, so `*` and `⁻¹` are not found on it
by instance search. -/
noncomputable def pathLabel {A B : Quiver.FreeGroupoid X} (p : A ⟶ B) : c.toBrownData.Γ :=
  c.Φ.map p

@[simp] theorem pathLabel_edgeToHom {x y : X} (f : x ⟶ y) :
    c.pathLabel (edgeToHom f) = c.edgeLabel f := rfl

/-- Composition of paths multiplies labels in the opposite order: `SingleObj` composes
contravariantly, which is the same convention that makes `phiTop` a homomorphism. -/
theorem pathLabel_comp {A B C : Quiver.FreeGroupoid X} (p : A ⟶ B) (q : B ⟶ C) :
    c.pathLabel (p ≫ q) = c.pathLabel q * c.pathLabel p := c.Φ.map_comp p q

@[simp] theorem pathLabel_id (A : Quiver.FreeGroupoid X) : c.pathLabel (𝟙 A) = 1 := c.Φ.map_id A

@[simp] theorem pathLabel_eqToHom {A B : Quiver.FreeGroupoid X} (h : A = B) :
    c.pathLabel (eqToHom h) = 1 := by
  subst h; rw [eqToHom_refl]; exact c.pathLabel_id A

@[simp] theorem pathLabel_inv {A B : Quiver.FreeGroupoid X} (p : A ⟶ B) :
    c.pathLabel (Groupoid.inv p) = (c.pathLabel p)⁻¹ := by
  have h : c.pathLabel (Groupoid.inv p) * c.pathLabel p = 1 := by
    rw [← c.pathLabel_comp, Groupoid.comp_inv, c.pathLabel_id]
  exact eq_inv_of_mul_eq_one_left h

/-! ### Equivariance of the label of an edge path -/

/-- **The label of an edge path is equivariant.**  Proved by induction on the path from the
equivariance of the edge labels; this is the one use of
`Quiver.FreeGroupoid.induction_on`. -/
theorem pathLabel_pathSMul (g : G) {x y : X} (p : vertex x ⟶ vertex y) :
    c.pathLabel (pathSMul g p) = c.transLabel g y * c.pathLabel p * (c.transLabel g x)⁻¹ := by
  induction p using Quiver.FreeGroupoid.induction_on with
  | nil z => rw [pathSMul_id, c.pathLabel_id, c.pathLabel_id, mul_one, mul_inv_cancel]
  | pos p f ih =>
    rw [pathSMul_comp, c.pathLabel_comp, c.pathLabel_comp, pathSMul_edgeToHom,
      c.pathLabel_edgeToHom, c.pathLabel_edgeToHom, c.edgeLabel_smul, ih]
    group
  | neg p f ih =>
    rw [pathSMul_comp, c.pathLabel_comp, c.pathLabel_comp, pathSMul_inv, c.pathLabel_inv,
      c.pathLabel_inv, pathSMul_edgeToHom, c.pathLabel_edgeToHom, c.pathLabel_edgeToHom,
      c.edgeLabel_smul, ih]
    group


/-! ### The inverse homomorphism -/

/-- The underlying function of the inverse homomorphism: the label of the path times the label of
the translation. -/
noncomputable def psiFun (γ : Gamma (G := G) c.basepoint) : c.toBrownData.Γ :=
  c.pathLabel γ.fiber * c.transLabel γ.base c.basepoint

@[simp] theorem psiFun_gammaMk (a : G) (p : vertex (a • c.basepoint) ⟶ vertex c.basepoint) :
    c.psiFun (gammaMk a p) = c.pathLabel p * c.transLabel a c.basepoint := rfl

/-- **The homomorphism `Γ_top →* Γ` inverse to `compare`.**

An element of `Γ_top` is a group element `a` together with an edge path from `a · v₀` to `v₀`; its
image is the label of the path times the label of the translation.  Multiplicativity is the
cocycle identity for `transLabel` together with the equivariance of `pathLabel`. -/
noncomputable def psi : Gamma (G := G) c.basepoint →* c.toBrownData.Γ where
  toFun := c.psiFun
  map_one' := by
    rw [gammaMk_one, c.psiFun_gammaMk, c.transLabel_one, mul_one, c.pathLabel_eqToHom]
  map_mul' := by
    intro γ δ
    obtain ⟨a, p, rfl⟩ := gammaMk_surjective γ
    obtain ⟨b, q, rfl⟩ := gammaMk_surjective δ
    rw [gammaMk_mul, c.psiFun_gammaMk, c.psiFun_gammaMk, c.psiFun_gammaMk, c.pathLabel_comp,
      c.pathLabel_comp, c.pathLabel_eqToHom, c.pathLabel_pathSMul,
      c.transLabel_mul a b c.basepoint]
    group

@[simp] theorem psi_gammaMk (a : G) (p : vertex (a • c.basepoint) ⟶ vertex c.basepoint) :
    c.psi (gammaMk a p) = c.pathLabel p * c.transLabel a c.basepoint := rfl

/-! ### The label of a translation at a representative vertex -/

theorem transLabel_vrep {v : c.V} {a : G} (ha : a ∈ c.Gv v) :
    c.transLabel a (c.vrep v) = c.toBrownData.ι v ⟨a, ha⟩ := by
  rw [transLabel]
  refine (c.ι_congr (c.vidx_vrep v) _ ?_).trans (c.ι_congr_elt _ ?_)
  · rw [show a • c.vrep v = c.vrep v from ha, c.velt_vrep]
    simpa using ha
  · rw [show a • c.vrep v = c.vrep v from ha, c.velt_vrep]
    group

/-! ### The label of a chosen edge, and of the tree paths -/

/-- **The label of a chosen edge representative.**  Everything cancels except Brown's generator and
the translation label of `g_e`. -/
theorem edgeLabel_erep (e : c.E) :
    c.edgeLabel (c.erep e).hom =
      c.transLabel (c.g e) (c.vrep (c.tgt e)) * (c.toBrownData.x e)⁻¹ := by
  have h : (1 : G) • c.erep e = Edges.mk (c.erep e).hom := by rw [one_smul, Edges.mk_hom]
  have hs : (1 : G) • c.vrep (c.src e) = (c.erep e).src := by rw [one_smul, c.erep_src]
  have ht : ((1 : G) * c.g e) • c.vrep (c.tgt e) = (c.erep e).tgt := by rw [one_mul, c.erep_tgt]
  have hT : c.transLabel (c.g e) (c.vrep (c.tgt e)) =
      c.toBrownData.ι (c.tgt e)
        ⟨(c.velt (c.erep e).tgt)⁻¹ * (1 * c.g e),
          c.mem_Gv_of_smul_eq ht (c.velt_smul_vrep_of ht)⟩ := by
    rw [transLabel]
    refine (c.ι_congr (c.vidx_vrep (c.tgt e)) _ ?_).trans (c.ι_congr_elt _ ?_)
    · have h2 := c.transMem (c.g e) (c.vrep (c.tgt e))
      rwa [c.vidx_vrep] at h2
    · rw [c.erep_tgt e, c.velt_vrep]
      group
  rw [c.edgeLabel_eq _ h hs ht, edgeLabelOf, hT,
    c.ι_eq_one (c.src e) (show (1 : G)⁻¹ * c.velt (c.erep e).src = 1 by
      rw [c.erep_src e, c.velt_vrep]; group) _,
    mul_one]

/-- A tree edge contributes nothing: its `g_e` is trivial and its generator is trivial by Brown's
relation (i). -/
theorem edgeLabel_erep_of_par {v : c.V} {e : c.E} (h : c.par v = some e) :
    c.edgeLabel (c.erep e).hom = 1 := by
  rw [c.edgeLabel_erep e, c.par_g h, c.transLabel_one,
    c.toBrownData.x_eq_one_of_mem_T (c.toBrownData.mem_T_of_par h), inv_one, mul_one]

/-- **The tree paths carry no label.**  This is what the normalization `velt (vrep w) = 1` buys:
without it the left-inverse identity below would only hold up to conjugation. -/
theorem pathLabel_treeHom (v : c.V) : c.pathLabel (c.treeHom v) = 1 := by
  induction v using Choices.tree_induction with
  | hroot => rw [c.treeHom_root, c.pathLabel_id]
  | hstep v e h ih =>
    rw [c.treeHom_some h]
    rw [c.pathLabel_comp, c.pathLabel_comp, c.pathLabel_comp, c.pathLabel_eqToHom,
      c.pathLabel_eqToHom, c.pathLabel_edgeToHom, c.edgeLabel_erep_of_par h, ih]
    group

/-! ### `psi` is a left inverse of `compare` -/

theorem pathLabel_edgeHom (e : c.E) : c.pathLabel (c.edgeHom e) = c.edgeLabel (c.erep e).hom := by
  rw [edgeHom, c.pathLabel_comp, c.pathLabel_comp, c.pathLabel_eqToHom, c.pathLabel_eqToHom,
    c.pathLabel_edgeToHom]
  group

/-- On Brown's vertex-group generators, `psi ∘ compare` is the identity. -/
theorem psi_iotaTop (v : c.V) (a : c.Gv v) : c.psi (c.iotaTop v a) = c.toBrownData.ι v a := by
  have hexp : c.iotaTop v a = gammaMk (a : G) (pathSMul (a : G) (c.treeHom v) ≫
      eqToHom (congrArg vertex (a.2 : (a : G) • c.vrep v = c.vrep v)) ≫
        Groupoid.inv (c.treeHom v)) := rfl
  rw [hexp, c.psi_gammaMk, c.pathLabel_comp, c.pathLabel_comp, c.pathLabel_inv,
    c.pathLabel_eqToHom, c.pathLabel_pathSMul, c.pathLabel_treeHom, c.transLabel_vrep a.2]
  group
  rfl

/-- On Brown's edge generators, `psi ∘ compare` is the identity. -/
theorem psi_xTop (e : c.E) : c.psi (c.xTop e) = c.toBrownData.x e := by
  rw [xTop, c.psi_gammaMk, c.pathLabel_comp, c.pathLabel_comp, c.pathLabel_inv, c.pathLabel_inv,
    c.pathLabel_treeHom, c.pathLabel_pathSMul, c.pathLabel_treeHom, c.pathLabel_edgeHom,
    c.edgeLabel_erep e]
  group

/-- **`psi` is a left inverse of `compare`.** -/
theorem psi_comp_compare : c.psi.comp c.compare = MonoidHom.id c.toBrownData.Γ :=
  c.toBrownData.hom_ext
    (fun e => by rw [MonoidHom.comp_apply, c.compare_x e, c.psi_xTop e, MonoidHom.id_apply])
    (fun v a => by rw [MonoidHom.comp_apply, c.compare_ι v a, c.psi_iotaTop v a,
      MonoidHom.id_apply])

theorem psi_compare (w : c.toBrownData.Γ) : c.psi (c.compare w) = w :=
  DFunLike.congr_fun c.psi_comp_compare w

/-! ### Brown's theorem -/

/-- **The comparison map is injective.** -/
theorem compare_injective : Function.Injective c.compare :=
  Function.LeftInverse.injective c.psi_compare

theorem compare_bijective : Function.Bijective c.compare :=
  ⟨c.compare_injective, c.compare_surjective⟩

theorem compare_psi (γ : Gamma (G := G) c.basepoint) : c.compare (c.psi γ) = γ := by
  obtain ⟨w, rfl⟩ := c.compare_surjective γ
  rw [c.psi_compare w]

/-- **Brown's theorem.**  The group presented by Brown's data really is the extension built from
the `G`-graph: the comparison map is an isomorphism, with `psi` as its inverse. -/
noncomputable def compareEquiv : c.toBrownData.Γ ≃* Gamma (G := G) c.basepoint where
  toFun := c.compare
  invFun := c.psi
  left_inv := c.psi_compare
  right_inv := c.compare_psi
  map_mul' := c.compare.map_mul

@[simp] theorem compareEquiv_apply (w : c.toBrownData.Γ) : c.compareEquiv w = c.compare w := rfl

@[simp] theorem compareEquiv_symm_apply (γ : Gamma (G := G) c.basepoint) :
    c.compareEquiv.symm γ = c.psi γ := rfl

/-! ### The short exact sequence for the presented group

This is what the development was for: `1 → π₁(X₁,v₀) → Γ → G → 1` with `Γ` **the presented group**,
so that `ker φ` really is the fundamental group of the graph. -/

/-- **A closed edge path as an element of the presented group `Γ`.** -/
noncomputable def iPres : pi1 (V := X) c.basepoint →* c.toBrownData.Γ :=
  c.psi.comp (iTop c.basepoint)

@[simp] theorem compare_iPres (p : pi1 (V := X) c.basepoint) :
    c.compare (c.iPres p) = iTop (G := G) c.basepoint p := by
  rw [iPres, MonoidHom.comp_apply, c.compare_psi]

theorem iPres_injective : Function.Injective c.iPres := by
  intro p q h
  apply iTop_injective (G := G) c.basepoint
  rw [← c.compare_iPres p, ← c.compare_iPres q, h]

/-- **Exactness at `Γ`**: the closed edge paths are exactly the kernel of `φ`. -/
theorem range_iPres_eq_ker_φ : c.iPres.range = (c.toBrownData.φ).ker := by
  ext w
  constructor
  · rintro ⟨p, rfl⟩
    have h : phiTop (G := G) c.basepoint (c.compare (c.iPres p)) = c.toBrownData.φ (c.iPres p) := by
      rw [← MonoidHom.comp_apply, c.phiTop_comp_compare]
    rw [MonoidHom.mem_ker, ← h, c.compare_iPres p, phiTop_iTop]
  · intro hw
    have h : phiTop (G := G) c.basepoint (c.compare w) = 1 := by
      rw [← MonoidHom.comp_apply, c.phiTop_comp_compare]
      exact hw
    obtain ⟨p, hp⟩ := ker_le_range_iTop (G := G) c.basepoint h
    exact ⟨p, by rw [← c.psi_compare w, ← hp, iPres, MonoidHom.comp_apply]⟩

/-- **Brown's short exact sequence** `1 → π₁(X₁,v₀) → Γ → G → 1`, with `Γ` the group presented by
Brown's data.

This is Brown's theorem in the form used in [SC25]: `N = ker φ` *is* `π₁(X₁, v₀)`, so a
representation of the quotient can be transported to the fundamental group. -/
theorem brown_exact_sequence_pres (hconn : IsConnectedGraph X) :
    Function.Injective c.iPres ∧ c.iPres.range = (c.toBrownData.φ).ker ∧
      Function.Surjective c.toBrownData.φ := by
  refine ⟨c.iPres_injective, c.range_iPres_eq_ker_φ, ?_⟩
  intro g
  obtain ⟨γ, hγ⟩ := phiTop_surjective (G := G) c.basepoint hconn g
  refine ⟨c.psi γ, ?_⟩
  have h : phiTop (G := G) c.basepoint (c.compare (c.psi γ)) = c.toBrownData.φ (c.psi γ) := by
    rw [← MonoidHom.comp_apply, c.phiTop_comp_compare]
  rw [← h, c.compare_psi, hγ]
end IsGGraph.Choices
