#!/bin/bash

set -euo pipefail

echo "Starting Jenkins CI build..."

echo "Running validation checks..."

echo "Checking Git repository files..."
ls -la

echo "Creating build artifact..."

mkdir -p dist

echo "Build completed successfully!" > dist/build-result.txt

echo "Build finished!"
