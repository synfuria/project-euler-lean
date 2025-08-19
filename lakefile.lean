import Lake
open Lake DSL

package project_euler_lean {

}

require mathlib from git "https://github.com/leanprover-community/mathlib4.git"

@[default_target]
lean_lib Euler {
  roots := #[`Euler.Problem001]
  srcDir := "src"
}

lean_lib EulerProofs {
  roots := #[`Problem001_proof]
  srcDir := "proofs"
}

lean_exe runner {
  root := `Main
  srcDir := "apps/runner"
}
