/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/OrderedTwoPrimeHallNilpotent.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
import CFSG.FeitThompson.Definitions.PuigSubgroupIteration
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaCoreHallQuotient
import CFSG.FeitThompson.Local.BetaPrimeDerivedNilpotent
import CFSG.FeitThompson.Local.BetaPrimeQuotientLargestPrime
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.PComplementControlSylowNormalizer
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaSylowAlphaProductNormal
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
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
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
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
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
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
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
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
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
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
public import Mathlib.Tactic.Monotonicity.Lemmas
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
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup

universe u

section General

variable {H : Type*} [Group H]

theorem isPGroup_of_forall_prime_eq [Finite H] {r : ℕ}
    (h : ∀ d : ℕ, d.Prime → d ∣ Nat.card H → d = r) : IsPGroup r H :=
  IsPGroup.of_card
    (Nat.eq_prime_pow_of_unique_prime_dvd Nat.card_pos.ne' fun hd hdvd => h _ hd hdvd)

theorem not_dvd_natCard_of_isPGroup [Finite H] {r s : ℕ} (hr : r.Prime) (hs : s.Prime)
    (hrs : r ≠ s) (h : IsPGroup s H) : ¬ r ∣ Nat.card H := by
  have := Fact.mk hs
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.1 h
  rw [hk]
  exact fun hdvd => hrs ((Nat.prime_dvd_prime_iff_eq hr hs).1 (hr.dvd_of_dvd_pow hdvd))

theorem natCard_eq_pow_factorization_of_sylow_le [Finite H] {r : ℕ} [Fact r.Prime]
    {A : Subgroup H} (hA : IsPGroup r ↥A) (h : ∀ S : Sylow r H, (↑S : Subgroup H) ≤ A) :
    Nat.card ↥A = r ^ (Nat.card H).factorization r := by
  obtain ⟨S, hle⟩ := hA.exists_le_sylow
  rw [le_antisymm hle (h S)]
  exact S.card_eq_multiplicity

theorem isNilpotent_of_normal_sylow_pair [Finite H] {p q : ℕ} [Fact p.Prime] [Fact q.Prime]
    (hprimes : ∀ r ∈ (Nat.card H).primeFactors, r = p ∨ r = q)
    {P Q : Subgroup H} [P.Normal] [Q.Normal] (hP : IsPGroup p ↥P) (hQ : IsPGroup q ↥Q)
    (hPcard : Nat.card ↥P = p ^ (Nat.card H).factorization p)
    (hQcard : Nat.card ↥Q = q ^ (Nat.card H).factorization q) :
    Group.IsNilpotent H := by
  refine ((Group.isNilpotent_of_finite_tfae (G := H)).out 4 1).1 ?_
  intro r hrf S
  by_cases hrp : r = p
  · subst hrp
    rw [← Subgroup.eq_of_le_of_card_ge (hP.le_sylow_of_normal S)
      (by rw [hPcard, S.card_eq_multiplicity])]
    infer_instance
  by_cases hrq : r = q
  · subst hrq
    rw [← Subgroup.eq_of_le_of_card_ge (hQ.le_sylow_of_normal S)
      (by rw [hQcard, S.card_eq_multiplicity])]
    infer_instance
  · have hnd : ¬ r ∣ Nat.card H := fun hdvd => by
      rcases hprimes r (Nat.mem_primeFactors.2 ⟨hrf.out, hdvd, Nat.card_pos.ne'⟩) with h | h
      · exact hrp h
      · exact hrq h
    have hone : Nat.card ↥(↑S : Subgroup H) = 1 := by
      rw [S.card_eq_multiplicity, Nat.factorization_eq_zero_of_not_dvd hnd, pow_zero]
    rw [Subgroup.card_eq_one.1 hone]
    infer_instance

theorem exists_normal_sylow_of_isNilpotent_normal [Finite H] {r : ℕ} [Fact r.Prime]
    {J : Subgroup H} [J.Normal] (hJnil : Group.IsNilpotent ↥J) (hidx : ¬ r ∣ J.index) :
    ∃ P : Subgroup H, P.Normal ∧ IsPGroup r ↥P ∧
      Nat.card ↥P = r ^ (Nat.card H).factorization r := by
  obtain ⟨S⟩ : Nonempty (Sylow r ↥J) := inferInstance
  have hSchar : (↑S : Subgroup ↥J).Characteristic := S.characteristic_of_normal inferInstance
  refine ⟨Subgroup.map J.subtype (↑S : Subgroup ↥J), ConjAct.normal_of_characteristic_of_normal,
    S.isPGroup.map _, ?_⟩
  rw [Subgroup.card_subtype, S.card_eq_multiplicity,
    factorization_natCard_eq_of_not_dvd_index hidx]

end General

section Ambient

variable {G : Type u} [Group G]

theorem isPGroup_quotient_subgroupOf_of_le {q : ℕ} {N W Y : Subgroup G} (hWY : W ≤ Y)
    (hWN : W ≤ normalizer (N : Set G)) [(N.subgroupOf Y).Normal]
    (hq : IsPGroup q (↥Y ⧸ N.subgroupOf Y)) :
    letI := normal_subgroupOf_of_le_normalizer hWN
    IsPGroup q (↥W ⧸ N.subgroupOf W) := by
  have hNW := normal_subgroupOf_of_le_normalizer hWN
  set f : ↥W →* (↥Y ⧸ N.subgroupOf Y) :=
    (QuotientGroup.mk' (N.subgroupOf Y)).comp (Subgroup.inclusion hWY) with hf
  have hker : f.ker = N.subgroupOf W := by
    rw [hf, ← MonoidHom.comap_ker, QuotientGroup.ker_mk', Subgroup.subgroupOf,
      Subgroup.subgroupOf, Subgroup.comap_comap, Subgroup.subtype_comp_inclusion]
  have hrange : IsPGroup q ↥f.range := hq.to_subgroup f.range
  have h1 : IsPGroup q (↥W ⧸ f.ker) :=
    hrange.of_equiv (QuotientGroup.quotientKerEquivRange f).symm
  exact h1.of_equiv (QuotientGroup.quotientMulEquivOfEq hker)

variable [Finite G]

theorem le_map_pComplCore_of_isPGroup_of_lt {p q : ℕ} (hq : q.Prime) (hpq : p < q)
    {M : Subgroup G} [(pComplCore p ↥M).Normal]
    (hbound : ∀ r ∈ (Nat.card (↥M ⧸ pComplCore p ↥M)).primeFactors, r ≤ p)
    {T : Subgroup G} (hTM : T ≤ M) (hT : IsPGroup q ↥T) :
    T ≤ Subgroup.map M.subtype (pComplCore p ↥M) := by
  have hnd : ¬ q ∣ Nat.card (↥M ⧸ pComplCore p ↥M) := fun hdvd => by
    have := hbound q (Nat.mem_primeFactors.2 ⟨hq, hdvd, Nat.card_pos.ne'⟩)
    omega
  have hTsub : IsPGroup q ↥(T.subgroupOf M) := hT.of_equiv (subgroupOfEquivOfLe hTM).symm
  have hker : T.subgroupOf M ≤ (QuotientGroup.mk' (pComplCore p ↥M)).ker := by
    refine (Subgroup.map_eq_bot_iff _).1 ?_
    have := Fact.mk hq
    obtain ⟨k, hk⟩ := IsPGroup.iff_card.1 (hTsub.map (QuotientGroup.mk' (pComplCore p ↥M)))
    rcases Nat.eq_zero_or_pos k with h0 | hpos
    · rw [h0, pow_zero] at hk
      exact Subgroup.card_eq_one.1 hk
    · exact absurd ((dvd_pow_self q hpos.ne').trans
        (hk ▸ Subgroup.card_subgroup_dvd_card _)) hnd
  rw [QuotientGroup.ker_mk'] at hker
  calc T = Subgroup.map M.subtype (T.subgroupOf M) :=
        (Subgroup.map_subgroupOf_eq_of_le hTM).symm
    _ ≤ _ := Subgroup.map_mono hker

end Ambient

theorem FTS_ordered_two_prime_hall_nilpotent
    (h₁ : CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FTS_ordered_two_prime_hall_nilpotent.{u} := by
  intro G _ _ hG M X Y W p q hM hp hq hpodd hqodd hpq hpbeta hqbeta hXM hXq hY hXW hWY hHall
  have : Fintype G := Fintype.ofFinite G
  have hpf := Fact.mk hp
  have hqf := Fact.mk hq
  have hG6 : CFSG.FeitThompson.Prep06.IsMinimalOddSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hXY : X ≤ Y := hY ▸ le_sup_left
  have hMMY : (⁅M, M⁆ : Subgroup G) ≤ Y := hY ▸ le_sup_right
  have hYM : Y ≤ M := hY ▸ sup_le hXM (Subgroup.commutator_le_self M)
  have hWM : W ≤ M := hWY.trans hYM
  have hWprimes : ∀ r ∈ (Nat.card ↥W).primeFactors, r = p ∨ r = q := by
    intro r hr
    have hcard : Nat.card ↥(W.subgroupOf Y) = Nat.card ↥W :=
      Nat.card_congr (subgroupOfEquivOfLe hWY).toEquiv
    simpa using (isHallPiSubgroup_iff.1 hHall.2).1 r (by rwa [hcard])
  obtain ⟨hNinst, hbound⟩ :=
    FTS_beta_prime_quotient_largest_prime G hG6 M hM p hp hpodd hpbeta
  have := hNinst
  set K : Subgroup G := Subgroup.map M.subtype (pComplCore p ↥M) with hKdef
  have hKnorm : M ≤ normalizer (K : Set G) :=
    le_normalizer_map_subtype_of_normal (N := pComplCore p ↥M) hNinst
  have hKp : ¬ p ∣ Nat.card ↥K := by
    rw [hKdef, Subgroup.card_subtype]
    exact not_dvd_natCard_pComplCore hp ↥M
  have hQnormal : (K.subgroupOf W).Normal :=
    normal_subgroupOf_of_le_normalizer (hWM.trans hKnorm)
  have := hQnormal
  have hcardQ : Nat.card ↥(K.subgroupOf W) = Nat.card ↥(W ⊓ K) := by
    rw [← Subgroup.inf_subgroupOf_left K W]
    exact Nat.card_congr (subgroupOfEquivOfLe inf_le_left).toEquiv
  have hQq : IsPGroup q ↥(K.subgroupOf W) := by
    refine isPGroup_of_forall_prime_eq fun d hd hdvd => ?_
    rw [hcardQ] at hdvd
    have hdW : d ∣ Nat.card ↥W := hdvd.trans (Subgroup.card_dvd_of_le inf_le_left)
    have hdK : d ∣ Nat.card ↥K := hdvd.trans (Subgroup.card_dvd_of_le inf_le_right)
    rcases hWprimes d (Nat.mem_primeFactors.2 ⟨hd, hdW, Nat.card_pos.ne'⟩) with rfl | rfl
    · exact absurd hdK hKp
    · rfl
  have hQsylow : ∀ S : Sylow q ↥W, (↑S : Subgroup ↥W) ≤ K.subgroupOf W := by
    intro S
    have hTle : Subgroup.map W.subtype (↑S : Subgroup ↥W) ≤ M :=
      (Subgroup.map_subtype_le _).trans hWM
    have hTq : IsPGroup q ↥(Subgroup.map W.subtype (↑S : Subgroup ↥W)) := S.isPGroup.map _
    have hTK := le_map_pComplCore_of_isPGroup_of_lt hq hpq hbound hTle hTq
    have hS : (↑S : Subgroup ↥W) =
        (Subgroup.map W.subtype (↑S : Subgroup ↥W)).subgroupOf W := by
      rw [Subgroup.subgroupOf, Subgroup.comap_map_eq_self_of_injective W.subtype_injective]
    rw [hS]
    exact Subgroup.comap_mono hTK
  have hQcard : Nat.card ↥(K.subgroupOf W) = q ^ (Nat.card ↥W).factorization q :=
    natCard_eq_pow_factorization_of_sylow_le hQq hQsylow
  have hMMnorm : M ≤ normalizer ((⁅M, M⁆ : Subgroup G) : Set G) := le_normalizer_commutator_self M
  have hJnormalY : ((⁅M, M⁆ : Subgroup G).subgroupOf Y).Normal :=
    normal_subgroupOf_of_le_normalizer (hYM.trans hMMnorm)
  have := hJnormalY
  have hJnormalW : ((⁅M, M⁆ : Subgroup G).subgroupOf W).Normal :=
    normal_subgroupOf_of_le_normalizer (hWM.trans hMMnorm)
  have := hJnormalW
  have hYquot : IsPGroup q (↥Y ⧸ (⁅M, M⁆ : Subgroup G).subgroupOf Y) := by
    have htop : (⊤ : Subgroup (↥Y ⧸ (⁅M, M⁆ : Subgroup G).subgroupOf Y)) =
        Subgroup.map (QuotientGroup.mk' ((⁅M, M⁆ : Subgroup G).subgroupOf Y))
          (X.subgroupOf Y) := by
      have h1 : (X ⊔ ⁅M, M⁆ : Subgroup G).subgroupOf Y =
          X.subgroupOf Y ⊔ (⁅M, M⁆ : Subgroup G).subgroupOf Y := Subgroup.subgroupOf_sup hXY hMMY
      have h2 : (X ⊔ ⁅M, M⁆ : Subgroup G).subgroupOf Y = ⊤ := by
        rw [← hY, Subgroup.subgroupOf_self]
      rw [← Subgroup.map_top_of_surjective _
        (QuotientGroup.mk'_surjective ((⁅M, M⁆ : Subgroup G).subgroupOf Y)), ← h2, h1,
        Subgroup.map_sup, QuotientGroup.map_mk'_self, sup_bot_eq]
    have h1 : IsPGroup q ↥(X.subgroupOf Y) := hXq.of_equiv (subgroupOfEquivOfLe hXY).symm
    have h2 := h1.map (QuotientGroup.mk' ((⁅M, M⁆ : Subgroup G).subgroupOf Y))
    rw [← htop] at h2
    exact h2.of_equiv Subgroup.topEquiv
  have hWquot : IsPGroup q (↥W ⧸ (⁅M, M⁆ : Subgroup G).subgroupOf W) :=
    isPGroup_quotient_subgroupOf_of_le hWY (hWM.trans hMMnorm) hYquot
  have hidx : ¬ p ∣ ((⁅M, M⁆ : Subgroup G).subgroupOf W).index := by
    rw [Subgroup.index_eq_card]
    exact not_dvd_natCard_of_isPGroup hp hq hpq.ne hWquot
  have hJnil : Group.IsNilpotent ↥((⁅M, M⁆ : Subgroup G).subgroupOf W) := by
    have hnil : Group.IsNilpotent ↥(W ⊓ ⁅M, M⁆ : Subgroup G) := by
      refine FTS_beta_prime_derived_nilpotent h₁ h₂ G hG6 M hM (W ⊓ ⁅M, M⁆) inf_le_right ?_
      intro r hr
      have hdW : r ∣ Nat.card ↥W :=
        (Nat.dvd_of_mem_primeFactors hr).trans (Subgroup.card_dvd_of_le inf_le_left)
      rcases hWprimes r (Nat.mem_primeFactors.2
        ⟨Nat.prime_of_mem_primeFactors hr, hdW, Nat.card_pos.ne'⟩) with rfl | rfl
      · exact hpbeta
      · exact hqbeta
    have heq : ((⁅M, M⁆ : Subgroup G).subgroupOf W)
        = (W ⊓ ⁅M, M⁆ : Subgroup G).subgroupOf W := by
      rw [Subgroup.inf_subgroupOf_left]
    rw [heq]
    have := hnil
    exact Group.nilpotent_of_mulEquiv
      (subgroupOfEquivOfLe (inf_le_left : (W ⊓ ⁅M, M⁆ : Subgroup G) ≤ W)).symm
  obtain ⟨P, hPnormal, hPp, hPcard⟩ :=
    exists_normal_sylow_of_isNilpotent_normal (r := p) hJnil hidx
  have := hPnormal
  exact isNilpotent_of_normal_sylow_pair hWprimes hPp hQq hPcard hQcard

end

end CFSG.FeitThompson.Proofs
