import gleam/yielder
import gleam_synapses/stats
import utils/approx

pub fn root_mean_square_error_test() {
  [#([0.0, 0.0, 1.0], [0.0, 0.0, 1.0]), #([0.0, 0.0, 1.0], [0.0, 1.0, 1.0])]
  |> yielder.from_list
  |> stats.rmse
  |> approx.equal_float(0.7071067811865476)
}

pub fn accuracy_test() {
  [
    #([0.0, 0.0, 1.0], [0.0, 0.1, 0.9]),
    #([0.0, 1.0, 0.0], [0.8, 0.2, 0.0]),
    #([1.0, 0.0, 0.0], [0.7, 0.1, 0.2]),
    #([1.0, 0.0, 0.0], [0.3, 0.3, 0.4]),
    #([0.0, 0.0, 1.0], [0.2, 0.2, 0.6]),
  ]
  |> yielder.from_list
  |> stats.score
  |> approx.equal_float(0.6)
}
