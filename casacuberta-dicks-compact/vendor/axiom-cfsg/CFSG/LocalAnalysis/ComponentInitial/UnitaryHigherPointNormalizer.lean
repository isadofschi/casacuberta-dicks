/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentInitial/UnitaryHigherPointNormalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.ClassicalGroups.UnitaryFlag.GramForm
public import CFSG.ClassicalGroups.UnitaryFlag.GroupData
public import CFSG.ClassicalGroups.UnitaryFlag.HyperbolicData
public import CFSG.ClassicalGroups.UnitaryFlag.ModelTransport
public import CFSG.ClassicalGroups.UnitaryFlag.OrderSylow
public import CFSG.Fischer.F4
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagData
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.LinearUnitaryField
public import CFSG.LocalAnalysis.ComponentInitial.SymplecticFlagData
public import CFSG.LocalAnalysis.ComponentInitial.SymplecticTorusWeylMatrices
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherFlagExtension
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherFlagSplitting
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherIntrinsicPoints
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherMaximalParabolics
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherParabolicData
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherStabilizerNormalizer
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Combinatorics.SimpleGraph.Bipartite
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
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
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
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
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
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
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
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
open CFSG.LocalAnalysis.ComponentInitial.StabilizerNormalizer
open CFSG.ComponentClassification.OuterAutomorphisms (Outer inner)
open scoped Pointwise

variable {p f : ℕ} {K : Type} [Field K] {r ε : ℕ}

noncomputable abbrev lineNormalizer (h : UnitaryFieldData p f K) (r ε : ℕ) :
    Subgroup (Equiv.Perm (hypIsotropicLines h r ε)) :=
  Subgroup.normalizer ((hypProjLineAction h r ε).range : Set (Equiv.Perm (hypIsotropicLines h r ε)))

variable (h : UnitaryFieldData p f K)

@[expose, instance_reducible] noncomputable def hypProjLineMulAction :
    MulAction (hypPSU h r ε) (hypIsotropicLines h r ε) :=
  MulAction.compHom _ (hypProjLineAction h r ε)

attribute [local instance] hypProjLineMulAction

theorem toPermHom_hypProjLine :
    MulAction.toPermHom (hypPSU h r ε) (hypIsotropicLines h r ε) = hypProjLineAction h r ε :=
  MonoidHom.ext fun _ => Equiv.ext fun _ => rfl

theorem faithfulSMul_hypProjLine (hn : 2 ≤ 2 * r + ε) :
    FaithfulSMul (hypPSU h r ε) (hypIsotropicLines h r ε) :=
  ⟨fun hxy => hypProjLineAction_injective h hn (Equiv.ext hxy)⟩

theorem stabilizer_hypProjLine (L : hypIsotropicLines h r ε) :
    MulAction.stabilizer (hypPSU h r ε) L =
      projIsoStabilizer h r ε (L : Submodule K (HypIndex r ε → K)) := by
  ext x
  obtain ⟨g, rfl⟩ := hypProj_surjective h r ε x
  rw [MulAction.mem_stabilizer_iff, ← Subgroup.mem_comap, comap_projIsoStabilizer,
    mem_isoStabilizer]
  exact ⟨fun hg => congrArg Subtype.val hg, fun hg => Subtype.ext hg⟩

theorem stabilizer_hypProjLine_injective (hr : 1 ≤ r) (hε : ε ≤ 1) :
    Function.Injective (MulAction.stabilizer (hypPSU h r ε) :
      hypIsotropicLines h r ε → Subgroup (hypPSU h r ε)) := by
  intro L L' hLL'
  obtain ⟨-, -, hinj⟩ := unitary_maximal_parabolics h hr hε
  refine Subtype.ext (hinj (ne_bot_and_isotropic_of_mem_hypIsotropicLines h L.2)
    (ne_bot_and_isotropic_of_mem_hypIsotropicLines h L'.2) ?_)
  rw [← stabilizer_hypProjLine, ← stabilizer_hypProjLine]
  exact hLL'

theorem exists_map_stabilizer_hypProjLine (hr : 1 ≤ r) (hε : ε ≤ 1)
    (α : MulAut (hypPSU h r ε)) (L : hypIsotropicLines h r ε) :
    ∃ L' : hypIsotropicLines h r ε, (MulAction.stabilizer (hypPSU h r ε) L).map α.toMonoidHom =
      MulAction.stabilizer (hypPSU h r ε) L' := by
  obtain ⟨-, -, -, hφ⟩ := unitary_intrinsic_point_stabilizers h hr hε
  obtain ⟨φ, hφ⟩ := hφ α
  refine ⟨φ L, ?_⟩
  rw [stabilizer_hypProjLine, stabilizer_hypProjLine]
  exact (hφ L (φ L)).mpr rfl

@[expose] noncomputable def linePerm (hr : 1 ≤ r) (hε : ε ≤ 1) :
    MulAut (hypPSU h r ε) →* Equiv.Perm (hypIsotropicLines h r ε) :=
  stabPerm (stabilizer_hypProjLine_injective h hr hε) (exists_map_stabilizer_hypProjLine h hr hε)

variable (hr : 1 ≤ r) (hε : ε ≤ 1)

theorem map_projIsoStabilizer_linePerm (α : MulAut (hypPSU h r ε))
    (L : hypIsotropicLines h r ε) :
    (projIsoStabilizer h r ε (L : Submodule K (HypIndex r ε → K))).map α.toMonoidHom =
      projIsoStabilizer h r ε (linePerm h hr hε α L : Submodule K (HypIndex r ε → K)) := by
  rw [← stabilizer_hypProjLine, ← stabilizer_hypProjLine]
  exact map_stabilizer_stabPerm _ _ α L

theorem eq_linePerm_iff (α : MulAut (hypPSU h r ε)) (π : Equiv.Perm (hypIsotropicLines h r ε)) :
    π = linePerm h hr hε α ↔ ∀ L : hypIsotropicLines h r ε,
      (projIsoStabilizer h r ε (L : Submodule K (HypIndex r ε → K))).map α.toMonoidHom =
        projIsoStabilizer h r ε (π L : Submodule K (HypIndex r ε → K)) := by
  rw [linePerm, eq_stabPerm_iff]
  simp only [stabilizer_hypProjLine]

theorem linePerm_conj (α : MulAut (hypPSU h r ε)) (g : hypPSU h r ε) :
    linePerm h hr hε α * hypProjLineAction h r ε g * (linePerm h hr hε α)⁻¹ =
      hypProjLineAction h r ε (α g) := by
  rw [← toPermHom_hypProjLine]
  exact stabPerm_conj _ _ α g

theorem linePerm_injective : Function.Injective (linePerm h hr hε) := by
  have := faithfulSMul_hypProjLine h (r := r) (ε := ε) (by omega)
  exact stabPerm_injective _ _

theorem range_linePerm : (linePerm h hr hε).range = lineNormalizer h r ε := by
  have := faithfulSMul_hypProjLine h (r := r) (ε := ε) (by omega)
  rw [lineNormalizer, ← toPermHom_hypProjLine]
  exact range_stabPerm _ _

theorem map_inner_linePerm :
    (inner (hypPSU h r ε)).map (linePerm h hr hε) = (hypProjLineAction h r ε).range := by
  rw [← toPermHom_hypProjLine]
  exact map_inner_stabPerm _ _

@[expose] noncomputable def linePermEquiv : MulAut (hypPSU h r ε) ≃* lineNormalizer h r ε :=
  (MonoidHom.ofInjective (linePerm_injective h hr hε)).trans
    (MulEquiv.subgroupCongr (range_linePerm h hr hε))

theorem coe_linePermEquiv (α : MulAut (hypPSU h r ε)) :
    (linePermEquiv h hr hε α : Equiv.Perm (hypIsotropicLines h r ε)) = linePerm h hr hε α :=
  rfl

theorem map_inner_linePermEquiv :
    (inner (hypPSU h r ε)).map (linePermEquiv h hr hε : MulAut (hypPSU h r ε) →* _) =
      (hypProjLineAction h r ε).range.subgroupOf (lineNormalizer h r ε) := by
  ext y
  rw [Subgroup.mem_subgroupOf]
  constructor
  · rintro ⟨α, hα, rfl⟩
    exact (map_inner_linePerm h hr hε).le ⟨α, hα, rfl⟩
  · intro hy
    obtain ⟨α, hα, hy'⟩ := (map_inner_linePerm h hr hε).ge hy
    exact ⟨α, hα, Subtype.ext hy'⟩

@[expose] noncomputable def linePermOuterEquiv :
    Outer (hypPSU h r ε) ≃*
      lineNormalizer h r ε ⧸ (hypProjLineAction h r ε).range.subgroupOf (lineNormalizer h r ε) :=
  QuotientGroup.congr (inner _) _ (linePermEquiv h hr hε) (map_inner_linePermEquiv h hr hε)

theorem linePermOuterEquiv_mk (α : MulAut (hypPSU h r ε)) :
    linePermOuterEquiv h hr hε (α : Outer (hypPSU h r ε)) =
      ((linePermEquiv h hr hε α : lineNormalizer h r ε) : lineNormalizer h r ε ⧸
        (hypProjLineAction h r ε).range.subgroupOf (lineNormalizer h r ε)) :=
  QuotientGroup.congr_mk _ _ _ _ α

theorem unitary_point_permutation_normalizer :
    Function.Injective (hypProjLineAction h r ε) ∧
    (∀ (α : MulAut (hypPSU h r ε)) (π : Equiv.Perm (hypIsotropicLines h r ε)),
      π = linePerm h hr hε α ↔ ∀ L : hypIsotropicLines h r ε,
        (projIsoStabilizer h r ε (L : Submodule K (HypIndex r ε → K))).map α.toMonoidHom =
          projIsoStabilizer h r ε (π L : Submodule K (HypIndex r ε → K))) ∧
    Function.Injective (linePerm h hr hε) ∧
    (linePerm h hr hε).range = lineNormalizer h r ε ∧
    (∀ α : MulAut (hypPSU h r ε),
      (linePermEquiv h hr hε α : Equiv.Perm (hypIsotropicLines h r ε)) = linePerm h hr hε α) ∧
    (∀ (α : MulAut (hypPSU h r ε)) (g : hypPSU h r ε),
      linePerm h hr hε α * hypProjLineAction h r ε g * (linePerm h hr hε α)⁻¹ =
        hypProjLineAction h r ε (α g)) ∧
    (inner (hypPSU h r ε)).map (linePerm h hr hε) = (hypProjLineAction h r ε).range ∧
    ∀ α : MulAut (hypPSU h r ε), linePermOuterEquiv h hr hε (α : Outer (hypPSU h r ε)) =
      ((linePermEquiv h hr hε α : lineNormalizer h r ε) : lineNormalizer h r ε ⧸
        (hypProjLineAction h r ε).range.subgroupOf (lineNormalizer h r ε)) :=
  ⟨hypProjLineAction_injective h (by omega), eq_linePerm_iff h hr hε, linePerm_injective h hr hε,
    range_linePerm h hr hε, coe_linePermEquiv h hr hε, linePerm_conj h hr hε,
    map_inner_linePerm h hr hε, linePermOuterEquiv_mk h hr hε⟩

end CFSG.LocalAnalysis.ComponentInitial.UnitaryHigher
