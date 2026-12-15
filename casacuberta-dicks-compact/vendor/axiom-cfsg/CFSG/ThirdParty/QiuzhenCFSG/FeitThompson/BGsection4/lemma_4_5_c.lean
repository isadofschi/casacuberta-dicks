/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection4/lemma_4_5_c.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CriticalSubgroupLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.lemma_4_5_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.NormalSubgroups
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Utils
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms.Finite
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
public import Mathlib.Tactic.TypeStar


namespace CFSG
end CFSG
open CFSG

open scoped commutatorElement

section Main

public theorem CFSG.lemma_4_5_c {R : Type*} [Group R] [Finite R] {p : ℕ} [Fact p.Prime]
    (hpodd : p ≠ 2) [Fact (IsPGroup p R)] (hncyc : ¬ IsCyclic R) :
    ¬ IsCyclic (omega₁ (G := ↥(Subgroup.upperCentralSeries R 2)) (p := p)) ∧
      Monoid.exponent ↥(omega₁ (G := ↥(Subgroup.upperCentralSeries R 2)) (p := p)) = p := by
  classical
  let Z2 : Subgroup R := Subgroup.upperCentralSeries R 2
  let Ω : Subgroup Z2 := omega₁ (G := ↥Z2) (p := p)
  obtain ⟨A, hA_normal, hAcard, hAelem⟩ := lemma_4_5_a (R := R) (p := p) hpodd hncyc
  let : A.Normal := hA_normal
  have hp_one_lt : 1 < p := (Fact.out : Nat.Prime p).one_lt
  have hA_not_cyclic : ¬ IsCyclic A := by
    intro hAcyc
    have hAexp_dvd : Nat.card A ∣ p := by
      simpa [hAcyc.exponent_eq_card] using (IsElementaryAbelian.exponent_dvd_p p A)
    have hp_lt_sq : p < p ^ 2 := pow_two_gt_prime
    have hp_sq_not_dvd : ¬ p ^ 2 ∣ p :=
      Nat.not_dvd_of_pos_of_lt (Fact.out : Nat.Prime p).pos hp_lt_sq
    exact hp_sq_not_dvd (by simpa [hAcard] using hAexp_dvd)
  have hA_nontrivial : Nontrivial A :=
    Finite.one_lt_card_iff_nontrivial.mp (hAcard ▸ one_lt_pow₀ hp_one_lt two_ne_zero)
  obtain ⟨Z, hZ_normal, hZ_le_A, hZcard_pow⟩ :=
    exists_normal_subgroup_card_pow_of_normal (G := R) (p := p) (N := A) hA_normal hAcard 1
      (by decide : 1 ≤ 2)
  have hZcard : Nat.card Z = p := by
    simpa using hZcard_pow
  let : Z.Normal := hZ_normal
  have hZ_le_center : Z ≤ Subgroup.center R :=
    normal_subgroup_card_eq_prime_le_center (G := R) (p := p) (N := Z) hZcard
  let q : R →* R ⧸ Z := QuotientGroup.mk' Z
  let Abar : Subgroup (R ⧸ Z) := A.map q
  have hAbar_normal : Abar.Normal := by
    simpa [Abar, q] using (QuotientGroup.map_normal Z A)
  let : Abar.Normal := hAbar_normal
  let qA : A →* Abar := q.subgroupMap A
  have hqA_surj : Function.Surjective qA := MonoidHom.subgroupMap_surjective q A
  have hqA_range_top : qA.range = ⊤ := by
    ext y
    constructor
    · intro _hy
      simp
    · intro _hy
      rcases hqA_surj y with ⟨x, rfl⟩
      exact ⟨x, rfl⟩
  have hAquot_card : Nat.card (A ⧸ qA.ker) = Nat.card Abar := by
    have hcard := Nat.card_congr (QuotientGroup.quotientKerEquivRange qA).toEquiv
    simpa [hqA_range_top, Abar] using hcard
  let ZA : Subgroup A := Z.subgroupOf A
  have hqA_ker : qA.ker = ZA := by
    simpa [qA, ZA, q, QuotientGroup.ker_mk'] using (Subgroup.ker_subgroupMap (f := q) (H := A))
  have hZA_card : Nat.card ZA = p := by
    calc
      Nat.card ZA = Nat.card Z := natCard_subgroupOf_eq _ _ hZ_le_A
      _ = p := hZcard
  have hA_card_expr : Nat.card A = Nat.card (A ⧸ qA.ker) * Nat.card qA.ker := by
    simpa using (Subgroup.card_eq_card_quotient_mul_card_subgroup (s := qA.ker))
  have hAbar_card : Nat.card Abar = p := by
    have htmp : p ^ 2 = Nat.card Abar * p := by
      calc
        p ^ 2 = Nat.card A := hAcard.symm
        _ = Nat.card (A ⧸ qA.ker) * Nat.card qA.ker := hA_card_expr
        _ = Nat.card Abar * Nat.card qA.ker := by rw [hAquot_card]
        _ = Nat.card Abar * p := by rw [hqA_ker, hZA_card]
    have hmul : p * Nat.card Abar = p * p := by
      simpa [pow_two, mul_assoc, mul_left_comm, mul_comm] using htmp.symm
    exact Nat.eq_of_mul_eq_mul_left (Fact.out : Nat.Prime p).pos hmul
  let : Fact (IsPGroup p (R ⧸ Z)) := ⟨(Fact.out : IsPGroup p R).to_quotient Z⟩
  have hAbar_le_center : Abar ≤ Subgroup.center (R ⧸ Z) :=
    normal_subgroup_card_eq_prime_le_center (G := R ⧸ Z) (p := p) (N := Abar) hAbar_card
  have hA_le_Z2 : A ≤ Z2 := by
    intro a ha
    refine (Subgroup.mem_upperCentralSeries_succ_iff (G := R) (n := 1) (x := a)).2 ?_
    intro r
    have haq : q a ∈ Abar := Subgroup.mem_map.mpr ⟨a, ha, rfl⟩
    have hqa_center : q a ∈ Subgroup.center (R ⧸ Z) := hAbar_le_center haq
    have hcomm_mem_Z : ⁅a, r⁆ ∈ Z := by
      apply (QuotientGroup.eq_one_iff (N := Z) (x := ⁅a, r⁆)).1
      have hcomm_eq_one : ⁅q a, q r⁆ = 1 := by
        exact (commutatorElement_eq_one_iff_mul_comm).2
          ((Subgroup.mem_center_iff.mp hqa_center) (q r)).symm
      calc
        q ⁅a, r⁆ = ⁅q a, q r⁆ := by simp [q, commutatorElement_def, MonoidHom.map_mul]
        _ = 1 := hcomm_eq_one
    simpa [Subgroup.upperCentralSeries_one] using hZ_le_center hcomm_mem_Z
  let A2 : Subgroup Z2 := A.subgroupOf Z2
  have hA2_card : Nat.card A2 = p ^ 2 := by
    calc
      Nat.card A2 = Nat.card A := natCard_subgroupOf_eq _ _ hA_le_Z2
      _ = p ^ 2 := hAcard
  have hA2_le_Ω : A2 ≤ Ω := by
    intro a ha
    change a ∈ Subgroup.closure {x : Z2 | x ^ (p ^ 1) = 1}
    refine Subgroup.subset_closure ?_
    have haA : (a : R) ∈ A := ha
    have ha_pow : (a : R) ^ p = 1 := elemPow_eq_one_of_isElementaryAbelian (a : R) haA
    apply Subtype.ext
    simpa [pow_one] using ha_pow
  have hA2_not_cyclic : ¬ IsCyclic A2 := by
    intro hA2cyc
    have hAcyc : IsCyclic A := (Subgroup.subgroupOfEquivOfLe hA_le_Z2).isCyclic.mp hA2cyc
    exact hA_not_cyclic hAcyc
  have hΩ_not_cyclic : ¬ IsCyclic Ω := by
    intro hΩcyc
    let : IsCyclic Ω := hΩcyc
    have hA2cyc : IsCyclic A2 := Subgroup.isCyclic_of_le hA2_le_Ω
    exact hA2_not_cyclic hA2cyc
  have hΩ_exp_dvd : Monoid.exponent Ω ∣ p := by
    refine Monoid.exponent_dvd_iff_forall_pow_eq_one.2 ?_
    intro x
    apply Subtype.ext
    apply Subtype.ext
    simpa using
      (pth_pow_eq_one_of_mem_omega₁_upperCentralSeries_two (G := R) (p := p) hpodd x.property)
  have hA2_card_gt_one : 1 < Nat.card A2 := by
    rw [hA2_card]
    exact one_lt_pow₀ hp_one_lt two_ne_zero
  have hΩ_card_gt_one : 1 < Nat.card Ω := lt_of_lt_of_le hA2_card_gt_one (Subgroup.card_le_of_le hA2_le_Ω)
  have hΩ_nontrivial : Nontrivial Ω := Finite.one_lt_card_iff_nontrivial.mp hΩ_card_gt_one
  let : Nontrivial Ω := hΩ_nontrivial
  have hZ2_p : IsPGroup p Z2 := (Fact.out : IsPGroup p R).to_subgroup Z2
  have hΩ_p : IsPGroup p Ω := hZ2_p.to_subgroup Ω
  obtain ⟨n, hn, hΩ_card⟩ := hΩ_p.nontrivial_iff_card.mp hΩ_nontrivial
  have hp_dvd_cardΩ : p ∣ Nat.card Ω := by
    rw [hΩ_card]
    exact dvd_pow_self p (Nat.ne_of_gt hn)
  let : Fintype Ω := Fintype.ofFinite Ω
  have hp_dvd_cardΩ_f : p ∣ Fintype.card Ω := by
    simpa [Nat.card_eq_fintype_card] using hp_dvd_cardΩ
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card (G := Ω) p hp_dvd_cardΩ_f
  have hp_dvd_expΩ : p ∣ Monoid.exponent Ω := by
    simpa [hx] using (Monoid.order_dvd_exponent x)
  exact ⟨hΩ_not_cyclic, Nat.dvd_antisymm hΩ_exp_dvd hp_dvd_expΩ⟩


end Main
