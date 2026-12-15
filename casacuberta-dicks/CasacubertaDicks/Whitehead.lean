/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CasacubertaDicks.Realization.Asphericity
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Embedding
import WhiteheadDirect.Whitehead

/-!
# Whitehead's asphericity conjecture for subcomplexes of contractible 2-complexes

[BIKM, Corollary B]: every connected subcomplex of a contractible 2-complex is aspherical. The
proof of the main theorem uses it only for finite connected subcomplexes.

* `whitehead_finiteSubcomplex`: the topological form, from `WhiteheadDirect.corollaryB` (the
  formalization of [BIKM] by its authors). The two statements differ in shape only:
  [BIKM] takes a CW structure on `Set.univ : Set L`, while `whitehead_finiteSubcomplex` takes a CW
  complex `C : Set X` in the setting of `CDCompact`. We pass to the subtype `↥C` with [BIKM]'s
  own `Stage.internal` (same cell indices, same open cells), and pull the subcomplex `E` of `C`
  back along `Subtype.val`. `CyclicTowers.Topology.Aspherical` indexes the homotopy groups by
  `n + 2`, `CDCompact.IsAsphericalSpace` by `2 ≤ n`.
* `CasacubertaDicks.Comb.aspherical_of_embedding`: the combinatorial form. A finite connected
  subcomplex `K` of a contractible combinatorial complex `C` is aspherical. The realization of
  `C` is contractible (`Realization.contractibleSpace_RC`), `K` is realized as a finite connected
  subcomplex of it (`CDCompact.Bridge.embedding_subcomplex_aspherical`), and a complex with
  aspherical realization is aspherical (`Realization.aspherical_of_space`).

[BIKM] L. Bartholdi, V. Ionin, A. Kuzminskiy, R. Mikhailov, arXiv:2612.22493.
-/

namespace CasacubertaDicks

section Topological

open Set Topology CDCompact CyclicTowers.Topology

/-- `Aspherical` of [BIKM] is `CDCompact.IsAsphericalSpace`. -/
theorem isAsphericalSpace_of_aspherical {Y : Type} [TopologicalSpace Y] (h : Aspherical Y) :
    IsAsphericalSpace Y := by
  intro n y hn
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  exact h y m

/-- The subtype of `↥C` over a subset `E ⊆ C` is `↥E`. -/
def subtypeHomeomorph {X : Type} [TopologicalSpace X] {C E : Set X} (hE : E ⊆ C) :
    (Subtype.val ⁻¹' E : Set C) ≃ₜ E where
  toFun x := ⟨x.1.1, x.2⟩
  invFun x := ⟨⟨x.1, hE x.2⟩, x.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun :=
    (continuous_subtype_val.comp continuous_subtype_val).subtype_mk _
  continuous_invFun :=
    (continuous_subtype_val.subtype_mk _).subtype_mk _

/-- **Whitehead's asphericity conjecture for finite subcomplexes of contractible 2-complexes**
([BIKM, Corollary B]). [BIKM] proves it for every subcomplex; the finiteness and connectedness
hypotheses record the case used in the proof of the main theorem. -/
theorem whitehead_finiteSubcomplex (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
    [CWComplex C] (hdim : DimLE C 2) (hcontr : ContractibleSpace C) (E : CWComplex.Subcomplex C)
    (_hfin : RelCWComplex.Finite (E : Set X)) (_hconn : IsConnected (E : Set X)) :
    IsAsphericalSpace (E : Set X) := by
  -- the stage `C ⊆ X` and its internal CW structure on `Set.univ : Set ↥C`
  let A : Stage.{0} := { ambient := X, carrier := C, dim := fun n hn => hdim n hn }
  letI : CWComplex (Set.univ : Set C) := A.internal
  have hd : DimLETwo (Set.univ : Set C) := fun n hn => hdim n hn
  -- `E`, pulled back to a subcomplex of `Set.univ : Set ↥C`
  let S : CWComplex.Subcomplex (Set.univ : Set C) :=
    { carrier := Subtype.val ⁻¹' (E : Set X)
      I := E.I
      closed' := E.closed'.preimage continuous_subtype_val
      union' := by
        ext x
        have hx : x.1 ∈ (E : Set X) ↔
            x.1 ∈ (∅ : Set X) ∪ ⋃ (n : ℕ) (j : E.I n), RelCWComplex.openCell (C := C) n j := by
          rw [E.union']; rfl
        simp only [empty_union, mem_iUnion, mem_preimage] at hx ⊢
        constructor
        · rintro ⟨n, j, hj⟩
          rw [Stage.internal_openCell] at hj
          exact hx.2 ⟨n, j, hj⟩
        · intro h
          obtain ⟨n, j, hj⟩ := hx.1 h
          exact ⟨n, j, by rw [Stage.internal_openCell]; exact hj⟩ }
  have hS : Aspherical (S : Set C) := (WhiteheadDirect.corollaryB hd S).1
  have hEC : (E : Set X) ⊆ C := CWComplex.Subcomplex.subset_complex E
  exact (CDCompact.Bridge.isAsphericalSpace_congr (subtypeHomeomorph hEC)).1
    (isAsphericalSpace_of_aspherical hS)

end Topological

end CasacubertaDicks

namespace CasacubertaDicks.Comb

open Set Topology CategoryTheory CDCompact CDCompact.Comb CDCompact.Comb.CombComplex
  CDCompact.Bridge CasacubertaDicks.Realization

/-- **Whitehead's asphericity conjecture, combinatorial form** ([BIKM, Corollary B]). A finite
connected subcomplex of a contractible combinatorial 2-complex is aspherical. -/
theorem aspherical_of_embedding (Γ Γ' : Type) [Group Γ] [Group Γ']
    (C : CDCompact.Comb.CombComplex Γ) (K : CDCompact.Comb.CombComplex Γ')
    (i : CDCompact.Comb.CellMap K C) (hC : CDCompact.Comb.Contractible C) (hi : i.IsEmbedding)
    (hfin : CDCompact.Comb.IsFinite K) (hconn : CDCompact.Comb.Connected K) :
    CDCompact.Comb.Aspherical K := by
  obtain ⟨E, hEfin, hEconn, hiff⟩ := embedding_subcomplex_aspherical i hi hfin hconn
  have := contractibleSpace_RC C hC
  exact aspherical_of_space K hconn
    (hiff.1 (whitehead_finiteSubcomplex C.RX (C.RC : Set C.RX) dimLE_RC inferInstance E hEfin
      hEconn))

end CasacubertaDicks.Comb
