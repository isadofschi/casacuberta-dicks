/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Basic
import CDCompact.Shared.AlgebraicTopology.CombComplex.Graph

/-!
# Operations on combinatorial `G`-2-complexes: restriction and fixed parts

* `res H`: the same complex with the action restricted to `H ≤ G`. Its chains are those of `K`,
  and `(K.res H)^H = K^H`.
* `fixSub N` for `N ⊴ G`: the `N`-fixed cells as a combinatorial `G ⧸ N`-complex. Its chains are
  the `N`-fixed chains of `K` (`acyclic_fixSub_iff`), and its `G ⧸ N`-fixed part is `K^G`
  (`fixExact_top_fixSub_iff`).

Exactness transfers along injective cellular chain maps onto families
(`exactAt_iff_of_injective`); for permutation complexes, `FixExact L` is invariant under
equivariant cellular bijections commuting with `d` (`PermComplex.fixExact_iff_of_bijective`),
and `C^{gHg⁻¹}` is exact iff `C^H` is (`PermComplex.fixExact_map_conj_iff`).
-/

open Finsupp Set CDCompact.Smith

namespace CDCompact.Comb

/-! ### Walks under graph maps -/

section WalkMap

variable {V E V' E' : Type} {src tgt : E → V} {src' tgt' : E' → V'} (fV : V → V') (fE : E → E')
  (hs : ∀ e, src' (fE e) = fV (src e)) (ht : ∀ e, tgt' (fE e) = fV (tgt e))

/-- Push a signed edge forward. -/
def mapStep (p : E × Bool) : E' × Bool := (fE p.1, p.2)

include hs ht in
lemma stStart_map (p : E × Bool) : stStart src' tgt' (mapStep fE p) = fV (stStart src tgt p) := by
  rcases p with ⟨e, b⟩; cases b <;> simp [stStart, mapStep, hs, ht]

include hs ht in
lemma stEnd_map (p : E × Bool) : stEnd src' tgt' (mapStep fE p) = fV (stEnd src tgt p) := by
  rcases p with ⟨e, b⟩; cases b <;> simp [stEnd, mapStep, hs, ht]

include hs ht in
lemma isWalk_map (hinj : Function.Injective fV) : ∀ (x : V) (l : List (E × Bool)),
    IsWalk src' tgt' (fV x) (l.map (mapStep fE)) ↔ IsWalk src tgt x l
  | x, [] => Iff.rfl
  | x, p :: l => by
    simp only [List.map_cons, IsWalk]
    rw [stStart_map fV fE hs ht, stEnd_map fV fE hs ht, isWalk_map hinj _ l, hinj.eq_iff]

include hs ht in
lemma walkEnd_map : ∀ (x : V) (l : List (E × Bool)),
    walkEnd src' tgt' (fV x) (l.map (mapStep fE)) = fV (walkEnd src tgt x l)
  | x, [] => rfl
  | x, p :: l => by
    simp only [List.map_cons, walkEnd]
    rw [stEnd_map fV fE hs ht, walkEnd_map _ l]

lemma walkChain_map' : ∀ l : List (E × Bool),
    walkChain (l.map (mapStep fE)) = mapDomain fE (walkChain l)
  | [] => by simp [walkChain]
  | p :: l => by
    simp only [List.map_cons, walkChain, walkChain_map' l, mapDomain_add]
    rcases p with ⟨e, b⟩
    cases b
    · simp only [mapStep, Bool.false_eq_true, ite_false]
      rw [show mapDomain fE (-single e 1) = -mapDomain fE (single e (1 : ℤ)) from
        map_neg (mapDomain.addMonoidHom fE) _, mapDomain_single]
    · simp [mapStep, mapDomain_single]

end WalkMap

/-! ### Exactness along injective maps onto families -/

section Transfer

variable {A B : ℕ → Type*} {dA : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)}
  {dB : ∀ n, (B (n + 1) →₀ ℤ) →ₗ[ℤ] (B n →₀ ℤ)}

lemma exists_mapDomain_of_mem {α β : Type*} (f : α → β) {P : Set α} {z : β →₀ ℤ}
    (hz : z ∈ supported ℤ ℤ (f '' P)) : ∃ z' ∈ supported ℤ ℤ P, mapDomain f z' = z := by
  rw [← lmapDomain_supported] at hz
  obtain ⟨z', hz', rfl⟩ := hz
  exact ⟨z', hz', rfl⟩

lemma mapDomain_mem_image {α β : Type*} (f : α → β) {P : Set α} {z : α →₀ ℤ}
    (hz : z ∈ supported ℤ ℤ P) : mapDomain f z ∈ supported ℤ ℤ (f '' P) := by
  rw [← lmapDomain_supported]; exact ⟨z, hz, rfl⟩

/-- **Exactness along an injective chain map onto a family.** -/
lemma exactAt_iff_of_injective (f : ∀ n, A n → B n) (hf : ∀ n, Function.Injective (f n))
    (hc : ∀ n x, dB n (mapDomain (f (n + 1)) x) = mapDomain (f n) (dA n x))
    (PA : ∀ n, Set (A n)) (m : ℕ) :
    ExactAt dA (fun n => supported ℤ ℤ (PA n)) m ↔
      ExactAt dB (fun n => supported ℤ ℤ (f n '' PA n)) m := by
  constructor
  · intro h z hz hdz
    obtain ⟨z', hz', rfl⟩ := exists_mapDomain_of_mem _ hz
    have : dA m z' = 0 := mapDomain_injective (hf m) (by rw [← hc, hdz, mapDomain_zero])
    obtain ⟨w', hw', rfl⟩ := h z' hz' this
    exact ⟨_, mapDomain_mem_image _ hw', hc _ _⟩
  · intro h z' hz' hdz'
    obtain ⟨w, hw, hwz⟩ := h _ (mapDomain_mem_image _ hz') (by rw [hc, hdz', mapDomain_zero])
    obtain ⟨w', hw', rfl⟩ := exists_mapDomain_of_mem _ hw
    exact ⟨w', hw', mapDomain_injective (hf _) (by rw [← hc, hwz])⟩

end Transfer

namespace CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

lemma fixed_of_mem_walk {h : G} {σ : K.F} (hs : h • σ = σ) {p : K.E × Bool}
    (hp : p ∈ K.walk σ) : h • p.1 = p.1 := by
  have hw : (K.walk σ).map (fun p => (h • p.1, p.2)) = K.walk σ := by
    rw [← K.smul_walk, hs]
  obtain ⟨i, hi⟩ := List.mem_iff_getElem.mp hp
  have := congrArg (fun l => l[i]?) hw
  simp only [List.getElem?_map, List.getElem?_eq_getElem hi.1, Option.map_some] at this
  have h2 := Option.some.inj this
  rw [hi.2] at h2
  exact congrArg Prod.fst h2

/-! ### Restriction -/

/-- The complex with the action restricted to `H`. -/
@[reducible] def res (H : Subgroup G) : CombComplex H where
  V := K.V
  E := K.E
  F := K.F
  src := K.src
  tgt := K.tgt
  smul_src h e := K.smul_src h e
  smul_tgt h e := K.smul_tgt h e
  base := K.base
  walk := K.walk
  isWalk := K.isWalk
  closed := K.closed
  smul_base h σ := K.smul_base h σ
  smul_walk h σ := K.smul_walk h σ

lemma acyclic_res_iff (H : Subgroup G) : (K.res H).Acyclic ↔ K.Acyclic := Iff.rfl

lemma fixOf_res (H : Subgroup G) (n : ℕ) :
    (K.res H).perm.FixOf ((⊤ : Subgroup H) : Set H) n = K.perm.FixOf (H : Set G) n := by
  ext s
  constructor
  · intro hs h hh
    have := hs ⟨h, hh⟩ trivial
    match n, s with
    | 0, s => exact isEmptyElim (α := PEmpty) s
    | 1, s => rfl
    | 2, s => exact this
    | 3, s => exact this
    | 4, s => exact this
    | _ + 5, s => exact isEmptyElim (α := PEmpty) s
  · intro hs h _
    have := hs h h.2
    match n, s with
    | 0, s => exact isEmptyElim (α := PEmpty) s
    | 1, s => rfl
    | 2, s => exact this
    | 3, s => exact this
    | 4, s => exact this
    | _ + 5, s => exact isEmptyElim (α := PEmpty) s

lemma fixExact_res_iff (H : Subgroup G) :
    (K.res H).perm.FixExact ((⊤ : Subgroup H) : Set H) ↔ K.perm.FixExact (H : Set G) := by
  unfold Smith.PermComplex.FixExact
  simp only [fixOf_res]

lemma fixOf_res_subgroupOf (M H : Subgroup G) (hHM : H ≤ M) (n : ℕ) :
    (K.res M).perm.FixOf ((H.subgroupOf M : Subgroup M) : Set M) n =
      K.perm.FixOf (H : Set G) n := by
  ext s
  constructor
  · intro hs h hh
    have := hs ⟨h, hHM hh⟩ hh
    match n, s with
    | 0, s => exact PEmpty.elim s
    | 1, s => rfl
    | 2, s => exact this
    | 3, s => exact this
    | 4, s => exact this
    | _ + 5, s => exact PEmpty.elim s
  · intro hs h hh
    have := hs h.1 hh
    match n, s with
    | 0, s => exact PEmpty.elim s
    | 1, s => rfl
    | 2, s => exact this
    | 3, s => exact this
    | 4, s => exact this
    | _ + 5, s => exact PEmpty.elim s


lemma hasFixedVertex_res_iff (H : Subgroup G) :
    (K.res H).HasFixedVertex ↔ ∃ v : K.V, ∀ h ∈ H, h • v = v :=
  ⟨fun ⟨v, hv⟩ => ⟨v, fun h hh => hv ⟨h, hh⟩⟩, fun ⟨v, hv⟩ => ⟨v, fun h => hv h h.2⟩⟩

end CombComplex

/-! ### The fixed part as a `G ⧸ N`-complex -/

section FixSub

variable {G : Type} [Group G] (N : Subgroup G) [hN : N.Normal]

/-- The `N`-fixed points of a `G`-set. -/
abbrev FixT (T : Type) [MulAction G T] : Type := {t : T // ∀ n ∈ N, n • t = t}

variable {N}

lemma smul_mem_fixT {T : Type} [MulAction G T] (g : G) (t : FixT N T) :
    ∀ n ∈ N, n • g • t.1 = g • t.1 := by
  intro n hn
  have hc : g⁻¹ * n * g ∈ N := by
    have := hN.conj_mem n hn g⁻¹
    simpa using this
  rw [show n • g • t.1 = g • (g⁻¹ * n * g) • t.1 by simp [mul_smul], t.2 _ hc]

/-- The action of `G ⧸ N` on `N`-fixed points. -/
instance fixAct (T : Type) [MulAction G T] : MulAction (G ⧸ N) (FixT N T) where
  smul q t := Quotient.liftOn' q (fun g => (⟨g • t.1, smul_mem_fixT g t⟩ : FixT N T))
    (fun a b hab => Subtype.ext (by
      have h := QuotientGroup.leftRel_apply.mp hab
      show a • t.1 = b • t.1
      rw [show b = a * (a⁻¹ * b) by group, mul_smul, t.2 _ h]))
  one_smul t := Subtype.ext (one_smul G t.1)
  mul_smul q r t := by
    induction q using QuotientGroup.induction_on
    induction r using QuotientGroup.induction_on
    exact Subtype.ext (mul_smul _ _ t.1)

@[simp] lemma mk_smul_fixT {T : Type} [MulAction G T] (g : G) (t : FixT N T) :
    ((QuotientGroup.mk g : G ⧸ N) • t).1 = g • t.1 := rfl

namespace CombComplex

variable (K : CombComplex G)

/-- The walk of an `N`-fixed 2-cell, through `N`-fixed edges. -/
def fixWalk (σ : FixT N K.F) : List (FixT N K.E × Bool) :=
  (K.walk σ.1).attach.map fun p =>
    (⟨p.1.1, fun n hn => K.fixed_of_mem_walk (σ.2 n hn) p.2⟩, p.1.2)

omit hN in
lemma map_fixWalk (σ : FixT N K.F) :
    (K.fixWalk σ).map (mapStep (Subtype.val : FixT N K.E → K.E)) = K.walk σ.1 := by
  simp only [fixWalk, mapStep, List.map_map, Function.comp_def]
  exact List.attach_map_subtype_val _

/-- **The `N`-fixed part of `K`, a combinatorial `G ⧸ N`-complex.** -/
@[reducible] def fixSub (N : Subgroup G) [N.Normal] : CombComplex (G ⧸ N) where
  V := FixT N K.V
  E := FixT N K.E
  F := FixT N K.F
  src e := ⟨K.src e.1, fun n hn => by rw [← K.smul_src, e.2 n hn]⟩
  tgt e := ⟨K.tgt e.1, fun n hn => by rw [← K.smul_tgt, e.2 n hn]⟩
  smul_src q e := by
    induction q using QuotientGroup.induction_on
    exact Subtype.ext (K.smul_src _ e.1)
  smul_tgt q e := by
    induction q using QuotientGroup.induction_on
    exact Subtype.ext (K.smul_tgt _ e.1)
  base σ := ⟨K.base σ.1, fun n hn => by rw [← K.smul_base, σ.2 n hn]⟩
  walk := K.fixWalk
  isWalk σ := by
    rw [← isWalk_map (src := fun e : FixT N K.E =>
        (⟨K.src e.1, fun n hn => by rw [← K.smul_src, e.2 n hn]⟩ : FixT N K.V))
      (tgt := fun e : FixT N K.E =>
        (⟨K.tgt e.1, fun n hn => by rw [← K.smul_tgt, e.2 n hn]⟩ : FixT N K.V))
      (src' := K.src) (tgt' := K.tgt) Subtype.val Subtype.val (fun _ => rfl) (fun _ => rfl)
      Subtype.val_injective, map_fixWalk]
    exact K.isWalk σ.1
  closed σ := by
    apply Subtype.val_injective
    rw [← walkEnd_map (src := fun e : FixT N K.E =>
        (⟨K.src e.1, fun n hn => by rw [← K.smul_src, e.2 n hn]⟩ : FixT N K.V))
      (tgt := fun e : FixT N K.E =>
        (⟨K.tgt e.1, fun n hn => by rw [← K.smul_tgt, e.2 n hn]⟩ : FixT N K.V))
      (src' := K.src) (tgt' := K.tgt) Subtype.val Subtype.val (fun _ => rfl) (fun _ => rfl),
      map_fixWalk]
    exact K.closed σ.1
  smul_base q σ := by
    induction q using QuotientGroup.induction_on
    exact Subtype.ext (K.smul_base _ σ.1)
  smul_walk q σ := by
    induction q using QuotientGroup.induction_on with | H g =>
    have hinj : Function.Injective (List.map (mapStep (Subtype.val : FixT N K.E → K.E))) :=
      List.map_injective_iff.mpr fun a b h => Prod.ext_iff.mpr
        ⟨Subtype.ext (by simpa [mapStep] using congrArg Prod.fst h),
          by simpa [mapStep] using congrArg Prod.snd h⟩
    apply hinj
    rw [map_fixWalk, List.map_map]
    change K.walk (g • σ.1) = _
    rw [K.smul_walk, ← map_fixWalk K σ, List.map_map]
    rfl

end CombComplex

end FixSub

/-! ### Chains of the fixed part -/

section FixChains

variable {G : Type} [Group G] (K : CombComplex G) (N : Subgroup G) [N.Normal]

namespace CombComplex

/-- The inclusion of the cells of `K^N` into those of `K`. -/
def incl : ∀ n, (K.fixSub N).S n → K.S n
  | 0 => fun x => x
  | 1 => fun x => x
  | 2 => Subtype.val
  | 3 => Subtype.val
  | 4 => Subtype.val
  | _ + 5 => fun x => x

lemma incl_injective : ∀ n, Function.Injective (K.incl N n)
  | 0 => fun _ _ h => h
  | 1 => fun _ _ h => h
  | 2 => Subtype.val_injective
  | 3 => Subtype.val_injective
  | 4 => Subtype.val_injective
  | _ + 5 => fun _ _ h => h

lemma d_incl : ∀ n (x : (K.fixSub N).S (n + 1) →₀ ℤ),
    K.d n (mapDomain (K.incl N (n + 1)) x) = mapDomain (K.incl N n) ((K.fixSub N).d n x)
  | 0, x => by simp
  | 1, x => by
    rw [d_one_apply, d_one_apply]
    change single PUnit.unit (CDCompact.Tree.aug (mapDomain Subtype.val x)) =
      mapDomain (fun x => x) (single PUnit.unit (CDCompact.Tree.aug x))
    rw [Graph.aug_mapDomain', show (fun x : PUnit => x) = id from rfl, mapDomain_id]
  | 2, x => by
    change CDCompact.Tree.bd K.src K.tgt (mapDomain Subtype.val x) =
      mapDomain Subtype.val (CDCompact.Tree.bd (K.fixSub N).src (K.fixSub N).tgt x)
    exact Graph.bd_mapDomain (V := FixT N K.V) (E := FixT N K.E) Subtype.val Subtype.val
      (fun _ => rfl) (fun _ => rfl) x
  | 3, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [mapDomain_add, map_add, hx, hy, map_add, mapDomain_add]
    | single σ c =>
      change K.d 3 (mapDomain Subtype.val (single σ c)) =
        mapDomain Subtype.val ((K.fixSub N).d 3 (single σ c))
      rw [mapDomain_single, d_three_single, d_three_single, mapDomain_smul]
      change c • walkChain (K.walk σ.1) = c • mapDomain Subtype.val (walkChain (K.fixWalk σ))
      rw [← walkChain_map', map_fixWalk]
  | _ + 4, x => by simp

lemma image_incl_univ : ∀ n, K.incl N n '' univ = K.perm.FixOf (N : Set G) n
  | 0 => by ext x; exact isEmptyElim (α := PEmpty) x
  | 1 => by ext x; exact ⟨fun _ _ _ => rfl, fun _ => ⟨x, trivial, rfl⟩⟩
  | 2 => by
    ext x; exact ⟨fun ⟨y, _, hy⟩ => hy ▸ y.2, fun hx => ⟨⟨x, hx⟩, trivial, rfl⟩⟩
  | 3 => by
    ext x; exact ⟨fun ⟨y, _, hy⟩ => hy ▸ y.2, fun hx => ⟨⟨x, hx⟩, trivial, rfl⟩⟩
  | 4 => by
    ext x; exact ⟨fun ⟨y, _, hy⟩ => hy ▸ y.2, fun hx => ⟨⟨x, hx⟩, trivial, rfl⟩⟩
  | _ + 5 => by ext x; exact isEmptyElim (α := PEmpty) x

/-- **`K^N` is acyclic iff the `N`-fixed chains of `K` are exact.** -/
theorem acyclic_fixSub_iff : (K.fixSub N).Acyclic ↔ K.perm.FixExact (N : Set G) := by
  unfold Acyclic Smith.PermComplex.Exact Smith.PermComplex.FixExact
  refine forall_congr' fun m => ?_
  have h := exactAt_iff_of_injective (dA := (K.fixSub N).d) (dB := K.d) (K.incl N)
    (K.incl_injective N) (K.d_incl N) (fun _ => univ) m
  simp only [image_incl_univ, supported_univ] at h
  exact h

lemma image_incl_fixTop : ∀ n, K.incl N n '' (K.fixSub N).perm.FixOf ((⊤ : Subgroup (G ⧸ N)) :
    Set (G ⧸ N)) n = K.perm.FixOf ((⊤ : Subgroup G) : Set G) n
  | 0 => by ext x; exact isEmptyElim (α := PEmpty) x
  | 1 => by
    ext x; exact ⟨fun _ _ _ => rfl, fun _ => ⟨x, fun _ _ => rfl, rfl⟩⟩
  | 2 => by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩ g _
      exact congrArg Subtype.val (hy (QuotientGroup.mk g) trivial)
    · intro hx
      refine ⟨⟨x, fun n _ => hx n trivial⟩, fun q _ => ?_, rfl⟩
      induction q using QuotientGroup.induction_on with | H g =>
      exact Subtype.ext (hx g trivial)
  | 3 => by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩ g _
      exact congrArg Subtype.val (hy (QuotientGroup.mk g) trivial)
    · intro hx
      refine ⟨⟨x, fun n _ => hx n trivial⟩, fun q _ => ?_, rfl⟩
      induction q using QuotientGroup.induction_on with | H g =>
      exact Subtype.ext (hx g trivial)
  | 4 => by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩ g _
      exact congrArg Subtype.val (hy (QuotientGroup.mk g) trivial)
    · intro hx
      refine ⟨⟨x, fun n _ => hx n trivial⟩, fun q _ => ?_, rfl⟩
      induction q using QuotientGroup.induction_on with | H g =>
      exact Subtype.ext (hx g trivial)
  | _ + 5 => by ext x; exact isEmptyElim (α := PEmpty) x

/-- **`(K^N)^{G/N} = K^G`** on chains. -/
theorem fixExact_top_fixSub_iff :
    (K.fixSub N).perm.FixExact ((⊤ : Subgroup (G ⧸ N)) : Set (G ⧸ N)) ↔
      K.perm.FixExact ((⊤ : Subgroup G) : Set G) := by
  unfold Smith.PermComplex.FixExact
  refine forall_congr' fun m => ?_
  have h := exactAt_iff_of_injective (dA := (K.fixSub N).d) (dB := K.d) (K.incl N)
    (K.incl_injective N) (K.d_incl N)
    (fun n => (K.fixSub N).perm.FixOf ((⊤ : Subgroup (G ⧸ N)) : Set (G ⧸ N)) n) m
  simp only [image_incl_fixTop] at h
  exact h

lemma hasFixedVertex_fixSub_iff :
    (K.fixSub N).HasFixedVertex ↔ K.HasFixedVertex := by
  constructor
  · rintro ⟨v, hv⟩
    exact ⟨v.1, fun g => congrArg Subtype.val (hv (QuotientGroup.mk g))⟩
  · rintro ⟨v, hv⟩
    refine ⟨⟨v, fun n _ => hv n⟩, fun q => ?_⟩
    induction q using QuotientGroup.induction_on with | H g =>
    exact Subtype.ext (hv g)

end CombComplex

end FixChains

end CDCompact.Comb

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G]

/-- **`FixExact` is invariant under equivariant cellular bijections commuting with `d`.** -/
theorem fixExact_iff_of_bijective {C D : PermComplex.{0} G ℤ} (f : ∀ n, C.S n → D.S n)
    (hf : ∀ n, Function.Bijective (f n)) (hsm : ∀ n (g : G) x, f n (g • x) = g • f n x)
    (hc : ∀ n (s : C.S (n + 1)),
      D.d n (single (f (n + 1) s) 1) = mapDomain (f n) (C.d n (single s 1)))
    (L : Set G) : C.FixExact L ↔ D.FixExact L := by
  have hc' : ∀ n x, D.d n (mapDomain (f (n + 1)) x) = mapDomain (f n) (C.d n x) := by
    intro n x
    have : D.d n ∘ₗ lmapDomain ℤ ℤ (f (n + 1)) = lmapDomain ℤ ℤ (f n) ∘ₗ C.d n :=
      Finsupp.lhom_ext' fun s => LinearMap.ext_ring <| by
        simp only [LinearMap.comp_apply, lsingle_apply, lmapDomain_apply, mapDomain_single, hc]
    exact LinearMap.congr_fun this x
  have himg : ∀ n, f n '' C.FixOf L n = D.FixOf L n := by
    intro n
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩ h hh
      rw [← hsm, hx h hh]
    · intro hy
      obtain ⟨x, rfl⟩ := (hf n).2 y
      exact ⟨x, fun h hh => (hf n).1 (by rw [hsm]; exact hy h hh), rfl⟩
  unfold PermComplex.FixExact
  refine forall_congr' fun m => ?_
  rw [Comb.exactAt_iff_of_injective f (fun n => (hf n).1) hc' _ m]
  simp only [himg]

/-- **Exactness of fixed parts is conjugation-invariant.** -/
theorem fixExact_map_conj_iff (C : PermComplex.{0} G ℤ) (g : G) (H : Subgroup G) :
    C.FixExact (H.map (MulAut.conj g).toMonoidHom : Set G) ↔ C.FixExact (H : Set G) := by
  have himg : ∀ n, (g • · : C.S n → C.S n) '' C.FixOf (H : Set G) n =
      C.FixOf (H.map (MulAut.conj g).toMonoidHom : Set G) n := by
    intro n
    ext s
    constructor
    · rintro ⟨t, ht, rfl⟩ k ⟨h, hh, hk⟩
      rw [← hk]
      change (g * h * g⁻¹) • g • t = g • t
      rw [mul_smul, mul_smul, inv_smul_smul, ht h hh]
    · intro hs
      refine ⟨g⁻¹ • s, fun h hh => ?_, smul_inv_smul g s⟩
      have := hs (g * h * g⁻¹) ⟨h, hh, by simp [MulAut.conj_apply]⟩
      rw [mul_smul, mul_smul] at this
      calc h • g⁻¹ • s = g⁻¹ • (g • h • g⁻¹ • s) := by rw [inv_smul_smul]
        _ = g⁻¹ • s := by rw [this]
  unfold PermComplex.FixExact
  refine forall_congr' fun m => ?_
  have h := Comb.exactAt_iff_of_injective (dA := C.d) (dB := C.d) (fun n => (g • · : C.S n → C.S n))
    (fun _ => MulAction.injective g) (fun n x => C.equivariant n g x)
    (fun n => C.FixOf (H : Set G) n) m
  exact (h.trans (Iff.of_eq (congrArg (fun Q => ExactAt C.d Q m)
    (funext fun n => congrArg (supported ℤ ℤ) (himg n))))).symm

end CDCompact.Smith.PermComplex
