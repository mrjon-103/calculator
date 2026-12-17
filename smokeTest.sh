#!/bin/bash

set -e
cd -- "$(dirname -- "$0")"

echo "========== Dockerfile Test =========="
echo "=== Creating Dockerfile ==="

podman build -t eam:latest .

echo "=== Testing with normal results ==="
podman run -v "$PWD/data/normal.csv:/app/input.csv:ro" --name normalDocker eam:latest

podman cp  normalDocker:/app/output.csv $PWD/data/docker-log/normal-result.csv

echo "=== Testing with mixed results ==="
podman run -v "$PWD/data/mixed.csv:/app/input.csv:ro" --name mixedDocker eam:latest

podman cp mixedDocker:/app/output.csv $PWD/data/docker-log/mixed-result.csv

echo "=== Dockerfile ran, confirm correct tests ==="

podman rm mixedDocker
podman rm normalDocker

podman rmi eam:latest