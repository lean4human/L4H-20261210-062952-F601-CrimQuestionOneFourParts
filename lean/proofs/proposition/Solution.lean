-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Games.CrimFourPartClassification

theorem wishpool_solution : wishpool_target_prop := by
  intro a b c d hd hdc hcb hba
  -- Both evaluators delete positive rows directly and delete columns by
  -- conjugating before and after a row deletion. Their column heights,
  -- finite-set mex, and recursion on the sum of the row lengths agree
  -- by definition, with proof irrelevance for the decrease witnesses.
  change (D5.S0.Certificates.Games.CrimGrundyRefutation.grundy [a, b, c, d] = 0 ↔ _)
  exact D5.S3.Combinatorics.Games.CrimFourPartClassification.result a b c d hd hdc hcb hba
