/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Timmesfeld/Orders/ExceptionalTwistedUnipotent.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.FoldedRootOrbits
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedCoordinateDetection
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitCollection
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedParameterFields
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.PositiveRootCollection
public import CFSG.LieType.Chevalley.RelativeWeylTwist
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.TwistMap
public import CFSG.LieType.Chevalley.WeylInversion
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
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

namespace CFSG.Timmesfeld.ExceptionalOrders

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley

variable {t : TwistTag} {K : Type} [Field K]

theorem card_orbitField {p f : ℕ} (hp : p.Prime) (hf : 1 ≤ f)
    (hK : Nat.card K = (p ^ f) ^ t.order) {σ : K →+* K} (hσ : ∀ c, σ c = c ^ (p ^ f))
    (a : Fin t.foldedTag.rank) :
    Nat.card (orbitField t K σ a) = (p ^ f) ^ (t.orbit a).card := by
  obtain ⟨σ', hσ', -, hcard, -⟩ := finite_graph_field_parameter_fields t hp hf K hK
  have e : σ = σ'.toRingHom := RingHom.ext fun c => by
    rw [hσ]
    exact (hσ' c).symm
  rw [e]
  exact hcard a

variable {σ : K →+* K} {q : ℕ}

theorem card_diagramOrbit_inf (hq : ∀ a, Nat.card (orbitField t K σ a) = q ^ (t.orbit a).card)
    {α : Fin t.tag.rank → ℤ} (hα : IsRoot t.tag α) :
    Nat.card ↥(rootSpan t.tag K (t.diagramOrbit α : Set (Fin t.tag.rank → ℤ)) ⊓
      twistedFixedGroup t K σ) = q ^ (t.diagramOrbit α).card := by
  obtain ⟨w, hw, a, heq, hcard, -⟩ := (diagram_root_orbit_reduction t).1 α hα
  have hset : (t.diagramOrbit α : Set (Fin t.tag.rank → ℤ)) =
      (fun i => w • (Pi.single i 1 : Fin t.tag.rank → ℤ)) '' ↑(t.orbit a) := by
    rw [heq, Finset.coe_image]
  rw [hset, ← Nat.card_congr (orbitConjEquiv t σ a hw).toEquiv, hcard]
  exact (Nat.card_congr Multiplicative.toAdd).trans (hq a)

theorem card_rootSpan_inf_twistedFixedGroup (hσ : Function.Surjective σ)
    (hq : ∀ a, Nat.card (orbitField t K σ a) = q ^ (t.orbit a).card)
    {S : Set (Fin t.tag.rank → ℤ)} (hS : ∀ α ∈ S, IsRoot t.tag α ∧ 0 < height α)
    (hSρ : ∀ α ∈ S, permLattice t.perm α ∈ S)
    (hclosed : ∀ α ∈ S, ∀ β ∈ S, ∀ a b : ℕ, 1 ≤ a → 1 ≤ b → IsRoot t.tag (a • α + b • β) →
      a • α + b • β ∈ S) :
    Nat.card ↥(rootSpan t.tag K S ⊓ twistedFixedGroup t K σ) = q ^ S.ncard := by
  classical
  set 𝒪 : Set (Finset (Fin t.tag.rank → ℤ)) :=
    {O' | O' ∈ t.diagramRootOrbits ∧ (O' : Set (Fin t.tag.rank → ℤ)) ⊆ S}
  have hfin : 𝒪.Finite := by
    refine ((finite_setOf_isRoot t.tag).image fun α => t.diagramOrbit α).subset ?_
    rintro O ⟨⟨α, hα, rfl⟩, -⟩
    exact ⟨α, hα, rfl⟩
  set F := hfin.toFinset
  set O : Fin F.card → Finset (Fin t.tag.rank → ℤ) := fun j => (F.equivFin.symm j : _)
  have hO : Function.Injective O := fun i j h => F.equivFin.symm.injective (Subtype.ext h)
  have hrange : Set.range O = 𝒪 := by
    ext O'
    refine ⟨fun ⟨j, hj⟩ => hj ▸ hfin.mem_toFinset.1 (F.equivFin.symm j).2, fun h =>
      ⟨F.equivFin ⟨O', hfin.mem_toFinset.2 h⟩, by simp [O]⟩⟩
  have hbij := bijOn_prod_graphFixed hσ hS hSρ hclosed O hO hrange
  have hmemO : ∀ j, O j ∈ 𝒪 := fun j => hrange ▸ Set.mem_range_self j
  have hcardO : ∀ j, Nat.card ↥(rootSpan t.tag K (O j : Set (Fin t.tag.rank → ℤ)) ⊓
      twistedFixedGroup t K σ) = q ^ (O j).card := fun j => by
    obtain ⟨⟨α, hα, hαO⟩, -⟩ := hmemO j
    rw [← hαO]
    exact card_diagramOrbit_inf hq hα
  have hS_eq : S = ↑(F.biUnion id) := by
    ext α
    simp only [Finset.coe_biUnion, Finset.mem_coe, id, Set.mem_iUnion, exists_prop]
    refine ⟨fun hα => ⟨t.diagramOrbit α, hfin.mem_toFinset.2 ⟨⟨α, (hS α hα).1, rfl⟩,
      diagramOrbit_subset hSρ hα⟩, t.self_mem_diagramOrbit α⟩, fun ⟨O', hO', hαO'⟩ =>
        (hfin.mem_toFinset.1 hO').2 hαO'⟩
  have hdisj : (F : Set (Finset (Fin t.tag.rank → ℤ))).PairwiseDisjoint id := by
    intro O₁ h₁ O₂ h₂ hne
    obtain ⟨⟨α, -, rfl⟩, -⟩ := hfin.mem_toFinset.1 h₁
    obtain ⟨⟨β, -, rfl⟩, -⟩ := hfin.mem_toFinset.1 h₂
    exact t.disjoint_diagramOrbit hne
  have hncard : S.ncard = ∑ j, (O j).card := by
    rw [hS_eq, Set.ncard_coe_finset, Finset.card_biUnion hdisj, ← Finset.sum_coe_sort F]
    exact Fintype.sum_equiv F.equivFin _ _ fun u => by simp [O]
  calc Nat.card ↥(rootSpan t.tag K S ⊓ twistedFixedGroup t K σ)
      = Nat.card (Set.univ : Set ((j : Fin F.card) → ↥(rootSpan t.tag K
          (O j : Set (Fin t.tag.rank → ℤ)) ⊓ twistedFixedGroup t K σ))) :=
        (Nat.card_congr hbij.equiv).symm
    _ = ∏ j, Nat.card ↥(rootSpan t.tag K (O j : Set (Fin t.tag.rank → ℤ)) ⊓
          twistedFixedGroup t K σ) := by rw [Nat.card_univ, Nat.card_pi]
    _ = q ^ S.ncard := by
      rw [Finset.prod_congr rfl fun j _ => hcardO j, Finset.prod_pow_eq_pow_sum, hncard]

theorem card_graphFixedPosUnipotent (hσ : Function.Surjective σ)
    (hq : ∀ a, Nat.card (orbitField t K σ a) = q ^ (t.orbit a).card) :
    Nat.card (graphFixedPosUnipotent t K σ) =
      q ^ {α : Fin t.tag.rank → ℤ | IsRoot t.tag α ∧ 0 < height α}.ncard := by
  refine card_rootSpan_inf_twistedFixedGroup hσ hq (fun _ h => h)
    (fun α hα => ⟨hα.1.permLattice t.cartan_perm, by rw [height_permLattice]; exact hα.2⟩)
    fun α hα β hβ a b ha hb hr => ⟨hr, ?_⟩
  have ha' : (1 : ℤ) ≤ a := by exact_mod_cast ha
  have hb' : (1 : ℤ) ≤ b := by exact_mod_cast hb
  rw [height_nsmul_add_nsmul]
  nlinarith [hα.2, hβ.2]

theorem card_graphFixedInversionUnipotent (hσ : Function.Surjective σ)
    (hq : ∀ a, Nat.card (orbitField t K σ a) = q ^ (t.orbit a).card) {w : WeylGroup t.tag}
    (hw : w ∈ relWeylTwist t) :
    Nat.card (graphFixedInversionUnipotent t K σ w) = q ^ (coxeterSystem t.tag).length w := by
  rw [(weyl_inversion_length t.tag).1 w]
  refine card_rootSpan_inf_twistedFixedGroup hσ hq (fun _ h => inversionSet_pos h) ?_
    (inversionSet_closed w)
  rintro α ⟨hα, hpos, -, hneg⟩
  refine ⟨hα.permLattice t.cartan_perm, by rwa [height_permLattice],
    IsRoot.smul (hα.permLattice t.cartan_perm) w, ?_⟩
  rw [← (mem_relWeylTwist t).1 hw, weylTwist_smul_permLattice, height_permLattice]
  exact hneg

end CFSG.Timmesfeld.ExceptionalOrders
