/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/TwistedD4/Datum.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.NativeHolds
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Adjoint.Datum
public import CFSG.LieType.Steinberg.Adjoint.Group
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Torus
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Extras
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RankOne
public import CFSG.LieType.Steinberg.Minuscule.Unipotent
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.TwistedD4.Defs
public import CFSG.LieType.Steinberg.TwistedD4.Fixed
public import CFSG.LieType.Steinberg.TwistedD4.Local
public import CFSG.LieType.Steinberg.TwistedD4.RankOne
public import CFSG.LieType.Steinberg.TwistedD4.Roots
public import CFSG.LieType.Steinberg.TwistedD4.Unipotent
public import CFSG.LieType.Steinberg.TwistedD4.Weyl
public import CFSG.LieType.Steinberg.TwistedE6.Defs
public import CFSG.LieType.Steinberg.TwistedE6.Local
public import CFSG.LieType.Steinberg.TwistedE6.Roots
public import CFSG.LieType.Steinberg.TwistedE6.Unipotent
public import CFSG.LieType.Steinberg.TwistedE6.Weyl
public import CFSG.LieType.Universal.RootData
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
public import Mathlib.Data.Set.Finite.Basic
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
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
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

namespace CFSG.LieType.Steinberg.TwistedD4

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg
open CFSG.LieType.Steinberg.Adjoint CFSG.LieType.CurtisTits CFSG.LieType.RootSystem
open CFSG.LieType.Universal

variable {K : Type} [Field K] (σ : K →+* K)

theorem isRoot_of_mem_twistedDatum_roots
    {β : Fin (Tag.rank .G2) → ℤ}
    (hβ : β ∈ (twistedDatum σ).roots) : IsRoot .G2 β := by
  rw [twistedDatum_roots] at hβ
  exact hβ

theorem twisted_setOf_pos_eq :
    {γ | γ ∈ (twistedDatum σ).roots ∧ 0 < ht γ} =
      {γ : Fin (Tag.rank .G2) → ℤ | IsRoot .G2 γ ∧ 0 < ht γ} := by
  rw [twistedDatum_roots]
  rfl

theorem twisted_setOf_neg_eq :
    {γ | γ ∈ (twistedDatum σ).roots ∧ ht γ < 0} =
      {γ : Fin (Tag.rank .G2) → ℤ | IsRoot .G2 γ ∧ ht γ < 0} := by
  rw [twistedDatum_roots]
  rfl

variable {σ} (hσ : ∀ c, σ (σ (σ c)) = c)
include hσ

theorem twistedRootGroup_ne_bot
    {β : Fin (Tag.rank .G2) → ℤ} (hβ : IsRoot .G2 β) :
    twistedRootGroup σ β ≠ ⊥ := by
  obtain ⟨α, hα, hp⟩ := exists_proj_eq hβ
  rw [Ne, Subgroup.eq_bot_iff_forall]
  intro hbot
  by_cases hfix : rho α = α
  · have h := xPar_mem_of_fixed hσ hα hfix (c := 1) (map_one σ)
    rw [hp] at h
    have h1 := hbot ⟨_, twistedRootSubgroupD4_le_twistedGroup σ hβ h⟩ h
    have h2 : xPar (rootOperatorFamily d4) α (1 : K) = xPar (rootOperatorFamily d4) α 0 := by
      rw [xPar_zero]
      exact congrArg Subtype.val h1
    exact one_ne_zero (xPar_injective hα h2)
  · have h := xOrbit_mem hσ hα hfix (1 : K)
    rw [hp] at h
    have h1 := hbot ⟨_, twistedRootSubgroupD4_le_twistedGroup σ hβ h⟩ h
    have h2 : xOrbit σ α (1 : K) = xOrbit σ α 0 := by
      rw [xOrbit_zero]
      exact congrArg Subtype.val h1
    exact one_ne_zero (xOrbit_injective σ hα hfix h2)

theorem bruhat_twisted
    (i : Fin (Tag.rank .G2)) {g : twistedGroup σ}
    (hg : g ∈ rankOne (twistedRootGroup σ) i) :
    (∃ h ∈ hHat σ i, ∃ u ∈ twistedRootGroup σ (Pi.single i 1), g = h * u) ∨
      ∃ u ∈ twistedRootGroup σ (Pi.single i 1), ∃ h ∈ hHat σ i,
        ∃ v ∈ twistedRootGroup σ (Pi.single i 1), g = u * nHat σ i * h * v := by
  match i with
  | ⟨0, _⟩ => exact bruhat_long hσ hg
  | ⟨1, _⟩ => exact bruhat_short hσ hg

theorem eq_one_of_mem_normalizer_twisted
    (i : Fin (Tag.rank .G2)) {u : twistedGroup σ}
    (hu : u ∈ twistedRootGroup σ (Pi.single i 1))
    (hn : u ∈ Subgroup.normalizer
      (twistedRootGroup σ (-Pi.single i 1) : Set (twistedGroup σ))) : u = 1 := by
  match i with
  | ⟨0, _⟩ => exact eq_one_of_mem_normalizer_long hσ hu hn
  | ⟨1, _⟩ => exact eq_one_of_mem_normalizer_short hσ hu hn

variable (σ) in
theorem twistedDatum_isCTGroupDatum :
    IsCTGroupDatum (coxeterMatrix (twistedDatum σ).isFiniteType).toCoxeterSystem
      (weylAction (twistedDatum σ).isFiniteType) (twistedDatum σ).roots
      (twistedDatum σ).rootGroup (nHat σ) (hHat σ) where
  n_mem i := nHat_mem_rankOne σ i
  conj_mem i β hβ x hx := by
    have e : weylAction (twistedDatum σ).isFiniteType
        ((coxeterMatrix (twistedDatum σ).isFiniteType).toCoxeterSystem.simple i) β =
          reflect .G2 i β :=
      weylAction_simple_eq_reflect (isFiniteType_cartan .G2) i β
    rw [e]
    exact nHat_conj_mem σ i (isRoot_of_mem_twistedDatum_roots σ hβ) hx
  braid i j := nHat_braidWord σ i j
  H_le i := hHat_le_rankOne hσ i
  sq_mem i := nHat_sq_mem σ i
  H_conj_mem l β hβ h hh x hx :=
    hHat_conj_mem σ l (isRoot_of_mem_twistedDatum_roots σ hβ) hh hx
  conj_H_mem j l h hh := nHat_conj_hHat_mem σ hσ j l hh
  le_rankOne i β hβ hsupp := by
    rcases eq_single_or_neg_of_support (isRoot_of_mem_twistedDatum_roots σ hβ) hsupp with
      rfl | rfl
    · exact le_sup_left
    · exact le_sup_right
  iSup_eq_top := iSup_twistedDatum_rootGroup σ

variable (σ) in
theorem twistedDatum_steinbergExtras
    : SteinbergExtras (twistedDatum σ) (nHat σ) (hHat σ) where
  ne_bot β hβ := twistedRootGroup_ne_bot hσ (isRoot_of_mem_twistedDatum_roots σ hβ)
  two_smul_le β _ h2 :=
    absurd (eq_one_of_isRoot_nsmul (isRoot_of_mem_twistedDatum_roots σ h2)) (by norm_num)
  commutator_mem := commutator_mem_twistedDatum
  prodInjective_pos L hnd hmem hsort :=
    prodInjective_twisted σ 1 L hnd
      (fun β hβ => ⟨isRoot_of_mem_twistedDatum_roots σ ((hmem β).1 hβ).1, by
        rw [one_mul]; exact ((hmem β).1 hβ).2.1⟩)
      (hsort.imp fun h => by rwa [one_mul, one_mul])
  prodInjective_neg L hnd hmem hsort :=
    prodInjective_twisted σ (-1) L hnd
      (fun β hβ => ⟨isRoot_of_mem_twistedDatum_roots σ ((hmem β).1 hβ).1, by
        rw [neg_one_mul]; exact neg_pos.2 ((hmem β).1 hβ).2.1⟩)
      (hsort.imp fun h => by rw [neg_one_mul, neg_one_mul]; exact neg_le_neg h)
  posPart_inf_negPart := by
    rw [twisted_setOf_pos_eq, twisted_setOf_neg_eq]
    exact posPart_inf_negPart_twisted σ
  rankOne_bruhat i g hg := bruhat_twisted hσ i hg
  eq_one_of_mem_normalizer i u hu hn := eq_one_of_mem_normalizer_twisted hσ i hu hn
  torus_commute i j h hh h' hh' := hHat_commute σ hh hh'
  torus_iSupIndep := hHat_iSupIndep σ hσ
  torus_inf_posPart := by
    rw [twisted_setOf_pos_eq]
    exact torus_inf_posPart_twisted σ

end CFSG.LieType.Steinberg.TwistedD4
