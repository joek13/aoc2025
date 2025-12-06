import Lake
open Lake DSL

package «aoc» where
  -- add package configuration options here

lean_lib «Common» where
  -- add library configuration options here

@[default_target]
lean_exe «day1» where
  root := `Day1
  -- Enables the use of the Lean interpreter by the executable (e.g.,
  -- `runFrontend`) at the expense of increased binary size on Linux.
  -- Remove this line if you do not need such functionality.
  supportInterpreter := true
