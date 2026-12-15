/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/AlgebraicGroups/ToralTwistPinningRoots.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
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
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.LangRootRankOneTorus
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.MinimalBorelOvergroups
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OrthogonalUnionBruhat
public import CFSG.LieType.Chevalley.RootCharacterKernelProduct
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.SignKernelComponentBorel
public import CFSG.LieType.Chevalley.SignKernelSimpleWeyl
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Pairs
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.CentralTwoKernelComponents
public import CFSG.LocalAnalysis.ComponentClassification.LocalComponents
public import CFSG.LocalAnalysis.ComponentClassification.OddKernelNormalizers
public import CFSG.LocalAnalysis.ComponentClassification.OddKernelTwoComponents
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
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
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.Ring.Subring.Basic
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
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
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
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
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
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

namespace CFSG.LieType.AlgebraicGroups

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg.Adjoint

section Roots

variable {τ : Tag} {M : Type*} [CommGroup M] {χ : Multiplicative (Fin τ.rank → ℤ) →* M}

theorem unionSimpleRoots_univ_eq :
    unionSimpleRoots χ Set.univ = (simpleRoots (kernelRoots χ) : Set (Fin τ.rank → ℤ)) := by
  ext β
  constructor
  · rintro ⟨i, -, hβi⟩
    obtain ⟨hβS, rfl⟩ := simpleRoots_subset hβi
    exact (mem_simpleRoots_kernelRoots_iff hβS).2 hβi
  · intro hβ
    have hβS : β ∈ kernelRoots χ := simpleRoots_subset hβ
    exact ⟨_, Set.mem_univ _, (mem_simpleRoots_kernelRoots_iff hβS).1 hβ⟩

theorem smul_mem_posRoots_kernelRoots
    {ω : WeylGroup τ} (hω : ω ∈ kernelPosStabilizer χ)
    {α : Fin τ.rank → ℤ} (hα : α ∈ posRoots (kernelRoots χ)) :
    ω • α ∈ posRoots (kernelRoots χ) := by
  rw [← hω.2]
  exact ⟨α, hα, rfl⟩

theorem smul_mem_simpleRoots_kernelRoots
    {ω : WeylGroup τ} (hω : ω ∈ kernelPosStabilizer χ)
    {β : Fin τ.rank → ℤ} (hβ : β ∈ simpleRoots (kernelRoots χ)) :
    ω • β ∈ simpleRoots (kernelRoots χ) := by
  obtain ⟨hβr, hβpos, hns⟩ := mem_simpleRoots.1 hβ
  have hω' : ω⁻¹ ∈ kernelPosStabilizer χ := inv_mem hω
  refine mem_simpleRoots.2 ⟨IsRoot.smul hβr ω, smul_mem_posRoots_kernelRoots hω hβpos,
    fun γ hγ δ hδ e => ?_⟩
  refine hns (ω⁻¹ • γ) (smul_mem_posRoots_kernelRoots hω' hγ) (ω⁻¹ • δ)
    (smul_mem_posRoots_kernelRoots hω' hδ) ?_
  rw [← smul_add, ← e, inv_smul_smul]

theorem iform_nonpos_of_mem_simpleRoots_kernelRoots
    {β γ : Fin τ.rank → ℤ}
    (hβ : β ∈ simpleRoots (kernelRoots χ)) (hγ : γ ∈ simpleRoots (kernelRoots χ)) (hne : β ≠ γ) :
    iform β γ ≤ 0 := by
  have hβS : β ∈ kernelRoots χ := simpleRoots_subset hβ
  have hγS : γ ∈ kernelRoots χ := simpleRoots_subset hγ
  by_cases hij : (⟦⟨β, hβS⟩⟧ : KernelComponent χ) = ⟦⟨γ, hγS⟩⟧
  · have hβ' := (mem_simpleRoots_kernelRoots_iff hβS).1 hβ
    have hγ' := (mem_simpleRoots_kernelRoots_iff hγS).1 hγ
    rw [hij] at hβ'
    exact iform_simpleRoots_nonpos (isRootComponent_componentRoots _) hβ' hγ' hne
  · exact (iform_eq_zero_of_mk_ne hij).le

theorem linearIndependent_simpleRoots_kernelRoots
    {s : ℕ} {ν : Fin s → Fin τ.rank → ℤ}
    (hν : Function.Injective ν) (hνΔ : ∀ i, ν i ∈ simpleRoots (kernelRoots χ)) :
    LinearIndependent ℚ fun i j => (ν i j : ℚ) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro g hg i
  set Δ := Finset.univ.image ν with hΔ
  set c : (Fin τ.rank → ℤ) → ℝ := Function.extend ν (fun i => (g i : ℝ)) 0 with hc
  have hcν : ∀ i, c (ν i) = g i := fun i => hν.extend_apply _ _ i
  have hΔS : ∀ β ∈ Δ, β ∈ simpleRoots (kernelRoots χ) := by
    intro β hβ
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hβ
    exact hνΔ i
  have hsum : ∑ β ∈ Δ, c β • toReal β = 0 := by
    rw [Finset.sum_image fun i _ j _ h => hν h]
    ext j
    have h := congrFun hg j
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at h
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, hcν, toReal]
    exact_mod_cast h
  have h0 := eq_zero_of_sum_smul_toReal_eq_zero
    (fun β hβ => simpleRoots_height_pos (hΔS β hβ))
    (fun β hβ γ hγ hne => iform_nonpos_of_mem_simpleRoots_kernelRoots (hΔS β hβ) (hΔS γ hγ) hne)
    hsum (ν i) (Finset.mem_image_of_mem _ (Finset.mem_univ i))
  rw [hcν] at h0
  exact_mod_cast h0

end Roots

section Span

variable {τ : Tag} {K : Type} [Field K] {M : Type*} [CommGroup M]
  {χ : Multiplicative (Fin τ.rank → ℤ) →* M}

theorem exists_mem_iSup_rootRankOneGroup_mapsRootLines
    (i : KernelComponent χ) {w : WeylGroup τ}
    (hw : w ∈ componentWeylGroup (componentRoots χ i)) :
    ∃ n ∈ ⨆ β ∈ (simpleRoots (kernelRoots χ) : Set (Fin τ.rank → ℤ)), rootRankOneGroup τ K β,
      n ∈ monomialSubgroup τ K ∧ MapsRootLines n w := by
  induction hw using Subgroup.closure_induction with
  | mem w hw =>
    obtain ⟨β, hβ, rfl⟩ := hw
    have hβi : β ∈ simpleRoots (componentRoots χ i) := hβ
    obtain ⟨hβk, hi⟩ := simpleRoots_subset hβi
    have hβS : β ∈ simpleRoots (kernelRoots χ) := by
      rw [mem_simpleRoots_kernelRoots_iff hβk, hi]
      exact hβi
    obtain ⟨-, -, hn, -⟩ := exceptional_Lang_root_rank_one_torus_transport τ K hβk.1
    obtain ⟨hnN, hπ⟩ := hn 1
    refine ⟨rootWeylSL2 τ K β 1, ?_, hnN, ?_⟩
    · exact le_iSup₂_of_le (f := fun β (_ : β ∈ (simpleRoots (kernelRoots χ) :
        Set (Fin τ.rank → ℤ))) => rootRankOneGroup τ K β) β hβS le_rfl ⟨nSL 1, rfl⟩
    · have h := mapsRootLines_weylQuotientHom (R := K) ⟨_, hnN⟩
      rwa [hπ] at h
  | one => exact ⟨1, one_mem _, one_mem _, mapsRootLines_one⟩
  | mul x y _ _ hx hy =>
    obtain ⟨n, hn, hnN, hnx⟩ := hx
    obtain ⟨n', hn', hn'N, hn'y⟩ := hy
    exact ⟨n * n', mul_mem hn hn', mul_mem hnN hn'N, hnx.mul hn'y⟩
  | inv x _ hx =>
    obtain ⟨n, hn, hnN, hnx⟩ := hx
    exact ⟨n⁻¹, inv_mem hn, inv_mem hnN, hnx.inv⟩

theorem rootSubgroup_le_iSup_rootRankOneGroup
    {α : Fin τ.rank → ℤ} (hα : α ∈ kernelRoots χ) :
    rootSubgroup τ K α ≤
      ⨆ β ∈ (simpleRoots (kernelRoots χ) : Set (Fin τ.rank → ℤ)), rootRankOneGroup τ K β := by
  set i : KernelComponent χ := ⟦⟨α, hα⟩⟧
  have hαi : α ∈ componentRoots χ i := ⟨hα, rfl⟩
  obtain ⟨w, hw, β₀, hβ₀, rfl⟩ := exists_smul_simpleRoot (isRootComponent_componentRoots i) hαi
  obtain ⟨n, hn, hnN, hnw⟩ := exists_mem_iSup_rootRankOneGroup_mapsRootLines (K := K) i hw
  have hβ₀r : IsRoot τ β₀ := simpleRoots_isRoot hβ₀
  obtain ⟨hβ₀k, hi⟩ := simpleRoots_subset hβ₀
  have hβ₀S : β₀ ∈ simpleRoots (kernelRoots χ) := by
    rw [mem_simpleRoots_kernelRoots_iff hβ₀k, hi]
    exact hβ₀
  have hL : rootSubgroup τ K β₀ ≤
      ⨆ β ∈ (simpleRoots (kernelRoots χ) : Set (Fin τ.rank → ℤ)), rootRankOneGroup τ K β := by
    refine le_trans ?_ (le_iSup₂_of_le (f := fun β (_ : β ∈ (simpleRoots (kernelRoots χ) :
      Set (Fin τ.rank → ℤ))) => rootRankOneGroup τ K β) β₀ hβ₀S le_rfl)
    rw [(exceptional_Lang_root_rank_one_torus_transport τ K hβ₀r).1]
    exact le_sup_left
  intro y hy
  have h1 := conj_mem_rootSpan_of_mapsRootLines (inv_mem hnN) hnw.inv (S := {w • β₀})
    (by rintro _ rfl; exact IsRoot.smul hβ₀r w) (by rwa [rootSpan_singleton])
  rw [Set.image_singleton, inv_smul_smul, inv_inv, rootSpan_singleton] at h1
  have h2 := mul_mem (mul_mem hn (hL h1)) (inv_mem hn)
  simpa [mul_assoc] using h2

theorem rootSpan_kernelRoots_eq_iSup_rootRankOneGroup :
    rootSpan τ K (kernelRoots χ) =
      ⨆ β ∈ (simpleRoots (kernelRoots χ) : Set (Fin τ.rank → ℤ)), rootRankOneGroup τ K β := by
  refine le_antisymm (iSup₂_le fun α hα => rootSubgroup_le_iSup_rootRankOneGroup hα)
    (iSup₂_le fun β hβ => ?_)
  have hβS : β ∈ kernelRoots χ := simpleRoots_subset hβ
  rw [(exceptional_Lang_root_rank_one_torus_transport τ K hβS.1).1]
  exact sup_le (le_iSup₂_of_le β hβS le_rfl)
    (le_iSup₂_of_le (-β) ⟨IsRoot.neg hβS.1, chi_neg hβS.2⟩ le_rfl)

end Span

end CFSG.LieType.AlgebraicGroups
