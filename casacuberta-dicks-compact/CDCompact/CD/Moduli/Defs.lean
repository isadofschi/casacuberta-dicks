/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Moduli.Smooth
import CDCompact.Cited.Brown.EdgePath
import CDCompact.CD.Presentation.Consequences
import CDCompact.Shared.Geometry.Lie.LieCalculus
import CDCompact.Shared.Geometry.Lie.LieAlgCentralizer
import CDCompact.Shared.Geometry.Lie.CentralizerUnitary
import CDCompact.Shared.AlgebraicTopology.CombComplex.Basic

/-!
# The general theory of the moduli ([SC25, §5]): definitions

Definitions for the general results of [SC25, §5], which are proved in `CD/Moduli/` (table).
They concern the moduli `M`, the gauge group
`ℋ`, the quotient `M̄ = M/ℋ` and the word maps `W`, `W̄` of `CD/Moduli/Moduli.lean`, for arbitrary
Brown data `D` and an arbitrary homomorphism `ρ₀ : G → 𝔾`. Nothing here depends on a particular
group, character or Oliver–Segev graph.

| [SC25] | theorem | shape |
|---|---|---|
| Cor. 5.4 | `connectednessModuli`, `orientableModuliBar` | general: centralizers path connected |
| Prop. 5.5 | `universalIsUnique` | `𝔾 = U(m)`, Schur form of irreducibility |
| Thm. 5.7 | `wordDifferential` (letters), `wordDifferentialEdgePath` (paper) | |
| Lemma 5.8 | `CDCompact.rankWordMaps` | `ker d_p W ≤ ker d_p X` |
| Lemma 5.9 | `removingConstants` | `C(C(ρ₀ G_v))` path connected |
| Prop. 5.10 | `gaugeInvariantDeformation` | generalized: insert `c v` at every vertex |
| Prop. 5.11 | `equivariantHomotopyToDeformation` | generalized, as 5.10 |

**Generalization of [SC25, Props. 5.10–5.11].** The paper inserts paths `γᵢ`, `βᵢ` between the
factors `τ_{eᵢ}` along the two tree paths of a non-tree edge `η`. Here `tauVc τ c v` is `τ_v` with
an element `c u` inserted after each factor, at every vertex `u` of the tree path, and
`deformX τ c c' η = (tauVc τ c (s η))⁻¹ τ_η⁻¹ ρ₀(g_η) tauVc τ c' (w η)`. The paper's `F` is the
case `c = γ⁻¹` along the path to `s(η)` and `c' = β` along the path to `w(η)`. Its map `Z`, with
the matrices `A_e, B_i, C_i`, is a regrouping of such a `deformX`, read off from [SC25, Table 6].
The invariance condition `c u ∈ C(C(ρ₀(G_u)))` for `u ≠ v₀` is the
paper's "commutes with `C(ρ₀(G_{t(eᵢ)}))`".
**Link to the combinatorial complexes.** `IsBrownDataFor D K` says that `D` is Brown data read off
the 1-skeleton of a combinatorial complex `K`: orbit representatives and their stabilizers. Brown
choices on the 1-skeleton give such data (`Choices.isBrownDataFor`, `CD/Presentation/ChoicesExt.lean`).

## Source

[SC25, §5]. Everything is stated for an arbitrary Lie group `𝔾` and for `G`-graphs whose action
need not be faithful. This covers both [SC25] and [PSC25, §5], where `Ĝ = SL₂(q)` acts through
`PSL₂(q)`. The
generalization of Props. 5.10–5.11 below (insertions at every vertex) is in the Lean statements only.
-/

open scoped Manifold ContDiff Topology
open CDCompact CDCompact.ClosedSubgroup

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace CDCompact

end CDCompact

namespace BrownData

noncomputable section

/-! ### Algebraic and topological statements -/

section Algebraic

variable {G : Type} [Group G] (D : BrownData.{0, 0, 0} G)
variable {𝔾 : Type} [Group 𝔾] (ρ₀ : G →* 𝔾)

/-- `τ_v` with `c u` inserted at every vertex `u` of the tree path `v₀ → v`:
`tauVc τ c v = c v · τ_{par v} · tauVc τ c (s(par v))` and `tauVc τ c v₀ = c v₀`. With `c = 1`
this is `tauV` (`τ_v = τ_{par v} τ_{s(par v)}`). -/
def tauVc (τ : D.Moduli ρ₀) (c : D.V → 𝔾) (v : D.V) : 𝔾 :=
  if h : (D.par v).isSome then
    c v * (τ ((D.par v).get h) : 𝔾) * tauVc τ c (D.src ((D.par v).get h))
  else c v
termination_by D.depth v
decreasing_by exact D.depth_lt (Option.some_get h).symm

/-- The deformation of the edge map `X_η = ρ_τ(x_η)` obtained by inserting `c` along the tree path
to `s(η)` and `c'` along the tree path to `w(η)`:
`(tauVc τ c (s η))⁻¹ · τ_η⁻¹ · ρ₀(g_η) · tauVc τ c' (w η)`. -/
def deformX (c c' : D.V → 𝔾) (η : D.E) (τ : D.Moduli ρ₀) : 𝔾 :=
  (D.tauVc ρ₀ τ c (D.src η))⁻¹ * (τ η : 𝔾)⁻¹ * ρ₀ (D.g η) * D.tauVc ρ₀ τ c' (D.tgt η)

/-- An admissible insertion: `c u` commutes with `C_𝔾(ρ₀(G_u))` for every `u ≠ v₀` (no condition
at the root, where the gauge is trivial). -/
def IsAdmissibleInsertion (c : D.V → 𝔾) : Prop :=
  ∀ u, u ≠ D.root → c u ∈ Set.centralizer (D.vertexCentralizer ρ₀ u : Set 𝔾)

end Algebraic

section Topological

variable {G : Type} [Group G] (D : BrownData.{0, 0, 0} G)
variable {𝔾 : Type} [Group 𝔾] [TopologicalSpace 𝔾] [IsTopologicalGroup 𝔾] (ρ₀ : G →* 𝔾)

end Topological

/-! ### Smooth statements -/

section Smooth

variable {G : Type} [Group G] (D : BrownData.{0, 0, 0} G) [Fintype D.E] [Fintype D.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] (ρ₀ : G →* 𝔾)

/-- A letter of a word in Brown's generators: `x_e` (`true`) or `x_e⁻¹` (`false`), or `ι_v(a)`. -/
abbrev Letter : Type := (D.E × Bool) ⊕ (Σ v : D.V, D.Gv v)

/-- The element of `Γ` named by a letter. -/
def Letter.eval : D.Letter → D.Γ
  | .inl (e, true) => D.x e
  | .inl (e, false) => (D.x e)⁻¹
  | .inr ⟨v, a⟩ => D.ι v a

/-- The element of `Γ` named by a list of letters. -/
def evalLetters (l : List D.Letter) : D.Γ := (l.map (Letter.eval D)).prod

/-- The differential at `1` of the coordinate `τ ↦ τ_e ∈ 𝔾`: the projection to the factor `e`
followed by `d_1 j_e : T_1 C_𝔾(ρ₀(G_e)) → T_1 𝔾`. -/
def dCoord (e : D.E) : (∀ e : D.E, EdgeModel I ρ₀ e) →L[ℝ] E :=
  (dM 𝓘(ℝ, EdgeModel I ρ₀ e) I (fun x : D.edgeCentralizer ρ₀ e => (x : 𝔾)) 1).comp
    (ContinuousLinearMap.proj e)

/-- **The regular-point criterion behind [SC25, Prop. 9.2]**, general form: if the left-trivialized
coordinate differentials, twisted by `Ad(ρ₀(aᵢ))`, span `T_1 𝔾`, then ... (see
`regularPointOfSteps` in `CD/RegularPoint/RegularPointProof.lean`). The span is written with
this map. -/
def adCoord (a : G) (e : D.E) : (∀ e : D.E, EdgeModel I ρ₀ e) →L[ℝ] E :=
  ((dM I I (fun h : 𝔾 => ρ₀ a * h) (ρ₀ a)⁻¹).comp (dM I I (fun h : 𝔾 => h * (ρ₀ a)⁻¹) 1)).comp
    (D.dCoord I ρ₀ e)

end Smooth

/-- `D` is **Brown data for the combinatorial complex `K`**: its vertex and edge indices are orbit
representatives of `K` (one per orbit) whose stabilizers are the vertex and edge groups. -/
structure IsBrownDataFor {G : Type} [Group G] (D : BrownData.{0, 0, 0} G)
    (K : Comb.CombComplex G) : Prop where
  vertex : ∃ f : D.V → K.V,
    Function.Bijective (fun v => (Quotient.mk (MulAction.orbitRel G K.V) (f v) :
      MulAction.orbitRel.Quotient G K.V)) ∧
      ∀ v, D.Gv v = MulAction.stabilizer G (f v)
  edge : ∃ f : D.E → K.E,
    Function.Bijective (fun e => (Quotient.mk (MulAction.orbitRel G K.E) (f e) :
      MulAction.orbitRel.Quotient G K.E)) ∧
      ∀ e, D.Ge e = MulAction.stabilizer G (f e)

end

end BrownData

/-! ### The paper's form of [SC25, Thm. 5.7], on Brown's choices -/

namespace IsGGraph.Choices

noncomputable section

open BrownData CategoryTheory Quiver

variable {G : Type} {X : Type} [Group G] [Quiver.{1} X] [MulAction G X] [MulAction G (Edges X)]
  [IsGGraph G X] (c : Choices.{0, 0, 1, 0, 0} G X)

/-- The steps `(a₁e₁^{ε₁}, …, aₙeₙ^{εₙ})` of an edge word, in path order. -/
def Word.steps : {x : X} → Word c x → List (Step c)
  | _, .nil => []
  | _, .cons wd st _ => wd.steps ++ [st]

/-- The translating element `aᵢ` of a step. -/
def Step.elt : Step c → G
  | .fwd a _ => a
  | .bwd a _ => a

/-- The edge representative `eᵢ` of a step. -/
def Step.edge : Step c → c.E
  | .fwd _ e => e
  | .bwd _ e => e

/-- The sign `εᵢ` of a step. -/
def Step.sign : Step c → ℝ
  | .fwd _ _ => 1
  | .bwd _ _ => -1

/-- The sign `εᵢ ∈ ℤ` of a step. -/
def Step.zsign : Step c → ℤ
  | .fwd _ _ => 1
  | .bwd _ _ => -1

variable [Fintype c.toBrownData.E] [Fintype c.toBrownData.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] (ρ₀ : G →* 𝔾)

end

end IsGGraph.Choices
