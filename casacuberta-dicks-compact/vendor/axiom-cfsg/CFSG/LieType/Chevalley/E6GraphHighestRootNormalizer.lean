/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/E6GraphHighestRootNormalizer.lean`.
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
public import CFSG.ClassicalGroups.Unitary.Form
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.BruhatDecomposition
public import CFSG.LieType.Chevalley.C2E6SubsystemBruhatDefs
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.E6GraphHighestRootData
public import CFSG.LieType.Chevalley.E6GraphLeviIntersections
public import CFSG.LieType.Chevalley.E6GraphLeviRealization
public import CFSG.LieType.Chevalley.E6GraphLeviTheta
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedHighestRoot
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedSylowOpposition
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OppositeBorel
public import CFSG.LieType.Chevalley.ParabolicRadicalLevi
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.ParabolicWeylStabilizer
public import CFSG.LieType.Chevalley.ProductInjectivity
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SimpleBruhatMultiplication
public import CFSG.LieType.Chevalley.StandardParabolic
public import CFSG.LieType.Chevalley.StandardParabolicCells
public import CFSG.LieType.Chevalley.SylowOpposition
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Pairs
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.IntervalCases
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
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley.E6GraphHighestRootNormalizer

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley.E6GraphHighestRoot
  CFSG.LieType.Chevalley.E6GraphLevi CFSG.LieType.Steinberg.Adjoint
open scoped Pointwise

variable {E : Type} [Field E]

theorem borelGroup_le_normalizer_rootSubgroup :
    borelGroup TwistTag.E6.tag E ≤ Subgroup.normalizer
      (rootSubgroup TwistTag.E6.tag E e6HighestRoot : Set (ModGL TwistTag.E6.tag E)) := by
  refine sup_le (torusGroup_le_normalizer_rootSubgroup isRoot_e6HighestRoot) fun u hu => ?_
  have hc : ∀ g ∈ rootSubgroup TwistTag.E6.tag E e6HighestRoot, u * g * u⁻¹ = g := by
    intro g hg
    obtain ⟨c, rfl⟩ := mem_rootSubgroup.1 hg
    rw [(commute_e6HighestRoot_of_mem_posUnipotent E hu c).eq, mul_inv_cancel_right]
  rw [Subgroup.mem_normalizer_iff]
  intro g
  constructor
  · intro hg
    rw [hc g hg]
    exact hg
  · intro hg
    have e := hc _ hg
    have : g = u * g * u⁻¹ := by
      calc g = u⁻¹ * (u * (u * g * u⁻¹) * u⁻¹) * u := by rw [e]; group
        _ = u * g * u⁻¹ := by group
    rw [this]
    exact hg

theorem eq_e6HighestRoot_of_pinnedX_eq
    {β : Fin TwistTag.E6.tag.rank → ℤ}
    (hβ : IsRoot TwistTag.E6.tag β) {d e : E} (hd : d ≠ 0)
    (h : pinnedX TwistTag.E6.tag E β d = pinnedX TwistTag.E6.tag E e6HighestRoot e) :
    β = e6HighestRoot := by
  by_contra hne
  rcases IsRoot.height_pos_or_neg hβ with hpos | hneg
  · have hinj : Function.Injective ![β, e6HighestRoot] := by
      intro i j hij
      fin_cases i <;> fin_cases j
      · rfl
      · exact absurd hij hne
      · exact absurd hij.symm hne
      · rfl
    have hposα : ∀ i, IsRoot TwistTag.E6.tag (![β, e6HighestRoot] i) ∧
        0 < height (![β, e6HighestRoot] i) := by
      intro i
      fin_cases i
      · exact ⟨hβ, hpos⟩
      · refine ⟨isRoot_e6HighestRoot, ?_⟩
        show 0 < height e6HighestRoot
        rw [height_e6HighestRoot]
        norm_num
    have hprod := (positive_root_product_injectivity TwistTag.E6.tag E _ hinj hposα).2
      (a₁ := ![d, 0]) (a₂ := ![0, e]) (by simp [List.ofFn_succ, pinnedX_zero, h])
    have := congrFun hprod 0
    exact hd (by simpa using this)
  · obtain ⟨w₀, hw₀, -⟩ := weyl_longest_element TwistTag.E6.tag
    have hbot := (opposite_Borel_intersection TwistTag.E6.tag E w₀ hw₀).2.2.2
    have hmem : pinnedX TwistTag.E6.tag E β d ∈
        borelGroup TwistTag.E6.tag E ⊓ negUnipotent TwistTag.E6.tag E := by
      refine Subgroup.mem_inf.2 ⟨?_, pinnedX_mem_rootSpan
        (S := {α | IsRoot TwistTag.E6.tag α ∧ height α < 0}) ⟨hβ, hneg⟩ d⟩
      rw [h]
      exact Subgroup.mem_sup_right (pinnedX_e6HighestRoot_mem_posUnipotent e)
    rw [hbot, Subgroup.mem_bot] at hmem
    exact hd (pinnedX_injective (τ := TwistTag.E6.tag) (R := E) β
      (hmem.trans (pinnedX_zero _ _ _).symm))

theorem mem_parabolicSubgroup_of_conj
    (h2 : (2 : E) = 0) {g : ModGL TwistTag.E6.tag E}
    (hg : g ∈ adjointGroup TwistTag.E6.tag E) {c : E}
    (hc : g * pinnedX TwistTag.E6.tag E e6HighestRoot 1 * g⁻¹ =
      pinnedX TwistTag.E6.tag E e6HighestRoot c) :
    g ∈ parabolicSubgroup TwistTag.E6.tag E setA := by
  have hg' : g ∈ ⋃ w, bruhatCell TwistTag.E6.tag E w := by
    rw [← adjointGroup_eq_iUnion_bruhatCell]
    exact hg
  obtain ⟨w, hw⟩ := Set.mem_iUnion.1 hg'
  have hw' := hw
  obtain ⟨b, hb, b', hb', rfl⟩ := mem_bruhatCell.1 hw'
  have hB := borelGroup_le_normalizer_rootSubgroup (E := E)
  obtain ⟨d, hd⟩ := mem_rootSubgroup.1 ((Subgroup.mem_normalizer_iff.1 (hB hb') _).1
    (mem_rootSubgroup.2 ⟨1, rfl⟩))
  have hd0 : d ≠ 0 := by
    rintro rfl
    rw [pinnedX_zero] at hd
    have h1 : pinnedX TwistTag.E6.tag E e6HighestRoot (1 : E) = 1 := by
      calc pinnedX TwistTag.E6.tag E e6HighestRoot (1 : E) =
            b'⁻¹ * (b' * pinnedX TwistTag.E6.tag E e6HighestRoot 1 * b'⁻¹) * b' := by group
        _ = 1 := by rw [← hd]; group
    exact one_ne_zero (pinnedX_injective (τ := TwistTag.E6.tag) (R := E) e6HighestRoot
      (h1.trans (pinnedX_zero _ _ _).symm))
  obtain ⟨e, he⟩ := mem_rootSubgroup.1 ((Subgroup.mem_normalizer_iff.1 (hB (inv_mem hb)) _).1
    (mem_rootSubgroup.2 ⟨c, rfl⟩))
  have hn := canonicalRep_mul_pinnedX_mul_inv_of_two h2 w isRoot_e6HighestRoot d
  have hkey : pinnedX TwistTag.E6.tag E (w • e6HighestRoot) d =
      pinnedX TwistTag.E6.tag E e6HighestRoot e := by
    rw [← hn, he, hd, ← hc]
    group
  have hwθ := eq_e6HighestRoot_of_pinnedX_eq (IsRoot.smul isRoot_e6HighestRoot w) hd0 hkey
  have hwA : w ∈ parabolicWeylGroup TwistTag.E6.tag setA := by
    have hset := (parabolic_Weyl_coordinate_stabilizer TwistTag.E6.tag setA).1
    have hmem : w ∈ (parabolicWeylGroup TwistTag.E6.tag setA : Set (WeylGroup _)) := by
      rw [hset]
      intro v i hi
      have hi' : i = e6Idx 1 := by
        by_contra h'
        exact hi h'
      subst hi'
      rw [← iform_e6HighestRoot (w • v), ← iform_e6HighestRoot v]
      calc iform e6HighestRoot (w • v) = iform (w • e6HighestRoot) (w • v) := by rw [hwθ]
        _ = iform e6HighestRoot v := iform_smul w e6HighestRoot v
    exact hmem
  have hP := (standard_parabolic_cells TwistTag.E6.tag E).1 setA
  have hmem : b * canonicalRep (coxeterSystem TwistTag.E6.tag) E w * b' ∈
      (parabolicSubgroup TwistTag.E6.tag E setA : Set (ModGL TwistTag.E6.tag E)) := by
    rw [hP]
    exact Set.mem_biUnion hwA hw
  exact hmem

theorem posUnipotent_le_centralizer
    {k : Type} [Field k] (ι : k →+* E) :
    posUnipotent TwistTag.E6.tag E ≤
      Subgroup.centralizer (thetaRootGroup ι : Set (ModGL TwistTag.E6.tag E)) := fun u hu =>
  Subgroup.mem_centralizer_iff.2 fun r hr => by
    obtain ⟨c, rfl⟩ := (mem_thetaRootGroup ι).1 hr
    exact (commute_e6HighestRoot_of_mem_posUnipotent E hu (ι c)).symm.eq

theorem thetaTorus_le_normalizer
    (h2 : (2 : E) = 0) {k : Type} [Field k] (ι : k →+* E) :
    thetaTorus ι ≤ Subgroup.normalizer (thetaRootGroup ι : Set (ModGL TwistTag.E6.tag E)) := by
  have hfwd : ∀ h ∈ thetaTorus ι, ∀ g ∈ thetaRootGroup ι, h * g * h⁻¹ ∈ thetaRootGroup ι := by
    rintro _ ⟨a, rfl⟩ g hg
    obtain ⟨c, rfl⟩ := (mem_thetaRootGroup ι).1 hg
    rw [MonoidHom.comp_apply, thetaTorusHom_apply, rootTorusSL2_conj_pinnedX_map h2]
    exact (mem_thetaRootGroup ι).2 ⟨_, rfl⟩
  intro h hh
  rw [Subgroup.mem_normalizer_iff]
  intro g
  refine ⟨hfwd h hh g, fun hg => ?_⟩
  have := hfwd h⁻¹ (inv_mem hh) _ hg
  rwa [show h⁻¹ * (h * g * h⁻¹) * h⁻¹⁻¹ = g by group] at this

theorem eq_one_of_mem_thetaTorus_of_mem_centralizer
    (h2 : (2 : E) = 0) {k : Type} [Field k]
    (ι : k →+* E) {h : ModGL TwistTag.E6.tag E} (hh : h ∈ thetaTorus ι)
    (hc : h ∈ Subgroup.centralizer (thetaRootGroup ι : Set (ModGL TwistTag.E6.tag E))) :
    h = 1 := by
  obtain ⟨a, rfl⟩ := hh
  have hX : pinnedX TwistTag.E6.tag E e6HighestRoot (ι 1) ∈ thetaRootGroup ι :=
    (mem_thetaRootGroup ι).2 ⟨1, rfl⟩
  have h1 := Subgroup.mem_centralizer_iff.1 hc _ hX
  have h3 := rootTorusSL2_conj_pinnedX_map h2 ι a 1
  rw [← thetaTorusHom_apply] at h3
  rw [MonoidHom.comp_apply] at h1
  have h4 : pinnedX TwistTag.E6.tag E e6HighestRoot (ι ((a : k) ^ 2 * 1)) =
      pinnedX TwistTag.E6.tag E e6HighestRoot (ι 1) := by
    rw [← h3, ← h1, mul_inv_cancel_right]
  have h5 := ι.injective (pinnedX_injective (τ := TwistTag.E6.tag) (R := E) e6HighestRoot h4)
  have hk2 : (2 : k) = 0 := ι.injective (by rw [map_ofNat, map_zero]; exact h2)
  have ha : a = 1 := Units.ext (eq_one_of_mul_self_eq_one_of_two_eq_zero hk2
    (by rw [← sq]; simpa using h5))
  rw [ha, map_one]

theorem existsUnique_mul_of_le_normalizer {G : Type*} [Group G] {Q L : Subgroup G}
    (hQL : Q ⊓ L = ⊥) (hLN : L ≤ Subgroup.normalizer (Q : Set G)) :
    ∀ g ∈ Q ⊔ L, ∃! p : G × G, p.1 ∈ Q ∧ p.2 ∈ L ∧ g = p.1 * p.2 := by
  intro g hg
  have hg' : g ∈ (Q : Set G) * (L : Set G) := by
    rw [← Subgroup.coe_mul_of_right_le_normalizer_left _ _ hLN]
    exact hg
  obtain ⟨q, hq, l, hl, rfl⟩ := hg'
  refine ⟨(q, l), ⟨hq, hl, rfl⟩, ?_⟩
  rintro ⟨q', l'⟩ ⟨hq', hl', h⟩
  have hmem : q⁻¹ * q' ∈ Q ⊓ L := by
    refine Subgroup.mem_inf.2 ⟨mul_mem (inv_mem hq) hq', ?_⟩
    have e : q⁻¹ * q' = l * l'⁻¹ := by
      calc q⁻¹ * q' = q⁻¹ * (q' * l') * l'⁻¹ := by group
        _ = q⁻¹ * (q * l) * l'⁻¹ := by rw [← h]
        _ = l * l'⁻¹ := by group
    rw [e]
    exact mul_mem hl (inv_mem hl')
  rw [hQL, Subgroup.mem_bot, inv_mul_eq_one] at hmem
  subst hmem
  have : l = l' := mul_left_cancel h
  subst this
  rfl

theorem normalizer_centralizer_of_factors {G' : Type*} [Group G'] {R Q L H P G : Subgroup G'}
    (hNP : Subgroup.normalizer (R : Set G') ⊓ G ≤ P) (hPG : P ≤ G)
    (hQP : Q ≤ P) (hQn : (Q.subgroupOf P).Normal) (hQM : Q ⊓ (L ⊔ H) = ⊥)
    (hQMsup : Q ⊔ (L ⊔ H) = P)
    (hQMuniq : ∀ g ∈ P, ∃! qm : G' × G', qm.1 ∈ Q ∧ qm.2 ∈ L ⊔ H ∧ g = qm.1 * qm.2)
    (hLHuniq : ∀ m ∈ L ⊔ H, ∃! p : G' × G', p.1 ∈ L ∧ p.2 ∈ H ∧ m = p.1 * p.2)
    (hQC : Q ≤ Subgroup.centralizer (R : Set G')) (hLC : L ≤ Subgroup.centralizer (R : Set G'))
    (hHN : H ≤ Subgroup.normalizer (R : Set G'))
    (hHC : ∀ h ∈ H, h ∈ Subgroup.centralizer (R : Set G') → h = 1) :
    Subgroup.normalizer (R : Set G') ⊓ G = P ∧
    Q ⊔ (L ⊔ H) = Subgroup.normalizer (R : Set G') ⊓ G ∧
    (Q.subgroupOf (Subgroup.normalizer (R : Set G') ⊓ G)).Normal ∧
    (∀ g ∈ Subgroup.normalizer (R : Set G') ⊓ G, ∃! t : G' × G' × G',
      t.1 ∈ Q ∧ t.2.1 ∈ L ∧ t.2.2 ∈ H ∧ g = t.1 * (t.2.1 * t.2.2)) ∧
    Subgroup.centralizer (R : Set G') ⊓ G = Q ⊔ L ∧
    (Q.subgroupOf (Q ⊔ L)).Normal ∧ Q ⊓ L = ⊥ ∧
    ∀ g ∈ Subgroup.centralizer (R : Set G') ⊓ G, ∃! p : G' × G',
      p.1 ∈ Q ∧ p.2 ∈ L ∧ g = p.1 * p.2 := by
  have hCN := Subgroup.centralizer_le_normalizer (R : Set G')
  have hPN : P ≤ Subgroup.normalizer (R : Set G') := by
    rw [← hQMsup]
    exact sup_le (hQC.trans hCN) (sup_le (hLC.trans hCN) hHN)
  have hN : Subgroup.normalizer (R : Set G') ⊓ G = P := le_antisymm hNP (le_inf hPN hPG)
  have hLP : L ≤ P := (le_sup_left.trans le_sup_right).trans hQMsup.le
  have hPnorm : P ≤ Subgroup.normalizer (Q : Set G') :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hQP).1 hQn
  have hQL : Q ⊓ L = ⊥ := eq_bot_iff.2 ((inf_le_inf_left _ le_sup_left).trans hQM.le)
  have hQLsup : Q ⊔ L ≤ P := sup_le hQP hLP
  have hC : Subgroup.centralizer (R : Set G') ⊓ G = Q ⊔ L := by
    refine le_antisymm (fun g hg => ?_)
      (sup_le (le_inf hQC (hQP.trans hPG)) (le_inf hLC (hLP.trans hPG)))
    obtain ⟨hgC, hgG⟩ := Subgroup.mem_inf.1 hg
    have hgP : g ∈ P := hNP (Subgroup.mem_inf.2 ⟨hCN hgC, hgG⟩)
    obtain ⟨⟨q, m⟩, ⟨hq, hm, rfl⟩, -⟩ := hQMuniq _ hgP
    obtain ⟨⟨l, h⟩, ⟨hl, hh, rfl⟩, -⟩ := hLHuniq m hm
    have hhC : h ∈ Subgroup.centralizer (R : Set G') := by
      have e : h = l⁻¹ * q⁻¹ * (q * (l * h)) := by group
      rw [e]
      exact mul_mem (mul_mem (inv_mem (hLC hl)) (inv_mem (hQC hq))) hgC
    rw [hHC h hh hhC, mul_one]
    exact mul_mem (Subgroup.mem_sup_left hq) (Subgroup.mem_sup_right hl)
  refine ⟨hN, hQMsup.trans hN.symm, ?_, fun g hg => ?_, hC, ?_, hQL, ?_⟩
  · rw [hN]
    exact hQn
  · rw [hN] at hg
    obtain ⟨⟨q, m⟩, ⟨hq, hm, rfl⟩, hqu⟩ := hQMuniq g hg
    obtain ⟨⟨l, h⟩, ⟨hl, hh, rfl⟩, hlu⟩ := hLHuniq m hm
    refine ⟨(q, l, h), ⟨hq, hl, hh, rfl⟩, ?_⟩
    rintro ⟨q', l', h'⟩ ⟨hq', hl', hh', he⟩
    have h1 := hqu (q', l' * h') ⟨hq', mul_mem (Subgroup.mem_sup_left hl')
      (Subgroup.mem_sup_right hh'), he⟩
    obtain ⟨rfl, h2⟩ := Prod.ext_iff.1 h1
    have h3 := hlu (l', h') ⟨hl', hh', h2.symm⟩
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h3
    rfl
  · exact (Subgroup.normal_subgroupOf_iff_le_normalizer le_sup_left).2 (hQLsup.trans hPnorm)
  · rw [hC]
    exact existsUnique_mul_of_le_normalizer hQL (hLP.trans hPnorm)

theorem _root_.CFSG.LieType.Chevalley.even_E6_graph_highest_root_normalizer
    (f : ℕ)
    (hf : 1 ≤ f) (k K : Type) [Field k] [Field K] [Algebra k K] (hk : Nat.card k = 2 ^ f)
    (hK : Nat.card K = (2 ^ f) ^ 2) (σ : K →+* K) (hσ : ∀ c, σ c = c ^ 2 ^ f) :
    (Subgroup.normalizer (thetaRootGroup (RingHom.id k) : Set (ModGL TwistTag.E6.tag k)) ⊓
          adjointGroup TwistTag.E6.tag k =
        parabolicSubgroup TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k ∧
      (parabolicRadical TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k) ⊔
          ((subsystemGroup TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k) ⊔
            thetaTorus (RingHom.id k)) =
        Subgroup.normalizer (thetaRootGroup (RingHom.id k) : Set (ModGL TwistTag.E6.tag k)) ⊓
          adjointGroup TwistTag.E6.tag k ∧
      ((parabolicRadical TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k).subgroupOf
        (Subgroup.normalizer (thetaRootGroup (RingHom.id k) : Set (ModGL TwistTag.E6.tag k)) ⊓
          adjointGroup TwistTag.E6.tag k)).Normal ∧
      (∀ g ∈ Subgroup.normalizer (thetaRootGroup (RingHom.id k) : Set (ModGL TwistTag.E6.tag k)) ⊓
          adjointGroup TwistTag.E6.tag k,
        ∃! t : ModGL TwistTag.E6.tag k × ModGL TwistTag.E6.tag k × ModGL TwistTag.E6.tag k,
          t.1 ∈ parabolicRadical TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k ∧
          t.2.1 ∈ subsystemGroup TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k ∧
          t.2.2 ∈ thetaTorus (RingHom.id k) ∧ g = t.1 * (t.2.1 * t.2.2)) ∧
      (∀ l ∈ subsystemGroup TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k,
        ∀ h ∈ thetaTorus (RingHom.id k), l * h = h * l) ∧
      Subgroup.centralizer (thetaRootGroup (RingHom.id k) : Set (ModGL TwistTag.E6.tag k)) ⊓
          adjointGroup TwistTag.E6.tag k =
        (parabolicRadical TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k) ⊔
          (subsystemGroup TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k) ∧
      ((parabolicRadical TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k).subgroupOf
        ((parabolicRadical TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k) ⊔
          (subsystemGroup TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k))).Normal ∧
      (parabolicRadical TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k) ⊓
          (subsystemGroup TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k) = ⊥ ∧
      (∀ g ∈ Subgroup.centralizer (thetaRootGroup (RingHom.id k) :
          Set (ModGL TwistTag.E6.tag k)) ⊓ adjointGroup TwistTag.E6.tag k,
        ∃! p : ModGL TwistTag.E6.tag k × ModGL TwistTag.E6.tag k,
          p.1 ∈ parabolicRadical TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k ∧
          p.2 ∈ subsystemGroup TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k ∧
          g = p.1 * p.2) ∧
      (∃ S : Sylow 2 (adjointGroup TwistTag.E6.tag k),
        (S : Subgroup (adjointGroup TwistTag.E6.tag k)) =
          (posUnipotent TwistTag.E6.tag k).subgroupOf (adjointGroup TwistTag.E6.tag k)) ∧
      posUnipotent TwistTag.E6.tag k ≤
        Subgroup.centralizer (thetaRootGroup (RingHom.id k) : Set (ModGL TwistTag.E6.tag k)) ∧
      ∀ r ∈ thetaRootGroup (RingHom.id k),
        diagramMap TwistTag.E6 k * r * (diagramMap TwistTag.E6 k)⁻¹ = r) ∧
    (Subgroup.normalizer (thetaRootGroup (algebraMap k K) : Set (ModGL TwistTag.E6.tag K)) ⊓
          graphFixedRootGroup TwistTag.E6 K σ =
        parabolicSubgroup TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ ∧
      (parabolicRadical TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ) ⊔
          ((subsystemGroup TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ) ⊔
            thetaTorus (algebraMap k K)) =
        Subgroup.normalizer (thetaRootGroup (algebraMap k K) : Set (ModGL TwistTag.E6.tag K)) ⊓
          graphFixedRootGroup TwistTag.E6 K σ ∧
      ((parabolicRadical TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ).subgroupOf
        (Subgroup.normalizer (thetaRootGroup (algebraMap k K) : Set (ModGL TwistTag.E6.tag K)) ⊓
          graphFixedRootGroup TwistTag.E6 K σ)).Normal ∧
      (∀ g ∈ Subgroup.normalizer (thetaRootGroup (algebraMap k K) :
          Set (ModGL TwistTag.E6.tag K)) ⊓ graphFixedRootGroup TwistTag.E6 K σ,
        ∃! t : ModGL TwistTag.E6.tag K × ModGL TwistTag.E6.tag K × ModGL TwistTag.E6.tag K,
          t.1 ∈ parabolicRadical TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ ∧
          t.2.1 ∈ subsystemGroup TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ ∧
          t.2.2 ∈ thetaTorus (algebraMap k K) ∧ g = t.1 * (t.2.1 * t.2.2)) ∧
      (∀ l ∈ subsystemGroup TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ,
        ∀ h ∈ thetaTorus (algebraMap k K), l * h = h * l) ∧
      Subgroup.centralizer (thetaRootGroup (algebraMap k K) : Set (ModGL TwistTag.E6.tag K)) ⊓
          graphFixedRootGroup TwistTag.E6 K σ =
        (parabolicRadical TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ) ⊔
          (subsystemGroup TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ) ∧
      ((parabolicRadical TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ).subgroupOf
        ((parabolicRadical TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ) ⊔
          (subsystemGroup TwistTag.E6.tag K setA ⊓
            graphFixedRootGroup TwistTag.E6 K σ))).Normal ∧
      (parabolicRadical TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ) ⊓
          (subsystemGroup TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ) = ⊥ ∧
      (∀ g ∈ Subgroup.centralizer (thetaRootGroup (algebraMap k K) :
          Set (ModGL TwistTag.E6.tag K)) ⊓ graphFixedRootGroup TwistTag.E6 K σ,
        ∃! p : ModGL TwistTag.E6.tag K × ModGL TwistTag.E6.tag K,
          p.1 ∈ parabolicRadical TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ ∧
          p.2 ∈ subsystemGroup TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ ∧
          g = p.1 * p.2) ∧
      (∃ S : Sylow 2 (graphFixedRootGroup TwistTag.E6 K σ),
        (S : Subgroup (graphFixedRootGroup TwistTag.E6 K σ)) =
          (graphFixedPosUnipotent TwistTag.E6 K σ).subgroupOf
            (graphFixedRootGroup TwistTag.E6 K σ)) ∧
      graphFixedPosUnipotent TwistTag.E6 K σ ≤
        Subgroup.centralizer (thetaRootGroup (algebraMap k K) : Set (ModGL TwistTag.E6.tag K)) ∧
      ∀ r ∈ thetaRootGroup (algebraMap k K),
        diagramMap TwistTag.E6 K * r * (diagramMap TwistTag.E6 K)⁻¹ = r) := by
  have : Finite k := Nat.finite_of_card_ne_zero (by rw [hk]; positivity)
  have : Finite K := Nat.finite_of_card_ne_zero (by rw [hK]; positivity)
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hk2 : (2 : k) = 0 := two_eq_zero_of_card hf hk
  have hK2 : (2 : K) = 0 := two_eq_zero_of_card_sq hf hK
  obtain ⟨hO, hT⟩ := even_E6_graph_finite_Levi_intersections f hf k K hk hK σ hσ
  refine ⟨?_, ?_⟩
  ·
    have : CharP k 2 := CharTwo.of_one_ne_zero_of_two_eq_zero one_ne_zero hk2
    obtain ⟨-, -, -, -, -, -, -, -, hLX, hLH, -, hLHcomm, hLHuniq, -, hQP, -, hQn, hQM, hQMsup,
      hQMuniq, -, -, -, -, -, hXfix, -, -⟩ := hO
    have hRX : thetaRootGroup (RingHom.id k) ≤ thetaRankOneGroup (RingHom.id k) := le_sup_left
    have hLC := hLX.trans (Subgroup.centralizer_le hRX)
    have hQC : parabolicRadical TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k ≤
        Subgroup.centralizer (thetaRootGroup (RingHom.id k) : Set (ModGL TwistTag.E6.tag k)) :=
      inf_le_left.trans ((parabolicRadical_le_posUnipotent setA).trans
        (posUnipotent_le_centralizer _))
    have hNP : Subgroup.normalizer (thetaRootGroup (RingHom.id k) :
        Set (ModGL TwistTag.E6.tag k)) ⊓ adjointGroup TwistTag.E6.tag k ≤
          parabolicSubgroup TwistTag.E6.tag k setA ⊓ adjointGroup TwistTag.E6.tag k := by
      intro g hg
      obtain ⟨hgN, hgG⟩ := Subgroup.mem_inf.1 hg
      obtain ⟨c, hc⟩ := (mem_thetaRootGroup _).1 ((Subgroup.mem_normalizer_iff.1 hgN _).1
        ((mem_thetaRootGroup (RingHom.id k)).2 ⟨1, rfl⟩))
      exact Subgroup.mem_inf.2 ⟨mem_parabolicSubgroup_of_conj hk2 hgG hc.symm, hgG⟩
    obtain ⟨hN, hNsup, hQnN, hfac, hC, hQnC, hQL, hfacC⟩ := normalizer_centralizer_of_factors hNP
      inf_le_right hQP hQn (by rw [hLH]; exact hQM) (by rw [hLH]; exact hQMsup)
      (by rw [hLH]; exact hQMuniq) (fun m hm => hLHuniq m (by rw [← hLH]; exact hm)) hQC hLC
      (thetaTorus_le_normalizer hk2 _)
      (fun h hh hc => eq_one_of_mem_thetaTorus_of_mem_centralizer hk2 _ hh hc)
    obtain ⟨hUp, hUi⟩ := isPGroup_and_not_dvd_index 2
      (posUnipotent_le_adjointGroup (τ := TwistTag.E6.tag) (K := k))
      (card_posUnipotent (τ := TwistTag.E6.tag) (K := k))
    exact ⟨hN, hNsup, hQnN, hfac, hLHcomm, hC, hQnC, hQL, hfacC,
      ⟨hUp.toSylow hUi, IsPGroup.toSylow_coe hUp hUi⟩, posUnipotent_le_centralizer _,
      fun r hr => hXfix r (hRX hr)⟩
  ·
    have : CharP K 2 := CharTwo.of_one_ne_zero_of_two_eq_zero one_ne_zero hK2
    have hsurj : Function.Surjective σ := Finite.surjective_of_injective σ.injective
    set σE : K ≃+* K := RingEquiv.ofBijective σ ⟨σ.injective, hsurj⟩ with hσEdef
    have hσE : σE.toRingHom = σ := RingHom.ext fun _ => rfl
    obtain ⟨-, -, -, -, -, -, -, -, hLX, hLH, -, hLHcomm, hLHuniq, -, hQP, -, hQn, hQM, hQMsup,
      hQMuniq, -, -, -, -, -, -, -, -, -, -, hXfix, -, -⟩ := hT
    have hRX : thetaRootGroup (algebraMap k K) ≤ thetaRankOneGroup (algebraMap k K) :=
      le_sup_left
    have hLC := hLX.trans (Subgroup.centralizer_le hRX)
    have hQC : parabolicRadical TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ ≤
        Subgroup.centralizer (thetaRootGroup (algebraMap k K) :
          Set (ModGL TwistTag.E6.tag K)) :=
      inf_le_left.trans ((parabolicRadical_le_posUnipotent setA).trans
        (posUnipotent_le_centralizer _))
    have hNP : Subgroup.normalizer (thetaRootGroup (algebraMap k K) :
        Set (ModGL TwistTag.E6.tag K)) ⊓ graphFixedRootGroup TwistTag.E6 K σ ≤
          parabolicSubgroup TwistTag.E6.tag K setA ⊓ graphFixedRootGroup TwistTag.E6 K σ := by
      intro g hg
      obtain ⟨hgN, hgG⟩ := Subgroup.mem_inf.1 hg
      have hgA : g ∈ adjointGroup TwistTag.E6.tag K := (graphFixedRootGroup_le _ _ _ hgG).1
      obtain ⟨c, hc⟩ := (mem_thetaRootGroup _).1 ((Subgroup.mem_normalizer_iff.1 hgN _).1
        ((mem_thetaRootGroup (algebraMap k K)).2 ⟨1, rfl⟩))
      rw [map_one] at hc
      exact Subgroup.mem_inf.2 ⟨mem_parabolicSubgroup_of_conj hK2 hgA hc.symm, hgG⟩
    obtain ⟨hN, hNsup, hQnN, hfac, hC, hQnC, hQL, hfacC⟩ := normalizer_centralizer_of_factors hNP
      inf_le_right hQP hQn (by rw [hLH]; exact hQM) (by rw [hLH]; exact hQMsup)
      (by rw [hLH]; exact hQMuniq) (fun m hm => hLHuniq m (by rw [← hLH]; exact hm)) hQC hLC
      (thetaTorus_le_normalizer hK2 _)
      (fun h hh hc => eq_one_of_mem_thetaTorus_of_mem_centralizer hK2 _ hh hc)
    obtain ⟨w₀, hw₀, -⟩ := weyl_longest_element TwistTag.E6.tag
    have hSyl := (exceptional_fixed_Sylow_opposition TwistTag.E6 K 2 σE w₀ hw₀).1
    rw [hσE] at hSyl
    exact ⟨hN, hNsup, hQnN, hfac, hLHcomm, hC, hQnC, hQL, hfacC, hSyl,
      (inf_le_left : graphFixedPosUnipotent TwistTag.E6 K σ ≤ _).trans
        (posUnipotent_le_centralizer _),
      fun r hr => hXfix r (hRX hr)⟩

end CFSG.LieType.Chevalley.E6GraphHighestRootNormalizer
