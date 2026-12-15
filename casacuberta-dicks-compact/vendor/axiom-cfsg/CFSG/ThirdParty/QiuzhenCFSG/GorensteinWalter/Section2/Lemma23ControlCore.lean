/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/Lemma23ControlCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17iii
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.ControlCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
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
public import Mathlib.Basic.Nontrivial.Defs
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
# Lemma 2.3(iii) from the control cores: the arrow alternative

This module sits ABOVE the `Bender1970_*` per-statement modules: it consumes
the (proved) Bender [1] statements 1.7(i)/(iii) together with the F*-theory
of `ControlCore` to discharge the equality alternative of Lemma 2.3(iii).
It lives above the wrapper `GorensteinWalter.Section2.Bender1970` so that the
wrapper can import the per-statement modules at landing without an import
cycle: `Basic.lean` imports THIS module (instead of `ControlCore.lean`
directly) for `lemma_2_3_of_controlCore`.
-/

noncomputable section

open scoped Pointwise

namespace CFSG.GorensteinWalter

universe u v

/-! ## Lemma 2.3(iii) from the control cores: the arrow alternative -/

/-- The arrow form of Bender [1, 1.6/1.7] on the control cores: if the two
maximal subgroups `A`, `M` of the simple group `G` control-core each other,
then either `A = M` or `F*(A)` and `F*(M)` are `p`-groups for one common
prime `p`.

In the multi-prime branch, [1, 1.7(iii)] with the opposite core as its
`Sbar` gives `A = M`.  In the one-prime branch, `F*(A)` is a `p`-group and
`F*(M)` a `q`-group; if `p ≠ q`, [1, 1.7(i)] gives `O_q(M) ⊓ A = ⊥`, while
`F*(M) = F(M) = O_q(M)` (the layer is trivial in a `q`-group), so the
reverse core `Sbar ≤ F*(M) = O_q(M)` lies in `A` — a contradiction.  Hence
`p = q`. -/
public theorem lemma_2_3_of_controlCore {G : Type u} [Group G] [Finite G]
    (hsimple : IsSimpleGroup G) {A M : Subgroup G}
    (hA : IsCoatom A) (hM : IsCoatom M)
    (hAM : ControlCore A M) (hMA : ControlCore M A) :
    A = M ∨
      ∃ p : ℕ, p.Prime ∧
        IsPGroup p (generalizedFittingSubgroupOf A) ∧
          IsPGroup p (generalizedFittingSubgroupOf M) := by
  classical
  by_cases hAMeq : A = M
  · exact Or.inl hAMeq
  · rcases hAM with ⟨S, _hSne, hSF, hSB, hSsub, hSC⟩
    rcases hMA with ⟨Sbar, hSbarne, hSbarF, hSbarA, hSbarsub, hSbarC⟩
    by_cases hpi : 2 ≤ Nat.card (primesOfOrder (generalizedFittingSubgroupOf A)) ∨
        2 ≤ Nat.card (primesOfOrder (generalizedFittingSubgroupOf M))
    · -- multi-prime branch: [1, 1.7(iii)]
      have hAeq : A = M := bender1970_1_7_iii_equalityOfMaximal hsimple A hA S hSF hSsub hSC
        hSB hM hpi ⟨Sbar, hSbarA, hSbarF, hSbarsub, hSbarC⟩
      exact False.elim (hAMeq hAeq)
    · -- one-prime branch
      have hpiA : Nat.card (primesOfOrder (generalizedFittingSubgroupOf A)) ≤ 1 := by omega
      have hpiM : Nat.card (primesOfOrder (generalizedFittingSubgroupOf M)) ≤ 1 := by omega
      have hFAn : generalizedFittingSubgroupOf A ≠ ⊥ := by
        intro hbot
        have hSbot : S ≤ ⊥ := by
          intro x hx
          simpa [hbot] using hSF hx
        exact _hSne (le_bot_iff.mp hSbot)
      have hFMn : generalizedFittingSubgroupOf M ≠ ⊥ := by
        intro hbot
        have hSbot : Sbar ≤ ⊥ := by
          intro x hx
          simpa [hbot] using hSbarF hx
        exact hSbarne (le_bot_iff.mp hSbot)
      obtain ⟨p, hp0⟩ := primesOfOrder_nonempty_of_ne_bot (generalizedFittingSubgroupOf A) hFAn
      obtain ⟨q, hq0⟩ := primesOfOrder_nonempty_of_ne_bot (generalizedFittingSubgroupOf M) hFMn
      have hp : p.Prime := Nat.prime_of_mem_primeFactors (by simpa [primesOfOrder] using hp0)
      have hq : q.Prime := Nat.prime_of_mem_primeFactors (by simpa [primesOfOrder] using hq0)
      have hpfA : ((Nat.card (↥(generalizedFittingSubgroupOf A))).primeFactors).card ≤ 1 := by
        have hset : primesOfOrder (generalizedFittingSubgroupOf A) =
            ↑((Nat.card ↥(generalizedFittingSubgroupOf A)).primeFactors) := by
          ext q
          rfl
        have hcard : Nat.card (primesOfOrder (generalizedFittingSubgroupOf A)) =
            ((Nat.card ↥(generalizedFittingSubgroupOf A)).primeFactors).card := by
          rw [hset]
          exact (Nat.card_coe_set_eq
            ((Nat.card ↥(generalizedFittingSubgroupOf A)).primeFactors : Set ℕ)).trans
            (Set.ncard_coe_finset (Nat.card ↥(generalizedFittingSubgroupOf A)).primeFactors)
        rw [← hcard]
        exact hpiA
      have hpfM : ((Nat.card (↥(generalizedFittingSubgroupOf M))).primeFactors).card ≤ 1 := by
        have hset : primesOfOrder (generalizedFittingSubgroupOf M) =
            ↑((Nat.card ↥(generalizedFittingSubgroupOf M)).primeFactors) := by
          ext q
          rfl
        have hcard : Nat.card (primesOfOrder (generalizedFittingSubgroupOf M)) =
            ((Nat.card ↥(generalizedFittingSubgroupOf M)).primeFactors).card := by
          rw [hset]
          exact (Nat.card_coe_set_eq
            ((Nat.card ↥(generalizedFittingSubgroupOf M)).primeFactors : Set ℕ)).trans
            (Set.ncard_coe_finset (Nat.card ↥(generalizedFittingSubgroupOf M)).primeFactors)
        rw [← hcard]
        exact hpiM
      have hAp_unique : ∀ r : ℕ, r ∈ primesOfOrder (generalizedFittingSubgroupOf A) → r = p := by
        intro r hr
        have hrpf : r ∈ (Nat.card (↥(generalizedFittingSubgroupOf A))).primeFactors := by
          simpa [primesOfOrder] using hr
        exact (Finset.card_le_one.mp hpfA) r hrpf p hp0
      have hMq_unique : ∀ r : ℕ, r ∈ primesOfOrder (generalizedFittingSubgroupOf M) → r = q := by
        intro r hr
        have hrpf : r ∈ (Nat.card (↥(generalizedFittingSubgroupOf M))).primeFactors := by
          simpa [primesOfOrder] using hr
        exact (Finset.card_le_one.mp hpfM) r hrpf q hq0
      have hAp : IsPGroup p (generalizedFittingSubgroupOf A) := by
        refine isPGroup_of_primeFactors_subset_singleton (generalizedFittingSubgroupOf A) hp ?_
        intro r hr
        exact hAp_unique r (by simpa [primesOfOrder] using hr)
      have hMq : IsPGroup q (generalizedFittingSubgroupOf M) := by
        refine isPGroup_of_primeFactors_subset_singleton (generalizedFittingSubgroupOf M) hq ?_
        intro r hr
        exact hMq_unique r (by simpa [primesOfOrder] using hr)
      by_cases hpq : p = q
      · exact Or.inr ⟨p, hp, hAp, by simpa [hpq] using hMq⟩
      · -- p ≠ q: contradiction via [1, 1.7(i)]
        have hqπ : q ∉ primesOfOrder (fittingSubgroupOf A) := by
          intro hq'
          have hq'' : q ∈ primesOfOrder (generalizedFittingSubgroupOf A) :=
            primesOfOrder_subset_of_le (le_sup_left : fittingSubgroupOf A ≤
              generalizedFittingSubgroupOf A) hq'
          exact hpq (hAp_unique q hq'').symm
        have hcore : qCoreOf M q ⊓ A = ⊥ :=
          bender1970_1_7_i_oddCoreDisjoint hsimple A hA S hSF hSsub hSC hSB q hq hqπ
        have hEbot : componentLayerOf M = ⊥ :=
          componentLayerOf_eq_bot_of_isPGroup M hq hMq
        have hFqcore : qCoreOf M q = fittingSubgroupOf M :=
          qCoreOf_eq_fittingSubgroupOf_of_isPGroup M hq hMq
        have hFstar_eq : generalizedFittingSubgroupOf M = qCoreOf M q := by
          calc
            generalizedFittingSubgroupOf M = fittingSubgroupOf M ⊔ componentLayerOf M := rfl
            _ = fittingSubgroupOf M ⊔ ⊥ := by rw [hEbot]
            _ = fittingSubgroupOf M := by simp
            _ = qCoreOf M q := hFqcore.symm
        have hSbarF' : Sbar ≤ qCoreOf M q := by
          intro x hx
          have hxF : x ∈ generalizedFittingSubgroupOf M := hSbarF hx
          simpa [hFstar_eq] using hxF
        have hSbarle : Sbar ≤ qCoreOf M q ⊓ A := by
          intro x hx
          exact ⟨hSbarF' hx, hSbarA hx⟩
        have hSbarlebot : Sbar ≤ ⊥ := by
          intro x hx
          have hx' : x ∈ qCoreOf M q ⊓ A := hSbarle hx
          simpa [hcore] using hx'
        exact False.elim (hSbarne (le_bot_iff.mp hSbarlebot))

end CFSG.GorensteinWalter
