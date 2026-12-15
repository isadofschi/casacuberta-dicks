/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/HardMathSupport/Foote/Coordinator/SplitFrame/Detect/Heis/QPneg.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Detect.Heis.Defs
public import CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Detect.Heis.Normalizer
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalOpposite
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OppositeBorel
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.Refined
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.RootWeightFiltrationSpace
public import CFSG.LieType.Chevalley.RootWeightStabilizersGrading
public import CFSG.LieType.Chevalley.StandardParabolic
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Pairs
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.SeitzReduction.LongRootPairsRoots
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
public import Mathlib.Data.Set.Card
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

namespace CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Heis

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.SeitzReduction
open CFSG.LieType.Steinberg.Adjoint

set_option linter.unusedSectionVars false



variable (τ : Tag) (K : Type) [Field K]

private theorem eq_highRoot_of_height_le (τ : Tag) :
    ∀ α ∈ rootFinset τ, height (highRoot τ) ≤ height α → α = highRoot τ := by
  cases τ <;> decide +kernel

private theorem Qθ_inf_Pneg_of_conj {n : ModGL τ K} (hnC : n ∈ adjointGroup τ K)
    (hnU : conjSub n (Uθ τ K) = Uneg τ K)
    (hle : (Qθ τ K).map (MulAut.conj n⁻¹).toMonoidHom ≤
      EvenOddRadical.oppRadical τ K (Jθ τ)) :
    Qθ τ K ⊓ Pneg τ K = ⊥ := by
  refine eq_bot_iff.2 fun g hg => ?_
  obtain ⟨hgQ, hgP⟩ := hg
  obtain ⟨hgC, hgN⟩ : g ∈ adjointGroup τ K ∧
      g ∈ Subgroup.normalizer (Uneg τ K : Set (ModGL τ K)) := hgP
  have hhC : n⁻¹ * g * n ∈ adjointGroup τ K := mul_mem (mul_mem (inv_mem hnC) hgC) hnC
  have hgU : conjSub g (Uneg τ K) = Uneg τ K := map_conj_eq_of_mem_normalizer hgN
  have hhU : conjSub (n⁻¹ * g * n) (Uθ τ K) = Uθ τ K := by
    rw [conjSub_mul, conjSub_mul, hnU, hgU, ← hnU, ← conjSub_mul, inv_mul_cancel, conjSub_one]
  have hhP : n⁻¹ * g * n ∈ Pθ τ K :=
    normalizer_Uθ_le_Pθ τ K hhC (mem_normalizer_of_conjSub_eq hhU)
  have hhQ : n⁻¹ * g * n ∈ EvenOddRadical.oppRadical τ K (Jθ τ) := by
    simpa [MulAut.conj_apply] using hle (Subgroup.mem_map_of_mem _ hgQ)
  have h1 : n⁻¹ * g * n ∈
      parabolicSubgroup τ K (Jθ τ) ⊓ EvenOddRadical.oppRadical τ K (Jθ τ) := ⟨hhP, hhQ⟩
  rw [EvenOddRadical.parabolicSubgroup_inf_oppRadical, Subgroup.mem_bot] at h1
  rw [Subgroup.mem_bot]
  calc g = n * (n⁻¹ * g * n) * n⁻¹ := by group
    _ = 1 := by rw [h1]; group

theorem Qθ_inf_Pneg : Qθ τ K ⊓ Pneg τ K = ⊥ := by
  obtain ⟨w₀, δ, hinj, hδ, hsq, h₀⟩ := EvenOddRadical.exists_longest τ
  have hht : ∀ v : Fin τ.rank → ℤ, height (w₀ • v) = -height v := fun v => by
    simpa [parabolicDegree, height] using EvenOddRadical.parabolicDegree_longest hinj hδ ∅ v
  have hθ : w₀ • highRoot τ = -highRoot τ :=
    neg_eq_iff_eq_neg.1 (eq_highRoot_of_height_le τ _
      (mem_rootFinset.2 (IsRoot.neg (IsRoot.smul (isRoot_highRoot τ) w₀)))
      (le_of_eq (by rw [height_neg, hht, neg_neg])))
  have hflip : ∀ v : Fin τ.rank → ℤ, (w₀ • v) (iθ τ) = -v (iθ τ) := fun v => by
    have h1 := iform_smul w₀ (highRoot τ) v
    rw [hθ, ← neg_one_smul ℤ (highRoot τ), iform_smul_left, iform_highRoot_apply,
      iform_highRoot_apply] at h1
    exact mul_left_cancel₀ (cθ_ne_zero τ) (by linear_combination (-1 : ℤ) * h1)
  have hδiθ : δ (iθ τ) = iθ τ := by
    have h := hflip (Pi.single (iθ τ) 1)
    rw [hδ] at h
    by_contra hne
    simp [Ne.symm hne] at h
  have hδJ : δ '' Jθ τ = Jθ τ := by
    have hsurj : Function.Surjective δ := Finite.injective_iff_surjective.1 hinj
    ext k
    constructor
    · rintro ⟨i, hi, rfl⟩ h
      exact hi (hinj (h.trans hδiθ.symm))
    · intro hk
      obtain ⟨i, rfl⟩ := hsurj k
      exact ⟨i, fun h => hk (by rw [h]; exact hδiθ), rfl⟩
  obtain ⟨-, hRS, -⟩ := canonical_weyl_root_transport τ K
  have hle := EvenOddRadical.map_conj_longest_parabolicRadical_le (K := K) hinj hδ hsq h₀ (Jθ τ)
  rw [hδJ] at hle
  refine Qθ_inf_Pneg_of_conj τ K (canonicalRep_mem_adjointGroup _ K w₀) ?_ hle
  show (rootSubgroup τ K (highRoot τ)).map _ = _
  rw [hRS w₀ _ (isRoot_highRoot τ), hθ]

end CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Heis
