import gleam/dynamic/decode
import gleam/json.{type Json}
import gleam/list
import gleam_synapses/model/net_elems/layer/layer.{type Layer}
import gleam_synapses/model/net_elems/neuron/neuron_serialized.{
  type NeuronSerialized,
}
import gleam_zlists as zlist

pub type LayerSerialized =
  List(NeuronSerialized)

pub fn serialized(layer: Layer) -> LayerSerialized {
  layer
  |> zlist.map(neuron_serialized.serialized)
  |> zlist.to_list
}

pub fn deserialized(layer_serialized: LayerSerialized) -> Layer {
  layer_serialized
  |> list.map(neuron_serialized.deserialized)
  |> zlist.of_list
}

pub fn json_encoded(layer_serialized: LayerSerialized) -> Json {
  json.array(layer_serialized, neuron_serialized.json_encoded)
}

pub fn json_decoder() -> decode.Decoder(LayerSerialized) {
  decode.list(neuron_serialized.json_decoder())
}
