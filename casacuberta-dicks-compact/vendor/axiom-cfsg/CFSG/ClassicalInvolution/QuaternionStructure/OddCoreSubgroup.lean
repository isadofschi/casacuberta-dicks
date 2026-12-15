/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ClassicalInvolution/QuaternionStructure/OddCoreSubgroup.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ClassicalInvolution.QuaternionStructure.OddCoreQuotient
public import CFSG.GroupTheory.PCore.Defs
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
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init

public section

namespace CFSG.ClassicalInvolution.QuaternionStructure

open CFSG

theorem map_oddCore_le_oddCore {A B : Type*} [Group A] [Group B] [Finite A] (e : A ≃* B) :
    (oddCore A).map e.toMonoidHom ≤ oddCore B := by
  have hn : ((oddCore A).map e.toMonoidHom).Normal :=
    (inferInstance : (oddCore A).Normal).map _ e.surjective
  have hodd : Odd (Nat.card ((oddCore A).map e.toMonoidHom)) := by
    rw [Subgroup.card_map_of_injective e.injective]
    exact odd_natCard_oddCore A
  exact le_sSup ⟨hn, hodd⟩

theorem oddCore_map_mulEquiv {A B : Type*} [Group A] [Group B] [Finite A] [Finite B]
    (e : A ≃* B) : (oddCore A).map e.toMonoidHom = oddCore B := by
  apply le_antisymm (map_oddCore_le_oddCore e)
  intro y hy
  have hx : e.symm y ∈ oddCore A := map_oddCore_le_oddCore e.symm ⟨y, hy, rfl⟩
  exact ⟨e.symm y, hx, by simp⟩

theorem oddCore_eq_subgroupOf {X : Type*} [Group X] [Finite X] (K : Subgroup X) [K.Normal]
    (hK : oddCore X ≤ K) : oddCore K = (oddCore X).subgroupOf K := by
  apply le_antisymm
  · have hchar : (oddCore K).Characteristic := by
      rw [oddCore_eq_pPrimeCore_two]
      infer_instance
    have hW : ((oddCore K).map K.subtype).Normal := ConjAct.normal_of_characteristic_of_normal
    have hodd : Odd (Nat.card ((oddCore K).map K.subtype)) := by
      rw [Subgroup.card_map_of_injective K.subtype_injective]
      exact odd_natCard_oddCore K
    have hle : (oddCore K).map K.subtype ≤ oddCore X := le_sSup ⟨hW, hodd⟩
    intro x hx
    exact hle ⟨x, hx, rfl⟩
  · have hn : ((oddCore X).subgroupOf K).Normal := Subgroup.normal_subgroupOf
    have hodd : Odd (Nat.card ((oddCore X).subgroupOf K)) := by
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hK).toEquiv]
      exact odd_natCard_oddCore X
    exact le_sSup ⟨hn, hodd⟩

theorem injective_domRestrict_of_odd_ker {A B : Type*} [Group A] [Group B] [Finite A]
    (f : A →* B) (hker : Odd (Nat.card f.ker)) (P : Subgroup A) (hP : IsPGroup 2 P) :
    Function.Injective (f.domRestrict P) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
  intro x hx
  obtain ⟨m, hm⟩ := hP.exists_card_eq
  have hcop : (Nat.card P).Coprime (Nat.card f.ker) := by
    rw [hm]
    exact (Nat.coprime_two_left.mpr hker).pow_left m
  have hdisj : Disjoint P f.ker := Subgroup.disjoint_of_coprime_natCard hcop
  have hxP : (x : A) ∈ P := x.2
  have hxN : (x : A) ∈ f.ker := hx
  have : (x : A) ∈ P ⊓ f.ker := ⟨hxP, hxN⟩
  rw [(disjoint_iff.mp hdisj)] at this
  exact Subtype.ext this

theorem nonempty_sylow_equiv_of_surjective {A B : Type*} [Group A] [Group B] [Finite A] [Finite B]
    (f : A →* B) (hf : Function.Surjective f) (hker : Odd (Nat.card f.ker)) (T : Sylow 2 A)
    (U : Sylow 2 B) : Nonempty ((T : Subgroup A) ≃* (U : Subgroup B)) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  exact ⟨(mulEquivMapOfInjective f T (injective_domRestrict_of_odd_ker f hker T T.isPGroup)).trans
    (Sylow.equiv (T.mapSurjective hf) U)⟩

theorem nonempty_mulEquiv_sylow_of_isPGroup_oddCore_quotient {X : Type*} [Group X] [Finite X]
    (h : IsPGroup 2 (X ⧸ oddCore X)) (S : Sylow 2 X) :
    Nonempty ((X ⧸ oddCore X) ≃* (S : Subgroup X)) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨P⟩ : Nonempty (Sylow 2 (X ⧸ oddCore X)) := inferInstance
  have hTop : IsPGroup 2 (⊤ : Subgroup (X ⧸ oddCore X)) := h.of_equiv Subgroup.topEquiv.symm
  have hP : (⊤ : Subgroup (X ⧸ oddCore X)) = (P : Subgroup (X ⧸ oddCore X)) :=
    (P.maximal_isPGroup.eq_of_le hTop le_top).symm
  obtain ⟨f⟩ := sylow_oddCore_quotient_equiv S P
  exact ⟨((Subgroup.topEquiv.symm.trans (MulEquiv.subgroupCongr hP)).trans f)⟩

end CFSG.ClassicalInvolution.QuaternionStructure
