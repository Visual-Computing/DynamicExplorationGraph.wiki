# Graphs

The SearchGraph class defines an abstract interface for all graph classes.

### *class* deglib.graph.SearchGraph(graph_cpp: SearchGraph)

Bases: `ABC`

#### *abstractmethod* explore(entry_vertex_index: int, k: int, include_entry: bool, max_distance_computation_count: int) → ResultSet

An exploration for similar element, limited by max_distance_computation_count

* **Parameters:**
  * **entry_vertex_index** – The start point for which similar feature vectors should be searched
  * **k** – The number of similar feature vectors to return
  * **include_entry** – If True, the entry vertex is included in the result set.
  * **max_distance_computation_count** – Limit the number of distance calculations. If set to 0 this is ignored.

#### *abstractmethod* get_edges_per_vertex() → int

* **Returns:**
  the number of edges of each vertex

#### get_entry_vertex_indices() → List[int]

Creates a list of internal indices that can be used as starting point for an anns search.

#### *abstractmethod* get_external_label(internal_index: int) → int

Translates external labels to internal index

* **Parameters:**
  **internal_index** – The internal index to translate
* **Returns:**
  The external label

#### *abstractmethod* get_feature_space() → SpaceInterface

* **Returns:**
  the feature space

#### get_feature_vector(index: int, copy: bool = False) → ndarray

Get the feature vector of the given internal index.

* **Parameters:**
  * **index** – The internal index to get the feature vector of
  * **copy** – If True the returned feature vector is a copy, otherwise a reference to the graph data is returned.
* **Returns:**
  The feature vector of the given index

#### *abstractmethod* get_internal_index(external_label: int) → int

Translates internal index to external label

* **Parameters:**
  **external_label** – The external label to translate
* **Returns:**
  The internal index

#### *abstractmethod* get_neighbor_indices(internal_index: int, copy: bool = False) → ndarray

Get the indices (internal index) of the given vertex.

* **Parameters:**
  * **internal_index** – The internal index to get the neighbors of
  * **copy** – If True the returned neighbor indices are a copy, otherwise they reference internal graph data.
* **Returns:**
  The internal index

#### *abstractmethod* has_edge(internal_index: int, neighbor_index: int) → bool

* **Returns:**
  whether the vertex at internal_index has an edge to the vertex at neighbor_index.

#### *abstractmethod* has_path(entry_vertex_indices: List[int], to_vertex: int, eps: float, k: int) → List[ObjectDistance]

Returns a path from one of the entry vertex indices to the given to_vertex.

* **Parameters:**
  * **entry_vertex_indices** – List of start vertices
  * **to_vertex** – The vertex to find a path to
  * **eps** – Controls how many nodes are checked during search. Lower eps values like 0.001 are faster but less
    accurate. Higher eps values like 0.1 are slower but more accurate. Should always be greater 0.
  * **k** – TODO

#### *abstractmethod* has_vertex(external_label: int) → bool

* **Returns:**
  whether the given external label is present in the graph.

#### search(query: ndarray, eps: float, k: int, filter_labels: None | ndarray | Filter = None, max_distance_computation_count: int = 0, entry_vertex_indices: List[int] | None = None, threads: int = 1, thread_batch_size: int = 0) → Tuple[ndarray, ndarray]

Approximate nearest neighbor search based on yahoo’s range search algorithm for graphs.

Eps greater 0 extends the search range and takes additional graph vertices into account.

It is possible to limit the amount of work by specifying a maximal number of distances to be calculated.
For lower numbers it is recommended to set eps to 0 since its very unlikely the method can make use of the
extended the search range.

* **Parameters:**
  * **query** – A feature vector for which similar feature vectors should searched.
  * **eps** – Controls how many nodes are checked during search. Lower eps values like 0.001 are faster but less
    accurate. Higher eps values like 0.1 are slower but more accurate. Should always be greater 0.
  * **k** – The number of results that will be returned. If k is smaller than the number of vertices in the graph,
    k is set to the number of vertices in the graph.
  * **filter_labels** – A numpy array with dtype int32, that contains all labels that can be returned or an object
    of type Filter, that limits the possible results to a given set.
    All other labels will not be included in the result set.
  * **max_distance_computation_count** – Limit the number of distance calculations. If set to 0 this is ignored.
  * **entry_vertex_indices** – Start point for exploratory search. If None, a reasonable default is used.
  * **threads** – The number of threads to use for parallel processing. It should not excel the number of queries.
    If set to 0, the minimum of the number of cores of this machine and the number of queries is
    used.
  * **thread_batch_size** – If threads != 1, the number of queries to search in the same thread.
* **Returns:**
  A tuple containing (indices, distances) where indices is a numpy-array of shape [n_queries, k]
  containing the indices to the closest found neighbors to the queries.
  Distances is a numpy-array of shape [n_queries, k] containing the distances to the closest found
  neighbors.

#### *abstractmethod* size() → int

* **Returns:**
  the number of vertices in the graph

#### *abstractmethod* to_cpp()

### *class* deglib.graph.ReadOnlyGraph(graph_cpp: ReadOnlyGraph)

Bases: [`SearchGraph`](#deglib.graph.SearchGraph)

#### explore(entry_vertex_index: int, k: int, include_entry: bool, max_distance_computation_count: int) → ResultSet

An exploration for similar element, limited by max_distance_computation_count

* **Parameters:**
  * **entry_vertex_index** – The start point for which similar feature vectors should be searched
  * **k** – The number of similar feature vectors to return
  * **include_entry** – If True, the entry vertex is included in the result set.
  * **max_distance_computation_count** – Limit the number of distance calculations. If set to 0 this is ignored.

#### *classmethod* from_graph(input_graph: [SearchGraph](#deglib.graph.SearchGraph), max_vertex_count: int = -1, feature_space: FloatSpace | None = None, edges_per_vertex: int = -1) → [ReadOnlyGraph](#deglib.graph.ReadOnlyGraph)

Create a read only graph from the given graph by only keeping information that is useful for searching.

* **Parameters:**
  * **input_graph** – The graph to build from
  * **max_vertex_count** – If given the new size of the returned graph, otherwise will be taken from input graph
  * **feature_space** – If given the feature space for the graph, otherwise the same as the feature space of the
    input graph
  * **edges_per_vertex** – The number of edges for the new graph. Should not be smaller than the edges of the
    input graph

#### get_edges_per_vertex() → int

* **Returns:**
  the number of edges of each vertex

#### get_entry_vertex_indices() → List[int]

Creates a list of internal indices that can be used as starting point for an anns search.

#### get_external_label(internal_index: int) → int

Translates external labels to internal index

* **Parameters:**
  **internal_index** – The internal index to translate
* **Returns:**
  The external label

#### get_feature_space() → FloatSpace

* **Returns:**
  the feature space

#### get_internal_index(external_label: int) → int

Translates internal index to external label

* **Parameters:**
  **external_label** – The external label to translate
* **Returns:**
  The internal index

#### get_neighbor_indices(internal_index: int, copy: bool = False) → ndarray

Get the neighbor indices (internal index) of the given vertex.

* **Parameters:**
  * **internal_index** – The internal index to get the neighbors of
  * **copy** – If True the returned neighbor indices are a copy, otherwise they reference internal graph data.

#### has_edge(internal_index: int, neighbor_index: int) → bool

* **Returns:**
  whether the vertex at internal_index has an edge to the vertex at neighbor_index.

#### has_path(entry_vertex_indices: List[int], to_vertex: int, eps: float, k: int) → List[ObjectDistance]

Returns a path from one of the entry vertex indices to the given to_vertex.

* **Parameters:**
  * **entry_vertex_indices** – List of start vertices
  * **to_vertex** – The vertex to find a path to
  * **eps** – Controls how many nodes are checked during search. Lower eps values like 0.001 are faster but less
    accurate. Higher eps values like 0.1 are slower but more accurate. Should always be greater 0.
  * **k** – TODO

#### has_vertex(external_label: int) → bool

* **Returns:**
  whether the given external label is present in the graph.

#### size() → int

* **Returns:**
  the number of vertices in the graph

#### to_cpp() → ReadOnlyGraph

### *class* deglib.graph.MutableGraph(graph_cpp: SearchGraph)

Bases: [`SearchGraph`](#deglib.graph.SearchGraph), `ABC`

#### *abstractmethod* add_vertex(external_label: int, feature_vector: ndarray) → int

Add a new vertex. The neighbor indices will be prefilled with a self-loop, the weights will be 0.

* **Parameters:**
  * **external_label** – The label for the new vertex
  * **feature_vector** – The feature vector to add. This numpy array should be c-contiguous, otherwise it has to
    be reallocated.
* **Returns:**
  the internal index of the new vertex

#### *abstractmethod* change_edge(internal_index: int, from_neighbor_index: int, to_neighbor_index: int, to_neighbor_weight: float) → bool

Swap a neighbor with another neighbor and its weight.

* **Parameters:**
  * **internal_index** – vertex index which neighbors should be changed
  * **from_neighbor_index** – neighbor index to remove
  * **to_neighbor_index** – neighbor index to add
  * **to_neighbor_weight** – weight of the neighbor to add
* **Returns:**
  True if the from_neighbor_index was found and changed

#### *abstractmethod* change_edges(internal_index: int, neighbor_indices: ndarray, neighbor_weights: ndarray)

Change all edges of a vertex.
The neighbor indices/weights and feature vectors will be copied.
The neighbor array need to have enough neighbors to match the edge-per-vertex count of the graph.
The indices in the neighbor_indices array must be sorted.

* **Parameters:**
  * **internal_index** – The index of the vertex for which edges should change
  * **neighbor_indices** – These neighbors will be set as the new neighbors of the specified vertex
  * **neighbor_weights** – These weights will be set as the new weights for the neighbors.

#### *abstractmethod* get_edge_weight(from_neighbor_index: int, to_neighbor_index: int) → float

Get the weight from vertex to another vertex. If start vertex is not a neighbor of end vertex, -1.0 is returned.

* **Parameters:**
  * **from_neighbor_index** – Internal index of the start vertex
  * **to_neighbor_index** – Internal index of the target vertex
* **Returns:**
  If present the weight between start and target vertex, -1.0 otherwise

#### *abstractmethod* get_neighbor_weights(internal_index: int, copy: bool = False) → ndarray

Get weights for each neighbor of the vertex defined by the given index.

* **Parameters:**
  * **internal_index** – The index that specifies the vertex
  * **copy** – If True the returned neighbor weights are copied, otherwise they reference internal graph data.
* **Returns:**
  The weights of the neighbors

#### remove_non_mrng_edges()

Remove all edges which are not MRNG conform.

#### *abstractmethod* remove_vertex(external_label: int)

Remove an existing vertex.

* **Parameters:**
  **external_label** – The external label of the vertex that should be removed.

#### *abstractmethod* save_graph(path: str | Path) → bool

Save graph to specified file. Creates necessary directories.

* **Parameters:**
  **path** – The path where to save the file.

#### *abstractmethod* to_cpp()

### *class* deglib.graph.SizeBoundedGraph(max_vertex_count: int, edges_per_vertex: int, feature_space: FloatSpace, graph_cpp: SizeBoundedGraph | None = None)

Bases: [`MutableGraph`](#deglib.graph.MutableGraph)

#### add_vertex(external_label: int, feature_vector: ndarray) → int

Add a new vertex. The neighbor indices will be prefilled with a self-loop, the weights will be 0.

* **Parameters:**
  * **external_label** – The label for the new vertex
  * **feature_vector** – The feature vector to add. This numpy array should be c-contiguous, otherwise it has to
    be reallocated.
* **Returns:**
  the internal index of the new vertex

#### change_edge(internal_index: int, from_neighbor_index: int, to_neighbor_index: int, to_neighbor_weight: float) → bool

Swap a neighbor with another neighbor and its weight.

* **Parameters:**
  * **internal_index** – vertex index which neighbors should be changed
  * **from_neighbor_index** – neighbor index to remove
  * **to_neighbor_index** – neighbor index to add
  * **to_neighbor_weight** – weight of the neighbor to add
* **Returns:**
  True if the from_neighbor_index was found and changed

#### change_edges(internal_index: int, neighbor_indices: ndarray, neighbor_weights: ndarray)

Change all edges of a vertex.
The neighbor indices/weights and feature vectors will be copied.
The neighbor array need to have enough neighbors to match the edge-per-vertex count of the graph.
The indices in the neighbor_indices array must be sorted.

* **Parameters:**
  * **internal_index** – The index of the vertex for which edges should change
  * **neighbor_indices** – These neighbors will be set as the new neighbors of the specified vertex
  * **neighbor_weights** – These weights will be set as the new weights for the neighbors.

#### *static* create_empty(capacity: int, dims: int, edges_per_vertex: int = 32, metric: Metric = Metric.L2)

Create an empty SizeBoundedGraph.

* **Parameters:**
  * **capacity** – The maximal number of vertices of this graph.
  * **dims** – The number of dimensions of each feature vector
  * **edges_per_vertex** – Number of neighbors for each vertex. Defaults to 32.
  * **metric** – The metric to measure distances between features. Defaults to L2-Metric.

#### explore(entry_vertex_index: int, k: int, include_entry: bool, max_distance_computation_count: int) → ResultSet

An exploration for similar element, limited by max_distance_computation_count

* **Parameters:**
  * **entry_vertex_index** – The start point for which similar feature vectors should be searched
  * **k** – The number of similar feature vectors to return
  * **include_entry** – If True, the entry vertex is included in the result set.
  * **max_distance_computation_count** – Limit the number of distance calculations. If set to 0 this is ignored.

#### get_edge_weight(from_neighbor_index: int, to_neighbor_index: int) → float

Get the weight from vertex to another vertex. If start vertex is not a neighbor of end vertex, -1.0 is returned.

* **Parameters:**
  * **from_neighbor_index** – Internal index of the start vertex
  * **to_neighbor_index** – Internal index of the target vertex
* **Returns:**
  If present the weight between start and target vertex, -1.0 otherwise

#### get_edges_per_vertex() → int

* **Returns:**
  the number of edges of each vertex

#### get_entry_vertex_indices() → List[int]

Creates a list of internal indices that can be used as starting point for an anns search.

#### get_external_label(internal_index: int) → int

Translates external labels to internal index

* **Parameters:**
  **internal_index** – The internal index to translate
* **Returns:**
  The external label

#### get_feature_space() → FloatSpace

* **Returns:**
  the feature space

#### get_internal_index(external_label: int) → int

Translates internal index to external label

* **Parameters:**
  **external_label** – The external label to translate
* **Returns:**
  The internal index

#### get_neighbor_indices(internal_index: int, copy: bool = False) → ndarray

Get the indices (internal index) of the given vertex.

* **Parameters:**
  * **internal_index** – The internal index to get the neighbors of
  * **copy** – If True the returned neighbor indices are a copy, otherwise they reference internal graph data.
* **Returns:**
  The internal index

#### get_neighbor_weights(internal_index: int, copy: bool = False) → ndarray

Get weights for each neighbor of the vertex defined by the given index.

* **Parameters:**
  * **internal_index** – The index that specifies the vertex
  * **copy** – If True the returned neighbor weights are copied, otherwise they reference internal graph data.
* **Returns:**
  The weights of the neighbors

#### has_edge(internal_index: int, neighbor_index: int) → bool

* **Returns:**
  whether the vertex at internal_index has an edge to the vertex at neighbor_index.

#### has_path(entry_vertex_indices: List[int], to_vertex: int, eps: float, k: int) → List[ObjectDistance]

Returns a path from one of the entry vertex indices to the given to_vertex.

* **Parameters:**
  * **entry_vertex_indices** – List of start vertices
  * **to_vertex** – The vertex to find a path to
  * **eps** – Controls how many nodes are checked during search. Lower eps values like 0.001 are faster but less
    accurate. Higher eps values like 0.1 are slower but more accurate. Should always be greater 0.
  * **k** – TODO

#### has_vertex(external_label: int) → bool

* **Returns:**
  whether the given external label is present in the graph.

#### remove_vertex(external_label: int)

Remove an existing vertex.

* **Parameters:**
  **external_label** – The external label of the vertex that should be removed.

#### save_graph(path: Path | str)

Save graph to specified file. Creates necessary directories.

* **Parameters:**
  **path** – The path where to save the file.

#### size() → int

* **Returns:**
  the number of vertices in the graph

#### to_cpp() → SizeBoundedGraph

### deglib.graph.load_readonly_graph(path: Path | str) → [ReadOnlyGraph](#deglib.graph.ReadOnlyGraph)

Read a saved ReadOnlyGraph from given file. The file can be created by calling SizeBoundedGraph.save_graph().

* **Parameters:**
  **path** – The path where to look for the file
* **Raises:**
  **FileNotFoundError** – If the given file does not exist
