/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCaseLinearPerfectCyclicNormalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CyclicSubgroupCharacteristic
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseLinearSemidirectComplement
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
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
public import Mathlib.Algebra.Polynomial.SpecificDegree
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
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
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
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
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
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# Cyclic normalizers in perfect groups

A nontrivial prime-order subgroup cannot have a cyclic normalizer in a
perfect finite group when all Sylow subgroups for that prime are cyclic.
Burnside transfer would otherwise give a nontrivial cyclic quotient.
-/

noncomputable section
namespace CFSG.GorensteinWalter
universe u

/-- In a perfect finite group with cyclic Sylow `p`-subgroups, the
normalizer of an order-`p` subgroup is not cyclic. -/
public theorem normalizer_not_cyclic_of_perfect_of_prime_card
    {H : Type u} [Group H] [Finite H]
    {p : ℕ} [Fact p.Prime]
    (hperf : Group.IsPerfect H)
    (X : Subgroup H) (hXcard : Nat.card X = p)
    (hSylowCyc : ∀ S : Sylow p H, IsCyclic S) :
    ¬ IsCyclic (Subgroup.normalizer (X : Set H)) := by
  intro hNcyc
  have hXp : IsPGroup p X :=
    IsPGroup.of_card (n := 1) (by simp [hXcard])
  obtain ⟨S, hXS⟩ := hXp.exists_le_sylow
  have hScyc : IsCyclic S := hSylowCyc S
  have hNSleNX : Subgroup.normalizer ((S : Subgroup H) : Set H) ≤
      Subgroup.normalizer (X : Set H) :=
    normalizer_le_normalizer_of_le_cyclic hScyc hXS
  have hNSleCS : Subgroup.normalizer ((S : Subgroup H) : Set H) ≤
      Subgroup.centralizer ((S : Subgroup H) : Set H) := by
    intro n hn
    rw [Subgroup.mem_centralizer_iff]
    intro s hs
    let nN : Subgroup.normalizer (X : Set H) := ⟨n, hNSleNX hn⟩
    let sN : Subgroup.normalizer (X : Set H) :=
      ⟨s, hNSleNX (Subgroup.le_normalizer hs)⟩
    let : IsCyclic (Subgroup.normalizer (X : Set H)) := hNcyc
    have hcomm : nN * sN = sN * nN :=
      hNcyc.isMulCommutative.is_comm.comm nN sN
    exact (congrArg Subtype.val hcomm).symm
  let tr : H →* S := MonoidHom.transferSylow S hNSleCS
  have htr : ∀ x : H, tr x = 1 :=
    MonoidHom.eq_one_of_perfect_of_cyclic hperf hScyc tr
  have hker : tr.ker = ⊤ := by
    apply top_unique
    intro x _hx
    exact htr x
  have hcomp : tr.ker.IsComplement' (S : Subgroup H) :=
    MonoidHom.ker_transferSylow_isComplement' S hNSleCS
  have hSbot : (S : Subgroup H) = ⊥ := by
    have hd := hcomp.disjoint
    rw [disjoint_iff, hker, top_inf_eq] at hd
    exact hd
  have hXbot : X = ⊥ := le_bot_iff.mp (hXS.trans (le_of_eq hSbot))
  have hXone : Nat.card X = 1 := Subgroup.card_eq_one.mpr hXbot
  rw [hXcard] at hXone
  exact (Fact.out : p.Prime).ne_one hXone

end CFSG.GorensteinWalter
