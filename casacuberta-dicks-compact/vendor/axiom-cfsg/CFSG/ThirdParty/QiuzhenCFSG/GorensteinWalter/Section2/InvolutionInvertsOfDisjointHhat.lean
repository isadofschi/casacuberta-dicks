/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/InvolutionInvertsOfDisjointHhat.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import Mathlib.GroupTheory.FixedPointFree

namespace CFSG
end CFSG
open CFSG

/-!
# Fixed-point-free inversion below the distinguished maximal subgroup

This module packages the elementary endpoint used in Bender's Lemma 2.3(ii):
an involution normalizing a subgroup disjoint from `Hhat` acts on that
subgroup fixed-point-freely, because every fixed point centralizes `t` and
therefore lies in `H ≤ Hhat`.  A fixed-point-free involutory automorphism is
inversion.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- Let `D` be normalized by the distinguished involution `t`.  If
`D ⊓ Hhat = ⊥`, then conjugation by `t` inverts every element of `D`.

No odd-order hypothesis is needed: fixed-point-free involutory
automorphisms are inversion and force odd order automatically. -/
public theorem involution_inverts_of_mem_normalizer_inf_Hhat_eq_bot
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (D : Subgroup G)
    (htN : c.t ∈ Subgroup.normalizer (D : Set G))
    (hD : D ⊓ c.Hhat = ⊥) :
    ∀ x : G, x ∈ D → c.t * x * c.t⁻¹ = x⁻¹ := by
  let tN : Subgroup.normalizer (D : Set G) := ⟨c.t, htN⟩
  let phi : MulAut D := D.normalizerMonoidHom tN
  have htt : c.t * c.t = 1 := by
    simpa [pow_two] using c.t_involution.2
  have htInvSelf : c.t⁻¹ = c.t := inv_eq_of_mul_eq_one_right htt
  have hphiInvolutive : Function.Involutive phi := by
    intro y
    apply Subtype.ext
    simp only [phi, tN, Subgroup.normalizerMonoidHom_apply_apply_coe]
    rw [htInvSelf]
    calc
      c.t * (c.t * (y : G) * c.t) * c.t =
          (c.t * c.t) * (y : G) * (c.t * c.t) := by group
      _ = (y : G) := by rw [htt]; simp
  have hphiFixedPointFree : MonoidHom.FixedPointFree phi := by
    intro y hyfix
    apply Subtype.ext
    have hyconj : c.t * (y : G) * c.t⁻¹ = (y : G) := by
      simpa [phi, tN, Subgroup.normalizerMonoidHom_apply_apply_coe] using
        congrArg Subtype.val hyfix
    have hty : c.t * (y : G) = (y : G) * c.t := by
      have hmul := congrArg (fun z : G => z * c.t) hyconj
      simpa [mul_assoc] using hmul
    have hyH : (y : G) ∈ c.H := by
      rw [c.H_eq_centralizer, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      exact hty.symm
    have hybot : (y : G) ∈ (⊥ : Subgroup G) := by
      rw [← hD]
      exact ⟨y.property, c.H_le_Hhat hyH⟩
    exact Subgroup.mem_bot.mp hybot
  intro x hx
  have hxinv := congrFun
    (hphiFixedPointFree.coe_eq_inv_of_involutive hphiInvolutive)
    (⟨x, hx⟩ : D)
  simpa [phi, tN, Subgroup.normalizerMonoidHom_apply_apply_coe] using
    congrArg Subtype.val hxinv

end CFSG.GorensteinWalter
