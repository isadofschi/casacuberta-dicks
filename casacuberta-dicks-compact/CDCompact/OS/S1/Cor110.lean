/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S1.Prop13
import CDCompact.Shared.AlgebraicTopology.OrderComplex.HomologyModule
import CDCompact.Shared.Algebra.ChainComplex.IsolatedNerve

/-!
# [OS02, Prop. 1.9 (a ⇒ d)] and [OS02, Cor. 1.10 (⇒)], chain level

`NerveHomDimLE α m` (`Shared/Algebra/ChainComplex/IsolatedNerve.lean`): the order complex of `α`
is homologically `m`-dimensional. Reduced homology
of the order chains vanishes above `m`, and `H_m` is free. This is the chain-level replacement
for homological dimension of `posetRealization α`.

`nerveHomDimLE_famGe`: if `X` is a `2`-dimensional H-universal `(G, F)`-complex with
`1 ∈ F` (e.g. `F` separating), then `N(F_{≥𝓗})` is homologically `1`-dimensional for every set
`𝓗` of subgroups. The proof:
* Prop. 1.3 (`osProp13_qiso`): `Δ(F_{≥𝓗})` and the cells of `X^𝓗` have the same homology;
* for any family of cells of a `2`-dimensional acyclic complex, `H_{≥2} = 0` and `H_1` is
  free (`Nerve.exactAt_supported_of_ge`, `Nerve.free_hom_two`), and `X = X^1` is acyclic.
-/

open Set Topology Topology.RelCWComplex Finsupp CDCompact.Smith CDCompact.Nerve

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X]

variable {G : Type} [Group G] [Finite G] {C : Set X} [CWComplex C]
  [MulAction G C]

/-- The cells of `X^𝓗` are closed under the boundary. -/
lemma cd_mem_covCells {ι : Type} (E : ι → CWComplex.Subcomplex C) (m : ℕ)
    {x : cS C (m + 1) →₀ ℤ} (hx : x ∈ supported ℤ ℤ (covCells E (m + 1))) :
    cd C ℤ m x ∈ supported ℤ ℤ (covCells E m) := by
  refine Smith.map_mem_of_supported (cd C ℤ m) _ (fun σ hσ => ?_) x hx
  obtain ⟨_, ⟨α, rfl⟩, hσα⟩ := hσ
  exact supported_mono (subset_iUnion (fun α => subCells (E α) m) α)
    (cd_mem_subCells (E α) m (single_mem_supported ℤ 1 hσα))

/-- **[OS02, Prop. 1.9 (a ⇒ d)] / [OS02, Cor. 1.10 (⇒)], chain level.** A `2`-dimensional
H-universal `(G, F)`-complex with `1 ∈ F` makes every `N(F_{≥𝓗})` homologically
`1`-dimensional. -/
theorem nerveHomDimLE_famGe {F : Set (Subgroup G)} (hbot : (⊥ : Subgroup G) ∈ F)
    (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2) (hU : IsHUniversal G C F)
    (𝓗 : Set (Subgroup G)) : NerveHomDimLE (famGe F 𝓗) 1 := by
  rcases (famGe F 𝓗).eq_empty_or_nonempty with he | hne
  · have : IsEmpty (famGe F 𝓗) := by rw [he]; infer_instance
    exact nerveHomDimLE_of_isEmpty _ 1
  have hacC : IsAcyclic C := by
    have := hU.2 ⊥ hbot
    rwa [fixedSet_bot_eq] at this
  have hexC : ∀ m, ExactAt (C := fun n => cS C n →₀ ℤ) (cd C ℤ) (fun _ => ⊤) m :=
    (exact_cd_iff ℤ).mpr hacC
  have hA : ∀ n, 5 ≤ n → IsEmpty (cS C n) := fun n hn => by
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 2 := ⟨n - 2, by omega⟩
    exact hdim k (by omega)
  set S := covCells (famCover hadm F 𝓗)
  refine ⟨fun k hk => ?_, ?_⟩
  · exact (osProp13_exact_iff hadm hU 𝓗 hne (k + 1)).mpr
      (exactAt_supported_of_ge hexC hA S (k + 1) (by omega))
  · obtain ⟨ψ, hψ, hchain, hq⟩ := osProp13_qiso hadm hU 𝓗 hne
    have e := homEquivOfQIsoAt (P := fun _ => ⊤) (PB := fun n => supported ℤ ℤ (S n)) ψ (hq 2)
      (fun x _ => hψ _ x) (fun v _ => hψ _ v) (fun x _ => hchain _ x) (fun v _ => hchain _ v)
    have := free_hom_two hexC hA S
    exact Module.Free.of_equiv e.symm

/-! ### Cor. 1.10, chain-level statement -/

omit [Finite G] in
lemma famAbove_eq_famGe (F : Set (Subgroup G)) (H : Subgroup G) :
    famAbove F H = famGe F {L | H < L} := by
  ext K
  constructor
  · rintro ⟨hKF, hHK⟩
    exact ⟨hKF, K, hHK, le_rfl⟩
  · rintro ⟨hKF, L, hHL, hLK⟩
    exact ⟨hKF, lt_of_lt_of_le hHL hLK⟩

/-- **[OS02, Cor. 1.10], forward implications, chain level.** -/
theorem osCor110Chain_forward {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hU : InU G F) :
    (∀ H ∈ F, NerveHomDimLE (famAbove F H) 1) ∧
      ∀ 𝓗 : Set (Subgroup G), NerveHomDimLE (famGe F 𝓗) 1 := by
  obtain ⟨X, _, _, C, _, _, hadm, hdim, hHU⟩ := hU
  have hbot : (⊥ : Subgroup G) ∈ F := by
    obtain ⟨H, hH⟩ := hF.nonempty
    exact hF.le_mem H hH ⊥ bot_le
  have h𝓗 : ∀ 𝓗 : Set (Subgroup G), NerveHomDimLE (famGe F 𝓗) 1 :=
    fun 𝓗 => nerveHomDimLE_famGe hbot hadm hdim hHU 𝓗
  refine ⟨fun H _ => ?_, h𝓗⟩
  rw [famAbove_eq_famGe]
  exact h𝓗 _

end CDCompact
