/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/KleinFourCentralizerWitness.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.NoncyclicAbelianPGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section1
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
public import Mathlib.GroupTheory.IsSubnormal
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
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
public import Mathlib.GroupTheory.SpecificGroups.KleinFour

namespace CFSG
end CFSG
open CFSG

/-!
# A Klein-four fixed-point witness for Theorem 2.6

This is the source's use of coprime-action Fact 1.1(iii).  If a
nonidentity element `t` of a Klein four acts nontrivially enough that
`[P,t]=P`, fixed-point generation supplies another element whose centralizer
in `P` is not contained in `C_P(t)`.
-/

namespace CFSG.GorensteinWalter

universe u

/-- Let a Klein four `V` act on an odd-order group `P`.  If the commutator
with `t ∈ V#` is all of `P`, then some `s ∈ V#`, necessarily distinct from
`t`, has `C_P(s) ≰ C_P(t)`. -/
public theorem exists_kleinFour_centralizer_not_le_of_commutator_eq_self
    {G : Type u} [Group G] [Finite G]
    {V P : Subgroup G}
    (hV : IsKleinFour V)
    (hVP : V ≤ Subgroup.normalizer (P : Set G))
    (hPodd : Nat.Coprime 2 (Nat.card (↥P)))
    {t : G} (htV : t ∈ V) (ht1 : t ≠ 1)
    (hPne : P ≠ ⊥)
    (hcomm : ⁅P, Subgroup.zpowers t⁆ = P) :
    ∃ s : G, s ∈ V ∧ s ≠ 1 ∧ s ≠ t ∧
      ¬ (centralizerIn P s ≤ centralizerIn P t) := by
  classical
  let : IsKleinFour (↥V) := hV
  let : IsMulCommutative (↥V) := IsKleinFour.isMulCommutative
  let : CommGroup (↥V) := IsMulCommutative.instCommGroup
  have hV2 : IsPGroup 2 (↥V) := IsPGroup.of_card (n := 2) (by
    simp [IsKleinFour.card_four])
  let : Fact (IsPGroup 2 (↥V)) := ⟨hV2⟩
  let : V.Normalizes P := ⟨hVP⟩
  let : MulDistribMulAction (↥V) (↥P) :=
    Subgroup.conjMulDistribMulActionOfLeNormalizer V P hVP
  by_contra hnone
  push Not at hnone
  have hfixed_map_le :
      ∀ v : ↥V, ∀ hv1 : v ≠ 1,
        (fixedPointSubgroup (↥(Subgroup.zpowers v)) (↥P)).map P.subtype ≤
          centralizerIn P t := by
    intro v hv1
    have hfix_eq :
        fixedPointSubgroup (↥(Subgroup.zpowers v)) (↥P) =
          (elementCentralizerIn P (v : G)).subgroupOf P := by
      simpa using
        fixedPointSubgroup_zpowers_subgroup_conj_eq_elementCentralizerIn P V hVP v
    have hfix_map :
        (fixedPointSubgroup (↥(Subgroup.zpowers v)) (↥P)).map P.subtype =
          centralizerIn P (v : G) := by
      calc
        (fixedPointSubgroup (↥(Subgroup.zpowers v)) (↥P)).map P.subtype =
            ((elementCentralizerIn P (v : G)).subgroupOf P).map P.subtype := by
              rw [hfix_eq]
        _ = elementCentralizerIn P (v : G) ⊓ P := by
              rw [Subgroup.subgroupOf_map_subtype]
        _ = elementCentralizerIn P (v : G) := inf_eq_left.2 inf_le_left
        _ = centralizerIn P (v : G) := rfl
    rw [hfix_map]
    by_cases hvt : (v : G) = t
    · subst hvt
      exact le_rfl
    · exact hnone (v : G) v.2 (by
        intro hvG
        exact hv1 (Subtype.ext hvG)) hvt
  have htop :=
    iSup_fixedPointSubgroup_zpowers_eq_top_of_noncyclic_abelian_pGroup_action
      (G := ↥P) (A := ↥V) (p := 2) (hG := hPodd)
      (hncyc := IsKleinFour.not_isCyclic)
  have hPleCent : P ≤ centralizerIn P t := by
    have htop_map : (⊤ : Subgroup (↥P)).map P.subtype = P := by
      simpa [MonoidHom.range_eq_map] using (Subgroup.range_subtype (H := P))
    calc
      P = (⊤ : Subgroup (↥P)).map P.subtype := htop_map.symm
      _ = (⨆ (v : ↥V) (_ : v ≠ 1),
          fixedPointSubgroup (↥(Subgroup.zpowers v)) (↥P)).map P.subtype := by
            simp [htop]
      _ ≤ centralizerIn P t := by
        rw [Subgroup.map_iSup]
        refine iSup_le ?_
        intro v
        rw [Subgroup.map_iSup]
        refine iSup_le ?_
        intro hv1
        exact hfixed_map_le v hv1
  have hPleCentZ :
      P ≤ Subgroup.centralizer ((Subgroup.zpowers t : Subgroup G) : Set G) := by
    intro x hx y hy
    rcases Subgroup.mem_zpowers_iff.mp hy with ⟨n, rfl⟩
    have htx : t * x = x * t :=
      Subgroup.mem_centralizer_iff.mp (hPleCent hx).2 t (by simp)
    exact ((show Commute x t from htx.symm).zpow_right n).symm
  have hbot : ⁅P, Subgroup.zpowers t⁆ = ⊥ :=
    (Subgroup.commutator_eq_bot_iff_le_centralizer).mpr hPleCentZ
  exact hPne (hcomm.symm.trans hbot)

end CFSG.GorensteinWalter
