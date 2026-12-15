/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, files
`CFSG/Walter/FinalNative.lean`,
`CFSG/Milestones/CL_LIT_Walter_abelian_Sylow_two_simple.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Adapted for cd-compact by Iván Sadofschi Costa and Claude (Anthropic): Walter's theorem restated
with the J₁ and Ree cases as isomorphisms to `CFSG.Open.walterJ1` and `ReeTag.G2.reeGamma K a`; the
proof is the upstream one without the final conversion of those two cases.
-/
module

public import CFSG.Walter.Final
public import CFSG.Walter.Ree.Thompson3
public import CFSG.Walter.W67.Section4.Prop41
public import CFSG.Walter.W67.Section5.Prop56
public import CFSG.Walter.W67.Section6.Lemma62
public import CFSG.Walter.W67.Section6.Lemma65
public import CFSG.Walter.Ree.Thompson2.BaseGrp

/-! VENDOR shim: Walter's theorem (simple groups with abelian Sylow 2-subgroups) with the J₁ case
stated as `G ≃* CFSG.Open.walterJ1` and the Ree case as `G ≃* ReeTag.G2.reeGamma K a`.
Upstream (AxiomMath/CFSG 965a077) states it as `CFSG/Walter/FinalNative.lean`
`walter_models_native_of_lemma65_base` / `CFSG/Milestones/CL_LIT_Walter_abelian_Sylow_two_simple.lean`
`cl_lit_walter_abelian_sylow_two_simple_models`, whose J₁ disjunct `NativeSporadic.IsSporadic G .J1`
needs all 26 native sporadic carriers (41 MB of `include_str` seeds, not vendored). The proof is the
upstream one (`walter_models_native_of` with `walter_models_native_of_lemma65_base`'s inputs),
minus the final conversion of the J₁ and Ree cases. Apache-2.0. -/

public section

namespace CFSG.Walter

open scoped MatrixGroups
open CFSG.LieType.Ree CFSG.Assembly.LowTwoRank

theorem walter_vendor
    (G : Type) [Group G] [Finite G] [IsSimpleGroup G]
    (hnonab : ∃ a b : G, a * b ≠ b * a)
    (P : Sylow 2 G) (hP : IsMulCommutative (P : Subgroup G)) :
    (∃ f : ℕ, 2 ≤ f ∧ Nonempty (G ≃* PSL(2, GaloisField 2 f))) ∨
    (∃ p f : ℕ, ∃ _hp : Fact p.Prime, Odd p ∧ 0 < f ∧ 5 ≤ p ^ f ∧
        (p ^ f % 8 = 3 ∨ p ^ f % 8 = 5) ∧ Nonempty (G ≃* PSL(2, GaloisField p f))) ∨
    (∃ (a : ℕ) (K : Type) (_ : Field K) (_ : Finite K) (_ : CharP K ReeTag.G2.prime),
      1 ≤ a ∧ Nat.card K = 3 ^ (2 * a + 1) ∧ Nonempty (G ≃* ReeTag.G2.reeGamma K a)) ∨
    Nonempty (G ≃* CFSG.Open.walterJ1) := by
  have hR : W67.ReeIdentNative := Ree.reeIdentNative Ree.T2.baseExists
  have hT : W67.Theorem :=
    W67.theorem_of_reeIdentNative
      (W67.prop_6_6_of W67.prop_4_1 W67.prop_5_6
        (W67.lemma_6_2_of W67.prop_4_1 W67.prop_5_6) W67.lemma_6_5) hR
  rcases walter_structure (jrStrongHyp_of_open hT j1RecogHyp jtThreeHyp) G hnonab P hP with
    hL2 | hR' | hJ
  · rcases hL2 with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · obtain ⟨hR'⟩ := hR'
    obtain ⟨a, K, i1, i2, i3, ha, hK, -, e⟩ := hR G hR'
    exact Or.inr (Or.inr (Or.inl ⟨a, K, i1, i2, i3, ha, hK, e⟩))
  · exact Or.inr (Or.inr (Or.inr hJ))

end CFSG.Walter
