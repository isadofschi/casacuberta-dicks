/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Timmesfeld/Orders/ExceptionalTwistedOrder.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedCompatibleDiagonal
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedRootBruhat
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RelativeWeylTwist
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.Timmesfeld.Orders.ExceptionalTwistedBruhat
public import CFSG.Timmesfeld.Orders.ExceptionalTwistedTorus
public import CFSG.Timmesfeld.Orders.ExceptionalTwistedUnipotent
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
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
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.Timmesfeld.ExceptionalOrders

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley

variable {t : TwistTag} {K : Type} [Field K] [Finite K] {σ : K →+* K} {q : ℕ}

omit [Finite K] in
theorem card_graphFixedRootBorel (hσ : Function.Surjective σ) :
    Nat.card (graphFixedRootBorel t K σ) =
      Nat.card (graphFixedRootTorus t K σ) * Nat.card (graphFixedPosUnipotent t K σ) := by
  have hbij : Set.BijOn (fun p : ModGL t.tag K × ModGL t.tag K => p.1 * p.2)
      ((graphFixedRootTorus t K σ : Set (ModGL t.tag K)) ×ˢ
        (graphFixedPosUnipotent t K σ : Set (ModGL t.tag K)))
      (graphFixedRootBorel t K σ : Set (ModGL t.tag K)) := by
    refine ⟨fun p hp => ?_, fun p hp p' hp' h => ?_, fun x hx => ?_⟩
    · rw [graphFixedRootBorel_eq_mul hσ]
      exact ⟨p.1, hp.1, p.2, hp.2, rfl⟩
    · obtain ⟨h1, h2⟩ := graphFixedRoot_mul_unique hp.1 hp'.1 hp.2 hp'.2 h
      exact Prod.ext h1 h2
    · rw [graphFixedRootBorel_eq_mul hσ] at hx
      obtain ⟨h, hh, u, hu, rfl⟩ := hx
      exact ⟨(h, u), ⟨hh, hu⟩, rfl⟩
  calc Nat.card (graphFixedRootBorel t K σ) = Nat.card ((graphFixedRootTorus t K σ :
        Set (ModGL t.tag K)) ×ˢ (graphFixedPosUnipotent t K σ : Set (ModGL t.tag K))) :=
        Nat.card_congr hbij.equiv.symm
    _ = _ := by
      rw [Nat.card_congr (Equiv.Set.prod _ _), Nat.card_prod]
      rfl

theorem card_graphFixedRootGroup_eq (hσ : Function.Surjective σ) :
    Nat.card (graphFixedRootGroup t K σ) = Nat.card (graphFixedRootBorel t K σ) *
      ∑ᶠ w : relWeylTwist t, Nat.card (graphFixedInversionUnipotent t K σ w) := by
  classical
  have : Fintype (relWeylTwist t) := Fintype.ofFinite _
  have : Finite (Module.End K (RootModule t.tag K)) := Module.finite_of_finite K
  have e : (graphFixedRootGroup t K σ : Set (ModGL t.tag K)) ≃
      Σ w : relWeylTwist t, graphFixedRootBruhatCell t K σ w := by
    rw [graphFixedRootGroup_eq_iUnion hσ]
    exact Set.unionEqSigmaOfDisjoint fun w w' h =>
      disjoint_graphFixedRootBruhatCell fun h' => h (Subtype.ext h')
  have hcell : ∀ w : relWeylTwist t, Nat.card (graphFixedRootBruhatCell t K σ w) =
      Nat.card (graphFixedRootBorel t K σ) * Nat.card (graphFixedInversionUnipotent t K σ w) := by
    intro w
    rw [← Nat.card_congr (bijOn_graphFixedRootBruhatCell hσ w.2).equiv,
      Nat.card_congr (Equiv.Set.prod _ _), Nat.card_prod]
    rfl
  calc Nat.card (graphFixedRootGroup t K σ) =
        Nat.card (Σ w : relWeylTwist t, graphFixedRootBruhatCell t K σ w) := Nat.card_congr e
    _ = ∑ w : relWeylTwist t, Nat.card (graphFixedRootBruhatCell t K σ w) := Nat.card_sigma
    _ = _ := by
      rw [finsum_eq_sum_of_fintype, Finset.mul_sum]
      exact Finset.sum_congr rfl fun w _ => hcell w

open Classical in
theorem card_graphFixedRootGroup [Fintype (WeylGroup t.tag)] (hσ : Function.Surjective σ)
    (hq : ∀ a, Nat.card (orbitField t K σ a) = q ^ (t.orbit a).card) :
    Nat.card (graphFixedRootGroup t K σ) = Nat.card (compatTorus (t := t) σ) *
      q ^ {α : Fin t.tag.rank → ℤ | IsRoot t.tag α ∧ 0 < height α}.ncard *
        ∑ w ∈ Finset.univ.filter (· ∈ relWeylTwist t), q ^ (coxeterSystem t.tag).length w := by
  rw [card_graphFixedRootGroup_eq hσ, card_graphFixedRootBorel hσ,
    graphFixedRootTorus_eq_compatTorus hσ, card_graphFixedPosUnipotent hσ hq,
    finsum_eq_sum_of_fintype]
  congr 1
  rw [← Finset.sum_subtype (Finset.univ.filter (· ∈ relWeylTwist t)) (fun w => by simp)
    (fun w => Nat.card (graphFixedInversionUnipotent t K σ w))]
  refine Finset.sum_congr rfl fun w hw => ?_
  exact card_graphFixedInversionUnipotent hσ hq (Finset.mem_filter.1 hw).2

omit [Finite K] in
theorem compatDiag_injective :
    Function.Injective (compatDiag t σ) := by
  intro u v h
  funext a
  have h1 := congrFun h (t.orbitMin a)
  rw [compatDiag_orbitMin, compatDiag_orbitMin] at h1
  exact Units.ext (Subtype.ext (congrArg Units.val h1))

omit [Finite K] in
theorem card_compatSubgroup :
    Nat.card (compatSubgroup (t := t) σ) = ∏ a, (Nat.card (orbitField t K σ a) - 1) := by
  classical
  have hrange : Set.range (compatDiag t σ) = (compatSubgroup (t := t) σ : Set _) := by
    ext c
    refine ⟨?_, fun hc => exists_compatDiag_eq (σ := σ) hc⟩
    rintro ⟨u, rfl⟩
    exact fun i => compatDiag_perm u i
  rw [← SetLike.coe_sort_coe, ← hrange, Nat.card_range_of_injective compatDiag_injective,
    Nat.card_pi]
  exact Finset.prod_congr rfl fun a _ => Nat.card_units _

end CFSG.Timmesfeld.ExceptionalOrders
