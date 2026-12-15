/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/Glauberman/MinimalNormalPCoreCentralizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma3_4
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.MinimalNormalPSubgroupFaithfulIrreducibleAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.MinimalNormalPSubgroupIsElementaryAbelian
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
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
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.Order.SetNotation
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Minimal normal p-subgroups and their faithful conjugation quotient

This is equation (6.3) in the minimal-counterexample proof of Glauberman
Lemma 6.3.  If `K` is a nontrivial minimal normal p-subgroup of `Q`, then the
p-core of `Q/C_Q(K)` is trivial.
-/

namespace CFSG.Glauberman

universe u

public theorem pCore_quotient_centralizer_eq_bot_of_minimalNormal_pSubgroup
    {p : ℕ} [Fact p.Prime] {Q : Type u} [Group Q] [Finite Q]
    (K : Subgroup Q) [K.Normal] [IsMinimalNormal K]
    (hKne : K ≠ ⊥) (hKp : IsPGroup p K) :
    pCore p (Q ⧸ Subgroup.centralizer (K : Set Q)) = ⊥ := by
  classical
  let : IsElementaryAbelian p K :=
    minimalNormal_pSubgroup_isElementaryAbelian K hKne hKp
  let : IsMulCommutative K :=
    (inferInstance : IsElementaryAbelian p K).toIsMulCommutative
  let : CommGroup K := IsMulCommutative.instCommGroup
  let : AddCommGroup (Additive K) := Additive.addCommGroup
  let : Nontrivial K := (Subgroup.nontrivial_iff_ne_bot K).2 hKne
  let : Nontrivial (Additive K) := inferInstance
  let P : Subgroup (Q ⧸ Subgroup.centralizer (K : Set Q)) :=
    pCore p (Q ⧸ Subgroup.centralizer (K : Set Q))
  by_contra hPne
  have hPne' : P ≠ ⊥ := by simpa [P] using hPne
  have hPp : IsPGroup p P := by
    simpa [P] using
      (pCore_isPGroup (G := Q ⧸ Subgroup.centralizer (K : Set Q)) (p := p))
  obtain ⟨φ, hφinj, hirr, _hφapply⟩ :=
    exists_minimalNormal_pSubgroup_faithful_irreducible_action
      (p := p) K hKne hKp
  have hKtagp : IsPGroup p (Multiplicative (Additive K)) :=
    hKp.of_equiv (MulEquiv.multiplicativeAdditive K).symm
  have hfixedBot : fixedPoints (V := Additive K) φ P = ⊥ :=
    fixedPoints_eq_bot_of_irreducible_of_normal_pSubgroup
      (V := Additive K)
      (G := Q ⧸ Subgroup.centralizer (K : Set Q))
      φ hφinj hKtagp P hPp hPne' hirr
  have hfixedNe : fixedPoints (V := Additive K) φ P ≠ ⊥ :=
    (bot_lt_fixedPoints (V := Additive K)
      (G := Q ⧸ Subgroup.centralizer (K : Set Q)) φ hKtagp P hPp).ne'
  exact hfixedNe hfixedBot

end CFSG.Glauberman
