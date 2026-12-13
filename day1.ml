open! Core

let solution ~compare =
  In_channel.read_lines "inputs/day1.txt"
  |> List.fold ~init:String.Map.empty ~f:(fun counter num ->
      Map.update counter num ~f:(function
        | None -> 1
        | Some x -> x + 1))
  |> Map.to_alist |> List.sort ~compare
  |> function
  | (item1, _) :: (item2, _) :: (item3, _) :: _ ->
      Int.of_string item1 * Int.of_string item2
      * Int.of_string item3
      |> Int.to_string |> print_endline
  | inputs ->
      raise_s
        [%message
          "weird state with < 3 inputs"
            (inputs : (string * int) list)]

let run part =
  match part with
  | `One ->
      let compare (_, count1) (_, count2) =
        Int.compare count2 count1
      in
      solution ~compare
  | `Two ->
      let compare (_, count1) (_, count2) =
        Int.compare count1 count2
      in
      solution ~compare
