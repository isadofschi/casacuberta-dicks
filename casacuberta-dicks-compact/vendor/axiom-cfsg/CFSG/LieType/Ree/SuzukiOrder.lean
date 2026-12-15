/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/SuzukiOrder.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.KCore
public import CFSG.LieType.Ree.SuzukiBruhatNormalForm
public import CFSG.LieType.Ree.SuzukiLocalData
public import CFSG.LieType.Ree.SuzukiOvoidWeyl
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.LieType.Ree

open CFSG.Blueprint

variable {a : ℕ} {K : Type} [Field K]

@[expose] noncomputable def suzukiNormalForm
    (a : ℕ) (K : Type) [Field K] :
    ((K × K) × Kˣ) ⊕ ((K × K) × Kˣ × (K × K)) → suzukiGroup a K
  | .inl p => suzukiSElt a K p.1.1 p.1.2 * suzukiDElt a K p.2
  | .inr p => suzukiSElt a K p.1.1 p.1.2 * suzukiDElt a K p.2.1 * suzukiWElt a K *
      suzukiSElt a K p.2.2.1 p.2.2.2

theorem suzukiNormalForm_bijective
    [Finite K] (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    Function.Bijective (suzukiNormalForm a K) := by
  refine ⟨?_, fun g => ?_⟩
  · rintro (⟨⟨u, v⟩, l⟩ | ⟨⟨u, v⟩, l, ⟨c, d⟩⟩) (⟨⟨u', v'⟩, l'⟩ | ⟨⟨u', v'⟩, l', ⟨c', d'⟩⟩) h <;>
      simp only [suzukiNormalForm] at h
    · obtain ⟨rfl, rfl, rfl⟩ := (suzuki_bruhat_normal_form hK _).2.2.1 u v u' v' l l' rfl h
      rfl
    · exact absurd ⟨⟨u, v, l, rfl⟩, ⟨u', v', l', c', d', h⟩⟩
        (suzuki_bruhat_normal_form hK _).2.1
    · exact absurd ⟨⟨u', v', l', h⟩, ⟨u, v, l, c, d, rfl⟩⟩
        (suzuki_bruhat_normal_form hK _).2.1
    · obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ :=
        (suzuki_bruhat_normal_form hK _).2.2.2 u v c d u' v' c' d' l l' rfl h
      rfl
  · rcases (suzuki_bruhat_normal_form hK g).1 with ⟨u, v, l, rfl⟩ | ⟨u, v, l, c, d, rfl⟩
    · exact ⟨.inl ((u, v), l), rfl⟩
    · exact ⟨.inr ((u, v), l, (c, d)), rfl⟩

theorem suzuki_order [Finite K] (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    Nat.card (suzukiGroup a K) =
      (2 ^ (2 * a + 1)) ^ 2 * (2 ^ (2 * a + 1) - 1) * ((2 ^ (2 * a + 1)) ^ 2 + 1) := by
  rw [← Nat.card_congr (Equiv.ofBijective _ (suzukiNormalForm_bijective hK))]
  simp only [Nat.card_sum, Nat.card_prod, Nat.card_units, hK]
  ring

end CFSG.LieType.Ree
