/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Transitivity.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Nat.strong_induction_on` case `h` → `ind`.

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SectionRank.PRank
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.Bender1970.S1.Rank
import CFSG.Walter.Transitivity.Step
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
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
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.Walter

open CFSG CFSG.Walter.Transitivity

private theorem transitivity_of_card_eq {G : Type*} [Group G] [Finite G] (T : Sylow 2 G)
    (hT : IsMulCommutative (T : Subgroup G)) {V : Subgroup G} (hVT : V ≤ T)
    (hVcomm : IsMulCommutative V) (hVexp : ∀ x ∈ V, x ^ 2 = 1) (hVcard : 8 ≤ Nat.card V)
    (hsolv : ∀ t : G, orderOf t = 2 →
      Group.IsSolvable (Subgroup.centralizer ({t} : Set G)))
    {q : Nat.Primes} (hq : q.val ≠ 2) (n : ℕ) :
    ∀ X : Subgroup G, Nat.card X = n → (T : Subgroup G) ≤ X →
      ConjugationActionTransitiveOn (X ⊓ Subgroup.centralizer ((T : Subgroup G) : Set G))
        (section7HStarFamily X (T : Subgroup G) ({q} : Set Nat.Primes)) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro X hXn hTX
  have houter : ∀ Y : Subgroup G, (T : Subgroup G) ≤ Y → Nat.card Y < Nat.card X →
      ConjugationActionTransitiveOn (Y ⊓ Subgroup.centralizer ((T : Subgroup G) : Set G))
        (section7HStarFamily Y (T : Subgroup G) ({q} : Set Nat.Primes)) :=
    fun Y hTY hY => ih _ (hXn ▸ hY) Y rfl hTY
  have key : ∀ m : ℕ,
      ∀ Q₁ ∈ section7HStarFamily X (T : Subgroup G) ({q} : Set Nat.Primes),
      ∀ Q₂ ∈ section7HStarFamily X (T : Subgroup G) ({q} : Set Nat.Primes),
      Nat.card G - Nat.card (Q₁ ⊓ Q₂ : Subgroup G) = m →
        ∃ k : (X ⊓ Subgroup.centralizer ((T : Subgroup G) : Set G) : Subgroup G),
          Q₂ = Q₁.conjBy (k : G) := by
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ihm =>
    intro Q₁ hQ₁ Q₂ hQ₂ hm
    refine exists_conjBy_step T hT hTX hVT hVcomm hVexp hVcard hsolv hq houter
      (fun R₁ hR₁ R₂ hR₂ hlt => ihm _ ?_ R₁ hR₁ R₂ hR₂ rfl) hQ₁ hQ₂
    have := Subgroup.card_le_card_group (R₁ ⊓ R₂)
    omega
  exact fun Q₁ hQ₁ Q₂ hQ₂ => key _ Q₁ hQ₁ Q₂ hQ₂ rfl

theorem thompson_transitivity_of_le
    {G : Type*} [Group G] [Finite G] (T : Sylow 2 G)
    (hT : IsMulCommutative (T : Subgroup G)) (hrank : 3 ≤ rank (T : Subgroup G))
    (hsolv : ∀ t : G, orderOf t = 2 →
      Group.IsSolvable (Subgroup.centralizer ({t} : Set G)))
    {q : Nat.Primes} (hq : q.val ≠ 2) {X : Subgroup G} (hTX : (T : Subgroup G) ≤ X) :
    ConjugationActionTransitiveOn (X ⊓ Subgroup.centralizer ((T : Subgroup G) : Set G))
      (section7HStarFamily X (T : Subgroup G) ({q} : Set Nat.Primes)) := by
  obtain ⟨V, hVT, hV, hVcard⟩ := CFSG.SectionRank.exists_pRank one_lt_two (T : Subgroup G)
  rw [← rank_eq_pRank_of_isPGroup Nat.prime_two T.isPGroup] at hVcard
  have hV8 : 8 ≤ Nat.card V :=
    hVcard ▸ (Nat.pow_le_pow_right two_pos hrank : 2 ^ 3 ≤ 2 ^ rank (T : Subgroup G))
  exact transitivity_of_card_eq T hT hVT hV.1 hV.2 hV8 hsolv hq _ X rfl hTX

theorem thompson_transitivity
    {G : Type*} [Group G] [Finite G] (T : Sylow 2 G)
    (hT : IsMulCommutative (T : Subgroup G)) (hrank : 3 ≤ rank (T : Subgroup G))
    (hsolv : ∀ t : G, orderOf t = 2 →
      Group.IsSolvable (Subgroup.centralizer ({t} : Set G)))
    {q : Nat.Primes} (hq : q.val ≠ 2) :
    ConjugationActionTransitiveOn (Subgroup.centralizer ((T : Subgroup G) : Set G))
      (section7HStarFamily (⊤ : Subgroup G) (T : Subgroup G) ({q} : Set Nat.Primes)) := by
  intro Q₁ hQ₁ Q₂ hQ₂
  obtain ⟨k, hk⟩ := thompson_transitivity_of_le T hT hrank hsolv hq le_top Q₁ hQ₁ Q₂ hQ₂
  exact ⟨⟨k, k.2.2⟩, hk⟩

end CFSG.Walter
