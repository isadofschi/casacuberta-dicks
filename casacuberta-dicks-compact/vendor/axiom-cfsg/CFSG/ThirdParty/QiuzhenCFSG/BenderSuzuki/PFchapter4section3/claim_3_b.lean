/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/PFchapter4section3/claim_3_b.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter4section3.claim_3_a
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
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Finite
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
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

namespace CFSG
end CFSG
open CFSG

namespace CFSG.BenderSuzuki
namespace PFchapter4section3

/-! # Peterfalvi, Part II, Chapter IV, Section 3, Claim (3)(b) -/

/-- The final coordinate identification in Claim (3).  After `theta = 1`,
Peterfalvi's equation `(*)` reduces to `alpha² + beta² = 0`; injectivity of
the squaring map in a field gives `alpha = beta`. -/
public theorem claim_3_b
    {F : Type*} [Field F] [CharP F 2]
    (theta : F ≃+* F) (alpha beta X : F)
    (htheta : theta = 1)
    (hidentity :
      alpha ^ 2 + beta ^ 2 + beta * (X + theta X) = 0) :
    alpha = beta := by
  rw [htheta] at hidentity
  have hsq : alpha ^ 2 + beta ^ 2 = 0 := by
    simpa [CharTwo.add_self_eq_zero] using hidentity
  have hsum_sq : (alpha + beta) ^ 2 = 0 := by
    rw [CharTwo.add_sq, hsq]
  exact CharTwo.add_eq_zero.mp (eq_zero_of_pow_eq_zero hsum_sq)

/-- Cross-multiplication in the displayed fraction equation of Claim (3). -/
public theorem claim_3_rational_step
    {E : Type*} [Field E] [CharP E 2]
    (a b zeta : E) (ha : a ≠ 0) (hzeta : zeta ≠ 0)
    (hdena : a ^ 2 + zeta⁻¹ ≠ 0)
    (hdenb : b ^ 2 + zeta⁻¹ ≠ 0)
    (hratio :
      1 / (a ^ 2 + zeta⁻¹) =
        zeta * a⁻¹ ^ 2 / (b ^ 2 + zeta⁻¹)) :
    b ^ 2 = zeta + zeta⁻¹ + a⁻¹ ^ 2 := by
  have hcross := (div_eq_div_iff hdena hdenb).mp hratio
  field_simp [ha, hzeta] at hcross ⊢
  have htwo : a ^ 2 * (2 : E) = 0 := by
    have htwoE : (2 : E) = 0 := CharTwo.two_eq_zero
    rw [htwoE, mul_zero]
  linear_combination hcross - htwo

/-- Squaring the norm equation and substituting the preceding rational step
gives Peterfalvi's equation `(*)`. -/
public theorem claim_3_norm_step
    {F : Type*} [Field F] [CharP F 2]
    (theta : F ≃+* F) (alpha beta a b : F)
    (hnorm : b * theta b = alpha + a⁻¹ * theta a⁻¹)
    (hb_sq : b ^ 2 = beta + a⁻¹ ^ 2)
    (htheta_beta : theta beta = beta) :
    alpha ^ 2 + beta ^ 2 +
        beta * (a⁻¹ ^ 2 + theta (a⁻¹ ^ 2)) = 0 := by
  have heq :
      (beta + a⁻¹ ^ 2) * (beta + theta (a⁻¹ ^ 2)) =
        alpha ^ 2 + a⁻¹ ^ 2 * theta (a⁻¹ ^ 2) := by
    calc
      (beta + a⁻¹ ^ 2) * (beta + theta (a⁻¹ ^ 2)) =
          (beta + a⁻¹ ^ 2) * theta (beta + a⁻¹ ^ 2) := by
        rw [map_add, htheta_beta]
      _ = b ^ 2 * theta (b ^ 2) := by rw [hb_sq]
      _ = (b * theta b) ^ 2 := by rw [mul_pow, map_pow]
      _ = (alpha + a⁻¹ * theta a⁻¹) ^ 2 := by rw [hnorm]
      _ = alpha ^ 2 + a⁻¹ ^ 2 * theta (a⁻¹ ^ 2) := by
        rw [CharTwo.add_sq, mul_pow, map_pow]
  have heq' :
      (beta ^ 2 + beta * (a⁻¹ ^ 2 + theta (a⁻¹ ^ 2))) +
          a⁻¹ ^ 2 * theta (a⁻¹ ^ 2) =
        alpha ^ 2 + a⁻¹ ^ 2 * theta (a⁻¹ ^ 2) := by
    calc
      (beta ^ 2 + beta * (a⁻¹ ^ 2 + theta (a⁻¹ ^ 2))) +
          a⁻¹ ^ 2 * theta (a⁻¹ ^ 2) =
        (beta + a⁻¹ ^ 2) * (beta + theta (a⁻¹ ^ 2)) := by ring
      _ = _ := heq
  have hcore :
      beta ^ 2 + beta * (a⁻¹ ^ 2 + theta (a⁻¹ ^ 2)) = alpha ^ 2 :=
    add_right_cancel heq'
  calc
    alpha ^ 2 + beta ^ 2 + beta * (a⁻¹ ^ 2 + theta (a⁻¹ ^ 2)) =
        (beta ^ 2 + beta * (a⁻¹ ^ 2 + theta (a⁻¹ ^ 2))) +
          beta ^ 2 + beta * (a⁻¹ ^ 2 + theta (a⁻¹ ^ 2)) := by rw [hcore]
    _ = (beta ^ 2 + beta ^ 2) +
        (beta * (a⁻¹ ^ 2 + theta (a⁻¹ ^ 2)) +
          beta * (a⁻¹ ^ 2 + theta (a⁻¹ ^ 2))) := by ring
    _ = 0 := by rw [CharTwo.add_self_eq_zero, CharTwo.add_self_eq_zero, add_zero]


end PFchapter4section3
end CFSG.BenderSuzuki
