/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/KleinFourSemidirectInvolution.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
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
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

noncomputable section

open scoped Pointwise

namespace CFSG.GorensteinWalter

universe u

/-! An involution outside the Klein-four factor of a semidirect product has
a nontrivial commuting involution in the complementary factor. -/

public theorem exists_complement_involution_commuting_of_kleinFour_sup
    {G : Type u} [Group G] [Finite G]
    (A V E : Subgroup G)
    (hVnorm : IsNormalIn V A)
    (hEleA : E ≤ A)
    (hVK : IsKleinFour V)
    (hdisj : Disjoint V E)
    (hsup : V ⊔ E = A)
    {y : G} (hyA : y ∈ A) (hyI : IsInvolution y) (hyV : y ∉ V) :
    ∃ e : G, e ∈ E ∧ IsInvolution e ∧ Commute e y := by
  classical
  have hEnormV : E ≤ Subgroup.normalizer (V : Set G) := by
    rw [Subgroup.le_normalizer_iff]
    intro e he v hv
    exact hVnorm.2 e (hEleA he) v hv
  have hySup : y ∈ V ⊔ E := by
    rw [hsup]
    exact hyA
  have hyProd : y ∈ (V : Set G) * (E : Set G) := by
    rw [← Subgroup.coe_mul_of_right_le_normalizer_left V E hEnormV]
    exact hySup
  rcases hyProd with ⟨v, hv, e, he, hve⟩
  have hve' : v * e = y := hve
  have heA : e ∈ A := hEleA he
  have hevV : e * v * e⁻¹ ∈ V := hVnorm.2 e heA v hv
  have hwV : v * (e * v * e⁻¹) ∈ V := V.mul_mem hv hevV
  have hy2 : y * y = 1 := by simpa [pow_two] using hyI.2
  have hwe2 : (v * (e * v * e⁻¹)) * e ^ 2 = 1 := by
    rw [pow_two]
    calc
      (v * (e * v * e⁻¹)) * (e * e) = (v * e) * (v * e) := by group
      _ = y * y := congrArg₂ (· * ·) hve' hve'
      _ = 1 := hy2
  have he2V : e ^ 2 ∈ V := by
    have heq : e ^ 2 = (v * (e * v * e⁻¹))⁻¹ := by
      calc
        e ^ 2 = (v * (e * v * e⁻¹))⁻¹ *
            ((v * (e * v * e⁻¹)) * e ^ 2) := by group
        _ = (v * (e * v * e⁻¹))⁻¹ := by rw [hwe2]; simp
    rw [heq]
    exact V.inv_mem hwV
  have he2E : e ^ 2 ∈ E := E.pow_mem he 2
  have he2 : e ^ 2 = 1 := by
    have hbot : e ^ 2 ∈ (⊥ : Subgroup G) :=
      (disjoint_iff_inf_le.mp hdisj) ⟨he2V, he2E⟩
    exact Subgroup.mem_bot.mp hbot
  have hee : e * e = 1 := by simpa [pow_two] using he2
  have hene : e ≠ 1 := by
    intro he1
    apply hyV
    have : v = y := by simpa [he1] using hve'
    rw [← this]
    exact hv
  have heI : IsInvolution e := ⟨hene, he2⟩
  have hv2 : v * v = 1 := by
    simpa using congrArg Subtype.val (hVK.mul_self ⟨v, hv⟩)
  have hev : e * v = v * e := by
    have hsq : (v * e) * (v * e) = 1 := by rw [hve', hy2]
    have hcalc : v * ((v * e) * (v * e)) * e = e * v := by
      calc
        v * ((v * e) * (v * e)) * e = (v * v) * e * v * (e * e) := by group
        _ = e * v := by rw [hv2, hee]; simp
    calc
      e * v = v * ((v * e) * (v * e)) * e := hcalc.symm
      _ = v * e := by rw [hsq]; simp
  refine ⟨e, he, heI, ?_⟩
  rw [commute_iff_eq]
  calc
    e * y = e * (v * e) := congrArg (fun z => e * z) hve'.symm
    _ = (e * v) * e := by group
    _ = (v * e) * e := by rw [hev]
    _ = y * e := congrArg (fun z => z * e) hve'

end CFSG.GorensteinWalter
