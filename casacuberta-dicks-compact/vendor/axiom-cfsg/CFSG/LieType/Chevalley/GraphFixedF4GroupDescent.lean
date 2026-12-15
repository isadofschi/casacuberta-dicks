/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/GraphFixedF4GroupDescent.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `FiniteField.X_pow_card_sub_X_ne_zero K` → `Polynomial.X_pow_sub_X_ne_zero (R := K)` (Mathlib rename).
-- VENDOR: `FiniteField.X_pow_card_sub_X_natDegree_eq K h` → `Polynomial.natDegree_X_pow_sub_X (R := K) h`.

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedF4GroupRestriction
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.TorusCoordinates
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Universal.RootData
public import CFSG.LocalAnalysis.ComponentClassification.CentralTwoKernelComponents
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.LocalComponents
public import CFSG.LocalAnalysis.ComponentClassification.OddKernelNormalizers
public import CFSG.LocalAnalysis.ComponentClassification.OddKernelTwoComponents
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

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint CFSG.Blueprint.Chevalley
open CFSG.LieType.Steinberg.Adjoint (BaseChange)

theorem baseChangeGL_torusElt
    {R S : Type} [Field R] [Field S] (f : R →+* S) {τ : Tag}
    (i : Fin τ.rank) (t : Rˣ) :
    baseChangeGL f (torusElt τ R i t) = torusElt τ S i (Units.map f.toMonoidHom t) := by
  refine Units.ext ((baseChange_baseChangeEnd f _).unique ?_)
  rw [torusElt, torusElt, Units.val_mul, Units.val_mul]
  have h := (BaseChange.weylElt (f := f) i t).mul (BaseChange.weylElt (f := f) i (-1))
  rwa [show Units.map f.toMonoidHom (-1) = -1 from Units.ext (by simp)] at h

section Frobenius

variable {k L : Type} [Field k] [Finite k] [Field L] [Algebra k L]

theorem mem_range_algebraMap_of_pow_card_eq {c : L} (hc : c ^ Nat.card k = c) :
    c ∈ Set.range (algebraMap k L) := by
  classical
  have : Fintype k := Fintype.ofFinite k
  rw [Nat.card_eq_fintype_card] at hc
  have hq1 : 1 < Fintype.card k := Fintype.one_lt_card
  have hP0 : (Polynomial.X ^ Fintype.card k - Polynomial.X : Polynomial L) ≠ 0 :=
    Polynomial.X_pow_sub_X_ne_zero (R := L) hq1
  have hroot : ∀ x : L, x ^ Fintype.card k = x →
      x ∈ (Polynomial.X ^ Fintype.card k - Polynomial.X : Polynomial L).roots.toFinset :=
    fun x hx => by
      rw [Multiset.mem_toFinset, Polynomial.mem_roots hP0, Polynomial.IsRoot.def,
        Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X, hx, sub_self]
  have hS : Finset.univ.image (algebraMap k L) ⊆
      (Polynomial.X ^ Fintype.card k - Polynomial.X : Polynomial L).roots.toFinset := fun x hx => by
    obtain ⟨a, -, rfl⟩ := Finset.mem_image.1 hx
    exact hroot _ (by rw [← map_pow, FiniteField.pow_card])
  have hcard : (Polynomial.X ^ Fintype.card k - Polynomial.X : Polynomial L).roots.toFinset.card ≤
      (Finset.univ.image (algebraMap k L)).card := by
    rw [Finset.card_image_of_injective _ (algebraMap k L).injective, Finset.card_univ]
    exact (Multiset.toFinset_card_le _).trans ((Polynomial.card_roots' _).trans
      (Polynomial.natDegree_X_pow_sub_X (R := L) hq1).le)
  have hc' := hroot c hc
  rw [← Finset.eq_of_subset_of_card_le hS hcard] at hc'
  obtain ⟨a, -, ha⟩ := Finset.mem_image.1 hc'
  exact ⟨a, ha⟩

theorem frobenius_comp_algebraMap (Fr : L →+* L) (hFr : ∀ c, Fr c = c ^ Nat.card k) :
    Fr.comp (algebraMap k L) = algebraMap k L := by
  have : Fintype k := Fintype.ofFinite k
  ext a
  rw [RingHom.comp_apply, hFr, ← map_pow, Nat.card_eq_fintype_card, FiniteField.pow_card]

theorem units_map_entrywiseHom_baseChangeGL_algebraMap
    (Fr : L →+* L)
    (hFr : ∀ c, Fr c = c ^ Nat.card k) {τ : Tag} (g : ModGL τ k) :
    Units.map (entrywiseHom Fr) (baseChangeGL (algebraMap k L) g) =
      baseChangeGL (algebraMap k L) g := by
  change baseChangeGL Fr (baseChangeGL (algebraMap k L) g) = _
  rw [baseChangeGL_baseChangeGL, frobenius_comp_algebraMap Fr hFr]

variable [IsAlgClosed L]

omit [Algebra k L] in
theorem frobenius_bijective (Fr : L →+* L) (hFr : ∀ c, Fr c = c ^ Nat.card k) :
    Function.Bijective Fr :=
  ⟨Fr.injective, fun y => by
    obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq y (Nat.card_pos (α := k))
    exact ⟨z, by rw [hFr, hz]⟩⟩

theorem mem_map_adjointGroup_F4_of_frobenius_fixed
    (Fr : L →+* L)
    (hFr : ∀ c, Fr c = c ^ Nat.card k) {g : ModGL Tag.F4 L} (hg : g ∈ adjointGroup Tag.F4 L)
    (hfix : Units.map (entrywiseHom Fr) g = g) :
    g ∈ (adjointGroup Tag.F4 k).map (baseChangeGL (algebraMap k L)) := by
  set σ : L ≃+* L := RingEquiv.ofBijective Fr (frobenius_bijective Fr hFr)
  have hσ : σ.toRingHom = Fr := RingHom.ext fun _ => rfl
  have hσfix : ∀ c, σ c = c → c ∈ Set.range (algebraMap k L) := fun c hc =>
    mem_range_algebraMap_of_pow_card_eq (by rw [← hFr]; exact hc)
  have hg' : g ∈ entrywiseFixedGroup Tag.F4 σ := ⟨hg, by
    change Units.map (entrywiseHom σ.toRingHom) g = g
    rw [hσ]
    exact hfix⟩
  obtain ⟨h, hh, j, hj, rfl⟩ := mem_mul_of_mem_entrywiseFixedGroup hg'
  refine mul_mem ?_ ?_
  · obtain ⟨hhT, -, hhF⟩ := hh
    obtain ⟨t, ht⟩ := torusCoordHom_surjective (τ := Tag.F4) (R := L) ⟨h, hhT⟩
    have hval : h = (List.ofFn fun i => torusElt Tag.F4 L i (t i)).prod := by
      have := congrArg Subtype.val ht
      rw [coe_torusCoordHom] at this
      exact this.symm
    have hσt : torusCoordHom Tag.F4 L (fun i => Units.map σ.toRingHom.toMonoidHom (t i)) =
        torusCoordHom Tag.F4 L t := by
      refine Subtype.ext ?_
      rw [coe_torusCoordHom, coe_torusCoordHom]
      have h1 : Units.map (entrywiseHom σ.toRingHom) h = h := hhF
      rw [hval, map_list_prod, List.map_ofFn] at h1
      simpa only [Function.comp_def, entrywise_torusElt] using h1
    have ht' := torusCoordHom_injective_of_mul_eq_one cartan_mul_cartanInv_F4 hσt
    rw [hval]
    refine Subgroup.list_prod_mem _ fun x hx => ?_
    obtain ⟨i, rfl⟩ := (List.mem_ofFn' _ _).1 hx
    have hfi : σ (t i : L) = t i := congrArg Units.val (congrFun ht' i)
    obtain ⟨s, hs⟩ := hσfix _ hfi
    have hs0 : s ≠ 0 := fun h0 => (t i).ne_zero (by rw [← hs, h0, map_zero])
    refine ⟨torusElt Tag.F4 k i (Units.mk0 s hs0), torusElt_mem_adjointGroup i _, ?_⟩
    rw [baseChangeGL_torusElt]
    exact congrArg _ (Units.ext hs)
  · rw [fixedFieldImage_eq_closure] at hj
    refine (Subgroup.closure_le _).2 ?_ hj
    rintro _ ⟨i, c, hc, rfl | rfl⟩
    · obtain ⟨c', rfl⟩ := hσfix c hc
      exact ⟨xUnit Tag.F4 k i c', xUnit_mem_adjointGroup i c', baseChangeGL_xUnit _ i c'⟩
    · obtain ⟨c', rfl⟩ := hσfix c hc
      exact ⟨yUnit Tag.F4 k i c', yUnit_mem_adjointGroup i c', baseChangeGL_yUnit _ i c'⟩

theorem F4_frobenius_fixed_eq_map
    (Fr : L →+* L) (hFr : ∀ c, Fr c = c ^ Nat.card k) :
    adjointGroup Tag.F4 L ⊓ (Units.map (entrywiseHom Fr)).eqLocus (MonoidHom.id _) =
      (adjointGroup Tag.F4 k).map (baseChangeGL (algebraMap k L)) := by
  refine le_antisymm (fun g hg => mem_map_adjointGroup_F4_of_frobenius_fixed Fr hFr hg.1 hg.2) ?_
  rintro _ ⟨g, hg, rfl⟩
  exact ⟨baseChangeGL_mem_adjointGroup _ hg,
    units_map_entrywiseHom_baseChangeGL_algebraMap Fr hFr g⟩

end Frobenius

section E6

variable {k L : Type} [Field k] [Finite k] [Field L] [Algebra k L] [IsAlgClosed L]

theorem two_eq_zero_of_ringChar {K : Type} [Field K] (hK : ringChar K = 2) : (2 : K) = 0 := by
  have : CharP K 2 := ringChar.of_eq hK
  exact_mod_cast CharP.cast_eq_zero K 2

theorem e6_frobenius_fixed_eq_map
    (hk : ringChar k = 2) (Fr : L →+* L)
    (hFr : ∀ c, Fr c = c ^ Nat.card k) :
    twistedFixedGroup TwistTag.E6 L (RingHom.id L) ⊓
        (Units.map (entrywiseHom Fr)).eqLocus (MonoidHom.id _) =
      (twistedFixedGroup TwistTag.E6 k (RingHom.id k)).map (baseChangeGL (algebraMap k L)) := by
  have hk2 : (2 : k) = 0 := two_eq_zero_of_ringChar hk
  have hL2 : (2 : L) = 0 := by
    rw [← map_ofNat (algebraMap k L) 2, hk2, map_zero]
  refine le_antisymm (fun g hg => ?_) ?_
  · obtain ⟨hgΓ, hgF⟩ := hg
    have hfix : Units.map (entrywiseHom Fr) g = g := hgF
    have hΨ : Units.map (entrywiseHom Fr) (e6FixedToF4 L ⟨g, hgΓ⟩) = e6FixedToF4 L ⟨g, hgΓ⟩ := by
      have h := e6FixedToF4_baseChangeGL Fr ⟨g, hgΓ⟩
      have e : (⟨baseChangeGL Fr g, baseChangeGL_mem_twistedFixedGroup Fr hgΓ⟩ :
          twistedFixedGroup TwistTag.E6 L (RingHom.id L)) = ⟨g, hgΓ⟩ := Subtype.ext hfix
      rw [e] at h
      exact h.symm
    obtain ⟨f, hf, hfg⟩ := mem_map_adjointGroup_F4_of_frobenius_fixed Fr hFr
      (e6FixedToF4_mem_adjointGroup hL2 ⟨g, hgΓ⟩) hΨ
    obtain ⟨g', hg'⟩ := e6FixedToF4Group_surjective hk2 ⟨f, hf⟩
    have hg'f : e6FixedToF4 k g' = f := congrArg Subtype.val hg'
    refine ⟨g', g'.2, ?_⟩
    have h := e6FixedToF4_baseChangeGL (algebraMap k L) g'
    rw [hg'f, hfg] at h
    have hinj := e6FixedToF4Group_injective hL2
      (a₁ := ⟨_, baseChangeGL_mem_twistedFixedGroup (algebraMap k L) g'.2⟩) (a₂ := ⟨g, hgΓ⟩)
      (Subtype.ext h)
    exact congrArg Subtype.val hinj
  · rintro _ ⟨g, hg, rfl⟩
    exact ⟨baseChangeGL_mem_twistedFixedGroup _ hg,
      units_map_entrywiseHom_baseChangeGL_algebraMap Fr hFr g⟩

end E6

end CFSG.LieType.Chevalley
