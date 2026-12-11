import Mathlib

/-- The least common multiple of the integers from `n + 1` through `n + k`. -/
def erdosConsecutiveBlockLcm (n k : ℕ) : ℕ :=
  ((List.range k).map (fun i => n + i + 1)).foldl Nat.lcm 1

def wishpool_target_prop : Prop :=
  ∀ (n m k l : ℕ), 0 < n → 0 < m → 1 < k → 1 < l → n + k < m →
    erdosConsecutiveBlockLcm n k ≠ erdosConsecutiveBlockLcm m l
