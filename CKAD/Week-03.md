---
tags: [CKAD, week-03, configuration, security]
week: 3
days: 15–21
topic: Security Contexts · Resource Limits · Service Accounts · Taints & Tolerations
---

# Week 03 — Configuration (Part 2)
**Days 15–21 | Topic: Security Contexts · Resource Requirements · Service Accounts · Taints**

---

## Day 15 — Security Contexts

- [ ] 📺 **Course** — Section 3: "Security Contexts"
- [ ] 📺 **Course** — Section 3: "Practice Test: Security Contexts"
- [ ] 🔬 **Lab** — Create a pod with `runAsUser: 1000` and verify with `k exec pod -- id`
- [ ] 🔬 **Lab** — Set `runAsNonRoot: true` and test with a root-requiring image
- [ ] 🔬 **Lab** — Add Linux capability: `capabilities.add: ["NET_ADMIN", "SYS_TIME"]`
- [ ] 🔬 **Lab** — Drop all capabilities with `capabilities.drop: ["ALL"]`
- [ ] 🔬 **Lab** — Set security context at pod-level vs container-level; understand precedence
- [ ] 📚 **External** — Read: kubernetes.io/docs/tasks/configure-pod-container/security-context
- [ ] ✅ **Goal** — Know the difference between pod-level and container-level security contexts

---

## Day 16 — Resource Requirements and Limits

- [ ] 📺 **Course** — Section 3: "Resource Requirements and Limits"
- [ ] 📺 **Course** — Section 3: "LimitRange and ResourceQuota" (if covered)
- [ ] 📺 **Course** — Section 3: "Practice Test: Resource Limits"
- [ ] 🔬 **Lab** — Set `requests.memory=64Mi requests.cpu=250m limits.memory=128Mi limits.cpu=500m`
- [ ] 🔬 **Lab** — Create a pod that exceeds memory limit; observe OOMKilled status
- [ ] 🔬 **Lab** — Create a LimitRange in a namespace with default requests/limits
- [ ] 🔬 **Lab** — Create a ResourceQuota limiting total pods and CPU in a namespace
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/configuration/manage-resources-containers
- [ ] ✅ **Goal** — Set resource requests/limits correctly; understand what happens when limits are exceeded

---

## Day 17 — Service Accounts

- [ ] 📺 **Course** — Section 3: "Service Accounts"
- [ ] 📺 **Course** — Section 3: "Practice Test: Service Accounts"
- [ ] 🔬 **Lab** — Create service account: `k create sa my-sa`
- [ ] 🔬 **Lab** — Create a pod with `serviceAccountName: my-sa`
- [ ] 🔬 **Lab** — Mount the token: verify `/var/run/secrets/kubernetes.io/serviceaccount/token` exists
- [ ] 🔬 **Lab** — Set `automountServiceAccountToken: false` and verify the mount is gone
- [ ] 🔬 **Lab** — Create a token manually: `k create token my-sa`
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/security/service-accounts
- [ ] ✅ **Goal** — Understand why service accounts exist; create and assign one to a pod

---

## Day 18 — Taints and Tolerations

- [ ] 📺 **Course** — Section 3: "Taints and Tolerations"
- [ ] 📺 **Course** — Section 3: "Practice Test: Taints and Tolerations"
- [ ] 🔬 **Lab** — Add a taint to a node: `k taint nodes node1 app=blue:NoSchedule`
- [ ] 🔬 **Lab** — Try to schedule a pod without toleration; observe it stays Pending
- [ ] 🔬 **Lab** — Add toleration to pod spec and verify it schedules on the tainted node
- [ ] 🔬 **Lab** — Use `NoExecute` effect; observe existing pods get evicted
- [ ] 🔬 **Lab** — Remove a taint: `k taint nodes node1 app=blue:NoSchedule-` (note the `-` at end)
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration
- [ ] ✅ **Goal** — Apply all three taint effects (NoSchedule, PreferNoSchedule, NoExecute)

---

## Day 19 — Node Selectors and Node Affinity

- [ ] 📺 **Course** — Section 3: "Node Selectors"
- [ ] 📺 **Course** — Section 3: "Node Affinity"
- [ ] 📺 **Course** — Section 3: "Practice Test: Node Affinity"
- [ ] 🔬 **Lab** — Label a node: `k label node node1 disktype=ssd`
- [ ] 🔬 **Lab** — Create pod with `nodeSelector: {disktype: ssd}`
- [ ] 🔬 **Lab** — Replace nodeSelector with `requiredDuringSchedulingIgnoredDuringExecution` affinity rule
- [ ] 🔬 **Lab** — Use `preferredDuringSchedulingIgnoredDuringExecution` for soft affinity
- [ ] 🔬 **Lab** — Combine Taints + Affinity: ensure pods go ONLY to intended nodes
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node
- [ ] ✅ **Goal** — Explain required vs preferred affinity; know when Taints + Affinity must be used together

---

## Day 20 — Weekend: Configuration Consolidation

- [ ] 🔬 **Lab** — Complete all remaining KodeKloud Section 3 practice tests
- [ ] 🔬 **Lab** — CKAD-exercises: "Configuration" section (Security Contexts, SA, Resources parts)
- [ ] 🔬 **Lab** — Build a scenario:
  - Node tainted with `team=backend:NoSchedule`
  - Pod with toleration + node affinity targeting that node
  - Security context: `runAsUser: 500`, `capabilities.drop: ["ALL"]`
  - Resource limits: `cpu=200m, memory=64Mi`
  - Service account: `backend-sa`
- [ ] 📚 **External** — Read: kubernetes.io/docs/reference/kubernetes-api/workload-resources/pod-v1/#security-context
- [ ] 📝 **Notes** — Write a cheat sheet: "When to use Taints vs Affinity"
- [ ] ✅ **Goal** — 100% on all KodeKloud Section 3 tests

---

## Day 21 — Weekend: Speed Practice + Weak Areas

- [ ] 🔬 **Drill** — From memory, write the YAML sections for:
  - `securityContext` with user 1000 + drop ALL capabilities
  - `resources` with 256Mi memory request, 512Mi limit
  - `tolerations` for NoSchedule taint `app=backend`
  - `affinity` requiring node label `zone=us-east`
- [ ] 🔬 **Lab** — Redo any KodeKloud tests you got wrong this week
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/policy/resource-quotas
- [ ] 📝 **Reflect** — Document your top 3 most confusing topics so far
- [ ] ✅ **Goal** — All drills completed without referencing docs

---

> [!summary] Week 3 Checklist
> - [ ] Set security contexts at pod and container level
> - [ ] Set resource requests and limits; understand OOMKilled vs Throttled
> - [ ] Create and assign service accounts; disable auto-mount
> - [ ] Apply and remove taints and tolerations (all 3 effects)
> - [ ] Use nodeSelector and node affinity (required + preferred)
> - [ ] Passed all KodeKloud Section 3 tests
