/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/FittingSharpTISetNormalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedFittingComplementCoreEquality
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NormalBetaSylowControlsFittingPrimes
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
import CFSG.FeitThompson.OddOrder.MaximalSubgroupsSelfNormalizing
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
import CFSG.FeitThompson.OddOrder.SigmaCentralizerTransitivity
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.TINormalCentralSectionGeometry
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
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
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.CategoryTheory.Category.Init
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
public import Mathlib.GroupTheory.Coset.Card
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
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
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Volume.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.Basify
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Echelon.Zsqrtd
import Mathlib.Tactic.Inclusion.Extension.Core.Core
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Topology.Sheaves.Init

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise _root_.CFSG.FeitThompson

variable {G : Type*} [Group G] [Finite G] {q : ℕ} {M : Subgroup G}

theorem mixedFitting_ne_bot_of_normal_sylow (hq : q ∈ betaPrimes ↥M) (S : Sylow q ↥M)
    (hSnormal : (S : Subgroup ↥M).Normal) : mixedFitting M ≠ ⊥ := by
  have hqp : q.Prime := prime_of_mem_betaPrimes hq
  have := Fact.mk hqp
  have hSbot : (S : Subgroup ↥M) ≠ ⊥ := by
    intro h
    have hcard : Nat.card (S : Subgroup ↥M) = q ^ (Nat.card ↥M).factorization q :=
      S.card_eq_multiplicity
    have hpos : 0 < (Nat.card ↥M).factorization q :=
      hqp.factorization_pos_of_dvd Nat.card_pos.ne' (dvd_card_of_mem_betaPrimes hq)
    rw [h, Subgroup.card_bot] at hcard
    exact (Nat.one_lt_pow hpos.ne' hqp.one_lt).ne' hcard.symm
  have hle : (S : Subgroup ↥M) ≤ fittingRaw ↥M :=
    le_fittingRaw_of_isPGroup hqp hSnormal S.isPGroup
  intro hbot
  rw [mixedFitting_eq] at hbot
  have h2 : (S : Subgroup ↥M).map M.subtype ≤ ⊥ := hbot ▸ Subgroup.map_mono hle
  exact hSbot ((Subgroup.map_eq_bot_iff_of_injective _ M.subtype_injective).1 (le_bot_iff.1 h2))

omit [Finite G] in
theorem sharp_nonempty_of_ne_bot {F : Subgroup G} (h : F ≠ ⊥) : (sharp F).Nonempty := by
  obtain ⟨⟨x, hx⟩, hx1⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 h
  exact ⟨x, hx, by simpa using hx1⟩

omit [Finite G] in
theorem conjSet_inv_eq_conj_image (D : Set G) (g : G) :
    conjSet D g⁻¹ = MulAut.conj g '' D := by
  simp [conjSet, MulAut.conj]

theorem normalizer_sharp_mixedFitting_eq [IsSimpleGroup G] (hM : IsCoatom M)
    (hq : q ∈ betaPrimes ↥M) (S : Sylow q ↥M) (hSnormal : (S : Subgroup ↥M).Normal) :
    normalizer (sharp (mixedFitting M)) = M := by
  have hbot := mixedFitting_ne_bot_of_normal_sylow hq S hSnormal
  have hsharp : sharp (mixedFitting M) = (mixedFitting M : Set G) \ {1} := rfl
  rw [hsharp, normalizer_sdiff_singleton_one]
  exact normalizer_eq_of_isCoatom hM hbot (mixedFitting_le M) (le_normalizer_mixedFitting M)

theorem inter_conjSet_sharp_mixedFitting_eq_empty [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) (hM : IsCoatom M)
    (hq : q ∈ betaPrimes ↥M) (S : Sylow q ↥M) (hSnormal : (S : Subgroup ↥M).Normal)
    (hFS : mixedFitting M ≤ sigmaCore M) {g : G} (hg : g ∉ M) :
    sharp (mixedFitting M) ∩ conjSet (sharp (mixedFitting M)) g = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  rintro x ⟨⟨hxF, hx1⟩, y, ⟨hyF, -⟩, rfl⟩
  set F : Subgroup G := mixedFitting M with hFdef
  set D : Subgroup G := F ⊓ MulAut.conj g⁻¹ • F with hDdef
  have hmemD : g⁻¹ * y * g ∈ D := by
    refine ⟨hxF, ?_⟩
    rw [conj_smul_eq_map_conj]
    exact ⟨y, hyF, by simp⟩
  have hne1 : g⁻¹ * y * g ≠ 1 := fun h => hx1 (by simp [h])
  have hDbot : D ≠ ⊥ := fun h => hne1 (Subgroup.mem_bot.1 (h ▸ hmemD))
  have hDlt : 1 < Nat.card ↥D :=
    lt_of_le_of_ne Nat.card_pos (Ne.symm fun h => hDbot (Subgroup.card_eq_one.1 h))
  obtain ⟨p, hpmem⟩ := Nat.nonempty_primeFactors.2 hDlt
  have hp : p.Prime := Nat.prime_of_mem_primeFactors hpmem
  obtain ⟨w, hwD, hwo⟩ := exists_mem_orderOf_eq_of_dvd hp (Nat.dvd_of_mem_primeFactors hpmem)
  set P : Subgroup G := zpowers w with hPdef
  have hPcard : Nat.card ↥P = p := by rw [hPdef, Nat.card_zpowers, hwo]
  have hPp : IsPGroup p ↥P := IsPGroup.of_card (n := 1) (by simpa using hPcard)
  have hPF : P ≤ F := zpowers_le.2 hwD.1
  have hPg : P ≤ MulAut.conj g⁻¹ • F := zpowers_le.2 hwD.2
  have hpσ : p ∈ sigmaPrimes M := by
    refine isPiSubgroup_iff.1 ((isPiSubgroup_sigmaCore M).of_le (hPF.trans hFS)) p ?_
    exact Nat.mem_primeFactors.2 ⟨hp, hPcard ▸ dvd_rfl, by rw [hPcard]; exact hp.pos.ne'⟩
  have hPFraw : P ≤ (fittingRaw ↥M).map M.subtype := by rw [← mixedFitting_eq]; exact hPF
  have hCM : centralizer (P : Set G) ≤ M :=
    centralizer_le_of_natCard_eq_prime_of_le_fitting_of_sylow hna hodd hsolv hM hq S hSnormal
      hp hPFraw hPcard
  have hPM : P ≤ MulAut.conj (1 : G) • M := by
    simpa using hPF.trans (mixedFitting_le M)
  have hPMg : P ≤ MulAut.conj g⁻¹ • M := by
    refine hPg.trans ?_
    rw [conj_smul_eq_map_conj, conj_smul_eq_map_conj]
    exact Subgroup.map_mono (mixedFitting_le M)
  obtain ⟨c, hc, hconj⟩ := exists_mem_centralizer_conj_smul_of_mem_sigmaPrimes hna hodd hsolv hM
    hpσ hPp hPM hPMg
  have hcM : c ∈ M := hCM hc
  have hcfix : MulAut.conj c • M = M := mem_normalizer_iff_conj_smul_eq.1 (M.le_normalizer hcM)
  have hgM : MulAut.conj g⁻¹ • M = M := by
    rw [← hconj]
    simpa using hcfix
  refine hg ?_
  have hginv : g⁻¹ ∈ normalizer (M : Set G) := mem_normalizer_iff_conj_smul_eq.2 hgM
  have hg' : g ∈ normalizer (M : Set G) := by
    simpa using (normalizer (M : Set G)).inv_mem hginv
  rwa [normalizer_coe_eq_of_isCoatom hna hM] at hg'

theorem isTIWithNormalizer_sharp_mixedFitting
    (hMN : normalizer (sharp (mixedFitting M)) = M) (hbot : mixedFitting M ≠ ⊥)
    (hdisj : ∀ g : G, g ∉ M →
      sharp (mixedFitting M) ∩ conjSet (sharp (mixedFitting M)) g = ∅) :
    IsTIWithNormalizer (sharp (mixedFitting M)) M where
  nonempty := sharp_nonempty_of_ne_bot hbot
  one_notMem := one_notMem_sharp _
  normalizer_eq := hMN
  disjoint_conj_image g hg := by
    have hginv : g⁻¹ ∉ M := fun hc => hg (by simpa using M.inv_mem hc)
    rw [Set.disjoint_iff_inter_eq_empty, ← conjSet_inv_eq_conj_image]
    exact hdisj g⁻¹ hginv

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open CFSG.FeitThompson _root_.Subgroup

universe u

theorem FBG_normal_beta_sylow_fitting_ti :
    Statements.FBG_normal_beta_sylow_fitting_ti.{u} := by
  intro G _ _ hG M hM q hq _ Q hQnormal hFS
  have := hG.isSimpleGroup
  refine ⟨normalizer_sharp_mixedFitting_eq hM hq Q hQnormal, fun g hg =>
    inter_conjSet_sharp_mixedFitting_eq_empty hG.not_isMulCommutative hG.odd_natCard
      hG.isSolvable hM hq Q hQnormal hFS hg⟩

end

end CFSG.FeitThompson.Proofs
