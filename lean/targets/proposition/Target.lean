import Mathlib

def ProjectiveCubeFree {G : Type} [AddCommMonoid G] (A : Finset G) : Prop :=
  ¬ ∃ x y z : G, x ∈ A ∧ y ∈ A ∧ z ∈ A ∧ x + y ∈ A ∧ x + z ∈ A ∧
    y + z ∈ A ∧ x + y + z ∈ A

def wishpool_target_prop : Prop :=
  ∀ (m : ℕ) [NeZero m], Even m → ¬ 3 ∣ m →
    ∀ A : Finset (ZMod m), ProjectiveCubeFree A →
      m ≤ 3 * (A.filter fun x => x.val % 2 = 1).card →
      8 * A.card ≤ 5 * m
