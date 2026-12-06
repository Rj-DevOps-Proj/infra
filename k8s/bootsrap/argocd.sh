#!/usr/bin/env bash
# Installs Argo CD inside the Minikube cluster (namespace "argocd").
# Usage: ./k8s/bootsrap/argocd.sh
set -euo pipefail

ARGOCD_CHART_VERSION="10.20.4"   # Argo CD v3.6.4

# Add the official Argo Helm repository
helm repo add argo https://argoproj.github.io/argo-helm
helm repo update argo

# Install (or upgrade) Argo CD
#   dex.enabled=false        -> no SSO login, we use the built-in "admin" user
#   server.insecure=true     -> plain HTTP, fine for local port-forward
helm upgrade --install argocd argo/argo-cd \
  --version "$ARGOCD_CHART_VERSION" \
  --namespace argocd --create-namespace \
  --set dex.enabled=false \
  --set 'configs.params.server\.insecure=true' \
  --wait

echo
echo "Argo CD is installed. Pods:"
kubectl -n argocd get pods
