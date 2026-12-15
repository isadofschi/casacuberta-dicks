/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/PuigLambdaAbelianGeneratedPrimeCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.PuigSubgroupIteration
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
public import CFSG.FeitThompson.Local.AbelianPlaneCentralizerNoncentralOrbit
public import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.QuadraticElementCentralizerQuotientCore
public import CFSG.FeitThompson.Local.TwoQuadraticElementsPrimePowerAutomorphisms
public import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.Positivity.Finset

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G] {p : ℕ}

theorem le_normalizer_of_forall_conj_mem {U A : Subgroup G}
    (hU : ∀ u ∈ U, ∀ a ∈ A, u * a * u⁻¹ ∈ A) : U ≤ normalizer (A : Set G) :=
  fun u hu => mem_normalizer_iff.2 fun a =>
    ⟨hU u hu a, fun ha => by simpa [mul_assoc] using hU u⁻¹ (inv_mem hu) _ ha⟩

theorem map_mk'_sup_eq_map_mk' (C X : Subgroup G) [C.Normal] :
    (X ⊔ C).map (QuotientGroup.mk' C) = X.map (QuotientGroup.mk' C) := by
  rw [Subgroup.map_sup, QuotientGroup.map_mk'_self, sup_bot_eq]

theorem actsQuadratically_conjNormal_of_mem_of_isMulCommutative {P : Subgroup G} [P.Normal]
    {A : Subgroup G} (hAcomm : IsMulCommutative A) (hAP : P ≤ normalizer (A : Set G)) {a : G}
    (ha : a ∈ A) : ActsQuadratically (MulAut.conjNormal (H := P)) a := by
  rw [actsQuadratically_conjNormal_iff, Subgroup.centralizer_closure, mem_centralizer_iff]
  rintro y ⟨v, hv, rfl⟩
  have hy : v⁻¹ * a * v * a⁻¹ ∈ A :=
    mul_mem ((mem_normalizer_iff''.1 (hAP hv) a).1 ha) (inv_mem ha)
  exact isMulCommutative_iff_of_setLike.1 hAcomm _ hy _ ha

theorem mk_mem_pCore_quotient_centralizer_of_mem_abelian_pGroup [Finite G] [Group.IsSolvable G]
    (hp : p.Prime) (hGodd : Odd (Nat.card G)) {P : Subgroup G} [P.Normal] (hP : IsPGroup p P)
    {A : Subgroup G} (hAcomm : IsMulCommutative A) (hAp : IsPGroup p A)
    (hAP : P ≤ normalizer (A : Set G)) {a : G} (ha : a ∈ A) :
    QuotientGroup.mk' (centralizer (P : Set G)) a ∈ pCore p (G ⧸ centralizer (P : Set G)) := by
  have : Fact p.Prime := ⟨hp⟩
  have hord : ∃ k, orderOf a = p ^ k := by
    obtain ⟨k, hk⟩ := IsPGroup.iff_orderOf.1 hAp ⟨a, ha⟩
    exact ⟨k, by rwa [Subgroup.orderOf_mk] at hk⟩
  exact mk_mem_pCore_quotient_centralizer_of_quadratic hp hGodd hP hord
    (actsQuadratically_conjNormal_of_mem_of_isMulCommutative hAcomm hAP ha)

theorem map_mk'_centralizer_le_pCore_of_le_sSup [Finite G] [Group.IsSolvable G]
    (hp : p.Prime) (hGodd : Odd (Nat.card G)) {P : Subgroup G} [P.Normal] (hP : IsPGroup p P)
    {𝒜 : Set (Subgroup G)} (hcomm : ∀ A ∈ 𝒜, IsMulCommutative A) (hAp : ∀ A ∈ 𝒜, IsPGroup p A)
    (hnorm : ∀ A ∈ 𝒜, P ≤ normalizer (A : Set G)) {X : Subgroup G} (hX : X ≤ sSup 𝒜) :
    X.map (QuotientGroup.mk' (centralizer (P : Set G)))
      ≤ pCore p (G ⧸ centralizer (P : Set G)) := by
  rw [map_le_iff_le_comap]
  refine hX.trans (sSup_le fun A hA a ha => mem_comap.2 ?_)
  exact mk_mem_pCore_quotient_centralizer_of_mem_abelian_pGroup hp hGodd hP (hcomm A hA)
    (hAp A hA) (hnorm A hA) ha

theorem map_mk'_centralizer_le_pCore_of_le_iSup [Finite G] [Group.IsSolvable G]
    (hp : p.Prime) (hGodd : Odd (Nat.card G)) {P : Subgroup G} [P.Normal] (hP : IsPGroup p P)
    {ι : Sort*} {A : ι → Subgroup G} (hcomm : ∀ i, IsMulCommutative (A i))
    (hAp : ∀ i, IsPGroup p (A i)) (hnorm : ∀ i, P ≤ normalizer (A i : Set G))
    {X : Subgroup G} (hX : X ≤ ⨆ i, A i) :
    X.map (QuotientGroup.mk' (centralizer (P : Set G)))
      ≤ pCore p (G ⧸ centralizer (P : Set G)) :=
  map_mk'_centralizer_le_pCore_of_le_sSup hp hGodd hP (𝒜 := Set.range A)
    (fun _ ⟨i, hi⟩ => hi ▸ hcomm i) (fun _ ⟨i, hi⟩ => hi ▸ hAp i)
    (fun _ ⟨i, hi⟩ => hi ▸ hnorm i) (by rwa [sSup_range])

theorem map_mk'_centralizer_le_pCore_of_eq_closure [Finite G] [Group.IsSolvable G]
    (hp : p.Prime) (_hpodd : Odd p) (hGodd : Odd (Nat.card G)) {P : Subgroup G} [P.Normal]
    (hP : IsPGroup p P) {𝒜 : Set (Subgroup G)} (hcomm : ∀ A ∈ 𝒜, IsMulCommutative A)
    (hAp : ∀ A ∈ 𝒜, IsPGroup p A) (hnorm : ∀ A ∈ 𝒜, ∀ u ∈ P, ∀ a ∈ A, u * a * u⁻¹ ∈ A)
    {X : Subgroup G} (hX : X = closure (⋃ A ∈ 𝒜, (A : Set G))) :
    (X ⊔ centralizer (P : Set G)).map (QuotientGroup.mk' (centralizer (P : Set G)))
      ≤ pCore p (G ⧸ centralizer (P : Set G)) := by
  rw [map_mk'_sup_eq_map_mk']
  have hXle : X ≤ sSup 𝒜 := by
    rw [hX, closure_le]
    simp only [Set.iUnion_subset_iff]
    exact fun A hA => (le_sSup hA : A ≤ sSup 𝒜)
  exact map_mk'_centralizer_le_pCore_of_le_sSup hp hGodd hP hcomm hAp
    (fun A hA => le_normalizer_of_forall_conj_mem (hnorm A hA)) hXle

theorem sSup_le_puigLambda_of_isMulCommutative {P : Subgroup G} {𝒜 : Set (Subgroup G)}
    (hcomm : ∀ A ∈ 𝒜, IsMulCommutative A) (hnorm : ∀ A ∈ 𝒜, P ≤ normalizer (A : Set G)) :
    sSup 𝒜 ≤ puigLambda P :=
  sSup_le fun A hA => le_puigLambda (hcomm A hA) (hnorm A hA)

end

end CFSG.FeitThompson
