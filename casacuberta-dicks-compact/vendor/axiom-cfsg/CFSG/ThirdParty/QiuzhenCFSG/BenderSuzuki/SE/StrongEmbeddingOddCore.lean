/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/StrongEmbeddingOddCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.proposition_1_16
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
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

/-!
# Odd-core control from a four-group in a strongly embedded subgroup

This module isolates the coprime-action core of Lemma 3.13.  It is placed
upstream of both Theorem 4 and Corollary 7.13 so those arguments can share the
same checked containment theorem.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open scoped IsMulCommutative

open PFAppendixIII PFchapter1section1

universe u

public theorem isMulCommutative_of_forall_sq_one
    {A : Type*} [Group A] (hA : ∀ x : A, x ^ 2 = 1) :
    IsMulCommutative A := by
  refine IsMulCommutative.mk <| Std.Commutative.mk ?_
  intro a b
  have hinv : ∀ x : A, x⁻¹ = x := by
    intro x
    have hx : x * x = 1 := by
      simpa [pow_two] using hA x
    calc
      x⁻¹ = x⁻¹ * 1 := by simp
      _ = x⁻¹ * (x * x) := by rw [hx]
      _ = x := by simp
  calc
    a * b = (a * b)⁻¹ := (hinv (a * b)).symm
    _ = b⁻¹ * a⁻¹ := by simp
    _ = b * a := by rw [hinv a, hinv b]

public theorem noncyclic_of_card_four_and_sq_one
    {A : Type*} [Group A] [Finite A]
    (hcard : Nat.card A = 4) (hsq : ∀ x : A, x ^ 2 = 1) :
    ¬ IsCyclic A := by
  intro hcyc
  rcases (isCyclic_iff_exists_orderOf_eq_natCard (α := A)).mp hcyc with
    ⟨a, ha⟩
  have horder_dvd : orderOf a ∣ 2 :=
    orderOf_dvd_iff_pow_eq_one.mpr (hsq a)
  rw [hcard] at ha
  rw [ha] at horder_dvd
  norm_num at horder_dvd

/-- A four-group in a strongly embedded subgroup controls every normalized
odd-order subgroup.  This is the coprime-action core used in Lemma 3.13. -/
public theorem fourGroup_odd_subgroup_le_stronglyEmbedded
    {X : Type*} [Group X] [Finite X]
    {M U W : Subgroup X}
    (hM : IsStronglyEmbedded M)
    (hUM : U ≤ M)
    (hUcard : Nat.card U = 4)
    (hUsq : ∀ u : U, u ^ 2 = 1)
    (hUnormW : U ≤ Subgroup.normalizer W)
    (hWodd : Odd (Nat.card W)) :
    W ≤ M := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  let : IsMulCommutative U := isMulCommutative_of_forall_sq_one hUsq
  let : CommGroup U := IsMulCommutative.instCommGroup
  have : Fact (IsPGroup 2 U) := by
    refine ⟨IsPGroup.of_card (p := 2) (G := U) (n := 2) ?_⟩
    norm_num [hUcard]
  have : Subgroup.Normalizes U W := ⟨hUnormW⟩
  have hUnoncyclic : ¬ IsCyclic U :=
    noncyclic_of_card_four_and_sq_one hUcard hUsq
  have hWcop : Nat.Coprime 2 (Nat.card W) :=
    (Nat.prime_two.coprime_iff_not_dvd).2 hWodd.not_two_dvd_nat
  have hgen :
      (⨆ (u : U) (_ : u ≠ 1),
        fixedPointSubgroup (↥(Subgroup.zpowers u)) W) = ⊤ := by
    exact proposition_1_16_a (G := W) (A := U) 2 hWcop hUnoncyclic
  have hfixed_map_le :
      ∀ u : U, ∀ hu_ne : u ≠ 1,
        (fixedPointSubgroup (↥(Subgroup.zpowers u)) W).map W.subtype ≤ M := by
    intro u hu_ne
    have huX_ne : (u : X) ≠ 1 := by
      intro huX
      exact hu_ne (Subtype.ext huX)
    have hu_sq : (u : X) ^ 2 = 1 := by
      simpa using congrArg Subtype.val (hUsq u)
    have hu_inv : IsInvolution (u : X) := ⟨huX_ne, hu_sq⟩
    have hfix_eq :
        fixedPointSubgroup (↥(Subgroup.zpowers u)) W =
          (elementCentralizerIn W (u : X)).subgroupOf W := by
      simpa using
        fixedPointSubgroup_zpowers_subgroup_conj_eq_elementCentralizerIn
          W U hUnormW u
    have hfix_map :
        (fixedPointSubgroup (↥(Subgroup.zpowers u)) W).map W.subtype =
          elementCentralizerIn W (u : X) := by
      calc
        (fixedPointSubgroup (↥(Subgroup.zpowers u)) W).map W.subtype =
            ((elementCentralizerIn W (u : X)).subgroupOf W).map W.subtype := by
              rw [hfix_eq]
        _ = elementCentralizerIn W (u : X) ⊓ W := by
              rw [Subgroup.subgroupOf_map_subtype]
        _ = elementCentralizerIn W (u : X) := inf_eq_left.2 inf_le_left
    calc
      (fixedPointSubgroup (↥(Subgroup.zpowers u)) W).map W.subtype =
          elementCentralizerIn W (u : X) := hfix_map
      _ ≤ Subgroup.centralizer ({(u : X)} : Set X) := inf_le_right
      _ ≤ M := hM.centralizer_le (hUM u.property) hu_inv
  have htop_map_W : (⊤ : Subgroup W).map W.subtype = W := by
    simpa [MonoidHom.range_eq_map] using (Subgroup.range_subtype (H := W))
  calc
    W = (⊤ : Subgroup W).map W.subtype := htop_map_W.symm
    _ =
        (⨆ (u : U) (_ : u ≠ 1),
          fixedPointSubgroup (↥(Subgroup.zpowers u)) W).map W.subtype := by
          simp [hgen]
    _ ≤ M := by
      rw [Subgroup.map_iSup]
      refine iSup_le ?_
      intro u
      rw [Subgroup.map_iSup]
      refine iSup_le ?_
      intro hu_ne
      exact hfixed_map_le u hu_ne

/-- Generic Lemma 3.13 form: a four-group in the intersection with `L`
forces the odd core of `L` into the ambient strongly embedded subgroup. -/
public theorem oddCore_map_le_stronglyEmbedded_of_twoRank_intersection
    {X : Type u} [Group X] [Finite X]
    (M L : Subgroup X)
    (hM : IsStronglyEmbedded M)
    (hrank : TwoRankAtLeastTwo (M.comap L.subtype)) :
    (twoPrimeCore L).map L.subtype ≤ M := by
  let H : Subgroup L := M.comap L.subtype
  let W : Subgroup X := (twoPrimeCore L).map L.subtype
  obtain ⟨E, hEcard, hEsq⟩ := TwoRankAtLeastTwo.exists_subgroup hrank
  let i : H →* X := L.subtype.comp H.subtype
  let U : Subgroup X := E.map i
  have hi : Function.Injective i := by
    intro a b hab
    exact Subtype.ext (Subtype.ext hab)
  have hUM : U ≤ M := by
    intro x hx
    rcases Subgroup.mem_map.mp hx with ⟨e, _heE, rfl⟩
    exact e.property
  have hUcard : Nat.card U = 4 := by
    rw [show Nat.card U = Nat.card E from
      Subgroup.card_map_of_injective hi]
    exact hEcard
  have hUsq : ∀ u : U, u ^ 2 = 1 := by
    intro u
    apply Subtype.ext
    change (u : X) ^ 2 = 1
    rcases Subgroup.mem_map.mp u.property with ⟨e, heE, heu⟩
    let eE : E := ⟨e, heE⟩
    have he2 : (e : H) ^ 2 = 1 := by
      convert congrArg Subtype.val (hEsq eE) using 1
    calc
      (u : X) ^ 2 = (i e) ^ 2 := by rw [heu]
      _ = 1 := by simpa using congrArg i he2
  have hWL : W ≤ L := by
    intro x hx
    rcases hx with ⟨w, _hw, rfl⟩
    exact w.property
  have hWsub : W.subgroupOf L = twoPrimeCore L := by
    change W.comap L.subtype = twoPrimeCore L
    dsimp [W]
    exact Subgroup.comap_map_eq_self_of_injective
      Subtype.val_injective (twoPrimeCore L)
  have hWnormalL : (W.subgroupOf L).Normal := by
    rw [hWsub]
    infer_instance
  have hLnormW : L ≤ Subgroup.normalizer W :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hWL).mp hWnormalL
  have hUL : U ≤ L := by
    intro x hx
    rcases Subgroup.mem_map.mp hx with ⟨e, _heE, rfl⟩
    exact (e : L).property
  have hUnormW : U ≤ Subgroup.normalizer W := hUL.trans hLnormW
  have hWodd : Odd (Nat.card W) := by
    have hcard : Nat.card W = Nat.card (twoPrimeCore L) :=
      Subgroup.card_map_of_injective Subtype.val_injective
    rw [hcard]
    exact Nat.coprime_two_left.mp (by
      simpa [twoPrimeCore] using
        (pPrimeCore_coprime_card (p := 2) (G := L)))
  exact fourGroup_odd_subgroup_le_stronglyEmbedded
    hM hUM hUcard hUsq hUnormW hWodd

end CFSG.BenderSuzuki
