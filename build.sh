#!/bin/bash

set -euo pipefail

echo "Starting Jenkins CI build..."

echo "Running validation checks..."

echo "Checking Git repository files..."
ls -la

echo "Creating build artifact..."

echo "This build was triggered by a GitHub code change!"

echo "changes made here are not necessary"

echo "new changes made"

echo "i dont get again oh"

mkdir -p dist

echo "Build completed successfully!" > dist/build-result.txt

echo "Build finished!"
