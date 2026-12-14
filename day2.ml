open! Core

let solution () =
  let filename = "inputs/day2.txt" in
  let score chr =
    match chr with
    | 'r' -> Some 0
    | 'o' -> Some 1
    | 'y' -> Some 2
    | 'g' -> Some 3
    | 'b' -> Some 4
    | 'v' -> Some 5
    | _ -> None
  in
  let _, total_score =
    In_channel.read_all filename
    |> String.fold ~init:(0, 0)
         ~f:(fun (previous, total) chr ->
           match score chr with
           | None ->
               (* last char *)
               (0, total)
           | Some score when score > previous ->
               (score, total + score - previous)
           | Some score ->
               (score, total + 6 + score - previous))
  in
  Int.to_string total_score |> print_endline

let run part =
  match part with `One -> solution () | `Two -> ()
