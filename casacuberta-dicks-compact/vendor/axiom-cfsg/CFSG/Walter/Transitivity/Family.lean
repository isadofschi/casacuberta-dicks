/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Transitivity/Family.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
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
public import Mathlib.Tactic.TypeStar

public section

namespace CFSG.Walter.Transitivity

open CFSG

variable {G : Type*} [Group G]

theorem le_normalizer_inf {A H K : Subgroup G} (hH : A ≤ Subgroup.normalizer (H : Set G))
    (hK : A ≤ Subgroup.normalizer (K : Set G)) :
    A ≤ Subgroup.normalizer ((H ⊓ K : Subgroup G) : Set G) :=
  (le_inf hH hK).trans Subgroup.inf_normalizer_le_normalizer_inf

theorem le_normalizer_sup {A H K : Subgroup G} (hH : A ≤ Subgroup.normalizer (H : Set G))
    (hK : A ≤ Subgroup.normalizer (K : Set G)) :
    A ≤ Subgroup.normalizer ((H ⊔ K : Subgroup G) : Set G) :=
  (le_inf hH hK).trans (Subgroup.inf_normalizer_le_normalizer_sup H K)

theorem section7HFamily_mono {X Y A Q : Subgroup G} {π : Set Nat.Primes} (hXY : X ≤ Y)
    (hQ : Q ∈ section7HFamily X A π) : Q ∈ section7HFamily Y A π :=
  ⟨hQ.1.trans hXY, hQ.2.1, hQ.2.2⟩

theorem conjBy_mono {Q R : Subgroup G} (c : G) (h : Q ≤ R) : Q.conjBy c ≤ R.conjBy c :=
  Subgroup.map_mono h

theorem conjBy_le {Q X : Subgroup G} {c : G} (hQX : Q ≤ X) (hcX : c ∈ X) : Q.conjBy c ≤ X := by
  rintro _ ⟨y, hy, rfl⟩
  exact X.mul_mem (X.mul_mem hcX (hQX hy)) (X.inv_mem hcX)

theorem le_normalizer_conjBy {A Q : Subgroup G} {c : G}
    (hc : c ∈ Subgroup.centralizer (A : Set G)) (hAQ : A ≤ Subgroup.normalizer (Q : Set G)) :
    A ≤ Subgroup.normalizer ((Q.conjBy c : Subgroup G) : Set G) := by
  refine subgroup_le_normalizer_of_conj_mem (Q.conjBy c) A ?_
  rintro a _ ⟨y, hy, rfl⟩
  have hy' : (a : G) * y * (a : G)⁻¹ ∈ Q :=
    (Subgroup.mem_normalizer_iff.mp (hAQ a.property) y).1 hy
  have hcomm : (a : G) * c = c * (a : G) := Subgroup.mem_centralizer_iff.mp hc _ a.property
  refine ⟨(a : G) * y * (a : G)⁻¹, hy', ?_⟩
  change c * ((a : G) * y * (a : G)⁻¹) * c⁻¹ = (a : G) * (c * y * c⁻¹) * (a : G)⁻¹
  have hcomm' : c⁻¹ * (a : G)⁻¹ = (a : G)⁻¹ * c⁻¹ := by
    rw [← mul_inv_rev, ← mul_inv_rev, hcomm]
  calc c * ((a : G) * y * (a : G)⁻¹) * c⁻¹
      = (c * (a : G)) * y * ((a : G)⁻¹ * c⁻¹) := by group
    _ = ((a : G) * c) * y * (c⁻¹ * (a : G)⁻¹) := by rw [hcomm, hcomm']
    _ = (a : G) * (c * y * c⁻¹) * (a : G)⁻¹ := by group

theorem conjBy_mem_section7HFamily {X A Q : Subgroup G} {π : Set Nat.Primes} {c : G}
    (hcX : c ∈ X) (hcA : c ∈ Subgroup.centralizer (A : Set G))
    (hQ : Q ∈ section7HFamily X A π) : Q.conjBy c ∈ section7HFamily X A π :=
  ⟨conjBy_le hQ.1 hcX, hQ.2.1.map (MulAut.conj c).toMonoidHom, le_normalizer_conjBy hcA hQ.2.2⟩

theorem conjBy_mem_section7HStarFamily {X A Q : Subgroup G} {π : Set Nat.Primes} {c : G}
    (hcX : c ∈ X) (hcA : c ∈ Subgroup.centralizer (A : Set G))
    (hQ : Q ∈ section7HStarFamily X A π) : Q.conjBy c ∈ section7HStarFamily X A π := by
  refine ⟨conjBy_mem_section7HFamily hcX hcA hQ.1, fun R hQR hR => ?_⟩
  have hR' : R.conjBy c⁻¹ ∈ section7HFamily X A π :=
    conjBy_mem_section7HFamily (X.inv_mem hcX) ((Subgroup.centralizer _).inv_mem hcA) hR
  have hle : Q ≤ R.conjBy c⁻¹ :=
    (Subgroup.conjBy_inv Q c).symm.le.trans (conjBy_mono c⁻¹ hQR)
  calc R = (R.conjBy c⁻¹).conjBy c := (Subgroup.conjBy_inv' R c).symm
    _ = Q.conjBy c := by rw [hQ.2 _ hle hR']

theorem exists_conjBy_trans {K Q₁ Q₂ Q₃ : Subgroup G}
    (h₁ : ∃ k : K, Q₂ = Q₁.conjBy (k : G)) (h₂ : ∃ k : K, Q₃ = Q₂.conjBy (k : G)) :
    ∃ k : K, Q₃ = Q₁.conjBy (k : G) := by
  obtain ⟨a, rfl⟩ := h₁
  obtain ⟨b, rfl⟩ := h₂
  exact ⟨b * a, by rw [Subgroup.conjBy_conjBy]; rfl⟩

end CFSG.Walter.Transitivity
