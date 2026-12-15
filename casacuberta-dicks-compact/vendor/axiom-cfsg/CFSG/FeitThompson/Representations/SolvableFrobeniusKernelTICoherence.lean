/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/SolvableFrobeniusKernelTICoherence.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
import CFSG.FeitThompson.Local.SolvableFrobeniusKernelNilpotent
import CFSG.FeitThompson.Local.SupportingFrobeniusComplementShape
public import CFSG.FeitThompson.Representations.AbelianFrobeniusKernelTICoherence
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PGroupFrobeniusTISibleyCoherence
public import CFSG.FeitThompson.Representations.SibleyNilpotentFrobeniusCoherence
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.Atoms
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

namespace SibleySolvableCoherence

open _root_.Subgroup

variable {G : Type*} [Group G] {L H E : Subgroup G}

theorem natCard_eq_relIndex (hHL : H ≤ L) (hEL : E ≤ L)
    (hnormH : L ≤ normalizer (H : Set G)) (hsup : H ⊔ E = L) (hinf : H ⊓ E = ⊥) :
    Nat.card ↥E = H.relIndex L := by
  have hcompl := SibleyPGroupCoherence.isComplement'_subgroupOf hHL hEL hnormH hsup hinf
  rw [Subgroup.relIndex, hcompl.symm.index_eq_card,
    Nat.card_congr (subgroupOfEquivOfLe hEL).toEquiv]

theorem isNilpotent_of_isSolvable [Finite G] [Group.IsSolvable ↥H] (hHL : H ≤ L) (hEL : E ≤ L)
    (hnormH : L ≤ normalizer (H : Set G)) (hsup : H ⊔ E = L) (hinf : H ⊓ E = ⊥) (hEbot : E ≠ ⊥)
    (hCfree : ∀ u ∈ E, u ≠ 1 → H ⊓ centralizer ({u} : Set G) = ⊥) :
    Group.IsNilpotent ↥H := by
  have _ : (H.subgroupOf L).Normal := (Subgroup.normal_subgroupOf_iff_le_normalizer hHL).2 hnormH
  have _ : Group.IsSolvable ↥(H.subgroupOf L) :=
    Group.isSolvable_of_isSolvable_injective (f := (subgroupOfEquivOfLe hHL).toMonoidHom)
      (by simpa using (subgroupOfEquivOfLe hHL).injective)
  have hcompl := SibleyPGroupCoherence.isComplement'_subgroupOf hHL hEL hnormH hsup hinf
  have hnilOf : Group.IsNilpotent ↥(H.subgroupOf L) :=
    isNilpotent_of_isSolvable_of_inf_centralizer_eq_bot (disjoint_iff.1 hcompl.disjoint)
      (SibleyNilpotentCoherence.subgroupOf_ne_bot hEL hEbot) (free_subgroupOf hHL hCfree)
  exact (Group.isNilpotent_congr (subgroupOfEquivOfLe hHL)).1 hnilOf

variable [Fintype G] [Fintype ↥L]

theorem isCoherent_indFam_nonprincipalIrr [Group.IsSolvable ↥H]
    (hLodd : Odd (Nat.card ↥L)) (hHL : H ≤ L) (hEL : E ≤ L)
    (hnormH : L ≤ normalizer (H : Set G)) (hsup : H ⊔ E = L) (hinf : H ⊓ E = ⊥)
    (hHbot : H ≠ ⊥) (hEbot : E ≠ ⊥)
    (hCfree : ∀ u ∈ E, u ≠ 1 → H ⊓ centralizer ({u} : Set G) = ⊥)
    (hstab : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((H : Set G) \ {1}) = (H : Set G) \ {1} ↔ g ∈ L)
    (hTIor : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((H : Set G) \ {1}) = (H : Set G) \ {1} ∨
      (fun x => g⁻¹ * x * g) '' ((H : Set G) \ {1}) ∩ ((H : Set G) \ {1}) = ∅)
    (τ : charSpanZero (indFam (H.subgroupOf L) (nonprincipalIrr ↥(H.subgroupOf L))) →+
      virtualChars G)
    (hτ : ∀ f, (τ f : G → ℂ) = indClassFun L (f : ↥L → ℂ)) :
    IsCoherent (indFam (H.subgroupOf L) (nonprincipalIrr ↥(H.subgroupOf L))) τ :=
  have : Group.IsNilpotent ↥H :=
    isNilpotent_of_isSolvable hHL hEL hnormH hsup hinf hEbot hCfree
  SibleyNilpotentCoherence.isCoherent_indFam_nonprincipalIrr (E := E) hLodd hHL hEL hnormH hsup
    hinf hHbot hEbot hCfree hstab hTIor τ hτ

theorem isCoherent_indCharSpanZeroHom [Group.IsSolvable ↥H]
    (hLodd : Odd (Nat.card ↥L)) (hHL : H ≤ L) (hEL : E ≤ L)
    (hnormH : L ≤ normalizer (H : Set G)) (hsup : H ⊔ E = L) (hinf : H ⊓ E = ⊥)
    (hHbot : H ≠ ⊥) (hEbot : E ≠ ⊥)
    (hCfree : ∀ u ∈ E, u ≠ 1 → H ⊓ centralizer ({u} : Set G) = ⊥)
    (hstab : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((H : Set G) \ {1}) = (H : Set G) \ {1} ↔ g ∈ L)
    (hTIor : ∀ g : G, (fun x => g⁻¹ * x * g) '' ((H : Set G) \ {1}) = (H : Set G) \ {1} ∨
      (fun x => g⁻¹ * x * g) '' ((H : Set G) \ {1}) ∩ ((H : Set G) \ {1}) = ∅) :
    IsCoherent (indFam (H.subgroupOf L) (nonprincipalIrr ↥(H.subgroupOf L)))
      ((SibleyNilpotentCoherence.isTIWithNormalizer_sdiff hHbot hstab hTIor).indCharSpanZeroHom
        (SibleyNilpotentCoherence.charSpanZero_le_dadeZDomain_sdiff (E := E) hHL hEL hnormH hsup
          hinf hHbot hCfree)) :=
  isCoherent_indFam_nonprincipalIrr (E := E) hLodd hHL hEL hnormH hsup hinf hHbot hEbot hCfree
    hstab hTIor _ (IsTIWithNormalizer.coe_indCharSpanZeroHom _ _)

end SibleySolvableCoherence

end CFSG.FeitThompson

end
