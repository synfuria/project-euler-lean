import Euler.Problem001

def main : IO Unit := do
  IO.println "Project Euler Solutions in Lean"
  IO.println "================================"
  
  IO.println s!"Problem 1: Sum of multiples of 3 or 5 below 1000"
  IO.println s!"Answer: {Euler.problem001_answer}"
  IO.println ""
  
  IO.println "All problems completed!"
