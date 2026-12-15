/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.H1.Coord.Final

/-!
# (H1): `psu3NormalListed`, from subfield recognition ((H1) step 10)

Steps 1–9 give `subfieldRecognition` (`Coord/Final.lean`;
literature: Hartley [Ha, p. 158],
also by induction from [BHRD, Tables 8.5–8.6]; checked computationally for `U₃(4) < U₃(64)`,
`U₃(8) < U₃(512)`, `U₃(4) < U₃(1024)`, with GAP), and step 10 is
`psu3NormalListed`: if `H` normalizes `N = proj (A · subSU f · A⁻¹)`, every `n = A⁻¹ x A` (`x ∈ H̃`)
normalizes `subSU f · Z = subSU f`, so the conjugation `X ↦ n X n⁻¹` maps the `F₀`-algebra generated
by `subSU f` into `M₃(F₀)`; that algebra contains all matrix units (`single_mem_of_gens`), so SN1
gives `c • n ∈ M₃(F₀)` and M4Listed concludes (`f < k` because `N ≠ ⊤`).
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

local notation "σ" => unitaryInvolution K 2 k

include hk in
/-- **(H1)**: a proper subgroup `H` normalizing a subgroup `N ≤ H` isomorphic to Bender's
`PSU3 2 f` (`CFSG.Open.PSU3`, the form of `fusionIsBenderGroup`), `f ≥ 2`, is listed.
(For `(N.subgroupOf H).Normal` use `Subgroup.normal_subgroupOf_iff_le_normalizer`.) -/
theorem psu3NormalListed :
    ∀ H N : Subgroup (PSUJ K 2 k), H ≠ ⊤ → N ≤ H → H ≤ Subgroup.normalizer (N : Set (PSUJ K 2 k)) →
      ∀ f : ℕ, 2 ≤ f → Nonempty (N ≃* CFSG.Open.PSU3 2 f) → Listed hF hk H := by
  intro H N hH hNH hnorm f hf ⟨e⟩
  obtain ⟨hfk, ho, A, hN⟩ := subfieldRecognition hF hk N f hf ⟨e.trans (psu3Equiv hf).symm⟩
  have hq := two_pow_ne_two hk
  -- `f < k`
  have hlt : f < k := by
    have hle : f ≤ k := Nat.le_of_dvd (by omega) hfk
    rcases hle.lt_or_eq with h | h
    · exact h
    · exfalso
      subst h
      apply hH
      have hNtop : N = ⊤ := by
        apply Subgroup.eq_top_of_card_eq
        have h1 := Nat.card_congr (e.trans (psu3Equiv hf).symm).toEquiv
        rw [h1]
        have h2 := card_PSUJ (card_KE (k := f) (by omega)) (two_pow_ne_two hf)
        have h3 := card_PSUJ hF (two_pow_ne_two hf)
        have hd : 0 < Nat.gcd 3 (2 ^ f + 1) := Nat.gcd_pos_of_pos_left _ (by norm_num)
        exact Nat.eq_of_mul_eq_mul_right hd (h2.trans h3.symm)
      rw [eq_top_iff, ← hNtop]; exact hNH
  set F₀ := fixF K (2 * f)
  obtain ⟨b₁, hb₁F, hb₁⟩ := exists_trace_one hF hfk ho
  have ht : (0 : K) + σ 0 + σ (1 : K) * 0 = 0 := by simp
  have ht' : (1 : K) + σ 1 + σ 0 * 0 = 0 := by
    rw [map_one, mul_zero, add_zero]; exact CharTwo.add_self_eq_zero 1
  refine listed_of_conj_scalarSub hF hk H hfk ho hlt A fun x hx => ?_
  set n : GL (Fin 3) K := (A : GL (Fin 3) K)⁻¹ * (x : GL (Fin 3) K) * A
  -- `n` normalizes `subSU f`
  have hconj : ∀ s ∈ subSU K hF hfk ho, ((s : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) ∈ conjAlg K F₀ n := by
    intro s hs
    have hy : proj K 2 k (conjSUJ k A s) ∈ N := by
      rw [hN]; exact Subgroup.mem_map_of_mem _ (Subgroup.mem_map_of_mem _ hs)
    have hxy : proj K 2 k (x * conjSUJ k A s * x⁻¹) ∈ N := by
      rw [map_mul, map_mul, map_inv]
      exact (Subgroup.mem_normalizer_iff.1 (hnorm (hNH.trans le_rfl |> fun _ => hx)) _).1 hy
    rw [hN] at hxy
    obtain ⟨_, ⟨s', hs', rfl⟩, hs'e⟩ := hxy
    rw [QuotientGroup.mk'_eq_mk'] at hs'e
    obtain ⟨z, hz, hze⟩ := hs'e
    obtain ⟨c, hc⟩ := (mem_center_iff hF hq).1 hz
    have hzs : s' * z ∈ subSU K hF hfk ho :=
      Subgroup.mul_mem _ hs' (center_le_subSU hF hfk ho hq hz)
    have hGL : n * (s : GL (Fin 3) K) * n⁻¹ = ((s' * z : SUJ K 2 k) : GL (Fin 3) K) := by
      have h1 := congrArg (fun y : SUJ K 2 k => (y : GL (Fin 3) K)) hze
      simp only [Subgroup.coe_mul, Subgroup.coe_inv, conjSUJ_val,
        MulEquiv.coe_toMonoidHom] at h1
      rw [Subgroup.coe_mul, hc]
      have hcomm := scalar_commute c ((A : GL (Fin 3) K)⁻¹)
      calc n * (s : GL (Fin 3) K) * n⁻¹
          = (A : GL (Fin 3) K)⁻¹ * ((x : GL (Fin 3) K) * ((A : GL (Fin 3) K) * s *
              (A : GL (Fin 3) K)⁻¹) * (x : GL (Fin 3) K)⁻¹) * A := by simp only [n]; group
        _ = (A : GL (Fin 3) K)⁻¹ * (((A : GL (Fin 3) K) * s' * (A : GL (Fin 3) K)⁻¹) *
              Matrix.GeneralLinearGroup.scalar (Fin 3) c) * A := by rw [← h1, ← hc]
        _ = s' * ((A : GL (Fin 3) K)⁻¹ * Matrix.GeneralLinearGroup.scalar (Fin 3) c) * A := by
              group
        _ = s' * Matrix.GeneralLinearGroup.scalar (Fin 3) c := by rw [hcomm]; group
    rw [mem_conjAlg, ← Units.val_mul, ← Units.val_mul, hGL]
    exact (mem_subSU hF hfk ho).1 hzs
  have hall : ∀ a b, single a b (1 : K) ∈ conjAlg K F₀ n :=
    single_mem_of_gens _ hb₁F
      (hconj (wJ K k) ((mem_subSU hF hfk ho).2 fun i j => by
        fin_cases i <;> fin_cases j <;> simp [mx_wJ, wMat, one_mem, zero_mem]))
      (hconj (uElt hF ht') ((mem_subSU hF hfk ho).2 fun i j => by
        fin_cases i <;> fin_cases j <;> simp [uMat, one_mem, zero_mem]))
      (hconj (uElt hF hb₁) ((mem_subSU hF hfk ho).2 fun i j => by
        fin_cases i <;> fin_cases j <;> simp [uMat, one_mem, zero_mem, hb₁F]))
  obtain ⟨c, hc, hcn⟩ := sn1 n fun a b => mem_conjAlg.1 (hall a b)
  exact ⟨c, hc, hcn⟩

end CDCompact.HartleyCover
