#!/usr/bin/env bash
# One-time bootstrap: installs Argo CD with Helm, then hands everything over to Git
# by applying the root Application (app-of-apps). Argo CD then manages itself too.
#
# Usage:   kubernetes/bootstrap/install-argocd.sh <dev|prod>
# Private repo only:  GIT_USERNAME=<user> GIT_TOKEN=<read-only token> kubernetes/bootstrap/install-argocd.sh dev
#
# Requires: kubectl (pointing at the target cluster), helm.
# The kubernetes/ folder must already be pushed to the branch Argo CD watches (main).
set -euo pipefail

ENV="${1:-}"
case "$ENV" in
  dev|prod) ;;
  *) echo "usage: $0 <dev|prod>" >&2; exit 1 ;;
esac

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

for bin in kubectl helm; do
  command -v "$bin" >/dev/null || { echo "missing required tool: $bin" >&2; exit 1; }
done

# Same chart version and repo URL as the self-managed Application, read from apps/values.yaml.
ARGO_VERSION="$(awk '/^  argocd:/{f=1} f && /^    version:/{print $2; exit}' "$ROOT/apps/values.yaml")"
REPO_URL="$(awk '/^repoURL:/{print $2; exit}' "$ROOT/apps/values.yaml")"

echo "Cluster context : $(kubectl config current-context)"
echo "Environment     : $ENV"
echo "Argo CD chart   : argo-cd $ARGO_VERSION"
echo "Git repository  : $REPO_URL"
read -rp "Install Argo CD on this cluster? [y/N] " answer
[[ "$answer" == "y" || "$answer" == "Y" ]] || { echo "aborted"; exit 1; }

helm repo add argo https://argoproj.github.io/argo-helm >/dev/null 2>&1 || true
helm repo update argo >/dev/null

helm upgrade --install argocd argo/argo-cd \
  --version "$ARGO_VERSION" \
  --namespace argocd --create-namespace \
  -f "$ROOT/platform/argo-cd/values.yaml" \
  -f "$ROOT/environments/$ENV/platform/argo-cd.yaml" \
  --wait --timeout 10m

if [[ -n "${GIT_TOKEN:-}" ]]; then
  echo "Registering private repository credentials..."
  kubectl -n argocd create secret generic repo-infra \
    --from-literal=type=git \
    --from-literal=url="$REPO_URL" \
    --from-literal=username="${GIT_USERNAME:-git}" \
    --from-file=password=<(printf '%s' "$GIT_TOKEN") \
    --dry-run=client -o yaml \
  | kubectl label --local -f - argocd.argoproj.io/secret-type=repository -o yaml \
  | kubectl apply -f -
fi

kubectl apply -f "$ROOT/argocd/root-$ENV.yaml"

cat <<EOF

Argo CD is installed and the root Application is applied.
From now on, change the cluster through Git only (do not run helm upgrade on argocd again).

Admin password:
  kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d; echo

UI (dev):
  kubectl -n argocd port-forward svc/argocd-server 8080:80   ->  http://localhost:8080  (user: admin)

Next: once the sealed-secrets Application is Healthy, create the Discord secrets:
  kubernetes/bootstrap/seal-secrets.sh $ENV
EOF
