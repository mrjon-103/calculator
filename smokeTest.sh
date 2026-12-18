#!/bin/bash

set -e
cd -- "$(dirname -- "$0")"

echo "========== Dockerfile Test =========="
echo "=== Creating Dockerfile ==="

podman build -t eam:latest .

echo "=== Testing with normal results ==="
podman run -v "$PWD/data/normal.csv:/app/input.csv:ro" --name normalDocker eam:latest



podman cp  normalDocker:/app/output.csv $PWD/data/docker-log/normal-result.csv

diff --ignore-all-space $PWD/data/docker-log/normal-result.csv $PWD/data/normal.expected.csv

if [ "$?" = "1" ];
then
    echo "normal smoke test not passed"
    exit 1
fi

echo "=== Testing with mixed results ==="
podman run -v "$PWD/data/mixed.csv:/app/input.csv:ro" --name mixedDocker eam:latest

podman cp mixedDocker:/app/output.csv $PWD/data/docker-log/mixed-result.csv

diff --ignore-all-space $PWD/data/docker-log/mixed-result.csv $PWD/data/mixed.expected.csv

if [ "$?" = "1" ];
then
    echo "mixed smoke test not passed"
    exit 1
fi

echo "=== Dockerfile ran, confirm correct tests ==="

podman rm mixedDocker
podman rm normalDocker

podman rmi eam:latest

exit 0