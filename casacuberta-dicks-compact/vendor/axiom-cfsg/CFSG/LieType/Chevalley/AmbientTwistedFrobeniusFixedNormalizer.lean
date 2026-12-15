/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/AmbientTwistedFrobeniusFixedNormalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedFinitePerfect
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedParameterFields
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootNormal
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddDiagramFrobeniusFixedDerived
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.CentralTwoKernelComponents
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.LocalComponents
public import CFSG.LocalAnalysis.ComponentClassification.OddKernelNormalizers
public import CFSG.LocalAnalysis.ComponentClassification.OddKernelTwoComponents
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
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
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.Separable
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
public import Mathlib.GroupTheory.NoncommPiCoprod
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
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
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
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

open CFSG.Blueprint CFSG.Blueprint.Chevalley
open scoped Pointwise commutatorElement

theorem map_baseChangeGL_graphFixedRootGroup_eq
    (t : TwistTag) {p f : ℕ} (hp : p.Prime)
    (hf : 1 ≤ f) (K : Type) [Field K] (hK : Nat.card K = (p ^ f) ^ t.order) (σ : K →+* K)
    (hσ : ∀ c, σ c = c ^ (p ^ f)) {L : Type} [Field L] (ι : K →+* L) {Fr : L →+* L}
    (hFr : ∀ c, Fr c = c ^ (p ^ f)) (hFrsurj : Function.Surjective Fr) :
    (graphFixedRootGroup t K σ).map (baseChangeGL ι) = graphFixedRootGroup t L Fr := by
  classical
  set q := p ^ f
  have : Finite K :=
    Nat.finite_of_card_ne_zero (by rw [hK]; exact (pow_pos (pow_pos hp.pos f) _).ne')
  have hq1 : 1 < q := lt_of_lt_of_le hp.one_lt (Nat.le_self_pow (by omega) p)
  have hσsurj : Function.Surjective σ := Finite.surjective_of_injective σ.injective
  have hcomm : ∀ c, Fr (ι c) = ι (σ c) := fun c => by rw [hFr, hσ, map_pow]
  obtain ⟨σ', hσ', -, hcard, -⟩ := finite_graph_field_parameter_fields t hp hf K hK
  have hσσ' : σ'.toRingHom = σ := RingHom.ext fun c => by
    change σ' c = σ c
    rw [hσ', hσ]
  have hpar : ∀ a, ∀ c ∈ orbitField t L Fr a, ∃ c₀ ∈ orbitField t K σ a, ι c₀ = c := by
    intro a c hc
    have : Fintype (orbitField t K σ a) := Fintype.ofFinite _
    have hN : 1 < q ^ (t.orbit a).card :=
      Nat.one_lt_pow (Finset.card_ne_zero.2 (t.orbit_nonempty a)) hq1
    have hS : ∀ x ∈ Finset.univ.image (fun c₀ : orbitField t K σ a => ι c₀),
        x ^ q ^ (t.orbit a).card = x := fun x hx => by
      obtain ⟨c₀, -, rfl⟩ := Finset.mem_image.1 hx
      rw [← map_pow, ← pow_apply_eq_pow hσ, (mem_orbitField (t := t)).1 c₀.2]
    have hSc : q ^ (t.orbit a).card ≤
        (Finset.univ.image (fun c₀ : orbitField t K σ a => ι c₀)).card := by
      rw [Finset.card_image_of_injective (f := fun c₀ : orbitField t K σ a => ι c₀) _
          (ι.injective.comp Subtype.val_injective),
        Finset.card_univ, ← Nat.card_eq_fintype_card, ← hσσ', hcard]
    have hc' : c ^ q ^ (t.orbit a).card = c := by
      rw [← pow_apply_eq_pow hFr]
      exact (mem_orbitField (t := t)).1 hc
    obtain ⟨c₀, -, hc₀⟩ := Finset.mem_image.1 (mem_of_pow_eq_self_of_le_card hN hS hSc hc')
    exact ⟨c₀, c₀.2, hc₀⟩
  exact le_antisymm (map_baseChangeGL_graphFixedRootGroup_le hσsurj hcomm)
    (graphFixedRootGroup_le_map_baseChangeGL hFrsurj hcomm hpar)

theorem exceptional_ambient_twisted_Frobenius_fixed_normalizer
    (t : TwistTag) {p f : ℕ}
    (hp : p.Prime) (hf : 1 ≤ f) (K : Type) [Field K] (hK : Nat.card K = (p ^ f) ^ t.order)
    (σ : K →+* K) (hσ : ∀ c, σ c = c ^ (p ^ f)) (L : Type) [Field L] [Algebra K L]
    [IsAlgClosure K L] (Fr : L →+* L) (hFr : ∀ c, Fr c = c ^ (p ^ f)) :
    (twistedFixedGroup t L Fr : Set (ModGL t.tag L)) =
      (graphFixedTorus t L Fr : Set (ModGL t.tag L)) *
        ((graphFixedRootGroup t K σ).map (baseChangeGL (algebraMap K L)) :
          Set (ModGL t.tag L)) ∧
    (graphFixedRootGroup t K σ).map (baseChangeGL (algebraMap K L)) ≤
      twistedFixedGroup t L Fr ∧
    (((graphFixedRootGroup t K σ).map (baseChangeGL (algebraMap K L))).subgroupOf
      (twistedFixedGroup t L Fr)).Normal ∧
    (∀ [(((graphFixedRootGroup t K σ).map (baseChangeGL (algebraMap K L))).subgroupOf
        (twistedFixedGroup t L Fr)).Normal],
      ∀ a b : ↥(twistedFixedGroup t L Fr) ⧸
        ((graphFixedRootGroup t K σ).map (baseChangeGL (algebraMap K L))).subgroupOf
          (twistedFixedGroup t L Fr), a * b = b * a) ∧
    ⁅twistedFixedGroup t L Fr, twistedFixedGroup t L Fr⁆ =
      (graphFixedRootGroup t K σ).map (baseChangeGL (algebraMap K L)) ∧
    twistedFixedGroup t L Fr ≤ Subgroup.normalizer
      ((graphFixedRootGroup t K σ).map (baseChangeGL (algebraMap K L)) : Set (ModGL t.tag L)) := by
  have : IsAlgClosed L := IsAlgClosure.isAlgClosed K
  have hq : 0 < p ^ f := pow_pos hp.pos f
  have hFrsurj : Function.Surjective Fr := fun y => by
    obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq y hq
    exact ⟨z, by rw [hFr, hz]⟩
  set σL : L ≃+* L := RingEquiv.ofBijective Fr ⟨Fr.injective, hFrsurj⟩
  have hσL : σL.toRingHom = Fr := RingHom.ext fun _ => rfl
  have hH := map_baseChangeGL_graphFixedRootGroup_eq t hp hf K hK σ hσ (algebraMap K L) hFr
    hFrsurj
  have hperf : ⁅graphFixedRootGroup t L Fr, graphFixedRootGroup t L Fr⁆ =
      graphFixedRootGroup t L Fr := by
    rw [← hH, ← Subgroup.map_commutator, (finite_fixed_root_group_perfect t hp hf K hK σ hσ).1]
  obtain ⟨hnormal, hmul, -, -, hder⟩ := fixed_root_generated_normal_subgroup t L σL
  rw [hσL] at hnormal hmul hder
  have hder' := hder hperf
  rw [hH]
  refine ⟨hmul, graphFixedRootGroup_le t L Fr, hnormal, fun a b => ?_, hder',
    (Subgroup.normal_subgroupOf_iff_le_normalizer (graphFixedRootGroup_le t L Fr)).1 hnormal⟩
  induction a using QuotientGroup.induction_on with | H r => ?_
  induction b using QuotientGroup.induction_on with | H s => ?_
  rw [← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul, QuotientGroup.eq, Subgroup.mem_subgroupOf,
    ← hder']
  have e : (((r * s)⁻¹ * (s * r) : twistedFixedGroup t L Fr) : ModGL t.tag L) =
      ⁅((s : ModGL t.tag L))⁻¹, ((r : ModGL t.tag L))⁻¹⁆ := by
    rw [commutatorElement_def, inv_inv, inv_inv]
    simp [mul_assoc]
  rw [e]
  exact Subgroup.commutator_mem_commutator (inv_mem s.2) (inv_mem r.2)

end CFSG.LieType.Chevalley
