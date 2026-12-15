/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/PartOne/S12/ModelTransport.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.Adapters.LinearFieldTransport
import CFSG.Adapters.RankTwoModelTransports
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.RankThreeEvenDefs
import CFSG.ClassicalInvolution.SmallCases.UpgradeCoverClassical
public import CFSG.Foundations.KCore
import CFSG.Foundations.MaxCardThompson
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.PGLModelDefs
import CFSG.Open.PGLModelStated
public import CFSG.Open.StatedAPI
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Bool
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.Presentation.GroupPresentation
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Presentation

public section

namespace CFSG.RankThree.PartOne

open Matrix CFSG.Assembly.LowTwoRank
open CFSG.Assembly.RankThreeEven (projImage projSL projSU projSp projOmegaMinus)
open CFSG.Adapters.RankTwoModelTransports
  (glCongr glCongr_statedScalars glCongr_statedSU statedProjCongr statedProjEquivMapMk)
open CFSG.ClassicalInvolution.Upgrade
  (glCongr_statedSL glCongr_statedSp map_statedOmega statedQuadMinus_comp irreducible_map)

noncomputable def statedProjEquivOfGLEquiv {ι : Type} [Fintype ι] [DecidableEq ι] {K L : Type}
    [Field K] [Field L] (Φ : GL ι K ≃* GL ι L) {H : Subgroup (GL ι K)}
    {H' : Subgroup (GL ι L)} {P : Subgroup (ProjGenLinGroup ι L)}
    (hH : H.map Φ.toMonoidHom = H')
    (hZ : (StatedScalars ι K).map Φ.toMonoidHom = StatedScalars ι L) (hP : projImage H' = P) :
    StatedProj H ≃* P :=
  (statedProjCongr Φ hH hZ).trans ((statedProjEquivMapMk H').trans (MulEquiv.subgroupCongr hP))

theorem statedSL_eq_det_ker (n : ℕ) (K : Type) [Field K] :
    StatedSL n K = (GeneralLinearGroup.det : GL (Fin n) K →* Kˣ).ker :=
  CFSG.Open.StatedAPI.statedSL_eq_ker_det n K

theorem projImage_statedSL_eq_projSL (n : ℕ) (K : Type) [Field K] :
    projImage (StatedSL n K) = projSL n K :=
  CFSG.PGLModel.projImage_statedSL n K

theorem statedSU_eq_closure_det (n q : ℕ) (K : Type) [Field K] :
    StatedSU n q K = Subgroup.closure {A : GL (Fin n) K | GeneralLinearGroup.det A = 1 ∧
      ((A : Matrix (Fin n) (Fin n) K).map (· ^ q))ᵀ * (A : Matrix (Fin n) (Fin n) K) = 1} :=
  CFSG.PGLModel.statedSU_eq_closure_det n q K

theorem projImage_statedSU_eq_projSU (n p f : ℕ) [Fact p.Prime] :
    projImage (StatedSU n (p ^ f) (GaloisField p (2 * f))) = projSU n p f :=
  CFSG.PGLModel.projImage_statedSU n p f

theorem projImage_statedSp_eq_projSp (n : ℕ) (K : Type) [Field K] :
    projImage (StatedSp n K) = projSp n K :=
  CFSG.PGLModel.projImage_statedSp n K

theorem projImage_statedOmegaMinus_eq_projOmegaMinus (n : ℕ) (K : Type) [Field K] (b c : K) :
    projImage (StatedOmega (StatedQuadMinus n K b c)) = projOmegaMinus (n - 1) K b c :=
  CFSG.PGLModel.projImage_statedOmegaMinus n K b c

theorem projSL_of_statedClassicalModel {G : Type} [Group G] {n f : ℕ}
    (h : StatedClassicalModel G .PSL n 2 f) :
    Nonempty (G ≃* projSL n (GaloisField 2 f)) := by
  obtain ⟨hadm, K, _, _, hK, ⟨e⟩⟩ := h
  have hf : 0 < f := hadm.2.1
  let φ : K ≃+* GaloisField 2 f := CFSG.ClassicalModels.finiteFieldEquivGaloisField K 2 f hf hK
  exact ⟨e.trans (statedProjEquivOfGLEquiv (glCongr φ) (glCongr_statedSL φ n)
    (glCongr_statedScalars φ) (projImage_statedSL_eq_projSL n _))⟩

theorem projSp_of_statedClassicalModel {G : Type} [Group G] {n f : ℕ}
    (h : StatedClassicalModel G .PSp n 2 f) :
    Nonempty (G ≃* projSp n (GaloisField 2 f)) := by
  obtain ⟨hadm, K, _, _, hK, ⟨e⟩⟩ := h
  have hf : 0 < f := hadm.2.1
  let φ : K ≃+* GaloisField 2 f := CFSG.ClassicalModels.finiteFieldEquivGaloisField K 2 f hf hK
  exact ⟨e.trans (statedProjEquivOfGLEquiv (glCongr φ) (glCongr_statedSp φ n)
    (glCongr_statedScalars φ) (projImage_statedSp_eq_projSp n _))⟩

theorem projSU_of_statedClassicalModel {G : Type} [Group G] {n f : ℕ}
    (h : StatedClassicalModel G .PSU n 2 f) :
    Nonempty (G ≃* projSU n 2 f) := by
  obtain ⟨hadm, K, _, _, hK, ⟨e⟩⟩ := h
  have hf1 : 1 ≤ f := hadm.2.1
  have hf : 0 < 2 * f := by omega
  have hK' : Nat.card K = 2 ^ (2 * f) := by rw [hK, ← pow_mul, mul_comm]
  let φ : K ≃+* GaloisField 2 (2 * f) :=
    CFSG.ClassicalModels.finiteFieldEquivGaloisField K 2 (2 * f) hf hK'
  exact ⟨e.trans (statedProjEquivOfGLEquiv (glCongr φ) (glCongr_statedSU φ n (2 ^ f))
    (glCongr_statedScalars φ) (projImage_statedSU_eq_projSU n 2 f))⟩

theorem projOmegaMinus_of_statedClassicalModel {G : Type} [Group G] {n f : ℕ}
    (h : StatedClassicalModel G .POmegaMinus n 2 f) :
    ∃ b c : GaloisField 2 f, (∀ s : GaloisField 2 f, s ^ 2 + b * s + c ≠ 0) ∧
      Nonempty (G ≃* projOmegaMinus (n - 1) (GaloisField 2 f) b c) := by
  obtain ⟨hadm, K, _, _, hK, b, c, hirr, ⟨e⟩⟩ := h
  have hf : 0 < f := hadm.2.1
  let φ : K ≃+* GaloisField 2 f := CFSG.ClassicalModels.finiteFieldEquivGaloisField K 2 f hf hK
  have hΩ := map_statedOmega φ (statedQuadMinus_comp (n := n) (b := b) (c := c) φ rfl rfl)
  exact ⟨φ b, φ c, irreducible_map φ hirr, ⟨e.trans (statedProjEquivOfGLEquiv (glCongr φ) hΩ
    (glCongr_statedScalars φ) (projImage_statedOmegaMinus_eq_projOmegaMinus n _ (φ b) (φ c)))⟩⟩

end CFSG.RankThree.PartOne
