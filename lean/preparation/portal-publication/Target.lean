import Mathlib.Data.Nat.Sqrt
import Mathlib.Data.Nat.GCD.Basic

def edgeArmPlace (step : ℕ) : ℤ × ℤ :=
  let k := step / 4
  let ring := Nat.sqrt k
  let r : ℤ := ring
  let t : ℤ := k - ring * ring
  match (step % 4 + ring) % 4 with
  | 0 => (-r + t, -r)
  | 1 => (r, 1 - r + t)
  | 2 => (-1 + r - t, 1 + r)
  | _ => (-1 - r, r - t)

def edgeArmNear (i j : ℕ) : Prop :=
  let p := edgeArmPlace i
  let q := edgeArmPlace j
  (p.1 - q.1).natAbs + (p.2 - q.2).natAbs = 1

def edgeArmAllowed (a : ℕ → ℕ) (j x : ℕ) : Prop :=
  1 < x ∧ ∀ i < j, a i ≠ x ∧ (edgeArmNear i j → Nat.Coprime x (a i))

def edgeArmInitial (a : ℕ → ℕ) : Prop :=
  a 0 = 2 ∧ a 1 = 3 ∧ a 2 = 4 ∧ a 3 = 5

def edgeArmGreedy (a : ℕ → ℕ) (j : ℕ) : Prop :=
  edgeArmAllowed a j (a j) ∧ ∀ x : ℕ, edgeArmAllowed a j x → a j ≤ x

def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ, edgeArmInitial a ∧ (∀ j : ℕ, 4 ≤ j → edgeArmGreedy a j) ∧
    ∀ m : ℕ, 1 < m → ∃ j : ℕ, a j = m
