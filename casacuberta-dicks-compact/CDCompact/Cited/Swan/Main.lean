/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Swan.Reduction
import CDCompact.Shared.RepresentationTheory.ProjectiveLattice.ModP

/-!
# Swan's theorem: free submodules of coprime index

`CDCompact.swan` ([Swan, Thms. 7.1,
8.1]). Let `G` be a finite group and `P` a finitely generated projective `ℤ[G]`-module.

* `Representation.exists_linearMap_pi_injective_surjMod` (`Shared/…/ProjectiveLattice/ModP.lean`)
  gives `r` with `rank_ℤ P = r * |G|`, an injective `ℤ[G]`-linear `g : ℤ[G]ʳ → P`, and for every
  prime `p` a `ℤ[G]`-linear `f : ℤ[G]ʳ → P` that is surjective modulo `p`.
* `CDCompact.Swan.of_ratFree_of_modP` (`Cited/Swan/Reduction.lean`) combines these by CRT and the
  determinant trick into a free submodule of finite index prime to `n`.
-/

namespace CDCompact

/-- **Swan's theorem** ([Swan, Thms. 7.1, 8.1]): for a finite group
`G`, every finitely generated projective `ℤ[G]`-module contains, for every `n > 0`, a free
submodule of finite index prime to `n`. -/
theorem swan :
    ∀ (G : Type) [Group G] [Finite G] (P : Type) [AddCommGroup P]
      [Module (MonoidAlgebra ℤ G) P],
      Module.Finite (MonoidAlgebra ℤ G) P → Module.Projective (MonoidAlgebra ℤ G) P →
      ∀ n : ℕ, 0 < n → ∃ F : Submodule (MonoidAlgebra ℤ G) P,
        Module.Free (MonoidAlgebra ℤ G) F ∧ Finite (P ⧸ F) ∧ (Nat.card (P ⧸ F)).Coprime n := by
  intro G _ _ P _ _ hfin hproj n hn
  obtain ⟨_, _⟩ := Representation.free_int_of_projective G P
  obtain ⟨r, hr, ⟨g, hg⟩, hmod⟩ :=
    Representation.exists_linearMap_pi_injective_surjMod (G := G) (P := P)
  exact Swan.of_ratFree_of_modP P r g hg hr hmod n hn

end CDCompact
