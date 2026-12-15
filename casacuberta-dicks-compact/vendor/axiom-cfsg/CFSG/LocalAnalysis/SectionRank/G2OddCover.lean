/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SectionRank/G2OddCover.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Basic
public import CFSG.LieType.BorelTits.TitsClause
public import CFSG.LieType.Chevalley.G2Sign
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Comm
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.SectionRank.CentralLift
public import CFSG.LocalAnalysis.SectionRank.Exceptional
public import CFSG.LocalAnalysis.SectionRank.ExceptionalModels
public import CFSG.LocalAnalysis.SectionRank.SQT
public import CFSG.LocalAnalysis.SectionRank.SignLift
public import CFSG.LocalAnalysis.SectionRank.SmallRee
public import CFSG.Open.LocalVocabulary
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
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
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
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.LinearCombination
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

public section

namespace CFSG.SectionRank

open CFSG.Open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley
  CFSG.LieType.BorelTits CFSG.Assembly.LowTwoRank

theorem g2Param_quotient_injective
    {K : Type} [Field K] [Finite K] {p : ℕ} [hp : Fact p.Prime]
    [CharP K p] (ι : ZMod p ≃+ K) :
    Function.Injective ((QuotientGroup.mk' (Subgroup.center (adjointGroup .G2 K))).comp
      (g2Param ι)) := by
  rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
  intro v hv
  rw [MonoidHom.mem_ker, MonoidHom.comp_apply, QuotientGroup.mk'_apply,
    QuotientGroup.eq_one_iff] at hv
  have hc := Holds.coprime_card_center (holds_adjointGroup_tag .G2 K p)
  have hpow : g2Param ι v ^ p = 1 := by
    rw [← map_pow]
    have : v ^ p = 1 := by
      apply Multiplicative.toAdd.injective
      funext i
      rw [toAdd_pow, Pi.smul_apply, nsmul_eq_mul, CharP.cast_eq_zero, zero_mul, toAdd_one,
        Pi.zero_apply]
    rw [this, map_one]
  have h1 : orderOf (g2Param ι v) = 1 := Nat.Coprime.eq_one_of_dvd
    (Nat.Coprime.coprime_dvd_left (Subgroup.orderOf_dvd_natCard _ hv) hc)
    (orderOf_dvd_of_pow_eq_one hpow)
  rw [orderOf_eq_one_iff] at h1
  rw [Subgroup.mem_bot]
  exact g2Param_injective ι (h1.trans (map_one _).symm)

theorem three_le_pRank_of_G2_prime_cover
    {G : Type} [Group G] [Finite G] (A : Subgroup G)
    [A.Normal] (hAZ : A ≤ Subgroup.center G) {p : ℕ} [hp : Fact p.Prime] (hp2 : p ≠ 2)
    {K : Type} [Field K] [Finite K] (hK : Nat.card K = p) (e : G ⧸ A ≃* AdjointQuotient .G2 K) :
    3 ≤ CFSG.Open.pRank p (⊤ : Subgroup G) := by
  have : CharP K p := charP_of_natCard_eq_pow (f := 1) (by rw [hK, pow_one])
  have := Fintype.ofFinite K
  let ι : ZMod p ≃+ K :=
    (ZMod.ringEquivOfPrime K hp.out (by rw [← Nat.card_eq_fintype_card, hK])).toAddEquiv
  set Z := Subgroup.center (adjointGroup .G2 K)
  let ρ : G →* AdjointQuotient .G2 K := e.toMonoidHom.comp (QuotientGroup.mk' A)
  have hρ : Function.Surjective ρ :=
    e.surjective.comp (QuotientGroup.mk'_surjective A)
  have hker : ρ.ker = A := by
    ext x
    rw [MonoidHom.mem_ker, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom,
      MulEquiv.map_eq_one_iff, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff]
  refine three_le_pRank_of_sign_lines hp2 A hAZ ρ hρ hker ((QuotientGroup.mk' Z).comp (g2Param ι))
    (g2Param_quotient_injective ι) (QuotientGroup.mk' Z (torusElement .G2 K (0 : Fin 2) (-1)))
    (QuotientGroup.mk' Z (torusElement .G2 K (1 : Fin 2) (-1))) (fun v => ?_) (fun v => ?_)
  · have h := congrArg (QuotientGroup.mk' Z) (torusElement_conj_g2Param_zero ι v)
    rw [map_mul, map_mul, map_inv] at h
    exact h
  · have h := congrArg (QuotientGroup.mk' Z) (torusElement_conj_g2Param_one ι v)
    rw [map_mul, map_mul, map_inv] at h
    exact h

theorem g2_odd_central_cover_rank_three
    {G : Type} [Group G] [Finite G] (A : Subgroup G)
    [A.Normal] (hAZ : A ≤ Subgroup.center G) {p f : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (h : ChevalleyExceptionalModel (G ⧸ A) .G2 p f) :
    3 ≤ CFSG.pRank p G ∧ ¬ IsStronglyQuasithin G := by
  have : Fact p.Prime := ⟨hp⟩
  have key : 3 ≤ CFSG.Open.pRank p (⊤ : Subgroup G) := by
    obtain ⟨⟨-, hf, -⟩, hm⟩ := h
    rcases (show f = 1 ∨ 2 ≤ f by omega) with rfl | hf2
    · obtain ⟨K, _, _, hK, ⟨e⟩⟩ := hm
      exact three_le_pRank_of_G2_prime_cover A hAZ hp2 (by rw [hK, pow_one]) e
    · by_contra hlt
      have h3 := pRank_quotient_le_three hp2 (by omega) A hAZ
      have h6 := three_mul_le_pRank_of_G2Model hm
      omega
  refine ⟨(pRank_eq_open_pRank_top p G).symm ▸ key, fun hSQT => ?_⟩
  have := isStronglyQuasithin_iff.1 hSQT p hp hp2
  omega

theorem exceptional_odd_central_quotient_exclusion
    {G : Type} [Group G] [Finite G]
    (hSQT : IsStronglyQuasithin G) (A : Subgroup G) [A.Normal] (hAZ : A ≤ Subgroup.center G)
    {p f : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) :
    (∀ t ∈ chevalleyExceptionalTags, ¬ ChevalleyExceptionalModel (G ⧸ A) t p f) ∧
      ¬ ReeTitsModel (G ⧸ A) .twistedG2 p f := by
  have : Fact p.Prime := ⟨hp⟩
  have hSQT' := isStronglyQuasithin_iff.1 hSQT
  have h3 := pRank_quotient_le_three hp2 (hSQT' p hp hp2) A hAZ
  refine ⟨fun t ht hmod => ?_, fun hmod => (smallRee_central_cover_rank_exclusion A hAZ hmod).2.2
    hSQT'⟩
  have hmod' := hmod
  obtain ⟨⟨-, hf, -⟩, hm⟩ := hmod
  simp only [chevalleyExceptionalTags, Finset.mem_insert, Finset.mem_singleton] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact (g2_odd_central_cover_rank_three A hAZ hp hp2 hmod').2 hSQT
  all_goals first
    | (have := four_mul_le_pRank_of_untwistedModel (by simp) hm; omega)
    | (have := four_le_pRank_of_twistedE6Model hf hm; omega)
    | (have := four_le_pRank_of_trialityD4Model hf hm; omega)

end CFSG.SectionRank
