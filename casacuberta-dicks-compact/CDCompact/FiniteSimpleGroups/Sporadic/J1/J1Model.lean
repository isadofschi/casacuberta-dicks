/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.J1.J1Data
import TauCeti.GroupTheory.SpecificGroups.CFSG.BasicProperties.Sporadic.Janko.One.Recognition

/-!
# `J₁` acting on `1045` points

The two permutations `A, B` of `J1Data` (the action of `J₁` on the cosets of `2³:7:3`) satisfy
the five relators of TauCeti's presentation of `J₁`, so the presented group
`SporadicName.J1.Group` acts on `Fin 1045` through `φ`
(`CDCompact.J1Table5.φ`, sending the generators to `A, B`). The action is a scoped instance.

Words are natural numbers (`wd`: bit `k` is letter `k`, leftmost factor first, sentinel `1` on
top); `evG x y n` is the word `n` in `x, y`, and `evG_smul` computes its action pointwise
(`apW`), which is what the kernel checks in `J1Checks`.
-/

namespace CDCompact.J1Table5

open TauCeti TauCeti.Sporadic

/-! ### Words -/

/-- The letters of a word (`fuel` bounds the length). -/
def letters : ℕ → ℕ → List Bool
  | 0, _ => []
  | f + 1, n => if n ≤ 1 then [] else (n % 2 == 1) :: letters f (n / 2)

/-- The letters of the word encoded by `n` (at most `64`). -/
def wd (n : ℕ) : List Bool := letters 64 n

/-- A word applied pointwise: `x` for the letter `false`, `y` for `true`, leftmost last. -/
def apW {X : Type} (x y : X → X) : List Bool → X → X
  | [], p => p
  | t :: l, p => (if t then y else x) (apW x y l p)

/-- The word `n` in `x, y`. -/
def evG {M : Type} [Monoid M] (x y : M) (n : ℕ) : M :=
  ((wd n).map fun t ↦ if t then y else x).prod

theorem list_prod_smul {M X : Type} [Monoid M] [MulAction M X] (x y : M) (l : List Bool)
    (p : X) : (l.map fun t ↦ if t then y else x).prod • p = apW (x • ·) (y • ·) l p := by
  induction l with
  | nil => simp [apW]
  | cons t l ih =>
    rw [List.map_cons, List.prod_cons, mul_smul, ih]
    cases t <;> rfl

theorem evG_smul {M X : Type} [Monoid M] [MulAction M X] (x y : M) (n : ℕ) (p : X) :
    evG x y n • p = apW (x • ·) (y • ·) (wd n) p :=
  list_prod_smul x y (wd n) p

theorem map_evG {M M' : Type} [Monoid M] [Monoid M'] (f : M →* M') (x y : M) (n : ℕ) :
    f (evG x y n) = evG (f x) (f y) n := by
  simp only [evG, map_list_prod, List.map_map]
  congr 1
  apply List.map_congr_left
  intro t _
  cases t <;> rfl

theorem evG_mem {G : Type} [Group G] {H : Subgroup G} {x y : G} (hx : x ∈ H) (hy : y ∈ H)
    (n : ℕ) : evG x y n ∈ H := by
  refine H.list_prod_mem fun g hg ↦ ?_
  obtain ⟨t, -, rfl⟩ := List.mem_map.mp hg
  cases t
  · exact hx
  · exact hy

/-! ### The relators -/

/-- The images of the generators of `j1Presentation`: `A` for index `0`, `B` for index `1`. -/
def presentationImage : Fin j1Presentation.generatorCount → Equiv.Perm (Fin 1045) :=
  fun i ↦ if i.val = 0 then A else B

/-- All five relators of `j1Presentation` hold at `(A, B)`. -/
theorem lift_presentationImage_toFreeGroup_eq_one :
    ∀ t ∈ j1Presentation.transcribed,
      FreeGroup.lift presentationImage t.toFreeGroup = 1 := by
  intro t ht
  rw [Relator.lift_toFreeGroup]
  simp only [j1Presentation_transcribed, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl <;>
  · simp only [Relator.eval_mul, Relator.eval_pow, Relator.eval_inv, Relator.eval_gen,
      presentationImage]
    decide +kernel

private theorem generatorCount_eq :
    SporadicName.J1.presentation.generatorCount = j1Presentation.generatorCount :=
  congrArg GroupPresentation.generatorCount SporadicName.presentation_J1

/-- `presentationImage`, indexed by the generators of `SporadicName.J1.Group`. -/
def groupImage (i : Fin SporadicName.J1.presentation.generatorCount) : Equiv.Perm (Fin 1045) :=
  presentationImage (Fin.cast generatorCount_eq i)

private theorem lift_groupImage_toFreeGroup_eq_one
    (t : Relator (Fin SporadicName.J1.presentation.generatorCount))
    (ht : t ∈ SporadicName.J1.presentation.transcribed) :
    FreeGroup.lift groupImage t.toFreeGroup = 1 := by
  suffices key : ∀ (P : GroupPresentation)
      (hP : P.generatorCount = j1Presentation.generatorCount), P = j1Presentation →
      ∀ t ∈ P.transcribed,
        FreeGroup.lift (fun i ↦ presentationImage (Fin.cast hP i)) t.toFreeGroup = 1 from
    key _ generatorCount_eq SporadicName.presentation_J1 t ht
  rintro P hP rfl
  simpa only [Fin.cast_eq_self] using lift_presentationImage_toFreeGroup_eq_one

/-- The presented group of `J₁`. -/
abbrev G := SporadicName.J1.Group

/-- **The action of `J₁` on `1045` points**: the presentation generators go to `A, B`. -/
def φ : G →* Equiv.Perm (Fin 1045) :=
  SporadicName.J1.presentation.homEquiv.symm ⟨groupImage, lift_groupImage_toFreeGroup_eq_one⟩

/-- The first presentation generator. -/
def ga : G := PresentedGroup.of ⟨0, by simp⟩

/-- The second presentation generator. -/
def gb : G := PresentedGroup.of ⟨1, by simp⟩

theorem φ_ga : φ ga = A :=
  GroupPresentation.homEquiv_symm_apply_of _ _ _

theorem φ_gb : φ gb = B :=
  GroupPresentation.homEquiv_symm_apply_of _ _ _

/-- `G` acts on `Fin 1045` through `φ`. -/
scoped instance : MulAction G (Fin 1045) := MulAction.compHom _ φ

theorem smul_def (g : G) (p : Fin 1045) : g • p = φ g p := rfl

theorem ga_smul : (ga • · : Fin 1045 → Fin 1045) = ⇑A := by
  funext p; rw [smul_def, φ_ga]

theorem gb_smul : (gb • · : Fin 1045 → Fin 1045) = ⇑B := by
  funext p; rw [smul_def, φ_gb]

/-- The word `n` in the generators. -/
def w (n : ℕ) : G := evG ga gb n

/-- The action of a word, pointwise. -/
def wa (n : ℕ) (p : Fin 1045) : Fin 1045 := apW A B (wd n) p

theorem w_smul (n : ℕ) (p : Fin 1045) : w n • p = wa n p := by
  rw [w, evG_smul, ga_smul, gb_smul, wa]

end CDCompact.J1Table5
