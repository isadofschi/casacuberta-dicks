/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/GraphFixedParameterFields.lean`.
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
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.Chevalley.FoldedRootOrbits
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentInitial.FieldFiniteAutomorphism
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

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LocalAnalysis.ComponentInitial

theorem finite_graph_field_parameter_fields (t : TwistTag) {p f : ℕ} (hp : p.Prime) (hf : 1 ≤ f)
    (K : Type) [Field K] (hK : Nat.card K = (p ^ f) ^ t.order) :
    ∃ σ : K ≃+* K, (∀ c, σ c = c ^ (p ^ f)) ∧ orderOf σ = t.order ∧
      (∀ a, Nat.card (orbitField t K σ.toRingHom a) = (p ^ f) ^ (t.orbit a).card) ∧
      (∀ a, (t.orbit a).card = t.order → orbitField t K σ.toRingHom a = ⊤) ∧
      ∃ k : Subfield K, (k : Set K) = {c | c ^ (p ^ f) = c} ∧ Nat.card k = p ^ f ∧
        ∀ a, (t.orbit a).card = 1 → orbitField t K σ.toRingHom a = k := by
  have hm := t.order_pos
  have hn : 1 ≤ f * t.order := Nat.one_le_iff_ne_zero.2 (Nat.mul_ne_zero (by omega) (by omega))
  have hK' : Nat.card K = p ^ (f * t.order) := by rw [hK, ← pow_mul]
  have : Finite K := Nat.finite_of_card_ne_zero (by rw [hK']; exact (pow_pos hp.pos _).ne')
  have : Fintype K := Fintype.ofFinite K
  obtain ⟨φ, hφ, hord, -, -, hfix⟩ := finite_field_automorphism_fixed_field_cardinality hp hn hK'
  have hφpow : ∀ (n : ℕ) (c : K), (φ ^ n) c = c ^ (p ^ n) := by
    intro n
    induction n with
    | zero => intro c; rw [pow_zero, RingAut.one_apply, pow_zero, pow_one]
    | succ n ih => intro c; rw [pow_succ', RingAut.mul_apply, ih, hφ, ← pow_mul, ← pow_succ]
  set σ := φ ^ f
  have hσ : ∀ c, σ c = c ^ (p ^ f) := hφpow f
  have hσord : orderOf σ = t.order := by
    rw [orderOf_pow_of_dvd (by omega) (by rw [hord]; exact Dvd.intro _ rfl), hord,
      Nat.mul_div_cancel_left _ (by omega)]
  have hσpow : ∀ (n : ℕ) (c : K), (σ.toRingHom ^ n) c = c ^ ((p ^ f) ^ n) := by
    intro n
    induction n with
    | zero => intro c; rw [pow_zero, pow_zero, pow_one]; rfl
    | succ n ih =>
      intro c
      rw [pow_succ', RingHom.coe_mul, Function.comp_apply, ih]
      change σ (c ^ ((p ^ f) ^ n)) = _
      rw [hσ, ← pow_mul, ← pow_succ]
  obtain ⟨-, S, hS, hcardS⟩ := hfix (Subgroup.zpowers σ)
  rw [Nat.card_zpowers, hσord, Nat.mul_div_cancel _ (by omega)] at hcardS
  have hSσ : (S : Set K) = {c | c ^ (p ^ f) = c} := by
    rw [hS]
    ext c
    simp only [Set.mem_ofPred_eq]
    constructor
    · intro h
      rw [← hσ]
      exact h σ (Subgroup.mem_zpowers σ)
    · intro h τ hτ
      have hfin : IsOfFinOrder σ := orderOf_pos_iff.1 (by rw [hσord]; exact hm)
      obtain ⟨n, rfl⟩ := (Submonoid.mem_powers_iff _ _).1 (hfin.mem_powers_iff_mem_zpowers.2 hτ)
      induction n with
      | zero => rw [pow_zero, RingAut.one_apply]
      | succ n ih => rw [pow_succ', RingAut.mul_apply, ih (Subgroup.npow_mem_zpowers _ _), hσ, h]
  have htop : ∀ a, (t.orbit a).card = t.order → orbitField t K σ.toRingHom a = ⊤ := by
    intro a ha
    refine eq_top_iff.2 fun c _ => mem_orbitField.2 ?_
    rw [hσpow, ha, ← hK, Nat.card_eq_fintype_card, FiniteField.pow_card]
  have hone : ∀ a, (t.orbit a).card = 1 → orbitField t K σ.toRingHom a = S := by
    intro a ha
    refine SetLike.ext' ?_
    rw [hSσ]
    ext c
    rw [SetLike.mem_coe, mem_orbitField, hσpow, ha, pow_one, Set.mem_ofPred_eq]
  refine ⟨σ, hσ, hσord, fun a => ?_, htop, S, hSσ, hcardS, hone⟩
  rcases t.card_orbit a with ha | ha
  · rw [hone a ha, hcardS, ha, pow_one]
  · rw [htop a ha, ha, ← hK]
    exact Nat.card_congr Subfield.topEquiv.toEquiv

end CFSG.LieType.Chevalley
