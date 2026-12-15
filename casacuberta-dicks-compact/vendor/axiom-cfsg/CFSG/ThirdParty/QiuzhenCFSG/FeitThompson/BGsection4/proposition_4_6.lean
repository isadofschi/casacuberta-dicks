/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection4/proposition_4_6.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.lemma_4_5_c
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.NormalSubgroups
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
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

section Main

public theorem CFSG.proposition_4_6 {R : Type*} [Group R] [Finite R] {p : ℕ} [Fact p.Prime]
    (hpodd : p ≠ 2) [Fact (IsPGroup p R)] (S : Subgroup R) [S.Normal]
    (hSncyc : ¬ IsCyclic S) :
    ∃ A : Subgroup R, A.Normal ∧ A ≤ S ∧ Nat.card A = p ^ 2 ∧ IsElementaryAbelian p A := by
  classical
  let : Fact (IsPGroup p S) := ⟨(Fact.out : IsPGroup p R).to_subgroup S⟩
  let Z2S : Subgroup S := Subgroup.upperCentralSeries S 2
  let Ω : Subgroup Z2S := omega₁ (G := ↥Z2S) (p := p)
  have hΩ_noncyc : ¬ IsCyclic Ω := (lemma_4_5_c (R := ↥S) (p := p) hpodd hSncyc).1
  have hΩ_nontrivial : Nontrivial Ω := Nontrivial.of_not_isCyclic hΩ_noncyc
  have hZ2S_p : IsPGroup p Z2S := (Fact.out : IsPGroup p S).to_subgroup Z2S
  have hΩ_p : IsPGroup p Ω := hZ2S_p.to_subgroup Ω
  obtain ⟨n, hn_pos, hΩ_card⟩ := hΩ_p.nontrivial_iff_card.mp hΩ_nontrivial
  have hn_ne_one : n ≠ 1 := by
    intro hn1
    have hΩ_card_p : Nat.card Ω = p := by
      simpa [hn1] using hΩ_card
    exact hΩ_noncyc (isCyclic_of_prime_card hΩ_card_p)
  have htwo_le_n : 2 ≤ n := by
    have h1lt : 1 < n := lt_of_le_of_ne (Nat.succ_le_of_lt hn_pos) hn_ne_one.symm
    exact Nat.succ_le_of_lt h1lt
  let K : Subgroup S := z2OmegaCandidate (G := ↥S) p
  have hK_char : K.Characteristic := by
    simpa [K] using z2OmegaCandidate_characteristic (G := ↥S) p
  let Kbar : Subgroup R := K.map S.subtype
  have hKbar_normal : Kbar.Normal := by
    let : K.Characteristic := hK_char
    dsimp [Kbar]
    exact ConjAct.normal_of_characteristic_of_normal
  let : Kbar.Normal := hKbar_normal
  have hK_card : Nat.card K = p ^ n := by
    calc
      Nat.card K = Nat.card Ω := by
        dsimp [K, z2OmegaCandidate, Ω, Z2S]
        exact Subgroup.card_map_of_injective (K := Ω) (f := Z2S.subtype) Subtype.coe_injective
      _ = p ^ n := hΩ_card
  have hKbar_card : Nat.card Kbar = p ^ n := by
    calc
      Nat.card Kbar = Nat.card K := Subgroup.card_map_of_injective (K := K) (f := S.subtype) Subtype.coe_injective
      _ = p ^ n := hK_card
  have hKbar_le_S : Kbar ≤ S := by
    intro x hx
    rcases Subgroup.mem_map.mp hx with ⟨y, hy, rfl⟩
    exact y.property
  obtain ⟨A, hA_normal, hA_le_Kbar, hAcard⟩ :=
    exists_normal_subgroup_card_pow_of_normal (G := R) (p := p) (N := Kbar) hKbar_normal hKbar_card 2 htwo_le_n
  have hA_le_S : A ≤ S := hA_le_Kbar.trans hKbar_le_S
  have hKexp_dvd : Monoid.exponent K ∣ p := by
    simpa [K] using z2OmegaCandidate_exponent_dvd_p_of_odd (G := ↥S) (p := p) hpodd
  have hApow : ∀ a : A, a ^ p = 1 := by
    intro a
    apply Subtype.ext
    have haKbar : (a : R) ∈ Kbar := hA_le_Kbar a.property
    rcases Subgroup.mem_map.mp haKbar with ⟨z, hzK, hza⟩
    have hz_powK : (⟨z, hzK⟩ : K) ^ p = 1 :=
      Monoid.exponent_dvd_iff_forall_pow_eq_one.mp hKexp_dvd ⟨z, hzK⟩
    have hz_pow : (((z : S) : R) ^ p = 1) := by
      simpa using congrArg (fun t : K => (((t : K) : S) : R)) hz_powK
    have hza' : (((z : S) : R)) = (a : R) := hza
    simpa [hza'] using hz_pow
  refine ⟨A, hA_normal, hA_le_S, hAcard, ?_⟩
  exact isElementaryAbelian_of_card_eq_p_sq_of_forall_pow_eq_one (S := A) (p := p) hAcard hApow


end Main
