/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/Utils.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import Mathlib.Data.Nat.Prime.Defs

namespace CFSG
end CFSG
open CFSG

public lemma CFSG.pow_two_gt_prime {p : ℕ} [Fact p.Prime] : p < p ^ 2 := by
  simpa [pow_two] using
    Nat.mul_lt_mul_of_pos_left (Fact.out : Nat.Prime p).one_lt (Fact.out : Nat.Prime p).pos
