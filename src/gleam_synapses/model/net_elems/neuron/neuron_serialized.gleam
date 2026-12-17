import gleam/dynamic/decode
import gleam/json.{type Json}
import gleam_synapses/model/net_elems/activation/activation_serialized.{
  type ActivationSerialized,
}
import gleam_synapses/model/net_elems/neuron/neuron.{type Neuron}
import gleam_zlists as zlist

pub type NeuronSerialized {
  NeuronSerialized(activation_f: ActivationSerialized, weights: List(Float))
}

pub fn serialized(neuron: neuron.Neuron) -> NeuronSerialized {
  NeuronSerialized(
    activation_serialized.serialized(neuron.activation_f),
    zlist.to_list(neuron.weights),
  )
}

pub fn deserialized(neuron_serialized: NeuronSerialized) -> Neuron {
  neuron.Neuron(
    activation_serialized.deserialized(neuron_serialized.activation_f),
    zlist.of_list(neuron_serialized.weights),
  )
}

pub fn json_encoded(neuron_serialized: NeuronSerialized) -> Json {
  json.object([
    #(
      "activationF",
      activation_serialized.json_encoded(neuron_serialized.activation_f),
    ),
    #("weights", json.array(neuron_serialized.weights, json.float)),
  ])
}

pub fn json_decoder() -> decode.Decoder(NeuronSerialized) {
  use activation_f <- decode.field(
    "activationF",
    activation_serialized.json_decoder(),
  )
  use weights <- decode.field("weights", decode.list(decode.float))
  decode.success(NeuronSerialized(activation_f, weights))
}
