# Documentation sync index

## APP-READY-082 Notification Startup Recovery (2026-12-20)

Coordinator and DI changes repair provider-timeout recovery without weakening
failed-attempt disposal or stale callback/account guards. The existing timeout
test is strengthened and four regression cases are added; three existing plain
test files explicitly initialize Flutter's binding for lifecycle observation.
Affected canonical records are AI_HANDOFF, CODEBASE_STATUS and
PHASE_1_TRANSACTIONAL_NOTIFICATIONS. Full local tests pass1,459, up four from
baseline1,455 without removed or disabled cases. Final analyzer reports no issues; delivery remains pending;
no physical push or complete readiness claim is made. PR298 and its exact
merged-integration CI50567790473 are complete and must not be repeated.

## APP-READY-082 Booking Copy (2026-12-19)

The professional-detail screen shows `30-minute appointments` rather than
describing time generation/revalidation. The existing canonical-detail widget
test gains positive/negative copy assertions; expected test count is unchanged.
Only that widget/test and the handoff, codebase status and booking contract are
affected. Runtime authority, routes, native files and dependencies are unchanged.
Matching Flutter3.41.5 analysis and all1,455 tests passed, plus24 targeted tests,
formatting/lockfile/diff checks and independent review. The PR owns Android-build
and final CI/merge proof; parent readiness remains partial.

## Earlier Readiness Reconciliation (2026-11-13)

Current Mobile integration is `0406f53da7e5a7e53fcd31a1767226c1255bb545` after
PR #289, reviewed head `9155c58703d746bbd46827ee9ee25fd029848691`. PR CI
`43309919222` and exact-merge CI `43312643931` passed, verified through `gh`,
with 1,424 tests, analysis, debug APK, release lint, signing and environment
regressions. Four files changed, no dependency/native changes; one date-only
professional timezone formatter test in `test/core/presentation/carenet_locale_test.dart`
raised the suite from 1,423 to 1,424. No tests were removed, skipped, disabled,
or weakened. Local debug APK packaging was storage-blocked; CI built it.
No Android device acceptance or reported freeze/ANR resolution is claimed.

The goal is a working Android staging pilot INCLUDING doctor posts/shorts;
Paystack is excluded/deferred until separate final approval. APP-READY-082
remains the sole NEXT task, full readiness remains partial and no product guard
is removed. Admin login/queue/download and documented notification delivery are
completed evidence. Backend PR191 proves controlled real-PDF provider download,
not browser preview/current-default-admin parity; physical push proof does not
cover every flow. The private education bucket and zero-traffic tagged BE087
candidate are verified Ready with public content disabled. Postdeploy BE075
remains 100%, candidate 0%, SQL STOPPED/NEVER; synthetic private-MP4 storage/access
proof passed, not published shorts/mobile playback. No migration/public content
was activated. See
`PHASE_1_OPERATIONAL_READINESS.md` for exact evidence and remaining gates.

## APP-P1-095 Scoped Proof (SOURCE COMPLETE; REVIEW PENDING)

Education Studio now treats upload cancellation and controller disposal as
authoritative over a delayed repository receipt. The focused controller tests
prove no false success or local draft mutation after a late response, and that a
new upload can start after cancellation settles. They do not prove remote
request termination or storage cleanup; real upload/device acceptance remains
separate. Based on `8009116c116704c050746dd3a99ee58cd214e18b`, the controller
test baseline was 12; two focused regressions raise it to 14. The late-response
regression failed before the controller guard and passes with it; focused
analysis and `git diff --check` pass. Source is complete, pending parent review
and full mobile verification.

### Earlier Mobile Checkpoints

Previous Mobile integration was `d97e781194845427b2a996424e583f14f56031b3` after
PR #287. Its reviewed head `1752dc660e0ec18c51e39f7a7b34594d19f03071` passed
PR CI `43270653477`; merged-result CI `43273323794` passed on the exact merge
SHA with 1,423 tests and all configured Android/analyzer checks. The six-file
docs/test reconciliation changed no runtime or test inventory. PR #286's prior
integration was `e3ccafbc7dd2e831f4fc035166ee1d160443dacf`; its head
`bc757266fbb322d55f7aa47fe3eb39f97387b839` passed run `43155362903`. PR #285's reviewed head
`c6178f3df557716e0feaa67da3b3a088bbc81f04` passed both PR CI lanes;
merged-result runs `43148540818` and `43148540838` passed on merge SHA
`83f2dfb095b022f1d9dc41952ae0ec13b4557180`. That suite was 1,423 tests
(1,394 base + 29 net added by #285), with no tests removed, skipped, disabled,
or weakened. The reader
uses published education API data and tap-to-play private-media URLs; public
delivery and media-bucket provisioning remain gated. Backend education source
is `431094b429581e62e5f5f21acdaae693031b7859`.

### Nov 13 Inventory Before Pilot Preparation

The following inventory predates the education bucket/candidate preparation;
its traffic/SQL readings are not postdeploy readbacks.

Nov 12 controlled Cloud SQL PITR proof used eleven pre-existing
actorless/subjectless audit markers. The latest successful automated backup
started `2026-11-09T20:28:51.567Z`; PITR and seven-day log retention are
enabled. A disposable clone restored at `2026-11-09T23:41:46.171Z`, exactly
five minutes before marker 11. It contained marker 1 and excluded markers
2-11; actor, subject, and role fields were null. This is one verified
five-minute cut-point recovery, not a continuous RPO guarantee or RPO SLO. The
clone was deleted and source activation remains `NEVER`; the latest SQL API
read reports `STOPPED`, resolving the earlier `RUNNABLE`/`NEVER` discrepancy.
Fresh Cloud Run inventory confirms only the backend declares the SQL
attachment; admin calls API Gateway and messaging points to backend. Admin
default percentage traffic is 100% on `carenet-admin-staging-00009-4t7`; the
previously checked download revision `carenet-admin-staging-00008-cig` remains
tagged `web-ready-011`, but latest-revision feature parity is unverified. No
positive service-level or revision-level minimum instance setting was found;
request-triggered instances can still incur usage. All three Scheduler jobs
remain paused. The backend's default percentage allocation is 100% to the
existing `be075-candidate`; tagged revisions remain separately addressable
subject to invoker IAM. The messaging service grants `allUsers`
`roles/run.invoker`; application-level WebSocket authentication remains in
place, but ingress abuse/cost controls are still open. No promotion or service
configuration change was made.

Current SQL configuration has connector enforcement `REQUIRED`,
`sslMode=ENCRYPTED_ONLY`, deletion protection, public IPv4, no private IP, and
no authorized networks. `requireSsl=false` is the documented compatible legacy
PostgreSQL value for that SSL mode. The backend runtime identity has
`roles/cloudsql.client`, and its Cloud Run spec includes the SQL attachment.
Connector traffic is encrypted and direct database connections are rejected;
the secret-backed DB URL was not read and live connectivity was not tested
while the instance is stopped. Thus the earlier timeout and blanket
requireSsl concern are superseded, while private-network/live-connection and
continuous RPO questions remain. No infrastructure settings were changed.

The prior checkpoint was `00a7021b60c620e1f4fae25fbce405ce17f322ad` after
APP-READY-102 PR #282; exact-head CI `42570975195` and merged-result CI
`42572846070` passed with 1,366 tests. Historical checkpoint details follow.
## Previous Readiness Reconciliation (2026-11-09)

The current integration is `00a7021b60c620e1f4fae25fbce405ce17f322ad` after
APP-READY-102 PR #282. Head `260c8cec0d643498d328bcf18d1ee3bba4b9fe94`
passed CI `42570975195`; merged-result CI `42572846070` passed with 1,366
tests and configured Android gates. PR #282 changed six docs/test files and
did not change the test inventory. The previous checkpoint was
`3d447f7d1e78c1bd32007b3038bef4b6b204c9b9` after APP-READY-101.
Historical checkpoint details follow.
The current integration was `3d447f7d1e78c1bd32007b3038bef4b6b204c9b9` after
APP-READY-101 PR #281. Reviewed head `bb8b117fe5e0741ceb28bb29af0b716cba1efade`
passed PR CI `42091108978`; merged-result CI `42093709035` passed on the exact
merge SHA with 1,366 tests and all configured checks, including debug APK,
Android release lint, signing, and environment regressions. PR #281 changed six
documentation/test files and no test inventory. APP-READY-100 PR #280's PR CI
`42081173591` and merged-result CI `42084055217` also passed. APP-READY-100
changed six documentation/test files and no test inventory. APP-READY-098 changed no test inventory. The
APP-READY-097 source-path tests connect the sanitized error bridge through
consent/session checks to the strict HTTP adapter; the increase from 1,364 to
1,366 was exactly +2 with no removed, skipped, disabled or weakened tests. Local
APK packaging had exhausted E: space; merged-result CI successfully built it.
Backend `main` is
`1e2072bf2520b387d3dcc28f32918c21a86ad880` after docs-only PR #194; all three
PR lanes `41982489735` and post-merge CI `41982963454` passed. APP-READY-089
support content is live; APP-READY-088/090 upload recovery
source is merged. Older pending CI statements below are historical records.

Current cloud state read-back: SQL STOPPED/NEVER with deletion protection,
three Scheduler jobs PAUSED, Cloud Run without minimum-instance floors, fourteen
enabled alert policies (all referencing the approved operations email channel).
A five-minute three-region HTTPS check verifies API gateway `/health` returns
HTTP 200 and JSON `status=ok`; current samples pass in all regions. Its alert
policy opens after at least two regions fail persistently and treats prolonged
missing check data as unhealthy. A bounded synthetic failure test produced
firing and resolved emails at `2026-11-05T19:57:33Z` and
`2026-11-05T19:58:15Z` through a temporary 60-second policy on the same uptime
metric and approved email channel. The temporary policy was deleted, `/health`
was restored, and fresh samples passed in all three regions. This proves the
metric-to-channel delivery path, not the production policy's full 20-minute
alignment and 300-second duration. This does not prove database readiness.
A test-only temporary alert policy on existing staging-admin request metrics
fired; the user confirmed the firing email, then the temporary policy was
deleted. Separately, nine bounded API Gateway readiness GETs while SQL was
stopped produced backend 503s and opened the existing API 5xx policy incident.
It auto-closed while SQL remained stopped. A separate bounded recovery window
waited for the Cloud SQL start operation to finish, then one `/health/ready`
request returned HTTP 200 with all five readiness checks healthy. SQL was
restored to STOPPED/NEVER; all schedulers remained paused. This proves one
controlled recovery, not continuous availability. Gmail confirms the real-policy
firing and resolved messages for this incident at `2026-11-04T19:55:21Z` and
`2026-11-04T20:00:21Z`; this does not prove delivery for every policy. The
original 13 policies remain, plus the liveness policy. The current inventory
has exact-policy alert-email evidence for three persistent policies (API 5xx,
sanitized release-health, and API p95 latency); the other eleven persistent
policies remain configuration-only. The separate liveness metric/channel test
above is not counted as proof for its production policy's full evaluation
window; those eleven have configuration/channel evidence but no controlled
condition-delivery proof.
The p95 alert fired at 11,457.57 ms on 503 responses at `2026-11-05T10:48:12Z`;
its resolved email reports missing metric data after 57m55s, not a healthy
recovery. The policy's `evaluationMissingData` remains unset.
All three Scheduler jobs remain paused and no alert conditions were induced.
The original 13 policies mostly leave metric missing-data behavior unset; the
new liveness policy explicitly treats missing check data as active. Among the
original 13, four auto-close at 30 minutes and nine at 60, with only three
explicitly requesting an `OPENED` prompt. The Billing Viewer can use the Cloud Console current-month report. A
project-scoped $31.75 USD monthly budget alert (~₹3,000 at the Nov 5 mid-market
rate) sends threshold notifications at 50%, 90%, and 100% to the approved
operations channel; it is not a cap or automatic stop. No BigQuery dataset or
billing export is configured, and actual spend was not read. Nov 5 SQL
read-back confirms STOPPED/NEVER,
deletion protection, automated backups/PITR, seven retained backups, and newest
successful automated backup Oct 27. Public IPv4 is assigned, private IP is
absent, no authorized network entries are configured, and `requireSsl` is
false. These backup-freshness and network-security review items remain open;
no setting changed.
This tests one controlled degraded-readiness condition, not a natural outage or
delivery for every alert. The owner
confirmed the approved support-mailbox test arrived. Historical Nov 5 PITR
verification completed in 56m08s; that run did not establish RPO. The Nov 12
five-minute cut-point evidence is recorded in the current reconciliation above;
it does not establish a continuous RPO SLO. The Firebase Admin SDK identity's project-wide Token Creator
grant is now self-scoped; the broader least-privilege review remains open. Public
legal/support/auth-link routes and assetlinks.json returned HTTP 200 from the
default Hosting site. The active admin revision's digest and successful build
source prove the Download UI/route is deployed. On Nov 5 the operator confirmed
CareNet admin sign-in and a completed staging document download during a
bounded SQL window; byte integrity and valid PDF rendering were not verified.
Web PR #16 merged at `2a3f299f6cc00779b2d7625a0c60339e83551595`; post-merge
CI `42000423597` passed. Its valid one-page mock PDF and iframe HTTP 200 /
`application/pdf` assertion improve test realism, but do not prove visual
rendering or real-file acceptance and did not change/deploy runtime. Web PR #15
main `f511d6a36d69157eed239a77c73d9253e57d8e7e` passed post-merge CI
`41927227034`; Cloud Build `caace09e-6c85-4a48-b05e-d62b66575785`
produced the digest served by revision `carenet-admin-staging-00008-cig` at the
Nov 5 read. The Nov 13 inventory now shows default traffic on
`carenet-admin-staging-00009-4t7`; `00008-cig` remains tagged `web-ready-011`:
`sha256:bcf9814146b3cdf2008487ef61623d331ab0d18859574e753a4ad33041e61cc7`.
The revision is Ready/ContainerHealthy, and CI's container smoke served `/admin`;
operator visual confirmation remains open because the CLI request reached IAP's
OAuth redirect. Firebase Hosting's API, Cloud Billing and its Budgets API are
enabled. The project-scoped $31.75 USD monthly budget alert has 50%, 90%, and
100% current-spend notifications and does not cap spending. No BigQuery billing
export is configured; actual spend remains unknown. The full
suite on the previous integration passed 1,364 tests; the previous 1,363 figure
was a one-test undercount. APP-READY-097 is merged and adds two tests; no tests
were removed, skipped, disabled or weakened. APP-READY-082 remains the single
next recorded operational track; the source-path test does not prove deployed
report admission or native crash capture. Cost visibility, device, provider,
RPO/security, and final Paystack gates
remain open.

The Nov 4 Cloud Run read-back shows `carenet-backend-staging-be075-candidate`
serving 100% API traffic. `carenet-backend-staging-be079-expiry-proof` is the
latest ready revision but is not serving; latest created is
`carenet-backend-staging-be079-default-restored`. No service was promoted.
The live database memory policy matches the intended `Usage > 90` for 600
seconds with 60-second mean alignment; BE-P1-058 documentation is reconciled in
backend PR #193. A real threshold breach and condition-triggered notification
delivery remain unproved.

## APP-READY-084 Scoped Sync (IN PROGRESS)

The route constants, executable route contract, canonical route table, codebase
status and handoff share one 79-route authority inventory. Every declared value
is active, an approved alias, deferred to `DeferredFeaturePage`, or deliberately
reserved; unknown values use `UnknownRoutePage`. No route mapping or product
navigation changes. Analyzer, seven targeted tests and the full 1,176-test suite
pass. Staging debug APK and independent review pass; CI remains a delivery gate.

## APP-READY-083 Scoped Sync

The root README, codebase status, and
`PRODUCTION_README_CURRENT_STATE.md` now share the same current-state boundary:
CareNet has backend-owned Phase 1 marketplace behavior, while production
infrastructure, providers, store governance, iOS acceptance, physical-device
acceptance, and final Paystack activation remain separate gates. The README no
longer presents historical frontend-only limitations as current architecture
and now points pull requests at `feature/frontend-milestone`. No runtime,
dependency, route, native, environment, signing, backend, or cloud change is in
scope.

Verification passes: four focused README contract tests, all 1,173 Flutter
tests (1,169 retained plus four additions), analyzer, canonical staging debug
APK, and diff checks. Independent review's route-authority and test-strength
findings were repaired and the final re-review passes. PR and merged-result CI
remain delivery gates.

## APP-READY-082H Scoped Sync (IN PROGRESS)

Consultation contract, handoff, status, decisions and deferred work describe the
same narrow media-permission and truthful speaker-preference repair. Enlarged
text exposed a real active-stage overflow, repaired inside the existing shell.
Targeted65/full1,169 tests, analyzer, debug APK, fresh623-task lint and protected
signing/environment/backup/flavor gates pass. Signed artifacts and CI remain
delivery gates. Independent static review is clear. APP-READY-082 remains
incomplete. Prior082G
delivery is PR254/merge0913862, reviewed1751ca8, PR/integration CI green.

## APP-READY-082G Scoped Sync (IN PROGRESS)

Handoff, realtime contract, status, decisions, deferred work and appointment
messaging share the bounded foreground HTTP recovery boundary. The transport
does not infer expiry from code1008; HTTP401 and the existing coordinator retain
authority. No background polling, new API, role grant or session-store change.
Targeted157PASS with an actual removed-emission RED/restored GREEN regression;
27 added tests, full1,153PASS. Analyzer/debug APK/fresh623-task lint and protected
signing/environment/backup/flavor gates pass. Independent review is clear;
signed staging artifacts and CI remain pending. Prior
082F delivery is PR253/merge8b8e9fc, reviewedaec4e8f, all PR/integration lanes green.
APP-READY-082 remains the sole NEXT and incomplete.

## APP-READY-082F Scoped Sync (IN PROGRESS)

`PHASE_1_MESSAGING_REALTIME.md` is the selected transport-readiness contract;
`PHASE_1_APPOINTMENT_MESSAGING.md` retains the appointment/HTTP/privacy handoff
and now distinguishes the current explicit WSS contract from historical
MSG-P1-007 verification. CODEBASE_STATUS, DECISIONS and DEFERRED_WORK share the
same optional staging-only URL, session-generation/shared-refresh, ACK-only
connection and HTTP catch-up boundary. No HTTP-derived socket or production
host is approved. APP-READY-082 remains the sole NEXT task and partial; 082F
is in progress, not delivered.

The 968-test source base is historical baseline evidence. Final-source analysis,
staging debug APK and all 1,126 tests (968 retained plus 158 additions) pass.
Review repaired a dropped inbox reconnect refresh with two delayed-response
tests. Diff checks pass; lifecycle races are covered. Repaired-source fresh
release lint, signing regressions and environment gates pass. Signed staging
artifacts and CI remain pending. Live evidence is limited to
the documented standalone staging negative ingress boundary, not valid-session,
message-delivery, device or production acceptance. This scoped sync does not
change the AI_HANDOFF task table or the realtime task spec.

## APP-READY-082E Scoped Sync

Handoff, status and deferred work share the test-only in-flight upload
cancellation boundary. One new transport-adapter regression; no production,
route, API, dependency or backend change. A disconnected cancellation binding
fails the test; the existing implementation passes. Full analysis, 968 tests
and staging debug APK pass; fresh release lint passes with 623 executed tasks
after correcting only ignored local SDK path escaping. Reviewed-change and
merged-result CI remain required. Real upload cancellation
and storage cleanup still need separate approved fixture/device acceptance.

## APP-READY-082D Scoped Sync

Handoff/status, decisions and deferred work share the finance notice live-region
boundary. Source behavior and tests must preserve existing repository calls,
financial authority and safe messages. Seven focused and 967 full tests, analysis
and independent review pass. Staging debug APK and fresh 623-task release lint
pass; exact-head/integration CI remain pending. No
device/provider claim. Prior PR250 final-head/main CI passed all gates with965
tests; earlier pending snapshots below are historical.

## APP-READY-082C Scoped Sync

Handoff, decisions and deferred work share the Account/signup public-link
exception boundary. Only the existing fixed failure message may be shown, with
mounted checks; URLs, auth and routes remain unchanged. All 69 focused tests,
full analysis, 965 full tests and independent source/test review pass. Twelve
tests are added; retained tests are unchanged. Staging debug APK and fresh
623-task release lint pass. Ignored local SDK-path escaping was repaired after
an initial failure; no tracked build changes or suppressed checks. Only
exact-head/integration CI remain pending delivery gates.
This prerequisite does not close APP-READY-082 or browser/device acceptance.

## APP-READY-082B Scoped Sync

Handoff, status, decisions and deferred work describe the same two-client
permission-error correction. Focused tests must use actual HTTP status mapping,
including the readiness repository's refresh boundary, rather than only typed
UI fakes. Routes and backend contracts do not change. Local gates pass: 17
focused tests, 953 full tests (949 retained plus four added), clean analysis,
staging debug APK and 623 freshly executed release-lint tasks. No existing test
assertion was removed or weakened. Exact-head and merged-result CI are still
required; this prerequisite does not complete the readiness program.

## APP-READY-082A Scoped Sync

The authorized source prerequisite removes local sample-name fallback only from
the registered professional name editor. Runtime boundary is one screen plus a
new canonical-router test file; existing profile tests remain intact. Companion
handoff/status/deferred/decision notes distinguish this repair from the partial
APP-READY-082 operational program. Local verification passes 51 focused tests
and targeted analysis; full analysis, all 949 tests and staging debug APK also
pass, together with local Android release lint and initial source-head CI
`39773149140`. Final-head/integration evidence belongs to PR #248 and is required
before merge. No cloud or physical-device proof is asserted by this source
repair. Routes and flow are unchanged; seven tests are added and existing tests
are untouched. Local SDK escaping/cache/resource repairs are not tracked files
or disabled checks.

**Last audited:** 2026-10-21
**Purpose:** Single place to see which doc is authoritative for what, and known cross-doc rules.

APP-READY-081 merged as PR #245 at `1ab1075c34cb71ce1f1b2e1b12d0f606c728cfeb`
from PR #244 merge `c5a1358` (940 tests). It corrects
Hosting's Android App Links certificates to the separate approved staging and
production upload keys; two new static tests cover exact package/certificate
mapping and JSON/cache/static-page serving policy. No existing tests change.
See `FIREBASE_ENVIRONMENTS.md` and `ANDROID_RELEASE_SIGNING.md`; automatic
device verification and Play distribution certificates remain open gates.
Local focused tests pass (3), full Flutter suite passes (942: exactly two added,
none removed/renamed), analyzer is clean, and the staging debug APK builds.
Exact-head CI `39281499795` attempt 2 passed every gate on reviewed head
`edbd6f17b477b098845e06874659f8a6200017ba`; attempt 1 hit a corrupt Android SDK
download, not a source/test defect. Integration CI `39288540689` passed on
`1ab1075`; documentation proof PR #246 merged at `51c3a2a`.
Hosting version `3eed605e5b2bc4cc` is deployed: exact reviewed association,
HTTP 200 JSON/cache policy, preserved config/file hashes, and unchanged eight
other source pages/assets were verified. No phone automatic-opening claim.

APP-READY-082 remains next and partially proved, not complete. Nine enabled
policies and zero uptime checks were read back; all three schedules remain
paused. One controlled sanitized release-health alert reached an OPEN incident
and a matching email receipt. Do not generalize that receipt to RTC or all
provider failures. `PHASE_1_OPERATIONAL_READINESS.md` owns the current evidence
map and links to backend docs62/66 and PRs #158/#164. One later normal 16:10 UTC
RTC tick completed successfully after explicitly approved temporary inherited
deny-policy review. The reviewer and invocation bindings were removed; the
schedule is paused. Useful cleanup, failure-alert delivery and queue age remain
unproved. This update changes only documentation, adds or
removes no tests, and does not activate a service or payment provider. SQL backup
`1792427900036` succeeded on October 19; no restore or continuous RPO claim.

APP-READY-080 is partial, not waiting for password setup: operator screenshots
prove application login and queue access. Web PR #10 fixed proxy-origin login;
PR #11 added safe authenticated Download. Both are merged with green CI, and
admin revision `00006-55n` is ready at 100% traffic. The 63-byte smoke PDF did
not preview; valid-file preview and actual operator download remain unproved.
No document decision was made. Older setup-pending notes below are historical.

APP-READY-079 is complete at integration
`94f20dc1beea79f3773c7c846a40dd32bc415a67`: ordinary email/Google sign-in and
authenticated startup now consult backend account readiness when there is no
booking intent, then use the existing role-aware readiness resolver. Pending
booking recovery remains unchanged. Focused tests pass (61), the full suite
passes (940, +7 from the 933 baseline), analyzer is clean, and the staging debug
APK builds. PR #243 head `6b97c72e742c4635a879f99570b50fb31483d91e` merged as
`94f20dc1beea79f3773c7c846a40dd32bc415a67`; PR CI `39203627650` and integration
CI `39205075146` passed. Signup email-verification policy remains unresolved
and is not part of this slice.

APP-READY-078 PR #242 is merged at the current integration SHA. Account email
state remains backend-owned; physical-device verification-link completion is
still pending. That baseline was 933; APP-READY-079 raised it to 940 tests.

APP-READY-077 staging setup is complete: the console is deployed behind IAP
and its first staging super-administrator was provisioned. The password-reset
request was accepted by Resend, but mailbox delivery/password setup still needs
operator confirmation. Cloud SQL remains running because the staging service
depends on it; temporary local proxies are stopped. No production provider was
activated.

---

## Authority (if two docs seem to conflict)

Current integration is `1ab1075c34cb71ce1f1b2e1b12d0f606c728cfeb` after PR #245.
The current baseline is 942 Flutter tests. APP-READY-079 added seven tests to
the 933-test base and APP-READY-081 added two configuration tests; none were
removed, skipped, or disabled. See
`AI_HANDOFF.md` and `CODEBASE_STATUS.md` for active work and current status.

APP-READY-073 is complete: PR #239 merged at `4cfe18d73cd142f2c3f1f39c1cddddd407b0351a`;
Flutter PR CI, both-flavor iOS simulator CI, and both integration runs passed.
Distinct iOS OAuth callback pairs are wired; Apple signing/device proof and
Android production release-certificate OAuth remain open. Provider authority
and the backend Web-client audience were unchanged.

APP-READY-072's correct Web console source is `Carenetmed/Web-Developers` main
`8dc563435fb78be47c977a73a2311a377aed671e`, not `ridwanmullick/carenet-web`.
Its PR #9 exact-head CI `39061542203` and main CI `39061797496` passed. The
console and container preflight exist, but Web docs say the image is not pushed
or deployed. Backend main `43836bbe2b07b0c4a8e8f1b3fd64bd1ca26a5e0b`
provides a staging-only, preview-first two-phase administrator procedure. A
read-only 2026-10-18 cloud inventory found only the backend Cloud Run service;
staging SQL was `STOPPED`/`NEVER` and both Scheduler jobs were `PAUSED` at that
historical checkpoint. APP-READY-076 reconciled those sources; the later
APP-READY-077 operation deployed the staging console behind IAP and provisioned
its first operator. Historical checkpoints below remain historical and do not
override the current status above.

Historical checkpoints below are retained for context; they do not supersede
the current status above.

APP-READY-071 preserves verification authorization meaning: 401 maps to
unauthenticated, 403 to forbidden, with distinct safe UI messaging. Upload and
backend authorization remain unchanged. PR #236 merged as `d25c810`; PR and
post-merge integration CI passed 928 tests, analyzer, APK, Android release lint,
signing, and environment checks. The full profile-management widget file was
blocked locally by a Flutter root-isolate failure, while focused tests passed.
APP-READY-073 later resolved the iOS OAuth associations and is now merged; see
the current APP-READY-073 record below this historical checkpoint. Android
staging package/debug SHA-1 is confirmed; Android production OAuth remains a
release-signing gate. Keep the backend Web-client audience and provider
authority unchanged.

APP-READY-068 is merged as PR #233 at `84856725171f49ee1731b5ade7a4aedc6286c7ac`.
APP-READY-069 is merged as PR #234 at `4e3bfb3d011b112f4d4e22052448154d2dd6abf4`;
reviewed-head PR CI and post-merge integration CI passed with 926 tests, analyzer,
debug APK, release lint, and protected release gates green. Its test inventory is
924 +2, with one renamed/reasserted patient-readiness test and no removals/skips.
APP-READY-070's initial console evidence classified the Web, Android, and one
iOS OAuth client but omitted Android package/SHA and iOS bundle associations.
APP-READY-073 later resolved the associations through canonical Firebase SDK
config reads and wired separate iOS callback values for both bundles. See
AI_HANDOFF and CODEBASE_STATUS for current CI/device gates.
Read-only staging liveness/readiness probes on 2026-10-17 returned `/health: ok`
and `/health/ready: unavailable` (database/migrations unavailable; email,
`googleAuth`, and verification-storage provider checks `ok`). Cause is unknown;
read-only Cloud SQL inspection shows the referenced staging instance is stopped
with activation policy `NEVER`, explaining the database-dependent readiness
failure. Keep it off except during an explicitly scheduled staging smoke window;
no cloud service was started or changed.
APP-READY-067 is done with reviewed Android/iOS and post-merge CI. Remaining
full-program gates are open. Entries below are historical.

067 local evidence:93 focused/full911 tests, analyzer and diff checks pass.
838+41 auth-attempt+24 store-wait+6 refresh-wait+2 shared-refresh=911, with no
removed/skipped tests. Independent source review found no blocker. Exact-head
Android/iOS CI and integration delivery remain unverified at this checkpoint.

APP-READY-066 was the isolated mobile session-recovery repair against PR230
merge1f091d28. AI_HANDOFF and DECISIONS own legacy-field rejection, retained
single-envelope migration, five-second initial restore and stale/disposed work
rules. DEFERRED_WORK owns native storage/power-loss and broader cancellation/
provider lifecycle limits. APP-READY-065 backend drift was already resolved by
BE-P1-043/PR142; it is not an unstarted mobile prerequisite.

Local proof:33 targeted/full838 tests (821+12+5), analyzer, backup25negative,
iOS static and diff/unchanged-lock checks pass. One obsolete multi-key migration
test is replaced,not meaningful retained-flow coverage removed. Exact-head and
integration CI remain required. Local native validation is blocked by low C:
space/unhealthy F:,not a pass. Do not weaken gates or infer full readiness.

APP-READY-064 source is verified against merged PR #229 `5955616` (811 tests).
PHASE_1_LOCALE_POLICY and DECISIONS define English/Nigeria identity, explicit
bundled English day-first fallback, twelve-hour labels and unchanged authority.
Final PR #229 CI `38549558633` and integration CI `38552538855` passed; older
pending-merge wording below is historical. Locale local proof is 821 tests and
clean analyzer/static/diff checks; exact-head and integration CI remain gates.
The historical next-065 wording is superseded by the current task above.

APP-READY-063 is implemented in PR #229 against mobile PR #228. PHASE_1_RELEASE_HEALTH
and DECISIONS record the approved sanitized backend transport, generation-bound
opt-in, safe capture boundaries and explicit operational/native limitations.
Reviewed runtime `301f939` passed the exact 811-test suite and analyzer on C:.
Initial draft CI `38539680857` passed on `ac3ffd5`; final exact-head CI remains
mandatory before merge. Local native attempts hit cache/disk constraints and
are not counted as passed. The source queue moves to APP-READY-064 only on merge.
Backend PR #141 source/main CI is green; it is not deployment proof. The
APP-READY-062 checkpoint below remains historical. No route contract changed.

APP-READY-062 reconciles mobile PR #227, backend PRs #137-#140 and Web PR #8
against exact integration SHAs and green CI in AI_HANDOFF/CODEBASE_STATUS.
Four docs only; source/image evidence is not deployment/provider/device proof.
This APP-READY-062 snapshot is historical. Locale, operational gates and final
user-confirmed Paystack activation remain unfinished; use the queue above it.

| Topic | Authoritative doc |
|-------|-------------------|
| What to do **right now** | `AI_HANDOFF.md` (task marked **NEXT**) |
| Phase 1 product scope and approved navigation | `PHASE_1_MARKETPLACE_BOUNDARY.md` |
| Route/screen KEEP-ADAPT-DEFER-DELETE status | `PHASE_1_ROUTE_SCREEN_CLASSIFICATION.md` |
| Active route UX/accessibility audit | `PHASE_1_UX_ACCESSIBILITY.md` |
| Deferred/shared dependency ownership | `PHASE_1_DEPENDENCY_IMPACT_MAP.md` |
| Phase 1 slice order, gates, and stop conditions | `PHASE_1_IMPLEMENTATION_PLAN.md` |
| Strict completion rules | `WORKING_AGREEMENT.md` + `DEFINITION_OF_DONE.md` |
| Navigation between screens | `FLOW_MAP.md` |
| Route name to Dart file | `ROUTES.md` + `lib/.../router.dart` |
| What code **actually** does today | `CODEBASE_STATUS.md` |
| Deferred backend/local replacement seams | `DEFERRED_WORK.md` |
| Architecture, folder, state, and testing rules | `ARCHITECTURE_RULES.md` |
| Required implementation task shape | `TASK_TEMPLATE.md` |
| Your answers (auth, API, etc.) | `DECISIONS.md` |
| Figma export facts | `BLUEPRINT_OVERVIEW.md` |
| Phase order (big picture) | `PROJECT_PLAN.md` |
| Reusable widgets / tokens | `COMPONENTS.md` |

**Rule:** `WORKING_AGREEMENT` wins over older lenient wording elsewhere.

---

## Current project state (synced)

| Item | Value |
|------|--------|
| Process guardrails | **0.5 complete** - `ARCHITECTURE_RULES.md` and `TASK_TEMPLATE.md` added |
| Phase 0 | **Complete** |
| Phase 1 | **Complete** |
| Phase 2 | **Complete** |
| Phase 3 | **Complete** |
| Phase 4 | **Complete** |
| Phase 5 | **Complete** |
| Phase 6 | **Complete** |
| Phase 10 | **Complete** |
| Phase 11 | **Complete** |
| Phase 12 | **Complete** |
| Phase 13 | **Complete** |
| Phase 14 | **Complete** |
| Phase 15 | **Complete** |
| Phase 16 | **Complete** |
| Phase 17 | **Complete** |
| Phase 18 | **Complete** |
| Phase 19 | **Complete** |
| Phase 20 | **Complete** |
| Phase 21 | **Complete** |
| Phase 22 | **In progress** |
| Product direction | **Phase 1 consultation marketplace** - broad social/content/readings/emergency/creator modules leave the active mainline in ordered slices |
| Archive checkpoint | **APP-P1-001A complete** - branch `archive/pre-phase1-broad-ui-2026-07-22` and annotated tag `pre-phase1-broad-ui-2026-07-22` resolve to `3e04d6e` |
| Integration base | `31ed6ae8d2627a5aae6c1c5b5fb5eb6798911593` - APP-READY-060 PR #226 merged in `Carenetmed/Mobile-App`; final PR and integration push passed both lanes with 734 tests |
| Active task | **APP-READY-069** - complete auth/onboarding integrity repairs and full verification |
| Last completed | **APP-READY-061** - reconciled current source and read-only cloud evidence; identified bounded worker/admin defects and remaining crash-reporting, locale, deployment, monitoring, provider and device gates |
| Latest Web admin surface | `Carenetmed/Web-Developers` PR #7 merged at `bcb7742af0ba6749da9d0a45f694bc6e79755206`; tests/browser journey/lint/build/container preflight passed; source only, not hosted/deployed |
| Cloud posture | Read-only check 2026-10-13: SQL STOPPED/NEVER with backups/PITR/deletion protection and encrypted connector enforcement; Scheduler PAUSED; Cloud Run no minimum scale; Monitoring policies/channels absent. No cloud changes |
| Backend artifact | BE-P1-037 PR #136 passed CI/scan on main `8e5175e9`; scanned digest is not deployed; one documented upstream high CVE has no fix |
| Admin console | Web PRs #1-#7 merged and CI passed, including same-origin reads, Chromium journey, and container preflight; pending confirmation-expiry repair and real private-hosting/admin proof |
| Current checkpoint | **53.2 partial** - staging gateway Android APK builds, installs on phone, launches after native entrypoint package fix, has backend seed/lifecycle proof, patient-device proof through real Search/public availability/appointment request plus own-list rendering, and professional-device proof through role-aware appointment accept/decline/reschedule plus terminal-row behavior; Android backup is disabled, own-list parses the backend `appointments` envelope, secure session writes are ordered, and professional Account now exposes Manage Profile/Verification documents. Verification upload route access is proven, but upload-init returns staging HTTP 500; separate appointment-detail, optional fresh completion, successful upload after backend fix, and cleanup phone smoke remain open |
| Product interruption | **APP-63** - Google first-time signup now runs through explicit patient/professional role selection with a real Google ID token before backend account creation. Email/password signup remains aligned to the staging contract. Facebook/Apple signup, Google unlink, iOS/release OAuth proof, production OAuth consent/app verification, phone/OTP, MFA, and broader profile trust rules remain deferred |
| Registered routes | Live inventory has **79 constants and 78 router cases**; `login` is reserved and unwired. Phase 1 classifications are in `PHASE_1_ROUTE_SCREEN_CLASSIFICATION.md` |
| Pre-existing stubs | `CODEBASE_STATUS.md` - fix only in the phase column listed |

---

## Intentional "not contradictions"

| Looks like a conflict | Resolution |
|------------------------|------------|
| Code has `Placeholder()` but WORKING_AGREEMENT forbids it | Stubs are **allowed in repo** until their phase task; a **new** task must not mark DONE while adding placeholders in its scope |
| Sign-up entry screens use shared components, but `finishSignUp` still uses legacy input/button wrappers | Phase 2 fixed behavior first; shared-component adoption on `finishSignUp` is design debt, not a broken flow |
| Phase 1 is done but Flow A is not | Phase 1 was design-system + screen adoption; Flow A logic belongs to Phase 2 |
| UI "close enough" vs exact Figma | `WORKING_AGREEMENT` priority #4 - function first |

---

## Paste block (canonical - all docs should match this)

```text
Project: C:\Users\asd\Music\Mobile-App-master
Blueprint: C:\Users\asd\Music\project-blueprint\project-blueprint\

Read docs/WORKING_AGREEMENT.md (mandatory).
Read docs/ARCHITECTURE_RULES.md and docs/TASK_TEMPLATE.md before coding.
Read docs/README.md, then docs/AI_HANDOFF.md - complete ONLY the task marked NEXT.
Follow docs/FLOW_MAP.md, docs/ROUTES.md, docs/DEFINITION_OF_DONE.md.
Context: docs/BLUEPRINT_OVERVIEW.md, docs/CODEBASE_STATUS.md, docs/DECISIONS.md.
Do not use old chat history. Do not start the next task without my approval.
```

---

## When you change the project, update these

| Change | Update |
|--------|--------|
| Finished a task | `AI_HANDOFF.md`, `DOC_SYNC.md`, `CODEBASE_STATUS.md`, `DEFERRED_WORK.md` (if backend/local seams changed), `COMPONENTS.md` (as needed) |
| Starting an implementation task | Use `TASK_TEMPLATE.md` fields in `AI_HANDOFF.md` |
| New route | `ROUTES.md`, `router.dart`, `FLOW_MAP.md` if flow changed |
| User decided auth/API | `DECISIONS.md` |
| New phase complete | `PROJECT_PLAN.md`, `AI_HANDOFF.md`, this file's "Current project state" |

---

## Audit log

| 2026-10-09 | APP-READY-054 DONE - reconciled current mobile base `82d597c` and Web main `d1a6811`; Web admin route integration suite passes 16 tests/lint/build, but remains unhosted and unprovisioned; Cloud SQL STOPPED/NEVER, Scheduler PAUSED, Cloud Run min scale zero; no service changes; APP-READY-055 NEXT for auth/sign-up UX consistency audit |
| 2026-10-09 | APP-READY-054 PR #218 merged at `b677b50`; exact-head CI passed analyzer, 719 tests, debug APK, Android release lint, and release configuration/signing checks |
| 2026-10-09 | APP-READY-055 local implementation complete: 7 tests added (719 to 726), analyzer and full suite pass, lockfile unchanged; PR pending; cloud resources untouched |
| 2026-10-09 | APP-READY-055 PR #219 merged at `20bc085615bfbe31882100984823797a3c9e47b2`; exact-head CI passed 726 Flutter tests, analyzer, debug APK, Android lint, signing and release-environment regressions |
| 2026-10-09 | APP-READY-056 completed: audited Web admin verification against backend main `8e5175e9`; Web PR #5 merged at `39cc5b4dfee31f243c5584cd05afb1e2373e31d0`, exact-head CI passed 18 tests/lint/build; no cloud changes; APP-READY-057 browser-level test coverage is next |
| 2026-10-09 | APP-READY-057 completed: Web PR #6 merged at `2ec9dd79b5c321d29225eab341a7285ef19b492d`; Chromium mock journey, 19 Node tests, lint, production build passed in CI; fixed browser validation against the privacy-projected queue; no hosting, admin provisioning, or cloud changes; APP-READY-058 is next |
| 2026-10-09 | Mobile PR #221 merged at `139b5153cc677a5ac77e0f6e7e857e0028a82492`; four readiness/handoff docs only; exact-head CI green. APP-READY-058 underway; Cloud SQL remains STOPPED/NEVER, Scheduler PAUSED, and staging Cloud Run remains min-scale zero; no cloud mutations |
| 2026-10-10 | APP-READY-058 PR #222 merged at `96c7c8d11ee92a8fe5089cf2a2bee4cfb4088906`; exact-head CI passed 730 Flutter tests. Isolated follow-up reproduces/fixes compact 320x568, 2x-text overflow in consultation controls and unsupported-role recovery; 179 focused tests and analyzer pass. Full local suite stalled during compilation and was stopped; no tests removed. Cloud refresh blocked by DNS/OAuth, so last confirmed SQL STOPPED/NEVER and Scheduler PAUSED state is 2026-10-09; no cloud mutations |
| 2026-10-09 | APP-READY-053 awaiting final docs-head CI on PR #217 - code head `cd6b1fb` passed analyzer, 719 Flutter tests, Android debug APK, release lint, signing and release environment gates; test covers patient identity, header semantics, Find Care action routing and honest empty appointments; local worker stalls with C: full; no runtime/cloud changes |
| 2026-10-09 | APP-READY-052 DONE - merged PR #216 at `60436b8d92bbae410c995848dd7f985740a11490`; professional Home compact accessibility regression passed exact-head CI with 718 tests, analyzer, Android debug build/lint and release gates; 717-test base plus one test; no runtime/cloud changes; APP-READY-053 NEXT |
| 2026-10-09 | APP-READY-051 DONE - reconciled current mobile/backend/web/staging gates; BE-P1-037 image scan is not deployment, web admin remains source-only, upload-init HTTP 500 requires an explicitly approved SQL window to diagnose, and Cloud SQL/Scheduler remain off; APP-READY-052 NEXT for bounded dashboard accessibility work; no cloud mutations |
| 2026-10-09 | APP-READY-050 DONE - reconciled current integration after mobile PRs #206-#213, recorded the source-only Web admin console merge and read-only cloud posture, and queued APP-READY-051 as the next readiness audit; no runtime or cloud changes |
| 2026-10-04 | APP-P1-021B in progress - added compact Account/Notification Preferences, failed-chat retry, Find Care category, booking-date and selected-time semantics coverage; unread, Schedule Active/Inactive, countdown, password-reset, and viewer-local-time states are clearer. Full Flutter suite passes 619 and analyzer is clean. Full and staging ARM64 debug APK attempts were stopped after unusually slow local Gradle native-library packaging on the redirected F: volume; no APK result is claimed and CI/device packaging proof remains open. Screen-reader and keyboard-focus acceptance remain open. Legacy `ManageProfileShellPage` is not the registered account route and was not reactivated |

| 2026-07-22 | APP-P1-002 DONE - replaced broad dashboard navigation with backend-session-owned patient/professional four-tab shells, moved Notifications and Account/Profile to the header, removed the active drawer and retained-screen deferred entry points, replaced seeded message/notification data with honest empty states, and routed patient setup through backend readiness; DOC_SYNC NEXT -> APP-P1-003 |

| Date | Fixes |
|------|--------|
| 2026-07-22 | APP-P1-001A DONE - pushed the archive branch and annotated tag at exact baseline `3e04d6e`; archive refs exclude the later Phase 1 docs commit and all dirty local changes; DOC_SYNC NEXT -> APP-P1-002 |
| 2026-07-22 | APP-P1-001 DONE - locked the Phase 1 consultation marketplace boundary, approved role navigation, complete route/screen classification, dependency and preservation maps, A-J slice plan, unresolved product decisions, and archive checkpoint; DOC_SYNC NEXT -> APP-P1-001A; exactly one next runtime recommendation -> APP-P1-002 |
| 2026-07-15 | Task 52.75 DONE - accepted the professional verification upload/list boundary with Manage Profile entry, owner list/status plus controlled upload flow, private-document rules, and repository-boundary next; DOC_SYNC NEXT -> 52.76 |
| 2026-07-15 | Task 52.76 DONE - added the professional verification repository/API boundary for owner document list, upload-init, internal signed upload PUT, upload-complete, safe metadata, bearer auth, and focused tests; DOC_SYNC NEXT -> 52.77 |
| 2026-07-15 | Task 52.77 DONE - Manage Profile now opens a backend-backed professional verification documents shell with safe owner list/status, empty/error states, private-data non-exposure, and upload deferred pending file-picker boundary; DOC_SYNC NEXT -> 52.78 |
| 2026-07-15 | Task 52.78 DONE - selected a PDF-capable file picker boundary for the professional verification upload flow, keeping runtime upload/package changes deferred to 52.79; DOC_SYNC NEXT -> 52.79 |
| 2026-07-15 | Task 52.79 DONE - wired professional verification upload with file picker, document type selection, PDF/JPEG/PNG plus 10 MB validation, safe states, repository upload call, and list reload; DOC_SYNC NEXT -> 52.80 |
| 2026-07-15 | Task 52.80 DONE - professional verification upload regression passed for owner list states, upload success/reload, picker cancellation, invalid file type, 10 MB guard, safe backend failure, and private-data non-exposure; DOC_SYNC NEXT -> 52.81 |
| 2026-07-15 | Task 52.81 DONE - selected professional basic profile field editing as the next backend-completed Flutter surface and required a boundary decision before runtime displayName/category/specialty wiring; DOC_SYNC NEXT -> 52.82 |
| 2026-07-15 | Task 52.82 DONE - accepted a display-name-only professional edit boundary for `editYourName`, preserving existing category/specialty/bio and deferring profile creation plus broader profile fields; DOC_SYNC NEXT -> 52.83 |
| 2026-07-15 | Task 52.83 DONE - wired `editYourName` to update backend professional displayName only, preserve existing category/specialty/bio, block empty-profile creation, and avoid broader profile fields; DOC_SYNC NEXT -> 52.84 |
| 2026-07-15 | Task 52.84 DONE - professional display-name update regression passed for backend prefill, display-name-only save, category/specialty/bio preservation, empty-profile blocking, validation, safe failure, and deferred-work accuracy; DOC_SYNC NEXT -> 52.85 |
| 2026-07-15 | Task 52.85 DONE - selected professional category/specialty editing as the next backend-completed Flutter surface and required a boundary decision before runtime wiring; DOC_SYNC NEXT -> 52.86 |
| 2026-07-15 | Task 52.86 DONE - accepted a new constrained category/specialty edit surface with required category, optional specialty, displayName/bio preservation, and no profile creation; DOC_SYNC NEXT -> 52.87 |
| 2026-07-15 | Task 52.87 DONE - wired Manage Profile category/specialty update through a new constrained route with backend prefill, displayName/bio preservation, null-cleared specialty, empty-profile blocking, and focused tests; DOC_SYNC NEXT -> 52.88 |
| 2026-07-15 | Task 52.88 DONE - category/specialty update regression passed for entry separation, backend prefill, required category, displayName/bio preservation, null-cleared specialty, empty-profile blocking, safe failure, and deferred-work accuracy; DOC_SYNC NEXT -> 52.89 |
| 2026-07-15 | Task 52.89 DONE - selected protected Google account linking as the next backend-completed Flutter surface and required a UI boundary decision before runtime wiring; DOC_SYNC NEXT -> 52.90 |
| 2026-07-15 | Task 52.90 DONE - accepted Google account linking UI boundary for Account placement, configured provider gate, `AuthRepository.googleLink`, safe states, backend-owned account/session data, and explicit deferrals; DOC_SYNC NEXT -> 52.91 |
| 2026-07-15 | Task 52.91 DONE - Account now exposes configured Google account linking below Authentication, obtains a real provider ID token, calls `AuthRepository.googleLink`, shows safe states, and keeps account/session fields backend-owned; DOC_SYNC NEXT -> 52.92 |
| 2026-07-15 | Task 52.92 DONE - Google account linking regression passed for placement, config gate, provider token handoff, safe provider/backend failures, no raw text/token exposure, and no local session/user mutation; DOC_SYNC NEXT -> 52.93 |
| 2026-07-15 | Task 52.93 DONE - selected admin verification review boundary as the next backend-completed surface decision; runtime admin UI remains deferred until placement/access/signed-read/approve-reject boundaries are accepted; DOC_SYNC NEXT -> 52.94 |
| 2026-07-15 | Task 52.94 DONE - accepted separate admin dashboard/web console as the admin verification review target and kept runtime admin UI out of the patient/professional Flutter app; DOC_SYNC NEXT -> 52.95 |
| 2026-07-15 | Task 52.95 DONE - updated the completed backend surface map, found no remaining first-pass mobile-facing backend-completed surface, and selected stabilization/regression planning next; DOC_SYNC NEXT -> 52.96 |
| 2026-07-15 | Task 52.96 DONE - defined the mobile backend integration stabilization plan with grouped regression suites, focused analyze/docs checks, manual smoke checklist, known blockers, and regression execution next; DOC_SYNC NEXT -> 52.97 |
| 2026-07-15 | Task 52.97 DONE - executed the grouped mobile backend integration regression pass, fixed a password-recovery test-harness Google-provider fixture gap, and recorded green auth/account, profile/verification, discovery/booking, scheduling, analyze, and docs-check evidence; DOC_SYNC NEXT -> 52.98 |
| 2026-07-15 | Task 52.98 DONE - accepted frontend milestone handoff package as the next lane, with staging seed-data/smoke, release-signing/app-link readiness, admin dashboard, and deferred product modules kept separate; DOC_SYNC NEXT -> 52.99 |
| 2026-07-15 | Task 52.99 DONE - created the mobile backend milestone handoff package with wired surfaces, regression evidence, manual smoke inputs, admin/release/deferred boundaries, and presentation wording; DOC_SYNC NEXT -> 53.1 |
| 2026-07-15 | Task 53.1 DONE - defined staging seed-data and smoke execution plan with required accounts/data/config, build and verification commands, manual smoke checklist, evidence requirements, blocker rules, and execution next; DOC_SYNC NEXT -> 53.2 |
| 2026-07-16 | Task 53.2 checkpoint - fixed Android native `MainActivity` package path for `com.carenet.app`, built the APK with the public staging API Gateway URL, installed it on the connected phone, and verified launch/process evidence; full staging seed-data/manual smoke remains NEXT |
| 2026-07-16 | Task 53.2 checkpoint update - created staging-only patient/professional seed data, seeded professional verification through Cloud SQL Auth Proxy, proved public listing, public availability, and backend appointment request/accept/reschedule/cancel/complete through the staging API Gateway; real-device phone UI smoke remains NEXT |
| 2026-07-16 | Task 53.2 checkpoint update - patient phone login, Account current-account display, Settings/Profile patient profile read, and Search public professional listing passed on device; fixed public availability parsing for the backend `availabilityWindows` envelope and omitted `active` flag; rebuilt APK passes focused tests/analyze/build, but final reinstall/device smoke is blocked until `adb devices -l` lists the phone again |
| 2026-07-16 | Task 53.2 checkpoint update - fixed UTC request-time generation for backend `timezone: "UTC"` availability windows after phone request returned backend validation; focused tests/analyze/build pass, but reinstall/final phone smoke is blocked again because ADB dropped the phone during install |
| 2026-07-17 | Task 53.2 checkpoint update - disabled Android backup/restore for safer auth storage, rebuilt/reinstalled the staging APK, completed fresh patient phone sign-in, and proved Search -> public availability -> appointment request on the real Android phone with `Request sent. Backend status: REQUESTED`; professional-role/details/verification/cleanup phone smoke remains open |
| 2026-07-17 | Task 53.2 checkpoint update - fixed own appointment list parsing for the backend `appointments` envelope and ordered secure-session writes; rebuilt/reinstalled the staging APK, completed fresh patient sign-in, and proved Notifications -> Appointments renders real backend `REQUESTED` rows on the phone; separate detail/professional/verification/cleanup smoke remains open |
| 2026-07-17 | Task 53.2 checkpoint update - completed fresh professional phone sign-in, proved Account shows `PROFESSIONAL account - active`, proved Notifications -> Appointments exposes backend role-aware Accept/Decline/Reschedule actions, accepted one request, declined a separate request, rescheduled the accepted row back to `REQUESTED`, and confirmed terminal recent rows do not expose duplicate completion; verification upload remains blocked by missing reliable phone navigation to Manage Profile/Verification documents |
| 2026-07-17 | Task 53.2 checkpoint update - added professional-only Account entries for Manage Profile and Verification documents, proved both routes on the phone, and located the remaining verification upload blocker at staging `POST /verification/documents/upload-init` returning HTTP 500 before signed PUT/upload-complete |
| 2026-07-17 | APP-55 DONE - accepted PRD-backed role-based onboarding/auth boundary: patient/professional sign-up must branch before Google sign-up expansion, professional public listing requires profile/credential upload/manual verification, and backend role-registration contracts must be defined before runtime onboarding work |
| 2026-07-17 | APP-56 DONE - accepted role-registration backend contract: email/password and first-time Google-created accounts require explicit `PATIENT`/`PROFESSIONAL` role selection, existing linked Google sign-in/linking remain valid, and next runtime work should add role-selection onboarding before account creation |
| 2026-07-17 | APP-57 DONE - added `signUpRole` before `finishSignUp`, passed selected `PATIENT`/`PROFESSIONAL` role into backend registration, routed professionals to the existing professional onboarding surface after success, and kept Google signup disabled |
| 2026-07-18 | APP-62 DONE - backend staging deployed the Nigeria onboarding profile schema/API, Flutter signup was aligned to register with email/password/role only, 15-character password validation was applied, and first-time Google signup was kept as the next explicit gap |
| 2026-07-19 | APP-ID-004 DONE - added Flutter onboarding catalog/readiness entities, models, API client, repository, DI registration, and focused tests for backend `GET /catalogs/onboarding` plus protected `GET /account/readiness`; DOC_SYNC NEXT -> APP-ID-005 |
| 2026-07-19 | APP-ID-005 DONE - patient/professional setup screens now load backend-owned onboarding catalogs and account readiness, replace country/state/profession/health-interest free text with controlled options, block save when catalog options are unavailable, and keep native profile-code payload alignment as the next decision; DOC_SYNC NEXT -> APP-ID-006 |
| 2026-07-19 | APP-ID-006 DONE - accepted the onboarding profile payload code-alignment boundary: do not invent unsupported `countryCode`/`professionCode`/`regulatorCode` request fields from Flutter yet; next implementation should send backend-accepted catalog values through the current profile DTO fields; DOC_SYNC NEXT -> APP-ID-007 |
| 2026-07-19 | APP-ID-007 DONE - onboarding setup now sends catalog codes (`NG`, Nigerian state codes, health-interest codes, professional codes, regulator codes) through the current backend profile DTO fields, with focused tests proving no display-label/free-text payload drift; DOC_SYNC NEXT -> APP-ID-008 |
| 2026-07-19 | APP-ID-008 DONE - accepted the production onboarding domain hardening boundary: no MVP role switching/dual-mode accounts, backend owns duplicate identity and readiness, professional onboarding stays strict/Nigeria-catalog driven, required evidence guidance comes from backend catalogs/readiness, and next work is a readiness/resume UX hardening plan; DOC_SYNC NEXT -> APP-ID-009 |
| 2026-07-19 | APP-ID-009 DONE - mapped backend `account/readiness.nextAction` values to Flutter destinations, defined safe fallback/error behavior, queued `APP-ID-010` as the route-resolver runtime slice, and kept broad UI redesign/product expansion deferred; DOC_SYNC NEXT -> APP-ID-010 |
| 2026-07-19 | APP-ID-010 DONE - added the onboarding readiness route resolver and wired email/password plus first-time Google signup to ask backend readiness before destination routing, with role-safe fallback and focused tests; DOC_SYNC NEXT -> APP-ID-011 |
| 2026-07-19 | APP-ID-011 DONE - accepted the onboarding progress/evidence guidance plan: next runtime work should show backend readiness, required profile fields, required/missing professional evidence, status/retry copy, and no dummy local approval/readiness state; DOC_SYNC NEXT -> APP-ID-012 |
| 2026-07-19 | APP-ID-012 DONE - added backend-readiness progress guidance to patient setup, professional setup, and professional verification documents, including required profile fields, required/missing evidence labels, safe retry copy, and focused tests; DOC_SYNC NEXT -> APP-ID-013 |
| 2026-07-19 | APP-ID-013 DONE - created the onboarding regression and phone-smoke plan, separating local regression proof from staging Android smoke, with exact patient/professional signup, readiness, setup, verification guidance, failure-state, and blocker rules; DOC_SYNC NEXT -> APP-ID-014 |
| 2026-07-19 | APP-ID-014 checkpoint - staging Android debug APK built with staging gateway and Google config, but phone smoke is blocked because neither `flutter devices` nor `adb devices` lists an Android phone; no phone proof claimed |
| 2026-07-19 | APP-ID-015 DONE - recovered the unmerged APP-66 through APP-73 gateway/role-first signup UX without wholesale branch merge or rollback of APP-ID backend readiness/catalog/profile/verification wiring; DOC_SYNC NEXT -> APP-ID-016 |
| 2026-07-22 | APP-ID-016 DONE - staging APK rebuilt with the corrected Google Web OAuth client, installed on Android device `6tkvkvindaqogurk`, Google login succeeded on device, backend staging catalog/readiness API alignment was redeployed so controlled onboarding selectors load through `GET /catalogs/onboarding`, stale role-selection errors now clear on role change, and committed migration `20260719090000_identity_catalog_alignment` was applied so public gateway `/health/ready` returns `200`; DOC_SYNC NEXT -> APP-ID-017 lane selection after PR #147 review |
| 2026-07-18 | APP-63 DONE - Google first-time signup was enabled only behind configured Google provider setup, required explicit patient/professional role selection, sent `idToken` plus selected role to backend auth, and routed into the matching setup surface without trusting Google profile data |
| 2026-07-15 | Task 52.74 DONE - selected professional verification upload/list as the next backend-completed Flutter lane, with a required boundary decision before runtime wiring; DOC_SYNC NEXT -> 52.75 |
| 2026-07-15 | Task 52.73 DONE - Find Mentor public professionals regression passed for loading, empty, success, filtering, backend id handoff, no local fallback/direct fake booking, dashboard compatibility, and Specialist Details compatibility; DOC_SYNC NEXT -> 52.74 |
| 2026-07-15 | Task 52.72 DONE - Find Mentor now reads backend public professionals where available, routes backend ids to Specialist Details, and avoids local fallback/direct fake booking in the backend path; DOC_SYNC NEXT -> 52.73 |
| 2026-07-15 | Task 52.71 DONE - selected Find Mentor public professional replacement as the next narrow surface; DOC_SYNC NEXT -> 52.72 |
| 2026-07-15 | Task 52.70 DONE - Specialist Details public availability regression passed for backend id resolution, Search handoff, dashboard compatibility, no local slot fallback, generated request payload, safe failure behavior, and deferred-work accuracy; DOC_SYNC NEXT -> 52.71 |
| 2026-07-15 | Task 52.69 DONE - Specialist Details now uses backend public professional, public availability, generated request options, and backend appointment request results when a backend id is available; DOC_SYNC NEXT -> 52.70 |
| 2026-07-15 | Task 52.68 DONE - selected Specialist Details public professional/availability wiring as the next narrow backend-completed Flutter surface; DOC_SYNC NEXT -> 52.69 |
| 2026-07-15 | Task 52.67 DONE - patient profile name update regression passed for name-only payload, safe failure/no false success, local-field preservation, and deferred-work accuracy; DOC_SYNC NEXT -> 52.68 |
| 2026-07-15 | Task 52.66 DONE - Settings/Profile now updates backend patient profile name only, preserves local username/email/bio behavior, and blocks false success on backend name-save failure; DOC_SYNC NEXT -> 52.67 |
| 2026-07-15 | Task 52.65 DONE - selected constrained patient profile name update as the next runtime slice, with username/email/bio/security/verification/scheduling data excluded from `/patients/me`; DOC_SYNC NEXT -> 52.66 |
| 2026-07-15 | Task 52.64 DONE - patient profile read regression passed for success, empty-profile, safe failure, local save preservation, and no `updatePatientMe` mutation; DOC_SYNC NEXT -> 52.65 |
| 2026-07-15 | Task 52.63 DONE - Settings/Profile now reads patient profile through `ProfileRepository.patientMe`, displays backend name/age/location read-only, and preserves local save/no-mutation behavior; DOC_SYNC NEXT -> 52.64 |
| 2026-07-15 | Task 52.62 DONE - defined read-first patient profile mapping for Settings/Profile using backend `name`, `age`, and `location` only; DOC_SYNC NEXT -> 52.63 |
| 2026-07-15 | Task 52.61 DONE - selected patient self profile as the next backend-completed Flutter surface and required a Settings/Profile mapping decision before runtime wiring; DOC_SYNC NEXT -> 52.62 |
| 2026-07-15 | Task 52.60 DONE - rejected ad hoc Flutter-created scheduling staging data and kept full scheduling smoke blocked on deliberate backend/staging test data setup; DOC_SYNC NEXT -> 52.61 |
| 2026-07-15 | Task 52.59 DONE - Scheduling staging smoke checkpoint recorded backend readiness, staging-configured APK build, protected-route guards, and missing data blockers; DOC_SYNC NEXT -> 52.60 |
| 2026-07-15 | Task 52.58 DONE - Scheduling feature expansion paused; staging smoke checkpoint selected next; DOC_SYNC NEXT -> 52.59 |
| 2026-07-15 | Task 52.57 DONE - Appointment reschedule regression proof added; DOC_SYNC NEXT -> 52.58 |
| 2026-07-15 | Task 52.56 DONE - Appointments now wires constrained patient/professional reschedule from backend public availability options; DOC_SYNC NEXT -> 52.57 |
| 2026-05-19 | Task 4.3 DONE - notifications icon + messages handoff; DOC_SYNC NEXT -> 5.1 |
| 2026-05-19 | Task 5.1 DONE - dashboard notifications tab now uses the dedicated notifications feature screen; DOC_SYNC NEXT -> 5.2 |
| 2026-05-19 | Task 5.2 DONE - messages list routes into chat; fake notifications bottom nav removed; DOC_SYNC NEXT -> 5.3 |
| 2026-05-19 | Task 5.3 DONE - actionable notification cards route only to real destinations; DOC_SYNC NEXT -> 5.4 |
| 2026-05-19 | Task 5.4 DONE - notification category tabs now use real filters and disabled Payment state; DOC_SYNC NEXT -> 5.5 |
| 2026-05-19 | Task 5.5 DONE - duplicate chat/message screens consolidated into one canonical route structure; DOC_SYNC NEXT -> 5.6 |
| 2026-05-19 | Task 5.6 DONE - appointments/readings notification cards now route to honest destinations; DOC_SYNC NEXT -> 5.7 |
| 2026-05-19 | Task 5.7 DONE - article notifications now route to an articles destination shell; DOC_SYNC NEXT -> 5.8 |
| 2026-05-19 | Task 5.8 DONE - emergency notifications now route to an emergency destination shell; DOC_SYNC NEXT -> 5.9 |
| 2026-05-19 | Task 5.9 DONE - podcast notifications intentionally deferred; DOC_SYNC NEXT -> 6.1 |
| 2026-05-19 | Task 6.1 DONE - readings now routes to manageReadings; DOC_SYNC NEXT -> 6.2 |
| 2026-05-19 | Task 6.2 DONE - readings export explicitly deferred; DOC_SYNC NEXT -> 6.3 |
| 2026-05-19 | Task 6.3 DONE - first guided readings lane wired through addDevice -> bloodSug; DOC_SYNC NEXT -> 6.4 |
| 2026-05-19 | Task 6.4 DONE - bloodSug local entry form + saved-state summary; DOC_SYNC NEXT -> 6.5 |
| 2026-05-23 | Task 6.5 DONE - saved blood sugar entry now syncs back to readings dashboard; DOC_SYNC NEXT -> 6.6 |
| 2026-05-23 | Task 6.6 DONE - bloodSug history + trend summary; DOC_SYNC NEXT -> 6.7 |
| 2026-05-23 | Task 6.7 DONE - bloodSug history delete behavior; DOC_SYNC NEXT -> 7.1 |
| 2026-05-23 | Task 7.1 DONE - appointments real slice + bookAppointment handoff; DOC_SYNC NEXT -> 7.2 |
| 2026-05-23 | Task 7.2 DONE - bookAppointment local form + saved draft summary; DOC_SYNC NEXT -> 7.3 |
| 2026-05-23 | Task 7.3 DONE - bookAppointment draft confirm/cancel behavior; DOC_SYNC NEXT -> 8.1 |
| 2026-05-23 | Task 8.1 DONE - emergency real slice + distressCall form; DOC_SYNC NEXT -> 8.2 |
| 2026-05-23 | Task 8.2 DONE - distress local dispatch/clear step; DOC_SYNC NEXT -> 9.1 |
| 2026-05-23 | Task 9.1 DONE - articles local list/detail reader flow; DOC_SYNC NEXT -> 9.2 |
| 2026-05-23 | Task 9.2 DONE - articles local read/saved state; DOC_SYNC NEXT -> 9.3 |
| 2026-05-23 | Task 9.3 DONE - articles scope boundary documented; DOC_SYNC NEXT -> 10.1 |
| 2026-05-23 | Task 10.1 DONE - communities local circles/discover/join slice; DOC_SYNC NEXT -> 10.2 |
| 2026-05-27 | Task 10.2 DONE - communities joined-state sync back to Circles; DOC_SYNC NEXT -> 10.3 |
| 2026-05-27 | Task 10.3 DONE - communities local profile route added from Circles; DOC_SYNC NEXT -> 10.4 |
| 2026-05-27 | Task 10.4 DONE - communities local create flow added with owner-profile handoff; DOC_SYNC NEXT -> 10.5 |
| 2026-05-27 | Task 10.5 DONE - communities scope boundary documented; DOC_SYNC NEXT -> 11.1 |
| 2026-05-27 | Task 11.1 DONE - Post tab now hosts the first real local Q&A feed and ask flow; DOC_SYNC NEXT -> 11.2 |
| 2026-05-27 | Task 11.2 DONE - Q&A answer requests, tagged questions, and comment/answer flow added; DOC_SYNC NEXT -> 11.3 |
| 2026-05-27 | Task 11.3 DONE - Q&A scope boundary documented before `q-a-post`; DOC_SYNC NEXT -> 12.1 |
| 2026-05-27 | Task 12.1 DONE - drawer Profile now routes into a real local Account slice; DOC_SYNC NEXT -> 12.2 |
| 2026-05-27 | Task 12.2 DONE - Settings & Profile local edit form added under Account; DOC_SYNC NEXT -> 12.3 |
| 2026-05-27 | Task 12.3 DONE - account scope boundary documented; DOC_SYNC NEXT -> 13.1 |
| 2026-05-27 | Task 13.1 DONE - podcast notification now routes to a real local podcast list with watch state; DOC_SYNC NEXT -> 13.2 |
| 2026-05-27 | Task 13.2 DONE - podcast scope boundary documented before media/upload/comment/backend workflows; DOC_SYNC NEXT -> 14.1 |
| 2026-05-27 | Task 14.1 DONE - Search tab now has local consultant discovery with filters, profile sheet, and local request state; DOC_SYNC NEXT -> 14.2 |
| 2026-05-27 | Task 14.2 DONE - search scope boundary documented before live availability/payment/booking/provider-profile workflows; DOC_SYNC NEXT -> 15.1 |
| 2026-05-27 | Task 15.1 DONE - Health Record route added with local vitals summary and readings-store blood sugar value; DOC_SYNC NEXT -> 15.2 |
| 2026-05-27 | Task 15.2 DONE - health record scope boundary documented before backend history/export/synced-vital workflows; DOC_SYNC NEXT -> 16.1 |
| 2026-05-27 | Task 16.1 DONE - Saved Articles route added with shared local article store empty/list/detail/remove behavior; DOC_SYNC NEXT -> 16.2 |
| 2026-05-30 | Task 16.2 DONE - saved/content-library scope boundary documented before creator/content backend workflows; DOC_SYNC NEXT -> 17.1 |
| 2026-05-30 | Task 17.1 DONE - Case Studies route added with local list/filter/detail/read-state behavior; DOC_SYNC NEXT -> 17.2 |
| 2026-05-30 | Task 17.2 DONE - case studies scope boundary documented before content API/comment/sharing/account-sync workflows; DOC_SYNC NEXT -> 18.1 |
| 2026-05-30 | Task 18.1 DONE - Public Profile route added with local read-only profile content and real message/schedule handoffs; DOC_SYNC NEXT -> 18.2 |
| 2026-05-30 | Task 18.2 DONE - public profile scope boundary documented before profile API/portfolio/media/share/scheduling workflows; DOC_SYNC NEXT -> 19.1 |
| 2026-05-30 | Task 19.1 DONE - Owner Circle Profile route added with local owner content and locked/deferred owner settings; DOC_SYNC NEXT -> 19.2 |
| 2026-05-30 | Task 19.2 DONE - owner-circle scope boundary documented before permissions/invites/moderation/destructive community APIs; DOC_SYNC NEXT -> 20.1 |
| 2026-05-30 | Task 20.1 DONE - Manage Profile route added with profile-management sections and settings/messages handoffs; DOC_SYNC NEXT -> 20.2 |
| 2026-05-30 | Task 20.2 DONE - manage-profile scope boundary and backend replacement contract documented; DOC_SYNC NEXT -> 21.1 |
| 2026-06-03 | Task 21.1 DONE - Manage Portfolio route added with local Page/Circles portfolio content, settings/messages handoffs, and disabled creator/media/payment controls; DOC_SYNC NEXT -> 21.2 |
| 2026-06-03 | Task 21.2 DONE - manage-portfolio scope boundary documented before creator publishing/media/payment/subscription workflows; DOC_SYNC NEXT -> 22.1 |
| 2026-06-03 | Task 22.1 DONE - Change Authentication route added with local two-step verification copy and locked/deferred security actions; DOC_SYNC NEXT -> 22.2 |
| 2026-06-03 | Task 22.2 DONE - change-authentication scope boundary documented before PIN/security/auth-backend workflows; DOC_SYNC NEXT -> 23.1 |
| 2026-06-03 | Task 23.1 DONE - Add Phone Number route added with local validation and ready-for-SMS-verification draft; DOC_SYNC NEXT -> 23.2 |
| 2026-06-03 | Task 23.2 DONE - add-phone-number scope boundary documented before OTP/SMS/code/auth-session workflows; DOC_SYNC NEXT -> 24.1 |
| 2026-06-03 | Task 24.1 DONE - Password route added with local security copy and locked/deferred Edit password action; DOC_SYNC NEXT -> 24.2 |
| 2026-06-03 | Task 24.2 DONE - password scope boundary documented before password-change/auth-backend workflows; DOC_SYNC NEXT -> 25.1 |
| 2026-06-03 | Task 25.1 DONE - Add Email route added with local validation and ready-for-email-verification draft; DOC_SYNC NEXT -> 25.2 |
| 2026-06-03 | Task 25.2 DONE - add-email scope boundary documented before verification/code/auth-session workflows; DOC_SYNC NEXT -> 26.1 |
| 2026-06-03 | Task 26.1 DONE - Change Email route added with local validation and ready-for-code-verification draft; DOC_SYNC NEXT -> 26.2 |
| 2026-06-03 | Task 26.2 DONE - change-email scope boundary documented before verification-code/auth-session workflows; DOC_SYNC NEXT -> 27.1 |
| 2026-06-03 | Task 27.1 DONE - Edit Email route added with verified current email, change-email handoff, and locked remove-email action; DOC_SYNC NEXT -> 27.2 |
| 2026-06-03 | Task 27.2 DONE - edit-email scope boundary documented before email removal/re-auth/account-persistence workflows; DOC_SYNC NEXT -> 28.1 |
| 2026-06-03 | Task 28.1 DONE - Enter Password To Save route added with local password validation and ready-for-backend-reauthentication draft; DOC_SYNC NEXT -> 28.2 |
| 2026-06-03 | Task 28.2 DONE - enter-password-to-save scope boundary documented before real password verification/session/audit/account-persistence workflows; DOC_SYNC NEXT -> 29.1 |
| 2026-06-03 | Task 29.1 DONE - Confirm Phone Number route added with local validation and ready-for-backend-OTP-verification state; DOC_SYNC NEXT -> 29.2 |
| 2026-06-03 | Task 29.2 DONE - confirm-phone-number scope boundary documented before OTP/code/session/account-persistence workflows; DOC_SYNC NEXT -> 30.1 |
| 2026-06-03 | Task 30.1 DONE - Turn On Authentication route added with local review copy and disabled backend-gated Turn on action; DOC_SYNC NEXT -> 30.2 |
| 2026-06-03 | Task 30.2 DONE - turn-on-authentication scope boundary documented before PIN/session/audit/account-persistence workflows; DOC_SYNC NEXT -> 31.1 |
| 2026-06-03 | Task 31.1 DONE - Create PIN route added with local PIN-format validation and no secure-storage/session mutation; DOC_SYNC NEXT -> 31.2 |
| 2026-06-03 | Task 31.2 DONE - create-pin scope boundary documented before PIN confirmation/storage/session/account-persistence workflows; DOC_SYNC NEXT -> 32.1 |
| 2026-06-08 | Task 32.1 DONE - Confirm PIN Save route added with route-local confirmation validation and no secure-storage/session mutation; DOC_SYNC NEXT -> 32.2 |
| 2026-06-08 | Task 32.2 DONE - confirm-pin-save scope boundary documented before secure storage/session/audit/account-persistence workflows; DOC_SYNC NEXT -> 33.1 |
| 2026-06-08 | Task 33.1 DONE - Reminder route added from Notifications with selectable calendar and honest date-specific empty state; DOC_SYNC NEXT -> 33.2 |
| 2026-06-08 | Task 33.2 DONE - reminder scope boundary documented before persistence/delivery/provider workflows; DOC_SYNC NEXT -> 34.1 |
| 2026-06-08 | Task 34.1 DONE - Schedules route added from the dashboard drawer with selectable calendar and expandable read-only task reminder; DOC_SYNC NEXT -> 34.2 |
| 2026-06-08 | Task 34.2 DONE - schedules scope boundary documented before CRUD/persistence/delivery/provider workflows; DOC_SYNC NEXT -> 35.1 |
| 2026-06-08 | Task 35.1 DONE - Selected Dates business-hours draft route added from Manage Profile with date/time validation and no fake persistence; DOC_SYNC NEXT -> 35.2 |
| 2026-06-08 | Task 35.2 DONE - selected-dates scope boundary documented before profile-hours persistence/product workflows; DOC_SYNC NEXT -> 36.1 |
| 2026-06-08 | Task 36.1 DONE - community invitations/discover tabs added to the existing discover route without duplicating community state; DOC_SYNC NEXT -> 36.2 |
| 2026-06-08 | Task 36.2 DONE - community-invitations-discover scope boundary documented before delivery/approval/moderation/backend workflows; DOC_SYNC NEXT -> 37.1 |
| 2026-06-08 | Task 37.1 DONE - Find Mentor route added from drawer Providers with local mentor cards and booking handoff; DOC_SYNC NEXT -> 37.2 |
| 2026-06-08 | Task 37.2 DONE - find-mentor scope boundary documented before live availability/profile/payment/booking-confirmation workflows; DOC_SYNC NEXT -> 38.1 |
| 2026-06-08 | Task 38.1 DONE - Specialist Details route added from Find Mentor with local provider info, day/time selection, and booking handoff; DOC_SYNC NEXT -> 38.2 |
| 2026-06-08 | Task 38.2 DONE - specialist-details scope boundary documented before live availability/reviews/payment/booking-confirmation workflows; DOC_SYNC NEXT -> 39.1 |
| 2026-06-08 | Task 39.1 DONE - remaining routes after specialist-details triaged; component/demo/marketing tail skipped and `/published-articles` selected next; DOC_SYNC NEXT -> 40.1 |
| 2026-06-08 | Task 40.1 DONE - Published Articles route added from Manage Portfolio with local article list/detail review and locked creator controls; DOC_SYNC NEXT -> 40.2 |
| 2026-06-08 | Task 40.2 DONE - published-articles scope documented before subscribers/article-story/add-new-article/drafts/analytics/comments/content APIs; DOC_SYNC NEXT -> 41.1 |
| 2026-06-08 | Task 41.1 DONE - remaining routes after creator/content cluster triaged; backend-heavy creator/payment/media routes skipped and `/edit-your-name` selected next; DOC_SYNC NEXT -> 42.1 |
| 2026-06-08 | Task 42.1 DONE - Edit Your Name route added from Manage Profile with local validation and draft-only no-persistence summary; DOC_SYNC NEXT -> 42.2 |
| 2026-06-08 | Task 42.2 DONE - edit-your-name scope documented before profile persistence/account sync/verification/audit/backend APIs; DOC_SYNC NEXT -> 43.1 |
| 2026-06-08 | Task 43.1 DONE - Edit Your Website route added from Manage Profile Basic with local URL validation and draft-only no-persistence summary; DOC_SYNC NEXT -> 43.2 |
| 2026-06-08 | Task 43.2 DONE - edit-your-website scope documented before profile persistence/verification/account sync/audit/backend APIs; DOC_SYNC NEXT -> 44.1 |
| 2026-06-08 | Task 44.1 DONE - Add Description route added from Manage Profile About with reusable multiline input, local validation, and draft-only no-persistence summary; DOC_SYNC NEXT -> 44.2 |
| 2026-06-09 | Task 44.2 DONE - add-description scope documented before profile-copy persistence/moderation/publishing/account-sync/backend APIs; DOC_SYNC NEXT -> 45.1 |
| 2026-06-09 | Task 45.1 DONE - remaining Manage Profile routes triaged; account/email and scheduling duplicates skipped, `/set-address` selected next; DOC_SYNC NEXT -> 46.1 |
| 2026-06-09 | Task 46.1 DONE - Set Address route added from Manage Profile Basic with local address validation and draft-only no-persistence summary; DOC_SYNC NEXT -> 46.2 |
| 2026-06-09 | Task 46.2 DONE - set-address scope documented before profile-address persistence/location services/maps/account-sync/backend APIs; DOC_SYNC NEXT -> 47.1 |
| 2026-06-09 | Task 47.1 DONE - remaining blueprint tail triaged; backend-heavy/duplicate/design routes skipped and frontend coverage audit queued; DOC_SYNC NEXT -> 48.1 |
| 2026-06-09 | Task 48.1 DONE - frontend coverage audit found no remaining honest frontend-only route gaps; DOC_SYNC NEXT -> 49.1 |
| 2026-06-09 | Task 49.1 DONE - backend/product readiness handoff grouped deferred seams by contract and replacement path; DOC_SYNC NEXT -> 50.1 |
| 2026-06-09 | Task 50.1 DONE - final frontend handoff review completed; route coverage ready for backend/product contract selection; DOC_SYNC NEXT -> 51.1 |
| 2026-06-09 | Task 51.1 DONE - first backend/product contract group selected: auth/session/account persistence; DOC_SYNC NEXT -> 51.2 |
| 2026-07-13 | Task 51.2 DONE - auth/session/account backend contract defined in `AUTH_SESSION_ACCOUNT_CONTRACT.md`; DOC_SYNC NEXT -> 52.1 |
| 2026-07-13 | Task 52.1 DONE - auth/session/account infrastructure boundary added with config, safe API client, session store, models, repositories, and focused tests; DOC_SYNC NEXT -> 52.2 |
| 2026-07-13 | Task 52.2 DONE - email sign-in now calls `AuthRepository.login` after local validation and keeps failure/loading states honest; DOC_SYNC NEXT -> 52.3 |
| 2026-07-13 | Task 52.3 DONE - email sign-up completion now calls `AuthRepository.register` after local validation and keeps failure/loading states honest; DOC_SYNC NEXT -> 52.4 |
| 2026-07-13 | Task 52.4 DONE - splash now restores stored sessions through `AuthRepository.restore` and routes usable sessions to dashboard while missing/invalid restore falls back to onboarding; DOC_SYNC NEXT -> 52.5 |
| 2026-07-13 | Task 52.5 DONE - Account logout now calls `AuthRepository.logout`, clears navigation to onboarding on success, and keeps delete/security/password flows deferred; DOC_SYNC NEXT -> 52.6 |
| 2026-07-13 | Task 52.6 DONE - password reset request now calls `AuthRepository.requestPasswordReset`; confirmation stops before fake success until a secure token/deep-link boundary exists; DOC_SYNC NEXT -> 52.7 |
| 2026-07-13 | Task 52.7 DONE - Account now reads `AccountRepository.currentAccount` for safe email/status display while keeping profile edits, deletion, and security mutations local/deferred; DOC_SYNC NEXT -> 52.8 |
| 2026-07-13 | Task 52.8 DONE - current-email verification request now calls `AccountRepository.requestEmailVerification`; confirmation remains blocked until secure token/deep-link/code handling exists; DOC_SYNC NEXT -> 52.9 |
| 2026-07-13 | Task 52.9 DONE - auth/session/account regression pass covered sign-in, sign-up, restore, logout, password reset request, current account read, and email verification request; DOC_SYNC NEXT -> 52.10 |
| 2026-07-13 | Task 52.10 DONE - selected workflow guardrail restoration as the next lane before more backend/account runtime wiring; DOC_SYNC NEXT -> 52.11 |
| 2026-07-14 | Task 52.11 DONE - restored `WORKING_AGREEMENT.md`, `TASK_TEMPLATE.md`, and `DEFINITION_OF_DONE.md`; DOC_SYNC NEXT -> 52.12 |
| 2026-07-14 | Task 52.12 DONE - selected a frontend/backend integration checkpoint before more runtime wiring; DOC_SYNC NEXT -> 52.13 |
| 2026-07-14 | Task 52.13 DONE - created frontend/backend integration checkpoint with completed wiring, blockers, and contract questions; DOC_SYNC NEXT -> 52.14 |
| 2026-07-14 | Task 52.14 DONE - selected password reset and email verification deep-link/code contract as the next target; DOC_SYNC NEXT -> 52.15 |
| 2026-07-14 | Task 52.15 DONE - defined password reset and email verification token-confirm contract from backend bridge docs; DOC_SYNC NEXT -> 52.16 |
| 2026-07-14 | Task 52.16 DONE - wired reset and email verification token-confirm routes; DOC_SYNC NEXT -> 52.17 |
| 2026-07-14 | Task 52.17 DONE - added completed backend surface wiring map and selected auth/account staging smoke/checkpoint as the next lane; DOC_SYNC NEXT -> 52.18 |
| 2026-07-14 | Task 52.18 DONE - recorded auth/account staging checkpoint with proxy health/readiness evidence and deferred Google/verification upload until provider readiness; DOC_SYNC NEXT -> 52.19 |
| 2026-07-14 | Task 52.19 DONE - replaced placeholder Android/iOS app identifiers with `com.carenet.app` and documented Google OAuth prerequisites; DOC_SYNC NEXT -> 52.20 |
| 2026-07-14 | Task 52.20 DONE - collected Google OAuth prerequisites and debug SHA fingerprints for `com.carenet.app`; DOC_SYNC NEXT -> 52.21 |
| 2026-07-14 | Task 52.21 DONE - enabled backend staging Google readiness through Secret Manager/Cloud Run and verified `googleAuth: ok`; DOC_SYNC NEXT -> 52.22 |
| 2026-07-14 | Task 52.22 DONE - wired Flutter Google Sign-In provider and sign-in Google rows with safe config/error/loading behavior; DOC_SYNC NEXT -> 52.23 |
| 2026-07-14 | Task 52.23 DONE - defined profile/public professional contract and queued repository boundary before screen wiring; DOC_SYNC NEXT -> 52.24 |
| 2026-07-14 | Task 52.24 DONE - added profile repository/API boundary for patient self, professional self, and public professional listing; DOC_SYNC NEXT -> 52.25 |
| 2026-07-14 | Task 52.25 DONE - wired professional self profile read to Manage Profile with safe loading/error/empty states and allowed-field replacement only; DOC_SYNC NEXT -> 52.26 |
| 2026-07-14 | Task 52.26 DONE - selected existing professional bio update from Add Description as the first safe profile mutation path; DOC_SYNC NEXT -> 52.27 |
| 2026-07-14 | Task 52.27 DONE - wired Add Description to update existing professional profile bio only, preserving backend-required profile fields; DOC_SYNC NEXT -> 52.28 |
| 2026-07-14 | Task 52.28 DONE - selected public verified professional listing into Search as the next runtime lane; DOC_SYNC NEXT -> 52.29 |
| 2026-07-14 | Task 52.29 DONE - wired Search to public verified professionals without local fallback and kept booking/detail expansion deferred; DOC_SYNC NEXT -> 52.30 |
| 2026-07-14 | Task 52.30 DONE - selected scheduling/availability/appointment contract definition as the next backend-integration lane; DOC_SYNC NEXT -> 52.31 |
| 2026-07-14 | Task 52.31 DONE - defined scheduling/availability/appointment frontend contract and queued repository boundary; DOC_SYNC NEXT -> 52.32 |
| 2026-07-14 | Task 52.32 DONE - added scheduling repository/API boundary and focused tests without UI wiring; DOC_SYNC NEXT -> 52.33 |
| 2026-07-14 | Task 52.33 DONE - wired Search profile sheet to public availability read without local slot fallback and kept booking deferred; DOC_SYNC NEXT -> 52.34 |
| 2026-07-14 | Task 52.34 DONE - decided to remove local booking success before real appointment request wiring; DOC_SYNC NEXT -> 52.35 |
| 2026-07-14 | Task 52.35 DONE - removed local booking confirmation/success from bookAppointment; DOC_SYNC NEXT -> 52.36 |
| 2026-07-14 | Task 52.36 DONE - selected Search availability sheet request UX and queued time-option helper before runtime request; DOC_SYNC NEXT -> 52.37 |
| 2026-07-14 | Task 52.37 DONE - added appointment request time-option helper and focused tests without UI wiring or request API calls; DOC_SYNC NEXT -> 52.38 |
| 2026-07-14 | Task 52.38 DONE - wired Search availability sheet to request selected generated appointment times through the backend repository; DOC_SYNC NEXT -> 52.39 |
| 2026-07-14 | Task 52.39 DONE - wired appointments screen to backend own appointment list read with safe empty/error states; DOC_SYNC NEXT -> 52.40 |
| 2026-07-14 | Task 52.40 DONE - selected patient appointment cancellation as the next narrow scheduling UI lane; DOC_SYNC NEXT -> 52.41 |
| 2026-07-14 | Task 52.41 DONE - wired eligible own appointment cancellation through the scheduling repository; DOC_SYNC NEXT -> 52.42 |
| 2026-07-14 | Task 52.42 DONE - selected scheduling patient-path regression before professional availability management; DOC_SYNC NEXT -> 52.43 |
| 2026-07-14 | Task 52.43 DONE - added scheduling patient-path regression proof and documented request/list/cancel coverage; DOC_SYNC NEXT -> 52.44 |
| 2026-07-14 | Task 52.44 DONE - selected selectedDates as the professional availability management surface; DOC_SYNC NEXT -> 52.45 |
| 2026-07-14 | Task 52.45 DONE - wired selectedDates to backend own-availability read/replace while preserving other backend weekdays; DOC_SYNC NEXT -> 52.46 |
| 2026-07-14 | Task 52.46 DONE - selected role-aware professional accept/decline as the first lifecycle UI slice; DOC_SYNC NEXT -> 52.47 |
| 2026-07-14 | Task 52.47 DONE - wired role-aware professional appointment accept/decline in Appointments; DOC_SYNC NEXT -> 52.48 |
| 2026-07-14 | Task 52.48 DONE - added professional appointment lifecycle regression proof; DOC_SYNC NEXT -> 52.49 |
| 2026-07-14 | Task 52.49 DONE - selected professional completion before reschedule; DOC_SYNC NEXT -> 52.50 |
| 2026-07-14 | Task 52.50 DONE - wired professional appointment completion for accepted appointments after scheduled end; DOC_SYNC NEXT -> 52.51 |
| 2026-07-14 | Task 52.51 DONE - added appointment completion regression proof and post-completion checkpoint; DOC_SYNC NEXT -> 52.52 |
| 2026-07-15 | Task 52.52 DONE - selected scheduling core regression before any reschedule UX/runtime work; DOC_SYNC NEXT -> 52.53 |
| 2026-07-15 | Task 52.53 DONE - strengthened scheduling core regression proof across Search, Appointments, selectedDates, and repository boundaries; DOC_SYNC NEXT -> 52.54 |
| 2026-07-15 | Task 52.54 DONE - selected reschedule UX/product boundary decision before runtime reschedule wiring; DOC_SYNC NEXT -> 52.55 |
| 2026-07-15 | Task 52.55 DONE - defined constrained appointment reschedule UX boundary; DOC_SYNC NEXT -> 52.56 |
| 2026-07-29 | PAY-P1-008 DONE - connected backend-owned paid-consultation pricing, hosted checkout, payment state, professional bank setup, held earnings, ledger, and payouts; no later milestone selected |
| 2026-07-30 | CALL-P1-009 Flutter implementation - added appointment mode selection, backend-owned consultation projection, prejoin, waiting/admission, official LiveKit VIDEO/AUDIO controls, reconnect/rejoin, incidents, native permissions, and privacy-safe cleanup; 14 focused and 431 complete Flutter tests, analyze, stable dependency resolution, and standard/staging APK builds pass; CI, merge, and live-provider proof remain before DONE |
| 2026-05-19 | Task 4.2 DONE - Home inner tab content replaces placeholders; DOC_SYNC NEXT -> 4.3 |
| 2026-05-19 | Task 4.1 DONE - dashboard bottom-nav shell screens; DOC_SYNC NEXT -> 4.2 |
| 2026-05-19 | Task 3.2 DONE - password recovery flow + new auth routes; DOC_SYNC NEXT -> 4.1 |
| 2026-05-16 | Task 3.1 DONE - sign-in local validation + dashboard routing; DOC_SYNC NEXT -> 3.2 |
| 2026-05-15 | Task 2.4 DONE - sign-up "Already have an account? Sign in" routes to sign-in entry screens; DOC_SYNC NEXT -> 3.1 |
| 2026-05-15 | Task 2.3 DONE - sign-up social auth explicit disabled state; DOC_SYNC NEXT -> 2.4 |
| 2026-05-15 | Task 2.2 DONE - `finishSignUp` validation + route to `communityAgreement`; DOC_SYNC NEXT -> 2.3 |
| 2026-05-15 | Task 2.1 DONE - sign-up phone/email validation + route to `finishSignUp`; DOC_SYNC NEXT -> 2.2 |
| 2026-05-15 | Task 1.4 DONE - onboarding + sign-up phone/email now use shared button/text field components; DOC_SYNC NEXT -> 2.1 |
| 2026-05-15 | Task 1.3 DONE - `CarenetTextField`; DOC_SYNC NEXT -> 1.4 |
| 2026-05-15 | Reliability hardening docs added: `ARCHITECTURE_RULES.md`, `TASK_TEMPLATE.md`; paste block updated |
| 2026-05-15 | Route count 18->17; FLOW_MAP stub wording; PROJECT_PLAN Phase 4 clarified; WORKING_AGREEMENT paste aligned with README; COMPONENTS tokens section |
| 2026-05-15 | Task 1.1 DONE verified; DOC_SYNC NEXT -> 1.2 |
| 2026-05-15 | Task 1.2 DONE - `CarenetButton`; DOC_SYNC NEXT -> 1.3 |
