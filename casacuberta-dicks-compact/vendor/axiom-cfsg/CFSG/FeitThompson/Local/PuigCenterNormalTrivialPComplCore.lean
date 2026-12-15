/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/PuigCenterNormalTrivialPComplCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.PuigSubgroupIteration
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
import CFSG.FeitThompson.Foundations.PrimeCoreLargestNormalPSubgroup
import CFSG.FeitThompson.Local.CentralSylowFixedFreeCycle
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PuigCenterSylowInPrimeCore
import CFSG.FeitThompson.Local.SylowInterNormalSylowOrder
public import CFSG.FeitThompson.Local.SylowPuigCentralizerExtension
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.Positivity.Finset

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup

variable {G : Type*} [Group G] {p : ℕ}

theorem map_mk'_inf_sylow_eq_pCore [Finite G] (hp : p.Prime) (S : Sylow p G) :
    (puigCentralizerContainer p G ⊓ (S : Subgroup G)).map
        (QuotientGroup.mk' (centralizer (puigCenterPCore p G : Set G)))
      = pCore p (G ⧸ centralizer (puigCenterPCore p G : Set G)) := by
  have := Fact.mk hp
  have hsurj : Function.Surjective
      (QuotientGroup.mk' (centralizer (puigCenterPCore p G : Set G))) :=
    QuotientGroup.mk'_surjective _
  refine le_antisymm ?_ ?_
  · rintro y ⟨x, hx, rfl⟩
    exact mem_puigCentralizerContainer_iff.1 (mem_inf.1 hx).1
  · intro q hq
    have hqS : q ∈ (S : Subgroup G).map
        (QuotientGroup.mk' (centralizer (puigCenterPCore p G : Set G))) := by
      have h := pCore_le_sylow hp (Sylow.mapSurjective hsurj S) hq
      rwa [Sylow.coe_mapSurjective] at h
    obtain ⟨s, hs, rfl⟩ := hqS
    exact mem_map_of_mem _ (mem_inf.2 ⟨mem_puigCentralizerContainer_iff.2 hq, hs⟩)

theorem centralizer_sup_inf_sylow [Finite G] (hp : p.Prime) (S : Sylow p G) :
    centralizer (puigCenterPCore p G : Set G)
        ⊔ (puigCentralizerContainer p G ⊓ (S : Subgroup G))
      = puigCentralizerContainer p G := by
  have hker : (QuotientGroup.mk' (centralizer (puigCenterPCore p G : Set G))).ker
      = centralizer (puigCenterPCore p G : Set G) := QuotientGroup.ker_mk' _
  calc centralizer (puigCenterPCore p G : Set G)
        ⊔ (puigCentralizerContainer p G ⊓ (S : Subgroup G))
      = comap (QuotientGroup.mk' (centralizer (puigCenterPCore p G : Set G)))
          ((centralizer (puigCenterPCore p G : Set G)
            ⊔ (puigCentralizerContainer p G ⊓ (S : Subgroup G))).map
            (QuotientGroup.mk' (centralizer (puigCenterPCore p G : Set G)))) :=
        (comap_map_eq_self (by rw [hker]; exact le_sup_left)).symm
    _ = comap (QuotientGroup.mk' (centralizer (puigCenterPCore p G : Set G)))
          (pCore p (G ⧸ centralizer (puigCenterPCore p G : Set G))) := by
        rw [Subgroup.map_sup, QuotientGroup.map_mk'_self, bot_sup_eq,
          map_mk'_inf_sylow_eq_pCore hp S]
    _ = puigCentralizerContainer p G := (puigCentralizerContainer_eq p G).symm

theorem map_puigCenter_inf_sylow [Finite G] [Group.IsSolvable G] (hp : p.Prime)
    (hGodd : Odd (Nat.card G)) (S : Sylow p G) :
    (puigCenter ↥(puigCentralizerContainer p G ⊓ (S : Subgroup G))).map
        (puigCentralizerContainer p G ⊓ (S : Subgroup G)).subtype
      = (puigCenter (S : Subgroup G)).map (S : Subgroup G).subtype := by
  rw [map_puigCenter_subtype, map_puigCenter_subtype, map_puigSubgroup_inf_sylow hp hGodd S]

theorem normal_map_puigCenter_sylow [Finite G] [Group.IsSolvable G] (hp : p.Prime) (hpodd : Odd p)
    (hGodd : Odd (Nat.card G)) (hp' : pComplCore p G = ⊥) (S : Sylow p G) :
    ((puigCenter (S : Subgroup G)).map (S : Subgroup G).subtype).Normal := by
  have := Fact.mk hp
  set Y : Subgroup G := puigCenterPCore p G with hY
  set C : Subgroup G := puigCentralizerContainer p G with hC
  set R : Subgroup G := C ⊓ (S : Subgroup G) with hR
  set K : Subgroup G := (puigCenter (S : Subgroup G)).map (S : Subgroup G).subtype with hK
  have hfrat : normalizer (R : Set G) ⊔ C = ⊤ :=
    normalizer_sup_eq_top_of_normal (p := p) inf_le_left (natCard_inf_sylow C S)
  have hCsup : centralizer (Y : Set G) ⊔ R = C := centralizer_sup_inf_sylow hp S
  have hRK : normalizer (R : Set G) ≤ normalizer (K : Set G) := by
    have h := normalizer_le_normalizer_map_subtype R (puigCenter R)
    rwa [map_puigCenter_inf_sylow hp hGodd S] at h
  have hKY : K ≤ Y := by
    rw [hY, puigCenterPCore_eq]
    exact map_puigCenter_sylow_le_map_puigCenter_pCore hp hpodd hGodd hp' S
  have hNK : centralizer (Y : Set G) ≤ normalizer (K : Set G) :=
    (centralizer_le (by exact_mod_cast hKY)).trans (centralizer_le_normalizer _)
  rw [← normalizer_eq_top_iff]
  refine top_le_iff.1 ?_
  rw [← hfrat]
  exact sup_le hRK (hCsup.ge.trans (sup_le hNK (le_normalizer.trans hRK)))

theorem conj_mem_map_puigCenter_sylow [Finite G] [Group.IsSolvable G] (hp : p.Prime) (hpodd : Odd p)
    (hGodd : Odd (Nat.card G)) (hp' : pComplCore p G = ⊥) (S : Sylow p G) {x : G}
    (hx : x ∈ (puigCenter (S : Subgroup G)).map (S : Subgroup G).subtype) (g : G) :
    g * x * g⁻¹ ∈ (puigCenter (S : Subgroup G)).map (S : Subgroup G).subtype :=
  (normal_map_puigCenter_sylow hp hpodd hGodd hp' S).conj_mem x hx g

end CFSG.FeitThompson

end
