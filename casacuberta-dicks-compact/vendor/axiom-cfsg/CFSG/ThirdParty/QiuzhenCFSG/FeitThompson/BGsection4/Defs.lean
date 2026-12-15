/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection4/Defs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GeneratorRank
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
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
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

import Mathlib.Data.Nat.Choose.Dvd
import Mathlib.GroupTheory.IndexNormal
import Mathlib.GroupTheory.Schreier
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card

namespace CFSG
end CFSG
open CFSG

/-! # Definitions from BG Section 4 -/

section Main

open scoped FixedPoints

/-- The `q`-rank of a finite group: the maximal generator rank of an abelian `q`-subgroup. -/
@[expose] public noncomputable def CFSG.primeRank (q : ℕ) (G : Type*) [Group G] : ℕ :=
  sSup { n : ℕ | ∃ A : Subgroup G, IsPGroup q A ∧ IsMulCommutative A ∧ n ≤ generatorRank A }

/-- The rank of a finite group: the maximal `q`-rank over primes `q`. -/
@[expose] public noncomputable def CFSG.groupRank (G : Type*) [Group G] : ℕ :=
  sSup { n : ℕ | ∃ q : ℕ, Nat.Prime q ∧ n ≤ primeRank q G }

/-- The subgroup `mho^n(R)` generated by the `p^n`-th powers in `R`. -/
@[expose] public def CFSG.mho (p n : ℕ) (R : Type*) [Group R] : Subgroup R :=
  Subgroup.closure (Set.range fun x : R => x ^ (p ^ n))

/-- The set `𝒜(R)` of normal self-centralizing subgroups of `R`. -/
@[expose] public def CFSG.selfCentralizingAbelianSubgroups (R : Type*) [Group R] : Set (Subgroup R) :=
  { A : Subgroup R | A.Normal ∧ Subgroup.centralizer (A : Set R) = A }

/-- The set `𝒜_n(R)` of members of `𝒜(R)` with generator rank at least `n`. -/
@[expose] public def CFSG.selfCentralizingAbelianSubgroupsAtLeast (R : Type*) [Group R]
    (n : ℕ) : Set (Subgroup R) :=
  { A : Subgroup R | A ∈ selfCentralizingAbelianSubgroups R ∧ n ≤ generatorRank A }


/-- An internal direct product decomposition of `G` into `H` and `K`. -/
@[expose] public def CFSG.IsInternalDirectProduct {G : Type*} [Group G] (H K : Subgroup G) : Prop :=
  H.IsComplement' K ∧ ⁅H, K⁆ = ⊥

/-- An internal central product decomposition of `G` into `H` and `K`. -/
@[expose] public def CFSG.IsCentralProduct {G : Type*} [Group G] (H K : Subgroup G) : Prop :=
  H.Normal ∧ K.Normal ∧ ⁅H, K⁆ = ⊥ ∧ H ⊔ K = ⊤

/-- `p` is the largest prime divisor of `n`. -/
@[expose] public def CFSG.IsLargestPrimeDivisor (p n : ℕ) : Prop :=
  Nat.Prime p ∧ p ∣ n ∧ ∀ q : ℕ, Nat.Prime q → q ∣ n → q ≤ p

/-- `p` is the smallest prime divisor of `n`. -/
@[expose] public def CFSG.IsSmallestPrimeDivisor (p n : ℕ) : Prop :=
  Nat.Prime p ∧ p ∣ n ∧ ∀ q : ℕ, Nat.Prime q → q ∣ n → p ≤ q

namespace CFSG.ChiefFactor

/-- A chief factor is a `p`-factor if its quotient has `p`-power order. -/
@[expose] public def IsPFactor {G : Type*} [Group G] (p : ℕ) (cf : ChiefFactor G) : Prop := by
  letI : (cf.V.subgroupOf cf.U).Normal :=
    Subgroup.Normal.subgroupOf (G := G) (hH := cf.isChief.normal_K) cf.U
  exact IsPGroup p (cf.U ⧸ cf.V.subgroupOf cf.U)

end CFSG.ChiefFactor

/- A characteristic series whose successive factors are isomorphic to Sylow subgroups of `G`
in increasing prime order. -/
@[expose] public def CFSG.HasOrderedCharacteristicSylowSeries (G : Type*) [Group G] [Finite G] : Prop :=
  ∃ (n : ℕ) (series : Fin (n + 1) → Subgroup G) (primes : Fin n → ℕ),
    series 0 = ⊤ ∧ series (Fin.last n) = ⊥ ∧
    (∀ i, (series i).Characteristic) ∧
    StrictMono primes ∧
    (∀ i : Fin n,
      series i.succ ≤ series i.castSucc ∧
        ∃ (_ : Fact (primes i).Prime) (P : Sylow (primes i) G)
          (_ : ((series i.succ).subgroupOf (series i.castSucc)).Normal),
          Nonempty
            ((series i.castSucc ⧸ (series i.succ).subgroupOf (series i.castSucc)) ≃*
              ↥(P : Subgroup G)))

end Main
