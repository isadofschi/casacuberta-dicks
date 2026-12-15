/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentInitial/UnitaryHigherOuterNormalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.ClassicalGroups.UnitaryFlag.GramForm
public import CFSG.ClassicalGroups.UnitaryFlag.GroupData
public import CFSG.ClassicalGroups.UnitaryFlag.HyperbolicData
public import CFSG.ClassicalGroups.UnitaryFlag.IsotropicKernel
public import CFSG.ClassicalGroups.UnitaryFlag.ModelTransport
public import CFSG.ClassicalGroups.UnitaryFlag.OrderSylow
public import CFSG.Fischer.F4
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierAlternatingSixCount
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierAlternatingSixGenerators
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.AlternatingOuterBound
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.LinearUnitaryField
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherPointNormalizer
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherPolarRecovery
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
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
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Combinatorics.SimpleGraph.Bipartite
public import Mathlib.Combinatorics.SimpleGraph.Clique
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Bilinear
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.Properties
public import Mathlib.LinearAlgebra.BilinearMap
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.IsDiag
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Transvection.Basic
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
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.BilinearForm.Isometry
public import TauCeti.LinearAlgebra.BilinearForm.SymplecticBasis
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Diagonal.Bruhat
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical

public section

namespace CFSG.LocalAnalysis.ComponentInitial.UnitaryHigher

open CFSG.ClassicalGroups.UnitaryFlag CFSG.LinearGroups CFSG.LocalAnalysis.ComponentInitial
open CFSG.Assembly.LowTwoRank
open CFSG.ComponentClassification.OuterAutomorphisms (Outer inner)
open scoped Pointwise

section Transport

variable {G G' Ω Ω' : Type*} [Group G] [Group G']

theorem map_range_permCongrHom (j : Ω ≃ Ω') (β : G ≃* G') {ρ : G →* Equiv.Perm Ω}
    {ρ' : G' →* Equiv.Perm Ω'} (hj : ∀ g, j.permCongr (ρ g) = ρ' (β g)) :
    ρ.range.map j.permCongrHom.toMonoidHom = ρ'.range := by
  ext y
  constructor
  · rintro ⟨_, ⟨g, rfl⟩, rfl⟩
    exact ⟨β g, (hj g).symm⟩
  · rintro ⟨g', rfl⟩
    refine ⟨ρ (β.symm g'), ⟨_, rfl⟩, ?_⟩
    change j.permCongr (ρ (β.symm g')) = ρ' g'
    rw [hj, MulEquiv.apply_symm_apply]

theorem nonempty_normalizerQuotient_mulEquiv (j : Ω ≃ Ω') (β : G ≃* G')
    {ρ : G →* Equiv.Perm Ω} {ρ' : G' →* Equiv.Perm Ω'}
    (hj : ∀ g, j.permCongr (ρ g) = ρ' (β g)) :
    Nonempty (Subgroup.normalizer (ρ.range : Set (Equiv.Perm Ω)) ⧸
        ρ.range.subgroupOf (Subgroup.normalizer (ρ.range : Set (Equiv.Perm Ω))) ≃*
      Subgroup.normalizer (ρ'.range : Set (Equiv.Perm Ω')) ⧸
        ρ'.range.subgroupOf (Subgroup.normalizer (ρ'.range : Set (Equiv.Perm Ω')))) := by
  set Φ := j.permCongrHom with hΦ
  have hrange := map_range_permCongrHom j β hj
  have hnorm : (Subgroup.normalizer (ρ.range : Set (Equiv.Perm Ω))).map Φ.toMonoidHom =
      Subgroup.normalizer (ρ'.range : Set (Equiv.Perm Ω')) := by
    rw [Subgroup.map_equiv_normalizer_eq, hrange]
  set ΦN := (Φ.subgroupMap (Subgroup.normalizer (ρ.range : Set (Equiv.Perm Ω)))).trans
    (MulEquiv.subgroupCongr hnorm) with hΦN
  have hcoe : ∀ z, ((ΦN.symm z : Subgroup.normalizer (ρ.range : Set (Equiv.Perm Ω))) :
      Equiv.Perm Ω) = Φ.symm z := fun z => by
    apply Φ.injective
    rw [MulEquiv.apply_symm_apply]
    exact congrArg Subtype.val (ΦN.apply_symm_apply z)
  refine ⟨QuotientGroup.congr _ _ ΦN ?_⟩
  ext y
  change y ∈ Subgroup.map ΦN.toMonoidHom _ ↔ _
  rw [Subgroup.mem_map_equiv, Subgroup.mem_subgroupOf, Subgroup.mem_subgroupOf, hcoe,
    ← Subgroup.mem_map_equiv, hrange]

end Transport

variable {p f : ℕ} {K : Type} [Field K]

@[expose] noncomputable def unitaryProjLineAction (h : UnitaryFieldData p f K) (n : ℕ) :
    unitaryPSU h n →* Equiv.Perm (isotropicLines h n) :=
  QuotientGroup.lift (unitaryScalars h n) (MulAction.toPermHom _ _) fun _ hg =>
    Equiv.ext fun L => Subtype.ext (smul_submodule_of_mem_normOneScalars hg L)

noncomputable abbrev unitaryLineNormalizer (h : UnitaryFieldData p f K) (n : ℕ) :
    Subgroup (Equiv.Perm (isotropicLines h n)) :=
  Subgroup.normalizer ((unitaryProjLineAction h n).range : Set (Equiv.Perm (isotropicLines h n)))

theorem unitaryProjLineAction_injective (h : UnitaryFieldData p f K) {n : ℕ} (hn : 2 ≤ n) :
    Function.Injective (unitaryProjLineAction h n) := by
  rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
  intro x hx
  obtain ⟨g, rfl⟩ := QuotientGroup.mk'_surjective (unitaryScalars h n) x
  have hx' : MulAction.toPermHom (unitarySU p f K n) (isotropicLines h n) g = 1 := hx
  have hg : g ∈ unitaryScalars h n := by
    rw [← unitary_isotropic_kernel h hn]
    exact hx'
  exact (QuotientGroup.eq_one_iff g).mpr hg

theorem exists_transportLines (h : UnitaryFieldData p f K) {r ε : ℕ}
    {R : Matrix (Fin (2 * r + ε)) (HypIndex r ε) K} (hR : IsHypTransport h R) :
    ∃ j : hypIsotropicLines h r ε ≃ isotropicLines h (2 * r + ε), ∀ x : hypPSU h r ε,
      j.permCongr (hypProjLineAction h r ε x) =
        unitaryProjLineAction h (2 * r + ε) (hypProjTransport h hR x) := by
  set T := transportSubspace h hR
  let j : hypIsotropicLines h r ε ≃ isotropicLines h (2 * r + ε) :=
    { toFun := fun L => ⟨T L, (transportSubspace_mem_isotropicLines hR L).mpr L.2⟩
      invFun := fun L' => ⟨T.symm L', (transportSubspace_mem_isotropicLines hR _).mp
        (by rw [OrderIso.apply_symm_apply]; exact L'.2)⟩
      left_inv := fun L => Subtype.ext (T.symm_apply_apply L)
      right_inv := fun L' => Subtype.ext (T.apply_symm_apply L') }
  have hj : ∀ (g : hypSU h r ε) (L : hypIsotropicLines h r ε),
      j (g • L) = hypTransport h hR g • j L := fun g L =>
    Subtype.ext (transportSubspace_smul hR g L)
  refine ⟨j, fun x => ?_⟩
  obtain ⟨g, rfl⟩ := hypProj_surjective h r ε x
  rw [hypProjTransport_hypProj]
  refine Equiv.ext fun L' => ?_
  obtain ⟨L, rfl⟩ := j.surjective L'
  rw [Equiv.permCongr_apply, Equiv.symm_apply_apply]
  exact hj g L

theorem unitary_classical_model_outer_normalizer {H : Type} [Group H] {n p f : ℕ}
    (hH : StatedClassicalModel H .PSU n p f) :
    (∃ (K : Type) (_ : Field K) (h : UnitaryFieldData p f K), Nonempty (H ≃* unitaryPSU h n)) ∧
    ∀ (K : Type) [Field K] (h : UnitaryFieldData p f K), (H ≃* unitaryPSU h n) →
      Function.Injective (unitaryProjLineAction h n) ∧
      Nonempty (Outer H ≃* unitaryLineNormalizer h n ⧸
        (unitaryProjLineAction h n).range.subgroupOf (unitaryLineNormalizer h n)) ∧
      (Group.IsSolvable (Outer H) ↔ Group.IsSolvable (unitaryLineNormalizer h n ⧸
        (unitaryProjLineAction h n).range.subgroupOf (unitaryLineNormalizer h n))) := by
  obtain ⟨⟨hp, hf, hn3, -⟩, K₀, _, _, hcard, ⟨e₀⟩⟩ := hH
  refine ⟨⟨K₀, inferInstance, ⟨hp, hf, by rw [hcard, ← pow_mul, mul_comm]⟩,
    ⟨e₀.trans (unitaryPSUEquiv _ (by omega)).symm⟩⟩, fun K _ h e => ?_⟩
  obtain ⟨r, ε, hε, rfl⟩ : ∃ r ε, ε ≤ 1 ∧ n = 2 * r + ε := ⟨n / 2, n % 2, by omega, by omega⟩
  have hr : 1 ≤ r := by omega
  obtain ⟨R, hR⟩ := exists_isHypTransport (r := r) (ε := ε) h
  obtain ⟨j, hj⟩ := exists_transportLines h hR
  obtain ⟨E⟩ := nonempty_normalizerQuotient_mulEquiv j (hypProjTransport h hR) hj
  have hO₁ := outer_isomorphism e
  have hO₂ := outer_isomorphism (hypProjTransport h hR).symm
  obtain ⟨⟨e₁, -⟩, -⟩ := hO₁
  obtain ⟨⟨e₂, -⟩, -⟩ := hO₂
  have F := ((e₁.trans e₂).trans (linePermOuterEquiv h hr hε)).trans E
  exact ⟨unitaryProjLineAction_injective h (by omega), ⟨F⟩,
    ⟨fun _ => Group.isSolvable_of_surjective (f := F.toMonoidHom) F.surjective,
      fun _ => Group.isSolvable_of_surjective (f := F.symm.toMonoidHom) F.symm.surjective⟩⟩

end CFSG.LocalAnalysis.ComponentInitial.UnitaryHigher
