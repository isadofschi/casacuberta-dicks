/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/Lemma27FittingDecomposition.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.ControlCore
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
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# The `π`/`πᶜ` decomposition of the Fitting subgroup

For a subgroup `H`, the nilpotent Fitting subgroup splits as
`F(H) = O_π(F(H)) · O_{πᶜ}(F(H))` with commuting factors of coprime order.
This is the decomposition behind the paper's
`[M,t] ⊆ C_M(F(M)) ⊆ F(M)` step: the distinguished involution centralizes
the `π`-part and inverts the `πᶜ`-part, so every commutator `[m,t]` acts
trivially on `F(M)`.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- `O_π(G)` is normal. -/
public theorem piCore_normal_local {G : Type u} [Group G] [Finite G]
    (π : Set ℕ) : (piCore π G).Normal := by
  refine ⟨?_⟩
  intro n hn g
  change n ∈ sSup (normalPiSubgroups (G := G) π) at hn
  rw [sSup_eq_iSup', Subgroup.iSup_eq_closure] at hn
  have hgen : ∀ y : G,
      y ∈ ⋃ N : {N : Subgroup G // N ∈ normalPiSubgroups (G := G) π},
        (N.1 : Set G) → g * y * g⁻¹ ∈ piCore π G := by
    intro y hy
    rcases (Set.mem_iUnion).1 hy with ⟨N, hN⟩
    have hNnorm : (N : Subgroup G).Normal := N.2.1
    have hy' : g * y * g⁻¹ ∈ (N : Subgroup G) := hNnorm.conj_mem y hN g
    exact Subgroup.mem_sSup_of_mem N.2 hy'
  refine Subgroup.closure_induction'' hgen ?_ ?_ ?_ hn
  · intro y hy
    simpa [mul_assoc] using (piCore π G).inv_mem (hgen y hy)
  · simp
  · intro a b _ _ ha hb
    simpa [mul_assoc, mul_left_comm, mul_right_comm] using
      (piCore π G).mul_mem ha hb

/-- `O_q(H) ≤ O_π(F(H))` whenever `q ∈ π`. -/
public theorem qCoreOf_le_piCoreOf_fittingSubgroupOf
    {G : Type u} [Group G] [Finite G]
    (H : Subgroup G) (π : Set ℕ) (q : ℕ)
    (hq : q.Prime) (hqπ : q ∈ π) :
    qCoreOf H q ≤ piCoreOf (fittingSubgroupOf H) π := by
  classical
  let F : Subgroup G := fittingSubgroupOf H
  have hQleF : qCoreOf H q ≤ F := qCoreOf_le_fittingSubgroupOf H q hq
  have hFH : F ≤ H := by
    simpa [F] using (fittingSubgroupOf_isNormalIn H).1
  have hQnormF : ((qCoreOf H q).subgroupOf F).Normal := by
    apply (Subgroup.normal_subgroupOf_iff hQleF).2
    intro x hx f hf
    exact (qCoreOf_normal_in H q).2 hx (hFH hf) x f
  have hQleQF : qCoreOf H q ≤ qCoreOf F q :=
    le_qCoreOf_of_normal_isPGroup F (qCoreOf H q) q hQleF hQnormF
      (qCoreOf_isPGroup H q)
  exact hQleQF.trans (qCoreOf_le_piCoreOf F π q hqπ hq)

/-- `F(G) ≤ O_π(G) ⊔ O_{πᶜ}(G)`: every prime part of the Fitting subgroup
lies in exactly one of the two Hall parts. -/
public theorem fittingSubgroup_le_sup_piCore_piCore_compl
    {G : Type u} [Group G] [Finite G] (π : Set ℕ) :
    fittingSubgroup G ≤ piCore π G ⊔ piCore πᶜ G := by
  classical
  rw [fitting_eq_sup_pCore G]
  refine iSup_le (fun p => ?_)
  by_cases hpπ : p.1.1 ∈ π
  · have hle : pCore p.1.1 G ≤ piCore π G := by
      change pCore p.1.1 G ≤ sSup (normalPiSubgroups (G := G) π)
      refine le_sSup ?_
      refine ⟨pCore_normal (p := p.1.1), ?_⟩
      intro q hq
      have hqprime : q.Prime := Nat.prime_of_mem_primeFactors hq
      have hqdvd : q ∣ Nat.card (↥(pCore p.1.1 G)) := Nat.dvd_of_mem_primeFactors hq
      rcases (IsPGroup.iff_card (p := p.1.1) (G := ↥(pCore p.1.1 G))).mp
        (pCore_isPGroup (p := p.1.1) (G := G)) with ⟨n, hn⟩
      have hdvd' : q ∣ p.1.1 ^ n := by simpa [hn] using hqdvd
      have hqeq : q = p.1.1 :=
        (Nat.prime_dvd_prime_iff_eq (p := q) (q := p.1.1) hqprime
          (Nat.prime_of_mem_primeFactors p.1.2)).mp
          (hqprime.dvd_of_dvd_pow hdvd')
      rwa [hqeq]
    exact hle.trans le_sup_left
  · have hle : pCore p.1.1 G ≤ piCore πᶜ G := by
      change pCore p.1.1 G ≤ sSup (normalPiSubgroups (G := G) πᶜ)
      refine le_sSup ?_
      refine ⟨pCore_normal (p := p.1.1), ?_⟩
      intro q hq
      have hqprime : q.Prime := Nat.prime_of_mem_primeFactors hq
      have hqdvd : q ∣ Nat.card (↥(pCore p.1.1 G)) := Nat.dvd_of_mem_primeFactors hq
      rcases (IsPGroup.iff_card (p := p.1.1) (G := ↥(pCore p.1.1 G))).mp
        (pCore_isPGroup (p := p.1.1) (G := G)) with ⟨n, hn⟩
      have hdvd' : q ∣ p.1.1 ^ n := by simpa [hn] using hqdvd
      have hqeq : q = p.1.1 :=
        (Nat.prime_dvd_prime_iff_eq (p := q) (q := p.1.1) hqprime
          (Nat.prime_of_mem_primeFactors p.1.2)).mp
          (hqprime.dvd_of_dvd_pow hdvd')
      rwa [hqeq]
    exact hle.trans le_sup_right

/-- A nilpotent group is its own Fitting subgroup. -/
public theorem fittingSubgroup_eq_top_of_isNilpotent
    {G : Type u} [Group G] [Finite G] (hG : Group.IsNilpotent G) :
    fittingSubgroup G = ⊤ := by
  have : Group.IsNilpotent G := hG
  apply le_antisymm le_top
  intro x hx
  exact le_sSup (s := {N : Subgroup G | N.Normal ∧ Group.IsNilpotent N})
    ⟨inferInstance, Group.nilpotent_of_mulEquiv (Subgroup.topEquiv (G := G)).symm⟩
    (Subgroup.mem_top x)

/-- In a nilpotent group, the `π`- and `πᶜ`-parts join to the whole group. -/
public theorem piCore_sup_piCore_compl_eq_top_of_isNilpotent
    {G : Type u} [Group G] [Finite G] (hG : Group.IsNilpotent G) (π : Set ℕ) :
    piCore π G ⊔ piCore πᶜ G = ⊤ := by
  have hle : fittingSubgroup G ≤ piCore π G ⊔ piCore πᶜ G :=
    fittingSubgroup_le_sup_piCore_piCore_compl π
  rw [fittingSubgroup_eq_top_of_isNilpotent hG] at hle
  exact le_antisymm le_top hle

/-- `F(H) ≤ O_π(F(H)) ⊔ O_{πᶜ}(F(H))`: the internal decomposition of the
nilpotent Fitting subgroup, mapped to the ambient group. -/
public theorem fittingSubgroupOf_le_sup_piCoreOf_compl
    {G : Type u} [Group G] [Finite G]
    (H : Subgroup G) (π : Set ℕ) :
    fittingSubgroupOf H ≤
      piCoreOf (fittingSubgroupOf H) π ⊔
        piCoreOf (fittingSubgroupOf H) πᶜ := by
  classical
  let F : Subgroup G := fittingSubgroupOf H
  have hFnil : Group.IsNilpotent (↥F) := by
    dsimp [F]
    exact fittingSubgroupOf_isNilpotent H
  have : Group.IsNilpotent (↥F) := hFnil
  have hFtop : fittingSubgroup (↥F) = ⊤ := by
    apply le_antisymm le_top
    intro x hx
    exact le_sSup (s := {N : Subgroup (↥F) | N.Normal ∧ Group.IsNilpotent N})
      ⟨inferInstance, Group.nilpotent_of_mulEquiv (Subgroup.topEquiv (G := ↥F)).symm⟩
        (Subgroup.mem_top x)
  have hle : (⊤ : Subgroup (↥F)) ≤ piCore π (↥F) ⊔ piCore πᶜ (↥F) := by
    rw [← hFtop]
    exact fittingSubgroup_le_sup_piCore_piCore_compl π
  have htop_map : (⊤ : Subgroup (↥F)).map F.subtype = F := by
    ext x
    constructor
    · rintro ⟨y, _hy, rfl⟩
      exact y.2
    · intro hx
      exact ⟨⟨x, hx⟩, trivial, rfl⟩
  have hsup_map : (piCore π (↥F) ⊔ piCore πᶜ (↥F)).map F.subtype =
      piCoreOf F π ⊔ piCoreOf F πᶜ := by
    rw [Subgroup.map_sup]
    rfl
  have hle' : F ≤ piCoreOf F π ⊔ piCoreOf F πᶜ := by
    have h := Subgroup.map_mono (f := F.subtype) hle
    rwa [htop_map, hsup_map] at h
  simpa [F] using hle'

/-- The Fitting subgroup is the join of its `π`- and `πᶜ`-parts. -/
public theorem fittingSubgroupOf_eq_sup_piCoreOf_compl
    {G : Type u} [Group G] [Finite G]
    (H : Subgroup G) (π : Set ℕ) :
    fittingSubgroupOf H =
      piCoreOf (fittingSubgroupOf H) π ⊔
        piCoreOf (fittingSubgroupOf H) πᶜ := by
  apply le_antisymm
  · exact fittingSubgroupOf_le_sup_piCoreOf_compl H π
  · exact sup_le (piCoreOf_le (fittingSubgroupOf H) π)
      (piCoreOf_le (fittingSubgroupOf H) πᶜ)

/-- Two subgroups with disjoint prime divisors have coprime orders. -/
private theorem natCard_coprime_of_primeDivisors_compl
    {G : Type u} [Group G] [Finite G] (K L : Subgroup G) (π : Set ℕ)
    (hKπ : ∀ q : ℕ, q ∈ (Nat.card (↥K)).primeFactors → q ∈ π)
    (hLπ : ∀ q : ℕ, q ∈ (Nat.card (↥L)).primeFactors → q ∈ πᶜ) :
    Nat.Coprime (Nat.card (↥K)) (Nat.card (↥L)) := by
  classical
  rw [Nat.coprime_iff_gcd_eq_one]
  apply le_antisymm
  · by_contra hnot
    have hgt : 1 < (Nat.card (↥K)).gcd (Nat.card (↥L)) := by
      have hpos : 0 < (Nat.card (↥K)).gcd (Nat.card (↥L)) :=
        Nat.gcd_pos_of_pos_left _ (Nat.card_pos (α := K))
      omega
    rcases Nat.exists_prime_and_dvd (by omega : (Nat.card (↥K)).gcd (Nat.card (↥L)) ≠ 1) with
      ⟨p, hp, hpdvd⟩
    have hpK : p ∣ Nat.card (↥K) := hpdvd.trans (Nat.gcd_dvd_left _ _)
    have hpL : p ∣ Nat.card (↥L) := hpdvd.trans (Nat.gcd_dvd_right _ _)
    have hpK' : p ∈ (Nat.card (↥K)).primeFactors :=
      Nat.mem_primeFactors.mpr ⟨hp, hpK, Nat.card_pos.ne'⟩
    have hpL' : p ∈ (Nat.card (↥L)).primeFactors :=
      Nat.mem_primeFactors.mpr ⟨hp, hpL, Nat.card_pos.ne'⟩
    exact hLπ p hpL' (hKπ p hpK')
  · have hpos : 0 < (Nat.card (↥K)).gcd (Nat.card (↥L)) :=
      Nat.gcd_pos_of_pos_left _ (Nat.card_pos (α := K))
    omega

/-- The `π`- and `πᶜ`-parts of the Fitting subgroup intersect trivially. -/
public theorem piCoreOf_inf_piCoreOf_compl_eq_bot
    {G : Type u} [Group G] [Finite G]
    (H : Subgroup G) (π : Set ℕ) :
    piCoreOf (fittingSubgroupOf H) π ⊓
      piCoreOf (fittingSubgroupOf H) πᶜ = ⊥ := by
  classical
  let A : Subgroup G := piCoreOf (fittingSubgroupOf H) π
  let B : Subgroup G := piCoreOf (fittingSubgroupOf H) πᶜ
  have hdvdA : Nat.card (↥(A ⊓ B)) ∣ Nat.card (↥A) :=
    Subgroup.card_dvd_of_le inf_le_left
  have hdvdB : Nat.card (↥(A ⊓ B)) ∣ Nat.card (↥B) :=
    Subgroup.card_dvd_of_le inf_le_right
  have hdvd : Nat.card (↥(A ⊓ B)) ∣
      (Nat.card (↥A)).gcd (Nat.card (↥B)) := Nat.dvd_gcd hdvdA hdvdB
  have hcop : Nat.Coprime (Nat.card (↥A)) (Nat.card (↥B)) :=
    natCard_coprime_of_primeDivisors_compl A B π
      (piCoreOf_primeDivisors (fittingSubgroupOf H) π)
      (piCoreOf_primeDivisors (fittingSubgroupOf H) πᶜ)
  have hdvd1 : Nat.card (↥(A ⊓ B)) ∣ 1 := by
    rwa [hcop.gcd_eq_one] at hdvd
  have hle1 : Nat.card (↥(A ⊓ B)) ≤ 1 :=
    Nat.le_of_dvd (by norm_num : 0 < 1) hdvd1
  exact (Subgroup.card_le_one_iff_eq_bot (A ⊓ B)).mp hle1

/-- The `π`- and `πᶜ`-parts of the Fitting subgroup commute. -/
public theorem piCoreOf_commutator_piCoreOf_compl_eq_bot
    {G : Type u} [Group G] [Finite G]
    (H : Subgroup G) (π : Set ℕ) :
    ⁅piCoreOf (fittingSubgroupOf H) π, piCoreOf (fittingSubgroupOf H) πᶜ⁆ = ⊥ := by
  classical
  let F : Subgroup G := fittingSubgroupOf H
  let A : Subgroup (↥F) := piCore π (↥F)
  let B : Subgroup (↥F) := piCore πᶜ (↥F)
  have : A.Normal := by dsimp [A]; exact piCore_normal_local π
  have : B.Normal := by dsimp [B]; exact piCore_normal_local πᶜ
  have hABle : ⁅A, B⁆ ≤ A ⊓ B := Subgroup.commutator_le_inf A B
  have hcardA : Nat.card (↥A) = Nat.card (↥(piCoreOf F π)) := by
    dsimp [A, piCoreOf]
    exact Nat.card_congr (Subgroup.equivMapOfInjective (piCore π (↥F)) F.subtype
      F.subtype_injective).toEquiv
  have hcardB : Nat.card (↥B) = Nat.card (↥(piCoreOf F πᶜ)) := by
    dsimp [B, piCoreOf]
    exact Nat.card_congr (Subgroup.equivMapOfInjective (piCore πᶜ (↥F)) F.subtype
      F.subtype_injective).toEquiv
  have hcop : Nat.Coprime (Nat.card (↥A)) (Nat.card (↥B)) := by
    rw [hcardA, hcardB]
    exact natCard_coprime_of_primeDivisors_compl (piCoreOf F π) (piCoreOf F πᶜ) π
      (piCoreOf_primeDivisors F π)
      (piCoreOf_primeDivisors F πᶜ)
  have hinf_card : Nat.card (↥(A ⊓ B)) ≤ 1 := by
    have hdvdA : Nat.card (↥(A ⊓ B)) ∣ Nat.card (↥A) :=
      Subgroup.card_dvd_of_le inf_le_left
    have hdvdB : Nat.card (↥(A ⊓ B)) ∣ Nat.card (↥B) :=
      Subgroup.card_dvd_of_le inf_le_right
    have hdvd : Nat.card (↥(A ⊓ B)) ∣
        (Nat.card (↥A)).gcd (Nat.card (↥B)) := Nat.dvd_gcd hdvdA hdvdB
    have hdvd1 : Nat.card (↥(A ⊓ B)) ∣ 1 := by
      rwa [hcop.gcd_eq_one] at hdvd
    exact Nat.le_of_dvd (by norm_num : 0 < 1) hdvd1
  have hABbot : A ⊓ B = ⊥ := (Subgroup.card_le_one_iff_eq_bot (A ⊓ B)).mp hinf_card
  have hcommbot : ⁅A, B⁆ = ⊥ := by
    apply le_bot_iff.mp
    exact hABle.trans (le_of_eq hABbot)
  have hmap : (⁅A, B⁆).map F.subtype =
      ⁅piCoreOf F π, piCoreOf F πᶜ⁆ := by
    dsimp [A, B, piCoreOf]
    rw [Subgroup.map_commutator]
  rw [← hmap, hcommbot, Subgroup.map_bot]

/-- `O_π(F(H))` centralizes `O_{πᶜ}(F(H))`. -/
public theorem piCoreOf_centralizer_piCoreOf_compl
    {G : Type u} [Group G] [Finite G]
    (H : Subgroup G) (π : Set ℕ) :
    piCoreOf (fittingSubgroupOf H) π ≤
      Subgroup.centralizer ((piCoreOf (fittingSubgroupOf H) πᶜ : Subgroup G) : Set G) :=
  (Subgroup.commutator_eq_bot_iff_le_centralizer
    (H₁ := piCoreOf (fittingSubgroupOf H) π)
    (H₂ := piCoreOf (fittingSubgroupOf H) πᶜ)).1
      (piCoreOf_commutator_piCoreOf_compl_eq_bot H π)

/-- `O_{πᶜ}(F(H))` centralizes `O_π(F(H))`. -/
public theorem piCoreOf_compl_centralizer_piCoreOf
    {G : Type u} [Group G] [Finite G]
    (H : Subgroup G) (π : Set ℕ) :
    piCoreOf (fittingSubgroupOf H) πᶜ ≤
      Subgroup.centralizer ((piCoreOf (fittingSubgroupOf H) π : Subgroup G) : Set G) :=
  (Subgroup.le_centralizer_iff
    (H := piCoreOf (fittingSubgroupOf H) π)
    (K := piCoreOf (fittingSubgroupOf H) πᶜ)).1
      (piCoreOf_centralizer_piCoreOf_compl H π)

end CFSG.GorensteinWalter
