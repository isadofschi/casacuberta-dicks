/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Cited/FourGroupCentralizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.GroupTheory.HyperplaneGeneration
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.PUnit
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.Order.SetNotation
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar
public import Mathlib.GroupTheory.SpecificGroups.KleinFour

public section

namespace CFSG.Walter.Suzuki

variable {M : Type*} [Group M] [Finite M]

theorem le_centralizer_of_isKleinFour {S N : Subgroup M} [N.Normal] (hS : IsKleinFour S)
    (hN : Odd (Nat.card N))
    (hab : ∀ s ∈ S, s ≠ 1 → IsMulCommutative (Subgroup.centralizer ({s} : Set M))) :
    S ≤ Subgroup.centralizer (N : Set M) := by
  have hSab : ∀ a b : S, a * b = b * a := mul_comm_of_exponent_two hS.exponent_two
  have : CFSG.IsElementaryAbelian 2 S :=
    { toIsMulCommutative := ⟨⟨hSab⟩⟩
      exponent_dvd_p := by rw [hS.exponent_two] }
  let : MulDistribMulAction S N :=
    MulDistribMulAction.compHom N ((MulAut.conjNormal (H := N)).comp S.subtype)
  have hgen := CFSG.SolvableHall.coprime_centralizer_generation (p := 2) (A := S) (H := N)
    (by rw [hS.card_four]; norm_num)
    (fun h => (Nat.not_even_iff_odd.mpr hN) (even_iff_two_dvd.mpr h))
  intro s hs
  rw [Subgroup.mem_centralizer_iff]
  intro x hx
  have hle : ⨆ (a : S) (_ : a ≠ 1), CFSG.fixedPointSubgroup (Subgroup.zpowers a) N ≤
      (Subgroup.centralizer ({s} : Set M)).comap N.subtype := by
    refine iSup₂_le fun a ha => ?_
    intro y hy
    rw [CFSG.SolvableHall.mem_fixedPointSubgroup_zpowers_iff] at hy
    have hya : (y : M) * a = a * y := by
      have h := congrArg Subtype.val hy
      change ((MulAut.conjNormal (a : M)) y : M) = y at h
      rw [MulAut.conjNormal_apply] at h
      calc (y : M) * a = (a * y * (a : M)⁻¹) * a := by rw [h]
        _ = a * y := by group
    have ha1 : (a : M) ≠ 1 := fun h => ha (Subtype.ext h)
    have hC := hab a a.2 ha1
    have hsC : s ∈ Subgroup.centralizer ({(a : M)} : Set M) :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
        (congrArg Subtype.val (hSab ⟨s, hs⟩ a))
    have hyC : (y : M) ∈ Subgroup.centralizer ({(a : M)} : Set M) :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hya
    have := congrArg Subtype.val (hC.is_comm.comm ⟨y, hyC⟩ ⟨s, hsC⟩)
    exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr this
  have hmem := hle (hgen.symm ▸ Subgroup.mem_top (⟨x, hx⟩ : N))
  exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hmem)

end CFSG.Walter.Suzuki
