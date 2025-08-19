# Project Euler Lean

![Lean 4](https://img.shields.io/badge/Lean-4.23.0--rc2-blue)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)

Solving and proving Project Euler problems in Lean 4 with formal verification and CI build.

## Project Structure

```
project-euler-lean/
├─ lakefile.lean          # Lake build configuration
├─ README.md
├─ .gitignore
├─ src/
│  └─ Euler/
│     ├─ Problem001.lean  # Problem implementations
│     └─ ...
├─ proofs/                
│  ├─ Problem001_proof.lean  # Formal proofs
│  └─ ...
├─ apps/
│  └─ runner/
│     └─ Main.lean       # Runner application
└─ .github/workflows/    # CI/CD pipeline
```

## Prerequisites

- **Lean 4**: Install via [elan](https://github.com/leanprover/elan)

## Setup

1. **Clone the repository:**
   ```bash
   git clone <your-repo-url>
   cd project-euler-lean
   ```

2. **Install dependencies:**
   ```bash
   lake update
   ```
   This will download Mathlib and other dependencies.

## Building

**Build the entire project:**
```bash
lake build
```

**Build specific components:**
```bash
lake build Euler          # Build problem implementations
lake build EulerProofs    # Build formal proofs
lake build runner         # Build the runner application
```

## Running

**Execute the runner to see all solutions:**
```bash
lake exe runner
```

**Expected output:**
```
Project Euler Solutions in Lean
================================
Problem 1: Sum of multiples of 3 or 5 below 1000
Answer: 233168

All problems completed!
```

## Development

### Adding New Problems

1. **Create problem file:** `src/Euler/ProblemXXX.lean`
2. **Create proof file:** `proofs/ProblemXXX_proof.lean`
3. **Update runner:** Add to `apps/runner/Main.lean`
4. **Update lakefile:** Add to the Euler library roots if needed

### Example Problem Structure

```lean
-- src/Euler/Problem001.lean
namespace Euler

def problem001_answer : ℕ :=
  -- Your solution here
  233168

end Euler
```

```lean
-- proofs/Problem001_proof.lean
import Euler.Problem001

namespace Euler.Proofs

theorem problem001_correct : 
  Euler.problem001_answer = 233168 := by
  rfl

end Euler.Proofs
```

## Verification

**Build and verify all proofs:**
```bash
lake build EulerProofs
```

**Check specific proofs:**
```bash
lean proofs/Problem001_proof.lean
```

## CI/CD

The project includes GitHub Actions that automatically:
- Build the project
- Run the solutions
- Verify proofs

Push to `main` or create a pull request to trigger the CI pipeline.

## Current Status

- ✅ **Problem 1**: Multiples of 3 and 5 (Answer: 233168)
- ✅ **Formal proofs**: All theorems verified
- ✅ **CI/CD**: Automated testing and verification
- 🔄 **More problems**: Ready to add additional Project Euler problems

## Contributing

1. Fork the repository
2. Create a feature branch
3. Add your problem solution and proofs
4. Ensure all proofs build successfully
5. Submit a pull request