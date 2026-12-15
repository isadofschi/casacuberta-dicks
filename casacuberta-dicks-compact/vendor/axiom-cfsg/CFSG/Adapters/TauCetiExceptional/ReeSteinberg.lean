/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/ReeSteinberg.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.ReeVanish
public import CFSG.Assembly.Defs
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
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
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.Domain
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.HopfAlgebra.HopfIdeal.Basic
public import TauCeti.Algebra.Lie.G2.ShortRoot.IntegralToralClosure.Generation
public import TauCeti.Algebra.Lie.G2.ShortRoot.PrimeField.PointsFunctor
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.TensorProduct.Separation

public noncomputable section

namespace CFSG.TauCetiBridge.Ree

open TauCeti TauCeti.G2ShortRoot.PrimeField

variable (a : ℕ) (hv : (LieTypeIndex.reeG2 a).Valid)

noncomputable instance algebraZModThreeOf :
    Algebra (ZMod 3) (ReeG2LieIndex.of a hv).1.Closure :=
  ReeG2LieIndex.algebraZModThree (ReeG2LieIndex.of a hv)

theorem steinberg_rootSubgroupPoints (k : Fin 2 ⊕ Fin 2)
    (u : (ReeG2LieIndex.of a hv).1.Closure) :
    (ReeG2LieIndex.of a hv).steinberg (rootSubgroupPoints k _ (Multiplicative.ofAdd u)) =
      rootSubgroupPoints (specialIsogenyRootIndex k) _
        (Multiplicative.ofAdd (u ^ (3 ^ a * specialIsogenyExponent k))) := by
  let d := ReeG2LieIndex.of a hv
  have hyy : ∀ t, d.halfFrobenius (d.halfFrobenius (rootSubgroupPoints
      (specialIsogenyRootIndex k) d.1.Closure (Multiplicative.ofAdd t))) =
        rootSubgroupPoints (specialIsogenyRootIndex k) d.1.Closure
          (Multiplicative.ofAdd (t ^ d.1.characteristic)) := fun t => by
    refine (d.halfFrobenius_halfFrobenius _).trans ?_
    rw [ReeG2LieIndex.primeFrobenius_def, frobenius_rootSubgroupPoints, toAdd_ofAdd, pow_one]
    exact congrArg (fun n => rootSubgroupPoints (specialIsogenyRootIndex k) d.1.Closure
      (Multiplicative.ofAdd (t ^ n))) d.characteristic_eq_three.symm
  have h := d.toSuzukiReeIndex.pow_fieldExponent_apply_pow (τ := d.halfFrobenius)
    (x := fun t => rootSubgroupPoints k d.1.Closure (Multiplicative.ofAdd t))
    (y := fun t => rootSubgroupPoints (specialIsogenyRootIndex k) d.1.Closure
      (Multiplicative.ofAdd t))
    (c := specialIsogenyExponent k)
    (fun t => by
      rw [ReeG2LieIndex.halfFrobenius_def]
      exact specialIsogeny_rootSubgroupPoints k t) hyy u
  rw [ReeG2LieIndex.steinberg_def]
  refine h.trans ?_
  have he : d.1.characteristic ^ d.toSuzukiReeIndex.halfExponent = 3 ^ a := by
    rw [d.characteristic_eq_three]
    exact congrArg (3 ^ ·) (SuzukiReeIndex.halfExponent_reeG2 a hv)
  exact congrArg (fun n => rootSubgroupPoints (specialIsogenyRootIndex k) d.1.Closure
    (Multiplicative.ofAdd (u ^ (n * specialIsogenyExponent k)))) he

theorem steinberg_steinberg_eq_frobenius (g : (ReeG2LieIndex.of a hv).AmbientGroup) :
    (ReeG2LieIndex.of a hv).steinberg ((ReeG2LieIndex.of a hv).steinberg g) =
      G2ShortRoot.PrimeField.frobenius (2 * a + 1) _ g := by
  rw [ReeG2LieIndex.steinberg_steinberg, ReeG2LieIndex.frobenius_def]
  exact congrArg (fun n => G2ShortRoot.PrimeField.frobenius n _ g)
    (LieTypeIndex.fieldExponent_reeG2 a)

end CFSG.TauCetiBridge.Ree
