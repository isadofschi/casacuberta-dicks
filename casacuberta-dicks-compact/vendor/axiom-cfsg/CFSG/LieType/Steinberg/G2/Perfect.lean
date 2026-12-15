/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/G2/Perfect.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.NativeRoots
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.RootOps.Family
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Perfect
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Datum
public import CFSG.LieType.Steinberg.Adjoint.Group
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.G2.Extras
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.Open.Defs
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
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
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
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.LieType.Steinberg.Adjoint

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Universal
  CFSG.LieType.TitsSimplicity
open scoped commutatorElement

variable
    {τ : Tag} {F : RootOperatorFamily τ} {K : Type} [Field K]

theorem commutator_torusElement_xPar_single
    (l i : Fin τ.rank) (t : Kˣ) (c : K) :
    ⁅torusElement τ K l t, xPar F (Pi.single i 1) c⁆ =
      xPar F (Pi.single i 1) ((((t ^ τ.cartan l i : Kˣ) : K) - 1) * c) := by
  have hs : ∑ j, τ.cartan l j * (simpleRoot τ i).1 j = τ.cartan l i := by
    simp [simpleRoot, Pi.single_apply]
  rw [commutatorElement_def, xPar_simple, xPar_simple, F.torusElement_mul_eltElement_mul_inv,
    eltElement_neg, ← F.eltElement_add, hs]
  congr 1
  ring

theorem rootGroup_single_le_commutator_of_torus
    {l i : Fin τ.rank} (t : Kˣ)
    (ht : ((t ^ τ.cartan l i : Kˣ) : K) ≠ 1) :
    rootGroup F K (Pi.single i 1) ≤ commutator ↥(adjointGroup τ K) := by
  intro g hg
  obtain ⟨d, rfl⟩ := (mem_rootGroup_iff (isRoot_single τ i) g).1 hg
  have hs : ((t ^ τ.cartan l i : Kˣ) : K) - 1 ≠ 0 := sub_ne_zero.2 ht
  have h := commutator_torusElement_xPar_single (F := F) l i t
    (d / (((t ^ τ.cartan l i : Kˣ) : K) - 1))
  rw [mul_div_cancel₀ _ hs] at h
  rw [← h]
  exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)

theorem zpow_eq_self_of_sq_eq_one {G : Type*} [Group G] {u : G} (hu : u ^ 2 = 1) {n : ℤ}
    (hn : Odd n) : u ^ n = u := by
  obtain ⟨k, rfl⟩ := hn
  rw [zpow_add, zpow_mul, zpow_one, zpow_ofNat, hu, one_zpow, one_mul]

theorem exists_ne_zero_ne_one_of_three_le_card (hK : 3 ≤ Nat.card K) :
    ∃ t : K, t ≠ 0 ∧ t ≠ 1 := by
  by_contra! h
  have hs : Function.Surjective fun b : Bool => if b then (1 : K) else 0 := fun t => by
    by_cases ht : t = 0
    · exact ⟨false, by simp [ht]⟩
    · exact ⟨true, by simp [h t ht]⟩
  have := Nat.card_le_card_of_surjective _ hs
  rw [Nat.card_eq_fintype_card (α := Bool), Fintype.card_bool] at this
  omega

theorem exists_odd_cartan_G2 (i : Fin (Tag.rank .G2)) : ∃ l, Odd (Tag.cartan .G2 l i) := by
  fin_cases i
  · exact ⟨⟨1, by decide⟩, -2, by decide⟩
  · exact ⟨⟨0, by decide⟩, -1, by decide⟩

theorem isIndecomposable_cartan_G2 : IsIndecomposable (Tag.cartan .G2) := by
  decide +kernel

variable (K)

theorem isPerfect_g2
    (hK : ∃ t : K, t ≠ 0 ∧ t ≠ 1) : Group.IsPerfect ↥(adjointGroup .G2 K) := by
  obtain ⟨t, ht0, ht1⟩ := hK
  refine CurtisTits.isPerfect_of_rootGroup_single_le_commutator (g2_isCTGroupDatum K)
    (fun γ _ h2 => absurd (eq_one_of_isRoot_nsmul (mem_adjDatum_roots.1 h2)) (by norm_num))
    fun i => ?_
  by_cases h2 : t ^ 2 = 1
  ·
    have hu : Units.mk0 t ht0 ^ 2 = 1 := Units.ext (by simp [h2])
    obtain ⟨l, hl⟩ := exists_odd_cartan_G2 i
    refine rootGroup_single_le_commutator_of_torus (l := l) (Units.mk0 t ht0) ?_
    rw [zpow_eq_self_of_sq_eq_one hu hl, Units.val_mk0]
    exact ht1
  ·
    refine rootGroup_single_le_commutator_of_torus (l := i) (Units.mk0 t ht0) ?_
    rw [Tag.cartan_self, zpow_ofNat, Units.val_pow_eq_pow_val, Units.val_mk0]
    exact h2

theorem nontrivial_g2
    : Nontrivial ↥(adjointGroup .G2 K) := by
  obtain ⟨x, hx⟩ := (Subgroup.ne_bot_iff_exists_ne_one).1
    (rootGroup_ne_bot (F := rootOperatorFamily .G2) (K := K) (isRoot_single .G2 ⟨0, by decide⟩))
  exact nontrivial_of_ne (x : ↥(adjointGroup .G2 K)) 1 fun h => hx (Subtype.ext h)

theorem isQuasisimple_g2
    (hK : ∃ t : K, t ≠ 0 ∧ t ≠ 1) : IsQuasisimple ↥(adjointGroup .G2 K) := by
  have := nontrivial_g2 K
  exact TitsSimplicity.isQuasisimple (g2_isCTGroupDatum K) (g2_steinbergExtras K)
    (g2_bruhatExtras K) (g2_rootGroupCommutators K) isIndecomposable_cartan_G2
    (isPerfect_g2 K hK)

theorem isPerfect_g2_of_three_le_card
    (hK : 3 ≤ Nat.card K) :
    Group.IsPerfect ↥(adjointGroup .G2 K) :=
  isPerfect_g2 K (exists_ne_zero_ne_one_of_three_le_card hK)

theorem isQuasisimple_g2_of_three_le_card
    (hK : 3 ≤ Nat.card K) :
    IsQuasisimple ↥(adjointGroup .G2 K) :=
  isQuasisimple_g2 K (exists_ne_zero_ne_one_of_three_le_card hK)

end CFSG.LieType.Steinberg.Adjoint
