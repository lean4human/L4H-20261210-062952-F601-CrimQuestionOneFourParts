import Mathlib

-- CRIM evaluator adapted from TrureTuring, Apache-2.0.
-- D5/S0/Certificates/Games/CrimGrundyRefutation.lean at 1161e97e2525bf5f234321685d4420c8c52f30a4, lines 46–158.

/-- Row lengths. -/
private abbrev crimFourPartPosition := List ℕ

/-- Remove any positive row, preserving the order of all remaining rows. -/
private def crimFourPartRowMoves (p : crimFourPartPosition) : List crimFourPartPosition :=
  List.rec [] (fun n tail rest => (if n = 0 then [] else [tail]) ++ rest.map (n :: ·)) p

/-- Number of cells in column j, with columns numbered from zero. -/
private def crimFourPartHeight (p : crimFourPartPosition) : ℕ → ℕ :=
  List.rec (fun _ => 0) (fun n _ rest j => (if j < n then 1 else 0) + rest j) p

/-- Conjugation lists the positive column heights in increasing column order. -/
private def crimFourPartConjugate (p : crimFourPartPosition) : crimFourPartPosition :=
  ((List.range p.sum).map (crimFourPartHeight p)).filter (· != 0)

/-- Row deletion and column deletion by conjugating before and after a row deletion. -/
private def crimFourPartMoves (p : crimFourPartPosition) : List crimFourPartPosition :=
  crimFourPartRowMoves p ++ (crimFourPartRowMoves (crimFourPartConjugate p)).map crimFourPartConjugate

private def crimFourPartRowDecreases (p q : crimFourPartPosition) (h : q ∈ crimFourPartRowMoves p) : q.sum < p.sum := by
  induction p generalizing q with
  | nil => simp [crimFourPartRowMoves] at h
  | cons n p ih =>
    simp only [crimFourPartRowMoves, List.mem_append, List.mem_map] at h
    rcases h with h | ⟨s, hs, rfl⟩
    · split_ifs at h with hn
      · simp at h
      · simp only [List.mem_singleton] at h
        subst q
        simp only [List.sum_cons]
        omega
    · simpa using Nat.add_lt_add_left (ih s hs) n

private def crimFourPartSumIndicator (w n : ℕ) (h : n ≤ w) :
    ((List.range w).map (fun j => if j < n then 1 else 0)).sum = n := by
  induction w with
  | zero =>
    have : n = 0 := by omega
    subst n
    simp
  | succ w ih =>
    rw [List.range_succ, List.map_append, List.sum_append]
    simp only [List.map_singleton, List.sum_singleton]
    by_cases hn : n ≤ w
    · rw [ih hn, if_neg (by omega)]
      omega
    · have : n = w + 1 := by omega
      subst n
      have he : ((List.range w).map (fun j => if j < w + 1 then 1 else 0)) =
          (List.range w).map (fun _ => 1) := by
        apply List.map_congr_left
        intro j hj
        simp only [List.mem_range] at hj
        simp [show j < w + 1 by omega]
      rw [he]
      simp

private def crimFourPartSumHeights (p : crimFourPartPosition) (w : ℕ) (h : ∀ n ∈ p, n ≤ w) :
    ((List.range w).map (crimFourPartHeight p)).sum = p.sum := by
  induction p with
  | nil => simp [crimFourPartHeight]
  | cons n p ih =>
    change ((List.range w).map (fun j => (if j < n then 1 else 0) + crimFourPartHeight p j)).sum =
      n + p.sum
    rw [List.sum_map_add, crimFourPartSumIndicator w n (h n (by simp)),
      ih (fun x hx => h x (by simp [hx]))]

private def crimFourPartSumNonzero (p : crimFourPartPosition) : (p.filter (· != 0)).sum = p.sum := by
  induction p with
  | nil => rfl
  | cons n p ih =>
    by_cases hn : n = 0 <;> simp [hn, ih]

private def crimFourPartConjugateSum (p : crimFourPartPosition) : (crimFourPartConjugate p).sum = p.sum := by
  rw [crimFourPartConjugate, crimFourPartSumNonzero]
  exact crimFourPartSumHeights p p.sum (fun n hn => List.single_le_sum (fun x _ => Nat.zero_le x) n hn)

private def crimFourPartMoveDecreases (p q : crimFourPartPosition) (h : q ∈ crimFourPartMoves p) : q.sum < p.sum := by
  simp only [crimFourPartMoves, List.mem_append, List.mem_map] at h
  rcases h with h | ⟨s, hs, rfl⟩
  · exact crimFourPartRowDecreases p q h
  · simpa [crimFourPartConjugateSum] using crimFourPartRowDecreases (crimFourPartConjugate p) s hs

private def crimFourPartMissingNonempty (s : Finset ℕ) :
    (Finset.range (s.card + 1) \ s).Nonempty := by
  apply Finset.sdiff_nonempty.mpr
  intro h
  have := Finset.card_le_card h
  simp only [Finset.card_range] at this
  omega

/-- Least natural number absent from a finite set, using Mathlib finite minima. -/
private def crimFourPartMex (s : Finset ℕ) : ℕ :=
  (Finset.range (s.card + 1) \ s).min' (crimFourPartMissingNonempty s)

/-- Sprague–Grundy evaluation by well-founded recursion on the total cell count. -/
private def crimFourPartGrundy : crimFourPartPosition → ℕ :=
  (measure List.sum).wf.fix fun p rec =>
    crimFourPartMex ((crimFourPartMoves p).attach.map
      (fun q => rec q.val (crimFourPartMoveDecreases p q.val q.property))).toFinset

/-- Bašić, Gottlieb and Krnc, arXiv:2606.16828v1, Question 1 (p. 17). -/
def wishpool_target_prop : Prop :=
  ∀ a b c d : ℕ, 1 ≤ d → d ≤ c → c ≤ b → b ≤ a →
    (crimFourPartGrundy [a, b, c, d] = 0 ↔
      a % 2 = 0 ∧
        ((2 ≤ d ∧ ¬ (b % 2 = 1 ∧ c % 2 = 1)) ∨
         (d = 1 ∧ c = 1 ∧ (b % 2 = 0 ∨ b = 1)) ∨
         (d = 1 ∧ 2 ≤ c ∧ b % 2 = 1) ∨
         (d = 1 ∧ c = 2 ∧ (3 ≤ b ∨ a = 2))))
