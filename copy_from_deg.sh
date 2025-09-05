#!/bin/bash

cp -r ../DynamicExplorationGraph/python/docs/_build/markdown/ .
mv markdown/index.md Home.md
rm -r api/ tutorials/
mv markdown/api/ markdown/tutorials/ .
