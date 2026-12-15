/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Section10Proposition102Algebra.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `map_derivedSeries_*` → `Subgroup.map_derivedSeries_*` (ambiguous with the deprecated root aliases).

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.II1Section4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma106Final
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.Core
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Period
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.Fin
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.TypeStar
import Mathlib.GroupTheory.IsPerfect

namespace CFSG
end CFSG
open CFSG

/-!
# Section 10, Proposition 10.2: commutator algebra

This module proves the generic solvable-group calculation used to identify
the derived subgroup in Proposition 10.2(a).
-/

noncomputable section

set_option maxHeartbeats 800000

namespace CFSG.BenderSuzuki

open scoped Pointwise IsMulCommutative commutatorElement

universe u

/-- If a finite solvable group is generated by its derived subgroup and a
commutative subgroup `P`, then its derived subgroup is generated by its
commutators with `P`. -/
public theorem derived_eq_commutator_of_solvable_sup
    {G : Type u} [Group G] [Finite G] [Group.IsSolvable G]
    {P : Subgroup G} (hPcomm : IsMulCommutative P)
    (hGP : derivedSubgroup G ⊔ P = ⊤) :
    derivedSubgroup G = ⁅derivedSubgroup G, P⁆ := by
  let H : Subgroup G := derivedSubgroup G
  let C : Subgroup G := ⁅H, P⁆
  let HH : Subgroup G := ⁅H, H⁆
  let K : Subgroup G := HH ⊔ C
  have hHnormal : H.Normal := by
    dsimp [H]
    infer_instance
  have hC_le_H : C ≤ H := by
    dsimp [C]
    exact Subgroup.commutator_le_left (H₁ := H) (H₂ := P)
  have hHH_le_H : HH ≤ H := by
    dsimp [HH]
    exact Subgroup.commutator_le_left (H₁ := H) (H₂ := H)
  have hCnormal : C.Normal := by
    apply Subgroup.normalizer_eq_top_iff.mp
    apply top_unique
    rw [← hGP]
    exact (Subgroup.normal_subgroupOf_iff_le_normalizer
      (commutator_le_sup H P)).mp (commutator_normal_in_sup H P)
  have hHHnormal : HH.Normal := by
    dsimp [HH]
    infer_instance
  have hKnormal : K.Normal := by
    dsimp [K]
    infer_instance
  have hHHmem : ∀ {a b : G}, a ∈ H → b ∈ H → ⁅a, b⁆ ∈ K := by
    intro a b ha hb
    apply Subgroup.mem_sup_left
    exact Subgroup.commutator_mem_commutator ha hb
  have hCmem : ∀ {a : G} {b : G}, a ∈ H → b ∈ P → ⁅a, b⁆ ∈ K := by
    intro a b ha hb
    apply Subgroup.mem_sup_right
    exact Subgroup.commutator_mem_commutator ha hb
  have hPHmem : ∀ {a : G} {b : G}, a ∈ P → b ∈ H → ⁅a, b⁆ ∈ K := by
    intro a b ha hb
    have hc : ⁅a, b⁆ ∈ C := by
      simpa [C, Subgroup.commutator_comm] using
        Subgroup.commutator_mem_commutator ha hb
    exact Subgroup.mem_sup_right hc
  have hquot_comm : Std.Commutative (· * · : (G ⧸ K) → _ → _) := by
    apply Std.Commutative.mk
    intro x y
    obtain ⟨gx, rfl⟩ := QuotientGroup.mk'_surjective K x
    obtain ⟨gy, rfl⟩ := QuotientGroup.mk'_surjective K y
    have hHP : H ⊔ P = ⊤ := by simpa [H] using hGP
    have hgx : gx ∈ (H ⊔ P : Subgroup G) := by rw [hHP]; trivial
    have hgy : gy ∈ (H ⊔ P : Subgroup G) := by rw [hHP]; trivial
    rcases (Subgroup.mem_sup_of_normal_left (s := H) (t := P) (x := gx)).1
      hgx with ⟨hx, hxH, px, pxP, hxp⟩
    rcases (Subgroup.mem_sup_of_normal_left (s := H) (t := P) (x := gy)).1
      hgy with ⟨hy, hyH, py, pyP, hyp⟩
    let q : G →* G ⧸ K := QuotientGroup.mk' K
    have hxx : Commute (q hx) (q hy) := by
      apply commutatorElement_eq_one_iff_commute.mp
      rw [← map_commutatorElement q]
      exact (QuotientGroup.eq_one_iff (N := K) (x := ⁅hx, hy⁆)).2
        (hHHmem hxH hyH)
    have hxpyp : Commute (q hx) (q py) := by
      apply commutatorElement_eq_one_iff_commute.mp
      rw [← map_commutatorElement q]
      exact (QuotientGroup.eq_one_iff (N := K) (x := ⁅hx, py⁆)).2
        (hCmem hxH pyP)
    have hpxy : Commute (q px) (q hy) := by
      apply commutatorElement_eq_one_iff_commute.mp
      rw [← map_commutatorElement q]
      exact (QuotientGroup.eq_one_iff (N := K) (x := ⁅px, hy⁆)).2
        (hPHmem pxP hyH)
    have hpxpy : Commute (q px) (q py) := by
      have hxy : px * py = py * px := by
        exact congrArg Subtype.val
          ((@IsMulCommutative.is_comm P _ hPcomm).comm
            (⟨px, pxP⟩ : P) (⟨py, pyP⟩ : P))
      rw [commute_iff_eq]
      simpa [map_mul] using congrArg q hxy
    have hprod : Commute (q hx * q px) (q hy * q py) := by
      exact (hxx.mul_right hxpyp).mul_left (hpxy.mul_right hpxpy)
    change q gx * q gy = q gy * q gx
    rw [← hxp, ← hyp, map_mul, map_mul]
    exact hprod.eq
  have hH_le_K : H ≤ K := by
    change commutator G ≤ K
    exact Subgroup.Normal.quotient_commutative_iff_commutator_le.mp
      (⟨hquot_comm⟩ : IsMulCommutative (G ⧸ K))
  have hH_eq_K : H = K := by
    apply le_antisymm hH_le_K
    exact sup_le hHH_le_H hC_le_H
  have hH_eq : H = HH ⊔ C := hH_eq_K
  have hCsub_normal : (C.subgroupOf H).Normal := hCnormal.subgroupOf H
  let qH : H →* (H ⧸ C.subgroupOf H) := QuotientGroup.mk' (C.subgroupOf H)
  have hsurj : Function.Surjective
      (qH.comp (derivedSubgroup H).subtype) := by
    intro z
    obtain ⟨h, rfl⟩ := QuotientGroup.mk'_surjective (C.subgroupOf H) z
    have hC_norm_HH : C ≤ Subgroup.normalizer (HH : Set G) :=
      Subgroup.le_normalizer_of_normal
    have hprod : (h : G) ∈ (HH : Set G) * (C : Set G) := by
      rw [← Subgroup.coe_mul_of_right_le_normalizer_left HH C hC_norm_HH]
      have : h ∈ ((HH ⊔ C).subgroupOf H : Subgroup H) := by
        rw [← hH_eq]
        exact h.property
      change (h : G) ∈ HH ⊔ C at this
      exact this
    rcases Set.mem_mul.mp hprod with ⟨hh, hhh, c, hc, hmul⟩
    have hmapHH : (derivedSubgroup H).map H.subtype = HH := by
      simpa [derivedSubgroup, HH] using Subgroup.map_subtype_commutator H
    have hhh' : hh ∈ (derivedSubgroup H).map H.subtype := by
      rw [hmapHH]
      exact hhh
    rcases Subgroup.mem_map.mp hhh' with ⟨dh, hdh, hdhval⟩
    refine ⟨(⟨dh, hdh⟩ : derivedSubgroup H), ?_⟩
    let cH : H := ⟨c, hC_le_H hc⟩
    have hdhc : (dh : H) * cH = h := by
      apply Subtype.ext
      change (dh : G) * c = (h : G)
      have hdhval' : (dh : G) = hh := hdhval
      rw [hdhval']
      exact hmul
    have hqc : qH cH = 1 := by
      exact (QuotientGroup.eq_one_iff (N := C.subgroupOf H) (x := cH)).2 hc
    change qH (dh : H) = qH h
    calc
      qH (dh : H) = qH (dh : H) * 1 := (mul_one _).symm
      _ = qH (dh : H) * qH cH := by rw [hqc]
      _ = qH ((dh : H) * cH) := (map_mul qH _ _).symm
      _ = qH h := by rw [hdhc]
  have hmap_top : (derivedSubgroup H).map qH = ⊤ := by
    apply top_unique
    intro z hz
    obtain ⟨d, rfl⟩ := hsurj z
    exact Subgroup.mem_map_of_mem qH d.property
  have hderQ : derivedSubgroup (H ⧸ C.subgroupOf H) = ⊤ := by
    calc
      derivedSubgroup (H ⧸ C.subgroupOf H) =
          (derivedSubgroup H).map qH := by
        symm
        simpa [derivedSubgroup] using
          (Subgroup.map_derivedSeries_eq (f := qH)
            (QuotientGroup.mk'_surjective (C.subgroupOf H)) 1)
      _ = ⊤ := hmap_top
  have hperfect : Group.IsPerfect (H ⧸ C.subgroupOf H) := by
    refine ⟨?_⟩
    simpa [derivedSubgroup] using hderQ
  let : Group.IsPerfect (H ⧸ C.subgroupOf H) := hperfect
  have hsubsingle : Subsingleton (H ⧸ C.subgroupOf H) := by
    apply not_nontrivial_iff_subsingleton.mp
    intro hnon
    let : Nontrivial (H ⧸ C.subgroupOf H) := hnon
    exact Group.IsPerfect.not_isSolvable (H ⧸ C.subgroupOf H) inferInstance
  have hCsub_top : C.subgroupOf H = ⊤ := by
    apply top_unique
    intro x hx
    exact (QuotientGroup.eq_one_iff (N := C.subgroupOf H) (x := x)).1
      (Subsingleton.elim (qH x) 1)
  have hC_eq_H : C = H := by
    have hmap := congrArg (fun S : Subgroup H => S.map H.subtype) hCsub_top
    have hleft : (C.subgroupOf H).map H.subtype = C := by
      rw [Subgroup.subgroupOf_map_subtype, inf_eq_left.mpr hC_le_H]
    have hright : (⊤ : Subgroup H).map H.subtype = H := by
      ext x
      simp
    calc
      C = (C.subgroupOf H).map H.subtype := hleft.symm
      _ = (⊤ : Subgroup H).map H.subtype := hmap
      _ = H := hright
  simpa [H, C] using hC_eq_H.symm

/-! ### Ambient transport

The quotient calculation above lives in the subgroup `E`.  The next helper
transports it through the subtype map and then uses the Lemma 10.6
factorization of the ambient subgroup.  Keeping this transport separate makes
the Proposition 10.2 assembly independent of any Proposition 10.2 package.
-/

/-- If `E` is generated by its derived subgroup and a commutative subgroup
`P`, then the ambient image of `E'` is the commutator subgroup `[E,P]`.

The only ambient input is the displayed set factorization of `E`; no
Proposition 10.2 conclusion is used. -/
public theorem map_derivedSubgroup_eq_commutator_of_solvable_mul
    {X : Type u} [Group X] [Finite X]
    {E P : Subgroup X}
    (hPE : P ≤ E)
    (hEsolv : Group.IsSolvable E)
    (hPcomm : IsMulCommutative P)
    (hEset : (E : Set X) =
      ((derivedSubgroup E).map E.subtype : Set X) * (P : Set X)) :
    (derivedSubgroup E).map E.subtype = ⁅E, P⁆ := by
  let Psub : Subgroup E := P.subgroupOf E
  let : Group.IsSolvable E := hEsolv
  have hPsubcomm : IsMulCommutative Psub := by
    refine ⟨⟨?_⟩⟩
    intro x y
    apply Subtype.ext
    apply Subtype.ext
    change (x : X) * (y : X) = (y : X) * (x : X)
    exact congrArg Subtype.val
      ((@IsMulCommutative.is_comm P _ hPcomm).comm
        (⟨(x : X), x.property⟩ : P) (⟨(y : X), y.property⟩ : P))
  have hEder_sup_Psub : derivedSubgroup E ⊔ Psub = ⊤ := by
    apply top_unique
    intro x _hx
    have hxprod : (x : X) ∈
        ((derivedSubgroup E).map E.subtype : Set X) * (P : Set X) := by
      rw [← hEset]
      exact x.property
    rcases Set.mem_mul.mp hxprod with ⟨a, ha, p, hp, hap⟩
    rcases Subgroup.mem_map.mp ha with ⟨aE, haE, haEval⟩
    have hpE : p ∈ E := hPE hp
    have haSup : aE ∈ derivedSubgroup E ⊔ Psub :=
      Subgroup.mem_sup_left haE
    have hpSup : (⟨p, hpE⟩ : E) ∈ derivedSubgroup E ⊔ Psub :=
      Subgroup.mem_sup_right (by
        change p ∈ P
        exact hp)
    have hmul : (aE * (⟨p, hpE⟩ : E)) = x := by
      apply Subtype.ext
      change (aE : X) * p = (x : X)
      have haEval' : (aE : X) = a := haEval
      rw [haEval']
      exact hap
    rw [← hmul]
    exact (derivedSubgroup E ⊔ Psub).mul_mem
      (by simpa [haEval] using haSup) hpSup
  have hder_sub : derivedSubgroup E = ⁅derivedSubgroup E, Psub⁆ :=
    derived_eq_commutator_of_solvable_sup hPsubcomm hEder_sup_Psub
  have hmap : ((⁅derivedSubgroup E, Psub⁆).map E.subtype : Subgroup X) =
      ⁅(derivedSubgroup E).map E.subtype, P⁆ := by
    rw [Subgroup.map_commutator]
    rw [Subgroup.map_subgroupOf_eq_of_le hPE]
  have hder_comm : (derivedSubgroup E).map E.subtype =
      ⁅(derivedSubgroup E).map E.subtype, P⁆ := by
    calc
      (derivedSubgroup E).map E.subtype =
          (⁅derivedSubgroup E, Psub⁆).map E.subtype :=
        congrArg (fun S : Subgroup E => S.map E.subtype) hder_sub
      _ = ⁅(derivedSubgroup E).map E.subtype, P⁆ := hmap
  apply le_antisymm
  · rw [hder_comm]
    exact Subgroup.commutator_mono
      (Subgroup.map_subtype_le (derivedSubgroup E)) le_rfl
  · calc
      ⁅E, P⁆ ≤ ⁅(derivedSubgroup E).map E.subtype, P⁆ :=
        lemma106_commutator_le_of_mul_right_commutative hEset
      _ = (derivedSubgroup E).map E.subtype := hder_comm.symm

end CFSG.BenderSuzuki
