open! Core

let days = Int.Map.of_alist_exn [ (1, Day1.run) ]
let find_day day = Map.find_exn days day ()

let command =
  Command.basic ~summary:"Compute solution for a given Advent of Code day"
    (let%map_open.Command () = return ()
     and day = flag "-day" (required int) ~doc:"INT day to compute" in
     fun () ->
       print_endline [%string "Solution for day %{day#Int}"];
       find_day day)

let () = Command_unix.run command
