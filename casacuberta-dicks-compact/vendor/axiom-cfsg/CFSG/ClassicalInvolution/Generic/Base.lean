/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ClassicalInvolution/Generic/Base.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.ClassicalInvolution.Generic.Frame
public import CFSG.ClassicalInvolution.Generic.SL2Involution
public import CFSG.ClassicalInvolution.Generic.Weyl
public import CFSG.ClassicalInvolution.SL2Facts
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearInnerParameters
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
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
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Aut
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Cast.Order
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
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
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
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.Span.Defs
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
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
public import Mathlib.Tactic
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection

public section

namespace CFSG.ClassicalInvolution.Generic

variable {F : Type*} [Field F] {G : Type*} [Group G] {Ω : Set (Subgroup G)} {E : Subgroup G}
  {S : Set (Subgroup G)}

@[expose] def reflSet {ι W : Type*} [Group W] (s : ι → W) : Set W :=
  {r | ∃ (w : W) (i : ι), r = w * s i * w⁻¹}

theorem conj_mem_reflSet {ι W : Type*} [Group W] {s : ι → W} {r : W} (hr : r ∈ reflSet s) (w : W) :
    w * r * w⁻¹ ∈ reflSet s := by
  obtain ⟨u, i, rfl⟩ := hr
  exact ⟨w * u, i, by group⟩

theorem simple_mem_reflSet {ι W : Type*} [Group W] (s : ι → W) (i : ι) : s i ∈ reflSet s :=
  ⟨1, i, by simp⟩

theorem iSup_subgroupOf_self {ι : Type*} (U : ι → Subgroup G) :
    ⨆ i, (U i).subgroupOf (⨆ i, U i) = ⊤ := by
  rw [eq_top_iff]
  rintro ⟨x, hx⟩ -
  induction hx using Subgroup.iSup_induction' with
  | hp i x hx =>
    exact Subgroup.mem_iSup_of_mem i ((Subgroup.mem_subgroupOf).mpr hx)
  | h1 => exact one_mem _
  | hmul x y hx hy hx' hy' => exact mul_mem hx' hy'

variable [Finite F]

theorem ToralFrame.rho_le_of_le (Fr : ToralFrame F Ω E S) {J : Subgroup G} {L M : ↥S}
    (hL : (L : Subgroup G) ≤ J) (hM : (M : Subgroup G) ≤ J) :
    (Fr.rho L M : Subgroup G) ≤ J := by
  have hw : Fr.w L ∈ J := hL (normPart_le_left _ _ (Fr.w_mem L))
  rintro _ ⟨y, hy, rfl⟩
  have := J.mul_mem (J.mul_mem hw (hM hy)) (J.inv_mem hw)
  simpa using this

structure WeylData (Fr : ToralFrame F Ω E S) (ι : Type*) (W : Type*) [Group W] where
  s : ι → W
  gen : Subgroup.closure (Set.range s) = ⊤
  β : ↥S ≃ ↥(reflSet s)
  comm_iff : ∀ K L : ↥S, K ≠ L →
    (Commutes (K : Subgroup G) (L : Subgroup G) ↔ (β K : W) * β L = β L * β K)
  rho_eq : ∀ K L : ↥S, ((β (Fr.rho K L) : ↥(reflSet s)) : W) =
    (β K : W) * (β L : W) * (β K : W)⁻¹

namespace WeylData

variable {Fr : ToralFrame F Ω E S} {ι W : Type*} [Group W] (WD : WeylData Fr ι W)

@[expose] noncomputable def base (i : ι) : ↥S := WD.β.symm ⟨WD.s i, simple_mem_reflSet WD.s i⟩

theorem β_base (i : ι) : ((WD.β (WD.base i) : ↥(reflSet WD.s)) : W) = WD.s i := by
  rw [base, Equiv.apply_symm_apply]

@[expose] noncomputable def span : Subgroup G := ⨆ i, (WD.base i : Subgroup G)

theorem base_le_span (i : ι) : (WD.base i : Subgroup G) ≤ WD.span :=
  le_iSup (fun i => (WD.base i : Subgroup G)) i

theorem le_span (K : ↥S) : (K : Subgroup G) ≤ WD.span := by
  have key : ∀ w : W, w ∈ Subgroup.closure (Set.range WD.s) → ∀ M M' : ↥S,
      ((WD.β M' : ↥(reflSet WD.s)) : W) = w * WD.β M * w⁻¹ →
      ((M : Subgroup G) ≤ WD.span ↔ (M' : Subgroup G) ≤ WD.span) := by
    intro w hw
    induction hw using Subgroup.closure_induction with
    | mem x hx =>
      obtain ⟨j, rfl⟩ := hx
      intro M M' hM'
      have h1 : M' = Fr.rho (WD.base j) M := by
        apply WD.β.injective
        apply Subtype.ext
        rw [WD.rho_eq, WD.β_base, hM']
      subst h1
      have hL := WD.base_le_span j
      refine ⟨fun hM => Fr.rho_le_of_le hL hM, fun hM' => ?_⟩
      have h2 : Fr.rho (WD.base j) (Fr.rho (WD.base j) M) = M := by
        have := congrArg (fun π : Equiv.Perm ↥S => π M) (Fr.rho_mul_self (WD.base j))
        simpa using this
      rw [← h2]
      exact Fr.rho_le_of_le hL hM'
    | one =>
      intro M M' h
      have : M' = M := by
        apply WD.β.injective
        apply Subtype.ext
        simpa using h
      subst this
      exact Iff.rfl
    | mul x y _ _ hx hy =>
      intro M M' hM'
      have hmem : y * ((WD.β M : ↥(reflSet WD.s)) : W) * y⁻¹ ∈ reflSet WD.s :=
        conj_mem_reflSet (WD.β M).2 y
      set M'' : ↥S := WD.β.symm ⟨_, hmem⟩ with hM''def
      have hM'' : ((WD.β M'' : ↥(reflSet WD.s)) : W) = y * WD.β M * y⁻¹ := by
        rw [hM''def, Equiv.apply_symm_apply]
      refine (hy M M'' hM'').trans (hx M'' M' ?_)
      rw [hM'', hM']
      group
    | inv x _ hx =>
      intro M M' h
      refine (hx M' M ?_).symm
      rw [h]
      group
  obtain ⟨u, i, hu⟩ := (WD.β K).2
  have hu' : u ∈ Subgroup.closure (Set.range WD.s) := by
    rw [WD.gen]
    exact Subgroup.mem_top u
  have := key u hu' (WD.base i) K (by rw [WD.β_base]; exact hu)
  exact this.mp (WD.base_le_span i)

@[expose] noncomputable def wBase (j : ι) : Subgroup.normalizer (E : Set G) :=
  ⟨Fr.w (WD.base j), Fr.w_mem_normalizer (WD.base j)⟩

theorem exists_conj (K : ↥S) : ∃ (i : ι) (g : Subgroup.normalizer (E : Set G)),
    g ∈ Subgroup.closure (Set.range WD.wBase) ∧ Fr.act g (WD.base i) = K := by
  have key : ∀ w : W, w ∈ Subgroup.closure (Set.range WD.s) → ∀ M M' : ↥S,
      ((WD.β M' : ↥(reflSet WD.s)) : W) = w * WD.β M * w⁻¹ →
      ∃ g ∈ Subgroup.closure (Set.range WD.wBase), Fr.act g M = M' := by
    intro w hw
    induction hw using Subgroup.closure_induction with
    | mem x hx =>
      obtain ⟨j, rfl⟩ := hx
      intro M M' hM'
      have h1 : M' = Fr.rho (WD.base j) M := by
        apply WD.β.injective
        apply Subtype.ext
        rw [WD.rho_eq, WD.β_base, hM']
      exact ⟨WD.wBase j, Subgroup.subset_closure ⟨j, rfl⟩, h1.symm⟩
    | one =>
      intro M M' h
      have : M' = M := by
        apply WD.β.injective
        apply Subtype.ext
        simpa using h
      exact ⟨1, one_mem _, by rw [map_one]; exact this.symm⟩
    | mul x y _ _ hx hy =>
      intro M M' hM'
      have hmem : y * ((WD.β M : ↥(reflSet WD.s)) : W) * y⁻¹ ∈ reflSet WD.s :=
        conj_mem_reflSet (WD.β M).2 y
      set M'' : ↥S := WD.β.symm ⟨_, hmem⟩ with hM''def
      have hM'' : ((WD.β M'' : ↥(reflSet WD.s)) : W) = y * WD.β M * y⁻¹ := by
        rw [hM''def, Equiv.apply_symm_apply]
      obtain ⟨g₂, hg₂, h₂⟩ := hy M M'' hM''
      obtain ⟨g₁, hg₁, h₁⟩ := hx M'' M' (by rw [hM'', hM']; group)
      refine ⟨g₁ * g₂, mul_mem hg₁ hg₂, ?_⟩
      rw [map_mul, Equiv.Perm.mul_apply, h₂, h₁]
    | inv x _ hx =>
      intro M M' h
      obtain ⟨g, hg, hgM⟩ := hx M' M (by rw [h]; group)
      refine ⟨g⁻¹, inv_mem hg, ?_⟩
      rw [map_inv, Equiv.Perm.inv_eq_iff_eq]
      exact hgM.symm
  obtain ⟨u, i, hu⟩ := (WD.β K).2
  have hu' : u ∈ Subgroup.closure (Set.range WD.s) := by
    rw [WD.gen]
    exact Subgroup.mem_top u
  obtain ⟨g, hg, hgK⟩ := key u hu' (WD.base i) K (by rw [WD.β_base]; exact hu)
  exact ⟨i, g, hg, hgK⟩

theorem span_eq_sSup : WD.span = sSup S := by
  refine le_antisymm (iSup_le fun i => le_sSup (WD.base i).2) (sSup_le fun K hK => ?_)
  exact WD.le_span ⟨K, hK⟩

theorem base_commutes (hs : Function.Injective WD.s) {i j : ι} (hij : i ≠ j)
    (h : WD.s i * WD.s j = WD.s j * WD.s i) :
    Commutes (WD.base i : Subgroup G) (WD.base j : Subgroup G) := by
  have hne : WD.base i ≠ WD.base j := fun h' => hij (hs (by rw [← WD.β_base i, ← WD.β_base j, h']))
  exact (WD.comm_iff _ _ hne).mpr (by rw [WD.β_base, WD.β_base]; exact h)

theorem base_not_commutes {i j : ι} (h : WD.s i * WD.s j ≠ WD.s j * WD.s i) :
    WD.base i ≠ WD.base j ∧ ¬ Commutes (WD.base i : Subgroup G) (WD.base j : Subgroup G) := by
  have hne : WD.base i ≠ WD.base j := by
    intro h'
    apply h
    have := congrArg (fun K => ((WD.β K : ↥(reflSet WD.s)) : W)) h'
    simp only [WD.β_base] at this
    rw [this]
  exact ⟨hne, fun hc => h (by
    have := (WD.comm_iff _ _ hne).mp hc
    rwa [WD.β_base, WD.β_base] at this)⟩

@[expose] noncomputable def baseIn (i : ι) : Subgroup ↥WD.span :=
  (WD.base i : Subgroup G).subgroupOf WD.span

theorem iSup_baseIn : ⨆ i, WD.baseIn i = ⊤ :=
  iSup_subgroupOf_self (fun i => (WD.base i : Subgroup G))

theorem baseIn_commute {i j : ι} (h : Commutes (WD.base i : Subgroup G) (WD.base j : Subgroup G)) :
    ∀ a ∈ WD.baseIn i, ∀ b ∈ WD.baseIn j, a * b = b * a :=
  fun a ha b hb => Subtype.ext (h a.1 ha b.1 hb)

end WeylData

end CFSG.ClassicalInvolution.Generic
