---
tags: [CKAD, week-07, services, networking, ingress, network-policies]
week: 7
days: 43–49
topic: Services · Ingress · Network Policies
---

# Week 07 — Services & Networking
**Days 43–49 | Topic: ClusterIP · NodePort · LoadBalancer · Ingress · NetworkPolicy**

---

## Day 43 — Services: ClusterIP

- [ ] 📺 **Course** — Section 7: "Services"
- [ ] 📺 **Course** — Section 7: "ClusterIP"
- [ ] 🔬 **Lab** — Create ClusterIP: `k expose deploy nginx --port=80 --target-port=8080`
- [ ] 🔬 **Lab** — Describe service; verify `Endpoints` lists pod IPs
- [ ] 🔬 **Lab** — Test connectivity from another pod: `k exec pod -- curl service-name:80`
- [ ] 🔬 **Lab** — Create service via YAML; understand selector matching
- [ ] 🔬 **Lab** — Manually create an Endpoints object without a selector (headless-like)
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/services-networking/service
- [ ] ✅ **Goal** — Create ClusterIP services; verify endpoints match; test pod-to-service communication

---

## Day 44 — Services: NodePort + LoadBalancer

- [ ] 📺 **Course** — Section 7: "NodePort"
- [ ] 📺 **Course** — Section 7: "Practice Test: Services"
- [ ] 🔬 **Lab** — Create NodePort service: `k expose deploy nginx --type=NodePort --port=80 --node-port=30080`
- [ ] 🔬 **Lab** — Access via minikube: `minikube service nginx --url`
- [ ] 🔬 **Lab** — Create LoadBalancer type (minikube tunnel if needed)
- [ ] 🔬 **Lab** — Create ExternalName service: maps a DNS name to an external host
- [ ] 🔬 **Lab** — Headless service: `clusterIP: None`; understand DNS behavior
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/services-networking/service#publishing-services-service-types
- [ ] ✅ **Goal** — Know all 4 service types; explain when to use each

---

## Day 45 — Ingress: Concepts + Controller

- [ ] 📺 **Course** — Section 7: "Ingress Networking"
- [ ] 📺 **Course** — Section 7: "Ingress Controller"
- [ ] 🔬 **Lab** — Install NGINX Ingress Controller: `minikube addons enable ingress`
- [ ] 🔬 **Lab** — Create a basic Ingress routing `/` to a service
- [ ] 🔬 **Lab** — Verify with `k get ingress` and check the Address field
- [ ] 🔬 **Lab** — Describe Ingress: `k describe ingress` to see rules
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/services-networking/ingress
- [ ] ✅ **Goal** — Install an Ingress controller and create a basic Ingress resource

---

## Day 46 — Ingress: Path-based and Host-based Routing

- [ ] 📺 **Course** — Section 7: "Ingress Resources"
- [ ] 📺 **Course** — Section 7: "Practice Test: Ingress Networking"
- [ ] 🔬 **Lab** — Create path-based routing:
  - `/api` → `api-service:80`
  - `/web` → `web-service:80`
- [ ] 🔬 **Lab** — Create host-based routing:
  - `api.myapp.com` → `api-service:80`
  - `web.myapp.com` → `web-service:80`
- [ ] 🔬 **Lab** — Default backend: configure what happens for unmatched paths
- [ ] 🔬 **Lab** — Add TLS to Ingress with a Secret containing a certificate
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/services-networking/ingress#types-of-ingress
- [ ] ✅ **Goal** — Implement both path-based and host-based Ingress routing from memory

---

## Day 47 — Network Policies

- [ ] 📺 **Course** — Section 7: "Network Policies"
- [ ] 📺 **Course** — Section 7: "Practice Test: Network Policies"
- [ ] 🔬 **Lab** — Create a default-deny-all ingress policy for a namespace
- [ ] 🔬 **Lab** — Allow only specific pods to connect: `podSelector` in ingress rule
- [ ] 🔬 **Lab** — Allow traffic from specific namespace: `namespaceSelector`
- [ ] 🔬 **Lab** — Allow traffic from external IP range: `ipBlock`
- [ ] 🔬 **Lab** — Create an egress policy restricting outbound traffic
- [ ] 🔬 **Lab** — Combine ingress + egress in one NetworkPolicy
- [ ] 📚 **External** — Read: kubernetes.io/docs/concepts/services-networking/network-policies
- [ ] 📚 **External** — Network Policy visualizer: editor.networkpolicy.io (great for understanding)
- [ ] ✅ **Goal** — Write a NetworkPolicy that allows specific ingress and restricts egress

---

## Day 48 — Weekend: Networking Full Lab Session

- [ ] 🔬 **Lab** — KodeKloud Section 7: all practice tests (Services, Ingress, NetworkPolicies)
- [ ] 🔬 **Lab** — CKAD-exercises: "Services and Networking" section
- [ ] 🔬 **Drill** — From memory in under 3 min each:
  - Create ClusterIP service exposing port 80 to targetPort 8080
  - Create Ingress with 2 paths
  - Create NetworkPolicy allowing only pods with `app=frontend` to reach `app=backend`
  - Create headless service
- [ ] 📝 **Notes** — Write "Networking Decision Tree": when to use Service vs Ingress
- [ ] ✅ **Goal** — 100% on KodeKloud Section 7 tests

---

## Day 49 — Weekend: Networking Scenarios

- [ ] 🔬 **Lab** — Build a multi-tier app scenario:
  - `frontend` deployment + ClusterIP service
  - `api` deployment + ClusterIP service
  - `db` deployment + Headless service
  - Ingress routing: `/` → frontend, `/api` → api
  - NetworkPolicy: frontend can reach api; api can reach db; db rejects all ingress except from api
- [ ] 📝 **Reflect** — Can you draw the network flow from browser to DB on a whiteboard?
- [ ] ✅ **Goal** — Complete the 3-tier scenario in under 25 minutes

---

> [!summary] Week 7 Checklist
> - [ ] Create all 4 Service types (ClusterIP, NodePort, LoadBalancer, ExternalName)
> - [ ] Create and understand headless services
> - [ ] Implement path-based and host-based Ingress routing
> - [ ] Write NetworkPolicies with podSelector, namespaceSelector, ipBlock
> - [ ] Create egress policies
> - [ ] Passed all KodeKloud Section 7 tests
