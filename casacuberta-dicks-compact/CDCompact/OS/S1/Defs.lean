/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.ExternalTopology
import CDCompact.FiniteSimpleGroups.Data.Groups
import CDCompact.OS.S1.Families
import Mathlib.GroupTheory.Index

/-!
# Oliver–Segev: universal complexes, singular sets and the Euler characteristic index

Definitions:
* the subposets `famAbove F H = F_{>H}` and `famGe F 𝓗 = F_{≥𝓗}` (`SLV G` is in
  `OS/S1/Families.lean`);
* `IsFComplex`, `IsHUniversal`, `IsUniversal`, and `InU G F` (`(G, F) ∈ 𝒰`);
* the singular sets `fixedSetAbove`, `fixedSetFam`, `fixedSetConj`, `singularSet`,
  `fixedSetDiv`;
* `posetEuler` (Euler characteristic of the nerve of a finite poset, counted by chains) and
  `eulerIndex` (`i_F(H)`).

Theorems on these notions (stated where they are proved):

| [OS02] | here |
|---|---|
| Cor. 2.5 | `osCor25` (`OS/S2/Cor25.lean`) |
| Prop. 5.9 | `osProp59` (`OS/S5/Prop59.lean`; the `G`-conjugate case) |
| Prop. 6.4 | `osProp64` (`OS/S6/Prop64Perm.lean`) |
-/

open Set Topology CategoryTheory

namespace CDCompact

variable {G : Type} [Group G]

/-! ### Families -/

/-- `F_{>H}`: the members of `F` strictly containing `H`. -/
def famAbove (F : Set (Subgroup G)) (H : Subgroup G) : Set (Subgroup G) :=
  {K | K ∈ F ∧ H < K}

/-- `F_{≥𝓗}`: the members of `F` containing some member of `𝓗`. -/
def famGe (F 𝓗 : Set (Subgroup G)) : Set (Subgroup G) :=
  {K | K ∈ F ∧ ∃ H ∈ 𝓗, H ≤ K}

/-- `F` is closed under conjugation (a *family* of subgroups). -/
def IsConjClosed (F : Set (Subgroup G)) : Prop :=
  ∀ H ∈ F, ∀ g : G, H.map (MulAut.conj g).toMonoidHom ∈ F

/-! ### Universal complexes -/

variable {X : Type} [TopologicalSpace X]

/-- A `(G, F)`-complex: all isotropy groups lie in `F`. -/
def IsFComplex (G : Type) [Group G] (C : Set X) [MulAction G C] (F : Set (Subgroup G)) : Prop :=
  ∀ x : C, MulAction.stabilizer G x ∈ F

/-- An H-universal `(G, F)`-complex: a `(G, F)`-complex with `X^H` acyclic for every `H ∈ F`. -/
def IsHUniversal (G : Type) [Group G] (C : Set X) [MulAction G C] (F : Set (Subgroup G)) :
    Prop :=
  IsFComplex G C F ∧ ∀ H ∈ F, IsAcyclic (fixedSet H C)

/-- A universal `(G, F)`-complex: a `(G, F)`-complex with `X^H` contractible for every `H ∈ F`. -/
def IsUniversal (G : Type) [Group G] (C : Set X) [MulAction G C] (F : Set (Subgroup G)) :
    Prop :=
  IsFComplex G C F ∧ ∀ H ∈ F, ContractibleSpace (fixedSet H C)

/-- `(G, F) ∈ 𝒰`: there is a 2-dimensional H-universal `(G, F)`-complex. -/
def InU (G : Type) [Group G] (F : Set (Subgroup G)) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : CWComplex C)
    (_ : MulAction G C), IsAdmissibleAction G C ∧ DimLE C 2 ∧ IsHUniversal G C F

/-! ### Singular sets -/

/-- `X^{>H} = {x | G_x ⊋ H}`. -/
def fixedSetAbove (H : Subgroup G) (C : Set X) [MulAction G C] : Set X :=
  Subtype.val '' {x : C | H < MulAction.stabilizer G x}

/-- `X^𝓗 = ⋃_{H ∈ 𝓗} X^H`. -/
def fixedSetFam (𝓗 : Set (Subgroup G)) (C : Set X) [MulAction G C] : Set X :=
  ⋃ H ∈ 𝓗, fixedSet H C

/-- `X^{(H)} = ⋃_g X^{gHg⁻¹}`. -/
def fixedSetConj (H : Subgroup G) (C : Set X) [MulAction G C] : Set X :=
  ⋃ g : G, fixedSet (H.map (MulAut.conj g).toMonoidHom) C

/-- The singular set `X_s = ⋃_{H ≠ 1} X^H`. -/
def singularSet (G : Type) [Group G] (C : Set X) [MulAction G C] : Set X :=
  fixedSetFam {H : Subgroup G | H ≠ ⊥} C

/-- `X^{[n]} = {x | n ∣ |G_x|}`. -/
def fixedSetDiv (G : Type) [Group G] (n : ℕ) (C : Set X) [MulAction G C] : Set X :=
  Subtype.val '' {x : C | n ∣ Nat.card (MulAction.stabilizer G x)}

/-! ### The Euler characteristic index -/

/-- The Euler characteristic of the nerve of a finite poset, `∑_n (-1)^n · #{n-chains}`, where
an `n`-chain is a strictly increasing map `Fin (n + 1) → P`. -/
noncomputable def posetEuler (P : Type) [Preorder P] : ℤ :=
  ∑ n ∈ Finset.range (Nat.card P), (-1) ^ n * (Nat.card {f : Fin (n + 1) → P // StrictMono f} : ℤ)

/-- **Euler characteristic index** ([OS02, Def. 2.1]):
`i_F(H) = (1 - χ(N(F_{>H}))) / [N_G(H) : H]`. -/
noncomputable def eulerIndex (F : Set (Subgroup G)) (H : Subgroup G) : ℚ :=
  (1 - posetEuler (famAbove F H)) / (H.relIndex (Subgroup.normalizer (H : Set G)) : ℚ)

end CDCompact
