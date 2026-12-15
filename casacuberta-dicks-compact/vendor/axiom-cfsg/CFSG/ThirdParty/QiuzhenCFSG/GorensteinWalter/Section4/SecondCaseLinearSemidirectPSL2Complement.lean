/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCaseLinearSemidirectPSL2Complement.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.MatrixGroups.PSL2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2CoprimePrimeCentralizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseLinearSemidirectComplement
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.Tactic.Basic
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

noncomputable section

namespace CFSG.GorensteinWalter

universe u

open BenderSuzuki.MatrixGroups
open scoped Pointwise

/-- The defining-characteristic normal subgroup in a Dickson semidirect
subgroup is a normal complement to the normalizer of a selected coprime
prime-order subgroup lying in the cyclic complement. -/
public theorem secondCase_linear_semidirect_psl2_normal_complement
    {F : Type u} [Field F] [Finite F]
    {r f p : ℕ} [Fact r.Prime] [Fact p.Prime]
    (hFcard : Nat.card F = r ^ f) (hpne : p ≠ r)
    (H : Subgroup (PSL2MatrixGroup F))
    (N C X : Subgroup H)
    (hNnormal : N.Normal)
    (hNelem : IsElementaryAbelian r N)
    (hNcard_dvd : Nat.card N ∣ Nat.card F)
    (hCcyc : IsCyclic C) (hdisj : Disjoint N C)
    (hjoin : N ⊔ C = ⊤) (hXleC : X ≤ C)
    (hXcard : Nat.card X = p) (hXne : X ≠ ⊥)
    (hNcyc : IsCyclic (Subgroup.normalizer (X : Set H))) :
    N.Normal ∧
      Subgroup.normalizer (X : Set H) = C ∧
      N ⊓ Subgroup.normalizer (X : Set H) = ⊥ ∧
      N ⊔ Subgroup.normalizer (X : Set H) = ⊤ ∧
      Nat.card N ∣ Nat.card F := by
  let : IsElementaryAbelian r N := hNelem
  have hNnorm : ∀ n : H, n ∈ N →
      n ∈ Subgroup.normalizer (X : Set H) → n = 1 := by
    intro n hn hnorm
    by_contra hn1
    obtain ⟨x, hx1⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hXne
    have hx : (x : H) ∈ X := x.property
    have hnN : (⟨n, hn⟩ : N) ≠ 1 := by
      intro h
      apply hn1
      exact congrArg Subtype.val h
    have hnexp : Monoid.exponent N ∣ r :=
      IsElementaryAbelian.exponent_dvd_p r N
    have hnpow : (⟨n, hn⟩ : N) ^ r = 1 :=
      (Monoid.exponent_dvd_iff_forall_pow_eq_one.mp hnexp) _
    have hnorderN : orderOf (⟨n, hn⟩ : N) = r :=
      orderOf_eq_prime hnpow hnN
    have hnorder : orderOf (n : H) = r := by
      calc
        orderOf (n : H) = orderOf (⟨n, hn⟩ : N) :=
          Subgroup.orderOf_coe (⟨n, hn⟩ : N)
        _ = r := hnorderN
    have hxne : (x : H) ≠ 1 := by
      intro h
      apply hx1
      exact Subtype.ext h
    have hxdiv : orderOf (x : H) ∣ Nat.card X :=
      Subgroup.orderOf_dvd_natCard X hx
    have hxorder : orderOf (x : H) = p := by
      apply orderOf_eq_prime
      · have hdiv : orderOf (x : H) ∣ p := by simpa [hXcard] using hxdiv
        rw [← orderOf_dvd_iff_pow_eq_one]
        exact hdiv
      · exact hxne
    let nN : Subgroup.normalizer (X : Set H) := ⟨n, hnorm⟩
    let xN : Subgroup.normalizer (X : Set H) :=
      ⟨(x : H), Subgroup.le_normalizer hx⟩
    have hcommN : nN * xN = xN * nN := by
      exact hNcyc.isMulCommutative.is_comm.comm _ _
    have hcomm : n * (x : H) = (x : H) * n := congrArg Subtype.val hcommN
    have hcommAmbient :
        Commute (H.subtype n) (H.subtype (x : H)) := by
      change H.subtype n * H.subtype (x : H) =
        H.subtype (x : H) * H.subtype n
      exact congrArg H.subtype hcomm
    have hnorderAmbient : orderOf (H.subtype n) = r := by
      exact (orderOf_injective H.subtype H.subtype_injective n).trans hnorder
    have hxorderAmbient : orderOf (H.subtype (x : H)) = p := by
      exact (orderOf_injective H.subtype H.subtype_injective (x : H)).trans hxorder
    exact (psl2_no_commuting_distinct_prime_order
      (F := F) (r := r) (p := p) hFcard hpne
      (a := H.subtype n) (b := H.subtype (x : H))
      (haorder := hnorderAmbient) (hborder := hxorderAmbient)
      (hcomm := hcommAmbient)).elim
  have hbase := normal_complement_of_semidirect_cyclic_normalizer
    N C X hNnormal hCcyc hdisj hjoin hXleC hNnorm
  refine ⟨hbase.1, hbase.2.1, hbase.2.2.1, hbase.2.2.2, ?_⟩
  exact hNcard_dvd

end CFSG.GorensteinWalter
