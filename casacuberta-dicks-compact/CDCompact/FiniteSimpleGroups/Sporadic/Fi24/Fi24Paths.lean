/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi24.Fi24Blocks
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Fischer.TwentyFour
import TauCeti.GroupTheory.Perm.Coxeter
import Mathlib.GroupTheory.NoncommCoprod

/-!
# Fi₂₄′: symmetric groups on induced paths of the Hall–Soicher diagram

`A = Fi24AutomorphismGroup` is TauCeti's group presented by Hall–Soicher's twelve involutions
`a, …, l` (`Fin 12`, `a = 0`) with the Coxeter relations of the diagram

```text
l – k – a – b – c – d – e – f – g – j
                    |
                    h – i
```

plus two further relators. An induced path `p` of `m - 1` nodes (consecutive nodes adjacent,
others not) satisfies the Coxeter relations of type `A_{m-1}`, so the Coxeter system
`TauCeti.permCoxeterSystem m` of `Perm (Fin m)` gives a homomorphism `pathHom p : Perm (Fin m) →* A`
sending the adjacent transposition `i` to the generator `p i` (`CoxeterSystem.lift`). Images of
paths with no edge between them commute (`commute_pathHom`), so the block groups `P j`
(`Fi24Blocks.lean`) map to `A` by `psi1, …, psi4` (`MonoidHom.noncommCoprod`), and the long path
`l, k, a, b, c, d, e, f, g, j` gives `phi : Perm (Fin 11) →* A`. Every even element goes to the
commutator subgroup `D = [A, A]` (the kernel of the parity homomorphism, `psi1_mem` …).
-/

namespace CDCompact.Fi24

open Equiv TauCeti TauCeti.Sporadic TauCeti.BraidGroup

/-- TauCeti's group `Fi₂₄′·2` presented by Hall–Soicher's relators (no finiteness or
identification is used). -/
abbrev A : Type := Fi24AutomorphismGroup

/-- The source generator `x` (`a, …, l` = `0, …, 11`). -/
abbrev s (x : Fin 12) : A := PresentedGroup.of x

/-- The Coxeter matrix of the source diagram. -/
abbrev cox : CoxeterMatrix (Fin 12) := fi24AutomorphismCoxeterMatrix

/-- `D = [A, A]`, identified with the `Fi₂₄′` carrier by `fi24PrimeGroupMulEquivCommutator`. -/
abbrev D : Subgroup A := commutator A

theorem s_mul_self (x : Fin 12) : s x * s x = 1 := fi24AutomorphismGroup_of_mul_of_self x

theorem s_inv (x : Fin 12) : (s x)⁻¹ = s x := inv_eq_of_mul_eq_one_right (s_mul_self x)

theorem s_mul_s_pow (x y : Fin 12) : (s x * s y) ^ cox x y = 1 :=
  fi24AutomorphismGroup_of_mul_of_pow x y

/-- Two generators that are not joined by an edge commute. -/
theorem commute_s {x y : Fin 12} (h : cox x y = 2) : Commute (s x) (s y) := by
  have h2 := s_mul_s_pow x y
  rw [h, pow_two] at h2
  have h3 : s x * s y = (s x * s y)⁻¹ := (eq_inv_of_mul_eq_one_left h2)
  rw [mul_inv_rev, s_inv, s_inv] at h3
  exact h3

/-- The parity hom `A → C₂`, read off `ℤˣ`: `chi u = 1` iff `u = 1`. -/
def chi : ℤˣ →* Multiplicative (ZMod 2) where
  toFun u := if u = 1 then 1 else Multiplicative.ofAdd 1
  map_one' := by simp
  map_mul' a b := by
    rcases Int.units_eq_one_or a with rfl | rfl <;>
      rcases Int.units_eq_one_or b with rfl | rfl <;> decide

theorem chi_neg_one : chi (-1) = Multiplicative.ofAdd 1 := by decide

theorem mem_D_iff (x : A) : x ∈ D ↔ fi24ParityHom x = 1 := by
  rw [D, commutator_fi24AutomorphismGroup_eq_ker_fi24ParityHom, MonoidHom.mem_ker]

/-! ### Path homomorphisms -/

/-- `p` is an induced path: its Coxeter entries are those of type `A_{m-1}`. -/
def IsPath {m : ℕ} (p : Fin (m - 1) → Fin 12) : Prop :=
  ∀ i j, cox (p i) (p j) = CoxeterMatrix.A (m - 1) i j

theorem isLiftable_path {m : ℕ} {p : Fin (m - 1) → Fin 12} (hp : IsPath p) :
    (CoxeterMatrix.A (m - 1)).IsLiftable fun i => s (p i) := fun i j => by
  have h := s_mul_s_pow (p i) (p j)
  rwa [hp i j] at h

/-- The homomorphism `Perm (Fin m) →* A` of an induced path. -/
noncomputable def pathHom {m : ℕ} (p : Fin (m - 1) → Fin 12) (hp : IsPath p) :
    Perm (Fin m) →* A :=
  (permCoxeterSystem m).lift ⟨fun i => s (p i), isLiftable_path hp⟩

@[simp]
theorem pathHom_transposition {m : ℕ} (p : Fin (m - 1) → Fin 12) (hp : IsPath p)
    (i : Fin (m - 1)) : pathHom p hp (transposition i) = s (p i) := by
  rw [← permCoxeterSystem_simple (n := m), pathHom, CoxeterSystem.lift_apply_simple]

/-- The parity of a path image is the sign. -/
theorem parity_pathHom {m : ℕ} (p : Fin (m - 1) → Fin 12) (hp : IsPath p) (σ : Perm (Fin m)) :
    fi24ParityHom (pathHom p hp σ) = chi (Perm.sign σ) := by
  have : fi24ParityHom.comp (pathHom p hp) = chi.comp Perm.sign :=
    (permCoxeterSystem m).ext_simple fun i => by
      rw [MonoidHom.comp_apply, MonoidHom.comp_apply, permCoxeterSystem_simple,
        pathHom_transposition, fi24ParityHom_of, transposition_eq_swap,
        Perm.sign_swap (strand_ne_strandSucc i), chi_neg_one]
  exact DFunLike.congr_fun this σ

/-- Images of two paths with no edge between them commute. -/
theorem commute_pathHom {m m' : ℕ} (p : Fin (m - 1) → Fin 12) (hp : IsPath p)
    (q : Fin (m' - 1) → Fin 12) (hq : IsPath q) (h : ∀ i j, cox (p i) (q j) = 2)
    (σ : Perm (Fin m)) (τ : Perm (Fin m')) : Commute (pathHom p hp σ) (pathHom q hq τ) := by
  refine (permCoxeterSystem m).simple_induction
    (p := fun σ => Commute (pathHom p hp σ) (pathHom q hq τ)) σ (fun i => ?_) (by simp)
    (fun w w' h1 h2 => by simp only [map_mul]; exact h1.mul_left h2)
  refine (permCoxeterSystem m').simple_induction
    (p := fun τ => Commute (pathHom p hp ((permCoxeterSystem m).simple i)) (pathHom q hq τ))
    τ (fun j => ?_) (by simp) (fun w w' h1 h2 => by simp only [map_mul]; exact h1.mul_right h2)
  simp only [permCoxeterSystem_simple, pathHom_transposition]
  exact commute_s (h i j)

/-- Decides `IsPath` and the no-edge conditions from TauCeti's edge list. -/
macro "fi24_decide" : tactic =>
  `(tactic| (simp only [IsPath, cox, fi24AutomorphismCoxeterMatrix_apply,
    fi24AutomorphismEdges_def, CoxeterMatrix.A, Matrix.of_apply]; decide))

/-! ### The paths -/

/-- `l-k-a-b-c` -/
def q6 : Fin (6 - 1) → Fin 12 := ![11, 10, 0, 1, 2]
/-- `e-f` -/
def qEF : Fin (3 - 1) → Fin 12 := ![4, 5]
/-- `j` -/
def qJ : Fin (2 - 1) → Fin 12 := ![9]
/-- `h-i` -/
def qHI : Fin (3 - 1) → Fin 12 := ![7, 8]
/-- `l-k-a` -/
def qLKA : Fin (4 - 1) → Fin 12 := ![11, 10, 0]
/-- `j-g-f-e-d-h-i` -/
def qJI : Fin (8 - 1) → Fin 12 := ![9, 6, 5, 4, 3, 7, 8]
/-- `a-b-c-d-h` -/
def qAH : Fin (6 - 1) → Fin 12 := ![0, 1, 2, 3, 7]
/-- `f-g` -/
def qFG : Fin (3 - 1) → Fin 12 := ![5, 6]
/-- `l-k-a-b-c-d-e` -/
def qLE : Fin (8 - 1) → Fin 12 := ![11, 10, 0, 1, 2, 3, 4]
/-- `g-j` -/
def qGJ : Fin (3 - 1) → Fin 12 := ![6, 9]
/-- `i` -/
def qI : Fin (2 - 1) → Fin 12 := ![8]
/-- the long path `l-k-a-b-c-d-e-f-g-j` -/
def qLong : Fin (11 - 1) → Fin 12 := ![11, 10, 0, 1, 2, 3, 4, 5, 6, 9]

theorem isPath_q6 : IsPath q6 := by unfold q6; fi24_decide
theorem isPath_qEF : IsPath qEF := by unfold qEF; fi24_decide
theorem isPath_qJ : IsPath qJ := by unfold qJ; fi24_decide
theorem isPath_qHI : IsPath qHI := by unfold qHI; fi24_decide
theorem isPath_qLKA : IsPath qLKA := by unfold qLKA; fi24_decide
theorem isPath_qJI : IsPath qJI := by unfold qJI; fi24_decide
theorem isPath_qAH : IsPath qAH := by unfold qAH; fi24_decide
theorem isPath_qFG : IsPath qFG := by unfold qFG; fi24_decide
theorem isPath_qLE : IsPath qLE := by unfold qLE; fi24_decide
theorem isPath_qGJ : IsPath qGJ := by unfold qGJ; fi24_decide
theorem isPath_qI : IsPath qI := by unfold qI; fi24_decide
theorem isPath_qLong : IsPath qLong := by unfold qLong; fi24_decide

/-! ### The four block homomorphisms -/

/-- `ψ₁ : S6 × S3 × S2 × S3 → A` on `l-k-a-b-c`, `e-f`, `j`, `h-i`. -/
noncomputable def psi1 : P1 →* A :=
  (pathHom q6 isPath_q6).noncommCoprod
    ((pathHom qEF isPath_qEF).noncommCoprod
      ((pathHom qJ isPath_qJ).noncommCoprod (pathHom qHI isPath_qHI)
        (commute_pathHom _ _ _ _ (by unfold qJ qHI; fi24_decide)))
      (fun x y => by
        rw [MonoidHom.noncommCoprod_apply]
        exact (commute_pathHom _ _ _ _ (by unfold qEF qJ; fi24_decide) _ _).mul_right
          (commute_pathHom _ _ _ _ (by unfold qEF qHI; fi24_decide) _ _)))
    (fun x y => by
      rw [MonoidHom.noncommCoprod_apply, MonoidHom.noncommCoprod_apply]
      exact (commute_pathHom _ _ _ _ (by unfold q6 qEF; fi24_decide) _ _).mul_right
        ((commute_pathHom _ _ _ _ (by unfold q6 qJ; fi24_decide) _ _).mul_right
          (commute_pathHom _ _ _ _ (by unfold q6 qHI; fi24_decide) _ _)))

/-- `ψ₂ : S4 × S8 → A` on `l-k-a`, `j-g-f-e-d-h-i`. -/
noncomputable def psi2 : P2 →* A :=
  (pathHom qLKA isPath_qLKA).noncommCoprod (pathHom qJI isPath_qJI)
    (commute_pathHom _ _ _ _ (by unfold qLKA qJI; fi24_decide))

/-- `ψ₃ : S6 × S3 → A` on `a-b-c-d-h`, `f-g`. -/
noncomputable def psi3 : P3 →* A :=
  (pathHom qAH isPath_qAH).noncommCoprod (pathHom qFG isPath_qFG)
    (commute_pathHom _ _ _ _ (by unfold qAH qFG; fi24_decide))

/-- `ψ₄ : S8 × S3 × S2 → A` on `l-k-a-b-c-d-e`, `g-j`, `i`. -/
noncomputable def psi4 : P4 →* A :=
  (pathHom qLE isPath_qLE).noncommCoprod
    ((pathHom qGJ isPath_qGJ).noncommCoprod (pathHom qI isPath_qI)
      (commute_pathHom _ _ _ _ (by unfold qGJ qI; fi24_decide)))
    (fun x y => by
      rw [MonoidHom.noncommCoprod_apply]
      exact (commute_pathHom _ _ _ _ (by unfold qLE qGJ; fi24_decide) _ _).mul_right
        (commute_pathHom _ _ _ _ (by unfold qLE qI; fi24_decide) _ _))

/-- The long path `l-k-a-b-c-d-e-f-g-j`. -/
noncomputable def phi : Perm (Fin 11) →* A := pathHom qLong isPath_qLong

/-! ### Even elements land in `D` -/

theorem psi1_mem (x : P1) (hx : x ∈ E1) : psi1 x ∈ D := by
  rw [mem_D_iff]
  rw [E1, MonoidHom.mem_ker] at hx
  obtain ⟨a, b, c, d⟩ := x
  simp only [psi1, MonoidHom.noncommCoprod_apply, map_mul, parity_pathHom]
  simp only [sign1, MonoidHom.mul_apply, MonoidHom.comp_apply, MonoidHom.coe_fst,
    MonoidHom.coe_snd] at hx
  rw [← map_mul, ← map_mul, ← map_mul, hx, map_one]

theorem psi2_mem (x : P2) (hx : x ∈ E2) : psi2 x ∈ D := by
  rw [mem_D_iff]
  rw [E2, MonoidHom.mem_ker] at hx
  obtain ⟨a, b⟩ := x
  simp only [psi2, MonoidHom.noncommCoprod_apply, map_mul, parity_pathHom]
  simp only [sign2, MonoidHom.mul_apply, MonoidHom.comp_apply, MonoidHom.coe_fst,
    MonoidHom.coe_snd] at hx
  rw [← map_mul, hx, map_one]

theorem psi3_mem (x : P3) (hx : x ∈ E3) : psi3 x ∈ D := by
  rw [mem_D_iff]
  rw [E3, MonoidHom.mem_ker] at hx
  obtain ⟨a, b⟩ := x
  simp only [psi3, MonoidHom.noncommCoprod_apply, map_mul, parity_pathHom]
  simp only [sign3, MonoidHom.mul_apply, MonoidHom.comp_apply, MonoidHom.coe_fst,
    MonoidHom.coe_snd] at hx
  rw [← map_mul, hx, map_one]

theorem psi4_mem (x : P4) (hx : x ∈ E4) : psi4 x ∈ D := by
  rw [mem_D_iff]
  rw [E4, MonoidHom.mem_ker] at hx
  obtain ⟨a, b, c⟩ := x
  simp only [psi4, MonoidHom.noncommCoprod_apply, map_mul, parity_pathHom]
  simp only [sign4, MonoidHom.mul_apply, MonoidHom.comp_apply, MonoidHom.coe_fst,
    MonoidHom.coe_snd] at hx
  rw [← map_mul, ← map_mul, hx, map_one]

end CDCompact.Fi24
