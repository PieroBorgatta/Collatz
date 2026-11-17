import AtomFloorBridge
import MixingBridge
import Lean

/-! Targeted audit of the external atom-floor endpoint. Compile only in the
isolated checkout at 17e43a340f22ccc0cbd7063a0862a93f72373979, with its original
Lean 4.30.0-rc2 and dependency pins. This does not replay an independent kernel.
-/

example :
    ∃ c : ℝ, 0 < c ∧
      ∀ n : ℕ, 1 ≤ n → ∀ r : ZMod (3 ^ n), IsUnit r →
        c / (3 : ℝ) ^ n ≤ (SyracuseReport.syracuseLaw n r).toReal :=
  SyracuseReport.atom_floor

example : SyracuseReport.MainTheoremA := SyracuseReport.main_theorem_A

open Lean Elab Command in
run_cmd do
  let roots := #[
    `SyracuseReport.main_theorem_A,
    `SyracuseReport.atom_floor,
    `SyracuseReport.positive_syracuse_cylinder,
    `SyracuseReport.paper_thm_construction,
    `SyracuseReport.paper_thm_mixing,
    `SyracuseReport.syracuseLaw_eq_syracPMF]
  let env ← getEnv
  for root in roots do
    let some ci := env.find? root | throwError "Missing audit root {root}"
    unless ci matches .thmInfo _ do
      throwError "Audit root must be a theorem: {root}"
    let axs ← collectAxioms root
    for ax in axs do
      unless #[`propext, `Classical.choice, `Quot.sound].contains ax do
        throwError "Forbidden transitive axiom {ax} in {root}"
    logInfo m!"EXTERNAL_ATOM_ROOT_OK|{root}|{axs}"
  logInfo "EXTERNAL_ATOM_AUDIT_OK|6 roots; explicit actual-law atom contract; standard axioms only"
