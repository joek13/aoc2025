namespace Common

partial def readLines' (stdin: IO.FS.Stream) : IO (List String) := do
  let line <- stdin.getLine
  match line with
  | "" => return []
  | l => do
    let ls <- readLines' stdin
    return l.trimRight :: ls

partial def readLines : IO (List String) := IO.getStdin >>= readLines'

def List.scanl' (f : α → β → α) (as : List α) (nonempty : as ≠ []) : List β → List α
| [] => as
| .cons b bs =>
  let acc := as.head nonempty
  let a := f acc b
  let as' := a :: as
  let nonempty' := by grind
  List.scanl' f as' nonempty' bs

def List.scanl (f : α → β → α) (init : α) : List β → List α
  := List.scanl' f [init] (by grind)
