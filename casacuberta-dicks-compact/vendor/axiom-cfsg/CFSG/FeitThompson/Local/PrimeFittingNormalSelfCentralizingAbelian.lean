/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/PrimeFittingNormalSelfCentralizingAbelian.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
import CFSG.FeitThompson.Foundations.OrderDescentProperSubgroup
import CFSG.FeitThompson.Foundations.PrimeCoreLargestNormalPSubgroup
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.FittingOverlapPrimeCoreNoncyclic
import CFSG.FeitThompson.Local.FittingSupportExcludesNormalCore
import CFSG.FeitThompson.Local.InvariantRankTwoFactorsFixedFreeCycle
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NormalAbelianSylowInPrimeCore
import CFSG.FeitThompson.Local.NormalPlaneElementCentralizerIndex
import CFSG.FeitThompson.Local.PComplCoreCentralizerInAmbient
import CFSG.FeitThompson.Local.PCoreSelfCentralizingNoNormalComplement
public import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.SimpleGroupNormalizerProper
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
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
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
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
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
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
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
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

variable {G : Type*} [Group G] [Finite G] {p : ℕ}

theorem tCore_eq_pCore {X : Type*} [Group X] [Finite X] (h : pComplCore p X = ⊥) :
    tCore p X = pCore p X := by
  have hinj : Function.Injective (QuotientGroup.mk' (pComplCore p X)) := by
    rw [← MonoidHom.ker_eq_bot_iff, QuotientGroup.ker_mk']
    exact h
  have hmap : (pCore p X).map (QuotientGroup.mk' (pComplCore p X))
      = pCore p (X ⧸ pComplCore p X) :=
    map_pCore_of_mulEquiv p
      (MulEquiv.ofBijective _ ⟨hinj, QuotientGroup.mk'_surjective _⟩)
  rw [tCore_eq_comap, ← hmap, Subgroup.comap_map_eq_self_of_injective hinj]

omit [Finite G] in
theorem centralizer_subgroupOf_eq_iff {P A : Subgroup G} (hAP : A ≤ P) :
    centralizer ((A.subgroupOf P : Subgroup ↥P) : Set ↥P) = A.subgroupOf P
      ↔ P ⊓ centralizer (A : Set G) = A := by
  rw [centralizer_subgroupOf hAP]
  refine ⟨fun hh => ?_, fun hh => by rw [hh]⟩
  have h2 := congrArg (fun K => Subgroup.map P.subtype K) hh
  simp only [Subgroup.subgroupOf_map_subtype] at h2
  rwa [inf_right_comm, inf_idem, inf_eq_left.2 hAP] at h2

theorem pComplCoreIn_eq_bot_iff (q : ℕ) (X : Subgroup G) :
    pComplCoreIn q X = ⊥ ↔ pComplCore q ↥X = ⊥ := by
  rw [pComplCoreIn_eq, Subgroup.map_eq_bot_iff_of_injective _ X.subtype_injective]

structure IsPrimeFittingSylowSetup (p : ℕ) (M P A : Subgroup G) : Prop where
  isCoatom : IsCoatom M
  isSolvable : Group.IsSolvable ↥M
  odd : Odd (Nat.card ↥M)
  prime : p.Prime
  mixedFitting_ne_bot : mixedFitting M ≠ ⊥
  isPGroup_mixedFitting : IsPGroup p ↥(mixedFitting M)
  sylow_le : P ≤ M
  card_sylow : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p
  le_sylow : A ≤ P
  normal : (A.subgroupOf P).Normal
  isMulCommutative : IsMulCommutative ↥A
  centralizer_inf_eq : P ⊓ centralizer (A : Set G) = A

namespace IsPrimeFittingSylowSetup

variable {M P A : Subgroup G} (h : IsPrimeFittingSylowSetup p M P A)

include h

theorem le_of_le : A ≤ M := h.le_sylow.trans h.sylow_le

theorem ne_top : M ≠ ⊤ := h.isCoatom.1

theorem centralizer_subgroupOf_eq :
    centralizer ((A.subgroupOf P : Subgroup ↥P) : Set ↥P) = A.subgroupOf P :=
  (centralizer_subgroupOf_eq_iff h.le_sylow).2 h.centralizer_inf_eq

theorem isPGroup_fittingRaw : IsPGroup p ↥(fittingRaw ↥M) := by
  have hF := h.isPGroup_mixedFitting
  rw [mixedFitting_eq] at hF
  exact hF.of_injective
    (Subgroup.equivMapOfInjective (fittingRaw ↥M) M.subtype M.subtype_injective).toMonoidHom
    (MulEquiv.injective _)

theorem pComplCore_eq_bot : pComplCore p ↥M = ⊥ :=
  have := h.isSolvable
  pComplCore_eq_bot_of_isPGroup_fittingRaw h.prime ↥M h.isPGroup_fittingRaw

theorem fittingRaw_eq_pCore : fittingRaw ↥M = pCore p ↥M :=
  have := h.isSolvable
  fittingRaw_eq_pCore_of_pComplCore_eq_bot h.prime h.pComplCore_eq_bot

theorem card_subgroupOf : Nat.card ↥(P.subgroupOf M) = p ^ (Nat.card ↥M).factorization p := by
  rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe h.sylow_le).toEquiv, h.card_sylow]

theorem mixedFitting_le_sylow : mixedFitting M ≤ P := by
  have := Fact.mk h.prime
  have h1 : fittingRaw ↥M ≤ P.subgroupOf M := by
    rw [h.fittingRaw_eq_pCore]
    have h2 := pCore_le_sylow h.prime (Sylow.ofCard (P.subgroupOf M) h.card_subgroupOf)
    rwa [Sylow.coe_ofCard] at h2
  calc mixedFitting M = (fittingRaw ↥M).map M.subtype := mixedFitting_eq M
    _ ≤ (P.subgroupOf M).map M.subtype := Subgroup.map_mono h1
    _ = P ⊓ M := Subgroup.subgroupOf_map_subtype P M
    _ = P := inf_eq_left.2 h.sylow_le

theorem subgroupOf_le_subgroupOf : A.subgroupOf M ≤ P.subgroupOf M := fun {_} hx =>
  Subgroup.mem_subgroupOf.2 (h.le_sylow (Subgroup.mem_subgroupOf.1 hx))

theorem le_mixedFitting : A ≤ mixedFitting M := by
  have := h.isSolvable
  have := h.isMulCommutative
  have hPnorm : P ≤ normalizer (A : Set G) :=
    le_normalizer_of_normal_subgroupOf h.le_sylow h.normal
  have hnorm : ((A.subgroupOf M).subgroupOf (P.subgroupOf M)).Normal := by
    refine (Subgroup.normal_subgroupOf_iff_le_normalizer h.subgroupOf_le_subgroupOf).2 ?_
    refine Subgroup.le_normalizer_iff.2 fun x hx y hy => ?_
    have hxP : (x : G) ∈ P := Subgroup.mem_subgroupOf.1 hx
    have hyA : (y : G) ∈ A := Subgroup.mem_subgroupOf.1 hy
    exact Subgroup.mem_subgroupOf.2
      (by simpa using Subgroup.le_normalizer_iff.1 hPnorm (x : G) hxP (y : G) hyA)
  have hle := le_tCore_of_normal_abelian_of_natCard_eq (G := ↥M) h.prime h.odd h.card_subgroupOf
    h.subgroupOf_le_subgroupOf hnorm inferInstance
  rw [tCore_eq_pCore h.pComplCore_eq_bot, ← h.fittingRaw_eq_pCore] at hle
  have h2 := Subgroup.map_mono (f := M.subtype) hle
  rwa [Subgroup.subgroupOf_map_subtype, inf_eq_left.2 h.le_of_le, ← mixedFitting_eq] at h2

theorem centreIn_mixedFitting_ne_bot : centreIn (mixedFitting M) ≠ ⊥ := by
  have hnt : Nontrivial ↥(mixedFitting M) :=
    (Subgroup.nontrivial_iff_ne_bot _).2 h.mixedFitting_ne_bot
  rw [centreIn_eq_map_center, Ne,
    Subgroup.map_eq_bot_iff_of_injective _ (mixedFitting M).subtype_injective]
  exact Group.IsNilpotent.center_ne_bot ↥(mixedFitting M)

theorem centreIn_mixedFitting_le : centreIn (mixedFitting M) ≤ A := by
  rw [← h.centralizer_inf_eq]
  refine le_inf ((centreIn_le _).trans h.mixedFitting_le_sylow) ?_
  exact (centreIn_le_centralizer _).trans
    (Subgroup.centralizer_le fun _ hx => h.le_mixedFitting hx)

theorem normalizer_centreIn_mixedFitting_eq [IsSimpleGroup G] :
    normalizer ((centreIn (mixedFitting M) : Subgroup G) : Set G) = M := by
  set Z := centreIn (mixedFitting M)
  have hbot : ⊥ < Z := bot_lt_iff_ne_bot.2 h.centreIn_mixedFitting_ne_bot
  have htop : Z < ⊤ :=
    lt_of_le_of_lt ((centreIn_le _).trans (mixedFitting_le M))
      (lt_of_le_of_ne le_top h.ne_top)
  have hlt : normalizer (Z : Set G) < ⊤ := normalizer_lt_top_of_isSimpleGroup hbot htop
  rcases eq_or_lt_of_le (le_normalizer_centreIn_mixedFitting M) with heq | hlt2
  · exact heq.symm
  · exact absurd (h.isCoatom.2 _ hlt2) hlt.ne

theorem centralizer_le [IsSimpleGroup G] : centralizer (A : Set G) ≤ M :=
  calc centralizer (A : Set G)
      ≤ centralizer ((centreIn (mixedFitting M) : Subgroup G) : Set G) :=
        Subgroup.centralizer_le fun _ hx => h.centreIn_mixedFitting_le hx
    _ ≤ normalizer ((centreIn (mixedFitting M) : Subgroup G) : Set G) :=
        Subgroup.centralizer_le_normalizer _
    _ = M := h.normalizer_centreIn_mixedFitting_eq

theorem pComplCore_centralizer_eq_bot [IsSimpleGroup G] :
    pComplCore p ↥(centralizer (A : Set G)) = ⊥ := by
  have := h.isSolvable
  have hCM : centralizer (A : Set G) ≤ M := h.centralizer_le
  have hAp : IsPGroup p ↥A := (IsPGroup.of_card h.card_sylow).to_le h.le_sylow
  have key := pComplCore_centralizer_map_subtype_le_pComplCore (G := ↥M) h.prime
    (R := A.subgroupOf M) hAp.comap_subtype
  rw [h.pComplCore_eq_bot, le_bot_iff,
    Subgroup.map_eq_bot_iff_of_injective _ (Subgroup.subtype_injective _)] at key
  rw [centralizer_subgroupOf h.le_of_le, inf_eq_right.2 hCM] at key
  have hpi := map_piCore_of_mulEquiv {q : ℕ | q.Prime ∧ q ≠ p}
    (Subgroup.subgroupOfEquivOfLe hCM)
  rw [pComplCore_eq_piCore] at key ⊢
  rw [← hpi, key, Subgroup.map_bot]

theorem pComplCoreIn_centralizer_eq_bot [IsSimpleGroup G] :
    pComplCoreIn p (centralizer (A : Set G)) = ⊥ :=
  (pComplCoreIn_eq_bot_iff p _).2 h.pComplCore_centralizer_eq_bot

end IsPrimeFittingSylowSetup

theorem isPrimeFittingSylowSetup_sylow {M A : Subgroup G} (hM : IsCoatom M)
    [Group.IsSolvable ↥M] (hodd : Odd (Nat.card ↥M)) (hp : p.Prime)
    (hFbot : mixedFitting M ≠ ⊥) (hFp : IsPGroup p ↥(mixedFitting M)) (S : Sylow p ↥M)
    (hAS : A ≤ (S : Subgroup ↥M).map M.subtype)
    (hAnormal : (A.subgroupOf ((S : Subgroup ↥M).map M.subtype)).Normal)
    (hAcomm : IsMulCommutative ↥A)
    (hCP : (S : Subgroup ↥M).map M.subtype ⊓ centralizer (A : Set G) = A) :
    IsPrimeFittingSylowSetup p M ((S : Subgroup ↥M).map M.subtype) A := by
  have := Fact.mk hp
  have hcard : Nat.card ↥((S : Subgroup ↥M).map M.subtype)
      = p ^ (Nat.card ↥M).factorization p := by
    rw [Subgroup.card_map_of_injective M.subtype_injective]
    exact S.card_eq_multiplicity
  exact
    { isCoatom := hM, isSolvable := inferInstance, odd := hodd, prime := hp,
      mixedFitting_ne_bot := hFbot, isPGroup_mixedFitting := hFp,
      sylow_le := Subgroup.map_subtype_le _, card_sylow := hcard, le_sylow := hAS,
      normal := hAnormal, isMulCommutative := hAcomm, centralizer_inf_eq := hCP }

theorem le_mixedFitting_and_centralizer_le_and_pComplCore_eq_bot [IsSimpleGroup G]
    (hodd : Odd (Nat.card G)) (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    {M P A F : Subgroup G} (hM : IsCoatom M) (hp : p.Prime) (hF : F = mixedFitting M)
    (hFbot : F ≠ ⊥) (hFp : IsPGroup p ↥F) (hPM : P ≤ M)
    (hPcard : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p) (hAP : A ≤ P)
    (hAnormal : (A.subgroupOf P).Normal) (hAcomm : IsMulCommutative ↥A)
    (hCP : P ⊓ centralizer (A : Set G) = A) :
    A ≤ F ∧ centralizer (A : Set G) ≤ M ∧ pComplCore p ↥(centralizer (A : Set G)) = ⊥ := by
  subst hF
  have h : IsPrimeFittingSylowSetup p M P A :=
    { isCoatom := hM, isSolvable := hsolv M hM.1, odd := odd_natCard_subgroup hodd M,
      prime := hp, mixedFitting_ne_bot := hFbot, isPGroup_mixedFitting := hFp,
      sylow_le := hPM, card_sylow := hPcard, le_sylow := hAP, normal := hAnormal,
      isMulCommutative := hAcomm, centralizer_inf_eq := hCP }
  exact ⟨h.le_mixedFitting, h.centralizer_le, h.pComplCore_centralizer_eq_bot⟩

end

end CFSG.FeitThompson
