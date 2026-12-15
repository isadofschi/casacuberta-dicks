/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentInitial/LinearHigherAutomorphismGeneration.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagData
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherAutomorphismData
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherAutomorphismTransport
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherExtremalParabolics
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherIncidenceGraph
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherParabolicData
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherTypePreserving
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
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
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.IsDiag
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Diagonal.Bruhat
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection

public section

namespace CFSG.LocalAnalysis.ComponentInitial

namespace LinearFlag

open Matrix Module Subgroup ProjectiveGeometry

variable {K : Type*} [Field K] {n : ℕ}

theorem automorphism_generation [Finite K] (hn : 3 ≤ n) :
    standardAutGroup n K = ⊤ ∧
      ∀ α : MulAut (projectiveSL n K), ∃ (A : GL (Fin n) K) (σ : K ≃+* K) (ε : ℕ), ε ≤ 1 ∧
        α = conjAut n K A * fieldAut n K σ * dualAut n K ^ ε := by
  classical
  obtain ⟨p, hchar⟩ := CharP.exists K
  have hp : Fact p.Prime := ⟨CharP.char_is_prime K p⟩
  obtain ⟨-, -, -, -, -, -, haut⟩ := incidence_graph (K := K) p hn
  obtain ⟨hE, -, -, -, -⟩ := intrinsic_extremal_parabolics (K := K) p hn
  have htrans := standard_automorphism_transport (K := K) (n := n)
  have hδδ : dualAut n K * dualAut n K = 1 := htrans.2.2.2.1
  have hmemL : ∀ L : Submodule K (Fin n → K), finrank K L = 1 →
      projStabilizer L ∈ extremalParabolics (projectiveSL n K) p := fun L hL => by
    rw [hE]
    exact Or.inl ⟨L, hL, rfl⟩
  have hform : ∀ α : MulAut (projectiveSL n K), ∃ (A : GL (Fin n) K) (σ : K ≃+* K) (ε : ℕ),
      ε ≤ 1 ∧ α = conjAut n K A * fieldAut n K σ * dualAut n K ^ ε := by
    intro α
    obtain ⟨Φ, hΦ, hpres⟩ := haut α
    rcases hpres with ⟨hpp, -⟩ | ⟨hph, -⟩
    ·
      obtain ⟨A, σ, hα⟩ := type_preserving_automorphisms hn α fun L hL => by
        obtain ⟨L', hL', hL'eq⟩ := hpp ⟨_, hmemL L hL⟩ ⟨L, hL, rfl⟩
        rw [hΦ] at hL'eq
        exact ⟨L', hL', hL'eq⟩
      exact ⟨A, σ, 0, zero_le_one, by rw [pow_zero, mul_one, hα]⟩
    ·
      obtain ⟨B, σ, hδα⟩ := type_preserving_automorphisms hn (dualAut n K * α) fun L hL => by
        obtain ⟨H, hH, hHeq⟩ := hph ⟨_, hmemL L hL⟩ ⟨L, hL, rfl⟩
        rw [hΦ] at hHeq
        refine ⟨dotOrth H, ?_, ?_⟩
        · rw [finrank_dotOrth, hH]
          omega
        · change (projStabilizer L).map ((dualAut n K : projectiveSL n K →* projectiveSL n K).comp
            (α : projectiveSL n K →* projectiveSL n K)) = _
          rw [← Subgroup.map_map, hHeq, htrans.2.2.2.2.2.2.2.2.1]
      refine ⟨GeneralLinearGroup.inverseTranspose B, σ, 1, le_rfl, ?_⟩
      have hα : α = dualAut n K * (conjAut n K B * fieldAut n K σ) := by
        rw [← hδα, ← mul_assoc, hδδ, one_mul]
      rw [hα, pow_one]
      symm
      calc conjAut n K (GeneralLinearGroup.inverseTranspose B) * fieldAut n K σ * dualAut n K
          _ = dualAut n K * conjAut n K B * dualAut n K *
              (dualAut n K * fieldAut n K σ * dualAut n K) * dualAut n K := by
            rw [htrans.2.2.2.2.1 B, htrans.2.2.2.2.2.1 σ]
          _ = dualAut n K * conjAut n K B * (dualAut n K * dualAut n K) * fieldAut n K σ *
              (dualAut n K * dualAut n K) := by group
          _ = dualAut n K * (conjAut n K B * fieldAut n K σ) := by
            rw [hδδ]
            group
  refine ⟨eq_top_iff.mpr fun α _ => ?_, hform⟩
  obtain ⟨A, σ, ε, -, rfl⟩ := hform α
  refine mul_mem (mul_mem ?_ ?_) (pow_mem (dualAut_mem_standardAutGroup) ε)
  · exact semilinearAutGroup_le_standardAutGroup
      (linearAutGroup_le_semilinearAutGroup (conjAut_mem_linearAutGroup A))
  · exact semilinearAutGroup_le_standardAutGroup (fieldAut_mem_semilinearAutGroup σ)

end LinearFlag

end CFSG.LocalAnalysis.ComponentInitial
