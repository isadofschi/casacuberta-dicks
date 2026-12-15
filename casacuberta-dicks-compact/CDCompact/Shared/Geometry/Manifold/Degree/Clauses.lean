/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Manifold.Degree.Statement
import CDCompact.Shared.Geometry.Manifold.Degree.InteriorModel
import CDCompact.Shared.Geometry.Manifold.Degree.Transport
import TauCeti.Geometry.Manifold.Degree.Homological
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Degree
import TauCeti.Geometry.Manifold.Sard.EqualDimension
import TauCeti.Geometry.Manifold.RegularValue.Fibre

/-!
# The degree clauses from TauCeti

We prove `degreeRegularValue`, `degreeHomotopyInvariant` and `degreeComp` (the properties of
`mappingDegree`, `Degree/Statement.lean`) for arbitrary models with corners.

Route: a boundaryless manifold `M` on `(E, H, I)` of dimension `n = k + 1` is diffeomorphic to its
copy `InteriorModel I L M` modelled on `𝓘(ℝ, EuclideanSpace ℝ (Fin n))` (`toE`). Orientations,
regular values and fibre counts transport along these diffeomorphisms (`Degree/Transport.lean`).
On the copies TauCeti identifies the fibre count over any regular value with the homological
degree of the (proper) map (`Manifold.Orientation.degree_toHomologicalOrientation`), which is
homotopy invariant and multiplicative. Sard (`dense_isRegularValue`) rules out the junk branch of
`mappingDegree`. Dimension `0` is handled directly: a connected `0`-manifold is a point.
-/

open Set Function Module
open scoped Manifold ContDiff
open TauCeti TauCeti.Manifold.Orientation

namespace CDCompact.Degree

noncomputable section

/-! ### Generalities -/

/-- A continuous linear identification of `E` with Euclidean space. -/
def eucL {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] {n : ℕ}
    (hE : finrank ℝ E = n) : E ≃L[ℝ] EuclideanSpace ℝ (Fin n) :=
  ContinuousLinearEquiv.ofFinrankEq (hE.trans finrank_euclideanSpace_fin.symm)

theorem card_fin_eq_finrank_euc (n : ℕ) :
    Fintype.card (Fin n) = finrank ℝ (EuclideanSpace ℝ (Fin n)) := by simp

section Dim0

variable {E' H' N : Type} [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E']
  [TopologicalSpace H'] {J : ModelWithCorners ℝ E' H'} [TopologicalSpace N] [ChartedSpace H' N]

/-- A connected `0`-dimensional Hausdorff manifold is a point. -/
theorem subsingleton_of_finrank_zero (J : ModelWithCorners ℝ E' H') [T2Space N] [ConnectedSpace N]
    (h : finrank ℝ E' = 0) : Subsingleton N := by
  haveI : Subsingleton E' := Module.finrank_zero_iff.1 h
  haveI : Subsingleton H' := J.leftInverse.injective.subsingleton
  refine ⟨fun a b => ?_⟩
  have hsrc : (chartAt H' a).source = {a} := by
    ext z
    constructor
    · intro hz
      exact (chartAt H' a).injOn hz (mem_chart_source H' a) (Subsingleton.elim _ _)
    · intro hz
      rw [mem_singleton_iff.1 hz]
      exact mem_chart_source H' a
  have hcl : IsClopen ({a} : Set N) := ⟨isClosed_singleton, hsrc ▸ (chartAt H' a).open_source⟩
  have hu := hcl.eq_univ ⟨a, rfl⟩
  have hb : b ∈ ({a} : Set N) := hu ▸ mem_univ b
  exact (mem_singleton_iff.1 hb).symm

/-- In target dimension `0` every value is regular. -/
theorem isRegularValue_of_finrank_zero {E H M : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [TopologicalSpace M] [ChartedSpace H M]
    (h : finrank ℝ E' = 0) (f : M → N) (y : N) : IsRegularValue I J f y := by
  intro x _
  haveI : Subsingleton E' := Module.finrank_zero_iff.1 h
  haveI : Subsingleton (TangentSpace J (f x)) := ‹Subsingleton E'›
  exact Function.surjective_to_subsingleton _

end Dim0

/-! ### The standing setting -/

variable {n : ℕ}
  {E H M : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M] [BoundarylessManifold I M]
  {E' H' N : Type} [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E']
  [TopologicalSpace H'] {J : ModelWithCorners ℝ E' H'}
  [TopologicalSpace N] [ChartedSpace H' N] [IsManifold J ∞ N] [T2Space N]
  [BoundarylessManifold J N]

variable (I M) in
/-- The diffeomorphism to the Euclidean self-modelled copy. -/
def toE (hE : finrank ℝ E = n) :
    M ≃ₘ⟮I, 𝓘(ℝ, EuclideanSpace ℝ (Fin n))⟯ InteriorModel I (eucL hE) M :=
  InteriorModel.diffeomorph I (eucL hE) ∞

/-- The transported orientation on the copy. -/
def tOr (hE : finrank ℝ E = n) (o : Manifold.Orientation I M (Fin n)) :
    Manifold.Orientation 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) (InteriorModel I (eucL hE) M) (Fin n) :=
  pullOr o (toE M I hE).symm (card_fin_eq_finrank_euc n)

/-- The transported map between the copies. -/
def tMap (hE : finrank ℝ E = n) (hE' : finrank ℝ E' = n) (f : M → N) (hf : Continuous f) :
    C(InteriorModel I (eucL hE) M, InteriorModel J (eucL hE') N) :=
  (⟨toE N J hE', (toE N J hE').continuous⟩ : C(N, InteriorModel J (eucL hE') N)).comp
    ((⟨f, hf⟩ : C(M, N)).comp ⟨(toE M I hE).symm, (toE M I hE).symm.continuous⟩)

/-- The homological degree of the transported map (dimension `k + 1`). -/
def hdeg {k : ℕ} (hE : finrank ℝ E = k + 1) (hE' : finrank ℝ E' = k + 1)
    (o : Manifold.Orientation I M (Fin (k + 1))) (o' : Manifold.Orientation J N (Fin (k + 1)))
    (f : M → N) (hf : Continuous f) : ℤ :=
  ((tOr hE o).toHomologicalOrientation finrank_euclideanSpace_fin).degree
    ((tOr hE' o').toHomologicalOrientation finrank_euclideanSpace_fin) finrank_euclideanSpace_fin
    (tMap hE hE' f hf)

/-- **Key identity**: the signed count over any regular value is the homological degree of the
transported map. -/
theorem degreeAt_eq_hdeg [CompactSpace M] [ConnectedSpace N] {k : ℕ}
    (hE : finrank ℝ E = k + 1) (hE' : finrank ℝ E' = k + 1)
    (o : Manifold.Orientation I M (Fin (k + 1))) (o' : Manifold.Orientation J N (Fin (k + 1)))
    (f : M → N) (hf : ContMDiff I J ∞ f) {y : N} (hy : IsRegularValue I J f y) :
    degreeAtRegularValue o o' f y = hdeg hE hE' o o' f hf.continuous := by
  rw [← degreeAtRegularValue_transport o o' (toE M I hE).symm (toE N J hE')
    (card_fin_eq_finrank_euc _) (card_fin_eq_finrank_euc _) (hf.mdifferentiable (by simp)) y]
  have hy' : IsRegularValue 𝓘(ℝ, EuclideanSpace ℝ (Fin (k + 1)))
      𝓘(ℝ, EuclideanSpace ℝ (Fin (k + 1))) (tMap hE hE' f hf.continuous) (toE N J hE' y) :=
    (isRegularValue_transport (toE M I hE).symm (toE N J hE') f y).2 hy
  exact (degree_toHomologicalOrientation finrank_euclideanSpace_fin finrank_euclideanSpace_fin
    (tOr hE o) (tOr hE' o')
    (f := tMap hE hE' f hf.continuous) (tMap hE hE' f hf.continuous).continuous.isProperMap
    hy').symm

/-- Sard: a smooth map from a compact manifold to a nonempty one of the same dimension has a
regular value. -/
theorem exists_isRegularValue [CompactSpace M] [Nonempty N] {f : M → N} (hf : ContMDiff I J ∞ f)
    (hdim : finrank ℝ E = finrank ℝ E') : ∃ y, IsRegularValue I J f y :=
  (dense_isRegularValue hdim (hf.mdifferentiable (by simp))).nonempty

/-- `degreeRegularValue`, in the standing setting. -/
theorem mappingDegree_eq_of_isRegularValue [CompactSpace M] [ConnectedSpace N]
    (hE : finrank ℝ E = n) (hE' : finrank ℝ E' = n)
    (o : Manifold.Orientation I M (Fin n)) (o' : Manifold.Orientation J N (Fin n))
    (f : M → N) (hf : ContMDiff I J ∞ f) {y : N} (hy : IsRegularValue I J f y) :
    mappingDegree o o' f = degreeAtRegularValue o o' f y := by
  rcases n with _ | k
  · haveI := subsingleton_of_finrank_zero (N := N) J hE'
    unfold mappingDegree
    split_ifs with h
    · rw [Subsingleton.elim h.choose y]
    · exact absurd ⟨y, hy⟩ h
  · have h : ∃ y, IsRegularValue I J f y := ⟨y, hy⟩
    unfold mappingDegree
    rw [dif_pos h, degreeAt_eq_hdeg hE hE' o o' f hf h.choose_spec,
      degreeAt_eq_hdeg hE hE' o o' f hf hy]

theorem mappingDegree_eq_hdeg [CompactSpace M] [ConnectedSpace N] {k : ℕ}
    (hE : finrank ℝ E = k + 1) (hE' : finrank ℝ E' = k + 1)
    (o : Manifold.Orientation I M (Fin (k + 1))) (o' : Manifold.Orientation J N (Fin (k + 1)))
    (f : M → N) (hf : ContMDiff I J ∞ f) :
    mappingDegree o o' f = hdeg hE hE' o o' f hf.continuous := by
  obtain ⟨y, hy⟩ := exists_isRegularValue hf (hE.trans hE'.symm)
  rw [mappingDegree_eq_of_isRegularValue hE hE' o o' f hf hy, degreeAt_eq_hdeg hE hE' o o' f hf hy]

/-- `degreeHomotopyInvariant`, in the standing setting. -/
theorem mappingDegree_eq_of_homotopic [CompactSpace M] [ConnectedSpace N]
    (hE : finrank ℝ E = n) (hE' : finrank ℝ E' = n)
    (o : Manifold.Orientation I M (Fin n)) (o' : Manifold.Orientation J N (Fin n))
    (f g : M → N) (hf : ContMDiff I J ∞ f) (hg : ContMDiff I J ∞ g)
    (hfg : ContinuousMap.Homotopic ⟨f, hf.continuous⟩ ⟨g, hg.continuous⟩) :
    mappingDegree o o' f = mappingDegree o o' g := by
  rcases n with _ | k
  · haveI := subsingleton_of_finrank_zero (N := N) J hE'
    have e : f = g := funext fun _ => Subsingleton.elim _ _
    subst e
    rfl
  · rw [mappingDegree_eq_hdeg hE hE' o o' f hf, mappingDegree_eq_hdeg hE hE' o o' g hg]
    have hh : ContinuousMap.Homotopic (tMap (I := I) (J := J) hE hE' f hf.continuous)
        (tMap (I := I) (J := J) hE hE' g hg.continuous) :=
      (ContinuousMap.Homotopic.refl _).comp (hfg.comp (ContinuousMap.Homotopic.refl _))
    obtain ⟨Hm⟩ := hh
    unfold hdeg
    exact HomologicalOrientation.degree_eq_of_homotopy _ _ finrank_euclideanSpace_fin
      finrank_euclideanSpace_fin Hm Hm.continuous.isProperMap

section Comp

variable {E'' H'' P : Type} [NormedAddCommGroup E''] [NormedSpace ℝ E''] [FiniteDimensional ℝ E'']
  [TopologicalSpace H''] {K : ModelWithCorners ℝ E'' H''}
  [TopologicalSpace P] [ChartedSpace H'' P] [IsManifold K ∞ P] [T2Space P]
  [BoundarylessManifold K P]

theorem tMap_comp (hE : finrank ℝ E = n) (hE' : finrank ℝ E' = n) (hE'' : finrank ℝ E'' = n)
    (f : M → N) (h : N → P) (hf : Continuous f) (hh : Continuous h) :
    tMap (I := I) (J := K) hE hE'' (h ∘ f) (hh.comp hf) =
      (tMap (I := J) (J := K) hE' hE'' h hh).comp (tMap (I := I) (J := J) hE hE' f hf) := by
  ext x
  change toE P K hE'' (h (f ((toE M I hE).symm x))) =
    toE P K hE'' (h ((toE N J hE').symm (toE N J hE' (f ((toE M I hE).symm x)))))
  rw [Diffeomorph.symm_apply_apply]

/-- `degreeComp`, in the standing setting. -/
theorem mappingDegree_comp [CompactSpace M] [CompactSpace N] [ConnectedSpace N] [ConnectedSpace P]
    (hE : finrank ℝ E = n) (hE' : finrank ℝ E' = n) (hE'' : finrank ℝ E'' = n)
    (o : Manifold.Orientation I M (Fin n)) (o' : Manifold.Orientation J N (Fin n))
    (o'' : Manifold.Orientation K P (Fin n)) (f : M → N) (h : N → P)
    (hf : ContMDiff I J ∞ f) (hh : ContMDiff J K ∞ h) :
    mappingDegree o o'' (h ∘ f) = mappingDegree o' o'' h * mappingDegree o o' f := by
  rcases n with _ | k
  · haveI := subsingleton_of_finrank_zero (N := N) J hE'
    haveI := subsingleton_of_finrank_zero (N := P) K hE''
    obtain ⟨y0⟩ : Nonempty N := inferInstance
    have hS : f ⁻¹' {y0} = univ := eq_univ_of_forall fun x => Subsingleton.elim _ _
    have hS' : (h ∘ f) ⁻¹' {h y0} = univ := eq_univ_of_forall fun x => Subsingleton.elim _ _
    have hT : h ⁻¹' {h y0} = {y0} := by
      ext y
      simp only [mem_preimage, mem_singleton_iff]
      exact ⟨fun _ => Subsingleton.elim _ _, fun e => by rw [e]⟩
    have hfin : (univ : Set M).Finite := hS ▸ IsRegularValue.finite_preimage
      (hE.trans hE'.symm) hf.continuous (isRegularValue_of_finrank_zero (I := I) (J := J) hE' f y0)
    rw [mappingDegree_eq_of_isRegularValue hE hE'' o o'' (h ∘ f) (hh.comp hf)
        (isRegularValue_of_finrank_zero (I := I) (J := K) hE'' (h ∘ f) (h y0)),
      mappingDegree_eq_of_isRegularValue hE' hE'' o' o'' h hh
        (isRegularValue_of_finrank_zero (I := J) (J := K) hE'' h (h y0)),
      mappingDegree_eq_of_isRegularValue hE hE' o o' f hf
        (isRegularValue_of_finrank_zero (I := I) (J := J) hE' f y0)]
    unfold degreeAtRegularValue
    rw [hS, hS', hT, finsum_mem_singleton, mul_finsum_mem' _ _ hfin]
    refine finsum_mem_congr rfl fun x _ => ?_
    rw [orientationSign_comp (o' := o') (g := h) (f := f) (hh.mdifferentiable (by simp) (f x))
      (hf.mdifferentiable (by simp) x), Subsingleton.elim (f x) y0]
  · rw [mappingDegree_eq_hdeg hE hE'' o o'' (h ∘ f) (hh.comp hf),
      mappingDegree_eq_hdeg hE' hE'' o' o'' h hh, mappingDegree_eq_hdeg hE hE' o o' f hf]
    unfold hdeg
    rw [tMap_comp (I := I) (J := J) (K := K) hE hE' hE'' f h hf.continuous hh.continuous]
    exact HomologicalOrientation.degree_comp _ _ _ finrank_euclideanSpace_fin
      finrank_euclideanSpace_fin finrank_euclideanSpace_fin
      (tMap hE' hE'' h hh.continuous).continuous.isProperMap
      (tMap hE hE' f hf.continuous).continuous.isProperMap

end Comp

end

/-! ### The three clauses -/

/-- **Independence of the regular value**: the degree of a smooth map from a compact manifold to a
connected one of the same dimension is the signed count over any regular value. -/
theorem degreeRegularValue :
    ∀ (n : ℕ)
      (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
      (H : Type) [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
      (M : Type) [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
      [CompactSpace M] [BoundarylessManifold I M]
      (E' : Type) [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E']
      (H' : Type) [TopologicalSpace H'] (J : ModelWithCorners ℝ E' H')
      (N : Type) [TopologicalSpace N] [ChartedSpace H' N] [IsManifold J ∞ N] [T2Space N]
      [ConnectedSpace N] [BoundarylessManifold J N],
      Module.finrank ℝ E = n → Module.finrank ℝ E' = n →
      ∀ (o : Manifold.Orientation I M (Fin n)) (o' : Manifold.Orientation J N (Fin n))
        (f : M → N),
        ContMDiff I J ∞ f → ∀ y, IsRegularValue I J f y →
          mappingDegree o o' f = degreeAtRegularValue o o' f y := by
  intro n E _ _ _ H _ I M _ _ _ _ _ _ E' _ _ _ H' _ J N _ _ _ _ _ _ hE hE' o o' f hf y hy
  exact mappingDegree_eq_of_isRegularValue hE hE' o o' f hf hy

/-- **Homotopy invariance**: smooth maps that are continuously homotopic have the same degree. -/
theorem degreeHomotopyInvariant :
    ∀ (n : ℕ)
      (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
      (H : Type) [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
      (M : Type) [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
      [CompactSpace M] [BoundarylessManifold I M]
      (E' : Type) [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E']
      (H' : Type) [TopologicalSpace H'] (J : ModelWithCorners ℝ E' H')
      (N : Type) [TopologicalSpace N] [ChartedSpace H' N] [IsManifold J ∞ N] [T2Space N]
      [ConnectedSpace N] [BoundarylessManifold J N],
      Module.finrank ℝ E = n → Module.finrank ℝ E' = n →
      ∀ (o : Manifold.Orientation I M (Fin n)) (o' : Manifold.Orientation J N (Fin n))
        (f g : M → N) (hf : ContMDiff I J ∞ f) (hg : ContMDiff I J ∞ g),
        ContinuousMap.Homotopic ⟨f, hf.continuous⟩ ⟨g, hg.continuous⟩ →
          mappingDegree o o' f = mappingDegree o o' g := by
  intro n E _ _ _ H _ I M _ _ _ _ _ _ E' _ _ _ H' _ J N _ _ _ _ _ _ hE hE' o o' f g hf hg hfg
  exact mappingDegree_eq_of_homotopic hE hE' o o' f g hf hg hfg

/-- **Composition**: `deg (h ∘ f) = deg h · deg f` (the middle manifold compact and connected). -/
theorem degreeComp :
    ∀ (n : ℕ)
      (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
      (H : Type) [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
      (M : Type) [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
      [CompactSpace M] [BoundarylessManifold I M]
      (E' : Type) [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E']
      (H' : Type) [TopologicalSpace H'] (J : ModelWithCorners ℝ E' H')
      (N : Type) [TopologicalSpace N] [ChartedSpace H' N] [IsManifold J ∞ N] [T2Space N]
      [CompactSpace N] [ConnectedSpace N] [BoundarylessManifold J N]
      (E'' : Type) [NormedAddCommGroup E''] [NormedSpace ℝ E''] [FiniteDimensional ℝ E'']
      (H'' : Type) [TopologicalSpace H''] (K : ModelWithCorners ℝ E'' H'')
      (P : Type) [TopologicalSpace P] [ChartedSpace H'' P] [IsManifold K ∞ P] [T2Space P]
      [ConnectedSpace P] [BoundarylessManifold K P],
      Module.finrank ℝ E = n → Module.finrank ℝ E' = n → Module.finrank ℝ E'' = n →
      ∀ (o : Manifold.Orientation I M (Fin n)) (o' : Manifold.Orientation J N (Fin n))
        (o'' : Manifold.Orientation K P (Fin n)) (f : M → N) (h : N → P),
        ContMDiff I J ∞ f → ContMDiff J K ∞ h →
        mappingDegree o o'' (h ∘ f) = mappingDegree o' o'' h * mappingDegree o o' f := by
  intro n E _ _ _ H _ I M _ _ _ _ _ _ E' _ _ _ H' _ J N _ _ _ _ _ _ _ E'' _ _ _ H'' _ K P
    _ _ _ _ _ _ hE hE' hE'' o o' o'' f h hf hh
  exact mappingDegree_comp hE hE' hE'' o o' o'' f h hf hh

end CDCompact.Degree
