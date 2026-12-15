/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Ree/Thompson2/Alg/Defs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.Walter.Ree.T2Interface
public import CFSG.Walter.Ree.ThompsonN
public import CFSG.Walter.ReeOrder.Ward.Defs
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Ring.Aut
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar

public section

namespace CFSG.Walter.Ree.T2.Alg

variable {k : Type} [Field k]

@[expose] def FE1C (a : ℕ) (S : k → k × k × k) : Prop :=
  ∀ x : k, x + 1 ≠ 0 →
    S x = ((S ((1 - x) / (1 + x))).1 * ((x + 1) ^ a)⁻¹,
      (S ((1 - x) / (1 + x))).2.1 * ((x + 1) ^ 2)⁻¹ - (x + 1)⁻¹,
      (S ((1 - x) / (1 + x))).2.2 * ((x + 1) ^ (a + 2))⁻¹)

@[expose] def FE2C (σ : k ≃+* k) (d : k) (S : k → k × k × k) : Prop :=
  ∀ x : k, x - 1 ≠ 0 →
    S x = (-(S ((x + 1) / (x - 1))).1 - 1,
      (S ((x + 1) / (x - 1))).2.1 + (S ((x + 1) / (x - 1))).1 - σ (S ((x + 1) / (x - 1))).1,
      1 - d - (S ((x + 1) / (x - 1))).2.2 - (S ((x + 1) / (x - 1))).2.1 -
        σ (S ((x + 1) / (x - 1))).1 - (S ((x + 1) / (x - 1))).1 +
          (S ((x + 1) / (x - 1))).1 ^ 2)

@[expose] def GF3C (d : k) (S : k → k × k × k) : Prop :=
  S (-1) = (0, -1, 1) ∧ S 0 = (-1, -1, 1 - d) ∧ S 1 = (-1, 0, 1 - d)

@[expose] def T81C1 (σ : k ≃+* k) (S : k → k × k × k) : Prop :=
  ∀ z y u : k, z ≠ 0 → y ≠ 0 → (z, y, u) ∈ hopkinsE σ → (S u).1 * z = (S (-u)).1 * y + 1

@[expose] def T81C3 (σ : k ≃+* k) (d : k) (S : k → k × k × k) : Prop :=
  ∀ z y u : k, z ≠ 0 → y ≠ 0 → (z, y, u) ∈ hopkinsE σ →
    (S u).2.2 * (z ^ 2 * σ z) = d - 1 + (S (-u)).2.2 * (y ^ 2 * σ y) +
      (S (-u)).2.1 * (y * σ y) + σ ((S (-u)).1 * y) + (S (-u)).1 * y - ((S (-u)).1 * y) ^ 2

end CFSG.Walter.Ree.T2.Alg
