/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/GraphFixedMinimalBorel.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyUnits
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.BruhatDecomposition
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.FoldedRootOrbits
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.FoldedWeylIdentification
public import CFSG.LieType.Chevalley.GraphFixedBorelOvergroups
public import CFSG.LieType.Chevalley.GraphFixedBorelSelfNormalizer
public import CFSG.LieType.Chevalley.GraphFixedBruhatEquivariance
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedParabolicCells
public import CFSG.LieType.Chevalley.GraphFixedRankOneBruhat
public import CFSG.LieType.Chevalley.GraphFixedRankOneScalar
public import CFSG.LieType.Chevalley.GraphFixedRootBruhat
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedSimpleBruhat
public import CFSG.LieType.Chevalley.GraphFixedSimpleComplement
public import CFSG.LieType.Chevalley.GraphFixedStandardParabolic
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.MinimalBorelOvergroups
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OppositeBorel
public import CFSG.LieType.Chevalley.RelativeWeylTwist
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SimpleBruhatMultiplication
public import CFSG.LieType.Chevalley.TwistMap
public import CFSG.LieType.Chevalley.WeylInversion
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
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

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint CFSG.Blueprint.Chevalley
open scoped Pointwise

variable {t : TwistTag} {K : Type} [Field K] {σ : K →+* K}

variable (t K σ) in
@[expose] def graphFixedOppositeBorel :
    Subgroup (ModGL t.tag K) :=
  graphFixedRootTorus t K σ ⊔ graphFixedNegUnipotent t K σ

variable (t K σ) in
@[expose] def graphFixedOppositeMinimalParabolic
    (a : Fin t.foldedTag.rank) :
    Subgroup (ModGL t.tag K) :=
  graphFixedOppositeBorel t K σ ⊔
    Subgroup.closure (Set.range fun c : orbitField t K σ a => (orbitX t K σ a c : ModGL t.tag K))

variable (hσ : Function.Surjective σ)
include hσ

theorem graphFixedParabolic_le_iff
    {J J' : Set (Fin t.foldedTag.rank)} :
    graphFixedParabolic t K σ J ≤ graphFixedParabolic t K σ J' ↔ J ⊆ J' :=
  ⟨fun h _ ha => (canonicalRep_orbitReflection_mem_graphFixedParabolic_iff hσ).1
      (h ((canonicalRep_orbitReflection_mem_graphFixedParabolic_iff hσ).2 ha)),
    fun h => sup_le_sup_left (Subgroup.closure_mono (Set.image_mono h)) _⟩

theorem graphFixedParabolic_injective
    : Function.Injective (graphFixedParabolic t K σ) :=
  fun _ _ h => Set.Subset.antisymm ((graphFixedParabolic_le_iff hσ).1 h.le)
    ((graphFixedParabolic_le_iff hσ).1 h.ge)

theorem graphFixedRootBorel_lt_graphFixedParabolic
    {J : Set (Fin t.foldedTag.rank)}
    (hJ : J.Nonempty) : graphFixedRootBorel t K σ < graphFixedParabolic t K σ J := by
  refine lt_of_le_of_ne (graphFixedRootBorel_le_graphFixedParabolic t K σ J) fun h => ?_
  rw [← graphFixedParabolic_empty] at h
  exact hJ.ne_empty (graphFixedParabolic_injective hσ h).symm

omit hσ in
theorem nonempty_of_graphFixedRootBorel_lt
    {J : Set (Fin t.foldedTag.rank)}
    (h : graphFixedRootBorel t K σ < graphFixedParabolic t K σ J) : J.Nonempty := by
  rw [Set.nonempty_iff_ne_empty]
  rintro rfl
  rw [graphFixedParabolic_empty] at h
  exact lt_irrefl _ h

theorem graphFixedRootBorel_covBy_iff
    {A : Subgroup (ModGL t.tag K)}
    (hA : A ≤ graphFixedRootGroup t K σ) :
    graphFixedRootBorel t K σ ⋖ A ↔ ∃ a, A = graphFixedParabolic t K σ {a} := by
  constructor
  · rintro ⟨hlt, hmin⟩
    have hJ := eq_graphFixedParabolic_of_le hσ hlt.le hA
    set J := {a | canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) ∈ A}
    obtain ⟨a, ha⟩ := nonempty_of_graphFixedRootBorel_lt (hJ ▸ hlt)
    refine ⟨a, ?_⟩
    have hle : graphFixedParabolic t K σ {a} ≤ A := hJ ▸
      (graphFixedParabolic_le_iff hσ).2 (Set.singleton_subset_iff.2 ha)
    by_contra hne
    exact hmin (graphFixedRootBorel_lt_graphFixedParabolic hσ (Set.singleton_nonempty a))
      (lt_of_le_of_ne hle fun h => hne h.symm)
  · rintro ⟨a, rfl⟩
    refine ⟨graphFixedRootBorel_lt_graphFixedParabolic hσ (Set.singleton_nonempty a),
      fun A' hBA' hA'P => ?_⟩
    have hJ' := eq_graphFixedParabolic_of_le hσ hBA'.le
      (hA'P.le.trans (graphFixedParabolic_le t K σ _))
    set J' := {b | canonicalRep (coxeterSystem t.tag) K (t.orbitReflection b) ∈ A'}
    have hsub : J' ⊆ {a} := (graphFixedParabolic_le_iff hσ).1 (hJ' ▸ hA'P.le)
    obtain ⟨b, hb⟩ := nonempty_of_graphFixedRootBorel_lt (hJ' ▸ hBA')
    have hJ'a : J' = {a} := Set.Subset.antisymm hsub (Set.singleton_subset_iff.2 (by
      have := hsub hb
      rw [Set.mem_singleton_iff] at this
      exact this ▸ hb))
    rw [hJ', hJ'a] at hA'P
    exact lt_irrefl _ hA'P

omit hσ

theorem mem_foldedParabolicWeylGroup_singleton
    {a : Fin t.foldedTag.rank} {w : WeylGroup t.tag}
    (hw : w ∈ foldedParabolicWeylGroup t {a}) : w = 1 ∨ w = t.orbitReflection a := by
  rw [foldedParabolicWeylGroup, Set.image_singleton] at hw
  obtain ⟨n, rfl⟩ := Subgroup.mem_closure_singleton.1 hw
  have hsq : t.orbitReflection a * t.orbitReflection a = 1 := t.orbitReflection_mul_self a
  rcases Int.even_or_odd n with ⟨m, rfl⟩ | ⟨m, rfl⟩
  · left
    rw [← two_mul, zpow_mul, zpow_two, hsq, one_zpow]
  · right
    rw [zpow_add, zpow_mul, zpow_two, hsq, one_zpow, one_mul, zpow_one]

theorem inversionSet_orbitReflection
    (a : Fin t.foldedTag.rank) :
    inversionSet (t.orbitReflection a) = simpleOrbitRoots t a := by
  ext β
  constructor
  · rintro ⟨hβ, hpos, -, hneg⟩
    obtain ⟨j, hj, rfl⟩ := t.eq_single_of_height_orbitReflection_smul_neg hβ hpos hneg
    exact ⟨j, hj, rfl⟩
  · rintro ⟨j, hj, rfl⟩
    refine ⟨isRoot_single _ j, by rw [height_single]; exact one_pos, ?_, ?_⟩
    · rw [t.orbitReflection_smul_single hj]
      exact IsRoot.neg (isRoot_single _ j)
    · rw [t.orbitReflection_smul_single hj, height_neg, height_single]
      omega

theorem mem_rootSpan_negSimpleOrbitRoots_iff
    (a : Fin t.foldedTag.rank) {g : ModGL t.tag K} :
    g ∈ rootSpan t.tag K ((fun i => -(Pi.single i 1 : Fin t.tag.rank → ℤ)) '' ↑(t.orbit a)) ⊓
        twistedFixedGroup t K σ ↔
      ∃ c : orbitField t K σ a, (orbitY t K σ a c : ModGL t.tag K) = g := by
  refine ⟨fun hg => ⟨Multiplicative.toAdd ((orbitYEquiv t σ a).symm ⟨g, hg⟩), ?_⟩, ?_⟩
  · rw [← coe_orbitYEquiv t σ a, ofAdd_toAdd, MulEquiv.apply_symm_apply]
  · rintro ⟨c, rfl⟩
    rw [← coe_orbitYEquiv t σ a c]
    exact (orbitYEquiv t σ a (Multiplicative.ofAdd c)).2

theorem coe_rootSpan_negSimpleOrbitRoots_inf
    (a : Fin t.foldedTag.rank) :
    ((rootSpan t.tag K ((fun i => -(Pi.single i 1 : Fin t.tag.rank → ℤ)) '' ↑(t.orbit a)) ⊓
        twistedFixedGroup t K σ : Subgroup (ModGL t.tag K)) : Set (ModGL t.tag K)) =
      Set.range fun c : orbitField t K σ a => (orbitY t K σ a c : ModGL t.tag K) :=
  Set.ext fun _ => mem_rootSpan_negSimpleOrbitRoots_iff a

theorem coe_rootSpan_simpleOrbitRoots_inf
    (a : Fin t.foldedTag.rank) :
    ((rootSpan t.tag K (simpleOrbitRoots t a) ⊓ twistedFixedGroup t K σ :
        Subgroup (ModGL t.tag K)) : Set (ModGL t.tag K)) =
      Set.range fun c : orbitField t K σ a => (orbitX t K σ a c : ModGL t.tag K) :=
  Set.ext fun _ => mem_rootSpan_simpleOrbitRoots_iff σ a

theorem closure_range_orbitX
    (a : Fin t.foldedTag.rank) :
    Subgroup.closure (Set.range fun c : orbitField t K σ a => (orbitX t K σ a c : ModGL t.tag K)) =
      rootSpan t.tag K (simpleOrbitRoots t a) ⊓ twistedFixedGroup t K σ :=
  le_antisymm ((Subgroup.closure_le _).2 fun _ ⟨c, hc⟩ =>
      (mem_rootSpan_simpleOrbitRoots_iff σ a).2 ⟨c, hc⟩)
    fun _ hg => Subgroup.subset_closure ((mem_rootSpan_simpleOrbitRoots_iff σ a).1 hg)

theorem orbitY_mem_graphFixedParabolic
    (a : Fin t.foldedTag.rank) (c : orbitField t K σ a) :
    (orbitY t K σ a c : ModGL t.tag K) ∈ graphFixedParabolic t K σ {a} := by
  rw [← canonicalRep_orbitReflection_conj_orbitX t σ a c]
  have hn : canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) ∈
      graphFixedParabolic t K σ {a} :=
    Subgroup.mem_sup_right (Subgroup.subset_closure ⟨a, Set.mem_singleton a, rfl⟩)
  exact mul_mem (mul_mem hn (graphFixedRootBorel_le_graphFixedParabolic t K σ _
    (graphFixedPosUnipotent_le_graphFixedRootBorel
      (orbitX_mem_graphFixedPosUnipotent t σ a (-c))))) (inv_mem hn)

theorem graphFixedParabolic_singleton_eq
    (a : Fin t.foldedTag.rank) :
    graphFixedParabolic t K σ {a} = graphFixedRootBorel t K σ ⊔
      (rootSpan t.tag K ((fun i => -(Pi.single i 1 : Fin t.tag.rank → ℤ)) '' ↑(t.orbit a)) ⊓
        twistedFixedGroup t K σ) := by
  refine le_antisymm (sup_le le_sup_left ((Subgroup.closure_le _).2 ?_))
    (sup_le (graphFixedRootBorel_le_graphFixedParabolic t K σ _) fun g hg => ?_)
  · rintro _ ⟨b, hb, rfl⟩
    rw [Set.mem_singleton_iff] at hb
    subst hb
    rw [SetLike.mem_coe]
    dsimp only
    rw [canonicalRep_orbitReflection_eq_orbitN t σ b, orbitN, Subgroup.coe_mul, Subgroup.coe_mul]
    have hx : ∀ c, (orbitX t K σ b c : ModGL t.tag K) ∈ graphFixedRootBorel t K σ ⊔
        (rootSpan t.tag K ((fun i => -(Pi.single i 1 : Fin t.tag.rank → ℤ)) '' ↑(t.orbit b)) ⊓
          twistedFixedGroup t K σ) := fun c =>
      Subgroup.mem_sup_left (graphFixedPosUnipotent_le_graphFixedRootBorel
        (orbitX_mem_graphFixedPosUnipotent t σ b c))
    exact mul_mem (mul_mem (hx _) (Subgroup.mem_sup_right
      ((mem_rootSpan_negSimpleOrbitRoots_iff b).2 ⟨_, rfl⟩))) (hx _)
  · obtain ⟨c, rfl⟩ := (mem_rootSpan_negSimpleOrbitRoots_iff a).1 hg
    exact orbitY_mem_graphFixedParabolic a c

theorem mul_canonicalRep_orbitReflection_not_mem
    (a : Fin t.foldedTag.rank) {b : ModGL t.tag K}
    (hb : b ∈ graphFixedRootBorel t K σ) :
    b * canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) ∉
      graphFixedNegUnipotent t K σ := by
  intro hv
  obtain ⟨w₀, hmax⟩ := Finite.exists_max (coxeterSystem t.tag).length
  have hw₀ := mem_relWeylTwist_of_forall_length_le hmax
  rw [← map_conj_graphFixedPosUnipotent (K := K) (σ := σ) hmax] at hv
  obtain ⟨u, hu, hvu⟩ := hv
  have hvu' : canonicalRep (coxeterSystem t.tag) K w₀ * u *
      (canonicalRep (coxeterSystem t.tag) K w₀)⁻¹ =
        b * canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) := hvu
  have e : canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) =
      b⁻¹ * (canonicalRep (coxeterSystem t.tag) K w₀ * u *
        (canonicalRep (coxeterSystem t.tag) K w₀)⁻¹) := by
    rw [hvu', inv_mul_cancel_left]
  have hbB := (Subgroup.mem_inf.1 (Subgroup.mem_inf.1 hb).1).1
  have huB : u ∈ borelGroup t.tag K := Subgroup.mem_sup_right (Subgroup.mem_inf.1 hu).1
  have h₁ : canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) *
      canonicalRep (coxeterSystem t.tag) K w₀ ∈ bruhatCell t.tag K w₀ := by
    refine mem_bruhatCell.2 ⟨b⁻¹, inv_mem hbB, u, huB, ?_⟩
    rw [e]
    group
  obtain ⟨h, hh, hrep⟩ := exists_canonicalRep_mul_eq (K := K) (σ := σ)
    (t.orbitReflection_mem a) hw₀
  have hhB := (Subgroup.mem_inf.1 (Subgroup.mem_inf.1
    (graphFixedRootTorus_le_graphFixedRootBorel hh)).1).1
  have h₂ : canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) *
      canonicalRep (coxeterSystem t.tag) K w₀ ∈
        bruhatCell t.tag K (t.orbitReflection a * w₀) := by
    rw [hrep]
    exact mem_bruhatCell.2 ⟨1, one_mem _, h, hhB, by rw [one_mul]⟩
  have hne : t.orbitReflection a * w₀ ≠ w₀ := fun he =>
    t.orbitReflection_ne_one a (mul_right_cancel (he.trans (one_mul w₀).symm))
  exact Set.disjoint_left.1 (disjoint_bruhatCell (K := K) hne) h₂ h₁

variable (hσ : Function.Surjective σ)
include hσ

theorem coe_graphFixedParabolic_singleton_inf_negUnipotent
    (a : Fin t.foldedTag.rank) :
    ((graphFixedParabolic t K σ {a} ⊓ graphFixedNegUnipotent t K σ : Subgroup (ModGL t.tag K)) :
        Set (ModGL t.tag K)) =
      Set.range fun c : orbitField t K σ a => (orbitY t K σ a c : ModGL t.tag K) := by
  refine Set.Subset.antisymm (fun v hv => ?_) ?_
  · obtain ⟨hvP, hvV⟩ := Subgroup.mem_inf.1 hv
    have hvP' : v ∈ graphFixedParabolicCells t K σ {a} := by
      rw [← graphFixedParabolic_eq_cells hσ]
      exact hvP
    obtain ⟨w, hw, hvw⟩ := hvP'
    rcases mem_foldedParabolicWeylGroup_singleton hw with rfl | rfl
    ·
      obtain ⟨b, hb, b', hb', hbb⟩ := mem_graphFixedRootBruhatCell.1 hvw
      rw [canonicalRep_one, mul_one] at hbb
      have hmem : v ∈ graphFixedRootBorel t K σ ⊓ graphFixedNegUnipotent t K σ :=
        Subgroup.mem_inf.2 ⟨hbb ▸ mul_mem hb hb', hvV⟩
      rw [graphFixedRootBorel_inf_graphFixedNegUnipotent, Subgroup.mem_bot] at hmem
      rw [hmem]
      exact (mem_rootSpan_negSimpleOrbitRoots_iff (σ := σ) a).1 (one_mem _)
    ·
      obtain ⟨⟨b, u⟩, ⟨hb, hu⟩, rfl⟩ :=
        (bijOn_graphFixedRootBruhatCell hσ (t.orbitReflection_mem a)).surjOn hvw
      have hu' : u ∈ rootSpan t.tag K (simpleOrbitRoots t a) ⊓ twistedFixedGroup t K σ := by
        rw [← inversionSet_orbitReflection]
        exact hu
      obtain ⟨c, rfl⟩ := (mem_rootSpan_simpleOrbitRoots_iff σ a).1 hu'
      simp only at hvV ⊢
      by_cases hc : c = 0
      · subst hc
        rw [orbitX_zero, Subgroup.coe_one, mul_one] at hvV
        exact absurd hvV (mul_canonicalRep_orbitReflection_not_mem a hb)
      · obtain ⟨-, -, b', hb', hb'eq⟩ := (fixed_simple_rank_one_Bruhat_identity t K σ).2 a
          (Units.mk0 c hc)
        rw [Units.val_mk0] at hb'eq
        rw [mul_assoc, hb'eq, ← mul_assoc] at hvV ⊢
        have hy := orbitY_mem_graphFixedNegUnipotent t σ a
          (((Units.mk0 c hc)⁻¹ : (orbitField t K σ a)ˣ) : orbitField t K σ a)
        have hbb : b * b' ∈ graphFixedRootBorel t K σ ⊓ graphFixedNegUnipotent t K σ := by
          refine Subgroup.mem_inf.2 ⟨mul_mem hb hb', ?_⟩
          have := mul_mem hvV (inv_mem hy)
          rwa [mul_inv_cancel_right] at this
        rw [graphFixedRootBorel_inf_graphFixedNegUnipotent, Subgroup.mem_bot] at hbb
        exact ⟨(((Units.mk0 c hc)⁻¹ : (orbitField t K σ a)ˣ) : orbitField t K σ a),
          by rw [hbb, one_mul]⟩
  · rintro _ ⟨c, rfl⟩
    exact Subgroup.mem_inf.2 ⟨orbitY_mem_graphFixedParabolic a c,
      orbitY_mem_graphFixedNegUnipotent t σ a c⟩

theorem graphFixedParabolic_singleton_inf_negUnipotent
    (a : Fin t.foldedTag.rank) :
    graphFixedParabolic t K σ {a} ⊓ graphFixedNegUnipotent t K σ =
      rootSpan t.tag K ((fun i => -(Pi.single i 1 : Fin t.tag.rank → ℤ)) '' ↑(t.orbit a)) ⊓
        twistedFixedGroup t K σ :=
  SetLike.coe_injective (by
    rw [coe_graphFixedParabolic_singleton_inf_negUnipotent hσ,
      coe_rootSpan_negSimpleOrbitRoots_inf])

omit hσ

section Opposition

variable
    {w₀ : WeylGroup t.tag} {j : Fin t.tag.rank → Fin t.tag.rank}
  (hj : ∀ i, w₀ • (Pi.single i 1 : Fin t.tag.rank → ℤ) = -Pi.single (j i) 1)
include hj

theorem perm_pow_apply_eq_of_smul_single
    (hw₀ : w₀ ∈ relWeylTwist t) (k : ℕ)
    (i : Fin t.tag.rank) : j ((t.perm ^ k) i) = (t.perm ^ k) (j i) := by
  have h := t.permLattice_pow_smul hw₀ k (Pi.single i 1)
  rw [hj, permLattice_neg_single, permLattice_single, hj] at h
  exact t.single_one_injective (neg_injective h).symm

theorem orbitIndex_apply_eq_of_smul_single
    (hw₀ : w₀ ∈ relWeylTwist t) {i i' : Fin t.tag.rank}
    (h : t.orbitIndex i' = t.orbitIndex i) : t.orbitIndex (j i') = t.orbitIndex (j i) := by
  have hi' : i' ∈ t.orbit (t.orbitIndex i) := (t.mem_orbit_iff).2 h
  rw [t.orbit_orbitIndex, Finset.mem_image] at hi'
  obtain ⟨k, -, rfl⟩ := hi'
  rw [perm_pow_apply_eq_of_smul_single hj hw₀]
  exact (t.mem_orbit_iff).1 (t.perm_pow_mem_orbit (t.mem_orbit_orbitIndex (j i)) k)

theorem apply_apply_eq_of_smul_single (hsq : w₀ * w₀ = 1) (i : Fin t.tag.rank) : j (j i) = i := by
  have h1 : w₀ • (w₀ • (Pi.single i 1 : Fin t.tag.rank → ℤ)) = Pi.single i 1 := by
    rw [smul_smul, hsq, one_smul]
  rw [hj i, smul_neg, hj (j i), neg_neg] at h1
  exact t.single_one_injective h1

theorem orbitIndex_apply_orbitMin_involutive
    (hw₀ : w₀ ∈ relWeylTwist t) (hsq : w₀ * w₀ = 1)
    (a : Fin t.foldedTag.rank) :
    t.orbitIndex (j (t.orbitMin (t.orbitIndex (j (t.orbitMin a))))) = a := by
  rw [orbitIndex_apply_eq_of_smul_single hj hw₀ (i := j (t.orbitMin a)) (t.orbitIndex_orbitMin _),
    apply_apply_eq_of_smul_single hj hsq, t.orbitIndex_orbitMin]

theorem image_smul_negSimpleOrbitRoots
    (hw₀ : w₀ ∈ relWeylTwist t) (a : Fin t.foldedTag.rank) :
    (fun α => w₀ • α) '' ((fun i => -(Pi.single i 1 : Fin t.tag.rank → ℤ)) '' ↑(t.orbit a)) =
      simpleOrbitRoots t (t.orbitIndex (j (t.orbitMin a))) := by
  ext β
  constructor
  · rintro ⟨_, ⟨i, hi, rfl⟩, rfl⟩
    refine ⟨j i, (t.mem_orbit_iff).2 (orbitIndex_apply_eq_of_smul_single hj hw₀ ?_), ?_⟩
    · rw [(t.mem_orbit_iff).1 hi, t.orbitIndex_orbitMin]
    · change Pi.single (j i) 1 = w₀ • -(Pi.single i 1 : Fin t.tag.rank → ℤ)
      rw [smul_neg, hj, neg_neg]
  · rintro ⟨i', hi', rfl⟩
    have h1 : i' ∈ t.orbit (t.orbitIndex (j (t.orbitMin a))) := hi'
    rw [t.orbit_orbitIndex, Finset.mem_image] at h1
    obtain ⟨k, -, rfl⟩ := h1
    refine ⟨_, ⟨(t.perm ^ k) (t.orbitMin a), t.perm_pow_mem_orbit (t.orbitMin_mem a) k, rfl⟩, ?_⟩
    change w₀ • -(Pi.single ((t.perm ^ k) (t.orbitMin a)) 1 : Fin t.tag.rank → ℤ) =
      Pi.single ((t.perm ^ k) (j (t.orbitMin a))) 1
    rw [smul_neg, hj, neg_neg, perm_pow_apply_eq_of_smul_single hj hw₀]

theorem map_conj_rootSpan_negSimpleOrbitRoots
    (hmax : ∀ w, (coxeterSystem t.tag).length w ≤ (coxeterSystem t.tag).length w₀)
    (a : Fin t.foldedTag.rank) :
    (rootSpan t.tag K ((fun i => -(Pi.single i 1 : Fin t.tag.rank → ℤ)) '' ↑(t.orbit a)) ⊓
        twistedFixedGroup t K σ).map
          (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom =
      rootSpan t.tag K (simpleOrbitRoots t (t.orbitIndex (j (t.orbitMin a)))) ⊓
        twistedFixedGroup t K σ := by
  have hw₀ := mem_relWeylTwist_of_forall_length_le hmax
  have hn : canonicalRep (coxeterSystem t.tag) K w₀ ∈ twistedFixedGroup t K σ :=
    canonicalRep_mem_twistedFixedGroup t K σ ((mem_relWeylTwist t).1 hw₀)
  rw [Subgroup.map_inf_eq _ _ _ (MulAut.conj _).injective,
    (canonical_weyl_root_transport t.tag K).1 w₀ _ ?_, image_smul_negSimpleOrbitRoots hj hw₀,
    map_conj_eq_of_mem_normalizer (Subgroup.le_normalizer hn)]
  rintro _ ⟨i, -, rfl⟩
  exact isRoot_neg_single _ i

end Opposition

theorem map_conj_graphFixedNegUnipotent
    {w₀ : WeylGroup t.tag}
    (hmax : ∀ w, (coxeterSystem t.tag).length w ≤ (coxeterSystem t.tag).length w₀) :
    (graphFixedNegUnipotent t K σ).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom =
      graphFixedPosUnipotent t K σ := by
  have h₀ := reversesSigns_of_forall_length_le hmax
  have hn : canonicalRep (coxeterSystem t.tag) K w₀ ∈ twistedFixedGroup t K σ :=
    canonicalRep_mem_twistedFixedGroup t K σ
      ((mem_relWeylTwist t).1 (mem_relWeylTwist_of_forall_length_le hmax))
  have hV := (canonical_weyl_root_transport t.tag K).1 w₀ {α | IsRoot t.tag α ∧ height α < 0}
    fun α hα => hα.1
  have himage : (fun α => w₀ • α) '' {α : Fin t.tag.rank → ℤ | IsRoot t.tag α ∧ height α < 0} =
      {α | IsRoot t.tag α ∧ 0 < height α} := by
    ext γ
    constructor
    · rintro ⟨β, ⟨hβ, hβn⟩, rfl⟩
      exact ⟨IsRoot.smul hβ w₀, h₀.height_smul_pos hβ hβn⟩
    · rintro ⟨hγ, hγp⟩
      exact ⟨w₀⁻¹ • γ, ⟨IsRoot.smul hγ w₀⁻¹, h₀.inv _ hγ hγp⟩, smul_inv_smul w₀ γ⟩
  rw [himage] at hV
  rw [graphFixedNegUnipotent, Subgroup.map_inf_eq _ _ _ (MulAut.conj _).injective]
  change (negUnipotent t.tag K).map _ ⊓ _ = posUnipotent t.tag K ⊓ _
  rw [negUnipotent, hV, map_conj_eq_of_mem_normalizer (Subgroup.le_normalizer hn)]
  rfl

variable (t K σ) in
theorem exists_fixed_opposite_data
    (hσ : Function.Surjective σ) :
    ∃ (n₀ : ModGL t.tag K) (δ : Fin t.foldedTag.rank → Fin t.foldedTag.rank),
      n₀ ∈ graphFixedRootGroup t K σ ∧ (∀ a, δ (δ a) = a) ∧
      (graphFixedRootBorel t K σ).map (MulAut.conj n₀).toMonoidHom =
        graphFixedOppositeBorel t K σ ∧
      (graphFixedNegUnipotent t K σ).map (MulAut.conj n₀).toMonoidHom =
        graphFixedPosUnipotent t K σ ∧
      ∀ a, (rootSpan t.tag K ((fun i => -(Pi.single i 1 : Fin t.tag.rank → ℤ)) '' ↑(t.orbit a)) ⊓
          twistedFixedGroup t K σ).map (MulAut.conj n₀).toMonoidHom =
        rootSpan t.tag K (simpleOrbitRoots t (δ a)) ⊓ twistedFixedGroup t K σ := by
  obtain ⟨w₀, hmax, -, -, hsq, -, -⟩ := weyl_longest_element t.tag
  have hw₀ := mem_relWeylTwist_of_forall_length_le hmax
  have hsq' : w₀ * w₀ = 1 := by rw [← pow_two]; exact hsq
  choose j hj using exists_smul_single_eq_neg (reversesSigns_of_forall_length_le hmax) hsq'
  exact ⟨canonicalRep (coxeterSystem t.tag) K w₀, fun a => t.orbitIndex (j (t.orbitMin a)),
    canonicalRep_mem_graphFixedRootGroup hw₀, orbitIndex_apply_orbitMin_involutive hj hw₀ hsq',
    map_conj_graphFixedRootBorel hmax hσ, map_conj_graphFixedNegUnipotent hmax,
    map_conj_rootSpan_negSimpleOrbitRoots hj hmax⟩

theorem exceptional_fixed_minimal_Borel_intersections
    (t : TwistTag) (K : Type) [Field K]
    (σ : K ≃+* K) :
    (∀ A : Subgroup (ModGL t.tag K), A ≤ graphFixedRootGroup t K σ.toRingHom →
      (graphFixedRootBorel t K σ.toRingHom ⋖ A ↔
        ∃ a, A = graphFixedParabolic t K σ.toRingHom {a})) ∧
    Function.Injective
      (fun a : Fin t.foldedTag.rank => graphFixedParabolic t K σ.toRingHom {a}) ∧
    (∀ a, ((graphFixedParabolic t K σ.toRingHom {a} ⊓ graphFixedNegUnipotent t K σ.toRingHom :
        Subgroup (ModGL t.tag K)) : Set (ModGL t.tag K)) =
      Set.range fun c : orbitField t K σ.toRingHom a =>
        (orbitY t K σ.toRingHom a c : ModGL t.tag K)) ∧
    (∀ A : Subgroup (ModGL t.tag K), A ≤ graphFixedRootGroup t K σ.toRingHom →
      (graphFixedOppositeBorel t K σ.toRingHom ⋖ A ↔
        ∃ a, A = graphFixedOppositeMinimalParabolic t K σ.toRingHom a)) ∧
    Function.Injective (graphFixedOppositeMinimalParabolic t K σ.toRingHom) ∧
    ∀ a, ((graphFixedOppositeMinimalParabolic t K σ.toRingHom a ⊓
        graphFixedPosUnipotent t K σ.toRingHom : Subgroup (ModGL t.tag K)) :
          Set (ModGL t.tag K)) =
      Set.range fun c : orbitField t K σ.toRingHom a =>
        (orbitX t K σ.toRingHom a c : ModGL t.tag K) := by
  have hσ : Function.Surjective σ.toRingHom := σ.surjective
  have hPinj : Function.Injective
      (fun a : Fin t.foldedTag.rank => graphFixedParabolic t K σ.toRingHom {a}) :=
    fun _ _ h => Set.singleton_injective (graphFixedParabolic_injective hσ h)
  obtain ⟨n₀, δ, hn₀, hδδ, hB, hV, hY⟩ := exists_fixed_opposite_data t K σ.toRingHom hσ
  set φ : ModGL t.tag K →* ModGL t.tag K := (MulAut.conj n₀).toMonoidHom with hφ
  have hφinj : Function.Injective φ := (MulAut.conj n₀).injective
  have hφsurj : Function.Surjective φ := (MulAut.conj n₀).surjective
  have hP : ∀ a, (graphFixedParabolic t K σ.toRingHom {a}).map φ =
      graphFixedOppositeMinimalParabolic t K σ.toRingHom (δ a) := fun a => by
    rw [graphFixedParabolic_singleton_eq, Subgroup.map_sup, hB, hY,
      graphFixedOppositeMinimalParabolic, closure_range_orbitX]
  have hQ : ∀ b, graphFixedOppositeMinimalParabolic t K σ.toRingHom b =
      (graphFixedParabolic t K σ.toRingHom {δ b}).map φ := fun b => by rw [hP, hδδ]
  refine ⟨fun A hA => graphFixedRootBorel_covBy_iff hσ hA, hPinj,
    fun a => coe_graphFixedParabolic_singleton_inf_negUnipotent hσ a, fun A hA => ?_,
    fun a b h => ?_, fun b => ?_⟩
  · have hAc : (A.comap φ).map φ = A := Subgroup.map_comap_eq_self_of_surjective hφsurj A
    have hAcC : A.comap φ ≤ graphFixedRootGroup t K σ.toRingHom := fun x hx => by
      have h1 : n₀ * x * n₀⁻¹ ∈ graphFixedRootGroup t K σ.toRingHom := hA hx
      have h2 := mul_mem (mul_mem (inv_mem hn₀) h1) hn₀
      simpa [mul_assoc] using h2
    rw [← hB, ← hAc, covBy_map_conj_iff, graphFixedRootBorel_covBy_iff hσ hAcC]
    constructor
    · rintro ⟨a, ha⟩
      exact ⟨δ a, by rw [ha, hP]⟩
    · rintro ⟨b, hb⟩
      refine ⟨δ b, Subgroup.map_injective hφinj ?_⟩
      rw [hb, hQ]
  · rw [hQ, hQ] at h
    have := hPinj (Subgroup.map_injective hφinj h)
    rw [← hδδ a, ← hδδ b]
    exact congrArg δ this
  · rw [hQ, ← hV, ← Subgroup.map_inf_eq _ _ φ hφinj,
      graphFixedParabolic_singleton_inf_negUnipotent hσ, hY, hδδ,
      coe_rootSpan_simpleOrbitRoots_inf]

end CFSG.LieType.Chevalley
