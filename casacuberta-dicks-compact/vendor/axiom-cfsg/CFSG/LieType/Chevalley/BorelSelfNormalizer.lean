/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/BorelSelfNormalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyUnits
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.BruhatDecomposition
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SimpleBruhatMultiplication
public import CFSG.LieType.Chevalley.WeylExchange
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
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
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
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
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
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
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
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

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley
open scoped Pointwise

variable {τ : Tag} {K : Type} [Field K]

theorem eq_one_of_canonicalRep_conj_posUnipotent_le
    {w : WeylGroup τ}
    (h : ∀ u ∈ posUnipotent τ K, canonicalRep (coxeterSystem τ) K w * u *
      (canonicalRep (coxeterSystem τ) K w)⁻¹ ∈ borelGroup τ K) : w = 1 := by
  by_contra hw
  obtain ⟨i, hroot, hneg⟩ := (weyl_exchange_condition τ).2.2.2 w hw
  set n := canonicalRep (coxeterSystem τ) K w
  set x := pinnedX τ K (Pi.single i 1) 1
  have hx : x ∈ posUnipotent τ K :=
    Subgroup.mem_iSup_of_mem (Pi.single i 1) (Subgroup.mem_iSup_of_mem
      ⟨isRoot_single τ i, by rw [height_single]; exact one_pos⟩
      (Subgroup.subset_closure ⟨1, rfl⟩))
  have hconj : n * x * n⁻¹ ∈ rootSubgroup τ K (w • Pi.single i 1) := by
    rw [← (canonical_weyl_root_transport τ K).2.1 w _ (isRoot_single τ i)]
    exact ⟨x, Subgroup.subset_closure ⟨1, rfl⟩, rfl⟩
  have hneg' : n * x * n⁻¹ ∈ negUnipotent τ K :=
    Subgroup.mem_iSup_of_mem (w • Pi.single i 1) (Subgroup.mem_iSup_of_mem ⟨hroot, hneg⟩ hconj)
  have hmem : n * x * n⁻¹ ∈ borelGroup τ K ⊓ negUnipotent τ K :=
    Subgroup.mem_inf.2 ⟨h x hx, hneg'⟩
  rw [borelGroup_inf_negUnipotent, Subgroup.mem_bot, mul_inv_eq_one, mul_eq_left] at hmem
  have h01 : (1 : K) = 0 :=
    pinnedX_injective τ K (Pi.single i 1) (hmem.trans (pinnedX_zero τ K (Pi.single i 1)).symm)
  exact one_ne_zero h01

theorem mem_borelGroup_of_conj_posUnipotent_le
    {g : ModGL τ K} (hg : g ∈ adjointGroup τ K)
    (h : ∀ b ∈ borelGroup τ K, ∀ b' ∈ borelGroup τ K, ∀ w : WeylGroup τ,
      b * canonicalRep (coxeterSystem τ) K w * b' = g →
      ∀ u ∈ posUnipotent τ K, canonicalRep (coxeterSystem τ) K w * u *
        (canonicalRep (coxeterSystem τ) K w)⁻¹ ∈ borelGroup τ K) :
    g ∈ borelGroup τ K := by
  have hg' : g ∈ ⋃ w, bruhatCell τ K w := by
    rw [← adjointGroup_eq_iUnion_bruhatCell]
    exact hg
  obtain ⟨w, hw⟩ := Set.mem_iUnion.1 hg'
  obtain ⟨b, hb, b', hb', rfl⟩ := mem_bruhatCell.1 hw
  have hw1 := eq_one_of_canonicalRep_conj_posUnipotent_le (h b hb b' hb' w rfl)
  subst hw1
  rw [canonicalRep_one, mul_one]
  exact mul_mem hb hb'

theorem borel_self_normalizers
    (τ : Tag) (K : Type) [Field K] :
    adjointGroup τ K ⊓ Subgroup.normalizer (posUnipotent τ K : Set (ModGL τ K)) =
      borelGroup τ K ∧
    adjointGroup τ K ⊓ Subgroup.normalizer (borelGroup τ K : Set (ModGL τ K)) =
      borelGroup τ K := by
  have hBC : borelGroup τ K ≤ adjointGroup τ K :=
    ((triangular_borel_structure.{0, 0} τ K).2.2.2.2.2.2.2.2.2.2.2 K).1
  have hUB : posUnipotent τ K ≤ borelGroup τ K := le_sup_right
  have hBN : borelGroup τ K ≤ Subgroup.normalizer (posUnipotent τ K : Set (ModGL τ K)) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hUB).1
      (triangular_borel_structure.{0, 0} τ K).2.2.2.2.2.2.2.2.1
  refine ⟨le_antisymm (fun g hg => ?_) (le_inf hBC hBN),
    le_antisymm (fun g hg => ?_) (le_inf hBC Subgroup.le_normalizer)⟩
  · obtain ⟨hgC, hgN⟩ := Subgroup.mem_inf.1 hg
    refine mem_borelGroup_of_conj_posUnipotent_le hgC fun b hb b' hb' w hgw u hu => hUB ?_
    have hn : canonicalRep (coxeterSystem τ) K w = b⁻¹ * g * b'⁻¹ := by
      rw [← hgw]
      group
    have hnN : canonicalRep (coxeterSystem τ) K w ∈
        Subgroup.normalizer (posUnipotent τ K : Set (ModGL τ K)) := by
      rw [hn]
      exact mul_mem (mul_mem (inv_mem (hBN hb)) hgN) (inv_mem (hBN hb'))
    exact (Subgroup.mem_normalizer_iff.1 hnN u).1 hu
  · obtain ⟨hgC, hgN⟩ := Subgroup.mem_inf.1 hg
    refine mem_borelGroup_of_conj_posUnipotent_le hgC fun b hb b' hb' w hgw u hu => ?_
    have hn : canonicalRep (coxeterSystem τ) K w = b⁻¹ * g * b'⁻¹ := by
      rw [← hgw]
      group
    have hnN : canonicalRep (coxeterSystem τ) K w ∈
        Subgroup.normalizer (borelGroup τ K : Set (ModGL τ K)) := by
      rw [hn]
      exact mul_mem (mul_mem (inv_mem (Subgroup.le_normalizer hb)) hgN)
        (inv_mem (Subgroup.le_normalizer hb'))
    exact (Subgroup.mem_normalizer_iff.1 hnN u).1 (hUB hu)

end CFSG.LieType.Chevalley
