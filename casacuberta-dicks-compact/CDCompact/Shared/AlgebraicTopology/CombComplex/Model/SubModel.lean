/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.CombModelProof
import CDCompact.Shared.AlgebraicTopology.CombComplex.Collapse
import CDCompact.Shared.AlgebraicTopology.GCW.Acyclic

/-!
# Sub-models of invariant subcomplexes (towards CW Cor. 4.2)

For an invariant subcomplex `E` of an equivariant CW complex `C` (`EqCW G C`):

* `Graph.Ψ_incl`: the graph functor is natural for the inclusion `Y E ↪ Y C`
  (an instance of the generalized `Graph.Ψ_natural`).
-/

open Set Metric Topology Topology.RelCWComplex CategoryTheory Finsupp

noncomputable section

namespace CDCompact.Bridge

namespace Graph

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]
  (E : CWComplex.Subcomplex C)

/-- The skeleta of a subcomplex lie in those of the complex. -/
lemma skeletonLT_sub_subset (k : ℕ∞) :
    (skeletonLT (E : Set X) k : Set X) ⊆ (skeletonLT C k : Set X) := by
  intro x hx
  rw [SetLike.mem_coe, CWComplex.mem_skeletonLT_iff] at hx ⊢
  obtain ⟨m, hm, j, hj⟩ := hx
  exact ⟨m, hm, j.1, hj⟩

/-- The inclusion of `1`-skeleta. -/
def incY : C(Y (E : Set X), Y C) :=
  ⟨fun x => ⟨x.1, skeletonLT_sub_subset E _ x.2⟩, continuous_subtype_val.subtype_mk _⟩

/-- The inclusion of `0`-skeleta. -/
def incP (p : P0 (E : Set X)) : P0 C := ⟨p.1, skeletonLT_sub_subset E _ p.2⟩

variable {D : Type} [Groupoid D] (vt : P0 C → D)
  (ed : ∀ e : cell C 1, vt (endP e false) ⟶ vt (endP e true))

/-- **Naturality of `Ψ` for the inclusion of a subcomplex.** -/
theorem Ψ_incl :
    FundamentalGroupoid.map (incY E) ⋙ Ψ vt ed =
      Ψ (vt ∘ incP E) (edT (incY E) (fun e => e.1) (incP E) (fun _ _ => rfl)
        (fun _ _ _ => rfl) vt ed) :=
  Ψ_natural (incY E) (fun e => e.1) (incP E) (fun _ _ => rfl) (fun _ _ _ => rfl) vt ed

end Graph

namespace EqCW

variable {X : Type} [TopologicalSpace X] [T2Space X] {G : Type} [Group G] {C : Set X} [CWComplex C]
  [MulAction G C] (Q : EqCW G C) (E : CWComplex.Subcomplex C)
  (hE : IsInvariantSet G C (E : Set X))

include hE in
/-- An invariant subcomplex is stable under the action on cells. -/
lemma sm_mem {n : ℕ} {e : cell C n} (he : e ∈ E.I n) (g : G) : Q.sm g e ∈ E.I n := by
  by_contra h
  have hd := CWComplex.Subcomplex.disjoint_openCell_subcomplex_of_notMem E h
  have h0 : (0 : Fin n → ℝ) ∈ closedBall 0 1 := by simp
  have hb : (0 : Fin n → ℝ) ∈ ball 0 1 := by simp
  have hx : map n e 0 ∈ (E : Set X) := CWComplex.Subcomplex.openCell_subset_of_mem E he ⟨0, hb, rfl⟩
  have := hE g ⟨map n e 0, Smith.map_mem_complex e h0⟩ hx
  rw [Q.smul_map g n e 0 h0] at this
  exact hd.notMem_of_mem_left ⟨0, hb, rfl⟩ this

/-- The action on an invariant subcomplex. -/
@[reducible] def subAct : MulAction G (E : Set X) where
  smul g x := ⟨((g • (⟨x.1, E.subset_complex x.2⟩ : C) : C) : X), hE g _ x.2⟩
  one_smul x := Subtype.ext (by
    show ((1 • (⟨x.1, E.subset_complex x.2⟩ : C) : C) : X) = x.1
    rw [one_smul])
  mul_smul g h x := Subtype.ext (by
    show (((g * h) • (⟨x.1, E.subset_complex x.2⟩ : C) : C) : X) =
      ((g • (⟨((h • (⟨x.1, E.subset_complex x.2⟩ : C) : C) : X), _⟩ : C) : C) : X)
    rw [mul_smul])

/-- The action on the cells of an invariant subcomplex. -/
@[reducible] def subCellAct (n : ℕ) : MulAction G (cell (E : Set X) n) where
  smul g e := ⟨Q.sm g e.1, Q.sm_mem E hE e.2 g⟩
  one_smul e := Subtype.ext (by letI := Q.act n; exact one_smul G e.1)
  mul_smul g h e := Subtype.ext (by letI := Q.act n; exact mul_smul g h e.1)

/-- **The restricted equivariant structure** on an invariant subcomplex. -/
def restrict : @EqCW X _ _ G _ (E : Set X) _ (subAct E hE) :=
  @EqCW.mk X _ _ G _ (E : Set X) _ (subAct E hE) (fun n => Q.subCellAct E hE n)
    (fun g => (continuous_subtype_val.comp ((Q.cont g).comp
      (continuous_subtype_val.subtype_mk _))).subtype_mk _)
    (fun g n e y hy => Q.smul_map g n e.1 y hy)

end EqCW

open _root_.CDCompact.Bridge.Graph Model in
/-- **The combinatorial model of a finite acyclic `2`-dimensional equivariant complex is
acyclic** (perfect `π₁` via the surjection `exists_surj`, and `χ = 1`). -/
theorem acyclic_M {X : Type} [TopologicalSpace X] [T2Space X] {G : Type} [Group G] {C : Set X}
    [CWComplex C] [RelCWComplex.Finite C] [MulAction G C] (Q : EqCW G C) (hdim : DimLE C 2)
    (hac : IsAcyclic C) : (Model.M Q).Acyclic := by
  have hf : ∀ n, Finite (cell C n) := fun n => RelCWComplex.FiniteType.finite_cell n
  have : Nonempty (TopCat.of C) := ⟨⟨_, hac.1.some_mem⟩⟩
  have h0 : Limits.IsZero ((TauCeti.reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) 0).obj
      (TopCat.of C)) := by
    have := hac.2 0
    exact ModuleCat.isZero_of_subsingleton _
  have hpc : PathConnectedSpace (TopCat.of C) :=
    TauCeti.pathConnectedSpace_of_isZero_reducedSingularHomologyFunctor_zero h0
  have hC : ∀ a b : C, Joined a b := fun a b => PathConnectedSpace.joined (X := TopCat.of C) a b
  obtain ⟨a, -⟩ := TauCeti.exists_joined_skeletonLT (C := C) (n := 0) (A := P0 C) (by simp)
    (skeletonLT C _).subset_complex ⟨_, hac.1.some_mem⟩
  let v₀ : cell C 0 := (TauCeti.zeroCellEquiv C).symm a
  obtain ⟨φ, hφ⟩ := exists_surj Q hdim hC v₀
  have : Finite (Model.M Q).V := hf 0
  have : Finite (Model.M Q).E := hf 1
  have : Finite (Model.M Q).F := hf 2
  have hperf : commutator (Comb.CombComplex.pi1 (Model.M Q) v₀) = ⊤ := by
    rw [commutator_def, ← Subgroup.map_top_of_surjective φ hφ, ← Subgroup.map_commutator,
      (commutator_def _).symm.trans (hac.commutator_eq_top (ιC v₀))]
  exact Comb.CombComplex.acyclic_of_perfect v₀ (fun v => Model.nonempty_hom Q hC v₀ v) hperf
    (Comb.euler_cw C hdim hac)

/-! ### Chains of attaching walks -/

namespace Graph

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]

lemma single_eqToHom {M : Type} [Monoid M] {a b : SingleObj M} (h : a = b) :
    (eqToHom h : M) = 1 := by
  cases h; rfl

/-- `Ψ` into a one-object groupoid depends only on the edge labels. -/
lemma Ψ_single_eq {M : Type} [Group M] (vt vt' : P0 C → SingleObj M)
    (ed : ∀ e : cell C 1, vt (endP e false) ⟶ vt (endP e true))
    (ed' : ∀ e : cell C 1, vt' (endP e false) ⟶ vt' (endP e true))
    (h : ∀ e, (ed e : M) = (ed' e : M)) : Ψ vt ed = Ψ vt' ed' := by
  obtain rfl : vt = vt' := funext fun _ => Subsingleton.elim _ _
  obtain rfl : ed = ed' := funext h
  rfl

lemma single_conj {M : Type} [Monoid M] {a b c d : SingleObj M} (h1 : a = b) (x : b ⟶ c)
    (h2 : c = d) : ((eqToHom h1 ≫ x ≫ eqToHom h2 : a ⟶ d) : M) = (x : M) := by
  cases h1; cases h2; simp

variable (C) in
/-- **The chain functor of paths** in the `1`-skeleton: `Ψ` with edge labels `e ↦ e`. -/
def chainΨ : FundamentalGroupoid (Y C) ⥤ SingleObj (Multiplicative (cell C 1 →₀ ℤ)) :=
  Ψ (fun _ => SingleObj.star _)
    (fun e => (Multiplicative.ofAdd (single e (1 : ℤ)) : SingleObj.star _ ⟶ SingleObj.star _))

variable (E : CWComplex.Subcomplex C)

/-- Pushing chains of a subcomplex forward. -/
def pushF : SingleObj (Multiplicative (cell (E : Set X) 1 →₀ ℤ)) ⥤
    SingleObj (Multiplicative (cell C 1 →₀ ℤ)) :=
  SingleObj.mapHom _ _ (AddMonoidHom.toMultiplicative (mapDomain.addMonoidHom Subtype.val))

/-- **Chains of paths in a subcomplex**: the two ways around the square agree. -/
theorem chainΨ_incl :
    FundamentalGroupoid.map (incY E) ⋙ chainΨ C = chainΨ (E : Set X) ⋙ pushF E := by
  rw [chainΨ, Ψ_incl, chainΨ, Ψ_comp]
  refine Ψ_single_eq _ _ _ _ fun e => ?_
  unfold edT
  erw [SingleObj.comp_as_mul, SingleObj.comp_as_mul, single_eqToHom]
  show (1 : Multiplicative (cell C 1 →₀ ℤ)) * Multiplicative.ofAdd (single e.1 (1 : ℤ)) * 1 = _
  rw [one_mul, mul_one]
  exact congrArg Multiplicative.ofAdd (mapDomain_single (f := Subtype.val)).symm

end Graph

namespace Model

open _root_.CDCompact.Bridge.Graph Comb.CombComplex

variable {X : Type} [TopologicalSpace X] [T2Space X] {G : Type} [Group G] {C : Set X}
  [CWComplex C] [MulAction G C] (Q : EqCW G C)

lemma cch_eqToHom' {K : Comb.CombComplex G} {a b : Quiver.FreeGroupoid K.V} (h : a = b) :
    cch (eqToHom h) = 0 := by
  subst h; rw [eqToHom_refl]; exact cch_id _

/-- `cch ∘ Ψ₁` is the chain functor of paths. -/
lemma cch_Ψ₁ {a b : FundamentalGroupoid (Y C)} (m : a ⟶ b) :
    cch ((Ψ₁ Q).map m) = Multiplicative.toAdd ((chainΨ C).map m : Multiplicative _) := by
  have hF : Ψ₁ Q ⋙ (M₁ Q).chainF = chainΨ C := by
    refine (Ψ_comp _ _ _).trans (Ψ_single_eq _ _ _ _ fun e => ?_)
    have := cch_edge (K := M₁ Q) e
    unfold cch at this
    exact congrArg Multiplicative.ofAdd this
  show Multiplicative.toAdd ((Ψ₁ Q ⋙ (M₁ Q).chainF).map m : Multiplicative _) = _
  rw [hF]
  rfl

/-- **The chain of the chosen attaching walk** is the chain of the attaching loop. -/
lemma walkChain_sec (f : cell C 2) :
    Comb.walkChain (sec Q f).2 = Multiplicative.toAdd ((chainΨ C).map
      (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f))) : Multiplicative _) := by
  obtain ⟨hx, hl, hend, heq⟩ := sec_rep Q f
  have h := cch_wh (K := M₁ Q) _ _ hl _ hend
  refine h.symm.trans ((?_ : cch ((M₁ Q).wh _ _ hl _ hend) = cch ((Ψ₁ Q).map _)).trans
    (cch_Ψ₁ Q _))
  rw [heq, cch_comp, cch_comp, cch_eqToHom', cch_eqToHom', zero_add, add_zero]

end Model

/-! ### The sub-model of an invariant subcomplex -/

namespace Model

open _root_.CDCompact.Bridge.Graph Comb.CombComplex

variable {X : Type} [TopologicalSpace X] [T2Space X] {G : Type} [Group G] {C : Set X}
  [CWComplex C] [MulAction G C] (Q : EqCW G C) (E : CWComplex.Subcomplex C)
  (hE : IsInvariantSet G C (E : Set X))

/-- The model of the subcomplex, with the restricted structure. -/
abbrev ME : Comb.CombComplex G :=
  @M X _ _ G _ (E : Set X) _ (EqCW.subAct E hE) (Q.restrict E hE)

omit [MulAction G C] in
lemma vOf_sub (p : P0 (E : Set X)) : (vOf p).1 = vOf (incP E p) := by
  apply (TauCeti.zeroCellEquiv C).injective
  show _ = TauCeti.zeroCellEquiv C ((TauCeti.zeroCellEquiv C).symm (incP E p))
  rw [Equiv.apply_symm_apply]
  apply Subtype.ext
  have h := congrArg Subtype.val ((TauCeti.zeroCellEquiv (E : Set X)).apply_symm_apply p)
  exact h

lemma src_ME (e : (ME Q E hE).E) : ((ME Q E hE).src e).1 = (M Q).src e.1 :=
  vOf_sub E _

lemma tgt_ME (e : (ME Q E hE).E) : ((ME Q E hE).tgt e).1 = (M Q).tgt e.1 :=
  vOf_sub E _

/-- **Attaching walks of the sub-model**: same chains as in the model of `C`. -/
theorem walkChain_ME (f : (ME Q E hE).F) :
    mapDomain Subtype.val (Comb.walkChain ((ME Q E hE).walk f)) =
      Comb.walkChain ((M Q).walk f.1) := by
  let _ := EqCW.subAct E hE
  have hE' := walkChain_sec (Q.restrict E hE) f
  have hC := walkChain_sec Q f.1
  change mapDomain Subtype.val (Comb.walkChain (sec (Q.restrict E hE) f).2) =
    Comb.walkChain (sec Q f.1).2
  rw [hE', hC]
  have hsq := Functor.congr_hom (chainΨ_incl E)
    (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f)))
  rw [Functor.comp_map, Functor.comp_map] at hsq
  have hpt := map_eq_of_pointwise' (chainΨ C)
    ((αpath f).map (incY E).continuous) (αpath f.1) (fun _ => rfl)
  have e1 : (FundamentalGroupoid.map (incY E)).map
      (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f))) =
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk ((αpath f).map (incY E).continuous)) :=
    rfl
  have A1 : ((chainΨ C).map ((FundamentalGroupoid.map (incY E)).map
      (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f)))) :
        Multiplicative (cell C 1 →₀ ℤ)) =
      ((pushF E).map ((chainΨ (E : Set X)).map
        (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f)))) :
          Multiplicative (cell C 1 →₀ ℤ)) := hsq.trans (single_conj _ _ _)
  have A2 := hpt.trans (single_conj _ _ _)
  rw [e1] at A1
  exact congrArg Multiplicative.toAdd (A1.symm.trans A2)

/-- **The sub-model**: the cells of an invariant subcomplex `E`, as a subcomplex of the model of
`C`. -/
def subModel : (M Q).Sub where
  V := E.I 0
  E := E.I 1
  F := E.I 2
  src_mem e he := by
    rw [← src_ME Q E hE ⟨e, he⟩]; exact ((ME Q E hE).src ⟨e, he⟩).2
  tgt_mem e he := by
    rw [← tgt_ME Q E hE ⟨e, he⟩]; exact ((ME Q E hE).tgt ⟨e, he⟩).2
  chain_mem σ hσ := by
    rw [← walkChain_ME Q E hE ⟨σ, hσ⟩]
    have := Comb.mapDomain_mem_image (Subtype.val : cell (E : Set X) 1 → cell C 1) (P := univ)
      (z := Comb.walkChain ((ME Q E hE).walk ⟨σ, hσ⟩)) (by simp)
    rwa [image_univ, Subtype.range_coe] at this
  smul_V g v hv := Q.sm_mem E hE hv g
  smul_E g e he := Q.sm_mem E hE he g
  smul_F g σ hσ := Q.sm_mem E hE hσ g

/-- The cell inclusion, in shifted degrees. -/
def cellEmb : ∀ n, (ME Q E hE).S n → (M Q).S n
  | 0 => id
  | 1 => id
  | 2 => Subtype.val
  | 3 => Subtype.val
  | 4 => Subtype.val
  | _ + 5 => id

lemma cellEmb_injective : ∀ n, Function.Injective (cellEmb Q E hE n)
  | 0 => Function.injective_id
  | 1 => Function.injective_id
  | 2 => Subtype.val_injective
  | 3 => Subtype.val_injective
  | 4 => Subtype.val_injective
  | _ + 5 => Function.injective_id

lemma comm2 (e : (ME Q E hE).E) (c : ℤ) :
    CDCompact.Tree.bd (M Q).src (M Q).tgt (single (α := (M Q).E) e.1 c) =
      mapDomain Subtype.val (CDCompact.Tree.bd (ME Q E hE).src (ME Q E hE).tgt (single e c)) := by
  refine (CDCompact.Tree.bd_single (src := (M Q).src) (tgt := (M Q).tgt) e.1 c).trans ?_
  erw [CDCompact.Tree.bd_single, mapDomain_smul, mapDomain_sub, mapDomain_single, mapDomain_single,
    src_ME, tgt_ME]
  rfl

lemma comm3 (σ : (ME Q E hE).F) (c : ℤ) :
    (M Q).d 3 (single (α := (M Q).F) σ.1 c) = mapDomain Subtype.val ((ME Q E hE).d 3 (single σ c)) := by
  refine (d_three_single (M Q) σ.1 c).trans ?_
  erw [d_three_single, mapDomain_smul, walkChain_ME]
  rfl

lemma cellEmb_comm : ∀ n (x : (ME Q E hE).S (n + 1) →₀ ℤ),
    (M Q).d n (mapDomain (cellEmb Q E hE (n + 1)) x) =
      mapDomain (cellEmb Q E hE n) ((ME Q E hE).d n x)
  | 0, x => by simp
  | 1, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => rw [mapDomain_add, map_add, ha, hb, map_add, mapDomain_add]
    | single v c =>
      rw [mapDomain_single]
      change linearCombination ℤ _ (single _ c) =
        mapDomain id (linearCombination ℤ _ (single v c))
      rw [linearCombination_single, linearCombination_single, mapDomain_id]
  | 2, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => rw [mapDomain_add, map_add, ha, hb, map_add, mapDomain_add]
    | single e c =>
      rw [mapDomain_single]
      change CDCompact.Tree.bd (M Q).src (M Q).tgt (single e.1 c) =
        mapDomain Subtype.val (CDCompact.Tree.bd (ME Q E hE).src (ME Q E hE).tgt (single e c))
      exact comm2 Q E hE e c
  | 3, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => rw [mapDomain_add, map_add, ha, hb, map_add, mapDomain_add]
    | single σ c =>
      rw [mapDomain_single]
      change (M Q).d 3 (single σ.1 c) = mapDomain Subtype.val ((ME Q E hE).d 3 (single σ c))
      exact comm3 Q E hE σ c
  | n + 4, x => by
    change (0 : _ →ₗ[ℤ] _) _ = mapDomain _ ((0 : _ →ₗ[ℤ] _) x)
    simp

/-- **Acyclicity of the sub-model**, from that of the model of the subcomplex. -/
theorem subModel_acyclic (hac : (ME Q E hE).Acyclic) : (subModel Q E hE).Acyclic := by
  intro m
  have hA : Smith.ExactAt (ME Q E hE).d (fun n => supported ℤ ℤ (univ : Set ((ME Q E hE).S n))) m := by
    simp only [supported_univ]
    exact hac m
  have h := (Comb.exactAt_iff_of_injective (cellEmb Q E hE) (cellEmb_injective Q E hE)
    (cellEmb_comm Q E hE) (fun _ => univ) m).mp hA
  have hsupp : ∀ n, cellEmb Q E hE n '' univ = (subModel Q E hE).supp n := by
    intro n
    rw [image_univ]
    match n with
    | 0 => exact range_id
    | 1 => exact range_id
    | 2 => exact Subtype.range_coe
    | 3 => exact Subtype.range_coe
    | 4 => exact Subtype.range_coe
    | _ + 5 => exact range_id
  simp only [hsupp] at h
  exact h

end Model

end CDCompact.Bridge
