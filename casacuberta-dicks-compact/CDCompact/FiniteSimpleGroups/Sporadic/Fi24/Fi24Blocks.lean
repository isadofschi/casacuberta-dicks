/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Algebra.Group.Subgroup.Ker

/-!
# Fi₂₄′: the four block groups

The Fi₂₄′ family is the image of four Young-type groups `P j` (products of symmetric groups, one
factor per path component of `Γ_j`, see `Fi24Four.lean`) and of their even parts `E j` (kernel of
the product sign). This file fixes the concrete types, shared by `Fi24Kill` (no witness-free simple quotient of
`E j`) and `Fi24Paths`/`Fi24Four` (the homomorphisms `ψ j : P j →* Fi24AutomorphismGroup`).

| j | path components of `Γ_j` (in the order of the factors) | `P j` |
|---|---|---|
| 1 | `l-k-a-b-c`, `e-f`, `j`, `h-i` | `S6 × S3 × S2 × S3` |
| 2 | `l-k-a`, `j-g-f-e-d-h-i` | `S4 × S8` |
| 3 | `a-b-c-d-h`, `f-g` | `S6 × S3` |
| 4 | `l-k-a-b-c-d-e`, `g-j`, `i` | `S8 × S3 × S2` |
-/

namespace CDCompact.Fi24

open Equiv

/-- `S6 × S3 × S2 × S3`. -/
abbrev P1 : Type := Perm (Fin 6) × Perm (Fin 3) × Perm (Fin 2) × Perm (Fin 3)
/-- `S4 × S8`. -/
abbrev P2 : Type := Perm (Fin 4) × Perm (Fin 8)
/-- `S6 × S3`. -/
abbrev P3 : Type := Perm (Fin 6) × Perm (Fin 3)
/-- `S8 × S3 × S2`. -/
abbrev P4 : Type := Perm (Fin 8) × Perm (Fin 3) × Perm (Fin 2)

/-- Product sign on `P1`. -/
def sign1 : P1 →* ℤˣ :=
  Perm.sign.comp (MonoidHom.fst _ _) *
    (Perm.sign.comp ((MonoidHom.fst _ _).comp (MonoidHom.snd _ _)) *
      (Perm.sign.comp ((MonoidHom.fst _ _).comp ((MonoidHom.snd _ _).comp (MonoidHom.snd _ _))) *
        Perm.sign.comp ((MonoidHom.snd _ _).comp ((MonoidHom.snd _ _).comp (MonoidHom.snd _ _)))))

/-- Product sign on `P2`. -/
def sign2 : P2 →* ℤˣ :=
  Perm.sign.comp (MonoidHom.fst _ _) * Perm.sign.comp (MonoidHom.snd _ _)

/-- Product sign on `P3`. -/
def sign3 : P3 →* ℤˣ :=
  Perm.sign.comp (MonoidHom.fst _ _) * Perm.sign.comp (MonoidHom.snd _ _)

/-- Product sign on `P4`. -/
def sign4 : P4 →* ℤˣ :=
  Perm.sign.comp (MonoidHom.fst _ _) *
    (Perm.sign.comp ((MonoidHom.fst _ _).comp (MonoidHom.snd _ _)) *
      Perm.sign.comp ((MonoidHom.snd _ _).comp (MonoidHom.snd _ _)))

/-- The even parts. -/
abbrev E1 : Subgroup P1 := sign1.ker
abbrev E2 : Subgroup P2 := sign2.ker
abbrev E3 : Subgroup P3 := sign3.ker
abbrev E4 : Subgroup P4 := sign4.ker

end CDCompact.Fi24
