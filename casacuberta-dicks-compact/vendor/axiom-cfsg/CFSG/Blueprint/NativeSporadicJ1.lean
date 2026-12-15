/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, part of file `CFSG/Blueprint/NativeSporadic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Mathlib.Data.Matrix.Notation` → `Mathlib.LinearAlgebra.Matrix.Notation` (Mathlib move).
-- VENDOR: not an upstream file: the J₁ carrier part (`asciiWhitespace`, `decode`, `seedMonoid`, `J1Seed1`, `J1Seed2`, `J1`) of upstream `CFSG.Blueprint.NativeSporadic`, split off by `axiom_stage_fixes.sh` so the trimmed `NativeSporadic` stays unchanged.

public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.Data.ZMod.Basic
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Tactic.FinCases

public noncomputable section

namespace CFSG.Blueprint.NativeSporadic

@[expose] def asciiWhitespace (c : Char) : Bool :=
  c == ' ' || c == '\t' || c == '\n' || c == '\r' || c.toNat == 11 || c.toNat == 12

@[expose] def decode (p d mode : ℕ) (s : String) : Matrix (Fin d) (Fin d) (ZMod p) :=
  let body := (s.toList.dropWhile (· != '\n')).drop 1
  let entries : List ℕ := if mode = 1 then
    (body.filter fun c => !asciiWhitespace c).map fun c =>
      if '0' ≤ c && c ≤ '9' then c.toNat - '0'.toNat else 0
    else
      ((String.ofList (body.map fun c => if asciiWhitespace c then ' ' else c)).splitOn " ").filter
        (· != "") |>.map fun token => if token.toList.all (fun c => '0' ≤ c && c ≤ '9') then token.toNat?.getD 0 else 0
  fun i j => (entries[i.val * d + j.val]?.getD 0 : ZMod p)

@[expose] def seedMonoid (p d mode : ℕ) (s₁ s₂ : String) :
    Submonoid (Matrix (Fin d) (Fin d) (ZMod p)) :=
  Submonoid.closure {decode p d mode s₁, decode p d mode s₂}

def J1Seed1 : String := include_str "Data"/"J1G1-f11r7B0.m1"
def J1Seed2 : String := include_str "Data"/"J1G1-f11r7B0.m2"
abbrev J1 : Type := (seedMonoid 11 7 3 J1Seed1 J1Seed2)ˣ

end CFSG.Blueprint.NativeSporadic
