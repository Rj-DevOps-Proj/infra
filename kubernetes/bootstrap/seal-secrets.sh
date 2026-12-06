#!/usr/bin/env bash
# Encrypts the secrets the platform needs into SealedSecrets that are safe to commit.
# Only the sealed-secrets controller in the target cluster can decrypt them, so dev and prod
# each have their own files (environments/<env>/secrets/).
#
# Usage: kubernetes/bootstrap/seal-secrets.sh <dev|prod>
#   Values are read from these variables, or asked for interactively (input hidden):
#     DISCORD_ALERTS_WEBHOOK   Discord webhook for Prometheus alerts   (e.g. #alerts channel)
#     DISCORD_DEPLOYS_WEBHOOK  Discord webhook for Argo CD deployments (e.g. #deployments channel)
#     GRAFANA_ADMIN_PASSWORD   prod only: Grafana admin password
#
# Requires: kubectl, kubeseal, and the sealed-secrets Application already Healthy in the cluster.
# Then: git add kubernetes/environments/<env>/secrets && git commit && git push
set -euo pipefail

ENV="${1:-}"
case "$ENV" in
  dev|prod) ;;
  *) echo "usage: $0 <dev|prod>" >&2; exit 1 ;;
esac

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="$ROOT/environments/$ENV/secrets"

for bin in kubectl kubeseal; do
  command -v "$bin" >/dev/null || { echo "missing required tool: $bin" >&2; exit 1; }
done

echo "Sealing for cluster context: $(kubectl config current-context)  (env: $ENV)"

ask() { # var-name prompt
  local name="$1" prompt="$2"
  if [[ -z "${!name:-}" ]]; then
    read -rsp "$prompt: " "$name"; echo
  fi
  [[ -n "${!name}" ]] || { echo "$name is empty" >&2; exit 1; }
}

ask DISCORD_ALERTS_WEBHOOK  "Discord webhook URL for alerts"
ask DISCORD_DEPLOYS_WEBHOOK "Discord webhook URL for Argo CD deployments"
if [[ "$ENV" == "prod" ]]; then
  ask GRAFANA_ADMIN_PASSWORD "Grafana admin password"
fi

# Plain values only ever live in a private temp dir that is removed on exit.
TMP="$(mktemp -d)"
chmod 700 "$TMP"
trap 'rm -rf "$TMP"' EXIT

seal() { # namespace secret-name key=value...
  local ns="$1" name="$2"; shift 2
  local args=() kv key
  for kv in "$@"; do
    key="${kv%%=*}"
    printf '%s' "${kv#*=}" > "$TMP/$key"
    args+=("--from-file=$key=$TMP/$key")
  done
  kubectl create secret generic "$name" --namespace "$ns" "${args[@]}" --dry-run=client -o yaml \
    | kubeseal --controller-name sealed-secrets-controller --controller-namespace kube-system --format yaml \
    > "$OUT/$name.yaml"
  rm -f "$TMP"/*
  echo "  wrote ${OUT#"$ROOT"/}/$name.yaml"
}

seal monitoring discord-alerts "webhook-url=$DISCORD_ALERTS_WEBHOOK"
seal argocd argocd-notifications-secret "discord-webhook-url=$DISCORD_DEPLOYS_WEBHOOK"
if [[ "$ENV" == "prod" ]]; then
  seal monitoring grafana-admin "admin-user=admin" "admin-password=$GRAFANA_ADMIN_PASSWORD"
fi

cat <<EOF

Done. Commit and push the sealed files; Argo CD (Application "secrets") applies them:
  git add kubernetes/environments/$ENV/secrets && git commit -m "Add $ENV sealed secrets" && git push

Back up the controller key, or these files cannot be decrypted after a cluster rebuild:
  kubectl -n kube-system get secret -l sealedsecrets.bitnami.com/sealed-secrets-key -o yaml > sealed-secrets-key.$ENV.yaml
  (store it somewhere safe, NOT in Git)
EOF
