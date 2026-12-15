/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.GroupTheory.Order36
import CDCompact.FiniteSimpleGroups.WitnessFree.Simple
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Janko.Two.Order
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Janko.Two.Primitive
import TauCeti.GroupTheory.GroupAction.Stabilizer.Sift
import TauCeti.GroupTheory.GroupAction.Simple.Suborbit
import TauCeti.GroupTheory.GroupAction.Closure

/-!
# A four-subgroup family for `J₂` ([AS, (6.12)])

The group is TauCeti's ATLAS model `TauCeti.Sporadic.J2 = ⟨J2.a, J2.b⟩ ≤ Perm (Fin 100)`, of
order `604800` (`card_J2`), onto which the presented carrier maps (`exists_surjective_J2`).

* `S`, the stabilizer of `0`, has order `6048 = 63 · 96` (TauCeti's stabilizer chain).
* `S` is simple (`isSimpleGroup_S`), by TauCeti's suborbit criterion
  `isSimpleGroup_of_normalClosure_eq_top_of_prime_dvd_card_orbit_stabilizer`, applied to the
  action of `S` on its `36`-point orbit `X` (the orbit of `4`):
  - `L = ⟨c1, c2⟩ = S`, where `c1` has order `7` and `c2` is an `S`-conjugate of `c1`: the
    transversal lists `T` along the base `4, 7, 20 ∈ X` have lengths `36, 21, 8`, so
    `|L| ≥ 6048 = |S|` and `4, 7, 20` is a base of `S` (hence `S` acts faithfully on `X`);
  - the stabilizer of `4` has orbits `{4}`, `7a`, `21`, `7b` on `X` (lower bounds by witness
    words), so a block through `4` has size in `{1, 8, 15, 22, 29, 36}`, and `S` is primitive;
  - the `7a`-orbit is exact (an `L`-invariant relation `R` bounds it), so the stabilizer acts on it
    with prime degree, hence primitively;
  - `7 ∣ 7`, `7² ∤ 6048`, no regular normal subgroup at degree `36` (`Order36.lean`), and the
    normal closure of `c1` contains `c1, c2`, so it is `S`.
* No witness-free simple quotient: `S` is simple and contains a witness (words in `c1, c2`;
  `noWitnessFreeQuotient_S`).
* The stabilizers `K i` of `0, 38, 51, 97` form a `FourSubgroupData J2`: each is conjugate to `S`,
  and the four triple intersections contain `h1, h2, h3, h4`, which generate `J2`.

Data: found with GAP; the Lean file is generated. All finite checks are `decide +kernel`.
-/

namespace CDCompact.J2100

open TauCeti TauCeti.Sporadic Equiv MulAction

/-! ### Words -/

/-- The product `l w₀ * l w₁ * ⋯` of the letters of a word. -/
def wordProd {G : Type*} [Group G] {n : ℕ} (l : Fin n → G) (w : List (Fin n)) : G :=
  (w.map l).prod

theorem wordProd_mem {G : Type*} [Group G] {n : ℕ} {H : Subgroup G} {l : Fin n → G}
    (hl : ∀ i, l i ∈ H) (w : List (Fin n)) : wordProd l w ∈ H :=
  list_prod_mem fun _ hx ↦ by
    obtain ⟨i, -, rfl⟩ := List.mem_map.1 hx
    exact hl i

/-- The letters `a, b, a⁻¹, b⁻¹` of TauCeti's ATLAS generators of `J₂`. -/
def abL : Fin 4 → Perm (Fin 100) := ![J2.a, J2.b, J2.a⁻¹, J2.b⁻¹]

theorem abL_mem (i : Fin 4) : abL i ∈ J2 := by
  fin_cases i
  · exact J2.a_mem
  · exact J2.b_mem
  · exact inv_mem J2.a_mem
  · exact inv_mem J2.b_mem

/-! ### The stabilizer `S` of `0` -/

/-- The stabilizer of `0` in `J₂`. -/
abbrev S : Subgroup (Perm (Fin 100)) := J2.stabilizerChain J2.basePoint 1

theorem mem_S {g : Perm (Fin 100)} : g ∈ S ↔ g ∈ J2 ∧ g 0 = 0 := by
  rw [Subgroup.mem_stabilizerChain_iff]
  simp [J2.basePoint_def, Perm.smul_def]

theorem card_S : Nat.card S = 6048 := by
  have h := Subgroup.ncard_orbit_mul_card_stabilizerChain_succ J2 J2.basePoint 1
  rw [J2.ncard_orbit_stabilizer_zero_one, J2.card_stabilizerChain_two] at h
  exact h.symm

/-- An element of order `7` of `S`. -/
def c1 : Perm (Fin 100) :=
  let f (i : Fin 100) : Fin 100 := (#[
    #[ 0, 62, 86, 96, 87, 91, 85, 26, 9, 42, 50, 79, 22, 69, 17, 66, 59, 35, 5, 37 ],
    #[ 4, 10, 98, 70, 25, 30, 55, 41, 58, 12, 31, 67, 6, 16, 97, 39, 52, 82, 51, 99 ],
    #[ 1, 47, 75, 28, 18, 74, 21, 63, 60, 14, 54, 53, 92, 83, 84, 20, 49, 23, 81, 36 ],
    #[ 80, 33, 45, 57, 19, 38, 93, 34, 68, 64, 27, 46, 94, 43, 76, 3, 77, 40, 7, 65 ],
    #[ 44, 72, 90, 11, 71, 29, 89, 78, 2, 15, 13, 48, 61, 88, 73, 8, 95, 24, 32, 56 ]] :
      Array (Array (Fin 100))) |>.getD (i.val / 20) #[] |>.getD (i.val % 20) 0
  let g (i : Fin 100) : Fin 100 := (#[
    #[ 0, 40, 88, 75, 20, 18, 32, 78, 95, 8, 21, 83, 29, 90, 49, 89, 33, 14, 44, 64 ],
    #[ 55, 46, 12, 57, 97, 24, 7, 70, 43, 85, 25, 30, 98, 61, 67, 17, 59, 19, 65, 35 ],
    #[ 77, 27, 9, 73, 80, 62, 71, 41, 91, 56, 10, 38, 36, 51, 50, 26, 99, 63, 28, 16 ],
    #[ 48, 92, 1, 47, 69, 79, 15, 31, 68, 13, 23, 84, 81, 94, 45, 42, 74, 76, 87, 11 ],
    #[ 60, 58, 37, 53, 54, 6, 2, 4, 93, 86, 82, 5, 52, 66, 72, 96, 3, 34, 22, 39 ]] :
      Array (Array (Fin 100))) |>.getD (i.val / 20) #[] |>.getD (i.val % 20) 0
  { toFun := f
    invFun := g
    left_inv := by decide +kernel
    right_inv := by decide +kernel }

/-- The conjugate `w * c1 * w⁻¹` of `c1`. -/
def c2 : Perm (Fin 100) :=
  let f (i : Fin 100) : Fin 100 := (#[
    #[ 0, 88, 34, 99, 54, 92, 63, 36, 86, 25, 21, 59, 82, 6, 9, 27, 87, 15, 91, 56 ],
    #[ 55, 52, 96, 12, 43, 64, 26, 76, 62, 67, 23, 94, 41, 68, 3, 49, 4, 42, 61, 98 ],
    #[ 1, 58, 17, 29, 46, 97, 10, 35, 38, 24, 53, 44, 84, 20, 18, 48, 74, 69, 14, 16 ],
    #[ 7, 50, 72, 22, 32, 5, 28, 47, 65, 2, 8, 78, 70, 45, 30, 37, 75, 81, 11, 33 ],
    #[ 79, 89, 19, 71, 51, 93, 66, 83, 90, 39, 73, 60, 80, 13, 77, 57, 85, 40, 31, 95 ]] :
      Array (Array (Fin 100))) |>.getD (i.val / 20) #[] |>.getD (i.val % 20) 0
  let g (i : Fin 100) : Fin 100 := (#[
    #[ 0, 40, 69, 34, 36, 65, 13, 60, 70, 14, 46, 78, 23, 93, 58, 17, 59, 42, 54, 82 ],
    #[ 53, 10, 63, 30, 49, 9, 26, 15, 66, 43, 74, 98, 64, 79, 2, 47, 7, 75, 48, 89 ],
    #[ 97, 32, 37, 24, 51, 73, 44, 67, 55, 35, 61, 84, 21, 50, 4, 20, 19, 95, 41, 11 ],
    #[ 91, 38, 28, 6, 25, 68, 86, 29, 33, 57, 72, 83, 62, 90, 56, 76, 27, 94, 71, 80 ],
    #[ 92, 77, 12, 87, 52, 96, 8, 16, 1, 81, 88, 18, 5, 85, 31, 99, 22, 45, 39, 3 ]] :
      Array (Array (Fin 100))) |>.getD (i.val / 20) #[] |>.getD (i.val % 20) 0
  { toFun := f
    invFun := g
    left_inv := by decide +kernel
    right_inv := by decide +kernel }

/-- The conjugating element, in `S`. -/
def w : Perm (Fin 100) :=
  let f (i : Fin 100) : Fin 100 := (#[
    #[ 0, 31, 35, 1, 51, 83, 75, 10, 73, 45, 5, 20, 17, 58, 63, 43, 54, 22, 87, 25 ],
    #[ 84, 65, 15, 70, 57, 69, 21, 86, 30, 42, 2, 34, 76, 4, 99, 96, 91, 64, 38, 85 ],
    #[ 98, 66, 97, 74, 16, 77, 68, 28, 78, 6, 92, 61, 60, 50, 80, 52, 13, 72, 23, 18 ],
    #[ 11, 36, 94, 62, 9, 48, 29, 3, 26, 14, 8, 33, 82, 56, 81, 40, 89, 39, 46, 55 ],
    #[ 59, 12, 32, 53, 79, 37, 49, 44, 47, 24, 41, 71, 7, 67, 19, 90, 88, 95, 27, 93 ]] :
      Array (Array (Fin 100))) |>.getD (i.val / 20) #[] |>.getD (i.val % 20) 0
  let g (i : Fin 100) : Fin 100 := (#[
    #[ 0, 3, 30, 67, 33, 10, 49, 92, 70, 64, 7, 60, 81, 56, 69, 22, 44, 12, 59, 94 ],
    #[ 11, 26, 17, 58, 89, 19, 68, 98, 47, 66, 28, 1, 82, 71, 31, 2, 61, 85, 38, 77 ],
    #[ 75, 90, 29, 15, 87, 9, 78, 88, 65, 86, 53, 4, 55, 83, 16, 79, 73, 24, 13, 80 ],
    #[ 52, 51, 63, 14, 37, 21, 41, 93, 46, 25, 23, 91, 57, 8, 43, 6, 32, 45, 48, 84 ],
    #[ 54, 74, 72, 5, 20, 39, 27, 18, 96, 76, 95, 36, 50, 99, 62, 97, 35, 42, 40, 34 ]] :
      Array (Array (Fin 100))) |>.getD (i.val / 20) #[] |>.getD (i.val % 20) 0
  { toFun := f
    invFun := g
    left_inv := by decide +kernel
    right_inv := by decide +kernel }

theorem c1_eq : c1 = wordProd abL [ 3, 0, 1, 0, 3, 0, 3, 0, 1, 0, 3, 0, 1, 0, 3, 0, 1, 0, 1, 0, 3, 0, 3, 0, 1, 0, 1, 0, 3, 0, 1, 0, 3, 0, 1, 0, 3, 0, 3 ] := by
  decide +kernel

theorem w_eq : w = wordProd abL [ 1, 0, 3, 0, 1, 0, 3, 0, 1, 0, 3, 0, 1, 0, 1, 0, 3, 0, 1, 0, 3, 0, 3, 0, 1, 0, 3, 0, 3, 0, 1, 0, 1, 0, 3, 0, 1, 0, 3, 0, 1, 0, 1, 0, 3, 0, 1, 0, 3 ] := by
  decide +kernel

theorem c2_eq : c2 = w * c1 * w⁻¹ := by
  decide +kernel

theorem c1_pow : c1 ^ 7 = 1 := by
  decide +kernel

theorem c1_mem_S : c1 ∈ S :=
  mem_S.2 ⟨c1_eq ▸ wordProd_mem abL_mem _, by decide +kernel⟩

theorem w_mem_S : w ∈ S :=
  mem_S.2 ⟨w_eq ▸ wordProd_mem abL_mem _, by decide +kernel⟩

theorem c2_mem_S : c2 ∈ S :=
  c2_eq ▸ mul_mem (mul_mem w_mem_S c1_mem_S) (inv_mem w_mem_S)

/-! ### `L = ⟨c1, c2⟩ = S`, with a base inside the `36`-point orbit -/

/-- The subgroup generated by `c1, c2`. -/
def L : Subgroup (Perm (Fin 100)) := Subgroup.closure {c1, c2}

/-- The letters `c1, c2, c1⁻¹, c2⁻¹`. -/
def cL : Fin 4 → Perm (Fin 100) := ![c1, c2, c1⁻¹, c2⁻¹]

theorem cL_mem (i : Fin 4) : cL i ∈ L := by
  have h1 : c1 ∈ L := Subgroup.subset_closure (by simp)
  have h2 : c2 ∈ L := Subgroup.subset_closure (by simp)
  fin_cases i
  · exact h1
  · exact h2
  · exact inv_mem h1
  · exact inv_mem h2

theorem L_le_S : L ≤ S := by
  refine (Subgroup.closure_le _).2 ?_
  rintro _ (rfl | rfl)
  · exact c1_mem_S
  · exact c2_mem_S

/-- The base `4, 7, 20` of `S`, inside the orbit of `4`. -/
def xb : ℕ → Fin 100
  | 0 => 4
  | 1 => 7
  | _ => 20

/-- Transversal words (in `cL`) along `xb`. -/
def tw : ℕ → List (List (Fin 4))
  | 0 => [ [  ], [ 2, 2, 3, 3 ], [ 1 ], [ 2, 3, 3 ], [ 1, 0 ], [ 0, 1 ], [ 1, 1 ], [ 3, 3 ], [ 0, 1, 0 ], [ 0, 1, 0, 3 ], [ 1, 0, 1 ], [ 2, 1, 1, 1 ], [ 1, 1, 1 ], [ 2, 2, 2 ], [ 3 ], [ 3, 2, 2, 2, 3 ], [ 2, 3 ], [ 0, 1, 0, 3, 2 ], [ 3, 2 ], [ 3, 0, 1, 0, 3, 2 ], [ 2, 3, 3, 3, 2 ], [ 2, 3, 3, 3 ], [ 3, 3, 3 ], [ 2, 2 ], [ 3, 0, 1 ], [ 2, 2, 1, 0, 1 ], [ 2, 2, 2, 3 ], [ 2, 2, 3 ], [ 2, 2, 3, 3, 2 ], [ 2, 3, 3, 2 ], [ 2 ], [ 3, 3, 3, 2 ], [ 3, 3, 2, 2, 2, 3 ], [ 2, 1, 0, 1 ], [ 3, 2, 2, 1, 0, 1 ], [ 3, 3, 2 ] ]
  | 1 => [ [  ], [ 2, 1, 0, 0, 3, 3, 3, 2 ], [ 0, 3, 0, 1, 1, 2, 2, 2 ], [ 1, 1, 0, 3, 3, 0, 3, 0 ], [ 0, 1, 1, 2, 2, 2, 1, 1, 0 ], [ 2, 2, 2, 1, 0, 0, 1, 1, 1 ], [ 2, 3, 3, 0, 0, 1 ], [ 0, 3, 3, 0, 1, 1, 1 ], [ 0, 0, 0, 3, 3, 2, 1, 2 ], [ 1, 1, 0, 0, 0 ], [ 1, 0, 3, 2, 2, 3 ], [ 0, 3, 2, 1, 2, 3, 3, 0, 0 ], [ 2, 3, 0, 0, 1, 1, 0, 3 ], [ 2, 1, 2, 1, 1, 0, 0 ], [ 2, 2, 2, 3, 3 ], [ 0, 1, 0, 3, 3, 0, 3, 0, 0 ], [ 1, 1, 1, 2, 2, 2, 1, 1 ], [ 1, 1, 1, 0, 1, 2, 2 ], [ 3, 2, 2, 1, 1, 0 ], [ 3, 3, 3, 2, 2, 3, 3, 3 ], [ 3, 0, 3, 3, 3, 2, 2 ] ]
  | _ => [ [  ], [ 1, 2, 3, 3, 2, 1, 2, 1 ], [ 0, 0, 3, 2, 1, 0, 0, 1, 1 ], [ 0, 1, 1, 2, 2, 1, 0, 3 ], [ 1, 2, 3, 0, 0, 3, 3, 2 ], [ 2, 3, 3, 2, 1, 2, 1, 1 ], [ 1, 1, 0, 0, 3, 2, 1, 0, 0 ], [ 2, 1, 1, 2, 1, 0, 0, 0 ] ]

/-- Transversal lists along `xb`. -/
def T (i : ℕ) : List (Perm (Fin 100)) := (tw i).map (wordProd cL)

theorem transversalCheck_T : TauCeti.transversalCheck xb T 3 = true := by
  decide +kernel

theorem prod_length_T : ∏ i ∈ Finset.range 3, (T i).length = 6048 := by
  decide +kernel

/-- Partial transversals bound the order of a group from below, together with the last member of
its stabilizer chain. -/
theorem prod_length_mul_card_le {G α : Type*} [Group G] [MulAction G α] [Finite α]
    [DecidableEq α] [DecidableEq G] {H : Subgroup G} {b : ℕ → α} {T : ℕ → List G} {k : ℕ}
    (hTH : ∀ i < k, ∀ r ∈ T i, r ∈ H) (hc : TauCeti.transversalCheck b T k = true) :
    (∏ i ∈ Finset.range k, (T i).length) * Nat.card (H.stabilizerChain b k) ≤ Nat.card H := by
  rw [← H.prod_ncard_orbit_mul_card_stabilizerChain b k]
  refine Nat.mul_le_mul_right _ (Finset.prod_le_prod fun i hi ↦ ?_)
  have hi := Finset.mem_range.1 hi
  exact Subgroup.length_le_ncard_orbit
    (fun r hr ↦ Subgroup.mem_stabilizerChain_of_transversalCheck (hTH i hi r hr) hc hi hr)
    (TauCeti.transversalCheck_eq_true_iff.1 hc i hi).2.2

theorem L_eq_S : L = S ∧ S.stabilizerChain xb 3 = ⊥ := by
  have hlow := prod_length_mul_card_le (H := L) (fun i _ r hr ↦ by
    obtain ⟨v, -, rfl⟩ := List.mem_map.1 hr
    exact wordProd_mem cL_mem v) transversalCheck_T
  rw [prod_length_T] at hlow
  have hup : Nat.card L ≤ 6048 := card_S ▸ Subgroup.card_le_of_le L_le_S
  have hpos : 0 < Nat.card (L.stabilizerChain xb 3) := Nat.card_pos
  have hLS : L = S := Subgroup.eq_of_le_of_card_ge L_le_S (by rw [card_S]; omega)
  refine ⟨hLS, ?_⟩
  rw [← hLS]
  exact Subgroup.eq_bot_of_card_eq _ (by omega)

/-! ### The action of `S` on its `36`-point orbit `X` -/

/-- The orbit of `4` under `S`. -/
abbrev X : Set (Fin 100) := orbit S (4 : Fin 100)

/-- The points of `X`. -/
def F36 : Finset (Fin 100) :=
  {4, 5, 7, 10, 11, 16, 18, 20, 21, 26, 33, 36, 38, 44, 46, 48, 50, 51, 52, 53, 54, 55,
    59, 60, 61, 65, 68, 71, 78, 79, 80, 83, 84, 87, 91, 92}

theorem mem_X {p : Fin 100} : p ∈ X ↔ p ∈ F36 := by
  rw [X, J2.orbit_stabilizer_zero_four]
  rfl

theorem card_X : Nat.card X = 36 := by
  rw [Nat.card_coe_set_eq]
  exact J2.ncard_orbit_stabilizer_zero_four

/-- The base point `4` of `X`. -/
def x0 : X := ⟨4, mem_orbit_self 4⟩

instance : FaithfulSMul S X where
  eq_of_smul_eq_smul {g h} H := by
    refine Subtype.ext (Subgroup.eq_of_forall_smul_eq_of_stabilizerChain_eq_bot S xb L_eq_S.2
      g.2 h.2 fun j hj ↦ ?_)
    have hxj : xb j ∈ X := by
      rw [mem_X]
      interval_cases j <;> decide
    simpa [Perm.smul_def, Subgroup.smul_def] using congrArg Subtype.val (H ⟨xb j, hxj⟩)

theorem mem_stabilizer_x0 {g : S} : g ∈ stabilizer S x0 ↔ (g : Perm (Fin 100)) 4 = 4 := by
  rw [mem_stabilizer_iff, Subtype.ext_iff]
  rfl

/-- Witness words: `(q, v)` with `v ∈ L` fixing `4` and sending `r` to `q`. -/
def witCheck (r : Fin 100) (wl : List (Fin 100 × List (Fin 4))) : Bool :=
  wl.all fun p ↦ wordProd cL p.2 4 = 4 && wordProd cL p.2 r = p.1

theorem mem_orbit_of_witCheck {r : Fin 100} (hr : r ∈ X) {wl : List (Fin 100 × List (Fin 4))}
    (hc : witCheck r wl = true) {q : Fin 100} (hq : q ∈ X) (hqw : q ∈ wl.map Prod.fst) :
    (⟨q, hq⟩ : X) ∈ orbit (stabilizer S x0) (⟨r, hr⟩ : X) := by
  obtain ⟨⟨q', v⟩, hmem, rfl⟩ := List.mem_map.1 hqw
  have h := List.all_eq_true.1 hc _ hmem
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  have hvS : wordProd cL v ∈ S := L_le_S (wordProd_mem cL_mem v)
  exact ⟨⟨⟨_, hvS⟩, mem_stabilizer_x0.2 h.1⟩, Subtype.ext h.2⟩

/-- The suborbit `7a` of `4`, with witness words from its first point `5`. -/
def wlA : List (Fin 100 × List (Fin 4)) := [(5, [  ]), (16, [ 1, 2, 3, 3, 2, 1, 2, 1 ]), (60, [ 2, 1, 0, 0, 3, 3, 3, 2 ]), (68, [ 0, 1, 1, 1, 2, 2, 3, 0 ]), (36, [ 3, 3, 3, 0, 0, 1, 1 ]), (53, [ 0, 0, 0, 3, 3, 3, 2, 2, 2 ]), (51, [ 0, 0, 3, 0, 3, 3, 0, 0, 0 ])]

/-- The suborbit `21` of `4`, with witness words from its first point `7`. -/
def wlB : List (Fin 100 × List (Fin 4)) := [(7, [  ]), (59, [ 0, 1, 1, 1, 2, 2, 3, 0 ]), (87, [ 1, 1, 2, 2, 3, 0, 1, 1, 1 ]), (18, [ 1, 1, 1, 0, 1, 1, 2 ]), (44, [ 3, 3, 2, 2, 1, 1, 1 ]), (71, [ 0, 3, 0, 1, 0, 3, 3 ]), (52, [ 3, 3, 0, 3, 0, 0, 0, 1 ]), (10, [ 0, 1, 2, 2, 3, 3, 2, 2, 3 ]), (80, [ 0, 0, 0, 1, 1, 1, 2, 2, 2 ]), (78, [ 2, 2, 1, 1, 1, 0 ]), (46, [ 0, 1, 1, 2, 2, 2, 1, 1, 0 ]), (79, [ 1, 0, 0, 1, 0, 3, 0 ]), (55, [ 3, 0, 1, 0, 0, 0, 3 ]), (38, [ 3, 3, 3, 2, 1, 2, 2 ]), (20, [ 3, 3, 0, 0, 0, 3, 3, 3 ]), (61, [ 0, 0, 0, 3, 2, 2, 2 ]), (48, [ 1, 1, 0, 0, 0 ]), (26, [ 1, 1, 1, 2, 2, 2, 1, 1 ]), (92, [ 0, 3, 0, 1, 2, 2, 2 ]), (83, [ 2, 3, 0, 0, 1, 1, 0, 3 ]), (65, [ 3, 3, 3, 2, 2, 3, 3, 3 ])]

/-- The suborbit `7b` of `4`, with witness words from its first point `11`. -/
def wlC : List (Fin 100 × List (Fin 4)) := [(11, [  ]), (54, [ 0, 1, 1, 1, 2, 2, 3, 0 ]), (91, [ 1, 1, 2, 2, 3, 0, 1, 1, 1 ]), (50, [ 3, 3, 2, 2, 1, 1, 1 ]), (33, [ 0, 3, 0, 1, 0, 3, 3 ]), (84, [ 0, 0, 0, 1, 1, 1, 2, 2, 2 ]), (21, [ 1, 0, 0, 1, 0, 3, 0 ])]

theorem witCheck_A : witCheck 5 wlA = true := by decide +kernel

theorem witCheck_B : witCheck 7 wlB = true := by decide +kernel

theorem witCheck_C : witCheck 11 wlC = true := by decide +kernel

theorem cover : ∀ p ∈ F36, p = 4 ∨ p ∈ wlA.map Prod.fst ∨ p ∈ wlB.map Prod.fst ∨
    p ∈ wlC.map Prod.fst := by
  decide +kernel

theorem sub_A : ∀ p ∈ wlA.map Prod.fst, p ∈ F36 := by decide +kernel

theorem sub_B : ∀ p ∈ wlB.map Prod.fst, p ∈ F36 := by decide +kernel

theorem sub_C : ∀ p ∈ wlC.map Prod.fst, p ∈ F36 := by decide +kernel

/-- The union of `{4}` and the chosen suborbits. -/
def D (m1 m2 m3 : Bool) : Finset (Fin 100) :=
  {4} ∪ (if m1 then (wlA.map Prod.fst).toFinset else ∅) ∪
    (if m2 then (wlB.map Prod.fst).toFinset else ∅) ∪
    (if m3 then (wlC.map Prod.fst).toFinset else ∅)

theorem D_card : ∀ m1 m2 m3 : Bool, (D m1 m2 m3).card ∣ 36 →
    (D m1 m2 m3).card = 1 ∨ (D m1 m2 m3).card = 36 := by
  decide +kernel

/-- A block through `4` meeting a suborbit contains it. -/
theorem mem_image_of_block {B : Set X} (hB : IsBlock S B) (h0 : x0 ∈ B) {r : Fin 100}
    (hr : r ∈ X) {wl : List (Fin 100 × List (Fin 4))} (hc : witCheck r wl = true)
    (hsub : ∀ p ∈ wl.map Prod.fst, p ∈ F36) (hm : ∃ q ∈ B, (q : Fin 100) ∈ wl.map Prod.fst)
    {p : Fin 100} (hp : p ∈ wl.map Prod.fst) : p ∈ Subtype.val '' B := by
  obtain ⟨q, hqB, hq⟩ := hm
  have hpX : p ∈ X := mem_X.2 (hsub p hp)
  refine ⟨⟨p, hpX⟩, hB.orbit_stabilizer_subset h0 hqB ?_, rfl⟩
  exact mem_orbit_trans (mem_orbit_of_witCheck hr hc hpX hp)
    (mem_orbit_symm.1 (mem_orbit_of_witCheck hr hc q.2 hq))

instance : IsPreprimitive S X := by
  classical
  apply IsPreprimitive.of_isTrivialBlock_base x0
  intro B h0 hB
  have h5 : (5 : Fin 100) ∈ X := mem_X.2 (by decide)
  have h7 : (7 : Fin 100) ∈ X := mem_X.2 (by decide)
  have h11 : (11 : Fin 100) ∈ X := mem_X.2 (by decide)
  set m1 := decide (∃ q ∈ B, (q : Fin 100) ∈ wlA.map Prod.fst) with hm1
  set m2 := decide (∃ q ∈ B, (q : Fin 100) ∈ wlB.map Prod.fst) with hm2
  set m3 := decide (∃ q ∈ B, (q : Fin 100) ∈ wlC.map Prod.fst) with hm3
  have hBD : Subtype.val '' B = (D m1 m2 m3 : Set (Fin 100)) := by
    ext p
    simp only [Finset.coe_union, Set.mem_union, Finset.mem_coe, D,
      Finset.mem_singleton]
    constructor
    · rintro ⟨q, hqB, rfl⟩
      rcases cover q (mem_X.1 q.2) with h | h | h | h
      · exact Or.inl (Or.inl (Or.inl h))
      · have : m1 = true := decide_eq_true ⟨q, hqB, h⟩
        simp [this, h]
      · have : m2 = true := decide_eq_true ⟨q, hqB, h⟩
        simp [this, h]
      · have : m3 = true := decide_eq_true ⟨q, hqB, h⟩
        simp [this, h]
    · rintro (((h | h) | h) | h)
      · exact ⟨x0, h0, h.symm⟩
      · by_cases hm : m1 = true
        · simp only [hm, ↓reduceIte, List.mem_toFinset] at h
          exact mem_image_of_block hB h0 h5 witCheck_A sub_A (of_decide_eq_true hm) h
        · simp [hm] at h
      · by_cases hm : m2 = true
        · simp only [hm, ↓reduceIte, List.mem_toFinset] at h
          exact mem_image_of_block hB h0 h7 witCheck_B sub_B (of_decide_eq_true hm) h
        · simp [hm] at h
      · by_cases hm : m3 = true
        · simp only [hm, ↓reduceIte, List.mem_toFinset] at h
          exact mem_image_of_block hB h0 h11 witCheck_C sub_C (of_decide_eq_true hm) h
        · simp [hm] at h
  have hcard : B.ncard = (D m1 m2 m3).card := by
    rw [← Set.ncard_image_of_injective B Subtype.val_injective, hBD, Set.ncard_coe_finset]
  have hdvd : B.ncard ∣ 36 := card_X ▸ hB.ncard_dvd_card ⟨x0, h0⟩
  rw [hcard] at hdvd
  rcases D_card m1 m2 m3 hdvd with h | h
  · left
    exact B.ncard_le_one_iff_subsingleton.1 (by omega)
  · right
    exact B.eq_univ_iff_ncard.2 (by rw [hcard, h, card_X])

/-! ### The suborbit `7a` is exact -/

/-- The `S`-orbital of `(4, 5)`, row by row. -/
def Rrow : Array ℕ := #[ 0, 0, 0, 0, 296312085751747641376, 2495222891689115808410109952, 0, 604761520980607388354560, 0, 0, 154742506099622904775837696, 1211324472875607341924368, 0, 0, 0, 0, 5106502662053319542458025984, 0, 10880332430645295564455968, 0, 295726899489914748928, 9671407169688057763856528, 0, 0, 0, 0, 4953573877912336378720419872, 0, 0, 0, 0, 0, 0, 9671408867351603168936976, 0, 0, 2495222929155669424812851328, 0, 4961431563708571232155731104, 0, 0, 0, 0, 0, 2362922756790961831936, 0, 2476182310034671406414889088, 0, 154742545264121464253055008, 0, 2115620224857997703118864, 2485551487452660890893027328, 2361201537651973357568, 19947276077966060477745152, 5106502698945699373565083792, 2475880412918014752847888384, 0, 0, 0, 906696688568379604272160, 2477391235863293518246051840, 4952971444153384431571173376, 0, 0, 0, 302231470666255991833600, 0, 0, 19345174316286168780506112, 0, 0, 155044736403856797078651040, 0, 0, 0, 0, 0, 0, 4961431858846642448229206016, 154742504913012638705778688, 19342813116384933771805824, 0, 0, 19949675253292468232323072, 155044738671419475815038992, 0, 0, 2486760706685168942908964864, 0, 0, 0, 4952366981234851323983430672, 19342814886070888909766656, 0, 0, 0, 0, 0, 0, 0 ]

/-- The `S`-orbital of `(4, 5)`. -/
def R (p q : Fin 100) : Bool := (Rrow.getD p.val 0).testBit q.val

theorem R_c1 : ∀ p q, R (c1 p) (c1 q) = R p q := by
  decide +kernel

theorem R_c2 : ∀ p q, R (c2 p) (c2 q) = R p q := by
  decide +kernel

theorem R_S {g : Perm (Fin 100)} (hg : g ∈ S) (p q : Fin 100) : R (g p) (g q) = R p q := by
  rw [← L_eq_S.1] at hg
  simpa only [Prod.smul_mk, Perm.smul_def] using
    TauCeti.apply_eq_of_mem_closure (f := fun x : Fin 100 × Fin 100 ↦ R x.1 x.2)
      (by rintro _ (rfl | rfl) ⟨x, y⟩ <;> simp only [Prod.smul_mk, Perm.smul_def, R_c1, R_c2])
      hg (p, q)

theorem R_row : ∀ q, R 4 q = true ↔ q ∈ wlA.map Prod.fst := by
  decide +kernel

/-- The point `5` of `X`. -/
def y7 : X := ⟨5, mem_X.2 (by decide)⟩

theorem image_orbit_y7 :
    Subtype.val '' orbit (stabilizer S x0) y7 = ((wlA.map Prod.fst).toFinset : Set (Fin 100)) := by
  ext p
  simp only [Set.mem_image, Finset.mem_coe, List.mem_toFinset]
  constructor
  · rintro ⟨_, ⟨g, rfl⟩, rfl⟩
    have h4 : ((g : S) : Perm (Fin 100)) 4 = 4 := mem_stabilizer_x0.1 g.2
    rw [← R_row]
    have := R_S (g : S).2 4 5
    rw [h4] at this
    rw [show (R 4 5 = true) by decide] at this
    exact this
  · intro hp
    exact ⟨_, mem_orbit_of_witCheck (r := 5) (mem_X.2 (by decide)) witCheck_A
      (mem_X.2 (sub_A p hp)) hp, rfl⟩

theorem card_orbit_y7 : Nat.card (orbit (stabilizer S x0) y7) = 7 := by
  rw [Nat.card_coe_set_eq, ← Set.ncard_image_of_injective _ Subtype.val_injective,
    image_orbit_y7, Set.ncard_coe_finset]
  decide +kernel

instance : IsQuasiPreprimitive (stabilizer S x0) (orbit (stabilizer S x0) y7) := by
  have : IsPreprimitive (stabilizer S x0) (orbit (stabilizer S x0) y7) :=
    IsPreprimitive.of_prime_card (by rw [card_orbit_y7]; norm_num)
  infer_instance

/-! ### Simplicity of `S` -/

theorem normalClosure_c1 : Subgroup.normalClosure ({⟨c1, c1_mem_S⟩} : Set S) = ⊤ := by
  set N := Subgroup.normalClosure ({⟨c1, c1_mem_S⟩} : Set S)
  have h1 : (⟨c1, c1_mem_S⟩ : S) ∈ N := Subgroup.subset_normalClosure rfl
  have h2 : (⟨c2, c2_mem_S⟩ : S) ∈ N := by
    have : (⟨c2, c2_mem_S⟩ : S) = ⟨w, w_mem_S⟩ * ⟨c1, c1_mem_S⟩ * (⟨w, w_mem_S⟩ : S)⁻¹ :=
      Subtype.ext c2_eq
    rw [this]
    exact Subgroup.normalClosure_normal.conj_mem _ h1 _
  have hLN : L ≤ N.map S.subtype := by
    refine (Subgroup.closure_le _).2 ?_
    rintro _ (rfl | rfl)
    · exact ⟨_, h1, rfl⟩
    · exact ⟨_, h2, rfl⟩
  refine eq_top_iff.2 fun g _ ↦ ?_
  obtain ⟨n, hn, hng⟩ := hLN (by rw [L_eq_S.1]; exact g.2)
  rwa [show n = g from Subtype.ext hng] at hn

/-- **The stabilizer of a point in `J₂` (`≅ U₃(3)`) is simple.** -/
theorem isSimpleGroup_S : IsSimpleGroup S :=
  isSimpleGroup_of_normalClosure_eq_top_of_prime_dvd_card_orbit_stabilizer x0 y7 (p := 7)
    (by norm_num) (by rw [card_orbit_y7]) (by rw [card_S]; norm_num)
    (fun N _ _ ↦ stabilizer_ne_bot_of_natCard_eq_36 card_X N x0) ⟨c1, c1_mem_S⟩
    (Subtype.ext c1_pow) normalClosure_c1

/-! ### The four subgroups -/

/-- The four points. -/
def pt : Fin 4 → Fin 100 := ![0, 38, 51, 97]

/-- The stabilizer of `pt i` in `J₂`. -/
def K (i : Fin 4) : Subgroup J2 := stabilizer J2 (pt i)

theorem map_stabilizer_zero : (stabilizer J2 (0 : Fin 100)).map J2.subtype = S := by
  ext g
  simp only [Subgroup.mem_map, mem_stabilizer_iff, mem_S, Subgroup.coe_subtype]
  constructor
  · rintro ⟨h, hh, rfl⟩
    exact ⟨h.2, hh⟩
  · rintro ⟨hg, h0⟩
    exact ⟨⟨g, hg⟩, h0, rfl⟩

theorem nonempty_K_equiv (i : Fin 4) : Nonempty (K i ≃* S) := by
  obtain ⟨g, hg⟩ := exists_smul_eq J2 (0 : Fin 100) (pt i)
  exact ⟨(stabilizerEquivStabilizer hg.symm).symm.trans
    ((Subgroup.equivMapOfInjective _ _ Subtype.val_injective).trans
      (MulEquiv.subgroupCongr map_stabilizer_zero))⟩

/-- **No quotient of `S` is witness-free simple.** Witness: `r = c1 c2`,
`t = c1² c2² c1⁻¹ c2`, `c = t u` with `u = c1 c2² c1⁻¹ c2 c1`. -/
theorem noWitnessFreeQuotient_S :
    ∀ (N : Subgroup S) [N.Normal], ¬ IsWitnessFreeSimple (S ⧸ N) :=
  haveI := isSimpleGroup_S
  noWitnessFreeQuotient_of_isSimpleGroup_of_mem
    (c := (c1 * c1 * c2 * c2 * c1⁻¹ * c2) * (c1 * c2 * c2 * c1⁻¹ * c2 * c1))
    (t := c1 * c1 * c2 * c2 * c1⁻¹ * c2) (r := c1 * c2)
    (by repeat (first | with_reducible apply Subgroup.mul_mem
                      | with_reducible apply Subgroup.inv_mem
                      | with_reducible exact c1_mem_S | with_reducible exact c2_mem_S))
    (by repeat (first | with_reducible apply Subgroup.mul_mem
                      | with_reducible apply Subgroup.inv_mem
                      | with_reducible exact c1_mem_S | with_reducible exact c2_mem_S))
    (mul_mem c1_mem_S c2_mem_S)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel)

theorem noWitnessFreeQuotient_K (i : Fin 4) :
    ∀ (N : Subgroup (K i)) [N.Normal], ¬ IsWitnessFreeSimple (K i ⧸ N) := by
  obtain ⟨e⟩ := nonempty_K_equiv i
  exact noWitnessFreeQuotient_of_mulEquiv e.symm noWitnessFreeQuotient_S

theorem a_moves : ∀ i : Fin 4, J2.a (pt i) ≠ pt i := by
  decide +kernel

theorem K_ne_top (i : Fin 4) : K i ≠ ⊤ := by
  intro h
  have : (⟨J2.a, J2.a_mem⟩ : J2) ∈ K i := h ▸ Subgroup.mem_top _
  exact a_moves i (mem_stabilizer_iff.1 this)

/-- The join of the triple intersections, inside `Perm (Fin 100)`. -/
def Sp : Subgroup (Perm (Fin 100)) := (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map J2.subtype

theorem mem_Sp {h : Perm (Fin 100)} (hJ : h ∈ J2) (i : Fin 4)
    (hfix : ∀ j, j ≠ i → h (pt j) = pt j) : h ∈ Sp :=
  ⟨⟨h, hJ⟩, Subgroup.mem_iSup_of_mem i (Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2
    fun hji ↦ mem_stabilizer_iff.2 (hfix j hji)), rfl⟩

/-- An element of `J₂` fixing `pt 1, pt 2, pt 3`. -/
def h1 : Perm (Fin 100) :=
  let f (i : Fin 100) : Fin 100 := (#[
    #[ 20, 76, 47, 91, 72, 81, 53, 27, 58, 64, 77, 98, 52, 78, 99, 12, 46, 43, 18, 1 ],
    #[ 83, 68, 92, 23, 30, 57, 41, 45, 89, 28, 90, 62, 4, 33, 8, 65, 67, 49, 38, 9 ],
    #[ 11, 66, 3, 86, 31, 7, 88, 56, 73, 55, 85, 51, 15, 75, 35, 37, 2, 93, 34, 13 ],
    #[ 10, 82, 44, 21, 39, 54, 26, 95, 63, 69, 70, 61, 32, 87, 22, 6, 19, 60, 59, 50 ],
    #[ 14, 84, 71, 0, 5, 79, 17, 48, 16, 29, 24, 42, 74, 25, 94, 36, 96, 97, 40, 80 ]] :
      Array (Array (Fin 100))) |>.getD (i.val / 20) #[] |>.getD (i.val % 20) 0
  let g (i : Fin 100) : Fin 100 := (#[
    #[ 83, 19, 56, 42, 32, 84, 75, 45, 34, 39, 60, 40, 15, 59, 80, 52, 88, 86, 18, 76 ],
    #[ 0, 63, 74, 23, 90, 93, 66, 7, 29, 89, 24, 44, 72, 33, 58, 54, 95, 55, 38, 64 ],
    #[ 98, 26, 91, 17, 62, 27, 16, 2, 87, 37, 79, 51, 12, 6, 65, 49, 47, 25, 8, 78 ],
    #[ 77, 71, 31, 68, 9, 35, 41, 36, 21, 69, 70, 82, 4, 48, 92, 53, 1, 10, 13, 85 ],
    #[ 99, 5, 61, 20, 81, 50, 43, 73, 46, 28, 30, 3, 22, 57, 94, 67, 96, 97, 11, 14 ]] :
      Array (Array (Fin 100))) |>.getD (i.val / 20) #[] |>.getD (i.val % 20) 0
  { toFun := f
    invFun := g
    left_inv := by decide +kernel
    right_inv := by decide +kernel }

/-- An element of `J₂` fixing `pt 0, pt 2, pt 3`. -/
def h2 : Perm (Fin 100) :=
  let f (i : Fin 100) : Fin 100 := (#[
    #[ 0, 74, 56, 1, 80, 84, 70, 46, 62, 81, 21, 26, 73, 67, 32, 57, 44, 27, 53, 22 ],
    #[ 4, 18, 19, 88, 24, 95, 83, 94, 85, 14, 49, 17, 35, 60, 96, 29, 48, 90, 68, 64 ],
    #[ 28, 40, 76, 23, 38, 58, 33, 93, 36, 37, 50, 51, 78, 10, 11, 55, 12, 25, 6, 5 ],
    #[ 7, 91, 77, 34, 13, 65, 99, 39, 16, 8, 45, 92, 66, 2, 82, 43, 42, 69, 52, 20 ],
    #[ 79, 47, 3, 54, 87, 41, 63, 59, 75, 89, 30, 61, 71, 9, 31, 15, 86, 97, 72, 98 ]] :
      Array (Array (Fin 100))) |>.getD (i.val / 20) #[] |>.getD (i.val % 20) 0
  let g (i : Fin 100) : Fin 100 := (#[
    #[ 0, 3, 73, 82, 20, 59, 58, 60, 69, 93, 53, 54, 56, 64, 29, 95, 68, 31, 21, 22 ],
    #[ 79, 10, 19, 43, 24, 57, 11, 17, 40, 35, 90, 94, 14, 46, 63, 32, 48, 49, 44, 67 ],
    #[ 41, 85, 76, 75, 16, 70, 7, 81, 36, 30, 50, 51, 78, 18, 83, 55, 2, 15, 45, 87 ],
    #[ 33, 91, 8, 86, 39, 65, 72, 13, 38, 77, 6, 92, 98, 12, 1, 88, 42, 62, 52, 80 ],
    #[ 4, 9, 74, 26, 5, 28, 96, 84, 23, 89, 37, 61, 71, 47, 27, 25, 34, 97, 99, 66 ]] :
      Array (Array (Fin 100))) |>.getD (i.val / 20) #[] |>.getD (i.val % 20) 0
  { toFun := f
    invFun := g
    left_inv := by decide +kernel
    right_inv := by decide +kernel }

/-- An element of `J₂` fixing `pt 0, pt 1, pt 3`. -/
def h3 : Perm (Fin 100) :=
  let f (i : Fin 100) : Fin 100 := (#[
    #[ 0, 76, 47, 2, 16, 92, 27, 53, 58, 74, 10, 55, 64, 95, 70, 39, 18, 85, 54, 82 ],
    #[ 60, 46, 81, 62, 96, 56, 26, 77, 32, 94, 14, 35, 23, 80, 34, 69, 87, 75, 38, 22 ],
    #[ 45, 66, 73, 6, 51, 37, 44, 67, 78, 98, 83, 21, 84, 50, 4, 20, 19, 93, 41, 91 ],
    #[ 11, 48, 28, 24, 12, 68, 8, 3, 33, 90, 72, 61, 30, 57, 9, 40, 13, 43, 71, 79 ],
    #[ 65, 15, 25, 7, 52, 49, 86, 36, 99, 63, 31, 59, 5, 42, 88, 1, 89, 97, 17, 29 ]] :
      Array (Array (Fin 100))) |>.getD (i.val / 20) #[] |>.getD (i.val % 20) 0
  let g (i : Fin 100) : Fin 100 := (#[
    #[ 0, 95, 3, 67, 54, 92, 43, 83, 66, 74, 10, 60, 64, 76, 30, 81, 4, 98, 16, 56 ],
    #[ 55, 51, 39, 32, 63, 82, 26, 6, 62, 99, 72, 90, 28, 68, 34, 31, 87, 45, 38, 15 ],
    #[ 75, 58, 93, 77, 46, 40, 21, 2, 61, 85, 53, 44, 84, 7, 18, 11, 25, 73, 8, 91 ],
    #[ 20, 71, 23, 89, 12, 80, 41, 47, 65, 35, 14, 78, 70, 42, 9, 37, 1, 27, 48, 79 ],
    #[ 33, 22, 19, 50, 52, 17, 86, 36, 94, 96, 69, 59, 5, 57, 29, 13, 24, 97, 49, 88 ]] :
      Array (Array (Fin 100))) |>.getD (i.val / 20) #[] |>.getD (i.val % 20) 0
  { toFun := f
    invFun := g
    left_inv := by decide +kernel
    right_inv := by decide +kernel }

/-- An element of `J₂` fixing `pt 0, pt 1, pt 2`. -/
def h4 : Perm (Fin 100) :=
  let f (i : Fin 100) : Fin 100 := (#[
    #[ 0, 1, 69, 19, 65, 10, 39, 7, 57, 86, 5, 11, 17, 88, 72, 15, 78, 12, 68, 3 ],
    #[ 20, 36, 40, 95, 25, 24, 91, 81, 99, 29, 97, 63, 76, 48, 70, 41, 21, 37, 38, 6 ],
    #[ 22, 35, 82, 45, 87, 43, 46, 58, 33, 64, 83, 51, 60, 53, 54, 84, 90, 8, 47, 59 ],
    #[ 52, 61, 94, 31, 49, 4, 89, 73, 18, 2, 34, 80, 14, 67, 74, 77, 32, 75, 16, 79 ],
    #[ 71, 27, 42, 50, 55, 85, 9, 44, 13, 66, 56, 26, 92, 96, 62, 23, 93, 30, 98, 28 ]] :
      Array (Array (Fin 100))) |>.getD (i.val / 20) #[] |>.getD (i.val % 20) 0
  let g (i : Fin 100) : Fin 100 := (#[
    #[ 0, 1, 69, 19, 65, 10, 39, 7, 57, 86, 5, 11, 17, 88, 72, 15, 78, 12, 68, 3 ],
    #[ 20, 36, 40, 95, 25, 24, 91, 81, 99, 29, 97, 63, 76, 48, 70, 41, 21, 37, 38, 6 ],
    #[ 22, 35, 82, 45, 87, 43, 46, 58, 33, 64, 83, 51, 60, 53, 54, 84, 90, 8, 47, 59 ],
    #[ 52, 61, 94, 31, 49, 4, 89, 73, 18, 2, 34, 80, 14, 67, 74, 77, 32, 75, 16, 79 ],
    #[ 71, 27, 42, 50, 55, 85, 9, 44, 13, 66, 56, 26, 92, 96, 62, 23, 93, 30, 98, 28 ]] :
      Array (Array (Fin 100))) |>.getD (i.val / 20) #[] |>.getD (i.val % 20) 0
  { toFun := f
    invFun := g
    left_inv := by decide +kernel
    right_inv := by decide +kernel }

theorem h1_eq : h1 = wordProd abL [ 0, 3, 0, 3, 0, 1, 0, 1, 0, 3, 0, 1, 0, 3, 0, 1, 0, 1, 0, 3, 0, 3 ] := by
  decide +kernel

theorem h2_eq : h2 = wordProd abL [ 0, 3, 0, 1, 0, 3, 0, 1, 0, 1, 0, 3, 0, 3, 0, 1, 0, 1, 0, 3, 0, 1, 0, 3, 0, 3, 0, 1, 0, 1, 0, 3, 0, 1, 0, 3, 0, 1, 0, 1, 0, 3 ] := by
  decide +kernel

theorem h3_eq : h3 = wordProd abL [ 0, 3, 0, 1, 0, 3, 0, 1, 0, 3, 0, 1, 0, 3, 0, 1, 0, 3, 0, 3, 0, 1, 0, 3, 0, 1, 0, 3, 0, 3, 0, 1, 0, 1, 0, 3, 0, 1, 0, 3, 0, 1, 0, 3, 0, 3, 0 ] := by
  decide +kernel

theorem h4_eq : h4 = wordProd abL [ 0, 1, 0, 3, 0, 3, 0, 1, 0, 1, 0, 3, 0, 1, 0, 3, 0, 3, 0, 1, 0, 3, 0, 1, 0, 3, 0, 1, 0, 1, 0, 3, 0, 1, 0, 3, 0, 1, 0, 3, 0, 3, 0, 1, 0, 1, 0, 3, 0, 3, 0, 3 ] := by
  decide +kernel

theorem h1_fix : ∀ j : Fin 4, j ≠ 0 → h1 (pt j) = pt j := by decide +kernel

theorem h2_fix : ∀ j : Fin 4, j ≠ 1 → h2 (pt j) = pt j := by decide +kernel

theorem h3_fix : ∀ j : Fin 4, j ≠ 2 → h3 (pt j) = pt j := by decide +kernel

theorem h4_fix : ∀ j : Fin 4, j ≠ 3 → h4 (pt j) = pt j := by decide +kernel

/-- The letters `h1, …, h4, h1⁻¹, …, h4⁻¹`. -/
def hL : Fin 8 → Perm (Fin 100) := ![h1, h2, h3, h4, h1⁻¹, h2⁻¹, h3⁻¹, h4⁻¹]

theorem hL_mem (i : Fin 8) : hL i ∈ Sp := by
  have m1 : h1 ∈ Sp := mem_Sp (h1_eq ▸ wordProd_mem abL_mem _) 0 h1_fix
  have m2 : h2 ∈ Sp := mem_Sp (h2_eq ▸ wordProd_mem abL_mem _) 1 h2_fix
  have m3 : h3 ∈ Sp := mem_Sp (h3_eq ▸ wordProd_mem abL_mem _) 2 h3_fix
  have m4 : h4 ∈ Sp := mem_Sp (h4_eq ▸ wordProd_mem abL_mem _) 3 h4_fix
  fin_cases i
  exacts [m1, m2, m3, m4, inv_mem m1, inv_mem m2, inv_mem m3, inv_mem m4]

theorem a_eq_h : J2.a = wordProd hL [ 3, 1, 2, 3, 2, 1, 2, 0 ] := by
  decide +kernel

theorem b_eq_h : J2.b = wordProd hL [ 4, 3, 5, 6, 1, 0 ] := by
  decide +kernel

/-- **The triple intersections generate `J₂`.** -/
theorem generate : (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j) = ⊤ := by
  have hle : J2 ≤ Sp := by
    refine J2_def.le.trans ((Subgroup.closure_le _).2 ?_)
    rintro _ (rfl | rfl)
    · rw [SetLike.mem_coe, a_eq_h]
      exact wordProd_mem hL_mem _
    · rw [SetLike.mem_coe, b_eq_h]
      exact wordProd_mem hL_mem _
  refine eq_top_iff.2 fun x _ ↦ ?_
  obtain ⟨s, hs, hsx⟩ := hle x.2
  rwa [show s = x from Subtype.ext hsx] at hs

/-- **`J₂` carries a four-subgroup family** ([AS, (6.12)]): its point stabilizers at
`0, 38, 51, 97` in TauCeti's `100`-point ATLAS model, each simple of order `6048`. -/
noncomputable def fourSubgroupData : FourSubgroupData J2 where
  K := K
  ne_top := K_ne_top
  noWitnessFreeQuotient := noWitnessFreeQuotient_K
  generate := generate

end CDCompact.J2100
