import Mathlib

/-- A word of length n with values in {0, ..., n - 1}. -/
abbrev TestartQ3Word (n : ℕ) := Fin n → Fin n

def testartQ3IsCayley {n : ℕ} (word : TestartQ3Word n) : Prop :=
  ∀ i j : Fin n, j ≤ word i → ∃ h : Fin n, word h = j

/-- Positions are zero-based, so the entry at i may be at most i. -/
def testartQ3IsInversion {n : ℕ} (word : TestartQ3Word n) : Prop :=
  ∀ i : Fin n, word i ≤ i

/-- The selected subsequence has the same weak order of values as the pattern. -/
def testartQ3Contains {k n : ℕ} (pattern : TestartQ3Word k) (word : TestartQ3Word n) :
    Prop :=
  ∃ positions : Fin k → Fin n, StrictMono positions ∧
    ∀ i j : Fin k, pattern i ≤ pattern j ↔ word (positions i) ≤ word (positions j)

def testartQ3IsMinimal {k n : ℕ} (pattern : TestartQ3Word k) (word : TestartQ3Word n) :
    Prop :=
  testartQ3IsInversion word ∧ testartQ3IsCayley word ∧ testartQ3Contains pattern word ∧
    ¬ ∃ (m : ℕ) (shorter : TestartQ3Word m),
      m < n ∧ testartQ3IsInversion shorter ∧ testartQ3IsCayley shorter ∧
        testartQ3Contains pattern shorter ∧ testartQ3Contains shorter word

/-- For a nonempty word the first position ensures the signed maximum is nonnegative. -/
def testartQ3Mdd {k : ℕ} (pattern : TestartQ3Word k) : ℕ :=
  Finset.univ.sup (fun i : Fin k => (pattern i).val - i.val)

noncomputable def testartQ3AvoidanceCount {k : ℕ} (pattern : TestartQ3Word k) (n : ℕ) :
    ℕ := by
  classical
  exact (Finset.univ.filter (fun word : TestartQ3Word n =>
    testartQ3IsInversion word ∧ ¬ testartQ3Contains pattern word)).card

noncomputable def testartQ3MinimalCount {k : ℕ} (pattern : TestartQ3Word k) (n : ℕ) :
    ℕ := by
  classical
  exact (Finset.univ.filter (fun word : TestartQ3Word n =>
    testartQ3IsMinimal pattern word)).card

noncomputable def testartQ3BasisType {k : ℕ} (pattern : TestartQ3Word k) : List ℕ :=
  let m := testartQ3Mdd pattern
  (List.range (m + 1)).map (fun j => testartQ3MinimalCount pattern (k + m + j))

/-- Testart, arXiv:2602.12130v2, Question 3. -/
def wishpool_target_prop : Prop :=
  ∀ (k l : ℕ) (ρ : TestartQ3Word k) (ρ' : TestartQ3Word l),
    0 < k → 0 < l → testartQ3IsCayley ρ → testartQ3IsCayley ρ' →
    (∀ n : ℕ, testartQ3AvoidanceCount ρ n = testartQ3AvoidanceCount ρ' n) →
    testartQ3BasisType ρ = testartQ3BasisType ρ'
