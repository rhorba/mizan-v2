# Session Log
<!-- Tracks session starts and ends for resumption -->
<!-- Format: ### [YYYY-MM-DD HH:MM] SESSION_START/SESSION_END -->

### [2026-10-22] SESSION_START — Project bootstrap
New project mizan-v2: full rebuild of mizan-ma on the modern stack, using Claude Team Skills (CTS, github.com/rhorba/CTS). Phase: UNDERSTAND.

### [2026-10-22] SESSION_END — Foundation complete
Done: repo bootstrapped with CTS, 10 foundation docs approved + pushed. Next session: open Claude Code in Desktop/mizan-v2, start Sprint 1 with Story 1.1 (version spike: Boot 4 + Spring AI + Modulith compatibility). Needs Docker Desktop running for 1.2. Env values still to collect before EXECUTE of the stories that need them: ANTHROPIC_API_KEY (Sprint 3), SONAR_TOKEN (Sprint 5), OCI credentials + host name + SMTP (Sprints 5–6).

### [2026-10-22] SESSION_START — Sprint 1 kickoff
Resumed from foundation SESSION_END. Target: Story 1.1 (version spike + skeleton). Toolchain: JDK 25.0.3 Temurin, Node 22.23.3, Docker 27.0.3, no global Maven (use wrapper). Phase: UNDERSTAND.

### [2026-10-23] SESSION_END — Sprint 1 complete
Done: Stories 1.1–1.4 merged to main (PR #4), Dependabot #5–#8 merged by owner, main CI 6/6 green @ e7e4869, sprint video recorded. Branch chore/sprint-1-close carries ADR-8 version rows + sprint logs (PR to main).
Next: Sprint 2 (→ Nov 6): Story 2.1 upload/validate/extract PDF (Flyway V1–V3, contracts module, owner scoping + IDOR tests), 2.2 upload screen, 4.2 history & delete. Watch: CVE exception expires 2026-11-30; local cold start margin; repo inside OneDrive (mvn clean locks). Env still to collect: ANTHROPIC_API_KEY (Sprint 3), SONAR_TOKEN (Sprint 5), OCI + host + SMTP (Sprints 5–6).

### [2026-10-23] SESSION_END — Sprint 2 complete (PR #10 open, mergeable)
Done: Sprint 1 merged earlier (PR #4, #9 + Dependabot #5–#8). Sprint 2 (Stories 2.1, 2.2, 4.2, 🔴 option) on feature/s2-upload: upload pipeline (rate limit → ClamAV → PDF checks), history (keyset) + delete, IDOR suite, upload/contract/history UI, E2E ×2, video v0.2. CI 6/6 green; PR #10 clean (3 code-scanning alerts dismissed with justification).
Next: owner merges PR #10 → confirm main CI green → Sprint 3 (Stories 3.1 outbox → Kafka, 3.2 analyzer with Spring AI, 3.3 apply results idempotently). Needs ANTHROPIC_API_KEY at UNDERSTAND (Sprint 3 env). Later env: SONAR_TOKEN (Sprint 5), OCI + host + SMTP (Sprints 5–6).
Watch: Keycloak CVE exception expires 2026-11-30; local cold-start margin; repo inside OneDrive (mvn clean locks); judge runs by exit code, full reactor before "done".

### [2026-10-26] SESSION_START — Sprint 3 kickoff
Resumed from Sprint 2 SESSION_END. PR #10 merged 2026-10-23, main CI green @ b90e4bc. ANTHROPIC_API_KEY collected (in .env), org spend cap $3/month. Target: Stories 3.1 outbox→Kafka, 3.2 analyzer (Spring AI), 3.3 idempotent apply. Phase: UNDERSTAND.

### [2026-10-26] SESSION_END — Sprint 3 complete (PR #11 open, CI green)
Done: Claude API key + $3/month org cap; Sprint 3 🔴 on feature/s3-analysis (3d1a344, 5895e41, 469cc39): outbox→Kafka, analyzer (Opus 5.5, structured output, caching, retries/DLT), idempotent results, per-user daily budget, Kafka schema contracts, admin DLT retry screen; E2E incl. real analysis; video v0.3; CI 6/6 green.
Next: owner merges PR #11 → confirm main CI green → Sprint 4 (3.4 SSE live status incl. PENDING→ANALYZING, 4.1 analysis view, 5.1 quota + daily_usage — fold in spend that survives deletion and failed-analysis tokens, 4.3, 5.2).
Watch: Keycloak CVE exception expires 2026-11-30; brotli-libs patch line in Dockerfile until Temurin digest bump; Kafka retention for topics carrying contract text before preprod; live spend ≈ $0.13 of $3.

### [2026-10-26] SESSION_START — Sprint 4 kickoff
PR #11 merged (6f000f1); main CI running. Target Sprint 4 (→ Nov 20): 3.4 SSE live status, 4.1 analysis view, 5.1 caps + daily_usage, 4.3 re-analyze, 5.2 admin stats. Phase: UNDERSTAND.

### [2026-10-26] SESSION_END — Sprint 4 in progress (B1–B3 done, on feature/s4-results, not pushed)
Done: B1 caps + daily_usage (4b2a088), B2 live status SSE (2d08b50), B3 analysis view (this commit). Verify green: API 135, analyzer 38, web 115.
Next: B4 re-analyze in another language (Story 4.3, tabs, quota unit + budget), B5 admin stats + SVG charts (5.2), B6 axe audit, real-stack E2E + video v0.4, security review, push, CI, PR. Stop condition per risk log: fan-out/charts first to slip.
Watch: live Claude spend ≈ $0.13 of $3; Keycloak CVE exception expires 2026-11-30; brotli-libs Dockerfile patch; Kafka retention for text topics before preprod; owner should rotate the API key pasted in chat (expires 2026-11-25).

### [2026-10-27] SESSION_START — Sprint 4 resume (B4)
Resumed from SESSION_END 2026-10-26: B1–B3 committed (4b2a088, 2d08b50, ed4e412), not pushed. Plan approved. Target: B4 Story 4.3 re-analyze in another language, then B5, B6. Phase: UNDERSTAND (resumption).

### [2026-10-27] SESSION_END — Sprint 4 complete (PR #12 merged, main green)
Done: B4 re-analyze tabs (d6e9e61), B5 admin stats + daily chart + PostgreSQL-decides-the-day tz fix (408085d), B6 axe audit, SSE stream cap, real-stack E2E, docs, video v0.4 (96fea4b). Branch CI 6/6 (push + PR), main 7038726 6/6. Coverage 97.0% backend / 98.1% web. Live Claude spend ≈ $0.42 of $3 total.
Next: owner merges chore/sprint-4-close (logs only) → Sprint 5 (→ Nov 27): 6.1 tracing/metrics/logs, 6.2, 7.1. Needs SONAR_TOKEN at UNDERSTAND; later OCI + host + SMTP (Sprints 5–6).
Watch: owner to rotate the API key pasted in chat (expires 2026-11-25); Keycloak CVE exception expires 2026-11-30; JDK tzdata (drop the DailyUsage#dayOf note once the JDK ships ≥ 2026c); brotli-libs Dockerfile patch; Kafka retention for text topics before preprod; stop mizan-analyzer before non-Claude E2E runs. Local stack still up (analyzer stopped).

### [2026-10-27] SESSION_START — Sprint 5 kickoff
Resumed from Sprint 4 SESSION_END. PR #12 + #13 merged, main green @ 7038726 (+ logs). Target Sprint 5 (→ Nov 27): 6.1 end-to-end tracing/metrics/logs, 6.2 SonarCloud quality gate, 7.1 Terraform for OCI. Phase: UNDERSTAND.

### [2026-10-27] SESSION_END — Sprint 5 in progress (B1–B2 done, on feature/s5-observability, not pushed)
Done: plan approved (6.1 🔴, 6.2, 7.1 🟡). B1 backend tracing + Loki logs (a8ae39b): outbox trace break fixed (ContextPropagatingTaskDecorator), OTLP via JDK sender, no-text tests. B2 browser tracing (f41c039): XHR only, traceparent to API only, lazy chunk (initial 477.8 kB). Verify: API 151, analyzer 39, web 132; lint/format/build clean.
Next: B3 metrics (tokens, outcomes, p95, lag) + Grafana dashboard + 4 alert rules as code + real-stack proof (one trace browser → api → Kafka → analyzer → model → apply in Tempo, logs in Loki; 1 real Opus call ≈ $0.04; restart mizan-analyzer, rebuild images). Then B4 SonarCloud (needs org key, project key, SONAR_TOKEN secret, Automatic Analysis off), B5 Terraform (needs OCI region, tenancy/user/compartment OCIDs, API key fingerprint + private key path, Object Storage namespace, owner IP; Terraform is a standalone binary at C:	erraform, upgrade to >= 1.12 by verified download, ask before overwrite; apply only on OK), B6 verify/video v0.5/ship.
Watch: rotate API key pasted in chat (expires 2026-11-25); Keycloak CVE exception expires 2026-11-30; local stack still up with mizan-analyzer stopped; OneDrive repo (mvn clean locks).

### [2026-10-28] SESSION_START — Sprint 5 resume (B3)
Resumed from SESSION_END 2026-10-27: B1 (a8ae39b), B2 (f41c039) committed, not pushed. Plan already approved. Target: B3 metrics + Grafana dashboard + alert rules + real-stack trace proof. Phase: UNDERSTAND (resumption).

### [2026-10-28] SESSION_END — Sprint 5: B3 + B4 done, CI red on one owner decision
Done: B3 metrics + Grafana dashboard + 5 alert rules + ONE end-to-end trace browser → api → Kafka → analyzer → model → apply (183f802); Angular 22 fetch-default bug fixed (withXhr). B4 SonarCloud: org `rhorba`, project `rhorba_mizan-v2`, GitHub App on mizan-v2 only, Automatic Analysis off, SONAR_TOKEN secret (owner), CI `sonar` job green on PR #14. CI fixes pushed: tracing test consumer group, snappy-java 1.1.10.9 (73a0e75). Gitleaks false-positive fix committed locally, NOT pushed (push not requested). Draft PR #14 open. Live Claude spend ≈ $0.51 of $3 (incl. $0.053 unapproved, issues.md).
Next: 1) Owner decides guava CVE in Keycloak image (A: exception to 11-30, recommended) → push (with the Gitleaks commit) → CI green (rule 11 before anything else). 2) B5: write infra/terraform/main with the Write tool per oci-terraform.md, terraform test with mock_provider, fmt/validate via hashicorp/terraform:1.16.5 image, CI step; apply only after owner signs up to Oracle Cloud (home region eu-marseille-1 or eu-madrid-1) and says "signed in". 3) B6 verify/video v0.5/ship.
Watch: uncommitted infra/terraform/bootstrap + oci-terraform.md (OneDrive — check git status first); local stack still up (analyzer stopped); rotate the API key pasted in chat (expires 2026-11-25); Keycloak CVE exceptions expire 2026-11-30; SONAR_TOKEN expiry as chosen by owner.

### [2026-10-28] SESSION_END — Sprint 5 complete (PR #14, CI pending on the B6 push)
Done: B1–B6. 6.1 tracing/metrics/logs + Grafana dashboard + 5 alert rules; 6.2 SonarCloud (org rhorba, project rhorba_mizan-v2, gate in CI); 7.1 Terraform: state bucket + VCN/security list/A1 k3s node live at 144.24.200.83 (80/443 open, 6443 closed, SSH from 196.64.101.127/32). E2E observability spec + video v0.5. Coverage 97.0 % backend / 98.1 % web. Claude ≈ $0.51 of $3.
Next: confirm CI green on the B6 push → owner reviews/merges PR #14 → main CI green → Sprint 6 (7.2 manifests + Argo CD + cert-manager on the live node; act on R-OTLP and R-GRAFANA before exposing; SMTP contact point for alerts). Env still to collect: SMTP (Sprint 6), host/domain (or <ip>.sslip.io).
Watch: rotate the Anthropic key pasted in chat (expires 2026-11-25); Keycloak Trivy exceptions expire 2026-11-30; SONAR_TOKEN expiry (owner's choice); owner IP is dynamic (update admin_cidr, re-apply); OCI Free Trial → Always Free (stay within limits); local stack up, analyzer stopped.

### [2026-10-28] SESSION_END — Sprint 5 closed, main green
Done since the earlier SESSION_END: OCI account (owner sign-up), API key (local pair, owner uploaded public half), bootstrap + main applied (node 144.24.200.83 Ready, 80/443 open, 6443 closed), CI fixes (Gitleaks FPs, Semgrep FP, guava exception), B6 (observability E2E + mutation check, video v0.5, docs, retro), PR #14 + #15 merged, main ff9ae55 all green, SonarCloud main gate OK / security A / 0 vulnerabilities.
Next: commit the uncommitted .logs (activity.md + this entry, currently on local chore/sprint-5-close) on a fresh branch from main → Sprint 6 UNDERSTAND: 7.2 manifests + Argo CD + cert-manager on the live node; R-OTLP and R-GRAFANA before exposure; collect SMTP + host (domain or 144.24.200.83.sslip.io).
Watch: rotate the Anthropic key pasted in chat (expires 2026-11-25); Keycloak Trivy exceptions expire 2026-11-30; owner IP dynamic (admin_cidr); OCI Free Trial → Always Free; local stack still up (analyzer stopped) — stop it if memory is tight.

### [2026-10-29] SESSION_START — Sprint 6 kickoff
Resumed from Sprint 5 close SESSION_END. main ff9ae55 green. Sprint 5 close logs carried onto chore/sprint-6-kickoff. Target Sprint 6: 7.2 manifests + Argo CD + cert-manager on the live node (144.24.200.83); R-OTLP, R-GRAFANA before exposure; SMTP + host to collect. Phase: UNDERSTAND.

### [2026-10-29] SESSION_END — Sprint 6 paused after B3 part 1 (main green @ 6e44cf2)
Done: env collected (sslip.io host, Gmail SMTP app password in .env, LETSENCRYPT_EMAIL). B1 multi-arch publish + env/preprod promotion (web image, $BUILDPLATFORM builds). B2 deploy/base + overlays/preprod (52 objects, read-only root FS everywhere, default-deny NetworkPolicies, PSS, sslip hosts app/auth./grafana., R-OTLP/R-GRAFANA mitigations, Kafka 24 h + hourly roll). B3 part 1: deploy/argocd (cert-manager v1.21.3, argo-cd 10.11.6, Application → env/preprod), bootstrap.sh, secrets.sh (PREPROD_* generated once into .env), deploy/README.md. PRs #16, #17 merged; main run 40870369728 green: publish ×4 + promote → env/preprod 0c06994. CI fixes this session: Trivy KSV-0014 (read-only roots), mizan-web brotli/curl CVEs + web image now scanned on PRs; KSV-0037 ×2 dismissed (owner OK).
Next: 1) OWNER sets the 4 GHCR packages Public (anonymous pull currently 403) — links in deploy/README.md step 1. 2) B3 live, owner OK per step: read-only SSH check (nodes, memory, Traefik, k3s version) → deploy/bootstrap.sh → verify pods Ready, HTTPS ×3 hosts, /admin unreachable, Grafana 401 anonymous, /otlp limits; close R-OTLP, R-GRAFANA. 3) B4 (7.3) backups + restore + uptime workflow. 4) B5 (7.4) public-URL Playwright (1 Opus call ≈ $0.04, ask first), video v2.0, README case study, security review (incl. 30 open code-scanning notes), coverage, push, CI.
Watch: rotate Gmail app password pasted in chat (R-SMTP-CHAT) and Anthropic key (expires 2026-11-25) before v2.0; Keycloak Trivy exceptions expire 2026-11-30; owner IP dynamic (admin_cidr); local compose stack stopped (docker compose --profile apps up -d to restart); merged branch chore/sprint-6-kickoff can be deleted.

### [2026-10-30] SESSION_START — Sprint 6 resume (B3 live)
Resumed from SESSION_END 2026-10-29. PR #18 merged (main 5175153). GHCR: all 4 packages now anonymous-pullable (200). Owner IP changed 196.64.101.127 → 196.119.227.23, so SSH is blocked until admin_cidr is updated + applied. Branch chore/sprint-6-b3-live. Phase: UNDERSTAND (resumption).

### [2026-10-30] SESSION_END — Sprint 6: B3 done (preprod live), B4 mostly done (restore test pending)
Done: admin_cidr → 196.119.227.23/32 (applied). B3 live: bootstrap; 4 first-sync manifest bugs + Keycloak cache + Kafka stuck pod fixed; preprod Synced/Healthy, 8/8 workloads, TLS ×3 (LE, to 2027-01-28). Closed R-OTLP, R-GRAFANA, R-KC-MASTER (master realm off the public route). main red twice from Dependabot (#21/#20/#25 OTel split, #28 partial OTel JS 3.0, axe 4.14 a11y finding) → pins, dependabot groups/ignores, lang-switch fix; enforce_admins ON. B4: backup image + CronJob + NetworkPolicy, Terraform (upload-only PAR exp 2027-10-30, lifecycle 7 d, IAM) applied, /api/health + uptime.yml, netpol-race fix (pg_isready wait), Keycloak JDK CVE-2026-91415 exception to 11-30 (owner A). PRs #26 #29 #30 #31 #32 #33 merged. Backup key rotated after it was pasted in chat; new private key in ~/.mizan + owner's Google Drive.
In flight: main run 41123454334 (#33) publish/promote — check it finished and env/preprod moved past 4376337.
Next: 1) confirm promote + Synced/Healthy. 2) B4.3: `kubectl -n platform create job --from=cronjob/backup backup-manual-2` → object in bucket (OCI CLI: local/oci-cli image + scratchpad config, rebuild if gone) → restore test following deploy/README.md "Backups" word for word (draft UNCOMMITTED-then-committed locally on docs/backup-restore-runbook, not pushed) → fix runbook → PR. 3) First scheduled backup 02:30 UTC — check job history. 4) Uptime workflow: confirm first scheduled runs green. 5) B5 (7.4): public-URL Playwright (1 Opus call ≈ $0.04, ask), video v2.0, README case study, security review incl. ~35 open code-scanning alerts, coverage, push, CI.
Watch: rotate Gmail app password + Anthropic key (expires 2026-11-25) before v2.0; 3 Keycloak Trivy exceptions expire 2026-11-30; R-CI-CANCEL (don't merge back-to-back during publish); R-BACKUP-OVERWRITE, R-PG-GOSU (LOW); owner IP dynamic (admin_cidr); local/oci-cli image + scratchpad OCI config are throwaway.

### [2026-10-31] SESSION_START — Sprint 6 resume (B4.3 restore test)
Resumed from SESSION_END 2026-10-30. Found: main run 41123454334 (#33) cancelled in test-frontend, so publish/promote skipped and env/preprod still at 4376337 (no pg_isready fix); re-run requested. Uptime workflow green ×2. Owner IP changed 196.119.227.23 → 196.119.151.7 (SSH blocked until admin_cidr applied). Phase: UNDERSTAND (resumption).

### [2026-10-31] SESSION_END — Sprint 6: B4 done, B5 paused before the public smoke
Done: main run 41123454334 re-run green, promoted (env/preprod 0253993, Synced/Healthy). admin_cidr → 196.119.151.7/32 applied. Failed nightly job explained (netpol race on the old image); backup-manual-2 uploaded mizan-20261031T111237Z.dump.age; restore test passed (107 tables, row counts identical to live, realms master + mizan). Runbook corrected, PR #34 open, CI green, awaiting owner merge. Uptime workflow green. B5 spec + public config committed locally on feature/s6-release (based on docs/backup-restore-runbook, not pushed; test listed, never run). No Opus call spent; total ≈ $0.51 of $3.
Next: 1) Owner merges #34 (not while a main publish runs: R-CI-CANCEL); rebase feature/s6-release on main. 2) Check the 02:30 UTC scheduled backup on 11-01 succeeded on its own: first one on the fixed image. 3) Owner signs up on the public URL, verifies by email, sets E2E_PUBLIC_EMAIL + E2E_PUBLIC_PASSWORD in .env. 4) Run: cd mizan-web, E2E_SLOWMO=150 E2E_PAUSE=2000 npx playwright test -c playwright.public.config.ts (1 Opus call, owner OK given); copy video to .recordings/v2.0-<date>.webm. 5) Repeat restore test with contract data (R-RESTORE-EMPTY). 6) README case study (live link, diagram, trace screenshot), security review of 43 open alerts (Trivy 31 low + 11 medium, Semgrep 1), R-BACKUP-ALERT, coverage, push, CI.
Watch: rotate Gmail app password + Anthropic key (expires 2026-11-25) before v2.0; 3 Keycloak Trivy exceptions expire 2026-11-30; owner IP dynamic (admin_cidr); Docker Desktop's proxy denies ghcr.io pulls here though anonymous curl works, so build locally; preprod restore path not rehearsed; local/oci-cli and the scratchpad OCI config are throwaway.

### [2026-11-02] SESSION_START — Sprint 6 resume (B5 release)
Resumed from SESSION_END 2026-10-31. Target: finish B5 (7.4): public smoke, video v2.0, restore with contract data, README case study, security review, ship. Phase: UNDERSTAND (resumption).

### [2026-11-02] SESSION_END — Sprint 6 v2.0 live; alerts closed
Done: 43 alerts closed, all workloads non-root above UID 10000, Kafka 4.4.0, otel-lgtm rebuilt with signed plugins, CSP sign-in fix (#36), backups proven unattended, restore proven with contract data, public smoke passed, video .recordings/v2.0-2026-11-02.webm, coverage 95.3%.
Next: merge chore/s6-release-close. Owner: rotate Gmail app password and Anthropic key (expires 2026-11-25). Watch: R-ANALYZER-REDELIVERY, R-BACKUP-ALERT, 3 Keycloak exceptions expire 2026-11-30, Tempo plugin false positives expire 2027-02-01, owner IP dynamic, otel-lgtm pins need manual upgrades.

### [2026-11-03] SESSION_START — post-v2.0
Resumed from SESSION_END 2026-11-02. PR #37 merged, main 03593b0 green, uptime green. Backlog (Epics 1–7) complete. Open: R-ANALYZER-REDELIVERY (MEDIUM), R-BACKUP-ALERT, key rotations (Anthropic expires 11-25), 3 Keycloak exceptions expire 11-30. Phase: UNDERSTAND.

### [2026-11-14] SESSION_START — post-v2.0 maintenance
Resumed from SESSION_END 2026-11-03. main 03593b0 green. Open: R-ANALYZER-REDELIVERY (MEDIUM), R-BACKUP-ALERT (LOW-MEDIUM), Anthropic key expires 2026-11-25 (11 days), 3 Keycloak Trivy exceptions expire 2026-11-30 (16 days). Phase: UNDERSTAND.

### [2026-12-01] NOTE FROM HDRA SESSION — changes on the shared OCI node (read on next session start)
Written by a Claude session working in ../hdra (story 0.4 WebSocket spike), at the owner's request. Nothing in this repo was committed.
- Terraform: `infra/terraform/main/terraform.tfvars` (git-ignored) `admin_cidr` [owner IP]/32 → [owner IP]/32 (owner's ISP IP changed). Applied with the pinned 1.16.5 image: 1 change (oci_core_security_list.node, SSH rule source only), 0 add, 0 destroy. State in the OCI bucket is current.
- Cluster: temporary namespace `hdra-spike` (echo pod + Traefik route) for the spike; to be deleted when it finishes — the outcome is appended below. No Mizan namespace, Argo CD app or Traefik config touched.
- Laptop: kubeconfig copied to ~/.kube/oci-k3s.yaml (outside this repo); SSH tunnel to 6443 used during the spike.
- Update: `hdra-spike` namespace NOT created yet (hdra session paused); nothing on the cluster changed so far.
- Update 2026-12-01 11:35: spike ran and `hdra-spike` was deleted (confirmed NotFound). Mizan namespaces, Argo CD and Traefik config untouched. Remaining change from the hdra session: only the SSH `admin_cidr` (now [owner IP]/32), applied via Terraform.
