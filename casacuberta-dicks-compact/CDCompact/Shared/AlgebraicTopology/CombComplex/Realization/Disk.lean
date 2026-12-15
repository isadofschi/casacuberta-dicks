/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Triangulation
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Cells

/-!
# Subdivided edges and disks as chains of `K.tri`

* `phiE e`: the subdivided edge `⟨src, e₀⟩ + ⟨e₀, e₁⟩ + ⟨e₁, tgt⟩`, with `∂ = [tgt] - [src]`
  (`boundary_phiE`).
* `disk σ`: the fundamental chain of the triangulated disk of `σ`, with
  `∂ (disk σ) = phi1 (walkChain (walk σ))` (`boundary_disk`).
-/

open Finsupp TauCeti CDCompact.Comb.Realization

noncomputable section

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

open TV

local notation "C1" => OrderedSimplicialChain K.tri ℤ 1
local notation "C2" => OrderedSimplicialChain K.tri ℤ 2

/-! ### Faces and distinctness -/

lemma mem_tri_of_gen {t : Finset K.TV} (ht : t ∈ K.Gen) (hne : t.Nonempty) : t ∈ K.tri :=
  ⟨hne, t, ht, subset_rfl⟩

lemma ne_of_key_ne {a b : K.TV} (h : key a ≠ key b) : a ≠ b := fun e => h (e ▸ rfl)

lemma key_ctr (σ : K.F) : key (ctr σ : K.TV) = (3, 0) := rfl
lemma key_v (x : K.V) : key (v x : K.TV) = (0, 0) := rfl

lemma ctr_ne_rv (σ : K.F) (j : ℕ) : (ctr σ : K.TV) ≠ K.rv σ j :=
  K.ne_of_key_ne (by rw [key_rv, key_ctr]; simp)

lemma rv_ne_bpt (σ : K.F) (j j' : ℕ) : K.rv σ j ≠ K.bpt σ j' :=
  K.ne_of_key_ne fun h => by
    have := K.key_fst_bpt_le σ j'; rw [← h, key_rv] at this; omega

lemma rv_ne_v (σ : K.F) (j : ℕ) (x : K.V) : K.rv σ j ≠ v x :=
  K.ne_of_key_ne (by rw [key_rv, key_v]; simp)

lemma rv_ne_rv_succ (σ : K.F) (k : ℕ) : K.rv σ k ≠ K.rv σ (k + 1) :=
  K.ne_of_key_ne (K.rv_key_ne σ k)

lemma diskGen_mem {σ : K.F} {k : ℕ} (hk : k < K.nr σ) {t : Finset K.TV}
    (ht : t ∈ K.diskGen σ k) : t ∈ K.tri := by
  refine K.mem_tri_of_gen (Or.inr (Or.inr ⟨σ, k, hk, ht⟩)) ?_
  unfold diskGen at ht
  split_ifs at ht <;> simp only [List.mem_cons, List.not_mem_nil, or_false] at ht <;>
    rcases ht with rfl | rfl | rfl <;> simp

lemma edgeGen_mem {e : K.E} {t : Finset K.TV} (ht : t ∈ K.edgeGen e) : t ∈ K.tri := by
  refine K.mem_tri_of_gen (Or.inr (Or.inl ⟨e, ht⟩)) ?_
  simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl <;> simp

lemma IsSeg.mem {a b : K.TV} (h : K.IsSeg a b) : ({a, b} : Finset K.TV) ∈ K.tri := by
  obtain ⟨e, he⟩ := h; exact K.edgeGen_mem he

lemma IsSeg.ne {a b : K.TV} (h : K.IsSeg a b) : a ≠ b := K.ne_of_key_ne h.key_ne

/-! ### Subdivided edges -/

/-- The subdivided edge `e` as a `1`-chain. -/
def phiE (e : K.E) : C1 :=
  os1 K.tri (v (K.src e)) (ep e 0) + os1 K.tri (ep e 0) (ep e 1) +
    os1 K.tri (ep e 1) (v (K.tgt e))

/-- The subdivision chain map on `1`-chains. -/
def phi1 : (K.E →₀ ℤ) →ₗ[ℤ] C1 := linearCombination ℤ K.phiE

/-- The subdivision chain map on `0`-chains. -/
def phi0 : (K.V →₀ ℤ) →ₗ[ℤ] OrderedSimplicialChain K.tri ℤ 0 :=
  linearCombination ℤ fun x => os0 K.tri (v x)

lemma boundary_phiE (e : K.E) :
    OrderedSimplicialChain.boundary ℤ 0 (K.phiE e) =
      os0 K.tri (v (K.tgt e)) - os0 K.tri (v (K.src e)) := by
  have h1 := K.isSeg_src e
  have h2 := K.isSeg_mid e
  have h3 := K.isSeg_tgt e
  rw [phiE, map_add, map_add, boundary_os1 h1.mem h1.ne, boundary_os1 h2.mem h2.ne,
    boundary_os1 h3.mem h3.ne]
  abel

/-! ### Sums of consecutive pairs -/

/-- `Σ ⟨l[i], l[i+1]⟩`. -/
def pairSum : List K.TV → C1
  | a :: b :: l => os1 K.tri a b + pairSum (b :: l)
  | _ => 0

lemma pairSum_eq_sum (d : K.TV) : ∀ (l : List K.TV),
    K.pairSum l = ∑ i ∈ Finset.range (l.length - 1), os1 K.tri (l.getD i d) (l.getD (i + 1) d)
  | [] => by simp [pairSum]
  | [a] => by simp [pairSum]
  | a :: b :: l => by
    rw [pairSum, pairSum_eq_sum d (b :: l)]
    simp only [List.length_cons, Nat.add_sub_cancel]
    rw [Finset.sum_range_succ', add_comm]
    congr 1

lemma stepPts_eq_cons (p : K.E × Bool) :
    K.stepPts p = v (stStart K.src K.tgt p) :: (K.stepPts p).tail := by
  rcases p with ⟨e, b⟩; cases b <;> rfl

lemma flatMap_append_eq_cons : ∀ (x : K.V) (l : List (K.E × Bool)), IsWalk K.src K.tgt x l →
    ∃ rest, l.flatMap K.stepPts ++ [v (walkEnd K.src K.tgt x l)] = v x :: rest
  | x, [], _ => ⟨[], by simp [walkEnd]⟩
  | x, p :: l, hw => ⟨(K.stepPts p).tail ++ (l.flatMap K.stepPts ++ [v (walkEnd K.src K.tgt x (p :: l))]),
      by rw [List.flatMap_cons, List.append_assoc, K.stepPts_eq_cons p, hw.1]; rfl⟩

lemma phi1_single (e : K.E) (c : ℤ) : K.phi1 (single e c) = c • K.phiE e := by
  rw [phi1, linearCombination_single]

/-- **The boundary walk of a 2-cell is the subdivided walk chain.** -/
lemma pairSum_walk : ∀ (x : K.V) (l : List (K.E × Bool)), IsWalk K.src K.tgt x l →
    K.pairSum (l.flatMap K.stepPts ++ [v (walkEnd K.src K.tgt x l)]) = K.phi1 (walkChain l)
  | x, [], _ => by simp [pairSum, walkChain, walkEnd]
  | x, p :: l, hw => by
    obtain ⟨rest, hrest⟩ := K.flatMap_append_eq_cons _ l hw.2
    have ih := pairSum_walk _ l hw.2
    rw [hrest] at ih
    rw [List.flatMap_cons, List.append_assoc, walkEnd, hrest, walkChain, map_add]
    rcases p with ⟨e, b⟩
    cases b
    · simp only [stepPts, stEnd, Bool.false_eq_true, ↓reduceIte, List.cons_append,
        List.nil_append, pairSum, map_neg, phi1_single, one_smul, phiE] at ih ⊢
      rw [ih, os1_swap (K := K.tri) (v (K.src e)), os1_swap (K := K.tri) (ep e 0),
        os1_swap (K := K.tri) (ep e 1)]
      abel
    · simp only [stepPts, stEnd, ↓reduceIte, List.cons_append, List.nil_append, pairSum,
        phi1_single, one_smul, phiE] at ih ⊢
      rw [ih]
      abel

/-! ### The disk of a 2-cell -/

/-- The fan triangle `⟨c, r_k, r_{k+1}⟩`. -/
def tri1 (σ : K.F) (k : ℕ) : C2 := os2 K.tri (ctr σ) (K.rv σ k) (K.rv σ (k + 1))
/-- The collar triangle `⟨r_k, r_{k+1}, b_{k+1}⟩` (or `⟨r_k, r_{k+1}, base⟩` for an empty walk). -/
def tri2 (σ : K.F) (k : ℕ) : C2 :=
  if (K.walk σ).length = 0 then os2 K.tri (K.rv σ k) (K.rv σ (k + 1)) (v (K.base σ))
  else os2 K.tri (K.rv σ k) (K.rv σ (k + 1)) (K.bpt σ (k + 1))
/-- The collar triangle `⟨r_k, b_k, b_{k+1}⟩` (`0` for an empty walk). -/
def tri3 (σ : K.F) (k : ℕ) : C2 :=
  if (K.walk σ).length = 0 then 0 else os2 K.tri (K.rv σ k) (K.bpt σ k) (K.bpt σ (k + 1))

/-- **The fundamental chain of the disk of `σ`.** -/
def disk (σ : K.F) : C2 := ∑ k ∈ Finset.range (K.nr σ), (K.tri1 σ k - K.tri2 σ k + K.tri3 σ k)

lemma rv_nr (σ : K.F) : K.rv σ (K.nr σ) = K.rv σ 0 := by simp [rv]

lemma bpt_nr (σ : K.F) (h : (K.walk σ).length ≠ 0) : K.bpt σ (K.nr σ) = K.bpt σ 0 := by
  simp [bpt, ← K.length_bnd_of_ne σ h]

lemma diskGen_of_ne {σ : K.F} (h : (K.walk σ).length ≠ 0) (k : ℕ) :
    K.diskGen σ k = [{ctr σ, K.rv σ k, K.rv σ (k + 1)},
      {K.rv σ k, K.rv σ (k + 1), K.bpt σ (k + 1)}, {K.rv σ k, K.bpt σ k, K.bpt σ (k + 1)}] := by
  simp [diskGen, h]

lemma diskGen_of_eq {σ : K.F} (h : (K.walk σ).length = 0) (k : ℕ) :
    K.diskGen σ k = [{ctr σ, K.rv σ k, K.rv σ (k + 1)},
      {K.rv σ k, K.rv σ (k + 1), v (K.base σ)}] := by
  simp [diskGen, h]

lemma boundary_tri1 (σ : K.F) {k : ℕ} (hk : k < K.nr σ) :
    OrderedSimplicialChain.boundary ℤ 1 (K.tri1 σ k) =
      os1 K.tri (K.rv σ k) (K.rv σ (k + 1)) - os1 K.tri (ctr σ) (K.rv σ (k + 1)) +
        os1 K.tri (ctr σ) (K.rv σ k) := by
  have hm : ({ctr σ, K.rv σ k, K.rv σ (k + 1)} : Finset K.TV) ∈ K.tri :=
    K.diskGen_mem hk (by unfold diskGen; split_ifs <;> simp)
  exact boundary_os2 hm (K.ctr_ne_rv σ k) (K.ctr_ne_rv σ (k + 1)) (K.rv_ne_rv_succ σ k)

lemma sum_tele {M : Type*} [AddCommGroup M] (f : ℕ → M) (n : ℕ) (h : f n = f 0) :
    ∑ k ∈ Finset.range n, (f k - f (k + 1)) = 0 := by
  rw [Finset.sum_range_sub', h, sub_self]

/-- `Σ_{k<n} ⟨b_k, b_{k+1}⟩` is the subdivided walk chain. -/
lemma sum_bpt (σ : K.F) (h : (K.walk σ).length ≠ 0) :
    ∑ k ∈ Finset.range (K.nr σ), os1 K.tri (K.bpt σ k) (K.bpt σ (k + 1)) =
      K.phi1 (walkChain (K.walk σ)) := by
  have hpw : K.pairSum (K.bnd σ ++ [v (K.base σ)]) = K.phi1 (walkChain (K.walk σ)) := by
    have := K.pairSum_walk _ _ (K.isWalk σ)
    rw [K.closed σ] at this; exact this
  rw [← hpw, K.pairSum_eq_sum (v (K.base σ))]
  have hlen : (K.bnd σ).length = K.nr σ := K.length_bnd_of_ne σ h
  have hn : 0 < K.nr σ := by have := K.three_le_nr σ; omega
  have hhead : (K.bnd σ).head? = some (v (K.base σ)) :=
    (K.isChain_bnd σ (by simpa using h)).2
  have hL : ∀ j ≤ K.nr σ, (K.bnd σ ++ [v (K.base σ)]).getD j (v (K.base σ)) = K.bpt σ j := by
    intro j hj
    rcases lt_or_eq_of_le hj with hj | rfl
    · rw [bpt, List.getD_append _ _ _ _ (by omega), Nat.mod_eq_of_lt (by omega)]
    · rw [K.bpt_nr σ h, bpt, Nat.zero_mod, List.getD_append_right _ _ _ _ (by omega), hlen,
        Nat.sub_self]
      simp only [List.getD_cons_zero]
      rw [List.getD_eq_getElem?_getD, ← List.head?_eq_getElem?, hhead, Option.getD_some]
  simp only [List.length_append, List.length_singleton, Nat.add_sub_cancel, hlen]
  exact Finset.sum_congr rfl fun j hj => by
    rw [hL j (by simp at hj; omega), hL (j + 1) (by simp at hj; omega)]

/-- **`∂ (disk σ)` is the subdivided boundary walk.** -/
theorem boundary_disk (σ : K.F) :
    OrderedSimplicialChain.boundary ℤ 1 (K.disk σ) = K.phi1 (walkChain (K.walk σ)) := by
  rw [disk, map_sum]
  by_cases h : (K.walk σ).length = 0
  · have hw : K.walk σ = [] := List.eq_nil_of_length_eq_zero h
    have hterm : ∀ k ∈ Finset.range (K.nr σ),
        OrderedSimplicialChain.boundary ℤ 1 (K.tri1 σ k - K.tri2 σ k + K.tri3 σ k) =
          (os1 K.tri (ctr σ) (K.rv σ k) + os1 K.tri (K.rv σ k) (v (K.base σ))) -
            (os1 K.tri (ctr σ) (K.rv σ (k + 1)) + os1 K.tri (K.rv σ (k + 1)) (v (K.base σ))) := by
      intro k hk
      have hk' := Finset.mem_range.mp hk
      have hm : ({K.rv σ k, K.rv σ (k + 1), v (K.base σ)} : Finset K.TV) ∈ K.tri :=
        K.diskGen_mem hk' (by rw [K.diskGen_of_eq h]; simp)
      simp only [tri2, tri3, h, ↓reduceIte, add_zero]
      rw [map_sub, K.boundary_tri1 σ hk',
        boundary_os2 hm (K.rv_ne_rv_succ σ k) (K.rv_ne_v σ k _) (K.rv_ne_v σ (k + 1) _)]
      abel
    rw [Finset.sum_congr rfl hterm, sum_tele _ _ (by rw [K.rv_nr]), hw, walkChain, map_zero]
  · have hterm : ∀ k ∈ Finset.range (K.nr σ),
        OrderedSimplicialChain.boundary ℤ 1 (K.tri1 σ k - K.tri2 σ k + K.tri3 σ k) =
          ((os1 K.tri (ctr σ) (K.rv σ k) + os1 K.tri (K.rv σ k) (K.bpt σ k)) -
            (os1 K.tri (ctr σ) (K.rv σ (k + 1)) + os1 K.tri (K.rv σ (k + 1)) (K.bpt σ (k + 1)))) +
          os1 K.tri (K.bpt σ k) (K.bpt σ (k + 1)) := by
      intro k hk
      have hk' := Finset.mem_range.mp hk
      have hm2 : ({K.rv σ k, K.rv σ (k + 1), K.bpt σ (k + 1)} : Finset K.TV) ∈ K.tri :=
        K.diskGen_mem hk' (by rw [K.diskGen_of_ne h]; simp)
      have hm3 : ({K.rv σ k, K.bpt σ k, K.bpt σ (k + 1)} : Finset K.TV) ∈ K.tri :=
        K.diskGen_mem hk' (by rw [K.diskGen_of_ne h]; simp)
      simp only [tri2, tri3, h, ↓reduceIte]
      rw [map_add, map_sub, K.boundary_tri1 σ hk',
        boundary_os2 hm2 (K.rv_ne_rv_succ σ k) (K.rv_ne_bpt σ k _) (K.rv_ne_bpt σ (k + 1) _),
        boundary_os2 hm3 (K.rv_ne_bpt σ k _) (K.rv_ne_bpt σ k _)
          (K.isSeg_bpt σ (by simpa using h) k).ne]
      abel
    rw [Finset.sum_congr rfl hterm, Finset.sum_add_distrib,
      sum_tele _ _ (by rw [K.rv_nr, K.bpt_nr σ h]), zero_add, K.sum_bpt σ h]

end CDCompact.Comb.CombComplex
