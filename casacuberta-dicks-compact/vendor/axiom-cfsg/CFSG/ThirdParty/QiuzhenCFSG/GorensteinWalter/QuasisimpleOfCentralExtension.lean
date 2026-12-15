/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/QuasisimpleOfCentralExtension.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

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
public import Mathlib.GroupTheory.IsPerfect

namespace CFSG
end CFSG
open CFSG

/-!
# Quasisimplicity of perfect central extensions

A perfect group surjecting onto a simple group through a central kernel is
quasisimple.  This is the final abstract lift needed after identifying the
simple quotient image of a component normal closure in a `D`-group.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- A nontrivial perfect central extension of a simple group is quasisimple. -/
public theorem isQuasisimple_of_perfect_of_ker_le_center_of_surjective_simple
    {N S : Type u} [Group N] [Group S]
    (f : N →* S) (hf : Function.Surjective f)
    (hNne : Nontrivial N) (hNperf : Group.IsPerfect N)
    (hSsimple : IsSimpleGroup S)
    (hker : f.ker ≤ Subgroup.center N) :
    IsQuasisimple N := by
  let : Nontrivial N := hNne
  let : Group.IsPerfect N := hNperf
  let : IsSimpleGroup S := hSsimple
  have hSperf : Group.IsPerfect S :=
    Group.IsPerfect.ofSurjective hf
  let : Group.IsPerfect S := hSperf
  have hScenter : Subgroup.center S = ⊥ := by
    rcases (hSsimple.eq_bot_or_eq_top_of_normal (Subgroup.center S)) with hbot | htop
    · exact hbot
    · exfalso
      have hcomm : IsMulCommutative S :=
        Subgroup.center_eq_top_iff.mp htop
      exact Group.IsPerfect.not_isMulCommutative S hcomm
  have hcenter_ker : Subgroup.center N ≤ f.ker := by
    intro z hz
    rw [MonoidHom.mem_ker]
    have hfz : f z ∈ Subgroup.center S := by
      rw [Subgroup.mem_center_iff]
      intro y
      obtain ⟨x, rfl⟩ := hf y
      simpa using congrArg f (Subgroup.mem_center_iff.mp hz x)
    have hfzbot : f z ∈ (⊥ : Subgroup S) := by
      simpa [hScenter] using hfz
    exact Subgroup.mem_bot.mp hfzbot
  have hker_eq : f.ker = Subgroup.center N :=
    le_antisymm hker hcenter_ker
  let eRangeTop : f.range ≃* (⊤ : Subgroup S) :=
    MulEquiv.subgroupCongr (MonoidHom.range_eq_top.mpr hf)
  let eQuot : N ⧸ f.ker ≃* S :=
    ((QuotientGroup.quotientKerEquivRange f).trans eRangeTop).trans
      Subgroup.topEquiv
  let eCenterKer : N ⧸ Subgroup.center N ≃* N ⧸ f.ker :=
    QuotientGroup.quotientMulEquivOfEq
      (M := Subgroup.center N) (N := f.ker) hker_eq.symm
  have hquotSimple : IsSimpleGroup (N ⧸ Subgroup.center N) :=
    (MulEquiv.isSimpleGroup_congr (eCenterKer.trans eQuot)).mpr hSsimple
  exact ⟨hNne, (Group.isPerfect_def).1 hNperf, hquotSimple⟩

end CFSG.GorensteinWalter
