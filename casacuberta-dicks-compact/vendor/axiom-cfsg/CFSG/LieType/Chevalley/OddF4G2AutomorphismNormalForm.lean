/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/OddF4G2AutomorphismNormalForm.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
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
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedF4Canonical
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.IntrinsicSimplePairs
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddRootPairPermutation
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

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LocalAnalysis.ComponentInitial
  CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley

variable {τ : Tag} {K : Type} [Field K]

theorem exactNormalAut_zero_adjX
    (a : Fin τ.rank → Kˣ) (σ : K ≃+* K) (i : Fin τ.rank) (c : K) :
    exactNormalAut τ K a σ 0 (adjX τ K i c) = adjX τ K i ((a i : K) * σ c) := by
  rw [exactNormalAut_adjX, exactPerm_zero, Equiv.Perm.one_apply]

theorem exactNormalAut_zero_adjY
    (a : Fin τ.rank → Kˣ) (σ : K ≃+* K) (i : Fin τ.rank) (c : K) :
    exactNormalAut τ K a σ 0 (adjY τ K i c) = adjY τ K i ((((a i)⁻¹ : Kˣ) : K) * σ c) := by
  rw [exactNormalAut_adjY, exactPerm_zero, Equiv.Perm.one_apply]

theorem coe_exactNormalAut_zero
    (a : Fin τ.rank → Kˣ) (σ : K ≃+* K) (h : adjointGroup τ K) :
    (exactNormalAut τ K a σ 0 h : ModGL τ K) =
      rootDiagUnit τ a * Units.map (entrywiseHom σ.toRingHom) (h : ModGL τ K) *
        (rootDiagUnit τ a)⁻¹ := by
  rw [coe_exactNormalAut, exactQ_zero, mul_one, inv_one, mul_one]

theorem exactNormalAut_zero_injective
    {a a' : Fin τ.rank → Kˣ} {σ σ' : K ≃+* K}
    (h : exactNormalAut τ K a σ 0 = exactNormalAut τ K a' σ' 0) : a = a' ∧ σ = σ' := by
  have e : ∀ j c, (a j : K) * σ c = a' j * σ' c := fun j c => by
    have := congrArg (fun φ : MulAut (adjointGroup τ K) => φ (adjX τ K j c)) h
    simp only [exactNormalAut_zero_adjX] at this
    exact adjX_injective _ this
  have ha : a = a' := funext fun j => Units.ext (by simpa using e j 1)
  subst ha
  exact ⟨rfl, RingEquiv.ext fun c => mul_left_cancel₀ (a ⟨0, τ.rank_pos⟩).ne_zero (e _ c)⟩

theorem exactNormalAut_one_zero_mul
    (σ σ' : K ≃+* K) :
    exactNormalAut τ K 1 σ 0 * exactNormalAut τ K 1 σ' 0 = exactNormalAut τ K 1 (σ * σ') 0 := by
  rw [exactNormalAut_mul]
  congr 1
  funext j
  simp

theorem exactNormalAut_one_one_zero
    : exactNormalAut τ K 1 (1 : K ≃+* K) 0 = 1 :=
  MulEquiv.ext fun h => Subtype.ext (by
    rw [coe_exactNormalAut_zero, rootDiagUnit_one, one_mul, inv_one, mul_one, MulAut.one_apply]
    exact Units.ext (entrywise_id _))

theorem exists_exactNormalAut_zero_eq
    [Finite K] (hK : ringChar K ≠ 2)
    (hτ : τ = .F4 ∨ (τ = .G2 ∧ ringChar K ≠ 3)) {β : MulAut (adjointGroup τ K)}
    (hβ : β ∈ unipotentPairAut τ K) : ∃ a σ, β = exactNormalAut τ K a σ 0 := by
  obtain ⟨⟨π, hπ, -⟩, hrest⟩ := odd_root_pair_permutation_torus_compatibility τ K hK hβ
  obtain ⟨-, -, -, hF4, hG2⟩ := hrest π hπ
  have hπ1 : π = 1 := by
    rcases hτ with rfl | ⟨rfl, h3⟩
    · exact hF4 rfl
    · exact hG2 rfl h3
  subst hπ1
  have hβ' : β ∈ rootPairAut τ K := mem_rootPairAut.2 fun i => ⟨(hπ i).1, (hπ i).2⟩
  obtain ⟨p, hp, -⟩ := (ordinary_Chevalley_root_pair_common_field_parameter τ K).1 β hβ'
  refine ⟨p.1, p.2, mulAut_ext_adjX_adjY (fun i c => ?_) fun i c => ?_⟩
  · rw [(hp i).1, exactNormalAut_zero_adjX]
  · rw [(hp i).2.1, exactNormalAut_zero_adjY]


theorem odd_F4_and_nonexceptional_G2_automorphism_normal_form
    {p f : ℕ} (hp : p.Prime)
    (hp2 : p ≠ 2) (hf : 1 ≤ f) (K : Type) [Field K] (hK : Nat.card K = p ^ f) (τ : Tag)
    (hτ : τ = .F4 ∨ (τ = .G2 ∧ p ≠ 3)) :
    (∀ α : MulAut (adjointGroup τ K), ∃! gσ : adjointGroup τ K × (K ≃+* K),
      ∀ h : adjointGroup τ K, (α h : ModGL τ K) = (gσ.1 : ModGL τ K) *
        Units.map (entrywiseHom gσ.2.toRingHom) (h : ModGL τ K) * (gσ.1 : ModGL τ K)⁻¹) ∧
    ∃ Θ : MulAut (adjointGroup τ K) →* (K ≃+* K),
      (∀ (α : MulAut (adjointGroup τ K)) (g : adjointGroup τ K) (σ : K ≃+* K),
        (∀ h : adjointGroup τ K, (α h : ModGL τ K) = (g : ModGL τ K) *
          Units.map (entrywiseHom σ.toRingHom) (h : ModGL τ K) * (g : ModGL τ K)⁻¹) →
        Θ α = σ) ∧
      Function.Surjective Θ ∧
      Θ.ker = (MulAut.conj : adjointGroup τ K →* MulAut (adjointGroup τ K)).range ∧
      ∀ α : MulAut (adjointGroup τ K), α ^ 2 = 1 → Θ α = 1 ∨
        (Even f ∧ (∀ c, Θ α c = c ^ (p ^ (f / 2))) ∧
          Nat.card (fixSubfield (Θ α)) = p ^ (f / 2)) := by
  classical
  have : Finite K := Nat.finite_of_card_ne_zero (by rw [hK]; exact (pow_pos hp.pos f).ne')
  have : CharP K p := finite_field_prime_power_characteristic hp hf hK
  have : Fact p.Prime := ⟨hp⟩
  have hchar : ringChar K = p := ringChar.eq K p
  have hK2 : ringChar K ≠ 2 := hchar ▸ hp2
  have hτ' : τ = .F4 ∨ (τ = .G2 ∧ ringChar K ≠ 3) := by
    rcases hτ with h | ⟨h, h3⟩
    · exact Or.inl h
    · exact Or.inr ⟨h, hchar ▸ h3⟩
  have hFG : τ = .G2 ∨ τ = .F4 := by
    rcases hτ with h | ⟨h, -⟩
    · exact Or.inr h
    · exact Or.inl h
  have hdC : ∀ a : Fin τ.rank → Kˣ, rootDiagUnit τ a ∈ adjointGroup τ K := fun a => by
    obtain ⟨⟨B, hB, -⟩, hrest⟩ := G2_F4_root_character_diagonals_inner τ hFG K
    exact (hrest B hB a).2.2.1
  have hZ : Subgroup.center (adjointGroup τ K) = ⊥ := center_adjointGroup_eq_bot
  set E : (K ≃+* K) → MulAut (adjointGroup τ K) := fun σ => exactNormalAut τ K 1 σ 0
  have hE1 : E 1 = 1 := exactNormalAut_one_one_zero
  have hE : ∀ σ (h : adjointGroup τ K),
      (E σ h : ModGL τ K) = Units.map (entrywiseHom σ.toRingHom) (h : ModGL τ K) := fun σ h => by
    change (exactNormalAut τ K 1 σ 0 h : ModGL τ K) = _
    rw [coe_exactNormalAut_zero, rootDiagUnit_one, one_mul, inv_one, mul_one]
  have hNF : ∀ (α : MulAut (adjointGroup τ K)) (g : adjointGroup τ K) (σ : K ≃+* K),
      (∀ h : adjointGroup τ K, (α h : ModGL τ K) = (g : ModGL τ K) *
        Units.map (entrywiseHom σ.toRingHom) (h : ModGL τ K) * (g : ModGL τ K)⁻¹) ↔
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
  have hex : ∀ α : MulAut (adjointGroup τ K), ∃ g σ, α = MulAut.conj g * E σ := by
    intro α
    obtain ⟨w₀, hw₀⟩ := Finite.exists_max (coxeterSystem τ).length
    obtain ⟨c, β, hU, hV, rfl⟩ :=
      (exceptional_ordinary_Sylow_opposition τ K p w₀ hw₀).2.2.2.2.2 α
    obtain ⟨a, σ, rfl⟩ := exists_exactNormalAut_zero_eq hK2 hτ' (β := β) ⟨hU, hV⟩
    refine ⟨c * ⟨rootDiagUnit τ a, hdC a⟩, σ, MulEquiv.ext fun h => Subtype.ext ?_⟩
    rw [MulAut.mul_apply, MulAut.mul_apply, MulAut.conj_apply, MulAut.conj_apply,
      Subgroup.coe_mul, Subgroup.coe_mul, coe_exactNormalAut_zero, Subgroup.coe_mul,
      Subgroup.coe_mul, hE, Subgroup.coe_inv, Subgroup.coe_inv, Subgroup.coe_mul]
    group
  have huniq : ∀ (g g' : adjointGroup τ K) (σ σ' : K ≃+* K),
      MulAut.conj g * E σ = MulAut.conj g' * E σ' → g = g' ∧ σ = σ' := by
    intro g g' σ σ' h
    have e : E σ' * (E σ)⁻¹ = MulAut.conj (g'⁻¹ * g) := by
      have h' : E σ' = (MulAut.conj g')⁻¹ * MulAut.conj g * E σ := by
        rw [mul_assoc, h, ← mul_assoc, inv_mul_cancel, one_mul]
      rw [h', mul_inv_cancel_right, map_mul, map_inv]
    have hA : MulAut.conj (g'⁻¹ * g) ∈ unipotentPairAut τ K := by
      rw [← e]
      exact mul_mem (exactNormalAut_mem _ _ _) (inv_mem (exactNormalAut_mem _ _ _))
    obtain ⟨b, hb⟩ := exists_conj_eq_exactNormalAut_diag hA
    have e2 : exactNormalAut τ K (b * 1) σ 0 = exactNormalAut τ K 1 σ' 0 := by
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
  have hmul : ∀ α β : MulAut (adjointGroup τ K), σF (α * β) = σF α * σF β := by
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
  let Θ : MulAut (adjointGroup τ K) →* (K ≃+* K) :=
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
    · obtain ⟨hev, hpow, hcard⟩ := ringEquiv_sq_eq_one_facts hp hf hK h2 h1
      exact Or.inr ⟨hev, hpow, hcard⟩

end CFSG.LieType.Chevalley
