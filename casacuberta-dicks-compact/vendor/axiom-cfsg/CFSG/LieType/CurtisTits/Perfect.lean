/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/CurtisTits/Perfect.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.FullStandardCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.RootSystem.Parabolic
public import CFSG.LieType.Universal.RootData
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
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
public import Mathlib.Algebra.Module.LinearMap.End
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
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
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
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic

public section

namespace CFSG.LieType.CurtisTits

open CFSG.LieType.RootSystem CFSG.LieType.Universal

variable {K : Type*} [Group K] {D : UniversalRootDatum K} {nw : Fin D.rank → K}
  {H : Fin D.rank → Subgroup K}

theorem weylAction_mem_roots {γ : Fin D.rank → ℤ} (hγ : γ ∈ D.roots)
    (w : (coxeterMatrix D.isFiniteType).Group) : weylAction D.isFiniteType w γ ∈ D.roots := by
  rcases hγ with ⟨w', i, rfl⟩ | ⟨w', i, hi, rfl⟩
  · exact Or.inl ⟨w * w', i, by rw [weylAction_mul_apply]⟩
  · refine Or.inr ⟨w * w', i, hi, ?_⟩
    rw [map_nsmul, weylAction_mul_apply]

theorem rootGroup_weylAction_le
    (hct : IsCTGroupDatum (coxeterMatrix D.isFiniteType).toCoxeterSystem
      (weylAction D.isFiniteType) D.roots D.rootGroup nw H)
    {N : Subgroup K} [N.Normal] {v : Fin D.rank → ℤ} (hv : v ∈ D.roots)
    (hN : D.rootGroup v ≤ N) (w : (coxeterMatrix D.isFiniteType).Group) :
    D.rootGroup (weylAction D.isFiniteType w v) ≤ N := by
  induction w using (coxeterMatrix D.isFiniteType).toCoxeterSystem.simple_induction_left with
  | one => simpa using hN
  | mul_simple_left w i ih =>
    intro x hx
    set cs := (coxeterMatrix D.isFiniteType).toCoxeterSystem
    have hγ := weylAction_mem_roots hv (cs.simple i * w)
    have hconj := hct.conj_mem i _ hγ x hx
    have heq : weylAction D.isFiniteType (cs.simple i)
        (weylAction D.isFiniteType (cs.simple i * w) v) = weylAction D.isFiniteType w v := by
      rw [← weylAction_mul_apply, ← mul_assoc, cs.simple_mul_simple_self, one_mul]
    rw [heq] at hconj
    have hmem := ‹N.Normal›.conj_mem _ (ih hconj) (nw i)⁻¹
    simpa [mul_assoc] using hmem

theorem isPerfect_of_rootGroup_single_le_commutator
    (hct : IsCTGroupDatum (coxeterMatrix D.isFiniteType).toCoxeterSystem
      (weylAction D.isFiniteType) D.roots D.rootGroup nw H)
    (h2 : ∀ γ ∈ D.roots, 2 • γ ∈ D.roots → D.rootGroup (2 • γ) ≤ D.rootGroup γ)
    (hfund : ∀ i, D.rootGroup (Pi.single i 1) ≤ commutator K) : Group.IsPerfect K := by
  rw [Group.isPerfect_def, eq_top_iff, ← hct.iSup_eq_top]
  refine iSup₂_le fun γ hγ => ?_
  have hsingle : ∀ i, Pi.single i 1 ∈ D.roots := fun i => Or.inl ⟨1, i, by simp⟩
  rcases hγ with ⟨w, i, rfl⟩ | ⟨w, i, hi, rfl⟩
  · exact rootGroup_weylAction_le hct (hsingle i) (hfund i) w
  · have h2i : 2 • Pi.single i (1 : ℤ) ∈ D.roots := Or.inr ⟨1, i, hi, by simp⟩
    rw [← map_nsmul]
    exact rootGroup_weylAction_le hct h2i ((h2 _ (hsingle i) h2i).trans (hfund i)) w

theorem isPerfect_of_exists_weylAction_eq
    (hct : IsCTGroupDatum (coxeterMatrix D.isFiniteType).toCoxeterSystem
      (weylAction D.isFiniteType) D.roots D.rootGroup nw H)
    (h2 : ∀ γ ∈ D.roots, 2 • γ ∈ D.roots → D.rootGroup (2 • γ) ≤ D.rootGroup γ)
    (hfund : ∀ i, ∃ v ∈ D.roots, D.rootGroup v ≤ commutator K ∧
      ∃ w : (coxeterMatrix D.isFiniteType).Group, weylAction D.isFiniteType w v = Pi.single i 1) :
    Group.IsPerfect K :=
  isPerfect_of_rootGroup_single_le_commutator hct h2 fun i => by
    obtain ⟨v, hv, hle, w, hw⟩ := hfund i
    rw [← hw]
    exact rootGroup_weylAction_le hct hv hle w

end CFSG.LieType.CurtisTits
