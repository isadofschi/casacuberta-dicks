/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.PermComplex.Relative
import CDCompact.OS.Chain.Nerve
import CDCompact.Shared.AlgebraicTopology.OrderComplex.TopCone

/-!
# The singular part `X' = ⋃_{1 ≠ H} X^H`

* `exactAt_union_fix`: if every `X^H`, `H ∈ Fam`, is exact, `Fam` has a largest member `K`, and the
  largest member of `Fam` fixing a cell is `G_σ ⊓ K`, then `⋃_{H ∈ Fam} X^H` is exact. This is the
  nerve lemma (`Nerve.exactAt_gnerve_rev`) with a cone as nerve (`Nerve.exactAt_cone_top`).
* `singFam`: the cells with nontrivial isotropy, together with the augmentation. For a finite
  group with every nontrivial fixed part exact it is an exact `G`-subcomplex (`singFam_exact`,
  `singFam_isGSub`), and `G` acts freely off it (`free_off_singFam`).
-/

open Set Finsupp MulAction CDCompact.Nerve

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G] {C : PermComplex.{0} G ℤ}

/-- The covering by the fixed parts of the members of `Fam`. -/
def fixCov (C : PermComplex.{0} G ℤ) (Fam : Set (Subgroup G)) (H : Fam) : ∀ n, Set (C.S n) :=
  fun n => C.FixOf ((H.1 : Subgroup G) : Set G) n

/-- **A union of exact fixed parts over a family with a top member is exact.** -/
theorem exactAt_union_fix (hA : C.IsAug) {Fam : Set (Subgroup G)} {K : Subgroup G} (hK : K ∈ Fam)
    (hKtop : ∀ H ∈ Fam, H ≤ K) (hexact : ∀ H ∈ Fam, C.FixExact (H : Set G))
    (hmax : ∀ n (s : C.S (n + 2)) (H : Subgroup G), H ∈ Fam → H ≤ stabilizer G s →
      stabilizer G s ⊓ K ∈ Fam) (m : ℕ) :
    ExactAt C.d (fun n => supported ℤ ℤ (gCov (C.fixCov Fam) n)) m := by
  have hE : GNerveCover C.d (C.fixCov Fam) :=
    { anti := fun h m => fixOf_anti h m
      one := fun _ => fixOf_one hA _
      closed := fun _ _ _ hσ => C.d_mem_fixOf _ (single_mem_supported ℤ (1 : ℤ) hσ)
      max := fun n s hs => by
        obtain ⟨_, ⟨H, rfl⟩, hsH⟩ := hs
        have hle : H.1 ≤ stabilizer G s := mem_fixOf_iff_le.mp hsH
        exact ⟨⟨_, hmax n s H.1 H.2 hle⟩, mem_fixOf_iff_le.mpr inf_le_left,
          fun β hβ => le_inf (mem_fixOf_iff_le.mp hβ) (hKtop _ β.2)⟩
      acyc := fun H m => hexact H.1 H.2 m }
  have hΔ : ExactAt (C := fun n => oS Fam n →₀ ℤ) (od Fam) (fun _ => ⊤) m := by
    refine exactAt_of_embed (OrderEmbedding.subtype (· ∈ Fam)) m ?_
    have hr : range (OrderEmbedding.subtype (· ∈ Fam)) = Fam := Subtype.range_coe
    rw [hr]
    exact exactAt_cone_top hK hKtop m
  haveI : Nonempty Fam := ⟨⟨K, hK⟩⟩
  obtain ⟨u, hu⟩ := hA.point
  haveI : Unique (C.S 1) := ⟨⟨u⟩, hu⟩
  exact exactAt_gnerve_rev hA.empty0 C.dd hE m hΔ

/-- The nontrivial subgroups. -/
def ntriv (G : Type) [Group G] : Set (Subgroup G) := {H | H ≠ ⊥}

/-- The singular part: cells with nontrivial isotropy (and the augmentation). -/
def singFam (C : PermComplex.{0} G ℤ) : ∀ n, Set (C.S n) := gCov (C.fixCov (ntriv G))

lemma mem_singFam_iff {n : ℕ} (s : C.S n) :
    s ∈ C.singFam n ↔ ∃ H : Subgroup G, H ≠ ⊥ ∧ H ≤ stabilizer G s := by
  constructor
  · rintro ⟨_, ⟨H, rfl⟩, hsH⟩
    exact ⟨H.1, H.2, mem_fixOf_iff_le.mp hsH⟩
  · rintro ⟨H, hH, hle⟩
    exact mem_iUnion.mpr ⟨⟨H, hH⟩, mem_fixOf_iff_le.mpr hle⟩

/-- **`X'` is exact** when every nontrivial fixed part is (`G ≠ 1`). -/
theorem singFam_exact (hA : C.IsAug) (hG : (⊤ : Subgroup G) ≠ ⊥)
    (hfix : ∀ H : Subgroup G, H ≠ ⊥ → C.FixExact (H : Set G)) (m : ℕ) :
    ExactAt C.d (fun n => supported ℤ ℤ (C.singFam n)) m :=
  exactAt_union_fix hA (Fam := ntriv G) (K := ⊤) hG (fun _ _ => le_top) hfix
    (fun _ s H hH hle => by
      rw [inf_top_eq]
      exact fun h => hH (le_bot_iff.mp (h ▸ hle))) m

/-- `X'` is a `G`-subcomplex. -/
theorem singFam_isGSub : C.IsGSub C.singFam where
  inv n g s hs := by
    rw [mem_singFam_iff] at hs ⊢
    obtain ⟨H, hH, hle⟩ := hs
    refine ⟨H.map (MulAut.conj g).toMonoidHom, fun h => hH ?_, ?_⟩
    · rw [eq_bot_iff] at h ⊢
      intro x hx
      have := h (Subgroup.mem_map_of_mem _ hx)
      rw [Subgroup.mem_bot] at this ⊢
      simpa [MulAut.conj_apply] using this
    · rintro _ ⟨x, hx, rfl⟩
      rw [mem_stabilizer_iff]
      change (g * x * g⁻¹) • g • s = g • s
      rw [mul_smul, mul_smul, inv_smul_smul, mem_stabilizer_iff.mp (hle hx)]
  closed n s hs := by
    obtain ⟨_, ⟨H, rfl⟩, hsH⟩ := hs
    exact supported_mono (subset_iUnion_of_subset H subset_rfl)
      (C.d_mem_fixOf _ (single_mem_supported ℤ (1 : ℤ) hsH))

/-- **`G` acts freely off `X'`.** -/
theorem free_off_singFam {n : ℕ} (s : C.S n) (hs : s ∉ C.singFam n) (g : G) (hg : g • s = s) :
    g = 1 := by
  by_contra hne
  refine hs ((mem_singFam_iff s).mpr ⟨Subgroup.zpowers g, ?_, ?_⟩)
  · rwa [Ne, Subgroup.zpowers_eq_bot]
  · rw [Subgroup.zpowers_le]
    exact mem_stabilizer_iff.mpr hg

end CDCompact.Smith.PermComplex
