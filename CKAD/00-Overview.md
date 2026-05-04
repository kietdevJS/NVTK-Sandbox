---
tags: [CKAD, kubernetes, certification, study-plan]
created: 2026-05-04
---

# CKAD Study Plan — 75 Days

## Exam at a Glance

| Detail | Info |
|--------|------|
| Full Name | Certified Kubernetes Application Developer |
| Provider | CNCF / Linux Foundation |
| Duration | 2 hours |
| Format | Performance-based (live terminal) |
| Passing Score | 66% |
| Open Book | Yes — kubernetes.io/docs, helm.sh/docs |
| Retake | 1 free retake included |

## Exam Domains

| Domain | Weight |
|--------|--------|
| Application Design and Build | 20% |
| Application Deployment | 20% |
| Application Environment, Configuration and Security | 25% |
| Application Observability and Maintenance | 15% |
| Services and Networking | 20% |

## Study Phases

| Phase | Days | Focus |
|-------|------|-------|
| Phase 1: Learning | 1 – 56 | Course content + KodeKloud labs |
| Phase 2: Practice | 57 – 63 | Lightning labs + Mock exams |
| Phase 3: Simulate | 64 – 70 | killer.sh + gap review |
| Phase 4: Exam Prep | 71 – 75 | Final polish + exam day |

## Primary Resources

- [ ] **Udemy Course** — Kubernetes CKAD with Tests (Mumshad Mannambeth)
- [ ] **KodeKloud Labs** — bundled with Udemy course
- [ ] **killer.sh** — bundled with exam purchase (2 × 36-hour sessions)
- [ ] **CKAD-exercises** — github.com/dgkanatsios/CKAD-exercises

## Allowed During Exam

- https://kubernetes.io/docs
- https://kubernetes.io/blog
- https://helm.sh/docs

> [!tip] Bookmark these three URLs before your exam. Practice navigating them quickly.

## Power Shell Setup (Memorize These)

```bash
# Add to ~/.bashrc on exam day
alias k=kubectl
export do='--dry-run=client -o yaml'
export now='--grace-period=0 --force'

source <(kubectl completion bash)
complete -F __start_kubectl k
```

## Imperative Commands Cheat Sheet

| Task | Command |
|------|---------|
| Create pod | `k run nginx --image=nginx` |
| Create deployment | `k create deploy nginx --image=nginx --replicas=3` |
| Expose as service | `k expose deploy nginx --port=80 --type=ClusterIP` |
| Generate YAML only | `k run pod1 --image=nginx $do > pod.yaml` |
| Create ConfigMap | `k create cm myconfig --from-literal=key=val` |
| Create Secret | `k create secret generic s1 --from-literal=pass=1234` |
| Create ServiceAccount | `k create sa mysa` |
| Scale deployment | `k scale deploy nginx --replicas=5` |
| Rollout status | `k rollout status deploy nginx` |
| Rollback | `k rollout undo deploy nginx` |
| Exec into pod | `k exec -it pod -- /bin/sh` |
| Labels on pod | `k label pod nginx env=prod` |
| Delete fast | `k delete pod nginx $now` |
| Top pods | `k top pods --sort-by=cpu` |
| Port forward | `k port-forward pod 8080:80` |
| Explain field | `k explain pod.spec.containers.resources` |

## Weekly Navigation

- [[Week-01]] Days 1–7 · Setup + Core Concepts (Pods, ReplicaSets)
- [[Week-02]] Days 8–14 · Deployments + Configuration: Commands, Env, ConfigMaps
- [[Week-03]] Days 15–21 · Configuration: Secrets, Security Contexts, Resource Limits
- [[Week-04]] Days 22–28 · Configuration: ServiceAccounts, Taints, Affinity + Multi-Container Pods
- [[Week-05]] Days 29–35 · Observability: Probes, Logging, Debugging
- [[Week-06]] Days 36–42 · POD Design: Labels, Rolling Updates, Jobs, CronJobs
- [[Week-07]] Days 43–49 · Services, Ingress, Network Policies
- [[Week-08]] Days 50–56 · State Persistence + Helm + Additional Topics
- [[Week-09]] Days 57–63 · Lightning Labs + Mock Exams 1–3
- [[Week-10]] Days 64–70 · killer.sh + Gap Analysis
- [[Week-11]] Days 71–75 · Final Prep + Exam Day
