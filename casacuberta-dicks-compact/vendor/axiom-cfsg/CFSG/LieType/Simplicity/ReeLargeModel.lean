/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Simplicity/ReeLargeModel.lean`.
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
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.DerivedQuotient
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.Native
public import CFSG.LieType.Chevalley.NativeHolds
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ReeHolds
public import CFSG.LieType.Ree.ReePerfect
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.RelWeylRee
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Simplicity.ReeCells
public import CFSG.LieType.Simplicity.ReeLarge
public import CFSG.LieType.Simplicity.ReeSmall
public import CFSG.LieType.Simplicity.Torus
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

section Generation

variable {t : ReeTag} {K : Type} [Field K] [Finite K] [CharP K t.prime] (a : ℕ)

theorem normalClosure_sup_reeTorusPart_eq_top :
    Subgroup.normalClosure (reeUnipPart t K a : Set (reeFixed t K a)) ⊔ reeTorusPart t K a = ⊤ := by
  set R := Subgroup.normalClosure (reeUnipPart t K a : Set (reeFixed t K a))
  have hB : reeBorelPart t K a ≤ R ⊔ reeTorusPart t K a := by
    intro b hb
    obtain ⟨s, hs, c, hc, rfl⟩ := exists_mul_of_mem_reeBorelPart a hb
    exact mul_mem (Subgroup.mem_sup_left (Subgroup.subset_normalClosure hs))
      (Subgroup.mem_sup_right hc)
  refine eq_top_of_reeBorelPart_le hB fun i => ?_
  obtain ⟨u, hu, huF, b₁, hb₁, hb₁F, b₂, hb₂, hb₂F, h⟩ := exists_nrep_blockElt_eq t K a i
  set r := nrepFixed t K a (reeOrbitWord_mem t i)
  have e : r = ⟨b₁, hb₁F⟩ * (r * ⟨u, huF⟩ * r⁻¹) * ⟨b₂, hb₂F⟩ := Subtype.ext h
  have huS : (⟨u, huF⟩ : reeFixed t K a) ∈ reeUnipPart t K a := hu
  rw [e]
  exact mul_mem (mul_mem (hB hb₁) (Subgroup.mem_sup_left
    (Subgroup.normalClosure_normal.conj_mem _ (Subgroup.subset_normalClosure huS) r))) (hB hb₂)

theorem isSolvable_reeBorelPart :
    Group.IsSolvable (reeBorelPart t K a) := by
  have : Group.IsSolvable (nativeData t.tag K).B := isSolvable_B t.prime
  let f : reeBorelPart t K a →* (nativeData t.tag K).B :=
    MonoidHom.codRestrict ((reeFixed t K a).subtype.comp (reeBorelPart t K a).subtype) _
      fun x => x.2
  refine Group.isSolvable_of_isSolvable_injective (f := f) fun x y h => ?_
  exact Subtype.ext (Subtype.ext (congrArg (fun z : (nativeData t.tag K).B =>
    (z : adjointGroup t.tag K)) h))

theorem nontrivial_reeFixed :
    Nontrivial (reeFixed t K a) := by
  obtain ⟨u, -, hu1⟩ := (Subgroup.bot_or_exists_ne_one _).resolve_left
    (reeUnipPart_ne_bot (t := t) (K := K) a)
  exact ⟨⟨u, 1, hu1⟩⟩

theorem not_normalClosure_le_reeBorelPart :
    ¬ Subgroup.normalClosure (reeUnipPart t K a : Set (reeFixed t K a)) ≤ reeBorelPart t K a := by
  intro h
  obtain ⟨u, hu, hu1⟩ := (Subgroup.bot_or_exists_ne_one _).resolve_left
    (reeUnipPart_ne_bot (t := t) (K := K) a)
  have hn := h (Subgroup.normalClosure_normal.conj_mem u (Subgroup.subset_normalClosure hu)
    (reeLongRep t K a))
  exact hu1 (Subtype.ext (eq_one_of_nrep_longWord_conj_mem_B hu hn))

end Generation

section F4

variable {K : Type} [Field K] [Finite K] [CharP K ReeTag.F4.prime] (a : ℕ)

theorem reeTorusPart_le_commutator_F4
    (hK : Nat.card K = ReeTag.F4.prime ^ (2 * a + 1)) :
    reeTorusPart ReeTag.F4 K a ≤ commutator (reeFixed ReeTag.F4 K a) := by
  intro h hh
  set n := reeLongRep ReeTag.F4 K a
  have hinv : n * h * n⁻¹ = h⁻¹ := Subtype.ext (nrep_conj_of_mem_H
    (fun α => congrArg Subtype.val (wordProd_longWord_smul ReeTag.F4 α)) hh)
  have h2 : h⁻¹ * h⁻¹ ∈ commutator (reeFixed ReeTag.F4 K a) := by
    have := Subgroup.commutator_mem_commutator (Subgroup.mem_top n) (Subgroup.mem_top h)
    rwa [commutatorElement_def, hinv] at this
  have hsq : h * h ∈ commutator (reeFixed ReeTag.F4 K a) := by
    have := inv_mem h2
    rwa [mul_inv_rev, inv_inv] at this
  have hpow : h ^ (Nat.card K - 1) = 1 :=
    Subtype.ext (by simpa using (nativeRootSubgroups ReeTag.F4.tag K).pow_card_sub_one_eq_one hh)
  have hq : h = (h * h) ^ (2 ^ (2 * a)) := by
    rw [← sq, ← pow_mul]
    have e : 2 * 2 ^ (2 * a) = Nat.card K := by
      rw [hK]
      change 2 * 2 ^ (2 * a) = 2 ^ (2 * a + 1)
      ring
    rw [e]
    calc h = h ^ (Nat.card K - 1) * h := by rw [hpow, one_mul]
      _ = h ^ Nat.card K := by rw [← pow_succ, Nat.sub_add_cancel Nat.card_pos]
  rw [hq]
  exact pow_mem hsq _

theorem commutator_reeFixed_F4
    (ha : 1 ≤ a) (hK : Nat.card K = ReeTag.F4.prime ^ (2 * a + 1)) :
    commutator (reeFixed ReeTag.F4 K a) = ⊤ := by
  rw [eq_top_iff, ← normalClosure_sup_reeTorusPart_eq_top (t := ReeTag.F4) (K := K) a]
  exact sup_le (Subgroup.normalClosure_le_normal (reeUnipPart_le_commutator a ha hK))
    (reeTorusPart_le_commutator_F4 a hK)

theorem isSimpleGroup_quotient_center_reeFixed_F4
    (ha : 1 ≤ a)
    (hK : Nat.card K = ReeTag.F4.prime ^ (2 * a + 1)) :
    IsSimpleGroup (reeFixed ReeTag.F4 K a ⧸ Subgroup.center (reeFixed ReeTag.F4 K a)) := by
  have hperf : Group.IsPerfect (reeFixed ReeTag.F4 K a) := ⟨commutator_reeFixed_F4 a ha hK⟩
  have := nontrivial_reeFixed (t := ReeTag.F4) (K := K) a
  have hB := isSolvable_reeBorelPart (t := ReeTag.F4) (K := K) a
  have hgen : Subgroup.normalClosure (reeUnipPart ReeTag.F4 K a : Set (reeFixed ReeTag.F4 K a)) =
      ⊤ := CFSG.LieType.TitsSimplicity.eq_top_of_sup_eq_top hperf hB
    (sup_reeBorelPart_eq_top_F4 _ (not_normalClosure_le_reeBorelPart a))
  refine CFSG.LieType.TitsSimplicity.isSimpleGroup_quotient_center_of_forall hperf
    fun M hM => ?_
  by_cases hMB : M ≤ reeBorelPart ReeTag.F4 K a
  · exact .inl (le_center_of_le_reeBorelPart hgen M hMB)
  · exact .inr (CFSG.LieType.TitsSimplicity.eq_top_of_sup_eq_top hperf hB
      (sup_reeBorelPart_eq_top_F4 M hMB))

end F4

theorem fam_2f4_simplicity
    (G : Type) [Group G] (p f : ℕ)
    (h : CFSG.Blueprint.ReeTitsModel G .twistedF4 p f) : Nontrivial G ∧ IsSimpleGroup G := by
  obtain ⟨hadm, a, hf, hmodel⟩ := h
  obtain ⟨-, -, -, hp, -, h3⟩ := hadm
  subst hp
  obtain ⟨K, _, _, hK, ⟨e⟩⟩ := hmodel
  have : Fact (Nat.Prime 2) := ⟨by decide⟩
  have hc : CharP K 2 := by
    have := Fintype.ofFinite K
    exact charP_of_card_eq_prime_pow (by rw [← Nat.card_eq_fintype_card, hK])
  have : CharP K ReeTag.F4.prime := hc
  have hK' : Nat.card K = ReeTag.F4.prime ^ (2 * a + 1) := by
    rw [hK, hf]
    rfl
  have ha : 1 ≤ a := by omega
  have hperf := commutator_reeFixed_F4 a ha hK'
  have hs := isSimpleGroup_quotient_center_reeFixed_F4 a ha hK'
  let eΓ : commutator (reeFixed ReeTag.F4 K a) ≃* reeFixed ReeTag.F4 K a :=
    (MulEquiv.subgroupCongr hperf).trans Subgroup.topEquiv
  have e' := (e.trans (CFSG.LieType.BorelTits.derivedCentralQuotientEquiv _
    ((MulEquiv.subgroupCongr (reeFixedGroup_eq_map_reeFixed ReeTag.F4 K a)).trans
      ((reeFixed ReeTag.F4 K a).equivMapOfInjective _ Subtype.val_injective).symm))).trans
    (QuotientGroup.congr _ _ eΓ (Subgroup.map_center_eq _))
  have : Nontrivial G := e'.toEquiv.nontrivial
  exact ⟨inferInstance, IsSimpleGroup.isSimpleGroup_of_surjective e'.symm.toMonoidHom
    e'.symm.surjective⟩

end CFSG.LieType.Simplicity
