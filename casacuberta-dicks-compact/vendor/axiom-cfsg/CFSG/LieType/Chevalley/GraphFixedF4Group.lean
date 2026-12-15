/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/GraphFixedF4Group.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedF4GroupDescent
public import CFSG.LieType.Chevalley.GraphFixedF4GroupRestriction
public import CFSG.LieType.Chevalley.GraphFixedF4GroupTorus
public import CFSG.LieType.Chevalley.GraphFixedF4Intertwiner
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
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
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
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
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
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
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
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

theorem exists_frobenius_of_ringChar (k L : Type) [Field k] [Finite k] (hk : ringChar k = 2)
    [Field L] [Algebra k L] : ∃ Fr : L →+* L, ∀ c, Fr c = c ^ Nat.card k := by
  have : Fintype k := Fintype.ofFinite k
  have : CharP k 2 := ringChar.of_eq hk
  have : CharP L 2 := charP_of_injective_algebraMap (algebraMap k L).injective 2
  have : ExpChar L 2 := ExpChar.prime Nat.prime_two
  obtain ⟨n, -, hn⟩ := FiniteField.card k 2
  refine ⟨iterateFrobenius L 2 n, fun c => ?_⟩
  rw [iterateFrobenius_def, Nat.card_eq_fintype_card, hn]

theorem eq_of_f4OrbitUnit
    {K : Type} [Field K] {M : Type*} [Group M]
    {Φ Φ' : twistedFixedGroup TwistTag.E6 K (RingHom.id K) →* M}
    (hx : ∀ j c (hx : f4OrbitXUnit K j c ∈ twistedFixedGroup TwistTag.E6 K (RingHom.id K)),
      Φ ⟨_, hx⟩ = Φ' ⟨_, hx⟩)
    (hy : ∀ j c (hy : f4OrbitYUnit K j c ∈ twistedFixedGroup TwistTag.E6 K (RingHom.id K)),
      Φ ⟨_, hy⟩ = Φ' ⟨_, hy⟩)
    (g : twistedFixedGroup TwistTag.E6 K (RingHom.id K)) : Φ g = Φ' g := by
  set H := MonoidHom.eqLocus Φ Φ'
  have hle : twistedFixedGroup TwistTag.E6 K (RingHom.id K) ≤
      H.map (twistedFixedGroup TwistTag.E6 K (RingHom.id K)).subtype := by
    conv_lhs => rw [twistedFixedGroup_id_eq_closure]
    refine (Subgroup.closure_le _).2 ?_
    rintro _ ⟨j, c, rfl | rfl⟩
    · exact ⟨⟨_, f4OrbitXUnit_mem j c⟩, hx j c _, rfl⟩
    · exact ⟨⟨_, f4OrbitYUnit_mem j c⟩, hy j c _, rfl⟩
  obtain ⟨h, hh, hgh⟩ := hle g.2
  rw [show g = h from Subtype.ext hgh.symm]
  exact hh

theorem even_E6_pure_graph_fixed_group_exact_F4
    (K : Type) [Field K] (hK : ringChar K = 2) :
    twistedFixedGroup TwistTag.E6 K (RingHom.id K) =
      graphFixedRootGroup TwistTag.E6 K (RingHom.id K) ∧
    (∀ g ∈ twistedFixedGroup TwistTag.E6 K (RingHom.id K), ∀ v ∈ e6GraphFixedModule K,
      (g : Module.End K (RootModule TwistTag.E6.tag K)) v ∈ e6GraphFixedModule K) ∧
    (∀ g : twistedFixedGroup TwistTag.E6 K (RingHom.id K),
      f4ToE6Module K ∘ₗ (e6FixedToF4 K g : Module.End K (RootModule Tag.F4 K)) =
        ((g : ModGL TwistTag.E6.tag K) : Module.End K (RootModule TwistTag.E6.tag K)) ∘ₗ
          f4ToE6Module K) ∧
    (∀ (j : Fin Tag.F4.rank) (c : K),
      f4OrbitXUnit K j c ∈ twistedFixedGroup TwistTag.E6 K (RingHom.id K) ∧
      f4OrbitYUnit K j c ∈ twistedFixedGroup TwistTag.E6 K (RingHom.id K) ∧
      ((f4OrbitXUnit K j c : ModGL TwistTag.E6.tag K) :
        Module.End K (RootModule TwistTag.E6.tag K)) = f4OrbitX K j c ∧
      ((f4OrbitYUnit K j c : ModGL TwistTag.E6.tag K) :
        Module.End K (RootModule TwistTag.E6.tag K)) = f4OrbitY K j c) ∧
    (∃ Ψ : twistedFixedGroup TwistTag.E6 K (RingHom.id K) ≃* adjointGroup Tag.F4 K,
      (∀ g, (Ψ g : ModGL Tag.F4 K) = e6FixedToF4 K g) ∧
      (∀ (j : Fin Tag.F4.rank) (c : K)
        (hx : f4OrbitXUnit K j c ∈ twistedFixedGroup TwistTag.E6 K (RingHom.id K)),
        (Ψ ⟨_, hx⟩ : ModGL Tag.F4 K) = xUnit Tag.F4 K j c) ∧
      (∀ (j : Fin Tag.F4.rank) (c : K)
        (hy : f4OrbitYUnit K j c ∈ twistedFixedGroup TwistTag.E6 K (RingHom.id K)),
        (Ψ ⟨_, hy⟩ : ModGL Tag.F4 K) = yUnit Tag.F4 K j c) ∧
      ∀ Φ : twistedFixedGroup TwistTag.E6 K (RingHom.id K) →* ModGL Tag.F4 K,
        (∀ (j : Fin Tag.F4.rank) (c : K)
          (hx : f4OrbitXUnit K j c ∈ twistedFixedGroup TwistTag.E6 K (RingHom.id K)),
          Φ ⟨_, hx⟩ = xUnit Tag.F4 K j c) →
        (∀ (j : Fin Tag.F4.rank) (c : K)
          (hy : f4OrbitYUnit K j c ∈ twistedFixedGroup TwistTag.E6 K (RingHom.id K)),
          Φ ⟨_, hy⟩ = yUnit Tag.F4 K j c) →
        ∀ g, Φ g = Ψ g) ∧
    (∀ (L : Type) [Field L] (f : K →+* L),
      (∀ g ∈ twistedFixedGroup TwistTag.E6 K (RingHom.id K),
        baseChangeGL f g ∈ twistedFixedGroup TwistTag.E6 L (RingHom.id L)) ∧
      (∀ g ∈ adjointGroup Tag.F4 K, baseChangeGL f g ∈ adjointGroup Tag.F4 L) ∧
      ∀ (g : twistedFixedGroup TwistTag.E6 K (RingHom.id K))
        (g' : twistedFixedGroup TwistTag.E6 L (RingHom.id L)),
        (g' : ModGL TwistTag.E6.tag L) = baseChangeGL f g →
          e6FixedToF4 L g' = baseChangeGL f (e6FixedToF4 K g)) ∧
    (∀ σ : K ≃+* K,
      (∀ g ∈ twistedFixedGroup TwistTag.E6 K (RingHom.id K),
        Units.map (entrywiseHom σ.toRingHom) g ∈ twistedFixedGroup TwistTag.E6 K (RingHom.id K)) ∧
      ∀ g g' : twistedFixedGroup TwistTag.E6 K (RingHom.id K),
        (g' : ModGL TwistTag.E6.tag K) = Units.map (entrywiseHom σ.toRingHom) g →
          e6FixedToF4 K g' = Units.map (entrywiseHom σ.toRingHom) (e6FixedToF4 K g)) ∧
    ∀ (k : Type) [Field k] [Finite k], ringChar k = 2 →
      ∀ (L : Type) [Field L] [Algebra k L] [IsAlgClosure k L],
        (∃ Fr : L →+* L, ∀ c, Fr c = c ^ Nat.card k) ∧
        ∀ Fr : L →+* L, (∀ c, Fr c = c ^ Nat.card k) →
          twistedFixedGroup TwistTag.E6 L (RingHom.id L) ⊓
              (Units.map (entrywiseHom Fr)).eqLocus (MonoidHom.id _) =
            (twistedFixedGroup TwistTag.E6 k (RingHom.id k)).map
              (baseChangeGL (algebraMap k L)) := by
  have h2 : (2 : K) = 0 := two_eq_zero_of_ringChar hK
  have hnat : ∀ (L : Type) [Field L] (f : K →+* L)
      (g : twistedFixedGroup TwistTag.E6 K (RingHom.id K))
      (g' : twistedFixedGroup TwistTag.E6 L (RingHom.id L)),
      (g' : ModGL TwistTag.E6.tag L) = baseChangeGL f g →
        e6FixedToF4 L g' = baseChangeGL f (e6FixedToF4 K g) := by
    intro L _ f g g' hg'
    rw [show g' = ⟨baseChangeGL f g, baseChangeGL_mem_twistedFixedGroup f g.2⟩ from
      Subtype.ext hg']
    exact e6FixedToF4_baseChangeGL f g
  refine ⟨e6_twistedFixedGroup_id_eq_graphFixedRootGroup K,
    fun g hg v hv => e6EndHom_apply_mem hg hv, f4ToE6Module_comp_e6FixedToF4,
    fun j c => ⟨f4OrbitXUnit_mem j c, f4OrbitYUnit_mem j c, e6EndHom_f4OrbitXUnit j c,
      e6EndHom_f4OrbitYUnit j c⟩,
    ⟨e6FixedF4Equiv K h2, coe_e6FixedF4Equiv h2, fun j c _ => e6FixedToF4_f4OrbitXUnit h2 j c,
      fun j c _ => e6FixedToF4_f4OrbitYUnit h2 j c, fun Φ hΦx hΦy g => ?_⟩,
    fun L _ f => ⟨fun g hg => baseChangeGL_mem_twistedFixedGroup f hg,
      fun g hg => baseChangeGL_mem_adjointGroup f hg, hnat L f⟩,
    fun σ => ⟨fun g hg => baseChangeGL_mem_twistedFixedGroup σ.toRingHom hg,
      fun g g' hg' => hnat K σ.toRingHom g g' hg'⟩,
    fun k _ _ hk L _ _ _ => ⟨exists_frobenius_of_ringChar k L hk, fun Fr hFr => ?_⟩⟩
  ·
    refine eq_of_f4OrbitUnit (Φ' := (adjointGroup Tag.F4 K).subtype.comp
      (e6FixedF4Equiv K h2).toMonoidHom) (fun j c hx => ?_) (fun j c hy => ?_) g
    · rw [hΦx j c hx]
      exact (e6FixedToF4_f4OrbitXUnit h2 j c).symm
    · rw [hΦy j c hy]
      exact (e6FixedToF4_f4OrbitYUnit h2 j c).symm
  · have := IsAlgClosure.isAlgClosed k (K := L)
    exact e6_frobenius_fixed_eq_map hk Fr hFr

end CFSG.LieType.Chevalley
