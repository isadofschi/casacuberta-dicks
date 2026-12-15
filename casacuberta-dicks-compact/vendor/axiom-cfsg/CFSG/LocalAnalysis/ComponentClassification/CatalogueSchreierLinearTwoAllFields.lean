/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueSchreierLinearTwoAllFields.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.Adapters.QiuzhenLegacy.GorensteinWalter.CatalogueSchreierLinearTwoNormalized
public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.FixedNormalCentralizer
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.PerfectCentralQuotient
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2Triple
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2RootGroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ProjectiveSemilinear
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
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
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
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
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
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
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.ComponentClassification.CatalogueSchreierLinearTwo

noncomputable section

open CFSG.GorensteinWalter OuterAutomorphisms

universe u v

theorem semilinearAction_surjective (K : Type u) [Field K] [Finite K] :
    Function.Surjective (semilinearAction K) := by
  let : Fintype K := Fintype.ofFinite K
  obtain ⟨p, _hchar, f, hp, hcard⟩ := FiniteField.card' K
  let : Fact p.Prime := ⟨hp⟩
  have hKcard : Nat.card K = p ^ (f : ℕ) := by rwa [Nat.card_eq_fintype_card]
  intro alpha
  let g : PGL2 K := psl2MulAutNormalizerPGL K hKcard alpha
  let sigma : K ≃+* K := normalizedAffineRingEquiv K hKcard alpha
  refine ⟨SemidirectProduct.inl g⁻¹ * SemidirectProduct.inr sigma, ?_⟩
  rw [map_mul, semilinearAction_inl, semilinearAction_inr]
  have hn := normalizedAut_eq_fieldAut K hKcard alpha
  change pglAction K g * alpha = psl2FieldAut K sigma at hn
  rw [map_inv, ← hn]
  group

theorem semilinearAction_injective (K : Type u) [Field K] [Finite K] :
    Function.Injective (semilinearAction K) := by
  let : Fintype K := Fintype.ofFinite K
  obtain ⟨p, _hchar, f, hp, hcard⟩ := FiniteField.card' K
  let : Fact p.Prime := ⟨hp⟩
  have hKcard : Nat.card K = p ^ (f : ℕ) := by rwa [Nat.card_eq_fintype_card]
  apply (MonoidHom.ker_eq_bot_iff _).mp
  rw [Subgroup.eq_bot_iff_forall]
  intro g hg
  have hact : pglAction K g.left * psl2FieldAut K g.right = 1 := by
    have h := congrArg (semilinearAction K) (SemidirectProduct.inl_left_mul_inr_right g)
    rw [map_mul, semilinearAction_inl, semilinearAction_inr] at h
    exact h.trans hg
  have hfix (x : PSL2ProjectiveLine K)
      (hx : psl2MulAutProjectiveLine K hKcard (psl2FieldAut K g.right) x = x) :
      g.left • x = x := by
    have h := congrArg (fun a : MulAut (PSL2 K) =>
      psl2MulAutProjectiveLine K hKcard a x) hact
    simpa only [map_mul, Equiv.Perm.mul_apply, pglAction_projectiveLine, hx,
      map_one, Equiv.Perm.one_apply] using h
  have hInfinity := hfix (psl2ProjectiveInfinity K)
    (fieldAut_projectiveLine_infinity K hKcard g.right)
  have h0 := hfix (psl2ProjectiveZero K) (by
    simpa using fieldAut_projectiveLine_affine K hKcard g.right 0)
  have h1 := hfix (psl2ProjectiveOne K) (by
    simpa [psl2ProjectiveOne] using fieldAut_projectiveLine_affine K hKcard g.right 1)
  obtain ⟨a, _ha, hunique⟩ := existsUnique_pgl2_normalizes_projective_triple K
    (1 : Equiv.Perm (PSL2ProjectiveLine K))
  have hgleft : g.left = 1 :=
    (hunique g.left ⟨hInfinity, h0, h1⟩).trans (hunique 1 (by simp)).symm
  have hfield : psl2FieldAut K g.right = 1 := by simpa [hgleft] using hact
  have hgright : g.right = 1 := by
    apply psl2FieldAut_injective K
    simpa using hfield
  exact SemidirectProduct.ext hgleft hgright

@[expose] def semilinearEquivAut (K : Type u) [Field K] [Finite K] :
    PGammaL2 K ≃* MulAut (PSL2 K) :=
  MulEquiv.ofBijective (semilinearAction K)
    ⟨semilinearAction_injective K, semilinearAction_surjective K⟩

@[expose] def semilinearToOuter (K : Type u) [Field K] :
    PGammaL2 K →* Outer (PSL2 K) :=
  (QuotientGroup.mk' (inner (PSL2 K))).comp (semilinearAction K)

theorem semilinearToOuter_surjective (K : Type u) [Field K] [Finite K] :
    Function.Surjective (semilinearToOuter K) :=
  (QuotientGroup.mk'_surjective (inner (PSL2 K))).comp (semilinearAction_surjective K)

theorem semilinearToOuter_ker (K : Type u) [Field K] [Finite K] :
    (semilinearToOuter K).ker = pGammaL2PSLRange K := by
  ext g
  change (QuotientGroup.mk (semilinearAction K g) : Outer (PSL2 K)) = 1 ↔ _
  rw [QuotientGroup.eq_one_iff]
  constructor
  · rintro ⟨y, hy⟩
    apply (mem_pGammaL2PSLRange_iff K g).mpr
    refine ⟨y, ?_⟩
    apply semilinearAction_injective K
    rw [semilinearAction_inl, pglAction_toPGL]
    exact hy
  · intro hg
    obtain ⟨y, rfl⟩ := (mem_pGammaL2PSLRange_iff K g).mp hg
    refine ⟨y, ?_⟩
    rw [semilinearAction_inl, pglAction_toPGL]

@[expose] def outerEquivSemilinearQuotient (K : Type u) [Field K] [Finite K] :
    SemilinearQuotient K ≃* Outer (PSL2 K) :=
  (QuotientGroup.quotientMulEquivOfEq (semilinearToOuter_ker K).symm).trans
    (QuotientGroup.quotientKerEquivOfSurjective (semilinearToOuter K)
      (semilinearToOuter_surjective K))

theorem outer_secondDerived_eq_bot (K : Type u) [Field K] [Finite K] :
    Subgroup.derivedSeries (Outer (Matrix.ProjectiveSpecialLinearGroup (Fin 2) K)) 2 = ⊥ :=
  secondDerived_eq_bot_of_surjective (outerEquivSemilinearQuotient K).toMonoidHom
    (outerEquivSemilinearQuotient K).surjective (semilinearQuotient_secondDerived_eq_bot K)

theorem outer_solvable (K : Type u) [Field K] [Finite K] :
    Group.IsSolvable (Outer (Matrix.ProjectiveSpecialLinearGroup (Fin 2) K)) :=
  ⟨⟨2, outer_secondDerived_eq_bot K⟩⟩

theorem outer_secondDerived_eq_bot_of_equiv {G : Type v} [Group G]
    (K : Type u) [Field K] [Finite K] (e : G ≃* PSL2 K) :
    Subgroup.derivedSeries (Outer G) 2 = ⊥ :=
  secondDerived_eq_bot_of_surjective (equivalence e).symm.toMonoidHom
    (equivalence e).symm.surjective (outer_secondDerived_eq_bot K)

theorem outer_solvable_of_equiv {G : Type v} [Group G]
    (K : Type u) [Field K] [Finite K] (e : G ≃* PSL2 K) :
    Group.IsSolvable (Outer G) :=
  ⟨⟨2, outer_secondDerived_eq_bot_of_equiv K e⟩⟩

end

end CFSG.ComponentClassification.CatalogueSchreierLinearTwo
