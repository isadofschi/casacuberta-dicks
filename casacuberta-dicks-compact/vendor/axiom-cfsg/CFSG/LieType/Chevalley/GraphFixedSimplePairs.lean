/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/GraphFixedSimplePairs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.FoldedLengthSigns
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedBorelOvergroups
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitCollection
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedRankOneScalar
public import CFSG.LieType.Chevalley.GraphFixedReducedWord
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedSimpleBruhat
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RelativeWeylTwist
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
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

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint CFSG.Blueprint.Chevalley

variable {t : TwistTag} {K : Type} [Field K] {σ : K →+* K}

variable (t K σ) in
@[expose] def orbitRankOneGroup
    (a : Fin t.foldedTag.rank) : Subgroup (ModGL t.tag K) :=
  Subgroup.closure (Set.range (fun c : orbitField t K σ a => (orbitX t K σ a c : ModGL t.tag K)) ∪
    Set.range (fun c : orbitField t K σ a => (orbitY t K σ a c : ModGL t.tag K)))

theorem orbitN_one_mem_orbitRankOneGroup
    (a : Fin t.foldedTag.rank) :
    (orbitN t K σ a 1 : ModGL t.tag K) ∈ orbitRankOneGroup t K σ a := by
  rw [orbitN, Subgroup.coe_mul, Subgroup.coe_mul]
  exact mul_mem (mul_mem (Subgroup.subset_closure (Or.inl ⟨_, rfl⟩))
    (Subgroup.subset_closure (Or.inr ⟨_, rfl⟩))) (Subgroup.subset_closure (Or.inl ⟨_, rfl⟩))

theorem canonicalRep_list_prod_orbitReflection :
    ∀ ω : List (Fin t.foldedTag.rank),
      ω.length = t.orbitLength (ω.map t.orbitReflection).prod →
        canonicalRep (coxeterSystem t.tag) K (ω.map t.orbitReflection).prod =
          (ω.map fun a => canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a)).prod
  | [], _ => by rw [List.map_nil, List.prod_nil, List.map_nil, List.prod_nil, canonicalRep_one]
  | a :: ω, hlen => by
    set w' := (ω.map t.orbitReflection).prod
    have hw' : w' ∈ relWeylTwist t := t.list_prod_orbitReflection_mem ω
    have hww' : ((a :: ω).map t.orbitReflection).prod = t.orbitReflection a * w' := by
      rw [List.map_cons, List.prod_cons]
    rw [hww', List.length_cons] at hlen
    have hle : t.orbitLength w' ≤ ω.length := orbitLength_le t ω
    have hle' := orbitLength_orbitReflection_mul_le hw' a
    have hlen' : ω.length = t.orbitLength w' := by omega
    have hup : t.orbitLength (t.orbitReflection a * w') = t.orbitLength w' + 1 := by omega
    have hpos := forall_height_inv_smul_pos_of_orbitLength hw' hup
    have hl := (length_orbitReflection_mul_of_pos t hw' hpos).2
    have hadd : (coxeterSystem t.tag).length (t.orbitReflection a * w') =
        (coxeterSystem t.tag).length (t.orbitReflection a) + (coxeterSystem t.tag).length w' := by
      rw [hl, length_orbitReflection, add_comm]
    rw [hww', canonicalRep_mul_of_length_eq hadd, List.map_cons, List.prod_cons,
      canonicalRep_list_prod_orbitReflection ω hlen']

theorem canonicalRep_mem_iSup_orbitRankOneGroup
    {w : WeylGroup t.tag} (hw : w ∈ relWeylTwist t) :
    canonicalRep (coxeterSystem t.tag) K w ∈ ⨆ a, orbitRankOneGroup t K σ a := by
  obtain ⟨ω, rfl, hlen⟩ := exists_reduced_orbitWord hw
  rw [canonicalRep_list_prod_orbitReflection ω hlen]
  refine Subgroup.list_prod_mem _ fun x hx => ?_
  obtain ⟨a, -, rfl⟩ := List.mem_map.1 hx
  rw [canonicalRep_orbitReflection_eq_orbitN t σ a]
  exact Subgroup.mem_iSup_of_mem a (orbitN_one_mem_orbitRankOneGroup a)

theorem graphFixedRootGroup_eq_iSup_orbitRankOneGroup
    (hσ : Function.Surjective σ) :
    graphFixedRootGroup t K σ = ⨆ a, orbitRankOneGroup t K σ a := by
  refine le_antisymm ?_ (iSup_le fun a => (Subgroup.closure_le _).2 ?_)
  · rw [graphFixedRootGroup_eq_closure σ hσ, Subgroup.closure_le]
    rintro _ ⟨w, hw, a, c, rfl⟩
    have hn := canonicalRep_mem_iSup_orbitRankOneGroup (K := K) (σ := σ) hw
    exact mul_mem (mul_mem hn (Subgroup.mem_iSup_of_mem a
      (Subgroup.subset_closure (Or.inl ⟨c, rfl⟩)))) (inv_mem hn)
  · rintro _ (⟨c, rfl⟩ | ⟨c, rfl⟩)
    · exact graphFixedPosUnipotent_le_graphFixedRootGroup t K σ
        (orbitX_mem_graphFixedPosUnipotent t σ a c)
    · exact graphFixedNegUnipotent_le_graphFixedRootGroup t K σ
        (orbitY_mem_graphFixedNegUnipotent t σ a c)

theorem exceptional_fixed_simple_pair_generation
    (t : TwistTag) (K : Type) [Field K]
    (σ : K ≃+* K) :
    graphFixedRootGroup t K σ.toRingHom = ⨆ a, orbitRankOneGroup t K σ.toRingHom a ∧
    (∀ w ∈ relWeylTwist t,
      canonicalRep (coxeterSystem t.tag) K w ∈ ⨆ a, orbitRankOneGroup t K σ.toRingHom a) ∧
    ∀ ω : List (Fin t.foldedTag.rank),
      ω.length = t.orbitLength (ω.map t.orbitReflection).prod →
        canonicalRep (coxeterSystem t.tag) K (ω.map t.orbitReflection).prod =
          (ω.map fun a => (orbitN t K σ.toRingHom a 1 : ModGL t.tag K)).prod := by
  refine ⟨graphFixedRootGroup_eq_iSup_orbitRankOneGroup σ.surjective,
    fun w hw => canonicalRep_mem_iSup_orbitRankOneGroup hw, fun ω hω => ?_⟩
  rw [canonicalRep_list_prod_orbitReflection ω hω]
  exact congrArg List.prod (List.map_congr_left fun a _ =>
    canonicalRep_orbitReflection_eq_orbitN t σ.toRingHom a)

end CFSG.LieType.Chevalley
