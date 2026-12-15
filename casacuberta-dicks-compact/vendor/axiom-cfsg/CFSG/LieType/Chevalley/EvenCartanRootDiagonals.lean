/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/EvenCartanRootDiagonals.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedD4TorusWords
public import CFSG.LieType.Chevalley.GraphFixedF4GroupDescent
public import CFSG.LieType.Chevalley.GraphFixedF4GroupRestriction
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangRootArithmeticDet
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCharacterConjugation
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.TorusCoordinates
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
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
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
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

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley

variable {τ : Tag}

theorem exists_det_transpose_cartan_eq_two_pow
    (hτ : τ = .G2 ∨ τ = .F4 ∨ τ = .D4 ∨ τ = .E7 ∨ τ = .E8) :
    ∃ n : ℕ, τ.cartan.transpose.det = 2 ^ n := by
  rw [Matrix.det_transpose]
  rcases hτ with rfl | rfl | rfl | rfl | rfl
  · exact ⟨0, by rw [det_cartan_G2]; norm_num⟩
  · exact ⟨0, by rw [det_cartan_F4]; norm_num⟩
  · exact ⟨2, by rw [det_cartan_D4]; norm_num⟩
  · exact ⟨1, by rw [det_cartan_E7]; norm_num⟩
  · exact ⟨0, by rw [det_cartan_E8]; norm_num⟩

theorem existsUnique_zpow_two_pow_eq {F : Type} [Field F] [Finite F] (h2 : (2 : F) = 0)
    (n : ℕ) (a : Fˣ) : ∃! u : Fˣ, u ^ ((2 : ℤ) ^ n) = a := by
  have : CharP F 2 := CharTwo.of_one_ne_zero_of_two_eq_zero one_ne_zero h2
  have e : ∀ u : Fˣ, u ^ ((2 : ℤ) ^ n) = u ^ (2 ^ n) := fun u => by
    rw [← zpow_natCast]
    push_cast
    rfl
  have hinj : Function.Injective fun u : Fˣ => u ^ (2 ^ n) := fun u v h => by
    have h' : (u : F) ^ 2 ^ n = (v : F) ^ 2 ^ n := by
      have := congrArg Units.val h
      simpa only [Units.val_pow_eq_pow_val] using this
    refine Units.ext ((iterateFrobenius F 2 n).injective ?_)
    rwa [iterateFrobenius_def, iterateFrobenius_def]
  obtain ⟨u, hu⟩ := (Finite.injective_iff_surjective.1 hinj) a
  have hu' : u ^ 2 ^ n = a := hu
  refine ⟨u, (e u).trans hu', fun v hv => hinj ?_⟩
  have hv' : v ^ 2 ^ n = a := (e v).symm.trans hv
  change v ^ 2 ^ n = u ^ 2 ^ n
  rw [hv', hu']

theorem cartanChar_prod_zpow_adjugate {K : Type} [Field K] (u : Fin τ.rank → Kˣ) :
    cartanChar (fun j => ∏ i, u i ^ τ.cartan.transpose.adjugate j i) =
      fun l => u l ^ τ.cartan.transpose.det := by
  funext l
  set B := τ.cartan.transpose.adjugate
  calc ∏ j, (∏ i, u i ^ B j i) ^ τ.cartan j l
      = ∏ j, ∏ i, u i ^ (B j i * τ.cartan j l) := by
        refine Finset.prod_congr rfl fun j _ => ?_
        rw [← Finset.prod_zpow]
        exact Finset.prod_congr rfl fun i _ => (zpow_mul _ _ _).symm
    _ = ∏ i, ∏ j, u i ^ (B j i * τ.cartan j l) := Finset.prod_comm
    _ = ∏ i, u i ^ ((τ.cartan.transpose * B) l i) := by
        refine Finset.prod_congr rfl fun i _ => ?_
        rw [Matrix.mul_apply, Finset.prod_zpow_eq_zpow_sum]
        congr 1
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [Matrix.transpose_apply, mul_comm]
    _ = u l ^ τ.cartan.transpose.det := by
        rw [Matrix.mul_adjugate, Finset.prod_eq_single l
          (fun i _ hi => by simp [Ne.symm hi]) (fun h => absurd (Finset.mem_univ l) h)]
        simp

theorem rootDiagUnit_eq_list_prod_torusElt_adjugate
    {K : Type} [Field K]
    {a u : Fin τ.rank → Kˣ} (hu : ∀ i, u i ^ τ.cartan.transpose.det = a i) :
    rootDiagUnit τ a = ((List.finRange τ.rank).map fun j =>
      torusElt τ K j (∏ i, u i ^ τ.cartan.transpose.adjugate j i)).prod := by
  rw [list_prod_torusElt_eq_rootDiagUnit, cartanChar_prod_zpow_adjugate]
  congr 1
  funext l
  exact (hu l).symm

theorem list_prod_torusElt_mem_torusGroup
    {K : Type} [Field K] (t : Fin τ.rank → Kˣ) :
    ((List.finRange τ.rank).map fun j => torusElt τ K j (t j)).prod ∈ torusGroup τ K :=
  Subgroup.list_prod_mem _ fun g hg => by
    obtain ⟨j, -, rfl⟩ := List.mem_map.1 hg
    exact torusElt_mem_torusGroup j _

theorem fixed_torusGroup_eq_map
    (hτ : τ = .G2 ∨ τ = .F4 ∨ τ = .D4 ∨ τ = .E7 ∨ τ = .E8)
    {K : Type} [Field K] [Finite K] (h2 : (2 : K) = 0) (σ : K ≃+* K) :
    torusGroup τ K ⊓ (Units.map (entrywiseHom σ.toRingHom)).eqLocus (MonoidHom.id _) =
      (torusGroup τ (fixSubfield σ)).map (baseChangeGL (fixSubfield σ).subtype) := by
  set k := fixSubfield σ
  set ι := k.subtype
  obtain ⟨n, hn⟩ := exists_det_transpose_cartan_eq_two_pow hτ
  have h2k : (2 : k) = 0 := ι.injective (by rw [map_ofNat, map_zero]; exact h2)
  refine le_antisymm ?_ ?_
  · rintro h ⟨hh, hfix⟩
    obtain ⟨a, rfl⟩ := exists_rootDiagUnit_eq_of_mem_torusGroup hh
    have hσa : ∀ i, σ (a i : K) = a i := by
      have hF : Units.map (entrywiseHom σ.toRingHom) (rootDiagUnit τ a) = rootDiagUnit τ a := hfix
      have h0 : Units.map (entrywiseHom σ.toRingHom) (rootDiagUnit τ a) =
          rootDiagUnit τ (fun i => Units.map σ.toRingHom.toMonoidHom (a i)) :=
        Units.ext (entrywise_rootDiag σ.toRingHom a)
      have h1 := rootDiagUnit_injective (h0.symm.trans hF)
      intro i
      exact congrArg Units.val (congrFun h1 i)
    set a' : Fin τ.rank → kˣ := fun i =>
      Units.mk0 ⟨a i, hσa i⟩ fun h => (a i).ne_zero (congrArg Subtype.val h)
    have ha' : ∀ i, Units.map ι.toMonoidHom (a' i) = a i := fun i => Units.ext rfl
    choose u hu _ using fun i => existsUnique_zpow_two_pow_eq h2k n (a' i)
    refine ⟨((List.finRange τ.rank).map fun j =>
      torusElt τ k j (∏ i, u i ^ τ.cartan.transpose.adjugate j i)).prod,
      list_prod_torusElt_mem_torusGroup _, ?_⟩
    rw [map_list_prod, List.map_map]
    rw [rootDiagUnit_eq_list_prod_torusElt_adjugate (u := fun i => Units.map ι.toMonoidHom (u i))
      fun i => by rw [← map_zpow, hn, hu, ha']]
    refine congrArg List.prod (List.map_congr_left fun j _ => ?_)
    rw [Function.comp_apply, baseChangeGL_torusElt, map_prod]
    simp only [map_zpow]
  · have hle : torusGroup τ k ≤ (torusGroup τ K).comap (baseChangeGL ι) := by
      refine (Subgroup.closure_le _).2 ?_
      rintro _ ⟨⟨i, s⟩, rfl⟩
      rw [SetLike.mem_coe, Subgroup.mem_comap, baseChangeGL_torusElt]
      exact torusElt_mem_torusGroup i _
    rintro _ ⟨g, hg, rfl⟩
    refine ⟨hle hg, ?_⟩
    change baseChangeGL σ.toRingHom (baseChangeGL ι g) = baseChangeGL ι g
    rw [baseChangeGL_baseChangeGL,
      show σ.toRingHom.comp ι = ι from RingHom.ext fun c => (mem_fixSubfield σ).1 c.2]

theorem even_power_two_Cartan_root_diagonals_inner
    (τ : Tag)
    (hτ : τ = .G2 ∨ τ = .F4 ∨ τ = .D4 ∨ τ = .E7 ∨ τ = .E8) (K : Type) [Field K] [Finite K]
    (hK : ringChar K = 2) :
    (∀ a : Fin τ.rank → Kˣ, rootDiagUnit τ a ∈ torusGroup τ K) ∧
    (∀ (a : Fin τ.rank → Kˣ) (i : Fin τ.rank), ∃! u : Kˣ, u ^ τ.cartan.transpose.det = a i) ∧
    (∀ a u : Fin τ.rank → Kˣ, (∀ i, u i ^ τ.cartan.transpose.det = a i) →
      rootDiagUnit τ a = ((List.finRange τ.rank).map fun j =>
        torusElt τ K j (∏ i, u i ^ τ.cartan.transpose.adjugate j i)).prod) ∧
    ∀ σ : K ≃+* K,
      torusGroup τ K ⊓ (Units.map (entrywiseHom σ.toRingHom)).eqLocus (MonoidHom.id _) =
        (torusGroup τ (fixSubfield σ)).map (baseChangeGL (fixSubfield σ).subtype) := by
  have h2 : (2 : K) = 0 := two_eq_zero_of_ringChar hK
  obtain ⟨n, hn⟩ := exists_det_transpose_cartan_eq_two_pow hτ
  have hroot : ∀ (a : Fin τ.rank → Kˣ) (i : Fin τ.rank),
      ∃! u : Kˣ, u ^ τ.cartan.transpose.det = a i := fun a i => by
    rw [hn]
    exact existsUnique_zpow_two_pow_eq h2 n (a i)
  refine ⟨fun a => ?_, hroot, fun a u hu => rootDiagUnit_eq_list_prod_torusElt_adjugate hu,
    fixed_torusGroup_eq_map hτ h2⟩
  choose u hu _ using hroot a
  rw [rootDiagUnit_eq_list_prod_torusElt_adjugate hu]
  exact list_prod_torusElt_mem_torusGroup _

end CFSG.LieType.Chevalley
