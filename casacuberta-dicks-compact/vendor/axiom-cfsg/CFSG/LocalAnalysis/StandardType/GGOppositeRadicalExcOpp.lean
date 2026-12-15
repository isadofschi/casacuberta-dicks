/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/StandardType/GGOppositeRadicalExcOpp.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open scoped Pointwise` (Set negation is scoped in our Mathlib).

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyUnits
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.OppositeRadicals
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.GroupTheory.SolvableHallNodes
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.BruhatDecomposition
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayer
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayerAction
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalOpposite
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitCollection
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeHolds
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OrdinaryRootCentralizerGeneration
public import CFSG.LieType.Chevalley.ParabolicRadicalLevi
public import CFSG.LieType.Chevalley.ParabolicRadicalLeviRoots
public import CFSG.LieType.Chevalley.ParabolicRadicalNormalizer
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.RootWeightFiltrationData
public import CFSG.LieType.Chevalley.RootWeightFiltrationSpace
public import CFSG.LieType.Chevalley.RootWeightStabilizersGrading
public import CFSG.LieType.Chevalley.SimpleBruhatMultiplication
public import CFSG.LieType.Chevalley.StandardParabolic
public import CFSG.LieType.Chevalley.StandardParabolicCells
public import CFSG.LieType.Chevalley.SylowOpposition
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
public import CFSG.LieType.Steinberg.Collection
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.StandardType.GGOppositeRadicalExcCore
public import CFSG.LocalAnalysis.StandardType.GGOppositeRadicalTransfer
public import CFSG.LocalAnalysis.StandardType.GGTwoSignalizerRadical
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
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
public import Mathlib.Algebra.Group.PUnit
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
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
public import Mathlib.Geometry.Euclidean.Volume.Basic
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
public import Mathlib.GroupTheory.Perm.Cycle.Type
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
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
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
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

open scoped Pointwise

namespace CFSG.StandardType

namespace GGOppRadExc

open CFSG.Open CFSG.LieType.BorelTits CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley
  CFSG.LieType.Chevalley.EvenOddRadical

variable {τ : Tag} {K : Type} [Field K]

theorem oppRadicalRoots_eq_neg (J : Set (Fin τ.rank)) :
    oppRadicalRoots τ J = -parabolicRadicalRoots τ J :=
  Set.ext fun _ => Iff.rfl

theorem ncard_oppRadicalRoots (J : Set (Fin τ.rank)) :
    (oppRadicalRoots τ J).ncard = (parabolicRadicalRoots τ J).ncard := by
  rw [oppRadicalRoots_eq_neg, Set.ncard_neg]

variable {w₀ : WeylGroup τ} {δ : Fin τ.rank → Fin τ.rank}

theorem longest_image_oppRadicalRoots_subset (hinj : Function.Injective δ)
    (hδ : ∀ i, w₀ • (Pi.single i 1 : Fin τ.rank → ℤ) = -Pi.single (δ i) 1)
    (h₀ : ReversesSigns w₀) (J : Set (Fin τ.rank)) :
    (fun α => w₀ • α) '' oppRadicalRoots τ J ⊆ parabolicRadicalRoots τ (δ '' J) := by
  rintro _ ⟨α, hα, rfl⟩
  show w₀ • α ∈ parabolicRadicalRoots τ (δ '' J)
  have hα' : -α ∈ parabolicRadicalRoots τ J := hα
  have hr : IsRoot τ α := isRoot_of_mem_oppRadicalRoots hα
  refine mem_parabolicRadicalRoots_of_degree (IsRoot.smul hr w₀) ?_ ?_
  · have h1 := h₀ (-α) hα'.1.1 hα'.1.2
    rw [smul_neg, height_neg] at h1
    omega
  · rw [parabolicDegree_longest hinj hδ J α]
    have := one_le_parabolicDegree_of_mem hα'
    rw [parabolicDegree_neg] at this
    omega

theorem longest_image_oppRadicalRoots (hinj : Function.Injective δ)
    (hδ : ∀ i, w₀ • (Pi.single i 1 : Fin τ.rank → ℤ) = -Pi.single (δ i) 1) (hsq : w₀ * w₀ = 1)
    (h₀ : ReversesSigns w₀) (J : Set (Fin τ.rank)) :
    (fun α => w₀ • α) '' oppRadicalRoots τ J = parabolicRadicalRoots τ (δ '' J) :=
  Set.Subset.antisymm (longest_image_oppRadicalRoots_subset hinj hδ h₀ J)
    (parabolicRadicalRoots_subset_longest hinj hδ hsq h₀ J)

theorem ncard_parabolicRadicalRoots_longest (hinj : Function.Injective δ)
    (hδ : ∀ i, w₀ • (Pi.single i 1 : Fin τ.rank → ℤ) = -Pi.single (δ i) 1) (hsq : w₀ * w₀ = 1)
    (h₀ : ReversesSigns w₀) (J : Set (Fin τ.rank)) :
    (parabolicRadicalRoots τ (δ '' J)).ncard = (parabolicRadicalRoots τ J).ncard := by
  rw [← longest_image_oppRadicalRoots hinj hδ hsq h₀ J,
    Set.ncard_image_of_injective _ (MulAction.injective w₀), ncard_oppRadicalRoots]

theorem oppRadical_eq_map_conj (hinj : Function.Injective δ)
    (hδ : ∀ i, w₀ • (Pi.single i 1 : Fin τ.rank → ℤ) = -Pi.single (δ i) 1) (hsq : w₀ * w₀ = 1)
    (h₀ : ReversesSigns w₀) (J : Set (Fin τ.rank)) :
    oppRadical τ K J = (parabolicRadical τ K (δ '' J)).map
      (MulAut.conj (canonicalRep (coxeterSystem τ) K w₀)⁻¹).toMonoidHom := by
  refine le_antisymm ?_ (map_conj_longest_parabolicRadical_le hinj hδ hsq h₀ J)
  set n := canonicalRep (coxeterSystem τ) K w₀
  have hmap : (oppRadical τ K J).map (MulAut.conj n).toMonoidHom =
      parabolicRadical τ K (δ '' J) := by
    rw [oppRadical, (canonical_weyl_root_transport τ K).1 w₀ (oppRadicalRoots τ J)
      fun α hα => isRoot_of_mem_oppRadicalRoots hα, longest_image_oppRadicalRoots hinj hδ hsq h₀ J]
    rfl
  rw [← hmap, ← GGTwoSig.map_conj_mul, inv_mul_cancel, GGTwoSig.map_conj_one]

theorem card_oppRadical [Finite K] (hinj : Function.Injective δ)
    (hδ : ∀ i, w₀ • (Pi.single i 1 : Fin τ.rank → ℤ) = -Pi.single (δ i) 1) (hsq : w₀ * w₀ = 1)
    (h₀ : ReversesSigns w₀) (J : Set (Fin τ.rank)) :
    Nat.card (oppRadical τ K J) = Nat.card (parabolicRadical τ K J) := by
  rw [oppRadical_eq_map_conj hinj hδ hsq h₀ J,
    Subgroup.card_map_of_injective (MulAut.conj _).injective, card_parabolicRadical,
    card_parabolicRadical, ncard_parabolicRadicalRoots_longest hinj hδ hsq h₀ J]

theorem parabolicLevi_le_normalizer_oppRadical (hinj : Function.Injective δ)
    (hδ : ∀ i, w₀ • (Pi.single i 1 : Fin τ.rank → ℤ) = -Pi.single (δ i) 1) (hsq : w₀ * w₀ = 1)
    (h₀ : ReversesSigns w₀) (J : Set (Fin τ.rank)) :
    parabolicLevi τ K J ≤ Subgroup.normalizer (oppRadical τ K J : Set (ModGL τ K)) := by
  rw [oppRadical_eq_map_conj hinj hδ hsq h₀ J]
  exact fun m hm => mem_normalizer_map_conj_inv (((parabolicLevi_le_parabolicSubgroup (δ '' J)).trans
    (parabolicSubgroup_le_normalizer_parabolicRadical (δ '' J)))
    (map_conj_parabolicLevi_le hδ J (Subgroup.mem_map_of_mem _ hm)))

theorem oppRadical_mem_oppositePRadicals_prime [Finite K] (r : ℕ) [Fact r.Prime] [CharP K r]
    (hinj : Function.Injective δ)
    (hδ : ∀ i, w₀ • (Pi.single i 1 : Fin τ.rank → ℤ) = -Pi.single (δ i) 1) (hsq : w₀ * w₀ = 1)
    (h₀ : ReversesSigns w₀) (J : Set (Fin τ.rank)) :
    oppRadical τ K J ∈ CFSG.GroupTheory.oppositePRadicals r (adjointGroup τ K)
      (parabolicRadical τ K J) := by
  refine ⟨?_, card_oppRadical hinj hδ hsq h₀ J, ?_⟩
  · rw [oppRadical_eq_map_conj hinj hδ hsq h₀ J]
    refine (isRadicalPGroup_parabolicRadical_prime r (δ '' J)).map_mulAut
      (MulAut.conj (canonicalRep (coxeterSystem τ) K w₀)⁻¹) ?_
    refine Subgroup.mem_normalizer_iff_map_conj_eq.mp ?_
    exact Subgroup.le_normalizer (inv_mem (canonicalRep_mem_adjointGroup _ K w₀))
  · rw [adjointGroup_inf_normalizer_parabolicRadical, inf_comm]
    exact parabolicSubgroup_inf_oppRadical J

theorem parabolicRadical_sup_oppRadical [IsSimpleGroup (adjointGroup τ K)]
    (hinj : Function.Injective δ)
    (hδ : ∀ i, w₀ • (Pi.single i 1 : Fin τ.rank → ℤ) = -Pi.single (δ i) 1) (hsq : w₀ * w₀ = 1)
    (h₀ : ReversesSigns w₀) {J : Set (Fin τ.rank)} (hJ : J ≠ Set.univ) :
    parabolicRadical τ K J ⊔ oppRadical τ K J = adjointGroup τ K := by
  set C := adjointGroup τ K with hCdef
  set Q := parabolicRadical τ K J with hQdef
  set Q' := oppRadical τ K J with hQ'def
  have hQ1 : Q ≠ ⊥ := parabolicRadical_ne_bot hJ
  have hQC : Q ≤ C := rootSpan_le_adjointGroup K _
  have hQ'C : Q' ≤ C := rootSpan_le_adjointGroup K _
  have hMQ : parabolicLevi τ K J ≤ Subgroup.normalizer (Q : Set (ModGL τ K)) :=
    (parabolicLevi_le_parabolicSubgroup J).trans
      (parabolicSubgroup_le_normalizer_parabolicRadical J)
  have hMQ' := parabolicLevi_le_normalizer_oppRadical (K := K) hinj hδ hsq h₀ J
  have hgen : C ≤ Q ⊔ Q' ⊔ parabolicLevi τ K J := by
    refine (Subgroup.closure_le _).2 ?_
    rintro g ⟨i, c, hg | hg⟩
    · have hg' : g = xUnit τ K i c := Units.ext (hg.trans (coe_xUnit i c).symm)
      rw [hg']
      by_cases hi : i ∈ J
      · exact Subgroup.mem_sup_right (xUnit_mem_parabolicLevi hi c)
      · exact Subgroup.mem_sup_left (Subgroup.mem_sup_left (xUnit_mem_parabolicRadical hi c))
    · have hg' : g = yUnit τ K i c := Units.ext (hg.trans (coe_yUnit i c).symm)
      rw [hg']
      by_cases hi : i ∈ J
      · exact Subgroup.mem_sup_right (yUnit_mem_parabolicLevi hi c)
      · refine Subgroup.mem_sup_left (Subgroup.mem_sup_right ?_)
        rw [← pinnedX_neg_single]
        refine pinnedX_mem_rootSpan ?_ c
        show -(-Pi.single i 1) ∈ parabolicRadicalRoots τ J
        rw [neg_neg]
        exact mem_parabolicRadicalRoots_iff.2 ⟨isRoot_single τ i,
          by rw [height_single]; exact one_pos, i, hi, by simp⟩
  have hXC : Q ⊔ Q' ≤ C := sup_le hQC hQ'C
  refine le_antisymm hXC ?_
  have hN : C ≤ Subgroup.normalizer ((Q ⊔ Q' : Subgroup (ModGL τ K)) : Set (ModGL τ K)) :=
    hgen.trans (sup_le Subgroup.le_normalizer fun m hm =>
      mem_normalizer_sup_of_mem (hMQ hm) (hMQ' hm))
  have : ((Q ⊔ Q').subgroupOf C).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hXC).2 hN
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal ((Q ⊔ Q').subgroupOf C) with h | h
  · exfalso
    apply hQ1
    have hdis := Subgroup.subgroupOf_eq_bot.1 h
    exact eq_bot_iff.2 fun q hq => (Subgroup.disjoint_def.1 hdis)
      (Subgroup.mem_sup_left hq) (hQC hq) ▸ Subgroup.mem_bot.2 rfl
  · exact Subgroup.subgroupOf_eq_top.1 h

theorem exists_eq_map_conj_oppRadical_prime [Finite K] (r : ℕ) [Fact r.Prime] [CharP K r]
    (hinj : Function.Injective δ)
    (hδ : ∀ i, w₀ • (Pi.single i 1 : Fin τ.rank → ℤ) = -Pi.single (δ i) 1) (hsq : w₀ * w₀ = 1)
    (h₀ : ReversesSigns w₀) {J : Set (Fin τ.rank)} (hJ : J ≠ Set.univ)
    {V : Subgroup (ModGL τ K)}
    (hV : V ∈ CFSG.GroupTheory.oppositePRadicals r (adjointGroup τ K)
      (parabolicRadical τ K J)) :
    ∃ u ∈ parabolicRadical τ K J, V = (oppRadical τ K J).map (MulAut.conj u).toMonoidHom := by
  have := finite_modGL (τ := τ) (K := K)
  obtain ⟨hVrad, hVcard, hVinf⟩ := hV
  rw [adjointGroup_inf_normalizer_parabolicRadical] at hVinf
  have hQ1 : parabolicRadical τ K J ≠ ⊥ := parabolicRadical_ne_bot hJ
  have hVne : V ≠ ⊥ := by
    rintro rfl
    apply hQ1
    apply Subgroup.eq_bot_of_card_eq
    rw [← hVcard, Subgroup.card_bot]
  obtain ⟨g, hg, K', rfl⟩ := exists_eq_map_conj_parabolicRadical_prime r hVne hVrad
  have hq : 2 ≤ Nat.card K := Finite.one_lt_card
  have hcardR : (parabolicRadicalRoots τ K').ncard = (parabolicRadicalRoots τ J).ncard := by
    have h := hVcard
    rw [Subgroup.card_map_of_injective (MulAut.conj g).injective, card_parabolicRadical,
      card_parabolicRadical] at h
    exact Nat.pow_right_injective hq h
  have hRJ0 : (parabolicRadicalRoots τ J).ncard ≠ 0 := by
    intro h0
    apply hQ1
    apply Subgroup.eq_bot_of_card_eq
    rw [card_parabolicRadical, h0, pow_zero]
  have hg' : g ∈ (adjointGroup τ K : Set (ModGL τ K)) := hg
  rw [adjointGroup_eq_iUnion_bruhatCell, Set.mem_iUnion] at hg'
  obtain ⟨w, hw⟩ := hg'
  obtain ⟨b, hb, b', hb', rfl⟩ := mem_bruhatCell.mp hw
  set n := canonicalRep (coxeterSystem τ) K w with hn
  set S := (fun α => w • α) '' parabolicRadicalRoots τ K' with hS
  have hb'N : b' ∈ Subgroup.normalizer (parabolicRadical τ K K' : Set (ModGL τ K)) :=
    parabolicSubgroup_le_normalizer_parabolicRadical K' (borelGroup_le_parabolicSubgroup K' hb')
  have hVeq : (parabolicRadical τ K K').map (MulAut.conj (b * n * b')).toMonoidHom =
      (rootSpan τ K S).map (MulAut.conj b).toMonoidHom := by
    rw [GGTwoSig.map_conj_mul, GGTwoSig.map_conj_mul, GGTwoSig.map_conj_eq hb'N, parabolicRadical,
      (canonical_weyl_root_transport τ K).1 w (parabolicRadicalRoots τ K')
        (fun α hα => hα.1.1)]
  rw [hVeq] at hVinf ⊢
  have hbP : b ∈ parabolicSubgroup τ K J := borelGroup_le_parabolicSubgroup J hb
  have hSsub : S ⊆ oppRadicalRoots τ J := by
    rintro _ ⟨α, hα, rfl⟩
    by_contra hβ
    have hr : IsRoot τ (w • α) := IsRoot.smul hα.1.1 w
    have hle : rootSubgroup τ K (w • α) ≤ parabolicSubgroup τ K J := by
      rcases IsRoot.height_pos_or_neg hr with hpos | hneg
      · exact (rootSubgroup_le_posUnipotent hr hpos).trans (posUnipotent_le_parabolicSubgroup J)
      · refine rootSubgroup_le_parabolicSubgroup_of_neg ?_
        have hmem : -(w • α) ∈ {β | IsRoot τ β ∧ 0 < height β} :=
          ⟨IsRoot.neg hr, by rw [height_neg]; omega⟩
        by_contra hnot
        exact hβ ⟨hmem, hnot⟩
    have h1 : pinnedX τ K (w • α) 1 ∈ rootSpan τ K S :=
      pinnedX_mem_rootSpan (show w • α ∈ S from ⟨α, hα, rfl⟩) 1
    have h2 : b * pinnedX τ K (w • α) 1 * b⁻¹ ∈
        (rootSpan τ K S).map (MulAut.conj b).toMonoidHom ⊓ parabolicSubgroup τ K J :=
      Subgroup.mem_inf.mpr ⟨⟨_, h1, rfl⟩, mul_mem (mul_mem hbP
        (hle (Subgroup.subset_closure ⟨1, rfl⟩))) (inv_mem hbP)⟩
    rw [hVinf, Subgroup.mem_bot] at h2
    have h3 : pinnedX τ K (w • α) 1 = 1 := by
      have := congrArg (fun x => b⁻¹ * x * b) h2
      simpa [mul_assoc] using this
    exact one_ne_zero (pinnedX_injective τ K _ (h3.trans (pinnedX_zero τ K _).symm))
  have hSeq : S = oppRadicalRoots τ J := by
    refine Set.eq_of_subset_of_ncard_le hSsub ?_ ?_
    · rw [ncard_oppRadicalRoots, hS, Set.ncard_image_of_injective _ (MulAction.injective w),
        hcardR]
    · refine Set.finite_of_ncard_ne_zero ?_
      rwa [ncard_oppRadicalRoots]
  rw [hSeq, ← oppRadical]
  have hbB : b ∈ (borelGroup τ K : Set (ModGL τ K)) := hb
  rw [borelGroup_eq_mul_parabolic J] at hbB
  obtain ⟨u, hu, t, ht, rfl⟩ := Set.mem_mul.mp hbB
  obtain ⟨h, hh, v, hv, rfl⟩ := Set.mem_mul.mp ht
  have htM : h * v ∈ parabolicLevi τ K J :=
    mul_mem (torusGroup_le_parabolicLevi J hh) (parabolicLeviUnipotent_le_parabolicLevi J hv)
  refine ⟨u, hu, ?_⟩
  rw [GGTwoSig.map_conj_mul, GGTwoSig.map_conj_eq
    (parabolicLevi_le_normalizer_oppRadical hinj hδ hsq h₀ J htM)]

theorem hasGoodOppositePRadicals_parabolicRadical_prime [Finite K] (r : ℕ) [Fact r.Prime]
    [CharP K r] [IsSimpleGroup (adjointGroup τ K)]
    {J : Set (Fin τ.rank)} (hJ : J ≠ Set.univ) :
    CFSG.GroupTheory.HasGoodOppositePRadicals r (adjointGroup τ K) (parabolicRadical τ K J) := by
  obtain ⟨w₀, δ, hinj, hδ, hsq, h₀⟩ := exists_longest τ
  exact ⟨oppRadical τ K J, oppRadical_mem_oppositePRadicals_prime r hinj hδ hsq h₀ J,
    parabolicRadical_sup_oppRadical hinj hδ hsq h₀ hJ,
    fun V hV => exists_eq_map_conj_oppRadical_prime r hinj hδ hsq h₀ hJ hV⟩

theorem hasGoodOppositePRadicals_adjointGroup_prime [Finite K] (r : ℕ) [Fact r.Prime]
    [CharP K r] [IsSimpleGroup (adjointGroup τ K)]
    {R : Subgroup (ModGL τ K)} (hR : R ≠ ⊥)
    (hRad : CFSG.GroupTheory.IsRadicalPGroup r (adjointGroup τ K) R) :
    CFSG.GroupTheory.HasGoodOppositePRadicals r (adjointGroup τ K) R := by
  obtain ⟨g, hg, J, rfl⟩ := exists_eq_map_conj_parabolicRadical_prime r hR hRad
  have hJ : J ≠ Set.univ := by
    rintro rfl
    apply hR
    rw [parabolicRadical_univ, Subgroup.map_bot]
  exact (hasGoodOppositePRadicals_parabolicRadical_prime r hJ).map_conj
    (Subgroup.le_normalizer hg)

theorem ggOppRadGood_adjointGroup [Finite K] [CharP K 2] [IsSimpleGroup (adjointGroup τ K)]
    {R : Subgroup (ModGL τ K)} (hR : R ≠ ⊥) (hRad : GGRadicalTwo (adjointGroup τ K) R) :
    GGOppRadGood (adjointGroup τ K) R := by
  have hRad' : CFSG.GroupTheory.IsRadicalPGroup 2 (adjointGroup τ K) R := by
    simpa [CFSG.GroupTheory.IsRadicalPGroup, GGRadicalTwo] using hRad
  have h := hasGoodOppositePRadicals_adjointGroup_prime (τ := τ) (K := K) 2 hR hRad'
  simpa [CFSG.GroupTheory.HasGoodOppositePRadicals, GGOppRadGood,
    CFSG.GroupTheory.oppositePRadicals, ggOppositeRadicals,
    CFSG.GroupTheory.IsRadicalPGroup, GGRadicalTwo] using h

end GGOppRadExc

end CFSG.StandardType
