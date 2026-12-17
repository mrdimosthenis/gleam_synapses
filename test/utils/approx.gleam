import gleam/float
import gleam/list
import gleeunit/should

const tolerance: Float = 0.000001

pub fn equal_float(actual: Float, expected: Float) -> Nil {
  should.be_true(float.absolute_value(actual -. expected) <=. tolerance)
}

pub fn equal_floats(actual: List(Float), expected: List(Float)) -> Nil {
  should.equal(list.length(actual), list.length(expected))
  list.zip(actual, expected)
  |> list.each(fn(pair) {
    let #(a, e) = pair
    equal_float(a, e)
  })
}
