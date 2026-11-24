import Lean.Elab.Tactic.Omega

/-!
If a finite binary tree has marked vertices, there are at most one fewer
vertices with a marked descendant in each of their two child subtrees.
The tree and its marks are abstract. The Collatz application and the
choice of marks below a physical cutoff are paper deductions.
-/

namespace R4MarkedTree

inductive Tree where
  | empty
  | node (marked : Bool) (left right : Tree)

def markedCount : Tree → Nat
  | .empty => 0
  | .node marked left right => marked.toNat + markedCount left + markedCount right

def branchingCount : Tree → Nat
  | .empty => 0
  | .node _ left right =>
      branchingCount left + branchingCount right +
        (if 0 < markedCount left ∧ 0 < markedCount right then 1 else 0)

theorem branching_add_nonempty_le_marked (tree : Tree) :
    branchingCount tree + (if 0 < markedCount tree then 1 else 0) ≤ markedCount tree := by
  induction tree with
  | empty => simp [markedCount, branchingCount]
  | node marked left right leftBound rightBound =>
      by_cases leftHasMark : 0 < markedCount left <;>
        by_cases rightHasMark : 0 < markedCount right <;>
        cases marked <;>
        simp [markedCount, branchingCount, leftHasMark, rightHasMark]
          at leftBound rightBound ⊢ <;>
        split <;> omega

theorem branching_le_marked_sub_one {tree : Tree} (hasMark : 0 < markedCount tree) :
    branchingCount tree ≤ markedCount tree - 1 := by
  have bound := branching_add_nonempty_le_marked tree
  simp [hasMark] at bound
  omega

theorem sum_branching_le_sum_marked (forest : List Tree) :
    (forest.map branchingCount).sum ≤ (forest.map markedCount).sum := by
  induction forest with
  | nil => simp
  | cons tree rest restBound =>
      have treeBound := branching_add_nonempty_le_marked tree
      simp only [List.map_cons, List.sum_cons]
      omega

end R4MarkedTree

#print axioms R4MarkedTree.branching_le_marked_sub_one
#print axioms R4MarkedTree.sum_branching_le_sum_marked
