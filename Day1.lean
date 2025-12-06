import Common

open Common

inductive Direction
| Left
| Right

def Direction.fromString? (s : String) : Option Direction :=
  match s with
  | "L" => .some .Left
  | "R" => .some .Right
  | _ => .none

structure Action where
  mk ::
  dir : Direction
  amt : Nat

def Action.fromString? (s : String) : Option Action := do
  let dir <- Direction.fromString? (s.take 1)
  let amt <- (s.drop 1).toNat?
  return Action.mk dir amt

def act (i : Int) (a : Action) : Int :=
  match a.dir with
  | .Left => (i - a.amt) % 100
  | .Right => (i + a.amt) % 100

def clicks (state : Int × Nat) (a : Action) : Int × Nat :=
  let (position, clicks) := state
  let fullRotations := a.amt / 100
  let remaining := a.amt % 100
  let position' := match a.dir with
    | .Left => position - remaining
    | .Right => position + remaining
  let clicks' := clicks + fullRotations +
    if (position > 0 && position' <= 0) || position' > 99 then 1 else 0
  (position' % 100, clicks')

def main : IO Unit := do
  let lines <- Common.readLines
  let actions := lines.map Action.fromString?
  let actions' := actions.reduceOption

  -- part 1
  let seq := actions'.scanl act 50
  IO.println (seq.count 0)

  -- part 2
  let (_, clicks) := actions'.foldl clicks (50, 0)
  IO.println clicks
