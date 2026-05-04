---
tags: [CKAD, week-08, storage, helm, volumes]
week: 8
days: 50–56
topic: State Persistence · Additional Topics · Helm
---

# Week 08 — State Persistence + Helm + Additional Topics
**Days 50–56 | Topic: Volumes · PV · PVC · StorageClass · Admission Controllers · API Versions · Helm**

---

## Day 50 — Volumes: emptyDir and hostPath

- [ ] 📺 **Course** — Section 8: "Volumes"
- [ ] 📺 **Course** — Section 8: "Persistent Volumes" (intro)
- [ ] 🔬 **Lab** — Create pod with `emptyDir` volume shared between 2 containers
- [ ] 🔬 **Lab** — Write a file in container A; read it in container B using the shared volume
- [ ] 🔬 **Lab** — Create pod with `hostPath` volume mounting `/tmp` from the node
- [ ] 🔬 **Lab** — Observe what happens to `emptyDir` data when pod restarts vs is deleted
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/storage/volumes
- [ ] ✅ **Goal** — Explain emptyDir vs hostPath; implement both in a pod spec from memory

---

## Day 51 — Persistent Volumes + Persistent Volume Claims

- [ ] 📺 **Course** — Section 8: "Persistent Volumes"
- [ ] 📺 **Course** — Section 8: "Persistent Volume Claims"
- [ ] 📺 **Course** — Section 8: "Practice Test: Persistent Volumes"
- [ ] 🔬 **Lab** — Create a PersistentVolume (hostPath type, 1Gi, ReadWriteOnce)
- [ ] 🔬 **Lab** — Create a PVC requesting 500Mi, verify it binds to the PV
- [ ] 🔬 **Lab** — Mount the PVC in a pod and write/read data
- [ ] 🔬 **Lab** — Delete the pod; recreate it; verify data persists
- [ ] 🔬 **Lab** — Delete the PVC; observe PV becomes Released; set `reclaimPolicy: Retain`
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/storage/persistent-volumes
- [ ] ✅ **Goal** — Create PV → PVC → Pod chain; understand the binding and reclaim lifecycle

---

## Day 52 — Storage Classes + Dynamic Provisioning

- [ ] 📺 **Course** — Section 8: "Storage Classes" (if covered)
- [ ] 📺 **Course** — Section 8: "Practice Test: Storage Classes" (if covered)
- [ ] 🔬 **Lab** — View available StorageClasses: `k get sc`
- [ ] 🔬 **Lab** — Create a PVC referencing a StorageClass by name; observe dynamic provisioning
- [ ] 🔬 **Lab** — Create a PVC without a StorageClass and a static PV; observe binding
- [ ] 🔬 **Lab** — Expand a PVC (if StorageClass supports it): patch `spec.resources.requests.storage`
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/storage/storage-classes
- [ ] 📝 **Notes** — Write a note: "PV vs PVC vs StorageClass — who creates what?"
- [ ] ✅ **Goal** — Explain static vs dynamic provisioning; create both types of PVCs

---

## Day 53 — Admission Controllers + API Versions

- [ ] 📺 **Course** — Section 9 (Additional Topics): "Admission Controllers"
- [ ] 📺 **Course** — Section 9: "API Versions and Deprecations"
- [ ] 🔬 **Lab** — View active admission controllers: `k exec -n kube-system kube-apiserver -- kube-apiserver -h | grep enable-admission-plugins`
- [ ] 🔬 **Lab** — Use `k convert` to convert YAML from older API version (if `kubectl-convert` plugin installed)
- [ ] 🔬 **Lab** — Check preferred API versions: `k api-versions | grep apps`
- [ ] 🔬 **Lab** — Use `k explain --api-version=apps/v1 deployment` to check version-specific fields
- [ ] 📚 **External** — Read: kubernetes.io/docs/reference/access-authn-authz/admission-controllers
- [ ] 📚 **External** — Read: kubernetes.io/docs/reference/using-api/deprecation-guide
- [ ] ✅ **Goal** — Know key admission controllers (NamespaceLifecycle, LimitRanger, ResourceQuota); understand API versioning (alpha → beta → stable)

---

## Day 54 — Helm: Concepts + Installation

- [ ] 📺 **Course** — Section 10 (Helm): "Introduction to Helm"
- [ ] 📺 **Course** — Section 10: "Helm Concepts"
- [ ] 🔬 **Lab** — Install Helm: `winget install Helm.Helm`
- [ ] 🔬 **Lab** — Add a repo: `helm repo add bitnami https://charts.bitnami.com/bitnami`
- [ ] 🔬 **Lab** — Search for charts: `helm search repo bitnami/nginx`
- [ ] 🔬 **Lab** — Install a chart: `helm install my-nginx bitnami/nginx`
- [ ] 🔬 **Lab** — List releases: `helm list`
- [ ] 🔬 **Lab** — Uninstall: `helm uninstall my-nginx`
- [ ] 📚 **External** — Read: helm.sh/docs/intro/quickstart
- [ ] ✅ **Goal** — Add a repo, search it, install a chart, and uninstall it from memory

---

## Day 55 — Helm: Values, Templates, Upgrade

- [ ] 📺 **Course** — Section 10: "Helm Charts"
- [ ] 📺 **Course** — Section 10: "Practice Test: Helm"
- [ ] 🔬 **Lab** — Install with custom values: `helm install my-app bitnami/nginx --set replicaCount=3`
- [ ] 🔬 **Lab** — Use a values file: `helm install my-app bitnami/nginx -f custom-values.yaml`
- [ ] 🔬 **Lab** — Upgrade a release: `helm upgrade my-app bitnami/nginx --set replicaCount=5`
- [ ] 🔬 **Lab** — View release history: `helm history my-app`
- [ ] 🔬 **Lab** — Rollback a release: `helm rollback my-app 1`
- [ ] 🔬 **Lab** — Show chart values: `helm show values bitnami/nginx`
- [ ] 📚 **External** — Read: helm.sh/docs/intro/using_helm
- [ ] ✅ **Goal** — Install, upgrade, and rollback a Helm chart; use custom values

---

## Day 56 — Weekend: Phase 1 Final Review

- [ ] 🔬 **Lab** — KodeKloud Section 8 + 10: all practice tests (Volumes, Helm)
- [ ] 🔬 **Lab** — CKAD-exercises: "State Persistence" section
- [ ] 🔬 **Drill** — From memory in under 3 min each:
  - Create a PV (hostPath, 2Gi, ReadWriteOnce)
  - Create a PVC claiming 1Gi
  - Mount PVC in a pod at `/data`
  - Install a Helm chart with 3 replicas using `--set`
- [ ] 📝 **Reflect** — Full review: which topics from Weeks 1–8 need more attention?
- [ ] 📝 **Notes** — Write a master "Topics I find hard" list
- [ ] ✅ **Goal** — 100% on all KodeKloud Section 8 and Helm tests

---

> [!summary] Week 8 Checklist
> - [ ] Create emptyDir and hostPath volumes in pod specs
> - [ ] Create PV → PVC → Pod storage chain
> - [ ] Understand StorageClass and dynamic provisioning
> - [ ] Know key admission controllers and API versioning concepts
> - [ ] Add Helm repos, install/upgrade/rollback charts
> - [ ] Override chart values with `--set` and `-f`
> - [ ] Passed all KodeKloud Section 8 + Helm tests
