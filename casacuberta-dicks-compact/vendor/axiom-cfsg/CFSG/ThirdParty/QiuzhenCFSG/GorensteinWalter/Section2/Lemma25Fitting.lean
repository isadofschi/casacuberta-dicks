/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/Lemma25Fitting.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.FittingSubgroupConjugate
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17ii
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarCommute
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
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
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.OfQuotient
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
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
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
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
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# The Fitting-subgroup half of Gorenstein--Walter Lemma 2.5

In the non-`p` branch, Bender 1.7(ii) forces the Fitting subgroup of the
controlled conjugate back into the original maximal subgroup.
-/

noncomputable section

open scoped Pointwise

namespace CFSG.GorensteinWalter

universe u

private theorem lemma25_isPGroup_of_pResidualOf_eq_bot
    {G : Type u} [Group G] [Finite G]
    (H : Subgroup G) (p : ℕ) (hp : p.Prime)
    (hRes : pResidualOf H p = ⊥) :
    IsPGroup p H := by
  let : Fact p.Prime := ⟨hp⟩
  have hQ : IsPGroup p (H ⧸ (pResidualOf H p).subgroupOf H) :=
    fstar_isPGroup_quotient_pResidualOf H p hp
  have hResbot : (pResidualOf H p).subgroupOf H = ⊥ := by
    ext x
    simp [hRes]
  have hcard' : Nat.card (H ⧸ (pResidualOf H p).subgroupOf H) = Nat.card H :=
    Nat.card_congr ((Subgroup.quotientEquivOfEq hResbot).trans
      QuotientGroup.quotientBot.toEquiv)
  rcases IsPGroup.iff_card.mp hQ with ⟨n, hn⟩
  refine IsPGroup.of_card (n := n) ?_
  rw [← hcard']
  exact hn

private theorem lemma25_pResidualOf_generalizedFitting_isNormalIn
    {G : Type u} [Group G] [Finite G]
    (A : Subgroup G) (p : ℕ) :
    IsNormalIn (pResidualOf (generalizedFittingSubgroupOf A) p) A := by
  let R : Subgroup G := pResidualOf (generalizedFittingSubgroupOf A) p
  have hKmap : (R.subgroupOf (generalizedFittingSubgroupOf A)).map
      (generalizedFittingSubgroupOf A).subtype = R :=
    Subgroup.map_subgroupOf_eq_of_le
      (pResidualOf_le (generalizedFittingSubgroupOf A) p)
  have h := fstar_characteristic_subgroupOf_map_normal_in
    (F := generalizedFittingSubgroupOf A)
    (K := R.subgroupOf (generalizedFittingSubgroupOf A))
    (fstar_pResidualOf_subgroupOf_characteristic
      (generalizedFittingSubgroupOf A) p)
    (fstar_generalizedFittingSubgroupOf_isNormalIn A)
  simpa [R, hKmap] using h

private theorem lemma25_normalizer_pResidualOf_generalizedFitting_eq
    {G : Type u} [Group G] [Finite G]
    (hsimple : IsSimpleGroup G)
    (A : Subgroup G) (hA : IsCoatom A)
    (p : ℕ)
    (hne : pResidualOf (generalizedFittingSubgroupOf A) p ≠ ⊥) :
    Subgroup.normalizer
      ((pResidualOf (generalizedFittingSubgroupOf A) p : Set G)) = A := by
  let R : Subgroup G := pResidualOf (generalizedFittingSubgroupOf A) p
  let N : Subgroup G := Subgroup.normalizer (R : Set G)
  have hRnormA : IsNormalIn R A := by
    simpa [R] using lemma25_pResidualOf_generalizedFitting_isNormalIn A p
  have hAleN : A ≤ N := le_normalizer_of_isNormalIn hRnormA
  have hNne_top : N ≠ ⊤ := by
    intro htop
    have hRnormG : R.Normal := (Subgroup.normalizer_eq_top_iff).mp htop
    rcases (haveI := hRnormG; hsimple.eq_bot_or_eq_top_of_normal R) with hbot | htopR
    · exact hne hbot
    · have hAtop : A = ⊤ := by
        have hTopLeA : (⊤ : Subgroup G) ≤ A := by
          intro x hx
          have hxR : x ∈ R := by
            rw [htopR]
            exact hx
          exact (pResidualOf_le (generalizedFittingSubgroupOf A) p).trans
            (fstar_generalizedFittingSubgroupOf_le A) hxR
        exact le_antisymm le_top hTopLeA
      exact hA.1 hAtop
  refine le_antisymm ?_ hAleN
  intro x hx
  by_cases hEq : A = N
  · rw [hEq]
    exact hx
  · have hlt : A < N := lt_of_le_of_ne hAleN (by intro h; exact hEq h)
    have htop := hA.2 N hlt
    exact False.elim (hNne_top htop)

private theorem lemma25_qCoreOf_le_of_not_pGroup
    {G : Type u} [Group G] [Finite G]
    (hsimple : IsSimpleGroup G)
    (A : Subgroup G) (hA : IsCoatom A)
    (S : Subgroup G)
    (hSF : S ≤ generalizedFittingSubgroupOf A)
    (hSsub : (S.subgroupOf (generalizedFittingSubgroupOf A)).IsSubnormal)
    (hCS : generalizedFittingSubgroupOf A ⊓
      Subgroup.centralizer (S : Set G) ≤ S)
    {B : Subgroup G} (hSB : S ≤ B)
    (hnp : ∀ p : ℕ, p.Prime →
      ¬ IsPGroup p (generalizedFittingSubgroupOf A))
    {p : ℕ} (hp : p.Prime)
    (hpA : p ∈ primesOfOrder (fittingSubgroupOf A)) :
    qCoreOf B p ≤ A := by
  have hRes : pResidualOf (generalizedFittingSubgroupOf A) p ≠ ⊥ := by
    intro hbot
    exact hnp p hp (lemma25_isPGroup_of_pResidualOf_eq_bot
      (generalizedFittingSubgroupOf A) p hp hbot)
  have hcomm :
      ⁅qCoreOf B p, pResidualOf (generalizedFittingSubgroupOf A) p⁆ = ⊥ :=
    bender1970_1_7_ii_commutator_pResidual hsimple A hA S hSF hSsub hCS
      hSB p hp hpA
  have hCle : qCoreOf B p ≤
      Subgroup.centralizer
        ((pResidualOf (generalizedFittingSubgroupOf A) p : Set G)) :=
    (Subgroup.commutator_eq_bot_iff_le_centralizer
      (H₁ := qCoreOf B p)
      (H₂ := pResidualOf (generalizedFittingSubgroupOf A) p)).1 hcomm
  have hN : Subgroup.normalizer
      ((pResidualOf (generalizedFittingSubgroupOf A) p : Set G)) = A :=
    lemma25_normalizer_pResidualOf_generalizedFitting_eq
      hsimple A hA p hRes
  exact hCle.trans
    ((Subgroup.centralizer_le_normalizer _).trans (le_of_eq hN))

private theorem lemma25_mem_primesOfOrder_of_qCoreOf_ne_bot
    {G : Type u} [Group G] [Finite G]
    (A : Subgroup G) (p : ℕ) (hp : p.Prime)
    (hQ : qCoreOf A p ≠ ⊥) :
    p ∈ primesOfOrder (fittingSubgroupOf A) := by
  let F : Subgroup G := fittingSubgroupOf A
  let Q : Subgroup G := qCoreOf A p
  have hQleF : Q ≤ F := fstar_qCoreOf_le_fittingSubgroupOf A p hp
  have hQnt : Nontrivial (↥Q) := (Subgroup.nontrivial_iff_ne_bot Q).2 hQ
  have : Fact p.Prime := ⟨hp⟩
  rcases exists_ne (1 : ↥Q) with ⟨xQ, hxne⟩
  let x : G := (xQ : ↥Q)
  rcases IsPGroup.iff_orderOf.mp (qCoreOf_isPGroup A p) xQ with ⟨k, hk⟩
  have hkpos : k ≠ 0 := by
    intro hk0
    have hord : orderOf xQ = 1 := by simpa [hk0] using hk
    exact hxne (orderOf_eq_one_iff.mp hord)
  have hpdvd : p ∣ orderOf xQ := by
    rw [hk]
    exact dvd_pow_self p hkpos
  have hordG : orderOf x = orderOf xQ :=
    orderOf_injective Q.subtype Q.subtype_injective xQ
  have hpdvdG : p ∣ orderOf x := by
    rw [hordG]
    exact hpdvd
  have hxG : x ∈ F := hQleF xQ.2
  have hordF : orderOf x ∣ Nat.card (↥F) := by
    have : Fintype (↥F) := Fintype.ofFinite _
    let xF : ↥F := ⟨x, hxG⟩
    have hord : orderOf xF = orderOf x :=
      (orderOf_injective F.subtype F.subtype_injective xF).symm
    simpa [hord] using orderOf_dvd_card (G := ↥F) (x := xF)
  have hpdvdF : p ∣ Nat.card (↥F) := hpdvdG.trans hordF
  have hpf : p ∈ (Nat.card (↥F)).primeFactors :=
    Nat.mem_primeFactors.mpr ⟨hp, hpdvdF, Nat.card_pos.ne'⟩
  simpa [primesOfOrder] using hpf

/-- In the non-`p` branch of Lemma 2.5, the Fitting subgroup of the
controlled conjugate lies in the original maximal subgroup. -/
public theorem fittingSubgroupOf_conjugateSubgroup_le_of_controlCore_of_not_isPGroup
    {G : Type u} [Group G] [Finite G]
    (hsimple : IsSimpleGroup G)
    (A : Subgroup G) (hA : IsCoatom A) (g : G)
    (hC : ControlCore A (conjugateSubgroup A g))
    (hnp : ∀ p : ℕ, p.Prime →
      ¬ IsPGroup p (generalizedFittingSubgroupOf A)) :
    fittingSubgroupOf (conjugateSubgroup A g) ≤ A := by
  rcases hC with ⟨S, _hSne, hSF, hSB, hSsub, hCS⟩
  have hcardF : Nat.card ↥(fittingSubgroupOf (conjugateSubgroup A g)) =
      Nat.card ↥(fittingSubgroupOf A) := by
    rw [fittingSubgroupOf_conjugateSubgroup A g]
    exact Subgroup.card_map_of_injective (MulAut.conj g).injective
  rw [fstar_fittingSubgroupOf_eq_iSup_qCoreOf]
  refine iSup_le fun q => ?_
  let p : ℕ := q.1.1
  have hp : p.Prime := Nat.prime_of_mem_primeFactors q.1.2
  by_cases hq : qCoreOf (conjugateSubgroup A g) p = ⊥
  · exact hq ▸ bot_le
  · have hpB : p ∈ primesOfOrder
        (fittingSubgroupOf (conjugateSubgroup A g)) :=
      lemma25_mem_primesOfOrder_of_qCoreOf_ne_bot
        (conjugateSubgroup A g) p hp hq
    have hpA : p ∈ primesOfOrder (fittingSubgroupOf A) := by
      simpa [primesOfOrder, hcardF] using hpB
    exact lemma25_qCoreOf_le_of_not_pGroup hsimple A hA S hSF hSsub hCS
      hSB hnp hp hpA

end CFSG.GorensteinWalter
