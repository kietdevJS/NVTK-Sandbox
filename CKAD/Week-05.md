---
tags: [CKAD, week-05, observability, probes, logging]
week: 5
days: 29–35
topic: Observability — Readiness Probes · Liveness Probes · Logging · Debugging
---

# Week 05 — Observability
**Days 29–35 | Topic: Readiness Probes · Liveness Probes · Logging · Monitoring · Debug**

---

## Day 29 — Readiness Probes

- [ ] 📺 **Course** — Section 5: "Readiness and Liveness Probes"
- [ ] 📺 **Course** — Section 5: "Readiness Probes" (demo)
- [ ] 🔬 **Lab** — Add an `httpGet` readiness probe: `GET /healthz` on port 80
- [ ] 🔬 **Lab** — Add a `tcpSocket` readiness probe on port 3306
- [ ] 🔬 **Lab** — Add an `exec` readiness probe that runs `cat /tmp/ready`
- [ ] 🔬 **Lab** — Delay pod traffic: set `initialDelaySeconds: 10` and watch service behavior
- [ ] 🔬 **Lab** — Make a pod fail its readiness probe; verify it is removed from service endpoints
- [ ] 📚 **External** — Read: kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes
- [ ] ✅ **Goal** — Implement all 3 probe types (httpGet, tcpSocket, exec) for readiness

---

## Day 30 — Liveness Probes + Startup Probes

- [ ] 📺 **Course** — Section 5: "Liveness Probes" (demo)
- [ ] 📺 **Course** — Section 5: "Practice Test: Readiness and Liveness Probes"
- [ ] 🔬 **Lab** — Add a liveness probe with `failureThreshold: 3` and `periodSeconds: 10`
- [ ] 🔬 **Lab** — Create a pod with a liveness probe that fails after 30 seconds; watch it restart
- [ ] 🔬 **Lab** — Add a startup probe with large `failureThreshold` for slow-starting apps
- [ ] 🔬 **Lab** — Use `k describe pod` to observe probe failure events and restart count
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
- [ ] ✅ **Goal** — Explain why you need both readiness AND liveness probes (they serve different purposes)

---

## Day 31 — Container Logging

- [ ] 📺 **Course** — Section 5: "Container Logging"
- [ ] 📺 **Course** — Section 5: "Practice Test: Logging"
- [ ] 🔬 **Lab** — Stream logs: `k logs -f pod`
- [ ] 🔬 **Lab** — Previous container logs: `k logs pod --previous`
- [ ] 🔬 **Lab** — Specific container in multi-container pod: `k logs pod -c container-name`
- [ ] 🔬 **Lab** — Logs with timestamps: `k logs pod --timestamps=true`
- [ ] 🔬 **Lab** — Last N lines: `k logs pod --tail=50`
- [ ] 🔬 **Lab** — All containers in pod: `k logs pod --all-containers=true`
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/cluster-administration/logging
- [ ] ✅ **Goal** — Know all kubectl log flags from memory; troubleshoot a crashing container using logs

---

## Day 32 — Monitoring + Metrics Server

- [ ] 📺 **Course** — Section 5: "Monitor and Debug Applications"
- [ ] 📺 **Course** — Section 5: "Practice Test: Monitoring"
- [ ] 🔬 **Lab** — Install Metrics Server: `kubectl apply -f https://github.com/kubernetes-sigs/metrics-server/releases/latest/download/components.yaml`
- [ ] 🔬 **Lab** — View pod metrics: `k top pods --sort-by=cpu`
- [ ] 🔬 **Lab** — View node metrics: `k top nodes`
- [ ] 🔬 **Lab** — Find the pod consuming most memory: `k top pods --sort-by=memory`
- [ ] 📚 **External** — Read: kubernetes.io/docs/tasks/debug/debug-cluster/resource-metrics-pipeline
- [ ] ✅ **Goal** — Use `k top` to identify resource-hungry pods; sort by CPU or memory

---

## Day 33 — Debugging Applications

- [ ] 📺 **Course** — Section 5: "Debug Applications" (if separate lecture)
- [ ] 🔬 **Lab** — Debug scenario 1: Pod in `CrashLoopBackOff` — use logs + describe to find cause
- [ ] 🔬 **Lab** — Debug scenario 2: Pod in `Pending` — check events for scheduling failures
- [ ] 🔬 **Lab** — Debug scenario 3: Pod running but app unreachable — check readiness probe + service endpoints
- [ ] 🔬 **Lab** — Use `k get events --field-selector involvedObject.name=mypod` for targeted events
- [ ] 🔬 **Lab** — Use `k exec pod -- curl localhost:8080/health` to test from inside the pod
- [ ] 📚 **External** — Read: kubernetes.io/docs/tasks/debug/debug-application
- [ ] ✅ **Goal** — Diagnose and fix all 3 debug scenarios in under 5 minutes each

---

## Day 34 — Weekend: Observability Full Lab Session

- [ ] 🔬 **Lab** — KodeKloud Section 5: all practice tests (Probes, Logging, Monitoring)
- [ ] 🔬 **Lab** — CKAD-exercises: "Observability" section (all exercises)
- [ ] 🔬 **Lab** — Build a "complete observability" pod:
  - `nginx` with httpGet readiness probe on `/` port 80, delay 5s, period 10s
  - Liveness probe same but with failureThreshold 3
  - Resource limits: cpu=200m, memory=64Mi
  - Logs: tail them and verify probe checks appear
- [ ] 📚 **External** — Watch: YouTube "Kubernetes probes explained" — any recent video under 15 minutes
- [ ] ✅ **Goal** — 100% on KodeKloud Section 5 tests

---

## Day 35 — Weekend: Speed Drills + Reflection

- [ ] 🔬 **Drill** — From memory in under 2 min each:
  - Add `httpGet` liveness probe to an existing pod YAML
  - Add `exec` readiness probe to a pod with a custom script path
  - Fetch logs of a crashed container's previous instance
  - Find the pod consuming most CPU in all namespaces
- [ ] 🔬 **Lab** — Set up a scenario where a pod becomes not-ready and trace why via service endpoints
- [ ] 📝 **Reflect** — Write "Probe Decision Tree": when to use readiness vs liveness vs startup
- [ ] ✅ **Goal** — All drills done without docs; Probe Decision Tree written

---

> [!summary] Week 5 Checklist
> - [ ] Implement readiness, liveness, and startup probes (all 3 types each)
> - [ ] Understand how readiness probes affect Service endpoints
> - [ ] Use `k logs` with all important flags
> - [ ] Use `k top pods/nodes` to find resource bottlenecks
> - [ ] Troubleshoot CrashLoopBackOff, Pending, unreachable apps
> - [ ] Passed all KodeKloud Section 5 tests
