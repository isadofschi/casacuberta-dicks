/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PrimeThreeNormalizerInvertedCoset.lean`.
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
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section1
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
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-! # Uniqueness of inverted elements in order-three cosets -/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- If an order-three subgroup has normalizer `M`, then two elements of `M`
inverted by an involution outside `M` cannot lie in the same left coset of
that subgroup. -/
public theorem inverted_elements_eq_of_mul_inv_mem_card_three_normalizer
    {G : Type u} [Group G] [Finite G]
    (M F : Subgroup G)
    (hFcard : Nat.card F = 3)
    (hFnormalizer : Subgroup.normalizer (F : Set G) = M)
    {y x z : G}
    (hy : IsInvolution y) (hyM : y ∉ M)
    (hx : x ∈ invertedElements M y)
    (hz : z ∈ invertedElements M y)
    (hprodF : x * z⁻¹ ∈ F) :
    x = z := by
  classical
  let : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  let f : G := x * z⁻¹
  have hfF : f ∈ F := hprodF
  by_contra hxz
  have hfne : f ≠ 1 := by
    intro hf
    apply hxz
    change x * z⁻¹ = 1 at hf
    calc
      x = (x * z⁻¹) * z := by group
      _ = z := by rw [hf]; simp
  have hF_eq_zpowers : F = Subgroup.zpowers f := by
    apply le_antisymm
    · intro a ha
      let fF : F := ⟨f, hfF⟩
      let aF : F := ⟨a, ha⟩
      have hfFne : fF ≠ 1 := by
        intro h
        apply hfne
        exact congrArg Subtype.val h
      have haz := mem_zpowers_of_prime_card
        (G := F) (p := 3) hFcard (g := fF) (g' := aF) hfFne
      rcases Subgroup.mem_zpowers_iff.mp haz with ⟨n, hn⟩
      apply Subgroup.mem_zpowers_iff.mpr
      exact ⟨n, congrArg Subtype.val hn⟩
    · exact Subgroup.zpowers_le.mpr hfF
  have hxTop : x ∈ invertedElements (⊤ : Subgroup G) y :=
    ⟨by simp, hx.2⟩
  have hzTop : z ∈ invertedElements (⊤ : Subgroup G) y :=
    ⟨by simp, hz.2⟩
  let v : G := z * y
  have hvI : IsInvolution v := by
    dsimp [v]
    rw [fact_1_4_involution_mul hy]
    refine ⟨?_, ?_⟩
    · intro hzy
      apply hyM
      simpa [hzy] using hz.1
    · have hyInv : y⁻¹ = y := inv_eq_of_mul_eq_one_right
        (by simpa [pow_two] using hy.2)
      simpa [hyInv] using hz.2
  have hfInv : f ∈ invertedElements (⊤ : Subgroup G) v := by
    simpa [f, v] using fact_1_4_inverted_mul_inv hy hxTop hzTop
  have hvNormF : v ∈ Subgroup.normalizer (F : Set G) := by
    rw [Subgroup.mem_normalizer_iff_map_conj_eq, hF_eq_zpowers,
      MonoidHom.map_zpowers]
    change Subgroup.zpowers (v * f * v⁻¹) = Subgroup.zpowers f
    rw [hfInv.2]
    simp
  have hvM : v ∈ M := by
    rw [← hFnormalizer]
    exact hvNormF
  apply hyM
  have hyEq : y = z⁻¹ * v := by
    dsimp [v]
    group
  rw [hyEq]
  exact M.mul_mem (M.inv_mem hz.1) hvM

end CFSG.GorensteinWalter
