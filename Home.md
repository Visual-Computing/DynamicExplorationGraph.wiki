The Dynamic Exploration Graph (DEG) algorithm is a graphbased approximate nearest neighbor search technique.
It offers performance comparable to HNSW while providing the added benefits of dynamic graph modification and robust exploration capabilities.

![Plot visualizing the performance of different Search Methods](https://github.com/Visual-Computing/DynamicExplorationGraph/blob/5a9e1274876539ffdbaedf916e8c077e0dec7798/figures/anns_qps_vs_recall.jpg)

# Python Installation
## Via pip
Install from [pypi](https://pypi.org/project/deglib/).
```sh
pip install deglib
```

## From Source
```sh
# get the source
git clone https://github.com/Visual-Computing/DynamicExplorationGraph.git
cd DynamicExplorationGraph/python/

# create venv
python -m venv venv && . venv/bin/activate

# install build dependencies
pip install setuptools>=77.0 pybind11 build
python setup.py copy_build_files  # copy c++ library to ./lib/

# install
pip install .
```

# Basic Usage
```python
import numpy as np
import deglib

samples, dims = 10_000, 256

# build index
data = np.random.random((samples, dims)).astype(np.float32)
index = deglib.builder.build_from_data(data)

# search query
query = np.random.random(dims).astype(np.float32)
result_indices, dists = index.search(query, eps=0.1, k=16)

print(result_indices)  # data[result_indices] will show the 16 closest datapoints to "query"
print(dists)           # numpy array with 16 distances to the results
```

# Content of this Documentation
- Building Graphs
- Search Parameters
- ...