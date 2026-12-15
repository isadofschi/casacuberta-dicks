/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/GraphFixedReducedWord.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.FoldedLengthSigns
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.FoldedWeylIdentification
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedRankOneScalar
public import CFSG.LieType.Chevalley.GraphFixedRootBruhat
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedSimpleBruhat
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RelativeWeylTwist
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

variable (t) in
theorem orbitLength_le
    (ω : List (Fin t.foldedTag.rank)) :
    t.orbitLength (ω.map t.orbitReflection).prod ≤ ω.length :=
  Nat.sInf_le ⟨ω, rfl, rfl⟩

theorem orbitLength_orbitReflection_mul_le
    {w : WeylGroup t.tag} (hw : w ∈ relWeylTwist t)
    (a : Fin t.foldedTag.rank) :
    t.orbitLength (t.orbitReflection a * w) ≤ t.orbitLength w + 1 := by
  rcases forall_height_pos_or_forall_height_neg (inv_mem hw) a with hp | hn
  · exact (length_orbitReflection_mul_of_pos t hw hp).1.le
  · have := (length_orbitReflection_mul_of_neg t hw hn).1
    omega

theorem canonicalRep_orbitReflection_mem_of_conj_le
    {A : Subgroup (ModGL t.tag K)}
    (hB : graphFixedRootBorel t K σ ≤ A) {w : WeylGroup t.tag} (hw : w ∈ relWeylTwist t)
    (hconj : ∀ b ∈ graphFixedRootBorel t K σ, canonicalRep (coxeterSystem t.tag) K w * b *
      (canonicalRep (coxeterSystem t.tag) K w)⁻¹ ∈ A)
    {a : Fin t.foldedTag.rank}
    (hneg : ∀ i ∈ t.orbit a, height (w⁻¹ • (Pi.single i 1 : Fin t.tag.rank → ℤ)) < 0) :
    canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) ∈ A := by
  have hy : ∀ c : orbitField t K σ a, (orbitY t K σ a c : ModGL t.tag K) ∈ A := fun c => by
    have h := canonicalRep_inv_mul_mul_mem_graphFixedRootBorel (σ := σ) hw
      (S := (fun i => -(Pi.single i 1 : Fin t.tag.rank → ℤ)) '' ↑(t.orbit a))
      (by rintro _ ⟨i, -, rfl⟩; exact isRoot_neg_single _ i)
      (by rintro _ ⟨i, hi, rfl⟩; rw [smul_neg, height_neg]; linarith [hneg i hi])
      (orbitYEquiv t σ a (Multiplicative.ofAdd c)).2
    rw [coe_orbitYEquiv] at h
    have e : (orbitY t K σ a c : ModGL t.tag K) = canonicalRep (coxeterSystem t.tag) K w *
        ((canonicalRep (coxeterSystem t.tag) K w)⁻¹ * (orbitY t K σ a c : ModGL t.tag K) *
          canonicalRep (coxeterSystem t.tag) K w) * (canonicalRep (coxeterSystem t.tag) K w)⁻¹ := by
      group
    rw [e]
    exact hconj _ h
  have hx : ∀ c : orbitField t K σ a, (orbitX t K σ a c : ModGL t.tag K) ∈ A := fun c =>
    hB (graphFixedPosUnipotent_le_graphFixedRootBorel (orbitX_mem_graphFixedPosUnipotent t σ a c))
  rw [canonicalRep_orbitReflection_eq_orbitN t σ a, orbitN, Subgroup.coe_mul, Subgroup.coe_mul]
  exact mul_mem (mul_mem (hx _) (hy _)) (hx _)

theorem canonicalRep_orbitReflection_mem_of_reduced
    {A : Subgroup (ModGL t.tag K)}
    (hB : graphFixedRootBorel t K σ ≤ A) (ω : List (Fin t.foldedTag.rank)) :
    ∀ w ∈ relWeylTwist t,
      (∀ b ∈ graphFixedRootBorel t K σ, canonicalRep (coxeterSystem t.tag) K w * b *
        (canonicalRep (coxeterSystem t.tag) K w)⁻¹ ∈ A) →
      (ω.map t.orbitReflection).prod = w → ω.length = t.orbitLength w →
        ∀ a ∈ ω, canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) ∈ A := by
  induction ω with
  | nil => intro _ _ _ _ _ a ha; exact absurd ha List.not_mem_nil
  | cons a ω ih =>
    intro w hw hconj hprod hlen
    set w' := (ω.map t.orbitReflection).prod with hw'def
    have hw' : w' ∈ relWeylTwist t := t.list_prod_orbitReflection_mem ω
    have hww' : w = t.orbitReflection a * w' := by
      rw [← hprod, List.map_cons, List.prod_cons]
    have hle : t.orbitLength w' ≤ ω.length := orbitLength_le t ω
    have hle' := orbitLength_orbitReflection_mul_le hw' a
    rw [← hww', ← hlen, List.length_cons] at hle'
    have hlen' : ω.length = t.orbitLength w' := by omega
    have hup : t.orbitLength (t.orbitReflection a * w') = t.orbitLength w' + 1 := by
      rw [← hww', ← hlen, List.length_cons, hlen']
    have hpos := forall_height_inv_smul_pos_of_orbitLength hw' hup
    have hneg : ∀ i ∈ t.orbit a, height (w⁻¹ • (Pi.single i 1 : Fin t.tag.rank → ℤ)) < 0 := by
      intro i hi
      rw [hww', mul_inv_rev, t.orbitReflection_inv, mul_smul, t.orbitReflection_smul_single hi,
        smul_neg, height_neg]
      linarith [hpos i hi]
    have hNA := canonicalRep_orbitReflection_mem_of_conj_le hB hw hconj hneg
    obtain ⟨h, hh, hrep⟩ := exists_canonicalRep_mul_eq (K := K) (σ := σ) (t.orbitReflection_mem a)
      hw'
    rw [← hww'] at hrep
    have hconj' : ∀ b ∈ graphFixedRootBorel t K σ, canonicalRep (coxeterSystem t.tag) K w' * b *
        (canonicalRep (coxeterSystem t.tag) K w')⁻¹ ∈ A := by
      intro b hb
      have hhb : h * b * h⁻¹ ∈ graphFixedRootBorel t K σ :=
        mul_mem (mul_mem (graphFixedRootTorus_le_graphFixedRootBorel hh) hb)
          (inv_mem (graphFixedRootTorus_le_graphFixedRootBorel hh))
      have e : canonicalRep (coxeterSystem t.tag) K w' * b *
          (canonicalRep (coxeterSystem t.tag) K w')⁻¹ =
          (canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a))⁻¹ *
            (canonicalRep (coxeterSystem t.tag) K w * (h * b * h⁻¹) *
              (canonicalRep (coxeterSystem t.tag) K w)⁻¹) *
            canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) := by
        rw [eq_mul_inv_iff_mul_eq.2 hrep.symm]
        group
      rw [e]
      exact mul_mem (mul_mem (inv_mem hNA) (hconj _ hhb)) hNA
    intro b hb
    rcases List.mem_cons.1 hb with rfl | hb'
    · exact hNA
    · exact ih w' hw' hconj' rfl hlen' b hb'

theorem fixed_reduced_word_Borel_extraction
    (t : TwistTag) (K : Type) [Field K] (σ : K →+* K) :
    ∀ A : Subgroup (ModGL t.tag K), A ≤ graphFixedRootGroup t K σ →
      graphFixedRootBorel t K σ ≤ A → ∀ w ∈ relWeylTwist t,
        (∀ b ∈ graphFixedRootBorel t K σ, canonicalRep (coxeterSystem t.tag) K w * b *
          (canonicalRep (coxeterSystem t.tag) K w)⁻¹ ∈ A) →
        ∀ ω : List (Fin t.foldedTag.rank), (ω.map t.orbitReflection).prod = w →
          ω.length = t.orbitLength w →
            ∀ a ∈ ω, canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) ∈ A :=
  fun _ _ hB w hw hconj ω hprod hlen =>
    canonicalRep_orbitReflection_mem_of_reduced hB ω w hw hconj hprod hlen

end CFSG.LieType.Chevalley
