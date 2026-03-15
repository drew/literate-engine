#!/bin/sh
set -e

IMAGE="ghcr.io/drew/literate-engine"
TAG="${1:-latest}"

if [ -z "$GITHUB_TOKEN" ]; then
  echo "Error: GITHUB_TOKEN environment variable is not set." >&2
  echo "Create a Personal Access Token with write:packages scope and export it:" >&2
  echo "  export GITHUB_TOKEN=\"ghp_...\"" >&2
  exit 1
fi

echo "Building ${IMAGE}:${TAG}..."
docker build -t "${IMAGE}:${TAG}" .

echo "Logging in to ghcr.io..."
echo "$GITHUB_TOKEN" | docker login ghcr.io -u drew --password-stdin

echo "Pushing ${IMAGE}:${TAG}..."
docker push "${IMAGE}:${TAG}"

echo "Done. Published ${IMAGE}:${TAG}"
