/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Simplicity/TitsModel.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `decide` after rewriting with `coe_smul_root`, `simple_smul` (reduction stuck).

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.DerivedQuotient
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.Native
public import CFSG.LieType.Chevalley.NativeHolds
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.NativeRoots
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ReeHolds
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.RelWeylRee
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Simplicity.ReeLargeModel
public import CFSG.LieType.Simplicity.ReeSmall
public import CFSG.LieType.Simplicity.TitsElements
public import CFSG.LieType.Simplicity.TitsSimple
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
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
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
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
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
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

namespace CFSG.LieType.Simplicity

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree ReeTag
open scoped commutatorElement

variable {K : Type} [Field K] [Finite K]

theorem weylElement_conj_xElement_mem_U
    {τ : Tag} {i j : Fin τ.rank}
    (hpos : 0 < height ((simple τ i) • simpleRoot τ j).1) (c : K) :
    weylElement τ K i * xElement j c * (weylElement τ K i)⁻¹ ∈ (nativeData τ K).U := by
  have hx : xElement j c ∈ (nativeData τ K).X (simpleRoot τ j) :=
    ((nativeRootSubgroups τ K).mem_simple j _).2 ⟨c, rfl⟩
  have h := RootGroupData.conj_mem (D := nativeData τ K) ((nativeData τ K).n i) hx
  rw [(nativeData τ K).φ_n] at h
  exact (nativeData τ K).X_le_U hpos h

theorem xElement_mem_U
    {τ : Tag} (j : Fin τ.rank) (c : K) :
    xElement j c ∈ (nativeData τ K).U :=
  (nativeData τ K).X_le_U (by simp [simpleRoot, height])
    (((nativeRootSubgroups τ K).mem_simple j _).2 ⟨c, rfl⟩)

theorem titsG1_mem_U :
    titsG1 K ∈ (nativeData ReeTag.F4.tag K).U := by
  refine mul_mem (mul_mem (xElement_mem_U _ _) (xElement_mem_U _ _)) ?_
  exact weylElement_conj_xElement_mem_U (by
    simp only [coe_smul_root]
    first
    | (erw [simple_smul]; decide)
    | (erw [smul_def, weylAction_simple, reflection_cartan]; decide)) 1

variable [CharP K ReeTag.F4.prime]

theorem titsZ1_mem_reeFixed :
    titsZ1 K ∈ reeFixed ReeTag.F4 K 0 :=
  nrep_mem_reeFixed ReeTag.F4 K 0 (reeOrbitWord_mem ReeTag.F4 (0 : Fin 4))

theorem titsZ2_mem_reeFixed :
    titsZ2 K ∈ reeFixed ReeTag.F4 K 0 :=
  nrep_mem_reeFixed ReeTag.F4 K 0 (reeOrbitWord_mem ReeTag.F4 (1 : Fin 4))

theorem mem_commutator_of_conj_mem
    {x y : reeFixed ReeTag.F4 K 0}
    (h : x * y * x⁻¹ ∈ commutator (reeFixed ReeTag.F4 K 0)) :
    y ∈ commutator (reeFixed ReeTag.F4 K 0) := by
  have hN : (commutator (reeFixed ReeTag.F4 K 0)).Normal := Subgroup.commutator_normal ⊤ ⊤
  have := hN.conj_mem _ h x⁻¹
  simpa [mul_assoc] using this

variable (K) in
noncomputable def titsData
    (hK : Nat.card K = 2) : TitsData K where
  g₀ := ⟨titsG0 K, titsG0_mem_reeFixed⟩
  g₁ := ⟨titsG1 K, titsG1_mem_reeFixed⟩
  fixed₀ := fun _ hy hF => eq_one_or_eq_titsG0 hK hy hF
  fixed₁ := fun _ hy hF => mem_zpowers_titsG1 hK hy hF
  g₀_mul_self := Subtype.ext titsG0_mul_self
  g₀_ne_one := fun h => titsG0_ne_one (congrArg Subtype.val h)
  g₁_mem_U := titsG1_mem_U
  g₀_mem := by
    set z₁ : reeFixed ReeTag.F4 K 0 := ⟨titsZ1 K, titsZ1_mem_reeFixed⟩
    set z₂ : reeFixed ReeTag.F4 K 0 := ⟨titsZ2 K, titsZ2_mem_reeFixed⟩
    set g₁ : reeFixed ReeTag.F4 K 0 := ⟨titsG1 K, titsG1_mem_reeFixed⟩
    refine mem_commutator_of_conj_mem (x := z₁) ?_
    have h : z₁ * ⟨titsG0 K, titsG0_mem_reeFixed⟩ * z₁⁻¹ = ⁅(z₁ * z₂) * g₁ * (z₁ * z₂)⁻¹, g₁⁆ :=
      Subtype.ext tits_R2.symm
    rw [h]
    exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)
  g₁_sq_mem := by
    set z₁ : reeFixed ReeTag.F4 K 0 := ⟨titsZ1 K, titsZ1_mem_reeFixed⟩
    set z₂ : reeFixed ReeTag.F4 K 0 := ⟨titsZ2 K, titsZ2_mem_reeFixed⟩
    set g₀ : reeFixed ReeTag.F4 K 0 := ⟨titsG0 K, titsG0_mem_reeFixed⟩
    set g₁ : reeFixed ReeTag.F4 K 0 := ⟨titsG1 K, titsG1_mem_reeFixed⟩
    refine mem_commutator_of_conj_mem (x := z₂) ?_
    have h : z₂ * g₁ ^ 2 * z₂⁻¹ = ⁅z₁ * g₁ * z₁⁻¹, (z₂ * z₁) * g₀ * (z₂ * z₁)⁻¹⁆ :=
      Subtype.ext tits_R1.symm
    rw [h]
    exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)
  nonabelian := by
    set z₁ : reeFixed ReeTag.F4 K 0 := ⟨titsZ1 K, titsZ1_mem_reeFixed⟩
    set g₀ : reeFixed ReeTag.F4 K 0 := ⟨titsG0 K, titsG0_mem_reeFixed⟩
    have hg₀ : g₀ ∈ commutator (reeFixed ReeTag.F4 K 0) := by
      set z₂ : reeFixed ReeTag.F4 K 0 := ⟨titsZ2 K, titsZ2_mem_reeFixed⟩
      set g₁ : reeFixed ReeTag.F4 K 0 := ⟨titsG1 K, titsG1_mem_reeFixed⟩
      refine mem_commutator_of_conj_mem (x := z₁) ?_
      have h : z₁ * g₀ * z₁⁻¹ = ⁅(z₁ * z₂) * g₁ * (z₁ * z₂)⁻¹, g₁⁆ := Subtype.ext tits_R2.symm
      rw [h]
      exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)
    refine ⟨⁅g₀, z₁⁆, Subgroup.commutator_mem_commutator (Subgroup.mem_top _)
      (Subgroup.mem_top _), g₀, hg₀, fun h => tits_W (congrArg Subtype.val h)⟩

theorem fam_tits_simplicity
    (G : Type) [Group G] (p f : ℕ)
    (h : CFSG.Blueprint.ReeTitsModel G .Tits p f) : Nontrivial G ∧ IsSimpleGroup G := by
  obtain ⟨⟨-, -, -, hp, hf1⟩, a, hf, hmodel⟩ := h
  subst hp
  obtain ⟨K, _, _, hK, ⟨e⟩⟩ := hmodel
  have ha : a = 0 := by omega
  subst ha
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hK2 : Nat.card K = 2 := by rw [hK, hf1, pow_one]
  have hc : CharP K 2 := by
    have := Fintype.ofFinite K
    exact charP_of_card_eq_prime_pow (by rw [← Nat.card_eq_fintype_card, hK])
  have : CharP K ReeTag.F4.prime := hc
  have hQ := (titsData K hK2).isQuasisimple hK2
  have e' := e.trans (CFSG.LieType.BorelTits.derivedCentralQuotientEquiv _
    ((MulEquiv.subgroupCongr (reeFixedGroup_eq_map_reeFixed ReeTag.F4 K 0)).trans
      ((reeFixed ReeTag.F4 K 0).equivMapOfInjective _ Subtype.val_injective).symm))
  have := hQ.2.1
  have : Nontrivial G := e'.toEquiv.nontrivial
  exact ⟨inferInstance, IsSimpleGroup.isSimpleGroup_of_surjective e'.symm.toMonoidHom
    e'.symm.surjective⟩

theorem fam_ree_tits_simplicity
    (G : Type) [Group G] (t : CFSG.Assembly.LowTwoRank.StatedLieTag)
    (p f : ℕ) (h : CFSG.Blueprint.ReeTitsModel G t p f) : Nontrivial G ∧ IsSimpleGroup G := by
  cases t with
  | twistedG2 => exact fam_2g2_simplicity G p f h
  | twistedF4 => exact fam_2f4_simplicity G p f h
  | Tits => exact fam_tits_simplicity G p f h
  | _ =>
    obtain ⟨-, a, -, h'⟩ := h
    exact h'.elim

end CFSG.LieType.Simplicity
