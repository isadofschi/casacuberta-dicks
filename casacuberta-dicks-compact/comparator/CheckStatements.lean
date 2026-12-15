/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Lean

/-!
# A light statement check against `Challenge.lean`

`lake comparator` replays every proof of the solution in the kernel, which needs a large machine.
This program makes the same comparison but trusts the `.olean` files produced by `lake build`
(each declaration in them was checked by the kernel when its module was compiled):

1. each theorem named in `comparator/comparator.json` has the same type in the challenge and in the
   solution, and is a theorem in the solution;
2. every constant those types mention, transitively through the definitions of the challenge, is
   declared identically on both sides: definitions with the same type and body, inductive types
   with the same parameters and constructors. Constants from outside the challenge module (Mathlib,
   TauCeti, core) must come from the same module on both sides;
3. the proofs in the solution depend only on the permitted axioms (as `#print axioms` reports them).

What it does not do, compared with `lake comparator`: re-check the proofs in the kernel, and
protect against a forged `.olean` or a declaration added without kernel checking.

Usage, from the project directory after `lake build Challenge Solution`:
```
lake env lean --run comparator/CheckStatements.lean
```
It prints one line per check and exits with code 1 if any check fails.
-/

open Lean

namespace CheckStatements

/-- The configuration read from `comparator/comparator.json`. -/
structure Config where
  challengeModule : Name
  solutionModule : Name
  theoremNames : Array Name
  permittedAxioms : Array Name

def readConfig (path : System.FilePath) : IO Config := do
  let j ← IO.ofExcept <| Json.parse (← IO.FS.readFile path)
  let str (k : String) : IO String := IO.ofExcept <| j.getObjValAs? String k
  let names (k : String) : IO (Array Name) := do
    let a ← IO.ofExcept <| j.getObjValAs? (Array String) k
    return a.map String.toName
  return { challengeModule := (← str "challenge_module").toName
           solutionModule := (← str "solution_module").toName
           theoremNames := ← names "theorem_names"
           permittedAxioms := ← names "permitted_axioms" }

def loadEnv (mod : Name) : IO Environment :=
  importModules #[{ module := mod }] {} (loadExts := false)

/-- The module in which `n` is declared. -/
def moduleOf (env : Environment) (n : Name) : Option Name :=
  (env.getModuleIdxFor? n).map fun i => env.header.moduleNames[i.toNat]!

def kind : ConstantInfo → String
  | .axiomInfo _ => "axiom"
  | .defnInfo _ => "def"
  | .thmInfo _ => "theorem"
  | .opaqueInfo _ => "opaque"
  | .quotInfo _ => "quot"
  | .inductInfo _ => "inductive"
  | .ctorInfo _ => "constructor"
  | .recInfo _ => "recursor"

/-- Compare a declaration of the challenge with the one of the same name in the solution.
Returns a description of the first difference, and the constants to compare next. Theorems are
compared by their statement only. -/
def compareDecl (c s : ConstantInfo) : Option String × Array Name :=
  let deps (e : Expr) : Array Name := e.getUsedConstants
  if kind c != kind s then
    (some s!"is a {kind c} in the challenge but a {kind s} in the solution", #[])
  else if c.levelParams != s.levelParams then
    (some "has different universe parameters", #[])
  else if c.type != s.type then
    (some "has a different type", #[])
  else
    match c, s with
    | .defnInfo c, .defnInfo s =>
      if c.value != s.value then (some "has a different definition", #[])
      else if c.safety != s.safety then (some "has a different safety", #[])
      else (none, deps c.type ++ deps c.value)
    | .opaqueInfo c, .opaqueInfo s =>
      if c.value != s.value then (some "has a different value", #[])
      else (none, deps c.type ++ deps c.value)
    | .inductInfo c, .inductInfo s =>
      if c.numParams != s.numParams || c.numIndices != s.numIndices || c.all != s.all ||
          c.ctors != s.ctors || c.isRec != s.isRec || c.isUnsafe != s.isUnsafe ||
          c.isReflexive != s.isReflexive || c.numNested != s.numNested then
        (some "is a different inductive type", #[])
      else (none, deps c.type ++ c.ctors.toArray ++ c.all.toArray)
    | .ctorInfo c, .ctorInfo s =>
      if c.induct != s.induct || c.cidx != s.cidx || c.numParams != s.numParams ||
          c.numFields != s.numFields then
        (some "is a different constructor", #[])
      else (none, deps c.type)
    | .axiomInfo _, _ => (some "is an axiom of the challenge", #[])
    | _, _ => (none, deps c.type)

/-- Checks 1 and 2: returns the list of failures. -/
def compareStatements (cfg : Config) (cEnv sEnv : Environment) : IO (Array String) := do
  let mut errors : Array String := #[]
  let mut seen : NameSet := {}
  let mut todo : Array Name := #[]
  for n in cfg.theoremNames do
    match cEnv.find? n, sEnv.find? n with
    | some c, some s =>
      unless s matches .thmInfo _ do errors := errors.push s!"{n} is not a theorem in the solution"
      if c.levelParams != s.levelParams || c.type != s.type then
        errors := errors.push s!"{n} has a different statement in the solution"
      else
        todo := todo ++ c.type.getUsedConstants
    | none, _ => errors := errors.push s!"{n} is not declared in the challenge"
    | _, none => errors := errors.push s!"{n} is not declared in the solution"
    seen := seen.insert n
  let mut compared := 0
  while !todo.isEmpty do
    let n := todo.back!
    todo := todo.pop
    if seen.contains n then continue
    seen := seen.insert n
    let some c := cEnv.find? n | do
      errors := errors.push s!"{n}: not found in the challenge"
      continue
    let some s := sEnv.find? n | do
      errors := errors.push s!"{n} is used by the challenge but missing in the solution"
      continue
    if moduleOf cEnv n == some cfg.challengeModule then
      compared := compared + 1
      let (err, next) := compareDecl c s
      if let some e := err then errors := errors.push s!"{n} {e}"
      todo := todo ++ next
    else if moduleOf cEnv n != moduleOf sEnv n then
      errors := errors.push s!"{n} comes from {moduleOf cEnv n} in the challenge but from \
        {moduleOf sEnv n} in the solution"
    else if c.type != s.type then
      errors := errors.push s!"{n} has a different type in the solution"
  IO.println s!"compared {compared} challenge declarations and {seen.size} constants in total"
  return errors

/-- Check 3: the axioms each theorem of the solution depends on. -/
def checkAxioms (cfg : Config) (sEnv : Environment) : IO (Array String) := do
  let mut errors := #[]
  for n in cfg.theoremNames do
    let axs ← (collectAxioms n : CoreM _).toIO' { fileName := "<CheckStatements>", fileMap := default }
      { env := sEnv }
    IO.println s!"{n} depends on axioms: {axs.toList}"
    for a in axs do
      unless cfg.permittedAxioms.contains a do
        errors := errors.push s!"{n} depends on the axiom {a}, which is not permitted"
  return errors

end CheckStatements

open CheckStatements in
def main : IO UInt32 := do
  initSearchPath (← findSysroot)
  let cfg ← readConfig "comparator/comparator.json"
  let cEnv ← loadEnv cfg.challengeModule
  let sEnv ← loadEnv cfg.solutionModule
  let errors := (← compareStatements cfg cEnv sEnv) ++ (← checkAxioms cfg sEnv)
  if errors.isEmpty then
    IO.println s!"OK: {cfg.theoremNames.toList} match the challenge and use only permitted axioms"
    return 0
  else
    for e in errors do IO.eprintln s!"FAIL: {e}"
    return 1
