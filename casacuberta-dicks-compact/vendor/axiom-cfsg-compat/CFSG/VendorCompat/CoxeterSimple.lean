/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE of cd-compact.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
/-
Compatibility shim for code vendored from AxiomMath/CFSG, written for cd-compact; not part of
upstream AxiomMath/CFSG: `CoxeterSystem.simple_ne_one`.
Upstream takes it from TauCeti `1f9b441` (`TauCeti/GroupTheory/Coxeter/Geometric.lean`); the
Mathlib and TauCeti revisions this shim was written against do not have it. Same statement; the
proof here (via `CoxeterSystem.length_simple`) is our own.
-/
module

public import Mathlib.GroupTheory.Coxeter.Length

public section

theorem CoxeterSystem.simple_ne_one {B W : Type*} [Group W] {M : CoxeterMatrix B}
    (cs : CoxeterSystem M W) (i : B) : cs.simple i ≠ 1 := fun h => by
  have := cs.length_simple i
  rw [h, cs.length_one] at this
  exact absurd this (by decide)
