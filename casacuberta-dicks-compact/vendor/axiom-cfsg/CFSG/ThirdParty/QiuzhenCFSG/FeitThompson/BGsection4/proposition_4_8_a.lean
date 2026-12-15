/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection4/proposition_4_8_a.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.gorenstein_5_4_15
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GeneratorRank
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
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
/-! # Proposition 4.8(a) from BG Section 4 -/

section Main

open scoped FixedPoints

public theorem CFSG.proposition_4_8_a {R : Type*} [Group R] [Finite R] {p : ℕ} [Fact p.Prime]
    [Fact (IsPGroup p R)] (hrank : groupRank R ≤ 2) (hexp : Monoid.exponent R = p) :
    Nat.card R ≤ p ^ 3 := by
  classical
  obtain ⟨A, hAnorm, hAcomm, hAmax⟩ := exists_maximal_normal_abelian_subgroup_local' (G := R)
  let : A.Normal := hAnorm
  have hAcent_le : Subgroup.centralizer (A : Set R) ≤ A :=
    maximal_normal_abelian_selfCentralizing_local (G := R) (p := p) A hAnorm hAcomm hAmax
  have hA_le_cent : A ≤ Subgroup.centralizer (A : Set R) :=
    (Subgroup.le_centralizer_iff_isMulCommutative (K := A)).2 hAcomm
  have hAself : Subgroup.centralizer (A : Set R) = A := le_antisymm hAcent_le hA_le_cent
  have hAq : IsPGroup p A := (Fact.out : IsPGroup p R).to_subgroup A
  have hArank : generatorRank A ≤ 2 :=
    (generatorRank_le_groupRank_of_isPGroup_abelian_subgroup (R := R) (q := p) hAq hAcomm).trans
      hrank
  have hAexp_dvd : Monoid.exponent A ∣ p := by
    rw [← Subgroup.exponent_toSubmonoid]
    exact (Monoid.exponent_submonoid_dvd A.toSubmonoid).trans (by simp [hexp])
  have hAcard : Nat.card A ≤ p ^ 2 :=
    natCard_abelian_subgroup_le_p_sq_of_rank_le_two_and_exponent_dvd_p
      (R := R) (p := p) hAq hAcomm hArank hAexp_dvd
  have hAelem : IsElementaryAbelian p A := {
    toIsMulCommutative := hAcomm
    exponent_dvd_p := hAexp_dvd
  }
  let φ : R →* MulAut A := MulAut.conjNormal (H := A)
  have hker_eq_cent : φ.ker = Subgroup.centralizer (A : Set R) := by
    ext x
    rw [Subgroup.mem_centralizer_iff, MonoidHom.mem_ker]
    constructor
    · intro hx a ha
      have hx_apply : (φ x) ⟨a, ha⟩ = ⟨a, ha⟩ := by
        simp [hx]
      have hconj : x * a * x⁻¹ = a := by
        simpa [φ] using congrArg Subtype.val hx_apply
      have := congrArg (fun t : R => t * x) hconj
      simpa [mul_assoc] using this.symm
    · intro hx
      ext a
      have hcomm : (a : R) * x = x * a := hx a a.2
      have hconj : x * (a : R) * x⁻¹ = a := by
        calc
          x * (a : R) * x⁻¹ = ((a : R) * x) * x⁻¹ := by rw [hcomm]
          _ = a := by simp [mul_assoc]
      simpa [φ, MulAut.conjNormal_apply, MulAut.conj_apply] using hconj
  have hker_eq_A : φ.ker = A := by rw [hker_eq_cent, hAself]
  have hφ_range_p : IsPGroup p φ.range := by
    have hRtop : IsPGroup p (⊤ : Subgroup R) := by
      simpa using (Fact.out : IsPGroup p R).to_subgroup (⊤ : Subgroup R)
    rw [MonoidHom.range_eq_map]
    exact IsPGroup.map (p := p) (H := (⊤ : Subgroup R)) hRtop φ
  have hquot_card : Nat.card (R ⧸ A) = Nat.card φ.range := by
    calc
      Nat.card (R ⧸ A) = Nat.card (R ⧸ φ.ker) := by rw [hker_eq_A]
      _ = Nat.card φ.range := Nat.card_congr (QuotientGroup.quotientKerEquivRange φ).toEquiv
  have hφcard : Nat.card φ.range ≤ p :=
    natCard_pSubgroup_mulAut_le_p_of_elementaryAbelian_card_le_p_sq
      (A := A) (p := p) hφ_range_p hAcard
  calc
    Nat.card R = Nat.card (R ⧸ A) * Nat.card A := by
      simpa [Nat.mul_comm] using (Subgroup.card_eq_card_quotient_mul_card_subgroup (s := A))
    _ = Nat.card φ.range * Nat.card A := by rw [hquot_card]
    _ ≤ p * p ^ 2 := Nat.mul_le_mul hφcard hAcard
    _ = p ^ 3 := by
      simp [pow_succ, Nat.mul_comm]

end Main
