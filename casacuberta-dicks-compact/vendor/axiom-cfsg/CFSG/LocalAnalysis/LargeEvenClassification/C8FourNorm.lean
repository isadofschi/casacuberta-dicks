/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/C8FourNorm.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.BinaryCoordinateRoots
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.EndCoordinateTransport
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.NormObstruction
public import CFSG.LocalAnalysis.LargeEvenClassification.PrincipalNorm
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.LargeEvenClassification.RankTwoBinaryEndResidue
public import CFSG.LocalAnalysis.LargeEvenClassification.RankTwoEndCoordinates
public import CFSG.LocalAnalysis.LargeEvenClassification.ResidualRing
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourAction
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourLiftSquare
public import CFSG.Open.LocalVocabulary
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
public import Mathlib.RingTheory.PiTensorProduct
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

@[expose] def c8FourDelta : C8FourCode := ⟨64⟩
@[expose] def c8FourNu : C8FourCode := ⟨4⟩

theorem c8FourDelta_central (g : C8FourCode) : Commute c8FourDelta g := by
  have h : ∀ g : C8FourCode, c8FourDelta * g = g * c8FourDelta := by decide +kernel
  exact h g

theorem c8FourDelta_square : c8FourDelta ^ 2 = 1 := by decide +kernel
theorem c8FourDelta_ne_one : c8FourDelta ≠ 1 := by decide +kernel
theorem c8FourNu_square : c8FourNu ^ 2 = 1 := by decide +kernel
theorem c8FourNu_ne_one : c8FourNu ≠ 1 := by decide +kernel
theorem c8FourDeltaNu_square : (c8FourDelta * c8FourNu) ^ 2 = 1 := by decide +kernel
theorem c8FourDeltaNu_ne_one : c8FourDelta * c8FourNu ≠ 1 := by decide +kernel

@[expose] def c8FourNormKernel (g : C8FourCode) : Prop :=
  ∀ x : CyclicPair 2 4, c8FourApply g x + x = 0 ↔ 2 • x = 0

@[expose] def c8FourNormDoubles (g : C8FourCode) : Prop :=
  ∀ x : CyclicPair 2 4, ∃ y : CyclicPair 2 4, c8FourApply g y + y = 2 • x

instance c8FourNormKernel_decidable (g : C8FourCode) : Decidable (c8FourNormKernel g) :=
  inferInstanceAs (Decidable (∀ x : CyclicPair 2 4, c8FourApply g x + x = 0 ↔ 2 • x = 0))

instance c8FourNormDoubles_decidable (g : C8FourCode) : Decidable (c8FourNormDoubles g) :=
  inferInstanceAs (Decidable (∀ x : CyclicPair 2 4, ∃ y : CyclicPair 2 4, c8FourApply g y + y = 2 • x))

theorem c8Four_scalar_shear_norms :
    c8FourNormKernel c8FourDelta ∧ c8FourNormDoubles c8FourDelta ∧
    c8FourNormKernel c8FourNu ∧ c8FourNormDoubles c8FourNu ∧
    c8FourNormKernel (c8FourDelta * c8FourNu) ∧ c8FourNormDoubles (c8FourDelta * c8FourNu) := by
  decide +kernel

@[expose] noncomputable def c8FourAutomorphismEquiv {A : Type*} [Group A]
    (hcommutative : IsMulCommutative A) (coordinates : Additive A ≃+ CyclicPair 2 4) :
    MulAut A ≃* C8FourCode := by
  let : CommGroup A := { (inferInstance : Group A) with mul_comm := @mul_comm' _ _ hcommutative }
  exact ((MulEquiv.ofBijective (abelianAutomorphismUnits A)
    ⟨abelianAutomorphismUnits_injective A, abelianAutomorphismUnits_surjective A⟩).trans
    (Units.mapEquiv (addEndCoordinateTransport coordinates).toMulEquiv)).trans c8FourNativeEquiv.symm

theorem c8FourAutomorphismEquiv_apply {A : Type*} [Group A]
    (hcommutative : IsMulCommutative A) (coordinates : Additive A ≃+ CyclicPair 2 4)
    (α : MulAut A) (a : A) :
    coordinates (Additive.ofMul (α a)) =
      c8FourApply (c8FourAutomorphismEquiv hcommutative coordinates α) (coordinates (Additive.ofMul a)) := by
  let : CommGroup A := { (inferInstance : Group A) with mul_comm := @mul_comm' _ _ hcommutative }
  have hnative : c8FourNativeUnit (c8FourAutomorphismEquiv hcommutative coordinates α) =
      (Units.mapEquiv (addEndCoordinateTransport coordinates).toMulEquiv) (abelianAutomorphismUnits A α) :=
    c8FourNativeEquiv.apply_symm_apply _
  rw [← c8FourNativeUnit_apply, hnative]
  change coordinates (Additive.ofMul (α a)) =
    coordinates ((abelianAutomorphismUnits A α).val (coordinates.symm (coordinates (Additive.ofMul a))))
  rw [coordinates.symm_apply_apply]
  rfl

@[expose] def c8FourBinaryCoordinates : CyclicPair 2 4 →+ ZMod 2 × ZMod 2 :=
  (ZMod.castHom (by decide : 2 ∣ 8) (ZMod 2)).toAddMonoidHom.prodMap
    (ZMod.castHom (by decide : 2 ∣ 4) (ZMod 2)).toAddMonoidHom

theorem c8FourBinaryCoordinates_zero (x : CyclicPair 2 4) :
    c8FourBinaryCoordinates x = 0 ↔ ∃ y : CyclicPair 2 4, 2 • y = x := by
  have h : ∀ x : CyclicPair 2 4, c8FourBinaryCoordinates x = 0 ↔
      ∃ y : CyclicPair 2 4, 2 • y = x := by decide +kernel
  exact h x

theorem c8_four_central_action_primitive_square {S : Type*} [Group S] [Finite S]
    (A : Subgroup S) [A.Normal] (hcommutative : IsMulCommutative A)
    (hselfCentralizing : Subgroup.centralizer (A : Set S) = A)
    (hnoEight : ∀ E : Subgroup S, E.Normal → CFSG.Open.IsElemAbelian 2 E → Nat.card E ≠ 8)
    (coordinates : Additive A ≃+ CyclicPair 2 4) (g : C8FourCode)
    (hsquare : g ^ 2 = 1) (hne : g ≠ 1) (hkernel : c8FourNormKernel g)
    (himage : c8FourNormDoubles g)
    (hcentral : ∀ s : S, Commute g (c8FourAutomorphismEquiv hcommutative coordinates (MulAut.conjNormal (H := A) s)))
    (t : S) (hlift : c8FourAutomorphismEquiv hcommutative coordinates (MulAut.conjNormal (H := A) t) = g) :
    ∃ a : A, (a : S) = t ^ 2 ∧ (∀ b : A, a ≠ b ^ 2) ∧
      c8FourApply g (coordinates (Additive.ofMul a)) = coordinates (Additive.ofMul a) := by
  let : CommGroup A := { (inferInstance : Group A) with mul_comm := @mul_comm' _ _ hcommutative }
  let e := c8FourAutomorphismEquiv hcommutative coordinates
  let α := e.symm g
  have hαsquare : α ^ 2 = 1 := by rw [← map_pow, hsquare, map_one]
  have hαne : α ≠ 1 := by
    intro h
    apply hne
    have h' := congrArg e h
    change e (e.symm g) = e 1 at h'
    simpa only [e.apply_symm_apply, map_one] using h'
  have hαcentral (s : S) : Commute α (MulAut.conjNormal (H := A) s) := by
    apply e.injective
    change e (e.symm g * MulAut.conjNormal (H := A) s) =
      e (MulAut.conjNormal (H := A) s * e.symm g)
    simpa only [map_mul, e.apply_symm_apply] using (hcentral s).eq
  have hnorm (a : A) : coordinates (Additive.ofMul (α a * a)) =
      c8FourApply g (coordinates (Additive.ofMul a)) + coordinates (Additive.ofMul a) := by
    change coordinates (Additive.ofMul (α a) + Additive.ofMul a) = _
    rw [map_add, c8FourAutomorphismEquiv_apply]
    change c8FourApply (e (e.symm g)) _ + _ = _
    rw [e.apply_symm_apply]
  have hαkernel (a : A) : α a * a = 1 ↔ a ^ 2 = 1 := by
    have hleft : α a * a = 1 ↔ c8FourApply g (coordinates (Additive.ofMul a)) + coordinates (Additive.ofMul a) = 0 := by
      rw [← hnorm, ← map_zero coordinates]
      constructor
      · intro h
        rw [h]
        rfl
      · intro h
        exact Additive.ofMul.injective (coordinates.injective h)
    have hright : a ^ 2 = 1 ↔ 2 • coordinates (Additive.ofMul a) = 0 := by
      rw [← map_nsmul, ← map_zero coordinates]
      constructor
      · intro h
        exact congrArg coordinates (congrArg Additive.ofMul h)
      · intro h
        exact Additive.ofMul.injective (coordinates.injective h)
    rw [hleft, hright]
    exact hkernel _
  let pairs : A ≃* Multiplicative (ZMod 8) × Multiplicative (ZMod 4) :=
    (AddEquiv.toMultiplicativeRight coordinates).trans (MulEquiv.prodMultiplicative _ _)
  have hcard := binary_rank_two_square_kernel_card A hcommutative (by decide : 0 < 3) (by decide : 0 < 2) pairs
  have hliftα : MulAut.conjNormal (H := A) t = α := e.injective (by rw [hlift, e.apply_symm_apply])
  obtain ⟨hmem, hnotNorm⟩ := central_action_involution_norm_obstruction A hcommutative hselfCentralizing
    hnoEight α hαsquare hαne hαcentral hαkernel hcard t hliftα
  let a : A := ⟨t ^ 2, hmem⟩
  have hprimitive (b : A) : a ≠ b ^ 2 := by
    intro h
    obtain ⟨x, hx⟩ := himage (coordinates (Additive.ofMul b))
    let c := (coordinates.symm x).toMul
    have heq : α c * c = b ^ 2 := by
      apply Additive.ofMul.injective
      apply coordinates.injective
      rw [hnorm]
      change c8FourApply g (coordinates (coordinates.symm x)) + coordinates (coordinates.symm x) =
        coordinates (2 • Additive.ofMul b)
      rw [coordinates.apply_symm_apply, hx, map_nsmul]
    exact hnotNorm c (congrArg Subtype.val (h.trans heq.symm))
  refine ⟨a, rfl, hprimitive, ?_⟩
  rw [← hlift, ← c8FourAutomorphismEquiv_apply]
  apply congrArg (fun b : A => coordinates (Additive.ofMul b))
  apply Subtype.ext
  change t * t ^ 2 * t⁻¹ = t ^ 2
  group

end CFSG.LargeEvenClassification.Helpers
