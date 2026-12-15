/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/PartOne/KE/A1Quasi.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.GroupTheory.LocalCores.Components
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.RankThree.PartOne.KE.A1Group
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init

public section

namespace CFSG.RankThree.PartOne.KE

theorem quasisimple_solvable_normal_central {K : Type*} [Group K] (hK : CFSG.IsQuasisimple K)
    (N : Subgroup K) [N.Normal] [hN : Group.IsSolvable N] : ∀ n ∈ N, ∀ x : K, n * x = x * n := by
  intro n hn x
  rcases CFSG.LocalCores.quasisimple_normal_subgroups hK (inferInstance : N.Normal) with h | h
  · exfalso
    rw [h] at hN
    have hsolK : Group.IsSolvable K := Group.isSolvable_of_isSolvable_injective
      (f := (Subgroup.topEquiv (G := K)).symm.toMonoidHom)
      (Subgroup.topEquiv (G := K)).symm.injective
    have := hK.1
    have := CFSG.LocalCores.isQuasisimple_nontrivial hK
    exact Group.IsPerfect.not_isSolvable _ hsolK
  · exact (Subgroup.mem_center_iff.1 (h hn) x).symm

theorem commutes_of_quasisimple_embedding {D G : Type*} [Group D] [Group G] (ψ : D →* G)
    (hψ : Function.Injective ψ) (P : Subgroup G) (hPψ : P ≤ ψ.range)
    (hP : CFSG.IsQuasisimple P) (hnorm : ∀ d : D, ∀ u ∈ P, ψ d * u * (ψ d)⁻¹ ∈ P)
    (V : Subgroup D) [hVn : V.Normal] [hV : Group.IsSolvable V] :
    ∀ v ∈ V, ∀ u ∈ P, ψ v * u = u * ψ v := by
  set PD : Subgroup D := P.comap ψ with hPD
  have hPDnormal : PD.Normal := ⟨fun u hu d => by
    change ψ (d * u * d⁻¹) ∈ P
    rw [map_mul, map_mul, map_inv]
    exact hnorm d _ hu⟩
  have hmapPD : PD.map ψ = P := by
    rw [hPD, Subgroup.map_comap_eq, inf_of_le_right hPψ]
  have hPDeq : PD ≃* P := (Subgroup.equivMapOfInjective PD ψ hψ).trans
    (MulEquiv.subgroupCongr hmapPD)
  have hPDq : CFSG.IsQuasisimple PD := by
    refine CFSG.LocalCores.isQuasisimple_of_mulEquiv hPDeq.symm hP
  have hPDperf : ⁅PD, PD⁆ = PD := Subgroup.isPerfect_iff.1 hPDq.1
  have hsol : ∀ N : Subgroup D, N ≤ PD → (∀ x ∈ PD, ∀ n ∈ N, x * n * x⁻¹ ∈ N) →
      Group.IsSolvable N → ∀ n ∈ N, ∀ x ∈ PD, n * x = x * n := by
    intro N hNP hNnorm hNsol n hn x hx
    let N' : Subgroup PD := N.subgroupOf PD
    have hN'norm : N'.Normal := ⟨fun m hm g => by
      change ((g : D) * (m : D) * (g : D)⁻¹) ∈ N
      exact hNnorm g g.2 m hm⟩
    have hN'sol : Group.IsSolvable N' := by
      have e : N' ≃* N := Subgroup.subgroupOfEquivOfLe hNP
      exact Group.isSolvable_of_isSolvable_injective (f := e.toMonoidHom) e.injective
    have := hN'norm
    have := hN'sol
    have h := quasisimple_solvable_normal_central hPDq N' ⟨n, hNP hn⟩
      (Subgroup.mem_subgroupOf.2 hn) ⟨x, hx⟩
    exact congrArg Subtype.val h
  have : PD.Normal := hPDnormal
  have hc := solvable_normal_centralizes_of_perfect PD hPDperf hsol V
  intro v hv u hu
  obtain ⟨x', hx'⟩ := hPψ hu
  have hx'P : x' ∈ PD := by
    change ψ x' ∈ P
    rw [hx']
    exact hu
  have := hc v hv x' hx'P
  rw [← hx', ← map_mul, ← map_mul, this]

theorem solvable_normal_cyclic_of_embedding_family {D G ι : Type*} [Group D] [Group G]
    (ψ : D →* G) (hψ : Function.Injective ψ) (P : ι → Subgroup G) (Z : Subgroup G)
    (hPψ : ∀ i, P i ≤ ψ.range) (hP : ∀ i, CFSG.IsQuasisimple (P i))
    (hnorm : ∀ i, ∀ d : D, ∀ u ∈ P i, ψ d * u * (ψ d)⁻¹ ∈ P i)
    [hZ : IsCyclic Z] (hcent : ∀ d : D, (∀ i, ∀ u ∈ P i, ψ d * u = u * ψ d) → ψ d ∈ Z)
    (V : Subgroup D) [hVn : V.Normal] [hV : Group.IsSolvable V] : IsCyclic V := by
  set ZD : Subgroup D := Z.comap ψ with hZD
  have : IsCyclic ZD := isCyclic_of_injective
    ((ψ.comp ZD.subtype).codRestrict Z (fun z => z.2)) (fun a b hab =>
      Subtype.ext (hψ (congrArg Subtype.val hab)))
  have hVZ : V ≤ ZD := fun v hv =>
    hcent v fun i u hu => commutes_of_quasisimple_embedding ψ hψ (P i) (hPψ i) (hP i)
      (hnorm i) V v hv u hu
  exact isCyclic_of_injective (Subgroup.inclusion hVZ) (Subgroup.inclusion_injective hVZ)

theorem solvable_normal_cyclic_of_embedding {D G : Type*} [Group D] [Group G] (ψ : D →* G)
    (hψ : Function.Injective ψ) (P Z : Subgroup G) (hPψ : P ≤ ψ.range)
    (hP : CFSG.IsQuasisimple P) (hnorm : ∀ d : D, ∀ u ∈ P, ψ d * u * (ψ d)⁻¹ ∈ P)
    [hZ : IsCyclic Z] (hcent : ∀ d : D, (∀ u ∈ P, ψ d * u = u * ψ d) → ψ d ∈ Z)
    (V : Subgroup D) [hVn : V.Normal] [hV : Group.IsSolvable V] : IsCyclic V :=
  solvable_normal_cyclic_of_embedding_family (ι := Unit) ψ hψ (fun _ => P) Z (fun _ => hPψ)
    (fun _ => hP) (fun _ => hnorm) (hcent := fun d h => hcent d (h ()))  V

end CFSG.RankThree.PartOne.KE
