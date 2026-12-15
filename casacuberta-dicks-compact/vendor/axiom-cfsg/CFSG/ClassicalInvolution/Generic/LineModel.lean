/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ClassicalInvolution/Generic/LineModel.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.ClassicalInvolution.Generic.Frame
public import CFSG.ClassicalInvolution.Generic.FrameTorus
public import CFSG.ClassicalInvolution.Generic.QuadraticNorm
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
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

section Transport

variable {H G : Type*} [Group H] [Group G]

theorem conjSub_map (θ : H →* G) (x : H) (B : Subgroup H) :
    conjSub (θ x) (B.map θ) = (conjSub x B).map θ := by
  ext y
  constructor
  · rintro ⟨_, ⟨b, hb, rfl⟩, rfl⟩
    exact ⟨x * b * x⁻¹, conj_mem_conjSub hb, by simp⟩
  · rintro ⟨_, ⟨b, hb, rfl⟩, rfl⟩
    exact ⟨θ b, ⟨b, hb, rfl⟩, by simp⟩

theorem conjSub_eq_self_of_forall {x : H} {B : Subgroup H} (hx : ∀ m ∈ B, x * m * x⁻¹ ∈ B)
    (hx' : ∀ m ∈ B, x⁻¹ * m * x ∈ B) : conjSub x B = B := by
  ext y
  rw [mem_conjSub_iff]
  constructor
  · intro h
    have := hx _ h
    simpa [mul_assoc] using this
  · intro h
    exact hx' y h

theorem mem_normalizer_map {θ : H →* G} {D : Subgroup H} {ω : H}
    (hω : ∀ d ∈ D, ω * d * ω⁻¹ ∈ D) (hω' : ∀ d ∈ D, ω⁻¹ * d * ω ∈ D) :
    θ ω ∈ Subgroup.normalizer ((D.map θ : Subgroup G) : Set G) := by
  rw [Subgroup.mem_normalizer_iff]
  intro y
  constructor
  · rintro ⟨d, hd, rfl⟩
    exact ⟨ω * d * ω⁻¹, hω d hd, by simp⟩
  · rintro ⟨d', hd', hy⟩
    refine ⟨ω⁻¹ * d' * ω, hω' d' hd', ?_⟩
    rw [map_mul, map_mul, map_inv, hy]
    group

end Transport

section Model

variable {F : Type*} [Field F] {H G : Type*} [Group H] [Group G]

theorem isLine_of_model [Finite F] {E K L : Subgroup G} (hK : InSigma F E K)
    (hL : InSigma F E L) (hodd : Odd (Nat.card F)) (h5 : 5 ≤ Nat.card F) {θ : H →* G}
    {B₁ B₂ D₁ D₂ : Subgroup H} {w₁ w₂ : H} (hker : θ.ker ≤ Subgroup.center H)
    (hB₁ : ∀ b ∈ B₁, b ∈ Subgroup.center H → b = 1)
    (hB₂ : ∀ b ∈ B₂, b ∈ Subgroup.center H → b = 1) (hD₁ : D₁ ≤ B₁) (hD₂ : D₂ ≤ B₂)
    (hKB : B₁.map θ = K) (hLB : B₂.map θ = L) (hHK : centPart K E = D₁.map θ)
    (hHL : centPart L E = D₂.map θ) (tor₁ : ∀ d ∈ D₁, ∀ m ∈ B₂, d * m * d⁻¹ ∈ B₂)
    (tor₂ : ∀ d ∈ D₂, ∀ m ∈ B₁, d * m * d⁻¹ ∈ B₁) (hw₁ : w₁ ∈ B₁) (hw₂ : w₂ ∈ B₂)
    (nw₁ : ∀ d ∈ D₁, w₁ * d * w₁⁻¹ ∈ D₁) (nw₁' : ∀ d ∈ D₁, w₁⁻¹ * d * w₁ ∈ D₁)
    (nw₂ : ∀ d ∈ D₂, w₂ * d * w₂⁻¹ ∈ D₂) (nw₂' : ∀ d ∈ D₂, w₂⁻¹ * d * w₂ ∈ D₂)
    (ndw₁ : w₁ ∉ D₁) (ndw₂ : w₂ ∉ D₂) (swap : conjSub w₁ B₂ = conjSub w₂ B₁)
    (cube : (w₁ * w₂) ^ 3 = 1) : IsLine E K L ∧ IsLine E L K := by
  subst hKB hLB
  have tL : ∀ c ∈ centPart (B₁.map θ) E, conjSub c (B₂.map θ) = B₂.map θ := by
    intro c hc
    rw [hHK] at hc
    obtain ⟨d, hd, rfl⟩ := hc
    rw [conjSub_map, conjSub_eq_self_of_forall (fun m hm => tor₁ d hd m hm)
      (fun m hm => by simpa using tor₁ d⁻¹ (D₁.inv_mem hd) m hm)]
  have tR : ∀ c ∈ centPart (B₂.map θ) E, conjSub c (B₁.map θ) = B₁.map θ := by
    intro c hc
    rw [hHL] at hc
    obtain ⟨d, hd, rfl⟩ := hc
    rw [conjSub_map, conjSub_eq_self_of_forall (fun m hm => tor₂ d hd m hm)
      (fun m hm => by simpa using tor₂ d⁻¹ (D₂.inv_mem hd) m hm)]
  have hwK_mem : θ w₁ ∈ normPart (B₁.map θ) E := by
    rw [hK.normPart_eq hodd h5, Subgroup.mem_inf, hHK]
    exact ⟨⟨w₁, hw₁, rfl⟩, mem_normalizer_map nw₁ nw₁'⟩
  have hwL_mem : θ w₂ ∈ normPart (B₂.map θ) E := by
    rw [hL.normPart_eq hodd h5, Subgroup.mem_inf, hHL]
    exact ⟨⟨w₂, hw₂, rfl⟩, mem_normalizer_map nw₂ nw₂'⟩
  have hwK_nc : θ w₁ ∉ centPart (B₁.map θ) E := by
    rw [hHK]
    rintro ⟨d, hd, hdθ⟩
    have hz : w₁ * d⁻¹ ∈ θ.ker := by
      rw [MonoidHom.mem_ker, map_mul, map_inv, hdθ, mul_inv_cancel]
    have h1 : w₁ * d⁻¹ = 1 := hB₁ _ (B₁.mul_mem hw₁ (B₁.inv_mem (hD₁ hd))) (hker hz)
    exact ndw₁ (mul_inv_eq_one.mp h1 ▸ hd)
  have hwL_nc : θ w₂ ∉ centPart (B₂.map θ) E := by
    rw [hHL]
    rintro ⟨d, hd, hdθ⟩
    have hz : w₂ * d⁻¹ ∈ θ.ker := by
      rw [MonoidHom.mem_ker, map_mul, map_inv, hdθ, mul_inv_cancel]
    have h1 : w₂ * d⁻¹ = 1 := hB₂ _ (B₂.mul_mem hw₂ (B₂.inv_mem (hD₂ hd))) (hker hz)
    exact ndw₂ (mul_inv_eq_one.mp h1 ▸ hd)
  have hswap : conjSub (θ w₁) (B₂.map θ) = conjSub (θ w₂) (B₁.map θ) := by
    rw [conjSub_map, conjSub_map, swap]
  have hcube : (θ w₁ * θ w₂) ^ 3 = 1 := by
    rw [← map_mul, ← map_pow, cube, map_one]
  have hcube' : (θ w₂ * θ w₁) ^ 3 = 1 := by
    have h1 : (θ w₂ * θ w₁) ^ 3 = (θ w₁)⁻¹ * (θ w₁ * θ w₂) ^ 3 * θ w₁ := by
      simp only [pow_succ, pow_zero, one_mul]
      group
    rw [h1, hcube]
    group
  refine ⟨⟨tL, tR, θ w₁, hwK_mem, hwK_nc, θ w₂, hwL_mem, hwL_nc, hswap, ?_⟩,
    ⟨tR, tL, θ w₂, hwL_mem, hwL_nc, θ w₁, hwK_mem, hwK_nc, hswap.symm, ?_⟩⟩
  · rw [hcube]
    exact one_mem _
  · rw [hcube']
    exact one_mem _

end Model

end CFSG.ClassicalInvolution.Generic
