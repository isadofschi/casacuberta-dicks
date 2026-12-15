/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/PSL2Table/Series.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.CharacterTheory.Blocks.Defs
public import CFSG.CharacterTheory.Blocks.InnerProduct
public import CFSG.CharacterTheory.Blocks.VirtualCharacterRing
public import CFSG.CharacterTheory.PSL2Table.Basic
public import CFSG.CharacterTheory.PSL2Table.ClassSum
public import CFSG.CharacterTheory.PSL2Table.Induced
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.Wreathed.CentralSL2.InducedStabilizer
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import Mathlib
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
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
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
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
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.PSL2Table

open Matrix
open scoped MatrixGroups
open CFSG.TwoRankLowerBound.Helpers

section Linear

variable {K : Type} [Group K] [Fintype K]

theorem sum_mul_conj_units_hom (χ χ' : K →* ℂˣ) :
    ∑ k, (χ k : ℂ) * starRingEnd ℂ (χ' k : ℂ) = if χ = χ' then (Nat.card K : ℂ) else 0 := by
  have h := CFSG.Wreathed.CentralSL2.blocksInnerProduct_units_hom χ χ'
  unfold BlocksInnerProduct at h
  have hK : (Nat.card K : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Nat.card_pos.ne'
  rw [inv_mul_eq_iff_eq_mul₀ hK] at h
  rw [h]
  split_ifs <;> ring

omit [Fintype K] in
theorem units_hom_apply_inv (χ : K →* ℂˣ) (k : K) : (χ k⁻¹ : ℂ) = (χ⁻¹ k : ℂ) := by
  rw [map_inv, MonoidHom.inv_apply]

theorem sum_units_hom (χ : K →* ℂˣ) : ∑ k, (χ k : ℂ) = if χ = 1 then (Nat.card K : ℂ) else 0 := by
  have h := sum_mul_conj_units_hom χ 1
  simp only [MonoidHom.one_apply, Units.val_one, map_one, mul_one] at h
  exact h

theorem sum_torus_pair (χ χ' : K →* ℂˣ) :
    ∑ k, ((χ k : ℂ) + (χ k⁻¹ : ℂ)) * starRingEnd ℂ ((χ' k : ℂ) + (χ' k⁻¹ : ℂ)) =
      2 * (Nat.card K : ℂ) * ((if χ = χ' then 1 else 0) + (if χ = χ'⁻¹ then 1 else 0)) := by
  simp only [units_hom_apply_inv, map_add, add_mul, mul_add, Finset.sum_add_distrib,
    sum_mul_conj_units_hom]
  have e1 : (χ⁻¹ = χ') ↔ (χ = χ'⁻¹) := by
    constructor
    · intro h
      ext k
      rw [← h, MonoidHom.inv_apply, MonoidHom.inv_apply, inv_inv]
    · intro h
      ext k
      rw [h, MonoidHom.inv_apply, MonoidHom.inv_apply, inv_inv]
  have e2 : (χ⁻¹ = χ'⁻¹) ↔ (χ = χ') := by
    constructor
    · intro h
      ext k
      have := congrArg (fun f : K →* ℂˣ => ((f k)⁻¹ : ℂˣ)) h
      simp only [MonoidHom.inv_apply, inv_inv] at this
      rw [this]
    · rintro rfl
      rfl
  simp only [e1, e2]
  split_ifs <;> ring

theorem sum_torus_single (χ : K →* ℂˣ) :
    ∑ k, ((χ k : ℂ) + (χ k⁻¹ : ℂ)) = 2 * (Nat.card K : ℂ) * (if χ = 1 then 1 else 0) := by
  simp only [units_hom_apply_inv, Finset.sum_add_distrib, sum_units_hom]
  have e : χ⁻¹ = 1 ↔ χ = 1 := by
    constructor
    · intro h
      ext k
      have := congrArg (fun f : K →* ℂˣ => ((f k)⁻¹ : ℂˣ)) h
      simp only [MonoidHom.inv_apply, inv_inv, MonoidHom.one_apply, inv_one] at this
      rw [this, MonoidHom.one_apply]
    · rintro rfl
      ext k
      simp
  simp only [e]
  split_ifs <;> ring

end Linear

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

@[expose] noncomputable def gammaChar (F : Type) [Field F] [Fintype F] [DecidableEq F] :
    PSL(2, F) → ℂ :=
  indSplit 1 - permChar F

@[expose] noncomputable def steinberg (F : Type) [Field F] [Fintype F] : PSL(2, F) → ℂ :=
  permChar F - 1

@[expose] noncomputable def principal (α : splitTorus F →* ℂˣ) : PSL(2, F) → ℂ :=
  indSplit α - gammaChar F

@[expose] noncomputable def discrete {ν : F} (β : nonsplitTorus ν →* ℂˣ) : PSL(2, F) → ℂ :=
  gammaChar F - indNonsplit β

theorem gammaChar_mem_blocksVChar : gammaChar F ∈ BlocksVChar PSL(2, F) :=
  AddSubgroup.sub_mem _ (indSplit_mem_blocksVChar 1) permChar_mem_blocksVChar

theorem steinberg_mem_blocksVChar : steinberg F ∈ BlocksVChar PSL(2, F) :=
  AddSubgroup.sub_mem _ permChar_mem_blocksVChar (blocksVChar_one _)

theorem principal_mem_blocksVChar (α : splitTorus F →* ℂˣ) :
    principal α ∈ BlocksVChar PSL(2, F) :=
  AddSubgroup.sub_mem _ (indSplit_mem_blocksVChar α) gammaChar_mem_blocksVChar

theorem discrete_mem_blocksVChar {ν : F} (β : nonsplitTorus ν →* ℂˣ) :
    discrete β ∈ BlocksVChar PSL(2, F) :=
  AddSubgroup.sub_mem _ gammaChar_mem_blocksVChar (indNonsplit_mem_blocksVChar β)

section Values

variable (hF : ringChar F ≠ 2) (hq : 5 ≤ Fintype.card F) {ν : F} (hν : ¬ IsSquare ν)
include hF

omit hF [DecidableEq F] in
theorem steinberg_one : steinberg F 1 = Fintype.card F := by
  rw [steinberg, Pi.sub_apply, permChar_one, Pi.one_apply]
  ring

omit [DecidableEq F] in
theorem steinberg_of_mem_unipotent {x : PSL(2, F)} (hx : x ∈ unipotent F) (hx1 : x ≠ 1) :
    steinberg F x = 0 := by
  rw [steinberg, Pi.sub_apply, permChar_of_mem_unipotent (Ring.two_ne_zero hF) hx hx1,
    Pi.one_apply, sub_self]

omit hF [DecidableEq F] in
theorem steinberg_of_mem_splitTorus {x : PSL(2, F)} (hx : x ∈ splitTorus F) (hx1 : x ≠ 1) :
    steinberg F x = 1 := by
  rw [steinberg, Pi.sub_apply, permChar_of_mem_splitTorus hx hx1, Pi.one_apply]
  norm_num

omit hF [DecidableEq F] in
include hν in
theorem steinberg_of_mem_nonsplitTorus {x : PSL(2, F)} (hx : x ∈ nonsplitTorus ν)
    (hx1 : x ≠ 1) : steinberg F x = -1 := by
  rw [steinberg, Pi.sub_apply, permChar_of_mem_nonsplitTorus hν hx hx1, Pi.one_apply]
  norm_num

theorem gammaChar_one : gammaChar F 1 = (Fintype.card F : ℂ) ^ 2 - 1 := by
  rw [gammaChar, Pi.sub_apply, indSplit_one hF, permChar_one]
  ring

theorem gammaChar_of_mem_unipotent {x : PSL(2, F)} (hx : x ∈ unipotent F) (hx1 : x ≠ 1) :
    gammaChar F x = -1 := by
  rw [gammaChar, Pi.sub_apply, indSplit_of_mem_conjSet_unipotent hF _
    (mem_conjSet_of_mem hx hx1), permChar_of_mem_unipotent (Ring.two_ne_zero hF) hx hx1]
  ring

omit hF in
theorem gammaChar_of_mem_splitTorus {x : PSL(2, F)} (hx : x ∈ splitTorus F) (hx1 : x ≠ 1) :
    gammaChar F x = 0 := by
  rw [gammaChar, Pi.sub_apply, indSplit_apply_of_mem hx hx1, permChar_of_mem_splitTorus hx hx1]
  simp only [MonoidHom.one_apply, Units.val_one]
  norm_num

include hν in
theorem gammaChar_of_mem_nonsplitTorus {x : PSL(2, F)} (hx : x ∈ nonsplitTorus ν)
    (hx1 : x ≠ 1) : gammaChar F x = 0 := by
  rw [gammaChar, Pi.sub_apply, indSplit_of_mem_conjSet_nonsplit hF _ hν
    (mem_conjSet_of_mem hx hx1), permChar_of_mem_nonsplitTorus hν hx hx1, sub_zero]

theorem principal_one (α : splitTorus F →* ℂˣ) : principal α 1 = Fintype.card F + 1 := by
  rw [principal, Pi.sub_apply, indSplit_one hF, gammaChar_one hF]
  ring

theorem principal_of_mem_unipotent (α : splitTorus F →* ℂˣ) {x : PSL(2, F)}
    (hx : x ∈ unipotent F) (hx1 : x ≠ 1) : principal α x = 1 := by
  rw [principal, Pi.sub_apply, indSplit_of_mem_conjSet_unipotent hF _
    (mem_conjSet_of_mem hx hx1), gammaChar_of_mem_unipotent hF hx hx1]
  ring

omit hF in
theorem principal_of_mem_splitTorus (α : splitTorus F →* ℂˣ) {x : PSL(2, F)}
    (hx : x ∈ splitTorus F) (hx1 : x ≠ 1) :
    principal α x = (α ⟨x, hx⟩ : ℂ) + (α ⟨x, hx⟩⁻¹ : ℂ) := by
  rw [principal, Pi.sub_apply, indSplit_apply_of_mem hx hx1, gammaChar_of_mem_splitTorus hx hx1,
    sub_zero]

include hν in
theorem principal_of_mem_nonsplitTorus (α : splitTorus F →* ℂˣ) {x : PSL(2, F)}
    (hx : x ∈ nonsplitTorus ν) (hx1 : x ≠ 1) : principal α x = 0 := by
  rw [principal, Pi.sub_apply, indSplit_of_mem_conjSet_nonsplit hF _ hν
    (mem_conjSet_of_mem hx hx1), gammaChar_of_mem_nonsplitTorus hF hν hx hx1, sub_zero]

include hν in
theorem discrete_one (β : nonsplitTorus ν →* ℂˣ) : discrete β 1 = Fintype.card F - 1 := by
  rw [discrete, Pi.sub_apply, indNonsplit_one hF hν, gammaChar_one hF]
  ring

include hν in
theorem discrete_of_mem_unipotent (β : nonsplitTorus ν →* ℂˣ) {x : PSL(2, F)}
    (hx : x ∈ unipotent F) (hx1 : x ≠ 1) : discrete β x = -1 := by
  rw [discrete, Pi.sub_apply, indNonsplit_of_mem_conjSet_unipotent hF hν _
    (mem_conjSet_of_mem hx hx1), gammaChar_of_mem_unipotent hF hx hx1, sub_zero]

include hν in
theorem discrete_of_mem_splitTorus (β : nonsplitTorus ν →* ℂˣ) {x : PSL(2, F)}
    (hx : x ∈ splitTorus F) (hx1 : x ≠ 1) : discrete β x = 0 := by
  rw [discrete, Pi.sub_apply, indNonsplit_of_mem_conjSet_split hF hν _
    (mem_conjSet_of_mem hx hx1), gammaChar_of_mem_splitTorus hx hx1, sub_zero]

include hν in
theorem discrete_of_mem_nonsplitTorus (β : nonsplitTorus ν →* ℂˣ) {x : PSL(2, F)}
    (hx : x ∈ nonsplitTorus ν) (hx1 : x ≠ 1) :
    discrete β x = -((β ⟨x, hx⟩ : ℂ) + (β ⟨x, hx⟩⁻¹ : ℂ)) := by
  rw [discrete, Pi.sub_apply, indNonsplit_apply_of_mem hF hν hx hx1,
    gammaChar_of_mem_nonsplitTorus hF hν hx hx1, zero_sub]

end Values

end CFSG.PSL2Table
