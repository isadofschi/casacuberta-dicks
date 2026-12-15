/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Universal/Symplectic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
import CFSG.ClassicalGroups.Symplectic.Model
import CFSG.ClassicalGroups.Symplectic.Perfect
import CFSG.ClassicalGroups.Symplectic.Simple
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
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
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection

public section

namespace CFSG.LieType.Universal.Symplectic

open CFSG.Assembly.LowTwoRank CFSG.ClassicalGroups.Symplectic

variable (n : ℕ) (F : Type) [Field F]

theorem center_eq :
    Subgroup.center (StatedSp n F) =
      (StatedScalars (Fin n ⊕ Fin n) F).subgroupOf (StatedSp n F) := by
  rw [statedScalars_subgroupOf_statedSp]
  have h := statedSp_eq_GLSymplectic (n := n) (K := F)
  ext g
  simp only [Subgroup.mem_comap, Subgroup.mem_center_iff]
  constructor
  · rintro hg ⟨y, hy⟩
    have := congrArg Subtype.val (hg ⟨y, h.ge hy⟩)
    exact Subtype.ext this
  · intro hg y
    have := congrArg Subtype.val (hg (Subgroup.inclusion h.le y))
    exact Subtype.ext this

noncomputable def centerQuotientEquiv :
    StatedSp n F ⧸ Subgroup.center (StatedSp n F) ≃* StatedProj (StatedSp n F) :=
  QuotientGroup.quotientMulEquivOfEq (center_eq n F)

theorem isQuasisimple (hn : 1 ≤ n)
    (hF : (Infinite F ∨ 4 ≤ Nat.card F) ∨ (Nat.card F = 3 ∧ 2 ≤ n) ∨
      (Nat.card F = 2 ∧ 3 ≤ n)) :
    IsQuasisimple (StatedSp n F) := by
  have hperf : Group.IsPerfect (StatedSp n F) := by
    have : Group.IsPerfect (TauCeti.GLSymplecticFin n F) := isPerfect_GLSymplecticFin F n hF
    let e : TauCeti.GLSymplecticFin n F ≃* StatedSp n F :=
      (TauCeti.GLSymplecticFin.mulEquivGLSymplectic n F).trans
        (MulEquiv.subgroupCongr (statedSp_eq_GLSymplectic (n := n) (K := F)).symm)
    exact Group.IsPerfect.ofSurjective (f := e.toMonoidHom) e.surjective
  have : IsSimpleGroup (StatedProj (StatedSp n F)) := isSimpleGroup_statedProj_statedSp F n hn hF
  have hsimple : IsSimpleGroup (StatedSp n F ⧸ Subgroup.center (StatedSp n F)) :=
    (centerQuotientEquiv n F).isSimpleGroup
  refine ⟨hperf, hsimple, ?_⟩
  by_contra hcomm
  simp only [not_exists, not_not] at hcomm
  have : IsMulCommutative (StatedSp n F ⧸ Subgroup.center (StatedSp n F)) := ⟨⟨hcomm⟩⟩
  exact Group.IsPerfect.not_isMulCommutative _ this

theorem isQuasisimple_of_admissible {p f : ℕ} (hadm : StatedLieAdmissible .PSp n p f)
    (hF : Nat.card F = p ^ f) : IsQuasisimple (StatedSp n F) := by
  obtain ⟨hp, hf, hn, hne⟩ := hadm
  have hq : 2 ≤ p ^ f := hp.two_le.trans (Nat.le_self_pow (by omega) p)
  refine isQuasisimple n F (by omega) ?_
  rw [hF]
  rcases Nat.lt_or_ge (p ^ f) 4 with h4 | h4
  · rcases (show p ^ f = 2 ∨ p ^ f = 3 by omega) with h2 | h3
    · have hn2 : n ≠ 2 := by
        rintro rfl
        exact hne (by rw [h2])
      exact Or.inr (Or.inr ⟨h2, by omega⟩)
    · exact Or.inr (Or.inl ⟨h3, hn⟩)
  · exact Or.inl (Or.inr h4)

theorem statedClassicalModel_center_quotient [Finite F] {p f : ℕ}
    (hadm : StatedLieAdmissible .PSp n p f) (hF : Nat.card F = p ^ f) :
    StatedClassicalModel (StatedSp n F ⧸ Subgroup.center (StatedSp n F)) .PSp n p f :=
  ⟨hadm, F, inferInstance, inferInstance, hF, ⟨centerQuotientEquiv n F⟩⟩

end CFSG.LieType.Universal.Symplectic
