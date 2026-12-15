/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/SmallReeTorusAction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCommutatorReduction
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.EndoRoots
public import CFSG.LieType.Ree.FixedBruhatDecomposition
public import CFSG.LieType.Ree.FixedMonomialQuotient
public import CFSG.LieType.Ree.FixedSubgroupData
public import CFSG.LieType.Ree.NormalPositiveGeneration
public import CFSG.LieType.Ree.PositiveTorusCentralizer
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.RootBruhatEquivariance
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Ree.SmallReeCollection
public import CFSG.LieType.Ree.SmallReeCoordinateData
public import CFSG.LieType.Ree.SmallReeFieldPowers
public import CFSG.LieType.Ree.SmallReeFixedCoordinates
public import CFSG.LieType.Ree.SmallReeRootParameters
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

namespace CFSG.LieType.Ree

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley

@[expose] def smallReeTorusElt
    (a : ℕ) (K : Type*) [CommRing K] (s : Kˣ) :
    (Module.End K (RootModule Tag.G2 K))ˣ :=
  torusElt Tag.G2 K ⟨0, by decide⟩ s * torusElt Tag.G2 K ⟨1, by decide⟩ (s ^ 3 ^ a)

@[expose] def smallReeTorusChar (a : ℕ) {K : Type*} [CommRing K] (s : Kˣ) (i : Fin 6) : Kˣ :=
  s ^ (∑ j, Tag.G2.cartan ⟨0, by decide⟩ j * smallReeRoot i j) *
    (s ^ 3 ^ a) ^ (∑ j, Tag.G2.cartan ⟨1, by decide⟩ j * smallReeRoot i j)

section Conj

variable {K : Type*} [CommRing K] {a : ℕ}

theorem smallReeTorusElt_conj_smallReeX
    (s : Kˣ) (i : Fin 6) (c : K) :
    smallReeTorusElt a K s * smallReeX K i c * (smallReeTorusElt a K s)⁻¹ =
      smallReeX K i ((smallReeTorusChar a s i : K) * c) := by
  have hα : IsRoot Tag.G2 (smallReeRoot i) := RootOps.isRootB_iff.1 (smallReeRoot_check i).1
  have e : ∀ x y z : (Module.End K (RootModule Tag.G2 K))ˣ,
      x * y * z * (x * y)⁻¹ = x * (y * z * y⁻¹) * x⁻¹ := fun x y z => by group
  rw [smallReeTorusElt, e, smallReeX, root_torus_conjugation _ hα, root_torus_conjugation _ hα,
    smallReeTorusChar, Units.val_mul, mul_assoc]
  rfl

theorem smallReeTorusElt_conj_smallReeP
    (s : Kˣ) (c₀ c₁ c₂ c₃ c₄ c₅ : K) :
    smallReeTorusElt a K s * smallReeP K c₀ c₁ c₂ c₃ c₄ c₅ * (smallReeTorusElt a K s)⁻¹ =
      smallReeP K ((smallReeTorusChar a s 0 : K) * c₀) ((smallReeTorusChar a s 1 : K) * c₁)
        ((smallReeTorusChar a s 2 : K) * c₂) ((smallReeTorusChar a s 3 : K) * c₃)
        ((smallReeTorusChar a s 4 : K) * c₄) ((smallReeTorusChar a s 5 : K) * c₅) := by
  have h := fun x => (MulAut.conj_apply (smallReeTorusElt a K s) x).symm
  rw [h]
  simp only [smallReeP, map_mul, MulAut.conj_apply, smallReeTorusElt_conj_smallReeX]

theorem smallReeTorusChar_zero (s : Kˣ) : smallReeTorusChar a s 0 = s ^ (2 * 3 ^ a - 1) := by
  have e1 : ∑ j, Tag.G2.cartan ⟨0, by decide⟩ j * smallReeRoot 0 j = -1 := by decide
  have e2 : ∑ j, Tag.G2.cartan ⟨1, by decide⟩ j * smallReeRoot 0 j = 2 := by decide
  have hθ : 1 ≤ 2 * 3 ^ a := by have := Nat.one_le_pow a 3 (by norm_num); omega
  rw [smallReeTorusChar, e1, e2, ← zpow_natCast s (3 ^ a), ← zpow_mul, ← zpow_add,
    ← zpow_natCast]
  congr 1
  push_cast [Nat.cast_sub hθ]
  ring

theorem smallReeTorusChar_two (s : Kˣ) : smallReeTorusChar a s 2 = s ^ (1 - (3 ^ a : ℤ)) := by
  have e1 : ∑ j, Tag.G2.cartan ⟨0, by decide⟩ j * smallReeRoot 2 j = 1 := by decide
  have e2 : ∑ j, Tag.G2.cartan ⟨1, by decide⟩ j * smallReeRoot 2 j = -1 := by decide
  rw [smallReeTorusChar, e1, e2, ← zpow_natCast s (3 ^ a), ← zpow_mul, ← zpow_add]
  congr 1
  push_cast
  ring

theorem smallReeTorusChar_three (s : Kˣ) : smallReeTorusChar a s 3 = s ^ 3 ^ a := by
  have e1 : ∑ j, Tag.G2.cartan ⟨0, by decide⟩ j * smallReeRoot 3 j = 0 := by decide
  have e2 : ∑ j, Tag.G2.cartan ⟨1, by decide⟩ j * smallReeRoot 3 j = 1 := by decide
  rw [smallReeTorusChar, e1, e2, zpow_zero, zpow_one, one_mul]

theorem smallReeTorusElt_one
    : smallReeTorusElt a K 1 = 1 := by
  rw [smallReeTorusElt, one_pow, torusElt_one, torusElt_one, mul_one]

theorem smallReeTorusElt_mul
    (s t : Kˣ) :
    smallReeTorusElt a K (s * t) = smallReeTorusElt a K s * smallReeTorusElt a K t := by
  rw [smallReeTorusElt, smallReeTorusElt, smallReeTorusElt, mul_pow, torusElt_mul, torusElt_mul]
  exact Commute.mul_mul_mul_comm (torusElt_mul_comm _ _ _ _) _ _

end Conj

theorem smallReeP_mem_posUnipotent
    {K : Type*} [CommRing K] (c₀ c₁ c₂ c₃ c₄ c₅ : K) :
    smallReeP K c₀ c₁ c₂ c₃ c₄ c₅ ∈ posUnipotent Tag.G2 K := by
  unfold smallReeP
  refine mul_mem (mul_mem (mul_mem (mul_mem (mul_mem ?_ ?_) ?_) ?_) ?_) ?_ <;>
    exact smallReeX_mem_posUnipotent K _ _

namespace ReeTag

variable {K : Type} [Field K] [Finite K] [CharP K G2.prime] {a : ℕ}

omit [Finite K] [CharP K G2.prime] in
theorem smallReeTorusElt_eq_reeTorus
    (s : Kˣ) :
    smallReeTorusElt a K s = ((G2.reeTorus a g2I0 s : adjointGroup G2.tag K) : ModGL G2.tag K) := by
  have hp : G2.perm g2I0 = g2I1 := by decide
  rw [reeTorus, hp]
  rfl

theorem smallReeTorusElt_mem
    (hK : Nat.card K = 3 ^ (2 * a + 1)) (s : Kˣ) :
    smallReeTorusElt a K s ∈ G2.reeFixedTorus K a := by
  rw [smallReeTorusElt_eq_reeTorus]
  exact coe_reeTorus_mem_reeFixedTorus hK (by decide) s

theorem exists_smallReeTorusElt_eq
    {g : ModGL G2.tag K} (hg : g ∈ G2.reeFixedTorus K a) :
    ∃ s : Kˣ, smallReeTorusElt a K s = g := by
  obtain ⟨hgH, hgΓ⟩ := Subgroup.mem_inf.1 hg
  obtain ⟨s, t, rfl⟩ := G2_torus_eq hgH
  have hga : torusElt G2.tag K g2I0 s * torusElt G2.tag K g2I1 t ∈ adjointGroup G2.tag K :=
    mul_mem (torusElt_mem_adjointGroup _ _) (torusElt_mem_adjointGroup _ _)
  have hF := finiteReeAut_eq_of_mem_reeGamma hgΓ hga
  have e : (⟨_, hga⟩ : adjointGroup G2.tag K) =
      torusElement G2.tag K g2I0 s * torusElement G2.tag K g2I1 t := rfl
  have hp0 : G2.perm g2I0 = g2I1 := by decide
  have hp1 : G2.perm g2I1 = g2I0 := by decide
  rw [e, map_mul, finiteReeAut_eq_reeAut, reeAut_torusElement, reeAut_torusElement, hp0,
    hp1] at hF
  have hF' : torusElt G2.tag K g2I0 (t ^ G2.relationExponent a g2I1) *
      torusElt G2.tag K g2I1 (s ^ G2.relationExponent a g2I0) =
        torusElt G2.tag K g2I0 s * torusElt G2.tag K g2I1 t :=
    (torusElt_mul_comm (τ := G2.tag) (R := K) g2I0 g2I1 _ _).trans hF
  obtain ⟨-, hts⟩ := G2_torusPair_inj hF'
  rw [G2_relationExponent.1] at hts
  exact ⟨s, by rw [← hts]; rfl⟩

omit [Finite K] [CharP K G2.prime] in
theorem smallReeTorusElt_injective
    : Function.Injective (smallReeTorusElt a K) := fun _ _ h =>
  (G2_torusPair_inj (K := K) h).1

theorem smallReeTorusElt_conj_smallReeCoord
    (hK : Nat.card K = 3 ^ (2 * a + 1)) (s : Kˣ)
    (t b c : K) :
    smallReeTorusElt a K s * smallReeCoord a K t b c * (smallReeTorusElt a K s)⁻¹ =
      smallReeCoord a K (((s ^ (2 * 3 ^ a - 1) : Kˣ) : K) * t)
        (((s ^ (1 - (3 ^ a : ℤ)) : Kˣ) : K) * b) ((s : K) ^ 3 ^ a * c) := by
  have hbij := bijOn_smallReeCoord (a := a) hK
  have hP := smallReeTorusElt_conj_smallReeP (a := a) s t (smallReeSigma a t) b c
    (smallReeSigma a b - t ^ 3 * smallReeSigma a t)
    (smallReeSigma a c - t ^ 3 * smallReeSigma a t ^ 2)
  rw [← smallReeCoord_eq_smallReeP] at hP
  have hmem : ((smallReeTorusElt a K s : ModGL G2.tag K) * smallReeCoord a K t b c *
      (smallReeTorusElt a K s)⁻¹ : ModGL G2.tag K) ∈ G2.reeFixedPosUnipotent K a := by
    have hh : (smallReeTorusElt a K s : ModGL G2.tag K) ∈ G2.reeGamma K a :=
      (Subgroup.mem_inf.1 (smallReeTorusElt_mem hK s)).2
    have hu : (smallReeCoord a K t b c : ModGL G2.tag K) ∈ G2.reeGamma K a :=
      (Subgroup.mem_inf.1 (hbij.1 (Set.mem_univ (t, b, c)))).2
    refine Subgroup.mem_inf.2 ⟨?_, (G2.reeGamma K a).mul_mem ((G2.reeGamma K a).mul_mem hh hu)
      ((G2.reeGamma K a).inv_mem hh)⟩
    have h1 := smallReeP_mem_posUnipotent (K := K) ((smallReeTorusChar a s 0 : K) * t)
      ((smallReeTorusChar a s 1 : K) * smallReeSigma a t) ((smallReeTorusChar a s 2 : K) * b)
      ((smallReeTorusChar a s 3 : K) * c)
      ((smallReeTorusChar a s 4 : K) * (smallReeSigma a b - t ^ 3 * smallReeSigma a t))
      ((smallReeTorusChar a s 5 : K) * (smallReeSigma a c - t ^ 3 * smallReeSigma a t ^ 2))
    rw [← hP] at h1
    exact h1
  obtain ⟨⟨t', b', c'⟩, -, he⟩ := hbij.2.2 hmem
  have he' := he
  change smallReeCoord a K t' b' c' = _ at he'
  rw [hP, smallReeCoord_eq_smallReeP] at he'
  obtain ⟨e0, -, e2, e3, -, -⟩ := smallReeP_injective he'
  change smallReeCoord a K t' b' c' = _ at he
  rw [← he, e0, e2, e3, smallReeTorusChar_zero, smallReeTorusChar_two, smallReeTorusChar_three,
    Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]

end ReeTag

theorem small_Ree_positive_torus_action
    (a : ℕ) (K : Type) [Field K] [Finite K]
    [CharP K ReeTag.G2.prime] (hK : Nat.card K = 3 ^ (2 * a + 1)) :
    (∃ φ : Kˣ ≃* ReeTag.G2.reeFixedTorus K a,
      ∀ s, (φ s : ModGL ReeTag.G2.tag K) = smallReeTorusElt a K s) ∧
    (∀ (s : Kˣ) (t b c : K),
      smallReeTorusElt a K s * smallReeCoord a K t b c * (smallReeTorusElt a K s)⁻¹ =
        smallReeCoord a K (((s ^ (2 * 3 ^ a - 1) : Kˣ) : K) * t)
          (((s ^ (1 - (3 ^ a : ℤ)) : Kˣ) : K) * b) ((s : K) ^ 3 ^ a * c)) ∧
    Function.Bijective (fun s : Kˣ => s ^ (2 * 3 ^ a - 1)) ∧
    Nat.card (Set.range fun s : Kˣ => s ^ (1 - (3 ^ a : ℤ))) = (3 ^ (2 * a + 1) - 1) / 2 := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, hbij, hcard⟩ :=
    small_Ree_field_power_identities a K hK
  let f : Kˣ →* ReeTag.G2.reeFixedTorus K a :=
    { toFun := fun s => ⟨smallReeTorusElt a K s, ReeTag.smallReeTorusElt_mem hK s⟩
      map_one' := Subtype.ext smallReeTorusElt_one
      map_mul' := fun s t => Subtype.ext (smallReeTorusElt_mul s t) }
  have hf : Function.Bijective f := by
    refine ⟨fun s s' h => ReeTag.smallReeTorusElt_injective (congrArg Subtype.val h),
      fun g => ?_⟩
    obtain ⟨s, hs⟩ := ReeTag.exists_smallReeTorusElt_eq g.2
    exact ⟨s, Subtype.ext hs⟩
  exact ⟨⟨MulEquiv.ofBijective f hf, fun s => rfl⟩,
    fun s t b c => ReeTag.smallReeTorusElt_conj_smallReeCoord hK s t b c, hbij, hcard⟩

end CFSG.LieType.Ree
