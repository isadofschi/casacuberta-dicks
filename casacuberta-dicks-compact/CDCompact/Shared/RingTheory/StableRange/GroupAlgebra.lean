/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.RingTheory.StableRange.Matrix

/-!
# Stable range one for group algebras of finite groups

* `k[G]` for any field `k` (in particular `ℚ[G]`) and `ℤ_[p][G]` are module-finite over a
  commutative local ring, hence semilocal, hence of stable range one.
* Consequently `GLₙ(ℤ_[p][G]) = Eₙ · diag(GL₁, 1, …, 1)` and likewise for `ℚ[G]`.
-/

namespace TauCeti

/-- `ℤ_[p][G]` is semilocal: its quotient by the Jacobson radical is semisimple. -/
theorem isSemisimpleRing_monoidAlgebra_padicInt_quotient_jacobson (p : ℕ) [Fact p.Prime]
    (G : Type*) [Group G] [Finite G] :
    IsSemisimpleRing (MonoidAlgebra ℤ_[p] G ⧸ Ring.jacobson (MonoidAlgebra ℤ_[p] G)) :=
  isSemisimpleRing_quotient_jacobson_of_moduleFinite ℤ_[p] _

/-- `ℤ_[p][G]` has Bass stable range one. -/
theorem hasStableRangeLE_one_monoidAlgebra_padicInt (p : ℕ) [Fact p.Prime]
    (G : Type*) [Group G] [Finite G] : HasStableRangeLE (MonoidAlgebra ℤ_[p] G) 1 :=
  hasStableRangeLE_one_of_moduleFinite_isLocalRing ℤ_[p] _

/-- `k[G]` has Bass stable range one for every field `k` and finite group `G` (any
characteristic). -/
theorem hasStableRangeLE_one_monoidAlgebra_field (k : Type*) [Field k]
    (G : Type*) [Group G] [Finite G] : HasStableRangeLE (MonoidAlgebra k G) 1 :=
  hasStableRangeLE_one_of_moduleFinite_isLocalRing k _

/-- `ℚ[G]` has Bass stable range one (also via Maschke: `ℚ[G]` is semisimple). -/
theorem hasStableRangeLE_one_monoidAlgebra_rat (G : Type*) [Group G] [Finite G] :
    HasStableRangeLE (MonoidAlgebra ℚ G) 1 :=
  hasStableRangeLE_one_of_isSemisimpleRing _

/-- `GLₙ(ℤ_[p][G]) = Eₙ(ℤ_[p][G]) · diag(GL₁, 1, …, 1)`. -/
theorem exists_eq_mul_diagonal_mulSingle_monoidAlgebra_padicInt (p : ℕ) [Fact p.Prime]
    (G : Type*) [Group G] [Finite G] {ι : Type*} [Fintype ι] [DecidableEq ι] (i₀ : ι)
    (g : GL ι (MonoidAlgebra ℤ_[p] G)) :
    ∃ e ∈ elementarySubgroup ι (MonoidAlgebra ℤ_[p] G), ∃ u : (MonoidAlgebra ℤ_[p] G)ˣ,
      (g : Matrix ι ι (MonoidAlgebra ℤ_[p] G)) = (e : Matrix ι ι (MonoidAlgebra ℤ_[p] G)) *
        Matrix.diagonal (Pi.mulSingle i₀ (u : MonoidAlgebra ℤ_[p] G)) :=
  exists_eq_mul_diagonal_mulSingle (hasStableRangeLE_one_monoidAlgebra_padicInt p G) i₀ g

/-- `GLₙ(ℚ[G]) = Eₙ(ℚ[G]) · diag(GL₁, 1, …, 1)`. -/
theorem exists_eq_mul_diagonal_mulSingle_monoidAlgebra_rat
    (G : Type*) [Group G] [Finite G] {ι : Type*} [Fintype ι] [DecidableEq ι] (i₀ : ι)
    (g : GL ι (MonoidAlgebra ℚ G)) :
    ∃ e ∈ elementarySubgroup ι (MonoidAlgebra ℚ G), ∃ u : (MonoidAlgebra ℚ G)ˣ,
      (g : Matrix ι ι (MonoidAlgebra ℚ G)) = (e : Matrix ι ι (MonoidAlgebra ℚ G)) *
        Matrix.diagonal (Pi.mulSingle i₀ (u : MonoidAlgebra ℚ G)) :=
  exists_eq_mul_diagonal_mulSingle (hasStableRangeLE_one_monoidAlgebra_rat G) i₀ g

end TauCeti
