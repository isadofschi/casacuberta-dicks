/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueSchreierLinearTwoSemilinear.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `map_derivedSeries_*` → `Subgroup.map_derivedSeries_*` (ambiguous with the deprecated root aliases).
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.Assembly.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2DerivedSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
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

public section

namespace CFSG.ComponentClassification.CatalogueSchreierLinearTwo

noncomputable section

open CFSG.GorensteinWalter
open scoped commutatorElement

universe u v

theorem fieldAut_isCyclic (K : Type u) [Field K] [Finite K] :
    IsCyclic (K ≃+* K) := by
  let : Fintype K := Fintype.ofFinite K
  obtain ⟨p, hpchar, n, hp, _hcard⟩ := FiniteField.card' K
  let : Fact p.Prime := ⟨hp⟩
  let : CharP K p := hpchar
  let : Algebra (ZMod p) K := ZMod.algebra K p
  let e : (K ≃+* K) ≃* (K ≃ₐ[ZMod p] K) := {
    toFun := fun sigma =>
      AlgEquiv.ofRingEquiv (f := sigma) (by
        intro x
        have h :
            (sigma.toRingHom.comp (algebraMap (ZMod p) K) : ZMod p →+* K) =
              algebraMap (ZMod p) K := RingHom.ext_zmod _ _
        exact DFunLike.congr_fun h x)
    invFun := fun sigma => sigma.toRingEquiv
    left_inv := by intro sigma; ext x; rfl
    right_inv := by intro sigma; ext x; rfl
    map_mul' := by intro sigma tau; ext x; rfl }
  exact e.isCyclic.mpr inferInstance

theorem pglPSLRange_normal (K : Type u) [Field K] :
    (Matrix.ProjectiveSpecialLinearGroup.toPGL
      (n := Fin 2) (R := K)).range.Normal := by
  let q : Matrix.GeneralLinearGroup (Fin 2) K →* PGL2 K :=
    Matrix.ProjGenLinGroup.mk
  let s : Matrix.SpecialLinearGroup (Fin 2) K →*
      Matrix.GeneralLinearGroup (Fin 2) K := Matrix.SpecialLinearGroup.toGL
  have hs : s.range.Normal := by
    rw [show s.range = Matrix.GeneralLinearGroup.det.ker from
      Matrix.SpecialLinearGroup.range_toGL_eq_ker_det]
    infer_instance
  have heq : s.range.map q =
      (Matrix.ProjectiveSpecialLinearGroup.toPGL
        (n := Fin 2) (R := K)).range := by
    ext x
    constructor
    · rintro ⟨_, ⟨a, rfl⟩, rfl⟩
      exact ⟨QuotientGroup.mk a, Matrix.ProjectiveSpecialLinearGroup.toPGL_mk a⟩
    · rintro ⟨a, rfl⟩
      obtain ⟨b, rfl⟩ := QuotientGroup.mk'_surjective
        (Subgroup.center (Matrix.SpecialLinearGroup (Fin 2) K)) a
      exact ⟨s b, ⟨b, rfl⟩, (Matrix.ProjectiveSpecialLinearGroup.toPGL_mk b).symm⟩
  rw [← heq]
  exact hs.map q Matrix.ProjGenLinGroup.mk_surjective

theorem semilinearPSLRange_normal (K : Type u) [Field K] :
    (pGammaL2PSLRange K).Normal := by
  let t : PSL2 K →* PGL2 K := Matrix.ProjectiveSpecialLinearGroup.toPGL
  have ht : t.range.Normal := pglPSLRange_normal K
  constructor
  intro x hx g
  obtain ⟨y, rfl⟩ := (mem_pGammaL2PSLRange_iff K x).mp hx
  have hfield : (pgl2FieldAut K g.right) (t y) ∈ t.range :=
    ⟨psl2FieldAut K g.right y, psl2FieldAut_toPGL g.right y⟩
  obtain ⟨z, hz⟩ := ht.conj_mem _ hfield g.left
  apply (mem_pGammaL2PSLRange_iff K _).mpr
  refine ⟨z, ?_⟩
  apply SemidirectProduct.ext
  · simpa [t] using hz
  · simp

noncomputable instance semilinearPSLRangeNormal (K : Type u) [Field K] :
    (pGammaL2PSLRange K).Normal := semilinearPSLRange_normal K

abbrev SemilinearQuotient (K : Type u) [Field K] :=
  PGammaL2 K ⧸ pGammaL2PSLRange K

@[expose] def quotientFieldProjection (K : Type u) [Field K] :
    SemilinearQuotient K →* (K ≃+* K) :=
  QuotientGroup.lift (pGammaL2PSLRange K) SemidirectProduct.rightHom (by
    rintro x ⟨y, rfl⟩
    simp [MonoidHom.mem_ker])

@[expose] def diagonalHom (K : Type u) [Field K] :
    PGL2 K →* SemilinearQuotient K :=
  (QuotientGroup.mk' (pGammaL2PSLRange K)).comp SemidirectProduct.inl

theorem quotientFieldProjection_ker (K : Type u) [Field K] :
    (quotientFieldProjection K).ker = (diagonalHom K).range := by
  ext x
  obtain ⟨g, rfl⟩ := QuotientGroup.mk'_surjective (pGammaL2PSLRange K) x
  constructor
  · intro hg
    have hright : g.right = 1 := hg
    refine ⟨g.left, ?_⟩
    change QuotientGroup.mk' (pGammaL2PSLRange K)
      (SemidirectProduct.inl g.left) = QuotientGroup.mk' (pGammaL2PSLRange K) g
    congr 1
    exact SemidirectProduct.ext rfl hright.symm
  · rintro ⟨y, hy⟩
    rw [← hy]
    change SemidirectProduct.rightHom (SemidirectProduct.inl y : PGammaL2 K) = 1
    simp

theorem quotientFieldProjection_surjective (K : Type u) [Field K] :
    Function.Surjective (quotientFieldProjection K) := by
  intro sigma
  refine ⟨QuotientGroup.mk' (pGammaL2PSLRange K) (SemidirectProduct.inr sigma), ?_⟩
  change SemidirectProduct.rightHom (SemidirectProduct.inr sigma : PGammaL2 K) = sigma
  simp

theorem diagonal_commutator_eq_bot (K : Type u) [Field K] [Finite K] :
    ⁅(diagonalHom K).range, (diagonalHom K).range⁆ = ⊥ := by
  rw [← map_commutator_eq]
  apply ((commutator (PGL2 K)).map_eq_bot_iff).mpr
  intro g hg
  obtain ⟨y, hy⟩ := pgl2_commutator_le_psl2_range K hg
  rw [MonoidHom.mem_ker]
  change QuotientGroup.mk' (pGammaL2PSLRange K) (SemidirectProduct.inl g) = 1
  apply (QuotientGroup.eq_one_iff _).mpr
  exact (mem_pGammaL2PSLRange_iff K _).mpr ⟨y, congrArg SemidirectProduct.inl hy⟩

theorem quotient_commutator_le_diagonal (K : Type u) [Field K] [Finite K] :
    commutator (SemilinearQuotient K) ≤ (diagonalHom K).range := by
  let : IsCyclic (K ≃+* K) := fieldAut_isCyclic K
  rw [← quotientFieldProjection_ker]
  exact Abelianization.commutator_subset_ker (quotientFieldProjection K)

theorem semilinearQuotient_secondDerived_eq_bot
    (K : Type u) [Field K] [Finite K] :
    Subgroup.derivedSeries (SemilinearQuotient K) 2 = ⊥ := by
  apply le_bot_iff.mp
  change ⁅commutator (SemilinearQuotient K), commutator (SemilinearQuotient K)⁆ ≤ ⊥
  exact (Subgroup.commutator_mono (quotient_commutator_le_diagonal K)
    (quotient_commutator_le_diagonal K)).trans (diagonal_commutator_eq_bot K).le

theorem semilinearQuotient_solvable (K : Type u) [Field K] [Finite K] :
    Group.IsSolvable (SemilinearQuotient K) :=
  ⟨⟨2, semilinearQuotient_secondDerived_eq_bot K⟩⟩

theorem secondDerived_eq_bot_of_surjective
    {G : Type u} {H : Type v} [Group G] [Group H]
    (f : G →* H) (hf : Function.Surjective f)
    (hG : Subgroup.derivedSeries G 2 = ⊥) : Subgroup.derivedSeries H 2 = ⊥ := by
  rw [← Subgroup.map_derivedSeries_eq hf, hG, Subgroup.map_bot]

end

end CFSG.ComponentClassification.CatalogueSchreierLinearTwo
