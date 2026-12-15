/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/HallKappaSubgroupTI.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingOverlapPrimeCoreNoncyclic
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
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
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.Ring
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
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
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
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
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G] {π : Set ℕ} {p : ℕ} {M K Q X Y : Subgroup G}

theorem isHallPiOf_of_isHallPiSubgroupOf (h : CFSG.FeitThompson.IsHallPiSubgroupOf π K M) :
    CFSG.FeitThompson.Prep03.IsHallPiOf π K M := by
  refine ⟨h.1, fun r hr => ?_, fun r hr => h.2.notMem_of_mem_primeFactors_index r hr⟩
  refine isPiSubgroup_iff.1 h.2.isPiSubgroup r ?_
  rwa [← Subgroup.card_subtype M (K.subgroupOf M), Subgroup.map_subgroupOf_eq_of_le h.1]

theorem disjoint_sdiff_image_of_inf_conjBy_eq_bot {g : G}
    (h : K ⊓ CFSG.FeitThompson.conjBy K g = ⊥) :
    Disjoint ((K : Set G) \ {1}) ((fun x : G => g⁻¹ * x * g) '' ((K : Set G) \ {1})) := by
  rw [Set.disjoint_left]
  intro x hx hx'
  have hxc : x ∈ (CFSG.FeitThompson.conjBy K g : Set G) := by
    rw [CFSG.FeitThompson.coe_conjBy]
    exact Set.image_mono Set.sdiff_subset hx'
  have hmem : x ∈ K ⊓ CFSG.FeitThompson.conjBy K g := ⟨hx.1, hxc⟩
  rw [h, Subgroup.mem_bot] at hmem
  exact hx.2 hmem

variable [Finite G]

theorem isCyclic_of_isPGroup_of_mem_kappaPrimes (hp : p.Prime) (hpk : p ∈ kappaPrimes M)
    (hQM : Q ≤ M) (hQ : IsPGroup p ↥Q) : IsCyclic ↥Q := by
  have : Fact p.Prime := ⟨hp⟩
  have hQ' : IsPGroup p ↥(Q.subgroupOf M) :=
    hQ.of_equiv (Subgroup.subgroupOfEquivOfLe hQM).symm
  obtain ⟨S, hS⟩ := hQ'.exists_le_sylow
  have hle : Q ≤ (S : Subgroup ↥M).map M.subtype := by
    have h := Subgroup.map_mono (f := M.subtype) hS
    rwa [Subgroup.map_subgroupOf_eq_of_le hQM] at h
  have hcyc := ((mem_kappaPrimes_iff_forall hp).1 hpk).2.2 S
  have : IsCyclic ↥((S : Subgroup ↥M).map M.subtype) := hcyc.1
  exact Subgroup.isCyclic_of_le hle

theorem eq_of_natCard_eq_prime_of_le_normalizer (hp : p.Prime) (hpk : p ∈ kappaPrimes M)
    (hKM : K ≤ M) (hXK : X ≤ K) (hYK : Y ≤ K)
    (hX : Nat.card ↥X = p) (hY : Nat.card ↥Y = p)
    (hXn : K ≤ normalizer (X : Set G)) (hYn : K ≤ normalizer (Y : Set G)) : X = Y := by
  have : Fact p.Prime := ⟨hp⟩
  have hXnormal : (X.subgroupOf K).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hXK).2 hXn
  have hYnormal : (Y.subgroupOf K).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hYK).2 hYn
  have hcX : Nat.card ↥(X.subgroupOf K) = p ^ 1 := by
    rw [← Subgroup.card_subtype K (X.subgroupOf K), Subgroup.map_subgroupOf_eq_of_le hXK, hX,
      pow_one]
  have hcY : Nat.card ↥(Y.subgroupOf K) = p ^ 1 := by
    rw [← Subgroup.card_subtype K (Y.subgroupOf K), Subgroup.map_subgroupOf_eq_of_le hYK, hY,
      pow_one]
  obtain ⟨S⟩ : Nonempty (Sylow p ↥K) := inferInstance
  have hXS : X.subgroupOf K ≤ (S : Subgroup ↥K) := (IsPGroup.of_card hcX).le_sylow_of_normal S
  have hYS : Y.subgroupOf K ≤ (S : Subgroup ↥K) := (IsPGroup.of_card hcY).le_sylow_of_normal S
  set Q : Subgroup G := (S : Subgroup ↥K).map K.subtype with hQdef
  have hXQ : X ≤ Q := by
    have h := Subgroup.map_mono (f := K.subtype) hXS
    rwa [Subgroup.map_subgroupOf_eq_of_le hXK] at h
  have hYQ : Y ≤ Q := by
    have h := Subgroup.map_mono (f := K.subtype) hYS
    rwa [Subgroup.map_subgroupOf_eq_of_le hYK] at h
  have hQp : IsPGroup p ↥Q := by
    obtain ⟨n, hn⟩ := (IsPGroup.iff_card (p := p) (G := ↥(S : Subgroup ↥K))).1 S.isPGroup
    exact IsPGroup.of_card (n := n) (by rw [hQdef, Subgroup.card_subtype, hn])
  have : IsCyclic ↥Q :=
    isCyclic_of_isPGroup_of_mem_kappaPrimes hp hpk ((Subgroup.map_subtype_le _).trans hKM) hQp
  exact eq_of_le_of_natCard_eq_of_isCyclic hXQ hYQ (by rw [hX, hY])

theorem inf_conjBy_eq_bot_of_notMem_normalizer
    (hKM : K ≤ M) (hpi : ∀ r ∈ (Nat.card ↥K).primeFactors, r ∈ kappaPrimes M)
    (hnormal : ∀ X : Subgroup G, X ≤ K → (Nat.card ↥X).Prime → K ≤ normalizer (X : Set G))
    (hNM : ∀ X : Subgroup G, X ≤ K → (Nat.card ↥X).Prime →
      normalizer (X : Set G) ⊓ M = normalizer (K : Set G) ⊓ M)
    {g : G} (hgM : g ∈ M) (hg : g ∉ normalizer (K : Set G)) :
    K ⊓ CFSG.FeitThompson.conjBy K g = ⊥ := by
  by_contra hne
  set D : Subgroup G := K ⊓ CFSG.FeitThompson.conjBy K g with hDdef
  have hD1 : Nat.card ↥D ≠ 1 := fun h => hne (Subgroup.card_eq_one.1 h)
  have hDlt : 1 < Nat.card ↥D := lt_of_le_of_ne Nat.card_pos (Ne.symm hD1)
  obtain ⟨p, hpmem⟩ := Nat.nonempty_primeFactors.2 hDlt
  have hp : p.Prime := Nat.prime_of_mem_primeFactors hpmem
  obtain ⟨x, hxD, hxo⟩ := exists_mem_orderOf_eq_of_dvd hp (Nat.dvd_of_mem_primeFactors hpmem)
  set P : Subgroup G := zpowers x with hPdef
  have hPcard : Nat.card ↥P = p := by rw [hPdef, Nat.card_zpowers, hxo]
  have hPprime : (Nat.card ↥P).Prime := by rw [hPcard]; exact hp
  have hPK : P ≤ K := zpowers_le.2 hxD.1
  have hPc : P ≤ CFSG.FeitThompson.conjBy K g := zpowers_le.2 hxD.2
  set P' : Subgroup G := CFSG.FeitThompson.conjBy P g⁻¹ with hP'def
  have hP'card : Nat.card ↥P' = p := by rw [hP'def, CFSG.FeitThompson.natCard_conjBy, hPcard]
  have hP'K : P' ≤ K := by
    intro y hy
    rw [hP'def, CFSG.FeitThompson.mem_conjBy] at hy
    have hy' : g⁻¹ * y * g ∈ P := by simpa [mul_assoc] using hy
    simpa [mul_assoc] using CFSG.FeitThompson.mem_conjBy.1 (hPc hy')
  have hpk : p ∈ kappaPrimes M :=
    hpi p (Nat.mem_primeFactors.2 ⟨hp, hPcard ▸ Subgroup.card_dvd_of_le hPK, Nat.card_pos.ne'⟩)
  have hPP' : P = P' :=
    eq_of_natCard_eq_prime_of_le_normalizer hp hpk hKM hPK hP'K hPcard hP'card
      (hnormal P hPK hPprime) (hnormal P' hP'K (by rw [hP'card]; exact hp))
  have hginv : g⁻¹ ∈ normalizer (P : Set G) := by
    rw [Subgroup.mem_set_normalizer_iff]
    refine fun n => ⟨fun hn => ?_, fun hn => ?_⟩
    · have hn' : n ∈ P' := hPP' ▸ hn
      rw [hP'def, CFSG.FeitThompson.mem_conjBy] at hn'
      simpa [mul_assoc] using hn'
    · have hn' : n ∈ P' := by
        rw [hP'def, CFSG.FeitThompson.mem_conjBy]
        simpa [mul_assoc] using hn
      exact hPP' ▸ hn'
  have hgP : g ∈ normalizer (P : Set G) := by
    simpa using (normalizer (P : Set G)).inv_mem hginv
  have hfin : g ∈ normalizer (K : Set G) ⊓ M := by
    rw [← hNM P hPK hPprime]; exact ⟨hgP, hgM⟩
  exact hg hfin.1

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson CFSG.FeitThompson

universe u

theorem FTS_kappa_hall_local_ti
    (h₁ : Statements.FNI_kappa_normalizer_centralizer_structure.{u})
    (h₂ : Statements.FNI_kappa_semiprime_complement_existence.{u}) :
    Statements.FTS_kappa_hall_local_ti.{u} := by
  intro G _ _ hG M hM hκ K hK
  have : Fintype G := Fintype.ofFinite G
  have hamb : Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hMc : IsCoatom M := hM
  have hKH : Prep03.IsHallPiOf (kappaPrimes M) K M := isHallPiOf_of_isHallPiSubgroupOf hK
  have hsetup : Prep03.IsKappaSetup G M K (Prep03.cent (sigmaCore M) (K : Set G))
      (K ⊔ Prep03.cent (sigmaCore M) (K : Set G)) := ⟨hamb, hMc, hκ, hKH, rfl, rfl⟩
  obtain ⟨-, -, h₁c⟩ := h₁ G M K _ _ hsetup
  obtain ⟨-, U, E₁, h₂'⟩ := h₂ G hamb M K hMc hκ hKH
  have h₂n := h₂'.2.2.2.2.2.2.2.1
  have hmain : ∀ g ∈ M, g ∉ normalizer (K : Set G) → K ⊓ conjBy K g = ⊥ := fun g hgM hg =>
    inf_conjBy_eq_bot_of_notMem_normalizer hK.le hKH.2.1 h₂n
      (fun X hXK hXp => (h₁c X hXK hXp).2.1) hgM hg
  exact ⟨hmain, fun g hgM hg =>
    disjoint_sdiff_image_of_inf_conjBy_eq_bot (hmain g hgM fun hn => hg ⟨hgM, hn⟩)⟩

end

end CFSG.FeitThompson.Proofs
