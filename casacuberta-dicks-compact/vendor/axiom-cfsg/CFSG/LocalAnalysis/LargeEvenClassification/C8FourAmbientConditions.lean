/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/C8FourAmbientConditions.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.AbelianNormalRank
public import CFSG.LocalAnalysis.LargeEvenClassification.BinaryCoordinateRoots
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourActionPredicates
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourCover
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourLifts
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourNorm
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupCertificate
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.NormObstruction
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.LargeEvenClassification.RankTwoBinaryEndResidue
public import CFSG.LocalAnalysis.LargeEvenClassification.RankTwoEndCoordinates
public import CFSG.LocalAnalysis.LargeEvenClassification.ResidualRing
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourAction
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
public import Mathlib.Algebra.Order.Ring.Star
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

theorem central_action_involution_fixed_norm_exclusion {S : Type*} [Group S] [Finite S]
    (A : Subgroup S) [A.Normal] (hcommutative : IsMulCommutative A)
    (hselfCentralizing : Subgroup.centralizer (A : Set S) = A)
    (hnoEight : ∀ E : Subgroup S, E.Normal → CFSG.Open.IsElemAbelian 2 E → Nat.card E ≠ 8)
    (automorphism : MulAut A) (hsquare : automorphism ^ 2 = 1) (hne : automorphism ≠ 1)
    (hcentral : ∀ s : S, Commute automorphism (MulAut.conjNormal (H := A) s))
    (hkernel : ∀ a : A, automorphism a * a = 1 ↔ a ^ 2 = 1)
    (hcard : Nat.card (normalElementarySquareKernel A hcommutative) = 4)
    (hfixedNorm : ∀ a : A, automorphism a = a → ∃ b : A, automorphism b * b = a)
    (t : S) (hlift : MulAut.conjNormal (H := A) t = automorphism) : False := by
  obtain ⟨hmem, hnotNorm⟩ := central_action_involution_norm_obstruction A hcommutative
    hselfCentralizing hnoEight automorphism hsquare hne hcentral hkernel hcard t hlift
  let a : A := ⟨t ^ 2, hmem⟩
  have hfixed : automorphism a = a := by
    rw [← hlift]
    apply Subtype.ext
    change t * t ^ 2 * t⁻¹ = t ^ 2
    group
  obtain ⟨b, hb⟩ := hfixedNorm a hfixed
  exact hnotNorm b (congrArg Subtype.val hb.symm)

theorem c8_four_central_forbidden_norm_exclusion {S : Type*} [Group S] [Finite S]
    (A : Subgroup S) [A.Normal] (hcommutative : IsMulCommutative A)
    (hselfCentralizing : Subgroup.centralizer (A : Set S) = A)
    (hnoEight : ∀ E : Subgroup S, E.Normal → CFSG.Open.IsElemAbelian 2 E → Nat.card E ≠ 8)
    (coordinates : Additive A ≃+ CyclicPair 2 4) (g : C8FourCode)
    (hsquare : g ^ 2 = 1) (hne : g ≠ 1) (hkernel : c8FourNormKernel g)
    (hfixedNorm : ∀ x : CyclicPair 2 4, c8FourApply g x = x →
      ∃ y : CyclicPair 2 4, c8FourApply g y + y = x)
    (hcentral : ∀ s : S, Commute g
      (c8FourAutomorphismEquiv hcommutative coordinates (MulAut.conjNormal (H := A) s)))
    (t : S) (hlift : c8FourAutomorphismEquiv hcommutative coordinates
      (MulAut.conjNormal (H := A) t) = g) : False := by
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
    have hleft : α a * a = 1 ↔ c8FourApply g (coordinates (Additive.ofMul a)) +
        coordinates (Additive.ofMul a) = 0 := by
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
  have hcard := binary_rank_two_square_kernel_card A hcommutative
    (by decide : 0 < 3) (by decide : 0 < 2) pairs
  have hliftα : MulAut.conjNormal (H := A) t = α :=
    e.injective (by rw [hlift, e.apply_symm_apply])
  apply central_action_involution_fixed_norm_exclusion A hcommutative hselfCentralizing
    hnoEight α hαsquare hαne hαcentral hαkernel hcard _ t hliftα
  intro a ha
  have hfixed : c8FourApply g (coordinates (Additive.ofMul a)) = coordinates (Additive.ofMul a) := by
    have happly := c8FourAutomorphismEquiv_apply hcommutative coordinates α a
    change coordinates (Additive.ofMul (α a)) = c8FourApply (e (e.symm g)) _ at happly
    rw [e.apply_symm_apply, ha] at happly
    exact happly.symm
  obtain ⟨y, hy⟩ := hfixedNorm _ hfixed
  refine ⟨(coordinates.symm y).toMul, ?_⟩
  apply Additive.ofMul.injective
  apply coordinates.injective
  rw [hnorm]
  change c8FourApply g (coordinates (coordinates.symm y)) +
    coordinates (coordinates.symm y) = coordinates (Additive.ofMul a)
  simpa only [coordinates.apply_symm_apply] using hy

theorem c8_four_ambient_action_conditions {S : Type*} [Group S] [Finite S]
    (A : Subgroup S) [A.Normal] (hcommutative : IsMulCommutative A)
    (hselfCentralizing : Subgroup.centralizer (A : Set S) = A)
    (hnoEight : ∀ E : Subgroup S, E.Normal → CFSG.Open.IsElemAbelian 2 E → Nat.card E ≠ 8)
    (coordinates : Additive A ≃+ CyclicPair 2 4) :
    let action := (c8FourAutomorphismEquiv hcommutative coordinates).toMonoidHom.comp
      (MulAut.conjNormal (H := A))
    (∀ g : C8FourCode, g ∈ action.range →
      (∀ h ∈ action.range, g * h = h * g) → g ≠ 1 → g ^ 2 = 1 →
      c8FourNormKernel g → ¬ (∀ x : CyclicPair 2 4, c8FourApply g x = x →
        ∃ y : CyclicPair 2 4, c8FourApply g y + y = x)) ∧
    ¬ (c8FourDelta ∈ action.range ∧ c8FourNu ∈ action.range ∧
      ∀ h ∈ action.range, c8FourNu * h = h * c8FourNu) ∧
    (c8FourDelta ∈ action.range → c8FourCompatible action.range) := by
  intro action
  refine ⟨?_, ?_, ?_⟩
  · intro g hg hcentral hne hsquare hkernel hfixedNorm
    obtain ⟨t, ht⟩ := hg
    exact c8_four_central_forbidden_norm_exclusion A hcommutative hselfCentralizing
      hnoEight coordinates g hsquare hne hkernel hfixedNorm
      (fun s => hcentral (action s) ⟨s, rfl⟩) t ht
  · rintro ⟨hdelta, hnu, hcentral⟩
    exact c8_four_central_involution_pair_exclusion A hcommutative hselfCentralizing
      hnoEight coordinates hdelta hnu (fun s => hcentral (action s) ⟨s, rfl⟩)
  · exact c8_four_central_cover_compatibility A hcommutative hselfCentralizing
      hnoEight coordinates

theorem c8_four_ambient_action_admissible {S : Type*} [Group S] [Finite S]
    (A : Subgroup S) [A.Normal] (hcommutative : IsMulCommutative A)
    (hselfCentralizing : Subgroup.centralizer (A : Set S) = A)
    (hnoEight : ∀ E : Subgroup S, E.Normal → CFSG.Open.IsElemAbelian 2 E → Nat.card E ≠ 8)
    (coordinates : Additive A ≃+ CyclicPair 2 4) :
    c8FourActionAdmissible (((c8FourAutomorphismEquiv hcommutative coordinates).toMonoidHom.comp
      (MulAut.conjNormal (H := A))).range) := by
  obtain ⟨hnorm, hpair, hcover⟩ := c8_four_ambient_action_conditions A hcommutative
    hselfCentralizing hnoEight coordinates
  refine ⟨?_, ?_, hcover⟩
  · intro g hg hi hkernel
    exact hnorm g hg.1 hg.2 hi.1 hi.2 hkernel
  · rintro ⟨hdelta, hnu⟩
    exact hpair ⟨hdelta, hnu.1, hnu.2⟩

end CFSG.LargeEvenClassification.Helpers
