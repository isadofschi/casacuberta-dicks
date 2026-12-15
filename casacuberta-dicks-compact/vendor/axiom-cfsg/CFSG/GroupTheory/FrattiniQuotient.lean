/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/GroupTheory/FrattiniQuotient.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.OrderReductions.ActionPrimeCore
public import CFSG.Assembly.OrderReductions.ClassTwoCubic
public import CFSG.Assembly.OrderReductions.ClassTwoPairing
public import CFSG.Assembly.OrderReductions.FrattiniAutomorphisms
public import CFSG.Assembly.OrderReductions.FrattiniElementary
public import CFSG.Assembly.OrderReductions.InvariantQuotient
public import CFSG.Assembly.OrderReductions.InvolutionGraph
public import CFSG.Assembly.OrderReductions.OddCore
public import CFSG.Assembly.OrderReductions.PrimeComplementCore
public import CFSG.Assembly.OrderReductions.PrimeCore
public import CFSG.Assembly.OrderReductions.StrongEmbedding
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Ring.Subring.Basic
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
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.TensorProduct.Tower
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RingTheory.TensorProduct.Finite
public import Mathlib.Tactic.Basic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped IsMulCommutative

namespace CFSG.GroupTheory

open CFSG.OrderReductions.FrattiniAutomorphisms

theorem frattini_elementary_quotient {p : ℕ} [Fact p.Prime] {P : Type*} [Group P] [Finite P]
    (hP : IsPGroup p P) :
    (frattini P).Characteristic ∧ IsMulCommutative (P ⧸ frattini P) ∧
      (∀ x : P ⧸ frattini P, x ^ p = 1) ∧ IsElementaryAbelian p (P ⧸ frattini P) ∧
      ∃ d : ℕ, Nat.card (P ⧸ frattini P) = p ^ d ∧
        Nonempty (Additive (P ⧸ frattini P) ≃+ (Fin d → ZMod p)) := by
  have hcomm : IsMulCommutative (P ⧸ frattini P) :=
    CFSG.OrderReductions.FrattiniElementary.frattini_quotient_isMulCommutative p hP
  have hpow : ∀ x : P ⧸ frattini P, x ^ p = 1 :=
    CFSG.OrderReductions.FrattiniElementary.frattini_quotient_exponent p hP
  have helem : IsElementaryAbelian p (P ⧸ frattini P) :=
    { toIsMulCommutative := hcomm
      exponent_dvd_p := Monoid.exponent_dvd_of_forall_pow_eq_one hpow }
  refine ⟨inferInstance, hcomm, hpow, helem, ?_⟩
  have : Finite (Additive (P ⧸ frattini P)) := inferInstanceAs (Finite (P ⧸ frattini P))
  have : FiniteDimensional (ZMod p) (Additive (P ⧸ frattini P)) := Module.Finite.of_finite
  let b := Module.finBasis (ZMod p) (Additive (P ⧸ frattini P))
  refine ⟨Module.finrank (ZMod p) (Additive (P ⧸ frattini P)), ?_, ⟨b.equivFun.toAddEquiv⟩⟩
  rw [show Nat.card (P ⧸ frattini P) = Nat.card (Additive (P ⧸ frattini P)) from rfl,
    Nat.card_congr b.equivFun.toEquiv, Nat.card_fun, Nat.card_zmod, Nat.card_eq_fintype_card,
    Fintype.card_fin]

theorem frattini_automorphism_kernel {p : ℕ} [Fact p.Prime] {P : Type*} [Group P] [Finite P]
    (hP : IsPGroup p P) :
    (∀ (σ : MulAut P) (x : P), quotientAutomorphism (frattini P) σ (x : P ⧸ frattini P) =
      (σ x : P ⧸ frattini P)) ∧ IsPGroup p (quotientAutomorphism (frattini P)).ker :=
  ⟨fun σ x => quotientEquivalence_apply (frattini P) σ x,
    frattini_automorphism_kernel_isPGroup p hP⟩

end CFSG.GroupTheory
