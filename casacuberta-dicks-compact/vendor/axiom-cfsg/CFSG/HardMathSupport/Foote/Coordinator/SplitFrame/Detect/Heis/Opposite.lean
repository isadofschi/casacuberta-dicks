/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/HardMathSupport/Foote/Coordinator/SplitFrame/Detect/Heis/Opposite.lean`.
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
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Detect.Heis.Defs
public import CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Detect.Heis.Normalizer
public import CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Detect.Heis.QPneg
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.ParabolicRadicalLevi
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.Refined
public import CFSG.LieType.Chevalley.RootCommutator
public import CFSG.LieType.Chevalley.RootCommutatorPairs
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootWeightFiltrationSpace
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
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

theorem commute_pinnedX_of_commPairs_nil {α β : Fin τ.rank → ℤ} (hα : IsRoot τ α)
    (hβ : IsRoot τ β) (hne : α ≠ β) (hne' : α ≠ -β) (h : commPairs τ α β = []) (c d : K) :
    Commute (pinnedX τ K α c) (pinnedX τ K β d) := by
  obtain ⟨-, -, -, -, hF⟩ := root_commutator_formula.{0} τ hα hβ hne hne'
  have h1 := hF K c d
  rw [h, List.map_nil, List.prod_nil, ← pinnedX_neg τ K α c, ← pinnedX_neg τ K β d] at h1
  exact commutatorElement_eq_one_iff_commute.1 (by rw [commutatorElement_def]; exact h1)

theorem not_isRoot_single_neg_highRoot (τ : Tag) : ∀ j : Fin τ.rank, j ≠ iθ τ →
    ∀ p ∈ commCandidates,
      p.1 • (Pi.single j 1 : Fin τ.rank → ℤ) + p.2 • (-highRoot τ) ∉ rootFinset τ ∧
      p.1 • (-Pi.single j 1 : Fin τ.rank → ℤ) + p.2 • (-highRoot τ) ∉ rootFinset τ := by
  cases τ <;> decide +kernel

theorem single_ne_highRoot (τ : Tag) : ∀ j : Fin τ.rank,
    (Pi.single j 1 : Fin τ.rank → ℤ) ≠ highRoot τ ∧ (Pi.single j 1 : Fin τ.rank → ℤ) ≠ -highRoot τ ∧
    (-Pi.single j 1 : Fin τ.rank → ℤ) ≠ highRoot τ ∧ (-Pi.single j 1 : Fin τ.rank → ℤ) ≠ -highRoot τ := by
  cases τ <;> decide +kernel

theorem neg_highRoot_mem (τ : Tag) : -highRoot τ ∈ rootFinset τ := by
  cases τ <;> decide +kernel

theorem isRoot_neg_highRoot : IsRoot τ (-highRoot τ) := mem_rootFinset.1 (neg_highRoot_mem τ)

theorem commPairs_single_neg_highRoot {j : Fin τ.rank} (hj : j ≠ iθ τ) :
    commPairs τ (Pi.single j 1) (-highRoot τ) = [] ∧
      commPairs τ (-Pi.single j 1) (-highRoot τ) = [] := by
  constructor <;> refine List.eq_nil_iff_forall_not_mem.2 fun p hp => ?_ <;>
    rw [mem_commPairs] at hp
  · exact (not_isRoot_single_neg_highRoot τ j hj p hp.1).1 (mem_rootFinset.2 hp.2)
  · exact (not_isRoot_single_neg_highRoot τ j hj p hp.1).2 (mem_rootFinset.2 hp.2)

theorem Lθ_le_normalizer_Uneg :
    Lθ τ K ≤ Subgroup.normalizer (Uneg τ K : Set (ModGL τ K)) := by
  refine sup_le (CFSG.StandardType.RootCentExc.torusGroup_le_normalizer_rootSubgroup
    (isRoot_neg_highRoot τ)) ((Subgroup.closure_le _).2 ?_)
  rintro _ ⟨j, hj, c, rfl | rfl⟩
  · refine mem_normalizer_of_forall_mul_eq fun x hx => ?_
    obtain ⟨d, rfl⟩ := mem_rootSubgroup.1 hx
    rw [← pinnedX_single]
    exact (commute_pinnedX_of_commPairs_nil τ K (isRoot_single τ j) (isRoot_neg_highRoot τ)
      (single_ne_highRoot τ j).2.1 (by simpa using (single_ne_highRoot τ j).1)
      (commPairs_single_neg_highRoot τ hj).1 c d).eq
  · refine mem_normalizer_of_forall_mul_eq fun x hx => ?_
    obtain ⟨d, rfl⟩ := mem_rootSubgroup.1 hx
    rw [← pinnedX_neg_single]
    exact (commute_pinnedX_of_commPairs_nil τ K (isRoot_neg_single τ j) (isRoot_neg_highRoot τ)
      (single_ne_highRoot τ j).2.2.2 (by simpa using (single_ne_highRoot τ j).2.2.1)
      (commPairs_single_neg_highRoot τ hj).2 c d).eq

theorem Lθ_le_Pneg : Lθ τ K ≤ Pneg τ K :=
  le_inf (parabolicLevi_le_adjointGroup τ K _) (Lθ_le_normalizer_Uneg τ K)

theorem Pθ_inf_Pneg_le_Lθ {g : ModGL τ K} (hP : g ∈ Pθ τ K) (hN : g ∈ Pneg τ K) :
    g ∈ Lθ τ K := by
  obtain ⟨-, -, -, -, -, -, hfac, -⟩ := parabolic_root_radical_Levi_factors τ K (Jθ τ)
  obtain ⟨⟨q, l⟩, ⟨hq, hl, hgql⟩, -⟩ := hfac g hP
  have hlN : l ∈ Pneg τ K := Lθ_le_Pneg τ K hl
  have hqN : q ∈ Pneg τ K := by
    have : q = g * l⁻¹ := by rw [hgql]; group
    rw [this]
    exact mul_mem hN (inv_mem hlN)
  have hq1 : q ∈ Qθ τ K ⊓ Pneg τ K := ⟨hq, hqN⟩
  rw [Qθ_inf_Pneg τ K, Subgroup.mem_bot] at hq1
  rw [hgql, hq1, one_mul]
  exact hl

theorem centralizer_Uθ_inf_centralizer_Uneg_le_Lθ {g : ModGL τ K} (hg : g ∈ adjointGroup τ K)
    (hc : ∀ x ∈ Uθ τ K, g * x = x * g) (hc' : ∀ x ∈ Uneg τ K, g * x = x * g) :
    g ∈ Lθ τ K :=
  Pθ_inf_Pneg_le_Lθ τ K (centralizer_Uθ_le_Pθ τ K hg hc)
    ⟨hg, mem_normalizer_of_forall_mul_eq hc'⟩

end CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Heis
