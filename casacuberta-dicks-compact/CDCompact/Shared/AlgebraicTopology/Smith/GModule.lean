/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.Homology
import CDCompact.Shared.AlgebraicTopology.Smith.Complex

/-!
# Chains of a chain-level `G`-complex as `ℤ[G]`-modules

* `permRep G S`: the permutation representation of `G` on `ℤ[S]`, by the project's `act`. Its
  `asModule` is a type synonym of `S →₀ ℤ`, so everything stays definitionally on `Finsupp`s.
* `liftG f hf`: a `G`-equivariant `ℤ`-linear map between permutation modules, as a
  `ℤ[G]`-linear map.
* `PermComplex.dG`: the differential of `C` as `ℤ[G]`-linear maps. So `cycZ`, `bdyB` and `HomC`
  (`Shared/Algebra/ChainComplex/Homology`) apply, and [OS02, Prop. C.2] applies to chain-level
  `G`-complexes.
* `subsingleton_homC_of_exactAt`: exactness of `C` makes the `ℤ[G]`-homology vanish.
* `free_int_chG`, `finite_int_chG`, `subsingleton_chG_of_isEmpty`, `subsingleton_homC_of_isEmpty`
  (finite `G`).
-/

open Finsupp

open CDCompact.ChainComplex

namespace CDCompact.Smith

variable {G : Type} [Group G]

/-- The permutation representation on `ℤ[S]`. -/
noncomputable def permRep (G : Type) [Group G] (S : Type) [MulAction G S] :
    Representation ℤ G (S →₀ ℤ) where
  toFun g := act ℤ g
  map_one' := LinearMap.ext fun x => act_one x
  map_mul' g h := LinearMap.ext fun x => act_mul g h x

lemma permRep_apply {S : Type} [MulAction G S] (g : G) (x : S →₀ ℤ) :
    permRep G S g x = act ℤ g x := rfl

/-- An equivariant `ℤ`-linear map commutes with the `ℤ[G]`-action. -/
lemma asAlgebraHom_comm {S T : Type} [MulAction G S] [MulAction G T]
    (f : (S →₀ ℤ) →ₗ[ℤ] (T →₀ ℤ)) (hf : ∀ (g : G) x, f (act ℤ g x) = act ℤ g (f x))
    (r : MonoidAlgebra ℤ G) (v : S →₀ ℤ) :
    f ((permRep G S).asAlgebraHom r v) = (permRep G T).asAlgebraHom r (f v) := by
  induction r using MonoidAlgebra.induction_on generalizing v with
  | of g =>
    rw [Representation.asAlgebraHom_of, Representation.asAlgebraHom_of, permRep_apply,
      permRep_apply, hf]
  | add a b ha hb =>
    rw [map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, map_add, ha, hb]
  | smul c a ha =>
    rw [map_smul, map_smul, LinearMap.smul_apply, LinearMap.smul_apply, map_smul, ha]

/-- An equivariant `ℤ`-linear map as a `ℤ[G]`-linear map. -/
noncomputable def liftG {S T : Type} [MulAction G S] [MulAction G T]
    (f : (S →₀ ℤ) →ₗ[ℤ] (T →₀ ℤ)) (hf : ∀ (g : G) x, f (act ℤ g x) = act ℤ g (f x)) :
    (permRep G S).asModule →ₗ[MonoidAlgebra ℤ G] (permRep G T).asModule where
  toFun x := (permRep G T).asModuleEquiv.symm (f ((permRep G S).asModuleEquiv x))
  map_add' x y := by
    rw [map_add (permRep G S).asModuleEquiv, map_add f, map_add]
  map_smul' r x := by
    apply (permRep G T).asModuleEquiv.injective
    rw [RingHom.id_apply, LinearEquiv.apply_symm_apply, Representation.asModuleEquiv_map_smul,
      Representation.asModuleEquiv_map_smul, LinearEquiv.apply_symm_apply]
    exact asAlgebraHom_comm f hf r _

lemma liftG_apply {S T : Type} [MulAction G S] [MulAction G T]
    (f : (S →₀ ℤ) →ₗ[ℤ] (T →₀ ℤ)) (hf : ∀ (g : G) x, f (act ℤ g x) = act ℤ g (f x))
    (x : (permRep G S).asModule) :
    (permRep G T).asModuleEquiv (liftG f hf x) = f ((permRep G S).asModuleEquiv x) := rfl

namespace PermComplex

variable (C : PermComplex.{0} G ℤ)

/-- The chains of `C` in degree `n`, as a `ℤ[G]`-module. -/
abbrev chG (n : ℕ) := (permRep G (C.S n)).asModule

/-- The differential of `C`, as `ℤ[G]`-linear maps. -/
noncomputable def dG (n : ℕ) : C.chG (n + 1) →ₗ[MonoidAlgebra ℤ G] C.chG n :=
  liftG (C.d n) (C.equivariant n)

lemma dG_apply (n : ℕ) (x : C.chG (n + 1)) :
    (permRep G (C.S n)).asModuleEquiv (C.dG n x) =
      C.d n ((permRep G (C.S (n + 1))).asModuleEquiv x) := rfl

lemma dG_dG (n : ℕ) (x : C.chG (n + 2)) : C.dG n (C.dG (n + 1) x) = 0 :=
  (permRep G (C.S n)).asModuleEquiv.injective (by
    rw [dG_apply, dG_apply, C.dd, map_zero])

/-- **Exactness kills the `ℤ[G]`-homology** in degree `m + 1`. -/
lemma subsingleton_homC_of_exactAt {m : ℕ}
    (h : ExactAt (C := fun n => C.S n →₀ ℤ) C.d (fun _ => ⊤) m) :
    Subsingleton (ChainComplex.HomC C.dG (m + 1)) := by
  rw [Submodule.Quotient.subsingleton_iff, eq_top_iff]
  rintro ⟨z, hz⟩ -
  have hz' : C.d m ((permRep G (C.S (m + 1))).asModuleEquiv z) = 0 := by
    have : C.dG m z = 0 := hz
    rw [← dG_apply, this, map_zero]
  obtain ⟨w, -, hw⟩ := h _ Submodule.mem_top hz'
  refine ⟨(permRep G (C.S (m + 2))).asModuleEquiv.symm w, ?_⟩
  apply (permRep G (C.S (m + 1))).asModuleEquiv.injective
  rw [dG_apply, LinearEquiv.apply_symm_apply, hw]
  rfl

/-- Without cells in degree `0`, the degree-`0` homology vanishes. -/
lemma subsingleton_homC_zero (h0 : IsEmpty (C.S 0)) :
    Subsingleton (ChainComplex.HomC C.dG 0) := by
  have : Subsingleton (C.chG 0) :=
    ⟨fun a b => Finsupp.ext fun s => h0.elim s⟩
  infer_instance

/-! ### Chains over a finite group -/

section Finite

variable {P : Type} [Group P] [Finite P]

/-- The `ℤ`-module of chains is `ℤ`-free. -/
instance free_int_chG (D : PermComplex.{0} P ℤ) (n : ℕ) : Module.Free ℤ (D.chG n) :=
  Module.Free.of_equiv (AddEquiv.toIntLinearEquiv
    ((permRep P (D.S n)).asModuleEquiv.symm.toAddEquiv))

lemma finite_int_chG (D : PermComplex.{0} P ℤ) (n : ℕ) [Finite (D.S n)] :
    Module.Finite ℤ (D.chG n) :=
  Module.Finite.equiv (AddEquiv.toIntLinearEquiv
    ((permRep P (D.S n)).asModuleEquiv.symm.toAddEquiv))

lemma subsingleton_chG_of_isEmpty (D : PermComplex.{0} P ℤ) {n : ℕ} (h : IsEmpty (D.S n)) :
    Subsingleton (D.chG n) :=
  ⟨fun a b => Finsupp.ext fun s => h.elim s⟩

lemma subsingleton_homC_of_isEmpty (D : PermComplex.{0} P ℤ) {n : ℕ} (h : IsEmpty (D.S n)) :
    Subsingleton (ChainComplex.HomC D.dG n) := by
  haveI := subsingleton_chG_of_isEmpty D h
  infer_instance

end Finite

end PermComplex

end CDCompact.Smith
