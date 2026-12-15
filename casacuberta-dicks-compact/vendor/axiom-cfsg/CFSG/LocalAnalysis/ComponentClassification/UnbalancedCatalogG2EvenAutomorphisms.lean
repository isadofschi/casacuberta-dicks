/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/UnbalancedCatalogG2EvenAutomorphisms.lean`.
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
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.Chevalley.AdjointCenter
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.ExactNormalFormE
public import CFSG.LieType.Chevalley.G2FieldFourEvenSimplePairs
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedF4Canonical
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.IntrinsicSimplePairs
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddF4G2AutomorphismNormalForm
public import CFSG.LieType.Chevalley.OrdinaryEFieldGraphQuotient
public import CFSG.LieType.Chevalley.RootCharacterConjugation
public import CFSG.LieType.Chevalley.RootDiagonalTorusWords
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.RootPairCommonField
public import CFSG.LieType.Chevalley.SylowOpposition
public import CFSG.LieType.Chevalley.TwistedE6NormalForm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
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
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.BasicFacts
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
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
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
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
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
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.ComponentClassification.UnbalancedCatalog

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LocalAnalysis.ComponentInitial
  CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley

variable {K : Type} [Field K]

theorem exists_exactNormalAut_zero_eq_of_even_G2 [Finite K] [CharP K 2] (hK : 4 ≤ Nat.card K)
    {β : MulAut (adjointGroup .G2 K)} (hβ : β ∈ unipotentPairAut .G2 K) :
    ∃ a σ, β = exactNormalAut .G2 K a σ 0 := by
  have hβ' : β ∈ rootPairAut .G2 K := mem_rootPairAut.2 fun i =>
    even_G2_opposite_Sylow_stabilizer_fixes_simple_pairs K hK hβ i
  obtain ⟨p, hp, -⟩ := (ordinary_Chevalley_root_pair_common_field_parameter .G2 K).1 β hβ'
  refine ⟨p.1, p.2, mulAut_ext_adjX_adjY (fun i c => ?_) fun i c => ?_⟩
  · rw [(hp i).1, exactNormalAut_zero_adjX]
  · rw [(hp i).2.1, exactNormalAut_zero_adjY]

theorem even_G2_exact_automorphism_normal_form {f : ℕ} (hf : 2 ≤ f) (K : Type) [Field K]
    (hK : Nat.card K = 2 ^ f) :
    (∀ α : MulAut (adjointGroup .G2 K), ∃! gσ : adjointGroup .G2 K × (K ≃+* K),
      ∀ h : adjointGroup .G2 K, (α h : ModGL .G2 K) = (gσ.1 : ModGL .G2 K) *
        Units.map (entrywiseHom gσ.2.toRingHom) (h : ModGL .G2 K) * (gσ.1 : ModGL .G2 K)⁻¹) ∧
    ∃ Θ : MulAut (adjointGroup .G2 K) →* (K ≃+* K),
      (∀ (α : MulAut (adjointGroup .G2 K)) (g : adjointGroup .G2 K) (σ : K ≃+* K),
        (∀ h : adjointGroup .G2 K, (α h : ModGL .G2 K) = (g : ModGL .G2 K) *
          Units.map (entrywiseHom σ.toRingHom) (h : ModGL .G2 K) * (g : ModGL .G2 K)⁻¹) →
        Θ α = σ) ∧
      Function.Surjective Θ ∧
      Θ.ker = (MulAut.conj : adjointGroup .G2 K →* MulAut (adjointGroup .G2 K)).range ∧
      ∀ α : MulAut (adjointGroup .G2 K), α ^ 2 = 1 → Θ α = 1 ∨
        (Even f ∧ (∀ c, Θ α c = c ^ (2 ^ (f / 2))) ∧
          Nat.card (fixSubfield (Θ α)) = 2 ^ (f / 2)) := by
  classical
  have hp : Nat.Prime 2 := Nat.prime_two
  have hf1 : 1 ≤ f := le_trans (by norm_num) hf
  have : Finite K := Nat.finite_of_card_ne_zero (by rw [hK]; exact (pow_pos hp.pos f).ne')
  have : CharP K 2 := finite_field_prime_power_characteristic hp hf1 hK
  have : Fact (Nat.Prime 2) := ⟨hp⟩
  have hK4 : 4 ≤ Nat.card K := by
    rw [hK]
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) hf
  have hdC : ∀ a : Fin Tag.G2.rank → Kˣ, rootDiagUnit .G2 a ∈ adjointGroup .G2 K := fun a => by
    obtain ⟨⟨B, hB, -⟩, hrest⟩ := G2_F4_root_character_diagonals_inner .G2 (Or.inl rfl) K
    exact (hrest B hB a).2.2.1
  have hZ : Subgroup.center (adjointGroup .G2 K) = ⊥ := center_adjointGroup_eq_bot
  set E : (K ≃+* K) → MulAut (adjointGroup .G2 K) := fun σ => exactNormalAut .G2 K 1 σ 0
  have hE1 : E 1 = 1 := exactNormalAut_one_one_zero
  have hE : ∀ σ (h : adjointGroup .G2 K),
      (E σ h : ModGL .G2 K) = Units.map (entrywiseHom σ.toRingHom) (h : ModGL .G2 K) :=
    fun σ h => by
      change (exactNormalAut .G2 K 1 σ 0 h : ModGL .G2 K) = _
      rw [coe_exactNormalAut_zero, rootDiagUnit_one, one_mul, inv_one, mul_one]
  have hNF : ∀ (α : MulAut (adjointGroup .G2 K)) (g : adjointGroup .G2 K) (σ : K ≃+* K),
      (∀ h : adjointGroup .G2 K, (α h : ModGL .G2 K) = (g : ModGL .G2 K) *
        Units.map (entrywiseHom σ.toRingHom) (h : ModGL .G2 K) * (g : ModGL .G2 K)⁻¹) ↔
      α = MulAut.conj g * E σ := by
    intro α g σ
    constructor
    · intro h
      refine MulEquiv.ext fun x => Subtype.ext ?_
      rw [h x, MulAut.mul_apply, MulAut.conj_apply, Subgroup.coe_mul, Subgroup.coe_mul, hE,
        Subgroup.coe_inv]
    · rintro rfl h
      rw [MulAut.mul_apply, MulAut.conj_apply, Subgroup.coe_mul, Subgroup.coe_mul, hE,
        Subgroup.coe_inv]
  have hex : ∀ α : MulAut (adjointGroup .G2 K), ∃ g σ, α = MulAut.conj g * E σ := by
    intro α
    obtain ⟨w₀, hw₀⟩ := Finite.exists_max (coxeterSystem .G2).length
    obtain ⟨c, β, hU, hV, rfl⟩ :=
      (exceptional_ordinary_Sylow_opposition .G2 K 2 w₀ hw₀).2.2.2.2.2 α
    obtain ⟨a, σ, rfl⟩ := exists_exactNormalAut_zero_eq_of_even_G2 hK4 (β := β) ⟨hU, hV⟩
    refine ⟨c * ⟨rootDiagUnit .G2 a, hdC a⟩, σ, MulEquiv.ext fun h => Subtype.ext ?_⟩
    rw [MulAut.mul_apply, MulAut.mul_apply, MulAut.conj_apply, MulAut.conj_apply,
      Subgroup.coe_mul, Subgroup.coe_mul, coe_exactNormalAut_zero, Subgroup.coe_mul,
      Subgroup.coe_mul, hE, Subgroup.coe_inv, Subgroup.coe_inv, Subgroup.coe_mul]
    group
  have huniq : ∀ (g g' : adjointGroup .G2 K) (σ σ' : K ≃+* K),
      MulAut.conj g * E σ = MulAut.conj g' * E σ' → g = g' ∧ σ = σ' := by
    intro g g' σ σ' h
    have e : E σ' * (E σ)⁻¹ = MulAut.conj (g'⁻¹ * g) := by
      have h' : E σ' = (MulAut.conj g')⁻¹ * MulAut.conj g * E σ := by
        rw [mul_assoc, h, ← mul_assoc, inv_mul_cancel, one_mul]
      rw [h', mul_inv_cancel_right, map_mul, map_inv]
    have hA : MulAut.conj (g'⁻¹ * g) ∈ unipotentPairAut .G2 K := by
      rw [← e]
      exact mul_mem (exactNormalAut_mem _ _ _) (inv_mem (exactNormalAut_mem _ _ _))
    obtain ⟨b, hb⟩ := exists_conj_eq_exactNormalAut_diag hA
    have e2 : exactNormalAut .G2 K (b * 1) σ 0 = exactNormalAut .G2 K 1 σ' 0 := by
      rw [← exactNormalAut_diag_mul, ← hb, ← e, inv_mul_cancel_right]
    obtain ⟨hb1, hσ⟩ := exactNormalAut_zero_injective e2
    rw [mul_one] at hb1
    subst hb1
    refine ⟨?_, hσ⟩
    have h1 : MulAut.conj (g'⁻¹ * g) = 1 := by
      rw [hb]
      exact exactNormalAut_one_one_zero
    have h2 := mulAut_conj_injective_of_center_eq_bot hZ (h1.trans (map_one _).symm)
    exact (inv_mul_eq_one.1 h2).symm
  choose gF σF hF using hex
  have hΘ : ∀ α g σ, α = MulAut.conj g * E σ → σF α = σ := fun α g σ h =>
    (huniq _ _ _ _ ((hF α).symm.trans h)).2
  have hmul : ∀ α β : MulAut (adjointGroup .G2 K), σF (α * β) = σF α * σF β := by
    intro α β
    refine hΘ _ (gF α * E (σF α) (gF β)) _ ?_
    calc α * β = MulAut.conj (gF α) * E (σF α) * (MulAut.conj (gF β) * E (σF β)) := by
          rw [← hF α, ← hF β]
      _ = MulAut.conj (gF α) * (E (σF α) * MulAut.conj (gF β)) * E (σF β) := by
          simp only [mul_assoc]
      _ = MulAut.conj (gF α) * (MulAut.conj (E (σF α) (gF β)) * E (σF α)) * E (σF β) := by
          rw [mulAut_mul_conj]
      _ = MulAut.conj (gF α * E (σF α) (gF β)) * (E (σF α) * E (σF β)) := by
          rw [map_mul]
          simp only [mul_assoc]
      _ = MulAut.conj (gF α * E (σF α) (gF β)) * E (σF α * σF β) := by
          rw [exactNormalAut_one_zero_mul]
  have hone : σF 1 = 1 := hΘ 1 1 1 (by rw [map_one, one_mul, hE1])
  let Θ : MulAut (adjointGroup .G2 K) →* (K ≃+* K) :=
    { toFun := σF
      map_one' := hone
      map_mul' := hmul }
  refine ⟨fun α => ?_, Θ, fun α g σ h => hΘ α g σ ((hNF α g σ).1 h), fun σ => ?_, ?_,
    fun α hα => ?_⟩
  ·
    refine ⟨(gF α, σF α), (hNF α (gF α) (σF α)).2 (hF α), fun q hq => ?_⟩
    obtain ⟨h1, h2⟩ := huniq _ _ _ _ (((hNF α q.1 q.2).1 hq).symm.trans (hF α))
    exact Prod.ext h1 h2
  ·
    exact ⟨E σ, hΘ _ 1 σ (by rw [map_one, one_mul])⟩
  ·
    ext α
    rw [MonoidHom.mem_ker]
    constructor
    · intro h1
      change σF α = 1 at h1
      have h' := hF α
      rw [h1, hE1, mul_one] at h'
      exact ⟨gF α, h'.symm⟩
    · rintro ⟨g, rfl⟩
      exact hΘ _ g 1 (by rw [hE1, mul_one])
  ·
    have h2 : σF α ^ 2 = 1 := by
      rw [pow_two, ← hmul, ← pow_two, hα, hone]
    by_cases h1 : σF α = 1
    · exact Or.inl h1
    · obtain ⟨hev, hpow, hcard⟩ := ringEquiv_sq_eq_one_facts hp hf1 hK h2 h1
      exact Or.inr ⟨hev, hpow, hcard⟩

end CFSG.ComponentClassification.UnbalancedCatalog
