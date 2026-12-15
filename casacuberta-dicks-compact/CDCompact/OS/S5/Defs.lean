/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S1.Defs
import CDCompact.Shared.AlgebraicTopology.ExternalTopology
import CDCompact.OS.S5.Cor57
import CDCompact.OS.Chain.Defs
import CDCompact.OS.S3.Lemma32OS
import CDCompact.OS.S1.Lemma14

/-!
# [OS02, §5], chain level: auxiliary notions

Notions used by the chain-level forms of [OS02, §5]; the theorems are stated where they are proved.
As for `OS5.osProp53Chain`, `OS5.osProp54Chain`/`osProp54Perm`, `OS5.osCor57Chain`, everything is
chain level:

* nerves are order complexes `Δ(S)` (`Nerve.oS`, `Nerve.od`), a subset `S` of a poset being
  read through `Nerve.inP S` (as in `osLemma14Chain`);
* the orbit space `Δ(P)/G` of a conjugation-closed `P` is the orbit chain complex of the
  permutation complex `Nerve.nerveC P hP` (`PermComplex.orbitD ⊤`), as in `OS5.osCor57Chain`;
  its subcomplex "image of `Δ(Q)`" is `PermComplex.oFam` of the cells with entries in `Q`;
* `(G, F) ∈ 𝒰` is `OSChain.InUPerm G F`; nonexistence results conclude `¬ InUPerm G F`;
* complexes are `Smith.PermComplex` with `IsAug`, `GraphLike`, `DimLE`, `Exact`, and
  "`X^K ≠ ∅`" is "some cell is `K`-fixed".

| [OS02] | here |
|---|---|
| Lemma 5.8 | `osLemma58Perm` (`OS/S5/Lemma58.lean`) |
| Prop. 5.9 | `osProp59Chain`, `osProp59Perm` (`OS/S5/Prop59.lean`), `osProp59AutChain`, `osProp59AutPerm` (`OS/S5/Prop59Aut.lean`) |
| Lemma 5.10 | `osLemma510Perm` (`OS/S5/Lemma510.lean`) |
| Cor. 5.7 (acyclicity of `Δ(F_{[q]})/G`) | `OS5.osCor57AcyclicPerm` (`OS/S5/Cor57Acyclic.lean`) |
| Prop. 5.11 | `OS5.P511.osProp511Chain` (`OS/S5/Prop511.lean`) |
| Prop. 5.12 | `OS5.osProp512Chain` (`OS/S5/Prop512.lean`) |
| Prop. 5.13 | `osProp513` (`OS/S5/Prop513.lean`), `osProp513Chain` (`OS/S5/Prop514.lean`) |
| Prop. 5.14 | `osProp514Perm` (`OS/S5/Prop514.lean`) |

## Proof sources

* `osLemma58Perm`: Prop. 1.8 (`OSChain.osProp18Comb`, `OSChain.osProp18Comb`) for a
  2-dimensional H-universal `(G, F₀)`-complex; Prop. 5.5 (`Smith.smith_orbit`,
  `OS5.EqChainMap.orbit_qisoAt`); Prop. 5.6 (`Smith.PermComplex.oExact_famIn_top`); Lemma 1.6
  (`OSChain.homDimLE_of_exact`); Cor. 5.7 (`OS5.osCor57Chain`, `OS5.osCor57ChainF0`).
* `osProp59Chain`: a free edge argument in `Δ(F_{[|K|]})/G` (as `OS5.Data54.od_σ`).
  `osProp59Perm` (and the `Aut` forms): `osProp59Chain` + `osLemma58Perm` (`F₀ = F`).
* `osLemma510Perm`: Prop. 1.3 (`osProp13_qiso`), Cor. 5.7, Prop. 5.5, Lemma 1.6, Lemma 2.2
  (`osLemma22`, chain form `OSChain.Lemma23Perm`).
* `osCor57AcyclicPerm`: `OS5.osCor57Chain`, Prop. 5.6 (`Smith.PermComplex.oExact_famIn_top`),
  Sylow (`F_{[q]} = F_{≥𝓗}`, `𝓗` the subgroups of order `q`).
* `osProp511Chain`: edge-loop/potential argument in the orbit graph; Cor. 5.7 enters as the
  hypothesis on `Δ(F_{[p]})/G`.
* `osProp512Chain`: Lemma 0.3 / 0.4 (`Nerve.qisoAt_of_upper`), Prop. 5.5
  (`OS5.EqChainMap.orbit_qisoAt`).
* `osProp513Chain`: [OS02, Prop. 5.13] proof (tree `Γ`, finite group actions on trees have fixed
  points).
* `osProp514Perm`: `osLemma510Perm`, `osProp513Chain`, Lemma 1.1
  (`normalizer_eq_of_maximal`), Lemma 1.4 (`osLemma14Chain`, `qisoAt_famGe`).
* The CW form of the four-subgroup criterion, `fourSubgroupCriterion`, is proved.
-/

open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve

namespace CDCompact

/-! ### Auxiliary notions -/

section Aux

variable {G : Type} [Group G]

/-- `F_{[n]}`: the members of `F` whose order is divisible by `n` ([OS02, §5b]). -/
def famDiv (F : Set (Subgroup G)) (n : ℕ) : Set (Subgroup G) :=
  {H | H ∈ F ∧ n ∣ Nat.card H}

/-- `Δ(S)` is connected (nonempty, `H̃₀ = 0`), chain level: the augmented order complex of `S`
is exact at the augmentation and at the vertices. -/
def NerveConnectedIn {α : Type} [PartialOrder α] (S : Set α) : Prop :=
  ∀ m ≤ 1, ExactAt (od α) (fun n => supported ℤ ℤ (inP S n)) m

/-- `Δ(S)` is connected with `H₁ = 0`, chain level (exact in augmented degrees `0, 1, 2`). -/
def NerveConnH1In {α : Type} [PartialOrder α] (S : Set α) : Prop :=
  ∀ m ≤ 2, ExactAt (od α) (fun n => supported ℤ ℤ (inP S n)) m

/-- `Δ(S)` is (`ℤ`-)acyclic, chain level: the augmented order complex of `S` is exact. -/
def NerveAcyclicIn {α : Type} [PartialOrder α] (S : Set α) : Prop :=
  ∀ m, ExactAt (od α) (fun n => supported ℤ ℤ (inP S n)) m

/-- The orbit space `Δ(P)/G` is connected with `H₁ = 0`, chain level: the orbit chain complex
of `nerveC P hP` (augmented) is exact in degrees `0, 1, 2`. -/
def NerveOrbitConnH1 (P : Set (Subgroup G)) (hP : IsConjClosed P) : Prop :=
  ∀ m ≤ 2, ExactAt (C := fun n => OrbitQ (⊤ : Subgroup G) ((Nerve.nerveC P hP).S n) →₀ ℤ)
    ((Nerve.nerveC P hP).orbitD ⊤) (fun _ => ⊤) m

/-- The orbit space `Δ(P)/G` is (`ℤ`-)acyclic, chain level. -/
def NerveOrbitAcyclic (P : Set (Subgroup G)) (hP : IsConjClosed P) : Prop :=
  ∀ m, ExactAt (C := fun n => OrbitQ (⊤ : Subgroup G) ((Nerve.nerveC P hP).S n) →₀ ℤ)
    ((Nerve.nerveC P hP).orbitD ⊤) (fun _ => ⊤) m

/-- The orbit space `Δ(P)/G` is homologically `k`-dimensional (chain level, as
`NerveHomDimLE`): reduced orbit homology vanishes above `k` and is `ℤ`-free in degree `k`. -/
def NerveOrbitHomDimLE (P : Set (Subgroup G)) (hP : IsConjClosed P) (k : ℕ) : Prop :=
  (∀ j, k < j → ExactAt (C := fun n => OrbitQ (⊤ : Subgroup G) ((Nerve.nerveC P hP).S n) →₀ ℤ)
    ((Nerve.nerveC P hP).orbitD ⊤) (fun _ => ⊤) (j + 1)) ∧
  Module.Free ℤ (Hom (A := fun n => OrbitQ (⊤ : Subgroup G) ((Nerve.nerveC P hP).S n))
    ((Nerve.nerveC P hP).orbitD ⊤) (fun _ => ⊤) (k + 1))

/-- The image of `Δ(Q ∩ P)` in `Δ(P)/G` is connected and nonempty (chain level): the
subcomplex of the orbit chain complex spanned by the orbits of chains with all entries in `Q`
(`PermComplex.oFam`) is exact at the augmentation and at the vertices. -/
def NerveOrbitImageConnected (P : Set (Subgroup G)) (hP : IsConjClosed P)
    (Q : Set (Subgroup G)) : Prop :=
  ∀ m ≤ 1, ExactAt (C := fun n => OrbitQ (⊤ : Subgroup G) ((Nerve.nerveC P hP).S n) →₀ ℤ)
    ((Nerve.nerveC P hP).orbitD ⊤)
    (fun n => supported ℤ ℤ ((Nerve.nerveC P hP).oFam ⊤ (inP {a : ↥P | a.1 ∈ Q}) n)) m

/-- The maximal normal perfect subgroup `L_max` of a finite group: the intersection of the
derived series (for a finite group, its last term). -/
def perfectRadical (G : Type) [Group G] : Subgroup G :=
  ⨅ n, Subgroup.derivedSeries G n

variable {Γ : Type} [Group Γ]

/-- The action of `γ ∈ Γ` on subgroups of `G`, for `ι : G →* Γ` with normal image: `H ↦
ι⁻¹(γ ι(H) γ⁻¹)`, i.e. the automorphism of `G` induced by conjugation by `γ`. -/
def autConj (ι : G →* Γ) (γ : Γ) (H : Subgroup G) : Subgroup G :=
  ((H.map ι).map (MulAut.conj γ).toMonoidHom).comap ι

/-- The image `ι(F) = {ι(H) | H ∈ F}` of a set of subgroups of `G` in `Γ`. -/
def famMap (ι : G →* Γ) (F : Set (Subgroup G)) : Set (Subgroup Γ) :=
  (fun H : Subgroup G => H.map ι) '' F

end Aux

/-! ### [OS02, Lemma 5.8] and [OS02, Prop. 5.9] (§5b)

The group `𝒢` with `Inn(G) ≤ 𝒢 ≤ Aut(G)` of [OS02] is encoded by a finite group `Γ` and an
injective `ι : G →* Γ` with normal image: `𝒢` is the image of `Γ → Aut(G)`, `γ ↦ autConj ι γ`,
which contains `Inn(G)`, and every such `𝒢` arises (`Γ = G ⋊ 𝒢`). `Γ` acts on `Δ(ι(F)) ≅ Δ(F)`
by conjugation, through `𝒢` (the centralizer of `ι(G)` acts trivially), so
`Δ(ι(F))/Γ = Δ(F)/𝒢`. -/

end CDCompact
