/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Bridge
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.One.Basic

/-!
# cellular `H₁` is the abelianized fundamental group

For a path-connected CW complex `Y` (any cardinality, any dimension) and a point `x : Y`, the
cellular `H₁` in `Smith.cd` coordinates,
`H1Cell Y = ker (cd Y ℤ 2) ⧸ range (cd Y ℤ 3)`,
is `ℤ`-linearly isomorphic to `Additive (Group.Abelianization (FundamentalGroup Y x))`
(`h1CellEquivAb`). Hence the two have the same `rank` and `finrank` (`rank_H1Cell`,
`finrank_H1Cell`).

Indexing (shifted, `CDCompact.Smith.cd`): `cd Y k (n + 2)` is the boundary of the `(n+1)`-cells,
so `cd Y ℤ 2 : (cell Y 1 →₀ ℤ) → (cell Y 0 →₀ ℤ)` and `cd Y ℤ 3 : (cell Y 2 →₀ ℤ) → (cell Y 1 →₀ ℤ)`.

The chain of isomorphisms:
* `Smith.cd_repr`: the basis coordinates intertwine `cd` with TauCeti's `cellularDifferential`;
* `ShortComplex.moduleCatHomologyIso`, `Smith.scIso`: explicit ker/range description of the
  cellular homology in degree `1`;
* `TauCeti.cellularSingularHomologyIsoOfCWComplex`: cellular = singular homology;
* `TauCeti.HurewiczOne.hurewiczHomologyAddEquiv`: `H₁^sing ≅ π₁^ab`.
-/

open Set Topology Topology.RelCWComplex CategoryTheory Finsupp CDCompact TauCeti

namespace CDCompact.Bridge

section General

variable {R : Type*} [Ring R] {A B C A' B' C' : Type*}
  [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
  [AddCommGroup A'] [AddCommGroup B'] [AddCommGroup C']
  [Module R A] [Module R B] [Module R C] [Module R A'] [Module R B'] [Module R C']

/-- Homology `ker g ⧸ (range f ∩ ker g)` of `A →f B →g C`. -/
abbrev HomQ (f : A →ₗ[R] B) (g : B →ₗ[R] C) : Type _ :=
  LinearMap.ker g ⧸ (LinearMap.range f).comap (LinearMap.ker g).subtype

/-- Isomorphic three-term sequences have isomorphic homology. -/
noncomputable def homQEquiv (f : A →ₗ[R] B) (g : B →ₗ[R] C) (f' : A' →ₗ[R] B')
    (g' : B' →ₗ[R] C') (eA : A ≃ₗ[R] A') (eB : B ≃ₗ[R] B') (eC : C ≃ₗ[R] C')
    (hf : ∀ a, eB (f a) = f' (eA a)) (hg : ∀ b, eC (g b) = g' (eB b)) :
    HomQ f g ≃+ HomQ f' g' := by
  have hker : (LinearMap.ker g).map (eB : B →ₗ[R] B') = LinearMap.ker g' := by
    ext b'
    rw [Submodule.mem_map_equiv, LinearMap.mem_ker, LinearMap.mem_ker]
    constructor
    · intro h
      have := hg (eB.symm b')
      rw [h, map_zero, LinearEquiv.apply_symm_apply] at this
      exact this.symm
    · intro h
      apply eC.injective
      rw [hg, LinearEquiv.apply_symm_apply, h, map_zero]
  let eK := eB.ofSubmodules _ _ hker
  refine (Submodule.Quotient.equiv _ _ eK ?_).toAddEquiv
  ext ⟨b', hb'⟩
  rw [Submodule.mem_map_equiv, Submodule.mem_comap, Submodule.mem_comap]
  change eB.symm b' ∈ LinearMap.range f ↔ b' ∈ LinearMap.range f'
  constructor
  · rintro ⟨a, ha⟩
    refine ⟨eA a, ?_⟩
    rw [← hf, ha, LinearEquiv.apply_symm_apply]
  · rintro ⟨a', rfl⟩
    refine ⟨eA.symm a', eB.injective ?_⟩
    rw [hf, LinearEquiv.apply_symm_apply, LinearEquiv.apply_symm_apply]

/-- `Submodule.quotEquivOfEq` as an additive equivalence (avoids `ℤ`-module instance clashes). -/
noncomputable def quotAddEquivOfEq {M : Type*} [AddCommGroup M] {_ : Module R M} (p q : Submodule R M)
    (h : p = q) : (M ⧸ p) ≃+ (M ⧸ q) :=
  (Submodule.quotEquivOfEq p q h).toAddEquiv

end General

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- **Cellular `H₁` in `Smith.cd` coordinates**: `ker (cd Y ℤ 2) ⧸ range (cd Y ℤ 3)`
(`1`-cycles modulo boundaries of `2`-cells). Same shape as `CDCompact.Comb.H1Comb`. -/
noncomputable abbrev H1Cell (Y : Set X) [CWComplex Y] : Type :=
  HomQ (Smith.cd Y ℤ 3) (Smith.cd Y ℤ 2)

section Cellular

variable (Y : Set X) [CWComplex Y]

/-- `H1Cell` in TauCeti's cellular chain groups. -/
noncomputable def h1CellEquivCellular :
    HomQ (cellularDifferential Y (ModuleCat.of ℤ ℤ) 1).hom
      (cellularDifferential Y (ModuleCat.of ℤ ℤ) 0).hom ≃+ H1Cell Y :=
  (homQEquiv _ _ (Smith.cd Y ℤ 3) (Smith.cd Y ℤ 2) (cellularChainBasis Y ℤ 2).repr
    (cellularChainBasis Y ℤ 1).repr (cellularChainBasis Y ℤ 0).repr
    (fun a => (Smith.cd_repr ℤ 1 a).symm) (fun b => (Smith.cd_repr ℤ 0 b).symm))

/-- The explicit homology of `Smith.cellSC ℤ 0` is the ker/range quotient. -/
noncomputable def cellSCHomologyEquiv :
    (Smith.cellSC (Y := Y) ℤ 0).homology ≃+
      HomQ (cellularDifferential Y (ModuleCat.of ℤ ℤ) 1).hom
        (cellularDifferential Y (ModuleCat.of ℤ ℤ) 0).hom :=
  (Smith.cellSC (Y := Y) ℤ 0).moduleCatHomologyIso.toLinearEquiv.toAddEquiv.trans
    (quotAddEquivOfEq _ _ (LinearMap.range_codRestrict _ _ _))

/-- Cellular homology in degree `1` in ker/range form. -/
noncomputable def cellularHomologyOneEquiv :
    (cellularChainComplex Y (ModuleCat.of ℤ ℤ)).homology 1 ≃+ H1Cell Y :=
  (((cellularChainComplex Y (ModuleCat.of ℤ ℤ)).homologyIsoSc' 2 1 0 (by simp) (by simp)) ≪≫
      ShortComplex.homologyMapIso (Smith.scIso (Y := Y) ℤ 0)).toLinearEquiv.toAddEquiv.trans
    ((cellSCHomologyEquiv Y).trans (h1CellEquivCellular Y))

/-- Cellular `H₁` is singular `H₁` (integer coefficients). -/
noncomputable def h1CellEquivSingular :
    H1Cell Y ≃+ ((singularChains ℤ).obj (TopCat.of Y)).homology 1 :=
  (cellularHomologyOneEquiv Y).symm.trans
    (cellularSingularHomologyIsoOfCWComplex Y (ModuleCat.of ℤ ℤ) 1).toLinearEquiv.toAddEquiv

/-- **B1e2 (equivalence form).** For a path-connected CW complex `Y` and `x : Y`, cellular `H₁`
(in `Smith.cd` coordinates) is `ℤ`-linearly isomorphic to the abelianized fundamental group. No
finiteness or dimension assumption. -/
noncomputable def h1CellEquivAb [PathConnectedSpace Y] (x : Y) :
    H1Cell Y ≃ₗ[ℤ] Additive (Group.Abelianization (FundamentalGroup Y x)) :=
  haveI : PathConnectedSpace (TopCat.of Y) := ‹PathConnectedSpace Y›
  ((h1CellEquivSingular Y).trans
    (HurewiczOne.hurewiczHomologyAddEquiv (X := TopCat.of Y) x (.refl ℤ)).symm).toIntLinearEquiv

/-- **B1e2 (rank form).** -/
theorem rank_H1Cell [PathConnectedSpace Y] (x : Y) :
    Module.rank ℤ (H1Cell Y) = Module.rank ℤ (Additive (Group.Abelianization (FundamentalGroup Y x))) :=
  (h1CellEquivAb Y x).rank_eq

/-- **B1e2 (finrank form).** -/
theorem finrank_H1Cell [PathConnectedSpace Y] (x : Y) :
    Module.finrank ℤ (H1Cell Y) =
      Module.finrank ℤ (Additive (Group.Abelianization (FundamentalGroup Y x))) :=
  (h1CellEquivAb Y x).finrank_eq

end Cellular

section Euler

/-! ### The Euler inequality (input to B1e3)

For a finite path-connected CW complex `Y` with injective cellular `∂₂ = cd Y ℤ 3`:
`c₀ - c₁ + c₂ + rank π₁(Y)^ab ≤ 1` (in fact `= 1`; only `≤` is needed). -/

lemma finrank_finsupp_int (ι : Type*) [Finite ι] :
    Module.finrank ℤ (ι →₀ ℤ) = Nat.card ι := by
  haveI := Fintype.ofFinite ι
  rw [Module.finrank_finsupp_self, Nat.card_eq_fintype_card]

lemma finrank_range_add_finrank_ker_int {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    [Module.Finite ℤ M] (f : M →ₗ[ℤ] N) :
    Module.finrank ℤ (LinearMap.range f) + Module.finrank ℤ (LinearMap.ker f) =
      Module.finrank ℤ M := by
  rw [← f.quotKerEquivRange.finrank_eq]
  exact Submodule.finrank_quotient_add_finrank _

variable (Y : Set X) [CWComplex Y]

instance moduleFinite_H1Cell [Finite (cell Y 1)] : Module.Finite ℤ (H1Cell Y) := by
  haveI : Finite (Smith.cS Y 3) := ‹Finite (cell Y 1)›
  infer_instance

/-- **B1e2, finiteness.** `π₁(Y)^ab` is a finitely generated abelian group when `Y` has finitely
many `1`-cells. -/
theorem moduleFinite_ab [Finite (cell Y 1)] [PathConnectedSpace Y] (x : Y) :
    Module.Finite ℤ (Additive (Group.Abelianization (FundamentalGroup Y x))) :=
  Module.Finite.equiv (h1CellEquivAb Y x)

/-- **B1e2, Euler form.** Cellular Euler characteristic of a finite path-connected complex with
injective `∂₂`: `c₀ - c₁ + c₂ + rank H₁ ≤ 1`, cellular `H₁` form. -/
theorem euler_le_H1Cell [Finite (cell Y 0)] [Finite (cell Y 1)] [Finite (cell Y 2)]
    [PathConnectedSpace Y] (hinj : Function.Injective (Smith.cd Y ℤ 3)) :
    (Nat.card (cell Y 0) : ℤ) - Nat.card (cell Y 1) + Nat.card (cell Y 2) +
      Module.finrank ℤ (H1Cell Y) ≤ 1 := by
  haveI : Finite (Smith.cS Y 2) := ‹Finite (cell Y 0)›
  haveI : Finite (Smith.cS Y 3) := ‹Finite (cell Y 1)›
  haveI : Finite (Smith.cS Y 4) := ‹Finite (cell Y 2)›
  -- exactness at the `0`-chains (path connected)
  obtain ⟨x⟩ := (inferInstance : Nonempty Y)
  have hne : Nonempty (cell Y 0) := Smith.nonempty_iff_cell_zero.mp ⟨x.1, x.2⟩
  haveI : PathConnectedSpace (TopCat.of Y) := ‹PathConnectedSpace Y›
  have hex := (Smith.exactAt_cd_one_iff (Y := Y) ℤ hne).mpr
    (ModuleCat.isZero_iff_subsingleton.mp
      (isZero_reducedSingularHomologyFunctor_zero (R := ModuleCat.of ℤ ℤ) (TopCat.of Y)))
  have hle1 : LinearMap.ker (Smith.cd Y ℤ 1) ≤ LinearMap.range (Smith.cd Y ℤ 2) := by
    intro z hz
    obtain ⟨w, -, hw⟩ := hex z Submodule.mem_top hz
    exact ⟨w, hw⟩
  have hle2 : LinearMap.range (Smith.cd Y ℤ 3) ≤ LinearMap.ker (Smith.cd Y ℤ 2) := by
    rintro _ ⟨w, rfl⟩
    exact Smith.cd_cd ℤ 2 w
  -- rank-nullity bookkeeping
  have c2 : Module.finrank ℤ (Smith.cS Y 4 →₀ ℤ) = Nat.card (cell Y 2) :=
    finrank_finsupp_int (Smith.cS Y 4)
  have e0 : Module.finrank ℤ (LinearMap.range (Smith.cd Y ℤ 1)) +
      Module.finrank ℤ (LinearMap.ker (Smith.cd Y ℤ 1)) = Nat.card (cell Y 0) := by
    rw [finrank_range_add_finrank_ker_int]; exact finrank_finsupp_int (Smith.cS Y 2)
  have e1 : Module.finrank ℤ (LinearMap.range (Smith.cd Y ℤ 2)) +
      Module.finrank ℤ (LinearMap.ker (Smith.cd Y ℤ 2)) = Nat.card (cell Y 1) := by
    rw [finrank_range_add_finrank_ker_int]; exact finrank_finsupp_int (Smith.cS Y 3)
  have r1 : Module.finrank ℤ (LinearMap.range (Smith.cd Y ℤ 1)) ≤ 1 := by
    have := Submodule.finrank_le (LinearMap.range (Smith.cd Y ℤ 1))
    rw [finrank_finsupp_int] at this
    simpa using this
  have m1 : Module.finrank ℤ (LinearMap.ker (Smith.cd Y ℤ 1)) ≤
      Module.finrank ℤ (LinearMap.range (Smith.cd Y ℤ 2)) := Submodule.finrank_mono hle1
  have r3 : Module.finrank ℤ (LinearMap.range (Smith.cd Y ℤ 3)) = Nat.card (cell Y 2) := by
    rw [LinearMap.finrank_range_of_inj hinj]; exact c2
  have hq := Submodule.finrank_quotient_add_finrank
    ((LinearMap.range (Smith.cd Y ℤ 3)).comap (LinearMap.ker (Smith.cd Y ℤ 2)).subtype)
  have hc : Module.finrank ℤ
      ((LinearMap.range (Smith.cd Y ℤ 3)).comap (LinearMap.ker (Smith.cd Y ℤ 2)).subtype) =
        Module.finrank ℤ (LinearMap.range (Smith.cd Y ℤ 3)) := by
    rw [← Submodule.finrank_map_subtype_eq, Submodule.map_comap_subtype, inf_eq_right.mpr hle2]
  change Module.finrank ℤ (H1Cell Y) + _ = _ at hq
  omega

/-- **B1e2, Euler form, `π₁` version (the input B1e3 needs).** For a finite path-connected CW
complex `Y` whose cellular `∂₂` (`Smith.cd Y ℤ 3`) is injective and any `x : Y`:
`#cells₀ - #cells₁ + #cells₂ + rank π₁(Y, x)^ab ≤ 1`. -/
theorem euler_le_ab [Finite (cell Y 0)] [Finite (cell Y 1)] [Finite (cell Y 2)]
    [PathConnectedSpace Y] (hinj : Function.Injective (Smith.cd Y ℤ 3)) (x : Y) :
    (Nat.card (cell Y 0) : ℤ) - Nat.card (cell Y 1) + Nat.card (cell Y 2) +
      Module.finrank ℤ (Additive (Group.Abelianization (FundamentalGroup Y x))) ≤ 1 := by
  rw [← finrank_H1Cell Y x]
  exact euler_le_H1Cell Y hinj

end Euler

end CDCompact.Bridge
