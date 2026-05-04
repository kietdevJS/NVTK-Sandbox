---
tags: [CKAD, week-04, multi-container, init-containers]
week: 4
days: 22–28
topic: Configuration Wrap-up · Multi-Container Pods · Init Containers
---

# Week 04 — Multi-Container Pods
**Days 22–28 | Topic: Sidecar · Init Containers · Ambassador · Adapter Patterns**

---

## Day 22 — Configuration Consolidation + Review

- [ ] 🔬 **Drill** — Speed run: create the following in under 15 minutes total:
  - Pod with `command` and `args`
  - Pod referencing 2 ConfigMap keys as env vars
  - Pod mounting a Secret as a volume
  - Pod with a specific service account + security context
  - Pod with resource requests and limits
- [ ] 🔬 **Lab** — Review any KodeKloud Section 3 tests you haven't passed at 100%
- [ ] 📚 **External** — Skim: kubernetes.io/docs/tasks/configure-pod-container (all sub-pages)
- [ ] 📝 **Notes** — Create an Obsidian note: "Configuration Quick Reference"
- [ ] ✅ **Goal** — All configuration drills under 3 minutes each without docs

---

## Day 23 — Multi-Container Pods: Sidecar Pattern

- [ ] 📺 **Course** — Section 4: "Multi-Container Pods"
- [ ] 📺 **Course** — Section 4: "Sidecar Pattern"
- [ ] 📺 **Course** — Section 4: "Practice Test: Multi-Container Pods"
- [ ] 🔬 **Lab** — Create a 2-container pod: `nginx` + `busybox` sidecar that logs requests
- [ ] 🔬 **Lab** — Share a volume between both containers using `emptyDir`
- [ ] 🔬 **Lab** — Check logs from each container: `k logs pod -c nginx` and `k logs pod -c busybox`
- [ ] 🔬 **Lab** — Use `k exec pod -c busybox -- ls /shared` to verify volume sharing
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/workloads/pods/#how-pods-manage-multiple-containers
- [ ] ✅ **Goal** — Create a sidecar pod; exec into specific containers; read per-container logs

---

## Day 24 — Init Containers

- [ ] 📺 **Course** — Section 4: "Init Containers"
- [ ] 📺 **Course** — Section 4: "Practice Test: Init Containers"
- [ ] 🔬 **Lab** — Create a pod with 2 init containers:
  - Init 1: `busybox` runs `sleep 5` (simulates a slow dependency)
  - Init 2: `busybox` creates a file in shared volume
  - Main: `nginx` reads that file
- [ ] 🔬 **Lab** — Intentionally fail an init container and observe pod status progression
- [ ] 🔬 **Lab** — Watch pod events: `k describe pod` to see init container completion messages
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/workloads/pods/init-containers
- [ ] ✅ **Goal** — Write a 3-init-container pod YAML from memory; explain order of execution

---

## Day 25 — Ambassador + Adapter Patterns (Conceptual)

- [ ] 📺 **Course** — Section 4: "Ambassador Pattern" (if covered)
- [ ] 📺 **Course** — Section 4: "Adapter Pattern" (if covered)
- [ ] 🔬 **Lab** — Ambassador pattern: create a pod where a proxy container handles external connections
- [ ] 🔬 **Lab** — Adapter pattern: create a pod where a sidecar normalizes log format
- [ ] 📚 **External** — Read: "The Distributed System ToolKit: Patterns for Composite Containers" (Brendan Burns blog — search on kubernetes.io/blog)
- [ ] 📝 **Notes** — Write a note comparing Sidecar / Ambassador / Adapter with a diagram
- [ ] ✅ **Goal** — Explain each pattern's purpose and identify the correct pattern given a scenario

---

## Day 26 — Multi-Container Deep Practice

- [ ] 🔬 **Lab** — KodeKloud Section 4: all practice tests
- [ ] 🔬 **Lab** — CKAD-exercises: "Multi-Container Pods" section
- [ ] 🔬 **Lab** — Build a scenario: logging sidecar
  - Main container: `nginx` writes access logs to `/var/log/nginx/access.log`
  - Sidecar: `busybox` tails that log file and prints to stdout
  - Shared volume: `emptyDir` mounted at `/var/log/nginx`
- [ ] 📚 **External** — Read: kubernetes.io/docs/tasks/access-application-cluster/communicate-containers-same-pod-shared-volume
- [ ] ✅ **Goal** — Build the logging sidecar scenario from memory in under 10 minutes

---

## Day 27 — Weekend: Full Section Review

- [ ] 🔬 **Lab** — Redo all KodeKloud Section 4 tests without hints
- [ ] 🔬 **Lab** — Practice pod troubleshooting:
  - Pod stuck in `Init:0/2` — investigate and fix
  - Pod with `CrashLoopBackOff` — check logs and fix command
  - Pod with `ImagePullBackOff` — fix the image name
- [ ] 📚 **External** — Read: kubernetes.io/docs/tasks/debug/debug-application/debug-pods
- [ ] 📝 **Notes** — Update Obsidian with pod status meanings: Init, PodInitializing, Running, CrashLoopBackOff, OOMKilled, Completed
- [ ] ✅ **Goal** — Diagnose and fix 3 broken pod scenarios in under 15 minutes

---

## Day 28 — Weekend: Mid-Plan Assessment

- [ ] 🔬 **Assessment** — Complete KodeKloud CKAD Mock Exam (first attempt — just to see where you are)
- [ ] 📝 **Reflect** — Score yourself and identify the weakest areas (write them down)
- [ ] 🔬 **Lab** — Revisit the weakest topic from mock exam with targeted practice
- [ ] 📚 **External** — CKAD-exercises: review any incomplete sections from weeks 1–4
- [ ] 📝 **Notes** — Write "Week 4 Retrospective" — what's solid, what needs work
- [ ] ✅ **Goal** — Understand your current skill level; have a list of top 3 weak areas

---

> [!summary] Week 4 Checklist
> - [ ] Create multi-container pods with shared volumes
> - [ ] Implement init containers; understand execution order
> - [ ] Explain Sidecar, Ambassador, Adapter patterns
> - [ ] Troubleshoot common pod failure states
> - [ ] Passed KodeKloud Section 4 tests at 100%
> - [ ] Completed first mock exam (assessment only)
