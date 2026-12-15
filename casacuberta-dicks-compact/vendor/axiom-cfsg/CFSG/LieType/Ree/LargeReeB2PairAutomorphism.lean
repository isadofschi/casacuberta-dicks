/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/LargeReeB2PairAutomorphism.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `map_derivedSeries_*` → `Subgroup.map_derivedSeries_*` (ambiguous with the deprecated root aliases).
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.Covering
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
public import CFSG.LieType.Ree.FixedBruhatDecomposition
public import CFSG.LieType.Ree.FixedMonomialQuotient
public import CFSG.LieType.Ree.FixedSubgroupData
public import CFSG.LieType.Ree.LargeReeB2
public import CFSG.LieType.Ree.LargeReeB2FixedCoordinates
public import CFSG.LieType.Ree.LargeReeRootInvolution
public import CFSG.LieType.Ree.LocalBlockSylowAction
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.BinaryBilinearExtension
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootPairRestriction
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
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
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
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

namespace CFSG.LieType.Ree

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley
open CFSG.LocalAnalysis.ComponentInitial

theorem Subgroup.derivedSeries_eq_bot_of_injective {G H : Type*} [Group G] [Group H] {f : G →* H}
    (hf : Function.Injective f) {n : ℕ} (h : Subgroup.derivedSeries H n = ⊥) : Subgroup.derivedSeries G n = ⊥ := by
  have h1 := Subgroup.map_derivedSeries_le_derivedSeries f n
  rwa [h, le_bot_iff, Subgroup.map_eq_bot_iff_of_injective _ hf] at h1

namespace ReeTag

variable {K : Type} [Field K] [Finite K] [CharP K F4.prime] [Module (ZMod 2) K] {a : ℕ}

omit [Module (ZMod 2) K] in
theorem largeReeCoord_mem
    (hK : Nat.card K = 2 ^ (2 * a + 1)) (t v : K) :
    largeReeCoord a K t v ∈ F4.reeFixedOrbitUnipotent K a ⟨1, by decide⟩ := by
  refine Subgroup.mem_inf.2 ⟨?_, mem_reeGamma_of_fixed (largeReeP_mem_adjointGroup _ _ _ _)
    (finiteReeAut_largeReeCoord hK t v)⟩
  rw [F4_fixedOrbitRoots_one]
  exact largeReeP_mem_rootSpan _ _ _ _

omit [Module (ZMod 2) K] in
theorem exists_largeReeCoord_eq
    (hK : Nat.card K = 2 ^ (2 * a + 1)) {g : ModGL F4.tag K}
    (hg : g ∈ F4.reeFixedOrbitUnipotent K a ⟨1, by decide⟩) :
    ∃ t v : K, largeReeCoord a K t v = g := by
  obtain ⟨⟨t, v⟩, -, h⟩ := (bijOn_largeReeCoord hK).2.2 hg
  exact ⟨t, v, h⟩

omit [Module (ZMod 2) K] [Finite K] in
theorem largeReeCoord_injective
    {t v t' v' : K}
    (h : largeReeCoord a K t v = largeReeCoord a K t' v') : t = t' ∧ v = v' := by
  obtain ⟨h1, -, h3, -⟩ := largeReeP_injective h
  exact ⟨h1, h3⟩

omit [Module (ZMod 2) K] in
theorem largeReeCoord_suzuki_mul
    (hK : Nat.card K = 2 ^ (2 * a + 1)) (σ : K ≃+* K)
    (hσ : ∀ c, σ c = largeReeSigma a c) (x z y w : K) :
    largeReeCoord a K (x + y) (z + w + x * σ y + (x + y) * σ (x + y)) =
      largeReeCoord a K x (z + x * σ x) * largeReeCoord a K y (w + y * σ y) := by
  have h2 := F4_two_eq_zero (K := K)
  rw [largeReeCoord_mul hK, ← hσ, map_add]
  congr 1
  linear_combination (x * σ y) * h2

theorem exists_mulEquiv_suzukiA
    (hK : Nat.card K = 2 ^ (2 * a + 1)) (σ : K ≃+* K)
    (hσ : ∀ c, σ c = largeReeSigma a c) :
    ∃ e : F4.reeFixedOrbitUnipotent K a ⟨1, by decide⟩ ≃* SuzukiA K σ,
      ∀ (t v : K) (h : largeReeCoord a K t v ∈ F4.reeFixedOrbitUnipotent K a ⟨1, by decide⟩),
        e ⟨_, h⟩ = ⟨t, v + t * σ t⟩ := by
  have h2 := F4_two_eq_zero (K := K)
  let f : SuzukiA K σ →* F4.reeFixedOrbitUnipotent K a ⟨1, by decide⟩ :=
    MonoidHom.mk' (fun p => ⟨largeReeCoord a K p.fst (p.snd + p.fst * σ p.fst),
      largeReeCoord_mem hK _ _⟩) fun p q => Subtype.ext (by
        change largeReeCoord a K (p * q).fst ((p * q).snd + (p * q).fst * σ (p * q).fst) =
          largeReeCoord a K p.fst (p.snd + p.fst * σ p.fst) *
            largeReeCoord a K q.fst (q.snd + q.fst * σ q.fst)
        rw [suzukiA_mul_fst, suzukiA_mul_snd]
        exact largeReeCoord_suzuki_mul hK σ hσ _ _ _ _)
  have hinj : Function.Injective f := fun p q h => by
    have h' : largeReeCoord a K p.fst (p.snd + p.fst * σ p.fst) =
        largeReeCoord a K q.fst (q.snd + q.fst * σ q.fst) := congrArg Subtype.val h
    obtain ⟨h1, h3⟩ := largeReeCoord_injective h'
    refine BinExt.ext h1 ?_
    rw [h1] at h3
    exact add_right_cancel h3
  have hsurj : Function.Surjective f := fun x => by
    obtain ⟨t, v, htv⟩ := exists_largeReeCoord_eq hK x.2
    refine ⟨⟨t, v + t * σ t⟩, Subtype.ext ?_⟩
    rw [← htv]
    change largeReeCoord a K t (v + t * σ t + t * σ t) = largeReeCoord a K t v
    congr 1
    linear_combination (t * σ t) * h2
  refine ⟨(MulEquiv.ofBijective f ⟨hinj, hsurj⟩).symm, fun t v h => ?_⟩
  rw [MulEquiv.symm_apply_eq]
  refine Subtype.ext ?_
  change largeReeCoord a K t v = largeReeCoord a K t (v + t * σ t + t * σ t)
  congr 1
  linear_combination (-(t * σ t)) * h2

theorem large_Ree_B2_pair_automorphism_bound
    (a : ℕ) (ha : 1 ≤ a) (K : Type) [Field K]
    [Finite K] [CharP K F4.prime] [Module (ZMod 2) K] (hK : Nat.card K = 2 ^ (2 * a + 1))
    (σ : K ≃+* K) (hσ : ∀ c, σ c = c ^ 2 ^ (a + 1)) :
    (∃ e : F4.reeFixedOrbitUnipotent K a ⟨1, by decide⟩ ≃* SuzukiA K σ,
      ∀ (t v : K) (h : largeReeCoord a K t v ∈ F4.reeFixedOrbitUnipotent K a ⟨1, by decide⟩),
        e ⟨_, h⟩ = ⟨t, v + t * σ t⟩) ∧
    Subgroup.derivedSeries (MulAut (F4.reeFixedOrbitUnipotent K a ⟨1, by decide⟩)) 3 = ⊥ ∧
    Subgroup.derivedSeries (pairAutSubgroup
      ((F4.reeFixedOrbitUnipotent K a ⟨1, by decide⟩).subgroupOf
        (F4.reeLocalBlock K a ⟨1, by decide⟩))
      ((F4.reeFixedOrbitNegUnipotent K a ⟨1, by decide⟩).subgroupOf
        (F4.reeLocalBlock K a ⟨1, by decide⟩))) 3 = ⊥ := by
  have : Fact F4.prime.Prime := ⟨Nat.prime_two⟩
  have hσ' : ∀ c, σ c = largeReeSigma a c := fun c => by rw [hσ, largeReeSigma, pow_succ']
  obtain ⟨-, σ₀, -, hσ₀, -, -, -, h4⟩ := large_Ree_field_powers a K hK
  have hσσ₀ : σ = σ₀ := RingEquiv.ext fun c => by rw [hσ', hσ₀, largeReeSigma]
  have hσ4 : σ ^ 4 ≠ 1 := hσσ₀ ▸ h4 ha
  have hA := (suzuki_two_A_automorphism_solvable (K := K) (by omega : 1 ≤ 2 * a + 1) hK σ
    hσ4).2.2.2.2.2.2.2.1
  obtain ⟨e, he⟩ := exists_mulEquiv_suzukiA hK σ hσ'
  have hX : Subgroup.derivedSeries (MulAut (F4.reeFixedOrbitUnipotent K a ⟨1, by decide⟩)) 3 = ⊥ :=
    Subgroup.derivedSeries_eq_bot_of_injective (f := (MulAut.congr e).toMonoidHom)
      (MulAut.congr e).injective hA
  refine ⟨⟨e, he⟩, hX, ?_⟩
  have hXM := reeFixedOrbitUnipotent_le_reeLocalBlock (t := F4) (K := K) (a := a)
    ⟨1, by decide⟩
  exact Subgroup.derivedSeries_eq_bot_of_injective
    (f := (MulAut.congr ((Subgroup.subgroupOfEquivOfLe hXM).trans e)).toMonoidHom.comp
      (pairAutRestrict _ _))
    ((MulAut.congr _).injective.comp (injective_pairAutRestrict_reeLocalBlock ⟨1, by decide⟩))
    hA

end ReeTag

end CFSG.LieType.Ree
