/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/Glauberman/QdSLPCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2Cardinality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2Contragredient
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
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
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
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
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

attribute [-instance] instCommGroupOfIsSimpleGroupOfIsNilpotent
  instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

namespace CFSG.Glauberman

/-- The standard upper-unipotent subgroup of `SL₂(ZMod p)`, a Sylow
`p`-subgroup. -/
private def qdU (p : ℕ) [Fact p.Prime] : Subgroup (qdSL p) :=
  GorensteinWalter.sl2UpperUnipotentSubgroup (ZMod p)

private theorem qdU_card (p : ℕ) [Fact p.Prime] : Nat.card (qdU p) = p := by
  let e : Multiplicative (ZMod p) ≃* qdU p :=
    MulEquiv.ofBijective (GorensteinWalter.sl2UpperUnipotentHom (ZMod p)).rangeRestrict
      ⟨(MonoidHom.rangeRestrict_injective_iff
          (f := GorensteinWalter.sl2UpperUnipotentHom (ZMod p))).2
          GorensteinWalter.sl2UpperUnipotentHom_injective,
        MonoidHom.rangeRestrict_surjective _⟩
  calc
    Nat.card (qdU p) = Nat.card (Multiplicative (ZMod p)) := Nat.card_congr e.symm.toEquiv
    _ = p := by simp

private theorem qdSL_factorization (p : ℕ) [Fact p.Prime] (_hpodd : p ≠ 2) :
    (Nat.card (qdSL p)).factorization p = 1 := by
  have hp' : p.Prime := Fact.out
  have hpgt1 : 1 < p := hp'.one_lt
  have hp0 : 0 < p := by omega
  have hp2ne : p ^ 2 - 1 ≠ 0 := by
    intro h
    have hle : p ^ 2 ≤ 1 := Nat.sub_eq_zero_iff_le.mp h
    nlinarith [sq_pos_of_pos hp0]
  have hcard : Nat.card (qdSL p) = p * (p ^ 2 - 1) := by
    calc
      Nat.card (qdSL p) = Nat.card (ZMod p) * (Nat.card (ZMod p) ^ 2 - 1) :=
        GorensteinWalter.sl2_card_formula (ZMod p)
      _ = p * (p ^ 2 - 1) := by simp
  have hnot : ¬ p ∣ p ^ 2 - 1 := by
    intro h
    have hfac : p ^ 2 - 1 = (p + 1) * (p - 1) := by
      simpa [mul_comm] using (sq_tsub_sq p 1)
    have h' : p ∣ (p + 1) * (p - 1) := by
      simpa [hfac] using h
    rcases hp'.dvd_mul.mp h' with h1 | h2
    · have h1' : p ∣ 1 := Nat.dvd_add_self_left.mp h1
      have hp_le : p ≤ 1 := Nat.le_of_dvd (by omega : 0 < 1) h1'
      omega
    · have hp1pos : 0 < p - 1 := by omega
      have hp_le : p ≤ p - 1 := Nat.le_of_dvd hp1pos h2
      omega
  rw [hcard, Nat.factorization_mul (by omega) hp2ne, Finsupp.add_apply,
    Nat.Prime.factorization_self hp', Nat.factorization_eq_zero_of_not_dvd hnot]

private noncomputable def qdUSylow (p : ℕ) [Fact p.Prime]
    (hpodd : p ≠ 2) : Sylow p (qdSL p) :=
  Sylow.ofCard (qdU p) (by
    rw [qdU_card, qdSL_factorization p hpodd]
    simp)

private def qdW (p : ℕ) [Fact p.Prime] : qdSL p :=
  GorensteinWalter.sl2SymplecticMatrix (ZMod p)

private theorem qdU_inter_conjW_eq_bot (p : ℕ) [Fact p.Prime] :
    qdU p ⊓ (qdU p).map (MulAut.conj (qdW p)).toMonoidHom = ⊥ := by
  apply eq_bot_iff.mpr
  intro A hA
  have hAU : A ∈ qdU p := hA.1
  have hAUw : A ∈ (qdU p).map (MulAut.conj (qdW p)).toMonoidHom := hA.2
  rcases (GorensteinWalter.mem_sl2UpperUnipotentSubgroup_iff A).mp hAU with ⟨x, rfl⟩
  rcases Subgroup.mem_map.mp hAUw with ⟨B, hB, hBA⟩
  rcases (GorensteinWalter.mem_sl2UpperUnipotentSubgroup_iff B).mp hB with ⟨y, rfl⟩
  have hB'A : GorensteinWalter.sl2UpperUnipotent x =
      (GorensteinWalter.sl2UpperUnipotent y)⁻¹.transpose := by
    rw [← hBA]
    simpa [qdW, MulAut.conj_apply] using
      (GorensteinWalter.sl2_transpose_inv_eq_conj_symplectic (ZMod p)
        (GorensteinWalter.sl2UpperUnipotent y)).symm
  have hx : x = 0 := by
    have h0 := congrFun (congrFun (congrArg Subtype.val hB'A) 0) 1
    rw [Matrix.SpecialLinearGroup.SL2_inv_expl] at h0
    simp [GorensteinWalter.sl2UpperUnipotent] at h0
    exact h0
  rw [hx]
  simp

set_option backward.isDefEq.respectTransparency false in
/-- The p-core of `SL₂(p)` is trivial for odd prime `p`. -/
public theorem qdSL_pCore_eq_bot (p : ℕ) [Fact p.Prime] (hpodd : p ≠ 2) :
    pCore p (qdSL p) = ⊥ := by
  classical
  let U : Subgroup (qdSL p) := qdU p
  let US : Sylow p (qdSL p) := qdUSylow p hpodd
  let W : qdSL p := qdW p
  let UW : Sylow p (qdSL p) :=
    Sylow.mapSurjective (f := (MulAut.conj W).toMonoidHom)
      (MulAut.conj W).surjective US
  have h1 : pCore p (qdSL p) ≤ U := by
    simpa [U, US, qdUSylow, qdU] using
      (IsPGroup.le_sylow_of_normal (N := pCore p (qdSL p))
        (pCore_isPGroup (G := qdSL p) (p := p)) US)
  have h2 : pCore p (qdSL p) ≤ (UW : Subgroup (qdSL p)) :=
    IsPGroup.le_sylow_of_normal (pCore_isPGroup (G := qdSL p) (p := p)) UW
  have hUW : (UW : Subgroup (qdSL p)) = U.map (MulAut.conj W).toMonoidHom := by
    dsimp [UW, US, qdUSylow]
  apply le_bot_iff.mp
  intro x hx
  have hxU : x ∈ U := h1 hx
  have hxUW : x ∈ U.map (MulAut.conj W).toMonoidHom := by
    rw [← hUW]
    exact h2 hx
  have hbot : U ⊓ (U.map (MulAut.conj W).toMonoidHom) = ⊥ := by
    simpa [U, W] using qdU_inter_conjW_eq_bot p
  exact (eq_bot_iff.mp hbot) (Subgroup.mem_inf.mpr ⟨hxU, hxUW⟩)

end CFSG.Glauberman
