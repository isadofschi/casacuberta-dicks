/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CasacubertaDicks.Comb.Homology
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import CDCompact.Shared.AlgebraicTopology.Homotopy.Aspherical
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Embedding
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Pi1
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Covering
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Main
import TauCeti.AlgebraicTopology.Singular.Contractible
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.Absolute
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.One.Basic
import TauCeti.AlgebraicTopology.Homotopy.Whitehead
import TauCeti.Topology.CWComplex.Classical.CWType
import TauCeti.Topology.Homotopy.HomotopyGroup.Covering

/-!
# Contractibility and asphericity of realizations

The realization `K.RC ⊆ K.RX` of a combinatorial complex `K` (`CDCompact.Comb.CombComplex.RC`)
is a CW complex of dimension `≤ 2`. Here we compare the combinatorial notions of contractibility
and asphericity with the topological ones.

* `isAsphericalSpace_of_isCoveringMap`: the total space of a covering of an aspherical space is
  aspherical, since a covering map induces isomorphisms `π_n(E, e) ≃* π_n(B, p e)` for `n ≥ 2`
  (TauCeti `IsCoveringMap.homotopyGroupPiMulEquiv`).
* `contractibleSpace_RC`: a combinatorially contractible complex has contractible realization.
  The realization is simply connected (`CDCompact.Bridge.simplyConnectedSpace_RC_iff`) and acyclic
  (`CDCompact.Comb.CombComplex.isAcyclic_RC_iff`), so all homotopy groups vanish by the Hurewicz
  theorem (induction on the degree); Whitehead's theorem (TauCeti
  `contractibleSpace_of_subsingleton_homotopyGroup`) then gives contractibility.
* `aspherical_of_space`: a connected combinatorial complex with aspherical realization is
  aspherical. For a universal cover `p : K' → K`, `K'.RX` covers `K.RX`
  (`CDCompact.Bridge.CovTri.isCoveringMap_RX`), so it is aspherical; it is simply connected, so by
  Hurewicz all its reduced homology vanishes; hence `K'` is acyclic and `H₂(K') = 0`.
-/

namespace CasacubertaDicks.Realization

/-! ### Asphericity lifts along covering maps -/

section Covering

open CDCompact

variable {E B : Type} [TopologicalSpace E] [TopologicalSpace B] {p : E → B}

/-- `π_n(E, e) ≃* π_n(B, p e)` for `n ≥ 2` along a covering map, in `HomotopyGroup.Pi` form. -/
lemma subsingleton_pi_iff_of_isCoveringMap (hp : IsCoveringMap p) (e : E) (n : ℕ) :
    Subsingleton (HomotopyGroup.Pi (n + 2) E e) ↔
      Subsingleton (HomotopyGroup.Pi (n + 2) B (p e)) :=
  (hp.homotopyGroupPiMulEquiv e n).toEquiv.subsingleton_congr

/-- The total space of a covering of an aspherical space is aspherical. No connectivity or
surjectivity hypotheses are needed. -/
theorem isAsphericalSpace_of_isCoveringMap (hp : IsCoveringMap p) (hB : IsAsphericalSpace B) :
    IsAsphericalSpace E := by
  intro n e hn
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
  exact (subsingleton_pi_iff_of_isCoveringMap hp e m).2 (hB (m + 2) (p e) hn)

end Covering

end CasacubertaDicks.Realization

open Set Topology CategoryTheory TauCeti AlgebraicTopology CDCompact CDCompact.Comb
  CDCompact.Comb.CombComplex CDCompact.Bridge

noncomputable section

namespace CasacubertaDicks.Realization

/-! ### Hurewicz consequences for simply connected spaces -/

section Hurewicz

variable {Y : Type} [TopologicalSpace Y]

lemma subsingleton_pi_lt_two [SimplyConnectedSpace Y] (y : Y) :
    ∀ k < 2, Subsingleton (HomotopyGroup (Fin k) Y y)
  | 0, _ => HomotopyGroup.pi0EquivZerothHomotopy.subsingleton
  | 1, _ => HomotopyGroup.pi1EquivFundamentalGroup.subsingleton

/-- Simply connected, `Hₙ₊₂ = 0` for all `n` ⇒ all homotopy groups vanish. -/
lemma subsingleton_pi_of_homology [SimplyConnectedSpace Y] (y : Y)
    (hH : ∀ n : ℕ, Subsingleton
      (((singularHomologyFunctor (ModuleCat.{0} ℤ) (n + 2)).obj (ModuleCat.of ℤ ℤ)).obj
        (TopCat.of Y))) :
    ∀ k, Subsingleton (HomotopyGroup (Fin k) Y y) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, ih with
    | 0, _ => exact subsingleton_pi_lt_two y 0 (by omega)
    | 1, _ => exact subsingleton_pi_lt_two y 1 (by omega)
    | n + 2, ih =>
      have := hH n
      exact (Additive.ofMul.trans (HomotopyGroup.hurewiczAddEquiv (fun j hj => ih j hj)).toEquiv).subsingleton

/-- All homotopy groups vanish ⇒ `Hₙ₊₂ = 0` for all `n`. -/
lemma subsingleton_homology_of_pi (y : Y) (hπ : ∀ k, Subsingleton (HomotopyGroup (Fin k) Y y))
    (n : ℕ) : Subsingleton
      (((singularHomologyFunctor (ModuleCat.{0} ℤ) (n + 2)).obj (ModuleCat.of ℤ ℤ)).obj
        (TopCat.of Y)) := by
  have := hπ (n + 2)
  exact (Additive.ofMul.trans
    (HomotopyGroup.hurewiczAddEquiv (fun j _ => hπ j)).toEquiv).symm.subsingleton

lemma subsingleton_H1 [SimplyConnectedSpace Y] :
    Subsingleton (((singularHomologyFunctor (ModuleCat.{0} ℤ) 1).obj (ModuleCat.of ℤ ℤ)).obj
        (TopCat.of Y)) := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  have : PathConnectedSpace (TopCat.of Y) := (inferInstance : PathConnectedSpace Y)
  have : Subsingleton (Group.Abelianization (FundamentalGroup (TopCat.of Y) y)) :=
    (Group.Abelianization.surjective_of (FundamentalGroup (TopCat.of Y) y)).subsingleton
  have : Subsingleton (Additive (Group.Abelianization (FundamentalGroup (TopCat.of Y) y))) :=
    (Additive.toMul : Additive (Group.Abelianization (FundamentalGroup (TopCat.of Y) y)) ≃ _).subsingleton
  exact (HurewiczOne.hurewiczHomologyAddEquiv (X := TopCat.of Y) y (.refl ℤ)).symm.toEquiv.subsingleton

end Hurewicz

/-- A simply connected subset of a space all of whose homotopy groups in degree `≥ 2` vanish is
acyclic. -/
lemma isAcyclic_of_simplyConnected_of_aspherical {X : Type} [TopologicalSpace X] (S : Set X)
    [SimplyConnectedSpace S] (hA : IsAsphericalSpace S) : IsAcyclic S := by
  obtain ⟨y⟩ := (inferInstance : Nonempty S)
  have hπ : ∀ k, Subsingleton (HomotopyGroup (Fin k) S y) := fun k =>
    if hk : k < 2 then subsingleton_pi_lt_two y k hk else hA k y (by omega)
  refine ⟨⟨y.1, y.2⟩, fun q => ?_⟩
  match q with
  | 0 =>
    have : PathConnectedSpace (TopCat.of S) := (inferInstance : PathConnectedSpace S)
    exact (ModuleCat.isZero_iff_subsingleton).1
      (isZero_reducedSingularHomologyFunctor_zero (ModuleCat.of ℤ ℤ) (TopCat.of S))
  | 1 => exact subsingleton_H1 (Y := S)
  | n + 2 => exact subsingleton_homology_of_pi y hπ n

/-! ### Contractibility -/

/-- A combinatorially contractible complex has contractible realization. -/
theorem contractibleSpace_RC {G : Type} [Group G] (C : CombComplex G)
    (hC : CDCompact.Comb.Contractible C) : ContractibleSpace (C.RC : Set C.RX) := by
  have : SimplyConnectedSpace (C.RC : Set C.RX) := (simplyConnectedSpace_RC_iff C).2 hC.1
  have hA : IsAcyclic (C.RC : Set C.RX) := isAcyclic_RC_iff.2 hC.2
  obtain ⟨y⟩ := (inferInstance : Nonempty (C.RC : Set C.RX))
  have hπ := subsingleton_pi_of_homology y (fun n => hA.2 (n + 2))
  exact TauCeti.contractibleSpace_of_subsingleton_homotopyGroup y fun n => hπ (n + 1)

/-! ### Asphericity -/

/-- A connected combinatorial complex whose realization is aspherical is aspherical. -/
theorem aspherical_of_space {G : Type} [Group G] (K : CombComplex G)
    (hK : CDCompact.Comb.Connected K) (hA : IsAsphericalSpace K.RX) :
    CDCompact.Comb.Aspherical K := by
  refine ⟨hK, fun Γ _ K' p hp => ?_⟩
  obtain ⟨f, hf, -⟩ := CovTri.isCoveringMap_RX hp.1
  have hA' : IsAsphericalSpace K'.RX := isAsphericalSpace_of_isCoveringMap hf hA
  have hA'' : IsAsphericalSpace (K'.RC : Set K'.RX) :=
    (isAsphericalSpace_congr (Homeomorph.Set.univ K'.RX)).2 hA'
  have : SimplyConnectedSpace (K'.RC : Set K'.RX) := (simplyConnectedSpace_RC_iff K').2 hp.2
  exact CasacubertaDicks.Comb.h2Zero_of_acyclic (isAcyclic_RC_iff.1
    (isAcyclic_of_simplyConnected_of_aspherical (K'.RC : Set K'.RX) hA''))

end CasacubertaDicks.Realization

end
