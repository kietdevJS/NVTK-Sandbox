---
tags: [CKAD, week-02, configuration, deployments]
week: 2
days: 8–14
topic: Deployments deep dive + Configuration: Commands, Args, Env, ConfigMaps
---

# Week 02 — Deployments Deep Dive + Configuration (Part 1)
**Days 8–14 | Topic: Rollout Strategies · Commands/Args · Env Vars · ConfigMaps**

---

## Day 8 — Deployment Strategies Deep Dive

- [ ] 📺 **Course** — Section 2: Re-watch "Deployments" with focus on update strategies
- [ ] 📺 **Course** — Section 6 preview: "Updates and Rollbacks" (we'll return to this fully in Week 6)
- [ ] 🔬 **Lab** — Create a deployment with `--record` and check history with annotations
- [ ] 🔬 **Lab** — Change strategy to `Recreate` in YAML and observe the downtime behavior
- [ ] 🔬 **Lab** — Change back to `RollingUpdate`, set `maxSurge=1` and `maxUnavailable=0`
- [ ] 🔬 **Lab** — Pause a rollout mid-way: `k rollout pause deploy nginx`
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/workloads/controllers/deployment#strategy
- [ ] ✅ **Goal** — Explain when to use Recreate vs RollingUpdate; configure both in YAML

---

## Day 9 — Commands and Arguments in Containers

- [ ] 📺 **Course** — Section 3: "Commands and Arguments in Docker"
- [ ] 📺 **Course** — Section 3: "Commands and Arguments in Kubernetes"
- [ ] 📺 **Course** — Section 3: "Practice Test: Commands and Arguments"
- [ ] 🔬 **Lab** — Create a pod that runs `sleep 1000` using `command: ["sleep", "1000"]`
- [ ] 🔬 **Lab** — Distinguish `command` (ENTRYPOINT) vs `args` (CMD) in pod spec
- [ ] 🔬 **Lab** — Build a busybox pod that echoes a custom message on start
- [ ] 📚 **External** — Read: kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container
- [ ] ✅ **Goal** — Know when to use `command` vs `args`; explain the Docker/K8s mapping

---

## Day 10 — Environment Variables

- [ ] 📺 **Course** — Section 3: "Environment Variables"
- [ ] 📺 **Course** — Section 3: "ConfigMaps" (intro only today)
- [ ] 🔬 **Lab** — Create a pod with inline `env` vars using `value:` syntax
- [ ] 🔬 **Lab** — Use `valueFrom.fieldRef` to inject pod name and namespace as env vars
- [ ] 🔬 **Lab** — Use `valueFrom.resourceFieldRef` to inject memory limits
- [ ] 🔬 **Lab** — Verify env vars inside pod: `k exec pod -- env`
- [ ] 📚 **External** — Read: kubernetes.io/docs/tasks/inject-data-application/environment-variable-expose-pod-information
- [ ] ✅ **Goal** — Set env vars three ways: literal value, fieldRef, resourceFieldRef

---

## Day 11 — ConfigMaps

- [ ] 📺 **Course** — Section 3: "ConfigMaps" (full lecture + demo)
- [ ] 📺 **Course** — Section 3: "Practice Test: ConfigMaps"
- [ ] 🔬 **Lab** — Create ConfigMap imperatively: `k create cm app-config --from-literal=APP_ENV=prod`
- [ ] 🔬 **Lab** — Create ConfigMap from file: `k create cm app-config --from-file=config.properties`
- [ ] 🔬 **Lab** — Reference a single key in pod env: `valueFrom.configMapKeyRef`
- [ ] 🔬 **Lab** — Load all ConfigMap keys as env vars: `envFrom.configMapRef`
- [ ] 🔬 **Lab** — Mount ConfigMap as a volume and read the file inside the pod
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/configuration/configmap
- [ ] ✅ **Goal** — Use ConfigMaps three ways: single key env, bulk env, volume mount

---

## Day 12 — Secrets

- [ ] 📺 **Course** — Section 3: "Secrets"
- [ ] 📺 **Course** — Section 3: "Practice Test: Secrets"
- [ ] 🔬 **Lab** — Create secret imperatively: `k create secret generic db-creds --from-literal=password=s3cr3t`
- [ ] 🔬 **Lab** — Decode a secret: `k get secret db-creds -o jsonpath='{.data.password}' | base64 -d`
- [ ] 🔬 **Lab** — Reference secret as env var with `valueFrom.secretKeyRef`
- [ ] 🔬 **Lab** — Mount secret as volume; verify files appear inside pod at the mount path
- [ ] 🔬 **Lab** — Create a Docker registry secret for image pull: `k create secret docker-registry`
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/configuration/secret
- [ ] ✅ **Goal** — Create, inspect, and mount secrets; decode base64 without a cheat sheet

---

## Day 13 — Weekend: Review + Practice

- [ ] 🔬 **Lab** — Complete all KodeKloud Section 3 labs: ConfigMaps and Secrets
- [ ] 🔬 **Lab** — Build a 3-pod scenario: web app reads DB password from secret, config from ConfigMap
- [ ] 🔬 **Lab** — CKAD-exercises: "Configuration" section (ConfigMaps + Secrets parts)
- [ ] 🔬 **Drill** — From memory in under 3 min each:
  - Create a ConfigMap `app-cm` with 3 key-value pairs
  - Create a Secret `app-secret` with a password
  - Create a pod that uses both
- [ ] 📚 **External** — Read: kubernetes.io/docs/tasks/configure-pod-container/configure-pod-configmap
- [ ] 📝 **Notes** — Update your Obsidian notes with ConfigMap vs Secret comparison
- [ ] ✅ **Goal** — 100% on KodeKloud ConfigMap and Secret practice tests

---

## Day 14 — Weekend: Consolidated Practice Session

- [ ] 🔬 **Lab** — Build a complete app scenario from scratch:
  - Namespace: `staging`
  - Deployment: `webapp` with `nginx:1.21`, 2 replicas
  - ConfigMap: `webapp-config` with `LOG_LEVEL=info` and `APP_PORT=8080`
  - Secret: `webapp-secret` with `DB_PASSWORD=mysecret`
  - Pod reads both as env vars
- [ ] 🔬 **Lab** — Roll out an image update to the deployment, check history, rollback
- [ ] 📚 **External** — Watch: "Kubernetes ConfigMaps and Secrets explained" (YouTube — TechWorld with Nana)
- [ ] 📝 **Reflect** — Which commands still require you to look at docs? Note them.
- [ ] ✅ **Goal** — Complete the scenario above end-to-end in under 15 minutes

---

> [!summary] Week 2 Checklist
> - [ ] Understand RollingUpdate vs Recreate deployment strategies
> - [ ] Can use `command` and `args` correctly in pod specs
> - [ ] Create ConfigMaps imperatively and declaratively
> - [ ] Create Secrets and decode them
> - [ ] Reference ConfigMaps/Secrets as env vars AND volume mounts
> - [ ] Passed KodeKloud Section 3 (ConfigMaps, Secrets) tests
