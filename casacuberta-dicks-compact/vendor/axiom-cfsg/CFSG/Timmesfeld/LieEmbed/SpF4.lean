/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Timmesfeld/LieEmbed/SpF4.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
import CFSG.ClassicalGroups.Symplectic.Model
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Recognition
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Adjoint.ChevExtras
public import CFSG.LieType.Steinberg.Adjoint.ExtraPairs
public import CFSG.LieType.Steinberg.Adjoint.Group
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Pairs
public import CFSG.LieType.Steinberg.Adjoint.Presentation
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Classical.Symplectic
public import CFSG.LieType.Steinberg.Classical.Symplectic.Basic
public import CFSG.LieType.Steinberg.Classical.Symplectic.Commutator
public import CFSG.LieType.Steinberg.CoreUnipotent
public import CFSG.LieType.Steinberg.PartBAssembly
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.Statement
public import CFSG.LieType.Universal.RootData
public import CFSG.LieType.Universal.Symplectic
public import CFSG.LieType.Universal.SymplecticExtras
public import CFSG.LieType.Universal.SymplecticExtras.Matrices
public import CFSG.LieType.Universal.SymplecticRoots
public import CFSG.Open.Defs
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
public import CFSG.Timmesfeld.LieEmbed.C3Roots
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
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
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
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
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
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.Timmesfeld.LieEmbed

open CFSG.Blueprint.Chevalley CFSG.LieType CFSG.LieType.Steinberg CFSG.LieType.Universal
open CFSG.LieType.Universal.Symplectic CFSG.LieType.RootSystem CFSG.LieType.Chevalley
open CFSG.Assembly.LowTwoRank
open scoped commutatorElement

variable (K : Type) [Field K]

abbrev spF4Par (γ : Fin 3 → ℤ) (c : K) : ↥(adjointGroup .F4 K) :=
  Adjoint.f4Par K (c3ToF4 γ) c

variable {K}

theorem spF4Par_of_not {γ : Fin 3 → ℤ} (hγ : γ ∉ roots (isFiniteType_cartanC 3) ∅) (c : K) :
    spF4Par K γ c = 1 :=
  Adjoint.xPar_of_not_isRoot (fun h => hγ (isRoot_c3ToF4_iff.1 h)) c

section Comm

open Adjoint

variable [CharP K 2]

theorem spF4Par_pair {α β : Fin 3 → ℤ} (hα : α ∈ roots (isFiniteType_cartanC 3) ∅)
    (hβ : β ∈ roots (isFiniteType_cartanC 3) ∅) (hne : α ≠ β) (hαβ : α + β ≠ 0)
    {i j : ℕ} (hp : (i, j) ∈ pairs₀) (c d : K) :
    spF4Par K (i • α + j • β) ((Sp.commC α β (i, j) : K) * c ^ i * d ^ j) =
      xPar (rootOperatorFamily .F4) (i • c3ToF4 α + j • c3ToF4 β)
        ((Adjoint.commC (rootOperatorFamily .F4) f4Data_valid (c3ToF4 α) (c3ToF4 β) (i, j) :
          K) * c ^ i * d ^ j) := by
  have hv : c3ToF4 (i • α + j • β) = i • c3ToF4 α + j • c3ToF4 β := by
    rw [map_add, map_nsmul, map_nsmul]
  by_cases hr : i • α + j • β ∈ roots (isFiniteType_cartanC 3) ∅
  · rw [spF4Par, f4Par, hv, cast_commC_eq hα hβ hne hαβ hp hr]
  · rw [spF4Par_of_not hr, xPar_of_not_isRoot]
    rwa [← hv, isRoot_c3ToF4_iff]

theorem commutator_spF4Par (O : CommOrder (Sp.Φ 3 K)) {α β : Fin 3 → ℤ}
    (hα : α ∈ roots (isFiniteType_cartanC 3) ∅) (hβ : β ∈ roots (isFiniteType_cartanC 3) ∅)
    (hαβ : α + β ≠ 0) (c d : K) :
    ⁅spF4Par K α c, spF4Par K β d⁆ =
      ((O.list α β).map fun p => spF4Par K (p.1 • α + p.2 • β)
        ((Sp.commC α β p : K) * c ^ p.1 * d ^ p.2)).prod := by
  classical
  by_cases hne : α = β
  · subst hne
    have hnil : O.list α α = [] := List.eq_nil_iff_forall_not_mem.2 fun p hp => by
      obtain ⟨h1, h2, h3⟩ := (O.mem_iff α hα α hα hαβ p).1 hp
      rw [← add_nsmul] at h3
      have := eq_one_of_nsmul_mem_roots h3
      omega
    rw [hnil, List.map_nil, List.prod_nil, commutatorElement_eq_one_iff_commute, Commute,
      SemiconjBy, spF4Par, f4Par, ← xPar_add, ← xPar_add, add_comm]
  have hne' : α ≠ -β := fun h => hαβ (by rw [h, neg_add_cancel])
  have hα' := isRoot_c3ToF4 hα
  have hβ' := isRoot_c3ToF4 hβ
  have hne₁ : c3ToF4 α ≠ c3ToF4 β := fun h => hne (c3ToF4_injective h)
  have hne₂ : c3ToF4 α ≠ -c3ToF4 β := fun h => hne' (c3ToF4_injective (by rw [h, map_neg]))
  have hsum : c3ToF4 α + c3ToF4 β ≠ 0 := fun h => hne₂ (eq_neg_of_add_eq_zero_left h)
  have hperm : (O.list α β).Perm (pairs₀.filter fun p =>
      decide (p.1 • α + p.2 • β ∈ roots (isFiniteType_cartanC 3) ∅)) := by
    refine (List.perm_ext_iff_of_nodup (O.nodup α β) ((by decide : pairs₀.Nodup).filter _)).2
      fun p => ?_
    rw [O.mem_iff α hα β hβ hαβ, Sp.mem_expPairs_iff hα hβ hαβ]
    simp only [List.mem_filter, decide_eq_true_eq, pairs₀, Sp.expS, Finset.mem_insert,
      Finset.mem_singleton, List.mem_cons, List.not_mem_nil, or_false]
    tauto
  have hcomm : ∀ p ∈ O.list α β, ∀ q ∈ O.list α β,
      Commute (spF4Par K (p.1 • α + p.2 • β) ((Sp.commC α β p : K) * c ^ p.1 * d ^ p.2))
        (spF4Par K (q.1 • α + q.2 • β) ((Sp.commC α β q : K) * c ^ q.1 * d ^ q.2)) := by
    intro p hp q hq
    obtain ⟨hp1, hp2, -⟩ := (O.mem_iff α hα β hβ hαβ p).1 hp
    obtain ⟨hq1, hq2, -⟩ := (O.mem_iff α hα β hβ hαβ q).1 hq
    simp only [spF4Par, f4Par, map_add, map_nsmul]
    exact commute_xPar_pairs f4Data_valid noG2_F4 hα' hβ' hne₁ hne₂ hp1 hp2 hq1 hq2 _ _
  rw [(hperm.map _).prod_eq' (List.pairwise_map.2 (List.pairwise_of_forall_mem_list hcomm)),
    prod_map_filter_of_eq_one _ _ _ fun p _ hp => spF4Par_of_not (by simpa using hp) _]
  simp only [pairs₀, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]
  rw [spF4Par_pair (i := 1) (j := 1) hα hβ hne hαβ (by simp [pairs₀]),
    spF4Par_pair (i := 1) (j := 2) hα hβ hne hαβ (by simp [pairs₀]),
    spF4Par_pair (i := 2) (j := 1) hα hβ hne hαβ (by simp [pairs₀]), spF4Par, spF4Par, f4Par,
    commutator_xPar f4Data_valid noG2_F4 hα' hβ' hne₁ hne₂, commC_11 hα' hβ' hsum,
    commC_12 hα' hβ' hsum, commC_21 hα' hβ' hsum]
  simp only [one_smul, pow_one, mul_assoc]

theorem spF4_rels (O : CommOrder (Sp.Φ 3 K)) :
    ∀ r ∈ relA (Sp.Φ 3 K) K ∪ relB (Sp.Φ 3 K) K O Sp.commC,
      FreeGroup.lift (chevEval (spF4Par K)) r = 1 := by
  have hof : ∀ γ (hγ : γ ∈ (Sp.Φ 3 K).roots) (c : K),
      FreeGroup.lift (chevEval (spF4Par K)) (chevOf (Φ := Sp.Φ 3 K) γ c) = spF4Par K γ c := by
    intro γ hγ c
    rw [chevOf, dite_eq_left hγ, FreeGroup.lift_apply_of]
    rfl
  rintro r (⟨γ, hγ, c, d, rfl⟩ | ⟨α, hα, β, hβ, hαβ, c, d, rfl⟩)
  · rw [map_mul, map_mul, map_inv, hof γ hγ, hof γ hγ, hof γ hγ, mul_inv_eq_one]
    simp only [spF4Par, f4Par, xPar_add]
  · rw [map_mul, map_inv, map_commutatorElement, hof α hα, hof β hβ, map_list_prod,
      List.map_map, commutator_spF4Par O hα hβ hαβ c d, mul_inv_eq_one]
    refine congrArg List.prod (List.map_congr_left fun p hp => ?_)
    rw [Function.comp_apply, hof _ ((O.mem_iff α hα β hβ hαβ p).1 hp).2.2]

end Comm

theorem center_statedSp_eq_bot [CharP K 2] : Subgroup.center (StatedSp 3 K) = ⊥ := by
  rw [eq_bot_iff]
  intro g hg
  rw [Symplectic.center_eq, Subgroup.mem_subgroupOf, StatedScalars, MonoidHom.mem_range] at hg
  obtain ⟨u, hu⟩ := hg
  have hsp := TauCeti.GLSymplectic.mem_iff.1
    ((Subgroup.ext_iff.1 CFSG.ClassicalGroups.Symplectic.statedSp_eq_GLSymplectic _).1 g.2)
  rw [← hu, Matrix.GeneralLinearGroup.coe_scalar] at hsp
  have hJ : (Matrix.scalar (Fin 3 ⊕ Fin 3) (u : K)) * Matrix.J (Fin 3) K *
      (Matrix.scalar (Fin 3 ⊕ Fin 3) (u : K)).transpose = ((u : K) * u) • Matrix.J (Fin 3) K := by
    simp only [Matrix.scalar_apply, ← Matrix.smul_one_eq_diagonal, Matrix.smul_mul,
      Matrix.mul_smul, Matrix.one_mul, Matrix.mul_one, Matrix.transpose_smul,
      Matrix.transpose_one, smul_smul]
  rw [hJ] at hsp
  have h1 := congrFun (congrFun hsp (Sum.inl 0)) (Sum.inr 0)
  simp only [Matrix.smul_apply, Matrix.J, Matrix.fromBlocks_apply₁₂, Matrix.neg_apply,
    Matrix.one_apply_eq, smul_eq_mul, mul_neg, mul_one, neg_inj] at h1
  have hu2 : ((u : K) + 1) * ((u : K) + 1) = 0 := by
    linear_combination h1 + ((u : K) + 1) * (CharTwo.two_eq_zero : (2 : K) = 0)
  have hu1 : (u : K) = 1 := by
    rw [mul_self_eq_zero, add_eq_zero_iff_eq_neg, CharTwo.neg_eq] at hu2
    exact hu2
  rw [Subgroup.mem_bot]
  refine Subtype.ext (Units.ext ?_)
  rw [Subgroup.coe_one, Units.val_one, ← hu, Matrix.GeneralLinearGroup.coe_scalar, hu1,
    Matrix.scalar_apply, Matrix.diagonal_one]

variable [Finite K] [CharP K 2]

theorem exists_hom_spToF4 : ∃ ι : ↥(StatedSp 3 K) →* ↥(adjointGroup .F4 K),
    ∀ γ c, ι (Sp.x 3 K γ c) = Adjoint.f4Par K (c3ToF4 γ) c := by
  obtain ⟨O⟩ := nonempty_commOrder_ofCartan (Symplectic.rootDatum 3 K).isFiniteType
    (Dv := (Symplectic.rootDatum 3 K).divisible) rfl
  obtain ⟨hrel, hbij⟩ :=
    (Sp.presentationB (n := 3) (F := K) (by norm_num) O).2 Sp.commC (Sp.commutatorFormula O)
  set e := MulEquiv.ofBijective (PresentedGroup.toGroup hrel) hbij
  refine ⟨(PresentedGroup.toGroup (spF4_rels O)).comp e.symm.toMonoidHom, fun γ c => ?_⟩
  by_cases hγ : γ ∈ roots (isFiniteType_cartanC 3) ∅
  · have he : e.symm (Sp.x 3 K γ c) = PresentedGroup.of (⟨γ, hγ⟩, c) := by
      rw [MulEquiv.symm_apply_eq]
      change Sp.x 3 K γ c = PresentedGroup.toGroup hrel (PresentedGroup.of (⟨γ, hγ⟩, c))
      rw [PresentedGroup.toGroup.of]
      rfl
    rw [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, he, PresentedGroup.toGroup.of]
    rfl
  · rw [Sp.x_of_not (fun ⟨r, hr⟩ => hγ (SpExtras.mem_roots_of_stdVec hr)), map_one]
    exact (spF4Par_of_not hγ c).symm

theorem exists_spToF4 : ∃ ι : ↥(StatedSp 3 K) →* ↥(adjointGroup .F4 K), Function.Injective ι ∧
    ∀ γ c, ι (Sp.x 3 K γ c) = Adjoint.f4Par K (c3ToF4 γ) c := by
  obtain ⟨ι, hι⟩ := exists_hom_spToF4 (K := K)
  refine ⟨ι, ?_, hι⟩
  have hcard : 2 ≤ Nat.card K := Finite.one_lt_card
  have hq : IsQuasisimple (StatedSp 3 K) := Symplectic.isQuasisimple 3 K (by norm_num) (by
    rcases (show Nat.card K = 2 ∨ Nat.card K = 3 ∨ 4 ≤ Nat.card K by omega) with h | h | h
    · exact Or.inr (Or.inr ⟨h, le_rfl⟩)
    · exact Or.inr (Or.inl ⟨h, by norm_num⟩)
    · exact Or.inl (Or.inr h))
  have hsimple : (Pi.single 0 1 : Fin 3 → ℤ) ∈ roots (isFiniteType_cartanC 3) ∅ :=
    mem_roots_of_mem_c3Roots (by decide)
  have hnt : ∃ g, ι g ≠ 1 := ⟨Sp.x 3 K (Pi.single 0 1) 1, by
    rw [hι, Adjoint.f4Par, ← Adjoint.xPar_zero (F := rootOperatorFamily .F4) (c3ToF4 _)]
    exact fun h => one_ne_zero (Adjoint.xPar_injective (isRoot_c3ToF4 hsimple) h)⟩
  rw [injective_iff_map_eq_one]
  intro g hg
  have hc := CurtisTits.ker_le_center_of_isQuasisimple hq hnt hg
  rw [center_statedSp_eq_bot, Subgroup.mem_bot] at hc
  exact hc

omit [Finite K] [CharP K 2] in
theorem image_rootGroup_spToF4 {ι : ↥(StatedSp 3 K) →* ↥(adjointGroup .F4 K)}
    (hι : ∀ γ c, ι (Sp.x 3 K γ c) = Adjoint.f4Par K (c3ToF4 γ) c) {γ : Fin 3 → ℤ}
    (hγ : γ ∈ roots (isFiniteType_cartanC 3) ∅) :
    ((Adjoint.f4Datum K).rootGroup (c3ToF4 γ) : Set ↥(adjointGroup .F4 K)) =
      ι '' ((Symplectic.rootDatum 3 K).rootGroup γ : Set ↥(StatedSp 3 K)) := by
  ext g
  simp only [SetLike.mem_coe, Set.mem_image]
  rw [Adjoint.mem_rootGroup_iff (isRoot_c3ToF4 hγ)]
  constructor
  · rintro ⟨c, rfl⟩
    exact ⟨Sp.x 3 K γ c, ((Sp.isParametrization γ hγ).1 _).2 ⟨c, rfl⟩, hι γ c⟩
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨c, rfl⟩ := ((Sp.isParametrization γ hγ).1 x).1 hx
    exact ⟨c, (hι γ c).symm⟩

end CFSG.Timmesfeld.LieEmbed
