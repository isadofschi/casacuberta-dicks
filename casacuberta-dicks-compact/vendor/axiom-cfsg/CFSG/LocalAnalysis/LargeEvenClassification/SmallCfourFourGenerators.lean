/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/SmallCfourFourGenerators.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.CongruenceLeadingResidue
public import CFSG.LocalAnalysis.LargeEvenClassification.EndCoordinateTransport
public import CFSG.LocalAnalysis.LargeEvenClassification.EvenActionGeneratorBound
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniExact
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.FullActionGeneratorBound
public import CFSG.LocalAnalysis.LargeEvenClassification.MacWilliamsFrattini
public import CFSG.LocalAnalysis.LargeEvenClassification.MaximalAbelian
public import CFSG.LocalAnalysis.LargeEvenClassification.PrincipalNorm
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.LargeEvenClassification.RankTwoBinaryEndResidue
public import CFSG.LocalAnalysis.LargeEvenClassification.ResidualRing
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourAction
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourEvenGenerators
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourFullObstruction
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourLiftSquare
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourMatrix
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourProperSubgroups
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

theorem smallCfourAutomorphismEquiv_change_coordinates {A : Type*} [Group A]
    (hcommutative : IsMulCommutative A)
    (coordinates : Additive A ≃+ (ZMod 4 × ZMod 4)) (α δ : MulAut A) :
    smallCfourAutomorphismEquiv hcommutative (α.toAdditive.trans coordinates) δ =
      smallCfourAutomorphismEquiv hcommutative coordinates α *
        smallCfourAutomorphismEquiv hcommutative coordinates δ *
        (smallCfourAutomorphismEquiv hcommutative coordinates α)⁻¹ := by
  let : CommGroup A := { (inferInstance : Group A) with mul_comm := @mul_comm' A _ hcommutative }
  let e := smallCfourAutomorphismEquiv hcommutative coordinates
  have htransport : smallCfourAutomorphismEquiv hcommutative
      (α.toAdditive.trans coordinates) δ = e (α * δ * α⁻¹) := by
    apply Units.ext
    change smallCfourEndRingEquiv
      (addEndCoordinateTransport (α.toAdditive.trans coordinates) (abelianAutomorphismUnits A δ).val) =
      smallCfourEndRingEquiv
        (addEndCoordinateTransport coordinates (abelianAutomorphismUnits A (α * δ * α⁻¹)).val)
    apply congrArg smallCfourEndRingEquiv
    apply AddMonoid.End.ext
    intro x
    change coordinates (α.toAdditive (Additive.ofMul
      (δ ((α.toAdditive.symm (coordinates.symm x)).toMul)))) =
      coordinates (Additive.ofMul ((α * δ * α⁻¹) (coordinates.symm x).toMul))
    rfl
  exact htransport.trans (by rw [map_mul, map_mul, map_inv])

theorem smallCfour_conjugation_normalized_coordinates {S : Type*} [Group S] [Finite S]
    (hpgroup : IsPGroup 2 S) (A : Subgroup S) [A.Normal]
    (hcommutative : IsMulCommutative A)
    (coordinates : Additive A ≃+ (ZMod 4 × ZMod 4)) :
    ∃ normalized : Additive A ≃+ (ZMod 4 × ZMod 4), ∀ s : S,
      smallCfourAutomorphismEquiv hcommutative normalized (MulAut.conjNormal (H := A) s)
        ∈ smallCfourSylow := by
  let e := smallCfourAutomorphismEquiv hcommutative coordinates
  let action := e.toMonoidHom.comp (MulAut.conjNormal (H := A))
  have hpimage := hpgroup.of_surjective action.rangeRestrict action.rangeRestrict_surjective
  obtain ⟨u, hu⟩ := smallCfour_two_subgroup_conjugate action.range hpimage
  let α := e.symm u
  refine ⟨α.toAdditive.trans coordinates, ?_⟩
  intro s
  rw [smallCfourAutomorphismEquiv_change_coordinates]
  change e α * action s * (e α)⁻¹ ∈ smallCfourSylow
  rw [e.apply_symm_apply]
  apply hu
  exact ⟨action s, ⟨s, rfl⟩, rfl⟩

theorem smallCfour_normalized_four_generators {S : Type*} [Group S] [Finite S]
    (hpgroup : IsPGroup 2 S) (A : Subgroup S) [A.Normal]
    (hcommutative : IsMulCommutative A)
    (hselfCentralizing : Subgroup.centralizer (A : Set S) = A)
    (hnoEight : ∀ E : Subgroup S, E.Normal → CFSG.Open.IsElemAbelian 2 E → Nat.card E ≠ 8)
    (coordinates : Additive A ≃+ (ZMod 4 × ZMod 4))
    (hnormalized : ∀ s : S,
      smallCfourAutomorphismEquiv hcommutative coordinates (MulAut.conjNormal (H := A) s)
        ∈ smallCfourSylow)
    (U : Subgroup S) :
    ∃ X : Finset U, Subgroup.closure (X : Set U) = ⊤ ∧ X.card ≤ 4 := by
  let : CommGroup A := { (inferInstance : Group A) with mul_comm := @mul_comm' A _ hcommutative }
  let equivalence := smallCfourAutomorphismEquiv hcommutative coordinates
  let ambientAction := equivalence.toMonoidHom.comp (MulAut.conjNormal (H := A))
  let H := ambientAction.range
  have hHle : H ≤ smallCfourSylow := by
    rintro u ⟨s, rfl⟩
    exact hnormalized s
  by_cases heven : H ≤ smallCfourEvenSubgroup
  · exact small_cfour_even_action_four_generators hpgroup A hcommutative hselfCentralizing
      hnoEight coordinates (fun s => (smallCfourEvenSubgroup_mem _).mp (heven ⟨s, rfl⟩)) U
  have hHproper : H < smallCfourSylow := lt_of_le_of_ne hHle
    (small_cfour_full_action_obstruction A hcommutative hselfCentralizing hnoEight coordinates hHle)
  let action := ambientAction.comp U.subtype
  let Q := action.range
  let quotient := action.rangeRestrict
  have hpU := hpgroup.to_subgroup U
  have hpQ := hpU.of_surjective quotient action.rangeRestrict_surjective
  have hQleH : Q ≤ H := by
    rintro u ⟨s, rfl⟩
    exact ⟨s.val, rfl⟩
  have hQbound := small_cfour_proper_action_subgroup_generators H hHproper heven Q hQleH
  have hQrank : pGeneratorRank 2 Q ≤ 3 := by
    rw [pGeneratorRank_eq_group_rank Nat.prime_two hpQ]
    exact hQbound.1
  have hkernel : quotient.ker = A.comap U.subtype := by
    rw [MonoidHom.ker_rangeRestrict]
    change ambientAction.ker.comap U.subtype = A.comap U.subtype
    have hnative : ambientAction.ker = A := by
      have hnativeKernel : (MulAut.conjNormal (H := A)).ker = A :=
        (conjNormal_ker_eq_centralizer A).trans hselfCentralizing
      ext s
      change equivalence (MulAut.conjNormal (H := A) s) = 1 ↔ s ∈ A
      have hmem : s ∈ A ↔ MulAut.conjNormal (H := A) s = 1 :=
        (Subgroup.ext_iff.mp hnativeKernel s).symm
      rw [hmem, ← map_one equivalence, equivalence.injective.eq_iff]
    exact congrArg (Subgroup.comap U.subtype) hnative
  let embedding : quotient.ker →* A := {
    toFun b := ⟨b.val.val, hkernel.le b.property⟩
    map_one' := rfl
    map_mul' _ _ := rfl }
  have hinjective : Function.Injective embedding := by
    intro b c h
    apply Subtype.ext
    apply Subtype.ext
    exact congrArg (fun a : A => a.val) h
  have hcritical (hrank : pGeneratorRank 2 Q = 3) : ∃ u : U, ∃ b : quotient.ker,
      (b : U) = u ^ 2 ∧ ∀ a : A, embedding b ≠ a ^ 2 := by
    rw [pGeneratorRank_eq_group_rank Nat.prime_two hpQ] at hrank
    obtain ⟨u, hu⟩ := hQbound.2 hrank
    have hlift : equivalence (MulAut.conjNormal (H := A) u.val) =
        smallCfourEvenUnit smallCfourUpper := hu
    have hcentral (s : S) : Commute (smallCfourEvenUnit smallCfourUpper) (ambientAction s) :=
      smallCfourCentralShear _ (hHle ⟨s, rfl⟩)
    obtain ⟨square, hsquare, hprimitive, _, _, _⟩ := small_cfour_central_action_lift_square A
      hcommutative hselfCentralizing hnoEight coordinates smallCfourUpper (by decide +kernel)
      (by decide +kernel) hcentral u.val hlift
    have hmem : u ^ 2 ∈ quotient.ker := by
      rw [hkernel]
      change (u.val ^ 2 : S) ∈ A
      exact hsquare ▸ square.property
    let b : quotient.ker := ⟨u ^ 2, hmem⟩
    have hb : embedding b = square := Subtype.ext hsquare.symm
    exact ⟨u, b, rfl, fun a => hb ▸ hprimitive a⟩
  exact abelian_kernel_three_action_primitive_square_four_generators hpU (hpgroup.to_subgroup A)
    quotient action.rangeRestrict_surjective embedding hinjective
    (smallCfour_generator_rank hpgroup A hcommutative coordinates).le hQrank hcritical

theorem small_cfour_four_generators {S : Type*} [Group S] [Finite S]
    (hpgroup : IsPGroup 2 S) (A : Subgroup S) [A.Normal]
    (hcommutative : IsMulCommutative A)
    (hselfCentralizing : Subgroup.centralizer (A : Set S) = A)
    (hnoEight : ∀ E : Subgroup S, E.Normal → CFSG.Open.IsElemAbelian 2 E → Nat.card E ≠ 8)
    (coordinates : Additive A ≃+ (ZMod 4 × ZMod 4)) (U : Subgroup S) :
    ∃ X : Finset U, Subgroup.closure (X : Set U) = ⊤ ∧ X.card ≤ 4 := by
  obtain ⟨normalized, hnormalized⟩ :=
    smallCfour_conjugation_normalized_coordinates hpgroup A hcommutative coordinates
  exact smallCfour_normalized_four_generators hpgroup A hcommutative hselfCentralizing
    hnoEight normalized hnormalized U

theorem small_cfour_ambient_four_generators {S : Type*} [Group S] [Finite S]
    (hpgroup : IsPGroup 2 S) (A : Subgroup S) [A.Normal]
    (hcommutative : IsMulCommutative A)
    (hselfCentralizing : Subgroup.centralizer (A : Set S) = A)
    (hnoEight : ∀ E : Subgroup S, E.Normal → CFSG.Open.IsElemAbelian 2 E → Nat.card E ≠ 8)
    (coordinates : Additive A ≃+ (ZMod 4 × ZMod 4)) (U : Subgroup S) :
    ∃ X : Finset S, X.card ≤ 4 ∧ Subgroup.closure (X : Set S) = U := by
  classical
  obtain ⟨generators, hgenerates, hcard⟩ := small_cfour_four_generators hpgroup A
    hcommutative hselfCentralizing hnoEight coordinates U
  refine ⟨generators.image U.subtype, Finset.card_image_le.trans hcard, ?_⟩
  rw [Finset.coe_image, ← MonoidHom.map_closure, hgenerates, Subgroup.map_top]
  exact U.range_subtype

end CFSG.LargeEvenClassification.Helpers
