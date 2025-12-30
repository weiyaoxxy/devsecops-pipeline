#!/bin/bash
set -e

echo "🔍 Running SAST (gitleaks)..."
docker run --rm -v "$(pwd):/code" zricethezav/gitleaks:latest detect --source /code --verbose

echo "📦 Building Docker image..."
docker build -t vulnerable-app:"${GITHUB_SHA:-local}" ./app

echo "🛡️ Scanning image with Trivy..."
docker run --rm -v /var/run/docker.sock:/var/run/docker.sock \
  aquasec/trivy image --exit-code 1 --severity HIGH,CRITICAL vulnerable-app:"${GITHUB_SHA:-local}"

echo "📋 Linting Kubernetes manifests..."
docker run --rm -v "$(pwd):/src" quay.io/stackrox/kube-linter lint /src/k8s/
