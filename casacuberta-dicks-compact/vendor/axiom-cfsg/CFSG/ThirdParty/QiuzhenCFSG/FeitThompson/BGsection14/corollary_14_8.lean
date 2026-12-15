/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection14/corollary_14_8.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `map_derivedSeries_*` → `Subgroup.map_derivedSeries_*` (ambiguous with the deprecated root aliases).
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.lemma_11_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.theorem_11_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.lemma_14_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.proposition_14_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.MinCE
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
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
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
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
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
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms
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

namespace CFSG
end CFSG
open CFSG

open scoped Pointwise

/-! # Corollary 14 8 from BG Section 14 -/

section Section14

variable {G : Type*} [Group G] [Finite G] [IsMinCE G]

omit [Finite G] [IsMinCE G] in
public theorem CFSG.section14_subgroupPrimeSet_conjBy
    (M : Subgroup G) (a : G) :
    subgroupPrimeSet (M.conjBy a) = subgroupPrimeSet M := by
  ext p
  rw [subgroupPrimeSet, subgroupPrimeSet]
  simp [section14_card_conjBy (G := G) M a]

omit [IsMinCE G] in
public theorem CFSG.section14_primeRank_conjBy_eq
    (M : Subgroup G) (q : ℕ) (a : G) :
    primeRank q (M.conjBy a) = primeRank q M := by
  let e : M ≃* M.conjBy a := (MulAut.conj a).subgroupMap M
  exact le_antisymm
    (section14_primeRank_le_of_equiv (q := q) e)
    (section14_primeRank_le_of_equiv (q := q) e.symm)

omit [Finite G] [IsMinCE G] in
private theorem CFSG.section14_derived_card_conjBy
    (M : Subgroup G) (a : G) :
    Nat.card (derivedSubgroup (M.conjBy a)) = Nat.card (derivedSubgroup M) := by
  let e : M ≃* M.conjBy a := (MulAut.conj a).subgroupMap M
  have hmap :
      (derivedSubgroup M).map e.toMonoidHom = derivedSubgroup (M.conjBy a) := by
    change (Subgroup.derivedSeries M 1).map e.toMonoidHom = Subgroup.derivedSeries (M.conjBy a) 1
    exact Subgroup.map_derivedSeries_eq (f := e.toMonoidHom) e.surjective 1
  calc
    Nat.card (derivedSubgroup (M.conjBy a)) =
        Nat.card ((derivedSubgroup M).map e.toMonoidHom) := by
          rw [← hmap]
    _ = Nat.card (derivedSubgroup M) :=
      Subgroup.card_map_of_injective e.injective

omit [IsMinCE G] in
private theorem CFSG.section14_tau1Primes_conjBy
    (M : Subgroup G) (a : G) :
    section12Tau1Primes (M.conjBy a) = section12Tau1Primes M := by
  ext p
  constructor <;> intro hp
  · rw [section12Tau1Primes] at hp ⊢
    refine ⟨?_, ?_, ?_⟩
    · intro hpσ
      exact hp.1 (section14_sigma_mem_conjBy (L := M) hpσ a)
    · intro hpder
      have hpder' : p ∈ subgroupPrimeSet (derivedSubgroup (M.conjBy a)) := by
        rw [subgroupPrimeSet]
        rw [section14_derived_card_conjBy (G := G) M a]
        simpa [subgroupPrimeSet] using hpder
      exact hp.2.1 hpder'
    · simpa [section14_primeRank_conjBy_eq (G := G) M p.val a] using hp.2.2
  · rw [section12Tau1Primes] at hp ⊢
    refine ⟨?_, ?_, ?_⟩
    · intro hpσ
      have hpBack := section14_sigma_mem_conjBy (L := M.conjBy a) hpσ a⁻¹
      exact hp.1 (by simpa [section11_conjBy_inv] using hpBack)
    · intro hpder
      have hpder' : p ∈ subgroupPrimeSet (derivedSubgroup M) := by
        rw [subgroupPrimeSet] at hpder ⊢
        rw [section14_derived_card_conjBy (G := G) M a] at hpder
        exact hpder
      exact hp.2.1 hpder'
    · simpa [section14_primeRank_conjBy_eq (G := G) M p.val a] using hp.2.2

omit [IsMinCE G] in
private theorem CFSG.section14_tau3Primes_conjBy
    (M : Subgroup G) (a : G) :
    section12Tau3Primes (M.conjBy a) = section12Tau3Primes M := by
  ext p
  constructor <;> intro hp
  · rw [section12Tau3Primes] at hp ⊢
    refine ⟨?_, ?_, ?_⟩
    · intro hpσ
      exact hp.1 (section14_sigma_mem_conjBy (L := M) hpσ a)
    · rw [subgroupPrimeSet]
      rw [← section14_derived_card_conjBy (G := G) M a]
      simpa [subgroupPrimeSet] using hp.2.1
    · simpa [section14_primeRank_conjBy_eq (G := G) M p.val a] using hp.2.2
  · rw [section12Tau3Primes] at hp ⊢
    refine ⟨?_, ?_, ?_⟩
    · intro hpσ
      have hpBack := section14_sigma_mem_conjBy (L := M.conjBy a) hpσ a⁻¹
      exact hp.1 (by simpa [section11_conjBy_inv] using hpBack)
    · rw [subgroupPrimeSet]
      rw [section14_derived_card_conjBy (G := G) M a]
      simpa [subgroupPrimeSet] using hp.2.1
    · simpa [section14_primeRank_conjBy_eq (G := G) M p.val a] using hp.2.2

omit [IsMinCE G] in
public theorem CFSG.section14_tau2Primes_conjBy
    (M : Subgroup G) (a : G) :
    section12Tau2Primes (M.conjBy a) = section12Tau2Primes M := by
  ext p
  constructor <;> intro hp
  · rw [section12Tau2Primes] at hp ⊢
    refine ⟨?_, ?_⟩
    · intro hpσ
      exact hp.1 (section14_sigma_mem_conjBy (L := M) hpσ a)
    · simpa [section14_primeRank_conjBy_eq (G := G) M p.val a] using hp.2
  · rw [section12Tau2Primes] at hp ⊢
    refine ⟨?_, ?_⟩
    · intro hpσ
      have hpBack := section14_sigma_mem_conjBy (L := M.conjBy a) hpσ a⁻¹
      exact hp.1 (by simpa [section11_conjBy_inv] using hpBack)
    · simpa [section14_primeRank_conjBy_eq (G := G) M p.val a] using hp.2

omit [Finite G] [IsMinCE G] in
public theorem CFSG.section14_primeOrderSubgroupsIn_conjBy
    {M X : Subgroup G} {p : Nat.Primes}
    (a : G) (hX : X ∈ section10PrimeOrderSubgroupsIn p M) :
    X.conjBy a ∈ section10PrimeOrderSubgroupsIn p (M.conjBy a) := by
  refine ⟨Subgroup.map_mono hX.1, ?_⟩
  simpa [section14_card_conjBy (G := G) X a] using hX.2

omit [IsMinCE G] in
private theorem CFSG.section14_mem_kappaPrimes_conjBy
    {M : Subgroup G} {p : Nat.Primes}
    (a : G) (hp : p ∈ section14KappaPrimes M) :
    p ∈ section14KappaPrimes (M.conjBy a) := by
  rcases hp with ⟨hpτ, P, hP, hC⟩
  refine ⟨?_, P.conjBy a, section14_primeOrderSubgroupsIn_conjBy (G := G) a hP, ?_⟩
  · rcases hpτ with hpτ1 | hpτ3
    · exact Or.inl <| by
        simpa [section14_tau1Primes_conjBy (G := G) M a] using hpτ1
    · exact Or.inr <| by
        simpa [section14_tau3Primes_conjBy (G := G) M a] using hpτ3
  · simpa [section14_msigma_conjBy (G := G) M a] using
      (section11_subgroupCentralizerIn_conjBy_ne_bot
        (R := section10Msigma M) (X := P) (g := a) hC)

omit [IsMinCE G] in
public theorem CFSG.section14_kappaPrimes_conjBy
    (M : Subgroup G) (a : G) :
    section14KappaPrimes (M.conjBy a) = section14KappaPrimes M := by
  ext p
  constructor
  · intro hp
    have hp' :=
      section14_mem_kappaPrimes_conjBy
        (G := G) (M := M.conjBy a) (p := p) a⁻¹ hp
    simpa [section11_conjBy_inv] using hp'
  · intro hp
    exact section14_mem_kappaPrimes_conjBy (G := G) (M := M) (p := p) a hp

omit [IsMinCE G] in
public theorem CFSG.section14_mem_P_conjBy
    {M : Subgroup G}
    (a : G) (hM : M ∈ section14MFamilyP G) :
    M.conjBy a ∈ section14MFamilyP G := by
  rcases hM with ⟨hMmax, hp⟩
  rcases hp with ⟨p, hp⟩
  exact ⟨section14_maximal_conjBy (G := G) hMmax a,
    ⟨p, section14_mem_kappaPrimes_conjBy (G := G) (M := M) (p := p) a hp⟩⟩


omit [IsMinCE G] in
private theorem CFSG.section14_mem_P2_conjBy
    {M : Subgroup G}
    (a : G) (hM : M ∈ section14MFamilyP2 G) :
    M.conjBy a ∈ section14MFamilyP2 G := by
  refine ⟨section14_mem_P_conjBy (G := G) (M := M) a hM.1, ?_⟩
  intro hEq
  apply hM.2
  calc
    section14KappaPrimes M = section14KappaPrimes (M.conjBy a) := by
      symm
      exact section14_kappaPrimes_conjBy (G := G) M a
    _ = subgroupPrimeSet (M.conjBy a) \ section10SigmaPrimes (M.conjBy a) := hEq
    _ = subgroupPrimeSet M \ section10SigmaPrimes M := by
      rw [section14_subgroupPrimeSet_conjBy (G := G) M a,
        section14_sigmaPrimes_conjBy (G := G) M a]

omit [IsMinCE G] in
public theorem CFSG.section14_mem_P2_of_conjugate
    {H M : Subgroup G}
    (hHM : section14ConjugateSubgroups H M)
    (hM : M ∈ section14MFamilyP2 G) :
    H ∈ section14MFamilyP2 G := by
  rcases hHM with ⟨a, rfl⟩
  exact section14_mem_P2_conjBy (G := G) (M := M) a hM


end Section14
