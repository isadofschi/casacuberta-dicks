/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/UnbalancedCatalogLargeReeFaithful.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.OrderReductions.ActionPrimeCore
public import CFSG.Assembly.OrderReductions.ClassTwoCubic
public import CFSG.Assembly.OrderReductions.ClassTwoPairing
public import CFSG.Assembly.OrderReductions.InvolutionGraph
public import CFSG.Assembly.OrderReductions.OddCore
public import CFSG.Assembly.OrderReductions.PrimeComplementCore
public import CFSG.Assembly.OrderReductions.PrimeCore
public import CFSG.Assembly.OrderReductions.StrongEmbedding
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FaithfulTriangular
public import CFSG.LieType.Ree.FixedMonomialQuotient
public import CFSG.LieType.Ree.FixedSubgroupData
public import CFSG.LieType.Ree.LargeReeB2FixedCoordinates
public import CFSG.LieType.Ree.LargeReeB2PairAutomorphism
public import CFSG.LieType.Ree.LargeReeRootInvolution
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogLargeReeCommonField
public import CFSG.LocalAnalysis.ComponentInitial.BinaryBilinearExtension
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.ScalarSemilinearNormalizer
public import CFSG.LocalAnalysis.ComponentInitial.SuzukiTwoA
public import CFSG.LocalAnalysis.ComponentInitial.SuzukiTwoAAutomorphisms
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
public import Mathlib.Algebra.Algebra.ZMod
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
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
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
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
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Tower
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.TensorProduct.Finite
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Positivity.Finset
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

namespace CFSG.ComponentClassification.UnbalancedCatalog

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree
open CFSG.LocalAnalysis.ComponentInitial
open CFSG.LieType.Ree.ReeTag

namespace LargeReeCatalog

variable (K : Type) [Field K] in
@[expose] def unitsPairRingAut : RingAut K →* MulAut (Kˣ × Kˣ) where
  toFun σ := MulEquiv.prodCongr (unitsRingAut K σ) (unitsRingAut K σ)
  map_one' := MulEquiv.ext fun _ => Prod.ext (Units.ext rfl) (Units.ext rfl)
  map_mul' _ _ := MulEquiv.ext fun _ => Prod.ext (Units.ext rfl) (Units.ext rfl)

variable {K : Type} [Field K] [Finite K] [CharP K F4.prime] {a : ℕ}

theorem exists_largeReeCoord_apply_suzuki [Module (ZMod 2) K] (ha : 1 ≤ a)
    (hK : Nat.card K = 2 ^ (2 * a + 1)) {σ : K ≃+* K}
    {e : F4.reeFixedOrbitUnipotent K a ⟨1, by decide⟩ ≃* SuzukiA K σ}
    (he : ∀ (t v : K) (h : largeReeCoord a K t v ∈ F4.reeFixedOrbitUnipotent K a ⟨1, by decide⟩),
      e ⟨_, h⟩ = ⟨t, v + t * σ t⟩)
    (α : largeReeOppAut K a) (s v : K) :
    ∃ s' w, (((α : MulAut (F4.reeGamma K a)) ⟨largeReeCoord a K s v,
        largeReeCoord_mem_reeGamma hK s v⟩ : F4.reeGamma K a) : ModGL F4.tag K) =
          largeReeCoord a K s' w ∧
      MulAut.congr e (largeReeRestrictU2 ha hK α) ⟨s, v + s * σ s⟩ = ⟨s', w + s' * σ s'⟩ := by
  obtain ⟨s', w, hsw⟩ := exists_largeReeCoord_eq hK
    (largeReeRestrictU2 ha hK α ⟨_, largeReeCoord_mem hK s v⟩).2
  have h3 : largeReeRestrictU2 ha hK α ⟨_, largeReeCoord_mem hK s v⟩ =
      ⟨largeReeCoord a K s' w, largeReeCoord_mem hK s' w⟩ := Subtype.ext hsw.symm
  refine ⟨s', w, (coe_largeReeRestrictU2 ha hK α _).symm.trans (congrArg Subtype.val h3), ?_⟩
  rw [← he s v (largeReeCoord_mem hK s v), MulAut.congr_apply, MulEquiv.trans_apply,
    MulEquiv.trans_apply, MulEquiv.symm_apply_apply, h3, he]

theorem eq_one_of_isLargeReeParam_one (ha : 1 ≤ a) (hK : Nat.card K = 2 ^ (2 * a + 1))
    (α : largeReeOppAut K a) (hα : IsLargeReeParam a hK α (1, 1, 1)) : α = 1 := by
  have : CharP K 2 := inferInstanceAs (CharP K F4.prime)
  let _ : Module (ZMod 2) K := Module.compHom K (ZMod.castHom (dvd_refl 2) K)
  have h2 : (2 : K) = 0 := F4_two_eq_zero
  obtain ⟨ρ, σ, hρ, hσ, -, hσρ, -, h4⟩ := large_Ree_field_powers a K hK
  have hρσ : ∀ c, ρ (σ c) = c := fun c => congrArg (fun e : K ≃+* K => e c) hσρ
  have hσ' : ∀ c, σ c = largeReeSigma a c := fun c => by rw [hσ, largeReeSigma]
  obtain ⟨e, he⟩ := exists_mulEquiv_suzukiA hK σ hσ'
  obtain ⟨-, -, -, ⟨E, hE⟩, -⟩ :=
    suzuki_two_A_automorphism_solvable (K := K) (by omega : 1 ≤ 2 * a + 1) hK σ (h4 ha)
  have hker : MulAut.congr e (largeReeRestrictU2 ha hK α) ∈
      (suzukiQuotAction (K := K) (φ := σ)).ker := by
    rw [MonoidHom.mem_ker]
    refine Units.ext (LinearMap.ext fun x => ?_)
    have key := suzukiQuotAction_largeRee ha hK he α hα.2.2 x
    rw [Units.val_one, one_mul] at key
    exact key
  obtain ⟨ℓ, hℓ⟩ : ∃ ℓ : K →+ K, ∀ x z,
      MulAut.congr e (largeReeRestrictU2 ha hK α) ⟨x, z⟩ = ⟨x, z + ℓ x⟩ := by
    refine ⟨Multiplicative.toAdd (E.symm ⟨_, hker⟩), fun x z => ?_⟩
    have h := hE (Multiplicative.toAdd (E.symm ⟨_, hker⟩)) x z
    rw [ofAdd_toAdd, MulEquiv.apply_symm_apply] at h
    exact h
  have hu : ∀ s v, (((α : MulAut (F4.reeGamma K a)) ⟨largeReeCoord a K s v,
      largeReeCoord_mem_reeGamma hK s v⟩ : F4.reeGamma K a) : ModGL F4.tag K) =
        largeReeCoord a K s (v + ℓ s) := fun s v => by
    obtain ⟨s', w, h1, h3⟩ := exists_largeReeCoord_apply_suzuki ha hK he α s v
    rw [hℓ] at h3
    obtain ⟨hs, hw⟩ := BinExt.mk.inj h3
    subst hs
    rw [h1]
    congr 1
    linear_combination hw.symm
  have hh : ∀ t, (((α : MulAut (F4.reeGamma K a)) ⟨largeReeA1H a t, largeReeA1H_mem hK t⟩ :
      F4.reeGamma K a) : ModGL F4.tag K) = largeReeA1H a t := fun t => hα.2.1 t
  have hℓmul : ∀ (t : Kˣ) (s : K),
      ℓ (((t : K) ^ 2 ^ a)⁻¹ * s) = ((t : K) * (t : K) ^ 2 ^ a)⁻¹ * ℓ s := fun t s => by
    have hconj : (⟨largeReeA1H a t, largeReeA1H_mem hK t⟩ : F4.reeGamma K a) *
        ⟨largeReeCoord a K s 0, largeReeCoord_mem_reeGamma hK s 0⟩ *
        (⟨largeReeA1H a t, largeReeA1H_mem hK t⟩ : F4.reeGamma K a)⁻¹ =
          ⟨largeReeCoord a K (((t : K) ^ 2 ^ a)⁻¹ * s) (((t : K) * (t : K) ^ 2 ^ a)⁻¹ * 0),
            largeReeCoord_mem_reeGamma hK _ _⟩ :=
      Subtype.ext (largeReeA1H_conj_largeReeCoord hK t s 0)
    have h1 := congrArg (fun g => (((α : MulAut (F4.reeGamma K a)) g : F4.reeGamma K a) :
      ModGL F4.tag K)) hconj
    simp only [map_mul, map_inv, Subgroup.coe_mul, Subgroup.coe_inv] at h1
    rw [hh, hu, hu] at h1
    have h3 := (largeReeCoord_injective
      ((largeReeA1H_conj_largeReeCoord hK t s (0 + ℓ s)).symm.trans h1)).2
    linear_combination h3.symm
  have hform : ∀ s, ℓ s = s * σ s * ℓ 1 := fun s => by
    by_cases hs : s = 0
    · rw [hs, map_zero, map_zero, zero_mul, zero_mul]
    have hσs : σ s ≠ 0 := (map_ne_zero σ).2 hs
    have h := hℓmul (Units.mk0 (σ s)⁻¹ (inv_ne_zero hσs)) 1
    have e1 : ((Units.mk0 (σ s)⁻¹ (inv_ne_zero hσs) : Kˣ) : K) ^ 2 ^ a = s⁻¹ := by
      rw [Units.val_mk0, ← hρ, map_inv₀, hρσ]
    rw [e1, Units.val_mk0, inv_inv, mul_one] at h
    rw [h, mul_inv, inv_inv, inv_inv]
    ring
  obtain ⟨s₀, hs₀⟩ : ∃ s, σ s ≠ s := by
    by_contra hcon
    have h1 : σ = 1 := RingEquiv.ext fun s => not_not.1 fun h => hcon ⟨s, h⟩
    exact h4 ha (by rw [h1, one_pow])
  have hc : ℓ 1 = 0 := by
    have hadd := map_add ℓ s₀ 1
    rw [hform (s₀ + 1), hform s₀, hform 1, map_add, map_one] at hadd
    have h0 : (s₀ + σ s₀) * ℓ 1 = 0 := by linear_combination hadd
    have hne : s₀ + σ s₀ ≠ 0 := fun h0' => hs₀ (by linear_combination h0' - s₀ * h2)
    exact (mul_eq_zero.1 h0).resolve_left hne
  refine eq_one_of_forall_fix ha hK α (fun c => ?_) fun g => Subtype.ext ?_
  · rw [hα.1 c, Units.val_one, one_mul]
    rfl
  · obtain ⟨s, v, hsv⟩ := exists_largeReeCoord_eq hK g.2
    rw [coe_largeReeRestrictU2]
    refine (coe_apply_congr (α : MulAut (F4.reeGamma K a)) hsv.symm _
      (largeReeCoord_mem_reeGamma hK s v)).trans ((hu s v).trans ?_)
    rw [hform, hc, mul_zero, add_zero]
    exact hsv

end LargeReeCatalog

open LargeReeCatalog

theorem large_Ree_opposite_Sylow_parameters_faithful (a : ℕ) (ha : 1 ≤ a) (K : Type) [Field K]
    [Finite K] [CharP K F4.prime] (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    ∃ Φ : largeReeOppAut K a →* (Kˣ × Kˣ) ⋊[unitsPairRingAut K] RingAut K,
      (∀ (α : largeReeOppAut K a) (p : Kˣ × Kˣ × (K ≃+* K)),
        (∀ (c : K) (hc : largeReeA1X a c ∈ F4.reeGamma K a),
          (((α : MulAut (F4.reeGamma K a)) ⟨_, hc⟩ : F4.reeGamma K a) : ModGL F4.tag K) =
            largeReeA1X a (p.1 * p.2.2 c)) →
        (∀ (t : Kˣ) (ht : largeReeA1H a t ∈ F4.reeGamma K a),
          (((α : MulAut (F4.reeGamma K a)) ⟨_, ht⟩ : F4.reeGamma K a) : ModGL F4.tag K) =
            largeReeA1H a (Units.map p.2.2.toMonoidHom t)) →
        (∀ (s v : K) (hsv : largeReeCoord a K s v ∈ F4.reeGamma K a), ∃ w : K,
          (((α : MulAut (F4.reeGamma K a)) ⟨_, hsv⟩ : F4.reeGamma K a) : ModGL F4.tag K) =
            largeReeCoord a K (p.2.1 * p.2.2 s) w) →
        Φ α = ⟨(p.1, p.2.1), p.2.2⟩) ∧
      Function.Injective Φ ∧
      Nat.card (largeReeOppAut K a) ∣ (2 ^ (2 * a + 1) - 1) ^ 2 * (2 * a + 1) ∧
      Odd (Nat.card (largeReeOppAut K a)) := by
  classical
  choose P hP using exists_isLargeReeParam ha hK
  have hPmul : ∀ α γ : largeReeOppAut K a, P (α * γ) =
      ((P α).1 * Units.map (P α).2.2.toMonoidHom (P γ).1,
        (P α).2.1 * Units.map (P α).2.2.toMonoidHom (P γ).2.1, (P α).2.2 * (P γ).2.2) :=
    fun α γ => (hP (α * γ)).unique ((hP α).mul (hP γ))
  have hP1 : P 1 = (1, 1, 1) := (hP 1).unique (isLargeReeParam_one hK)
  let Φ : largeReeOppAut K a →* (Kˣ × Kˣ) ⋊[unitsPairRingAut K] RingAut K :=
    { toFun := fun α => ⟨((P α).1, (P α).2.1), (P α).2.2⟩
      map_one' := by
        simp only [hP1]
        rfl
      map_mul' := fun α γ => by
        rw [hPmul]
        rfl }
  have hΦ : Function.Injective Φ := by
    rw [injective_iff_map_eq_one]
    intro α hα
    have h1 : P α = (1, 1, 1) := by
      have e := SemidirectProduct.ext_iff.1 hα
      have e1 : ((P α).1, (P α).2.1) = ((1 : Kˣ), (1 : Kˣ)) := e.1
      have e2 : (P α).2.2 = 1 := e.2
      obtain ⟨e1a, e1b⟩ := Prod.mk.inj e1
      exact Prod.ext e1a (Prod.ext e1b e2)
    have h := hP α
    rw [h1] at h
    exact eq_one_of_isLargeReeParam_one ha hK α h
  have hcard := Subgroup.card_dvd_of_injective Φ hΦ
  rw [SemidirectProduct.card, Nat.card_prod, Nat.card_units, hK,
    (card_ringAut_and_isCyclic Nat.prime_two K hK).1, ← sq] at hcard
  have hodd : Odd ((2 ^ (2 * a + 1) - 1) ^ 2 * (2 * a + 1)) := by
    refine Odd.mul (Odd.pow ?_) (odd_two_mul_add_one a)
    have h1 : 1 ≤ 2 ^ (2 * a + 1) := Nat.one_le_two_pow
    have h2 : Even (2 ^ (2 * a + 1)) := (Nat.even_pow' (by omega)).2 even_two
    exact Nat.Even.sub_odd h1 h2 odd_one
  refine ⟨Φ, fun α p hx hh hu => ?_, hΦ, hcard, hodd.of_dvd_nat hcard⟩
  have hp : P α = p := (hP α).unique ⟨fun c => hx c _, fun t => hh t _, fun s v => hu s v _⟩
  change (⟨((P α).1, (P α).2.1), (P α).2.2⟩ : (Kˣ × Kˣ) ⋊[unitsPairRingAut K] RingAut K) = _
  rw [hp]

end CFSG.ComponentClassification.UnbalancedCatalog
