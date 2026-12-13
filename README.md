Advent of Code 2026 solutions (slightly late)

# Instructions

Assuming:
- you can run OCaml
- you have `core`, `core_unix`, `ppx_jane` in your `opam` switch env

Set up inputs:
- create a top-level directory called `inputs`
- place each day's input in this directory as text files called `dayN.txt`
  where `N` represents a number in the range [1,12]

You can then run the program for day 1 part 1 from the project root like:
```
dune exec ./main.exe -- -day 1 -part 1
```
