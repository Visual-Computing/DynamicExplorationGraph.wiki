# Overview Graphs

The following graph classes are defined:

* SearchGraph: An abstract interface for all graph classes.
* MutableGraph: An abstract base class, that can change by adding/removing vertices.
* SizeBoundedGraph: An implementation of the MutableGraph-class.
* ReadOnlyGraph: Once a MutableGraph is built, you can instantiate a ReadOnlyGraph from it.

# Graph classes:

* [SearchGraph](search_graph.md)
  * [`SearchGraph`](search_graph.md#deglib.graph.SearchGraph)
* [MutableGraph](mutable_graph.md)
  * [`MutableGraph`](mutable_graph.md#deglib.graph.MutableGraph)
* [ReadOnlyGraph](read_only_graph.md)
  * [`ReadOnlyGraph`](read_only_graph.md#deglib.graph.ReadOnlyGraph)
  * [`load_readonly_graph()`](read_only_graph.md#deglib.graph.load_readonly_graph)
* [SizeBoundedGraph](size_bounded_graph.md)
  * [`SizeBoundedGraph`](size_bounded_graph.md#deglib.graph.SizeBoundedGraph)
