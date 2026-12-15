/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/NormalAverageCharacterSupport.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CentralIdempotentSpectral
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CoefficientBlocks
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.NormalSubgroupAverage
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
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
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
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

@[expose] noncomputable def normalSubgroupCharacterSupport {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (subgroup : Subgroup G) : Finset basis.index :=
  Finset.univ.filter (fun label => ∀ element : subgroup,
    (basis.representation label).representation element.val = 1)

theorem normalSubgroupAverage_action_one_iff {G : Type*} [Group G] [Fintype G]
    (subgroup : Subgroup G) [Fintype subgroup] (cardUnit : ℂˣ)
    (hcard : (cardUnit : ℂ) = Nat.card subgroup) (data : FiniteComplexRepresentation G) :
    data.representation.asAlgebraHom (normalSubgroupAverage subgroup cardUnit) = 1 ↔
      ∀ element : subgroup, data.representation element.val = 1 := by
  constructor
  · intro haverage element
    have hfixed := congrArg data.representation.asAlgebraHom
      (single_mul_normalSubgroupAverage subgroup cardUnit element)
    rw [map_mul, Representation.asAlgebraHom_single, one_smul, haverage, mul_one] at hfixed
    exact hfixed
  · intro hkernel
    unfold normalSubgroupAverage
    change data.representation.asAlgebraHom
      (((cardUnit⁻¹ : ℂˣ) : ℂ) • (∑ element : subgroup,
        MonoidAlgebra.single element.val 1 : MonoidAlgebra ℂ G)) = 1
    rw [map_smul, map_sum]
    simp only [Representation.asAlgebraHom_single, one_smul, hkernel, Finset.sum_const, Finset.card_univ]
    rw [← Nat.card_eq_fintype_card, ← Nat.cast_smul_eq_nsmul ℂ, ← hcard,
      smul_smul, Units.inv_mul, one_smul]

theorem normalSubgroupAverage_eq_characterSubsetIdempotent {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (subgroup : Subgroup G) [subgroup.Normal]
    [Fintype subgroup] (cardUnit : ℂˣ) (hcard : (cardUnit : ℂ) = Nat.card subgroup) :
    normalSubgroupAverage subgroup cardUnit =
      characterSubsetIdempotent basis (normalSubgroupCharacterSupport basis subgroup) := by
  have hcentral := normalSubgroupAverage_central subgroup cardUnit
  have hidempotent := normalSubgroupAverage_idempotent subgroup cardUnit hcard
  rw [centralCharacterScalar_reconstruction basis _ hcentral]
  unfold characterSubsetIdempotent
  congr 1
  funext label
  have haction := centralCharacterScalar_action basis _ hcentral label
  have hone : centralCharacterScalar basis (normalSubgroupAverage subgroup cardUnit) label = 1 ↔
      ∀ element : subgroup, (basis.representation label).representation element.val = 1 := by
    rw [← normalSubgroupAverage_action_one_iff subgroup cardUnit hcard]
    rw [haction]
    exact ⟨fun hequal => by rw [hequal, one_smul], fun hequal =>
      irreducible_scalar_identity_injective (basis.representation label) (basis.irreducible label)
        (hequal.trans (one_smul ℂ (1 : Module.End ℂ (basis.representation label).vector)).symm)⟩
  by_cases hkernel : ∀ element : subgroup, (basis.representation label).representation element.val = 1
  · have hmember : label ∈ normalSubgroupCharacterSupport basis subgroup := by
      simpa only [normalSubgroupCharacterSupport, Finset.mem_filter, Finset.mem_univ,
        true_and] using hkernel
    rw [ite_eq_left hmember]
    exact hone.mpr hkernel
  · rw [ite_eq_right (by simpa only [normalSubgroupCharacterSupport, Finset.mem_filter, Finset.mem_univ,
        true_and] using hkernel)]
    exact (central_idempotent_scalar_zero_or_one basis _ hcentral hidempotent label).resolve_right
      (fun hequal => hkernel (hone.mp hequal))

theorem normalSubgroupAverage_map_coefficients {ring G : Type*} [CommRing ring] [Group G] [Fintype G]
    (subgroup : Subgroup G) [Fintype subgroup] (cardUnit : ringˣ) (embedding : ring →+* ℂ) :
    MonoidAlgebra.mapRingHom G embedding (normalSubgroupAverage subgroup cardUnit) =
      normalSubgroupAverage subgroup (Units.map embedding.toMonoidHom cardUnit) := by
  ext element
  simp only [MonoidAlgebra.coeff_mapRingHom, normalSubgroupAverage, MonoidAlgebra.coeff_smul_apply,
    MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply]
  change embedding ((↑(cardUnit⁻¹) : ring) * ∑ member : subgroup,
      (MonoidAlgebra.single member.val (1 : ring)).coeff element) =
    embedding (↑(cardUnit⁻¹)) * ∑ member : subgroup,
      (MonoidAlgebra.single member.val (1 : ℂ)).coeff element
  rw [map_mul, map_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro member _
  simp only [MonoidAlgebra.coeff_single, Finsupp.single_apply]
  split_ifs <;> simp only [map_one, map_zero]

theorem normalSubgroupCharacterSupport_admissible {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (coefficientRing : Subring ℂ)
    (subgroup : Subgroup G) [subgroup.Normal] [Fintype subgroup]
    (cardUnit : coefficientRingˣ) (hcard : (cardUnit : coefficientRing) = Nat.card subgroup) :
    characterSubsetAdmissible basis coefficientRing (normalSubgroupCharacterSupport basis subgroup) := by
  have hcomplexCard : ((Units.map coefficientRing.subtype.toMonoidHom cardUnit : ℂˣ) : ℂ) =
      Nat.card subgroup := by
    change coefficientRing.subtype (cardUnit : coefficientRing) = _
    rw [hcard, map_natCast]
  rw [characterSubsetAdmissible, ← normalSubgroupAverage_eq_characterSubsetIdempotent basis subgroup _ hcomplexCard,
    ← normalSubgroupAverage_map_coefficients subgroup cardUnit coefficientRing.subtype]
  intro element
  rw [MonoidAlgebra.coeff_mapRingHom]
  exact (normalSubgroupAverage subgroup cardUnit).coeff element |>.property

end CFSG.TwoRankLowerBound.Helpers
