/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S2.Lemma23
import CDCompact.OS.S0.NerveLemma01
import CDCompact.OS.S0.NerveLemma01CW

/-!
# [OS02, Prop. 1.3], homology form

For an H-universal `(G, F)`-complex `X` and a set `𝓗` of subgroups, `X^𝓗` is covered by the
fixed subcomplexes `X^K`, `K ∈ F_{≥𝓗}`. This cover satisfies the hypotheses of the nerve lemma
(`Nerve.NerveCover`):
* `K ≤ K'` gives `X^{K'} ⊆ X^K`;
* the largest index of a cell `σ` is its isotropy group `G_σ`, which lies in `F_{≥𝓗}`;
* each `X^K` (`K ∈ F`) is acyclic.

So the chain-level nerve lemma `Nerve.gnerve_qiso` ([OS02, Lemma 0.1], homology part) gives a
chain map `Δ(F_{≥𝓗}) → X^𝓗` that is a homology isomorphism in every degree (`osProp13_qiso`).

This is the homology half of [OS02, Prop. 1.3] (H-universal case). The `G`-map `X → |N(F)|`
and the homotopy statement for universal complexes are not formalized.
-/

open Set Topology Topology.RelCWComplex MulAction Finsupp CDCompact.Smith CDCompact.Nerve

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- **The nerve lemma, homology isomorphism, for a CW covering.** -/
theorem Nerve.nerve_qiso {C : Set X} [CWComplex C] {ι : Type} [PartialOrder ι] [Nonempty ι]
    {E : ι → CWComplex.Subcomplex C} (hE : NerveCover E) :
    ∃ ψ : ∀ n, (oS ι n →₀ ℤ) →ₗ[ℤ] (cS C n →₀ ℤ),
      (∀ n x, ψ n x ∈ supported ℤ ℤ (covCells E n)) ∧
      (∀ n x, cd C ℤ n (ψ (n + 1) x) = ψ n (od ι n x)) ∧
      ∀ m, QIsoAt (od ι) (cd C ℤ) (fun _ => ⊤) (fun n => supported ℤ ℤ (covCells E n)) ψ m :=
  haveI : Unique (cS C 1) := inferInstanceAs (Unique PUnit)
  gnerve_qiso (inferInstanceAs (IsEmpty PEmpty)) (fun n x => cd_cd ℤ n x) hE.toG

variable {G : Type} [Group G] [Finite G] {C : Set X} [CWComplex C] [MulAction G C]
  (hadm : IsAdmissibleAction G C)

/-- The covering of `X^𝓗` by the `X^K`, `K ∈ F_{≥𝓗}`. -/
noncomputable def famCover (F 𝓗 : Set (Subgroup G)) (K : famGe F 𝓗) :
    CWComplex.Subcomplex C :=
  fixedSubcomplex hadm K.1

lemma mem_subCells_famCover {F 𝓗 : Set (Subgroup G)} (K : famGe F 𝓗) (n : ℕ)
    (s : cS C (n + 2)) :
    s ∈ subCells (famCover hadm F 𝓗 K) (n + 2) ↔ K.1 ≤ Segev.cellStab hadm s := by
  rw [famCover, subCells_fixedSubcomplex]
  exact Segev.mem_fixedCells_iff_le hadm

/-- **The covering satisfies the nerve hypotheses.** -/
theorem nerveCover_famCover {F : Set (Subgroup G)} (hU : IsHUniversal G C F)
    (𝓗 : Set (Subgroup G)) : NerveCover (famCover hadm F 𝓗) where
  anti {K K'} hKK' m := by
    match m with
    | 0 => exact fun s _ => PEmpty.elim (s : PEmpty)
    | 1 => exact fun s _ => by rw [subCells_one]; trivial
    | n + 2 =>
      intro s hs
      rw [mem_subCells_famCover] at hs ⊢
      exact le_trans hKK' hs
  max n s hs := by
    obtain ⟨_, ⟨K, rfl⟩, hsK⟩ := hs
    rw [mem_subCells_famCover] at hsK
    obtain ⟨hKF, H, hH, hHK⟩ := K.2
    refine ⟨⟨Segev.cellStab hadm s, cellStab_mem hadm hU.1 s, H, hH, hHK.trans hsK⟩, ?_,
      fun β hβ => ?_⟩
    · rw [mem_subCells_famCover]
    · rw [mem_subCells_famCover] at hβ
      exact hβ
  acyc K m := by
    have h := (exact_cd_iff ℤ (Y := (fixedSubcomplex hadm K.1 : Set X))).mpr
      (by rw [coe_fixedSubcomplex]; exact hU.2 K.1 K.2.1) m
    exact (exactAt_subcomplex_iff (fixedSubcomplex hadm K.1) m).mp h

/-- The cells of `X^𝓗` are those whose isotropy lies in `F_{≥𝓗}`. -/
lemma mem_covCells_famCover {F : Set (Subgroup G)} (hU : IsHUniversal G C F)
    (𝓗 : Set (Subgroup G)) (n : ℕ) (s : cS C (n + 2)) :
    s ∈ covCells (famCover hadm F 𝓗) (n + 2) ↔ Segev.cellStab hadm s ∈ famGe F 𝓗 := by
  constructor
  · rintro ⟨_, ⟨K, rfl⟩, hsK⟩
    rw [mem_subCells_famCover] at hsK
    obtain ⟨_, H, hH, hHK⟩ := K.2
    exact ⟨cellStab_mem hadm hU.1 s, H, hH, hHK.trans hsK⟩
  · intro h
    exact mem_iUnion.mpr ⟨⟨_, h⟩, (mem_subCells_famCover hadm _ n s).mpr le_rfl⟩

/-- **[OS02, Prop. 1.3], homology form.** For an H-universal `(G, F)`-complex and a set `𝓗` with
`F_{≥𝓗} ≠ ∅`, there is a chain map from the order complex of `F_{≥𝓗}` to the cellular chains of
`X^𝓗` (the cells with isotropy in `F_{≥𝓗}`) that is a homology isomorphism in every degree. -/
theorem osProp13_qiso {F : Set (Subgroup G)} (hU : IsHUniversal G C F) (𝓗 : Set (Subgroup G))
    (hne : (famGe F 𝓗).Nonempty) :
    ∃ ψ : ∀ n, (oS (famGe F 𝓗) n →₀ ℤ) →ₗ[ℤ] (cS C n →₀ ℤ),
      (∀ n x, ψ n x ∈ supported ℤ ℤ (covCells (famCover hadm F 𝓗) n)) ∧
      (∀ n x, cd C ℤ n (ψ (n + 1) x) = ψ n (od (famGe F 𝓗) n x)) ∧
      ∀ m, QIsoAt (od (famGe F 𝓗)) (cd C ℤ) (fun _ => ⊤)
        (fun n => supported ℤ ℤ (covCells (famCover hadm F 𝓗) n)) ψ m :=
  haveI : Nonempty (famGe F 𝓗) := hne.to_subtype
  Nerve.nerve_qiso (nerveCover_famCover hadm hU 𝓗)

/-- **Exactness transfer** (the form used by [OS02, 1.4, 1.8, 3.2, 5.7]): `X^𝓗` and `N(F_{≥𝓗})`
are exact in the same degrees. -/
theorem osProp13_exact_iff {F : Set (Subgroup G)} (hU : IsHUniversal G C F)
    (𝓗 : Set (Subgroup G)) (hne : (famGe F 𝓗).Nonempty) (m : ℕ) :
    ExactAt (C := fun n => oS (famGe F 𝓗) n →₀ ℤ) (od (famGe F 𝓗)) (fun _ => ⊤) m ↔
      ExactAt (cd C ℤ) (fun n => supported ℤ ℤ (covCells (famCover hadm F 𝓗) n)) m := by
  obtain ⟨ψ, hψ, hchain, hq⟩ := osProp13_qiso hadm hU 𝓗 hne
  exact exactAt_iff_of_qisoAt (hq m) (fun x _ => hψ _ x) (fun v _ => hψ _ v)
    (fun x _ => hchain _ x) (fun v _ => hchain _ v)

end CDCompact
