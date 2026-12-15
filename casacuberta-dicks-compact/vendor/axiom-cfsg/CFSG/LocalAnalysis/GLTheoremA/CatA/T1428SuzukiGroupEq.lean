/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/GLTheoremA/CatA/T1428SuzukiGroupEq.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Catalog
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.GLTheoremA.CatA.T1428SuzukiModelBridge
public import CFSG.LocalAnalysis.GLTheoremA.CatA.T1428SuzukiTorus
public import CFSG.LocalAnalysis.GLTheoremA.CatA.T1428SuzukiUnipotent
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.SignalizerFunctorTheorem.NearModels.Unitary.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Measurability.Init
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
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Generated
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Torus

public section

namespace CFSG.LocalAnalysis.GLTheoremA

open TauCeti

theorem suzukiS_eq_unipotentMatrix (m : ℕ) (u v : GaloisField 2 (2 * m + 1)) :
    CFSG.Blueprint.suzukiS m u v =
      TauCeti.Suzuki.unipotentMatrix m u (v + u ^ (2 ^ (m + 1) + 1)) := by
  have hv : u ^ (2 ^ (m + 1) + 1) + (v + u ^ (2 ^ (m + 1) + 1)) = v := by
    rw [← add_assoc, add_comm (u ^ (2 ^ (m + 1) + 1)) v, add_assoc,
      CharTwo.add_self_eq_zero, add_zero]
  have h := suzukiS_eq_unipotent m u (v + u ^ (2 ^ (m + 1) + 1))
  rwa [hv] at h

theorem blueprint_suzukiGroup_eq_tauCeti (m : ℕ) :
    CFSG.Blueprint.suzukiGroup m (GaloisField 2 (2 * m + 1)) = TauCeti.suzukiGroup m := by
  refine le_antisymm ?_ ?_
  ·
    refine (Subgroup.closure_le (TauCeti.suzukiGroup m)).mpr ?_
    rintro g (⟨u, v, hg⟩ | ⟨l, hg⟩ | hg)
    · have hg' : g = TauCeti.Suzuki.unipotent m u (v + u ^ (2 ^ (m + 1) + 1)) := by
        apply Matrix.GeneralLinearGroup.ext
        intro i j
        rw [hg, suzukiS_eq_unipotentMatrix, TauCeti.Suzuki.coe_unipotent]
      rw [hg']
      exact TauCeti.Suzuki.unipotent_mem_suzukiGroup (n := m) _ _
    · have hg' : g = TauCeti.Suzuki.torus m (l ^ (1 + 2 ^ m)) := by
        apply Matrix.GeneralLinearGroup.ext
        intro i j
        rw [hg, suzukiD_eq_torusMatrix, TauCeti.Suzuki.coe_torus]
      rw [hg']
      exact TauCeti.Suzuki.torus_mem_suzukiGroup (m := m) _
    · have hg' : g = TauCeti.Suzuki.weyl m := by
        apply Matrix.GeneralLinearGroup.ext
        intro i j
        rw [hg, suzukiW_eq_weylMatrix, TauCeti.Suzuki.coe_weyl]
      rw [hg']
      exact TauCeti.Suzuki.weyl_mem_suzukiGroup
  ·
    rw [TauCeti.Suzuki.suzukiGroup_le_iff]
    refine ⟨?_, ?_⟩
    · intro a b
      refine Subgroup.subset_closure (Or.inl ⟨a, a ^ (2 ^ (m + 1) + 1) + b, ?_⟩)
      rw [TauCeti.Suzuki.coe_unipotent, suzukiS_eq_unipotent]
    · refine Subgroup.subset_closure (Or.inr (Or.inr ?_))
      rw [TauCeti.Suzuki.coe_weyl]
      exact (suzukiW_eq_weylMatrix m).symm

end CFSG.LocalAnalysis.GLTheoremA
