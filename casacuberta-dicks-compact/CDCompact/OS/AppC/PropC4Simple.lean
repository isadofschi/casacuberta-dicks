/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Jacobinski.ElemCancel
import CDCompact.Cited.Jacobinski.Assembly
import CDCompact.OS.AppC.SimpleGroupNoDivision

/-!
# [OS02, Prop. C.4] for simple groups: Jacobinski cancellation in rank one

`Jacobinski.free_of_isStablyFree_of_isSimpleGroup`: for a finite simple group `G`, every f.g.
stably free `ℤ[G]`-module of `ℤ`-rank `|G|` is free. `OS/AppC/PropC4RankOne.lean` derives the
rank-one form of [OS02, Prop. C.4] (`osPropC4RankOne`) from it.

[OS02] prove C.4 from [Jac, Thm. 4.1] (Eichler condition ⇒ stably free = free) plus a check that the
Eichler condition holds when no `G → SU(2)` has nonabelian image. Here that check is replaced by
`noDivisionComponent_of_isSimpleGroup` (`OS/AppC/SimpleGroupNoDivision.lean`: `ℚ[G]ᵐᵒᵖ` has no
noncommutative `1 × 1` division block), and the special case of [Jac, Thm. 4.1] for such algebras is
proved in `Cited/Jacobinski/` by an idelic argument. The chain:
- `noDivisionComponent_of_isSimpleGroup`: `ℚ[G]ᵐᵒᵖ` has no noncommutative 1×1 block;
- `elemCancel_of_noDivisionComponent` (`Cited/Jacobinski/Assembly.lean`): block-elementary
  cancellation;
- `rankOneCancel_of_elemCancel` (`Cited/Jacobinski/ElemCancel.lean`): K₁ reduction;
- `free_of_rankOneCancel_of_isStablyFree` (`Cited/Jacobinski/Reduction.lean`).
-/

open TauCeti.OrderIdeles TauCeti.IntegralOrder

namespace CDCompact

namespace Jacobinski

theorem rankOneCancelGroupRing_of_isSimpleGroup (G : Type) [Group G] [Fintype G]
    [IsSimpleGroup G] : RankOneCancelGroupRing G := by
  have hO : IsOrder ℚ (intGroupRing G).op := isOrder_op_iff.2 (groupRing_isOrder ℤ ℚ G)
  exact rankOneCancel_of_elemCancel hO span_intGroupRing_op
    (elemCancel_of_noDivisionComponent noDivisionComponent_of_isSimpleGroup _ hO
      span_intGroupRing_op)

/-- **Jacobinski cancellation for simple groups, rank one.** If `G` is a finite simple
group, every finitely generated stably free `ℤ[G]`-module of `ℤ`-rank `|G|` is free. -/
theorem free_of_isStablyFree_of_isSimpleGroup (G : Type) [Group G] [Finite G] [IsSimpleGroup G]
    (P : Type) [AddCommGroup P] [Module (MonoidAlgebra ℤ G) P]
    [Module.Finite (MonoidAlgebra ℤ G) P] [Module.IsStablyFree (MonoidAlgebra ℤ G) P]
    (hrank : Module.finrank ℤ P = Nat.card G) : Module.Free (MonoidAlgebra ℤ G) P := by
  letI := Fintype.ofFinite G
  obtain ⟨e⟩ := free_of_rankOneCancel_of_isStablyFree
    (rankOneCancelGroupRing_of_isSimpleGroup G) P hrank
  exact Module.Free.of_equiv e.symm

end Jacobinski

end CDCompact
