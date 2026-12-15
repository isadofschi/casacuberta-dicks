/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/Lemma23Core.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem4_1
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.MinimalCounterexample
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma23IIHelpers
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SolvableDimension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Commute.Units
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.Defs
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
public import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Algebra.Module.Defs
public import Mathlib.Algebra.Module.Equiv.Defs
public import Mathlib.Algebra.Module.LinearMap.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Algebra.Module.Submodule.Lattice
public import Mathlib.Algebra.Module.Submodule.Range
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.Algebra.Ring.Defs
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
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Galois.Basic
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
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.Support
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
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
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dimension.FreeAndStrongRankCondition
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Disjoint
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
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PrincipalIdealDomain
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
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Section 2 lemma 2.3 applications below the wrapper

The paper's Lemma 2.3 is cited wholesale from Bender [1, §1.6/7] ("On groups
with abelian Sylow 2-subgroups", Math. Z. 117 (1970), 164–176;
`books/bender-abelian-sylow2.pdf`).  This module sits BELOW
`GorensteinWalter.Section2.Basic` and holds the provable applications of the
[1]-statements that the per-theorem modules (`Lemma24`, `Lemma25`, `Lemma27`,
`Lemma28`, `Theorem26`, `Theorem210`) need — it was extracted from the
old `Section2/Lemma23.lean` (which imports `Basic`, making its helpers
unreachable from the per-theorem modules without a landing cycle).

Content:

* `lemma_2_3_ii_inverts_of_core_disjoint` — a legacy odd-core inversion
  utility (`oddCore_inversion_of_disjoint`), retained for callers that
  genuinely use `O_{2ᶜ}(M)`;
* `lemma_2_3_equalityAlternative_of_Fstar_contained` — the equality
  alternative of Lemma 2.3(iii) from [1, 1.6];
* `lemma_2_3_ii_coreDisjoint_prime_of_Fstar_le` — the first conjunct of
  Lemma 2.3(ii) for primes outside `π(F(Ĥ))` from [1, 1.7(i)], given
  `F*(Ĥ) ≤ M`;
* `lemma_2_3_ii_coreDisjoint_prime_of_controlCore` — the same from the
  control-core bridge.

These odd-core statements are not the paper's Lemma 2.3(ii).  The corrected
owner `Section2/Lemma23II.lean` formalizes
`F_{πᶜ}(M) = O_{πᶜ}(F(M))` for `π = π(F(Ĥ))` and proves it directly
from Bender 1.7(i).
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-! ## Legacy odd-core inversion utility

Given the first conjunct (`F₂'(M) ∩ Ĥ = 1`), the inversion conclusion follows
from Fact 1.5(ii): `D := O₂'(M)` is a `2'`-group acted on by the involution
`t` (`D ⊴ M` and `t ∈ M`), and its `t`-fixed part is trivial because
`C_D(t) = D ∩ C_G(t) = D ∩ H ≤ D ∩ Ĥ = 1` (the setup gives
`H = C_G(t) ≤ Ĥ`).  Fact 1.5(ii) then decomposes every `x ∈ D` uniquely as
`x = c · i` with `c` fixed by `t` and `i` inverted by `t`; the fixed part is
trivial, so `x` itself is inverted by `t`.
-/

/-- If the odd core of `M` avoids `Ĥ`, then `t` inverts it whenever
`t ∈ M`.  This valid specialization is retained for independent callers;
it is not the source-corrected `lemma_2_3_ii`. -/
public theorem lemma_2_3_ii_inverts_of_core_disjoint
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (M : Subgroup G)
    (hcore : oddCoreOf M ⊓ c.Hhat = ⊥) :
    c.t ∈ M → ∀ x : G, x ∈ (oddCoreOf M : Set G) → c.t * x * c.t⁻¹ = x⁻¹ := by
  exact oddCore_inversion_of_disjoint c M hcore

/-! ## Lemma 2.3(iii): the equality alternative via Bender [1, 1.6]

The paper's Lemma 2.3(iii) ("if we also have `M ↝ Ĥ`, then `Ĥ = M` unless
`F*(Ĥ)` and `F*(M)` are p-groups") is [1, 1.6] applied to the maximal pair
`(A, M)`: "Let A and B be different maximal subgroups of a simple group G
such that `F*(A) ⊆ B` and `F*(B) ⊆ A`.  Then `F*(A)` and `F*(B)` are
p-groups (for the same prime p)".  The relation-level bridge from the two
`NormalizerControlledBy` hypotheses is the control-core route of
`GorensteinWalter/Section2/ControlCore.lean` (the direct containment
bridge is false in general — see the module header); the containments are
therefore explicit hypotheses below, making this theorem a stronger
corollary of `lemma_2_3_of_controlCore`.  The `A = M` branch
is discharged first (repo protocol: prune easy branches early).
-/

/-- Lemma 2.3(iii) of Bender (p. 219), i.e. [1, 1.6], from the two
containments: if the generalized Fitting subgroups of the two maximal
subgroups `A`, `M` are mutually contained (`F*(A) ≤ M`, `F*(M) ≤ A`), then
either `A = M` or `F*(A)` and `F*(M)` are p-groups for one common prime
`p`.  The `NormalizerControlledBy` hypotheses are carried over from
`lemma_2_3` in `Section2/Basic.lean`; the paper's bridge from them to the
two containments is the control-core route of `Section2/ControlCore.lean`
(the direct containment is false in general: S₄ counterexample), so this
theorem is the stronger-containment form of
`lemma_2_3_of_controlCore` — see the module header and
`node_graph/section2/lemma_2_3.md`. -/
public theorem lemma_2_3_equalityAlternative_of_Fstar_contained
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    {A M : Subgroup G}
    (hA : IsCoatom A) (hM : IsCoatom M)
    (_hAM : NormalizerControlledBy A M) (_hMA : NormalizerControlledBy M A)
    (hFAM : generalizedFittingSubgroupOf A ≤ M)
    (hFMA : generalizedFittingSubgroupOf M ≤ A) :
    A = M ∨
      ∃ p : ℕ, p.Prime ∧
        IsPGroup p (generalizedFittingSubgroupOf A) ∧
          IsPGroup p (generalizedFittingSubgroupOf M) := by
  by_cases h : A = M
  · exact Or.inl h
  · exact Or.inr (bender1970_1_6_maximalSubgroups_pGroups
      (minimalCounterexample_isSimple hmin) A M hA hM h hFAM hFMA)

/-! ## Prime-wise Bender 1.7(i) consequences

For every prime outside `π(F(Ĥ))`, [1, 1.7(i)] — "O_q(B) ∩ A = 1 for
`q ∈ π(F(A))'`" — applies with `A := Ĥ`, `B := M`, and the subnormal
subgroup `S := F*(Ĥ)` of `F*(Ĥ)` (the centralizer condition
`C_{F*(Ĥ)}(S) ≤ S` is then trivially `Z(F*(Ĥ)) ≤ F*(Ĥ)`), giving
`O_q(M) ∩ Ĥ = 1` for every prime `q ∉ π(F(Ĥ))`.  The hypotheses needed:
`G` simple (from `hmin` via `minimalCounterexample_isSimple`), `Ĥ` maximal
(from the setup), and the bridge `F*(Ĥ) ≤ M` (an explicit hypothesis — not
derivable from `NormalizerControlledBy`, see the module header).  The
corrected Lemma 2.3(ii) uses only the primes outside `π(F(Ĥ))`,
because its subgroup is `O_{πᶜ}(F(M))`.
-/

/-- Prime-wise Bender 1.7(i), for primes outside `π(F(Ĥ))`: given
`F*(Ĥ) ≤ M` (the explicit-containment bridge), every `q`-core of `M`
with `q ∉ π(F(Ĥ))` avoids `Ĥ` — i.e. `O_q(M) ∩ Ĥ = 1` — by Bender [1,
1.7(i)] applied with `A := Ĥ`, `B := M`, `S := F*(Ĥ)`.  The control-core analogue
(`lemma_2_3_ii_coreDisjoint_prime_of_controlCore` below) consumes the
bridge output `ControlCore c.Hhat M` instead of the containment. -/
public theorem lemma_2_3_ii_coreDisjoint_prime_of_Fstar_le
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (M : Subgroup G)
    (hFstar : generalizedFittingSubgroupOf c.Hhat ≤ M) :
    ∀ q : ℕ, q.Prime → q ∉ primesOfOrder (fittingSubgroupOf c.Hhat) →
      qCoreOf M q ⊓ c.Hhat = ⊥ := by
  intro q hq hqπ
  have hSsub : ((generalizedFittingSubgroupOf c.Hhat).subgroupOf
      (generalizedFittingSubgroupOf c.Hhat)).IsSubnormal := by
    rw [Subgroup.subgroupOf_self]
    exact Subgroup.IsSubnormal.top
  have hCS : generalizedFittingSubgroupOf c.Hhat ⊓
      Subgroup.centralizer ((generalizedFittingSubgroupOf c.Hhat : Set G)) ≤
        generalizedFittingSubgroupOf c.Hhat := by
    intro x hx
    exact hx.1
  exact bender1970_1_7_i_oddCoreDisjoint (minimalCounterexample_isSimple hmin)
    c.Hhat c.Hhat_maximal (generalizedFittingSubgroupOf c.Hhat) le_rfl hSsub hCS
    hFstar q hq hqπ

/-- Prime-wise Bender 1.7(i), for primes outside `π(F(Ĥ))`, from the
control-core bridge: given `ControlCore c.Hhat M` (the hypothesis shape of
[1, 1.7] produced by the bridge in `Section2/ControlCore.lean`), every
`q`-core of `M` with `q ∉ π(F(Ĥ))` avoids `Ĥ` — i.e. `O_q(M) ∩ Ĥ = 1` — by
Bender [1, 1.7(i)] applied with `A := Ĥ`, `B := M`, and the control-core
witness as `S`.  This is the control-core analogue of
`lemma_2_3_ii_coreDisjoint_prime_of_Fstar_le`. -/
public theorem lemma_2_3_ii_coreDisjoint_prime_of_controlCore
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (M : Subgroup G)
    (hC : ControlCore c.Hhat M) :
    ∀ q : ℕ, q.Prime → q ∉ primesOfOrder (fittingSubgroupOf c.Hhat) →
      qCoreOf M q ⊓ c.Hhat = ⊥ := by
  rcases hC with ⟨S, _hSne, hSF, hSB, hSsub, hCS⟩
  exact bender1970_1_7_i_oddCoreDisjoint (minimalCounterexample_isSimple hmin)
    c.Hhat c.Hhat_maximal S hSF hSsub hCS hSB

end CFSG.GorensteinWalter
