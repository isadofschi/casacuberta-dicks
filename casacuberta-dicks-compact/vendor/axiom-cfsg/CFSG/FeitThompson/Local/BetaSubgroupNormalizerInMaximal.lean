/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/BetaSubgroupNormalizerInMaximal.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.BetaSylowNormalizerUniqueMaximal
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.LargeAbelianNormalNoComplementaryPrime
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.OddOrder.NontrivialPSubgroupProper
import CFSG.FeitThompson.OddOrder.SigmaSylowIsAmbientSylow
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF
import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Analysis.Complex.Order
import Mathlib.CategoryTheory.Category.Init

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G] {M : Subgroup G}

theorem prime_dvd_natCard_of_isPGroup {p : ℕ} [Finite G] (hp : p.Prime) {X : Subgroup G}
    (hX : X ≠ ⊥) (hXp : IsPGroup p ↥X) : p ∣ Nat.card ↥X :=
  have := Fact.mk hp
  hXp.card_eq_or_dvd.resolve_left fun h => hX (Subgroup.card_eq_one.1 h)

theorem normalizer_le_of_isPiSubgroup_betaPrimes [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Z : Subgroup G, Z ≠ ⊤ → Group.IsSolvable ↥Z) (hM : IsCoatom M)
    {Y : Subgroup G} (hYM : Y ≤ M) (hY : Y ≠ ⊥) (hYβ : IsPiSubgroup (betaPrimes ↥M) Y) :
    normalizer (Y : Set G) ≤ M := by
  have : Group.IsSolvable ↥Y := hsolv Y fun h => hM.1 (top_le_iff.1 (h ▸ hYM))
  obtain ⟨p, hp, hX⟩ : ∃ p, Nat.Prime p ∧ pCoreIn p Y ≠ ⊥ := by
    by_contra h
    simp only [not_exists, not_and, not_not] at h
    exact hY (eq_bot_of_forall_pCoreIn_eq_bot fun r hr => h r hr)
  set X := pCoreIn p Y with hXdef
  have hXY : X ≤ Y := pCoreIn_le p Y
  have hXM : X ≤ M := hXY.trans hYM
  have hXp : IsPGroup p ↥X := isPGroup_pCoreIn hp Y
  have hpdvd : p ∣ Nat.card ↥Y :=
    (prime_dvd_natCard_of_isPGroup hp hX hXp).trans (Subgroup.card_dvd_of_le hXY)
  have hpβM : p ∈ betaPrimes ↥M :=
    isPiSubgroup_iff.1 hYβ p (Nat.mem_primeFactors.2 ⟨hp, hpdvd, Nat.card_pos.ne'⟩)
  have hpσ : p ∈ sigmaPrimes M := betaPrimes_subset_sigmaPrimes hna hodd hsolv hM hpβM
  have hpβG : p ∈ betaPrimes G := (mem_betaPrimes_subgroup_iff_of_mem_sigmaPrimes hpσ).1 hpβM
  have := Fact.mk hp
  obtain ⟨S, hS⟩ := (hXp.of_equiv (Subgroup.subgroupOfEquivOfLe hXM).symm).exists_le_sylow
  obtain ⟨T, hT⟩ := exists_sylow_coe_eq_map_subtype hpσ S
  have hXT : X ≤ (T : Subgroup G) := by
    rw [hT, ← Subgroup.map_subgroupOf_eq_of_le hXM]
    exact Subgroup.map_mono hS
  have hTM : (T : Subgroup G) ≤ M := hT ▸ Subgroup.map_subtype_le _
  obtain ⟨M', hM'⟩ := exists_isUniqueMaximalOvergroup_inf_normalizer_of_mem_betaPrimes
    hna hodd hsolv hpβG T hXT
  have hMM' : M = M' := hM'.eq_of_isCoatom hM (inf_le_left.trans hTM)
  have hne : normalizer (X : Set G) ≠ ⊤ := (normalizer_lt_top_of_isPGroup hna hp hX hXp).ne
  have hNX : normalizer (X : Set G) ≤ M := hMM' ▸ hM'.le_of_ne_top inf_le_right hne
  exact (normalizer_le_normalizer_pCoreIn p Y).trans hNX

theorem normalizer_le_of_forall_mem_betaPrimes [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Z : Subgroup G, Z ≠ ⊤ → Group.IsSolvable ↥Z) (hM : IsCoatom M)
    {Y : Subgroup G} (hYM : Y ≤ M) (hY : Y ≠ ⊥)
    (hYβ : ∀ q : ℕ, q.Prime → q ∣ Nat.card ↥Y → q ∈ betaPrimes ↥M) :
    normalizer (Y : Set G) ≤ M :=
  normalizer_le_of_isPiSubgroup_betaPrimes hna hodd hsolv hM hYM hY
    (isPiSubgroup_iff.2 fun q hq =>
      hYβ q (Nat.prime_of_mem_primeFactors hq) (Nat.dvd_of_mem_primeFactors hq))

theorem normalizer_betaCore_le [Finite G] [IsSimpleGroup G] (hna : ¬ IsMulCommutative G)
    (hodd : Odd (Nat.card G)) (hsolv : ∀ Z : Subgroup G, Z ≠ ⊤ → Group.IsSolvable ↥Z)
    (hM : IsCoatom M) (hB : betaCore M ≠ ⊥) :
    normalizer ((betaCore M : Subgroup G) : Set G) ≤ M :=
  normalizer_le_of_isPiSubgroup_betaPrimes hna hodd hsolv hM (betaCore_le M) hB
    (isPiSubgroup_betaCore M)

end

end CFSG.FeitThompson
