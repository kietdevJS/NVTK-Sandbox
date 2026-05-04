---
tags: [CKAD, week-11, exam-prep, exam-day]
week: 11
days: 71–75
topic: Final Preparation + Exam Day
---

# Week 11 — Final Preparation + Exam Day
**Days 71–75 | Polish · Rest · Execute**

> [!success] You're almost there
> At this point you have completed:
> - All course content + KodeKloud labs
> - 3 mock exams + Lightning Lab
> - 2 killer.sh sessions
> - Comprehensive gap review
> 
> This week is about **sharpening what you have**, not learning new things.

---

## Day 71 — Final Gap Review from killer.sh Session 2

- [ ] 🔬 **Review** — Go through killer.sh Session 2 solutions (if not fully done on Day 70)
- [ ] 🔬 **Practice** — Spend 90 minutes on the specific tasks you got wrong in Session 2
- [ ] 📝 **Checklist** — Write your personal "Last Mile Checklist":
  - Commands you always forget
  - YAML blocks you want to memorize (probe syntax, affinity, networkpolicy)
  - Topics that still feel shaky
- [ ] ✅ **Goal** — Resolve every remaining gap from killer.sh Session 2

---

## Day 72 — Speed Practice: Maximum Velocity

- [ ] ⏱️ **Drill** — 20 tasks in 40 minutes (2 min per task), no docs:
  - Create pod `web` with `nginx:1.21`, label `env=prod`, liveness probe httpGet on port 80
  - Create deployment `api` with 3 replicas, ConfigMap env var, secret volume mount
  - Create a NetworkPolicy allowing only `frontend` pods to reach `backend` pods on port 3000
  - Create a PVC `data-pvc` requesting 2Gi ReadWriteOnce; mount in pod at `/data`
  - Create a CronJob running every hour (`0 * * * *`) with busybox
  - Create an Ingress: `/api` → `api-svc:8080`, `/web` → `web-svc:80`
  - Scale deployment `api` to 5, then roll back to previous version
  - Create init container that writes a config file before main container starts
  - Add toleration for `NoSchedule` taint `team=infra` to a pod
  - Set up Blue/Green: create v2 deployment; switch service selector
  - ... (10 more tasks of your own choosing from weak areas)
- [ ] 📝 **Record** — How many completed correctly in time?
- [ ] ✅ **Goal** — Complete 18+ tasks correctly in 40 minutes

---

## Day 73 — Logistics Prep + Exam Environment Setup

- [ ] 📋 **Logistics** — Confirm exam booking time and join link
- [ ] 🔧 **Setup** — Prepare your exam space:
  - Clean desk, no unauthorized papers
  - Stable internet connection (test it)
  - Webcam and microphone working
  - Valid government ID ready
- [ ] 🔖 **Bookmarks** — Set up browser bookmarks:
  - kubernetes.io/docs (main)
  - kubernetes.io/docs/reference/kubectl/cheatsheet
  - helm.sh/docs
  - kubernetes.io/docs/concepts/workloads/pods (and sub-pages)
- [ ] 📝 **Review** — Read your "Last Mile Checklist" from Day 71
- [ ] 📝 **Review** — Re-read your Obsidian cheat sheets for:
  - Probes YAML structure
  - NetworkPolicy YAML structure  
  - PV/PVC YAML structure
  - Affinity YAML structure
- [ ] 😴 **Rest** — Stop studying by 8pm; get a good night's sleep
- [ ] ✅ **Goal** — Feel calm and prepared; all logistics confirmed

---

## Day 74 — Light Review + Rest

- [ ] ☀️ **Morning** — Light 30-minute review only:
  - Read through your imperative commands cheat sheet
  - Run 5 quick tasks in your cluster to stay warmed up
  - Review the bash alias setup you'll type on exam day
- [ ] 📝 **Mental Prep** — Write down your exam strategy:
  - Start with easy questions to build momentum
  - Skip questions taking more than 4–5 minutes; come back
  - Verify each answer with `k get` after creating
  - Always check the namespace in each question
- [ ] 🚫 **Stop** — No more studying after noon
- [ ] 🏃 **Wellness** — Exercise, eat well, relax
- [ ] 😴 **Sleep** — Target 8 hours
- [ ] ✅ **Goal** — Rested, confident, ready

---

## Day 75 — EXAM DAY 🎯

### Before the Exam (30 minutes before start)
- [ ] Eat a good meal
- [ ] Reboot your computer
- [ ] Close all unnecessary applications
- [ ] Have your ID ready
- [ ] Arrive to the exam URL 15 minutes early
- [ ] Use the bathroom before session starts

### First 2 Minutes of Exam
- [ ] Type these immediately:
  ```bash
  alias k=kubectl
  export do='--dry-run=client -o yaml'
  export now='--grace-period=0 --force'
  source <(kubectl completion bash)
  complete -F __start_kubectl k
  ```

### Exam Strategy
- [ ] Read each question fully — note the namespace
- [ ] Do easy/fast questions first
- [ ] Flag uncertain questions with a comment in the terminal
- [ ] Verify every answer: `k get <resource> -n <namespace>`
- [ ] Use `k explain <resource>.<field>` when unsure of YAML structure
- [ ] Use `k run --help` and `k create --help` for imperative syntax

### After Submitting
- [ ] Results arrive by email within 24 hours
- [ ] If you pass: congratulations! 🎉
- [ ] If you don't pass: you have 1 free retake — use your review notes and target weak areas

---

> [!summary] Week 11 Checklist
> - [ ] Resolved all remaining gaps from killer.sh
> - [ ] Speed drill: 18+ tasks in 40 minutes
> - [ ] Exam logistics confirmed (time, space, ID, bookmarks)
> - [ ] Bash setup memorized and practiced
> - [ ] Exam strategy written down
> - [ ] Got enough sleep
> - [ ] **SUBMITTED THE EXAM**

---

> [!quote] "The expert in anything was once a beginner."
> You've put in 75 days. Trust your preparation. Good luck.
