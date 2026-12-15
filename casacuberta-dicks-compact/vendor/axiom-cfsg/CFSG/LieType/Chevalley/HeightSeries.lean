/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/HeightSeries.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyUnits
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.PositiveRootCollection
public import CFSG.LieType.Chevalley.RootIdealNormality
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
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
public import Mathlib.Data.Fintype.Card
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
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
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
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
public import Mathlib.GroupTheory.Nilpotent

public noncomputable section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley
open scoped commutatorElement

variable {τ : Tag}

theorem commutator_closure_le_of_le_normalizer {G : Type*} [Group G] {s t : Set G}
    {N G₀ : Subgroup G} (hs : Subgroup.closure s ≤ G₀) (ht : Subgroup.closure t ≤ G₀)
    (hN : G₀ ≤ Subgroup.normalizer (N : Set G)) (h : ∀ x ∈ s, ∀ y ∈ t, ⁅x, y⁆ ∈ N) :
    ⁅Subgroup.closure s, Subgroup.closure t⁆ ≤ N := by
  have conj : ∀ g ∈ G₀, ∀ n ∈ N, g * n * g⁻¹ ∈ N := fun g hg n hn =>
    (Subgroup.mem_normalizer_iff.1 (hN hg) n).1 hn
  have step1 : ∀ x ∈ s, ∀ y ∈ Subgroup.closure t, ⁅x, y⁆ ∈ N := by
    intro x hx y hy
    induction hy using Subgroup.closure_induction with
    | mem y hy => exact h x hx y hy
    | one => rw [commutatorElement_one_right]; exact N.one_mem
    | mul y₁ y₂ hy₁ hy₂ ih₁ ih₂ =>
      have : ⁅x, y₁ * y₂⁆ = ⁅x, y₁⁆ * (y₁ * ⁅x, y₂⁆ * y₁⁻¹) := by
        simp only [commutatorElement_def]; group
      rw [this]
      exact mul_mem ih₁ (conj _ (ht hy₁) _ ih₂)
    | inv y hy ih =>
      have : ⁅x, y⁻¹⁆ = y⁻¹ * ⁅x, y⁆⁻¹ * y⁻¹⁻¹ := by
        simp only [commutatorElement_def]; group
      rw [this]
      exact conj _ (inv_mem (ht hy)) _ (inv_mem ih)
  rw [Subgroup.commutator_le]
  intro x hx y hy
  induction hx using Subgroup.closure_induction generalizing y with
  | mem x hx => exact step1 x hx y hy
  | one => rw [commutatorElement_one_left]; exact N.one_mem
  | mul x₁ x₂ hx₁ hx₂ ih₁ ih₂ =>
    have : ⁅x₁ * x₂, y⁆ = (x₁ * ⁅x₂, y⁆ * x₁⁻¹) * ⁅x₁, y⁆ := by
      simp only [commutatorElement_def]; group
    rw [this]
    exact mul_mem (conj _ (hs hx₁) _ (ih₂ y hy)) (ih₁ y hy)
  | inv x hx ih =>
    have : ⁅x⁻¹, y⁆ = x⁻¹ * ⁅x, y⁆⁻¹ * x⁻¹⁻¹ := by
      simp only [commutatorElement_def]; group
    rw [this]
    exact conj _ (inv_mem (hs hx)) _ (inv_mem (ih y hy))

theorem rootSpan_eq_closure
    (R : Type*) [CommRing R] (S : Set (Fin τ.rank → ℤ)) :
    rootSpan τ R S = Subgroup.closure {g | ∃ α ∈ S, ∃ c : R, pinnedX τ R α c = g} := by
  refine le_antisymm (iSup₂_le fun α hα => Subgroup.closure_mono ?_) ((Subgroup.closure_le _).2 ?_)
  · rintro _ ⟨c, rfl⟩
    exact ⟨α, hα, c, rfl⟩
  · rintro _ ⟨α, hα, c, rfl⟩
    exact (le_iSup₂_of_le α hα le_rfl : rootSubgroup τ R α ≤ rootSpan τ R S)
      (Subgroup.subset_closure ⟨c, rfl⟩)

variable (τ)

@[expose] def maxHeight : ℤ := sSup (height '' {α : Fin τ.rank → ℤ | IsRoot τ α ∧ 0 < height α})

theorem bddAbove_height_posRoots :
    BddAbove (height '' {α : Fin τ.rank → ℤ | IsRoot τ α ∧ 0 < height α}) :=
  (((finite_setOf_isRoot τ).subset
    (t := {α : Fin τ.rank → ℤ | IsRoot τ α ∧ 0 < height α}) fun _ hα => hα.1).image _).bddAbove

variable {τ}

theorem height_le_maxHeight
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) (hpos : 0 < height α) :
    height α ≤ maxHeight τ :=
  le_csSup (bddAbove_height_posRoots τ) ⟨α, ⟨hα, hpos⟩, rfl⟩

variable (τ)

theorem one_le_maxHeight
    : 1 ≤ maxHeight τ := by
  have h := height_le_maxHeight (isRoot_single τ ⟨0, by cases τ <;> decide⟩)
    (by rw [height_single]; exact one_pos)
  rwa [height_single] at h

variable (R : Type*) [CommRing R]

@[expose] def heightSeries
    (h : ℤ) : Subgroup (Module.End R (RootModule τ R))ˣ :=
  rootSpan τ R {α | IsRoot τ α ∧ 0 < height α ∧ h ≤ height α}

variable {τ R}

theorem heightSeries_le_posUnipotent
    (h : ℤ) : heightSeries τ R h ≤ posUnipotent τ R :=
  iSup₂_le fun α hα => le_iSup₂_of_le α ⟨hα.1, hα.2.1⟩ le_rfl

theorem heightSeries_one
    : heightSeries τ R 1 = posUnipotent τ R := by
  refine le_antisymm (heightSeries_le_posUnipotent 1)
    (iSup₂_le fun α hα => le_iSup₂_of_le α ⟨hα.1, hα.2, hα.2⟩ le_rfl)

theorem heightSeries_maxHeight_add_one
    : heightSeries τ R (maxHeight τ + 1) = ⊥ :=
  iSup₂_eq_bot.2 fun α hα => absurd (height_le_maxHeight hα.1 hα.2.1) (by linarith [hα.2.2])

theorem nsmul_add_nsmul_mem_heightSet {α β : Fin τ.rank → ℤ} {h k : ℤ}
    (hα : 0 < height α ∧ h ≤ height α) (hβ : 0 < height β ∧ k ≤ height β) {a b : ℕ}
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hr : IsRoot τ (a • α + b • β)) :
    a • α + b • β ∈ {γ | IsRoot τ γ ∧ 0 < height γ ∧ h + k ≤ height γ} := by
  have ha' : (1 : ℤ) ≤ a := by exact_mod_cast ha
  have hb' : (1 : ℤ) ≤ b := by exact_mod_cast hb
  refine ⟨hr, ?_, ?_⟩ <;> rw [height_nsmul_add_nsmul] <;> nlinarith [hα.1, hβ.1]

theorem heightSeries_normal
    (R : Type) [CommRing R] (h : ℤ) :
    ((heightSeries τ R h).subgroupOf (posUnipotent τ R)).Normal := by
  refine (positive_root_ideal_normality τ R (J := {α | IsRoot τ α ∧ 0 < height α ∧ h ≤ height α})
    (S := {α | IsRoot τ α ∧ 0 < height α}) (fun γ hγ => ⟨hγ.1, hγ.2.1⟩) (fun γ hγ => hγ)
    (fun α hα β hβ a b ha hb hr => ?_)).2
  obtain ⟨hr', hp, hle⟩ := nsmul_add_nsmul_mem_heightSet (k := h) (h := 1) ⟨hα.2, hα.2⟩
    ⟨hβ.2.1, hβ.2.2⟩ ha hb hr
  exact ⟨hr', hp, by linarith⟩

theorem heightSeries_le_normalizer
    (R : Type) [CommRing R] (h : ℤ) :
    posUnipotent τ R ≤
      Subgroup.normalizer (heightSeries τ R h : Set (Module.End R (RootModule τ R))ˣ) :=
  (Subgroup.normal_subgroupOf_iff_le_normalizer (heightSeries_le_posUnipotent h)).1
    (heightSeries_normal R h)

theorem commutator_heightSeries_le
    (R : Type) [CommRing R] (h k : ℤ) :
    ⁅heightSeries τ R h, heightSeries τ R k⁆ ≤ heightSeries τ R (h + k) := by
  have e1 := rootSpan_eq_closure R {α | IsRoot τ α ∧ 0 < height α ∧ h ≤ height α}
  have e2 := rootSpan_eq_closure R {α | IsRoot τ α ∧ 0 < height α ∧ k ≤ height α}
  have hs := heightSeries_le_posUnipotent (τ := τ) (R := R) h
  have ht := heightSeries_le_posUnipotent (τ := τ) (R := R) k
  rw [heightSeries, e1] at hs ⊢
  rw [heightSeries, e2] at ht ⊢
  refine commutator_closure_le_of_le_normalizer hs ht
    (heightSeries_le_normalizer R (h + k)) ?_
  rintro _ ⟨α, hα, c, rfl⟩ _ ⟨β, hβ, d, rfl⟩
  by_cases hab : α = β
  · subst hab
    rw [commutatorElement_def, rootSubgroup_mul_comm R (Subgroup.subset_closure ⟨c, rfl⟩)
      (Subgroup.subset_closure ⟨d, rfl⟩), mul_inv_cancel_right, mul_inv_cancel]
    exact Subgroup.one_mem _
  have hmem := commutator_rootSubgroup_le R hα.1 hβ.1 hα.2.1 hβ.2.1 hab
    (Subgroup.commutator_mem_commutator (Subgroup.subset_closure ⟨c, rfl⟩)
      (Subgroup.subset_closure ⟨d, rfl⟩))
  have hle : (⨆ (γ : Fin τ.rank → ℤ) (_ : IsRoot τ γ ∧
      ∃ a b : ℕ, 1 ≤ a ∧ 1 ≤ b ∧ γ = a • α + b • β), rootSubgroup τ R γ) ≤
      heightSeries τ R (h + k) := by
    refine iSup₂_le fun γ hγ => ?_
    obtain ⟨hγr, a, b, ha, hb, rfl⟩ := hγ
    exact le_iSup₂_of_le _ (nsmul_add_nsmul_mem_heightSet ⟨hα.2.1, hα.2.2⟩ ⟨hβ.2.1, hβ.2.2⟩ ha
      hb hγr) le_rfl
  exact hle hmem

theorem lowerCentralSeries_le_heightSeries
    (R : Type) [CommRing R] (n : ℕ) :
    (posUnipotent τ R).lowerCentralSeries n ≤ heightSeries τ R (n + 1) := by
  induction n with
  | zero => simp [heightSeries_one]
  | succ n ih =>
    rw [Subgroup.lowerCentralSeries_succ]
    refine (Subgroup.commutator_mono ih (heightSeries_one (τ := τ) (R := R)).ge).trans ?_
    have := commutator_heightSeries_le (τ := τ) R (n + 1) 1
    convert this using 2
    push_cast
    ring

theorem positive_root_height_series
    (τ : Tag) (R : Type) [CommRing R] :
    heightSeries τ R 1 = posUnipotent τ R ∧
    heightSeries τ R (maxHeight τ + 1) = ⊥ ∧
    (∀ h : ℤ, 1 ≤ h → heightSeries τ R h ≤ posUnipotent τ R ∧
      ((heightSeries τ R h).subgroupOf (posUnipotent τ R)).Normal) ∧
    (∀ h k : ℤ, 1 ≤ h → 1 ≤ k →
      ⁅heightSeries τ R h, heightSeries τ R k⁆ ≤ heightSeries τ R (h + k)) ∧
    Group.IsNilpotent (posUnipotent τ R) ∧
    (Group.nilpotencyClass (posUnipotent τ R) : ℤ) ≤ maxHeight τ ∧
    ∀ [Finite R] (h : ℤ), 1 ≤ h →
      Nat.card (heightSeries τ R h) =
        Nat.card R ^ {α : Fin τ.rank → ℤ | IsRoot τ α ∧ 0 < height α ∧ h ≤ height α}.ncard := by
  have hH := one_le_maxHeight τ
  have hbot : (posUnipotent τ R).lowerCentralSeries (maxHeight τ).toNat = ⊥ := by
    refine eq_bot_iff.2 ((lowerCentralSeries_le_heightSeries R _).trans ?_)
    rw [Int.toNat_of_nonneg (by omega), heightSeries_maxHeight_add_one]
  have hnil : Group.IsNilpotent (posUnipotent τ R) :=
    (Subgroup.isNilpotent_iff_lowerCentralSeries _).2 ⟨_, hbot⟩
  have htop : (⊤ : Subgroup (posUnipotent τ R)).lowerCentralSeries (maxHeight τ).toNat = ⊥ := by
    rw [← Subgroup.map_eq_bot_iff_of_injective _ (posUnipotent τ R).subtype_injective,
      Subgroup.top_subtype_lowerCentralSeries, hbot]
  refine ⟨heightSeries_one, heightSeries_maxHeight_add_one,
    fun h _ => ⟨heightSeries_le_posUnipotent h, heightSeries_normal R h⟩,
    fun h k _ _ => commutator_heightSeries_le R h k, hnil, ?_, fun h hh => ?_⟩
  · have := (Subgroup.lowerCentralSeries_eq_bot_iff_nilpotencyClass_le).1 htop
    omega
  · set J := {α : Fin τ.rank → ℤ | IsRoot τ α ∧ 0 < height α ∧ h ≤ height α}
    have hfin : J.Finite := (finite_setOf_isRoot τ).subset fun γ hγ => hγ.1
    set s := hfin.toFinset
    let β : Fin s.card → Fin τ.rank → ℤ := fun k => (s.equivFin.symm k : Fin τ.rank → ℤ)
    have hβinj : Function.Injective β := fun k l hkl =>
      s.equivFin.symm.injective (Subtype.ext hkl)
    have hβrange : Set.range β = J := by
      ext γ
      refine ⟨fun ⟨k, hk⟩ => hk ▸ hfin.mem_toFinset.1 (s.equivFin.symm k).2,
        fun hγ => ⟨s.equivFin ⟨γ, hfin.mem_toFinset.2 hγ⟩, ?_⟩⟩
      simp [β]
    have hbij := bijOn_prod_pinnedX R (S := J) (fun γ hγ => ⟨hγ.1, hγ.2.1⟩)
      (fun α hα β' hβ' a b ha hb hr => by
        obtain ⟨hr', hp, hle⟩ := nsmul_add_nsmul_mem_heightSet ⟨hα.2.1, hα.2.2⟩
          ⟨hβ'.2.1, hβ'.2.2⟩ ha hb hr
        exact ⟨hr', hp, by linarith⟩) β hβinj hβrange
    rw [Set.ncard_eq_toFinset_card J hfin]
    calc Nat.card (heightSeries τ R h) = Nat.card (Set.univ : Set (Fin s.card → R)) :=
          (Nat.card_congr hbij.equiv).symm
      _ = Nat.card (Fin s.card → R) := Nat.card_univ
      _ = Nat.card R ^ s.card := by rw [Nat.card_fun]; simp

end CFSG.LieType.Chevalley
