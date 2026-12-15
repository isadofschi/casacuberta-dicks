/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Algebra.Group.Subgroup.Pointwise

/-!
# Solvable groups and subgroups

* `Subgroup.isSolvable_of_le`: a subgroup of a solvable subgroup is solvable.
* `Group.isSolvable_of_mulEquiv`, `Group.not_isSolvable_of_mulEquiv`: solvability is invariant
  under isomorphism.
* `Group.isSolvable_of_prime_card`: a group of prime order is solvable.
* `Group.isSolvable_of_normal_comm_of_isCyclic`: `H = E C` with `E` normal abelian and `C` cyclic
  is solvable.
* `Subgroup.isSolvable_of_commutator_mem`: a subgroup all of whose commutators lie in a commutative
  subgroup is solvable (it is metabelian).
* `Subgroup.isSolvable_of_commutator_mem_of_isSolvable`: commutators in a solvable subgroup.
* `Subgroup.isSolvable_of_le_normalizer`: `H ≤ A ≤ N(H)` with `H` and `A / H` solvable.
* `Subgroup.isSolvable_of_normal_le`: `N ⊴ M` with `N` and `M / N` solvable.
* `Subgroup.isSolvable_of_comm_of_card_eq_two_mul`: a subgroup with a commutative subgroup of index
  two is solvable.
* `Subgroup.isSolvable_map`, `Subgroup.isSolvable_map_iff_of_injective`: images of solvable
  subgroups.
* `Subgroup.derivedSeriesIn X n`: the derived series of a subgroup `X`, computed in `G`, so that
  "`K / Q` solvable" reads `derivedSeriesIn K n ≤ Q` (`isSolvable_quotient_subgroupOf_iff`);
  if `A` normalizes `B` then `[AB, AB] ≤ [A, A] B` (`commutator_sup_le_of_le_normalizer`,
  `derivedSeriesIn_sup_le`); in a finite group the series stabilizes at a perfect subgroup
  (`exists_derivedSeriesIn_stable`, `commutator_derivedSeriesIn_of_stable`); normalizers of `X`
  normalize every term (`Subgroup.conjugateBy_derivedSeriesIn`, in `Subgroup/Basic`).
* `IsSimpleGroup.exists_prime_card_of_isSolvable`: a solvable finite simple group has prime order.
* `Subgroup.isSolvable_quotient_zpowers_sup`: if `g` normalizes `M`, then `(⟨g⟩ ⊔ M) / M` is
  solvable.
-/

namespace Subgroup

variable {G : Type*} [Group G]

theorem isSolvable_of_le {H K : Subgroup G} (hle : H ≤ K) (hK : Group.IsSolvable K) :
    Group.IsSolvable H :=
  Group.isSolvable_of_isSolvable_injective (Subgroup.inclusion_injective hle)

/-- A subgroup all of whose commutators lie in a commutative subgroup is solvable. -/
theorem isSolvable_of_commutator_mem {H K : Subgroup G} (hK : ∀ x ∈ K, ∀ y ∈ K, x * y = y * x)
    (h : ∀ x ∈ H, ∀ y ∈ H, x * y * x⁻¹ * y⁻¹ ∈ K) : Group.IsSolvable H := by
  let K' : Subgroup H := K.subgroupOf H
  have : Group.IsSolvable K' := Group.isSolvable_of_comm fun a b =>
    Subtype.ext (Subtype.ext (hK _ (Subgroup.mem_subgroupOf.mp a.2) _
      (Subgroup.mem_subgroupOf.mp b.2)))
  have : Group.IsSolvable (Group.Abelianization H) :=
    Group.isSolvable_of_comm fun a b : Group.Abelianization H => mul_comm a b
  refine Group.isSolvable_of_ker_le_range K'.subtype Group.Abelianization.of ?_
  rw [Group.Abelianization.ker_of, Subgroup.range_subtype, _root_.commutator_def, Subgroup.commutator_le]
  intro a _ b _
  rw [Subgroup.mem_subgroupOf, commutatorElement_def]
  exact h _ a.2 _ b.2

/-- A subgroup whose commutators lie in a solvable subgroup is solvable. -/
theorem isSolvable_of_commutator_mem_of_isSolvable {H K : Subgroup G}
    (hK : Group.IsSolvable K) (h : ∀ x ∈ H, ∀ y ∈ H, x * y * x⁻¹ * y⁻¹ ∈ K) :
    Group.IsSolvable H := by
  let K' : Subgroup H := K.subgroupOf H
  let f : K' →* K :=
    { toFun := fun x => ⟨((x : H) : G), Subgroup.mem_subgroupOf.mp x.2⟩
      map_one' := rfl
      map_mul' := fun _ _ => rfl }
  have : Group.IsSolvable K' :=
    Group.isSolvable_of_isSolvable_injective (f := f) fun a b hab =>
      Subtype.ext (Subtype.ext (by have h' := congrArg Subtype.val hab; exact h'))
  have : Group.IsSolvable (Group.Abelianization H) :=
    Group.isSolvable_of_comm fun a b : Group.Abelianization H => mul_comm a b
  refine Group.isSolvable_of_ker_le_range K'.subtype Group.Abelianization.of ?_
  rw [Group.Abelianization.ker_of, Subgroup.range_subtype, _root_.commutator_def, Subgroup.commutator_le]
  intro a _ b _
  rw [Subgroup.mem_subgroupOf, commutatorElement_def]
  exact h _ a.2 _ b.2

/-- If `H ≤ A ≤ N(H)` with `H` solvable and `A / H` solvable, then `A` is solvable. -/
theorem isSolvable_of_le_normalizer {H A : Subgroup G} (hHA : H ≤ A)
    (hN : A ≤ Subgroup.normalizer H) (hH : Group.IsSolvable H)
    (hq : ∀ _ : (H.subgroupOf A).Normal, Group.IsSolvable (A ⧸ H.subgroupOf A)) :
    Group.IsSolvable A := by
  haveI := Subgroup.normal_subgroupOf_of_le_normalizer hN
  haveI : Group.IsSolvable (H.subgroupOf A) :=
    Group.isSolvable_of_isSolvable_injective (f := (Subgroup.subgroupOfEquivOfLe hHA).toMonoidHom)
      (Subgroup.subgroupOfEquivOfLe hHA).injective
  haveI := hq inferInstance
  exact Group.isSolvable_of_ker_le_range (H.subgroupOf A).subtype
    (QuotientGroup.mk' (H.subgroupOf A))
    (by rw [QuotientGroup.ker_mk', Subgroup.range_subtype])

/-- `M` is solvable if some `N ≤ M` normal in `M` and `M / N` are solvable. -/
theorem isSolvable_of_normal_le {N M : Subgroup G} (hNM : N ≤ M) [(N.subgroupOf M).Normal]
    (hN : Group.IsSolvable N) (hQ : Group.IsSolvable (M ⧸ N.subgroupOf M)) :
    Group.IsSolvable M := by
  have : Group.IsSolvable (N.subgroupOf M) :=
    Group.isSolvable_of_isSolvable_injective (f := (Subgroup.subgroupOfEquivOfLe hNM).toMonoidHom)
      (Subgroup.subgroupOfEquivOfLe hNM).injective
  exact Group.isSolvable_of_subgroup_quotient (N.subgroupOf M)

/-- A subgroup `D` containing a commutative subgroup `A` of index two is solvable. -/
theorem isSolvable_of_comm_of_card_eq_two_mul [Finite G] {A D : Subgroup G} (hAD : A ≤ D)
    (hcard : Nat.card D = 2 * Nat.card A) (hA : ∀ x ∈ A, ∀ y ∈ A, x * y = y * x) :
    Group.IsSolvable D := by
  refine isSolvable_of_commutator_mem hA fun x hx y hy => ?_
  have hidx : (A.subgroupOf D).index = 2 := by
    have h1 := Subgroup.card_mul_index (A.subgroupOf D)
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hAD).toEquiv, hcard] at h1
    have hpos : 0 < Nat.card A := Nat.card_pos
    exact Nat.eq_of_mul_eq_mul_left hpos (by rw [h1, mul_comm])
  have key : ∀ a b : D, a * b ∈ A.subgroupOf D ↔ (a ∈ A.subgroupOf D ↔ b ∈ A.subgroupOf D) :=
    fun a b => Subgroup.mul_mem_iff_of_index_two hidx
  have hinv : ∀ a : D, a⁻¹ ∈ A.subgroupOf D ↔ a ∈ A.subgroupOf D := fun a => inv_mem_iff
  let a : D := ⟨x, hx⟩
  let b : D := ⟨y, hy⟩
  have : a * b * a⁻¹ * b⁻¹ ∈ A.subgroupOf D := by
    rw [key, key, key, hinv, hinv]
    tauto
  exact this

end Subgroup

namespace Group

theorem isSolvable_of_mulEquiv {H : Type*} [Group H] {K : Type*} [Group K] (e : H ≃* K)
    (hK : Group.IsSolvable K) : Group.IsSolvable H :=
  solvable_of_solvable_injective (f := e.toMonoidHom) e.injective

theorem not_isSolvable_of_mulEquiv {H : Type*} [Group H] {K : Type*} [Group K]
    (e : H ≃* K) (hK : ¬ Group.IsSolvable K) : ¬ Group.IsSolvable H := fun h =>
  hK (Group.isSolvable_of_isSolvable_injective (f := e.symm.toMonoidHom) e.symm.injective)

/-- A group of prime order is solvable. -/
theorem isSolvable_of_prime_card {H : Type*} [Group H] [Finite H] (hp : (Nat.card H).Prime) :
    Group.IsSolvable H := by
  haveI : Fact (Nat.card H).Prime := ⟨hp⟩
  haveI := isCyclic_of_prime_card (α := H) rfl
  letI := IsCyclic.commGroup (α := H)
  exact isSolvable_of_comm (fun a b => mul_comm a b)

/-- A group generated by a normal abelian subgroup `E` and a cyclic subgroup `C` is solvable. -/
theorem isSolvable_of_normal_comm_of_isCyclic {H : Type*} [Group H] {E C : Subgroup H} [E.Normal]
    (hE : ∀ a b : E, a * b = b * a) (hC : IsCyclic C) (hEC : E ⊔ C = ⊤) : Group.IsSolvable H := by
  haveI : Group.IsSolvable E := Group.isSolvable_of_comm hE
  have hsurj : Function.Surjective ((QuotientGroup.mk' E).comp C.subtype) := by
    rw [← MonoidHom.range_eq_top, MonoidHom.range_comp, Subgroup.range_subtype]
    have h := Subgroup.map_sup E C (QuotientGroup.mk' E)
    rw [hEC, QuotientGroup.map_mk'_self, bot_sup_eq, ← MonoidHom.range_eq_map] at h
    rw [← h, MonoidHom.range_eq_top]
    exact QuotientGroup.mk'_surjective E
  haveI : IsCyclic (H ⧸ E) := isCyclic_of_surjective _ hsurj
  haveI : Group.IsSolvable (H ⧸ E) := Group.isSolvable_of_comm (IsCyclic.commGroup.mul_comm)
  exact Group.isSolvable_of_ker_le_range E.subtype (QuotientGroup.mk' E)
    (by rw [QuotientGroup.ker_mk', Subgroup.range_subtype])

end Group

/-! ### Images of solvable subgroups -/

namespace Subgroup

variable {G G' : Type*} [Group G] [Group G']

/-- The image of a solvable subgroup is solvable. -/
theorem isSolvable_map (f : G →* G') {H : Subgroup G} (h : Group.IsSolvable H) :
    Group.IsSolvable (H.map f) :=
  Group.isSolvable_of_surjective (f := f.subgroupMap H) (f.subgroupMap_surjective H)

theorem isSolvable_map_iff_of_injective {f : G →* G'} (hf : Function.Injective f)
    (H : Subgroup G) : Group.IsSolvable (H.map f) ↔ Group.IsSolvable H :=
  ⟨fun h => Group.isSolvable_of_mulEquiv (H.equivMapOfInjective f hf) h, isSolvable_map f⟩

end Subgroup

/-! ### The derived series of a subgroup, computed in the ambient group -/

namespace Subgroup

open scoped commutatorElement Pointwise

variable {G : Type*} [Group G]

/-- The derived series `X, [X, X], …` of a subgroup `X`, as subgroups of `G`; it is the image of
`derivedSeries X` (`map_subtype_derivedSeries_eq`). -/
def derivedSeriesIn (X : Subgroup G) : ℕ → Subgroup G
  | 0 => X
  | n + 1 => ⁅derivedSeriesIn X n, derivedSeriesIn X n⁆

theorem derivedSeriesIn_zero (X : Subgroup G) : derivedSeriesIn X 0 = X := rfl

theorem derivedSeriesIn_succ (X : Subgroup G) (n : ℕ) :
    derivedSeriesIn X (n + 1) = ⁅derivedSeriesIn X n, derivedSeriesIn X n⁆ := rfl

theorem derivedSeriesIn_succ_le (X : Subgroup G) (n : ℕ) :
    derivedSeriesIn X (n + 1) ≤ derivedSeriesIn X n :=
  commutator_le_self _

theorem derivedSeriesIn_antitone (X : Subgroup G) : Antitone (derivedSeriesIn X) :=
  antitone_nat_of_succ_le (derivedSeriesIn_succ_le X)

theorem derivedSeriesIn_le_self (X : Subgroup G) (n : ℕ) : derivedSeriesIn X n ≤ X :=
  derivedSeriesIn_antitone X (Nat.zero_le n)

theorem derivedSeriesIn_mono {X Y : Subgroup G} (h : X ≤ Y) :
    ∀ n, derivedSeriesIn X n ≤ derivedSeriesIn Y n
  | 0 => h
  | n + 1 => commutator_mono (derivedSeriesIn_mono h n) (derivedSeriesIn_mono h n)

theorem derivedSeriesIn_derivedSeriesIn (X : Subgroup G) (n : ℕ) :
    ∀ m, derivedSeriesIn (derivedSeriesIn X n) m = derivedSeriesIn X (n + m)
  | 0 => rfl
  | m + 1 => by rw [derivedSeriesIn_succ, derivedSeriesIn_derivedSeriesIn X n m]; rfl

theorem derivedSeriesIn_bot : ∀ n, derivedSeriesIn (⊥ : Subgroup G) n = ⊥
  | 0 => rfl
  | n + 1 => by rw [derivedSeriesIn_succ, derivedSeriesIn_bot n]; exact commutator_bot_left _

/-- A perfect subgroup of `X` lies in every term of the derived series of `X`. -/
theorem le_derivedSeriesIn_of_commutator_eq {L X : Subgroup G} (hL : ⁅L, L⁆ = L) (h : L ≤ X) :
    ∀ n, L ≤ derivedSeriesIn X n
  | 0 => h
  | n + 1 => calc L = ⁅L, L⁆ := hL.symm
      _ ≤ ⁅derivedSeriesIn X n, derivedSeriesIn X n⁆ :=
        commutator_mono (le_derivedSeriesIn_of_commutator_eq hL h n)
          (le_derivedSeriesIn_of_commutator_eq hL h n)

theorem derivedSeriesIn_map {G' : Type*} [Group G'] (f : G →* G') (X : Subgroup G) :
    ∀ n, derivedSeriesIn (X.map f) n = (derivedSeriesIn X n).map f
  | 0 => rfl
  | n + 1 => by rw [derivedSeriesIn_succ, derivedSeriesIn_succ, derivedSeriesIn_map f X n,
      map_commutator]

theorem derivedSeriesIn_top : ∀ n, derivedSeriesIn (⊤ : Subgroup G) n = derivedSeries G n
  | 0 => rfl
  | n + 1 => by rw [derivedSeriesIn_succ, derivedSeries_succ, derivedSeriesIn_top n]

theorem map_subtype_derivedSeries_eq (X : Subgroup G) :
    ∀ n, (derivedSeries X n).map X.subtype = derivedSeriesIn X n
  | 0 => by rw [derivedSeries_zero, ← MonoidHom.range_eq_map, range_subtype]; rfl
  | n + 1 => by
    rw [derivedSeries_succ, map_commutator, map_subtype_derivedSeries_eq X n]; rfl

theorem isSolvable_iff_exists_derivedSeriesIn_eq_bot (X : Subgroup G) :
    Group.IsSolvable X ↔ ∃ n, derivedSeriesIn X n = ⊥ := by
  rw [Group.isSolvable_def]
  refine exists_congr fun n => ?_
  rw [← map_subtype_derivedSeries_eq, map_eq_bot_iff_of_injective _ X.subtype_injective]

/-- `K / Q` is solvable iff some term of the derived series of `K` lies in `Q`. -/
theorem isSolvable_quotient_subgroupOf_iff {Q K : Subgroup G} [(Q.subgroupOf K).Normal] :
    Group.IsSolvable (K ⧸ Q.subgroupOf K) ↔ ∃ n, derivedSeriesIn K n ≤ Q := by
  rw [Group.isSolvable_def]
  refine exists_congr fun n => ?_
  rw [← map_derivedSeries_eq (QuotientGroup.mk'_surjective (Q.subgroupOf K)) n,
    map_eq_bot_iff, QuotientGroup.ker_mk', ← map_subtype_derivedSeries_eq,
    map_le_iff_le_comap]
  rfl

/-- **The commutator of a product.** If `A` normalizes `B`, then `[AB, AB] ≤ [A, A] B`. -/
theorem commutator_sup_le_of_le_normalizer {A B : Subgroup G}
    (hN : A ≤ normalizer (B : Set G)) : ⁅A ⊔ B, A ⊔ B⁆ ≤ ⁅A, A⁆ ⊔ B := by
  have h : ∀ a ∈ A, ∀ b ∈ B, a * b * a⁻¹ ∈ B := fun a ha b hb =>
    (mem_normalizer_iff.mp (hN ha) b).mp hb
  have hcoe : ((A ⊔ B : Subgroup G) : Set G) = (A : Set G) * (B : Set G) :=
    coe_mul_of_left_le_normalizer_right A B hN
  rw [commutator_le]
  intro x hx y hy
  have hx' : x ∈ (A : Set G) * (B : Set G) := hcoe ▸ hx
  have hy' : y ∈ (A : Set G) * (B : Set G) := hcoe ▸ hy
  obtain ⟨a, ha, b, hb, rfl⟩ := hx'
  obtain ⟨a', ha', b', hb', rfl⟩ := hy'
  have e : ⁅a * b, a' * b'⁆ = (a * (b * (a' * (b' * b⁻¹) * a'⁻¹)) * a⁻¹) * ⁅a, a'⁆ *
      (a' * b'⁻¹ * a'⁻¹) := by
    simp only [commutatorElement_def]; group
  rw [e]
  refine mul_mem (mul_mem (mem_sup_right ?_) (mem_sup_left (commutator_mem_commutator ha ha')))
    (mem_sup_right (h a' ha' _ (B.inv_mem hb')))
  exact h a ha _ (B.mul_mem hb (h a' ha' _ (B.mul_mem hb' (B.inv_mem hb))))

/-- If `A` normalizes `B`, the derived series of `A ⊔ B` lies in that of `A`, times `B`. -/
theorem derivedSeriesIn_sup_le {A B : Subgroup G} (h : A ≤ normalizer (B : Set G)) :
    ∀ n, derivedSeriesIn (A ⊔ B) n ≤ derivedSeriesIn A n ⊔ B
  | 0 => le_rfl
  | n + 1 => (commutator_mono (derivedSeriesIn_sup_le h n) (derivedSeriesIn_sup_le h n)).trans
      (commutator_sup_le_of_le_normalizer ((derivedSeriesIn_le_self A n).trans h))

section Finite

variable [Finite G]

/-- In a finite group the derived series of a subgroup stabilizes. -/
theorem exists_derivedSeriesIn_stable (X : Subgroup G) :
    ∃ k, ∀ m, k ≤ m → derivedSeriesIn X m = derivedSeriesIn X k := by
  have hex : ∃ k, derivedSeriesIn X (k + 1) = derivedSeriesIn X k := by
    by_contra hne
    push_neg at hne
    have hc : ∀ n, Nat.card (derivedSeriesIn X n) + n ≤ Nat.card X := by
      intro n
      induction n with
      | zero => simp [derivedSeriesIn_zero]
      | succ n ih =>
        have hle := derivedSeriesIn_succ_le X n
        have hlt : Nat.card (derivedSeriesIn X (n + 1)) < Nat.card (derivedSeriesIn X n) := by
          refine lt_of_le_of_ne (card_le_of_le hle) fun hc => hne n ?_
          exact eq_of_le_of_card_ge hle hc.ge
        omega
    have := hc (Nat.card X + 1)
    omega
  obtain ⟨k, hk⟩ := hex
  have hj : ∀ j, derivedSeriesIn X (k + j) = derivedSeriesIn X k := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih => rw [← add_assoc, derivedSeriesIn_succ, ih, ← derivedSeriesIn_succ, hk]
  refine ⟨k, fun m hm => ?_⟩
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hm
  exact hj j

/-- The stable term of the derived series is perfect. -/
theorem commutator_derivedSeriesIn_of_stable {X : Subgroup G} {k : ℕ}
    (hk : ∀ m, k ≤ m → derivedSeriesIn X m = derivedSeriesIn X k) :
    ⁅derivedSeriesIn X k, derivedSeriesIn X k⁆ = derivedSeriesIn X k := by
  rw [← derivedSeriesIn_succ, hk (k + 1) (Nat.le_succ k)]

end Finite

end Subgroup

/-! ### Solvable simple groups -/

/-- A solvable simple finite group has prime order. -/
theorem IsSimpleGroup.exists_prime_card_of_isSolvable {G : Type*} [Group G] [Finite G]
    [IsSimpleGroup G] (hsol : Group.IsSolvable G) : ∃ p, p.Prime ∧ Nat.card G = p := by
  have hcomm := (IsSimpleGroup.comm_iff_isSolvable).mpr hsol
  have h1 : Nat.card G ≠ 1 := fun h => by
    have : Subsingleton G := (Nat.card_eq_one_iff_unique.mp h).1
    exact not_nontrivial G inferInstance
  set p := (Nat.card G).minFac
  have hp : p.Prime := Nat.minFac_prime h1
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := G) p (Nat.minFac_dvd _)
  have hnormal : (Subgroup.zpowers x).Normal :=
    ⟨fun n hn g => by rwa [hcomm g n, mul_assoc, mul_inv_cancel, mul_one]⟩
  have hne : Subgroup.zpowers x ≠ ⊥ := by
    intro h
    have : x = 1 := by
      have := Subgroup.mem_zpowers x; rw [h] at this; exact this
    rw [this, orderOf_one] at hx
    exact hp.one_lt.ne hx
  have htop := (IsSimpleGroup.eq_bot_or_eq_top_of_normal (Subgroup.zpowers x)).resolve_left hne
  refine ⟨p, hp, ?_⟩
  rw [← Subgroup.card_top (G := G), ← htop, Nat.card_zpowers, hx]

namespace Subgroup

variable {G : Type*} [Group G]

open scoped Pointwise

/-- If `g` normalizes `M`, the quotient of `⟨g⟩ ⊔ M` by `M` is commutative, hence solvable. -/
theorem isSolvable_quotient_zpowers_sup (M : Subgroup G) {g : G}
    (hg : g ∈ Subgroup.normalizer (M : Set G)) :
    let K := Subgroup.zpowers g ⊔ M
    ∀ (_ : (M.subgroupOf K).Normal), Group.IsSolvable (K ⧸ M.subgroupOf K) := by
  intro K _
  have hle : Subgroup.zpowers g ≤ Subgroup.normalizer (M : Set G) := (Subgroup.zpowers_le).mpr hg
  have hcoe : ((K : Subgroup G) : Set G) = (Subgroup.zpowers g : Set G) * (M : Set G) :=
    Subgroup.coe_mul_of_left_le_normalizer_right _ _ hle
  -- every element of `K ⧸ M` is the class of a power of `g`
  have hrep : ∀ x : K, ∃ a : ℤ, ∃ ha : g ^ a ∈ K,
      (x : K ⧸ M.subgroupOf K) = ((⟨g ^ a, ha⟩ : K) : K ⧸ M.subgroupOf K) := by
    intro x
    have hx : (x : G) ∈ (Subgroup.zpowers g : Set G) * (M : Set G) := hcoe ▸ x.2
    obtain ⟨u, ⟨a, rfl⟩, m, hm, hum⟩ := hx
    have ha : g ^ a ∈ K := Subgroup.mem_sup_left (Subgroup.zpow_mem_zpowers g a)
    have hmK : m ∈ K := Subgroup.mem_sup_right hm
    refine ⟨a, ha, ?_⟩
    rw [QuotientGroup.eq]
    show x⁻¹ * (⟨g ^ a, ha⟩ : K) ∈ M.subgroupOf K
    rw [Subgroup.mem_subgroupOf]
    simp only [Subgroup.coe_mul, Subgroup.coe_inv]
    rw [← hum, mul_inv_rev, mul_assoc, inv_mul_cancel, mul_one]
    exact inv_mem hm
  refine Group.isSolvable_of_comm fun p q => ?_
  induction p using QuotientGroup.induction_on with | H x => ?_
  induction q using QuotientGroup.induction_on with | H y => ?_
  obtain ⟨a, ha, hx⟩ := hrep x
  obtain ⟨b, hb, hy⟩ := hrep y
  rw [hx, hy, ← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul]
  congr 1
  ext
  simp only [Subgroup.coe_mul, ← zpow_add, add_comm]

end Subgroup
