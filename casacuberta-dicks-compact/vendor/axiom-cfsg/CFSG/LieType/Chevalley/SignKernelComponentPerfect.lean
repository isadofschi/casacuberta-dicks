/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/SignKernelComponentPerfect.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroups
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.D4TripleA2Lemmas
public import CFSG.LieType.Chevalley.GraphFixedCoordinateDetection
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentLength
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCharacterKernelProduct
public import CFSG.LieType.Chevalley.RootCommutatorCertificate
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootCommutatorOrbitData
public import CFSG.LieType.Chevalley.RootCommutatorPairTable
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.SignCharacterCertificates
public import CFSG.LieType.Chevalley.SignKernelComponentBorel
public import CFSG.LieType.Chevalley.SignKernelSimpleWeyl
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.SignKernelWitnessCert
public import CFSG.LieType.Chevalley.SignKernelWitnesses
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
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

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Adjoint Matrix RootOps

variable {τ : Tag} {K : Type} [Field K]

theorem pinnedX_mem_commutator_of_conj_eq_neg
    {S : Subgroup (ModGL τ K)} (h2 : (2 : K) ≠ 0)
    {h : ModGL τ K} (hh : h ∈ S) {α : Fin τ.rank → ℤ} (hS : ∀ c, pinnedX τ K α c ∈ S)
    (hconj : ∀ c, h * pinnedX τ K α c * h⁻¹ = pinnedX τ K α (-c)) (c : K) :
    pinnedX τ K α c ∈ ⁅S, S⁆ := by
  have e : pinnedX τ K α c = h * pinnedX τ K α (-(2⁻¹ * c)) * h⁻¹ *
      (pinnedX τ K α (-(2⁻¹ * c)))⁻¹ := by
    rw [hconj, pinnedX_neg, ← pinnedX_add, neg_neg, ← two_mul, ← mul_assoc,
      mul_inv_cancel₀ h2, one_mul]
  rw [e, ← commutatorElement_def]
  exact Subgroup.commutator_mem_commutator hh (hS _)

theorem canonicalRep_conj_torusElt_conj_pinnedX
    (w : WeylGroup τ) (k : Fin τ.rank) (t : Kˣ)
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) (c : K) :
    (canonicalRep (coxeterSystem τ) K w * torusElt τ K k t *
        (canonicalRep (coxeterSystem τ) K w)⁻¹) * pinnedX τ K α c *
      (canonicalRep (coxeterSystem τ) K w * torusElt τ K k t *
        (canonicalRep (coxeterSystem τ) K w)⁻¹)⁻¹ =
      pinnedX τ K α (((t ^ (∑ l, τ.cartan k l * (w⁻¹ • α) l) : Kˣ) : K) * c) := by
  obtain ⟨ε, hε, h⟩ := exists_canonicalRep_mul_pinnedX_mul_inv K w (IsRoot.smul hα w⁻¹)
  rw [smul_inv_smul] at h
  set n := canonicalRep (coxeterSystem τ) K w
  have h' : n⁻¹ * pinnedX τ K α c * n = pinnedX τ K (w⁻¹ • α) (ε * c) := by
    have e := h (ε * c)
    rw [← mul_assoc, hε, one_mul] at e
    rw [← e]
    group
  have h2 := root_torus_conjugation k (IsRoot.smul hα w⁻¹) t (ε * c)
  calc _ = n * (torusElt τ K k t * (n⁻¹ * pinnedX τ K α c * n) * (torusElt τ K k t)⁻¹) * n⁻¹ := by
        group
    _ = n * pinnedX τ K (w⁻¹ • α) (((t ^ (∑ l, τ.cartan k l * (w⁻¹ • α) l) : Kˣ) : K) *
        (ε * c)) * n⁻¹ := by rw [h', h2]
    _ = _ := by
        rw [h]
        congr 1
        linear_combination (((t ^ (∑ l, τ.cartan k l * (w⁻¹ • α) l) : Kˣ) : K) * c) * hε

theorem pinnedX_mem_commutator_of_odd
    {M : Type*} [CommGroup M]
    {χ : Multiplicative (Fin τ.rank → ℤ) →* M} {i : KernelComponent χ} (h2 : (2 : K) ≠ 0)
    {α β : Fin τ.rank → ℤ} (hα : α ∈ componentRoots χ i) (hβ : β ∈ componentRoots χ i)
    {n : ℤ} (hn : Odd n)
    (hodd : n * (β ⬝ᵥ (τ.symmetrizedCartan *ᵥ β)) = 2 * (β ⬝ᵥ (τ.symmetrizedCartan *ᵥ α)))
    (c : K) : pinnedX τ K α c ∈ ⁅componentRootSpan K χ i, componentRootSpan K χ i⁆ := by
  have hαr := isRoot_of_mem_componentRoots hα
  have hβr := isRoot_of_mem_componentRoots hβ
  obtain ⟨w, k, hwk⟩ := isRoot_iff_exists_smul_single.1 hβr
  have hh := componentTorus_le_componentRootSpan K χ i
    (canonicalRep_conj_torusElt_mem (K := K) (by rw [hwk]; exact hβ) (-1))
  have hm : ∑ l, τ.cartan k l * (w⁻¹ • α) l = n := by
    rw [← corootPair_smul_single, hwk, corootPair]
    rw [dotProduct_mulVec_eq_iform, dotProduct_mulVec_eq_iform] at hodd
    rw [← hodd, Int.mul_ediv_cancel _ (iform_self_pos_of_isRoot hβr).ne']
  refine pinnedX_mem_commutator_of_conj_eq_neg h2 hh (fun d => pinnedX_mem_rootSpan hα d)
    (fun d => ?_) c
  rw [canonicalRep_conj_torusElt_conj_pinnedX w k (-1) hαr d, hm, hn.neg_one_zpow,
    Units.val_neg, Units.val_one, neg_one_mul]

theorem wordProd_smul_eq_foldr_reflect
    (ω : List (Fin τ.rank)) (v : Fin τ.rank → ℤ) :
    (coxeterSystem τ).wordProd ω • v = ω.foldr (fun i v => reflect τ i v) v := by
  induction ω with
  | nil => simp
  | cons i ω ih => rw [CoxeterSystem.wordProd_cons, mul_smul, ih, simple_smul, List.foldr_cons]

@[expose] def f4PairWord
    : WeylGroup .F4 :=
  (coxeterSystem .F4).wordProd (toFinWord [3, 2, 0, 1, 2, 3, 1, 2, 0, 1, 2])

theorem f4PairWord_smul_25
    : f4PairWord • orbitCertRoot .F4 25 = f4Rho := by
  rw [f4PairWord, wordProd_smul_eq_foldr_reflect]
  exact List.ofFn_injective (by decide +kernel)

theorem f4PairWord_smul_28
    : f4PairWord • orbitCertRoot .F4 28 = f4Sigma := by
  rw [f4PairWord, wordProd_smul_eq_foldr_reflect]
  exact List.ofFn_injective (by decide +kernel)

theorem orbitCertRoot_30 : orbitCertRoot .F4 30 = orbitCertRoot .F4 25 + orbitCertRoot .F4 28 :=
  List.ofFn_injective (by decide +kernel)

open MvPolynomial in
theorem f4_pinnedX_commutator_rep
    (s t : K) :
    pinnedX .F4 K (orbitCertRoot .F4 25) s * pinnedX .F4 K (orbitCertRoot .F4 28) t *
        pinnedX .F4 K (orbitCertRoot .F4 25) (-s) * pinnedX .F4 K (orbitCertRoot .F4 28) (-t) =
      pinnedX .F4 K (orbitCertRoot .F4 30) (((-2 : ℤ) : K) * s * t) := by
  have hr : ((25, 28, 144, [(1, 1, 30, -2)]) : PairRow) ∈ pairTable .F4 := by decide +kernel
  have h := ((rank_two_pair_certificate .F4).2 _ hr).2.2.2.2.2.2.2.2.2.2.2
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, pow_one] at h
  set g : MvPolynomial (Fin 2) ℤ →+* K := eval₂Hom (Int.castRingHom K) ![s, t]
  have hg0 : g (X 0) = s := eval₂Hom_X' _ _ _
  have hg1 : g (X 1) = t := eval₂Hom_X' _ _ _
  have hL := (((baseChange_pinnedX (τ := .F4) g (orbitCertRoot .F4 25) (X 0)).mul
    (baseChange_pinnedX g (orbitCertRoot .F4 28) (X 1))).mul
    (baseChange_pinnedX g (orbitCertRoot .F4 25) (-X 0))).mul
    (baseChange_pinnedX g (orbitCertRoot .F4 28) (-X 1))
  rw [map_neg, map_neg, hg0, hg1] at hL
  rw [← Units.val_mul, ← Units.val_mul, ← Units.val_mul, h] at hL
  have hR := baseChange_pinnedX (τ := .F4) g (orbitCertRoot .F4 30)
    (((-2 : ℤ) : MvPolynomial (Fin 2) ℤ) * X 0 * X 1)
  simp only [map_mul, map_intCast, hg0, hg1] at hR
  refine Units.ext ?_
  simp only [Units.val_mul]
  exact hL.unique hR

theorem f4_pinnedX_mem_commutator
    {S : Subgroup (ModGL .F4 K)} (h2 : (2 : K) ≠ 0)
    (w : WeylGroup .F4) (hα : IsRoot .F4 (w • (f4Rho + f4Sigma)))
    (hρ : ∀ c, pinnedX .F4 K (w • f4Rho) c ∈ S) (hσ : ∀ c, pinnedX .F4 K (w • f4Sigma) c ∈ S)
    (c : K) : pinnedX .F4 K (w • (f4Rho + f4Sigma)) c ∈ ⁅S, S⁆ := by
  set v := w * f4PairWord
  have hv25 : v • orbitCertRoot .F4 25 = w • f4Rho := by rw [mul_smul, f4PairWord_smul_25]
  have hv28 : v • orbitCertRoot .F4 28 = w • f4Sigma := by rw [mul_smul, f4PairWord_smul_28]
  have hv30 : v • orbitCertRoot .F4 30 = w • (f4Rho + f4Sigma) := by
    rw [orbitCertRoot_30, smul_add, hv25, hv28, smul_add]
  have hrow : ((25, 28, 144, [(1, 1, 30, -2)]) : PairRow) ∈ pairTable .F4 := by decide +kernel
  have hr25 := ((rank_two_pair_certificate .F4).2 _ hrow).2.2.1
  have hr28 := ((rank_two_pair_certificate .F4).2 _ hrow).2.2.2.1
  have hr30 : IsRoot .F4 (orbitCertRoot .F4 30) := by
    have := IsRoot.smul hα v⁻¹
    rwa [← hv30, inv_smul_smul] at this
  obtain ⟨ε₁, -, h₁⟩ := exists_canonicalRep_mul_pinnedX_mul_inv K v hr25
  obtain ⟨ε₂, -, h₂⟩ := exists_canonicalRep_mul_pinnedX_mul_inv K v hr28
  obtain ⟨ε₃, hε₃, h₃⟩ := exists_canonicalRep_mul_pinnedX_mul_inv K v hr30
  rw [hv25] at h₁
  rw [hv28] at h₂
  rw [hv30] at h₃
  have hκ : ε₃ * ((-2 : ℤ) : K) ≠ 0 := by
    refine mul_ne_zero (left_ne_zero_of_mul_eq_one hε₃) ?_
    rw [Int.cast_neg, Int.cast_ofNat, neg_ne_zero]
    exact h2
  obtain ⟨t, ht⟩ : ∃ t : K, ε₃ * (((-2 : ℤ) : K) * 1 * t) = c :=
    ⟨(ε₃ * ((-2 : ℤ) : K))⁻¹ * c, by rw [mul_one, ← mul_assoc, mul_inv_cancel_left₀ hκ]⟩
  set n := canonicalRep (coxeterSystem .F4) K v
  have hid := congrArg (fun x => n * x * n⁻¹) (f4_pinnedX_commutator_rep (K := K) 1 t)
  have e : ∀ a₁ a₂ a₃ a₄ : ModGL .F4 K, n * (a₁ * a₂ * a₃ * a₄) * n⁻¹ =
      (n * a₁ * n⁻¹) * (n * a₂ * n⁻¹) * (n * a₃ * n⁻¹) * (n * a₄ * n⁻¹) := fun _ _ _ _ => by
    group
  rw [e, h₁, h₁, h₂, h₂, h₃, ht, mul_neg, mul_neg, ← pinnedX_neg, ← pinnedX_neg,
    ← commutatorElement_def] at hid
  rw [← hid]
  exact Subgroup.commutator_mem_commutator (hρ _) (hσ _)

theorem odd_sign_kernel_nonrankone_root_component_perfect
    (τ : Tag) (K : Type) [Field K]
    (hK : ringChar K ≠ 2) (χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ) (i : KernelComponent χ)
    (hi : 2 < (componentRoots χ i).ncard) :
    componentRootSpan K χ i ≤ adjointGroup τ K ∧
      ⁅componentRootSpan K χ i, componentRootSpan K χ i⁆ = componentRootSpan K χ i := by
  have h2 : (2 : K) ≠ 0 := Ring.two_ne_zero hK
  refine ⟨iSup₂_le fun α _ => rootSubgroup_le_adjointGroup α, le_antisymm ?_ ?_⟩
  · refine Subgroup.commutator_le.2 fun g₁ hg₁ g₂ hg₂ => ?_
    rw [commutatorElement_def]
    exact mul_mem (mul_mem (mul_mem hg₁ hg₂) (inv_mem hg₁)) (inv_mem hg₂)
  · refine iSup₂_le fun α hα => (Subgroup.closure_le _).2 ?_
    rintro _ ⟨c, rfl⟩
    rcases sign_kernel_nonrankone_root_commutator_witnesses τ χ i hi hα with
      ⟨β, hβ, n, hn, hodd⟩ | ⟨rfl, w, hρ, hσ, rfl⟩
    · exact pinnedX_mem_commutator_of_odd h2 hα hβ hn hodd c
    · exact f4_pinnedX_mem_commutator h2 w (isRoot_of_mem_componentRoots hα)
        (fun d => pinnedX_mem_rootSpan hρ d) (fun d => pinnedX_mem_rootSpan hσ d) c

end CFSG.LieType.Chevalley
