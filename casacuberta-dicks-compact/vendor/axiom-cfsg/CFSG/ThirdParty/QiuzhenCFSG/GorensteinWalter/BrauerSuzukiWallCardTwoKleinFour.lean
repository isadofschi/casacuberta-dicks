/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/BrauerSuzukiWallCardTwoKleinFour.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardH
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallDefs
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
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
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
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
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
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

/-!
# The involution centralizer in the order-two branch

When the abelian subgroup `K` has order two, it is generated by the
distinguished involution `t`.  The join description of `H` then shows that
all four elements of `H` have exponent two, so `H` is Klein four.
-/

open scoped Pointwise

namespace CFSG.GorensteinWalter

universe u

/-- In the `|K| = 2` branch of the Brauer--Suzuki--Wall hypotheses, the
distinguished involution centralizer is Klein four. -/
public theorem BrauerSuzukiWallHypotheses.isKleinFour_H_of_card_K_eq_two
    {G : Type u} [Group G] [Finite G]
    (h : BrauerSuzukiWallHypotheses G)
    (hk : Nat.card h.K = 2) :
    IsKleinFour h.H := by
  classical
  let T : Subgroup G := Subgroup.zpowers h.t
  let S : Subgroup G := Subgroup.zpowers h.s
  have htOrder : orderOf h.t = 2 :=
    orderOf_eq_prime h.t_involution.2 h.t_involution.1
  have hsOrder : orderOf h.s = 2 :=
    orderOf_eq_prime h.s_involution.2 h.s_involution.1
  have hTcard : Nat.card T = 2 := by
    simp [T, Nat.card_zpowers, htOrder]
  have hScard : Nat.card S = 2 := by
    simp [S, Nat.card_zpowers, hsOrder]
  have hTleK : T ≤ h.K := Subgroup.zpowers_le.mpr h.t_mem_K
  have hTK : T = h.K := by
    apply Subgroup.eq_of_le_of_card_ge hTleK
    rw [hTcard, hk]
  have hst : h.s * h.t * h.s⁻¹ = h.t := by
    rw [h.s_inverts_K h.t h.t_mem_K]
    exact inv_eq_of_mul_eq_one_right (by
      simpa [pow_two] using h.t_involution.2)
  have hsNorm : h.s ∈ Subgroup.normalizer (T : Set G) := by
    rw [Subgroup.mem_normalizer_iff]
    intro x
    constructor
    · intro hx
      rw [hTK] at hx ⊢
      exact h.s_inverts_K x hx ▸ h.K.inv_mem hx
    · intro hx
      rw [hTK] at hx ⊢
      have hss : h.s * h.s = 1 := by
        simpa [pow_two] using h.s_involution.2
      have hsinv : h.s⁻¹ = h.s :=
        inv_eq_of_mul_eq_one_right (by
          simpa [pow_two] using h.s_involution.2)
      have hinv := h.s_inverts_K (h.s * x * h.s⁻¹) hx
      have hdouble : h.s * (h.s * x * h.s⁻¹) * h.s⁻¹ = x := by
        rw [hsinv]
        calc
          h.s * (h.s * x * h.s) * h.s =
              (h.s * h.s) * x * (h.s * h.s) := by group
          _ = x := by rw [hss]; simp
      rw [hdouble.symm.trans hinv]
      exact h.K.inv_mem hx
  have hSNorm : S ≤ Subgroup.normalizer (T : Set G) :=
    Subgroup.zpowers_le.mpr hsNorm
  have htT : h.t ∈ T := Subgroup.mem_zpowers h.t
  have hsS : h.s ∈ S := Subgroup.mem_zpowers h.s
  have htTne : (⟨h.t, htT⟩ : T) ≠ 1 := by
    intro ht
    exact h.t_involution.1 (congrArg Subtype.val ht)
  have hsSne : (⟨h.s, hsS⟩ : S) ≠ 1 := by
    intro hs
    exact h.s_involution.1 (congrArg Subtype.val hs)
  have hTcases : ∀ x : T, x = 1 ∨ x = ⟨h.t, htT⟩ := by
    intro x
    by_cases hx : x = 1
    · exact Or.inl hx
    · rcases (Nat.card_eq_two_iff' (1 : T)).mp hTcard with
        ⟨y, _hy, hyuniq⟩
      exact Or.inr ((hyuniq x hx).trans (hyuniq ⟨h.t, htT⟩ htTne).symm)
  have hScases : ∀ x : S, x = 1 ∨ x = ⟨h.s, hsS⟩ := by
    intro x
    by_cases hx : x = 1
    · exact Or.inl hx
    · rcases (Nat.card_eq_two_iff' (1 : S)).mp hScard with
        ⟨y, _hy, hyuniq⟩
      exact Or.inr ((hyuniq x hx).trans (hyuniq ⟨h.s, hsS⟩ hsSne).symm)
  have hHcard : Nat.card h.H = 4 := by rw [h.card_H, hk]
  have hpow : ∀ x : h.H, x ^ 2 = 1 := by
    intro x
    have hxprod : (x : G) ∈ (T : Set G) * (S : Set G) := by
      rw [← Subgroup.coe_mul_of_right_le_normalizer_left T S hSNorm]
      change (x : G) ∈ (T ⊔ S : Subgroup G)
      rw [hTK]
      change (x : G) ∈ h.K ⊔ Subgroup.zpowers h.s
      rw [← h.H_eq_join]
      exact x.property
    rcases hxprod with ⟨a, haT, b, hbS, hab⟩
    let aT : T := ⟨a, haT⟩
    let bS : S := ⟨b, hbS⟩
    rcases hTcases aT with ha | ha
    · have haG : a = 1 := congrArg Subtype.val ha
      rw [haG] at hab
      have hxb : (x : G) = b := hab.symm.trans (one_mul b)
      rcases hScases bS with hb | hb
      · have hbG : b = 1 := congrArg Subtype.val hb
        apply Subtype.ext
        simp [hxb, hbG]
      · have hbG : b = h.s := congrArg Subtype.val hb
        apply Subtype.ext
        simpa [hxb, hbG, pow_two] using h.s_involution.2
    · have haG : a = h.t := congrArg Subtype.val ha
      rcases hScases bS with hb | hb
      · have hbG : b = 1 := congrArg Subtype.val hb
        apply Subtype.ext
        change (x : G) ^ 2 = 1
        simpa [← hab, haG, hbG, pow_two] using h.t_involution.2
      · have hbG : b = h.s := congrArg Subtype.val hb
        apply Subtype.ext
        change (x : G) ^ 2 = 1
        rw [← hab, haG, hbG, pow_two]
        have htcomm : h.t * h.s = h.s * h.t := by
          symm
          calc
            h.s * h.t = (h.s * h.t * h.s⁻¹) * h.s := by group
            _ = h.t * h.s := by rw [hst]
        calc
          (h.t * h.s) * (h.t * h.s) =
              h.t * (h.s * h.t) * h.s := by group
          _ = h.t * (h.t * h.s) * h.s := by rw [htcomm.symm]
          _ = (h.t * h.t) * (h.s * h.s) := by group
          _ = 1 := by
            rw [show h.t * h.t = 1 by
                  simpa [pow_two] using h.t_involution.2,
              show h.s * h.s = 1 by
                  simpa [pow_two] using h.s_involution.2]
            simp
  have : Nontrivial h.H :=
    Finite.one_lt_card_iff_nontrivial.mp (by rw [hHcard]; norm_num)
  exact {
    card_four := hHcard
    exponent_two :=
      (Monoid.exponent_eq_prime_iff Nat.prime_two).2 fun x hx ↦
        orderOf_eq_prime (hpow x) hx }

end CFSG.GorensteinWalter
