#!/usr/bin/env bash
# Installs the tools needed to deploy on Minikube: helm and kubeseal.
# Usage: ./k8s/bootsrap/install-tools.sh
set -euo pipefail

KUBESEAL_VERSION="0.41.2"

# --- helm ---
if command -v helm >/dev/null; then
  echo "helm already installed"
else
  echo "Installing helm..."
  HELM_VERSION=$(curl -fsSL https://get.helm.sh/helm-latest-version)
  curl -fsSL "https://get.helm.sh/helm-${HELM_VERSION}-linux-amd64.tar.gz" | tar -xz -C /tmp
  sudo mv /tmp/linux-amd64/helm /usr/local/bin/helm
  rm -rf /tmp/linux-amd64
fi

# --- kubeseal ---
if command -v kubeseal >/dev/null; then
  echo "kubeseal already installed"
else
  echo "Installing kubeseal..."
  curl -fsSL "https://github.com/bitnami/sealed-secrets/releases/download/v${KUBESEAL_VERSION}/kubeseal-${KUBESEAL_VERSION}-linux-amd64.tar.gz" \
    | tar -xz -C /tmp kubeseal
  sudo mv /tmp/kubeseal /usr/local/bin/kubeseal
fi

# --- check ---
echo
helm version --short
kubeseal --version
