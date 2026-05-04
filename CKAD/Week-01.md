---
tags: [CKAD, week-01, core-concepts]
week: 1
days: 1–7
topic: Setup + Core Concepts (Pods, ReplicaSets, Intro to Deployments)
---

# Week 01 — Setup + Core Concepts
**Days 1–7 | Topic: Pods · ReplicaSets · Namespaces**

---

## Day 1 — Environment Setup + Course Introduction

- [ ] 📺 **Course** — Section 1: Watch all introduction lectures
- [ ] 📺 **Course** — Section 2: "What is a Pod?" + "Pods with kubectl"
- [ ] 🔧 **Setup** — Install minikube: `winget install minikube` (or use Docker Desktop K8s)
- [ ] 🔧 **Setup** — Install kubectl: `winget install Kubernetes.kubectl`
- [ ] 🔧 **Setup** — Verify: `kubectl version` and `minikube status`
- [ ] 🔧 **Setup** — Configure alias: add `alias k=kubectl` to shell profile
- [ ] 📚 **External** — Read the official CKAD exam curriculum: training.linuxfoundation.org
- [ ] ✅ **Goal** — Run `k run nginx --image=nginx` and verify the pod is Running

---

## Day 2 — Pods with YAML

- [ ] 📺 **Course** — Section 2: "Pods with YAML" + "Demo: Pods with YAML"
- [ ] 📺 **Course** — Section 2: "Practice Test: Pods" (attempt before watching solution)
- [ ] 🔬 **Lab** — Create a pod YAML from scratch for `redis:alpine` with no docs
- [ ] 🔬 **Lab** — Use `k run busybox --image=busybox $do > busybox.yaml` and edit it
- [ ] 🔬 **Lab** — Add a command `["sleep", "3600"]` to the busybox pod spec
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/workloads/pods
- [ ] ✅ **Goal** — Write a valid pod YAML from memory; exec into a running pod with `k exec -it`

---

## Day 3 — Replication Controllers + ReplicaSets

- [ ] 📺 **Course** — Section 2: "Replication Controllers"
- [ ] 📺 **Course** — Section 2: "ReplicaSets"
- [ ] 📺 **Course** — Section 2: "Practice Test: ReplicaSets"
- [ ] 🔬 **Lab** — Create a ReplicaSet with 3 replicas of nginx
- [ ] 🔬 **Lab** — Delete one pod; confirm it respawns automatically
- [ ] 🔬 **Lab** — Scale it to 5 with `k scale rs myrs --replicas=5`
- [ ] 🔬 **Lab** — Try to create a 4th pod with the same label; observe what happens
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/workloads/controllers/replicaset
- [ ] ✅ **Goal** — Explain the difference between ReplicationController and ReplicaSet (selector syntax)

---

## Day 4 — Deployments

- [ ] 📺 **Course** — Section 2: "Deployments"
- [ ] 📺 **Course** — Section 2: "Deployments — Hands On"
- [ ] 📺 **Course** — Section 2: "Practice Test: Deployments"
- [ ] 🔬 **Lab** — Create a deployment, update the image, watch rollout
- [ ] 🔬 **Lab** — Run `k rollout history deploy nginx` and inspect revisions
- [ ] 🔬 **Lab** — Rollback to a previous revision with `k rollout undo`
- [ ] 🔬 **Lab** — Use `k set image deploy nginx nginx=nginx:1.19` and verify
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/workloads/controllers/deployment
- [ ] ✅ **Goal** — Create, update, and roll back a deployment entirely imperatively (no YAML)

---

## Day 5 — Namespaces + Services (Intro)

- [ ] 📺 **Course** — Section 2: "Namespaces"
- [ ] 📺 **Course** — Section 2: "Namespaces — Hands On"
- [ ] 📺 **Course** — Section 2: "Services" (intro only — full coverage in Week 7)
- [ ] 🔬 **Lab** — Create namespace `dev` and deploy a pod into it
- [ ] 🔬 **Lab** — List pods across all namespaces: `k get pods -A`
- [ ] 🔬 **Lab** — Switch default namespace: `k config set-context --current --namespace=dev`
- [ ] 🔬 **Lab** — Expose a pod with `k expose pod nginx --port=80` and describe the service
- [ ] 📚 **External** — kubectl cheat sheet: kubernetes.io/docs/reference/kubectl/cheatsheet
- [ ] ✅ **Goal** — Fluently create and target resources in a non-default namespace

---

## Day 6 — Weekend: Review + KodeKloud Section 2 Practice Tests

- [ ] 🔬 **Lab** — Complete all KodeKloud Section 2 practice tests (Pods, RS, Deployments)
- [ ] 🔬 **Lab** — Retry any failed labs until you pass without hints
- [ ] 🔬 **Lab** — Time yourself: create 5 pods with different images in under 5 minutes
- [ ] 🔬 **Lab** — Practice `k explain pod.spec` and navigate the documentation tree
- [ ] 📚 **External** — CKAD-exercises on GitHub: do the "Core Concepts" section
  - github.com/dgkanatsios/CKAD-exercises → Pods section
- [ ] 📝 **Notes** — Write a 1-page summary of what you've learned so far in Obsidian
- [ ] ✅ **Goal** — Pass KodeKloud Section 2 with 100%; complete 10 CKAD exercises

---

## Day 7 — Weekend: Speed Drills + Exploration

- [ ] 🔬 **Drill** — From memory, create these without docs (2 min each):
  - Pod `web` with `nginx:alpine`
  - ReplicaSet `web-rs` with 3 replicas
  - Deployment `web-deploy` with 2 replicas + expose it
- [ ] 🔬 **Lab** — Practice `k get events --sort-by=.lastTimestamp` to understand cluster activity
- [ ] 🔬 **Lab** — Explore `k api-resources` — understand which resources are namespaced
- [ ] 📚 **External** — Watch: TechWorld with Nana "Kubernetes Tutorial for Beginners" (episodes 1–3)
- [ ] 📚 **External** — Install k9s for a visual terminal UI: `winget install k9s`
- [ ] 📝 **Reflect** — What topics feel unclear? Add them to your weak areas note.
- [ ] ✅ **Goal** — Complete all 7 drills under 20 minutes total

---

> [!summary] Week 1 Checklist
> - [ ] minikube + kubectl installed and working
> - [ ] Understand Pods, ReplicaSets, Deployments
> - [ ] Can create all three from memory (imperative)
> - [ ] Can write valid YAML for Pods and Deployments
> - [ ] Passed all KodeKloud Section 2 tests
> - [ ] Completed CKAD-exercises Core Concepts section
