/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/FrattiniRank.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.CharacteristicAction
public import CFSG.LocalAnalysis.LargeEvenClassification.ElementaryLinear
public import CFSG.LocalAnalysis.LargeEvenClassification.Entry
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniElementary
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.LocalCore
public import CFSG.LocalAnalysis.LargeEvenClassification.LocalRank
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.LargeEvenClassification.SemisimpleRank
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Monotonicity.Lemmas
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
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open CFSG.Open
open CFSG.Open

namespace CFSG.LargeEvenClassification.Helpers

universe groupUniverse

theorem charTwo_local_elementary_frattini_rank {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] {prime rank : ℕ} (hprime : prime.Prime) (hodd : prime ≠ 2)
    (hchar : IsCharTwoType Ambient) (Local Elementary : Subgroup Ambient)
    (hlocal : IsTwoLocal Local) (hle : Elementary ≤ Local)
    (helementary : IsElemAbelian prime Elementary) (hcard : Nat.card Elementary = prime ^ rank) :
    let _ : CommGroup ((pCore 2 Local) ⧸ frattini (pCore 2 Local)) :=
      pGroupFrattiniCommGroup Nat.prime_two (pCore_isPGroup Local 2)
    ∃ module : Module (ZMod 2) (Additive ((pCore 2 Local) ⧸ frattini (pCore 2 Local))),
      let _ := module
      2 * rank ≤ Module.finrank (ZMod 2) (Additive ((pCore 2 Local) ⧸ frattini (pCore 2 Local))) := by
  dsimp only
  let : CommGroup ((pCore 2 Local) ⧸ frattini (pCore 2 Local)) :=
    pGroupFrattiniCommGroup Nat.prime_two (pCore_isPGroup Local 2)
  let module : Module (ZMod 2) (Additive ((pCore 2 Local) ⧸ frattini (pCore 2 Local))) :=
    elementaryZModModule (pGroup_frattini_quotient_exponent Nat.prime_two (pCore_isPGroup Local 2))
  refine ⟨module, ?_⟩
  let : CommGroup Elementary :=
    { (inferInstance : Group Elementary) with mul_comm := @mul_comm' Elementary _ helementary.1 }
  let : (pCore 2 Local).Normal := pCore_normal Local 2
  have hcoreKernel := charTwo_local_coreFrattiniAction_ker hchar Local hlocal
  have helementaryCore : Disjoint Elementary (pCoreOf 2 Local) :=
    charTwo_odd_subgroup_disjoint_core hprime hodd Elementary Local (IsPGroup.of_card hcard)
  let groupAction := (coreFrattiniAction Local 2).comp (Subgroup.inclusion hle)
  have hgroupInjective : Function.Injective groupAction := by
    apply (MonoidHom.ker_eq_bot_iff groupAction).mp
    apply le_antisymm _ bot_le
    intro element helement
    apply Subgroup.mem_bot.mpr
    apply Subtype.ext
    change (element : Ambient) = 1
    apply Subgroup.disjoint_def.mp helementaryCore element.property
    have hlocalCore : Subgroup.inclusion hle element ∈ pCore 2 Local :=
      hcoreKernel ▸ helement
    exact ⟨Subgroup.inclusion hle element, hlocalCore, rfl⟩
  let linearAction := (elementaryAutLinear 2).comp groupAction
  have hexponent : ∀ element : Elementary, element ^ prime = 1 := by
    intro element
    apply Subtype.ext
    exact helementary.2 element element.property
  exact faithful_elementary_binary_dimension hprime hodd hexponent hcard linearAction
    ((elementaryAutLinear_injective 2).comp hgroupInjective)

theorem large_even_local_frattini_rank (Ambient : Type groupUniverse) [Group Ambient]
    [Finite Ambient] [IsSimpleGroup Ambient]
    (hnonab : ∃ first second : Ambient, first * second ≠ second * first)
    (hK : IsKProperByOrder Ambient) (hchar : IsCharTwoType Ambient)
    (hrank : 4 ≤ evenRank Ambient) :
    ∃ (prime : ℕ) (Local Elementary : Subgroup Ambient),
      prime ∈ oddLocalPrimes 4 Ambient ∧ IsTwoLocal Local ∧ Local ≠ ⊤ ∧
        IsKProperByOrder Local ∧ Elementary ≤ Local ∧ IsElemAbelian prime Elementary ∧
        Nat.card Elementary = prime ^ evenRank Ambient ∧ pCoreOf 2 Local ≠ ⊥ ∧
        let _ : CommGroup ((pCore 2 Local) ⧸ frattini (pCore 2 Local)) :=
          pGroupFrattiniCommGroup Nat.prime_two (pCore_isPGroup Local 2)
        ∃ module : Module (ZMod 2) (Additive ((pCore 2 Local) ⧸ frattini (pCore 2 Local))),
          let _ := module
          2 * evenRank Ambient ≤
            Module.finrank (ZMod 2) (Additive ((pCore 2 Local) ⧸ frattini (pCore 2 Local))) := by
  obtain ⟨prime, Local, Elementary, hprime, hlocal, hproper, hlocalK, hle,
    helementary, hcard, hcoreNontrivial, _, _⟩ :=
    large_even_entry_with_K Ambient hnonab hK hchar hrank
  exact ⟨prime, Local, Elementary, hprime, hlocal, hproper, hlocalK, hle, helementary,
    hcard, hcoreNontrivial, charTwo_local_elementary_frattini_rank hprime.1 hprime.2.1
      hchar Local Elementary hlocal hle helementary hcard⟩

end CFSG.LargeEvenClassification.Helpers
