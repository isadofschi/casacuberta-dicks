/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Compare
import CDCompact.Shared.AlgebraicTopology.CombComplex.Ops

/-!
# Fixed parts of `K` as cells of `N`

* `fixColl H`: the `H`-fixed cells of `K`, a closed sub-collection.
* `kmap`: `K.perm` as a cellular subcomplex of `N`; `fixExact_iff_KK`: exactness of the `H`-fixed
  part of `K.perm` is `ExactOn` of `KK (fixColl H)`.
-/

open Finsupp TauCeti CDCompact.Comb.Realization

noncomputable section

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

open TV

lemma eq_of_map_eq_self {α : Type*} {f : α → α} : ∀ {l : List α}, l.map f = l → ∀ x ∈ l, f x = x
  | [], _, x, hx => absurd hx (List.not_mem_nil)
  | a :: l, h, x, hx => by
    simp only [List.map_cons, List.cons.injEq] at h
    rcases List.mem_cons.mp hx with rfl | hx
    · exact h.1
    · exact eq_of_map_eq_self h.2 x hx

/-- The cells of `K` fixed by every element of `H`. -/
def fixColl (H : Set G) : K.Coll where
  V' := {x | ∀ h ∈ H, h • x = x}
  E' := {e | ∀ h ∈ H, h • e = e}
  F' := {σ | ∀ h ∈ H, h • σ = σ}
  src_mem e he h hh := by rw [← K.smul_src, he h hh]
  tgt_mem e he h hh := by rw [← K.smul_tgt, he h hh]
  walk_mem σ hσ p hp h hh := by
    have hw : (K.walk σ).map (fun p => (h • p.1, p.2)) = K.walk σ := by
      rw [← K.smul_walk, hσ h hh]
    have := eq_of_map_eq_self hw p hp
    exact congrArg Prod.fst this
  base_mem σ hσ h hh := by rw [← K.smul_base, hσ h hh]

/-! ### `K.perm` inside `N` -/

/-- The cells of `K.perm` as cells of `N`. -/
def kmap : ∀ n, K.S n → K.NA n
  | 0, c => c
  | 1, c => c
  | 2, x => vc (v x)
  | 3, e => Sum.inr e
  | 4, σ => Sum.inr (Sum.inr σ)
  | _ + 5, c => PEmpty.elim c

lemma kmap_injective : ∀ n, Function.Injective (K.kmap n)
  | 0 => fun _ _ h => h
  | 1 => fun _ _ h => h
  | 2 => fun _ _ h => by simpa [kmap] using vc_inj h
  | 3 => fun _ _ h => by simpa [kmap] using h
  | 4 => fun _ _ h => by simpa [kmap] using h
  | _ + 5 => fun c => PEmpty.elim c

lemma kmap_comm : ∀ n x, K.nd n (mapDomain (K.kmap (n + 1)) x) = mapDomain (K.kmap n) (K.d n x)
  | 0, _ => by simp [nd]
  | 1, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [mapDomain_add, map_add, hx, hy, map_add, mapDomain_add]
    | single v c =>
      rw [mapDomain_single, d_one_apply]
      simp [nd, kmap, CDCompact.Tree.aug]
  | 2, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [mapDomain_add, map_add, hx, hy, map_add, mapDomain_add]
    | single e c =>
      rw [mapDomain_single, ← smul_single_one, map_smul, nd2_single]
      change c • K.nd2 (Sum.inr e) = mapDomain (K.kmap 2) (CDCompact.Tree.bd K.src K.tgt (single e c))
      rw [CDCompact.Tree.bd_single, nd2, mapDomain_smul, mapDomain_sub, mapDomain_single,
        mapDomain_single]
      rfl
  | 3, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [mapDomain_add, map_add, hx, hy, map_add, mapDomain_add]
    | single σ c =>
      rw [mapDomain_single, ← smul_single_one, map_smul, nd3_single, d_three_single]
      change c • inrC (walkChain (K.walk σ)) = _
      rw [mapDomain_smul]
      rfl
  | 4, x => by
    have : x = 0 := Subsingleton.elim _ _
    subst this; simp
  | _ + 5, x => by
    have : x = 0 := Subsingleton.elim _ _
    subst this; simp

lemma kmap_image (H : Set G) : ∀ n,
    K.kmap n '' (K.perm.FixOf H n) = KK (K.fixColl H) n
  | 0 => by ext c; exact c.elim
  | 1 => by
    ext c
    simp only [KK, Set.mem_univ, iff_true]
    exact ⟨c, fun _ _ => rfl, rfl⟩
  | 2 => by
    ext c
    simp only [Set.mem_image, KK, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨x, hx, rfl⟩; exact ⟨x, hx, rfl⟩
    · rintro ⟨x, hx, rfl⟩; exact ⟨x, hx, rfl⟩
  | 3 => by
    ext c
    simp only [Set.mem_image, KK, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨e, he, rfl⟩; exact ⟨e, he, rfl⟩
    · rintro ⟨e, he, rfl⟩; exact ⟨e, he, rfl⟩
  | 4 => by
    ext c
    simp only [Set.mem_image, KK, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨σ, hσ, rfl⟩; exact ⟨σ, hσ, rfl⟩
    · rintro ⟨σ, hσ, rfl⟩; exact ⟨σ, hσ, rfl⟩
  | 5 => by ext c; simp only [Set.mem_image, KK]; exact ⟨fun ⟨x, _, _⟩ => x.elim, False.elim⟩
  | _ + 6 => by ext c; simp only [Set.mem_image, KK]; exact ⟨fun ⟨x, _, _⟩ => x.elim, False.elim⟩

/-- **The `H`-fixed part of `K.perm` is exact iff `K` over `fixColl H` is.** -/
theorem fixExact_iff_KK (H : Set G) :
    K.perm.FixExact H ↔ ExactOn K.nd (KK (K.fixColl H)) := by
  refine forall_congr' fun m => ?_
  rw [exactAt_iff_of_injective K.kmap K.kmap_injective K.kmap_comm]
  simp only [kmap_image]

end CDCompact.Comb.CombComplex
