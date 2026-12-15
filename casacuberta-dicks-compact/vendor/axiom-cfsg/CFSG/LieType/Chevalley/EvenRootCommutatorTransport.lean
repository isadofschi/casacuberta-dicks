/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/EvenRootCommutatorTransport.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.AllRootWeylSignsDefs
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.D4TripleA2Lemmas
public import CFSG.LieType.Chevalley.GraphFixedCoordinateDetection
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCommutatorCertificate
public import CFSG.LieType.Chevalley.RootCommutatorOrbitData
public import CFSG.LieType.Chevalley.RootCommutatorPairTable
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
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

open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Adjoint RootOps MvPolynomial
open scoped commutatorElement

variable {τ : Tag}

theorem baseChange_prod_map_pinnedX
    {R S : Type*} [CommRing R] [CommRing S] (g : R →+* S)
    {ι : Type*} (L : List ι) (γ : ι → Fin τ.rank → ℤ) (c : ι → R) :
    BaseChange g
      (((L.map fun i => pinnedX τ R (γ i) (c i)).prod : (Module.End R (RootModule τ R))ˣ) :
        Module.End R (RootModule τ R))
      (((L.map fun i => pinnedX τ S (γ i) (g (c i))).prod : (Module.End S (RootModule τ S))ˣ) :
        Module.End S (RootModule τ S)) := by
  induction L with
  | nil => simpa using BaseChange.one (τ := τ) (f := g)
  | cons a L ih =>
    simp only [List.map_cons, List.prod_cons, Units.val_mul]
    exact (baseChange_pinnedX g (γ a) (c a)).mul ih

theorem pinnedX_commutator_smul_of_two_eq_zero
    {R : Type*} [CommRing R] (h2 : (2 : R) = 0)
    {r : PairRow} (hr : r ∈ pairTable τ) (w : WeylGroup τ) (x y : R) :
    pinnedX τ R (w • orbitCertRoot τ r.1) x * pinnedX τ R (w • orbitCertRoot τ r.2.1) y *
        pinnedX τ R (w • orbitCertRoot τ r.1) (-x) *
        pinnedX τ R (w • orbitCertRoot τ r.2.1) (-y) =
      (r.2.2.2.map fun f => pinnedX τ R (w • orbitCertRoot τ f.2.2.1)
        ((f.2.2.2 : R) * x ^ f.1 * y ^ f.2.1)).prod := by
  obtain ⟨-, -, hα, hβ, -, -, -, -, hfac, -, -, hid⟩ := (rank_two_pair_certificate τ).2 r hr
  set n := canonicalRep (coxeterSystem τ) (MvPolynomial (Fin 2) ℤ) w
  have hsign : ∀ γ : Fin τ.rank → ℤ, ∃ ε : MvPolynomial (Fin 2) ℤ, (ε = 1 ∨ ε = -1) ∧
      (IsRoot τ γ → ∀ c, n * pinnedX τ (MvPolynomial (Fin 2) ℤ) γ c * n⁻¹ =
        pinnedX τ (MvPolynomial (Fin 2) ℤ) (w • γ) (ε * c)) := by
    intro γ
    by_cases hγ : IsRoot τ γ
    · obtain ⟨ε, hε, h⟩ := exists_canonicalRep_mul_pinnedX_mul_inv (MvPolynomial (Fin 2) ℤ) w hγ
      exact ⟨ε, mul_self_eq_one_iff.1 hε, fun _ => h⟩
    · exact ⟨1, Or.inl rfl, fun h => absurd h hγ⟩
  choose ε hε hconj using hsign
  have hroot : ∀ f ∈ r.2.2.2, IsRoot τ (orbitCertRoot τ f.2.2.1) := fun f hf =>
    isRoot_decodeVec_witness ((hfac f.1 f.2.1 f.2.2.1).1 ⟨f.2.2.2, hf⟩).2.2.1
  have hid' := congrArg (fun g => n * g * n⁻¹) hid
  have e4 : ∀ a b c d : (Module.End (MvPolynomial (Fin 2) ℤ)
      (RootModule τ (MvPolynomial (Fin 2) ℤ)))ˣ, n * (a * b * c * d) * n⁻¹ =
      (n * a * n⁻¹) * (n * b * n⁻¹) * (n * c * n⁻¹) * (n * d * n⁻¹) := fun _ _ _ _ => by group
  have hprod : ∀ L : List (ℕ × ℕ × ℕ × ℤ), (∀ f ∈ L, IsRoot τ (orbitCertRoot τ f.2.2.1)) →
      n * (L.map fun f => pinnedX τ (MvPolynomial (Fin 2) ℤ) (orbitCertRoot τ f.2.2.1)
        ((f.2.2.2 : MvPolynomial (Fin 2) ℤ) * X 0 ^ f.1 * X 1 ^ f.2.1)).prod * n⁻¹ =
      (L.map fun f => pinnedX τ (MvPolynomial (Fin 2) ℤ) (w • orbitCertRoot τ f.2.2.1)
        (ε (orbitCertRoot τ f.2.2.1) *
          ((f.2.2.2 : MvPolynomial (Fin 2) ℤ) * X 0 ^ f.1 * X 1 ^ f.2.1))).prod := by
    intro L hL
    induction L with
    | nil => simp
    | cons f L ih =>
      simp only [List.map_cons, List.prod_cons]
      rw [← ih fun g hg => hL g (List.mem_cons_of_mem _ hg), ← hconj _ (hL f List.mem_cons_self)]
      group
  simp only [e4, hconj _ hα, hconj _ hβ, hprod _ hroot] at hid'
  set g : MvPolynomial (Fin 2) ℤ →+* R := eval₂Hom (Int.castRingHom R) ![x, y]
  have hg0 : g (X 0) = x := eval₂Hom_X' _ _ _
  have hg1 : g (X 1) = y := eval₂Hom_X' _ _ _
  have hgε : ∀ γ, g (ε γ) = 1 := fun γ => by
    rcases hε γ with h | h <;> rw [h]
    · exact map_one g
    · rw [map_neg, map_one]
      exact neg_eq_iff_add_eq_zero.2 (by rw [one_add_one_eq_two, h2])
  have hL := (((baseChange_pinnedX g (w • orbitCertRoot τ r.1)
    (ε (orbitCertRoot τ r.1) * X 0)).mul
    (baseChange_pinnedX g (w • orbitCertRoot τ r.2.1) (ε (orbitCertRoot τ r.2.1) * X 1))).mul
    (baseChange_pinnedX g (w • orbitCertRoot τ r.1) (ε (orbitCertRoot τ r.1) * -X 0))).mul
    (baseChange_pinnedX g (w • orbitCertRoot τ r.2.1) (ε (orbitCertRoot τ r.2.1) * -X 1))
  rw [← Units.val_mul, ← Units.val_mul, ← Units.val_mul, hid'] at hL
  have hR := baseChange_prod_map_pinnedX g r.2.2.2 (fun f => w • orbitCertRoot τ f.2.2.1)
    (fun f => ε (orbitCertRoot τ f.2.2.1) *
      ((f.2.2.2 : MvPolynomial (Fin 2) ℤ) * X 0 ^ f.1 * X 1 ^ f.2.1))
  simp only [map_mul, map_neg, hg0, hg1, hgε, one_mul, map_pow, map_intCast] at hL hR
  refine Units.ext ?_
  simp only [Units.val_mul]
  exact hL.unique hR

theorem commutatorElement_pinnedX_of_two_eq_zero
    {R : Type*} [CommRing R] (h2 : (2 : R) = 0)
    {r : PairRow} (hr : r ∈ pairTable τ) (w : WeylGroup τ) {α β : Fin τ.rank → ℤ}
    (hα : w • orbitCertRoot τ r.1 = α) (hβ : w • orbitCertRoot τ r.2.1 = β) (x y : R) :
    ⁅pinnedX τ R α x, pinnedX τ R β y⁆ =
      (r.2.2.2.map fun f => pinnedX τ R (w • orbitCertRoot τ f.2.2.1)
        ((f.2.2.2 : R) * x ^ f.1 * y ^ f.2.1)).prod := by
  subst hα hβ
  rw [commutatorElement_def, pinnedX_neg, pinnedX_neg]
  exact pinnedX_commutator_smul_of_two_eq_zero h2 hr w x y

theorem commute_pinnedX_of_two_eq_zero
    {R : Type*} [CommRing R] (h2 : (2 : R) = 0)
    {r : PairRow} (hr : r ∈ pairTable τ) (hnil : r.2.2.2 = []) (w : WeylGroup τ)
    {α β : Fin τ.rank → ℤ} (hα : w • orbitCertRoot τ r.1 = α)
    (hβ : w • orbitCertRoot τ r.2.1 = β) (x y : R) :
    Commute (pinnedX τ R α x) (pinnedX τ R β y) := by
  have h := commutatorElement_pinnedX_of_two_eq_zero h2 hr w hα hβ x y
  rwa [hnil, List.map_nil, List.prod_nil, commutatorElement_eq_one_iff_commute] at h

end CFSG.LieType.Chevalley
