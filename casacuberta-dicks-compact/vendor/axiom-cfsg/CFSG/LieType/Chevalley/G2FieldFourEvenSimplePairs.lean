/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/G2FieldFourEvenSimplePairs.lean`.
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
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.IntrinsicSimplePairs
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddRootPairPermutation
public import CFSG.LieType.Chevalley.PerfectSimpleRoot
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.RootPairCommonField
public import CFSG.LieType.Chevalley.SimpleRootSubgroups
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
public import CFSG.LocalAnalysis.ComponentInitial.CentralSL2Semilinear
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootPairRestriction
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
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

open CFSG.Blueprint.Chevalley CFSG.LocalAnalysis.ComponentInitial
open scoped MatrixGroups

variable {τ : Tag} {K : Type} [Field K]

theorem rankOneRep_injective_of_charTwo
    [CharP K 2] (i : Fin τ.rank) :
    Function.Injective (rankOneRep τ K i) := by
  rw [injective_iff_map_eq_one]
  intro g hg
  obtain ⟨l, hl, hgl⟩ := rankOneRep_ker i g hg
  have hl1 : (l : K) = 1 := by
    have h2 : (l : K) ^ 2 = 1 := by rw [← Units.val_pow_eq_pow_val, hl, Units.val_one]
    have h : ((l : K) - 1) ^ 2 = 0 := by
      linear_combination h2 + (1 - (l : K)) * CharTwo.two_eq_zero (R := K)
    exact sub_eq_zero.1 (pow_eq_zero_iff (by norm_num) |>.1 h)
  refine Subtype.ext ?_
  rw [hgl, hl1, one_smul]
  rfl

theorem exists_params_of_map_simple_of_charTwo
    [Finite K] [CharP K 2]
    {β : MulAut (adjointGroup τ K)} {i k : Fin τ.rank}
    (hX : (simplePosSubgroup τ K i).map β.toMonoidHom = simplePosSubgroup τ K k)
    (hY : (simpleNegSubgroup τ K i).map β.toMonoidHom = simpleNegSubgroup τ K k) :
    ∃ p : Kˣ × (K ≃+* K), (∀ c, β (adjX τ K i c) = adjX τ K k (p.1 * p.2 c)) ∧
      (∀ c, β (adjY τ K i c) = adjY τ K k (((p.1⁻¹ : Kˣ) : K) * p.2 c)) ∧
      ∀ t, β (adjD τ K i t) = adjD τ K k (Units.map p.2.toMonoidHom t) := by
  have hL : (rankOneSubgroup (τ := τ) (K := K) i).map β.toMonoidHom =
      rankOneSubgroup (τ := τ) (K := K) k := by
    rw [rankOneSubgroup, rankOneSubgroup, Subgroup.map_sup, hX, hY]
  have hbij : ∀ l : Fin τ.rank, Function.Bijective (rankOneRepL τ K l) := fun l =>
    ⟨fun _ _ hgh => rankOneRep_injective_of_charTwo l (congrArg Subtype.val hgh),
      rankOneRepL_surjective l⟩
  let ei := MulEquiv.ofBijective (rankOneRepL τ K i) (hbij i)
  let ek := MulEquiv.ofBijective (rankOneRepL τ K k) (hbij k)
  let γ : MulAut (SL(2, K)) :=
    (ei.trans ((β.subgroupMap _).trans (MulEquiv.subgroupCongr hL))).trans ek.symm
  have hγ : ∀ g, rankOneRep τ K k (γ g) = β (rankOneRep τ K i g) := fun g => by
    have h := congrArg Subtype.val (ek.apply_symm_apply
      (((β.subgroupMap _).trans (MulEquiv.subgroupCongr hL)) (ei g)))
    exact h
  have hρ : Function.Surjective (MonoidHom.id (SL(2, K))) := Function.surjective_id
  have hγmem : γ ∈ pairAutSubgroup (sl2RootX (MonoidHom.id (SL(2, K))))
      (sl2RootY (MonoidHom.id (SL(2, K)))) := by
    refine ⟨map_eq_of_intertwine (rankOneRep_injective_of_charTwo k) hγ ?_,
      map_eq_of_intertwine (rankOneRep_injective_of_charTwo k) hγ ?_⟩
    · rw [map_sl2RootX_id, map_sl2RootX_id, sl2RootX_rankOneRep, sl2RootX_rankOneRep, hX]
    · rw [map_sl2RootY_id, map_sl2RootY_id, sl2RootY_rankOneRep, sl2RootY_rankOneRep, hY]
  obtain ⟨p, ⟨hx, hy, hd⟩, -⟩ := (central_SL2_root_pair_semilinear_parameters
    (MonoidHom.id (SL(2, K))) hρ fun g hg => ⟨1, one_pow 2, by
      rw [MonoidHom.id_apply] at hg
      rw [hg, Units.val_one, one_smul]
      rfl⟩).1 γ hγmem
  refine ⟨p, fun c => ?_, fun c => ?_, fun t => ?_⟩
  · have := hx c
    simp only [MonoidHom.id_apply] at this
    rw [← rankOneRep_upper, ← hγ, this, rankOneRep_upper]
  · have := hy c
    simp only [MonoidHom.id_apply] at this
    rw [← rankOneRep_lower, ← hγ, this, rankOneRep_lower]
  · have := hd t
    simp only [MonoidHom.id_apply] at this
    rw [← rankOneRep_diag, ← hγ, this, rankOneRep_diag]

theorem card_le_two_of_ringEquiv_cube [Finite K] [CharP K 2] (θ : K ≃+* K)
    (hθ : ∀ s : K, s ≠ 0 → θ s = s ^ 3) : Nat.card K ≤ 2 := by
  classical
  have h01 : ∀ s : K, s = 0 ∨ s = 1 := by
    intro s
    by_cases hs0 : s = 0
    · exact Or.inl hs0
    right
    by_contra hs1
    have hs1' : s + 1 ≠ 0 := fun h => hs1 (by
      linear_combination h - CharTwo.two_eq_zero (R := K))
    have h1 := hθ (s + 1) hs1'
    rw [map_add, map_one, hθ s hs0] at h1
    have h2 : s * (s + 1) = 0 := by
      linear_combination -h1 - (s ^ 2 + s) * CharTwo.two_eq_zero (R := K)
    rcases mul_eq_zero.1 h2 with h | h
    · exact hs0 h
    · exact hs1' h
  have : Fintype K := Fintype.ofFinite K
  rw [Nat.card_eq_fintype_card]
  calc Fintype.card K = (Finset.univ : Finset K).card := Finset.card_univ.symm
    _ ≤ ({0, 1} : Finset K).card := Finset.card_le_card fun s _ => by
        rcases h01 s with rfl | rfl <;> simp
    _ ≤ 2 := Finset.card_le_two

theorem even_G2_opposite_Sylow_stabilizer_fixes_simple_pairs
    (K : Type) [Field K] [Finite K]
    [CharP K 2] (hK : 4 ≤ Nat.card K) {β : MulAut (adjointGroup Tag.G2 K)}
    (hβ : β ∈ unipotentPairAut Tag.G2 K) (i : Fin Tag.G2.rank) :
    (simplePosSubgroup Tag.G2 K i).map β.toMonoidHom = simplePosSubgroup Tag.G2 K i ∧
      (simpleNegSubgroup Tag.G2 K i).map β.toMonoidHom = simpleNegSubgroup Tag.G2 K i := by
  obtain ⟨π, hπ⟩ := exists_perm_map_simple hβ
  have hx : ∀ x : Fin Tag.G2.rank, x = ⟨0, by decide⟩ ∨ x = ⟨1, by decide⟩ := by decide
  have h0 : π ⟨0, by decide⟩ = ⟨0, by decide⟩ := by
    rcases hx (π ⟨0, by decide⟩) with h0 | h0
    · exact h0
    exfalso
    have h1 : π ⟨1, by decide⟩ = ⟨0, by decide⟩ := by
      rcases hx (π ⟨1, by decide⟩) with h1 | h1
      · exact h1
      · exact absurd (π.injective (h1.trans h0.symm)) (by decide)
    obtain ⟨p0, hp0⟩ := exists_params_of_map_simple_of_charTwo (hπ ⟨0, by decide⟩).1
      (hπ ⟨0, by decide⟩).2
    obtain ⟨p1, hp1⟩ := exists_params_of_map_simple_of_charTwo (hπ ⟨1, by decide⟩).1
      (hπ ⟨1, by decide⟩).2
    have hcomp : ∀ t : Kˣ, Units.map p1.2.toMonoidHom
        (t ^ Tag.G2.cartan ⟨0, by decide⟩ ⟨1, by decide⟩) =
          Units.map p0.2.toMonoidHom t ^ Tag.G2.cartan (π ⟨0, by decide⟩) (π ⟨1, by decide⟩) :=
      fun t => torus_compat_of_params hp1.1 hp0.2.2 t
    have hc01 : Tag.G2.cartan ⟨0, by decide⟩ ⟨1, by decide⟩ = -1 := by decide
    have hc10 : Tag.G2.cartan ⟨1, by decide⟩ ⟨0, by decide⟩ = -3 := by decide
    have hcube : ∀ t : Kˣ, p1.2 (t : K) = p0.2 (t : K) ^ 3 := fun t => by
      have h := hcomp t
      rw [h0, h1, hc01, hc10, map_zpow, zpow_neg, zpow_neg, zpow_one, inv_inj] at h
      have h' := congrArg Units.val h
      rw [Units.coe_map, Units.val_zpow_eq_zpow_val, Units.coe_map] at h'
      simpa using h'
    have hθ : ∀ s : K, s ≠ 0 → (p0.2.symm.trans p1.2) s = s ^ 3 := fun s hs => by
      have hs' : p0.2.symm s ≠ 0 := fun h => hs (by simpa using congrArg p0.2 h)
      have := hcube (Units.mk0 _ hs')
      simpa using this
    have := card_le_two_of_ringEquiv_cube (p0.2.symm.trans p1.2) hθ
    omega
  have h1 : π ⟨1, by decide⟩ = ⟨1, by decide⟩ := by
    rcases hx (π ⟨1, by decide⟩) with h1 | h1
    · exact absurd (π.injective (h1.trans h0.symm)) (by decide)
    · exact h1
  have hi : π i = i := by
    rcases hx i with rfl | rfl
    exacts [h0, h1]
  have := hπ i
  rwa [hi] at this

end CFSG.LieType.Chevalley
