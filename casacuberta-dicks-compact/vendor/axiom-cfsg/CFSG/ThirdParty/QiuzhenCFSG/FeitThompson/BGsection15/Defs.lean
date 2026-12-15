/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection15/Defs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection8.theorem_8_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection9.Defs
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
import Mathlib.Algebra.Group.Subgroup.Order
import Mathlib.GroupTheory.Schreier

namespace CFSG
end CFSG
open CFSG

open scoped Pointwise

/-!
# Definitions from BG Section 15

This file records a statement-only scaffold for Section 15 of
`Local Analysis for the Odd Order Theorem`.
-/

section Notation

variable {G : Type*} [Group G] [Finite G]

/-- `H` is a Hall subgroup of `K`, with the set of primes inferred from `H`. -/
@[expose] public def CFSG.section15HallSubgroupOf
    (H K : Subgroup G) : Prop :=
  ∃ _hHK : H ≤ K, IsHallSubgroup (subgroupPrimeSet H) (H.subgroupOf K)

/-- A nilpotent normal Hall subgroup of `M`, viewed in the ambient group. -/
@[expose] public def CFSG.section15NilpotentNormalHallIn
    (H M : Subgroup G) : Prop :=
  ∃ _hHM : H ≤ M, (H.subgroupOf M).Normal ∧ Group.IsNilpotent H ∧
    IsHallSubgroup (subgroupPrimeSet H) (H.subgroupOf M)

/-- `MF` is the subgroup `M_F`: the largest nilpotent normal Hall subgroup of `M`. -/
@[expose] public def CFSG.section15MFSubgroup
    (M MF : Subgroup G) : Prop :=
  section15NilpotentNormalHallIn MF M ∧
    ∀ H : Subgroup G, section15NilpotentNormalHallIn H M → H ≤ MF

/-- The fixed Section 15 notation for `K` and `U`:
`K` is a Hall `κ(M)`-subgroup of `M`, `K` is complemented by `U M_σ`,
`K U` complements `M_σ` in `M`, and the fixed complement satisfies the
context used by Lemma 15.1.  The source statement that `U` complements
`K M_σ` is derived from these fixed-product facts when needed.  This is
deliberately weaker than the full
Proposition 14.2(a) package, which is only available when `κ(M)` is nonempty. -/
@[expose] public def CFSG.section15KUData
    (M K U : Subgroup G) : Prop :=
  section12HallSubgroupIn (section14KappaPrimes M) K M ∧
    section12ComplementIn M K (U ⊔ section10Msigma M) ∧
      section12ComplementIn M (section10Msigma M) (K ⊔ U) ∧
        section12HallSubgroupIn
          ((section14KappaPrimes M ∪ section10SigmaPrimes M)ᶜ) U M ∧
          section14ActsRegularlyOn K U ∧
            section10NormalIn (U ⊔ section10Msigma M) M ∧
              section10NormalIn U (K ⊔ U)

/-- The second derived subgroup `M''`, viewed in the ambient group. -/
@[expose] public def CFSG.section15SecondDerivedSubgroup
    (M : Subgroup G) : Subgroup G :=
  ambientDerivedSubgroup (ambientDerivedSubgroup M)

/-- The subgroup generated by all `C_U(x)` with `x ∈ M_σ#`. -/
@[expose] public def CFSG.section15GeneratedMsigmaCentralizers
    (M U : Subgroup G) : Subgroup G :=
  Subgroup.closure
    {u : G | ∃ x : G, x ∈ section10Msigma M ∧ x ≠ 1 ∧
      u ∈ elementCentralizerIn U x}

/-- The `σ(M)'`-core of the Fitting subgroup, `O_{σ(M)'}(F(M))`. -/
@[expose] public def CFSG.section15SigmaComplementFittingCore
    (M : Subgroup G) : Subgroup G :=
  piCoreIn (section10SigmaPrimes M)ᶜ (section8FittingSubgroup M)

/-- The ambient `p`-core of a subgroup. -/
@[expose] public def CFSG.section15PCoreIn
    (p : Nat.Primes) (H : Subgroup G) : Subgroup G := by
  letI : Fact p.val.Prime := ⟨p.property⟩
  exact (pCore p.val H).map H.subtype

/-- Two elements are conjugate by an element of a specified subgroup. -/
@[expose] public def CFSG.section15ConjugateInSubgroup
    (H : Subgroup G) (x y : G) : Prop :=
  ∃ h : G, h ∈ H ∧ y = h * x * h⁻¹

/-- The quotient `H/K` is abelian. -/
@[expose] public def CFSG.section15QuotientAbelian
    (H K : Subgroup G) : Prop :=
  ∃ _hKH : K ≤ H, ∃ _hNorm : (K.subgroupOf H).Normal,
    IsMulCommutative (H ⧸ K.subgroupOf H)

/-- The quotient `H/K` is isomorphic to the ambient subgroup `L`. -/
@[expose] public def CFSG.section15QuotientMulEquiv
    (H K L : Subgroup G) : Prop :=
  ∃ _hKH : K ≤ H, ∃ _hNorm : (K.subgroupOf H).Normal,
    Nonempty (H ⧸ K.subgroupOf H ≃* L)

/-- The exponent of `M/H` divides a specified natural number. -/
@[expose] public def CFSG.section15QuotientExponentDvd
    (H M : Subgroup G) (n : ℕ) : Prop :=
  ∃ _hHM : H ≤ M, ∃ _hNorm : (H.subgroupOf M).Normal,
    Monoid.exponent (M ⧸ H.subgroupOf M) ∣ n

/-- The order of `M/H` divides a specified natural number. -/
@[expose] public def CFSG.section15QuotientCardDvd
    (H M : Subgroup G) (n : ℕ) : Prop :=
  ∃ _hHM : H ≤ M, ∃ _hNorm : (H.subgroupOf M).Normal,
    Nat.card (M ⧸ H.subgroupOf M) ∣ n


/-- `C` is the pullback to `H` of the centralizer of the image of `A` in
`H/N`, viewed as an ambient subgroup of `G`. -/
@[expose] public def CFSG.section15QuotientCentralizerEquals
    (C H A N : Subgroup G) : Prop :=
  ∃ _hNH : N ≤ H, ∃ _hAH : A ≤ H, ∃ _hNorm : (N.subgroupOf H).Normal,
    C =
      ((Subgroup.centralizer
        (((A.subgroupOf H).map (QuotientGroup.mk' (N.subgroupOf H))) :
          Set (H ⧸ N.subgroupOf H))).comap
            (QuotientGroup.mk' (N.subgroupOf H))).map H.subtype

/-- The full chain of equalities and containments in Theorem 15.2(g). -/
@[expose] public def CFSG.section15Theorem15_2GConclusions
    (M K Q D : Subgroup G) : Prop :=
  let Q₀ := subgroupCentralizerIn Q D
  section15SecondDerivedSubgroup M =
      ambientDerivedSubgroup (section10Msigma M) ∧
    section15SecondDerivedSubgroup M ≤ section8FittingSubgroup M ∧
      section8FittingSubgroup M = Q ⊔ subgroupCentralizerIn M Q ∧
        section15QuotientCentralizerEquals
          (section8FittingSubgroup M) M Q Q₀ ∧
          section15QuotientCentralizerEquals
            (section8FittingSubgroup M) (section10Msigma M)
              (section14KStar M K) Q₀ ∧
            section8FittingSubgroup M < section10Msigma M ∧
              section10Msigma M = ambientDerivedSubgroup M

/-- The complement `D` of `Q` chosen in the proof of Theorem 15.2. -/
@[expose] public def CFSG.section15Theorem15_2ComplementData
    (M K Q D : Subgroup G) : Prop :=
  section10Msigma M = ambientDerivedSubgroup M ∧
    section12ComplementIn (section10Msigma M) Q D ∧
      Group.IsNilpotent D ∧ K ≤ Subgroup.normalizer (D : Set G)

/-- The three alternatives in Theorem 15.7(e). -/
@[expose] public def CFSG.section15Theorem15_7Alternatives
    (M H X : Subgroup G) : Prop :=
  (M ∈ section14MFamilyF G ∧ IsMulCommutative H ∧ groupRank H = 2) ∨
    (∃ p : Nat.Primes,
      p.val = Nat.card X ∧ p ∈ section10SigmaPrimes M \ section10BetaPrimes M ∧
        ¬ IsMulCommutative (section15PCoreIn p H) ∧
          IsCyclic (section10PPrimeCore p H) ∧
            ∀ q : Nat.Primes, q ∈ subgroupPrimeSet H →
              section15QuotientExponentDvd H M (q.val - 1)) ∨
      ∃ p : Nat.Primes,
        p.val = Nat.card X ∧ p ∈ section10SigmaPrimes M \ section10BetaPrimes M ∧
          IsCyclic (section10PPrimeCore p H) ∧
            Nat.card (section15PCoreIn p H) = p.val ^ 3 ∧
              ¬ IsMulCommutative (section15PCoreIn p H) ∧
                M ∈ section14MFamilyP1 G ∧
                  section15QuotientCardDvd H M (p.val + 1)

/-- The hypotheses denoted by "the situation of Corollary 14.12" in
Theorem 15.8. -/
@[expose] public def CFSG.section15Corollary14_12Situation
    (M H K Mstar U : Subgroup G) : Prop :=
  M ∈ section14MFamilyP2 G ∧
    section12HallSubgroupIn (section14KappaPrimes M) K M ∧
      section14Theorem14_7Data M K Mstar ∧
        section14Proposition14_2AData M K U ∧
          ∃ r : Nat.Primes, ∃ R : Sylow r.val U,
            r ∈ subgroupPrimeSet U ∧
              H ∈ section9MaximalSubgroupsContaining
                (Subgroup.normalizer (section10AmbientSylowSubgroup U R : Set G))

/-- The bundled conclusions of Corollary 15.9 for the suitable complement `E`. -/
@[expose] public def CFSG.section15Corollary15_9Conclusions
    (M N E : Subgroup G) (r : Nat.Primes) (xᵣ : G) : Prop :=
  section12ComplementToMsigma M E ∧
    M ∈ section14MFamilyF G ∧
      N ∈ section14MFamilyP2 G ∧
        IsCyclic E ∧
          (∃ K : Subgroup G, section14FrobeniusWithKernel M K) ∧
            r ∈ section12Tau2Primes N ∧
              subgroupNormalizerIn E (Subgroup.zpowers xᵣ : Set G) ≤ E ⊓ N ∧
                Nat.card (E ⊓ N : Subgroup G) = (ambientDerivedSubgroup N).relIndex N

end Notation
