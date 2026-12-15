/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/LargeReeCenterTrivial.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedCenterTrivial
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FixedMonomialQuotient
public import CFSG.LieType.Ree.FixedSubgroupData
public import CFSG.LieType.Ree.LargeReeA1Pair
public import CFSG.LieType.Ree.LargeReeB2
public import CFSG.LieType.Ree.LargeReeB2FixedCoordinates
public import CFSG.LieType.Ree.ReeBorelCoreCenter
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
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

namespace CFSG.LieType.Ree

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley

namespace ReeTag

variable {K : Type} [Field K]

theorem conj_largeReeP
    {g : (Module.End K (RootModule Tag.F4 K))ˣ} (c : Fin 4 → K)
    (hg : ∀ i x, g * largeReeX K i x * g⁻¹ = largeReeX K i (c i * x)) (A B C D : K) :
    g * largeReeP K A B C D * g⁻¹ = largeReeP K (c 0 * A) (c 1 * B) (c 2 * C) (c 3 * D) := by
  simp only [largeReeP]
  rw [show g * (largeReeX K 0 A * largeReeX K 1 B * largeReeX K 2 C * largeReeX K 3 D) * g⁻¹ =
      (g * largeReeX K 0 A * g⁻¹) * (g * largeReeX K 1 B * g⁻¹) * (g * largeReeX K 2 C * g⁻¹) *
        (g * largeReeX K 3 D * g⁻¹) by group, hg, hg, hg, hg]

theorem largeReeRoot_zero_one :
    (largeReeRoot 0 : Fin F4.tag.rank → ℤ) = Pi.single (⟨2, by decide⟩ : Fin F4.tag.rank) 1 ∧
      (largeReeRoot 1 : Fin F4.tag.rank → ℤ) = Pi.single (⟨1, by decide⟩ : Fin F4.tag.rank) 1 := by
  constructor <;>
  · funext ⟨i, hi⟩
    change i < 4 at hi
    interval_cases i <;> rfl

theorem large_Ree_fixed_group_center_trivial
    (a : ℕ) (K : Type) [Field K] [Finite K]
    [CharP K F4.prime] (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    Subgroup.center (F4.reeGamma K a) = ⊥ := by
  rw [eq_bot_iff]
  intro z hz
  rw [Subgroup.mem_bot]
  have hzH : (z : ModGL F4.tag K) ∈ F4.reeFixedTorus K a :=
    mem_reeFixedTorus_of_mem_normalCore (center_le_normalCore_reeFixedBorel hz)
  have hzT : (z : ModGL F4.tag K) ∈ torusGroup F4.tag K := (Subgroup.mem_inf.1 hzH).1
  obtain ⟨l, hl⟩ := exists_torus_characters hzT
  have hsingle : ∀ i : Fin F4.tag.rank,
      (∏ j, l j ^ (Pi.single i 1 : Fin F4.tag.rank → ℤ) j : Kˣ) = l i := fun i => by
    rw [Finset.prod_eq_single i (fun j _ hji => by rw [Pi.single_eq_of_ne hji, zpow_zero])
      (by simp), Pi.single_eq_same, zpow_one]
  have hcomm : ∀ g ∈ F4.reeGamma K a, (z : ModGL F4.tag K) * g * (z : ModGL F4.tag K)⁻¹ = g :=
    fun g hg => by
      have h := Subgroup.mem_center_iff.1 hz ⟨g, hg⟩
      have h' : g * (z : ModGL F4.tag K) = (z : ModGL F4.tag K) * g := congrArg Subtype.val h
      rw [← h', mul_inv_cancel_right]
  have hconjX : ∀ (i : Fin F4.tag.rank) (c : K),
      (z : ModGL F4.tag K) * xUnit F4.tag K i c * (z : ModGL F4.tag K)⁻¹ =
        xUnit F4.tag K i ((l i : K) * c) := fun i c => by
    rw [← pinnedX_single, (hl _ (isRoot_single _ i)).2, hsingle, pinnedX_single]
  have hx1 : xUnit F4.tag K largeReeI1 1 * xUnit F4.tag K largeReeI4 ((1 : K) ^ 2 ^ a) ∈
      F4.reeGamma K a := by
    have h : xUnit F4.tag K largeReeI1 1 * xUnit F4.tag K largeReeI4 ((1 : K) ^ 2 ^ a) ∈
        (F4.reeFixedOrbitUnipotent K a ⟨0, by decide⟩ : Set (ModGL F4.tag K)) := by
      rw [coe_reeFixedOrbitUnipotent_zero hK]
      exact ⟨1, rfl⟩
    exact (Subgroup.mem_inf.1 h).2
  have h1 := hcomm _ hx1
  rw [show (z : ModGL F4.tag K) * (xUnit F4.tag K largeReeI1 1 *
      xUnit F4.tag K largeReeI4 ((1 : K) ^ 2 ^ a)) * (z : ModGL F4.tag K)⁻¹ =
      ((z : ModGL F4.tag K) * xUnit F4.tag K largeReeI1 1 * (z : ModGL F4.tag K)⁻¹) *
        ((z : ModGL F4.tag K) * xUnit F4.tag K largeReeI4 ((1 : K) ^ 2 ^ a) *
          (z : ModGL F4.tag K)⁻¹) by group, hconjX, hconjX] at h1
  obtain ⟨e0, e3⟩ := largeRee_x_inj h1
  simp only [one_pow, mul_one] at e0 e3
  set c : Fin 4 → K := fun i =>
    ((∏ j, l j ^ (largeReeRoot i : Fin F4.tag.rank → ℤ) j : Kˣ) : K) with hc
  let g : (Module.End K (RootModule Tag.F4 K))ˣ := (z : ModGL F4.tag K)
  have hgR : ∀ i x, g * largeReeX K i x * g⁻¹ = largeReeX K i (c i * x) := fun i x =>
    (hl _ (largeReeRoot_pos i).1).2 x
  have hu : largeReeCoord a K 1 0 ∈ F4.reeGamma K a :=
    (Subgroup.mem_inf.1 ((bijOn_largeReeCoord hK).1 (Set.mem_univ ((1 : K), (0 : K))))).2
  have h2 : largeReeP K (c 0 * 1) (c 1 * largeReeSigma a 1) (c 2 * 0)
      (c 3 * (largeReeSigma a 0 + 1 ^ 2 * largeReeSigma a 1)) =
        largeReeP K 1 (largeReeSigma a 1) 0 (largeReeSigma a 0 + 1 ^ 2 * largeReeSigma a 1) :=
    (conj_largeReeP c hgR _ _ _ _).symm.trans (hcomm _ hu)
  obtain ⟨e2, e1, -, -⟩ := largeReeP_injective h2
  have hσ1 : largeReeSigma a (1 : K) = 1 := one_pow _
  rw [hσ1, mul_one] at e1
  rw [mul_one] at e2
  obtain ⟨hr0, hr1⟩ := largeReeRoot_zero_one
  have e2' : l ⟨2, by decide⟩ = 1 := by
    have h : (∏ j, l j ^ (largeReeRoot 0 : Fin F4.tag.rank → ℤ) j : Kˣ) = l ⟨2, by decide⟩ := by
      rw [hr0]
      exact hsingle _
    exact Units.ext (h ▸ e2)
  have e1' : l ⟨1, by decide⟩ = 1 := by
    have h : (∏ j, l j ^ (largeReeRoot 1 : Fin F4.tag.rank → ℤ) j : Kˣ) = l ⟨1, by decide⟩ := by
      rw [hr1]
      exact hsingle _
    exact Units.ext (h ▸ e1)
  have hl1 : ∀ i, l i = 1 := by
    rintro ⟨i, hi⟩
    change i < 4 at hi
    interval_cases i
    · exact Units.ext e0
    · exact e1'
    · exact e2'
    · exact Units.ext e3
  have hchar : ∀ α : Fin F4.tag.rank → ℤ, (∏ j, l j ^ α j : Kˣ) = 1 := fun α => by
    simp [hl1]
  refine Subtype.ext (Units.ext (end_ext_of_hVec_rootVec (fun j => ?_) fun α hα => ?_))
  · rw [Subgroup.coe_one, Units.val_one, Module.End.one_apply]
    exact ((triangular_borel_structure.{0, 0} F4.tag K).2.1 _ hzT).1 j
  · rw [Subgroup.coe_one, Units.val_one, Module.End.one_apply, (hl α hα).1, hchar, Units.val_one,
      one_smul]

end ReeTag

end CFSG.LieType.Ree
