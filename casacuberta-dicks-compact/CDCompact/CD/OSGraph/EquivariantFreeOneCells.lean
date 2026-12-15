/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.OSGraph.EquivariantFreeOneCellsExt
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.PathSquare
import CDCompact.Shared.AlgebraicTopology.FundamentalGroupoid.PathAlgebra

/-!
# Free `1`-cells: `XOS^{+J}` is unique up to `G`-homotopy equivalence

Let `A ⊆ C` and `A' ⊆ C'` be OS-like graphs
with free orbits of `1`-cells attached, indexed by the same `J` (`IsOSGraphPlus`), and let
`(φ, ψ, H, K)` be a `G`-homotopy equivalence `A ≃ A'`. Choose transversals `e_i`, `e'_i` of the
free cells indexed by a common type (`Transversal.ofOrbits`, `Transversal.reindex`), and paths
`u_i : φ(a_i) → a'_i`, `v_i : b'_i → φ(b_i)` in `A'` (path connected). Then

* `F` extends `φ` by `e_i ↦ u_i · e'_i · v_i` (`Fmap`);
* `G` extends `ψ` by `e'_i ↦ ψ(u_i)⁻¹ · H_{a_i} · e_i · H_{b_i}⁻¹ · ψ(v_i)⁻¹` (`Gmap`);
* `G ∘ F ≃ id` by free path algebra (`Path.Homotopic.trans_symm_trans_trans_cancel`) and the
  square lemma;
* `F ∘ G ≃ id` uses the naturality of `K` along `u_i`, `v_i` and the coherence
  `φ(H_a) ≃ K_{φ a}` rel endpoints (`Path.Homotopic.symm_trans_trans_of_square` and its mirror
  image).

The coherence holds automatically (`coherence`): both paths lie in `A'^{G_a}`, `G_a ≠ 1` since
`A` is a `(G, SLV ∖ {1})`-complex, and `A'^{G_a}` is contractible by universality, hence simply
connected.

Main result: `gHomotopyEquivalent_of_osGraphPlus`.

## Source

[SC25, Prop. 3.4], for `XOS` with free orbits of 1-cells indexed by an arbitrary type.
-/

open Set Topology Topology.RelCWComplex unitInterval

namespace CDCompact.Equivariant

/-! ### Coherence from universality -/

/-- **Coherence**: if every isotropy group of `B` lies in a family `𝓕` and `B'^K` is contractible
for all `K ∈ 𝓕`, then for a `G`-homotopy equivalence `(φ, ψ, H, K)` the paths `φ(H_a)` and `K_{φ a}` are
homotopic rel endpoints: both lie in the simply connected `B'^{G_a}`. -/
theorem coherence {G : Type} [Group G] {X X' : Type} [TopologicalSpace X] [TopologicalSpace X']
    {B : Set X} {B' : Set X'} [MulAction G B] [MulAction G B'] {𝓕 : Set (Subgroup G)}
    (hU : IsFComplex G B 𝓕) (hU' : ∀ S ∈ 𝓕, ContractibleSpace (fixedSet S B'))
    (φ : C(B, B')) (ψ : C(B', B)) (hφ : IsGMap G φ)
    (H : ContinuousMap.Homotopy (ψ.comp φ) (ContinuousMap.id B))
    (hH : ∀ t (g : G) a, H (t, g • a) = g • H (t, a))
    (K : ContinuousMap.Homotopy (φ.comp ψ) (ContinuousMap.id B'))
    (hK : ∀ t (g : G) b, K (t, g • b) = g • K (t, b)) (a : B) :
    ((H.evalAt a).map φ.continuous).Homotopic (K.evalAt (φ a)) := by
  set S := MulAction.stabilizer G a
  have hc : ContractibleSpace (fixedSet S B') := hU' S (hU a)
  let Y' : Set B' := fixedPts G S
  haveI : ContractibleSpace ↥(Subtype.val '' Y') := hc
  haveI : ContractibleSpace Y' := (IsEmbedding.subtypeVal.homeomorphImage Y').contractibleSpace
  apply homotopic_of_range_subset (Y' := Y')
  · intro s g hg
    show g • φ (H (s, a)) = φ (H (s, a))
    rw [← hφ, ← hH, MulAction.mem_stabilizer_iff.mp hg]
  · intro s g hg
    show g • K (s, φ a) = K (s, φ a)
    rw [← hK, ← hφ, MulAction.mem_stabilizer_iff.mp hg]

/-! ### The construction -/

/-- The data of a `G`-homotopy equivalence with chosen homotopies, plus the coherence of the
two homotopies at every point. -/
structure HEData (G : Type*) [Group G] (α β : Type*) [TopologicalSpace α] [TopologicalSpace β]
    [MulAction G α] [MulAction G β] where
  /-- The forward map `φ`. -/
  fwd : C(α, β)
  /-- The backward map `ψ`. -/
  bwd : C(β, α)
  isGMap_fwd : IsGMap G fwd
  isGMap_bwd : IsGMap G bwd
  /-- `H : ψ ∘ φ ≃ id`. -/
  H : ContinuousMap.Homotopy (bwd.comp fwd) (ContinuousMap.id α)
  hH : ∀ t (g : G) a, H (t, g • a) = g • H (t, a)
  /-- `K : φ ∘ ψ ≃ id`. -/
  K : ContinuousMap.Homotopy (fwd.comp bwd) (ContinuousMap.id β)
  hK : ∀ t (g : G) b, K (t, g • b) = g • K (t, b)
  hcoh : ∀ a, ((H.evalAt a).map fwd.continuous).Homotopic (K.evalAt (fwd a))

section Construction

variable {G : Type} [Group G] {J : Type}
  {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C] [MulAction G C]
  {A : CWComplex.Subcomplex C}
  {X' : Type} [TopologicalSpace X'] [T2Space X'] {C' : Set X'} [CWComplex C'] [MulAction G C']
  {A' : CWComplex.Subcomplex C'}

/-- The initial vertex of the representative edge `i`, as a point of `A`. -/
noncomputable def aPt {h : IsOSGraphPlus G C A J} {ι : Type} (T : Transversal h ι) (i : ι) :
    (A : Set X) := ⟨edgePath (T.rep i) 0, edgePath_zero_mem h _⟩

/-- The terminal vertex of the representative edge `i`, as a point of `A`. -/
noncomputable def bPt {h : IsOSGraphPlus G C A J} {ι : Type} (T : Transversal h ι) (i : ι) :
    (A : Set X) := ⟨edgePath (T.rep i) 1, edgePath_one_mem h _⟩

lemma eq_aPt {h : IsOSGraphPlus G C A J} {ι : Type} (T : Transversal h ι) {i : ι}
    {a : (A : Set X)} (ha : (a : X) = edgePath (T.rep i) 0) : a = aPt T i := Subtype.ext ha

lemma eq_bPt {h : IsOSGraphPlus G C A J} {ι : Type} (T : Transversal h ι) {i : ι}
    {a : (A : Set X)} (ha : (a : X) = edgePath (T.rep i) 1) : a = bPt T i := Subtype.ext ha

variable {h : IsOSGraphPlus G C A J} {h' : IsOSGraphPlus G C' A' J} {ι : Type}
  (T : Transversal h ι) (T' : Transversal h' ι)
  [MulAction G (A : Set X)] [MulAction G (A' : Set X')]
  (hAct : ∀ (g : G) (a : (A : Set X)), subToC A (g • a) = g • subToC A a)
  (hAct' : ∀ (g : G) (a : (A' : Set X')), subToC A' (g • a) = g • subToC A' a)
  (D : HEData G (A : Set X) (A' : Set X')) [PathConnectedSpace (A' : Set X')]

/-- The path `u_i : φ(a_i) → a'_i` in `A'`. -/
noncomputable def uPath (i : ι) : Path (D.fwd (aPt T i)) (aPt T' i) :=
  PathConnectedSpace.somePath _ _

/-- The path `v_i : b'_i → φ(b_i)` in `A'`. -/
noncomputable def vPath (i : ι) : Path (bPt T' i) (D.fwd (bPt T i)) :=
  PathConnectedSpace.somePath _ _

/-- The image of the edge `e_i` under `F`: `u_i · e'_i · v_i`. -/
noncomputable def fPath (i : ι) :
    Path (subIncl A' (D.fwd (aPt T i))) (subIncl A' (D.fwd (bPt T i))) :=
  ((uPath T T' D i).map (subIncl A').continuous).trans
    ((edgePathC (T'.rep i)).trans ((vPath T T' D i).map (subIncl A').continuous))

/-- The image of the edge `e'_i` under `G`: `ψ(u_i)⁻¹ · H_{a_i} · e_i · H_{b_i}⁻¹ · ψ(v_i)⁻¹`. -/
noncomputable def gPath (i : ι) :
    Path (subIncl A (D.bwd (aPt T' i))) (subIncl A (D.bwd (bPt T' i))) :=
  (((uPath T T' D i).map D.bwd.continuous).map (subIncl A).continuous).symm.trans
    (((D.H.evalAt (aPt T i)).map (subIncl A).continuous).trans
      ((edgePathC (T.rep i)).trans
        (((D.H.evalAt (bPt T i)).map (subIncl A).continuous).symm.trans
          (((vPath T T' D i).map D.bwd.continuous).map (subIncl A).continuous).symm)))

include hAct' in
lemma isGMap_inclFwd (g : G) (a : (A : Set X)) :
    ((subIncl A').comp D.fwd) (g • a) = g • ((subIncl A').comp D.fwd) a := by
  show subToC A' (D.fwd (g • a)) = g • subToC A' (D.fwd a)
  rw [D.isGMap_fwd, hAct']

include hAct in
lemma isGMap_inclBwd (g : G) (a : (A' : Set X')) :
    ((subIncl A).comp D.bwd) (g • a) = g • ((subIncl A).comp D.bwd) a := by
  show subToC A (D.bwd (g • a)) = g • subToC A (D.bwd a)
  rw [D.isGMap_bwd, hAct]

/-- `F : C → C'`, extending `φ`. -/
noncomputable def Fmap : C(C, C') :=
  extMap T hAct h'.adm.continuous_smul ((subIncl A').comp D.fwd) (isGMap_inclFwd hAct' D)
    (fun i => (fPath T T' D i).toContinuousMap)
    (fun i a ha => by obtain rfl := eq_aPt T ha; exact (fPath T T' D i).source)
    (fun i a ha => by obtain rfl := eq_bPt T ha; exact (fPath T T' D i).target)

/-- `G : C' → C`, extending `ψ`. -/
noncomputable def Gmap : C(C', C) :=
  extMap T' hAct' h.adm.continuous_smul ((subIncl A).comp D.bwd) (isGMap_inclBwd hAct D)
    (fun i => (gPath T T' D i).toContinuousMap)
    (fun i a ha => by obtain rfl := eq_aPt T' ha; exact (gPath T T' D i).source)
    (fun i a ha => by obtain rfl := eq_bPt T' ha; exact (gPath T T' D i).target)

lemma Fmap_sub (a : (A : Set X)) : Fmap T T' hAct hAct' D (subToC A a) = subToC A' (D.fwd a) :=
  extMap_sub _ _ _ _ _ _ _ _ a

lemma Fmap_edge (i : ι) (t : I) : Fmap T T' hAct hAct' D (edgePt (T.rep i) t) = fPath T T' D i t :=
  extMap_edge _ _ _ _ _ _ _ _ i t

lemma Gmap_sub (a : (A' : Set X')) : Gmap T T' hAct hAct' D (subToC A' a) = subToC A (D.bwd a) :=
  extMap_sub _ _ _ _ _ _ _ _ a

lemma Gmap_edge (i : ι) (t : I) :
    Gmap T T' hAct hAct' D (edgePt (T'.rep i) t) = gPath T T' D i t :=
  extMap_edge _ _ _ _ _ _ _ _ i t

lemma isGMap_Fmap : IsGMap G (Fmap T T' hAct hAct' D) := isGMap_extMap _ _ _ _ _ _ _ _

lemma isGMap_Gmap : IsGMap G (Gmap T T' hAct hAct' D) := isGMap_extMap _ _ _ _ _ _ _ _

/-! #### `G ∘ F ≃ id` -/

/-- The bottom of the square for `G ∘ F` on the edge `e_i`: `ψ(u_i) · G(e'_i) · ψ(v_i)`. -/
noncomputable def bGF (i : ι) :
    Path (subIncl A (D.bwd (D.fwd (aPt T i)))) (subIncl A (D.bwd (D.fwd (bPt T i)))) :=
  (((uPath T T' D i).map D.bwd.continuous).map (subIncl A).continuous).trans
    ((gPath T T' D i).trans (((vPath T T' D i).map D.bwd.continuous).map (subIncl A).continuous))

theorem exists_sqGF (i : ι) : ∃ F : C(I × I, C), IsSquare F (bGF T T' D i)
    (edgePathC (T.rep i)) ((D.H.evalAt (aPt T i)).map (subIncl A).continuous)
    ((D.H.evalAt (bPt T i)).map (subIncl A).continuous) :=
  exists_isSquare_of_homotopic (Path.Homotopic.trans_symm_trans_trans_cancel _ _ _ _ _)

/-- The chosen square for `G ∘ F` on the edge `e_i`. -/
noncomputable def sqGF (i : ι) : C(I × I, C) := (exists_sqGF T T' D i).choose

lemma bGF_apply (i : ι) (t : I) :
    bGF T T' D i t = Gmap T T' hAct hAct' D (Fmap T T' hAct hAct' D (edgePt (T.rep i) t)) := by
  rw [Fmap_edge]
  refine (Path.apply_trans_eq _ (fun s => ?_)
    (Path.apply_trans_eq _ (fun s => ?_) (fun s => ?_)) t).symm
  · exact Gmap_sub T T' hAct hAct' D _
  · exact Gmap_edge T T' hAct hAct' D i s
  · exact Gmap_sub T T' hAct hAct' D _

/-- **`G ∘ F ≃ id`**. -/
noncomputable def homGF :
    GHomotopy G ((Gmap T T' hAct hAct' D).comp (Fmap T T' hAct hAct' D)) (ContinuousMap.id C) :=
  extHomotopy T hAct h.adm.continuous_smul _ _
    ((isGMap_Gmap T T' hAct hAct' D).comp (isGMap_Fmap T T' hAct hAct' D)) (IsGMap.id G)
    (fun p => subIncl A (D.H p)) ((subIncl A).continuous.comp D.H.continuous)
    (fun z g a => by
      show subToC A (D.H (z, g • a)) = g • subToC A (D.H (z, a))
      rw [D.hH, hAct])
    (fun a => by
      show subToC A (D.H (0, a)) = Gmap T T' hAct hAct' D (Fmap T T' hAct hAct' D (subToC A a))
      rw [Fmap_sub, Gmap_sub, D.H.apply_zero]; rfl)
    (fun a => by
      show subToC A (D.H (1, a)) = subToC A a
      rw [D.H.apply_one]; rfl)
    (fun i p => sqGF T T' D i (p.2, p.1))
    (fun i => (sqGF T T' D i).continuous.comp continuous_swap)
    (fun i z a ha => by
      obtain rfl := eq_aPt T ha
      exact (exists_sqGF T T' D i).choose_spec.2.2.1 z)
    (fun i z a ha => by
      obtain rfl := eq_bPt T ha
      exact (exists_sqGF T T' D i).choose_spec.2.2.2 z)
    (fun i t => by
      show sqGF T T' D i (t, 0) = _
      rw [sqGF, (exists_sqGF T T' D i).choose_spec.1 t]
      exact bGF_apply T T' hAct hAct' D i t)
    (fun i t => by
      show sqGF T T' D i (t, 1) = _
      rw [sqGF, (exists_sqGF T T' D i).choose_spec.2.1 t]
      rfl)

/-! #### `F ∘ G ≃ id` -/

/-- The bottom of the square for `F ∘ G` on the edge `e'_i`:
`φψ(u_i)⁻¹ · φ(H_{a_i}) · F(e_i) · φ(H_{b_i})⁻¹ · φψ(v_i)⁻¹`. -/
noncomputable def bFG (i : ι) :
    Path (subIncl A' (D.fwd (D.bwd (aPt T' i)))) (subIncl A' (D.fwd (D.bwd (bPt T' i)))) :=
  ((((uPath T T' D i).map D.bwd.continuous).map D.fwd.continuous).map
      (subIncl A').continuous).symm.trans
    ((((D.H.evalAt (aPt T i)).map D.fwd.continuous).map (subIncl A').continuous).trans
      ((fPath T T' D i).trans
        ((((D.H.evalAt (bPt T i)).map D.fwd.continuous).map (subIncl A').continuous).symm.trans
          ((((vPath T T' D i).map D.bwd.continuous).map D.fwd.continuous).map
            (subIncl A').continuous).symm)))

omit [PathConnectedSpace (A' : Set X')] in
lemma natural_K {x y : (A' : Set X')} (p : Path x y) :
    (((p.map D.bwd.continuous).map D.fwd.continuous).trans (D.K.evalAt y)).Homotopic
      ((D.K.evalAt x).trans p) := by
  have h := homotopic_map_trans_evalAt D.K p
  have e1 : (p.map D.bwd.continuous).map D.fwd.continuous = p.map (D.fwd.comp D.bwd).continuous := by
    ext; rfl
  have e2 : p.map (ContinuousMap.id (A' : Set X')).continuous = p := by ext; rfl
  rw [e1]
  rw [e2] at h
  exact h

theorem exists_sqFG (i : ι) : ∃ F : C(I × I, C'), IsSquare F (bFG T T' D i)
    (edgePathC (T'.rep i)) ((D.K.evalAt (aPt T' i)).map (subIncl A').continuous)
    ((D.K.evalAt (bPt T' i)).map (subIncl A').continuous) := by
  refine exists_isSquare_of_homotopic
    (Path.Homotopic.symm_trans_trans_trans_symm_of_homotopic _ _ _ _ _ _ _ _ _ ?_ ?_)
  · exact Path.Homotopic.symm_trans_trans_of_square_map (subIncl A') _ _ _ _ _
      (natural_K D (uPath T T' D i)) (D.hcoh (aPt T i))
  · exact Path.Homotopic.trans_symm_trans_symm_of_square_map (subIncl A') _ _ _ _ _
      (natural_K D (vPath T T' D i)) (D.hcoh (bPt T i))

/-- The chosen square for `F ∘ G` on the edge `e'_i`. -/
noncomputable def sqFG (i : ι) : C(I × I, C') := (exists_sqFG T T' D i).choose

lemma bFG_apply (i : ι) (t : I) :
    bFG T T' D i t = Fmap T T' hAct hAct' D (Gmap T T' hAct hAct' D (edgePt (T'.rep i) t)) := by
  rw [Gmap_edge]
  refine (Path.apply_trans_eq _ (Path.apply_symm_eq _ fun s => ?_)
    (Path.apply_trans_eq _ (fun s => ?_)
      (Path.apply_trans_eq _ (fun s => ?_)
        (Path.apply_trans_eq _ (Path.apply_symm_eq _ fun s => ?_)
          (Path.apply_symm_eq _ fun s => ?_)))) t).symm
  · exact Fmap_sub T T' hAct hAct' D _
  · exact Fmap_sub T T' hAct hAct' D _
  · exact Fmap_edge T T' hAct hAct' D i s
  · exact Fmap_sub T T' hAct hAct' D _
  · exact Fmap_sub T T' hAct hAct' D _

/-- **`F ∘ G ≃ id`**. -/
noncomputable def homFG :
    GHomotopy G ((Fmap T T' hAct hAct' D).comp (Gmap T T' hAct hAct' D)) (ContinuousMap.id C') :=
  extHomotopy T' hAct' h'.adm.continuous_smul _ _
    ((isGMap_Fmap T T' hAct hAct' D).comp (isGMap_Gmap T T' hAct hAct' D)) (IsGMap.id G)
    (fun p => subIncl A' (D.K p)) ((subIncl A').continuous.comp D.K.continuous)
    (fun z g a => by
      show subToC A' (D.K (z, g • a)) = g • subToC A' (D.K (z, a))
      rw [D.hK, hAct'])
    (fun a => by
      show subToC A' (D.K (0, a)) = Fmap T T' hAct hAct' D (Gmap T T' hAct hAct' D (subToC A' a))
      rw [Gmap_sub, Fmap_sub, D.K.apply_zero]; rfl)
    (fun a => by
      show subToC A' (D.K (1, a)) = subToC A' a
      rw [D.K.apply_one]; rfl)
    (fun i p => sqFG T T' D i (p.2, p.1))
    (fun i => (sqFG T T' D i).continuous.comp continuous_swap)
    (fun i z a ha => by
      obtain rfl := eq_aPt T' ha
      exact (exists_sqFG T T' D i).choose_spec.2.2.1 z)
    (fun i z a ha => by
      obtain rfl := eq_bPt T' ha
      exact (exists_sqFG T T' D i).choose_spec.2.2.2 z)
    (fun i t => by
      show sqFG T T' D i (t, 0) = _
      rw [sqFG, (exists_sqFG T T' D i).choose_spec.1 t]
      exact bFG_apply T T' hAct hAct' D i t)
    (fun i t => by
      show sqFG T T' D i (t, 1) = _
      rw [sqFG, (exists_sqFG T T' D i).choose_spec.2.1 t]
      rfl)

/-- **Free `1`-cell extension lemma**: a coherent `G`-homotopy equivalence `A ≃ A'` extends to a
`G`-homotopy equivalence `C ≃ C'` when the free cells are matched by transversals indexed by the
same type. -/
noncomputable def gEquivOfTransversal : GHomotopyEquiv G C C' where
  toFun := Fmap T T' hAct hAct' D
  invFun := Gmap T T' hAct hAct' D
  isGMap_toFun := isGMap_Fmap T T' hAct hAct' D
  isGMap_invFun := isGMap_Gmap T T' hAct hAct' D
  left_inv := ⟨homGF T T' hAct hAct' D⟩
  right_inv := ⟨homFG T T' hAct hAct' D⟩

end Construction

/-! ### Main theorem -/

/-- **[SC25, Prop. 3.4] for `XOS^{+J}`, relative form**: if `A ⊆ C` and `A' ⊆ C'` are OS-like
graphs with free orbits of `1`-cells indexed by the same `J` attached, then every
`G`-homotopy equivalence `A ≃ A'` yields a `G`-homotopy equivalence `C ≃ C'`. -/
theorem gHomotopyEquivalent_of_osGraphPlus {G : Type} [Group G] {J : Type}
    {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C] [MulAction G C]
    {A : CWComplex.Subcomplex C}
    {X' : Type} [TopologicalSpace X'] [T2Space X'] {C' : Set X'} [CWComplex C'] [MulAction G C']
    {A' : CWComplex.Subcomplex C'}
    (h : IsOSGraphPlus G C A J) (h' : IsOSGraphPlus G C' A' J)
    (e : @GHomotopyEquiv G _ (A : Set X) (A' : Set X') _ _ (subAction A h.invariant)
      (subAction A' h'.invariant)) :
    GHomotopyEquivalent G C C' := by
  letI := subAction A h.invariant
  letI := subAction A' h'.invariant
  obtain ⟨o⟩ := h.orbits
  obtain ⟨o'⟩ := h'.orbits
  have hA : IsOSGraphLike G (A : Set X) := h.osGraph
  have hA' : IsOSGraphLike G (A' : Set X') := h'.osGraph
  haveI : PathConnectedSpace (A' : Set X') := hA'.conn
  let H := e.left_inv.some
  let K := e.right_inv.some
  let D : HEData G (A : Set X) (A' : Set X') :=
    { fwd := e.toFun
      bwd := e.invFun
      isGMap_fwd := e.isGMap_toFun
      isGMap_bwd := e.isGMap_invFun
      H := H.toHomotopy
      hH := H.map_smul
      K := K.toHomotopy
      hK := K.map_smul
      hcoh := coherence hA.universal.1 hA'.universal.2 e.toFun e.invFun e.isGMap_toFun
        H.toHomotopy H.map_smul K.toHomotopy K.map_smul }
  exact ⟨gEquivOfTransversal (Transversal.ofOrbits h)
    ((Transversal.ofOrbits h').reindex (o.trans o'.symm)) (fun _ _ => rfl) (fun _ _ => rfl) D⟩

end CDCompact.Equivariant
