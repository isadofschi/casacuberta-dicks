/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
/-
From TauCeti (https://github.com/TauCetiProject/TauCeti), commit 1f9b441, file
`TauCeti/LinearAlgebra/RootSystem/Coxeter/Matrix.lean`; TauCeti's LICENSE is the Apache 2.0
license (a copy is in vendor/axiom-cfsg/LICENSE). Modified for cd-compact by Iván Sadofschi Costa
and Claude (Anthropic): only `TauCeti.coxeterMatrixOfCartanMatrix` and its entry lemma are kept,
with shorter docstrings; not part of upstream AxiomMath/CFSG.

Compatibility shim for code vendored from AxiomMath/CFSG.
Upstream targets TauCeti `1f9b441`, which had `TauCeti.coxeterMatrixOfCartanMatrix` (finite-type
Cartan matrices). Later TauCeti revisions (from `aa3cfad`) replaced it by
`coxeterMatrixOfGeneralizedCartanMatrix` (no hypotheses, entry `0` for Cartan products `≥ 4`).
-/
module

public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix

public section

namespace TauCeti

/-- The Coxeter matrix of a Cartan matrix of finite type (TauCeti `1f9b441`): the entry at `i`,
`j` is `coxeterOrder (A i j * A j i)`. -/
def coxeterMatrixOfCartanMatrix {B : Type*} (A : Matrix B B ℤ) (hdiag : ∀ i, A i i = 2)
    (hmem : ∀ i j, i ≠ j → A i j * A j i ∈ ({0, 1, 2, 3} : Set ℤ)) : CoxeterMatrix B where
  M := .of fun i j ↦ coxeterOrder (A i j * A j i)
  isSymm := by
    ext i j
    simp [Matrix.transpose_apply, mul_comm]
  diagonal i := by simp [hdiag i]
  off_diagonal i j hij := by
    have := two_le_coxeterOrder (hmem i j hij)
    simp only [Matrix.of_apply]
    omega

@[simp]
lemma coxeterMatrixOfCartanMatrix_apply {B : Type*} (A : Matrix B B ℤ) (hdiag : ∀ i, A i i = 2)
    (hmem : ∀ i j, i ≠ j → A i j * A j i ∈ ({0, 1, 2, 3} : Set ℤ)) (i j : B) :
    coxeterMatrixOfCartanMatrix A hdiag hmem i j = coxeterOrder (A i j * A j i) := (rfl)

end TauCeti
