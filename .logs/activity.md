# Activity Log
<!-- Tracks completed tasks, milestones, and deliverables -->
<!-- Format: ### [YYYY-MM-DD HH:MM] COMPLETED/MILESTONE — Title -->


### [2026-10-22] MILESTONE — Repo created and bootstrap pushed
PUBLIC github.com/rhorba/mizan-v2 created on user request; commit 9967d0b pushed to main (secret scan clean before push).

### [2026-10-22] COMPLETED — Foundation docs drafted (10/10), awaiting user approval
PRD, system design, architecture (ADR-1..7), security, database, UX, UI, test strategy, DevOps, stories (7 epics, 21 stories, 6 sprints to 2026-12-04). Not yet committed — rule 13: push after approval.

### [2026-10-22] MILESTONE — Foundation docs approved and pushed
User approved all 10 docs. PUSH: main 9967d0b..6cf4951 → https://github.com/rhorba/mizan-v2 (secret scan clean). No code yet — Sprint 1 (Stories 1.1–1.4, target 2026-10-30) starts next session from the repo root.

### [2026-10-22] PHASE UNDERSTAND — Story 1.1
Scope: pin Java 25 / Boot 4.0.x / Modulith / Spring AI / Spring Kafka / Testcontainers / Angular 22; Maven multi-module (mizan-api, mizan-analyzer) + Angular mizan-web; one smoke test each; ADR-8. No new env vars for 1.1.

### [2026-10-22] HANDOFF Orchestrator → Scrum Master
Context: user chose 🔴 for Story 1.1. Need: batch plan. Constraints: Maven wrapper (no global mvn), JDK 25, Node 22.23, fallbacks per Arch §8.

### [2026-10-22] PHASE PLAN — Story 1.1 (awaiting approval)
B1 spike+parent POM (1.1a-d) · B2 api/analyzer modules + smoke/arch tests (2a-d) · B3 Angular 22 web (3a-c) · B4 build rules + ADR-8 (4a-d). Branch feature/s1-skeleton.

### [2026-10-22] HANDOFF Scrum Master → Tech Lead
Context: plan approved (B1–B4). Need: version spike + parent POM. Constraints: 🔴 build rules, fallbacks per Arch §8.

### [2026-10-22] DONE B1 — spike + parent POM
1a latest GA: Boot 4.1.2 (Framework 7.0.10, Security 7.1.2, Kafka client 4.2.2, Spring Kafka 4.1.2, Testcontainers 2.0.5, JUnit 6.0.3), Modulith 2.1.2, Spring AI 2.0.2, ArchUnit 1.5.1, Angular 22.2.3 (node ^22.22.3 OK), Maven 3.9.16.
1b spike GREEN: Boot 4.1.2 + Modulith JDBC registry + @Externalized + spring-modulith-events-kafka + Spring AI Anthropic ChatClient.entity() — context loads, ApplicationModules.verify() passes. No fallback needed.
1c mvnw 3.3.4 (only-script, sha256 pinned, sha512 verified vs Central) + parent pom.xml (BOMs, Enforcer, Spotless/GJF, Checkstyle, JaCoCo 80% line gate). 1d config/checkstyle/checkstyle.xml + .editorconfig.

### [2026-10-22] HANDOFF Tech Lead → Backend Dev
Context: versions pinned (Boot 4.1.2, Modulith 2.1.2, Spring AI 2.0.2), parent POM ready. Need: mizan-api (modules contracts/quota/admin/shared), mizan-analyzer, smoke + Modulith verify + ArchUnit tests, coverage-report aggregate. Constraints: package root ma.mizan; no persistence/security yet (Stories 1.4, 2.1, 3.1).

### [2026-10-22] DONE B2 — backend modules
mizan-api (webmvc, actuator, modulith core; modules contracts/quota/admin + OPEN shared), mizan-analyzer (kafka, spring-ai anthropic, actuator), coverage-report (report-aggregate). Tests: api 7 (health smoke via MockMvcTester, Modulith verify + PlantUML docs, 4 ArchUnit rules), analyzer 3 (context w/ KafkaTemplate+ChatModel, 2 ArchUnit rules). ./mvnw verify GREEN.

### [2026-10-22] HANDOFF Backend Dev → Frontend Dev
Context: backend skeleton green (10 tests). Need: mizan-web Angular 22.2.3 (standalone, zoneless, strict), 1 smoke test, coverage, ESLint, npm test/lint scripts. Constraints: Node 22.23.3; no Material/Transloco/OIDC yet (Stories 1.4/2.2) — YAGNI.

### [2026-10-22] DONE B3 — mizan-web
Angular 22.2.3 (standalone, zoneless, strict, scss, Vitest 5, no SSR). Welcome page replaced by shell (h1 + router-outlet). angular-eslint 22, @vitest/coverage-v8, thresholds 80% all metrics in angular.json. Scripts: test (coverage, CI mode), test:watch, lint, format, format:check. 1 test pass, 100% coverage, lint clean, prod build OK.

### [2026-10-22] DONE B4 — ADR-8 + README
4a Enforcer rules active (proved by real convergence catch in B2). 4c ADR-8 added to docs/architecture-mizan-v2.md (v1.1, stack row → Boot 4.1.x). 4d README Build section.

### [2026-10-22] HANDOFF Frontend Dev / Tech Lead → Tester
Context: B1–B4 done. Need: clean full run of backend + web, coverage gate, security check. Constraints: skeleton only — coverage is over near-empty code.

### [2026-10-22] PHASE VERIFY — Story 1.1 PASS
Backend clean verify: api 8 tests, analyzer 4 tests, 0 fail. Web: 1 test, lint clean, prettier clean, prod build OK. Security: Semgrep (p/default, p/java, p/typescript) 0; Gitleaks v8.28.0 no leaks; Trivy 0.67.2 fs (vuln/misconfig/secret, HIGH+CRIT) 0; npm audit 0. Correction during verify: raw backend coverage was 33% (only main() lines, excluded from gate) → added main() tests, removed JaCoCo exclusion → 100%.

### [2026-10-22] HANDOFF Tester → DevOps/Deployment
Context: Story 1.1 verified. Need: commit + push feature/s1-skeleton. Constraints: no CI yet (Story 1.3), so CI monitoring starts with 1.3; no version completion → no video.

### [2026-10-22] PUSH — feature/s1-skeleton @ 17994f8
Story 1.1 shipped to branch. Added .gitattributes (LF, CRLF for *.cmd) + mvnw exec bit. CI: no workflow exists yet (Story 1.3) — nothing to monitor. Video: N/A (not a version completion).
MILESTONE: Story 1.1 DONE.

### [2026-10-22] PHASE UNDERSTAND — Story 1.2 (local stack)
AC: `docker compose up -d` → Postgres 18, Kafka 4, Keycloak 26 (realm imported), otel-lgtm healthy < 2 min. Images: postgres:18.6-alpine, apache/kafka:4.2.2 (= client) / 4.4.0, keycloak 26.8.1, grafana/otel-lgtm 0.37.0. Host port 5432 already taken (madrasti-db) → host ports must be configurable. DB layout: db `mizan`, schemas `mizan` (mizan_app) + `keycloak` (keycloak). Env vars needed: POSTGRES_PASSWORD, MIZAN_DB_PASSWORD, KEYCLOAK_DB_PASSWORD, KEYCLOAK_ADMIN/_PASSWORD, host ports.

### [2026-10-22] HANDOFF Orchestrator → Scrum Master (Story 1.2)
Context: 🔴 chosen. Need: batch plan. Constraints: port 5432 busy → configurable host ports; apps have no DB/security config yet (Stories 1.4/2.1).

### [2026-10-22] PHASE PLAN — Story 1.2 (awaiting approval)
B1 compose infra + DB init + .env.example · B2 realm JSON · B3 Dockerfiles + apps profile · B4 health proof script, Dockerfile scan, README.

### [2026-10-22] HANDOFF Scrum Master → DevOps/DevSecOps
Context: Story 1.2 plan approved, env defaults accepted. Need: B1–B4. Constraints: images pinned per UNDERSTAND; non-root containers; .env never committed.

### [2026-10-22] DONE B1 (Story 1.2) — compose infra
compose.yaml (postgres 18.6, kafka 4.2.2 KRaft, keycloak 26.8.1 start-dev --import-realm on schema keycloak, otel-lgtm 0.37.0, mailpit profile mail, apps profile), db/init/01-schemas.sh, .env.example. Host ports bound to 127.0.0.1. All 4 healthy (cold start incl. pulls 7m42s). Verified: schemas mizan (mizan_app) + keycloak (keycloak, 101 tables), public empty, mizan_app denied on keycloak schema.

### [2026-10-22] DONE B2 (Story 1.2) — realm-mizan.json
Imported on start (--import-realm, IGNORE_EXISTING). Verified via admin API: registration+verifyEmail, bruteForce (5 failures, 60s→15 min backoff), password length(10)+notUsername+notEmail, tokens 300s / idle 1800s / max 28800s, locales fr(default)/ar/en, SMTP mailpit:1025; mizan-web public, PKCE S256, no implicit/ROPC, redirect localhost:4200, audience mapper mizan-api; default role → user.

### [2026-10-22] DONE B3 (Story 1.2) — app images + apps profile
docker/spring-app.Dockerfile (one file, ARG MODULE; Temurin 25.0.4.1 JDK/JRE alpine pinned by digest, amd64+arm64; BuildKit m2 cache; Boot tools extract --layers; jar renamed app.jar; UID 1001; MaxRAMPercentage=75). Image mizan-api 252MB. .dockerignore excludes .env/.git/target/node_modules. apps profile: api healthy (actuator UP), analyzer running.
Fixes: analyzer exited 0 (no web/listener) → spring.main.keep-alive=true; compose --wait reports exited containers as healthy → stack-check must also assert no exited. CRLF vs Spotless → repo-local core.autocrlf=false (.gitattributes rules), working files normalised to LF; 76 stat-only M cleared, no content change.

### [2026-10-22] DONE B4 (Story 1.2) — proof, scans, docs
scripts/stack-check.sh: first run FAILED (keycloak start-dev re-augments every boot, ~3 min). Fix: docker/keycloak.Dockerfile (kc.sh build: postgres, health, cache=local) + `start --optimized`, KC_HTTP_ENABLED (local). Script `down` now covers all profiles. Results: --fresh infra PASS 75 s; --profile apps PASS 63 s; keycloak 14.9 s. Negative test: stopped analyzer flagged. Issuer http://localhost:8180/realms/mizan identical from host and in-network; JWKS via keycloak:8080.
Trivy config docker/: 1 LOW (no HEALTHCHECK in shared Dockerfile — healthcheck lives in compose, by design). Trivy images (fixable HIGH/CRIT): api 0, analyzer 0 after lz4-java 1.11.2→1.11.4 pin, keycloak 0. README "Run locally".

### [2026-10-22] HANDOFF DevOps → Tester (Story 1.2)
Context: B1–B4 done. Need: full verify (Enforcer after lz4 pin), scans on new files. Constraints: no new app logic → coverage unchanged.

### [2026-10-22] PHASE VERIFY — Story 1.2 PASS
./mvnw clean verify GREEN (api 8, analyzer 4) incl. Enforcer after lz4 pin; web 1 test 100%. stack-check --profile apps PASS 75 s. Semgrep (p/default, p/dockerfile, p/docker-compose; p/bash 404 → dropped) 1 finding → keycloak.Dockerfile explicit USER 1000 → 0. Gitleaks no leaks; .env ignored. Trivy images 0 fixable HIGH/CRIT.

### [2026-10-22] HANDOFF Tester → DevOps/Deployment (Story 1.2)
Need: commit + push. CI still absent (Story 1.3) → no CI to monitor. No video (not a version completion).

### [2026-10-22] PUSH — feature/s1-skeleton @ 6937cb8
MILESTONE: Story 1.2 DONE. CI: none yet (Story 1.3).

### [2026-10-22] PHASE UNDERSTAND — Story 1.3 (CI)
AC: on push to any branch, GitHub Actions runs lint, backend tests, frontend tests, Gitleaks, Semgrep, Trivy; build fails < 80 % coverage. Repo PUBLIC (free Actions minutes, Code Scanning available). Out of scope per stories: sonar (6.2/S5), build-images+SBOM+bump-preprod (7.x), Playwright (no E2E yet). No secrets needed (GITHUB_TOKEN only).

### [2026-10-22] HANDOFF Orchestrator → Scrum Master (Story 1.3)
Context: 🔴 chosen. Need: batch plan. Constraints: public repo, GITHUB_TOKEN only; branch protection = repo setting (confirm at gate).

### [2026-10-22] PHASE PLAN — Story 1.3 (awaiting approval)
B1 ci.yml lint/test jobs · B2 security job + SARIF · B3 stack job + image scan · B4 dependabot, push, CI green loop · B5 branch protection (after green).

### [2026-10-22] HANDOFF Scrum Master → DevOps/DevSecOps (Story 1.3)
Context: plan approved (admin-exemption question open until B5). Need: B1–B4. Constraints: SHA-pinned actions, least privilege.

### [2026-10-22] DONE B1–B3 (Story 1.3) — ci.yml + dependabot
Jobs: lint (mvnw validate = Enforcer+Spotless+Checkstyle; ESLint, Prettier), test-backend (verify, JaCoCo gate, summary+artifact), test-frontend (npm test gate, json-summary → step summary + artifact), security (Gitleaks 8.30.1 full history, Semgrep 1.182.1 SARIF + --error, Trivy 0.76.1 fs SARIF + HIGH/CRIT gate), stack (bake + gha cache, stack-check --profile apps, Trivy image scan ignore-unfixed). Actions SHA-pinned, scanner images digest-pinned, contents:read default, security-events:write only in security job, concurrency cancel. .semgrepignore (skills/docs/.logs). dependabot weekly + 7-day cooldown (Semgrep finding).
Local pre-flight: actionlint 0 (SC2016 suppressed for JS template), Semgrep 0, Trivy fs 0. Trivy fs on pom.xml → Maven Central 429 → skip pom.xml in fs; Java deps covered by image scan.

### [2026-10-22] CI RED — run 39856772509 @ 280e016
lint ✅ test-backend ✅ test-frontend ✅ security ✅ stack ❌: scripts/stack-check.sh Permission denied (exit 126) — exec bit not tracked on Windows. Fix: git update-index --chmod=+x (stack-check.sh, 01-schemas.sh).

### [2026-10-22] CI GREEN — run 39857095772 @ 311dd84
lint ✅ (27 s) test-backend ✅ (36 s) test-frontend ✅ (22 s) security ✅ (66 s) stack ✅ (4 min; stack-check PASS 58 s on ubuntu-24.04, images 0 fixable HIGH/CRIT). Wall time ≈ 4 min.

### [2026-10-22] DONE B5 (Story 1.3) — branch protection on main
User chose: exempt admins. Required checks lint/test-backend/test-frontend/security/stack (strict: branch up to date), PR required (0 approvals — solo dev), stale reviews dismissed, conversation resolution required, no force-push, no deletion, enforce_admins=false.

### [2026-10-22] HANDOFF DevOps → Tester (Story 1.3)
Context: CI green, protection on. Need: prove coverage gate fails builds. Constraints: no code changes kept.

### [2026-10-22] PHASE VERIFY — Story 1.3 PASS
AC: every push runs lint, backend tests, frontend tests, Gitleaks, Semgrep, Trivy → run 39857095772 all green. Gate proof: -Dcoverage.minimum=1.01 → JaCoCo "Coverage checks have not been met" exit 1; Vitest lines threshold 101 → "does not meet global threshold" exit 1 (reverted). Code scanning: Semgrep 0, Trivy 2 LOW (DS-0026 HEALTHCHECK, by design).

### [2026-10-22] PUSH + CI GREEN — feature/s1-skeleton @ 9c571b0 (run 39858005980, 5/5 green)
MILESTONE: Story 1.3 DONE. Sprint 1 remaining: Story 1.4 (Keycloak sign-up/login). Video: N/A (no user-facing flows yet).

### [2026-10-22] CI check — run 39858749115 @ 00686ee: exit=0

### [2026-10-23] PHASE UNDERSTAND — Story 1.4 started
Scope: API = OAuth2 resource server (issuer + audience mizan-api, realm roles → authorities, RFC 9457 401/403, CORS localhost:4200), GET /api/v1/me/quota (cap counting = Story 5.1), /api/v1/admin/** hasRole admin. SPA: OIDC code+PKCE (angular-oauth2-oidc 22.0.2), token in memory, landing → login → /contracts quota chip, logout. Keycloak: brand theme, password blacklist + admin TOTP (deferred from 1.2). Sprint 1 ends here with user-facing flow → Playwright video (rule 9). Env: KEYCLOAK_ISSUER_URI, KEYCLOAK_JWK_SET_URI, MIZAN_CORS_ALLOWED_ORIGINS, MIZAN_QUOTA_DAILY_PER_USER (value TBD by user). Libs: testcontainers-keycloak 4.4.0, @angular/material 22.2.4, Transloco 8.4.0, Playwright 1.64.1.

### [2026-10-23] HANDOFF Orchestrator → Scrum Master (Story 1.4)
Context: 🔴, cap 3. Need: batch plan with specialist handoffs (Security, Backend, DBA n/a, UX, UI, Frontend, Test Architect, DevOps). Constraints: L story; Sprint 1 ends here → video + PR into protected main.

### [2026-10-23] PHASE PLAN — Story 1.4 (awaiting approval)
B1 API security + quota · B2 Keycloak hardening (blacklist, admin TOTP) · B3 Keycloak theme · B4 SPA shell/i18n/landing · B5 SPA auth + contracts/quota · B6 Playwright E2E + video + CI e2e job · B7 docs/env. Then VERIFY, SHIP (PR → main, sprint close).

### [2026-10-23] HANDOFF Scrum Master → Security Engineer (Story 1.4 B1)
Context: plan approved, env confirmed. Need: resource-server design (issuer+audience, role mapping, 401/403 problem details, CORS, headers) + abuse test list. Constraints: stateless, no sessions; Modulith shared module (OPEN).

### [2026-10-23] HANDOFF Security Engineer → Backend Dev (Story 1.4 B1)
Design: explicit JwtDecoder (jwk-set-uri) + validator chain (timestamp 30 s skew, issuer, aud mizan-api); realm_access.roles → ROLE_*; stateless, CSRF off (bearer-only, no cookies); /actuator/health public, /api/v1/admin/** admin, /api/** authenticated, rest denyAll; 401/403 RFC 9457 + WWW-Authenticate; CORS from mizan.cors.allowed-origins (no credentials); CSP default-src 'none', frame-ancestors 'none', Referrer-Policy no-referrer. Tests: validator unit (expired/issuer/aud), slice with jwt(), Testcontainers Keycloak (valid 200, none 401, other realm 401, wrong aud 401, user→admin 403, admin→admin not 401/403).

### [2026-10-23] DONE B1 (Story 1.4) — API security + quota
shared.security: SecurityConfig (stateless, CSRF off w/ rationale, health public, /api/v1/admin/** admin, /api/** authenticated, else denyAll, CORS from props, CSP default-src 'none' + no-referrer), explicit NimbusJwtDecoder + AccessTokenValidators (30 s skew, issuer, aud mizan-api), KeycloakRealmRolesConverter, ProblemDetailsAuthHandler (RFC 9457 + WWW-Authenticate), RFC 9728 metadata customised (authorization_servers = issuer, mTLS-bound false). quota: GET /api/v1/me/quota {limit 3, used 0, remaining 3}. Tests 35 api (+25): validators 6, converter 4, rules 10, Keycloak Testcontainers 7 (valid 200, none 401, tampered 401, other realm 401, no aud 401, user→admin 403, admin→admin 404). Coverage lines 87/87 = 100 %, branches 7/8.
Found: Spring Security 7 adds RFC 9728 resource_metadata to WWW-Authenticate; default metadata lacked authorization_servers and claimed mTLS-bound tokens → customised.

### [2026-10-23] HANDOFF Backend Dev → Security Engineer (Story 1.4 B2)
Context: API security done. Need: password blacklist in Keycloak image + make-admin script with TOTP required action. Constraints: test container must get the same blacklist.

### [2026-10-23] DONE B2 (Story 1.4) — Keycloak hardening
docker/keycloak/password-blacklist.txt (117,572 entries ≥10 chars, lower-cased, from SecLists xato 1M @4c0fd59, MIT, NOTICE file) baked into image at data/password-blacklists/mizan.txt; realm policy + passwordBlacklist(mizan.txt). Test container gets the same file; new test blacklistedPasswordIsRejected ("Password123" → 400). scripts/make-admin.sh (kcadm in container; admin role + CONFIGURE_TOTP; unknown e-mail → exit 1; MSYS_NO_PATHCONV for Git Bash) verified live.
Found: Keycloak 26.8 imports realm during bootstrap AFTER /health/ready is UP (503s meanwhile) → compose healthcheck now requires 200 from /realms/mizan/.well-known/openid-configuration. stack-check --fresh PASS 81 s.

### [2026-10-23] HANDOFF Security Engineer → UX Designer → UI Designer (Story 1.4 B3)
Context: realm hardened. Need: themed Keycloak login pages (login, register, verify email, reset, error) matching docs/ui tokens, fr/ar + RTL. Constraints: extend keycloak.v2, no external font CDN (self-host), minimal templates override (YAGNI).

### [2026-10-23] DONE B3 (Story 1.4) — Keycloak login theme
docker/keycloak/themes/mizan (parent keycloak.v2, CSS-only: no .ftl overrides → all login pages themed, upgrade-safe; RTL from parent template; Keycloak's own fr/ar messages). Direction "notarial calm" (paper bg, ink-green primary, gold card rule, balance mark SVG). Fonts self-hosted (Inter + Noto Sans Arabic variable, OFL, NOTICE). Realm: loginTheme mizan, displayNameHtml bilingual lockup. Screens fr/ar/dark in .recordings/screens.
Self-review fixes: bidi "·" on wrong side → dropped, two-line lockup; dark primary button white on #6fc2ae 2.1:1 → #0b1f1a 8.17:1. All checked pairs ≥ 6.39:1.

### [2026-10-23] HANDOFF UI Designer → UX Designer → Frontend Dev (Story 1.4 B4)
Context: Keycloak themed with brand tokens. Need: SPA shell (Material 22, M3 theme from tokens), Transloco fr/ar + RTL switch, landing per UX doc. Constraints: logical CSS only, self-hosted fonts, same 'notarial calm' direction, no auth yet (B5).

### [2026-10-23] DONE B4 (Story 1.4) — SPA shell, i18n, landing
Material 22.2.4 (M3 palettes generated from #0F5C4C/#C9A24B/#B3261E; filled buttons pinned to exact brand ink), self-hosted Inter + Noto Sans Arabic (@fontsource-variable via angular.json styles), Transloco 8.4.0 (fr default, ar; HTTP loader public/i18n), LanguageService (stored → browser → fr; sets html lang/dir; storage failures tolerated), cdk Dir on shell, skip link, not-legal-advice footer, landing per UX/Copywriter (one CTA, numbered steps, FR-10 notice). Screens fr/ar/dark/ar-mobile, no console errors.
Tests 14, coverage 100 % — after fixing a false 100 %: Vitest only counted imported files; coverageInclude src/app/**/*.ts exposed 77 % lines / 69 % funcs → added loader/routes/config specs.
Fixes from review: toggle lang attr moved to inner span (aria-label stays in page language), dark-mode logo contrast.

### [2026-10-23] HANDOFF Frontend (shell) → Frontend + Security (auth) (Story 1.4 B5)
Context: shell/i18n/landing done. Need: OIDC code+PKCE, tokens in memory, token only to API origin, guard, /contracts with quota chip, logout. Constraints: docs/security §3 (no localStorage for tokens), refresh via refresh token.

### [2026-10-23] DONE B5 (Story 1.4) — SPA auth + contracts
angular-oauth2-oidc 22.0.2: code + PKCE (S256 seen live), ui_locales, prompt=create for sign-up, refresh via refresh token (no iframe), logOut via end_session. TransientOAuthStorage: tokens in memory only; PKCE_verifier + nonce in sessionStorage (prefixed) and cleared after login; RFC 9207 iss param stripped. Token attached by library interceptor only to allowedUrls [apiUrl]. authGuard → login. /contracts: httpResource quota chip with CLDR plurals (Intl.PluralRules; ar zero/one/two/few/many/other), error+retry, empty state. Shell: contracts link/logout vs login. compose mizan-api env: issuer localhost:8180, JWKS keycloak:8080, CORS, quota; .env.example +4 vars.
Live run (real Keycloak + API in compose): login → /contracts "3 analyses restantes aujourd'hui"; storages hold no tokens; Authorization only to :8080; ar plural "3 تحليلات متبقية اليوم"; reload → silent SSO re-login; logout → /contracts shows Keycloak login; 0 console errors.
Fixed from live run: PKCE_verifier/nonce left in sessionStorage; ?iss= left in URL.
Tests web 40 (+26), coverage lines 100 % / branches 98.75 % (src/app/** all files).

### [2026-10-23] HANDOFF Frontend/Security → Test Architect → Tester (Story 1.4 B6)
Context: auth works live. Need: Playwright E2E of AC (sign-up, verify e-mail, login, quota, 401/403, logout) + sprint video + CI e2e job. Constraints: Mailpit API for verification link; tokens only observable on the wire.

### [2026-10-23] DONE B6 (Story 1.4) — Playwright E2E, video, CI job
mizan-web/playwright.config.ts (video on, trace on failure, webServer ng serve, E2E_SLOWMO), e2e/sign-up-and-login.spec.ts mirrors the Gherkin: landing → prompt=create sign-up → verify link via Mailpit API → set password (blacklisted "password123" refused with visible message) → /contracts chip → token observed on the wire, absent from web storage → API 200/401 problem+json/403 → Arabic RTL plural → logout ends session. 3 consecutive local passes (~10 s). Sprint video .recordings/v0.1-2026-10-23.webm (28.9 s, E2E_PAUSE=2000, SLOWMO=200; frames verified with ffmpeg contact sheet). CI job e2e (bake + compose apps+mail + playwright, artifacts: videos/traces).
Finding: Keycloak 26.8 + verifyEmail → no password at registration; VERIFY_EMAIL + UPDATE_PASSWORD required actions (anti pre-hijacking). Flow = sign-up → verify → set password. UX doc to update (B7).

### [2026-10-23] HANDOFF Tester → Tech Lead / PM (Story 1.4 B7 docs)
Context: E2E green, video recorded. Need: ADR-9, ADR-8 table additions, UX flow (verify → set password), security doc statuses, README.

### [2026-10-23] DONE B7 (Story 1.4) — docs
architecture: ADR-9 (auth as built) + ADR-8 rows (oidc/material/transloco/playwright/testcontainers-keycloak). security: STRIDE Spoofing/Tampering-JWT/Elevation Done (1.4), Public repo Done (1.3), cap 3/day. ux: Flow 1 with verify → set password. README: web app, make-admin, E2E, recordings. .env.example done in B5.

### [2026-10-23] HANDOFF Tech Lead → Tester (Story 1.4 VERIFY)
Context: B1–B7 done. Need: clean full verify (backend incl. Testcontainers Keycloak, web unit + lint + format, E2E), coverage gate, security scans. Constraints: stack running locally.

### [2026-10-23] PHASE VERIFY — Story 1.4 PASS
Backend verify GREEN: api 36 + analyzer 4 = 40 tests (incl. 8 Testcontainers Keycloak). Web: 40 tests, lint + Prettier clean. E2E 1/1 (4 local runs green). Security: Semgrep 0, Gitleaks 0 after inline gitleaks:allow on 2 test-fixture passwords, Trivy fs 0, Trivy images api/keycloak 0 fixable HIGH/CRIT, npm audit 0. Manual review: no tokens in logs/storage, token only to API origin, CORS explicit, CSP on API, problem details leak nothing.
Env issue: OneDrive sync locks emptied target/ dirs → mvn clean fails locally; workaround rm -rf then verify (CI unaffected).

### [2026-10-23] CI RED — run 39919684605 @ f0fc08d
lint ✅ test-backend ✅ test-frontend ✅ security ✅ stack ❌ e2e ❌ — diagnosing.

### [2026-10-23] CI GREEN — run 39937561681 @ 5ddaf82
lint ✅ test-backend ✅ test-frontend ✅ security ✅ stack ✅ e2e ✅ (e2e 8 min incl. image build + stack).

### [2026-10-23] SHIP — Sprint 1: required checks on main now include e2e (6 total); opening PR feature/s1-skeleton → main.

### [2026-10-23] MERGED — PR #4 (Sprint 1) into main @ ab60c86 by owner; then owner merged Dependabot #5 (kafka image 4.3.1), #6 (lz4-java 1.12.0), #7 (Maven 3.10.0), #8 (typescript-eslint 8.71.2)
Intermediate main runs cancelled by concurrency (superseded). Final main run 39940671815 @ e7e4869: 6/6 GREEN. Maven 3.10.0 SHA-256 from Dependabot re-verified (Central SHA-512 match).

### [2026-10-23] MILESTONE — Sprint 1 DONE (Stories 1.1–1.4)
Video: .recordings/v0.1-2026-10-23.webm (local, git-ignored; CI artifact e2e-videos-and-traces on every run).

### [2026-10-23] RETROSPECTIVE — Sprint 1
- **Went well**: every gate caught something real before it shipped (Enforcer convergence, honest coverage, Trivy, E2E against real Keycloak); live browser runs found defects unit tests could not (OIDC leftovers, Keycloak readiness, deferred password).
- **Went badly**: two "100 %" coverage reports were false until measured over all files; a reused local `ng serve` hid a build break that only CI's clean run exposed; heredoc-heavy shell commands failed twice on Git Bash.
- **Change for Sprint 2**: always run `npm run build` (not only tests) before pushing web changes; never reuse a running dev server for E2E before a push; check coverage `include` whenever a new source folder is added; write multi-file changes with the file tool, not shell heredocs.

### [2026-10-23] SPRINT 2 START — main green @ da8ae8f (run 39941602238). Branch feature/s2-upload. Phase: UNDERSTAND (Stories 2.1, 2.2, 4.2).

### [2026-10-23] PHASE UNDERSTAND — Sprint 2 (2.1 upload/validate/extract, 2.2 upload screen, 4.2 history & delete)
API: POST /api/v1/contracts (multipart file + language fr|ar|ary → 202 {contract, analysis PENDING}), GET /api/v1/contracts (newest 20, more on demand), GET /api/v1/contracts/{id} (owner-scoped; 404 otherwise), DELETE /api/v1/contracts/{id} (cascade). PDF rules FR-2: magic bytes, ≤ 10 MB (413), ≤ 30 pages, text layer required; store text only (ADR-5). Persistence: JPA + Flyway V1 (contracts, analyses, clause_flags) in schema mizan as mizan_app; Testcontainers Postgres 18. Out of scope (later stories): Kafka publish (3.1), quota counting (5.1), analysis view content (4.1).
Libs: PDFBox 3.0.8, Flyway 12.4.0 / Hibernate 7.4.13 / pgjdbc 42.7.14 (Boot BOM).
New env: SPRING_DATASOURCE_URL / _USERNAME / _PASSWORD for mizan-api (reuse MIZAN_DB_PASSWORD).

### [2026-10-23] HANDOFF Orchestrator → Scrum Master (Sprint 2)
Context: 🔴 chosen. Need: batch plan with DBA, Security, Backend, DevOps, UX/UI, Frontend, Tester handoffs. Constraints: ClamAV signature download is slow (stack 120 s target), fetch backend has no upload progress, env defaults for datasource pending.

### [2026-10-23] PHASE PLAN — Sprint 2 (awaiting approval)
B1 persistence · B2 upload + PDF hardening · B3 list/get/delete + IDOR · B4 ClamAV + rate limit · B5 upload screen · B6 history + delete UI · B7 E2E/video/CI/docs. Then VERIFY, SHIP (PR → main).

### [2026-10-23] HANDOFF Scrum Master → DBA (Sprint 2 B1)
Context: plan approved. Need: Flyway V1 per docs/database §3–4 in schema mizan, JPA mapping validated against it, Testcontainers Postgres for all @SpringBootTest. Constraints: app connects as mizan_app (owns schema mizan, cannot create schemas); ddl-auto validate.

### [2026-10-23] DONE B1 (Sprint 2) — persistence
Deps: data-jpa, flyway (+ flyway-database-postgresql), pgjdbc, PDFBox 3.0.8 (parent pin), testcontainers-postgresql, data-jpa-test. V1__contracts_analyses_flags.sql per DB doc. Entities Contract/Analysis (UUIDv7 via Hibernate VERSION_7, micros-truncated timestamps for keyset), Language (fr/ar/ary converter), AnalysisStatus; owner-scoped ContractRepository. ddl-auto=validate, open-in-view off, flyway create-schemas false. Tests: config/application.yml jdbc:tc:postgresql:18.6-alpine for every Spring test; PersistenceTests 6 (UUIDv7, owner scoping, CHECK page_count/language/status, cascade). API 42 tests green. Live: compose mizan-api migrated as mizan_app (all tables owned by mizan_app), Hibernate validate OK. compose + .env.example: SPRING_DATASOURCE_*.

### [2026-10-23] HANDOFF DBA → Security Engineer → Backend Dev (Sprint 2 B2)
Security design for upload: order size → magic → PDFBox load (mixed memory 16 MB + temp files) → encrypted reject (incl. owner-password-only) → pages ≤ 30 before extraction → text (strip NUL) → scan heuristic (< 20 non-space chars/page avg). File name: last path segment, NFC, drop control/bidi-override/zero-width chars, ≤ 255, fallback. Problem types urn:mizan:problem:{slug}; 413 also for servlet MaxUploadSizeExceeded. Audit line ids only (no file name, no text). PDF bytes never persisted; multipart temp file is container-managed and deleted after the request.

### [2026-10-23] DONE B2 (Sprint 2) — upload + PDF hardening
POST /api/v1/contracts (multipart file + language) → 202 + Location, {id, fileName, pageCount, createdAt, analysis{id, language, status PENDING}}. PdfInspector: size → %PDF- magic → PDFBox loadPDF(mixed 16 MB + temp) → isEncrypted (incl. owner-only) / InvalidPasswordException → pages 0/ > 30 before extraction → text (NUL stripped) → < 20 visible chars/page = scanned. FileNames.sanitize: last segment, NFC, drop Cc/Cf/unassigned/private/surrogates (bidi overrides, ZWSP, BOM, NUL), ≤ 255 code points, fallback. UploadProblem types urn:mizan:problem:{not-a-pdf,too-large(413),too-many-pages,no-text-layer,encrypted,unreadable,bad-language}; servlet MaxUploadSizeExceeded → too-large; spring.mvc.problemdetails on; multipart 10 MB / 11 MB, threshold 0. Audit logger "audit": ids, pages, language only.
Tests: API 83 (+41: inspector 12, file names 19, upload HTTP 10 — 202 + text stored + no bytea column, 5 refusals store nothing, 11 MB → 413, missing file, unauthenticated). Coverage api 99.6 % lines; PdfInspector 16/16 branches.

### [2026-10-23] HANDOFF Backend Dev (B2) → Backend Dev + Tester (Sprint 2 B3)
Context: upload done. Need: keyset list (opaque cursor, 20/page, latest analysis per contract in 1 query), GET/DELETE by id owner-scoped (404 for foreign and missing alike), IDOR suite auto-discovering /{id} endpoints. Constraints: no find-by-id without owner.

### [2026-10-23] DONE B3 (Sprint 2) — list / get / delete + IDOR
GET /api/v1/contracts?cursor= → {items[20, latest analysis each], nextCursor}; native keyset (created_at, id) < (…) on idx (owner_sub, created_at DESC, id DESC), LIMIT 21 to detect more; latest analyses for a page in 1 query (IN). Opaque base64url cursor (micros|uuid); invalid → 400 urn:mizan:problem:bad-cursor. GET /{id}, DELETE /{id} (204, JPQL bulk delete + DB cascade, audit line); foreign and missing both 404 urn:mizan:problem:contract-not-found with identical bodies. {h-schema} in native SQL (superuser test conn has no mizan search_path).
Tests: API 95 (+12: history 8 — 25 → 20+5, 21 same-timestamp rows no skip/dup, latest analysis, empty, no analysis, delete cascade + 404 + repeat 404, tampered cursors, bad uuid; IDOR 4 — every /{id} endpoint auto-discovered from handler mappings → 404 for bob without leaking, rows untouched, bob's list empty, foreign == missing). Coverage api 99.7 % lines / 93.9 % branches.
Fix: PersistenceTests raw query not scoped → failed once other classes committed rows (shared DB); now scoped by id.

### [2026-10-23] HANDOFF Backend Dev → DevOps + Security Engineer (Sprint 2 B4)
Context: CRUD + IDOR done. Need: ClamAV (compose profile av, clamd INSTREAM client, 422 malware-detected, skip+warn when MIZAN_CLAMAV_HOST unset) and per-user upload rate limit (429 + Retry-After). Constraints: never write PDF to disk; EICAR must not appear literally in the repo (Defender/Gitleaks).

### [2026-10-23] DONE B4 (Sprint 2) — ClamAV + rate limit
ClamdClient (INSTREAM over socket, 64 KiB chunks, connect 2 s / read 60 s, reply ≤ 4 KiB, never touches disk), MalwareScanner runs BEFORE PdfInspector: host unset → skip + start-up WARN (owner choice); host set but unreachable → 503 scanner-unavailable (fail-closed, see decisions); infected → 422 malware-detected + audit warn with signature. UploadRateLimitFilter: Bucket4j 8.21.0 token bucket per subject (Caffeine, 10 min idle expiry, 100 k max), default 10/min (MIZAN_UPLOADS_PER_MINUTE), after Security / before MVC multipart, 429 rate-limited + Retry-After + RateLimit-Remaining. compose: clamav/clamav:1.5.4 in profile av (clamav-db volume), api depends_on clamav required:false. .env.example: MIZAN_UPLOADS_PER_MINUTE, MIZAN_CLAMAV_HOST.
Tests: API 106 (+11; FakeClamd speaks real INSTREAM: chunking, infected, clamd error, unreachable, disabled; HTTP: 422 stores nothing, clean scanned once, 4th upload 429 + Retry-After while other user OK, reads not limited).
Live (real ClamAV 1.5.4, healthy in 1m24 incl. signatures): EICAR (base64-decoded, piped, never on disk) → 422 + audit signature=Eicar-Test-Signature; 10 clean uploads 202 (RateLimit-Remaining 9→0), 11th 429 Retry-After 2; history 10 items. Temp Keycloak client created for the check and deleted. ClamAV stopped afterwards (RAM).

### [2026-10-23] HANDOFF Security/DevOps → UX → UI → Frontend (Sprint 2 B5)
UX (docs/ux §4 Upload wireframe + §5 states): title + quota chip, drop zone 'Drop a PDF here or [Choose a file]' with limits line, language select, Analyze; loading 'Reading PDF…' (+ progress), inline errors per problem type, selection kept, success → /contracts/:id. UI: same tokens, logical props, focus ring, dashed rule drop zone (no card), RTL. Frontend: XHR backend (upload progress), ContractsApi service, routes contracts/new + contracts/:id (guarded).

### [2026-10-23] DONE B5 (Sprint 2) — upload screen + contract page
SPA: XHR backend (withFetch removed: no upload progress with fetch). ContractsApi (upload with progress events, history cursor, url, delete; problemSlug() maps urn:mizan:problem:*). /contracts/new: label-wrapped focusable file input (aria-describedby limits+error, aria-invalid), drag & drop, client pre-checks (type, > 10 MB), language mat-select defaulting to UI language (fr/ar/ary), determinate progress bar, per-slug fr/ar messages incl. Retry-After, selection kept; retryable errors (rate-limited, scanner-unavailable, generic) re-enable Analyze, final ones need another file; size in Ko/Mo. /contracts/:id (input binding): name dir=auto, pages, language, StatusChip (words + shape, not colour alone), 404 → not found, other errors → retry. Contracts page CTA. Routes contracts/{'',new,:id} under one guard.
Bugs found & fixed: (1) upload.spec never ran (@angular/animations import; my grep hid "Failed Suites" — now always check exit code); (2) FileList.item() vs test arrays → index access; (3) deep link after reload/login landed on /contracts — requested path now carried in OIDC state, restored before first navigation only if same-origin ("/x", not "//", "/\", absolute) with tests; (4) Analyze stayed disabled after retryable errors; (5) "0.0 Mo" for small files.
Live: login → upload page; renamed text file refused by API (not-a-pdf) and kept; real PDF in Darija → /contracts/{id} "1 page · Darija · En attente"; cold deep link /contracts/new survives login and reload (silent SSO); Arabic RTL default language العربية; 0 console errors.
Tests web 74 (+23), exit 0; coverage lines 100 % / branches 97 %.

### [2026-10-23] HANDOFF Frontend (B5) → UX → Frontend (Sprint 2 B6)
UX: docs/ux §5 History states (empty + CTA, loading skeleton, error + Retry, rows with status chips), Flow 3 delete (confirm 'This removes the text and all analyses' → row gone + snackbar). UI: rows reflow to cards < 768 px; delete is a labelled text button (no icon font). Frontend: signals state, keyset load more, MatDialog + MatSnackBar.

### [2026-10-23] DONE B6 (Sprint 2) — history + delete UI
Contracts page: history list (ruled rows → stacked blocks < 768 px), name link dir=auto, Intl date in UI language, pages, StatusChip, labelled delete button; keyset "load more" via nextCursor; loading / empty (+ CTA) / error states; retry re-requests the page that failed (first or next) and keeps shown rows. Delete: MatDialog ConfirmDelete (file name + "text and all analyses") → DELETE → row removed + snackbar; cancel = no request; failure keeps row + snackbar. fr/ar strings.
Live: 11 rows, real dialog in Arabic → deleted, snackbar "تم حذف العقد.", 10 rows; 0 console errors.
Found live: signed-in toolbar 459 px wide at 390 px (fr) / overflow left (ar) → < 480 px: brand word visually hidden (still the link's accessible name), tighter paddings; verified scrollWidth = 360 at 360 px fr/ar.
Tests web 82 (+8 contracts, +1 dialog), exit 0; lines 100 % / branches 97.3 %. lint/format/build exit 0.

### [2026-10-23] HANDOFF Frontend → Test Architect → Tester → DevOps → Tech Lead (Sprint 2 B7)
Need: E2E upload (server-rejected, malware when E2E_AV, accepted Darija) → contract page → history → delete → API 404; sign-up steps shared; sprint video; CI e2e with av profile + cached signatures; ADR-10, DB doc index, README.

### [2026-10-23] DONE B7 (Sprint 2) — E2E, video, CI, docs
E2E: support/session.ts (sign-up helper, token captured on the wire), support/files.ts (text PDF built in code, fake PDF, EICAR decoded at run time, gitleaks:allow), upload-history-delete.spec.ts (empty CTA → fake PDF refused by API & kept → [E2E_AV] EICAR blocked → Darija PDF → page PENDING → history row → confirm delete → snackbar → empty → API 404 contract-not-found). Local: 2/2 without AV (25.8 s), 2/2 with real ClamAV (53 s). Video .recordings/v0.2-2026-10-23.webm (42 s, 2 tests concatenated, frames verified). CI e2e: av profile, E2E_AV=1, weekly actions/cache of ClamAV DB via CLAMAV_DB bind mount. Docs: ADR-10, ADR-8 row (PDFBox/Bucket4j/ClamAV), DB doc index + history query, README (av profile, status). ClamAV stopped after, .env reset.

### [2026-10-23] HANDOFF Tech Lead → Tester (Sprint 2 VERIFY)
Need: clean backend verify, web test/lint/format/build, E2E (done 2/2 ± AV), coverage gate, Semgrep/Gitleaks/Trivy. Rule from Sprint 1 retro + B5: judge by exit codes.

### [2026-10-23] PHASE VERIFY — Sprint 2 PASS (exit codes)
Backend ./mvnw verify exit 0: api 106 + analyzer 4 = 110 tests, lines 99 % / branches 91 %. Web: test exit 0 (82, lines 100 % / branches 97.3 %), lint 0, format 0, build 0, npm audit 0. E2E 2/2 without AV and 2/2 with real ClamAV. Semgrep 0, Gitleaks 0, Trivy fs 0, Trivy images api/analyzer 0 (fixable HIGH/CRIT).
Found and fixed during VERIFY: (1) Enforcer convergence failed only in coverage-report (aggregator merges two deployables' classpaths: errorprone 2.49/2.50, antlr 4.13.2/4.13.1) — hidden while building -pl mizan-api; aggregator now keeps Java/Maven rules only, apps still enforce convergence. (2) Parallel image builds raced on the shared BuildKit m2 cache → sharing=locked; 2 cold parallel builds green. (3) A real U+202E char in ContractUploadTests source (google-java-format turns the \u escape back into the char) → built from code point; repo-wide bidi scan clean. (4) unencrypted-socket ×3 (clamd has no TLS; in-network only; loopback tests) → justified nosemgrep on the preceding line (GJF re-wraps trailing comments).

### [2026-10-23] CI GREEN — run 39981858772 @ 43cd37e: lint, test-backend, test-frontend, security, stack, e2e (with ClamAV) all success.

### [2026-10-23] RETROSPECTIVE — Sprint 2
- **Went well**: live checks against the real stack (ClamAV EICAR, rate limit, real dialog, 360 px phones, cold deep links) found defects no unit test would; IDOR suite by endpoint discovery future-proofs ownership checks; CI green on first push.
- **Went badly**: I reported "51 passed" while the run had exited 1 (a suite never loaded and my grep hid it); building -pl mizan-api hid an aggregator-only Enforcer failure until VERIFY; shell/sed escaping broke edits several times.
- **Change for Sprint 3**: judge every run by exit code; always run the full reactor (not -pl) before declaring a batch done; make multi-line or escape-heavy edits with the file tools, not sed.

### [2026-10-23] PUSH + PR #10 (feature/s2-upload → main) — checks:      10 pass       4 pending 

### [2026-10-23] PR #10 unblocked — code-scanning bot opened 3 review threads for Semgrep unencrypted-socket (reported despite nosemgrep); branch rule requires conversation resolution. Alerts 3/4/5 dismissed as won't fix with written justification (clamd plain TCP in-network; loopback test doubles), threads resolved. No rule weakened.

### [2026-10-26] SETUP — Claude API key `mizan-v2-dev-2` created (expires 2026-11-25), stored in gitignored .env (ANTHROPIC_API_KEY). Auth verified (count_tokens → credit-balance error, not auth error). Org monthly spend limit set to $3. Unused key `mizan-v2-dev` left to expire. Credits: $0 — user to top up.

### [2026-10-26] SETUP — Credits added by user. Live test call to claude-haiku-5-5 succeeded (21 in / 7 out tokens). Claude API ready; $3/month cap active.

### [2026-10-26] PLAN — Sprint 3 (🔴) on feature/s3-analysis, awaiting owner approval
B1 outbox→Kafka (3.1, ~4h) · B2 analyzer core (3.2, ~6h) · B3 idempotent apply (3.3, ~3h) · B4 🔴 extras: per-user daily cost budget enforced in API at publish (MIZAN_AI_DAILY_BUDGET_USD, default $0.50), system-prompt caching, schema contract tests, admin DLT replay screen (first to slip) (~7h) · B5 verify/ship (~3h). Total ~23h. Languages fr/ar/ary (not en). Budget moved analyzer→API (analyzer stateless) — pending owner OK.

### [2026-10-26] APPROVED — Sprint 3 plan approved by owner (incl. budget in API). EXECUTE B1 started. HANDOFF Scrum Master → Backend Dev.

### [2026-10-26] B1 DONE — Story 3.1 outbox → Kafka (feature/s3-analysis, uncommitted)
Deps: modulith-starter-jdbc, modulith-events-kafka, starter-kafka; Flyway V2 event_publication (schema mizan). AnalysisRequested (schemaVersion 1, @Externalized key=contractId) published in upload tx. Topic contract.analysis-requested (3 partitions). completion-mode delete (no contract text left in registry), republish on restart, StalePublicationSweep every 1 min (off in tests). JSON via JacksonJsonSerializer, no __TypeId__ header (Modulith enable-json off — its converter forces type headers). Tests: OutboxTests ×2 (exactly one keyed message; broker paused → FAILED publication → resubmit → exactly one). Shared Kafka Testcontainer via spring.factories. mizan-api verify: 108/108 green, exit 0.

### [2026-10-26] B2 DONE — Story 3.2 analyzer worker (uncommitted)
ContractAnalyzer: ChatModel called directly (no template engine — braces in contracts), system prompt per fr/ar/ary, contract in <contract> block with closing tag defused, native structured output (outputSchema), OutputValidator limits, invalid answer retried once then InvalidOutputException; tokens summed across attempts. Model + max tokens set per request from mizan.analyzer.* (MIZAN_AI_MODEL/_MAX_TOKENS). SDK max-retries 0, timeout 5 min. Listener publishes analysis-completed (sync send). DefaultErrorHandler: 3 retries exp back-off (2/6/18 s), InvalidOutputException not retried; recoverer publishes analysis-failed (reason invalid-output | model-unavailable) then DLT contract.analysis-requested.DLT; unreadable messages → DLT as raw bytes. Metrics mizan.analysis.outcomes / .tokens. Tests: 33 green (Prompts, OutputValidator, ContractAnalyzer, AnalysisFlowTests ×4 over Testcontainers Kafka). Live test (tag live, excluded by default): PASS on claude-opus-5-5, 1358 in / 1823 out, 5 flags, ~$0.04.

### [2026-10-26] B3 DONE — Story 3.3 idempotent apply (uncommitted)
AnalysisResultListener (completed/failed topics, per-listener JSON type, ErrorHandlingDeserializer) → AnalysisResultService: one conditional JPQL UPDATE (id + contract_id + status IN PENDING/ANALYZING, version+1) is the idempotency guard; flags saved via new ClauseFlag entity in model order (blank correction → NULL); 0 rows → logged and dropped. DefaultErrorHandler FixedBackOff(1 s ×3) then skip. API also declares result topics (idempotent). Tests AnalysisResultTests ×3 (duplicate applied once, late result can't overwrite FAILED, unknown/wrong-contract/unreadable dropped and partition not blocked). OutboxTests crash case relaxed to at-least-once (paused-broker buffered send was replayed → real duplicate; ADR-4). Full reactor verify green: API 111, analyzer 33.

### [2026-10-26] COMMIT — 3d1a344 B1–B3 checkpoint on feature/s3-analysis (not pushed)

### [2026-10-26] B4.1 DONE — per-user daily spend budget (API)
SpendBudget checks at upload (before scan/parse): today's (Africa/Casablanca) analyses tokens × prices ≥ MIZAN_AI_DAILY_BUDGET_USD (0.50) → 429 urn:mizan:problem:budget-exceeded, audited. Prices MIZAN_AI_INPUT/OUTPUT_USD_PER_MTOK (4/20, Opus 5.5). Clock bean. fr/ar messages + PROBLEM_SLUGS. Tests: SpendBudgetTests ×5, web upload spec row; web 83/83.

### [2026-10-26] B4.2 DONE — system prompt caching
AnthropicCacheOptions SYSTEM_ONLY (5 min TTL). Input tokens reported = input + cache read + cache write (Spring AI promptTokens excludes cache). Live check on Haiku 5.5 (PromptCacheLiveTests, tag live): 1st call write=1049, 2nd read=1049 → prefix caches. Opus economics: ~$0.004 saved per hit, ~$0.001 extra per write.

### [2026-10-26] B4.3 DONE — Kafka wire contract tests
docs/schemas/kafka/analysis-{requested,completed,failed}.v1.schema.json (JSON Schema 2020-12, generated by victools from the analyzer's records). WireSchemas helper (same in both apps) asserts each side's records generate exactly the committed schema; -Dschemas.write=true rewrites after an intended change. API 4 tests (incl. negative: renamed field fails), analyzer 3.

### [2026-10-26] B4.4 DONE — admin dead-letter list + retry
contracts: public AnalysisRetry (statuses, retry FAILED→PENDING + republish via outbox from stored text; deleted contract → not found), Analysis.retry(). admin: DeadLetterReader (assign/seek, no group, no commit; ids/language/error from kafka_dlt-* headers; never the text; newest 100), GET /api/v1/admin/dead-letters, POST /api/v1/admin/analyses/{id}/retry (202 | 404 analysis-not-found | 409 analysis-not-failed), audited. Web: realmRoles() from access token → AuthService.isAdmin, adminGuard, /admin/dead-letters page (table, status chip, retry, fr/ar), admin nav link. Tests: DeadLetterTests ×5 (incl. 403 for users, no text leak), StalePublicationSweepTests, web +11 (94). Lint/format/build clean.

### [2026-10-26] B4 DONE — full reactor verify green: API 126, analyzer 37, web 94; line coverage 96.5% (gate 80%).

### [2026-10-26] VERIFY — security review of sprint diff: no HIGH/MEDIUM findings
Checked admin authz (403 tests), DLT view never returns text, Kafka deser (no type headers, fixed default types), result UPDATE scoped by id+contract_id, JPQL params, prompt built without templates, outbox completion-mode delete, secrets only via env, logs ids-only. Notes below the bar → risks.md.

### [2026-10-26] DOCS — ADR-6 amended (no sampling params, ChatModel + outputSchema, per-request model, caching); architecture §5 adds DLT + schema files.

### [2026-10-26] VERIFY — E2E on the real stack + VIDEO_RECORDED
Stack (apps+mail) found 3 deploy bugs no unit test could: API had no KAFKA_BOOTSTRAP_SERVERS in compose; Modulith CREATE SCHEMA as mizan_app (→ hikari.schema); analyzer auto-created a 1-partition request topic (→ declared in analyzer, allow.auto.create.topics=false). New e2e/analysis-and-admin.spec.ts: real Opus analysis → history "Terminée" in ~30 s (opt-in E2E_CLAUDE=1; 1165/1549 tokens ≈ $0.036), admin link/route only for admins (role granted via Keycloak admin API). 4/4 passed with E2E_CLAUDE, 3 passed + 1 skipped without (CI). VIDEO_RECORDED .recordings/v0.3-2026-10-26.webm (70 s: sign-up/login, upload/history/delete, analysis completes, admin DLT screen); end frames checked. Final verify: API 126, analyzer 37, web 94, lint/format/build clean, coverage 96.5%.

### [2026-10-26] PUSH — feature/s3-analysis @ 5895e41 (3d1a344, 5895e41). CI monitoring started.

### [2026-10-26] CI RED — PR run 40327310364 job "stack" failed; diagnosing (other jobs green).

### [2026-10-26] CI — runs 40327173235 (push) / 40327310364 (PR): all jobs green except stack (Trivy, base-image CVE). Fix pushed. Note: gh run watch exit code was unreliable here; judge by run conclusion.

### [2026-10-26] CI GREEN — 469cc39: push 40330206272 + PR 40330462126, 6/6 jobs success. SHIP done for Sprint 3 (PR #11 open, awaiting owner merge).

### [2026-10-26] RETROSPECTIVE — Sprint 3
- **Went well**: the live test and the real compose stack caught 4 bugs no stub/Testcontainers test could (wrong model, CREATE SCHEMA privilege, missing Kafka env, 1-partition topic); judging every run by exit code/conclusion; jar inspection (javap) answered library questions without guessing.
- **Went badly**: bash heredocs with apostrophes/backslashes failed 3 times (wasted turns); `gh run watch` exit code looked green on a red run; drift check first attempted by breaking compile.
- **Change for Sprint 4**: write files with the Write tool, never heredocs with quotes; read CI conclusion via `gh run view --json`; run the compose stack once per sprint before VERIFY, not only at recording time; tests should run as the least-privilege DB user.

### [2026-10-26] PLAN — Sprint 4 (🔴) on feature/s4-results, awaiting owner approval
B1 caps+usage (V3 daily_usage w/ tokens, atomic upsert per-user 5 / global 20, refund on FAILED, budget from daily_usage, analysis-failed v2 w/ tokens) ~5h · B2 live status (analysis-started → ANALYZING, contract.analysis-status broadcast w/ per-instance group, SSE endpoint owner-checked, fetch-based stream reader (no token in URL), stepper, 3 s polling fallback) ~7h · B3 analysis view ~5h · B4 re-analyze tabs ~3h · B5 admin stats + SVG charts ~5h · B6 axe audit, verify, video v0.4, ship ~4h. Total ~29h.

### [2026-10-26] CI — main @ 6f000f1 (merge of PR #11) green, run 40332252736. Sprint 3 fully closed.

### [2026-10-26] APPROVED — Sprint 4 plan approved by owner. EXECUTE B1 started. HANDOFF Scrum Master → DBA + Backend Dev.

### [2026-10-26] B1 DONE — Story 5.1 caps + usage (feature/s4-results, uncommitted)
V3 daily_usage (count + input/output tokens; owner '*' = global row). quota module public API DailyUsage: check (pre-scan), reserve (global then user conditional upserts, in upload tx → refused files give the unit back), refund on FAILED, recordTokens on complete/fail (day of request, Casablanca); spend budget now reads daily_usage (survives deletion). /me/quota real (remaining also bounded by global). Problems quota-exceeded / global-quota-exceeded (fr/ar). analysis-failed v2 with tokens (analyzer carries tokens of invalid attempts; API accepts v1 without them — Jackson 3 rejects missing primitives, caught by test). Caps 5/20 in env, compose passthrough. Tests: DailyCapsTests ×7 incl. 10 parallel uploads at 4 → exactly 1×202 + 9×429; flow test asserts v2 tokens. Verify: API 128, analyzer 37, web 96; lint/format clean.

### [2026-10-26] COMMIT — 4b2a088 B1 checkpoint (not pushed). EXECUTE B2 started.

### [2026-10-26] B2 DONE — Story 3.4 live status (uncommitted)
Analyzer publishes contract.analysis-started (schema v1, before the model call). API: markAnalyzing (PENDING only — late/repeated started never regresses), AnalysisStatusChanged (@Externalized → contract.analysis-status) on started/complete/fail/admin retry; StatusStreams registry + per-instance consumer group mizan-api-status-${random.uuid} (latest), heartbeat 15 s, 5 min timeout; GET /api/v1/contracts/{id}/events owner-checked (404/401), current status first; stream carries ids + status only. Web: StatusStream (fetch + bearer header, no token in URL; parseSse), fallback polling every 3 s (exhaustMap, injectable POLL_MS), AnalysisStepper (words + shapes, aria-current, reduced motion), detail page follows live status then reloads on final. Tests: LiveStatusTests ×4 (incl. outbox→Kafka→SSE round trip, group id per instance), IDOR auto-covers /events, analyzer flow asserts started; web 109. Verify: API 132, analyzer 38, web 109, lint/format clean.

### [2026-10-26] COMMIT — 2d08b50 B2 checkpoint (not pushed). EXECUTE B3 started.

### [2026-10-26] B3 DONE — Story 4.1 analysis view (uncommitted)
API: GET /api/v1/contracts/{id}/analyses/{analysisId} (owner-checked; 404 contract-not-found / analysis-not-found; summary, status, failureReason, times, flags in model order; no model/tokens). IDOR suite now substitutes Alice's real analysisId (fails loudly on unknown path vars). Web: AnalysisResultView — summary + inline not-legal-advice note, flags sorted HIGH→MEDIUM→LOW (model order within), filter chips with counts (levels present only; deselect → All), expansion panels (clause, why, suggestion + Copy via navigator.clipboard with failure message), risk = word + CSS shape, dir/lang from analysis language (ar/ary RTL), desktop 1:2 grid. Detail page loads the result when COMPLETE, keyed on a URL computed so the post-completion reload doesn't fetch twice (found by test). Tests: AnalysisViewTests ×3, web 115.

### [2026-10-27] HANDOFF Frontend Dev (B3) → Backend Dev (B4)
Context: B3 analysis view committed (ed4e412). Need: Story 4.3 POST /contracts/{id}/analyses + detail analyses[]. Constraints: architecture §5 endpoint, quota check+reserve like upload, owner 404, outbox via AnalysisRequested.

### [2026-10-27] B4 design defaults — 202 + Location; 409 analysis-in-progress (any PENDING/ANALYZING on the contract), 409 already-analyzed (COMPLETE in that language; FAILED may be re-requested); contract row PESSIMISTIC_WRITE during the check; quota slugs reused (429); GET /{id} adds analyses[] newest first.

### [2026-10-27] B4 DONE — Story 4.3 re-analyze in another language
API: POST /api/v1/contracts/{id}/analyses {language} → 202 + Location; contract row PESSIMISTIC_WRITE; 409 analysis-in-progress / already-analyzed (FAILED language may be re-requested); quota check+reserve (429 slugs reused); outbox AnalysisRequested from stored text; audit action=contract.reanalyze. GET /{id} adds analyses[] newest first. IDOR suite now sends a valid JSON body so only the owner check can refuse. Web: one tab per language (newest result, else newest analysis — a later failed admin retry never hides a result), status in tab label, "Analyser dans une autre langue" menu (missing languages, only when nothing runs and a result exists), refusal messages (fr/ar). Found by test: tab choice must prefer COMPLETE over a newer FAILED. Tests: ReanalysisTests x7 (incl. 5 parallel → exactly 1x202 + 4x409). Verify: mvn verify green (API 147, analyzer 40 per surefire reports), web 119, lint/format/build clean.

### [2026-10-27] HANDOFF Backend+Frontend (B4) → Backend Dev + UI Designer (B5)
Context: B4 committed (d6e9e61). Need: Story 5.2 admin stats (14-day per-day analyses, status split, failure rate, risk split, tokens today, global cap left) + SVG charts. Constraints: admin-only (/api/v1/admin/**), ids/aggregates only — no contract text; charts first to slip.

### [2026-10-27] B5 backend DONE — GET /api/v1/admin/stats (admin only): from/to, 14 days × status counts (zero-filled), status totals, failureRate (FAILED/finished, null when none), risk split of flags in window, today (global analyses/cap/remaining/tokens/spentUsd). Module APIs: contracts.AnalysisStatistics, quota.DailyUsage.globalToday(). StatsTests ×4 (boundary, window edges, 403/401, no text/owner), DayBoundaryTests ×2. Found by test: JDK tzdata drift (see issues.md).

### [2026-10-27] B5 DONE — Story 5.2 admin statistics
Web: /admin (admin guard) is now the admin landing page (nav link moved; DLT linked from it): 4 stat tiles (today vs global cap with meter, tokens in/out, est. spend, 14-day failure rate), DailyChart component (14-day stacked columns done→in progress→failed, legend with totals, hover+focus tooltip, dim others, table view, width measured by ResizeObserver so text stays real-size, bar ≤24px and ≤60% of slot, label stride by room), risk split as single-hue bars with value at the tip. Rendered and checked on the real stack: light, dark, hover, Arabic RTL, 375px (no horizontal scroll). Found by looking: SVG viewBox scaling made ticks 19px on desktop / ~4px on phone → pixel-width layout; risk values detached → at tip; style budget → chart split into its own component. Sprint-1 placeholder tests (admin/stats → 404) updated to 200. Verify: mvn verify green (API 153, analyzer 40), web 130, lint/format/build clean (no budget warning). E2E admin spec updated for /admin.

### [2026-10-27] HANDOFF Backend+UI (B5) → Tester + Security Engineer + DevOps (B6)
Context: B1–B5 committed (408085d). Need: stuck-PENDING check, axe audit on new pages, security review of sprint diff, coverage gate, real-stack E2E, video v0.4, push, CI green, PR. Constraints: E2E_CLAUDE opt-in costs cents; CI never calls Claude.

### [2026-10-27] VERIFY — security review of the Sprint 4 diff (main...HEAD)
Fixed MEDIUM: no cap on open SSE streams — one account could hold thousands of 5-min connections and exhaust Tomcat (default 8192) → StatusStreams.MAX_PER_USER = 10, atomic reserve per subject, 429 too-many-streams, page falls back to 3 s polling (client already treats non-OK as fallback); test oneUserCannotHoldMoreThanTheCapOfOpenStreams. Checked, no finding: re-analyze owner 404 + row lock + quota + 409s + audit (ids only); stats admin-only (403/401 tests), aggregates only (test asserts no text/file name/owner/contract id), SQL fully parameterized (WINDOW is a constant); SSE carries ids+status only, owner-checked, no token in URL; web has no innerHTML/bypassSecurityTrust/eval, model text rendered by interpolation; dayOf params bound; new dep @axe-core/playwright 4.13.0 dev-only, npm audit (prod) 0.

### [2026-10-27] DOCS — architecture §5 (result, re-analyze 409s, stats, DLT rows; SSE cap), ADR-7 amendment (analysis-started, per-instance fan-out, fetch+bearer, polling, 10 streams/user); security STRIDE Repudiation / IDOR / DoS → Done in app; database: PostgreSQL decides the day (tzdata drift).

### [2026-10-27] VERIFY — real-stack E2E + accessibility + VIDEO_RECORDED
New e2e/results-and-stats.spec.ts: (opt-in E2E_CLAUDE) upload → stepper reaches Terminée via SSE alone → result (summary, note, flags) → axe fr → re-analyze in Arabic → 2nd tab selected, menu gone while running → Terminée live → RTL result → axe ar → French tab ltr → history Terminée; (always) axe WCAG 2.2 AA on history, upload, pending contract, admin stats fr+ar, keyboard tooltip, table view. axe found 1 serious: aria-label on rects inside svg role=img (children presentational → days unreachable) → svg role=group, day hit targets role=img, marks/ticks aria-hidden; pinned in unit spec. Sprint 3 Claude test folded into the new spec (it reloaded instead of following live). Results: Claude test PASS (run 1, 2 real calls); other 4 PASS after fixing stale B1/B2 assertions (cap 3→5 in fr/ar/API, stepper instead of chip); analyzer stopped for non-Claude runs. @axe-core/playwright 4.13.0 (exact, >2 weeks old).
VIDEO_RECORDED .recordings/v0.4-2026-10-27.webm (122 s, VP9): sign-up/quota (fr/ar), upload/history/delete, live status → result → Arabic tab, accessibility + admin statistics fr/ar, admin access + DLT. Frames checked at 45/60/94–104 s.

### [2026-10-27] PUSH — feature/s4-results @ 96fea4b (4b2a088, 2d08b50, ed4e412, d6e9e61, 408085d, 96fea4b). CI monitoring started.

### [2026-10-27] RETROSPECTIVE — Sprint 4
- **Went well**: tests that pin real-world facts paid off — the 00:30 Casablanca boundary case exposed stale JDK tzdata no unit test of Java alone could; rendering the charts and looking at them (light/dark/ar/375 px) found 3 defects the specs passed; the palette validator replaced taste with numbers; axe found a real screen-reader dead end; the parallel-request tests (caps, re-analysis) proved the locks.
- **Went badly**: B1/B2 changed user-visible behavior (cap 3→5, stepper) without touching the E2E specs, so 3 stale assertions waited until B6; local E2E silently billed Claude for every upload; Python text-mode writes on Windows produced CRLF (one format failure); one more bash heredoc quoting failure despite the Sprint 3 lesson.
- **Change for Sprint 5**: when a batch changes something a user sees, grep e2e/ for it in the same batch; stop mizan-analyzer before non-Claude E2E runs (documented in playwright.config.ts); write helper scripts with the Write tool and open files with newline='' in Python; keep running the real stack once per sprint before VERIFY (it caught 4 more issues this time).

### [2026-10-27] CI GREEN — 96fea4b: push 40491946975 + PR 40491995107, all jobs success. PR #12 merged by owner (7038726); main CI 40493460823 in progress.

### [2026-10-27] CI GREEN — main @ 7038726 (merge of PR #12), run 40493460823, 6/6 jobs success. Sprint 4 fully closed.

### [2026-10-27] UNDERSTAND — Sprint 5
State: no tracing deps/config in api/analyzer (compose already sets OTEL_EXPORTER_OTLP_ENDPOINT, runs grafana/otel-lgtm 0.37.0, unused); no Sonar job in CI; no infra/. Tooling: Terraform 1.11.4 (native `oci` backend needs >= 1.12 → upgrade), no OCI CLI/config, ~/.ssh/id_ed25519.pub present. Inputs needed from owner: SonarCloud org + project + SONAR_TOKEN (GitHub secret); OCI region, tenancy/user/compartment OCIDs, API key fingerprint + private key path, Object Storage namespace, owner IP for SSH. Risks: A1 capacity in home region; Modulith externalization may drop trace context (after-commit, other thread); browser→API trace needs OTel web SDK + CORS on OTLP.

### [2026-10-27] HANDOFF DevOps (brainstorm) → Scrum Master (plan)
Context: options chosen (6.1 🔴, 6.2, 7.1 🟡). Need: batches. Constraints: owner inputs gate B4/B5; apply only on owner OK.

### [2026-10-27] PLAN — Sprint 5 (feature/s5-observability), awaiting owner approval
B1 backend tracing + Loki logs + no-text test ~5h · B2 browser OTel (traceparent to API only, CORS) ~3h · B3 metrics (tokens, outcomes, p95, lag) + Grafana dashboard + 4 alert rules as code + real-stack trace proof ~5h · B4 SonarCloud job + gate (needs keys/secret) ~2h · B5 Terraform bootstrap + main (net, SG, A1, reserved IP, k3s cloud-init, AD retry) + fmt/validate/Trivy IaC; apply only on OK ~6h · B6 verify/docs/video v0.5/ship ~3h. Total ~24h vs 3.5 days. Slip order: B3 dashboards/alerts first.

### [2026-10-27] APPROVED — Sprint 5 plan approved by owner. EXECUTE B1 started on feature/s5-observability. HANDOFF Scrum Master → DevOps + Backend Dev.

### [2026-10-27] B1 progress — backend tracing + logs (uncommitted)
spring-boot-starter-opentelemetry (Boot 4.1.2, OTel 1.62.0) in api + analyzer; opentelemetry-logback-appender-1.0 2.28.1-alpha (the release built on API 1.62.0; newer ones pull 1.63+), OTEL appender in logback-spring.xml + LogExport install bean; sampling 1.0; Kafka template + listener observation on; Spring AI log-prompt/completion/error-logging explicitly false. Boot maps OTEL_EXPORTER_OTLP_* (compose already sets it). Found by test: outbox send started a NEW trace — Modulith DelegatingEventExternalizer is @ApplicationModuleListener (@Async) → ContextPropagatingTaskDecorator bean. Found by enforcer: OTel OkHttp 5 sender vs Anthropic OkHttp 4 (okio 3.16 vs 3.6) → excluded, opentelemetry-exporter-sender-jdk instead (no third-party HTTP client). Tests: api TracingTests x2 (upload request + audit log + outbox send + traceparent header one trace; apply joins analyzer trace; no contract text / file name / Bearer in any span or log), analyzer TracingTests (trace continues request → completed header; no text). Model-call span (Spring AI) only exists with the real model → proven on the real stack in B3.

### [2026-10-27] B1 DONE — backend tracing + logs. Also: OutboxTests now asserts the only header is traceparent (still no __TypeId__); metrics push off in tests via config/application.yml in both apps (default targets localhost:4318); analyzer TracingTests robust to other tests' leftover requests (filter by trace id, anySatisfy). Verify: mvn verify green, API 151 + analyzer 39 (clean report dirs; earlier sprint counts included stale reports), 0 OTLP push lines in test logs.

### [2026-10-27] B2 DONE — trace starts in the browser
@opentelemetry/* web SDK 2.12.0 / 0.223.0 / api 1.9.1 (exact, released 2026-10-06), XHR instrumentation only (fetch would keep a span + body clone open for the 5-min SSE stream), traceparent to the API origin only, Keycloak and collector ignored, BatchSpanProcessor → OTLP/HTTP (local collector already allows CORS http://*). API CORS allows traceparent/tracestate (+ preflight test: a refused preflight would break the upload itself). Found by build: SDK pushed initial bundle to 555 kB (budget 500) → loaded as its own 74 kB chunk after bootstrap (initial 477.8 kB); trade-off: requests during first page load may be untraced. Tests: browser-tracing.spec ×2 (off without URL; header to API only), SecurityRulesTests 11, web 132, lint/format/build clean.

### [2026-10-28] HANDOFF Scrum Master → DevOps + Backend Dev (B3)
Context: B1/B2 done (traces + logs, browser span). Need: metrics the §6 alerts read, dashboard + rules as code, real-stack proof. Constraints: closed-set tags only, no contract text; one real Opus call max.

### [2026-10-28] B3 progress — metrics, dashboard, alert rules (uncommitted)
Doc-first: new skills/devops-devsecops/references/observability.md (naming, cardinality, SLO buckets, lag caveat, provisioning). API: QuotaMetrics gauges mizan.quota.global.used/.cap; http.server.requests SLO buckets 100ms…5s (1s boundary for the p95 rule); QuotaMetricsTests ×2. Analyzer: found by test — billed tokens of invalid-output failures never reached mizan.analysis.tokens (dashboard would under-count spend) → counted in reportFailed after analysis-failed is sent; AnalysisFlowTests now assert outcome/token deltas (completed, failed + 2000 billed, outage bills nothing) and the records-lag-max gauge. Grafana: docker/grafana/{dashboards.yaml, dashboards/mizan-overview.json (8 panels), alerting/mizan-alerts.yaml (5 rules from devops §6)} mounted into otel-lgtm; docs/devops §6 cost row corrected (alert is on the cap gauges; tokens are a dashboard panel).

### [2026-10-28] B3 real stack — what was proven
Grafana: 5 rules + "Mizan — overview" (8 panels) provisioned from docker/grafana. Prometheus names confirmed (reference §7); fixes from live data: lag rule/panel → records_lag (records_lag_max NaN between fetches), trace panel → span name "http post /api/v1/contracts". Upload trace 27258db1…: mizan-api http post → outbox send → mizan-analyzer process → chat claude-opus-5-5 (gen_ai.* only, no prompt/answer) → completed send → mizan-api apply; 7 Loki lines with the same trace_id, 0 contract text/file name/JWT. Browser root was missing → Angular 22 fetch default (issues.md); after withXhr: mizan-web GET → mizan-api in one trace (fa2306e7…). Still to show: ONE trace web → … → apply (needs one more real upload ≈ $0.02, owner approval).

### [2026-10-28] B3 DONE — metrics, dashboard, alert rules, end-to-end trace proven
Owner-approved real upload: ONE trace 82a80e0b… = mizan-web POST → mizan-api http post /api/v1/contracts → analysis-requested send → mizan-analyzer process → chat claude-opus-5-5 → analysis-completed send → mizan-api apply (19 spans, 3 services); 4 Loki lines with the same trace_id; 0 hits for contract text / file name / JWT in spans or logs (Story 6.1 acceptance met). Call: 1086 in / 753 out ≈ $0.019; live Claude spend ≈ $0.51 of $3. Verify: mvn verify exit 0 (API 154, analyzer 39), backend line coverage 97.0%; web 133, lint/format clean, build initial 481.3 kB (+3.5 kB HttpXhrBackend, budget 500).

### [2026-10-28] B4 setup — SonarCloud (owner-requested, via browser)
Signed in with GitHub (existing SonarCloud account). GitHub App "SonarQubeCloud" installed on rhorba with repository access limited to rhorba/mizan-v2 (owner approved sudo on GitHub Mobile). Free organization created: key `rhorba`. Project imported: key `rhorba_mizan-v2` (pre-checked wa3d-ma, final-spring-angular-… and "auto-import new repos" unchecked). Automatic Analysis switched OFF (it had started a first scan on import). SONAR_TOKEN: owner generates it (sonarcloud.io/account/security) and stores it as an Actions secret — tokens are never typed by the assistant.

### [2026-10-28] B4 DONE (pending first CI run) — SonarCloud job + quality gate
SONAR_TOKEN secret confirmed (gh secret list, 10:50 UTC). sonar-project.properties (org rhorba, key rhorba_mizan-v2; Java + web sources/tests split; JaCoCo aggregate XML + web lcov; coverage scope = the 80 % gates). CI: test-backend uploads target/classes (1-day artifact); new `sonar` job (needs both test jobs; main + PRs only; skips with a notice when no SONAR_TOKEN — Dependabot/fork PRs) downloads classes + both coverage reports, rewrites lcov SF paths to repo-relative, runs SonarSource/sonarqube-scan-action v8.3.0 (pinned SHA; v8.4.0 too fresh, 1 day) with sonar.qualitygate.wait=true → a failed gate fails the job. download-artifact v8.0.2 pinned. Proof needs a PR/main run.
### [2026-10-28] PUSH — feature/s5-observability @ c73a04d (B1–B4); draft PR opened for the first Sonar run (owner choice A).

### [2026-10-28] CI — PR #14 run 2 (73a0e75): test-backend ✅ (tracing test fix), sonar ✅ + "SonarCloud Code Analysis" ✅ (Story 6.2 proven on a PR: coverage imported, gate evaluated), lint/frontend/e2e ✅; security ❌ Gitleaks false positive (fixed locally, not pushed); stack ❌ Trivy: guava in Keycloak image only (owner decision pending). CI still RED.

### [2026-10-28] B5 started (uncommitted) — infra/terraform/bootstrap written (state bucket, local state); main stack not yet written (heredoc quoting failure — use Write tool). Reference skills/devops-devsecops/references/oci-terraform.md written. Pins: Terraform 1.16.5 (docker image by digest), oracle/oci 9.9.0, k3s v1.37.1+k3s1. Owner IP 196.64.101.127 (dynamic — recheck before apply). Oracle Cloud account: owner signs up (assistant cannot create accounts); field-by-field guidance given.

### [2026-10-28] B5 — OCI values collected (owner signed up + signed in; read-only in console)
Tenancy rrhorbamohamed, home region eu-marseille-1 (MRS), namespace axj9sj2kmknq, compartment = root, user + tenancy OCIDs read from page text (exact, not OCR). API key pair generated locally in ~/.oci (private key never printed/sent; fingerprint 19:eb:…:8f:24). Owner uploads oci_api_key_public.pem (Profile → Tokens and keys → API keys → Add → Paste public key). Values in git-ignored bootstrap/terraform.tfvars, main/terraform.tfvars, main/backend.hcl (.gitignore now covers backend.hcl). Account is a Free Trial that falls back to Always Free; design stays within Always Free.

### [2026-10-28] B5 code DONE (not applied) — Terraform for OCI
bootstrap/ (state bucket) + main/ (VCN, empty default list, security list 22←owner /32, 80/443←any, ICMP 3/4; subnet; IGW; route; A1.Flex 4/24, 100 GB, Ubuntu 24.04 aarch64, IMDSv1 off, no ephemeral IP; RESERVED public IP; private mizan-backups bucket; cloud-init: host iptables → ACCEPT, k3s v1.37.1+k3s1 with secrets encryption). Tests: main/tests/plan.tftest.hcl 6/6 with mock_provider (ports, SSH source, default list empty, shape, boot size, reserved IP, IMDS, pinned k3s, private bucket, AD wrap, admin_cidr rejects 0.0.0.0/0 and /24); mutation (SSH 0.0.0.0/0 + 6443) → 1 run fails with both messages. fmt/validate clean (bootstrap + main). Real API auth proven: bootstrap plan read namespace axj9sj2kmknq → 1 to add. CI lint job runs fmt/validate/test (pinned image by digest). Nothing created in OCI yet.
### [2026-10-28] PUSH — feature/s5-observability @ 591a2ec (Gitleaks fix, B5 Terraform, Keycloak guava exception); watching CI.
### [2026-10-28] APPLY bootstrap (owner OK) — oci_objectstorage_bucket.tfstate created (mizan-tfstate, private, versioned); 1 added. Local bootstrap state git-ignored.
### [2026-10-28] PLAN main (no apply) — 9 to add, 0 change/destroy: VCN, empty default list, IGW, route table, security list (22←196.64.101.127/32, 80/443←any), subnet, A1.Flex 4/24/100 GB in EU-MARSEILLE-1-AD-1 (IMDSv1 off, no ephemeral IP), RESERVED public IP, private mizan-backups. Saved plan main.tfplan (now git-ignored: *.tfplan added). Awaiting owner OK to apply.
### [2026-10-28] APPLY main (owner OK) — 9 added (instance created on first try, AD-1). Reserved IP 144.24.200.83.
### [2026-10-28] PUSH — 0949f30 Gitleaks fingerprints for the explanatory notes (CI security was red); local gitleaks over 44 commits: no leaks.

### [2026-10-28] B5 VERIFIED on OCI — Story 7.1 acceptance met
cloud-init done in ~165 s; node Ready (k3s v1.37.1+k3s1, Ubuntu 24.04.5, kernel 6.17 oracle), 4 vCPU / 23 GB / 96 GB root; Traefik + svclb Running. From outside: 80 → 404, 443 → 404 (Traefik, no routes yet), 6443 → closed; SSH ubuntu@144.24.200.83 from owner IP works. State in mizan-tfstate (oci backend). Cost: Always Free resources only.
### [2026-10-28] PUSH — b2e321c Semgrep justification (CI security red on Semgrep after Gitleaks fix).
### [2026-10-28] CI GREEN — PR #14 @ b2e321c: lint, test-backend, test-frontend, sonar + SonarCloud Code Analysis, security (Gitleaks, Semgrep, Trivy fs), stack (Trivy images), e2e all pass; sonar 'skipping' only on the push-event run (by design: main + PRs).
### [2026-10-28] DOCS — README status Sprint 5 + Grafana row; devops §3 Terraform as built (Argo CD → 7.2, single AD, runbook). New e2e/observability.spec.ts (trace browser+API in Tempo via Grafana proxy, no text/file name in trace, dashboard panels, 5 alert rules) — runs in CI too.

### [2026-10-28] VERIFY — security review of the Sprint 5 diff (main...HEAD)
No finding needing code now. Checked: spans/logs carry no contract text, file name or bearer token (API + analyzer TracingTests, E2E trace body check, Loki/Tempo spot checks); Spring AI prompt/completion logging off, model span has gen_ai.* metadata only; traceparent sent to the API origin only (Keycloak + collector ignored, spec); CORS adds only traceparent/tracestate; metrics tags are closed sets (outcome/type/uri template), no ids/subjects. Infra: SSH /32 only (validated + tested), default security list emptied, 6443 closed (probed), NodePorts blocked by the VCN list, IMDSv1 off, k3s secrets encryption, buckets private (state versioned), API private key in ~/.oci (outside OneDrive, never printed), tfvars/backend.hcl/*.tfplan/*.pem git-ignored, Gitleaks clean over full history. Sonar quality gate green.

### [2026-10-28] VERIFY — E2E + VIDEO_RECORDED (Sprint 5)
New e2e/observability.spec.ts passes (20.6 s); mutation without withXhr() fails at the traceparent assertion (empty header) → the E2E guards the Angular 22 regression unit tests could not see. Full suite (analyzer stopped, no Claude cost): 5 passed, 1 skipped (opt-in Claude). Backend: full verify killed locally by low memory (session idle; not restarted) — evidence is CI test-backend on b2e321c (run 40687171555, success, JaCoCo gate) + coverage from its artifacts.
VIDEO_RECORDED .recordings/v0.5-2026-10-28.webm (69 s, VP9): sign-up/quota/logout, upload/history/delete, observability (upload → trace in Tempo → "Mizan — overview" with live data → 5 provisioned alert rules), accessibility + admin statistics, admin access. Frames checked at 43.3 s (dashboard rendered, cap 20 %) and 45.8 s (5 rules Provisioned, healthy).

### [2026-10-28] RETROSPECTIVE — Sprint 5
- **Went well**: every B3 claim was checked on the real stack, which found 2 real bugs no unit test could (Angular 22 fetch default, failed tokens uncounted) and 2 wrong queries; Terraform plan tests with a mocked provider + a mutation run proved the firewall rules before any cloud cost; first apply succeeded (A1 capacity on first try); doc-first references (observability, oci-terraform) written before code.
- **Went badly**: 2 unapproved Opus calls ($0.053) from an unchecked Kafka offset reset; CI needed 4 red rounds — the branch was pushed only after 3 batches, and each fix revealed the next step of the same job (Gitleaks → Semgrep); my own notes re-triggered Gitleaks; one more heredoc quoting failure; local full verify killed by low memory.
- **Change for Sprint 6**: verify every precondition before an action that bills (describe the group, then start); push the branch after the FIRST batch so CI runs early; when a CI job fails at step N, run the whole job locally before calling it fixed; never quote a flagged secret-looking line in prose; Write tool for every multi-line file; keep Docker lean (stop the stack between heavy runs).
### [2026-10-28] PUSH — feature/s5-observability @ 198e9bf (B6: E2E observability, docs, logs). CI monitoring.
### [2026-10-28] PUSH — chore/sprint-5-close @ 16569b8 (B6 + Sonar S5693 ignore); PR to main opened. main CI was red (sonar gate) after #14 merge.
### [2026-10-28] CI GREEN — PR #15 (chore/sprint-5-close @ 16569b8): all jobs pass, mergeable. Awaiting owner merge; then confirm main sonar gate passes (0 vulnerabilities).
### [2026-10-28] CI GREEN — main @ ff9ae55 (merge of PR #15), run 40702422037: all 7 jobs success. SonarCloud main: quality gate OK, security rating A (1.0), 0 vulnerabilities/bugs/code smells, coverage 95.3 %. Sprint 5 closed.

### [2026-10-29] PLAN snapshot — Sprint 6 (awaiting owner OK)
Correction to A: main is protected (PR + 6 required checks), so GITHUB_TOKEN cannot push the tag bump to main. CI instead force-pushes env/preprod = main@sha + one tag-bump commit; Argo CD tracks env/preprod.
B1 publish (web image + multi-arch GHCR + env/preprod) · B2 deploy/base + overlays (limits, NetworkPolicies, ClamAV +1.5 GB) · B3 live: k3s HelmChart Argo CD + cert-manager, secrets.sh, HTTPS, R-OTLP/R-GRAFANA · B4 7.3 backups + restore test + uptime workflow · B5 7.4 smoke vs public URL, video v2.0, README, verify, ship.

### [2026-10-29] Env collected for Sprint 6
.env: MIZAN_PUBLIC_HOST, LETSENCRYPT_EMAIL, SMTP_* (Gmail app password mizan-preprod). Risk R-SMTP-CHAT logged (rotate before v2.0).

### [2026-10-29] B1 done — multi-arch publish + env/preprod promotion (Story 7.2)
mizan-web image (docker/web.Dockerfile, nginx-unprivileged 1.30.6, CSP/nosniff, read-only OK, uid 101); Angular `preprod` config (same origin: /api, /auth, /otlp; no critical-CSS onload). CI: publish (main only, after all gates; 4 images amd64+arm64 → ghcr.io/rhorba/*:<sha>, SBOM, Trivy both platforms) → promote (force-push env/preprod = main + newTag <sha>); push trigger ignores env/**. Build stages on $BUILDPLATFORM: Keycloak arm64 build 8+ min → 17 s; API arm64 ~2 min. Verified: actionlint 0, arm64 builds api/keycloak/web, Keycloak arm64 show-config optimized, ng build preprod, eslint.
Owner step after first main publish: set the 4 GHCR packages to Public (GitHub UI, user-owned packages have no visibility API).

### [2026-10-29] B2 done — deploy/base + overlays/preprod (Story 7.2)
52 objects: 3 namespaces (PSS), 11 NetworkPolicies (default deny + per-connection allows, internet egress only analyzer:443, clamav:80/443, keycloak/grafana:587, metadata 169.254/16 excluded), postgres/kafka StatefulSets, keycloak, clamav, otel-lgtm, api, analyzer, web, Traefik middlewares + IngressRoutes, 3 cert-manager Certificates. Limits per SDR + ClamAV 1.25/2.5 Gi (~16.6 Gi total limits incl. Argo CD estimate).
Verified: kustomize build, kubeconform strict 52/52 (CRDs pinned), actionlint; container smokes with manifest security settings: postgres uid 70 RO + init schemas, kafka uid 1000 retention/roll, Grafana 401 anonymous + contact point + 5 rules + dashboards, ClamAV no-new-privileges, realm placeholders both ways. CI lint job now builds + validates manifests. Local compose stack stopped (memory).

### [2026-10-29] CI check — run 40861687011 RED (security: KSV-0014 ×4); all other jobs green incl. kubeconform 52/52, realm tests, e2e. Fix pushed next.

### [2026-10-29] CI check — run 40863671645 GREEN @ 7ac42ad (lint, test-backend, test-frontend, sonar, security, stack, e2e; publish/promote skipped off main). B2 complete.

### [2026-10-29] B3 part 1 (local) — Argo CD / cert-manager bootstrap files
deploy/argocd: HelmChart cert-manager v1.21.3 + argo-cd 10.11.6 (Argo CD v3.5.6; dex/notifications off, ApplicationSet 0 replicas, kustomize LoadRestrictionsNone), Application mizan-preprod → env/preprod (auto prune/selfHeal, SSA). deploy/bootstrap.sh (charts → ClusterIssuer from .env → secrets → Application), deploy/secrets.sh (stdin over SSH, PREPROD_* keys generated once and saved to .env), deploy/README.md runbook. Keycloak KC_HOSTNAME_ADMIN=localhost:8180 (admin via port-forward). Verified: shellcheck, kubeconform 52 + 3, actionlint. CI lint now also checks deploy/argocd + shellcheck.

### [2026-10-29] CI check — main 40864495168 RED (publish mizan-web Trivy); branch runs 40867060882/40867097972 GREEN @ e43e374. KSV-0037 ×2 dismissed (owner OK). Fix for main pushed on PR #17.

### [2026-10-29] CI check — 40869098402 (push) + 40869107374 (PR) GREEN @ 55d0d3e incl. mizan-web scan in stack. PR #17 MERGEABLE/CLEAN; 30 open code-scanning notes/warnings (non-blocking) → triage in B5 security review. Waiting on owner merge.

### [2026-10-29] main GREEN — run 40870369728 @ 6e44cf2 (PR #17 merged): all gates, publish ×4 (amd64+arm64, SBOM, Trivy), promote → env/preprod 0c06994 (main + newTag 6e44cf2…). main red period closed. GHCR packages still private (anonymous pull 403) → owner sets Public.

### [2026-10-30] B3 live step 1 — admin_cidr plan
Owner IP changed → admin_cidr 196.119.227.23/32 (tfvars, gitignored). Plan via pinned image hashicorp/terraform:1.16.5 (local C:\terraform 1.11.4 lacks the `oci` backend; Docker Desktop started): 0 add / 1 change / 0 destroy — only the security-list SSH source. Saved plan main/admin-ip.tfplan; apply awaiting owner OK.
### [2026-10-30] B3 live step 1 applied + step 2 read-only check
Apply: 1 changed (SSH source 196.119.227.23/32). SSH OK. Node Ready, k3s v1.37.1+k3s1 arm64, 23.4 GiB total / 22.0 GiB available, disk 5 % of 96 G, Traefik LB on 80/443, only kube-system workloads — clean slate for bootstrap.
### [2026-10-30] B3 live step 3 — bootstrap run
bootstrap.sh: cert-manager + Argo CD up, ClusterIssuer, 5 secrets (PREPROD_* + GRAFANA_ADMIN_PASSWORD generated into .env), Application mizan-preprod created after the name fix. First sync: Synced op but Degraded — 4 bugs (issues.md), fixes committed locally; GitOps path needs merge to main → promote → env/preprod.
### [2026-10-30] CI — PR #26 all green (push + PR runs) @ 7a75d44
Contains: deploy fixes (d1f24f9), OTel pins + dependabot groups (628da47), lang-switch a11y (7a75d44). main still red until owner merges #26. Then: publish → promote → Argo CD sync → verify preprod.
### [2026-10-30] Steps 2–4 (owner OK)
PR #29 (revert #28 + dependabot hold OTel JS < 3 / < 0.300) — CI all green. Branch protection on main already required lint/test-backend/test-frontend/security/stack/e2e (strict); enforce_admins was OFF (how #28 merged red) → now ON. Next: owner merges #29, no other merges until publish + promote finish.
### [2026-10-30] MILESTONE — preprod Synced + Healthy (env/preprod c868901 = main cfd8e6b)
8/8 workloads Ready (api, analyzer, web, keycloak local cache — 0 JGroups lines, kafka, postgres, clamav, otel-lgtm). Node memory: 5.3 GiB used / 18.1 GiB available. Live checks: TLS ×3, R-OTLP + R-GRAFANA closed (risks.md). PR #31 (master realm off the public route) green, awaiting owner merge.
### [2026-10-30] B4.1 + B4.2 code done (feature/s6-backups, not pushed)
B4.1: docker/backup.Dockerfile (postgres:18.6-alpine + age 1.3.2 + curl) + backup.sh (pg_dump -Fc | age → file → curl PUT; pipefail); CronJob platform/backup 02:30 UTC, RO root, non-root 70, Forbid, 15 min deadline; NetworkPolicy backup → postgres 5432 + internet 443; postgres ingress from backup; CI: PR build+Trivy, publish matrix, promote count 5; secrets.sh "backup" secret; .env.example BACKUP_PAR_URL. Verified locally: round trip dump → age → PUT → decrypt with private key → pg_restore = 1234/1234 rows. age key pair generated (private ~/.mizan/backup-age.key, public in .env).
B4.2: Terraform upload-only PAR (AnyObjectWrite, expires 2027-10-30), lifecycle DELETE > 7 days, IAM grant for objectstorage-eu-marseille-1. terraform test 7/7 + mutation (ReadWrite PAR, 30 days) caught. Real plan: 3 add / 0 change / 0 destroy — apply awaiting owner OK.
### [2026-10-30] B4.2 applied + B4.4 uptime done
Apply: 3 added (PAR AnyObjectWrite exp 2027-10-30, lifecycle 7 d, IAM grant). BACKUP_PAR_URL in .env (never printed). PAR verified: list 404, read 404, upload 200 (overwrite 200 → R-BACKUP-OVERWRITE). secrets.sh blocked by the auto-mode classifier → owner runs it (`! bash deploy/secrets.sh`).
B4.4: public /api/health → Traefik replacePath /actuator/health (status only, db included), priority 1000; .github/workflows/uptime.yml (cron :07/:37, issue on 2nd consecutive failure, closed on recovery). shellcheck (busybox dialect for backup.sh; CI now lints docker/backup) + actionlint clean. Server-side dry-run: 58 objects OK.
### [2026-10-30] PR #32 merged (owner asked: reopen → resolve → merge)
Owner closed #32 after seeing the stale 672f5f1 failure; reopened on 5aaf69d (all green). Blocked by 4 unresolved Trivy code-scanning threads (KSV-0013, KSV-0020/0021, DS-0026 — same class as the ~30 open alerts for B5 triage); resolved via API on owner's explicit request (alerts left open), merged 19:41 UTC. secrets.sh run (owner request): platform/backup Secret has BACKUP_AGE_RECIPIENT, BACKUP_PAR_URL. Next: publish/promote, owner sets mizan-backup GHCR package public, manual backup job, restore test (B4.3).
### [2026-10-31] admin_cidr → 196.119.151.7/32 applied (owner OK; 1 change, SSH source only).

### [2026-10-31] Sprint 6 B4.3 — backup and restore verified
Main run 41123454334 re-run green; publish/promote done, env/preprod 0253993. Failed job backup-29890230 confirmed as the netpol race on the old image (pg_dump connection refused ×3). backup-manual-2 on f9244a5 uploaded mizan-20261031T111237Z.dump.age (274702 bytes). Runbook restore on a throwaway postgres:18.6-alpine: 107 tables, per-table row counts identical to live, realms master + mizan. Limit: mizan.* business tables empty on preprod (only flyway history), so contract data not round-tripped. Preprod-in-place restore not rehearsed. Local docker pull from ghcr.io denied via Docker Desktop proxy while anonymous curl gives 200; image built locally for the test. Uptime workflow green ×2. CI check: main green.
### [2026-10-31] PR #34 (runbook) CI green on push + PR runs; awaiting owner merge. CI check logged. B5 started on owner OK (1 Opus call approved).
### [2026-10-31] B5 blocked at test account: auto mode denied creating a Keycloak user over the remote shell (nothing ran). Spec + public config written locally, uncommitted; test listed by Playwright, not run. No Opus call spent.
### 2026-11-02 B5: rebased feature/s6-release on main b40fa73; #34 merged, env/preprod 52177e8, uptime green x8.
### 2026-11-02 PLAN (awaiting owner OK): S6 B5 fix all 43 alerts. Batches: S1 unprivileged UIDs/tags/HEALTHCHECK; S2 clamav + otel-lgtm non-root derived images (ghcr); S3 stateful PVC chown cutover (needs SSH); S4 Semgrep + Trivy re-scan + merge. Rendered from read-only review of deploy/base + docker/.
### [2026-11-02] B5 security Batch 1 done locally (fix/s6-security-alerts, not pushed): Trivy config 42 → 22; keycloak/web/backup smoke-tested under new uid:gid, read-only, cap-drop ALL; spring image not rebuilt. admin_cidr terraform apply BLOCKED by the Claude Code permission classifier (not applied; state unchanged, local tfvars + admin-ip.tfplan ready). E2E_PUBLIC_* added to .env.
### [2026-11-02] B5 security Batch 2 done locally: mizan-clamav/kafka/otel-lgtm images, non-root, cap-drop ALL; tested read-only (EICAR detected, Kafka broker up, all LGTM components ready). Promote newTag check 5 → 8. Trivy config 0 findings. Semgrep nosemgrep already present: alert needs dismissing. Note: 3 new GHCR packages start private; pause Argo auto-sync before merge. Terraform apply not yet run by owner.
### [2026-11-02] admin_cidr → 196.75.208.53/32 applied (owner OK; 1 change, SSH source only).

### [2026-11-02] DECISION — mirrored images: rebuild from source (owner chose 🔴 over recommended 🟡).
### [2026-11-02] B5 2b done: kafka 4.4.0 patched, 0 fixable HIGH/CRIT, snappy+lz4 round trip OK. 2c/2d in progress: otel-lgtm 0.39.0 Dockerfile written. Risk: rebuilt Grafana plugins would break PGP signatures.
### [2026-11-02] B5 2c/2d: otel-lgtm 0.39.0 rebuilt, 50 → 8 fixable findings (all in signed loki/tempo/pyroscope plugins), trace reached Tempo, amd64 only. Plugin source not found in grafana/grafana v13.3.0.
### [2026-11-02] otel-lgtm: signed plugins (signature valid), 2 proven false positives ignored for the Tempo plugin path only. Ignore-file gate run interrupted, to repeat.
### [2026-11-02] PUSH fix/s6-security-alerts (3d8db5b), draft PR opened.
### [2026-11-02] CI: green on fix/s6-security-alerts (d5360c6), run 41449776698.
### [2026-11-02] otel-lgtm vuln gate exit 0 with ignore file (pre-WORKDIR build). arm64 build finished, see session.
### [2026-11-02] arm64 builds OK for clamav/kafka/otel-lgtm (pre-WORKDIR Dockerfile); final Dockerfile amd64 smoke run.
### [2026-11-02] Owner merged PR #35 (main 1813a75) before cutover; owner paused Argo auto-sync by hand. Promote pending; preprod still 52177e8.
### [2026-11-02] CI: main green on re-run (41452626955 attempt 2), promote env/preprod 72e610d. All 8 images pull anonymously. Cutover started.
### [2026-11-02] Cutover done: Postgres re-owned (10006), sync OK, 8/8 workloads above UID 10000, 107 tables, realm OK, EICAR detected, Kafka 4.4.0, auto-sync back on, backup-post-cutover OK. R: all 43 code-scanning alerts closed (42 fixed, 1 dismissed FP).
### [2026-11-02] PR #36 merged (owner instruction). CI green on re-run after R-ANALYZER-REDELIVERY flake.
### [2026-11-02] VIDEO_RECORDED .recordings/v2.0-2026-11-02.webm (public happy path: sign in, upload, live status, result, history). Public smoke passed on arm64 preprod.
### [2026-11-02] Restore test with contract data passed (mizan-20261102T152249Z.dump.age): contracts 1, analyses 1, users 2, realms 2, tables 107, identical to live; R-RESTORE-EMPTY closed.

### [2026-12-12] fix/base-image-cves-2026-12 — spring-app, web, backup and kafka images take every fixed Alpine package (`apk upgrade --no-cache`) instead of one named package, so new Alpine CVEs stop turning the image scan red between digest bumps. Not built locally (no Docker daemon in this session): CI on the draft PR is the check.

### [2026-12-12] Keycloak 26.8.1 → 26.8.2-4 (owner chose "try a newer Keycloak image" over renewing the expired exceptions). Digest b12c63c2… is the 26.8.2-4 / latest manifest list published 2026-12-07 (read from Docker Hub's mirror of the same tags; quay.io not reachable from this session, CI pulls from quay.io and is the check). KeycloakTokenTests container tag bumped to match.

### [2026-12-12] fix/maven-download-retries — .mvn/maven.config (resolver retries 8 × 10 s) and a spaced retry for the Maven distribution download in docker/spring-app.Dockerfile. Checked locally that Maven 3.10.0 reads the config; CI on the PR is the real check.

### [2026-12-12] fix/maven-google-mirror — Maven, project dependencies and the Kafka jars come from Google's mirror of Maven Central. Checked locally: effective settings show the mirror from the root and from a module directory, ./mvnw fetched and verified Maven 3.10.0 from it, and a cold `dependency:resolve` for mizan-api succeeded with every download from the mirror.

### [2026-12-12] fix/clamav-base-cves — clamav/clamav-debian 1.5.4 → 1.5.5 (index digest 486d0e5f…, amd64 and arm64 checked on Docker Hub) plus `apt-get upgrade`; ci.yml stack job builds and Trivy-scans mizan-clamav and mizan-kafka. Not built locally (no Docker daemon): CI on the PR is the check.

### [2026-12-12] fix/otel-lgtm-0.43 — docker/otel-lgtm.Dockerfile on grafana/otel-lgtm 0.43.0 (digest 6e5adca8…), Tempo v3.1.2, Pyroscope v2.5.1, collector 0.166.0, Prometheus 3.17.0 (prom/prometheus digest a6f2ddb4…, amd64 and arm64), newer datasource plugins (sha256 from grafana.com); two time-boxed Trivy exceptions; ci.yml otel-lgtm-scan job for pull requests. Checked locally: Tempo, Pyroscope and the collector compile for amd64 with Go 1.27.5, `go version -m` shows the fixed modules, Prometheus 3.17.0 starts with otel-lgtm 0.43.0's flags and prometheus.yaml. No Docker daemon here, so the image itself is built and scanned by CI on the PR.

### [2027-01-01] fix/ci-cves-2027-01 — fixable HIGH/CRITICAL CVEs that turned CI red (runs 53040581576, 52132653591)
- Understand: owner asked for the fix on a local branch, tested, shown before any push.
- Approach: take fixed releases; rebuild from source only where no release exists; no new exception without the owner.
- Execute: Spring Boot 4.1.4 (Tomcat 11.0.30), Temurin 25.0.5.1, Keycloak 26.8.4-2, nginx 1.30.9 (official image, set up to run unprivileged), js-yaml 4.3.3, parse5 8.1.1. otel-lgtm 0.44.0 with Grafana 13.4.1, collector 0.167.0, Loki and Prometheus now rebuilt with Go 1.27.5 and x/net 0.64.0 like Tempo and Pyroscope; unused azure, elasticsearch, stackdriver and zipkin datasource plugins removed.
- CI: OS_PATCH_DATE in the Dockerfiles refreshes the cached package-upgrade layer; the stack scan covers every image before failing.
- Exceptions removed: Keycloak (2), web (6), Grafana openfga (1).
- Not pushed.
