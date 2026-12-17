import gleam/dynamic/decode
import gleam/function
import gleam/json.{type Json}
import gleam_synapses/model/encoding/attribute/attribute.{
  type Attribute, Continuous, Discrete,
}
import gleam_zlists as zlist

pub fn serialized(attr: Attribute) -> Json {
  case attr {
    Discrete(key, values) -> {
      let field =
        json.object([
          #("key", json.string(key)),
          #(
            "values",
            values
              |> zlist.to_list
              |> json.array(json.string),
          ),
        ])
      json.object([
        #("Case", json.string("SerializableDiscrete")),
        #("Fields", json.array([field], function.identity)),
      ])
    }
    Continuous(key, min, max) -> {
      let field =
        json.object([
          #("key", json.string(key)),
          #("min", json.float(min)),
          #("max", json.float(max)),
        ])
      json.object([
        #("Case", json.string("SerializableContinuous")),
        #("Fields", json.array([field], function.identity)),
      ])
    }
  }
}

fn discrete_field_decoder() -> decode.Decoder(Attribute) {
  use key <- decode.field("key", decode.string)
  use values <- decode.field("values", decode.list(decode.string))
  decode.success(Discrete(key, zlist.of_list(values)))
}

fn continuous_field_decoder() -> decode.Decoder(Attribute) {
  use key <- decode.field("key", decode.string)
  use min <- decode.field("min", decode.float)
  use max <- decode.field("max", decode.float)
  decode.success(Continuous(key, min, max))
}

fn attribute_field_decoder() -> decode.Decoder(Attribute) {
  decode.one_of(discrete_field_decoder(), [continuous_field_decoder()])
}

pub fn decoder() -> decode.Decoder(Attribute) {
  use case_val <- decode.field("Case", decode.string)
  use fields <- decode.field("Fields", decode.list(attribute_field_decoder()))
  case case_val, fields {
    "SerializableDiscrete", [discrete] -> decode.success(discrete)
    "SerializableContinuous", [continuous] -> decode.success(continuous)
    _, _ -> decode.failure(Continuous("", 0.0, 0.0), "Serializable attribute")
  }
}

pub fn realized(attr: Attribute) -> Attribute {
  case attr {
    Discrete(key, values) -> Discrete(key, zlist.realize(values))
    Continuous(_, _, _) -> attr
  }
}
