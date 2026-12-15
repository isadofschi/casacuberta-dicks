/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/PFchapter3section3/Basic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section3.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter3section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms.Finite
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
public import Mathlib.Tactic.TypeStar
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.LinearAlgebra.Dimension.Finite

namespace CFSG
end CFSG
open CFSG

namespace CFSG.BenderSuzuki
namespace PFchapter3section3

open PFchapter1section1 PFAppendixIII
open PFchapter1section3
open PFchapter3section1

/-!
# Basic interfaces for Peterfalvi, Part II, Chapter III, Section 3
-/


/-- The coherent coordinate and action model asserted by the Chapter III,
Section 3 proposition.  Chapter IV consumes this already-proved model as its
input; it contains no Chapter IV canonical maps or unitary conclusion. -/
@[expose] public def TypeBChapter3Data
    (G : Type*) [Group G] (K Q0 S W : Subgroup G) (s : G) : Prop :=
  ∃ (E : Type) (_ : Field E) (_ : Finite E) (_ : CharP E 2)
      (F : Subfield E)
      (theta : F ≃+* F) (sigma : E ≃+* E)
      (phi : E → E → E)
      (K1 W1 : Subgroup Eˣ)
      (S1 : Type) (_ : Group S1)
      (coord : S1 ≃
        {p : E × E //
          (theta = 1 ∧ p.2 + sigma p.2 = p.1 * sigma p.1) ∨
            (theta ≠ 1 ∧ p.2 ∈ F)})
      (rho : (K ⊔ W : Subgroup G) →* MulAut S)
      (rho1 : (K1 ⊔ W1 : Subgroup Eˣ) →* MulAut S1)
      (sIso : S ≃* S1)
      (kwIso : (K ⊔ W : Subgroup G) ≃* (K1 ⊔ W1 : Subgroup Eˣ))
      (modelIso :
        SemidirectProduct S (K ⊔ W : Subgroup G) rho ≃*
          SemidirectProduct S1 (K1 ⊔ W1 : Subgroup Eˣ) rho1),
    Module.finrank F E = 2 ∧
      Nat.card F = Nat.card Q0 ∧
      Odd (orderOf theta) ∧
      (∀ a : F, sigma (a : E) = (theta a : F)) ∧
      (theta = 1 → ∀ x : E, sigma x = x ^ Nat.card F) ∧
      (∀ a : Eˣ, a ∈ K1 ↔
        ∃ b : Fˣ, (a : E) = ((b : F) : E)) ∧
      W1 ≠ ⊥ ∧
      (∀ a : Eˣ, a ∈ W1 → (a : E) ^ (Nat.card F + 1) = 1) ∧
      (∀ a : Eˣ, a ∈ W1 → sigma (a : E) = (a : E)⁻¹) ∧
      (theta = 1 → ∀ x y : E, phi x y = x * sigma y) ∧
      (theta ≠ 1 →
        (∀ x y : E, phi x y ∈ F) ∧
        (∀ x y z : E, phi (x + y) z = phi x z + phi y z) ∧
        (∀ x y z : E, phi x (y + z) = phi x y + phi x z) ∧
        (∀ a b : F, ∀ x y : E,
          phi ((a : E) * x) ((b : E) * y) =
            (a : E) * (theta b : F) * phi x y) ∧
        (∀ x : E, x ≠ 0 → phi x x ≠ 0)) ∧
      (∀ x y : S1,
        ((coord (x * y) :
            {p : E × E //
              (theta = 1 ∧ p.2 + sigma p.2 = p.1 * sigma p.1) ∨
                (theta ≠ 1 ∧ p.2 ∈ F)}) : E × E) =
          ((coord x).1.1 + (coord y).1.1,
            (coord x).1.2 + (coord y).1.2 +
              phi (coord x).1.1 (coord y).1.1)) ∧
      (∀ a : (K ⊔ W : Subgroup G), ∀ x : S,
        ((rho a x : S) : G) =
          (a : G) * (x : G) * (a : G)⁻¹) ∧
      (∀ a : (K1 ⊔ W1 : Subgroup Eˣ), ∀ x : S1,
        ((coord (rho1 a⁻¹ x) :
            {p : E × E //
              (theta = 1 ∧ p.2 + sigma p.2 = p.1 * sigma p.1) ∨
                (theta ≠ 1 ∧ p.2 ∈ F)}) : E × E) =
          (((a : Eˣ) : E) * (coord x).1.1,
            ((a : Eˣ) : E) * sigma ((a : Eˣ) : E) *
              (coord x).1.2)) ∧
      (∀ x : S,
        modelIso (SemidirectProduct.inl x) =
          SemidirectProduct.inl (sIso x)) ∧
      (∀ a : (K ⊔ W : Subgroup G),
        modelIso (SemidirectProduct.inr a) =
          SemidirectProduct.inr (kwIso a)) ∧
      Subgroup.map kwIso.toMonoidHom (K.subgroupOf (K ⊔ W)) =
        K1.subgroupOf (K1 ⊔ W1) ∧
      Subgroup.map kwIso.toMonoidHom (W.subgroupOf (K ⊔ W)) =
        W1.subgroupOf (K1 ⊔ W1) ∧
      ∃ hs : s ∈ S,
        ((coord (sIso ⟨s, hs⟩) :
            {p : E × E //
              (theta = 1 ∧ p.2 + sigma p.2 = p.1 * sigma p.1) ∨
                (theta ≠ 1 ∧ p.2 ∈ F)}) : E × E) = (0, 1)

/-- Hypothesis (C2). -/
public structure HypothesisC2
    (G : Type*) [Group G] (S W : Subgroup G) (t s : G) : Prop where
  S_type_B : IsSuzukiTwoTypeB S
  st_order_three : orderOf (s * t) = 3
  W_ne_bot : W ≠ ⊥

end PFchapter3section3
end CFSG.BenderSuzuki
