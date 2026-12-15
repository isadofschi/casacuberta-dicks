/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Chevalley/G2F4FiniteFieldFixedMatrices.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedF4GroupDescent
public import CFSG.LieType.Chevalley.GraphFixedF4GroupRestriction
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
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
public import CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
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

namespace CFSG.RankThree.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley

theorem exists_cartan_mul_eq_one_of_G2_F4 {τ : Tag} (hτ : τ = .G2 ∨ τ = .F4) :
    ∃ B : Matrix (Fin τ.rank) (Fin τ.rank) ℤ, τ.cartan * B = 1 := by
  rcases hτ with rfl | rfl
  · exact ⟨cartanInvG2, cartan_mul_cartanInv_G2⟩
  · exact ⟨cartanInvF4, cartan_mul_cartanInv_F4⟩

theorem exists_ringHom_pow_card (k M : Type) [Field k] [Finite k] [Field M] [Algebra k M] :
    ∃ Fr : M →+* M, ∀ c, Fr c = c ^ Nat.card k := by
  have : Fintype k := Fintype.ofFinite k
  exact ⟨(FiniteField.frobeniusAlgHom k M).toRingHom, fun c => by
    rw [AlgHom.toRingHom_eq_coe, RingHom.coe_coe, FiniteField.frobeniusAlgHom_apply,
      Nat.card_eq_fintype_card]⟩

variable {k M : Type} [Field k] [Finite k] [Field M] [Algebra k M]

theorem mem_map_adjointGroup_of_frobenius_fixed {τ : Tag} (hτ : τ = .G2 ∨ τ = .F4)
    (Fr : M →+* M) (hFr : ∀ c, Fr c = c ^ Nat.card k) (hbij : Function.Bijective Fr)
    {g : ModGL τ M} (hg : g ∈ adjointGroup τ M) (hfix : Units.map (entrywiseHom Fr) g = g) :
    g ∈ (adjointGroup τ k).map (baseChangeGL (algebraMap k M)) := by
  obtain ⟨B, hB⟩ := exists_cartan_mul_eq_one_of_G2_F4 hτ
  set σ : M ≃+* M := RingEquiv.ofBijective Fr hbij
  have hσ : σ.toRingHom = Fr := RingHom.ext fun _ => rfl
  have hσfix : ∀ c, σ c = c → c ∈ Set.range (algebraMap k M) := fun c hc =>
    mem_range_algebraMap_of_pow_card_eq (by rw [← hFr]; exact hc)
  have hg' : g ∈ entrywiseFixedGroup τ σ := ⟨hg, by
    change Units.map (entrywiseHom σ.toRingHom) g = g
    rw [hσ]
    exact hfix⟩
  obtain ⟨h, hh, j, hj, rfl⟩ := mem_mul_of_mem_entrywiseFixedGroup hg'
  refine mul_mem ?_ ?_
  ·
    obtain ⟨hhT, -, hhF⟩ := hh
    obtain ⟨t, ht⟩ := torusCoordHom_surjective (τ := τ) (R := M) ⟨h, hhT⟩
    have hval : h = (List.ofFn fun i => torusElt τ M i (t i)).prod := by
      have := congrArg Subtype.val ht
      rw [coe_torusCoordHom] at this
      exact this.symm
    have hσt : torusCoordHom τ M (fun i => Units.map σ.toRingHom.toMonoidHom (t i)) =
        torusCoordHom τ M t := by
      refine Subtype.ext ?_
      rw [coe_torusCoordHom, coe_torusCoordHom]
      have h1 : Units.map (entrywiseHom σ.toRingHom) h = h := hhF
      rw [hval, map_list_prod, List.map_ofFn] at h1
      simpa only [Function.comp_def, entrywise_torusElt] using h1
    have ht' := torusCoordHom_injective_of_mul_eq_one hB hσt
    rw [hval]
    refine Subgroup.list_prod_mem _ fun x hx => ?_
    obtain ⟨i, rfl⟩ := (List.mem_ofFn' _ _).1 hx
    have hfi : σ (t i : M) = t i := congrArg Units.val (congrFun ht' i)
    obtain ⟨s, hs⟩ := hσfix _ hfi
    have hs0 : s ≠ 0 := fun h0 => (t i).ne_zero (by rw [← hs, h0, map_zero])
    refine ⟨torusElt τ k i (Units.mk0 s hs0), torusElt_mem_adjointGroup i _, ?_⟩
    rw [baseChangeGL_torusElt]
    exact congrArg _ (Units.ext hs)
  ·
    rw [fixedFieldImage_eq_closure] at hj
    refine (Subgroup.closure_le _).2 ?_ hj
    rintro _ ⟨i, c, hc, rfl | rfl⟩
    · obtain ⟨c', rfl⟩ := hσfix c hc
      exact ⟨xUnit τ k i c', xUnit_mem_adjointGroup i c', baseChangeGL_xUnit _ i c'⟩
    · obtain ⟨c', rfl⟩ := hσfix c hc
      exact ⟨yUnit τ k i c', yUnit_mem_adjointGroup i c', baseChangeGL_yUnit _ i c'⟩

theorem frobenius_fixed_eq_map_of_bijective {τ : Tag} (hτ : τ = .G2 ∨ τ = .F4) (Fr : M →+* M)
    (hFr : ∀ c, Fr c = c ^ Nat.card k) (hbij : Function.Bijective Fr) :
    adjointGroup τ M ⊓ (Units.map (entrywiseHom Fr)).eqLocus (MonoidHom.id _) =
      (adjointGroup τ k).map (baseChangeGL (algebraMap k M)) := by
  refine le_antisymm
    (fun g hg => mem_map_adjointGroup_of_frobenius_fixed hτ Fr hFr hbij hg.1 hg.2) ?_
  rintro _ ⟨g, hg, rfl⟩
  exact ⟨baseChangeGL_mem_adjointGroup _ hg,
    units_map_entrywiseHom_baseChangeGL_algebraMap Fr hFr g⟩

theorem G2_F4_exact_finite_field_fixed_root_matrices (τ : Tag) (hτ : τ = .G2 ∨ τ = .F4)
    (K : Type) [Field K] [Finite K] (L : Type) [Field L] [Algebra K L] [IsAlgClosure K L]
    (F : L →+* L) (hF : ∀ c, F c = c ^ Nat.card K) :
    adjointGroup τ L ⊓ (Units.map (entrywiseHom F)).eqLocus (MonoidHom.id _) =
        (adjointGroup τ K).map (baseChangeGL (algebraMap K L)) ∧
      ∀ (E : IntermediateField K L) [Finite E] (σ : E →+* E), (∀ c, σ c = c ^ Nat.card K) →
        adjointGroup τ E ⊓ (Units.map (entrywiseHom σ)).eqLocus (MonoidHom.id _) =
          (adjointGroup τ K).map (baseChangeGL (algebraMap K E)) := by
  have : IsAlgClosed L := IsAlgClosure.isAlgClosed K
  exact ⟨frobenius_fixed_eq_map_of_bijective hτ F hF (frobenius_bijective (k := K) F hF),
    fun E _ σ hσ => frobenius_fixed_eq_map_of_bijective hτ σ hσ
      (Finite.injective_iff_bijective.1 σ.injective)⟩

end CFSG.RankThree.Chevalley
