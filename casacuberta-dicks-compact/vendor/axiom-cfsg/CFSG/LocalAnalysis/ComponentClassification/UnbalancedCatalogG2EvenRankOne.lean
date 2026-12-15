/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/UnbalancedCatalogG2EvenRankOne.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.Braid
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RankOneCentralImage
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenCalculus
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenWeyl
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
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
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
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
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.ComponentClassification.UnbalancedCatalog

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley

variable {K : Type} [Field K]

@[expose] def g2RankOne (K : Type) [Field K] (i : Fin Tag.G2.rank) : Subgroup (ModGL .G2 K) :=
  Subgroup.closure (Set.range (xUnit .G2 K i) ∪ Set.range (yUnit .G2 K i))

theorem xUnit_mem_g2RankOne (i : Fin Tag.G2.rank) (c : K) : xUnit .G2 K i c ∈ g2RankOne K i :=
  Subgroup.subset_closure (Or.inl ⟨c, rfl⟩)

theorem yUnit_mem_g2RankOne (i : Fin Tag.G2.rank) (c : K) : yUnit .G2 K i c ∈ g2RankOne K i :=
  Subgroup.subset_closure (Or.inr ⟨c, rfl⟩)

theorem weylElt_mem_g2RankOne (i : Fin Tag.G2.rank) (t : Kˣ) :
    weylElt .G2 K i t ∈ g2RankOne K i := by
  rw [weylElt_eq_xUnit_mul]
  exact mul_mem (mul_mem (xUnit_mem_g2RankOne i _) (yUnit_mem_g2RankOne i _))
    (xUnit_mem_g2RankOne i _)

theorem torusElt_mem_g2RankOne (i : Fin Tag.G2.rank) (t : Kˣ) :
    torusElt .G2 K i t ∈ g2RankOne K i :=
  mul_mem (weylElt_mem_g2RankOne i t) (weylElt_mem_g2RankOne i (-1))

theorem g2RankOne_le_adjointGroup (i : Fin Tag.G2.rank) : g2RankOne K i ≤ adjointGroup .G2 K := by
  refine (Subgroup.closure_le _).2 ?_
  rintro _ (⟨c, rfl⟩ | ⟨c, rfl⟩)
  · exact xUnit_mem_adjointGroup i c
  · exact yUnit_mem_adjointGroup i c

theorem weylElt_mul_self [CharP K 2] (i : Fin Tag.G2.rank) :
    weylElt .G2 K i 1 * weylElt .G2 K i 1 = 1 := by
  have h := weylElt_one_sq (τ := .G2) (R := K) i
  have hneg : (-1 : Kˣ) = 1 := Units.ext (by simp [CharTwo.neg_eq])
  rw [sq, hneg, torusElt_one] at h
  exact h

theorem weylElt_inv [CharP K 2] (i : Fin Tag.G2.rank) :
    (weylElt .G2 K i 1)⁻¹ = weylElt .G2 K i 1 :=
  inv_eq_of_mul_eq_one_right (weylElt_mul_self i)

theorem g2_rank_one [CharP K 2] (i : Fin Tag.G2.rank) :
    ∃ ρ : SL2 K →* ModGL .G2 K,
      (∀ c, ρ (uSL c) = xUnit .G2 K i c) ∧ (∀ c, ρ (vSL c) = yUnit .G2 K i c) ∧
      (∀ t, ρ (HSL t) = torusElt .G2 K i t) ∧ ρ WSL = weylElt .G2 K i 1 ∧
      ρ.range = g2RankOne K i ∧ Function.Injective ρ ∧
      (∀ (g : SL2 K) (hc : (g : Matrix (Fin 2) (Fin 2) K) 1 0 = 0),
        ρ g = torusElt .G2 K i (Units.mk0 _ (SL2_apply_zero_zero_ne_zero hc)) *
          xUnit .G2 K i ((g : Matrix (Fin 2) (Fin 2) K) 0 1 /
            (g : Matrix (Fin 2) (Fin 2) K) 0 0)) ∧
      ∀ (g : SL2 K) (hc : (g : Matrix (Fin 2) (Fin 2) K) 1 0 ≠ 0),
        ρ g = xUnit .G2 K i ((g : Matrix (Fin 2) (Fin 2) K) 0 0 /
            (g : Matrix (Fin 2) (Fin 2) K) 1 0) *
          torusElt .G2 K i (Units.mk0 (-1 / (g : Matrix (Fin 2) (Fin 2) K) 1 0)
            (div_ne_zero (neg_ne_zero.2 one_ne_zero) hc)) * weylElt .G2 K i 1 *
          xUnit .G2 K i ((g : Matrix (Fin 2) (Fin 2) K) 1 1 /
            (g : Matrix (Fin 2) (Fin 2) K) 1 0) := by
  obtain ⟨ρ, hu, hv, hH, hW, hrange, hker, -, -⟩ :=
    exceptional_ordinary_rank_one_central_image .G2 K i
  have hn2 : weylElt .G2 K i 1 ^ 2 = torusEltHom .G2 K i (-1) := weylElt_one_sq .G2 K i
  obtain ⟨ρ', ⟨hu', hH', hW'⟩, huniq, -, -, -, hcell0, hcell⟩ :=
    exceptional_rank_one_Gaussian_realization (xUnitHom .G2 K i) (torusEltHom .G2 K i)
      (weylElt .G2 K i 1) (fun t s => torusElt_mul_xUnit_mul_inv i t s) hn2
      (fun t => weylElt_mul_torusElt_mul_inv i t)
      (fun s hs => weylElt_mul_xUnit_mul_weylElt i hs)
  have hρ : ρ = ρ' := huniq ρ (fun s => hu s) (fun t => hH t) hW
  refine ⟨ρ, hu, hv, hH, hW, hrange, ?_, fun g hc => ?_, fun g hc => ?_⟩
  · rw [injective_iff_map_eq_one]
    intro g hg
    obtain ⟨l, hl, hgl⟩ := hker g hg
    have hl1 : (l : K) = 1 := by
      have h' : ((l : K) - 1) ^ 2 = 0 := by
        linear_combination hl + (1 - (l : K)) * (CharTwo.two_eq_zero (R := K))
      exact sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h')
    refine Subtype.ext ?_
    rw [hgl, hl1, one_smul]
    rfl
  · rw [hρ, hcell0 g hc]
    rfl
  · rw [hρ, hcell g hc]
    rfl

end CFSG.ComponentClassification.UnbalancedCatalog
