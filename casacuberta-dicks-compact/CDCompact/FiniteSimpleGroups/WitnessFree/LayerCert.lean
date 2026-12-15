/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.WitnessFree.KillTools

/-!
# Abelian-layer certificates

A Boolean certificate that a subgroup `K = ⟨v i : i ∈ gens⟩` of a group `G` has no witness-free
simple quotient because it has a normal series with abelian factors (so `K` is solvable). The
certificate refers to named elements `v i` of `G` (`i : ℕ`) and to words in them
(`List Tok`, a token `(i, b)` is `v i`, inverted if `b`), and it is checked by a Boolean
function `eq` on pairs of words that is sound for `v` (`eq a b = true → twVal v a = twVal v b`);
in the applications `eq` compares packed matrices, so `decide +kernel` runs the whole check.

Data (`Cert`): layers `L₁, …, L_m` (lists of indices), with `N_k = ⟨v i : i ∈ L₁ ∪ ⋯ ∪ L_k⟩`:
* every layer element lies in `K` (`cK`: a word in the generators, unless it is one);
* `N_k` is normal in `K` (`cF`, `cB`: for every generator `g` and `y ∈ L_k`, `g y g⁻¹` and
  `g⁻¹ y g` are words in `N_k`), unless `N_k` already contains every generator;
* `N_k / N_{k-1}` is abelian (`cC`: `[a, b]` is a word in `N_{k-1}` for `a, b ∈ L_k`, in one of
  the two orders);
* the last `N_m` contains every generator.
Then every `N_k` is killed by every surjection onto a witness-free simple group
(`killsWitnessFree_of_abelian_layer`), so `K` is (`killTop_of_check`).
-/

namespace CDCompact

namespace LayerCert

/-- A token `(i, b)`: the `i`-th named element, inverted if `b`. -/
abbrev Tok := ℕ × Bool

section Values

variable {G : Type*} [Group G] (v : ℕ → G)

/-- The value of a token. -/
def tokVal (t : Tok) : G := if t.2 then (v t.1)⁻¹ else v t.1

/-- The value of a word of tokens. -/
def twVal (tw : List Tok) : G := (tw.map (tokVal v)).prod

variable {v}

theorem twVal_mem {H : Subgroup G} {tw : List Tok} (h : ∀ t ∈ tw, v t.1 ∈ H) :
    twVal v tw ∈ H := by
  refine list_prod_mem fun x hx => ?_
  obtain ⟨t, ht, rfl⟩ := List.mem_map.1 hx
  unfold tokVal
  split
  · exact inv_mem (h t ht)
  · exact h t ht

theorem map_twVal {H : Type*} [Group H] (f : G →* H) (tw : List Tok) :
    f (twVal v tw) = twVal (fun i => f (v i)) tw := by
  unfold twVal
  rw [map_list_prod, List.map_map]
  congr 1
  refine List.map_congr_left fun t _ => ?_
  simp only [Function.comp_apply, tokVal]
  split <;> simp

end Values

/-- `g y g⁻¹`. -/
def conjF (g y : ℕ) : List Tok := [(g, false), (y, false), (g, true)]

/-- `g⁻¹ y g`. -/
def conjB (g y : ℕ) : List Tok := [(g, true), (y, false), (g, false)]

/-- `a b a⁻¹ b⁻¹`. -/
def commT (a b : ℕ) : List Tok := [(a, false), (b, false), (a, true), (b, true)]

/-- All tokens of `tw` name elements of `S`. -/
def tokIn (S : List ℕ) (tw : List Tok) : Bool := tw.all fun t => S.contains t.1

/-- Some entry of `cs` with key `key` gives a word `rhs` in `S` with `eq lhs rhs`. -/
def certOK {α : Type} [BEq α] (eq : List Tok → List Tok → Bool) (cs : List (α × List Tok))
    (key : α) (lhs : List Tok) (S : List ℕ) : Bool :=
  cs.any fun e => (e.1 == key) && tokIn S e.2 && eq lhs e.2

/-- An abelian-layer certificate. -/
structure Cert where
  /-- The generators of `K`. -/
  gens : List ℕ
  /-- The layers, bottom first. -/
  layers : List (List ℕ)
  /-- Layer elements as words in the generators. -/
  cK : List (ℕ × List Tok)
  /-- `g y g⁻¹`, keyed by `(g, y)`. -/
  cF : List ((ℕ × ℕ) × List Tok)
  /-- `g⁻¹ y g`, keyed by `(g, y)`. -/
  cB : List ((ℕ × ℕ) × List Tok)
  /-- `[a, b]`, keyed by `(a, b)`. -/
  cC : List ((ℕ × ℕ) × List Tok)

section Check

variable (eq : List Tok → List Tok → Bool) (c : Cert)

/-- All generators are among `acc ++ L` (then `N_k = K` is normal). -/
def topOK (acc L : List ℕ) : Bool :=
  c.gens.all fun g => (acc ++ L).contains g

/-- Conjugates of the elements of `L` by the generators and their inverses lie in `N_k`. -/
def normOK (acc L : List ℕ) : Bool :=
  c.gens.all fun g => L.all fun y =>
    certOK eq c.cF (g, y) (conjF g y) (acc ++ L) && certOK eq c.cB (g, y) (conjB g y) (acc ++ L)

/-- Commutators of the elements of `L` lie in `N_{k-1}`. -/
def commOK (acc L : List ℕ) : Bool :=
  L.all fun a => L.all fun b =>
    (a == b) || certOK eq c.cC (a, b) (commT a b) acc || certOK eq c.cC (b, a) (commT b a) acc

/-- The check of one layer `L` above the elements `acc` of the lower layers. -/
def layerOK (acc L : List ℕ) : Bool :=
  (topOK c acc L || normOK eq c acc L) && commOK eq c acc L

/-- The check of the layers above `acc`. -/
def layersOK : List ℕ → List (List ℕ) → Bool
  | acc, [] => c.gens.all fun g => acc.contains g
  | acc, L :: Ls => layerOK eq c acc L && layersOK (acc ++ L) Ls

/-- The layer elements lie in `K`. -/
def memOK : Bool :=
  c.layers.flatten.all fun y => c.gens.contains y || certOK eq c.cK y [(y, false)] c.gens

/-- The full check. -/
def check : Bool :=
  memOK eq c && layersOK eq c [] c.layers

/-! The check in pieces (one `decide` each keeps the kernel's memory low). -/

theorem layerOK_of_norm {acc L : List ℕ} (hn : normOK eq c acc L = true)
    (hc : commOK eq c acc L = true) : layerOK eq c acc L = true := by
  simp [layerOK, hn, hc]

theorem layerOK_of_top {acc L : List ℕ} (ht : topOK c acc L = true)
    (hc : commOK eq c acc L = true) : layerOK eq c acc L = true := by
  simp [layerOK, ht, hc]

theorem layersOK_cons {acc L : List ℕ} {Ls : List (List ℕ)} (h : layerOK eq c acc L = true)
    (h' : layersOK eq c (acc ++ L) Ls = true) : layersOK eq c acc (L :: Ls) = true := by
  simp [layersOK, h, h']

theorem check_of {Ls : List (List ℕ)} (hL : c.layers = Ls) (hm : memOK eq c = true)
    (h : layersOK eq c [] Ls = true) : check eq c = true := by
  simp [check, hm, hL, h]

end Check

section Soundness

variable {G : Type} [Group G] {v : ℕ → G} {eq : List Tok → List Tok → Bool}

theorem certOK_sound (heq : ∀ a b, eq a b = true → twVal v a = twVal v b) {α : Type} [BEq α]
    {cs : List (α × List Tok)} {key : α} {lhs : List Tok} {S : List ℕ}
    (h : certOK eq cs key lhs S = true) : twVal v lhs ∈ Subgroup.closure (v '' {i | i ∈ S}) := by
  obtain ⟨e, -, he⟩ := List.any_eq_true.1 h
  simp only [Bool.and_eq_true] at he
  obtain ⟨⟨-, hS⟩, he⟩ := he
  rw [heq _ _ he]
  refine twVal_mem fun t ht => Subgroup.subset_closure ⟨t.1, ?_, rfl⟩
  have := List.all_eq_true.1 hS t ht
  simpa using this

theorem twVal_conjF (g y : ℕ) : twVal v (conjF g y) = v g * v y * (v g)⁻¹ := by
  simp [twVal, conjF, tokVal, mul_assoc]

theorem twVal_conjB (g y : ℕ) : twVal v (conjB g y) = (v g)⁻¹ * v y * v g := by
  simp [twVal, conjB, tokVal, mul_assoc]

theorem twVal_commT (a b : ℕ) : twVal v (commT a b) = v a * v b * (v a)⁻¹ * (v b)⁻¹ := by
  simp [twVal, commT, tokVal, mul_assoc]

variable (v) in
/-- The subgroup generated by `v i`, `i ∈ S`. -/
abbrev span (S : List ℕ) : Subgroup G := Subgroup.closure (v '' {i | i ∈ S})

/-- The setting of the induction: `K = span gens` and the lift `w` of `v` to `↥K`. -/
structure Setting (v : ℕ → G) (c : Cert) where
  memK : ∀ y ∈ c.layers.flatten, v y ∈ span v c.gens

variable {c : Cert}

/-- The lift of `v` to `↥(span v gens)` (`1` off `K`). -/
noncomputable def lift (v : ℕ → G) (c : Cert) (i : ℕ) : ↥(span v c.gens) := by
  classical
  exact if h : v i ∈ span v c.gens then ⟨v i, h⟩ else 1

theorem lift_coe {i : ℕ} (h : v i ∈ span v c.gens) : (lift v c i : G) = v i := by
  unfold lift
  simp [h]

/-- The subgroup of `↥K` generated by the lifts of `v i`, `i ∈ S`. -/
noncomputable abbrev spanK (v : ℕ → G) (c : Cert) (S : List ℕ) : Subgroup ↥(span v c.gens) :=
  Subgroup.closure (lift v c '' {i | i ∈ S})

theorem map_spanK {S : List ℕ} (hS : ∀ i ∈ S, v i ∈ span v c.gens) :
    (spanK v c S).map (span v c.gens).subtype = span v S := by
  rw [MonoidHom.map_closure, Set.image_image]
  congr 1
  refine Set.image_congr fun i hi => ?_
  exact lift_coe (hS i hi)

theorem mem_spanK {S : List ℕ} (hS : ∀ i ∈ S, v i ∈ span v c.gens) {x : ↥(span v c.gens)}
    (hx : (x : G) ∈ span v S) : x ∈ spanK v c S := by
  rw [← map_spanK hS] at hx
  exact Subgroup.mem_of_mem_map_subtype hx

theorem spanK_eq_top {S : List ℕ} (hS : ∀ i ∈ S, v i ∈ span v c.gens)
    (hg : ∀ g ∈ c.gens, g ∈ S) : spanK v c S = ⊤ := by
  refine eq_top_iff.2 fun x _ => mem_spanK hS ?_
  have hle : span v c.gens ≤ span v S :=
    Subgroup.closure_mono (Set.image_mono fun i hi => hg i hi)
  exact hle x.2

theorem spanK_append (acc L : List ℕ) :
    spanK v c (acc ++ L) = spanK v c acc ⊔ Subgroup.closure (lift v c '' {i | i ∈ L}) := by
  have hS : {i | i ∈ acc ++ L} = {i | i ∈ acc} ∪ {i | i ∈ L} := by
    ext i
    simp only [Set.mem_ofPred_eq, List.mem_append, Set.mem_union]
  show Subgroup.closure (lift v c '' {i | i ∈ acc ++ L}) = _
  rw [hS, Set.image_union, Subgroup.closure_union]

theorem gens_closure_eq_top :
    Subgroup.closure (((span v c.gens).subtype) ⁻¹' (v '' {i | i ∈ c.gens})) = ⊤ :=
  Subgroup.closure_closure_coe_preimage

/-- One layer: from a normal killed `N_{k-1}`, the next `N_k` is normal and killed. -/
theorem layer_step (heq : ∀ a b, eq a b = true → twVal v a = twVal v b) {acc L : List ℕ}
    (hmem : ∀ i ∈ acc ++ L, v i ∈ span v c.gens) (hN : (spanK v c acc).Normal)
    (hk : KillsWitnessFree (spanK v c acc)) (h : layerOK eq c acc L = true) :
    (spanK v c (acc ++ L)).Normal ∧ KillsWitnessFree (spanK v c (acc ++ L)) := by
  simp only [layerOK, topOK, normOK, commOK, Bool.and_eq_true, Bool.or_eq_true] at h
  obtain ⟨hnorm, hcomm⟩ := h
  have hacc : ∀ i ∈ acc, v i ∈ span v c.gens := fun i hi => hmem i (List.mem_append_left _ hi)
  have hL : ∀ i ∈ L, v i ∈ span v c.gens := fun i hi => hmem i (List.mem_append_right _ hi)
  have hle : spanK v c acc ≤ spanK v c (acc ++ L) :=
    Subgroup.closure_mono (Set.image_mono fun i hi => List.mem_append_left _ hi)
  -- normality
  have hNn : (spanK v c (acc ++ L)).Normal := by
    rcases hnorm with htop | hcert
    · rw [spanK_eq_top hmem fun g hg => by simpa using List.all_eq_true.1 htop g hg]
      infer_instance
    · refine Subgroup.normal_closure_of_closure_eq_top gens_closure_eq_top ?_ ?_
      · rintro g ⟨g', hg', hgv⟩ _ ⟨i, hi, rfl⟩
        rcases List.mem_append.1 hi with hia | hiL
        · exact hle (hN.conj_mem _ (Subgroup.subset_closure ⟨i, hia, rfl⟩) g)
        · refine mem_spanK hmem ?_
          have hc := List.all_eq_true.1 (List.all_eq_true.1 hcert g' hg') i hiL
          simp only [Bool.and_eq_true] at hc
          have := certOK_sound heq hc.1
          rw [twVal_conjF] at this
          have e : ((g * lift v c i * g⁻¹ : ↥(span v c.gens)) : G) = v g' * v i * (v g')⁻¹ := by
            rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, lift_coe (hL i hiL), hgv]
            rfl
          rw [e]
          exact this
      · rintro g ⟨g', hg', hgv⟩ _ ⟨i, hi, rfl⟩
        rcases List.mem_append.1 hi with hia | hiL
        · have := hN.conj_mem _ (Subgroup.subset_closure ⟨i, hia, rfl⟩) g⁻¹
          rw [inv_inv] at this
          exact hle this
        · refine mem_spanK hmem ?_
          have hc := List.all_eq_true.1 (List.all_eq_true.1 hcert g' hg') i hiL
          simp only [Bool.and_eq_true] at hc
          have := certOK_sound heq hc.2
          rw [twVal_conjB] at this
          have e : ((g⁻¹ * lift v c i * g : ↥(span v c.gens)) : G) = (v g')⁻¹ * v i * v g' := by
            rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, lift_coe (hL i hiL), hgv]
            rfl
          rw [e]
          exact this
  refine ⟨hNn, ?_⟩
  rw [spanK_append] at hNn ⊢
  refine killsWitnessFree_of_abelian_layer _ _ hk
    (Subgroup.commutator_mem_of_mem_sup_closure _ _ ?_)
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  have hc := List.all_eq_true.1 (List.all_eq_true.1 hcomm a ha) b hb
  simp only [Bool.or_eq_true, beq_iff_eq] at hc
  rcases hc with (rfl | hab) | hba
  · exact Subgroup.commutator_self_mem _
  · refine mem_spanK hacc ?_
    have := certOK_sound heq hab
    rw [twVal_commT] at this
    simpa [lift_coe (hL a ha), lift_coe (hL b hb)] using this
  · refine Subgroup.commutator_swap_mem (mem_spanK hacc ?_)
    have := certOK_sound heq hba
    rw [twVal_commT] at this
    simpa [lift_coe (hL a ha), lift_coe (hL b hb)] using this

theorem layers_step (heq : ∀ a b, eq a b = true → twVal v a = twVal v b) :
    ∀ (Ls : List (List ℕ)) (acc : List ℕ), (∀ i ∈ acc ++ Ls.flatten, v i ∈ span v c.gens) →
      (spanK v c acc).Normal → KillsWitnessFree (spanK v c acc) → layersOK eq c acc Ls = true →
      KillsWitnessFree (⊤ : Subgroup ↥(span v c.gens))
  | [], acc, hmem, _, hk, h => by
    simp only [layersOK] at h
    rw [← spanK_eq_top (fun i hi => hmem i (by simpa using hi))
      fun g hg => by simpa using List.all_eq_true.1 h g hg]
    exact hk
  | L :: Ls, acc, hmem, hN, hk, h => by
    simp only [layersOK, Bool.and_eq_true] at h
    obtain ⟨h1, h2⟩ := h
    obtain ⟨hN', hk'⟩ := layer_step heq (L := L)
      (fun i hi => hmem i (by
        rcases List.mem_append.1 hi with h | h
        · exact List.mem_append_left _ h
        · exact List.mem_append_right _ (List.mem_flatten_of_mem List.mem_cons_self h))) hN hk h1
    refine layers_step heq Ls (acc ++ L) (fun i hi => hmem i ?_) hN' hk' h2
    rw [List.flatten_cons, ← List.append_assoc]
    exact hi

/-- **Abelian-layer certificates are sound**: `K = ⟨v i : i ∈ gens⟩` has no witness-free simple
quotient. -/
theorem killTop_of_check (heq : ∀ a b, eq a b = true → twVal v a = twVal v b) (c : Cert)
    (h : check eq c = true) : KillTop ↥(span v c.gens) := by
  simp only [check, memOK, Bool.and_eq_true] at h
  obtain ⟨hK, hL⟩ := h
  have hmem : ∀ y ∈ c.layers.flatten, v y ∈ span v c.gens := by
    intro y hy
    have := List.all_eq_true.1 hK y hy
    simp only [Bool.or_eq_true, List.contains_iff_mem] at this
    rcases this with hg | hc
    · exact Subgroup.subset_closure ⟨y, hg, rfl⟩
    · have := certOK_sound heq hc
      simpa [twVal, tokVal] using this
  refine killTop_of_killsWitnessFree_top
    (layers_step heq c.layers [] (by simpa using hmem) ?_ ?_ hL)
  · rw [show spanK v c [] = ⊥ by simp [spanK]]
    infer_instance
  · rw [show spanK v c [] = ⊥ by simp [spanK]]
    exact killsWitnessFree_bot

end Soundness

end LayerCert

end CDCompact
