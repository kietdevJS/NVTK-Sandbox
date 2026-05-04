---
tags: [CKAD, week-06, pod-design, labels, jobs, cronjobs]
week: 6
days: 36–42
topic: POD Design — Labels · Rolling Updates · Deployment Strategies · Jobs · CronJobs
---

# Week 06 — POD Design
**Days 36–42 | Topic: Labels · Selectors · Rolling Updates · Blue-Green · Canary · Jobs · CronJobs**

---

## Day 36 — Labels, Selectors, Annotations

- [ ] 📺 **Course** — Section 6: "Labels and Selectors"
- [ ] 📺 **Course** — Section 6: "Annotations"
- [ ] 📺 **Course** — Section 6: "Practice Test: Labels and Selectors"
- [ ] 🔬 **Lab** — Add multiple labels to a pod: `k label pod nginx env=prod tier=frontend`
- [ ] 🔬 **Lab** — Filter by label: `k get pods -l env=prod,tier=frontend`
- [ ] 🔬 **Lab** — Remove a label: `k label pod nginx env-`
- [ ] 🔬 **Lab** — Use set-based selectors in a ReplicaSet: `matchExpressions` with `In` and `NotIn`
- [ ] 🔬 **Lab** — Add annotations: `k annotate pod nginx description="production web server"`
- [ ] 🔬 **Lab** — Overwrite annotation: `k annotate pod nginx description="updated" --overwrite`
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/overview/working-with-objects/labels
- [ ] ✅ **Goal** — Filter resources using equality-based AND set-based selectors

---

## Day 37 — Rolling Updates Deep Dive

- [ ] 📺 **Course** — Section 6: "Updates and Rollbacks"
- [ ] 📺 **Course** — Section 6: "Practice Test: Rolling Updates and Rollbacks"
- [ ] 🔬 **Lab** — Set `maxSurge=1` and `maxUnavailable=0`; watch pod-by-pod replacement
- [ ] 🔬 **Lab** — Set `maxSurge=50%` and `maxUnavailable=25%`; compare speed
- [ ] 🔬 **Lab** — Record a deployment change: `k set image deploy nginx nginx=nginx:1.21`
- [ ] 🔬 **Lab** — Annotate rollout reason: check `k rollout history deploy nginx --revision=2`
- [ ] 🔬 **Lab** — Rollback to revision 1: `k rollout undo deploy nginx --to-revision=1`
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/workloads/controllers/deployment#rolling-update-deployment
- [ ] ✅ **Goal** — Configure and execute a controlled rolling update; roll back to a specific revision

---

## Day 38 — Blue/Green and Canary Deployments

- [ ] 📺 **Course** — Section 6: "Blue/Green Deployments" (if covered)
- [ ] 📺 **Course** — Section 6: "Canary Deployments" (if covered)
- [ ] 🔬 **Lab** — Blue/Green: Create `deploy-blue` (v1) + `deploy-green` (v2); switch service selector
  - Service selector: `color: blue` → switch to `color: green` for instant cutover
- [ ] 🔬 **Lab** — Canary: `deploy-stable` (9 replicas) + `deploy-canary` (1 replica) with same label
  - Common label: `app: myapp`; service selects `app: myapp` → 90/10 traffic split
- [ ] 📚 **External** — Read: kubernetes.io/blog/2018/04/30/zero-downtime-deployment-kubernetes-jenkins (blue/green)
- [ ] 📝 **Notes** — Write comparison: RollingUpdate vs Blue/Green vs Canary (when to use each)
- [ ] ✅ **Goal** — Implement both Blue/Green and Canary from scratch; explain the tradeoffs

---

## Day 39 — Jobs

- [ ] 📺 **Course** — Section 6: "Jobs"
- [ ] 📺 **Course** — Section 6: "Practice Test: Jobs"
- [ ] 🔬 **Lab** — Create a Job: `k create job myjob --image=busybox -- /bin/sh -c "echo hello"`
- [ ] 🔬 **Lab** — Set `completions: 3` and `parallelism: 2`; observe parallel execution
- [ ] 🔬 **Lab** — Set `backoffLimit: 2`; create a job that fails; watch retry behavior
- [ ] 🔬 **Lab** — Set `activeDeadlineSeconds: 30`; observe job timeout
- [ ] 🔬 **Lab** — Inspect completed job logs: `k logs job/myjob`
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/workloads/controllers/job
- [ ] ✅ **Goal** — Configure completions, parallelism, backoffLimit; understand Job lifecycle

---

## Day 40 — CronJobs

- [ ] 📺 **Course** — Section 6: "CronJobs"
- [ ] 📺 **Course** — Section 6: "Practice Test: CronJobs"
- [ ] 🔬 **Lab** — Create CronJob: `k create cronjob mycron --image=busybox --schedule="*/1 * * * *" -- date`
- [ ] 🔬 **Lab** — List created jobs: `k get jobs --watch`
- [ ] 🔬 **Lab** — Set `successfulJobsHistoryLimit: 3` and `failedJobsHistoryLimit: 1`
- [ ] 🔬 **Lab** — Set `concurrencyPolicy: Forbid`; observe what happens when a job runs long
- [ ] 🔬 **Lab** — Manually trigger a CronJob: `k create job test --from=cronjob/mycron`
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/workloads/controllers/cron-jobs
- [ ] 📚 **External** — Cron syntax helper: crontab.guru (memorize the pattern `* * * * *`)
- [ ] ✅ **Goal** — Create a CronJob; understand concurrencyPolicy options; trigger it manually

---

## Day 41 — Weekend: POD Design Full Lab Session

- [ ] 🔬 **Lab** — KodeKloud Section 6: all practice tests (Labels, Rolling Updates, Jobs, CronJobs)
- [ ] 🔬 **Lab** — CKAD-exercises: "POD Design" section (all exercises)
- [ ] 🔬 **Drill** — From memory in under 3 min each:
  - Create a Job with 5 completions and 3 parallel
  - Create a CronJob that runs every 5 minutes
  - Implement a Canary deployment with 10% traffic
  - Filter all pods with label `env=prod` across all namespaces
- [ ] 📝 **Notes** — Write a cron cheat sheet with common schedules
- [ ] ✅ **Goal** — 100% on KodeKloud Section 6 tests

---

## Day 42 — Weekend: Integration Practice

- [ ] 🔬 **Lab** — Build a complete scenario:
  - Deployment `web` v1 with 5 replicas, label `app=web,version=v1`
  - Canary `web-canary` with 1 replica, label `app=web,version=v2`
  - Service selecting `app=web` (gets ~85/15 split)
  - Job that runs a DB migration script once
  - CronJob that runs a cleanup script daily at 2am (`0 2 * * *`)
  - All resources in namespace `production`
- [ ] 📝 **Reflect** — What commands do you still hesitate on? List them.
- [ ] ✅ **Goal** — Complete the scenario above in under 20 minutes

---

> [!summary] Week 6 Checklist
> - [ ] Add, query, and remove labels and annotations
> - [ ] Configure rolling update parameters (maxSurge, maxUnavailable)
> - [ ] Implement Blue/Green and Canary strategies
> - [ ] Create Jobs with completions, parallelism, and backoffLimit
> - [ ] Create CronJobs with all concurrencyPolicy options
> - [ ] Passed all KodeKloud Section 6 tests
