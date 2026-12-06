# prod secrets

SealedSecrets for prod. Generate them with:

    ./kubernetes/bootstrap/seal-secrets.sh prod

Only encrypted SealedSecret files go here. Plain `Secret` manifests must never be committed.
Argo CD (Application `secrets`) applies every `*.yaml` file in this folder.
