open! Core

let days = Int.Map.of_alist_exn [ (1, Day1.run) ]
let find_day ~day ~part = Map.find_exn days day part

let command =
  Command.basic ~summary:"Compute solution for a given Advent of Code day"
    (let%map_open.Command () = return ()
     and day = flag "-day" (required int) ~doc:"INT day to compute"
     and part =
       flag "-part" (required int) ~doc:"INT part to compute (1 or 2)"
     in
     let part =
       match part with
       | 1 -> `One
       | 2 -> `Two
       | invalid -> raise_s [%message "invalid input" (invalid : int)]
     in
     fun () -> find_day ~day ~part)

let () = Command_unix.run command
