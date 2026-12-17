#!/bin/bash

set -e
cd -- "$(dirname -- "$0")"

echo "========== Dockerfile Test =========="
echo "=== Creating Dockerfile ==="

podman build -t eam:0.3.0 .

echo "=== Testing with normal results ==="
podman run --rm -v "$PWD/data/normal.csv:/app/input.csv:ro" eam:0.3.0

echo "=== Testing with mixed results ==="
podman run --rm -v "$PWD/data/mixed.csv:/app/input.csv:ro" eam:0.3.0

echo "=== Dockerfile ran, confirm correct tests ==="
