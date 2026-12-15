/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.M5b
import CDCompact.OS.S1.Cor110
import CDCompact.OS.S2.Lemma23
import CDCompact.OS.S5.OrbitCW
import CDCompact.Shared.AlgebraicTopology.CWComplex.Basic

/-!
# Realizing combinatorial complexes; [OS02, Cor. 1.10]

* `PermEquiv C D`: an equivariant isomorphism of chain-level `G`-complexes (cellwise bijections
  commuting with the action and with `d`). It transfers isotropy (`PermEquiv.isFCx_iff`) and
  exactness of fixed parts (`PermEquiv.fixExact_iff`).
* `Realizes` (proved in `OS/Chain/CombRealization.lean`,
  `combRealization`): every finite combinatorial
  `G`-`2`-complex is realized by a finite `2`-dimensional admissible `G`-CW complex with equivariant
  characteristic maps, whose cellular chain complex inherits H-universality from `K.perm`
  (`Realizes`; an exact model `PermEquiv` to `K.perm` is one, `Realizes.of_permEquiv`). This is
  the presentation-complex construction (e.g. Geoghegan, *Topological methods in group theory*,
  §3.1; tom Dieck, *Transformation groups*, II.1). The weak form allows a subdivided model of `K`.
  `RealizesGen`/`combRealizationGen`: the same for complexes of any cardinality
  (no finite-cells clause).
* `isHUniversal_of_cellPerm`: H-universality of the cellular complex (chain level) gives
  topological H-universality, via cellular = singular homology (`exact_cd_iff`).
[OS02, Cor. 1.10] (`osCor110Chain`) is proved from these in `OS/Chain/CombRealization.lean`.

## References

* R. Geoghegan, *Topological methods in group theory*, Graduate Texts in Mathematics 243,
  Springer, 2008.
* T. tom Dieck, *Transformation groups*, de Gruyter Studies in Mathematics 8, de Gruyter, 1987.
-/

open Set Finsupp MulAction Topology Topology.RelCWComplex CDCompact.Smith
  CDCompact.Smith.PermComplex CDCompact.Comb CDCompact.Nerve

namespace CDCompact.OSChain

/-! ### Isomorphisms of chain-level `G`-complexes -/

/-- An equivariant isomorphism of chain-level `G`-complexes. -/
structure PermEquiv {G : Type} [Group G] (C D : PermComplex.{0} G ℤ) where
  e : ∀ n, C.S n ≃ D.S n
  smul : ∀ n (g : G) (s : C.S n), e n (g • s) = g • e n s
  comm : ∀ n (x : C.S (n + 1) →₀ ℤ), D.d n (mapDomain (e (n + 1)) x) = mapDomain (e n) (C.d n x)

namespace PermEquiv

variable {G : Type} [Group G] {C D : PermComplex.{0} G ℤ} (φ : PermEquiv C D)

include φ

lemma stabilizer_eq {n : ℕ} (s : C.S n) : stabilizer G (φ.e n s) = stabilizer G s := by
  ext g
  rw [mem_stabilizer_iff, mem_stabilizer_iff, ← φ.smul]
  exact (φ.e n).injective.eq_iff

lemma image_fixOf (K : Set G) (n : ℕ) : φ.e n '' C.FixOf K n = D.FixOf K n := by
  ext t
  constructor
  · rintro ⟨s, hs, rfl⟩ h hh
    rw [← φ.smul, hs h hh]
  · intro ht
    refine ⟨(φ.e n).symm t, fun h hh => (φ.e n).injective ?_, (φ.e n).apply_symm_apply t⟩
    rw [φ.smul, (φ.e n).apply_symm_apply, ht h hh]

/-- **Exactness of fixed parts transfers along an isomorphism.** -/
theorem fixExact_iff (K : Set G) : C.FixExact K ↔ D.FixExact K := by
  refine forall_congr' fun m => ?_
  rw [(exactAt_iff_of_injective (dA := C.d) (dB := D.d) (fun n => φ.e n)
    (fun n => (φ.e n).injective) φ.comm (fun n => C.FixOf K n) m)]
  simp only [image_fixOf]

/-- **Isotropy transfers along an isomorphism.** -/
theorem isFCx_iff (F : Set (Subgroup G)) : C.IsFCx F ↔ D.IsFCx F := by
  constructor
  · intro h n t
    have := h n ((φ.e (n + 2)).symm t)
    rwa [← φ.stabilizer_eq, (φ.e (n + 2)).apply_symm_apply] at this
  · intro h n s
    rw [← φ.stabilizer_eq]
    exact h n _

theorem hUniv_iff (F : Set (Subgroup G)) : C.HUniv F ↔ D.HUniv F :=
  and_congr (φ.isFCx_iff F) (forall₂_congr fun H _ => φ.fixExact_iff _)

end PermEquiv

/-! ### The realization box -/

/-- What a realization of `K` must provide: a `2`-dimensional
admissible `G`-CW complex with equivariant characteristic maps and finitely many cells, whose
cellular chain complex is H-universal for every family for which `K.perm` is. This is all the
consumers use; it allows a subdivided model of `K`. -/
def Realizes {G : Type} [Group G] (K : CombComplex G) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : CWComplex C)
    (_ : MulAction G C) (hadm : IsAdmissibleAction G C) (hc : CharEquivariant hadm),
    DimLE C 2 ∧ (∀ n, Finite (cell C n)) ∧
      ∀ F : Set (Subgroup G), K.perm.HUniv F → (cellPermComplex hadm ℤ hc).HUniv F

/-- An exact cellular model (an equivariant isomorphism of chain complexes) is a realization. -/
theorem Realizes.of_permEquiv {G : Type} [Group G] {K : CombComplex G}
    (hK : ∀ n, Finite (K.perm.S n)) {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X}
    [CWComplex C] [MulAction G C] (hadm : IsAdmissibleAction G C) (hc : CharEquivariant hadm)
    (hdim : DimLE C 2) (φ : PermEquiv (cellPermComplex hadm ℤ hc) K.perm) : Realizes K :=
  ⟨X, inferInstance, inferInstance, C, inferInstance, inferInstance, hadm, hc, hdim,
    fun n => by haveI := hK (n + 2); exact Finite.of_equiv _ (φ.e (n + 2)).symm,
    fun F hU => (φ.hUniv_iff F).mpr hU⟩

/-- **Realization, any cardinality**: `Realizes` without the finite-cells clause. A
`2`-dimensional admissible `G`-CW complex with equivariant characteristic maps whose cellular chain
complex is H-universal for every family for which `K.perm` is. -/
def RealizesGen {G : Type} [Group G] (K : CombComplex G) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : CWComplex C)
    (_ : MulAction G C) (hadm : IsAdmissibleAction G C) (hc : CharEquivariant hadm),
    DimLE C 2 ∧ ∀ F : Set (Subgroup G), K.perm.HUniv F → (cellPermComplex hadm ℤ hc).HUniv F

/-- A realization with finitely many cells is a realization. -/
theorem Realizes.gen {G : Type} [Group G] {K : CombComplex G} (h : Realizes K) : RealizesGen K := by
  obtain ⟨X, _, _, C, _, _, hadm, hc, hdim, -, hU⟩ := h
  exact ⟨X, inferInstance, inferInstance, C, inferInstance, inferInstance, hadm, hc, hdim, hU⟩

/-! ### From chain-level to topological H-universality -/

section Topo

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]
  {G : Type} [Group G] [MulAction G C] {hadm : IsAdmissibleAction G C} (hc : CharEquivariant hadm)

/-- **Chain-level H-universality of the cellular complex gives topological H-universality.** -/
theorem isHUniversal_of_cellPerm {F : Set (Subgroup G)}
    (hU : (cellPermComplex hadm ℤ hc).HUniv F) : IsHUniversal G C F := by
  refine ⟨fun x => ?_, fun H hH => isAcyclic_of_fixExact hc H (hU.2 H hH)⟩
  obtain ⟨n, i, hx⟩ := CWComplex.exists_openCell_of_mem x.2
  rw [← cellStab_eq_stabilizer hadm i hx]
  exact hU.1 n i

end Topo

end CDCompact.OSChain
