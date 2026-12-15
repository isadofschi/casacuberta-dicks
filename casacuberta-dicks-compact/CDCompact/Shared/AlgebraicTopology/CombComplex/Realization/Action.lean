/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Fixed
import CDCompact.Shared.AlgebraicTopology.Smith.Cellular
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.CWComplex.OrderedMap

/-!
# The `G`-CW complex `|K.tri|`

`G` acts on the realization `K.RX` of `K.tri` by realizing the simplicial automorphisms
`smulMap g`. On the CW structure `realizationCWComplex K.tri` (on `Set.univ`):
* `g` carries the open cell of `c` onto the open cell of `c.map g` (`smul_mem_openCell`);
* the action is admissible (`isAdmissible`);
* it carries characteristic maps to characteristic maps (`charEquivariant`), since `g` is
  increasing on every simplex.
-/

open Set Finsupp TauCeti Topology.RelCWComplex CDCompact.Comb.Realization CDCompact.Smith

noncomputable section

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

open TV PreAbstractSimplicialComplex.SimplicialMap

/-- The realization of the triangulation. -/
abbrev RX : Type := AbstractSimplicialComplex.Realization K.tri

/-- The CW complex `|K.tri|`, on the whole space. -/
abbrev RC : Set K.RX := Set.univ

instance instCW : Topology.CWComplex K.RC := AbstractSimplicialComplex.realizationCWComplex K.tri

variable {K}

lemma smulMap_apply (g : G) (w : K.TV) : K.smulMap g w = g • w := rfl

/-- The action on the realization. -/
instance : MulAction G K.RX where
  smul g x := (K.smulMap g).realizationMap x
  one_smul x := by
    apply Subtype.ext
    change ((K.smulMap 1).realizationMap x : K.TV →₀ ℝ) = x.1
    rw [realizationMap_val]
    have : (⇑(K.smulMap 1) : K.TV → K.TV) = id := funext fun w => one_smul G w
    rw [this, mapDomain_id]
  mul_smul g h x := by
    apply Subtype.ext
    change ((K.smulMap (g * h)).realizationMap x : K.TV →₀ ℝ) =
      ((K.smulMap g).realizationMap ((K.smulMap h).realizationMap x) : K.TV →₀ ℝ)
    rw [realizationMap_val, realizationMap_val, realizationMap_val, ← mapDomain_comp]
    congr 1
    funext w; exact mul_smul g h w

lemma smul_val (g : G) (x : K.RX) : ((g • x : K.RX) : K.TV →₀ ℝ) = mapDomain (g • ·) x.1 :=
  realizationMap_val _ _

lemma continuous_smul_RX (g : G) : Continuous fun x : K.RX => g • x :=
  ((K.smulMap g).realizationMap).continuous

instance : MulAction G K.RC where
  smul g x := ⟨g • x.1, trivial⟩
  one_smul x := Subtype.ext (one_smul G x.1)
  mul_smul g h x := Subtype.ext (mul_smul g h x.1)

lemma RC_smul_val (g : G) (x : K.RC) : ((g • x : K.RC) : K.RX) = g • (x : K.RX) := rfl

/-- The support of a translate is the translate of the support. -/
lemma support_smul (g : G) (x : K.RX) :
    ((g • x : K.RX) : K.TV →₀ ℝ).support = (x.1.support).image (g • ·) := by
  classical
  rw [smul_val, mapDomain_support_of_injective (MulAction.injective g)]

/-! ### Cells and open cells -/

lemma openCell_eq {n : ℕ} (c : cell K.RC n) :
    openCell n c = {x : K.RX | x.1.support = (c : AbstractSimplicialComplex.RealizationCell K.tri n).1.1} :=
  AbstractSimplicialComplex.openCell_realizationCellEquiv_symm K.tri c

/-- The translate of a cell. -/
def cellMap (g : G) {n : ℕ} (c : AbstractSimplicialComplex.RealizationCell K.tri n) :
    AbstractSimplicialComplex.RealizationCell K.tri n :=
  c.map (K.smulMap g) (K.strictMonoOn_smul g c.1.2).injOn

lemma cellMap_val (g : G) {n : ℕ} (c : AbstractSimplicialComplex.RealizationCell K.tri n) :
    (cellMap g c).1.1 = c.1.1.image (g • ·) := by
  classical
  have := AbstractSimplicialComplex.RealizationCell.coe_map_face c (K.smulMap g)
    (K.strictMonoOn_smul g c.1.2).injOn
  exact_mod_cast this

lemma smul_mem_openCell (g : G) {n : ℕ} (c : cell K.RC n) {x : K.RX} (hx : x ∈ openCell n c) :
    g • x ∈ openCell (C := K.RC) n (cellMap g c) := by
  rw [openCell_eq] at hx ⊢
  simp only [Set.mem_ofPred_eq] at hx ⊢
  rw [support_smul, hx, cellMap_val]

/-- A strictly increasing self-map of a finite set onto itself is the identity on it. -/
lemma eq_of_image_eq {s : Finset K.TV} (g : G) (hs : s ∈ K.tri)
    (h : s.image (g • ·) = s) : ∀ w ∈ s, g • w = w := by
  classical
  have hmono := K.strictMonoOn_smul g hs
  have hf : (fun i => g • (s.orderEmbOfFin rfl i)) = s.orderEmbOfFin rfl := by
    refine Finset.orderEmbOfFin_unique rfl (fun i => ?_) (fun i j hij => ?_)
    · have := Finset.mem_image_of_mem (g • ·) (s.orderEmbOfFin_mem rfl i)
      rwa [h] at this
    · exact hmono (s.orderEmbOfFin_mem rfl i) (s.orderEmbOfFin_mem rfl j)
        ((s.orderEmbOfFin rfl).strictMono hij)
  intro w hw
  obtain ⟨i, rfl⟩ : ∃ i, s.orderEmbOfFin rfl i = w := by
    have := Finset.range_orderEmbOfFin s rfl
    have hw' : w ∈ Set.range (s.orderEmbOfFin rfl) := by rw [this]; exact hw
    exact hw'
  exact congrFun hf i

/-! ### Admissibility and equivariant characteristic maps -/

/-- **The action is admissible.** -/
theorem isAdmissible : IsAdmissibleAction G K.RC where
  continuous_smul g := ((continuous_smul_RX g).comp continuous_subtype_val).subtype_mk _
  smul_openCell g n i := ⟨cellMap g i, fun x hx => smul_mem_openCell g i hx⟩
  fix_of_smul_openCell g n i x hx hgx := by
    classical
    have hx' := hx
    rw [openCell_eq] at hx hgx
    simp only [Set.mem_ofPred_eq] at hx hgx
    rw [RC_smul_val, support_smul, hx] at hgx
    have hfix := eq_of_image_eq g (i : AbstractSimplicialComplex.RealizationCell K.tri n).1.2 hgx
    apply Subtype.ext; apply Subtype.ext
    rw [RC_smul_val, smul_val]
    rw [mapDomain_congr (g := id) rfl (fun w hw => hfix w (hx ▸ hw)), mapDomain_id]

lemma cellSmul_eq_cellMap (g : G) {n : ℕ} (c : cell K.RC n) :
    cellSmul (isAdmissible (K := K)) g c = (show cell K.RC n from cellMap g c) :=
  cellSmul_eq _ fun _ hx => smul_mem_openCell g c hx

/-- **The action carries characteristic maps to characteristic maps.** -/
theorem charEquivariant : CharEquivariant (isAdmissible (K := K)) := by
  intro g n j x _ hxC
  rw [cellSmul_eq_cellMap, RC_smul_val]
  change (K.smulMap g).realizationMap _ = _
  exact realizationMap_characteristicMap (K.smulMap g) j (K.strictMonoOn_smul g j.1.2) x

end CDCompact.Comb.CombComplex
