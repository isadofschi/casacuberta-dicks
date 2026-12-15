/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/PFchapter4section3/claim_1.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.proposition_5
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter3section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter3section3.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter4section1.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter4section1.claim_H1
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter4section1.claim_H2
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter4section1.claim_H3
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter4section1.claim_H4_b
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter4section1.claim_H5
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter4section1.claim_H6_a
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter4section2.claim_2
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter4section2.claim_3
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
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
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
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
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
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Finite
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
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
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
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

namespace CFSG.BenderSuzuki
namespace PFchapter4section3

open PFchapter1section1 PFAppendixIII PFchapter3section1 PFchapter3section3

/-! # Peterfalvi, Part II, Chapter IV, Section 3, Claim (1) -/

public theorem claim_1
{G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q K V W Q0 S Q1 : Subgroup G) (t s omega zeta : G) (f g h : G → G)
    (a : G)
    (hsection3 : ((_root_.CFSG.BenderSuzuki.PFchapter1section1.HypothesisA G Ω H D Q t ∧
  K ≤ D ∧
    (∀ x : G, x ∈ K ↔ x ∈ D ∧ _root_.CFSG.BenderSuzuki.PFAppendixIII.rightConjugateElem x t = x⁻¹) ∧
      V = _root_.CFSG.BenderSuzuki.PFchapter1section1.peterfalviV D t ∧
        W ≤ V ∧
          W = _root_.CFSG.BenderSuzuki.PFchapter1section1.peterfalviW V (K : Set G) ∧
            Q0 ≤ Q ∧
              (∀ x : G, x ∈ Q0 ↔ x = 1 ∨ (x ∈ H ∧ _root_.CFSG.BenderSuzuki.PFAppendixIII.IsInvolution x)) ∧
                S ≤ Q ∧
                  Q1 ≤ Q ∧
                    (∃ P : Sylow 2 Q, S = (P : Subgroup Q).map Q.subtype) ∧
                      Odd (Nat.card Q1) ∧
                        Disjoint S Q1 ∧
                          (∀ s : G, s ∈ S → ∀ q1 : G, q1 ∈ Q1 → s * q1 = q1 * s) ∧
                            S ⊔ Q1 = Q) ∧
  s ∈ H ∧ _root_.CFSG.BenderSuzuki.PFAppendixIII.IsInvolution s ∧
    ∃ r : G, r ∈ Q ∧ t * s * t = r⁻¹ * t * r))
    (hC1 : HypothesisC1 G V) (hC2 : HypothesisC2 G S W t s)
    (htwo_transitive : MulAction.IsMultiplyPretransitive G Ω 2)
    (hpoint_stabilizer : ∃ x : Ω, H = MulAction.stabilizer G x)
    (ht_involution : IsInvolution t) (ht_not_mem_H : t ∉ H)
    (hD_eq : D = H ⊓ rightConjugate H t)
    (hQ_normal_in_H : (Q.subgroupOf H).Normal)
    (hQ_disjoint_D : Disjoint Q D) (hQ_sup_D : Q ⊔ D = H)
    (hf_mem : ∀ x : G, x ∈ Q → x ≠ 1 → f x ∈ Q ∧ f x ≠ 1)
    (hg_mem : ∀ x : G, x ∈ Q → x ≠ 1 → g x ∈ Q ∧ g x ≠ 1)
    (hh_mem : ∀ x : G, x ∈ Q → x ≠ 1 → h x ∈ D)
    (hcanonical_eq : ∀ x : G, x ∈ Q → x ≠ 1 → t * x * t = g x * h x * t * f x)
    (homega_mem_Q : omega ∈ Q) (homega_not_mem_Q0 : omega ∉ Q0)
    (hzeta_mem_W : zeta ∈ W) (hzeta_ne_one : zeta ≠ 1)
    (hf_omega_eq : f omega = rightConjugateElem omega⁻¹ zeta)
    (hh_omega_mem_W : h omega ∈ W) (ha : a ∈ K)
    (hW_fixed_point_free : ∀ d : G, d ∈ W → d ≠ 1 →
      ∀ x : G, x ∈ Q → x ∉ Q0 →
        rightConjugateElem x d * x⁻¹ ∉ Q0) :
    rightConjugateElem (f (omega * rightConjugateElem s a))
        (zeta⁻¹ * a ^ 2) * rightConjugateElem s a =
      rightConjugateElem (f (omega * rightConjugateElem s a)) (zeta⁻¹ ^ 2) *
        rightConjugateElem omega zeta⁻¹ := by
  have _ := hzeta_ne_one
  have hsec := hsection3.section2
  have hA1 := hsec.hA.A1
  have homega_ne_one : omega ≠ 1 := by
    intro homega
    exact homega_not_mem_Q0 (homega ▸ Q0.one_mem)
  have homega_inv_mem_Q : omega⁻¹ ∈ Q := Q.inv_mem homega_mem_Q
  have homega_inv_ne_one : omega⁻¹ ≠ 1 := by
    simpa using homega_ne_one
  have homega_inv_not_mem_Q0 : omega⁻¹ ∉ Q0 := by
    intro homega_inv_mem
    exact homega_not_mem_Q0 (by simpa using Q0.inv_mem homega_inv_mem)
  have hzeta_mem_V : zeta ∈ V := hsec.W_le_V hzeta_mem_W
  have hzeta_mem_peterfalviV : zeta ∈ peterfalviV D t := by
    rw [← hsec.V_eq]
    exact hzeta_mem_V
  have hzeta_mem_D : zeta ∈ D := hzeta_mem_peterfalviV.1
  have hzeta_fixed_t : rightConjugateElem zeta t = zeta := by
    have hcomm : Commute zeta t :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hzeta_mem_peterfalviV.2
    simp [rightConjugateElem, hcomm.eq, mul_assoc]
  have hzeta_inv_fixed_t : rightConjugateElem zeta⁻¹ t = zeta⁻¹ := by
    calc
      rightConjugateElem zeta⁻¹ t = (rightConjugateElem zeta t)⁻¹ := by
        simp [rightConjugateElem, mul_assoc]
      _ = zeta⁻¹ := by rw [hzeta_fixed_t]
  have hzeta_pow_fixed_t (n : ℕ) : rightConjugateElem (zeta ^ n) t = zeta ^ n := by
    induction n with
    | zero => simp [rightConjugateElem]
    | succ n ih =>
        calc
          rightConjugateElem (zeta ^ (n + 1)) t =
              rightConjugateElem (zeta ^ n * zeta) t := by rw [pow_succ]
          _ =
              rightConjugateElem (zeta ^ n) t * rightConjugateElem zeta t := by
            simp [rightConjugateElem, mul_assoc]
          _ = zeta ^ n * zeta := by rw [ih, hzeta_fixed_t]
          _ = zeta ^ (n + 1) := by rw [pow_succ]
  have hf_omega_inv : f omega⁻¹ = rightConjugateElem omega zeta⁻¹ := by
    have hffomega := PFchapter4section1.claim_H2 H Q D t f g h
      htwo_transitive hpoint_stabilizer ht_involution ht_not_mem_H hD_eq
      hQ_normal_in_H hQ_disjoint_D hQ_sup_D hf_mem hg_mem hh_mem
      hcanonical_eq omega homega_mem_Q homega_ne_one
    have htransport := PFchapter4section1.claim_H3 H Q D t f g h
      htwo_transitive hpoint_stabilizer ht_involution ht_not_mem_H hD_eq
      hQ_normal_in_H hQ_disjoint_D hQ_sup_D hf_mem hg_mem hh_mem
      hcanonical_eq omega⁻¹ zeta homega_inv_mem_Q homega_inv_ne_one
      hzeta_mem_D
    have hconj : rightConjugateElem (f omega⁻¹) zeta = omega := by
      calc
        rightConjugateElem (f omega⁻¹) zeta =
            rightConjugateElem (f omega⁻¹) (rightConjugateElem zeta t) := by
          rw [hzeta_fixed_t]
        _ = f (rightConjugateElem omega⁻¹ zeta) := htransport.symm
        _ = f (f omega) := by rw [hf_omega_eq]
        _ = omega := hffomega
    have hback := congrArg (fun x : G ↦ rightConjugateElem x zeta⁻¹) hconj
    simpa [rightConjugateElem, mul_assoc] using hback
  have hg_omega_inv : g omega⁻¹ = rightConjugateElem omega zeta := by
    have hH1 := PFchapter4section1.claim_H1 H Q D t f g h
      htwo_transitive hpoint_stabilizer ht_involution ht_not_mem_H hD_eq
      hQ_normal_in_H hQ_disjoint_D hQ_sup_D hf_mem hg_mem hh_mem
      hcanonical_eq omega⁻¹ homega_inv_mem_Q homega_inv_ne_one
    have hH1' : f omega = (g omega⁻¹)⁻¹ := by simpa using hH1
    calc
      g omega⁻¹ = ((g omega⁻¹)⁻¹)⁻¹ := by simp
      _ = (f omega)⁻¹ := by rw [hH1']
      _ = (rightConjugateElem omega⁻¹ zeta)⁻¹ := by rw [hf_omega_eq]
      _ = rightConjugateElem omega zeta := by
        simp [rightConjugateElem, mul_assoc]
  have hh_omega_inv_mem_W : h omega⁻¹ ∈ W := by
    have hhomega_mem_V : h omega ∈ V := hsec.W_le_V hh_omega_mem_W
    have hhomega_mem_peterfalviV : h omega ∈ peterfalviV D t := by
      rw [← hsec.V_eq]
      exact hhomega_mem_V
    have hhomega_fixed_t : rightConjugateElem (h omega) t = h omega := by
      have hcomm : Commute (h omega) t :=
        CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hhomega_mem_peterfalviV.2
      simp [rightConjugateElem, hcomm.eq, mul_assoc]
    have hH4b := PFchapter4section1.claim_H4_b H Q D t f g h
      htwo_transitive hpoint_stabilizer ht_involution ht_not_mem_H hD_eq
      hQ_normal_in_H hQ_disjoint_D hQ_sup_D hf_mem hg_mem hh_mem
      hcanonical_eq omega homega_mem_Q homega_ne_one
    rw [hH4b, hhomega_fixed_t]
    exact W.inv_mem hh_omega_mem_W
  have hh_omega_inv : h omega⁻¹ = zeta⁻¹ ^ 3 := by
    have hstep1 : (f omega)⁻¹ = rightConjugateElem omega zeta := by
      rw [hf_omega_eq]
      simp [rightConjugateElem, mul_assoc]
    have htransport_zeta := PFchapter4section1.claim_H3 H Q D t f g h
      htwo_transitive hpoint_stabilizer ht_involution ht_not_mem_H hD_eq
      hQ_normal_in_H hQ_disjoint_D hQ_sup_D hf_mem hg_mem hh_mem
      hcanonical_eq omega zeta homega_mem_Q homega_ne_one hzeta_mem_D
    have hstep2 :
        f ((f omega)⁻¹) = rightConjugateElem omega⁻¹ (zeta ^ 2) := by
      calc
        f ((f omega)⁻¹) = f (rightConjugateElem omega zeta) := by rw [hstep1]
        _ = rightConjugateElem (f omega) (rightConjugateElem zeta t) :=
          htransport_zeta
        _ = rightConjugateElem (rightConjugateElem omega⁻¹ zeta) zeta := by
          rw [hzeta_fixed_t, hf_omega_eq]
        _ = rightConjugateElem omega⁻¹ (zeta ^ 2) := by
          simp [rightConjugateElem, pow_two, mul_assoc]
    have hstep2_inv :
        (f ((f omega)⁻¹))⁻¹ = rightConjugateElem omega (zeta ^ 2) := by
      rw [hstep2]
      simp [rightConjugateElem, mul_assoc]
    have hzeta_sq_mem_D : zeta ^ 2 ∈ D := D.pow_mem hzeta_mem_D 2
    have htransport_zeta_sq := PFchapter4section1.claim_H3 H Q D t f g h
      htwo_transitive hpoint_stabilizer ht_involution ht_not_mem_H hD_eq
      hQ_normal_in_H hQ_disjoint_D hQ_sup_D hf_mem hg_mem hh_mem
      hcanonical_eq omega (zeta ^ 2) homega_mem_Q homega_ne_one
      hzeta_sq_mem_D
    have hfj3 :
        f ((f ((f omega)⁻¹))⁻¹) =
          rightConjugateElem omega⁻¹ (zeta ^ 3) := by
      calc
        f ((f ((f omega)⁻¹))⁻¹) =
            f (rightConjugateElem omega (zeta ^ 2)) := by rw [hstep2_inv]
        _ = rightConjugateElem (f omega)
            (rightConjugateElem (zeta ^ 2) t) := htransport_zeta_sq
        _ = rightConjugateElem (rightConjugateElem omega⁻¹ zeta)
            (zeta ^ 2) := by rw [hzeta_pow_fixed_t, hf_omega_eq]
        _ = rightConjugateElem omega⁻¹ (zeta ^ 3) := by
          simp [rightConjugateElem, pow_succ, mul_assoc]
    have hH5 := PFchapter4section1.claim_H5 H Q D t f g h
      htwo_transitive hpoint_stabilizer ht_involution ht_not_mem_H hD_eq
      hQ_normal_in_H hQ_disjoint_D hQ_sup_D hf_mem hg_mem hh_mem
      hcanonical_eq omega⁻¹ homega_inv_mem_Q homega_inv_ne_one
    have hH5' :
        f ((f ((f omega)⁻¹))⁻¹) =
          rightConjugateElem omega⁻¹ (h omega⁻¹)⁻¹ := by
      simpa using hH5
    have hconj_eq :
        rightConjugateElem omega⁻¹ (h omega⁻¹)⁻¹ =
          rightConjugateElem omega⁻¹ (zeta ^ 3) :=
      hH5'.symm.trans hfj3
    let d : G := (h omega⁻¹)⁻¹ * (zeta ^ 3)⁻¹
    have hd_mem_W : d ∈ W := by
      exact W.mul_mem (W.inv_mem hh_omega_inv_mem_W)
        (W.inv_mem (W.pow_mem hzeta_mem_W 3))
    have hfix : rightConjugateElem omega⁻¹ d = omega⁻¹ := by
      have hback := congrArg
        (fun x : G ↦ rightConjugateElem x (zeta ^ 3)⁻¹) hconj_eq
      simpa [d, rightConjugateElem, mul_assoc] using hback
    have hd_one : d = 1 := by
      by_contra hd_ne
      have hnot := hW_fixed_point_free d hd_mem_W hd_ne omega⁻¹
        homega_inv_mem_Q homega_inv_not_mem_Q0
      apply hnot
      rw [hfix]
      simp
    have hactor : (h omega⁻¹)⁻¹ = zeta ^ 3 := by
      exact eq_of_mul_inv_eq_one hd_one
    calc
      h omega⁻¹ = ((h omega⁻¹)⁻¹)⁻¹ := by simp
      _ = (zeta ^ 3)⁻¹ := by rw [hactor]
      _ = zeta⁻¹ ^ 3 := by group
  have hs_mem_Q : s ∈ Q :=
    hsec.Q0_le_Q ((hsec.Q0_def s).2
      (Or.inr ⟨hsection3.s_mem_H, hsection3.s_involution⟩))
  have ha_mem_D : a ∈ D := hsec.K_le_D ha
  have ha_mem_H : a ∈ H :=
    PFchapter4section1.rankOneSplit_D_le_M hD_eq ha_mem_D
  have hsa_mem_Q : rightConjugateElem s a ∈ Q :=
    PFchapter4section1.h6_rightConjugateElem_mem_Q_of_mem_M
      (PFchapter4section1.rankOneSplit_Q_le_M hQ_sup_D) hQ_normal_in_H
      hs_mem_Q ha_mem_H
  have hsa_involution : IsInvolution (rightConjugateElem s a) :=
    isInvolution_rightConjugateElem hsection3.s_involution
  have hsa_mem_H : rightConjugateElem s a ∈ H :=
    H.mul_mem (H.mul_mem (H.inv_mem ha_mem_H) hsection3.s_mem_H) ha_mem_H
  have hsa_mem_Q0 : rightConjugateElem s a ∈ Q0 :=
    (hsec.Q0_def _).2 (Or.inr ⟨hsa_mem_H, hsa_involution⟩)
  have hprod_mem_Q : omega * rightConjugateElem s a ∈ Q :=
    Q.mul_mem homega_mem_Q hsa_mem_Q
  have hprod_ne_one : omega * rightConjugateElem s a ≠ 1 := by
    intro hprod
    apply homega_not_mem_Q0
    have homega_eq : omega = (rightConjugateElem s a)⁻¹ :=
      eq_inv_of_mul_eq_one_left hprod
    rw [homega_eq, hsa_involution.inv_eq_self]
    exact hsa_mem_Q0
  have hzeta_mem_peterfalviW : zeta ∈ peterfalviW V (K : Set G) := by
    rw [← hsec.W_eq]
    exact hzeta_mem_W
  have ha_comm_zeta : Commute a zeta :=
    Subgroup.mem_centralizer_iff.mp hzeta_mem_peterfalviW.2 a ha
  have hV_eq_s :
      peterfalviV D t = D ⊓ Subgroup.centralizer ({s} : Set G) :=
    (PFchapter1section1.proposition_5 H D Q t s hA1 hsection3.s_mem_H
      hsection3.s_involution hsection3.s_conjugate).1
  have hs_comm_zeta : Commute s zeta := by
    have hzeta_mem_Cs : zeta ∈ Subgroup.centralizer ({s} : Set G) := by
      rw [hV_eq_s] at hzeta_mem_peterfalviV
      exact hzeta_mem_peterfalviV.2
    exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hzeta_mem_Cs).symm
  have hsa_comm_zeta : Commute (rightConjugateElem s a) zeta := by
    have hcomm : Commute (a⁻¹ * s * a) zeta :=
      (ha_comm_zeta.inv_left.mul_left hs_comm_zeta).mul_left ha_comm_zeta
    simpa [rightConjugateElem, mul_assoc] using hcomm
  have hsa_fixed_zeta :
      rightConjugateElem (rightConjugateElem s a) zeta =
        rightConjugateElem s a := by
    exact hsa_comm_zeta.symm.inv_mul_cancel
  have hsa_fixed_zeta_inv :
      rightConjugateElem (rightConjugateElem s a) zeta⁻¹ =
        rightConjugateElem s a := by
    exact hsa_comm_zeta.inv_right.symm.inv_mul_cancel
  have hprod_conj_zeta :
      rightConjugateElem (omega * rightConjugateElem s a) zeta =
        rightConjugateElem omega zeta * rightConjugateElem s a := by
    calc
      rightConjugateElem (omega * rightConjugateElem s a) zeta =
          rightConjugateElem omega zeta *
            rightConjugateElem (rightConjugateElem s a) zeta := by
        simp [rightConjugateElem, mul_assoc]
      _ = rightConjugateElem omega zeta * rightConjugateElem s a := by
        rw [hsa_fixed_zeta]
  have hprod_conj_zeta_inv :
      rightConjugateElem (omega * rightConjugateElem s a) zeta⁻¹ =
        rightConjugateElem omega zeta⁻¹ * rightConjugateElem s a := by
    calc
      rightConjugateElem (omega * rightConjugateElem s a) zeta⁻¹ =
          rightConjugateElem omega zeta⁻¹ *
            rightConjugateElem (rightConjugateElem s a) zeta⁻¹ := by
        simp [rightConjugateElem, mul_assoc]
      _ = rightConjugateElem omega zeta⁻¹ * rightConjugateElem s a := by
        rw [hsa_fixed_zeta_inv]
  have hf_prod_zeta :
      f (rightConjugateElem omega zeta * rightConjugateElem s a) =
        rightConjugateElem (f (omega * rightConjugateElem s a)) zeta := by
    have htransport := PFchapter4section1.claim_H3 H Q D t f g h
      htwo_transitive hpoint_stabilizer ht_involution ht_not_mem_H hD_eq
      hQ_normal_in_H hQ_disjoint_D hQ_sup_D hf_mem hg_mem hh_mem
      hcanonical_eq (omega * rightConjugateElem s a) zeta hprod_mem_Q
      hprod_ne_one hzeta_mem_D
    rw [hprod_conj_zeta] at htransport
    simpa [hzeta_fixed_t] using htransport
  have hf_prod_zeta_inv :
      f (rightConjugateElem omega zeta⁻¹ * rightConjugateElem s a) =
        rightConjugateElem (f (omega * rightConjugateElem s a)) zeta⁻¹ := by
    have htransport := PFchapter4section1.claim_H3 H Q D t f g h
      htwo_transitive hpoint_stabilizer ht_involution ht_not_mem_H hD_eq
      hQ_normal_in_H hQ_disjoint_D hQ_sup_D hf_mem hg_mem hh_mem
      hcanonical_eq (omega * rightConjugateElem s a) zeta⁻¹ hprod_mem_Q
      hprod_ne_one (D.inv_mem hzeta_mem_D)
    rw [hprod_conj_zeta_inv] at htransport
    simpa [hzeta_inv_fixed_t] using htransport
  have hclaim2 := PFchapter4section2.claim_2 H D Q K V W Q0 S Q1 t s f g h
    hsection3 hC1 hC2 htwo_transitive hpoint_stabilizer ht_involution
    ht_not_mem_H hD_eq hQ_normal_in_H hQ_disjoint_D hQ_sup_D hf_mem
    hg_mem hh_mem hcanonical_eq omega⁻¹ a⁻¹ homega_inv_mem_Q
    homega_inv_not_mem_Q0 (K.inv_mem ha)
  have hclaim3 := PFchapter4section2.claim_3 H D Q K V W Q0 S Q1 t s f g h
    hsection3 hC1 hC2 htwo_transitive hpoint_stabilizer ht_involution
    ht_not_mem_H hD_eq hQ_normal_in_H hQ_disjoint_D hQ_sup_D hf_mem
    hg_mem hh_mem hcanonical_eq omega⁻¹ a⁻¹ homega_inv_mem_Q
    homega_inv_not_mem_Q0 (K.inv_mem ha)
  have hfirst :
      f (omega⁻¹ * rightConjugateElem s a⁻¹) =
        rightConjugateElem (f (omega * rightConjugateElem s a))
            (zeta⁻¹ * a ^ 2) * rightConjugateElem s a := by
    calc
      f (omega⁻¹ * rightConjugateElem s a⁻¹) =
          rightConjugateElem
              (f (f omega⁻¹ * rightConjugateElem s (a⁻¹)⁻¹))
              ((a⁻¹)⁻¹ ^ 2) * rightConjugateElem s (a⁻¹)⁻¹ :=
        hclaim2
      _ = rightConjugateElem
            (rightConjugateElem (f (omega * rightConjugateElem s a)) zeta⁻¹)
            (a ^ 2) * rightConjugateElem s a := by
        rw [inv_inv, hf_omega_inv, hf_prod_zeta_inv]
      _ = rightConjugateElem (f (omega * rightConjugateElem s a))
            (zeta⁻¹ * a ^ 2) * rightConjugateElem s a := by
        simp [rightConjugateElem, mul_assoc]
  have hsecond :
      f (omega⁻¹ * rightConjugateElem s a⁻¹) =
        rightConjugateElem (f (omega * rightConjugateElem s a))
            (zeta⁻¹ ^ 2) * rightConjugateElem omega zeta⁻¹ := by
    have hzeta_inv_cube_fixed_t :
        rightConjugateElem (zeta⁻¹ ^ 3) t = zeta⁻¹ ^ 3 := by
      calc
        rightConjugateElem (zeta⁻¹ ^ 3) t =
            rightConjugateElem (zeta ^ 3)⁻¹ t := by
          congr 1
          group
        _ = (rightConjugateElem (zeta ^ 3) t)⁻¹ := by
          simp [rightConjugateElem, mul_assoc]
        _ = (zeta ^ 3)⁻¹ := by rw [hzeta_pow_fixed_t]
        _ = zeta⁻¹ ^ 3 := by group
    calc
      f (omega⁻¹ * rightConjugateElem s a⁻¹) =
          rightConjugateElem
              (f (g omega⁻¹ * rightConjugateElem s (a⁻¹)⁻¹))
              (rightConjugateElem (h omega⁻¹) t) * f omega⁻¹ :=
        hclaim3
      _ = rightConjugateElem
            (rightConjugateElem (f (omega * rightConjugateElem s a)) zeta)
            (zeta⁻¹ ^ 3) * rightConjugateElem omega zeta⁻¹ := by
        rw [inv_inv, hg_omega_inv, hf_prod_zeta, hh_omega_inv,
          hzeta_inv_cube_fixed_t, hf_omega_inv]
      _ = rightConjugateElem (f (omega * rightConjugateElem s a))
            (zeta⁻¹ ^ 2) * rightConjugateElem omega zeta⁻¹ := by
        congr 1
        simp only [rightConjugateElem]
        group
  exact hfirst.symm.trans hsecond

end PFchapter4section3
end CFSG.BenderSuzuki
