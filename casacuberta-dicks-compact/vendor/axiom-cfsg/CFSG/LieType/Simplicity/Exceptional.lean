/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Simplicity/Exceptional.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.ExceptionalQuasisimple
public import CFSG.LieType.CurtisTits.Recognition
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Perfect
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.G2.Perfect
public import CFSG.LieType.Steinberg.Isogeny.E6
public import CFSG.LieType.Steinberg.Isogeny.E7
public import CFSG.LieType.Steinberg.Isogeny.TwistedE6
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.Valid
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.TwistedE6.Clause0
public import CFSG.LieType.Steinberg.TwistedE6.Defs
public import CFSG.LieType.Steinberg.TwistedE6.Local
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.Open.Defs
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
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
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
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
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

public section

namespace CFSG.LieType.Simplicity

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.Assembly.LowTwoRank CFSG.LieType.CurtisTits
  CFSG.LieType.Steinberg.Minuscule CFSG.LieType.Steinberg.Isogeny CFSG.LieType.Steinberg.TwistedE6

theorem isSimpleGroup_of_mulEquiv {K G : Type*} [Group K] [Group G] (hK : IsQuasisimple K)
    (e : G ≃* K ⧸ Subgroup.center K) : IsSimpleGroup G := by
  have := hK.2.1
  have : Nontrivial G := e.toEquiv.nontrivial
  exact IsSimpleGroup.isSimpleGroup_of_surjective e.symm.toMonoidHom e.symm.surjective

theorem isSimpleGroup_adjointQuotient_f4
    (K : Type) [Field K] :
    IsSimpleGroup (AdjointQuotient .F4 K) :=
  (CFSG.LieType.Steinberg.Adjoint.isQuasisimple_f4 K).2.1

theorem isSimpleGroup_adjointQuotient_e8
    (K : Type) [Field K] :
    IsSimpleGroup (AdjointQuotient .E8 K) :=
  (CFSG.LieType.Steinberg.Adjoint.isQuasisimple_e8 K).2.1

theorem isQuasisimple_adjointGroup_e6
    (K : Type) [Field K] [Finite K] :
    IsQuasisimple ↥(adjointGroup .E6 K) :=
  isQuasisimple_of_surjective (isQuasisimple_e6 K) (e6Isogeny_surjective K) (e6Isogeny_ne_one K)

theorem isQuasisimple_adjointGroup_e7
    (K : Type) [Field K] [Finite K] :
    IsQuasisimple ↥(adjointGroup .E7 K) :=
  isQuasisimple_of_surjective (isQuasisimple_e7 K) (e7Isogeny_surjective K)
    (exists_e7Isogeny_ne_one K)

section Twisted

variable {K : Type} [Field K] [Finite K] (θ : K →+* K)

@[expose] noncomputable def twistedIsogeny
    (hθ : ∀ c, θ (θ c) = c) (hK : 4 ≤ Nat.card K) :
    ↥(fixedGroup K θ) →* ↥⁅twistedFixedGroup .E6 K θ, twistedFixedGroup .E6 K θ⁆ :=
  (e6IsogenyFixed θ).codRestrict _ fun g => by
    rw [← range_e6IsogenyFixed θ hθ hK]
    exact ⟨g, rfl⟩

theorem coe_twistedIsogeny
    (hθ : ∀ c, θ (θ c) = c) (hK : 4 ≤ Nat.card K) (g : ↥(fixedGroup K θ)) :
    ((twistedIsogeny θ hθ hK g : ↥⁅twistedFixedGroup .E6 K θ, twistedFixedGroup .E6 K θ⁆) :
        ModGL TwistTag.E6.tag K) =
      ((e6IsogenyT K g : ↥(adjointGroup TwistTag.E6.tag K)) : ModGL TwistTag.E6.tag K) :=
  rfl

theorem twistedIsogeny_surjective
    (hθ : ∀ c, θ (θ c) = c) (hK : 4 ≤ Nat.card K) :
    Function.Surjective (twistedIsogeny θ hθ hK) := by
  rintro ⟨y, hy⟩
  rw [← range_e6IsogenyFixed θ hθ hK] at hy
  obtain ⟨g, rfl⟩ := hy
  exact ⟨g, rfl⟩

theorem twistedIsogeny_ne_one
    (hθ : ∀ c, θ (θ c) = c) (hK : 4 ≤ Nat.card K) :
    ∃ g, twistedIsogeny θ hθ hK g ≠ 1 := by
  set i : Fin (Tag.rank .E6) := ⟨1, by decide⟩
  have hfix : e6Data_valid.xm K (Pi.single i 1) 1 ∈ fixedGroup K θ := by
    rw [mem_fixedGroup, sigma_xm_single, map_one]
    rfl
  refine ⟨⟨_, hfix⟩, fun h => ?_⟩
  have h' := congrArg (fun y : ↥⁅twistedFixedGroup .E6 K θ, twistedFixedGroup .E6 K θ⁆ =>
    (y : ModGL TwistTag.E6.tag K)) h
  simp only [coe_twistedIsogeny, OneMemClass.coe_one] at h'
  exact e6Isogeny_xm_single_one_ne_one _ i (Subtype.ext h')

theorem isQuasisimple_derived_twistedFixedGroup
    (hθ : ∀ c, θ (θ c) = c) (hK : 4 ≤ Nat.card K) :
    IsQuasisimple ↥⁅twistedFixedGroup .E6 K θ, twistedFixedGroup .E6 K θ⁆ :=
  isQuasisimple_of_surjective (fixedGroup_isQuasisimple_of_four_le_card θ hθ hK)
    (twistedIsogeny_surjective θ hθ hK) (twistedIsogeny_ne_one θ hθ hK)

end Twisted

theorem fam_g2_simplicity
    (G : Type) [Group G] (p f : ℕ)
    (h : ChevalleyExceptionalModel G .G2 p f) : Nontrivial G ∧ IsSimpleGroup G := by
  obtain ⟨⟨-, -, -, h3⟩, K, _, _, hK, ⟨e⟩⟩ := h
  have := isSimpleGroup_of_mulEquiv
    (CFSG.LieType.Steinberg.Adjoint.isQuasisimple_g2_of_three_le_card K (hK ▸ h3)) e
  exact ⟨inferInstance, this⟩

theorem fam_f4_simplicity
    (G : Type) [Group G] (p f : ℕ)
    (h : ChevalleyExceptionalModel G .F4 p f) : Nontrivial G ∧ IsSimpleGroup G := by
  obtain ⟨-, K, _, _, -, ⟨e⟩⟩ := h
  have := isSimpleGroup_of_mulEquiv (CFSG.LieType.Steinberg.Adjoint.isQuasisimple_f4 K) e
  exact ⟨inferInstance, this⟩

theorem fam_e8_simplicity
    (G : Type) [Group G] (p f : ℕ)
    (h : ChevalleyExceptionalModel G .E8 p f) : Nontrivial G ∧ IsSimpleGroup G := by
  obtain ⟨-, K, _, _, -, ⟨e⟩⟩ := h
  have := isSimpleGroup_of_mulEquiv (CFSG.LieType.Steinberg.Adjoint.isQuasisimple_e8 K) e
  exact ⟨inferInstance, this⟩

theorem fam_e6_simplicity
    (G : Type) [Group G] (p f : ℕ)
    (h : ChevalleyExceptionalModel G .E6 p f) : Nontrivial G ∧ IsSimpleGroup G := by
  obtain ⟨-, K, _, _, -, ⟨e⟩⟩ := h
  have := isSimpleGroup_of_mulEquiv (isQuasisimple_adjointGroup_e6 K) e
  exact ⟨inferInstance, this⟩

theorem fam_e7_simplicity
    (G : Type) [Group G] (p f : ℕ)
    (h : ChevalleyExceptionalModel G .E7 p f) : Nontrivial G ∧ IsSimpleGroup G := by
  obtain ⟨-, K, _, _, -, ⟨e⟩⟩ := h
  have := isSimpleGroup_of_mulEquiv (isQuasisimple_adjointGroup_e7 K) e
  exact ⟨inferInstance, this⟩

theorem pow_pow_card_sq {K : Type} [Field K] [Finite K] {q : ℕ} (hK : Nat.card K = q ^ 2)
    (c : K) : (c ^ q) ^ q = c := by
  have := Fintype.ofFinite K
  rw [← pow_mul, ← sq, ← hK, Nat.card_eq_fintype_card, FiniteField.pow_card]

theorem fam_2e6_simplicity
    (G : Type) [Group G] (p f : ℕ)
    (h : ChevalleyExceptionalModel G .twistedE6 p f) : Nontrivial G ∧ IsSimpleGroup G := by
  obtain ⟨⟨hp, hf, -⟩, K, _, _, hK, σ, hσ, ⟨e⟩⟩ := h
  have hK2 : Nat.card K = (p ^ f) ^ 2 := hK
  have hθ : ∀ c, σ (σ c) = c := fun c => by rw [hσ, hσ, pow_pow_card_sq hK2]
  have h4 : 4 ≤ Nat.card K := by
    rw [hK2]
    have h2 : 2 ≤ p ^ f := le_trans hp.two_le (Nat.le_self_pow (by omega) p)
    nlinarith
  have := isSimpleGroup_of_mulEquiv (isQuasisimple_derived_twistedFixedGroup σ hθ h4) e
  exact ⟨inferInstance, this⟩

end CFSG.LieType.Simplicity
