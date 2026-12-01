import gleam/dict
import gleam/int
import gleam/list
import gleam/set
import input

pub fn main() -> Int {
echo first()
echo second()
}

fn first() -> Int{
    let input = input.get_inputs()
  let #(dict, _) =
    list.map_fold(input, dict.new(), fn(acc, key) {
      case dict.has_key(acc, key) {
        True -> {
          case dict.get(acc, key) {
            Ok(old_val) -> {
              let new_dict = dict.insert(acc, key, old_val + 1)
              #(new_dict, key)
            }
            Error(_) -> {
              let new_dict = dict.insert(acc, key, 1)
              #(new_dict, key)
            }
          }
        }
        False -> {
          let new_dict = dict.insert(acc, key, 1)
          #(new_dict, key)
        }
      }
    })
  echo dict.size(dict)
  let sorted_list =
    list.sort(dict.to_list(dict), fn(a, b) { int.compare(a.1, b.1) })
    |> list.reverse
  let assert [a, b, c, ..] = sorted_list
  a.0*b.0*c.0
}

fn second() -> Int{
      let input = input.get_inputs()
  let #(dict, _) =
    list.map_fold(input, dict.new(), fn(acc, key) {
      case dict.has_key(acc, key) {
        True -> {
          case dict.get(acc, key) {
            Ok(old_val) -> {
              let new_dict = dict.insert(acc, key, old_val + 1)
              #(new_dict, key)
            }
            Error(_) -> {
              let new_dict = dict.insert(acc, key, 1)
              #(new_dict, key)
            }
          }
        }
        False -> {
          let new_dict = dict.insert(acc, key, 1)
          #(new_dict, key)
        }
      }
    })
  echo dict.size(dict)
  let sorted_list =
    list.sort(dict.to_list(dict), fn(a, b) { int.compare(a.1, b.1) })

  let assert [a, b, c, ..] = sorted_list
  a.0*b.0*c.0
}

