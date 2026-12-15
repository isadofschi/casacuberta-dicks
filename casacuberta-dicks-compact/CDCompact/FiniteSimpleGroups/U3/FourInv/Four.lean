/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.FourInv.Generate
import CDCompact.FiniteSimpleGroups.U3.FourInv.Center
import CDCompact.FiniteSimpleGroups.U3.FourInv.PGL2Witness
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup
import CDCompact.FiniteSimpleGroups.U3.SU3.Model

/-!
# A four-subgroup family for `U₃(q)`, `q` odd `≥ 7`

Let `F₀` be a finite field with `|F₀| = q = p^k`, `p` odd, `q ≥ 7`, `K = 𝔽_{q²}` (`nsE F₀`),
`σ = x ↦ x^q`, and `PSU₃(q) = SUid σ 3 ⧸ Z` (the centre `Z` = scalars, `mem_center_SUid_iff`).
For the configuration `C` of `exists_config` and its four Witt frames `W_l`:

* `phi hR W = mk ∘ ψ̄_W : PGL₂(F₀) →* PSU₃(q)` is injective (`phi_injective`: `ψ̄_W` is injective
  and meets the scalars trivially, `WFrame.psiP_eq_one_of_scalar`); `K̄_l := range (phi hR W_l)`;
* `noWitnessFreeQuotient`: `noWitnessFreeQuotient_range_of_PGL2`;
* `ne_top`: `PSU₃(q)` is simple (`isSimpleGroup_PSU`) while `PGL₂(F₀)` is not
  (`not_isSimpleGroup_PGL2`: `PSL₂(F₀)` is a normal subgroup of index 2);
* `generate`: `t̄_j ∈ K̄_l` for `l ≠ j` (the twelve `t*_mem_K*`), so the triple intersections
  contain `t̄₁, …, t̄₄`, which generate `PSU₃(q)` (`Config.closure_t_eq_top`).

Main results:
* `FourSubgroupData.ofMulEquiv`: transport of a four-subgroup family along an isomorphism;
* `fourSubgroupData_PSU`: the family on the model `SUid σ 3 ⧸ Z`;
* `exists_mulEquiv_u3Group`: the model is isomorphic to TauCeti's carrier `U3Group q hv`;
* **`fourSubgroupData_u3`**: `Nonempty (FourSubgroupData (U3Group q hv))` for `q` odd, `q ≥ 7`.
-/

open Matrix CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits
  CFSG.Assembly.LowTwoRank CFSG.Open TauCeti PSL2
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact

/-- Transport of a four-subgroup family along an isomorphism. -/
def FourSubgroupData.ofMulEquiv {G H : Type} [Group G] [Group H] (D : FourSubgroupData G)
    (e : G ≃* H) : FourSubgroupData H where
  K i := (D.K i).map e.toMonoidHom
  ne_top i h := D.ne_top i (by
    have := congrArg (Subgroup.comap e.toMonoidHom) h
    rwa [Subgroup.comap_map_eq_self_of_injective e.injective, Subgroup.comap_top] at this)
  noWitnessFreeQuotient i :=
    noWitnessFreeQuotient_of_mulEquiv ((D.K i).equivMapOfInjective e.toMonoidHom e.injective)
      (D.noWitnessFreeQuotient i)
  generate := by
    rw [eq_top_iff]
    calc (⊤ : Subgroup H) = (⊤ : Subgroup G).map e.toMonoidHom :=
          (Subgroup.map_top_of_surjective _ e.surjective).symm
      _ = (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), D.K j).map e.toMonoidHom := by
          rw [D.generate]
      _ ≤ _ := by
          rw [Subgroup.map_iSup]
          refine iSup_mono fun i => le_iInf₂ fun j hj => Subgroup.map_mono ?_
          exact iInf₂_le j hj

namespace U3FourInv

/-- `PGL₂(F)` (`q` odd, `q ≥ 4`) is not simple: `PSL₂(F)` is normal of index `2`. -/
theorem not_isSimpleGroup_PGL2 {F : Type} [Field F] [Fintype F] [DecidableEq F]
    (h2 : ringChar F ≠ 2) (hq : 4 ≤ Fintype.card F) : ¬ IsSimpleGroup PGL(2, F) := by
  intro hS
  have hidx := PGLTwo.index_pslRange (F := F) h2
  have hn : (PGLTwo.pslRange F).Normal := Subgroup.normal_of_index_eq_two hidx
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal (PGLTwo.pslRange F) with h | h
  · have := isSimpleGroup_pslRange (F := F) hq
    obtain ⟨a, b, hab⟩ := exists_pair_ne (PGLTwo.pslRange F)
    have ha : (a : PGL(2, F)) = 1 := (Subgroup.eq_bot_iff_forall _).mp h _ a.2
    have hb : (b : PGL(2, F)) = 1 := (Subgroup.eq_bot_iff_forall _).mp h _ b.2
    exact hab (Subtype.ext (ha.trans hb.symm))
  · rw [h, Subgroup.index_top] at hidx
    norm_num at hidx

section PSU

variable {F : Type} [Field F] [Fintype F] [DecidableEq F] {p k : ℕ} [Fact p.Prime] [CharP F p]

local notation "σ" => unitaryInvolution (nsE F) p k
local notation "Z" => Subgroup.center (SUid (unitaryInvolution (nsE F) p k) 3)

/-- `mk ∘ ψ̄_W : PGL₂(F₀) →* PSU₃(q)`. -/
def phi (hR : RealStr σ (algebraMap F (nsE F))) (W : WFrame σ) :
    PGL(2, F) →* SUid σ 3 ⧸ Z :=
  (QuotientGroup.mk' Z).comp (W.psiP hR)

theorem phi_injective (hF : Fintype.card F = p ^ k) (h2 : p ^ k ≠ 2)
    (hR : RealStr σ (algebraMap F (nsE F))) (W : WFrame σ) : Function.Injective (phi hR W) := by
  rw [injective_iff_map_eq_one]
  intro g hg
  have hz : W.psiP hR g ∈ Z := (QuotientGroup.eq_one_iff _).mp hg
  have hne : ((3 : ℕ), p ^ k) ≠ (3, 2) := fun h => h2 (Prod.mk.inj h).2
  rw [mem_center_SUid_iff (card_nsE hF) le_rfl hne] at hz
  obtain ⟨c, hc⟩ := hz
  exact W.psiP_injective hR ((W.psiP_eq_one_of_scalar hR g c hc.symm).trans (map_one _).symm)

/-- `PSU₃(q) = SUid σ 3 ⧸ Z` is simple (`q ≠ 2`). -/
theorem isSimpleGroup_PSU (hF : Fintype.card F = p ^ k) (h2 : p ^ k ≠ 2) :
    IsSimpleGroup (SUid σ 3 ⧸ Z) := by
  have hK := card_nsE hF
  have hne : ((3 : ℕ), p ^ k) ≠ (3, 2) := fun h => h2 (Prod.mk.inj h).2
  have hQ := isQuasisimple_statedSU_of_card hK (n := 3) le_rfl hne
  have : IsSimpleGroup (↥(StatedSU 3 (p ^ k) (nsE F)) ⧸
      Subgroup.center ↥(StatedSU 3 (p ^ k) (nsE F))) := hQ.1.2.1
  let e₂ : SUid σ 3 ≃* StatedSU 3 (p ^ k) (nsE F) := MulEquiv.subgroupCongr (SUid_eq_statedSU hK 3)
  exact (QuotientGroup.congr _ _ e₂ (map_center_mulEquiv e₂)).isSimpleGroup

/-- **The four-subgroup family on `PSU₃(q) = SUid σ 3 ⧸ Z`**, `q = p^k` odd, `q ≥ 7`. -/
theorem fourSubgroupData_PSU (hF : Fintype.card F = p ^ k) (hp2 : p ≠ 2) (hq : 7 ≤ p ^ k) :
    Nonempty (FourSubgroupData (SUid σ 3 ⧸ Z)) := by
  obtain ⟨s, hs, C, -, hV⟩ := exists_config hF hp2 (by omega)
  set hR := realStr hF hp2
  have htop := C.closure_t_eq_top hF hp2 hq hs hV
  have h2 : p ^ k ≠ 2 := by omega
  have hch : ringChar F ≠ 2 := by rw [ringChar.eq F p]; exact hp2
  have h4 : 4 ≤ Fintype.card F := by omega
  let W : Fin 4 → WFrame σ := ![C.W1 hR, C.W2 hR, C.W3 hR, C.W4 hR]
  let t : Fin 4 → SUid σ 3 := ![C.t1 hR, C.t2 hR, C.t3 hR, C.t4 hR]
  have hmem : ∀ j l : Fin 4, j ≠ l → t j ∈ ((W l).psi hR).range := by
    intro j l hjl
    fin_cases j <;> fin_cases l
    · exact absurd rfl hjl
    · exact C.t1_mem_K2 hR
    · exact C.t1_mem_K3 hR
    · exact C.t1_mem_K4 hR
    · exact C.t2_mem_K1 hR
    · exact absurd rfl hjl
    · exact C.t2_mem_K3 hR
    · exact C.t2_mem_K4 hR
    · exact C.t3_mem_K1 hR
    · exact C.t3_mem_K2 hR
    · exact absurd rfl hjl
    · exact C.t3_mem_K4 hR
    · exact C.t4_mem_K1 hR
    · exact C.t4_mem_K2 hR
    · exact C.t4_mem_K3 hR
    · exact absurd rfl hjl
  let Kb : Fin 4 → Subgroup (SUid σ 3 ⧸ Z) := fun l => (phi hR (W l)).range
  have hgen : ∀ j : Fin 4, QuotientGroup.mk' Z (t j) ∈
      ⨆ i : Fin 4, ⨅ (l : Fin 4) (_ : l ≠ i), Kb l := by
    intro j
    refine Subgroup.mem_iSup_of_mem j ?_
    rw [Subgroup.mem_iInf]
    intro l
    rw [Subgroup.mem_iInf]
    intro hl
    have h := hmem j l (Ne.symm hl)
    rw [← WFrame.range_psiP] at h
    obtain ⟨g, hg⟩ := h
    exact ⟨g, by rw [phi, MonoidHom.comp_apply, hg]⟩
  refine ⟨{ K := Kb, ne_top := ?_, noWitnessFreeQuotient := fun l =>
    noWitnessFreeQuotient_range_of_PGL2 hch h4 _ (phi_injective hF h2 hR (W l)), generate := ?_ }⟩
  · intro l h
    have e : PGL(2, F) ≃* SUid σ 3 ⧸ Z :=
      (MonoidHom.ofInjective (phi_injective hF h2 hR (W l))).trans
        ((MulEquiv.subgroupCongr h).trans Subgroup.topEquiv)
    have := isSimpleGroup_PSU hF h2
    exact not_isSimpleGroup_PGL2 hch h4 e.isSimpleGroup
  · rw [eq_top_iff]
    have hT : (⊤ : Subgroup (SUid σ 3 ⧸ Z)) =
        (Subgroup.closure {C.t1 hR, C.t2 hR, C.t3 hR, C.t4 hR}).map (QuotientGroup.mk' Z) := by
      rw [htop, Subgroup.map_top_of_surjective _ (QuotientGroup.mk'_surjective _)]
    rw [hT, MonoidHom.map_closure, Subgroup.closure_le]
    rintro _ ⟨x, hx, rfl⟩
    rcases hx with rfl | rfl | rfl | rfl
    · exact hgen 0
    · exact hgen 1
    · exact hgen 2
    · exact hgen 3

end PSU

/-- The model `SUid σ 3 ⧸ Z` over `nsE F` (`|F| = q`) is isomorphic to TauCeti's carrier of
`²A₂(q)` (`q ≠ 2`). -/
theorem exists_mulEquiv_u3Group (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid)
    {F : Type} [Field F] [Fintype F] [DecidableEq F] [Fact q.p.Prime] [CharP F q.p]
    (hF : Fintype.card F = q.p ^ q.exponent) (h2 : q.p ^ q.exponent ≠ 2) :
    Nonempty (SUid (unitaryInvolution (nsE F) q.p q.exponent) 3 ⧸
      Subgroup.center (SUid (unitaryInvolution (nsE F) q.p q.exponent) 3) ≃*
        RankOne.U3Group q hv) := by
  have hK := card_nsE hF
  let : Fintype (nsE F) := Fintype.ofFinite _
  have hcard : Fintype.card (nsE F) = (q.p ^ q.exponent) ^ 2 := by
    rw [← Nat.card_eq_fintype_card, hK]
  have hne : ((3 : ℕ), q.p ^ q.exponent) ≠ (3, 2) := fun h => h2 (Prod.mk.inj h).2
  obtain ⟨q', hv', hp', hc', ⟨e⟩⟩ :=
    CFSG.Adapters.CatalogueFieldBridges.exists_twistedA_mulEquiv_centerQuotient_statedSU
      (m := 3) hcard le_rfl hne
  have hchar : ringChar (nsE F) = q.p := ringChar.eq (nsE F) q.p
  have hq' : q' = q := by
    have hp : q'.p = q.p := hp'.trans hchar
    refine PrimePower.ext hp ?_
    rw [PrimePower.card_def, hp] at hc'
    exact Nat.pow_right_injective q.prime_p.two_le hc'
  subst hq'
  let e₂ : SUid (unitaryInvolution (nsE F) q'.p q'.exponent) 3 ≃*
      StatedSU 3 (q'.p ^ q'.exponent) (nsE F) :=
    MulEquiv.subgroupCongr (SUid_eq_statedSU hK 3)
  exact ⟨(QuotientGroup.congr _ _ e₂ (map_center_mulEquiv e₂)).trans e⟩

/-- **A four-subgroup family for `U₃(q)`, `q` odd, `q ≥ 7`**:
on TauCeti's carrier `U3Group q hv`. -/
theorem fourSubgroupData_u3 (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid)
    (hp : q.p ≠ 2) (h7 : 7 ≤ q.p ^ q.exponent) :
    Nonempty (FourSubgroupData (RankOne.U3Group q hv)) := by
  have : Fact q.p.Prime := ⟨q.prime_p⟩
  classical
  let : Fintype (GaloisField q.p q.exponent) := Fintype.ofFinite _
  have hF : Fintype.card (GaloisField q.p q.exponent) = q.p ^ q.exponent := by
    rw [← Nat.card_eq_fintype_card, GaloisField.card _ _ q.exponent_pos.ne']
  obtain ⟨D⟩ := fourSubgroupData_PSU hF hp h7
  obtain ⟨e⟩ := exists_mulEquiv_u3Group q hv hF (by omega)
  exact ⟨D.ofMulEquiv e⟩

end U3FourInv

end CDCompact
