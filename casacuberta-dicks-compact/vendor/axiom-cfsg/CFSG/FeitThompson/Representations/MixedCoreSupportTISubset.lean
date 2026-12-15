/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/MixedCoreSupportTISubset.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Representations.DadeIntegerIsometry
import CFSG.FeitThompson.Representations.DadeMapRestrictsInductionTI
import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
public import CFSG.FeitThompson.Representations.FrobeniusReciprocityClassFunctions
import CFSG.FeitThompson.Representations.InductionIntegerIsometryTISupport
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
import CFSG.FeitThompson.Representations.TISetDadeData
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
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
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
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
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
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
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise
open CFSG.FeitThompson
open CFSG.FeitThompson.Prep03
  (mixedSupport cyclicTIsetConjIn hallCoreIn conjSet)
open CFSG.FeitThompson.Prep05 (IsMinimalSimpleOdd hallCoreOf)

attribute [local instance] CFSG.FeitThompson.subgroupFintype

universe u

variable {G : Type*} [Group G]

theorem mem_mixedSupport_iff {S W₁ W₂ : Subgroup G} {z : G} :
    z ∈ mixedSupport S W₁ W₂ ↔
      (z ∈ hallCoreIn S ∧ z ≠ 1) ∨
        ∃ s ∈ S, ∃ v ∈ cyclicTIset W₁ W₂, s⁻¹ * v * s = z := by
  simp only [mixedSupport, cyclicTIsetConjIn, conjSet, Set.mem_union, Set.mem_sdiff,
    Set.mem_singleton_iff, SetLike.mem_coe, Set.mem_iUnion, Set.mem_image, exists_prop]

theorem mem_cyclicTIsetConjIn_iff {S W₁ W₂ : Subgroup G} {z : G} :
    z ∈ cyclicTIsetConjIn W₁ W₂ S ↔ ∃ s ∈ S, ∃ v ∈ cyclicTIset W₁ W₂, s⁻¹ * v * s = z := by
  simp only [cyclicTIsetConjIn, conjSet, Set.mem_iUnion, Set.mem_image, exists_prop,
    SetLike.mem_coe]

theorem eq_one_of_conj_eq_one {s v : G} (h : s⁻¹ * v * s = 1) : v = 1 := by
  have h2 : s * (s⁻¹ * v * s) * s⁻¹ = s * 1 * s⁻¹ := by rw [h]
  group at h2
  exact h2

theorem orderOf_conj_inv (g x : G) : orderOf (g⁻¹ * x * g) = orderOf x :=
  (SemiconjBy.orderOf_eq g⁻¹ (show g⁻¹ * x = g⁻¹ * x * g * g⁻¹ by group)).symm

theorem orderOf_eq_of_card_prime {W : Subgroup G} (hW : (Nat.card W).Prime) {x : G} (hx : x ∈ W)
    (hx1 : x ≠ 1) : orderOf x = Nat.card W := by
  rcases hW.eq_one_or_self_of_dvd _ (W.orderOf_dvd_natCard hx) with h | h
  · exact absurd (orderOf_eq_one_iff.1 h) hx1
  · exact h

theorem orderOf_of_mem_cyclicTIset {W₁ W₂ : Subgroup G}
    (hdp : IsInternalDirectProduct (W₁ ⊔ W₂) W₁ W₂)
    (hq : (Nat.card W₁).Prime) (hp : (Nat.card W₂).Prime) (hpq : Nat.card W₁ ≠ Nat.card W₂)
    {v : G} (hv : v ∈ cyclicTIset W₁ W₂) : orderOf v = Nat.card W₁ * Nat.card W₂ := by
  have hvmul : v ∈ (W₁ : Set G) * (W₂ : Set G) :=
    hdp.coe_eq_mul ▸ (SetLike.mem_coe.2 (mem_cyclicTIset.1 hv).1)
  obtain ⟨x, hx, y, hy, rfl⟩ := hvmul
  have hx1 : x ≠ 1 := by
    rintro rfl
    exact (mem_cyclicTIset.1 hv).2.2 (by simpa using hy)
  have hy1 : y ≠ 1 := by
    rintro rfl
    exact (mem_cyclicTIset.1 hv).2.1 (by simpa using hx)
  have hox : orderOf x = Nat.card W₁ := orderOf_eq_of_card_prime hq hx hx1
  have hoy : orderOf y = Nat.card W₂ := orderOf_eq_of_card_prime hp hy hy1
  rw [(hdp.commute hx hy).orderOf_mul_eq_mul_orderOf_of_coprime (by
    rw [hox, hoy]; exact (Nat.coprime_primes hq hp).2 hpq), hox, hoy]

section Mixed

variable {S W₁ W₂ : Subgroup G}
  (hTIP : IsTIWithNormalizer ((hallCoreIn S : Set G) \ {1}) S)
  (hTIV : IsTIWithNormalizer (cyclicTIset W₁ W₂) (W₁ ⊔ W₂))
  (hW : (W₁ ⊔ W₂ : Subgroup G) ≤ S)
  (hdp : IsInternalDirectProduct (W₁ ⊔ W₂) W₁ W₂)
  (hq : (Nat.card W₁).Prime) (hp : (Nat.card W₂).Prime) (hpq : Nat.card W₁ ≠ Nat.card W₂)
  (hcard : Nat.card (hallCoreIn S) = Nat.card W₂ ^ Nat.card W₁)

theorem one_notMem_mixedSupport : (1 : G) ∉ mixedSupport S W₁ W₂ := by
  rw [mem_mixedSupport_iff]
  rintro (⟨-, h⟩ | ⟨s, -, v, hv, hsv⟩)
  · exact h rfl
  · exact one_notMem_cyclicTIset (eq_one_of_conj_eq_one hsv ▸ hv)

include hW in
theorem mixedSupport_subset : mixedSupport S W₁ W₂ ⊆ (S : Set G) \ {1} := by
  intro z hz
  refine ⟨?_, fun h => one_notMem_mixedSupport ((Set.mem_singleton_iff.1 h) ▸ hz)⟩
  rcases mem_mixedSupport_iff.1 hz with ⟨hzP, -⟩ | ⟨s, hs, v, hv, rfl⟩
  · exact Subgroup.map_subtype_le _ hzP
  · exact S.mul_mem (S.mul_mem (S.inv_mem hs) (hW (cyclicTIset_subset_coe hv))) hs

include hq hp hpq hcard in
theorem not_dvd_orderOf_of_mem_hallCoreIn {z : G} (hz : z ∈ hallCoreIn S) :
    ¬ Nat.card W₁ ∣ orderOf z := by
  intro hdvd
  have h1 : Nat.card W₁ ∣ Nat.card W₂ ^ Nat.card W₁ :=
    hcard ▸ hdvd.trans ((hallCoreIn S).orderOf_dvd_natCard hz)
  exact hpq ((Nat.prime_dvd_prime_iff_eq hq hp).1 (hq.dvd_of_dvd_pow h1))

include hdp hq hp hpq in
theorem dvd_orderOf_of_mem_cyclicTIsetConjIn {z : G} (hz : z ∈ cyclicTIsetConjIn W₁ W₂ S) :
    Nat.card W₁ ∣ orderOf z := by
  obtain ⟨s, -, v, hv, rfl⟩ := mem_cyclicTIsetConjIn_iff.1 hz
  rw [orderOf_conj_inv, orderOf_of_mem_cyclicTIset hdp hq hp hpq hv]
  exact Dvd.intro _ rfl

include hTIP hTIV hW hdp hq hp hpq hcard in
theorem conj_mem_mixedSupport_iff {z : G} (hz : z ∈ mixedSupport S W₁ W₂) (g : G) :
    g⁻¹ * z * g ∈ mixedSupport S W₁ W₂ ↔ g ∈ S := by
  refine ⟨fun hgz => ?_, fun hg => ?_⟩
  · rcases mem_mixedSupport_iff.1 hz with hzP | hzV
    · rcases mem_mixedSupport_iff.1 hgz with hgzP | hgzV
      ·
        by_contra hg
        refine Set.disjoint_left.1 (hTIP.disjoint_image_conj_inv hg) ⟨hgzP.1, ?_⟩ ?_
        · simpa using hgzP.2
        · exact ⟨z, ⟨hzP.1, by simpa using hzP.2⟩, rfl⟩
      ·
        refine absurd (dvd_orderOf_of_mem_cyclicTIsetConjIn hdp hq hp hpq
          (mem_cyclicTIsetConjIn_iff.2 hgzV)) ?_
        rw [orderOf_conj_inv]
        exact not_dvd_orderOf_of_mem_hallCoreIn hq hp hpq hcard hzP.1
    · rcases mem_mixedSupport_iff.1 hgz with hgzP | hgzV
      ·
        refine absurd ?_ (not_dvd_orderOf_of_mem_hallCoreIn hq hp hpq hcard hgzP.1)
        rw [orderOf_conj_inv]
        exact dvd_orderOf_of_mem_cyclicTIsetConjIn hdp hq hp hpq
          (mem_cyclicTIsetConjIn_iff.2 hzV)
      ·
        obtain ⟨s, hs, v, hv, hsv⟩ := hzV
        obtain ⟨t, ht, w, hw, htw⟩ := hgzV
        set k : G := s * g * t⁻¹ with hk
        have hkv : k⁻¹ * v * k = w := by
          have h1 : g⁻¹ * (s⁻¹ * v * s) * g = t⁻¹ * w * t := by rw [hsv, htw]
          have h2 : t * (g⁻¹ * (s⁻¹ * v * s) * g) * t⁻¹ = t * (t⁻¹ * w * t) * t⁻¹ := by rw [h1]
          rw [hk]
          group at h2 ⊢
          exact h2
        have hkW : k ∈ (W₁ ⊔ W₂ : Subgroup G) := by
          by_contra hkn
          exact Set.disjoint_left.1 (hTIV.disjoint_image_conj_inv hkn) hw ⟨v, hv, hkv⟩
        have hgk : g = s⁻¹ * k * t := by rw [hk]; group
        rw [hgk]
        exact S.mul_mem (S.mul_mem (S.inv_mem hs) (hW hkW)) ht
  · rcases mem_mixedSupport_iff.1 hz with ⟨hzP, hz1⟩ | ⟨s, hs, v, hv, rfl⟩
    · refine mem_mixedSupport_iff.2 (Or.inl ⟨?_, ?_⟩)
      · have h := le_normalizer_map_subtype_hallCore S hg
        rw [Subgroup.mem_set_normalizer_iff''] at h
        exact (h z).1 hzP
      · exact fun hc => hz1 (eq_one_of_conj_eq_one hc)
    · exact mem_mixedSupport_iff.2 (Or.inr ⟨s * g, S.mul_mem hs hg, v, hv, by group⟩)

include hTIP hTIV hW hdp hq hp hpq hcard in
theorem isTIWithNormalizer_mixedSupport (hPne : hallCoreIn S ≠ ⊥) :
    IsTIWithNormalizer (mixedSupport S W₁ W₂) S :=
  let ⟨x, hx1⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 hPne
  isTIWithNormalizer_of_transporter
    ⟨(x : G), mem_mixedSupport_iff.2 (Or.inl ⟨x.2, fun h => hx1 (Subtype.ext h)⟩)⟩
    one_notMem_mixedSupport
    fun _ hz g => conj_mem_mixedSupport_iff hTIP hTIV hW hdp hq hp hpq hcard hz g

end Mixed

theorem FCH_type_p_core_mixed_ti
    (h₁ : Statements.FNI_type_p_elementary_core_structure.{u}) :
    Statements.FCH_type_p_core_mixed_ti.{u} := by
  intro G _ _ hG S U W₁ W₂ hS
  have hG' : IsMinimalSimpleOdd G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.forall_isSolvable⟩
  obtain ⟨-, hp, hq, -, -, hpq, -, -, -, -, -, -, -, hcard, -, -, hPne, -, -, -, -, -, hTIP, -⟩ :=
    h₁ G hG' S U W₁ W₂ hS.isCoatom hS.config (Nat.card ↥W₂) (Nat.card ↥W₁) rfl rfl
  have hHC : ∀ M : Subgroup G, hallCoreIn M = hallCoreOf M := fun _ => rfl
  rw [← hHC] at hTIP hcard hPne
  have hW : (W₁ ⊔ W₂ : Subgroup G) ≤ S := sup_le hS.config.le_M_W₁ hS.config.le_M_W₂
  have hTI : IsTIWithNormalizer (mixedSupport S W₁ W₂) S :=
    isTIWithNormalizer_mixedSupport hTIP hS.config.isTIWithNormalizer_cyclicTIset hW
      hS.config.isInternalDirectProduct_sup hq hp (Ne.symm hpq) hcard hPne
  refine ⟨hTI.nonempty, fun s hs => ?_, mixedSupport_subset hW, hTI, fun a ha => ?_,
    fun f t hfc htc hf ht => ?_, fun f hf hfv => ?_, fun A0 J hDA _ _ hD f hfc hf => ?_⟩
  ·
    exact mem_normalizer_iff_conjInv_image_eq.1 (by rw [hTI.normalizer_eq]; exact hs)
  ·
    exact (hTI.inf_centralizer_eq ha).symm
  ·
    exact hTI.cfInner_indClassFun (mem_dadeDomain.2 ⟨hfc, hf⟩) (mem_dadeDomain.2 ⟨htc, ht⟩)
  ·
    exact hTI.indClassFun_mem_virtualChars (mem_dadeZDomain.2 ⟨hf, hfv⟩)
  ·
    exact (dadeMap_apply_coe hD _).symm.trans
      (dadeMap_eq_indClassFun hD hTI hDA f (mem_dadeDomain.2 ⟨hfc, hf⟩))

end

end CFSG.FeitThompson.Proofs
