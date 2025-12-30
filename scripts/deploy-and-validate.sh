#!/bin/bash
set -e

echo "☸️ Starting K3s cluster..."
curl -sfL https://get.k3s.io | sh -
export KUBECONFIG=/etc/rancher/k3s/k3s.yaml

echo "🛡️ Installing OPA Gatekeeper..."
kubectl apply -f https://raw.githubusercontent.com/open-policy-agent/gatekeeper/master/deploy/gatekeeper.yaml
sleep 30

echo "📜 Applying Gatekeeper policies..."
kubectl apply -f k8s/constraints/

echo "🚀 Attempting deployment (should be blocked by policy)..."
if kubectl apply -f k8s/deployment.yaml; then
  echo "❌ ERROR: Deployment succeeded but should have been blocked!"
  exit 1
else
  echo "✅ SUCCESS: Gatekeeper correctly rejected non-compliant Pod."
fi
