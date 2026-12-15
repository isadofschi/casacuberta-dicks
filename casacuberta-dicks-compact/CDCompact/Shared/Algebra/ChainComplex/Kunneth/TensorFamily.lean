/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.Kunneth.TensorExact

/-!
# Exactness for subfamilies of cells

Reusable lemmas about chain complexes of free ℤ-modules `S n →₀ ℤ` with a family of cells
`P n ⊆ S n` closed under `d`:
* `mapDomain_val_mem`, `subtypeDomain_mapDomain_val`: the subtype bookkeeping;
* `exists_homotopy_family`: if the chains supported on `P` form an exact complex with `P 0 = ∅`,
  there is a contracting homotopy preserving `P`;
* `exactAt_union`: **Mayer–Vietoris**: `P ∪ Q` is exact if `P`, `Q` and `P ∩ Q` are (with
  `S 0 = ∅`);
* `exactAt_biUnion`: a finite union of exact families, indexed by a `⊔`-closed set with
  `X a ∩ X b = X (a ⊔ b)`, is exact.
-/

open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex

open CDCompact.ChainComplex

namespace CDCompact.Smith.PermComplex.Tensor

section Family

variable {S : ℕ → Type} {d : ∀ n, (S (n + 1) →₀ ℤ) →ₗ[ℤ] (S n →₀ ℤ)}

lemma mapDomain_val_mem {α : Type} {P : Set α} (y : ↥P →₀ ℤ) :
    mapDomain Subtype.val y ∈ supported ℤ ℤ P := by
  have := Comb.mapDomain_mem_image (Subtype.val : ↥P → α) (P := Set.univ) (z := y)
    (by rw [supported_univ]; exact Submodule.mem_top)
  exact supported_mono (by rintro _ ⟨a, -, rfl⟩; exact a.2) this

lemma subtypeDomain_mapDomain_val {α : Type} {P : Set α} (y : ↥P →₀ ℤ) :
    subtypeDomain (· ∈ P) (mapDomain Subtype.val y) = y := by
  ext a
  rw [subtypeDomain_apply, mapDomain_apply_of_injective Subtype.val_injective]

/-- **Contracting homotopy for a family of cells.** If the chains supported on `P` (closed
under `d`, with `P 0 = ∅`) form an exact complex, there are maps `h n` preserving `P` with
`d h + h d = id` on chains supported on `P`. -/
theorem exists_homotopy_family (dd : ∀ n x, d n (d (n + 1) x) = 0) (P : ∀ n, Set (S n))
    (hP : ∀ n (x : S (n + 1) →₀ ℤ), x ∈ supported ℤ ℤ (P (n + 1)) → d n x ∈ supported ℤ ℤ (P n))
    (h0 : IsEmpty ↥(P 0)) (hex : ∀ m, ExactAt d (fun n => supported ℤ ℤ (P n)) m) :
    ∃ h : ∀ n, (S n →₀ ℤ) →ₗ[ℤ] (S (n + 1) →₀ ℤ),
      (∀ n x, h n x ∈ supported ℤ ℤ (P (n + 1))) ∧
      ∀ n (x : S (n + 1) →₀ ℤ), x ∈ supported ℤ ℤ (P (n + 1)) →
        d (n + 1) (h (n + 1) x) + h n (d n x) = x := by
  -- the subtype complex
  have hdd' : ∀ n x, dRes d P n (dRes d P (n + 1) x) = 0 := fun n x => by
    apply mapDomain_injective Subtype.val_injective
    rw [← dRes_comm hP, ← dRes_comm hP, dd, mapDomain_zero]
  have hex' : ∀ m, ExactAt (C := fun n => ↥(P n) →₀ ℤ) (dRes d P) (fun _ => ⊤) m := fun m => by
    have h := Comb.exactAt_iff_of_injective (dA := dRes d P) (dB := d)
      (fun n => (Subtype.val : ↥(P n) → S n)) (fun _ => Subtype.val_injective)
      (dRes_comm hP) (fun _ => Set.univ) m
    simp only [supported_univ, Set.image_univ, Subtype.range_coe] at h
    exact h.mpr (hex m)
  obtain ⟨h', hh'⟩ := exists_homotopy_raw (S := fun n => ↥(P n)) (d := dRes d P) hdd' h0 hex'
  refine ⟨fun n => Finsupp.lmapDomain ℤ ℤ Subtype.val ∘ₗ h' n ∘ₗ Finsupp.lsubtypeDomain (P n),
    fun n x => mapDomain_val_mem _, fun n x hx => ?_⟩
  set x' := subtypeDomain (· ∈ P (n + 1)) x
  have hx' : mapDomain Subtype.val x' = x := mapDomain_subtypeDomain_subtype hx
  have hdx : subtypeDomain (· ∈ P n) (d n x) = dRes d P n x' := by
    rw [← hx', dRes_comm hP, subtypeDomain_mapDomain_val]
  simp only [LinearMap.comp_apply, lmapDomain_apply, lsubtypeDomain_apply]
  rw [hdx, dRes_comm hP, ← mapDomain_add, hh', hx']

/-! ### Closure and Mayer–Vietoris -/

/-- Closure under `d` can be checked on single cells. -/
lemma closed_of_single (T : ∀ n, Set (S n))
    (h : ∀ n, ∀ c ∈ T (n + 1), d n (single c 1) ∈ supported ℤ ℤ (T n)) (n : ℕ)
    (x : S (n + 1) →₀ ℤ) (hx : x ∈ supported ℤ ℤ (T (n + 1))) : d n x ∈ supported ℤ ℤ (T n) := by
  have : supported ℤ ℤ (T (n + 1)) ≤ (supported ℤ ℤ (T n)).comap (d n) := by
    rw [supported_eq_span_single, Submodule.span_le]
    rintro _ ⟨c, hc, rfl⟩
    exact h n c hc
  exact this hx

/-- **Mayer–Vietoris for exactness**: `P ∪ Q` is exact if `P`, `Q` and `P ∩ Q` are. -/
theorem exactAt_union (dd : ∀ n x, d n (d (n + 1) x) = 0) (h0 : IsEmpty (S 0))
    (P Q : ∀ n, Set (S n))
    (hP : ∀ n (x : S (n + 1) →₀ ℤ), x ∈ supported ℤ ℤ (P (n + 1)) → d n x ∈ supported ℤ ℤ (P n))
    (hQ : ∀ n (x : S (n + 1) →₀ ℤ), x ∈ supported ℤ ℤ (Q (n + 1)) → d n x ∈ supported ℤ ℤ (Q n))
    (hPe : ∀ m, ExactAt d (fun n => supported ℤ ℤ (P n)) m)
    (hQe : ∀ m, ExactAt d (fun n => supported ℤ ℤ (Q n)) m)
    (hPQe : ∀ m, ExactAt d (fun n => supported ℤ ℤ (P n ∩ Q n)) m) (m : ℕ) :
    ExactAt d (fun n => supported ℤ ℤ (P n ∪ Q n)) m := by
  intro z hz hdz
  change z ∈ supported ℤ ℤ (P (m + 1) ∪ Q (m + 1)) at hz
  show ∃ w ∈ supported ℤ ℤ (P (m + 2) ∪ Q (m + 2)), d (m + 1) w = z
  rw [supported_union] at hz
  obtain ⟨x, hx, y, hy, rfl⟩ := Submodule.mem_sup.mp hz
  have hdx : d m x ∈ supported ℤ ℤ (P m ∩ Q m) := by
    rw [supported_inter]
    refine ⟨hP m x hx, ?_⟩
    have : d m x = -d m y := by rw [map_add] at hdz; exact eq_neg_of_add_eq_zero_left hdz
    rw [this]
    exact Submodule.neg_mem _ (hQ m y hy)
  -- `d x` bounds in `P ∩ Q`
  obtain ⟨u, hu, hdu⟩ : ∃ u ∈ supported ℤ ℤ (P (m + 1) ∩ Q (m + 1)), d m u = d m x := by
    rcases m with _ | k
    · refine ⟨0, zero_mem _, ?_⟩
      rw [map_zero]
      exact (Finsupp.ext fun a => (h0.false a).elim)
    · exact hPQe k _ hdx (dd k x)
  rw [supported_inter] at hu
  obtain ⟨a, ha, hda⟩ := hPe m (x - u) (Submodule.sub_mem _ hx hu.1)
    (by rw [map_sub, hdu, sub_self])
  obtain ⟨b, hb, hdb⟩ := hQe m (y + u) (Submodule.add_mem _ hy hu.2)
    (by rw [map_add, hdu, add_comm, ← map_add]; exact hdz)
  refine ⟨a + b, ?_, ?_⟩
  · rw [supported_union]
    exact Submodule.add_mem_sup ha hb
  · rw [map_add, hda, hdb]; abel

/-- Exactness of the empty family. -/
lemma exactAt_empty (m : ℕ) : ExactAt d (fun n => supported ℤ ℤ (∅ : Set (S n))) m := by
  intro z hz _
  change z ∈ supported ℤ ℤ (∅ : Set (S (m + 1))) at hz
  rw [supported_empty, Submodule.mem_bot] at hz
  exact ⟨0, zero_mem _, by rw [map_zero, hz]⟩

/-- **Finite unions of exact families.** Let `X a` (`a : L`) be families of cells, closed under
`d`, with `X a ∩ X b = X (a ⊔ b)`, and exact for `a` in an upward closed set `U`. Then any finite
union `⋃_{a ∈ s} X a` with `s ⊆ U` is exact. -/
theorem exactAt_biUnion (dd : ∀ n x, d n (d (n + 1) x) = 0) (h0 : IsEmpty (S 0))
    {L : Type} [SemilatticeSup L] [DecidableEq L] (X : L → ∀ n, Set (S n))
    (hX : ∀ a b n, X a n ∩ X b n = X (a ⊔ b) n)
    (hcl : ∀ a n, ∀ c ∈ X a (n + 1), d n (single c 1) ∈ supported ℤ ℤ (X a n))
    (U : Set L) (hU : ∀ a ∈ U, ∀ b, a ≤ b → b ∈ U)
    (hex : ∀ a ∈ U, ∀ m, ExactAt d (fun n => supported ℤ ℤ (X a n)) m) :
    ∀ (s : Finset L), (↑s : Set L) ⊆ U →
      ∀ m, ExactAt d (fun n => supported ℤ ℤ (⋃ a ∈ s, X a n)) m := by
  intro s
  induction hk : s.card using Nat.strong_induction_on generalizing s with
  | _ k ih =>
  intro hsU m
  rcases s.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · simpa using exactAt_empty m
  set t := s.erase a
  have hsplit : ∀ n, (⋃ b ∈ s, X b n) = X a n ∪ ⋃ b ∈ t, X b n := fun n => by
    rw [← Finset.insert_erase ha, Finset.set_biUnion_insert]
  have hinter : ∀ n, X a n ∩ (⋃ b ∈ t, X b n) = ⋃ c ∈ t.image (a ⊔ ·), X c n := fun n => by
    rw [Set.inter_iUnion₂, Finset.set_biUnion_finset_image]
    simp only [hX]
  have htU : (↑t : Set L) ⊆ U := fun b hb => hsU (Finset.mem_of_mem_erase hb)
  have hiU : (↑(t.image (a ⊔ ·)) : Set L) ⊆ U := by
    intro c hc
    obtain ⟨b, -, rfl⟩ := Finset.mem_image.mp hc
    exact hU a (hsU ha) _ le_sup_left
  have htc : t.card < k := by rw [← hk]; exact Finset.card_erase_lt_of_mem ha
  have hic : (t.image (a ⊔ ·)).card < k := lt_of_le_of_lt Finset.card_image_le htc
  have hclU : ∀ (r : Finset L) n (x : S (n + 1) →₀ ℤ),
      x ∈ supported ℤ ℤ (⋃ b ∈ r, X b (n + 1)) → d n x ∈ supported ℤ ℤ (⋃ b ∈ r, X b n) :=
    fun r => closed_of_single (fun n => ⋃ b ∈ r, X b n) fun n c hc => by
      simp only [Set.mem_iUnion] at hc
      obtain ⟨b, hb, hcb⟩ := hc
      exact supported_mono (Set.subset_biUnion_of_mem (u := fun b => X b n) hb) (hcl b n c hcb)
  have := exactAt_union dd h0 (fun n => X a n) (fun n => ⋃ b ∈ t, X b n)
    (closed_of_single _ (hcl a)) (hclU t) (hex a (hsU ha)) (ih _ htc t rfl htU)
    (fun m' => by
      have := ih _ hic (t.image (a ⊔ ·)) rfl hiU m'
      simpa only [hinter] using this) m
  simpa only [hsplit] using this

end Family

/-! ### Tensor products over families of cells -/

section TensorFam

variable {G : Type} [Group G] (A B : PermComplex.{0} G ℤ)

/-- The bigraded cells with `A`-component in `PA` and `B`-component in `PB`. -/
def Tfam (PA : ∀ n, Set (A.S n)) (PB : ∀ n, Set (B.S n)) : Set (TT A B) :=
  {c | c.2.1 ∈ PA (c.1.1 + 2) ∧ c.2.2 ∈ PB (c.1.2 + 2)}

/-- The same cells inside `tensorC A B`. -/
def TC (PA : ∀ n, Set (A.S n)) (PB : ∀ n, Set (B.S n)) (n : ℕ) : Set ((tensorC A B).S n) :=
  {s | s.1 ∈ Tfam A B PA PB}

variable {A B}

lemma HT_mem_Tfam {PA : ∀ n, Set (A.S n)} {PB : ∀ n, Set (B.S n)}
    (h : ∀ n, (B.S n →₀ ℤ) →ₗ[ℤ] (B.S (n + 1) →₀ ℤ))
    (hhP : ∀ n x, h n x ∈ supported ℤ ℤ (PB (n + 1))) (z : TT A B →₀ ℤ)
    (hz : z ∈ supported ℤ ℤ (Tfam A B PA PB)) : HT A B h z ∈ supported ℤ ℤ (Tfam A B PA PB) := by
  have : supported ℤ ℤ (Tfam A B PA PB) ≤ (supported ℤ ℤ (Tfam A B PA PB)).comap (HT A B h) := by
    conv_lhs => rw [supported_eq_span_single]
    rw [Submodule.span_le]
    rintro _ ⟨⟨⟨i, j⟩, a, b⟩, ⟨ha, -⟩, rfl⟩
    show HT A B h (single (mk A B i j a b) 1) ∈ supported ℤ ℤ (Tfam A B PA PB)
    rw [show single (mk A B i j a b) (1 : ℤ) = tensL A B i j (single a 1) (single b 1) by
      rw [tensL_single, mul_one], HT_tensL]
    exact Submodule.smul_mem _ _ (tensL_mem_supported A B (single_mem_supported ℤ 1 ha)
      (hhP (j + 2) _) _ fun a' ha' b' hb' => ⟨ha', hb'⟩)
  exact this hz

/-- **Exactness of a tensor product over families**: if the chains of `B` supported on `PB`
(closed under `d`, `PB 0 = PB 1 = ∅`) are exact, then so are the chains of `A ⊗ B` on pairs from
`PA × PB`, for any `PA`. -/
theorem tensorC_exact_family (PA : ∀ n, Set (A.S n)) (PB : ∀ n, Set (B.S n))
    (hPB0 : IsEmpty ↥(PB 0)) (hPB1 : IsEmpty ↥(PB 1))
    (hPBcl : ∀ n, ∀ c ∈ PB (n + 1), B.d n (single c 1) ∈ supported ℤ ℤ (PB n))
    (hPBex : ∀ m, ExactAt B.d (fun n => supported ℤ ℤ (PB n)) m) (m : ℕ) :
    ExactAt (tensorC A B).d (fun n => supported ℤ ℤ (TC A B PA PB n)) m := by
  obtain ⟨h, hhP, hh⟩ := exists_homotopy_family B.dd PB (closed_of_single PB hPBcl) hPB0 hPBex
  have hT : ExactAt (C := fun _ => TT A B →₀ ℤ) (fun _ => dT A B)
      (fun n => supported ℤ ℤ (Pg A B n ∩ Tfam A B PA PB)) m := by
    intro z hz hdz
    change z ∈ supported ℤ ℤ (Pg A B (m + 1) ∩ Tfam A B PA PB) at hz
    change dT A B z = 0 at hdz
    rw [supported_inter] at hz
    refine ⟨HT A B h z, ?_, ?_⟩
    · show HT A B h z ∈ supported ℤ ℤ (Pg A B (m + 2) ∩ Tfam A B PA PB)
      rw [supported_inter]
      refine ⟨?_, HT_mem_Tfam h hhP z hz.2⟩
      rcases m with _ | k
      · have hz0 : z = 0 := by
          have := hz.1
          ext c
          by_contra hc
          exact (mem_supported ℤ z).mp this (Finsupp.mem_support_iff.mpr hc)
        rw [hz0, map_zero]; exact zero_mem _
      · exact HT_mem_Q A h k z hz.1
    · have := dT_HT_of_mem PB hPB1 hPBcl hh z
        (supported_mono (fun c (hc : c ∈ Tfam A B PA PB) => hc.2) hz.2)
      rw [hdz, map_zero, add_zero] at this
      exact this
  have hiff := Comb.exactAt_iff_of_injective (dA := (tensorC A B).d) (dB := fun _ => dT A B)
    (fun n => (Subtype.val : (tensorC A B).S n → TT A B)) (fun _ => Subtype.val_injective)
    (fun n x => dT_comm A B n x) (fun n => TC A B PA PB n) m
  refine hiff.mpr ?_
  convert hT using 3 with n
  ext c
  constructor
  · rintro ⟨x, hx, rfl⟩; exact ⟨x.2, hx⟩
  · rintro ⟨hc, hT'⟩; exact ⟨⟨c, hc⟩, hT', rfl⟩

/-- **Fixed parts of a tensor product**: a pair is `K`-fixed iff both components are. -/
lemma tensorC_fixOf (K : Set G) (n : ℕ) :
    (tensorC A B).FixOf K n = TC A B (A.FixOf K) (B.FixOf K) n := by
  ext s
  obtain ⟨⟨⟨i, j⟩, a, b⟩, hs⟩ := s
  constructor
  · intro hK
    refine ⟨fun g hg => ?_, fun g hg => ?_⟩
    · have h1 := congrArg Subtype.val (hK g hg)
      exact (Prod.ext_iff.mp (eq_of_heq (Sigma.mk.inj_iff.mp h1).2)).1
    · have h1 := congrArg Subtype.val (hK g hg)
      exact (Prod.ext_iff.mp (eq_of_heq (Sigma.mk.inj_iff.mp h1).2)).2
  · rintro ⟨ha, hb⟩ g hg
    apply Subtype.ext
    show (⟨(i, j), g • a, g • b⟩ : TT A B) = ⟨(i, j), a, b⟩
    rw [ha g hg, hb g hg]

/-- `C^K ∩ C^{K'} = C^{K ⊔ K'}`. -/
lemma fixOf_inter_sup (C : PermComplex.{0} G ℤ) (H K : Subgroup G) (n : ℕ) :
    C.FixOf (H : Set G) n ∩ C.FixOf (K : Set G) n = C.FixOf ((H ⊔ K : Subgroup G) : Set G) n := by
  ext s
  simp only [Set.mem_inter_iff, mem_fixOf_iff_le, sup_le_iff]

/-- **Exact fixed parts of a tensor product.** -/
theorem tensorC_fixExact (K : Subgroup G) (hB0 : IsEmpty ↥(B.FixOf (K : Set G) 0))
    (hB1 : IsEmpty ↥(B.FixOf (K : Set G) 1)) (hB : B.FixExact (K : Set G)) :
    (tensorC A B).FixExact (K : Set G) := fun m => by
  rw [show (fun n => supported ℤ ℤ ((tensorC A B).FixOf (K : Set G) n)) =
      fun n => supported ℤ ℤ (TC A B (A.FixOf (K : Set G)) (B.FixOf (K : Set G)) n) from
    funext fun n => by rw [tensorC_fixOf]]
  exact tensorC_exact_family _ _ hB0 hB1
    (fun n c hc => B.d_mem_fixOf _ (single_mem_supported ℤ 1 hc)) hB m

/-- **Empty fixed parts**: if `A^K` has no cells of dimension `≥ 0`, then `(A ⊗ B)^K` is empty,
hence exact. -/
theorem tensorC_fixExact_of_empty (K : Subgroup G)
    (hA : ∀ n, A.FixOf (K : Set G) (n + 2) = ∅) : (tensorC A B).FixExact (K : Set G) := fun m => by
  have hE : ∀ n, (tensorC A B).FixOf (K : Set G) n = ∅ := fun n => by
    rw [tensorC_fixOf]
    ext s
    simp only [Set.mem_empty_iff_false, iff_false]
    rintro ⟨ha, -⟩
    rw [hA] at ha
    exact ha
  simp only [hE]
  exact exactAt_empty m

/-! ### The shifted complex -/

/-- **`(C̃[1])^K` is exact if `C^K` is** (`C.S 0 = ∅`). -/
theorem shiftC_fixExact (C : PermComplex.{0} G ℤ) (h0 : IsEmpty (C.S 0)) (K : Set G)
    (hC : C.FixExact K) : (shiftC C).FixExact K := fun m => by
  rcases m with _ | k
  · intro z _ _
    have hz : z = 0 := Finsupp.ext fun a => (h0.false a).elim
    exact ⟨0, zero_mem _, by rw [map_zero, hz]⟩
  · exact hC k

lemma shiftC_fixOf_zero (C : PermComplex.{0} G ℤ) (K : Set G) :
    IsEmpty ↥((shiftC C).FixOf K 0) := ⟨fun s => (s.1 : PEmpty).elim⟩

lemma shiftC_fixOf_one (C : PermComplex.{0} G ℤ) (h0 : IsEmpty (C.S 0)) (K : Set G) :
    IsEmpty ↥((shiftC C).FixOf K 1) := ⟨fun s => h0.false s.1⟩

end TensorFam

end CDCompact.Smith.PermComplex.Tensor
