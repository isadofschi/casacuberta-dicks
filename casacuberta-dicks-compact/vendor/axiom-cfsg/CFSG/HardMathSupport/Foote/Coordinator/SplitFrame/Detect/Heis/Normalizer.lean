/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/HardMathSupport/Foote/Coordinator/SplitFrame/Detect/Heis/Normalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroups
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Detect.Heis.Defs
public import CFSG.LieType.Chevalley.BruhatDecomposition
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.GraphFixedCoordinateDetection
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.ParabolicRadicalLevi
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SimpleBruhatMultiplication
public import CFSG.LieType.Chevalley.StandardParabolic
public import CFSG.LieType.Chevalley.StandardParabolicCells
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.SeitzReduction.LongRootPairsRoots
public import CFSG.LocalAnalysis.StandardType.GGRootCentralizerExcBruhat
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
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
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
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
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

namespace CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Heis

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.SeitzReduction
open CFSG.LieType.Steinberg.Adjoint CFSG.StandardType.RootCentExc

set_option linter.unusedSectionVars false


variable (τ : Tag) (K : Type) [Field K]

theorem isMaxHeight_highRoot : IsMaxHeight τ (highRoot τ) :=
  ⟨isRoot_highRoot τ, fun _ hα => height_le_height_highRoot hα⟩

theorem mem_parabolicWeylGroup_of_smul_highRoot {w : WeylGroup τ} (hw : w • highRoot τ = highRoot τ) :
    w ∈ parabolicWeylGroup τ (Jθ τ) :=
  mem_parabolicWeylGroup_of_smul_eq (i₀ := iθ τ) (cθ_ne_zero τ) (iform_highRoot_apply τ) hw

theorem Pθ_le_normalizer_Uθ :
    Pθ τ K ≤ Subgroup.normalizer (Uθ τ K : Set (ModGL τ K)) := by
  refine sup_le (borelGroup_le_normalizer_rootSubgroup (isMaxHeight_highRoot τ))
    ((Subgroup.closure_le _).2 ?_)
  rintro _ ⟨j, hj, rfl⟩
  refine mem_normalizer_of_map_eq ?_
  rw [map_conj_weylElt_rootSubgroup K j (isRoot_highRoot τ),
    reflect_highRoot_of_ne τ j hj]

theorem mem_Pθ_of_conj_le {g : ModGL τ K} (hg : g ∈ adjointGroup τ K)
    (hc : conjSub g (Uθ τ K) ≤ Uθ τ K) : g ∈ Pθ τ K := by
  have hθ := isMaxHeight_highRoot τ
  have hg' : g ∈ ⋃ w, bruhatCell τ K w := by
    rw [← adjointGroup_eq_iUnion_bruhatCell]
    exact hg
  obtain ⟨w, hw⟩ := Set.mem_iUnion.1 hg'
  have hw' := hw
  obtain ⟨b, hb, b', hb', rfl⟩ := mem_bruhatCell.1 hw'
  have hB := borelGroup_le_normalizer_rootSubgroup (K := K) hθ
  obtain ⟨d, hd⟩ := mem_rootSubgroup.1 ((Subgroup.mem_normalizer_iff.1 (hB hb') _).1
    (mem_rootSubgroup.2 ⟨1, rfl⟩))
  have hd0 : d ≠ 0 := by
    rintro rfl
    rw [pinnedX_zero] at hd
    have h1 : pinnedX τ K (highRoot τ) (1 : K) = 1 := by
      calc pinnedX τ K (highRoot τ) (1 : K)
          = b'⁻¹ * (b' * pinnedX τ K (highRoot τ) 1 * b'⁻¹) * b' := by group
        _ = 1 := by rw [← hd]; group
    exact one_ne_zero (pinnedX_injective τ K (highRoot τ) (h1.trans (pinnedX_zero τ K _).symm))
  have hmem : (b * canonicalRep (coxeterSystem τ) K w * b') * pinnedX τ K (highRoot τ) 1 *
      (b * canonicalRep (coxeterSystem τ) K w * b')⁻¹ ∈ Uθ τ K :=
    hc ⟨pinnedX τ K (highRoot τ) 1, mem_rootSubgroup.2 ⟨1, rfl⟩, rfl⟩
  obtain ⟨c, hc'⟩ := mem_rootSubgroup.1 hmem
  obtain ⟨e, he⟩ := mem_rootSubgroup.1 ((Subgroup.mem_normalizer_iff.1 (hB (inv_mem hb)) _).1
    (mem_rootSubgroup.2 ⟨c, rfl⟩))
  obtain ⟨ε, hε, hn⟩ := exists_canonicalRep_mul_pinnedX_mul_inv K w hθ.1
  have hε0 : ε ≠ 0 := fun h0 => by
    rw [h0, mul_zero] at hε
    exact zero_ne_one hε
  have hkey : pinnedX τ K (w • highRoot τ) (ε * d) = pinnedX τ K (highRoot τ) e := by
    rw [← hn, he, hd, hc']
    group
  have hwθ := eq_of_pinnedX_eq hθ.1 (height_highRoot_pos τ) (IsRoot.smul hθ.1 w)
    (mul_ne_zero hε0 hd0) hkey
  have hP := (standard_parabolic_cells τ K).1 (Jθ τ)
  have hmem2 : b * canonicalRep (coxeterSystem τ) K w * b' ∈
      (parabolicSubgroup τ K (Jθ τ) : Set (ModGL τ K)) := by
    rw [hP]
    exact Set.mem_biUnion (mem_parabolicWeylGroup_of_smul_highRoot τ hwθ) hw
  exact hmem2

theorem normalizer_Uθ_le_Pθ {g : ModGL τ K} (hg : g ∈ adjointGroup τ K)
    (hn : g ∈ Subgroup.normalizer (Uθ τ K : Set (ModGL τ K))) : g ∈ Pθ τ K := by
  refine mem_Pθ_of_conj_le τ K hg ?_
  rintro _ ⟨x, hx, rfl⟩
  exact (Subgroup.mem_normalizer_iff.1 hn x).1 hx

theorem centralizer_Uθ_le_Pθ {g : ModGL τ K} (hg : g ∈ adjointGroup τ K)
    (hc : ∀ x ∈ Uθ τ K, g * x = x * g) : g ∈ Pθ τ K := by
  refine mem_Pθ_of_conj_le τ K hg ?_
  rintro _ ⟨x, hx, rfl⟩
  have : g * x * g⁻¹ = x := by rw [hc x hx]; group
  simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, this]
  exact hx

theorem Pθ_eq_inf_normalizer :
    Pθ τ K = adjointGroup τ K ⊓ Subgroup.normalizer (Uθ τ K : Set (ModGL τ K)) :=
  le_antisymm (le_inf (parabolicSubgroup_le_adjointGroup τ K _) (Pθ_le_normalizer_Uθ τ K))
    fun _ hg => normalizer_Uθ_le_Pθ τ K hg.1 hg.2

end CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Heis
