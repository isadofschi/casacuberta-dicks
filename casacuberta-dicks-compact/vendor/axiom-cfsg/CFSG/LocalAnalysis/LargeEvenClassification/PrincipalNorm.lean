/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/PrincipalNorm.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.PrincipalCongruence
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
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
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Monotonicity.Lemmas
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.LargeEvenClassification.Helpers

universe groupUniverse

@[expose] def additiveAutomorphismUnits (Abelian : Type groupUniverse) [AddCommGroup Abelian] :
    AddAut Abelian → (AddMonoid.End Abelian)ˣ := fun automorphism => {
    val := (AddMonoid.End.equiv Abelian).symm automorphism.toAddMonoidHom
    inv := (AddMonoid.End.equiv Abelian).symm automorphism.symm.toAddMonoidHom
    val_inv := by
      apply AddMonoid.End.ext
      intro element
      exact automorphism.apply_symm_apply element
    inv_val := by
      apply AddMonoid.End.ext
      intro element
      exact automorphism.symm_apply_apply element }

theorem additiveAutomorphismUnits_injective (Abelian : Type groupUniverse) [AddCommGroup Abelian] :
    Function.Injective (additiveAutomorphismUnits Abelian) := by
  intro first second heq
  apply AddEquiv.ext
  intro element
  exact congrArg (fun unit : (AddMonoid.End Abelian)ˣ => unit.val element) heq

@[expose] def abelianAutomorphismUnits (Abelian : Type groupUniverse) [CommGroup Abelian] :
    MulAut Abelian →* (AddMonoid.End (Additive Abelian))ˣ := {
  toFun := fun automorphism => additiveAutomorphismUnits (Additive Abelian) automorphism.toAdditive
  map_one' := by
    apply Units.ext
    apply AddMonoid.End.ext
    intro element
    rfl
  map_mul' := by
    intro first second
    apply Units.ext
    apply AddMonoid.End.ext
    intro element
    rfl }

theorem abelianAutomorphismUnits_injective (Abelian : Type groupUniverse) [CommGroup Abelian] :
    Function.Injective (abelianAutomorphismUnits Abelian) := by
  intro first second heq
  apply MulEquiv.ext
  intro element
  have haction := congrArg (fun unit : (AddMonoid.End (Additive Abelian))ˣ =>
    unit.val (Additive.ofMul element)) heq
  exact congrArg Additive.toMul haction

theorem pGroup_addEnd_binary_characteristic {Abelian : Type groupUniverse} [CommGroup Abelian]
    [Finite Abelian] (hpgroup : IsPGroup 2 Abelian) :
    ∃ exponent : ℕ, (2 : AddMonoid.End (Additive Abelian)) ^ exponent = 0 := by
  obtain ⟨rank, hcard⟩ := hpgroup.exists_card_eq
  refine ⟨rank, ?_⟩
  rw [← Nat.cast_ofNat, ← Nat.cast_pow]
  apply AddMonoid.End.ext
  intro element
  change (2 ^ rank : ℕ) • element = 0
  have hpow := pow_card_eq_one' (x := element.toMul)
  rw [hcard] at hpow
  exact congrArg Additive.ofMul hpow

theorem additive_principal_norm {Abelian : Type groupUniverse} [AddCommGroup Abelian]
    {exponent : ℕ} (hcharacteristic : (2 : AddMonoid.End Abelian) ^ exponent = 0)
    (automorphism : AddAut Abelian) (operator : AddMonoid.End Abelian)
    (hprincipal : ∀ element : Abelian, automorphism element = element + 4 • operator element) :
    (∀ element : Abelian, automorphism element + element = 0 ↔ 2 • element = 0) ∧
      (∀ element : Abelian, ∃ source : Abelian, automorphism source + source = 2 • element) := by
  let normUnit : AddMonoid.End Abelian := 1 + 2 * operator
  have hinvertible : IsUnit normUnit := binary_one_add_double_isUnit hcharacteristic operator
  have hnorm : ∀ element : Abelian, automorphism element + element = normUnit (2 • element) := by
    intro element
    change automorphism element + element = 2 • element + 2 • operator (2 • element)
    rw [hprincipal, map_nsmul, smul_smul]
    norm_num
    abel
  constructor
  · intro element
    rw [hnorm]
    exact hinvertible.smul_eq_zero
  · intro element
    obtain ⟨source, hsource⟩ := hinvertible.smul_bijective.2 element
    refine ⟨source, ?_⟩
    rw [hnorm, map_nsmul]
    exact congrArg (fun vector : Abelian => 2 • vector) hsource

theorem abelian_principal_norm {Abelian : Type groupUniverse} [CommGroup Abelian] [Finite Abelian]
    (hpgroup : IsPGroup 2 Abelian) (automorphism : MulAut Abelian)
    (hprincipal : abelianAutomorphismUnits Abelian automorphism ∈
      principalFourSubgroup (AddMonoid.End (Additive Abelian))) :
    (∀ element : Abelian, automorphism element * element = 1 ↔ element ^ 2 = 1) ∧
      (∀ element : Abelian, ∃ source : Abelian, automorphism source * source = element ^ 2) := by
  obtain ⟨exponent, hcharacteristic⟩ := pGroup_addEnd_binary_characteristic hpgroup
  obtain ⟨operator, hoperator⟩ := hprincipal
  have haction : ∀ element : Additive Abelian,
      automorphism.toAdditive element = element + 4 • operator element := by
    intro element
    exact congrArg (fun endomorphism : AddMonoid.End (Additive Abelian) => endomorphism element)
      hoperator
  obtain ⟨hkernel, himage⟩ := additive_principal_norm hcharacteristic automorphism.toAdditive
    operator haction
  constructor
  · intro element
    exact hkernel (Additive.ofMul element)
  · intro element
    obtain ⟨source, hsource⟩ := himage (Additive.ofMul element)
    exact ⟨source.toMul, congrArg Additive.toMul hsource⟩

end CFSG.LargeEvenClassification.Helpers
