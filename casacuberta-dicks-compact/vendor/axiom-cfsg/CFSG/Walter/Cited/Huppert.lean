/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Cited/Huppert.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Abelianization` → `Group.Abelianization` (Mathlib move).
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.LocalAnalysis.RankTwoShapes.AlperinFusion
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.X.ConjugationFamily
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.theorem_4_12_c
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GeneratorRank
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.Cited.HuppertAlperin
public import CFSG.Walter.Cited.HuppertBasic
public import CFSG.Walter.ReeOrder.JT.Cited
public import CFSG.Walter.ReeOrder.JT.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

public section

namespace CFSG.Walter

open scoped Pointwise commutatorElement

namespace Huppert

variable {X : Type*} [Group X] [Finite X] {p : ℕ} [hp : Fact p.Prime]

theorem exists_mem_normalizer_conj_eq (hp2 : p ≠ 2) (P : Sylow p X)
    (hmeta : CFSG.IsMetacyclic (P : Subgroup X)) {x g : X} (hx : x ∈ (P : Subgroup X))
    (hg : g⁻¹ * x * g ∈ (P : Subgroup X)) :
    ∃ c ∈ Subgroup.normalizer ((P : Subgroup X) : Set X), c⁻¹ * x * c = g⁻¹ * x * g := by
  have hP : Subgroup.zpowers x ≤ (P : Subgroup X) := Subgroup.zpowers_le.2 hx
  have hPg : (Subgroup.zpowers x).map (MulAut.conj g⁻¹).toMonoidHom ≤ (P : Subgroup X) := by
    rw [MonoidHom.map_zpowers]
    exact Subgroup.zpowers_le.2 (by simpa using hg)
  obtain ⟨c, hc, hcg⟩ := RankTwoShapes.alperin_centric_radical_fusion P hP hPg
  have hcN : c ∈ Subgroup.normalizer ((P : Subgroup X) : Set X) := by
    clear hcg
    induction hc with
    | one => exact Subgroup.one_mem _
    | step _ hQ _ hn ih =>
      rw [eq_of_isAlperinSubgroup hp2 P hmeta hQ] at hn
      exact Subgroup.mul_mem _ ih hn
  exact ⟨c, hcN, hcg x (Subgroup.mem_zpowers x)⟩

theorem exists_cyclic_of_normalizer (hp2 : p ≠ 2) (P : Sylow p X)
    (hmeta : CFSG.IsMetacyclic (P : Subgroup X)) (hnab : ¬ IsMulCommutative (P : Subgroup X)) :
    ∃ D : Subgroup X, D ≤ P ∧ IsCyclic D ∧ ∀ x ∈ (P : Subgroup X),
      ∀ c ∈ Subgroup.normalizer ((P : Subgroup X) : Set X), x⁻¹ * (c⁻¹ * x * c) ∈ D := by
  classical
  set N := Subgroup.normalizer ((P : Subgroup X) : Set X) with hNdef
  have hPp : IsPGroup p (P : Subgroup X) := P.isPGroup
  set P' : Subgroup N := (P : Subgroup X).subgroupOf N with hP'def
  have hP'n : P'.Normal := Subgroup.normal_in_normalizer
  have hP'card : Nat.card P' = Nat.card (P : Subgroup X) :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe Subgroup.le_normalizer).toEquiv
  have hP'idx : ¬ p ∣ P'.index := fun h =>
    P.not_dvd_index (h.trans (Subgroup.relIndex_dvd_index_of_le Subgroup.le_normalizer))
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hPp
  have hcop : (Nat.card P').Coprime P'.index := by
    rw [hP'card, hk]
    exact Nat.Coprime.pow_left k ((Nat.Prime.coprime_iff_not_dvd hp.out).mpr hP'idx)
  obtain ⟨S, hS⟩ := Subgroup.exists_right_complement'_of_coprime hcop
  set S' : Subgroup X := S.map N.subtype with hS'def
  have hS'N : S' ≤ N := Subgroup.map_subtype_le _
  let : MulDistribMulAction S' (P : Subgroup X) :=
    MulDistribMulAction.compHom (P : Subgroup X) (Subgroup.inclusion hS'N)
  have hsmul : ∀ (a : S') (x : (P : Subgroup X)), ((a • x : (P : Subgroup X)) : X) =
      (a : X) * x * (a : X)⁻¹ := fun _ _ => rfl
  have hS'cop : Nat.Coprime p (Nat.card S') := by
    have h1 : Nat.card S' = Nat.card S := Subgroup.card_map_of_injective N.subtype_injective
    have h2 := hS.card_mul_card
    have h3 := P'.card_mul_index
    have hpos : 0 < Nat.card P' := Nat.card_pos
    have : Nat.card S = P'.index := Nat.eq_of_mul_eq_mul_left hpos (h2.trans h3.symm)
    rw [h1, this]
    exact (Nat.Prime.coprime_iff_not_dvd hp.out).mpr hP'idx
  have : Fact (IsPGroup p (P : Subgroup X)) := ⟨hPp⟩
  set D₀ : Subgroup (P : Subgroup X) :=
    CFSG.commutatorAction S' (P : Subgroup X) ⊔ commutator (P : Subgroup X) with hD₀def
  have hD₀cyc : IsCyclic D₀ := by
    by_cases htriv : CFSG.ActsTrivially S' (P : Subgroup X)
    · have hbot : CFSG.commutatorAction S' (P : Subgroup X) = ⊥ := by
        rw [eq_bot_iff]
        refine (Subgroup.closure_le _).mpr ?_
        rintro _ ⟨a, h, -, rfl⟩
        rw [htriv a h, inv_mul_cancel]
        exact Subgroup.one_mem _
      rw [hD₀def, hbot, bot_sup_eq]
      exact isCyclic_commutator hmeta
    · obtain ⟨-, hcyc, -, -, hder⟩ := CFSG.theorem_4_12_c (R := (P : Subgroup X)) (A := S') hp2
        hS'cop hmeta hnab htriv
      have hder' : commutator (P : Subgroup X) ≤ CFSG.commutatorAction S' (P : Subgroup X) := by
        rw [← Subgroup.derivedSeries_one]
        exact hder
      rw [hD₀def, sup_eq_left.mpr hder']
      exact hcyc
  refine ⟨D₀.map (P : Subgroup X).subtype, Subgroup.map_subtype_le _,
    (D₀.equivMapOfInjective _ (P : Subgroup X).subtype_injective).isCyclic.mp hD₀cyc, ?_⟩
  intro x hx c hc
  obtain ⟨⟨⟨q, hq⟩, ⟨s, hs⟩⟩, hqs, -⟩ := (Subgroup.isComplement'_def.mp hS).existsUnique ⟨c, hc⟩
  have hqs' : (c : X) = (q : X) * (s : X) := by
    have := congrArg Subtype.val hqs
    simpa using this.symm
  have hqP : (q : X) ∈ (P : Subgroup X) := Subgroup.mem_subgroupOf.mp hq
  have hsS' : (s : X) ∈ S' := ⟨s, hs, rfl⟩
  set y : X := (q : X)⁻¹ * x * q with hydef
  have hyP : y ∈ (P : Subgroup X) :=
    (P : Subgroup X).mul_mem ((P : Subgroup X).mul_mem ((P : Subgroup X).inv_mem hqP) hx) hqP
  have hsplit : x⁻¹ * (c⁻¹ * x * c) = (x⁻¹ * y) * (y⁻¹ * ((s : X)⁻¹ * y * s)) := by
    rw [hqs', hydef]; group
  rw [hsplit]
  refine Subgroup.mul_mem _ ⟨⁅(⟨x, hx⟩ : (P : Subgroup X))⁻¹, (⟨q, hqP⟩ : (P : Subgroup X))⁻¹⁆,
    Subgroup.mem_sup_right (Subgroup.commutator_mem_commutator (Subgroup.mem_top _)
      (Subgroup.mem_top _)), ?_⟩ ⟨(⟨y, hyP⟩ : (P : Subgroup X))⁻¹ *
      ((⟨s, hsS'⟩ : S')⁻¹ • (⟨y, hyP⟩ : (P : Subgroup X))),
    Subgroup.mem_sup_left (Subgroup.subset_closure ⟨_, _, Subgroup.mem_top _, rfl⟩), ?_⟩
  · rw [Subgroup.coe_subtype, commutatorElement_def]
    simp [hydef, mul_assoc]
  · rw [Subgroup.coe_subtype, Subgroup.coe_mul, hsmul]
    simp

end Huppert

theorem huppertMetacyclicTheorem : JT.HuppertMetacyclicTheorem := by
  intro X _ _ p _ hp2 P hnab hmeta
  have hmeta' : CFSG.IsMetacyclic (P : Subgroup X) := hmeta
  obtain ⟨D, hDP, hDcyc, hD⟩ := Huppert.exists_cyclic_of_normalizer hp2 P hmeta' hnab
  have hfocal : (P : Subgroup X) ⊓ CFSG.derivedSubgroup X ≤ D := by
    rw [CFSG.sylow_inf_derivedSubgroup_eq_focalSubgroup p P, Subgroup.closure_le]
    rintro _ ⟨x, hx, y, hy, hxy, rfl⟩
    obtain ⟨g, rfl⟩ := isConj_iff.mp hxy
    obtain ⟨c, hc, hcx⟩ := Huppert.exists_mem_normalizer_conj_eq hp2 P hmeta' (g := g⁻¹) hx
      (by simpa using hy)
    have := hD x hx c hc
    rw [hcx] at this
    simpa using this
  have hDne : D ≠ P := by
    intro h
    apply hnab
    have : IsCyclic (P : Subgroup X) := h ▸ hDcyc
    exact this.isMulCommutative
  obtain ⟨x, hxP, hxD⟩ := IsConcreteLE.exists_of_lt (lt_of_le_of_ne hDP hDne)
  have hxX' : x ∉ commutator X := fun h =>
    hxD (hfocal ⟨hxP, by rw [CFSG.derivedSubgroup, Subgroup.derivedSeries_one]; exact h⟩)
  set m := (P : Subgroup X).index with hmdef
  have hm : ¬ p ∣ m := P.not_dvd_index
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp P.isPGroup
  refine ⟨(powMonoidHom m : Group.Abelianization X →* Group.Abelianization X).ker.comap Group.Abelianization.of,
    Subgroup.Normal.comap inferInstance _, ?_, ?_⟩
  · intro htop
    apply hxX'
    have h1 : (Group.Abelianization.of x) ^ m = 1 := by
      have : x ∈ (powMonoidHom m : Group.Abelianization X →* Group.Abelianization X).ker.comap
          Group.Abelianization.of := htop ▸ Subgroup.mem_top x
      exact this
    have hx1 : x ^ p ^ k = 1 := by
      rw [← hk]
      exact congrArg Subtype.val (pow_card_eq_one' (G := (P : Subgroup X)) (x := ⟨x, hxP⟩))
    have h2 : (Group.Abelianization.of x) ^ p ^ k = 1 := by rw [← map_pow, hx1, map_one]
    have hcop : Nat.Coprime m (p ^ k) :=
      (Nat.Coprime.pow_left k ((Nat.Prime.coprime_iff_not_dvd Fact.out).mpr hm)).symm
    have h3 : orderOf (Group.Abelianization.of x) = 1 :=
      Nat.eq_one_of_dvd_coprimes hcop (orderOf_dvd_of_pow_eq_one h1) (orderOf_dvd_of_pow_eq_one h2)
    rw [← Group.Abelianization.ker_of, MonoidHom.mem_ker]
    exact orderOf_eq_one_iff.mp h3
  · intro v
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective v
    refine ⟨k, ?_⟩
    rw [← QuotientGroup.mk_pow, QuotientGroup.eq_one_iff]
    change (Group.Abelianization.of (g ^ p ^ k)) ^ m = 1
    rw [map_pow, ← pow_mul, ← hk, hmdef, Subgroup.card_mul_index, ← map_pow, pow_card_eq_one',
      map_one]

end CFSG.Walter
