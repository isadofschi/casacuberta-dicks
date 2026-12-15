/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/ScalarCoreDetectingFamilyCoherentQuotient.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Representations.ScalarCoordinateDegreeDivisibility
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Basic.Complex.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Positivity.Finset

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

namespace ScalarCoordinateSystem

variable {p q : ℕ} [Fact p.Prime] {V U : Type*} [AddCommGroup V] [Module (ZMod p) V] [Group U]
  (S : ScalarCoordinateSystem p q V U)

theorem le_ker_act_of_le_totalCentralizer {N : Subgroup U} (hN : N ≤ S.totalCentralizer) :
    N ≤ S.act.ker := fun _u hu =>
  MonoidHom.mem_ker.2 (LinearEquiv.ext fun v => (S.mem_totalCentralizer.1 (hN hu)) v)

noncomputable def quotient (N : Subgroup U) [N.Normal] (hN : N ≤ S.totalCentralizer) :
    ScalarCoordinateSystem p q V (U ⧸ N) where
  two_le_q := S.two_le_q
  line := S.line
  finrank_line := S.finrank_line
  indep_line := S.indep_line
  iSup_line := S.iSup_line
  act := QuotientGroup.lift N S.act (S.le_ker_act_of_le_totalCentralizer hN)
  map_line u i v hv := by
    induction u using QuotientGroup.induction_on with
    | _ u => exact S.map_line u i v hv
  coprime_card :=
    Nat.Coprime.coprime_dvd_right (Subgroup.card_quotient_dvd_card N) S.coprime_card

variable (N : Subgroup U) [N.Normal] (hN : N ≤ S.totalCentralizer)

@[simp] theorem quotient_line : (S.quotient N hN).line = S.line := (rfl)

@[simp] theorem quotient_act_mk (u : U) :
    (S.quotient N hN).act (QuotientGroup.mk u) = S.act u := (rfl)

theorem mk_mem_lineCentralizer_quotient_iff (i : Fin q) (u : U) :
    (QuotientGroup.mk u : U ⧸ N) ∈ (S.quotient N hN).lineCentralizer i ↔
      u ∈ S.lineCentralizer i := by
  rw [mem_lineCentralizer, mem_lineCentralizer, quotient_line, quotient_act_mk]

theorem lineCentralizer_quotient (i : Fin q) :
    (S.quotient N hN).lineCentralizer i = (S.lineCentralizer i).map (QuotientGroup.mk' N) := by
  ext z
  induction z using QuotientGroup.induction_on with
  | _ u =>
    rw [S.mk_mem_lineCentralizer_quotient_iff N hN]
    refine ⟨fun h => ⟨u, h, rfl⟩, ?_⟩
    rintro ⟨w, hw, hwu⟩
    have hmem : w⁻¹ * u ∈ N := QuotientGroup.eq.1 hwu
    have hmem' : w⁻¹ * u ∈ S.lineCentralizer i :=
      S.totalCentralizer_le_lineCentralizer i (hN hmem)
    simpa using (S.lineCentralizer i).mul_mem hw hmem'

end ScalarCoordinateSystem

end CFSG.FeitThompson
