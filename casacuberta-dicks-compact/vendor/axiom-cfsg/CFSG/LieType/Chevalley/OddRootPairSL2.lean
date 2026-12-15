/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/OddRootPairSL2.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroups
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBAlternatingSymmetric
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearSmall
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.Helpers
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.LocalComponents
public import CFSG.Open.Defs
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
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
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LocalAnalysis.ComponentInitial
open CFSG.ComponentClassification.CatalogueBGeneralLinear
  (generalLinear_two_small_solvable specialLinear_quasisimple no_pComponent_of_solvable)
open CFSG.ComponentClassification.CatalogueBAlternating (pComponent_nontrivial pComponent_perfect)

variable {τ : Tag} {K : Type} [Field K]

theorem closure_xUnit_yUnit_eq_rootSubgroup_sup
    (i : Fin τ.rank) :
    Subgroup.closure (Set.range (xUnit τ K i) ∪ Set.range (yUnit τ K i)) =
      rootSubgroup τ K (Pi.single i 1) ⊔ rootSubgroup τ K (-Pi.single i 1) := by
  rw [Subgroup.closure_union, rootSubgroup, rootSubgroup,
    show pinnedX τ K (Pi.single i 1) = xUnit τ K i from funext (pinnedX_single τ K i),
    show pinnedX τ K (-Pi.single i 1) = yUnit τ K i from funext (pinnedX_neg_single τ K i)]

theorem map_conj_canonicalRep_closure_xUnit_yUnit
    {w : WeylGroup τ} {i : Fin τ.rank}
    {α : Fin τ.rank → ℤ} (hw : w • (Pi.single i 1 : Fin τ.rank → ℤ) = α) :
    (Subgroup.closure (Set.range (xUnit τ K i) ∪ Set.range (yUnit τ K i))).map
        (MulAut.conj (canonicalRep (coxeterSystem τ) K w)).toMonoidHom =
      rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) := by
  rw [closure_xUnit_yUnit_eq_rootSubgroup_sup, Subgroup.map_sup,
    (canonical_weyl_root_transport τ K).2.1 w _ (isRoot_single τ i),
    (canonical_weyl_root_transport τ K).2.1 w _ (isRoot_neg_single τ i), smul_neg, hw]

theorem exists_mulEquiv_rootSubgroup_sup
    (hK : ringChar K ≠ 2) {w : WeylGroup τ}
    {i : Fin τ.rank} {α : Fin τ.rank → ℤ} (hw : w • (Pi.single i 1 : Fin τ.rank → ℤ) = α) :
    ∃ e : SL2 K ≃* (rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) : Subgroup (ModGL τ K)),
      ∀ A, (e A : ModGL τ K) = canonicalRep (coxeterSystem τ) K w * simpleRootSL2 τ K i A *
        (canonicalRep (coxeterSystem τ) K w)⁻¹ := by
  set n := canonicalRep (coxeterSystem τ) K w
  set ρ : SL2 K →* ModGL τ K := (MulAut.conj n).toMonoidHom.comp (simpleRootSL2 τ K i)
  have hinj : Function.Injective ρ :=
    (MulAut.conj n).injective.comp (simpleRootSL2_injective hK i)
  have hrange : ρ.range = rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) := by
    rw [MonoidHom.range_comp, range_simpleRootSL2, map_conj_canonicalRep_closure_xUnit_yUnit hw]
  exact ⟨(MonoidHom.ofInjective hinj).trans (MulEquiv.subgroupCongr hrange), fun A => rfl⟩

theorem odd_arbitrary_root_pair_SL2_p_components
    (τ : Tag) (K : Type) [Field K]
    (hK : ringChar K ≠ 2) {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) :
    rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) ≤ adjointGroup τ K ∧
    Nonempty (SL2 K ≃* (rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) : Subgroup (ModGL τ K))) ∧
    (∀ (w : WeylGroup τ) (i : Fin τ.rank), w • (Pi.single i 1 : Fin τ.rank → ℤ) = α →
      (Subgroup.closure (Set.range (xUnit τ K i) ∪ Set.range (yUnit τ K i))).map
          (MulAut.conj (canonicalRep (coxeterSystem τ) K w)).toMonoidHom =
        rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) ∧
      (∃ f : Subgroup.closure (Set.range (xUnit τ K i) ∪ Set.range (yUnit τ K i)) ≃*
          (rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) : Subgroup (ModGL τ K)),
        ∀ g, (f g : ModGL τ K) = canonicalRep (coxeterSystem τ) K w * g *
          (canonicalRep (coxeterSystem τ) K w)⁻¹) ∧
      ∃ e : SL2 K ≃* (rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) : Subgroup (ModGL τ K)),
        (∀ c, (e (uSL c) : ModGL τ K) = canonicalRep (coxeterSystem τ) K w * xUnit τ K i c *
          (canonicalRep (coxeterSystem τ) K w)⁻¹) ∧
        ∀ c, (e (vSL c) : ModGL τ K) = canonicalRep (coxeterSystem τ) K w * yUnit τ K i c *
          (canonicalRep (coxeterSystem τ) K w)⁻¹) ∧
    ∀ [Finite K],
      (Nat.card K = 3 →
        Group.IsSolvable (rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) : Subgroup (ModGL τ K)) ∧
        ∀ (p : ℕ) (L : Subgroup
          (rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) : Subgroup (ModGL τ K))),
          ¬ CFSG.IsPComponent p L) ∧
      (5 ≤ Nat.card K →
        CFSG.IsQuasisimple (rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) : Subgroup (ModGL τ K)) ∧
        ∀ (p : ℕ) (L : Subgroup
          (rootSubgroup τ K α ⊔ rootSubgroup τ K (-α) : Subgroup (ModGL τ K))),
          CFSG.IsPComponent p L → L = ⊤ ∧ CFSG.IsQuasisimple L) := by
  set Q : Subgroup (ModGL τ K) := rootSubgroup τ K α ⊔ rootSubgroup τ K (-α)
  obtain ⟨w₀, i₀, hw₀⟩ := isRoot_iff_exists_smul_single.1 hα
  obtain ⟨e₀, -⟩ := exists_mulEquiv_rootSubgroup_sup hK hw₀
  refine ⟨sup_le (rootSubgroup_le_adjointGroup α) (rootSubgroup_le_adjointGroup (-α)), ⟨e₀⟩,
    fun w i hw => ⟨map_conj_canonicalRep_closure_xUnit_yUnit hw, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · exact ⟨((MulAut.conj (canonicalRep (coxeterSystem τ) K w)).subgroupMap _).trans
      (MulEquiv.subgroupCongr (map_conj_canonicalRep_closure_xUnit_yUnit hw)), fun g => rfl⟩
  · obtain ⟨e, he⟩ := exists_mulEquiv_rootSubgroup_sup hK hw
    exact ⟨e, fun c => by rw [he, simpleRootSL2_uSL], fun c => by rw [he, simpleRootSL2_vSL]⟩
  · intro h3
    have : Group.IsSolvable (Matrix.GeneralLinearGroup (Fin 2) K) :=
      generalLinear_two_small_solvable K (Or.inr h3)
    have : Group.IsSolvable (SL2 K) :=
      Group.isSolvable_of_isSolvable_injective Matrix.SpecialLinearGroup.toGL_injective
    have : Group.IsSolvable Q :=
      Group.isSolvable_of_isSolvable_injective (f := e₀.symm.toMonoidHom) e₀.symm.injective
    exact ⟨this, fun p L => no_pComponent_of_solvable p L⟩
  · intro h5
    have hquasi : CFSG.IsQuasisimple Q := (isQuasisimple_congr e₀).1
      (specialLinear_quasisimple 2 K le_rfl (Or.inr (by omega)) (Or.inr (by omega)))
    refine ⟨hquasi, fun p L hL => ?_⟩
    have := pComponent_nontrivial hL
    have := pComponent_perfect hL
    rcases quasisimple_subnormal_subgroups hquasi hL.choose_spec.2.1 with h | h
    · subst h
      exact ⟨rfl, (isQuasisimple_congr Subgroup.topEquiv).2 hquasi⟩
    · exfalso
      exact Group.IsPerfect.not_isMulCommutative L
        ⟨⟨fun x y => Subtype.ext (Subgroup.mem_center_iff.1 (h x.2) y).symm⟩⟩

end CFSG.LieType.Chevalley
