/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.Groups
import Mathlib.GroupTheory.Sylow
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Analysis.Complex.Basic
import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Generated
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Eleven
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Twelve.Basic
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.TwentyTwo.Basic
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyThree
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyFour.PermutationModel
import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
import CDCompact.Shared.GroupTheory.SubgroupConj

/-!
# Group data for [OS02, §6] (simple groups of Lie rank one)

Hypothesis structures listing the subgroups and facts about `L₂(q)`, `PGL₂(q)`, `Sz(q)`, their
extensions by field automorphisms, `U₃(q)` and `²G₂(q)` that the proofs of [OS02, Lemmas 6.1–6.3,
Props. 6.4–6.7] consume. The theorems that the concrete groups carry the data are next to their
proofs (`l2DataExt`, `szSubgroupDataExt`, …). Pattern of `Data/OSListData.lean`.

Every structure contains an isomorphism to the concrete group, so a statement assuming one of
them is about the right group. All fields are standard facts; the source is cited per field.
When a fact only holds for some `q`, the field is guarded by that condition.

Sources:
* [Hu] B. Huppert, *Endliche Gruppen I*, II.8.1–8.5, II.8.16, II.8.27 (Dickson's theorem);
* [OS02] B. Oliver, Y. Segev, *Fixed point free actions on Z-acyclic 2-complexes*, Prop. 3.3, 3.6,
  Table 4, §6;
* [Sz] M. Suzuki, *On a class of doubly transitive groups*, Ann. of Math. 75 (1962), Thms 9, 11,
  Prop. 1, §17;
* [Ha] R. W. Hartley, *Determination of the ternary collineation groups whose coefficients lie in
  the GF(2ⁿ)*, Ann. of Math. (2) 27 (1925), no. 2, 140–158;
* [BHRD] J. Bray, D. Holt, C. Roney-Dougal, *The maximal subgroups of the low-dimensional finite
  classical groups*, Tables 8.5, 8.6; [GLS3, Thm 6.5.3];
* [Kl] P. Kleidman, *The maximal subgroups of the Chevalley groups G₂(q) …, of the Ree groups
  ²G₂(q) …*, J. Algebra 117 (1988), Thm C;
* [Atl] *Atlas of finite groups* (`U₃(3)`, `U₃(5)`, `A₇`, `L₂(7)`);
* [Carter] R. W. Carter, *Simple groups of Lie type*, 12.5.1, 14.3.2;
* [HB3] B. Huppert, N. Blackburn, *Finite groups III*, Grundlehren der mathematischen
  Wissenschaften 243, Springer, 1982, XI.13;
* V. M. Levchuk, Ya. N. Nuzhin, *Structure of Ree groups*, Algebra and Logic 24 (1985), 16–26.

Conjugation is `conjugateBy g H = g H g⁻¹`.

Only facts about the groups are stated here. The parts of the `U₃(2^k)` data that mention [OS02]
notions (the conditions `U3GammaConn`/`U3Cond2` on families of subgroups, the structure
`U3EvenRep` that contains them, `U3EvenData`) are in `OS/S6/U3EvenRep/Defs.lean`; the theorems
`RankOne.u3EvenDataExt`, `U3EvenRep.u3EvenRepExt` in `OS/S6/U3EvenRep/Main.lean`.
-/

open Subgroup (conjugateBy)
open scoped MatrixGroups
open TauCeti

namespace CDCompact.RankOne

variable {G : Type} [Group G]
/-! ### Carriers -/

/-- `U₃(q) = PSU₃(q)`: TauCeti's carrier of `²A₂(q)` (`q ≥ 3`). -/
abbrev U3Group (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid) : Type :=
  ValidLieTypeIndex.Group ⟨_, hv⟩

/-- `²G₂(3^(2m+1))`: TauCeti's carrier (`m ≥ 1`). -/
abbrev ReeGroup (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid) : Type :=
  ValidLieTypeIndex.Group ⟨_, hv⟩

/-! ### `L₂(q)` and `PGL₂(q)` -/

/-- `δ = |Z(SL₂(q))|` for `L₂(q)` (`pgl = false`), `δ = 1` for `PGL₂(q)` (`pgl = true`):
`|G| = q(q²-1)/δ`, `|T| = (q-1)/δ`. -/
def l2Delta (q : ℕ) (pgl : Bool) : ℕ := if pgl then 1 else Nat.gcd 2 (q - 1)

/-- The subfield subgroup over `𝔽_{p^j}` (`j ∣ k`) of `G = L₂(p^k)` (resp. `PGL₂(p^k)`), namely
`G ∩ PGL₂(p^j)`, is `PGL₂(p^j)` (rather than `L₂(p^j)`) iff `G = PGL₂`, or `p` is odd and `k/j`
is even (then every element of `𝔽_{p^j}^*` is a square in `𝔽_{p^k}`). -/
def subIsPGL (p k j : ℕ) (pgl : Bool) : Bool := pgl || (p != 2 && (k / j) % 2 == 0)

/-- `δ` of the subfield subgroup over `𝔽_{p^j}`. -/
def subDelta (p k j : ℕ) (pgl : Bool) : ℕ :=
  if subIsPGL p k j pgl then 1 else Nat.gcd 2 (p ^ j - 1)

/-- The subfield subgroup over `𝔽_{p^j}` is nonsolvable (`p^j ≥ 4`), or is `PGL₂(3) ≅ Σ₄`
(the group `K₁` of [OS02, Lemma 6.1, Case 1]). -/
def SubOK (p k j : ℕ) (pgl : Bool) : Prop :=
  4 ≤ p ^ j ∨ (p = 3 ∧ subIsPGL p k j pgl = true)

/-- **Subgroup data for `G = L₂(q)` (`pgl = false`) or `G = PGL₂(q)` (`pgl = true`),
`q = p^k ≥ 4`** ([OS02, Prop. 3.3, Table 4], [Hu, II.8.1–8.5, II.8.27]). In matrix terms
(for `PGL₂`, modulo scalars; for `L₂`, the image of `SL₂`):
`S = {[[1,a],[0,1]]}`, `T` = diagonal, `B` = upper triangular `= S ⋊ T`, `N = N(T)` = monomial,
`Tp` = a nonsplit torus (`𝔽_{q²}^*` acting on `𝔽_{q²} ≅ 𝔽_q²`, intersected with `G`),
`Np = N(Tp)`, and `G0 j = G ∩ PGL₂(p^j)` the subfield subgroups (`j ∣ k`). Consumers:
[OS02, Lemmas 6.1, 6.2, Prop. 6.4]. -/
structure L2Data (G : Type) [Group G] (p k : ℕ) [Fact p.Prime] (pgl : Bool) where
  four_le : 4 ≤ p ^ k
  /-- the group itself -/
  iso_psl : pgl = false → Nonempty (G ≃* PSL(2, GaloisField p k))
  iso_pgl : pgl = true → Nonempty (G ≃* PGL2 (GaloisField p k))
  /-- [Hu, II.8.2] -/
  card_G : Nat.card G * l2Delta (p ^ k) pgl = p ^ k * (p ^ (2 * k) - 1)
  S : Subgroup G
  T : Subgroup G
  B : Subgroup G
  N : Subgroup G
  Tp : Subgroup G
  Np : Subgroup G
  /-- orders ([Hu, II.8.3–8.5]; [OS02, Table 4]) -/
  card_S : Nat.card S = p ^ k
  card_T : Nat.card T * l2Delta (p ^ k) pgl = p ^ k - 1
  card_B : Nat.card B * l2Delta (p ^ k) pgl = p ^ k * (p ^ k - 1)
  card_N : Nat.card N * l2Delta (p ^ k) pgl = 2 * (p ^ k - 1)
  card_Tp : Nat.card Tp * l2Delta (p ^ k) pgl = p ^ k + 1
  card_Np : Nat.card Np * l2Delta (p ^ k) pgl = 2 * (p ^ k + 1)
  S_le_B : S ≤ B
  T_le_B : T ≤ B
  T_le_N : T ≤ N
  Tp_le_Np : Tp ≤ Np
  /-- `B = S ⋊ T` -/
  S_inf_T : S ⊓ T = ⊥
  /-- upper triangular ∩ monomial = diagonal -/
  B_inf_N : B ⊓ N = T
  /-- the tori are cyclic ([Hu, II.8.3, II.8.4]) -/
  T_cyclic : IsCyclic T
  Tp_cyclic : IsCyclic Tp
  /-- normalizers ([Hu, II.8.2–8.4]; `B = N(S)`, [OS02, Table 4]) -/
  normalizer_T : Subgroup.normalizer (T : Set G) = N
  normalizer_Tp : Subgroup.normalizer (Tp : Set G) = Np
  /-- the Borel subgroup is maximal ([Hu, II.8.27]; `q ≥ 4`) -/
  B_coatom : IsCoatom B
  /-- a subgroup of order divisible by `p` fixes at most one point of `P¹(𝔽_q)`, hence lies in at
  most one Borel subgroup ([OS02, proof of Lemma 6.1]) -/
  borel_unique : ∀ H : Subgroup G, p ∣ Nat.card H → ∀ g g' : G, H ≤ conjugateBy g B →
    H ≤ conjugateBy g' B → conjugateBy g B = conjugateBy g' B
  /-- a nontrivial `p'`-subgroup of `B` lies in a unique conjugate of `T` (Schur–Zassenhaus for
  existence; a nontrivial element of a split torus fixes exactly two points of `P¹`;
  [OS02, proof of Lemma 6.1]) -/
  torus_unique : ∀ H : Subgroup G, H ≠ ⊥ → H ≤ B → Nat.Coprime (Nat.card H) p →
    ∃ g : G, H ≤ conjugateBy g T ∧ ∀ g' : G, H ≤ conjugateBy g' T → conjugateBy g' T = conjugateBy g T
  /-- condition (1a) of [OS02, Prop. 5.11] for an even order Borel subgroup, `q` odd: an element of
  order `p` is normalized by `diag(i, i⁻¹)` resp. `diag(-1, 1)`; any other element of odd prime
  order lies in a conjugate of `T`, which has even order ([OS02, proof of Lemma 6.1]) -/
  borel_even_normalizer : p ≠ 2 → Even (Nat.card B) → ∀ x ∈ B, (orderOf x).Prime →
    orderOf x ≠ 2 → Even (Nat.card ↥(B ⊓ Subgroup.normalizer (Subgroup.zpowers x : Set G)))
  /-- **Dickson's theorem**, conjugacy form ([Hu, II.8.27]; [OS02, Prop. 3.3]; for `PGL₂(q)` via
  `PGL₂(q) ≤ L₂(q²)`): every subgroup lies in a conjugate of `B`, `N` or `Np`, or is isomorphic to
  `A₄`, `Σ₄`, `A₅`, or to `L₂(p^j)` or `PGL₂(p^j)` with `j ∣ k`. -/
  dickson : ∀ H : Subgroup G,
    (∃ g : G, H ≤ conjugateBy g B) ∨ (∃ g : G, H ≤ conjugateBy g N) ∨ (∃ g : G, H ≤ conjugateBy g Np) ∨
    Nonempty (H ≃* alternatingGroup (Fin 4)) ∨ Nonempty (H ≃* Equiv.Perm (Fin 4)) ∨
    Nonempty (H ≃* alternatingGroup (Fin 5)) ∨
    ∃ j, 1 ≤ j ∧ j ∣ k ∧
      (Nonempty (H ≃* PSL(2, GaloisField p j)) ∨ Nonempty (H ≃* PGL2 (GaloisField p j)))
  /-- one class of `A₄` in `L₂(q)`, `q ≡ ±3 (8)`: `A₄ = N(C₂²)` and there is one class of `C₂²`
  ([OS02, Prop. 3.3 table], [Hu, II.8.16]) -/
  A4_one_class : pgl = false → (p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) → ∀ H K : Subgroup G,
    Nonempty (H ≃* alternatingGroup (Fin 4)) → Nonempty (K ≃* alternatingGroup (Fin 4)) →
    ∃ g : G, conjugateBy g H = K
  /-- every `A₄` has a proper solvable overgroup when `q` is odd and `G = PGL₂(q)` or
  `q ≡ ±1 (8)` (namely `N(C₂²) ≅ Σ₄`; [OS02, Prop. 3.3 table], [Hu, II.8.16]). Weaker
  than "lies in a `Σ₄`", which is all [OS02, Lemma 6.1] needs: an `A₄`
  is not a maximal solvable subgroup. -/
  A4_le_S4 : p ≠ 2 → (pgl = true ∨ p ^ k % 8 = 1 ∨ p ^ k % 8 = 7) → ∀ H : Subgroup G,
    Nonempty (H ≃* alternatingGroup (Fin 4)) →
    ∃ K : Subgroup G, H < K ∧ Group.IsSolvable K
  /-- subfield subgroups `G0 j = G ∩ PGL₂(p^j)` (matrices over `𝔽_{p^j}`), `j ∣ k` -/
  G0 : ℕ → Subgroup G
  /-- `B₀ = G0 ∩ B`, `T₀ = G0 ∩ T`, `N₀ = G0 ∩ N` are the triangular, diagonal and monomial
  subgroups of `G0` ([OS02, proof of Lemma 6.2]) -/
  card_G0_T : ∀ j : ℕ, 1 ≤ j → j ∣ k →
    Nat.card ↥(G0 j ⊓ T) * subDelta p k j pgl = p ^ j - 1
  card_G0_B : ∀ j : ℕ, 1 ≤ j → j ∣ k →
    Nat.card ↥(G0 j ⊓ B) * subDelta p k j pgl = p ^ j * (p ^ j - 1)
  card_G0_N : ∀ j : ℕ, 1 ≤ j → j ∣ k →
    Nat.card ↥(G0 j ⊓ N) * subDelta p k j pgl = 2 * (p ^ j - 1)
  /-- `B₀` is maximal in `G0` ([Hu, II.8.27] for `G0`) -/
  G0_B_coatom : ∀ j : ℕ, 1 ≤ j → j ∣ k → SubOK p k j pgl → ∀ H : Subgroup G,
    G0 j ⊓ B ≤ H → H ≤ G0 j → H = G0 j ⊓ B ∨ H = G0 j
  /-- `T₀` is maximal in `B₀` (`T₀` acts on `S₀ ≅ 𝔽_{p^j}` by multiplication by (squares of)
  `𝔽_{p^j}^*`, which span `𝔽_{p^j}`; [OS02, proof of Lemma 6.2]) -/
  G0_T_max : ∀ j : ℕ, 1 ≤ j → j ∣ k → SubOK p k j pgl → ∀ H : Subgroup G,
    G0 j ⊓ T ≤ H → H ≤ G0 j ⊓ B → H = G0 j ⊓ T ∨ H = G0 j ⊓ B
  /-- condition (d) of [OS02, Prop. 5.4] for `(G0, B₀, T₀)`: `N_G(G0) = G0` (`C_{PGL₂(q)}(G0) = 1`
  and no element of `PGL₂(q)` induces a field automorphism of `G0`), `N_{G0}(B₀) = B₀`,
  `B₀ ∩ N_{G0}(T₀) = T₀` -/
  G0_normalizers : ∀ j : ℕ, 1 ≤ j → j ∣ k → SubOK p k j pgl →
    Subgroup.normalizer (G0 j : Set G) ⊓ Subgroup.normalizer ((G0 j ⊓ B : Subgroup G) : Set G) ⊓ Subgroup.normalizer ((G0 j ⊓ T : Subgroup G) : Set G) = G0 j ⊓ T
  /-- `K₁ = PGL₂(3) ≅ Σ₄` has only nonsolvable proper overgroups (Dickson: the solvable subgroups
  containing a `Σ₄` are `Σ₄`; [OS02, Lemma 6.1, Case 1]) -/
  G0_one_overgroups : p = 3 → subIsPGL p k 1 pgl = true → ∀ H : Subgroup G, G0 1 < H →
    ¬ Group.IsSolvable H
  /-- order of the subfield subgroup: `|G0 j|·δ_j = q₀(q₀²-1)`, `q₀ = p^j` ([Hu, II.8.2];
  `G0 j ≅ PGL₂(q₀)` or `L₂(q₀)`, see `subDelta`) -/
  card_G0 : ∀ j : ℕ, 1 ≤ j → j ∣ k →
    Nat.card (G0 j) * subDelta p k j pgl = p ^ j * (p ^ (2 * j) - 1)
  /-- `G0 j ≅ L₂(q₀)` or `PGL₂(q₀)` is nonsolvable for `q₀ ≥ 4` ([Hu, II.8.27];
  `L₂(q₀)` is simple, `PGL₂(q₀) ⊇ L₂(q₀)`) -/
  G0_nonsolvable : ∀ j : ℕ, 1 ≤ j → j ∣ k → 4 ≤ p ^ j → ¬ Group.IsSolvable (G0 j)
  /-- `B = S ⋊ T` and `N ≅ D_{2(q-1)/δ}` are solvable ([Hu, II.8.3]) -/
  B_solvable : Group.IsSolvable B
  N_solvable : Group.IsSolvable N
  /-- **Dickson, overgroup form** ([Hu, II.8.27]; `G = L₂(q)`, `pgl = false`): a proper subgroup
  `M` containing a subgroup `H ≅ L₂(p^j)` or `PGL₂(p^j)` (`p^j ≥ 4`) is `≅ L₂(p^i)` or `PGL₂(p^i)`
  with `j ∣ i ∣ k`, `i < k`, and is carried by an automorphism of `G` (conjugation in `PGL₂(q)`)
  into the subfield subgroup `G0 i`, with index `1` or `2` (index `2` iff `M ≅ L₂(p^i)` while
  `G0 i ≅ PGL₂(p^i)`). -/
  overgroup : pgl = false → ∀ j : ℕ, 1 ≤ j → j ∣ k → 4 ≤ p ^ j → ∀ H M : Subgroup G, H ≤ M →
    M ≠ ⊤ → (Nonempty (H ≃* PSL(2, GaloisField p j)) ∨ Nonempty (H ≃* PGL2 (GaloisField p j))) →
    ∃ σ : G ≃* G, ∃ i : ℕ, 1 ≤ i ∧ i ∣ k ∧ i < k ∧ 4 ≤ p ^ i ∧
      M.map σ.toMonoidHom ≤ G0 i ∧
      (M.map σ.toMonoidHom = G0 i ∨ Nat.card (G0 i) = 2 * Nat.card M)

/-! ### `Sz(q)` -/

/-- `R = Z(S₀)·T₀` for `S₀ = G0 ⊓ S`, `T₀ = G0 ⊓ T` ([OS02, proof of Lemma 6.2]). -/
def szR (S T G0 : Subgroup G) : Subgroup G :=
  (G0 ⊓ S ⊓ Subgroup.centralizer ((G0 ⊓ S : Subgroup G) : Set G)) ⊔ (G0 ⊓ T)

/-- **Subgroup data for `G = Sz(q)`, `q = 2^(2n+1) ≥ 8`, `r = 2^(n+1)`** ([Sz, Thm 9, Prop. 1,
§17], [OS02, Prop. 3.6, Table 4]): `S = S(q, θ)` (Sylow `2`), `T = {M(λ)}`, `B = S ⋊ T = N(S)`,
`N = N(T) = ⟨T, τ⟩`, `Mp`, `Mm` the normalizers of the cyclic tori of orders `q ± r + 1`, and the
subfield subgroups `G0 j ≅ Sz(2^(2j+1))` (`2j+1 ∣ 2n+1`). Consumers: [OS02, Lemma 6.2, Prop. 6.4].
-/
structure SzSubgroupData (G : Type) [Group G] (n : ℕ) where
  S : Subgroup G
  T : Subgroup G
  B : Subgroup G
  N : Subgroup G
  Mp : Subgroup G
  Mm : Subgroup G
  card_T : Nat.card T = 2 ^ (2 * n + 1) - 1
  card_B : Nat.card B = (2 ^ (2 * n + 1)) ^ 2 * (2 ^ (2 * n + 1) - 1)
  card_N : Nat.card N = 2 * (2 ^ (2 * n + 1) - 1)
  T_le_B : T ≤ B
  B_inf_N : B ⊓ N = T
  /-- **Suzuki's subgroup theorem** ([Sz, Thm 9]): every subgroup lies in a conjugate of `B`, `N`,
  `Mp` or `Mm`, or is isomorphic to `Sz(2^(2j+1))` with `2j+1 ∣ 2n+1`, `j ≥ 1`. -/
  subgroups : ∀ H : Subgroup G,
    (∃ g : G, H ≤ conjugateBy g B) ∨ (∃ g : G, H ≤ conjugateBy g N) ∨ (∃ g : G, H ≤ conjugateBy g Mp) ∨
    (∃ g : G, H ≤ conjugateBy g Mm) ∨
    ∃ j, 1 ≤ j ∧ (2 * j + 1) ∣ (2 * n + 1) ∧ Nonempty (H ≃* TauCeti.suzukiGroup j)
  /-- subfield subgroups `G0 j = Sz(2^(2j+1))` (matrices over `𝔽_{2^(2j+1)}`) -/
  G0 : ℕ → Subgroup G
  card_G0_T : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) →
    Nat.card ↥(G0 j ⊓ T) = 2 ^ (2 * j + 1) - 1
  card_G0_B : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) →
    Nat.card ↥(G0 j ⊓ B) = (2 ^ (2 * j + 1)) ^ 2 * (2 ^ (2 * j + 1) - 1)
  card_G0_N : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) →
    Nat.card ↥(G0 j ⊓ N) = 2 * (2 ^ (2 * j + 1) - 1)
  /-- `B₀` is maximal in `G0` ([Sz, Thm 9] for `G0`) -/
  G0_B_coatom : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) → ∀ H : Subgroup G,
    G0 j ⊓ B ≤ H → H ≤ G0 j → H = G0 j ⊓ B ∨ H = G0 j
  /-- the subgroups between `T₀` and `B₀` are `T₀`, `R = Z(S₀)T₀` and `B₀` (`T₀` acts irreducibly
  on `Z(S₀)` and on `S₀/Z(S₀)`, and every involution of `S₀` is central; [OS02, proof of
  Lemma 6.2]) -/
  G0_T_between : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) → ∀ H : Subgroup G,
    G0 j ⊓ T ≤ H → H ≤ G0 j ⊓ B → H = G0 j ⊓ T ∨ H = szR S T (G0 j) ∨ H = G0 j ⊓ B
  /-- a subgroup containing `R` lies in `B` or contains `B₀` ([OS02, proof of Lemma 6.2], "using
  Prop. 3.6(b)": by [Sz, Thm 9] such a subgroup not in `B` is some `Sz(q₁)ᵍ`; it contains
  `T₀ ≤ T`, so `g` may be taken in `N(T)`, and `Z(S₀) ≤ Sz(q₁)ᵍ` forces `Sz(q₁)ᵍ = Sz(q₁) ⊇ Sz(q₀)`) -/
  G0_R_over : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) → ∀ M : Subgroup G,
    szR S T (G0 j) ≤ M → M ≤ B ∨ G0 j ⊓ B ≤ M
  /-- condition (d) of [OS02, Prop. 5.4] for `(G0, B₀, T₀)` ([Sz, Thm 9]) -/
  G0_normalizers : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) →
    Subgroup.normalizer (G0 j : Set G) ⊓ Subgroup.normalizer ((G0 j ⊓ B : Subgroup G) : Set G) ⊓ Subgroup.normalizer ((G0 j ⊓ T : Subgroup G) : Set G) = G0 j ⊓ T
  /-- order of `G0 j ≅ Sz(q₀)`, `q₀ = 2^(2j+1)` ([Sz, Thm 7]) -/
  card_G0 : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) →
    Nat.card (G0 j) = (2 ^ (2 * j + 1)) ^ 2 * ((2 ^ (2 * j + 1)) ^ 2 + 1) * (2 ^ (2 * j + 1) - 1)
  /-- `Sz(q₀)`, `q₀ ≥ 8`, is simple nonabelian, hence nonsolvable ([Sz, Thm 7]) -/
  G0_nonsolvable : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) → ¬ Group.IsSolvable (G0 j)
  /-- `B = S ⋊ T` and `N` (dihedral) are solvable ([Sz, Thm 9]) -/
  B_solvable : Group.IsSolvable B
  N_solvable : Group.IsSolvable N
  /-- **Suzuki, overgroup form** ([Sz, Thm 9]): a proper subgroup `M` containing a subgroup
  `H ≅ Sz(2^(2j+1))` is a conjugate of some subfield subgroup `G0 i`, `j ≤ i < n`. -/
  overgroup : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) → ∀ H M : Subgroup G, H ≤ M →
    M ≠ ⊤ → Nonempty (H ≃* TauCeti.suzukiGroup j) →
    ∃ g : G, ∃ i : ℕ, 1 ≤ i ∧ (2 * i + 1) ∣ (2 * n + 1) ∧ i < n ∧ conjugateBy g M = G0 i
  /-- the normalizers of the tori of orders `q ± r + 1` have order `4(q ± r + 1)` (Frobenius
  groups `C_{q±r+1} ⋊ C₄`); solvable ([Sz, Thm 9]) -/
  Mp_solvable : Group.IsSolvable Mp
  Mm_solvable : Group.IsSolvable Mm
  /-- `|R| = |Z(S₀)|·|T₀| = q₀(q₀-1)` ([Sz, §17]; `|Z(S₀)| = q₀`) -/
  card_R : ∀ j : ℕ, 1 ≤ j → (2 * j + 1) ∣ (2 * n + 1) →
    Nat.card (szR S T (G0 j)) = 2 ^ (2 * j + 1) * (2 ^ (2 * j + 1) - 1)

/-! ### Extensions by field automorphisms ([OS02, Lemma 6.3]) -/

/-- **`G = L ⋊ A`, `L = L₂(q)`, `A ≤ Aut(𝔽_q)` of prime order `r`** ([OS02, Lemma 6.3, Table 4]).
`S, T, B, N ≤ L` as in [OS02, Table 4] (all `A`-invariant), `L0 = C_L(A) = L ∩ PGL₂(q₀)`,
`q₀ = p^(k/r)`; this is `PGL₂(q₀)` iff `p` is odd and `r = 2`. -/
structure L2FieldAutData (G : Type) [Group G] (p k : ℕ) [Fact p.Prime] where
  L : Subgroup G
  A : Subgroup G
  r : ℕ
  four_le : 4 ≤ p ^ k
  L_normal : L.Normal
  iso_L : Nonempty (L ≃* PSL(2, GaloisField p k))
  r_prime : r.Prime
  r_dvd : r ∣ k
  card_A : Nat.card A = r
  L_inf_A : L ⊓ A = ⊥
  L_sup_A : L ⊔ A = ⊤
  /-- `A` acts faithfully, so `G ≤ Aut(L)` -/
  centralizer_L : Subgroup.centralizer (L : Set G) = ⊥
  S : Subgroup G
  T : Subgroup G
  B : Subgroup G
  N : Subgroup G
  L0 : Subgroup G
  B_le_L : B ≤ L
  N_le_L : N ≤ L
  S_le_B : S ≤ B
  T_le_B : T ≤ B
  T_le_N : T ≤ N
  card_S : Nat.card S = p ^ k
  card_T : Nat.card T * Nat.gcd 2 (p ^ k - 1) = p ^ k - 1
  card_N : Nat.card N * Nat.gcd 2 (p ^ k - 1) = 2 * (p ^ k - 1)
  S_inf_T : S ⊓ T = ⊥
  S_sup_T : S ⊔ T = B
  B_inf_N : B ⊓ N = T
  /-- `A` normalizes the subgroups of [OS02, Table 4] -/
  A_le_nrm_S : A ≤ Subgroup.normalizer (S : Set G)
  A_le_nrm_T : A ≤ Subgroup.normalizer (T : Set G)
  A_le_nrm_N : A ≤ Subgroup.normalizer (N : Set G)
  /-- `L0 = C_L(A)` -/
  L0_eq : L ⊓ Subgroup.centralizer (A : Set G) = L0
  L0_iso : (p ≠ 2 ∧ r = 2 → Nonempty (L0 ≃* PGL2 (GaloisField p (k / r)))) ∧
    (¬ (p ≠ 2 ∧ r = 2) → Nonempty (L0 ≃* PSL(2, GaloisField p (k / r))))
  /-- `B₀, T₀, N₀` ([OS02, proof of Lemma 6.3]) -/
  card_L0_T : Nat.card ↥(L0 ⊓ T) * (if p ≠ 2 ∧ r = 2 then 1 else Nat.gcd 2 (p ^ (k / r) - 1)) =
    p ^ (k / r) - 1
  card_L0_B : Nat.card ↥(L0 ⊓ B) * (if p ≠ 2 ∧ r = 2 then 1 else Nat.gcd 2 (p ^ (k / r) - 1)) =
    p ^ (k / r) * (p ^ (k / r) - 1)
  card_L0_N : Nat.card ↥(L0 ⊓ N) * (if p ≠ 2 ∧ r = 2 then 1 else Nat.gcd 2 (p ^ (k / r) - 1)) =
    2 * (p ^ (k / r) - 1)
  /-- normalizers `R₀, R₁, R₂` of [OS02, proof of Lemma 6.3] and maximality of `K₀ = B ⋊ A` -/
  BA_coatom : IsCoatom (B ⊔ A)
  normalizer_BA : Subgroup.normalizer ((B ⊔ A : Subgroup G) : Set G) = B ⊔ A
  normalizer_TA : Subgroup.normalizer ((T ⊔ A : Subgroup G) : Set G) = N ⊔ A
  normalizer_A : Subgroup.normalizer (A : Set G) = L0 ⊔ A
  /-- condition (c) of [OS02, Prop. 5.3] in [OS02, Lemma 6.3]: a solvable subgroup meeting `S` and
  `T` nontrivially lies in `B ⋊ A` (Dickson + TI; false for `p = 3`, `k` even, by `PGL₂(3) ≅ Σ₄`,
  hence the guard, which is the case reached in [OS02]) -/
  solv_unique : (p = 2 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) → ∀ M : Subgroup G,
    Group.IsSolvable M → M ⊓ S ≠ ⊥ → M ⊓ T ≠ ⊥ → M ≤ B ⊔ A
  /-- `B = S ⋊ T` is solvable ([Hu, II.8.3]; used in [OS02, Lemma 6.3]) -/
  B_solvable : Group.IsSolvable B
  /-- `B = S ⋊ T` is a Frobenius group with kernel `S` and complement `T`: a subgroup `X ≤ B`
  with `X ∩ S = 1` is a `p'`-group, hence (Schur–Zassenhaus) lies in some `Tˢ`, `s ∈ S`, and if it
  meets `T` nontrivially then `s` centralizes a nontrivial `t ∈ T`, which acts on `S ≅ 𝔽_q` by
  multiplication by `a² ≠ 1`, so `s = 1` ([Hu, II.8.3–8.5]; condition (c) of [OS02, Prop. 5.3] in
  [OS02, proof of Lemma 6.3]) -/
  frobenius : ∀ X : Subgroup G, X ≤ B → X ⊓ S = ⊥ → X ⊓ T ≠ ⊥ → X ≤ T

/-- **`G = Sz(q) ⋊ A`, `A` field automorphisms of prime order `r`** ([OS02, Lemma 6.3]; [Sz, Thm
11]). `q = 2^(2n+1)`, `q₀ = 2^((2n+1)/r)`, `L0 = C_L(A) ≅ Sz(q₀)`. -/
structure SzFieldAutData (G : Type) [Group G] (n : ℕ) where
  L : Subgroup G
  A : Subgroup G
  r : ℕ
  one_le : 1 ≤ n
  L_normal : L.Normal
  iso_L : Nonempty (L ≃* TauCeti.suzukiGroup n)
  r_prime : r.Prime
  r_dvd : r ∣ 2 * n + 1
  card_A : Nat.card A = r
  L_inf_A : L ⊓ A = ⊥
  L_sup_A : L ⊔ A = ⊤
  centralizer_L : Subgroup.centralizer (L : Set G) = ⊥
  S : Subgroup G
  T : Subgroup G
  B : Subgroup G
  N : Subgroup G
  L0 : Subgroup G
  B_le_L : B ≤ L
  N_le_L : N ≤ L
  S_le_B : S ≤ B
  T_le_B : T ≤ B
  T_le_N : T ≤ N
  card_S : Nat.card S = (2 ^ (2 * n + 1)) ^ 2
  card_T : Nat.card T = 2 ^ (2 * n + 1) - 1
  card_N : Nat.card N = 2 * (2 ^ (2 * n + 1) - 1)
  S_inf_T : S ⊓ T = ⊥
  S_sup_T : S ⊔ T = B
  B_inf_N : B ⊓ N = T
  A_le_nrm_S : A ≤ Subgroup.normalizer (S : Set G)
  A_le_nrm_T : A ≤ Subgroup.normalizer (T : Set G)
  A_le_nrm_N : A ≤ Subgroup.normalizer (N : Set G)
  L0_eq : L ⊓ Subgroup.centralizer (A : Set G) = L0
  L0_iso : ∀ j : ℕ, 1 ≤ j → 2 * j + 1 = (2 * n + 1) / r →
    Nonempty (L0 ≃* TauCeti.suzukiGroup j)
  card_L0_T : Nat.card ↥(L0 ⊓ T) = 2 ^ ((2 * n + 1) / r) - 1
  card_L0_B : Nat.card ↥(L0 ⊓ B) = (2 ^ ((2 * n + 1) / r)) ^ 2 * (2 ^ ((2 * n + 1) / r) - 1)
  card_L0_N : Nat.card ↥(L0 ⊓ N) = 2 * (2 ^ ((2 * n + 1) / r) - 1)
  BA_coatom : IsCoatom (B ⊔ A)
  normalizer_BA : Subgroup.normalizer ((B ⊔ A : Subgroup G) : Set G) = B ⊔ A
  normalizer_TA : Subgroup.normalizer ((T ⊔ A : Subgroup G) : Set G) = N ⊔ A
  normalizer_A : Subgroup.normalizer (A : Set G) = L0 ⊔ A
  /-- a solvable subgroup meeting `S` and `T` nontrivially lies in `B ⋊ A` ([Sz, Thm 9] + TI) -/
  solv_unique : ∀ M : Subgroup G,
    Group.IsSolvable M → M ⊓ S ≠ ⊥ → M ⊓ T ≠ ⊥ → M ≤ B ⊔ A
  /-- `B = S ⋊ T` is solvable ([Sz, Thm 9]; used in [OS02, Lemma 6.3]) -/
  B_solvable : Group.IsSolvable B
  /-- `B = S ⋊ T` is a Frobenius group with kernel `S`, complement `T` (`M(λ)` acts on
  `S(a, b)` by `(λa, λ^{1+θ}b)`, fixed-point-freely for `λ ≠ 1`; [Sz, Thm 9, §17]); hence a
  subgroup `X ≤ B` with `X ∩ S = 1` meeting `T` nontrivially lies in `T` (Schur–Zassenhaus) -/
  frobenius : ∀ X : Subgroup G, X ≤ B → X ⊓ S = ⊥ → X ⊓ T ≠ ⊥ → X ≤ T

/-! ### `U₃(q)` -/

/-- `d = gcd(3, q+1) = |Z(SU₃(q))|`. -/
def u3d (q : ℕ) : ℕ := Nat.gcd 3 (q + 1)

/-- **[OS02, Prop. 6.5, Case 2], `U₃(3)`** ([Atl]): a maximal `M ≅ L₂(7)` containing two maximal
subgroups `K, K' ≅ Σ₄` that are not conjugate in `M` but conjugate in `G` (`U₃(3)` has one class
of `Σ₄`). This is the input of [OS02, Prop. 5.9] (`osProp59`); the isomorphism types `K, K' ≅ Σ₄`
are not used and are not part of the data. -/
structure U3Case3 (G : Type) [Group G] where
  M : Subgroup G
  K : Subgroup G
  K' : Subgroup G
  M_coatom : IsCoatom M
  M_iso : haveI : Fact (Nat.Prime 7) := ⟨by decide⟩
    Nonempty (M ≃* PSL(2, GaloisField 7 1))
  K_lt : K < M
  K'_lt : K' < M
  K_max : ∀ H : Subgroup G, K < H → H ≤ M → H = M
  K'_max : ∀ H : Subgroup G, K' < H → H ≤ M → H = M
  conj_G : ∃ g : G, conjugateBy g K = K'
  not_conj_M : ¬ ∃ g ∈ M, conjugateBy g K = K'

/-- **[OS02, Prop. 6.5, Case 3], `U₃(5)`**, the form consumed by `RankOne.U3Odd.case5` (the general
form of [OS02, Prop. 5.9]): `𝒢 ≥ Inn G`, a maximal `M ≅ A₇`, two maximal subgroups `K, K'` of `M`
fused by `𝒢` but not conjugate in `M`, and the `𝒢`-stabilizer of `M` is `Inn` of `M`.
It is a theorem on the carrier (`U3OddConcrete.Q5.u3Case5`, explicit `3·A₇ ≤ SU₃(5)`). -/
structure U3Case5 (G : Type) [Group G] where
  𝒢 : Subgroup (MulAut G)
  inn_le : (MulAut.conj : G →* MulAut G).range ≤ 𝒢
  M : Subgroup G
  K : Subgroup G
  K' : Subgroup G
  M_coatom : IsCoatom M
  M_iso : Nonempty (M ≃* alternatingGroup (Fin 7))
  K_lt : K < M
  K'_lt : K' < M
  K_max : ∀ H : Subgroup G, K < H → H ≤ M → H = M
  K'_max : ∀ H : Subgroup G, K' < H → H ≤ M → H = M
  /-- the `𝒢`-stabilizer of `M` consists of conjugations by elements of `M` -/
  stab : ∀ σ ∈ 𝒢, M.map σ.toMonoidHom = M → ∃ g ∈ M, σ = MulAut.conj g
  orbit : ∃ σ ∈ 𝒢, K.map σ.toMonoidHom = K'
  not_conj_M : ¬ ∃ g ∈ M, conjugateBy g K = K'

/-- `q = q₀^b` with `b = k/j` an odd prime: the index of the subfield subgroups `M₄^{q₀}`. -/
def IsU3SubIndex (k j : ℕ) : Prop := j ∣ k ∧ (k / j).Prime ∧ k / j ≠ 2

/-- **`U₃(q)`, `q = 2^k ≥ 4`** ([OS02, Prop. 6.6]; maximal subgroups from [Ha], [GLS3, Thm 6.5.3],
[BHRD, Tables 8.5, 8.6]; `d = gcd(3, q+1)`):
* `M1 ≅ [q³] ⋊ C_{(q²-1)/d}`, the Borel subgroup (stabilizer of an isotropic line);
* `M2 = M2C × M2L ≅ C_{(q+1)/d} × L₂(q)`, the stabilizer of an anisotropic line;
* `M3 ≅ (C_{q+1})² ⋊ Σ₃ / C_d`, the stabilizer of an orthogonal frame;
* `M4 j = N(U₃(2^j))`, `k/j` an odd prime: `U₃(2^j)` or (`k/j = d = 3`) `PGU₃(2^j)`;
* `M5 = M5C ⋊ C₃`, `M5C ≅ C_{(q²-q+1)/d}`, `C₃` acting by `x ↦ x^{q²}`.

The following are derivable and are theorems in
`CDCompact/FiniteSimpleGroups/U3/EvenRep/Basic.lean` (so `S.M1_solvable` etc.
resolve): `U3EvenStd.M1_solvable`, `M3_solvable`, `M5_solvable` (from `M1_Q`, `M3_T`, `M5C_*`),
`U3EvenStd.M5_normalizer` (L0: simplicity + maximality); `M2_normalizer` is superseded by
`U3EvenRep.nrm_eq_M2`. `U3EvenStd.M1_even_centralizer` (`x ∈ M1` of order dividing `(q+1)/d` has
`|M1 ∩ C(x)|` even) is proved from (C1) `M1_M2` + `M1_Q` + Hall conjugacy in
`CDCompact/FiniteSimpleGroups/U3/EvenRep/EvenCentralizer.lean`.

The list of maximal subgroups is stated in the cover form `cover`; the facts `M1_coatom`,
`M2_coatom`, `M3_coatom`, `M4_coatom`, `M5_coatom`, `M4_class` and `max_cover` are theorems
(namespace `U3EvenStd`) in `CDCompact/FiniteSimpleGroups/U3/EvenRep/Basic.lean`. -/
structure U3EvenStd (G : Type) [Group G] (k : ℕ) where
  two_le : 2 ≤ k
  card_G : Nat.card G * u3d (2 ^ k) = (2 ^ k) ^ 3 * ((2 ^ k) ^ 2 - 1) * ((2 ^ k) ^ 3 + 1)
  M1 : Subgroup G
  M2 : Subgroup G
  M3 : Subgroup G
  M4 : ℕ → Subgroup G
  M5 : Subgroup G
  M2C : Subgroup G
  M2L : Subgroup G
  M5C : Subgroup G
  card_M1 : Nat.card M1 * u3d (2 ^ k) = (2 ^ k) ^ 3 * ((2 ^ k) ^ 2 - 1)
  card_M2 : Nat.card M2 * u3d (2 ^ k) = 2 ^ k * ((2 ^ k) ^ 2 - 1) * (2 ^ k + 1)
  card_M3 : Nat.card M3 * u3d (2 ^ k) = 6 * (2 ^ k + 1) ^ 2
  card_M4 : ∀ j, IsU3SubIndex k j → Nat.card (M4 j) * u3d (2 ^ j) =
    (2 ^ j) ^ 3 * ((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1) * Nat.gcd (k / j) (u3d (2 ^ k))
  card_M5 : Nat.card M5 * u3d (2 ^ k) = 3 * ((2 ^ k) ^ 2 - 2 ^ k + 1)
  /-- **cover form of the list of maximal subgroups** ([Ha, p. 158], [BHRD, Tables 8.5, 8.6]):
  every proper subgroup lies in a `G`-conjugate of `M1`, `M2`, `M3` or `M5`, or in
  an automorphic image of some `M4 j`, and in a `G`-conjugate of `M4 j` when
  `gcd(k/j, d) = 1`. Justification: `G` is finite, so a proper `H` lies in a maximal subgroup
  `M`; [Ha]/[BHRD, Table 8.5] say that `M` is `G`-conjugate to a member of one of the listed
  classes. The classes of `M1, M2, M3, M5` are single `G`-classes (column `c = 1`). The subfield
  groups `N(U₃(2^j))` form `c = ((q+1)/(q₀+1), 3) = gcd(k/j, d)` `G`-classes (BHRD column `c`),
  fused by the diagonal automorphisms `PGU₃(q)`; hence `σ`, and one `G`-class (the extra conjunct)
  when `c = 1`. This last conjunct is `M4_class` (BHRD column `c`). Maximality of the listed groups
  (`M1_coatom`, …, `M5_coatom`) and the coatom form `max_cover` are theorems
  (`FiniteSimpleGroups/U3/EvenRep/Basic.lean`, section `Cover`). -/
  cover : ∀ H : Subgroup G, H ≠ ⊤ →
    (∃ g : G, H ≤ conjugateBy g M1) ∨ (∃ g : G, H ≤ conjugateBy g M2) ∨ (∃ g : G, H ≤ conjugateBy g M3) ∨
    (∃ g : G, H ≤ conjugateBy g M5) ∨
    ∃ j, IsU3SubIndex k j ∧ ∃ σ : G ≃* G, H.map σ.toMonoidHom ≤ M4 j ∧
      (Nat.gcd (k / j) (u3d (2 ^ k)) = 1 → ∃ g : G, H ≤ conjugateBy g (M4 j))
  /-- `M2 = M2C × M2L` -/
  M2C_le : M2C ≤ M2
  M2L_le : M2L ≤ M2
  M2C_inf : M2C ⊓ M2L = ⊥
  M2C_sup : M2C ⊔ M2L = M2
  M2C_comm : ∀ x ∈ M2C, ∀ y ∈ M2L, x * y = y * x
  M2C_cyclic : IsCyclic M2C
  card_M2C : Nat.card M2C * u3d (2 ^ k) = 2 ^ k + 1
  M2L_iso : haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    Nonempty (M2L ≃* PSL(2, GaloisField 2 k))
  /-- `M4 j ≅ U₃(2^j)` when `gcd(k/j, d) = 1` (and `2^j ≥ 3`, so that the carrier exists) -/
  M4_iso : ∀ (j : ℕ) (hj : 0 < j) (hv : (LieTypeIndex.twistedA 2 ⟨2, j, Nat.prime_two, hj⟩).Valid),
    IsU3SubIndex k j → Nat.gcd (k / j) (u3d (2 ^ k)) = 1 →
    Nonempty (M4 j ≃* U3Group ⟨2, j, Nat.prime_two, hj⟩ hv)
  /-- `M4 j ≅ PGU₃(2^j)` contains `U₃(2^j)` with index `3` when `k/j = d = 3` -/
  M4_pgu : ∀ (j : ℕ) (hj : 0 < j) (hv : (LieTypeIndex.twistedA 2 ⟨2, j, Nat.prime_two, hj⟩).Valid),
    IsU3SubIndex k j → Nat.gcd (k / j) (u3d (2 ^ k)) = 3 →
    ∃ U : Subgroup G, U ≤ M4 j ∧ (U.subgroupOf (M4 j)).Normal ∧
      Nat.card (M4 j) = 3 * Nat.card U ∧ Nonempty (U ≃* U3Group ⟨2, j, Nat.prime_two, hj⟩ hv)
  /-- `M5 = M5C ⋊ C₃` -/
  M5C_le : M5C ≤ M5
  M5C_normal : (M5C.subgroupOf M5).Normal
  M5C_cyclic : IsCyclic M5C
  card_M5C : Nat.card M5C * u3d (2 ^ k) = (2 ^ k) ^ 2 - 2 ^ k + 1
  M5_action : ∃ c ∈ M5, orderOf c = 3 ∧ ∀ x ∈ M5C, c * x * c⁻¹ = x ^ ((2 ^ k) ^ 2)
  -- Further Std inputs, used only to derive `U3EvenRep`.
  /-- `G` is simple ([Hu, II.10.13]) -/
  simple : IsSimpleGroup G
  /-- `M1 = Q ⋊ T₁`, `|Q| = q³`, `T₁` cyclic ([BHRD, Table 8.5] "`E_q^{1+2}:(q²−1)`"; [Ha] item 1) -/
  M1_Q : ∃ Q T₁ : Subgroup G, Q ≤ M1 ∧ (Q.subgroupOf M1).Normal ∧ Nat.card Q = (2 ^ k) ^ 3 ∧
    T₁ ≤ M1 ∧ IsCyclic T₁ ∧ Q ⊓ T₁ = ⊥ ∧ Q ⊔ T₁ = M1
  /-- `M3 = T₃ ⋊ Σ₃` with `T₃` abelian of order `(q+1)²/d` ([BHRD, Table 8.5] "`(q+1)²:S₃`";
  [Ha] item 3) -/
  M3_T : ∃ T₃ : Subgroup G, T₃ ≤ M3 ∧ (T₃.subgroupOf M3).Normal ∧
    (∀ a ∈ T₃, ∀ b ∈ T₃, a * b = b * a) ∧ Nat.card T₃ * u3d (2 ^ k) = (2 ^ k + 1) ^ 2 ∧
    ∃ π : M3 →* Equiv.Perm (Fin 3), Function.Surjective π ∧ π.ker = T₃.subgroupOf M3
  /-- (C1) **[elementary, not verbatim]** `M2C ≤ M1^g`, and `M2L ∩ M1^g` is a Borel subgroup
  `q:(q−1)` of `L₂(q)` (stabilizer of an isotropic point of the axis) -/
  M1_M2 : ∃ g : G, M2C ≤ conjugateBy g M1 ∧ Nat.card ↥(M2L ⊓ conjugateBy g M1) = 2 ^ k * (2 ^ k - 1)
  /-- (C2) **[elementary, not verbatim]** `M3 ∩ M2^g ⊇ T₃ : ⟨τ⟩` has order `2(q+1)²/d` ([Ha] items
  2–3) -/
  M3_M2 : ∃ g : G, Nat.card ↥(M3 ⊓ conjugateBy g M2) * u3d (2 ^ k) = 2 * (2 ^ k + 1) ^ 2
  /-- (C4) **[elementary, not verbatim]** `M4 j ⊇ C₀ × L₂(2^j)` with `L₂(2^j)` inside a conjugate of
  `M2L` -/
  M4_M2 : ∀ j, IsU3SubIndex k j → ∃ (g : G) (L₀ : Subgroup G), L₀ ≤ M4 j ⊓ conjugateBy g M2L ∧
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    Nonempty (L₀ ≃* PSL(2, GaloisField 2 j))
  /-- (C4′) **[elementary, not verbatim]** the `Σ₃` of `𝔽₂`-permutation matrices of `SU₃(2)` lies in
  a conjugate of `M3` -/
  M4_M3 : IsU3SubIndex k 1 → ∃ g : G, 6 ∣ Nat.card ↥(M4 1 ⊓ conjugateBy g M3)
  /-- (C6) **[elementary, not verbatim]** `M4 j ∩ (M4 j′)^g ⊇ U₃(2^{gcd(j,j′)})` (subfield chain); stated as `|U₃(2^i)| ∣ |M4 j ∩ (M4 j′)^g|` -/
  M4_M4 : ∀ j j', IsU3SubIndex k j → IsU3SubIndex k j' → j ≠ j' → ∃ g : G,
    (2 ^ Nat.gcd j j') ^ 3 * ((2 ^ Nat.gcd j j') ^ 2 - 1) * ((2 ^ Nat.gcd j j') ^ 3 + 1) ∣
      Nat.card ↥(M4 j ⊓ conjugateBy g (M4 j')) * u3d (2 ^ Nat.gcd j j')

/-! ### `²G₂(q)` -/

/-- `q = q₀^b`, `q₀ = 3^(2j+1)`, `b = (2m+1)/(2j+1) > 1`: the index of a proper subfield
`GF(q₀) < GF(q)`. [Kl, Thm C] and [BHRD, Table 8.43] only list `b` prime; primality is not used, so it is not required. -/
def IsReeSubIndex (m j : ℕ) : Prop := (2 * j + 1) ∣ (2 * m + 1) ∧ j < m

/-- `M ≅ ²G₂(3) ≅ Aut(L₂(8)) = PΓL₂(8)` ([Kl, p. 60]: "`²G₂(3) ≅ Aut(L₂(8)) ≅ L₂(8).3`";
[BHRD, Table 8.43, note `R(3) ≅ L₂(8):3`]), in the only form used: a normal subgroup
`L ≅ L₂(8)` of index `3` with `C_M(L) = 1` (`Aut(L₂(8))` acts faithfully on `L₂(8)`). -/
def ReePGaml28 (M : Subgroup G) : Prop :=
  ∃ L : Subgroup G, L ≤ M ∧ (L.subgroupOf M).Normal ∧ Nat.card M = 3 * Nat.card L ∧
    M ⊓ Subgroup.centralizer (L : Set G) = ⊥ ∧
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    Nonempty (L ≃* PSL(2, GaloisField 2 3))

/-- **Subfield type** (the row `C_{R₀}(ψ_α) ≅ ²G₂(q₀)`, `q = q₀^α`, `α` prime, of [Kl, Thm C];
class `C5`, `R(q₀)`, `q = q₀^r`, `r` prime, of [BHRD, Table 8.43]), intrinsically and
abstractly: `M` has the order `q₀³(q₀³+1)(q₀-1)` of `²G₂(q₀)`, `q₀ = 3^(2j+1)`
for a proper subfield index `j` (`IsReeSubIndex`, prime index not required), and `M ≅ ²G₂(q₀)`
(TauCeti's carrier, `j ≥ 1`) or, for `q₀ = 3`, `M` carries the `PΓL₂(8)` data `ReePGaml28`.
No embedding `²G₂(q₀) → ²G₂(q)` is part of the statement. -/
def IsReeSubfieldType (m : ℕ) (M : Subgroup G) : Prop :=
  ∃ j, IsReeSubIndex m j ∧
    Nat.card M = (3 ^ (2 * j + 1)) ^ 3 * ((3 ^ (2 * j + 1)) ^ 3 + 1) * (3 ^ (2 * j + 1) - 1) ∧
    ((∃ hv : (LieTypeIndex.reeG2 j).Valid, Nonempty (M ≃* ReeGroup j hv)) ∨
      (j = 0 ∧ ReePGaml28 M))

/-- **`²G₂(q)`, `q = 3^(2m+1) ≥ 27`, `s = 3^(m+1) = √(3q)`** ([OS02, Prop. 6.7]; maximal subgroups
[Kl, Thm C]):
* `M1 = P ⋊ C_{q-1}`, `|P| = q³`, the Borel subgroup;
* `M2 = C_G(z) = M2Z × M2L ≅ C₂ × L₂(q)`;
* `M3 = N(C₂²) ≅ (C₂² × D_{(q+1)/2}) ⋊ C₃` (order `6(q+1)`);
* `Mp, Mm ≅ C_{q ± s + 1} ⋊ C₆`, `C₆` acting by `x ↦ x^q`;
* the subfield subgroups `²G₂(3^(2j+1))` (`²G₂(3) ≅ Aut(L₂(8)) = L₂(8) ⋊ C₃`, [OS02, proof of
  Prop. 6.7], citing Janko) enter only abstractly, through `IsReeSubfieldType` in `max_cover`.

Maximality of `M1, M2, M3` (`*_coatom`) and the factor `M2L ≅ L₂(q)` of `M2`
are not used and are not part of the data; `max_cover` and the orders carry what is used.
The subfield subgroups are given by the abstract row `IsReeSubfieldType` (prime index not
required); `Mp_coatom`/`Mm_coatom` are not part of the data (they follow from `max_cover`, the
orders and a Zsigmondy prime, `Ree67.step`), and the tori `MpC`, `MmC` are only required to be
commutative. -/
structure ReeStd (G : Type) [Group G] (m : ℕ) where
  one_le : 1 ≤ m
  /-- [Carter, 14.3.2] -/
  card_G : Nat.card G =
    (3 ^ (2 * m + 1)) ^ 3 * ((3 ^ (2 * m + 1)) ^ 3 + 1) * (3 ^ (2 * m + 1) - 1)
  M1 : Subgroup G
  M2 : Subgroup G
  M3 : Subgroup G
  Mp : Subgroup G
  Mm : Subgroup G
  M2Z : Subgroup G
  MpC : Subgroup G
  MmC : Subgroup G
  card_M1 : Nat.card M1 = (3 ^ (2 * m + 1)) ^ 3 * (3 ^ (2 * m + 1) - 1)
  card_M2 : Nat.card M2 = 3 ^ (2 * m + 1) * ((3 ^ (2 * m + 1)) ^ 2 - 1)
  card_M3 : Nat.card M3 = 6 * (3 ^ (2 * m + 1) + 1)
  card_Mp : Nat.card Mp = 6 * (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1)
  card_Mm : Nat.card Mm = 6 * (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1)
  /-- [Kl, Thm C] (with `R = R₀`: every maximal subgroup is `R₀`-conjugate to a row of List C;
  one class each of `M1, …, Mm`), [BHRD, Table 8.43]. The subfield row `C_{R₀}(ψ_α) ≅ ²G₂(q₀)`
  is stated abstractly (`IsReeSubfieldType`): it only records the isomorphism type and order. -/
  max_cover : ∀ M : Subgroup G, IsCoatom M →
    (∃ g : G, M = conjugateBy g M1) ∨ (∃ g : G, M = conjugateBy g M2) ∨ (∃ g : G, M = conjugateBy g M3) ∨
    (∃ g : G, M = conjugateBy g Mp) ∨ (∃ g : G, M = conjugateBy g Mm) ∨ IsReeSubfieldType m M
  M1_solvable : Group.IsSolvable M1
  M3_solvable : Group.IsSolvable M3
  Mp_solvable : Group.IsSolvable Mp
  Mm_solvable : Group.IsSolvable Mm
  /-- `M2 = C_G(M2Z)`, `|M2Z| = 2` (the factor `L₂(q)` of `M2 = M2Z × L₂(q)` is not used) -/
  M2Z_le : M2Z ≤ M2
  card_M2Z : Nat.card M2Z = 2
  M2_centralizer : Subgroup.centralizer (M2Z : Set G) = M2
  /-- `M4± = C ⋊ C₆` -/
  MpC_le : MpC ≤ Mp
  MmC_le : MmC ≤ Mm
  MpC_normal : (MpC.subgroupOf Mp).Normal
  MmC_normal : (MmC.subgroupOf Mm).Normal
  /-- the tori are commutative ([Kl, Thm C] and [BHRD, Table 8.43] list them as
  cyclic, `Z_{q±√(3q)+1} : Z₆`; Ward's `[Wa]` local analysis gives them abelian) -/
  MpC_comm : ∀ x ∈ MpC, ∀ y ∈ MpC, x * y = y * x
  MmC_comm : ∀ x ∈ MmC, ∀ y ∈ MmC, x * y = y * x
  card_MpC : Nat.card MpC = 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1
  card_MmC : Nat.card MmC = 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1
  /-- `M± = C± ⋊ ⟨c⟩`, `c` of order `6` acting on `C±` by a power map `x ↦ x^Q` without fixed
  points of `c^i`, `1 ≤ i ≤ 5` (weaker than `x ↦ x^q` of [OS02, p. 46];
  the fixed-point-free action is Ward's `W± ≅ Z₆` [Wa, part (4)]; for `Q = q` it is arithmetic) -/
  Mp_action : ∃ c ∈ Mp, orderOf c = 6 ∧ ∃ Q : ℕ, 1 ≤ Q ∧ (∀ x ∈ MpC, c * x * c⁻¹ = x ^ Q) ∧
    ∀ i, 1 ≤ i → i ≤ 5 → ∀ x ∈ MpC, x ^ (Q ^ i) = x → x = 1
  Mm_action : ∃ c ∈ Mm, orderOf c = 6 ∧ ∃ Q : ℕ, 1 ≤ Q ∧ (∀ x ∈ MmC, c * x * c⁻¹ = x ^ Q) ∧
    ∀ i, 1 ≤ i → i ≤ 5 → ∀ x ∈ MmC, x ^ (Q ^ i) = x → x = 1
  Mp_normalizer : ∀ P : Subgroup G, P ≤ MpC → P ≠ ⊥ → Subgroup.normalizer (P : Set G) = Mp
  Mm_normalizer : ∀ P : Subgroup G, P ≤ MmC → P ≠ ⊥ → Subgroup.normalizer (P : Set G) = Mm
  -- Further Std inputs, used only to derive `ReeRep`.
  /-- `M1 = P ⋊ T`, `|P| = q³`, `T` of order `q − 1` ([Kl, Thm C]; [BHRD, Table 8.43]; `T` is
  cyclic there, only commutativity is required) -/
  M1P : Subgroup G
  M1T : Subgroup G
  M1P_le : M1P ≤ M1
  M1P_normal : (M1P.subgroupOf M1).Normal
  card_M1P : Nat.card M1P = (3 ^ (2 * m + 1)) ^ 3
  M1T_le : M1T ≤ M1
  M1T_comm : ∀ x ∈ M1T, ∀ y ∈ M1T, x * y = y * x
  card_M1T : Nat.card M1T = 3 ^ (2 * m + 1) - 1
  /-- **[elementary, not verbatim]** the Sylow `3`-subgroup `P` is TI with normalizer `M1` (from
  the `2`-transitive action on `q³ + 1` points with cyclic two-point stabilizer, [Wa], [HB3, XI.13]) -/
  M1_TI : ∀ g : G, M1P ⊓ conjugateBy g M1P ≠ ⊥ → g ∈ M1
  /-- **[not verbatim]** `|N_G(⟨x⟩)|` is even for every `x` of order `3` (Ward's class list: the
  real class with `|C(x)| = q³`, the two non-real classes with `|C(x)| = 2q²`; [Wa], Levchuk–Nuzhin) -/
  three_norm_even : ∀ x : G, orderOf x = 3 → Even (Nat.card (Subgroup.normalizer (Subgroup.zpowers x : Set G)))
  /-- `M3 = N_G(V)` for a four-group `V` ([Kl, Thm C]) -/
  M3V : Subgroup G
  card_M3V : Nat.card M3V = 4
  nrm_M3V : Subgroup.normalizer (M3V : Set G) = M3
  /-- the subgroups of order `8` (the Sylow `2`-subgroups) are elementary abelian ([Kl, p. 60]) -/
  syl2_elem : ∀ E : Subgroup G, Nat.card E = 8 → ∀ e ∈ E, e ^ 2 = 1
  /-- `N_G(E) ≅ 2³:7:3` for `E` of order `8` ([Kl, p. 62, Case 2], citing [Wa, p. 63]) -/
  syl2_nrm : ∀ E : Subgroup G, Nat.card E = 8 → Nat.card (Subgroup.normalizer (E : Set G)) = 168

/-- **[Kl, Thm C] intrinsically** (proved in `ReeKleidman.reeStdExt`). For
`q = 3^(2m+1) ≥ 27`, `s = 3^(m+1)`:
* every maximal subgroup `M` of `²G₂(q)` is, row by row of [Kl, Thm C, List C] (with `R = R₀`;
  the conjugacy class statements dropped):
  1. `N(P)` for a subgroup `P` of order `q³` (a Sylow `3`-subgroup; row `P = [q³]:Z_{q-1}`,
     "parabolic"; [BHRD, Table 8.43] `E_q^{1+1+1}:(q-1)`);
  2. `C(t)` for an involution `t` (row `C_{R₀}(i) ≅ 2 × L₂(q)`, "involution centralizer");
  3. `N(V)` for a four-group `V` (row `(2² × D_{(q+1)/2}):3`, "four-group normalizer");
  4. `N(A)` for a commutative `A` of order `q ± s + 1` (rows `M± W± ≅ Z_{q±s+1}:Z₆`; `A = M±` is
     normal in the maximal subgroup `M± W±` and not normal in the simple group, so
     `N(A) = M± W±`);
  5. of subfield type (`IsReeSubfieldType`, row `C_{R₀}(ψ_α) ≅ ²G₂(q₀)`);
* (row 4, the tori are cyclic, `Z_{q ± √(3q) + 1}` in [Kl, Thm C] and [BHRD, Table 8.43]) every commutative subgroup of order
  `q ± s + 1` is cyclic.
The Sylow `2`-normalizer row `2³:7:3` of [Kl] only occurs for `q = 3` (excluded, `m ≥ 1`). -/
def ReeMaxCover (G : Type) [Group G] (m : ℕ) : Prop :=
  (∀ M : Subgroup G, IsCoatom M →
    (∃ P : Subgroup G, Nat.card P = (3 ^ (2 * m + 1)) ^ 3 ∧ M = Subgroup.normalizer (P : Set G)) ∨
    (∃ t : G, orderOf t = 2 ∧ M = Subgroup.centralizer {t}) ∨
    (∃ V : Subgroup G, Nat.card V = 4 ∧ (∀ v ∈ V, v ^ 2 = 1) ∧ M = Subgroup.normalizer (V : Set G)) ∨
    (∃ A : Subgroup G, (∀ x ∈ A, ∀ y ∈ A, x * y = y * x) ∧
      (Nat.card A = 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1 ∨
        Nat.card A = 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) ∧ M = Subgroup.normalizer (A : Set G)) ∨
    IsReeSubfieldType m M) ∧
  ∀ A : Subgroup G, (∀ x ∈ A, ∀ y ∈ A, x * y = y * x) →
    (Nat.card A = 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1 ∨
      Nat.card A = 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) → IsCyclic A

/-- **Further facts used in the Lean proof of [OS02, Prop. 6.7]**, on a fixed `ReeStd`. Each is
proved from the `ReeStd` facts (of `G` and of the subfield groups
`²G₂(3^(2j+1))`) and `autPrimeIndexL2Sz`. -/
structure ReeRep {G : Type} [Group G] {m : ℕ} (S : ReeStd G m) : Prop where
  /-- `²G₂(3) ≅ PΓL₂(8) = L₂(8) ⋊ ⟨φ⟩` ([OS02, proof of Prop. 6.7],
  citing Janko) carries the data of [OS02, Lemma 6.3]; and every nonsolvable subgroup of it contains
  `L = L₂(8)` (`H/(H ∩ L)` is cyclic of order `≤ 3`, and the proper subgroups of `L₂(8)`, of
  orders dividing `56`, `18`, `14`, are solvable [Hu, II.8.27]). Stated for every subgroup
  carrying the `PΓL₂(8)` data `ReePGaml28`. -/
  pgaml_aut : ∀ M : Subgroup G, ReePGaml28 M →
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    ∃ D : L2FieldAutData M 2 3, ∀ H : Subgroup M, ¬ Group.IsSolvable H → D.L ≤ H
  /-- [OS02, proof of Prop. 6.7], condition (1a) of [OS02, Prop. 5.11]:
  for every maximal subgroup `M` and `x ∈ M` of odd prime order, `|N_M(⟨x⟩)|` is even. [OS02] check
  it from the list [Kl, Thm C]: `M2 ⊇ C₂ = Z(M2)`; `M1 = P ⋊ C_{q-1}`: `x` of order `≠ 3` lies in
  a complement, elements of order `3` are `(0,b,c)`, normalized by `-1` up to conjugacy;
  `M3`: `C₂²` centralizes the elements of order prime to `6`, and an element of order
  `3` centralizes an involution of the Sylow `2³` (`N(2³) = 2³:7:3`); `M4± = C ⋊ C₆`: `C` is
  normal, and `C₆` contains an involution centralizing its `C₃`; `M5 ≅ ²G₂(q₀)` recursively, down
  to `²G₂(3) ≅ PΓL₂(8)` (`D₁₄`, `D₁₈`, and `C(φ) ⊇ PGL₂(2)` for outer elements of order `3`). -/
  coatom_norm_even : ∀ M : Subgroup G, IsCoatom M → ∀ x ∈ M, (orderOf x).Prime →
    Odd (orderOf x) → Even (Nat.card ↥(M ⊓ Subgroup.normalizer (Subgroup.zpowers x : Set G)))
  /-- The step "for `1 ≠ H ⊆ T`, Lemma 3.1 applies with
  `Ĥ = N(H) = M`" of [OS02, proof of Prop. 6.7], as a group-theoretic fact. Let `1 ≠ H ≤ C`
  (`C = MpC`) and `H < K < G` with `K ∩ N(H) = K ∩ Mp = H`. Then every maximal subgroup containing
  `K` is a subfield subgroup `²G₂(q₀)` (the orders of `M1, M2, M3, Mm` are prime to `|C|`, and in
  a conjugate of `Mp` the subgroup `H` is normal), and descending through the subfield subgroups
  [Kl, Thm C] the only possibility is `H = C₇`, `K = 2³:7` inside a `²G₂(3) ≅ PΓL₂(8)`, with
  `2³` a Sylow `2`-subgroup of `G`. Every maximal subgroup containing `K` is then some `²G₂(q₀)`,
  which contains `K' = N_G(2³) = 2³:7:3` (order `168` in every `²G₂(q₀)`, [Kl], [Wa]). In all
  cases no conjugate of `M2` contains `K` (`|M2|` is prime to `|C|`). -/
  MpC_hull : ∀ H K : Subgroup G, H ≠ ⊥ → H ≤ S.MpC → H < K → K ≠ ⊤ → K ⊓ S.Mp = H →
    ∃ K' : Subgroup G, K < K' ∧ ∀ M : Subgroup G, IsCoatom M → K ≤ M →
      K' ≤ M ∧ ∀ g : G, M ≠ conjugateBy g S.M2
  /-- The same for `MmC`. -/
  MmC_hull : ∀ H K : Subgroup G, H ≠ ⊥ → H ≤ S.MmC → H < K → K ≠ ⊤ → K ⊓ S.Mm = H →
    ∃ K' : Subgroup G, K < K' ∧ ∀ M : Subgroup G, IsCoatom M → K ≤ M →
      K' ≤ M ∧ ∀ g : G, M ≠ conjugateBy g S.M2

/-- `ReeStd` together with the further facts `ReeRep`: the form used for [OS02, Prop. 6.7]. -/
structure ReeData (G : Type) [Group G] (m : ℕ) extends ReeStd G m where
  rep : ReeRep toReeStd

end CDCompact.RankOne
