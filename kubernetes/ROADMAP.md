# Kubernetes Migration Roadmap

Moving the Student app (frontend + Flask microservices + Postgres) from Terraform/Docker to Kubernetes, managed with Helm and ArgoCD, with Prometheus/Grafana monitoring and Discord notifications.

**Path:** Minikube (rehearsal) → managed Kubernetes cluster (production).

Do the phases in order: each one depends on the previous. Tick items off as you go.

---

## Phase 0 — Decisions and prerequisites

- [ ] **Repo layout**: app code stays in `backend/` and `frontend/` repos. This `infra` repo becomes the **GitOps repo** (Helm charts + per-environment values) that ArgoCD watches.
- [ ] **Container registry** chosen (Docker Hub, GHCR or a cloud registry).
- [ ] **Image tagging rule**: immutable tags only (semver or git SHA), never `latest`.
- [ ] **Environments** defined: `dev` (Minikube) and `prod` (real cluster). Same charts, different values files.
- [ ] **Terraform's new role** agreed: it provisions the cluster and cloud resources (network, cluster, DNS, managed DB). It no longer deploys containers.

## Phase 1 — Make the apps Kubernetes-ready

- [ ] All config (DB host, credentials, service URLs) read from **environment variables**, nothing hardcoded.
- [ ] Each Flask service exposes **`/healthz`** (liveness: process is alive).
- [ ] Each Flask service exposes **`/readyz`** (readiness: can reach the DB).
- [ ] Each Flask service exposes **`/metrics`** for Prometheus.
- [ ] Flask runs under **gunicorn**, not the dev server.
- [ ] Logs go to **stdout/stderr**.
- [ ] Services are **stateless** and shut down cleanly on SIGTERM.
- [ ] Frontend calls the backend through **relative paths** (`/api/...`) so the Ingress routes them, with no CORS and no hardcoded hosts.
- [ ] Apps still run correctly in the current Docker/Terraform setup after these changes.

## Phase 2 — Learn by hand on Minikube

- [ ] Minikube running with the **ingress** and **metrics-server** addons.
- [ ] Namespaces planned: `app`, `database`, `monitoring`, `argocd`.
- [ ] One backend service + Postgres + Ingress deployed with **plain manifests** (`kubectl apply`).
- [ ] You understand each object: Deployment, Service, ConfigMap, Secret, PVC, Ingress, probes.

## Phase 3 — Helm charts

- [ ] **One generic chart for all Flask microservices**, with one values file per service (image, port, route, env).
- [ ] **Frontend chart** (nginx serving the static files).
- [ ] **Postgres** from an existing operator/chart (recommended: CloudNativePG), not a hand-written chart.
- [ ] Redis from an existing chart, if still needed.
- [ ] Every chart has: resource requests/limits, probes, non-root securityContext, optional ServiceMonitor.
- [ ] Every chart passes `helm lint` and `helm template`.

## Phase 4 — ArgoCD

- [ ] ArgoCD installed from its Helm chart.
- [ ] **App-of-apps** (or ApplicationSet) root application manages everything, ArgoCD included.
- [ ] **Sync waves** order: namespaces/CRDs → secrets → database → backends → frontend → ingress.
- [ ] Dev: auto-sync + prune + self-heal on. Prod: manual sync at first.
- [ ] Rule adopted: no manual `kubectl apply` / `helm install`. Git is the only source of truth.

## Phase 5 — CI/CD (GitHub Actions + ArgoCD)

- [ ] App repo on PR: lint, test, build image, scan image (Trivy).
- [ ] App repo on merge: push tagged image, then open a PR in the GitOps repo that bumps the image tag (or use ArgoCD Image Updater).
- [ ] Merging the bump PR = deploy (ArgoCD syncs). Reverting the commit = rollback.
- [ ] Old Terraform container workflows retired; Terraform workflows kept only for infrastructure.

## Phase 6 — Secrets

- [ ] No plain Secrets in Git.
- [ ] Minikube: **Sealed Secrets**.
- [ ] Prod: **External Secrets Operator** with the cloud secret manager (or SOPS).
- [ ] Covered: DB credentials, registry pull secret, Discord webhook URLs, Grafana admin password.

## Phase 7 — Monitoring

- [ ] **kube-prometheus-stack** deployed through ArgoCD (Prometheus Operator, Grafana, Alertmanager, node-exporter, kube-state-metrics).
- [ ] Flask services scraped via **ServiceMonitors** (replaces the static `prometheus.yml`).
- [ ] Container metrics come from the stack (standalone cAdvisor no longer needed).
- [ ] Existing `microservices.json` dashboard loaded as a dashboard ConfigMap.
- [ ] Postgres metrics exporter enabled (built into CloudNativePG).
- [ ] **PrometheusRules** written for: service down, high 5xx rate, p95 latency, pod restarts/CrashLoop, Postgres connections and disk, PVC almost full.
- [ ] Optional: **Loki** for logs in the same Grafana.

## Phase 8 — Discord notifications

- [ ] **Alertmanager → Discord** for infrastructure and app alerts, with severity routing, grouping and inhibition.
- [ ] **ArgoCD Notifications → Discord** for deploy events: sync succeeded, sync failed, app degraded, health missing.
- [ ] Separate Discord channels for alerts and deploys.
- [ ] Webhook URLs stored as secrets (Phase 6).

## Phase 9 — Production cluster

- [ ] **Managed Kubernetes** chosen (GKE / EKS / AKS, or DigitalOcean / Linode for lower cost).
- [ ] Cluster, node pools, network and DNS zone **provisioned with Terraform**.
- [ ] ArgoCD bootstrapped and pointed at `prod` values.
- [ ] Ingress controller (ingress-nginx or Traefik) behind a cloud LoadBalancer.
- [ ] **cert-manager + Let's Encrypt** for TLS.
- [ ] **external-dns** for the domain.
- [ ] Correct StorageClass for volumes.
- [ ] Database: **managed Postgres** (recommended) or CloudNativePG with off-cluster backups.
- [ ] Reliability: HPA, PodDisruptionBudgets, ≥2 replicas per service, anti-affinity.
- [ ] Security: NetworkPolicies (only backends reach the DB), RBAC, Pod Security Standards, ArgoCD behind SSO.
- [ ] Backups: Velero for cluster resources, DB backups with point-in-time recovery.
- [ ] **A restore has been tested** before go-live.

## Phase 10 — Deploy strategies (later)

- [ ] Start with **rolling updates** + readiness probes.
- [ ] Move to **Argo Rollouts** for canary or blue/green.
- [ ] Prometheus-based analysis in Rollouts for automatic rollback.

---

## Start here

1. Phase 1 app changes (env config, health endpoints, `/metrics`, gunicorn), verified in the current Docker setup.
2. Registry + CI job that builds and pushes tagged images.
3. One backend + Postgres + Ingress on Minikube with plain manifests.
4. Turn it into the generic Helm chart, then install ArgoCD.

Phases 1–8 on Minikube are a full rehearsal. Production is then mostly a new values file plus Terraform for the infrastructure.
