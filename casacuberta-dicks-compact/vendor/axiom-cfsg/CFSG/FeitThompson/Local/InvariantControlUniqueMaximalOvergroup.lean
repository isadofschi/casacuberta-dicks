/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/InvariantControlUniqueMaximalOvergroup.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
import CFSG.FeitThompson.Definitions.PuigSubgroupIteration
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.PrimeCoreLargestNormalPSubgroup
import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
import CFSG.FeitThompson.Local.LowRankFittingDerivedNilpotent
import CFSG.FeitThompson.Local.MaximalIntersectionSylowNormalizerControl
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentDerivedNormalizerFactorization
import CFSG.FeitThompson.Local.NilpotentDerivedQuotientSylowNormalizer
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.PComplementControlSylowNormalizer
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeFixedKernelsEqualFitting
import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.RankThreeNormalAbelianSelfCentralizing
import CFSG.FeitThompson.Local.SharedFittingRankBound
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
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
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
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
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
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
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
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
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

variable {G : Type*} [Group G] [Finite G] {p d : ℕ} {M B : Subgroup G}

theorem fittingRaw_le_sup_pComplCore {X : Type*} [Group X] [Finite X] (hp : p.Prime)
    {S : Subgroup X} (hS : Nat.card ↥S = p ^ (Nat.card X).factorization p) :
    fittingRaw X ≤ S ⊔ pComplCore p X := by
  have := Fact.mk hp
  rw [fittingRaw_eq_iSup_pCore]
  refine iSup₂_le fun q hq => ?_
  have hq' : q.Prime := hq
  have := Fact.mk hq'
  rcases eq_or_ne q p with rfl | hqp
  · exact le_sup_of_le_left
      (IsPGroup.le_sylow_of_normal (isPGroup_pCore hq' X) (Sylow.ofCard S hS))
  · refine le_sup_of_le_right (le_pComplCore (pCore_normal q X) ?_)
    intro hmem
    obtain ⟨n, hn⟩ := (isPGroup_pCore hq' X).exists_card_eq
    have hdvd : p ∣ q ^ n := hn ▸ Nat.dvd_of_mem_primeFactors hmem
    exact hqp ((Nat.prime_dvd_prime_iff_eq hp hq').1 (hp.dvd_of_dvd_pow hdvd)).symm

theorem mixedFitting_le_sup_pComplCoreIn (hp : p.Prime) {H R : Subgroup G} (hRH : R ≤ H)
    (hRcard : Nat.card ↥R = p ^ (Nat.card ↥H).factorization p) :
    mixedFitting H ≤ R ⊔ pComplCoreIn p H := by
  have hR' : Nat.card ↥(R.subgroupOf H) = p ^ (Nat.card ↥H).factorization p := by
    rw [Nat.card_congr (subgroupOfEquivOfLe hRH).toEquiv, hRcard]
  have h := Subgroup.map_mono (f := H.subtype) (fittingRaw_le_sup_pComplCore hp hR')
  rw [Subgroup.map_sup, Subgroup.subgroupOf_map_subtype, inf_eq_left.2 hRH] at h
  rwa [mixedFitting_eq, pComplCoreIn_eq]

theorem elementaryAbelianPRank_fittingRaw_eq (hp : p.Prime) (H : Subgroup G) :
    elementaryAbelianPRank p ↥(fittingRaw ↥H) = elementaryAbelianPRank p ↥(mixedFitting H) :=
  elementaryAbelianPRank_eq_of_mulEquiv hp.one_lt
    ((Subgroup.equivMapOfInjective (fittingRaw ↥H) H.subtype H.subtype_injective).trans
      (MulEquiv.subgroupCongr (mixedFitting_eq H).symm))

theorem commutator_le_mixedFitting {H : Subgroup G} (hsolv : Group.IsSolvable ↥H)
    (hodd : Odd (Nat.card ↥H))
    (hrank : ∀ q : ℕ, q.Prime → elementaryAbelianPRank q ↥(mixedFitting H) ≤ 2) :
    ⁅H, H⁆ ≤ mixedFitting H := by
  have := hsolv
  have h := commutator_le_fittingRaw (G := ↥H) hodd
    (fun q hq => (elementaryAbelianPRank_fittingRaw_eq hq H).le.trans (hrank q hq))
  rw [← Subgroup.map_subtype_commutator, mixedFitting_eq]
  exact Subgroup.map_mono h

theorem le_sup_normalizer_of_le_normalizer (hp : p.Prime) {H T R : Subgroup G} (hTH : T ≤ H)
    (hHT : H ≤ normalizer (T : Set G)) (hRT : R ≤ T)
    (hRcard : Nat.card ↥R = p ^ (Nat.card ↥H).factorization p) :
    H ≤ T ⊔ normalizer (R : Set G) := by
  have := Fact.mk hp
  have hRH : R ≤ H := hRT.trans hTH
  have hTn : (T.subgroupOf H).Normal := by
    rw [Subgroup.normal_subgroupOf_iff hTH]
    intro h k hh hk
    exact Subgroup.le_normalizer_iff.1 hHT k hk h hh
  have hcard : Nat.card ↥(R.subgroupOf H)
      = p ^ (Nat.card ↥(T.subgroupOf H)).factorization p := by
    rw [Nat.card_congr (subgroupOfEquivOfLe hRH).toEquiv,
      Nat.card_congr (subgroupOfEquivOfLe hTH).toEquiv]
    exact natCard_eq_pow_factorization_of_le_of_le hp hRT hTH hRcard
  have hfr := normalizer_sup_eq_top_of_normal (X := ↥H) (p := p)
    (R := T.subgroupOf H) (P := R.subgroupOf H) (Subgroup.subgroupOf_mono H hRT) hcard
  have key := congrArg (fun K : Subgroup ↥H => K.map H.subtype) hfr
  simp only [Subgroup.map_sup, Subgroup.subgroupOf_map_subtype, inf_eq_left.2 hTH,
    ← MonoidHom.range_eq_map, Subgroup.range_subtype] at key
  rw [← key, ← Subgroup.subgroupOf_normalizer_eq hRH, Subgroup.subgroupOf_map_subtype]
  exact sup_le (le_sup_of_le_right inf_le_left) le_sup_left

theorem isUniqueMaximalOvergroup_of_control_le [IsSimpleGroup G] (hp : p.Prime)
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hM : IsCoatom M) (hB : ⊥ < B) (hBp : IsPGroup p ↥B) (hBM : B ≤ M)
    (hcontrol : ∀ K : Subgroup G, p.Coprime (Nat.card ↥K) →
      B ≤ normalizer (K : Set G) → K ≤ M) :
    IsUniqueMaximalOvergroup B M := by
  refine ⟨hM, hBM, ?_⟩
  by_contra hcon
  push Not at hcon
  obtain ⟨N₀, hN₀, hBN₀, hN₀M⟩ := hcon
  have : Nonempty {H : Subgroup G // IsCoatom H ∧ B ≤ H ∧ H ≠ M} := ⟨⟨N₀, hN₀, hBN₀, hN₀M⟩⟩
  obtain ⟨⟨H, hH, hBH, hHM⟩, hmaxc⟩ := Finite.exists_max
    (fun x : {H : Subgroup G // IsCoatom H ∧ B ≤ H ∧ H ≠ M} =>
      (Nat.card ((x : Subgroup G) ⊓ M : Subgroup G)).factorization p)
  obtain ⟨R, hBR, hRHM, hRcard⟩ :=
    exists_le_natCard_eq_pow_factorization hp (le_inf hBH hBM) hBp
  obtain ⟨P, hRP, hPM, hPcard⟩ := exists_le_natCard_eq_pow_factorization hp
    (hRHM.trans inf_le_right) (IsPGroup.of_card hRcard)
  have hNP : normalizer (P : Set G) ≤ M :=
    normalizer_le_of_control_of_coprime hna hodd hsolv hM hp hPM hPcard hB (hBR.trans hRP) hcontrol
  have hmax' : ∀ D : Subgroup G, IsCoatom D → D ≠ M → B ≤ D →
      p ^ (Nat.card (D ⊓ M : Subgroup G)).factorization p ≤
        p ^ (Nat.card (H ⊓ M : Subgroup G)).factorization p :=
    fun D hD hDM hBD => Nat.pow_le_pow_right hp.one_lt.le (hmaxc ⟨D, hD, hBD, hDM⟩)
  have hNR : normalizer (R : Set G) ≤ M :=
    normalizer_le_of_maximal_inf hp hM hB hmax' hBR hRcard hRP hPM hPcard hNP
  have hRH : R ≤ H := hRHM.trans inf_le_left
  have hRM : R ≤ M := hRHM.trans inf_le_right
  have hRHcard : Nat.card ↥R = p ^ (Nat.card ↥H).factorization p :=
    natCard_eq_pow_factorization_of_inf_of_normalizer_le (M := M) hp hRH hRcard hNR
  set D : Subgroup G := pComplCoreIn p H
  have hDM : D ≤ M :=
    hcontrol D (hp.coprime_iff_not_dvd.2 (not_dvd_natCard_pComplCoreIn hp H))
      (hBH.trans (le_normalizer_pComplCoreIn p H))
  have hDH : D ≤ H := pComplCoreIn_le p H
  have hFRD : mixedFitting H ≤ R ⊔ D := mixedFitting_le_sup_pComplCoreIn hp hRH hRHcard
  have hFM : mixedFitting H ≤ M := hFRD.trans (sup_le hRM hDM)
  have hHodd : Odd (Nat.card ↥H) := hodd.of_dvd_nat H.card_subgroup_dvd_card
  have hcomm : ⁅H, H⁆ ≤ R ⊔ D :=
    (commutator_le_mixedFitting (hsolv H hH.1) hHodd
      (forall_prime_elementaryAbelianPRank_mixedFitting_le_two hna hodd hsolv hH hM hHM
        hFM)).trans hFRD
  have hHnorm : H ≤ normalizer ((R ⊔ D : Subgroup G) : Set G) :=
    le_normalizer_of_commutator_le (sup_le hRH hDH) hcomm
  have hle : H ≤ M :=
    (le_sup_normalizer_of_le_normalizer hp (sup_le hRH hDH) hHnorm le_sup_left hRHcard).trans
      (sup_le (sup_le hRM hDM) hNR)
  rcases eq_or_lt_of_le hle with h | h
  · exact hHM h
  · exact hM.1 (hH.2 M h)

theorem isUniqueMaximalOvergroup_of_control_le_elementaryAbelian [IsSimpleGroup G] (hp : p.Prime)
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hM : IsCoatom M) (hBe : IsElementaryAbelian p B) (hBcard : Nat.card ↥B = p ^ d) (hd : 2 ≤ d)
    (hBM : B ≤ M)
    (hcontrol : ∀ K : Subgroup G, p.Coprime (Nat.card ↥K) →
      B ≤ normalizer (K : Set G) → K ≤ M) :
    IsUniqueMaximalOvergroup B M := by
  refine isUniqueMaximalOvergroup_of_control_le hp hna hodd hsolv hM ?_ hBe.isPGroup hBM hcontrol
  rw [bot_lt_iff_ne_bot, Ne, ← Subgroup.card_eq_one, hBcard]
  have : 1 < p ^ d := Nat.one_lt_pow (by omega) hp.one_lt
  omega

theorem isUniqueMaximalOvergroup_of_control_le_pi [IsSimpleGroup G] (hp : p.Prime)
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hM : IsCoatom M) (hBiso : Nonempty (↥B ≃* (Fin d → Multiplicative (ZMod p)))) (hd : 2 ≤ d)
    (hBM : B ≤ M)
    (hcontrol : ∀ K : Subgroup G, p.Coprime (Nat.card ↥K) →
      B ≤ normalizer (K : Set G) → K ≤ M) :
    IsUniqueMaximalOvergroup B M := by
  have := Fact.mk hp
  obtain ⟨e⟩ := hBiso
  have hBcard : Nat.card ↥B = p ^ d := by rw [Nat.card_congr e.toEquiv]; simp
  exact isUniqueMaximalOvergroup_of_control_le_elementaryAbelian hp hna hodd hsolv hM
    (isElementaryAbelian_of_nonempty_mulEquiv_pi ⟨e⟩) hBcard hd hBM hcontrol

end

end CFSG.FeitThompson
