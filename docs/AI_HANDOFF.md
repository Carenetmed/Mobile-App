# AI handoff - read this first

## Active APP-READY-082 Notification Startup Recovery

Base integration is `5be0bea23a8ac0c48d87be34ebf5b25800b46e52` after PR298.
The approved readiness program requires bounded optional notification startup
and recoverable provider failure. The base source disposed a timed-out transport
permanently and retained `initialized=true`; permission/settings/resume could not
restore its listeners without restarting the app. The repair stays within the same
APP-READY-082 parent: serialize bounded initialization, retire failed attempts
with their late callbacks, and recover using a fresh transport on a later
explicit permission or foreground retry. Keep backend/account authority and
session isolation unchanged. No provider activation, native/dependency changes,
payment work, device acceptance or full-readiness completion is implied.

Allowed files are notification coordinator/transport and their DI wiring,
focused notification tests, and affected canonical handoff/status/notification
documents. Preserve all existing tests; strengthen the timeout regression to
prove actual retry rather than merely nonblocking startup. Full local verification
passed all1,459 tests (1,455 baseline plus four added cases, no removed or disabled
tests). Final analyzer reports no issues; final targeted notification/documentation
checks pass74 (65 notification plus nine documentation). Delivery evidence remains pending. APP-READY-082 remains
the sole NEXT parent task. Earlier focused failures were repaired through binding
setup and registration-order corrections, not timeout or assertion weakening.

## Current Copy Repair Within APP-READY-082 (2026-12-19)

Base integration is `8d8a0aad208e563e250a82105e781a50f1867251` after PR297;
its exact-head Flutter CI48687327825 passed. The approved readiness program
explicitly calls for patient-facing copy instead of engineering explanations.
The active professional-detail screen now labels its existing fixed duration
`30-minute appointments`. Its existing backend-time widget regression asserts
that label and absence of the old generation/revalidation sentence. Expected
test-inventory delta is zero; no booking, timezone, API, role, payment, navigation,
dependency or native behavior changes. Local Flutter3.41.5 analysis has no issues;
all1,455 tests and24 targeted booking/documentation tests passed. Formatting,
lockfile and diff checks pass; independent source review passed. The local debug
build and GitHub delivery proof are recorded separately in the PR; source
wording does not establish signed-artifact or physical-device acceptance.

APP-READY-082 remains the sole NEXT parent task, not a completed readiness
program. The older task-table observations and dated checkpoints below are
historical, not instructions to redo accepted admin/PDF, doctor-video,
booking/acceptance or messaging work. Backend PR243 and its proof trail own the
later erasure source delivery; do not infer live cleanup or production approval.

## Earlier Verified Checkpoint (2026-11-13)

Mobile integration is `0406f53da7e5a7e53fcd31a1767226c1255bb545` after mobile
PR #289. Reviewed head `9155c58703d746bbd46827ee9ee25fd029848691` passed
PR CI `43309919222`; merged-result CI `43312643931` passed on the exact merge
SHA. Both runs were verified through `gh`; analysis, 1,424 tests, debug APK,
Android release lint, protected signing and release-environment regressions
passed. PR #289 changed four files with no dependency or native changes. The
suite grew from 1,423 to 1,424: one date-only professional timezone formatter
test in `test/core/presentation/carenet_locale_test.dart`. The existing large-
response widget regression was strengthened, not added. Local debug APK
packaging was blocked by storage; the CI build passed. This reduces booking-
time formatting work, but proves neither Android device acceptance nor
resolution of the reported freeze/ANR. No tests were removed, skipped,
disabled, or weakened.

The user's immediate goal is a working Android staging pilot INCLUDING doctor
posts/shorts. Paystack is excluded/deferred until separate final approval;
this does not bypass existing payment eligibility or any other product guard.
APP-READY-082 remains the sole NEXT task and the full readiness program remains
partial.
Admin login/queue/download and documented notification delivery are completed
evidence. Backend PR191 also proves real-PDF provider expiry/renewal, create-only
412, completion replay and generation-pinned download; browser preview and
current-default-admin parity remain separate. Physical push proof covers only
its documented flows, not every flow.

Pilot preparation has provisioned the private education bucket and deployed
zero-traffic tagged candidate `carenet-backend-staging-be087-education-pilot`
Ready with public content disabled. Postdeploy BE075 remains 100%, candidate
0%, SQL STOPPED/NEVER; synthetic private-MP4 storage/access proof passed.
This is not published shorts or mobile playback acceptance. No migration/public
content was activated. See
`PHASE_1_OPERATIONAL_READINESS.md` for exact deployment and provider evidence.

### Earlier Mobile Checkpoints

Previous integration was `d97e781194845427b2a996424e583f14f56031b3` after
PR #287. Its reviewed head `1752dc660e0ec18c51e39f7a7b34594d19f03071` passed
PR CI `43270653477`; merged-result CI `43273323794` passed on the exact merge
SHA, including 1,423 tests, analysis, debug APK, Android release lint, protected
signing and release-environment regressions. PR #287 changed six docs/test
files, no runtime, and no test inventory. PR #286's previous integration was
`e3ccafbc7dd2e831f4fc035166ee1d160443dacf`; its head
`bc757266fbb322d55f7aa47fe3eb39f97387b839` passed run `43155362903`.
APP-P1-007B PR #285's reviewed head
`c6178f3df557716e0feaa67da3b3a088bbc81f04` passed both PR CI lanes;
exact-merge runs `43148540818` (Flutter PR CI) and `43148540838`
(iOS Flavor Build) passed on merge SHA `83f2dfb095b022f1d9dc41952ae0ec13b4557180`.
That integrated suite was 1,423 tests: PR #285 added
29 over its 1,394-test base. No tests were removed, skipped, disabled, or
weakened. PR #284 introduced the doctor-authoring surface; PR #285 added the
patient feed/detail reader and tap-to-play video player. Public education
delivery remains gated: no public flag change, media bucket provisioning, or
cloud service activation occurred. Backend education source is recorded at
`431094b429581e62e5f5f21acdaae693031b7859`; deployed flag, bucket, IAM, and
reviewer video-preview behavior are not established by that source SHA.

### Nov 13 Inventory Before Pilot Preparation

The earlier inventory found no education bucket among three buckets and no
`EDUCATION` env on the BE075 default revision. This predates bucket/candidate
preparation; the following traffic/SQL readings are not postdeploy readbacks.

Nov 12 database recovery checkpoint: the newest successful automated backup
started `2026-11-09T20:28:51.567Z`; automated backups and PITR are enabled with
seven-day transaction-log retention. Eleven pre-existing actorless/subjectless
staging audit markers were restored to `2026-11-09T23:41:46.171Z`, exactly
five minutes before marker 11. The restored database contained marker 1 and
excluded markers 2-11; actor, subject, and role fields were null. This proves
one controlled five-minute PITR cut point, not continuous RPO or an RPO SLO.
The one-use clone was deleted, and source activation returned to `NEVER`; the
SQL users API confirmed the source was not running. An earlier instance read
reported `RUNNABLE` with `NEVER`; a fresh read now reports `STOPPED/NEVER`, so
the earlier status discrepancy no longer reproduces.

At that inventory, Cloud SQL state was `STOPPED`, activation `NEVER`, deletion protection
enabled, backups/PITR enabled, connector enforcement `REQUIRED`, and
`sslMode=ENCRYPTED_ONLY`. `requireSsl=false` is the documented compatible
legacy PostgreSQL pair, not a plaintext-permission finding. Cloud Run inventory
confirms only the backend is attached to SQL; admin targets API Gateway and
messaging targets backend. Admin default percentage traffic is 100% on
`carenet-admin-staging-00009-4t7`; the previously checked download revision
`carenet-admin-staging-00008-cig` remains tagged `web-ready-011`. Feature parity
and valid-file behavior on the latest default revision have not been rechecked.
No positive service-level or revision-level minimum
instance setting was found; request-triggered instances can still incur usage.
All three Scheduler jobs are paused. The backend's default percentage
allocation is 100% to `be075-candidate`; tagged revisions remain independently
addressable subject to invoker IAM. Backend service IAM lists the gateway and
messaging-ingress identities only, with no project-level `run.invoker` binding
found. The messaging service grants `allUsers` `roles/run.invoker`; its
WebSocket protocol closes clients that fail the application-authentication
frame, but public invocation can still incur usage. Keep messaging ingress
abuse/cost controls open; it was not disabled because the application depends
on it. The backend runtime identity has
`roles/cloudsql.client`. Public IPv4 is allocated, but authorized networks are
empty and connector enforcement rejects direct connections; private IP is not
configured. The secret-backed database URL was not read, and live connection
was not tested while SQL is stopped. Keep private-network/live-connection and
continuous RPO questions open; do not start SQL, promote a revision, or resume a
worker as part of this read-only review.

APP-READY-082 remains partial; continue the operational gates rather than
starting public education/video delivery or Paystack activation. Doctor and
patient education surfaces exist, but media delivery remains disabled. The
current backend contract uses signed Google Storage URLs; no Cloudflare Stream
integration is configured in the inspected CareNet staging runtime.

The prior APP-READY-102 checkpoint was `00a7021b60c620e1f4fae25fbce405ce17f322ad` after
APP-READY-102 PR #282. Reviewed head `260c8cec0d643498d328bcf18d1ee3bba4b9fe94`
passed PR CI `42570975195`; merged-result CI `42572846070` passed with 1,366
tests and all configured Android gates. PR #282 changed six documentation/test
files and no test inventory. The prior APP-READY-101 checkpoint was
`3d447f7d1e78c1bd32007b3038bef4b6b204c9b9`.
APP-READY-101 merged through PR #281. Reviewed head
`bb8b117fe5e0741ceb28bb29af0b716cba1efade` passed PR CI `42091108978`; merged
integration CI `42093709035` passed on the exact merge SHA with all 1,366 tests,
analyzer, debug APK, Android release lint, signing, and environment regressions.
PR #281 reconciled six documentation/test files and changed no test inventory.
APP-READY-100 merged through PR #280. Reviewed head
`e6912068a722005e0a8b8341b9a6a8b66a8e9eea` passed PR CI `42081173591`; merged
integration CI `42084055217` passed on that exact merge SHA. PR #280 reconciled
liveness-check configuration evidence and changed no test inventory.
APP-READY-099 reconciled alert and budget evidence
without changing test inventory. APP-READY-098 merged through PR #278 with CI
`42060289556`; its documentation reconciliation also changed no tests.
APP-READY-097's two source-path regression tests changed the base from 1,364
to 1,366; no tests were removed, skipped, disabled or weakened. Local APK
packaging had failed from E: drive exhaustion, but CI successfully produced
the debug APK. At that Nov 9 checkpoint, backend `main` was
`1e2072bf2520b387d3dcc28f32918c21a86ad880`; docs-only PR #194 recorded the
bounded 5xx alert-condition test, with PR CI `41982489735` and post-merge CI
`41982963454` passing all three lanes. Older APP-READY-090 evidence below is
historical; these checkpoints do not complete the readiness program. The Nov 9
checkpoint recorded 1,366 tests; the current integration suite is 1,424. The
previously recorded 1,363 was a one-test undercount at that older checkpoint.
No test is removed, skipped, disabled or weakened.

Cloud SQL was briefly started for the Nov 5 admin-console proof and returned
to STOPPED with activation policy NEVER and deletion protection on. All three
scheduler jobs remain PAUSED;
Cloud Run backend/admin/messaging have no minimum-instance floor (messaging
explicitly minScale 0). The latest read-only inventory found 17 enabled
monitoring policies, all using the approved email channel: 14 ongoing
operational policies and three retained BE-P1-072 SQL-window policies whose
query gates expired on `2026-11-09T23:54:20Z`. A five-minute HTTPS uptime check
named `CareNet staging backend liveness` checks the API gateway `/health`
endpoint from Asia-Pacific, Europe,
and US-Iowa, requiring HTTP 200 and JSON `status="ok"`. Current check samples
pass in all three regions. Its policy fires after at least two regions fail
persistently and treats prolonged missing check data as unhealthy. This is API
liveness, not database readiness. On Nov 5 a bounded synthetic test changed
only the check path to a nonexistent URL; two regions reported failures. A
temporary 60-second alert policy on the same uptime metric and approved email
channel produced firing and resolved emails at `2026-11-05T19:57:33Z` and
`2026-11-05T19:58:15Z`. The temporary policy was deleted, `/health` was restored,
and fresh samples passed from all three regions. This proves the metric-to-email
path, not the production policy's 20-minute alignment plus 300-second duration.
The earlier test-only canary on staging-admin request metrics was also deleted.
Separately, nine bounded API Gateway readiness GETs while Cloud SQL was
intentionally stopped produced backend 503s and crossed the existing API 5xx
threshold (aligned request count 3, threshold >2), opening its incident. The
incident auto-closed while SQL remained stopped, before recovery was tested.
A later bounded SQL window waited for the Cloud SQL start operation to finish;
one `GET /health/ready` returned HTTP 200 with database, migrations, email,
Google auth, and verification storage all `ok`. SQL was then returned to
`STOPPED/NEVER`; all Scheduler jobs remained paused and no database rows or
Cloud Run traffic were changed. This proves one controlled recovery, not
continuous availability or a natural-outage SLO. Gmail confirms the real-policy
firing and resolved messages for this incident were delivered at
`2026-11-04T19:55:21Z` and `2026-11-04T20:00:21Z`; this proves this policy's
notification path for one incident, not delivery for every policy. The
original 13 policies remain, plus the new liveness policy. The separate API p95 policy also fired at
`2026-11-05T10:48:12Z` with 11,457.57 ms latency on 503 responses and delivered
an alert email. Its resolution email at `2026-11-05T11:46:07Z` states the metric
was missing after 57m55s; `evaluationMissingData` is unset. This proves that
policy's alert-email path, not recovery. Its timing overlaps the controlled
SQL-off/recovery window, but request-level causation is not independently
verified.
The database memory policy uses the
intended `Usage > 90` condition for 600s. BE-P1-058 is delivered; no real
threshold breach or real memory-pressure alert delivery is claimed. No worker,
scheduler, or Cloud Run scaling configuration changed. The Firebase Admin SDK
identity's project-wide Token Creator grant was narrowed to a self-only
service-account binding. Cloud Billing and the Billing Budgets API are enabled.
A project-scoped $31.75 USD monthly budget alert (~₹3,000 at the Nov 5
mid-market rate) now sends 50%, 90%, and 100% current-spend notifications to
the approved operations channel; it does not cap or stop spending. No BigQuery
billing export exists and actual spend remains unknown.

During the first Nov 5 attempt, a stop request received HTTP 409 while the
start operation was still running. A readiness request made before that
operation completed returned 503 and is inconclusive. The second attempt waited
for the complete start operation and an additional 15 seconds before the sole
readiness request; it returned HTTP 200 at `2026-11-05T11:01:25.228Z`. The stop
operation completed at `2026-11-05T11:02:28.548Z`, restoring
`STOPPED/NEVER`. `RUNNABLE` alone is not an adequate readiness gate.

Firebase Hosting control-plane API is enabled for the canonical project. The
default site `https://project-a96784ee-811c-46ab-a7b.web.app` serves the home,
Terms, Privacy, Support, Account Deletion, verification and reset pages with
HTTP 200; the Support response includes the approved contact and no promised
response hours. The owner confirmed the one approved plain-text mailbox test
arrived. Hosting responses include `nosniff`, `no-referrer`, `DENY`, and a
Content Security Policy. The admin revision was updated as detailed below;
backend and messaging revisions were not deployed or scaled up.

Historical Nov 5 PITR verification took 56m08s from clone submission to
verified receipt, below the provisional 60-minute target for that run. That
earlier run did not establish RPO; the Nov 12 five-minute cut-point evidence is
recorded in the current checkpoint above. Neither observation establishes a
continuous RPO SLO. The Nov 5 clone and local proxy were deleted.

The admin Download action was added in Web PR #11
(`8dfbaada9d4a55d7e0781bca7ae9e97cc40a117e`); PR #12 added browser fixture/flow
coverage, and PR #13 clarified that IAP access and CareNet admin credentials
are separate sign-in steps. Web PR #14 fixed bundled-font build resolution;
PR #15 normalized the container entrypoint's line endings. Web PR #16 then
replaced the blank browser PDF fixture with a valid one-page PDF and asserted
that the mock preview iframe receives HTTP 200 with `application/pdf`. PR #16
changed only browser tests and documentation; it did not change or redeploy
the admin runtime. It merged at `2a3f299f6cc00779b2d7625a0c60339e83551595`
with post-merge CI `42000423597` passing. This is transport/fixture evidence,
not proof that Chromium visually rendered the PDF or that a real uploaded
staging document previews correctly. Web main before PR #16 was
`f511d6a36d69157eed239a77c73d9253e57d8e7e`, with post-merge CI
`41927227034`. Cloud Build `caace09e-6c85-4a48-b05e-d62b66575785` built the
merged source. On the Nov 5 read, staging served digest
`sha256:bcf9814146b3cdf2008487ef61623d331ab0d18859574e753a4ad33041e61cc7` from
revision `carenet-admin-staging-00008-cig` at 100% default traffic. The Nov 13
read shows default traffic on `carenet-admin-staging-00009-4t7`, while
`00008-cig` remains tagged `web-ready-011`; latest-revision feature parity is
unverified. The old revision is Ready/ContainerHealthy; CI container smoke served `/admin`.
The CLI check reached
the IAP OAuth redirect, so operator visual confirmation of the updated sign-in
copy remains open. The user previously confirmed CareNet admin sign-in and one
download during the controlled SQL window. This is not independent
byte-integrity or valid-PDF proof of that admin download. Separately, backend
PR191 proves generation-pinned real-PDF provider download; browser preview and
current-default-admin parity remain open. The 63-byte smoke PDF previously shown
failing in the browser remains invalid for preview; no review decision was made.
Public `/terms`,
`/privacy`, `/support`, `/account-deletion`, `/verify-email`, `/reset-password`,
and Android `assetlinks.json` all returned
HTTP 200; the approved support contact is in the live page. The owner confirmed
the one approved plain test email arrived in the support mailbox. The sender
identity is omitted from public documentation.

APP-READY-082 remains the single recorded next operational track and is still
partial. The education reader is merged, but public delivery remains disabled
until storage, moderation, safety, retention, abuse controls, and launch approval
are closed. APP-READY-097 now tests the connected framework-error bridge,
consent/session coordinator and release-health HTTP projection with a fake
transport; this is local source-path evidence, not deployed acceptance. The
bounded service-recovery proof and this incident's real-policy
firing/resolution email delivery are complete; delivery for all policies,
cost/budget visibility, provider, database/security, release/device, and other
gates remain open. Follow `PHASE_1_OPERATIONAL_READINESS.md` for its reconciled current
evidence; do not start new product scope, a duplicate network/session slice, or
Paystack activation. Browser preview/current-default-admin parity, RPO/security review,
RTC/worker provider proof, signed-store/device checks, iOS signing/device proof,
and final separately approved test-only Paystack activation remain distinct
gates.

The alert inventory recorded after PR #281: all 14 persistent operational
policies were enabled and referenced the approved email channel. Controlled
exact-policy alert-email
evidence exists for three policies: API 5xx, sanitized release-health, and API
p95 latency. Separately, a deleted short-window test policy exercised the
liveness metric and same email channel; the production liveness policy's full
evaluation window remains untested. The other eleven persistent policies are
configured without a controlled event/delivery proof; several
are intentionally dormant while SQL or Scheduler jobs are stopped/paused. The
deleted temporary canary is outside the 14. No alert traffic or service state
was changed for this inventory. The Cloud Billing Reports console is the
read-only source for current cost. The $31.75 USD project-scoped monthly budget
alert sends current-spend thresholds at 50%, 90%, and 100% to the approved
operations channel; it is not a cap. No BigQuery dataset or billing export is
configured. The original 13 metric conditions leave missing-data evaluation
unset, so absent telemetry is not evidence of health; the new liveness policy
marks prolonged missing check data active. Four of the original policies
auto-close after 30 minutes and nine after 60; only three explicitly request an `OPENED`
prompt, and only the release-health policy explicitly renotifies after 60
minutes. The approved Billing Viewer can open the report, but actual spend was
not read here.

Read-only GCP recheck on 2026-11-13 found 17 enabled policies, all referencing
notification channel `8585658639310171247`: the 14 ongoing operational
policies above plus three retained BE-P1-072 SQL-shutdown window policies for
window `8045dc20b77b18991f75740b6a0a8977`:
- `SQL shutdown execution FAILED`
- `SQL shutdown expected launch unobserved`
- `SQL shutdown shutdown completion unobserved`

Their PromQL upper time
bound is `2026-11-09T23:54:20Z`, so the windows are expired. They remain
enabled in Cloud Monitoring; expiry is not deletion. They are not part of the
14-policy operational delivery-proof denominator. No policy was changed.

Read-only Cloud Run state on Nov 4: `carenet-backend-staging-be075-candidate`
serves 100% of API traffic. `carenet-backend-staging-be079-expiry-proof` is the
latest ready revision but is not serving; the latest created revision is
`carenet-backend-staging-be079-default-restored`. Do not describe BE-079 as
deployed to 100% or promote it without the normal review and rollout gates.

## APP-READY-097 - Sanitized Release-Health Source Path (DONE)

PR #277 merged at `9c84e436a4e6457d9d49c157db19caef2e34b652`; integration CI
`42046284344` passed all 1,366 tests, analyzer, debug APK, Android release
lint, signing, and environment regressions. Two tests connect the Flutter
error bridge, consent/session coordinator and strict HTTP adapter through a
fake transport. The default-off path proves no session read or HTTP request;
the opted-in path asserts the exact allowlisted payload and excludes private
error/context. The test inventory increased by exactly two from 1,364; no tests
were removed, skipped, disabled or weakened. No runtime, backend, dependency,
cloud or provider configuration changed. This remains source-path evidence,
not proof of deployed admission, log retention, real mobile submission, native
crash handling or device behavior.

The dated slice notes below are historical work records. The current action
authority is the single **NEXT** row in the task table; older branch/test/CI
states do not override the current integration checkpoint above.

## APP-READY-086 - Readiness Alignment (Historical Work Record)

IN PROGRESS. Password validation and confirmation compare NFC-normalized
values using exactly pinned `unorm_dart: 0.3.2`, retaining the backend's
15-128 UTF-16 code-unit bounds and weak-password rules without rewriting input.
Five new password tests cover normalization and retained validation behavior.

`reminder` and `schedules` resolve to `DeferredFeaturePage`, not their retained
local shells. Do not confuse these deferred routes with `selectedDates`: the
backend-owned professional Schedule/recurring availability surface is unchanged.
The iPhone plist's portrait and portrait upside-down orientations now match
Flutter startup; all four iPad orientations remain intact without requiring
full screen. The native checker includes four in-memory negative probes for
iPhone drift, missing iPad orientation, Flutter drift, and full-screen opt-out.

Eight targeted tests (five new password tests and three existing route-contract
tests), all 1,182 Flutter tests (1,177 base plus five additions, no removals),
the analyzer, diff check, native iOS configuration checker, and staging debug
APK build passed. Independent diff review found no concrete defects. CI
verification for this slice remains outstanding. Earlier slices' proof below
does not establish those gates for APP-READY-086; no device or full production
readiness is claimed.

## APP-READY-085 - Notification Preference Accessible Names

IN PROGRESS on `slice/APP-READY-085-notification-preference-labels`, base
`a3f42bc`/1,176 tests. The active preference switches previously exposed only
repeated Push/Email names. Category-qualified names now distinguish all fourteen
controls while preserving native switch behavior. Twelve focused tests, all
1,177 full-suite tests, analyzer and independent review pass. One regression is
added over the retained baseline. Staging debug APK passes; CI remains a delivery gate. No provider
activation or backend changes.
APP-READY-084 was merged through PR #257 at this base with all PR CI gates green;
its older pending notes below are historical. Integration CI is still running.

## APP-READY-084 - Executable Route Authority

IN PROGRESS on clean isolated branch
`slice/APP-READY-084-route-authority-recovery`, base `900e5ae`/1,173 tests.
`RouteName.values` inventories all 79 identifiers and one exhaustive test proves
exact active widgets, approved aliases, fail-closed deferred routes, the
reserved `login` route and unknown-route behavior. `ROUTES.md` is corrected to
match runtime authority. No route mapping, dependency, native, backend or cloud
change. Analyzer, seven targeted tests, all 1,176 full-suite tests, staging debug
APK and independent review pass. CI remains a delivery gate. The six-file slice was reconstructed from
recorded patches in `E:\CareNetWorktrees\mobile-route-recovery` after F: became
unreadable. Further filesystem recovery is separate from implementation. The
integration branch is now protected with strict
required Flutter CI, PRs, conversation resolution, admin enforcement and no
force-push/deletion. Staging Cloud SQL is stopped while unused.

## APP-READY-082H - Consultation Audio Permission Policy

IN PROGRESS within sole NEXT task082. Clean isolated branch
`slice/APP-READY-082H-consultation-audio-permissions`, base `0913862`/1,153 tests.
Filled Task Spec in PHASE_1_APPOINTMENT_CONSULTATIONS.md: remove unnecessary
Bluetooth join prompt, retain microphone/camera and SDK-owned routing, label
speaker preference truthfully with accessible toggle semantics. No RTC authority,
controller/adapter, backend, native/dependency or navigation changes.
Largest-text overflow is repaired in the active shell with separated status,
media and scrollable control bands. All1,169 tests (1,153 retained+16 new),
targeted65, analyzer, debug APK, fresh623-task release lint and local protected
signing/environment/backup/flavor checks pass. Independent static
review found no actionable issues. Signed artifacts and CI remain delivery gates.
APP-READY-082G source delivered in PR254, reviewed1751ca8/merged0913862; PR and
integration CI green. Its older pending notes below are historical. Full
readiness and live provider/device acceptance remain incomplete.

## APP-READY-082G - Foreground Messaging HTTP Recovery

IN PROGRESS within sole NEXT task APP-READY-082. Clean isolated branch
`slice/APP-READY-082G-messaging-http-recovery`, base `8b8e9fc`/1,126 tests.
Filled Task Spec: `PHASE_1_MESSAGING_REALTIME.md`. Close the confirmed lost-expiry-
hint inbox gap with bounded owner-aware HTTP recovery after failed pre-ACK auth,
not guessed socket-error refresh or background polling. Source/storage/backend/
dependency/route boundaries and full verification gates are in that spec.
All1,153 tests (1,126 retained+27 added), analyzer, staging debug APK, fresh
release lint623tasks, signing/environment/backup/flavor gates pass. The401
regression fails without recovery emission and passes restored. Independent
review is clear. Signed artifacts and CI remain delivery gates.
082F source delivered in PR253, reviewed `aec4e8f`, merged at this base; all
PR/integration CI lanes green. Its older pending text below is historical.
Full readiness, legitimate session/provider and later device proof remain open.

## APP-READY-082F - Messaging Transport Readiness

IN PROGRESS within the sole NEXT task APP-READY-082, not a new product task.
Base `e9f21d4`/968 tests, clean isolated branch
`slice/APP-READY-082F-messaging-realtime-ingress`. The filled Task Spec and
selected configuration/session/protocol/file/verification boundaries are in
`PHASE_1_MESSAGING_REALTIME.md`. Read it before editing feature code.
Backend PR176 source/CI/image and public native negative-boundary proof are
complete, but valid-session/device/message-delivery acceptance is not claimed.
Repair gateway-derived sockets, premature connected state and captured-token
reconnect using existing session-generation and shared refresh authority.
No new messaging product feature, route, backend, dependency, native, payment,
call or notification work. No existing account reset or forged token for proof.
Prior APP-READY-082E PR252 delivered at this base with968 tests and green
integration CI; its older pending wording below is historical. Full readiness
and APP-READY-082 stay partial. Source implementation, independent review and
final-source analysis, staging debug APK and all 1,126 tests pass after review
repaired dropped inbox reconnect catch-up with a coalesced trailing fetch and
two delayed-response tests. Inventory:
968 retained plus 158 added; one obsolete HTTP-derived URL expectation renamed,
no deleted/skipped tests. Repaired-source fresh release lint (623 executed
tasks), protected signing regressions and all 30 environment probes pass.
Signed staging artifacts and CI remain delivery gates.

## APP-READY-082E - In-Flight Verification Cancellation Proof

Within the sole NEXT task APP-READY-082, add transport-level cancellation
coverage without changing runtime behavior. The new repository test waits for
the signed PUT to reach Dio's adapter, cancels twice, observes its cancellation
future and requires typed cancellation with no upload-complete request.
Removing the existing cancellation binding made this test fail; restoring it
passes. This proves the adapter boundary, not physical socket teardown, storage
rollback or provider/device acceptance. The nine repository and 45 combined
repository/profile tests pass. Full analysis reports no issues, all 968 tests
pass (967 retained plus one added), and the staging debug APK builds. Fresh
release lint passes with all 623 tasks executed. An initial lint run failed
path escaping in ignored local.properties; only that local file was corrected,
without suppressions or tracked native changes. PR/CI remain delivery gates.
No production, dependency,
backend or route change.
Later manual acceptance: cancel a real in-flight verification upload on the
approved staging fixture; confirm no completion or success notice. Fixture and
device approval remain separate. APP-READY-082 stays partial and sole NEXT.
Prior finance prerequisite PR251 merged at 0cdd87c with exact-head and
integration CI green; its older pending statements below are historical.

## APP-READY-082D - Finance Feedback Accessibility Prerequisite

Within the still-partial APP-READY-082 task, expose existing asynchronous finance
notices as live-region semantics. Scope: professional_finance_shell.dart,
financial_flow_test.dart and canonical companion docs only. Prove success/error
semantics with controlled repository responses before and after the repair;
preserve existing calls, safe copy, finance authority and layout. No payment
activation, provider, backend, dependency, route or financial-rule changes.
Both new tests first failed on the unchanged screen's missing live-region flag.
All seven focused tests, full analysis and all 967 tests pass (965 retained plus
two added, no retained assertion changes). Independent source/test review passes.
Staging debug APK and fresh release lint (623 executed tasks) pass. Local SDK
escaping was corrected only in ignored local.properties after Flutter generation;
no tracked native settings or lint checks changed. Exact-head/integration CI
remain pending. APP-READY-082
remains the sole NEXT row.
Later manual acceptance: with a screen reader, update a consultation price and
verify a single intelligible result announcement without moving focus
unexpectedly. Physical accessibility and provider acceptance are not claimed.

Prior APP-READY-082C delivered in PR250 at merge70e8fa9. Exact-head
CI39938076363 and merged-result CI39939727885 passed all gates, including965
tests. Its older pending-CI paragraphs below are historical.

## APP-READY-082C - Public Link Error Boundary Prerequisite

Within the still-partial APP-READY-082 task, contain platform-launch failures
from Account and signup public links. Both a returned false and a thrown
launcher exception must use the existing fixed user-safe snackbar. A completed
launch must not show a failure. Preserve mounted checks after asynchronous
completion and never display or log exception internals.

Scope: account_shell.dart, sign_up_con.dart, their existing flow tests and
canonical companion docs only. No URL, legal copy, authentication, route,
dependency, provider or backend changes. Focused false/throw/disposal tests,
full analysis/tests, staging debug APK, release lint and exact-head/integration
CI are required. All 69 focused tests, full analysis and all 965 tests pass
(953 retained plus 12 added; no retained test changes). Independent source/test
review passes. Staging debug APK and fresh release lint (623 executed tasks)
pass. An earlier lint run failed ignored local SDK-path escaping; corrected
locally and rerun without suppressions or tracked build changes. CI remains
pending. APP-READY-082 remains
the sole NEXT row.
Manual acceptance later: open signup legal and Account support/privacy/deletion
links; verify success, safe failed-launch feedback and safe navigation away
during a pending launch. No device acceptance is claimed here.

## APP-READY-082B - Permission Error Boundary Prerequisite

Within the still-partial APP-READY-082 task, distinguish real HTTP 403 permission
denials from HTTP 401 authentication failures in Profile and Onboarding clients.
The former combined mapping could show sign-in advice and make the readiness
repository unnecessarily refresh and retry. Return the existing `forbidden`
failure type for 403; preserve 401 recovery and backend-owned role authority.
Scope: two client mappers, focused actual-response/repository tests and companion
docs. No routes, DI, storage, backend, dependencies or lifecycle changes.
Verification: 17 focused tests pass; complete analysis and all 953 tests pass
(949 retained plus four added, no removed or weakened assertions). The full
staging debug APK and freshly executed 623-task release lint pass. Local builds
used an isolated cache and bounded JVM/workers; no tracked build changes or
disabled checks. Independent diff review found no actionable issue. Exact-head
and merged-result CI remain required before delivery. APP-READY-082 remains the
sole NEXT row and partial; no device/provider/payment acceptance is claimed.

## APP-READY-082A - Registered Profile Editor Identity Prerequisite

Authorized bounded prerequisite within APP-READY-082, not a second next task.
Only `edit_your_name_shell.dart` runtime changes: remove seeded local name
fallbacks after missing profile or failed load; retain backend prefill, safe
messages, display-name save and the null-profile save guard. Canonical-router
regressions cover null profile, 401, 403, network/unexpected failure, missing DI
and successful backend field preservation. Local verification passes: 51 tests
across the new route file, `manage_profile_flow_test.dart` and
`profile_repository_test.dart`; targeted analysis of the changed screen/test
reports no issues. Full analysis passes and the complete suite passes 949 tests
(942 retained plus seven added; none removed or changed). The staging debug APK
build and Android release lint pass. Local lint used an isolated dependency/
transform cache, bounded JVM/workers and fresh task execution; ignored local
SDK-path escaping was corrected without tracked native/build changes. Initial
source-head CI `39773149140` passed all checks, including 949 tests. Final-head
and integration evidence belongs to [PR #248](https://github.com/Carenetmed/Mobile-App/pull/248)
and must be green before merge. Physical-device verification is not claimed.

APP-READY-082 remains the sole NEXT row and partial. This source repair does
not close restore, RTC, provider, admin, signing or physical-device acceptance.
No API/router/dependency/cloud/backend changes are included in this prerequisite.
Later manual acceptance: open the registered name
editor; verify failed loads show an empty name, valid loads show backend identity,
and successful saving preserves category/specialty/bio. Device execution is not
claimed. After this prerequisite, return to APP-READY-082's existing gates.

**Mandatory:** `docs/WORKING_AGREEMENT.md` before writing code.
**Also mandatory:** `docs/ARCHITECTURE_RULES.md` + `docs/TASK_TEMPLATE.md` before implementation.

**No old chat.** Read `docs/README.md` for doc index.

| Path | Role |
|------|------|
| Project | `C:\Users\asd\Music\Mobile-App-master` |
| Blueprint | `C:\Users\asd\Music\project-blueprint\project-blueprint\` |

---

## Active phase

**APP-P1 - Phase 1 consultation marketplace narrowing**

## Current production-readiness continuation

Current mobile integration: `feature/frontend-milestone` at
`51c3a2a3353dfe2c6544072300651ec4b23680a4` (APP-READY-081 proof/PR #246 merge);
current baseline: 942 Flutter tests. Protected dirty worktrees and pre-Phase-1 archive refs must
remain untouched. Use isolated worktrees. Keep Cloud SQL running only while
the staging backend/admin service depends on it; do not stop a required service.

### APP-READY-079 Readiness-Aware Sign-In And Session Restore (Done; PR #243 Merged)

Branch `slice/APP-READY-079-auth-readiness-resume` checks backend account
readiness after ordinary email/Google sign-in and authenticated startup only
when no booking intent is pending. It uses the existing readiness resolver;
session/readiness role mismatch and inactive readiness fail closed without
clearing the session. Booking-intent recovery and signup readiness remain
unchanged. Email-verification gating remains an unresolved product/backend
decision. Focused tests pass (61), the full suite passes at 940 (+7 over the
933-test base), analysis is clean, and the staging debug APK builds. No tests
were removed or skipped. PR #243 reviewed head `6b97c72e742c4635a879f99570b50fb31483d91e`
merged at `94f20dc1beea79f3773c7c846a40dd32bc415a67`. PR CI `39203627650` and
post-merge integration CI `39205075146` passed.

### Staging Admin State (Historical Snapshot; See Current Checkpoint Above)

APP-READY-077's source/deployment/first-operator setup is complete. The Web
console is deployed behind Cloud Run IAP; the first staging super-administrator
was provisioned through the backend's two-phase operator procedure. At this
snapshot the backend revision `carenet-backend-staging-00014-jhw` was at 100%
traffic. The operator
completed password setup and application login;
screenshots prove SUPER ADMIN access and the verification queue. IAP access and
CareNet application login are separate. Web PR #10 fixed canonical-origin
validation, and PR #11 added authenticated document downloads. Web main is
`8dfbaada9d4a55d7e0781bca7ae9e97cc40a117e`; both PR and post-merge CI passed.
Admin revision `carenet-admin-staging-00006-55n` serves 100% traffic. Its
Download button is deployed; actual operator download remains unproved. The
63-byte integrity-smoke PDF failed browser preview; its content has not been
validated. Do not approve/reject it or declare safe preview complete. No
production payment/provider activation occurred; temporary local proxies are
stopped.

### APP-READY-081 Auth-Link Signing Association (Merged And Deployed)

Goal: make hosted Android links trust each flavor's approved upload certificate
instead of the shared debug certificate. Scope: static association, two
configuration tests, canonical signing/Firebase/status documentation. No auth,
router, backend, native, dependency, or legal-page behavior changes. All nine
live Hosting files matched this base before editing. The installed Firebase
CLI includes `.well-known/assetlinks.json` under the existing ignore rules;
no ignore-rule change was needed. Phone automatic-verification and Play
signing remain separate gates.

Local verification: focused public-link tests 3/3; full Flutter suite 942/942
(940 base plus two new tests in `hosted_app_links_test.dart`, none removed or
renamed); analyzer clean; staging debug APK builds; dependency lock unchanged.
Independent read-only diff review found no blockers. Reviewed head
`edbd6f17b477b098845e06874659f8a6200017ba` passed CI `39281499795` attempt 2,
including release lint, signing and environment checks. Attempt 1 passed tests
and analysis but failed downloading an Android SDK archive; source was unchanged
for the successful rerun. PR #245 merged at `1ab1075`. Integration CI
`39288540689` passed on the exact `1ab1075` integration commit. PR #246
subsequently merged the documentation proof without changing runtime code.

Hosting version `3eed605e5b2bc4cc`, release `1792428509839000`, published at
2026-10-19T16:48:29Z. Finalized manifest verification preserved exact live config
and all other file hashes. Direct GET returns 200 application/json, max-age=300,
and the exact reviewed mapping; all eight other source pages/assets remain
unchanged and return 200. Firebase Management API independently confirms both
approved upload certificates are registered to the matching Android apps. The
previous version `33e3db3f1cd6c394` remains available for rollback. Hosting REST
used existing Google Cloud authentication; no secret was exported or logged.

### Current Operational Follow-Up

APP-READY-082 remains the one next task. On Nov 4, thirteen monitoring policies
and the email notification channel read back enabled; all observed alert
records were closed. This verifies configuration/state only, not delivery for
every policy. All three Scheduler jobs are paused, SQL is STOPPED/NEVER, and
Cloud Run has no minimum-instance floor. The Nov 4 disposable PITR proof
verified schema/migrations and deleted its clone; one 56m08s restore is not an
RPO guarantee. See `PHASE_1_OPERATIONAL_READINESS.md` for residual RTC,
worker/provider, RPO/security, admin-file, release, iOS, and device gates.
No recurring worker or unnecessary probe was enabled.

### APP-READY-075 Reminder And Schedules Accessibility (Done; PR #240 Merged)

PR #240 merged as `0e0a65b268d7561f2376c846b24a52045cbf2854` from final
reviewed head `f8593aaba297c36ede61a61a379417398ecbfce1`. Exact-head CI
`39064828444` and post-merge integration CI `39066131745` passed. The suite is
930 tests (928-test base plus two direct-route accessibility tests); analyzer,
debug APK, Android release lint, signing, and release-environment checks passed.
The Reminder and Schedules screens remain deferred/read-only: no persistence,
schedule mutation, sharing, or notification delivery was activated. Local full
suite execution could not complete on Windows because of C: temporary-space and
test-isolate startup failures; the exact-head and integration CI suites passed.

### APP-READY-076 Readiness Handoff Reconciliation (Done; Historical Snapshot)

Reconciled stale handoff entries after APP-READY-073 PR #239 and APP-READY-075
PR #240 merged. PR #239's iOS/Flutter CI and integration runs passed; PR #240's
final-head and integration CI passed 930 tests, analyzer, debug APK, and
Android release policy checks. The correct private Web repository is
`Carenetmed/Web-Developers`, not `ridwanmullick/carenet-web`; its current main
is `8dc563435fb78be47c977a73a2311a377aed671e`, with the protected `/admin`
console and container preflight present but no deployed image.

Read-only cloud inventory on 2026-10-18 found only the staging backend Cloud Run
service; `carenet-staging-postgres` was `STOPPED` with activation policy `NEVER`,
and both Cloud Scheduler jobs were `PAUSED`. No cloud resource was changed.

### APP-READY-078 Account Email Verification Reachability (Done; PR #242 Merged)

The Account email row now opens the existing backend-backed verification
screen. It displays authenticated `AuthUser.email` and `emailVerified`, and
offers a verification request only while the backend reports the address
unverified. The router resolves `editEmail` to this screen instead of the
deferred placeholder. The page no longer reads local demo identity or hardcodes
“Verified”. Registration itself still does not request a verification email or
block onboarding; whether verification must be mandatory at signup is an
unresolved product/backend policy decision. Request copy says the API accepted
the request, not that delivery is guaranteed. Token-confirm behavior is
unchanged.

Focused `account_flow_test.dart`: 44 passed. Full Flutter suite: 933 passed
(930-test base plus three net new tests; the old deferred-route expectation was
replaced with active route coverage). Repository-wide analyzer is clean, and
`flutter build apk --debug --flavor staging --no-pub` passed. No dependencies,
backend, provider, cloud, native config, or lockfile changes. Commit
PR #242 merged at `f8aea76957d242f8c23d35f20f4f6d66a28408bd`; its 933-test
baseline and GitHub Actions passed. Physical-device verification remains
pending. Manual check:
Account > Email address; confirm the real address/status, request a link when
unverified, follow the link, then refresh Account to confirm the backend status
changes.

The first no-flavor debug command emitted staging and production APKs but
Flutter did not recognize the multi-flavor output. The canonical explicit
staging command, `flutter build apk --debug --flavor staging --no-pub`, passed
after dependencies were fetched into an E:-resident Pub cache with the lockfile
enforced. The staging debug APK is at
`build/app/outputs/flutter-apk/app-staging-debug.apk`. No Gradle project
configuration, dependency, or lockfile change was needed. This remains a local
build only; CI and physical-device verification are still pending.

### APP-READY-077 Staging Admin Console Gate (Done; Browser Smoke Pending)

The console is deployed behind IAP and the first staging super-administrator
has been provisioned using the preview/prepare/wait/revalidate/activate process.
Browser-level review and authenticated queue/document-preview smoke still need
the operator to finish password setup and sign in. Never use the staging
provisioning procedure in production.

The deployed service uses a request-billed Cloud Run endpoint with direct IAP;
no load balancer was added. Cloud SQL remains running because staging depends on
it. Continue to avoid unnecessary services and stop temporary proxies after
each operation.

### APP-READY-068 Notification Account Isolation And Transport Lifecycle (Done; PR #233 Merged)

PR #233 merged as `84856725171f49ee1731b5ade7a4aedc6286c7ac` from reviewed head
`0a93aecb7675776d55ad4f232869735b3ccd0709`. Android CI `38944217173`, iOS
simulator staging/production CI `38944232798`, and integration CI `38947622870`
passed. The suite had 924 tests; no tests were removed, skipped, or disabled.
The original protected worktrees and archive refs remain untouched.

The implementation closes two reviewed notification gaps. It resolves each
foreground push ID through the authenticated notification repository and current
session generation before local presentation. It never renders raw FCM title/body;
generic copy appears only after the backend confirms that ID belongs to the current
account. It rechecks lifetime and account after asynchronous boundaries and clears
local notification presentations on account change/logout where platform APIs
permit.

Give NotificationTransport an explicit disposal lifecycle. Firebase
initialization cannot be cancelled; a late completion after timeout/disposal must
check its invalidated generation before attaching listeners. Dispose cancels all
three attached subscriptions. Detached foreground/tap/token callbacks contain
errors. Local OS cancellation is best-effort and does not block logout; native
Firebase initialization/display already in progress cannot be forcibly cancelled.

Implemented scope: FirebaseNotificationTransport, NotificationTransport/test
fakes, NotificationCoordinator, notification account-isolation/coordinator
tests, and six canonical status/decision/deferred docs. The coordinator verifies
foreground IDs against the authenticated notification endpoint and session
generation. Local presentation uses fixed generic copy, never FCM title/body;
session invalidation clears displayed notifications where supported. Transport
disposal cancels attached streams and blocks late initialization from attaching
listeners. A display already in a native plugin call is cancelled after that call
returns if its account generation was invalidated; native initialization/display
cannot be forcibly cancelled mid-call. Detached callbacks and provider stream
errors are contained. No backend, route/UI redesign, dependency, Firebase
project, credential, or cloud change.

Local verification on Flutter3.41.5:28 targeted notification tests, full924 tests,
analyzer clean, diff check clean, and pubspec.lock unchanged. Inventory is
911+9 transport lifecycle tests+4 account-isolation tests=924; no tests were
removed, disabled or skipped. Independent adversarial source review found no
blocker; exact-head Android/iOS CI remains a gate. Local native builds were not
run due the constrained
disk environment. A provider call that never returns cannot be interrupted; only
late listener attachment and eventual stale display cleanup are controlled.
Independent review's logout-delay finding was fixed by synchronously invalidating
presentation while scheduling local cancellation without blocking account changes.
Backend unregistration and local notification-store cleanup retain their existing
bounded waits.

### APP-READY-069 Auth And Onboarding UX Integrity (Done; PR #234 Merged)

PR #234 merged as `4e3bfb3d011b112f4d4e22052448154d2dd6abf4` from reviewed head
`e98cd3cdef18812b112b9ba6ff218fba08a8c9ba`. PR CI run `39002947831` and
post-merge integration run `39004617605` passed. The full suite has 926 tests;
the inventory is 924 +2 new tests, one existing patient-validation test
renamed/reasserted, and no tests removed, skipped, or disabled. Analyzer, debug
APK, Android release lint, protected release-signing regression, and release
environment regression passed. The PR changed 14 files and did not alter
dependencies, backend, provider/cloud configuration, payments, or native build
configuration.

The repair sends missing email-verification links to canonical sign-in, makes
signup booking-intent recovery failures fail closed and recoverable, clears
obsolete auth routes after normal auth fallback, matches patient required
fields to backend readiness (`name` and `country`), and repopulates backend
profile/catalog values after retry without replacing non-empty user input.

### APP-READY-070 Google OAuth And iOS Callback Configuration (Audit Complete; Provider Setup Pending)

The canonical Firebase project is `project-a96784ee-811c-46ab-a7b`, project
number `599365440227`. Console evidence supplied on 2026-10-17 classifies
`599365440227-2q9l9capubk9bhmqslhsfliuve5u3ne6.apps.googleusercontent.com` as
Web application,
`599365440227-nu3bf67posvqpcd6uc38bubqu9rl28q4.apps.googleusercontent.com` as
Android, and
`599365440227-dct2dkdh0tj79an085ocmghpgv6dic82.apps.googleusercontent.com` as
iOS. The iOS client ID is
`599365440227-dct2dkdh0tj79an085ocmghpgv6dic82.apps.googleusercontent.com`;
its reverse URL scheme is
`com.googleusercontent.apps.599365440227-dct2dkdh0tj79an085ocmghpgv6dic82`.
The copied details omitted the Android package/SHA and iOS bundle ID, and showed
only one iOS client, so the initial audit did not prove a client existed for
both `com.carenet.app.staging` and `com.carenet.app`. APP-READY-073 later
verified both iOS bundle associations through Firebase SDK config reads.
Repository flavor IDs are
`com.carenet.app.staging` (staging) and `com.carenet.app` (production); the
recorded local debug SHA-1 is
`79:DC:39:4B:88:BF:0B:C5:3F:C9:A1:DC:08:1F:F7:09:E4:6D:95:53`. These are
comparison values, not proof of the console Android client's association.
Do not assign the existing iOS client to a flavor until its bundle association
is confirmed and a client is available for the other bundle ID.
The code currently passes only `GOOGLE_SIGN_IN_SERVER_CLIENT_ID` to
`GoogleSignIn.initialize`; `ios/Runner/Info.plist` has neither `GIDClientID` nor
`CFBundleURLTypes`. Staging and production iOS bundle IDs are correctly
`com.carenet.app.staging` and `com.carenet.app`.

Read-only Google Cloud project metadata is accessible, but the workforce OAuth
client list is not the standard Google Auth Platform credential registry. The
Firebase Management API denied the current CLI principal access to the
registered iOS app SDK configs. The user has supplied one iOS client ID and
reverse URL scheme, but its bundle association is missing. Do not assign it to
a flavor without confirmation or alter provider/backend settings. Required
evidence is the Android client's package/SHA, the iOS client's bundle ID, and
an iOS client for the other registered bundle. Once verified, the smallest
source repair is to add
flavor-specific iOS OAuth client IDs and matching reversed-client-ID URL
schemes while retaining the existing Web server client ID for backend tokens.
No credentials or Google/Firebase app configuration files were changed. Audit
outcome: the console evidence classifies all three supplied IDs and provides
the iOS callback scheme, but does not establish the Android package/fingerprint
or the iOS bundle association and second flavor client. Actual provider/source
configuration remains blocked on those external console facts.

Read-only staging probes on 2026-10-17: `/health` returned `ok`; `/health/ready`
returned `unavailable` because database and migrations checks were unavailable.
Provider checks reported email, `googleAuth`, and verification storage `ok`.
Read-only Cloud SQL inspection showed `carenet-staging-postgres` is `STOPPED`
with activation policy `NEVER`; the staging Cloud Run service's latest ready
candidate has 100% traffic and references this instance. This explains the
database-dependent readiness failure and is consistent with keeping staging
SQL off between smoke windows. Do not start it without an explicitly scheduled
test window. No cloud service was started or changed.

### APP-READY-071 Verification Authorization Semantics (Done; PR #236 Merged)

The verification API client now maps HTTP 401 to `unauthorized` and HTTP 403 to
`forbidden`. The existing verification UI therefore asks the user to sign in
again only for 401 and explains that the current account cannot manage
verification for 403. Both paths suppress backend details. Focused tests cover
the status/type mapping and the forbidden safe message. Verification upload,
storage, backend authorization, and professional readiness behavior are
unchanged. Local proof: repository tests 8/8, the new 403 widget regression 1/1,
analyzer clean, and `git diff --check` clean. Running the entire large profile
management widget file hit the local Flutter runner's root-isolate timeout; the
focused new test and an existing verification error widget test both passed.
PR #236 merged reviewed head `054d2da71e3426d5926ac8cb6f21b20d167e3ec6` as
`d25c810e5275b8a5b084b2e99766f6fe66033524`. PR CI `39019115901` and
post-merge integration CI `39021212587` passed: 928 tests, analyzer, debug APK,
Android release lint, signing, and release-environment checks. The 926-test
base gained 2 focused tests; none were removed, skipped, disabled, or weakened.
No dependency, lockfile, backend, native, provider, or cloud change.

### APP-READY-072 Professional Verification Administration Audit (Done; Read-Only)

Backend main was audited at `43836bbe2b07b0c4a8e8f1b3fd64bd1ca26a5e0b`.
The verification admin controller exposes `GET /admin/verifications`,
`GET /admin/verifications/:documentId/read-url`, and
`POST /admin/verifications/:documentId/decision`, guarded by JWT plus
`ADMIN`/`SUPER_ADMIN` roles. Queue data is bounded; a short-lived document read
URL is issued only for eligible current evidence and is not written to audit
records. Only `APPROVED` and `REJECTED` decisions are accepted. A serializable
transaction protects the latest pending evidence decision and keeps document,
aggregate professional status, and audit event consistent.

The backend first-admin CLI is staging-only, preview-first, requires an
explicit TTY confirmation, and uses a two-phase prepare/activate process with
eligibility revalidation; it has no public bootstrap endpoint. Repository
records state that no operator identity was selected and the CLI was not run.
This is repository evidence only; no live database was queried, so this audit
does not claim current database state. The recorded 2026-07-12 staging smoke
covers health/readiness, patient registration/login, public professionals, and
patient profiles, not admin login or review operations.

The separate Web console is in `Carenetmed/Web-Developers` main at
`8dc563435fb78be47c977a73a2311a377aed671e`; historical merge
`6e94fcd3ee44c881a2625918e179928a0f65b659` is part of that history. It validates active,
email-verified `ADMIN`/`SUPER_ADMIN` identity, keeps access tokens in memory,
uses an HttpOnly/SameSite Strict refresh cookie, same-origin API proxy checks,
no-store responses, and an on-demand short-lived signed document preview.
Web PR #9 merged at `8dc563435fb78be47c977a73a2311a377aed671e`; its exact-head
CI `39061542203` and main CI `39061797496` passed. The container preflight and
browser tests use local/mock services and do not prove staging or cloud
behavior. The current Web documentation confirms that the
container image is not pushed or deployed. The read-only 2026-10-18 project
inventory found no admin Cloud Run service; SQL remains stopped/NEVER and both
schedulers remain paused.

Conclusion: the review API and console source are implemented and CI-tested,
but operational admin review is not proven usable. Private hosting/perimeter
protection, explicit operator selection and staging-only provisioning, and an
admin-specific staging smoke remain. This was read-only: no account was
provisioned, no cloud resource was changed, and no protected worktree or archive
ref was touched.

### APP-READY-073 Canonical Google OAuth App Association And iOS Callback (Done; PR #239 Merged)

PR #239 reviewed head `9beadb5863712c93210552fa0d2e80f052e98019` merged as
`4cfe18d73cd142f2c3f1f39c1cddddd407b0351a`. Exact-head Flutter CI
`39033607614`, iOS simulator CI `39033607610`, and post-merge integration runs
`39034721058`/`39034721104` passed. The 928-test suite remained intact. Staging
and production iOS client/scheme associations are wired to their matching
flavors; backend Web-client audience and provider authority are unchanged.
Simulator builds do not prove Apple signing or physical-device Google sign-in.
Android production OAuth remains a release-signing-specific gate.

Read-only Firebase SDK-config inspection succeeded with the canonical project
as a per-request quota project; global gcloud configuration was not modified.
Firebase now confirms staging bundle `com.carenet.app.staging` has iOS client
`599365440227-kbjtm738r7gs46tir1tcohieqb931n97.apps.googleusercontent.com` and
reverse scheme
`com.googleusercontent.apps.599365440227-kbjtm738r7gs46tir1tcohieqb931n97`.
Production remains paired with its own `com.carenet.app` client and scheme.
Android staging's package/debug SHA-1 association is confirmed; Android
production still lacks its release-signing-specific client and remains a later
gate. The Web client remains the backend ID-token audience. Exact associations
are in `GOOGLE_SIGN_IN_SETUP_PREREQUISITES.md`.

`ios/Runner/Info.plist` now reads the native Google client ID and reversed URL
scheme from flavor build settings. All Debug/Profile/Release staging configs
use only staging values, and the production configs use only production
values. The existing iOS flavor checker verifies all six config pairs and both
Info.plist substitutions. Dart continues passing the Web client as
`serverClientId`; no provider authority, backend audience, dependency, Firebase
project setting, or secret changed. Local Xcode builds are unavailable on this
Windows host. Even green simulator CI does not prove Apple signing or
physical-device/provider acceptance.

### APP-READY-067 Auth Attempt Ownership And Bounded Reads (Done)

Base is PR231 merge `e63471a652cbf9672f5b3e1ef41537ec3cfd076d`.
Exact-head Android38866678366/iOS38905320080 and integration38907469546 all
passed;838 tests. The original protected worktrees/archive refs remain untouched.
Reuse this clean isolated recovery worktree on the dedicated067 branch.

Real repository probes with fake APIs proved late login/register/Google responses
can replace a newer account or resurrect after logout. Repair one shared private
attempt owner before API awaits, conditional-save ownership checked inside the
existing serialized store queue, and generation-specific cleanup of superseded
commits. Only backend responses supply identity/roles. Newer failure must not
revive an older attempt; timeouts cannot invalidate a newer owner or release the
actual native write queue. Already-started I/O/callbacks cannot be recalled.

Bound public secure-store read/capture caller waits, including queue waiting,
with default5seconds and fixed non-clearing network failures. Keep `_pending`
attached to original operations. Bound authentication caller waits separately
(default60seconds), preserving underlying ownership/cleanup and uncertain-commit
honesty. Logout invalidates pending auth immediately but must not falsely report
durable clear after storage failure. Existing generation/replay rules remain.

Expected boundary: session_store/auth_repository, the notification SessionStore
test fake, recovery/read-bound/auth-attempt tests, strengthened replay-policy
tests and six canonical docs. No backend, route/UI, dependency/native or provider
change. Verify queued/in-flight writes, old/new account and same-account races,
callback supersession, newer failure, old timeout, late errors and actual shared
401 cancellation. No custom cancellation architecture: probes show Dio already
prevents cancelled retry transport and opted-in stream/FormData replay.

Local proof:93 focused tests, full911 tests and analyzer pass on Flutter3.41.5.
Inventory:838+41 auth-attempt+24 store-wait+6 refresh-wait+2 shared-refresh=911.
No tests removed/renamed/skipped. Two retained stream/FormData tests now opt into
replay explicitly; recovery read failures assert fixed non-clearing errors.
Refresh/logout/reset caller deadlines are60seconds; raw queue/refresh ownership
continues until actual completion. Independent source review found no blocker.
PR232 merged as `a4a253845b54dcaf34feedb1c13e7769525c2005`; reviewed-head
Android38913973578 and iOS38913973129 passed, as did integration38935361083.
No writes to
unhealthy F:, no native pass claimed with low C: space. Cloud SQL remains off;
approved alert/admin identities, disk recovery, signed RC/device and final
Paystack approval remain independent full-program requirements.

### APP-READY-066 Session Recovery Integrity (2026-10-16, Source Verified)

Base is PR230 integration `1f091d288239ff735f4bf1de5da5a4082dec290e`, with
821 tests and both platform lanes previously green. The old repository's fetch
failed on a corrupt unrelated ref; do not repair its metadata or dirty files.
Use the independent C-drive recovery clone/worktree. Protected worktree contents
and archive branch/tag remain unchanged.

Scope: reject unprovable independently stored legacy session fields instead of
assembling mixed-account authority; retain safe single-envelope v1 migration and
v2 generation guards. Test interrupted writes/cleanup/tombstone recreation without
claiming native power-loss atomicity. Bound initial splash restore to five seconds;
ignore its late result and cancel disposed startup work, preserving existing
refresh/booking bounds. No backend, provider, dependency, route or visual change.

Expected files: secure session store, splash screen, session resilience/restore
tests, new secure-session recovery tests, and these canonical status/decision/
deferred/index documents. Full tests/analyzer and unchanged CI remain required. No
device acceptance or full-program completion claim. Remaining cancellation,
optional Firebase lifecycle, operational reporting, signed RC and payment gates
remain explicit. APP-READY-065's old backend drift task is already closed through
BE-P1-043/PR142 and deployed zero-drift proof; do not redo it in Flutter.

Local Flutter3.41.5/Dart3.11.3 verification passes:33 focused tests, full838
(821 retained +12 recovery +5 splash), clean analyzer, Android backup policy with
25 negative probes, iOS static flavor consistency and diff/lock checks. Exactly
one obsolete test is replaced: `legacy complete session migrates atomically`
becomes `complete legacy fields are discarded rather than trusted as a session`.
The seven other resilience cases and all prior splash cases remain. No skip or
weakened retained-flow assertion. Independent source review passes.

Native local APK/lint is not claimed: C: has about1GB free and Windows reports
F: Full Repair Needed. Do not write builds there or repair/delete protected
metadata. Existing unchanged Android/iOS CI must pass before merge; signed RC,
physical interruption and device acceptance remain separate gates. After this
source PR merges, advance to bounded storage/cancellation/provider lifecycle
closure, not content features. The full program remains active.

### APP-READY-064 English/Nigerian Locale (2026-10-15, Verified Source)

Base is PR #229 merge `5955616039ce4bec8b9077d1c54f75e4649e5d82`.
Final PR #229 CI `38549558633` and integration CI `38552538855` passed:
811 tests, analyzer, Ubuntu APK, release lint and signing/environment probes.
This supersedes the pending-merge wording in the historical entry below.

Current scope is presentation only: English/Nigeria app identity, bundled
English day-first date fallback, consistent twelve-hour labels and unchanged
NGN integer-minor-unit formatting. See `PHASE_1_LOCALE_POLICY.md`. Only the SDK
localizations dependency is added; no hosted package upgrade or native change.
UTC/IANA conversion, backend contracts, navigation and money input stay intact.
Full local suite passes 821 tests (811 retained + eight locale + two Schedule);
analyzer, backup privacy probes, iOS flavor static checks and diff checks pass.
Initial failures were old display-string expectations only; all assertion
coverage remains. Independent review found no blocking defect. Both exact-head
native CI lanes and integration push CI remain merge gates, not assumed passes.
The full readiness program is not complete. Local disk/native validation,
deployment/restore/alerts, signed release candidate, iOS hardware and final
device acceptance remain gates. Payments remain last after final confirmation.
Manual locale/device checks are in `PHASE_1_LOCALE_POLICY.md`. After merge,
The former APP-READY-065 backend drift queue entry is superseded by completed
BE-P1-043/PR142 proof; the current independent mobile task is APP-READY-066 above.

### APP-READY-063 Sanitized Release Health (2026-10-14, PR #229)

Base is PR #228 merge `31e0aa9f64a1ed75c7bef8a3f51b5ffd0e1f464a`.
The user chose strictly allowlisted reports through CareNet's backend, not
Crashlytics/native uploads. Backend PR #141 merged at
`f1a3f0b482d533268b43a2caf6ca1df115f5e776`; exact-head/main CI passed
669 unit, 149 E2E and 164 PostgreSQL tests, and image-scan policy. No deployment
is implied. Five historical index-name mismatches remain a separate schema
alignment gate before promotion; BE-P1-042 adds only its enum/index migration.

Mobile now has closed metadata models, generation-bound secure consent, a
private bounded API client, single-flight coordinator, safe root-isolate hooks
and an Account opt-in switch. No raw exception/stack/context, user ID, URL or
clinical/payment/message content is sent. Sharing defaults off; JWT is only
authentication, never a report field. Refresh preserves consent generation;
new login cannot reuse it. Native/process-death reporting remains unavailable.
Reviewed runtime source is `301f9395d44ac96b7283b3b101e35eed3f2c462f`.
The exact committed tree passed all 811 tests and full analysis in a separate
C: validation worktree; 734 retained tests plus 77 new cases, none removed or
weakened. Backup privacy (25 negative probes) and iOS flavor static checks pass.
Initial draft CI `38539680857` passed on `ac3ffd5`, including Ubuntu APK,
release lint and signing/environment regressions. This is not final-head proof:
PR #229 must pass the unchanged complete CI lane on its final reviewed head
before merge. The queue transition below applies only when that PR merges.

Local native builds are not passed: F: attempts were cancelled after cross-drive
Kotlin-cache errors/slow I/O; the same-drive C: build hit the 1 GiB disk safeguard,
including a single-worker attempt at 995,098,624 free bytes after 57 seconds.
No dependency/native/CI file was changed to obtain green results. More local
disk headroom and actual signed release-candidate/device proof remain required.
Task-generated Kotlin caches are retained locally, excluded from the PR; cleanup
was blocked by tooling policy, not hidden in a commit. See
`PHASE_1_RELEASE_HEALTH.md` for failure/cancellation and retention limitations.
SQL and Scheduler have not been started for this source work. Payments and
physical-device acceptance remain gated. The next source slice after PR #229
is APP-READY-064: explicit English/Nigerian locale and formatting consistency.
It has not started. Source completion is not deployment or full readiness.

### APP-READY-062 Integrated Proof (2026-10-13)

Mobile base is `739745a6786b07e1f4c0b392ee1f832896a118f0` (PR #227),
integration CI `38357943329` green. This slice changes four docs only; the
734-test baseline and runtime/test/native/dependency files are unchanged.

Backend PRs #137-#140 merged, current main
`ba40c1bc91ff81289c7bfb3f69c0bb69df24bf68`. Reviewed-head and merged CI
passed notification delivery claim fencing, recipient binding snapshots,
event/reminder freshness and provider/runner/database bounds. Merged CI
`38445314885` proves 659 unit, 105 E2E and 152 PostgreSQL tests; scan
`38445315082` passed existing policy. Source/image proof is not deployment or
zero-CVE proof; the disclosed no-fix upstream HIGH exception remains.

Web PR #8 merged at `6e94fcd3ee44c881a2625918e179928a0f65b659`, integration
CI `38362609676` green: 18 Node tests, five browser cases, lint/build/container
smoke. Preview confirmation is bound to the active document context; synthetic
fixtures do not prove real private-file hosting or approved operator access.

Transport stays at-least-once; timeout means uncertain outcome, not cancellation.
Old workers must drain, the binding migration must apply and the reviewed image
must be promoted before staging acceptance. Local disk-sync failures are recorded
in backend PR #140; clean exact-lock CI provides PostgreSQL proof, not a local pass.
Read-only cloud checks confirm SQL STOPPED/NEVER and scheduler PAUSED. Archive
refs/protected worktrees are unchanged; no deployment/provider/payment activation.

Next is APP-READY-063 privacy-reviewed crash reporting/release-health metadata.
Locale, alerts, restore/rollback/current-image rollout, provider acceptance,
admin hosting/operator approval, iOS signing/hardware and device gates stay open.
Paystack stays last with one final explicit confirmation. Do not claim all 52
findings closed. Earlier snapshots below are historical and superseded here.

The user approved the multi-slice Production-Readiness Completion Program.
Continue it as ordered, reviewable slices. Payments remain the final gated
activity and require one explicit user confirmation before any Paystack-side
or payment deployment mutation. Physical-device acceptance remains after the
automated and cloud gates.

`APP-P1-021F` merged through PR #205. APP-READY-051 through APP-READY-053 are
integrated; APP-READY-051 merged through PR #215, APP-READY-052 through PR #216,
and APP-READY-053 through PR #217 at
`82d597ccd2ef6048742b0f69a6bf5a88743a041d`. PR #217 exact-head CI passed
analysis, 719 Flutter tests, Android debug APK, Android release lint, and
release configuration/signing regressions. APP-READY-055 merged through PR
#219 at `20bc085615bfbe31882100984823797a3c9e47b2`; APP-READY-056 synchronized
the Web admin review status; APP-READY-057 added browser-level admin review
coverage through Web PR #6 at `2ec9dd79b5c321d29225eab341a7285ef19b492d`.
Mobile PR #221 merged at `139b5153cc677a5ac77e0f6e7e857e0028a82492` with
four documentation-only updates and exact-head CI green. APP-READY-058 PR #222
merged at `547e5cc5b52c2e00f10d9c3371f4d20dbf68eafd`; exact-head CI passed 730
Flutter tests. Three independent route audits identified account-detail retry
recovery, live announcement of onboarding catalog failures, and
implementation-facing copy in appointments, verification, and consultation.
The isolated 13-file follow-up passes 115 targeted tests and
`flutter analyze --no-pub`; its full local suite stalled before the first test
started, with no Dart CPU progress, and its local Gradle build also stalled.
Exact-head CI on `08774c1a15544cff72eae44f9b1f3b8d86b0d60b` passed analysis,
733 Flutter tests, debug APK, Android release lint, signing, and environment
regressions. Relative to the 732-test integration inventory, that follow-up
adds one payment-error test and removes/disables none. The second focused
APP-READY-058 continuation merged through PR #225 at
`71fe391e1b0854af880f3ec371df5a51291df2f4`: appointment/call state announcements
and notification-preference retry passed the 71-test targeted group, analyzer,
full 734-test suite, and Android release gates. Read-only GCP
inspection on 2026-10-10 confirms Cloud SQL STOPPED/NEVER, the notification
Scheduler job PAUSED, and staging Cloud Run has no minimum scale. Keep Cloud SQL
stopped, Scheduler paused, and nonessential services off; staging Cloud Run
remains available to the app with minimum instances disabled.

The separate verification console is now `Carenetmed/Web-Developers` main
`bcb7742af0ba6749da9d0a45f694bc6e79755206` after PR #7. Its tests, browser
journey, lint, build, and container preflight passed in run `38072892929`.
Browser proof uses a loopback mock backend; the container smoke uses an invalid
example backend. These do not prove hosting, real document readability,
production cookies, or administrator provisioning.

Read-only staging observations (2026-10-13): Cloud SQL
`carenet-staging-postgres` is STOPPED with activation policy NEVER; the
notification scheduler is PAUSED; Cloud Run `carenet-backend-staging` has no
minimum scale and maxScale 3, so request-based use can still incur charges.
Backups, seven-day PITR, deletion protection, connector enforcement REQUIRED,
and ENCRYPTED_ONLY transport are enabled. No private-network configuration is
returned. The latest successful automated backup is 2026-10-07. Monitoring
has zero alert policies and notification channels. Only migration and
notification-worker Cloud Run jobs exist; RTC reconciliation is not scheduled.
No cloud mutations or backend/provider smoke calls were made. Keep unused
services off and use a bounded activation window for later approved proof.

APP-READY-060 merged in mobile PR #226 at
`31ed6ae8d2627a5aae6c1c5b5fb5eb6798911593`, reviewed head
`6f0d656e76b85e58d829dc177522ec49957e0db7`.
The repository is now `Carenetmed/Mobile-App`; it is public, and the current
account has administrator access. On 2026-10-13, PR Actions runs `38349401977`
and `38349401983`, then integration-push runs `38350943633` and `38350943941`,
passed: analyzer, 734 Flutter tests,
staging debug APK, Android release lint, signing/environment regressions,
and both staging/production iOS simulator builds. Test sources and the
Flutter lockfile are unchanged. The iOS lane also runs on relevant integration
pushes. Final review found and repaired missing CocoaPods configuration includes
for the new flavors, and aligned AppFrameworkInfo.plist to iOS 15. The static
checker validates the references/includes; CI rejects the integration warning.
The final CocoaPods repair is verified in both flavors with no integration
warning. Apple signing, APNs, provider/device acceptance, and production API
configuration remain open. No GCP resources were changed.

APP-READY-061 reconciles current source and control-plane evidence. Backend
main is `8e5175e9ea569630eb91728e449877fafac9a530`; its PR #136 image scan
passed with one documented unfixed upstream HIGH exception. The scanned
`sha256:1c7f7e0e902914355fcab86ef185f09d4c27c6563b682d4cb426c19eff718ad6`
is not deployed. Staging's configured manifest remains `sha256:869a7125...`;
the ready revision resolves its platform image to `sha256:1ad1482e...`.

The audit found two source defects for the next bounded repairs: backend
notification outcomes write by delivery ID after a stale claim can be
reclaimed, and Web decision confirmation can survive preview expiry/reopen.
Capture delivery ownership atomically and fence outcomes/endpoint invalidation;
bind admin confirmation to the active document context. Require late-result
and expiry/reopen regressions before merging either repair. No parallel
workers may edit the same repository paths.

Privacy-reviewed mobile crash reporting/release-health metadata is absent from
the current startup/dependency surface. The explicit English/Nigerian locale
policy is not configured in MaterialApp. These remain program work alongside
current-image migration/rollback/restore proof, monitoring, provider acceptance,
admin hosting/access, and signing/device gates. This record does not declare
all 52 original findings closed.

Earlier local C: space exhaustion made Flutter package resolution and agent
startup unreliable. Final review uses a clean F: clone; do not delete or clean
protected worktrees to reclaim space. The successful GitHub CI runs above
provide full-suite and native build evidence.

Manual acceptance remains for the final device session: join a consultation
with camera or microphone disabled by the backend grant, confirm its control
cannot enable that media, test disconnect during a pending connection and
rejoin, then verify logout/account change stops active capture. Automated fakes
do not prove native hardware shutdown or SDK-internal reconnect republishing.

---

## Task queue (only ONE may be NEXT)

| ID | Task | Size | Status |
|----|------|------|--------|
| 1.1 | Add `lib/core/tokens/` from blueprint `color-palette` (purple `#7000DA` scale + neutrals); document in `COMPONENTS.md` | S | **DONE** |
| 1.2 | `CarenetButton` with Primary/Outline/Disabled/Large per blueprint `buttons/` | M | **DONE** |
| 1.3 | `CarenetTextField` per blueprint `inputfield` | M | **DONE** |
| 1.4 | Refactor onboarding + sign-up phone/email to use 1.2 + 1.3 (no behavior change yet) | M | **DONE** |
| 2.1 | Wire sign-up phone/email Continue -> `finishSignUp` with client-side validation | M | **DONE** |
| 2.2 | Make `finishSignUp` respect its form validation before routing to `communityAgreement` | M | **DONE** |
| 2.3 | Replace sign-up social auth no-op buttons with explicit disabled state and document backend dependency | S | **DONE** |
| 2.4 | Wire "Already have an account? Sign in" from sign-up phone/email to the correct sign-in entry screens | S | **DONE** |
| 3.1 | Wire sign-in phone/email Continue actions to dashboard with local validation (no backend yet) | M | **DONE** |
| 3.2 | Define and wire the `Forgot Password?` path once the target screen/route is confirmed from blueprint or product decision | S | **DONE** |
| 4.1 | Replace dashboard tabs 1-4 `Placeholder()` content with named scaffold screens while preserving bottom-nav switching | M | **DONE** |
| 4.2 | Replace Home tab `Messages` and `Articles` placeholders with real screen content or routed shells | M | **DONE** |
| 4.3 | Fix the bottom-nav Notifications icon and align Home inner tabs with routed feature screens where appropriate | M | **DONE** |
| 5.1 | Integrate dashboard/Home entry points with the dedicated messaging and notifications feature screens without duplicate UI paths | M | **DONE** |
| 5.2 | Wire the dedicated messages list into chat and remove fake secondary navigation inside messaging/notifications where it conflicts with the app shell | M | **DONE** |
| 5.3 | Route actionable notification cards into their dedicated feature destinations and document any remaining non-actionable notification states | M | **DONE** |
| 5.4 | Replace the remaining placeholder-style notification categories with real filtered states or explicit disabled states that match the current feature surface | M | **DONE** |
| 5.5 | Clean up legacy duplicate messaging screens (`Message.dart` vs `Chat.dart` / `Chat_2.dart`) and choose the single route structure we will keep building on | M | **DONE** |
| 5.6 | Start the dedicated appointments/health destination shells needed by remaining notification cards, or explicitly document which cards stay read-only until later phases | M | **DONE** |
| 5.7 | Decide the next notification-backed feature lane (`articles`, `emergency`, or `podcast`) and add its first honest destination shell before wiring more notification cards | M | **DONE** |
| 5.8 | Choose between `emergency` and `podcast` as the next notification-backed destination, and add the first honest shell for the winner | M | **DONE** |
| 5.9 | Decide whether to unlock `podcast` next or intentionally freeze it as read-only until a later content phase; document the decision and, if chosen, add its first destination shell | M | **DONE** |
| 6.1 | Promote the existing readings surface into the first deliberate Phase 6 flow: wire a real path from `readings` to `manage_readings`, and clean up any no-op actions inside that slice | M | **DONE** |
| 6.2 | Decide the next honest improvement inside the readings slice: either make `Download Readings` a real export flow or mark it explicitly deferred and move to device/add-reading onboarding | M | **DONE** |
| 6.3 | Start the add-reading/device onboarding lane from the readings slice using the blueprint `/add-device` and `/blood-sug` references, without inventing fake data export yet | M | **DONE** |
| 6.4 | Decide the next honest readings slice: deepen the `bloodSug` lane with its first entry form/state, or formalize another reading type only if the blueprint gives a real destination to build toward | M | **DONE** |
| 6.5 | Decide whether to persist the saved `bloodSug` entry back into the `readings` dashboard card, or intentionally keep it local until a broader readings-state slice begins | M | **DONE** |
| 6.6 | Decide the next honest readings-state slice: generalize the local store for additional vitals, or keep Phase 6 focused on deepening blood sugar history/trends before broadening | M | **DONE** |
| 6.7 | Decide whether Phase 6 should next add simple edit/delete behavior to the blood sugar history, or stop and move to another blueprint-backed health route | M | **DONE** |
| 7.1 | Start the next blueprint-backed health route after readings, likely appointments, by turning its shell into the first real frontend-ready slice instead of broadening more vitals at once | M | **DONE** |
| 7.2 | Turn `bookAppointment` into the first real booking form/state slice instead of leaving it as a route-only handoff | M | **DONE** |
| 7.3 | Decide the next honest appointments slice: add local confirmation/cancel behavior to the booking draft, or stop and move to the next blueprint-backed route | M | **DONE** |
| 8.1 | Start the next blueprint-backed health/emergency route after appointments by turning its shell into the first real frontend-ready slice | M | **DONE** |
| 8.2 | Decide the next honest emergency slice: add a local dispatch/escalation confirmation step to the distress flow, or stop and move to the next blueprint-backed route | M | **DONE** |
| 9.1 | Start the next blueprint-backed route after emergency by turning its existing shell into the first real frontend-ready slice | M | **DONE** |
| 9.2 | Decide the next honest content slice: deepen articles with local saved/read state, or stop and move to the next blueprint-backed route | M | **DONE** |
| 9.3 | Decide whether to keep deepening articles with local reader actions, or stop the content lane here and move to the next blueprint-backed route | M | **DONE** |
| 10.1 | Start the next blueprint-backed route after articles, likely communities, by turning its existing shell or route target into the first real frontend-ready slice | M | **DONE** |
| 10.2 | Decide the next honest communities slice: add local joined-community state back into the main Circles view, or stop and move to the next blueprint-backed route | M | **DONE** |
| 10.3 | Decide whether to stop the communities lane here and move to the next blueprint-backed route, or add a real local community detail/posts slice only if it is blueprint-backed | M | **DONE** |
| 10.4 | Decide whether to stop the communities lane here and move to the next blueprint-backed route, or add a blueprint-backed `create-a-community` / owner-management slice only if it can stay honest without backend posting flows | M | **DONE** |
| 10.5 | Decide whether to stop the communities lane here and move to the next blueprint-backed route, or add another communities slice only if it can stay honest without inventing posts, media upload, or moderation backends | M | **DONE** |
| 11.1 | Start the next blueprint-backed route after communities, likely Q&A, by turning its existing shell or route target into the first real frontend-ready slice | M | **DONE** |
| 11.2 | Decide the next honest Q&A slice: add a blueprint-backed local detail/answer handoff only if it can stay honest without fake matching or moderation logic, or stop and move to the next blueprint-backed route | M | **DONE** |
| 11.3 | Decide whether to stop the Q&A lane here and move to the next blueprint-backed route, or add another Q&A slice only if the blueprint-backed `q-a-post` path can stay honest without inventing backend distribution or mixed feed logic | M | **DONE** |
| 12.1 | Start the next blueprint-backed route after Q&A, likely account/profile, by turning its existing shell or route target into the first real frontend-ready slice | M | **DONE** |
| 12.2 | Decide the next honest account slice: deepen account/settings/profile management only if the next blueprint-backed path can stay honest without backend auth-change or destructive account APIs, or stop and move to the next blueprint-backed route | M | **DONE** |
| 12.3 | Decide whether to stop the account lane here and move to the next blueprint-backed route, or add another account/profile slice only if it can stay honest without backend auth, support, scheduling, or creator-tool dependencies | M | **DONE** |
| 13.1 | Start the next blueprint-backed route after account/profile by turning its existing shell or route target into the first real frontend-ready slice | M | **DONE** |
| 13.2 | Decide the next honest podcast slice: deepen podcast only if the next blueprint-backed behavior can stay honest without streaming/upload/comment backends, or stop and move to the next blueprint-backed route | M | **DONE** |
| 14.1 | Start the next blueprint-backed route after podcast by turning its existing shell or route target into the first real frontend-ready slice | M | **DONE** |
| 14.2 | Decide the next honest search slice: deepen consultant discovery only if it can stay honest without live availability/payment/provider-profile APIs, or stop and move to the next blueprint-backed route | M | **DONE** |
| 15.1 | Start the next blueprint-backed route after search by turning its existing shell or route target into the first real frontend-ready slice | M | **DONE** |
| 15.2 | Decide the next honest health-record slice: deepen health record only if it can stay honest without export/backend history APIs, or stop and move to the next blueprint-backed route | M | **DONE** |
| 16.1 | Start the next blueprint-backed route after health record by turning its existing shell or route target into the first real frontend-ready slice | M | **DONE** |
| 16.2 | Decide the next honest saved/content-library slice: deepen saved/published content only if it can stay honest without creator publishing/content APIs, or stop and move to the next blueprint-backed route | M | **DONE** |
| 17.1 | Start the next blueprint-backed route after saved/content-library by turning its existing shell or route target into the first honest frontend-ready slice | M | **DONE** |
| 17.2 | Decide the next honest case-studies/content slice: deepen only if it can stay local and backend-ready, or stop before content API/comment/sharing dependencies | M | **DONE** |
| 18.1 | Start the next blueprint-backed route after case studies by turning its existing shell or route target into the first honest frontend-ready slice | M | **DONE** |
| 18.2 | Decide the next honest public-profile slice: deepen only if it stays local/backend-ready, or stop before creator portfolio/media/share/profile API dependencies | M | **DONE** |
| 19.1 | Start the next blueprint-backed route after public profile by turning its existing shell or route target into the first honest frontend-ready slice | M | **DONE** |
| 19.2 | Decide the next honest owner-circle slice: deepen owner management only if it can stay local/backend-ready, or stop before permissions/invites/moderation/destructive community APIs | M | **DONE** |
| 20.1 | Start the next unresolved blueprint-backed route after owner circle profile: `/manage-profile`, by turning its route target into the first honest frontend-ready slice | M | **DONE** |
| 20.2 | Decide the next honest manage-profile slice: deepen only if it can stay local/backend-ready, or stop before scheduling/payment/media/share/profile/community-management APIs | M | **DONE** |
| 21.1 | Start the next unresolved blueprint-backed route after manage profile: `/manage-portfolio`, by turning its route target into the first honest frontend-ready slice | M | **DONE** |
| 21.2 | Decide the next honest manage-portfolio slice: deepen creator portfolio only if it can stay local/backend-ready, or stop before publishing/media/payment/subscription/moderation APIs | M | **DONE** |
| 22.1 | Start the next unresolved blueprint-backed route after the deferred creator/payment portfolio cluster: `/change-authentication`, by turning its route target into the first honest frontend-ready slice | M | **DONE** |
| 22.2 | Decide the next honest change-authentication slice: deepen only if it can stay local/backend-ready, or stop before PIN creation, disable-2FA, secure storage, and auth backend dependencies | M | **DONE** |
| 23.1 | Start the next unresolved blueprint-backed account/security route after change-authentication: `/add-phone-number`, by turning its route target into the first honest frontend-ready slice | M | **DONE** |
| 23.2 | Decide the next honest add-phone slice: deepen only if it can stay local/backend-ready, or stop before OTP delivery, code verification, phone uniqueness, and auth-session update dependencies | M | **DONE** |
| 24.1 | Start the next unresolved blueprint-backed account/security route after add-phone-number: `/password`, by turning its route target into the first honest frontend-ready slice | M | **DONE** |
| 24.2 | Decide the next honest password slice: deepen only if it can stay local/backend-ready, or stop before password change, current-password verification, session invalidation, and auth backend dependencies | M | **DONE** |
| 25.1 | Start the next unresolved blueprint-backed account/security route after password: `/add-email`, by turning its route target into the first honest frontend-ready slice | M | **DONE** |
| 25.2 | Decide the next honest add-email slice: deepen only if it can stay local/backend-ready, or stop before email verification, uniqueness checks, auth-session update, and account persistence dependencies | M | **DONE** |
| 26.1 | Start the next unresolved blueprint-backed account/security route after add-email: `/change-email`, by turning its route target into the first honest frontend-ready slice only if it can avoid fake verification/account persistence | M | **DONE** |
| 26.2 | Decide the next honest change-email slice: deepen only if it can stay local/backend-ready, or stop before verification-code delivery, code confirmation, account save, and auth-session dependencies | M | **DONE** |
| 27.1 | Start the next unresolved blueprint-backed account/security route after change-email: `/edit-email`, by turning its route target into the first honest frontend-ready slice only if it can avoid fake removal/verification/account persistence | M | **DONE** |
| 27.2 | Decide the next honest edit-email slice: deepen only if it can stay local/backend-ready, or stop before email removal, re-authentication, recovery rules, and account persistence dependencies | M | **DONE** |
| 28.1 | Start the next unresolved blueprint-backed account/security route after edit-email: `/enter-password-to-save`, by turning its route target into the first honest frontend-ready slice only if it can avoid fake re-authentication/account persistence | M | **DONE** |
| 28.2 | Decide the next honest enter-password-to-save slice: deepen only if it can stay local/backend-ready, or stop before password verification, session checks, audit, and account persistence dependencies | M | **DONE** |
| 29.1 | Start the next unresolved blueprint-backed account/security route after enter-password-to-save: `/confirm-phone-number`, by turning its route target into the first honest frontend-ready slice only if it can avoid fake OTP/code verification/account persistence | M | **DONE** |
| 29.2 | Decide the next honest confirm-phone-number slice: deepen only if it can stay local/backend-ready, or stop before OTP delivery, code confirmation, phone uniqueness, session updates, audit, and account persistence dependencies | M | **DONE** |
| 30.1 | Start the next unresolved blueprint-backed account/security route after confirm-phone-number: `/turn-on-authentication`, by turning its route target into the first honest frontend-ready slice only if it can avoid fake 2FA/PIN/session behavior | M | **DONE** |
| 30.2 | Decide the next honest turn-on-authentication slice: deepen only if it can stay local/backend-ready, or stop before PIN creation, secure storage, session checks, audit, and account persistence dependencies | M | **DONE** |
| 31.1 | Start the next unresolved blueprint-backed account/security route after turn-on-authentication: `/create-pin`, by turning its route target into the first honest frontend-ready slice only if it can avoid fake secure PIN storage/session behavior | M | **DONE** |
| 31.2 | Decide the next honest create-pin slice: deepen only if it can stay local/backend-ready, or stop before PIN confirmation, secure storage, session checks, audit, and account persistence dependencies | M | **DONE** |
| 32.1 | Start the next unresolved blueprint-backed account/security route after create-pin: `/confirm-pin-save`, by turning its route target into the first honest frontend-ready slice only if it can avoid fake secure PIN storage/session behavior | M | **DONE** |
| 32.2 | Decide the next honest confirm-pin-save slice: deepen only if it can stay local/backend-ready, or stop before secure PIN storage, session checks, audit, account persistence, and enabling 2FA | S | **DONE** |
| 33.1 | Start `/reminder`, the next meaningful unresolved blueprint-backed route after the account/security cluster, only if it can become an honest frontend-ready slice without fake notification/backend scheduling behavior | M | **DONE** |
| 33.2 | Decide the next honest reminder slice: deepen only if persistence/delivery rules exist, or stop before fake reminder records, alarms, push scheduling, permissions, and backend state | S | **DONE** |
| 34.1 | Start `/schedules`, the next unresolved blueprint-backed scheduling route after reminder, only if it can become an honest frontend-ready slice without fake backend availability or persistence | M | **DONE** |
| 34.2 | Decide the next honest schedules slice: deepen only if CRUD/persistence/delivery rules exist, or stop before fake schedule mutation, recurrence, countdown, sharing, and notification behavior | S | **DONE** |
| 35.1 | Inspect and start `/selected-dates`, the next unresolved blueprint-backed scheduling route, only if its role and interactions can be implemented without inventing schedule persistence | M | **DONE** |
| 35.2 | Decide the next honest selected-dates slice: deepen only if profile-hours persistence/product rules exist, or stop before fake saved availability, multiple hour sets, upgrades, and server conflict behavior | S | **DONE** |
| 36.1 | Inspect `/community-invitations-discover` against the existing communities flow and implement only the missing blueprint-backed behavior without duplicating current discover/join state | M | **DONE** |
| 36.2 | Decide the next honest community-invitations slice: deepen only if delivery/approval/moderation contracts exist, or stop before fake invite backend behavior | S | **DONE** |
| 37.1 | Inspect the next meaningful unresolved blueprint-backed route after community invitations, skipping design-system-only frames unless they map to an app feature | M | **DONE** |
| 37.2 | Decide the next honest find-mentor slice: deepen only if live availability/profile/payment contracts exist, or stop before fake booking confirmation/provider backend behavior | S | **DONE** |
| 38.1 | Start `/specialist-details`, the next unresolved provider route after find-mentor, without inventing live availability, payments, or backend booking confirmation | M | **DONE** |
| 38.2 | Decide the next honest specialist-details slice: deepen only if live availability/reviews/payment contracts exist, or stop before fake confirmed booking/provider backend behavior | S | **DONE** |
| 39.1 | Inspect the remaining blueprint routes after specialist-details and choose the next real app feature, skipping component/demo/marketing-only frames unless they map to current product scope | M | **DONE** |
| 40.1 | Start `/published-articles` as the next creator/content route, building only an honest frontend-ready read/list/detail surface without fake publishing APIs | M | **DONE** |
| 40.2 | Decide the next honest published-articles slice: deepen only if creator publishing/content contracts exist, or stop before fake drafts, analytics, subscribers, comments, or publishing APIs | S | **DONE** |
| 41.1 | Inspect the remaining blueprint routes after the creator/content cluster and choose the next real app feature, skipping creator/payment/media/backend-only frames unless they can be implemented honestly | M | **DONE** |
| 42.1 | Start `/edit-your-name` as the next Manage Profile basic-info route, building only a local validated draft surface without fake profile persistence | M | **DONE** |
| 42.2 | Decide the next honest edit-your-name/basic-info slice: deepen only if profile persistence contracts exist, or stop before fake saved profile updates/account sync | S | **DONE** |
| 43.1 | Start `/edit-your-website` as the next Manage Profile basic-info route, building only a local validated draft surface without fake profile persistence | M | **DONE** |
| 43.2 | Decide the next honest edit-your-website/basic-info slice: deepen only if profile persistence contracts exist, or stop before fake saved website/account sync | S | **DONE** |
| 44.1 | Start `/add-desicription` as the next Manage Profile About route, building only a local validated description draft without fake profile persistence | M | **DONE** |
| 44.2 | Decide the next honest add-description/About slice: deepen only if profile-copy persistence and moderation contracts exist, or stop before fake publishing/profile updates | S | **DONE** |
| 45.1 | Inspect the remaining Manage Profile basic-info blueprint routes after `/add-desicription`, skipping account/email or scheduling duplicates unless they can stay honest, and choose the next frontend-ready route | S | **DONE** |
| 46.1 | Start `/set-address` as the next Manage Profile Basic route, building only a local validated address draft without fake profile persistence or location services | M | **DONE** |
| 46.2 | Decide the next honest set-address/Basic slice: deepen only if profile-address persistence and location-service contracts exist, or stop before fake saved address/maps behavior | S | **DONE** |
| 47.1 | Inspect the remaining blueprint routes after the Manage Profile basic-info cluster, skipping ads/payments/media/account duplicates unless they can stay honest, and choose the next frontend-ready route | S | **DONE** |
| 48.1 | Run a frontend coverage audit across docs, routes, and deferred work to identify any remaining honest frontend-only gaps before backend/product contracts are needed | S | **DONE** |
| 49.1 | Prepare the backend/product readiness handoff: group deferred seams by required contract so backend work can start without losing the frontend replacement paths | S | **DONE** |
| 50.1 | Run the final handoff review across docs and route status, then mark frontend route coverage ready for backend/product contract selection if no drift is found | S | **DONE** |
| 51.1 | Choose the first backend/product contract group to integrate, using `DEFERRED_WORK.md` readiness buckets and keeping locked controls disabled until real contracts exist | S | **DONE** |
| 51.2 | Define the auth/session/account backend contract before implementation: API style, environment/base URL rules, session storage, auth/account models, validation/error states, OTP/email-code provider boundaries, and repository replacement plan | M | **DONE** |
| 52.1 | Implement the auth/session/account infrastructure boundary: environment API config, safe auth API client, session store, auth/account models, repository interfaces, and focused tests without wiring screens to backend yet | M | **DONE** |
| 52.2 | Wire the first auth screen to the repository boundary, starting with email sign-in only: preserve local validation, require backend config for backend success, show safe loading/error states, and keep phone/social/security flows deferred | M | **DONE** |
| 52.3 | Wire email sign-up to the repository boundary only: preserve current validation, submit backend registration through `AuthRepository`, show safe loading/error states, and keep social/phone/security flows deferred | M | **DONE** |
| 52.4 | Add session restore/app launch guard: restore stored auth session through `AuthRepository`, route authenticated users to dashboard, route missing/invalid sessions to onboarding/auth, and keep refresh/staging smoke separate if not fully scoped | M | **DONE** |
| 52.5 | Add a real logout/session-clear action from the authenticated app shell: call `AuthRepository.logout`, clear stored session, return to onboarding/auth, and keep destructive account deletion, MFA, phone, and password-reset flows deferred | M | **DONE** |
| 52.6 | Wire password reset screens to the auth repository boundary: request reset from email entry, confirm reset from password entry only if the existing flow can pass the required token honestly; otherwise document the missing token/email-link boundary and stop before fake reset success | M | **DONE** |
| 52.7 | Define and wire the current-account read boundary for the Account shell: use `AccountRepository.currentAccount` only where it can safely replace local account display, keep profile editing/deletion/security mutations deferred, and document any remaining local profile seams | M | **DONE** |
| 52.8 | Wire the email verification request/confirmation boundary only where token handling is honest: allow requesting verification for the current account if session-backed, but do not fake confirmation without a secure token/deep-link or code-entry path | M | **DONE** |
| 52.9 | Run an auth/session/account frontend integration regression pass: cover sign-in, sign-up, restore, logout, password reset request boundary, current account read, and email verification request boundary; document any remaining gaps before starting another feature lane | M | **DONE** |
| 52.10 | Decide the next backend-integration lane after the auth/session/account regression pass: either close Phase 22 for now, continue remaining auth/account backend wiring, or select the next contract group from `DEFERRED_WORK.md` without implementing runtime behavior in the decision slice | S | **DONE** |
| 52.11 | Restore the missing workflow guardrail docs referenced by `README.md`, `AI_HANDOFF.md`, and `DOC_SYNC.md`: recreate `WORKING_AGREEMENT.md`, `TASK_TEMPLATE.md`, and `DEFINITION_OF_DONE.md` from the active rules without changing runtime code | S | **DONE** |
| 52.12 | Decide where backend-integration frontend work resumes after guardrails are restored: remaining auth/account token-confirmation flows, another contract group from `DEFERRED_WORK.md`, or a stop-and-handoff checkpoint | S | **DONE** |
| 52.13 | Create a frontend/backend integration checkpoint handoff: summarize the auth/session/account frontend wiring that is complete, list the exact remaining frontend blockers, and state what backend/deep-link contracts are needed before more runtime wiring | S | **DONE** |
| 52.14 | Decide the next frontend/backend runtime target after the checkpoint: define password reset/email verification deep-link contract, define phone OTP/MFA contract, pick another backend contract group, or pause frontend integration until backend contracts are ready | S | **DONE** |
| 52.15 | Define the password reset and email verification deep-link/code contract before runtime wiring: route ownership, token/code source, backend request/response fields, expired-token behavior, current-account refresh, and explicit out-of-scope items | M | **DONE** |
| 52.16 | Implement reset and email verification token-confirm route wiring from the confirmed backend contract, or stop if platform deep-link setup is required first | M | **DONE** |
| 52.17 | Decide the next backend-integration lane after reset/verification token-confirm wiring: production app-link setup, phone OTP/MFA contract, auth/account regression checkpoint, another contract group, or pause | S | **DONE** |
| 52.18 | Run an auth/account staging smoke and remaining-backend checkpoint: verify the wired auth/session/account boundary against the backend bridge/proxy docs, decide whether Google sign-in/link is ready or deferred, and keep profile/verification/availability/appointment wiring queued behind this shared base | M | **DONE** |
| 52.19 | Replace placeholder Android/iOS app identifiers with the accepted `com.carenet.app` foundation before Google OAuth setup; document remaining Google credential/provider prerequisites without wiring Google UI yet | S | **DONE** |
| 52.20 | Define the next Google sign-in setup slice: create/collect OAuth client prerequisites for `com.carenet.app`, decide Flutter provider package/config, and enable backend readiness only when real client IDs/fingerprints are available; stop before fake Google UI success | M | **DONE** |
| 52.21 | Add Google OAuth client IDs to staging: create/collect Android/iOS OAuth client IDs for `com.carenet.app`, configure backend staging `GOOGLE_OAUTH_CLIENT_ID` without committing secrets, and verify `/health/ready` reports `googleAuth: ok` before Flutter Google UI wiring | M | **DONE** |
| 52.22 | Wire Flutter Google Sign-In provider for the now-ready Android debug/staging backend path: add provider package/config, obtain a real Google ID token, call `AuthRepository.googleSignIn`, preserve safe errors/loading, and keep linking/unlinking, phone/OTP, MFA, production OAuth, release signing, and profile wiring out of scope | L | **DONE** |
| 52.23 | Define the profile and public professional wiring contract: map patient self profile, professional self profile, and public verified professional listing into Flutter repository/screen boundaries before runtime wiring; keep verification upload, admin dashboard, availability, appointment lifecycle, payments, notifications, reviews, calls, calendar sync, notes, and prescriptions out of scope | M | **DONE** |
| 52.24 | Add the profile repository boundary for patient self profile, professional self profile, and public verified professional listing: API client, entities, repository, and focused tests only; do not wire screens, verification upload, availability, appointments, public detail, payments, reviews, calls, calendar sync, notes, or prescriptions | M | **DONE** |
| 52.25 | Wire professional self profile read to Manage Profile using `ProfileRepository.professionalMe`: show safe loading/error/empty-profile states and replace only matching allowed fields; keep profile mutations, patient profile, public listing, verification upload, availability, appointments, public detail, payments, reviews, calls, calendar sync, notes, and prescriptions out of scope | M | **DONE** |
| 52.26 | Decide the first safe profile mutation UI slice after Manage Profile read wiring: choose a constrained professional self update path for only backend-allowed fields, or defer mutations until the edit screens are redesigned around the contract; do not implement runtime mutations in this decision slice | S | **DONE** |
| 52.27 | Wire professional bio update from `addDescription` for existing professional profiles only: read `professionalMe`, preserve existing `displayName`, `category`, and `specialty`, call `updateProfessionalMe` with the new `bio`, show safe loading/error/empty-profile states, and keep profile creation, name/category/specialty editing, website, address, patient profile, public listing, verification, availability, appointments, payments, reviews, calls, calendar sync, notes, and prescriptions out of scope | M | **DONE** |
| 52.28 | Decide the next profile/public-professional runtime lane after professional bio update: choose public verified professional listing replacement, a constrained name/category/specialty profile-edit UI, or pause profile wiring; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.29 | Wire public verified professional listing to Search specialists using `ProfileRepository.publicProfessionals`: replace list-card name/category/specialty/bio data only, keep safe loading/error/empty states, do not send auth headers, and keep public detail, Find Mentor, Specialist Details, availability, appointments, booking, reviews, ratings, prices, payments, calls, calendar sync, verification upload/admin, patient profile, profile creation, name/category/specialty editing, website, address, notifications, notes, and prescriptions out of scope | M | **DONE** |
| 52.30 | Decide the next backend-integration lane after Search public listing: either continue profile/public-professional work only if a real backend contract exists, select another completed backend surface, or pause for regression; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.31 | Define the scheduling/availability/appointment frontend contract before runtime wiring: map completed backend availability and appointment routes into Flutter repository/entities/screen boundaries, preserve no-local-fallback behavior, and queue the first repository/runtime slice only after the contract is clear | M | **DONE** |
| 52.32 | Add the scheduling repository boundary for availability and appointment routes: entities, models, API client, repository, DI registration, and focused tests only; do not wire UI screens, booking success, public detail, payments, notifications, reviews, calls, calendar sync, notes, or prescriptions | M | **DONE** |
| 52.33 | Wire public availability read as the first scheduling UI surface: use `SchedulingRepository.publicAvailability` only for a selected public professional, show real loading/error/empty availability states, keep appointment request disabled/deferred, and do not reintroduce local specialist/slot fallback, public detail invention, payments, reviews, calls, calendar sync, notes, or prescriptions | M | **DONE** |
| 52.34 | Decide the first appointment request UI path after public availability read: choose whether to adapt the existing `bookAppointment` form, add a constrained request action from the Search availability sheet, or pause for professional availability management first; do not implement runtime booking in this decision slice | S | **DONE** |
| 52.35 | Remove local booking success from `bookAppointment`: keep the route available, remove `Confirmed locally` and fake booking completion behavior, show an honest deferred/backend-required state, update tests/docs, and do not call appointment request API yet | M | **DONE** |
| 52.36 | Define the concrete appointment request UX after local booking success removal: choose date/time selection from backend public availability, duration options, Search sheet vs rewritten `bookAppointment` route arguments, and backend `REQUESTED` success handling; do not implement runtime booking in this decision slice | S | **DONE** |
| 52.37 | Add appointment request time-option helper: convert returned `AvailabilityWindow` values into near-term concrete request options for the next seven days with focused tests; do not call `requestAppointment`, do not wire runtime booking UI, and keep payments/notifications/reviews/calls/calendar/notes/prescriptions out of scope | M | **DONE** |
| 52.38 | Wire appointment request from Search availability: add selectable generated time/duration options in the Search profile sheet, call `SchedulingRepository.requestAppointment` only after user selection, show backend `REQUESTED` success and safe errors, and keep own list/lifecycle/payments/notifications/reviews/calls/calendar/notes/prescriptions deferred | M | **DONE** |
| 52.39 | Wire own appointment list read: replace the local upcoming/recent appointment display where safe with `SchedulingRepository.ownAppointments`, show backend statuses and safe loading/error/empty states, and keep accept/decline/cancel/reschedule/complete UI, payments, notifications, reviews, calls, calendar sync, notes, and prescriptions deferred | M | **DONE** |
| 52.40 | Decide the next scheduling UI lane after request/list visibility: choose patient cancellation, professional availability management, professional appointment lifecycle, or regression checkpoint; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.41 | Wire patient appointment cancellation: add a cancel action only for eligible own appointment cards, call `SchedulingRepository.cancelAppointment`, show safe loading/success/error states, update visible status from backend response, and keep professional lifecycle/reschedule/complete/payments/notifications/calendar/notes deferred | M | **DONE** |
| 52.42 | Decide whether to pause scheduling for regression or continue to professional availability management: review request/list/cancel coverage, known gaps, and UI readiness before adding professional availability or lifecycle controls; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.43 | Run scheduling patient-path regression: strengthen focused tests and docs for Search listing/availability/request plus Appointments own-list/cancel behavior, prove no local fallback/fake success returned, and do not add professional availability/lifecycle runtime behavior | M | **DONE** |
| 52.44 | Decide Professional Availability Management UI Boundary: inspect Manage Profile business-hour/selected-date UI, scheduling repository own-availability read/replace contract, docs, and blueprint evidence before choosing the next narrow professional availability slice; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.45 | Wire Professional Availability Management: replace the selectedDates local draft with backend own-availability read/replace using SchedulingRepository, show safe loading/empty/error/success states, preserve existing windows where safe, and do not add profile mutation, appointment lifecycle UI, payments, notifications, calls, calendar, reviews, notes, or prescriptions | L | **DONE** |
| 52.46 | Decide Professional Appointment Lifecycle UI Boundary: inspect Appointments role assumptions, scheduling repository lifecycle methods, backend contract, and current professional workspace readiness before choosing accept/decline/reschedule/complete UI scope; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.47 | Wire Professional Appointment Accept Decline: make Appointments role-aware from authenticated session state, show Accept/Decline only for professional users on eligible REQUESTED appointments, call SchedulingRepository accept/decline, update visible status from backend response, and keep reschedule/complete/payments/notifications/calendar/notes deferred | L | **DONE** |
| 52.48 | Run Professional Appointment Lifecycle Regression: verify role-aware Appointments behavior for patient cancel, professional accept/decline, safe errors, terminal states, and no reschedule/complete/payment/calendar/notes UI before deciding any broader lifecycle action | M | **DONE** |
| 52.49 | Decide Appointment Reschedule Or Completion Boundary: inspect current lifecycle proof, backend rules, Appointments UI readiness, and deferred risks before choosing reschedule, completion, or another regression/fix pass; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.50 | Wire Professional Appointment Completion: show Complete only for professional users on accepted appointments whose scheduled end time has passed, call SchedulingRepository.completeAppointment, update visible status from backend response, and keep reschedule/payments/notifications/calendar/reviews/notes/prescriptions deferred | L | **DONE** |
| 52.51 | Run Appointment Completion Regression: verify professional completion role/timing/state/failure behavior, prove no reschedule/payment/calendar/review/notes/prescription UI slipped in, and decide whether reschedule needs a separate UX decision or the scheduling lane should pause for a broader regression checkpoint | M | **DONE** |
| 52.52 | Decide Post-Completion Scheduling Lane: review appointment request/list/cancel/accept/decline/availability/completion coverage, regression evidence, and remaining risks before choosing a broader scheduling regression checkpoint or a dedicated reschedule UX decision; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.53 | Run Scheduling Core Regression Checkpoint: strengthen focused tests/docs across Search public listing/availability/request, Appointments own-list/cancel/accept/decline/complete, selectedDates availability management, safe error/no-fallback behavior, and absence of reschedule/payment/notification/calendar/review/notes/prescription/call/admin UI; do not add runtime features | L | **DONE** |
| 52.54 | Decide Post-Regression Scheduling Lane: review the scheduling core regression checkpoint and choose reschedule UX boundary, another backend-completed surface, or real-device/staging smoke checkpoint; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.55 | Decide Appointment Reschedule UX Boundary: define whether patient/professional reschedule belongs in this milestone, actor/status/time-selection/duration/conflict rules, backend payload and safe error handling, and explicit deferrals before any runtime reschedule UI; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.56 | Wire Appointment Reschedule From Existing Scheduling Surfaces: show Reschedule only for known patient/professional sessions on upcoming REQUESTED/ACCEPTED appointments, load public availability for the appointment professional, reuse generated request options, call SchedulingRepository.rescheduleAppointment with selected time/duration, update visible status from backend response, and keep payments/notifications/calendar/reviews/calls/admin/notes/prescriptions deferred | L | **DONE** |
| 52.57 | Run Appointment Reschedule Regression: verify patient/professional reschedule role/status/time-option/failure behavior, backend REQUESTED response handling, safe no-fallback errors, terminal/recent hiding, and no payments/notifications/calendar/reviews/calls/admin/notes/prescriptions UI before deciding whether scheduling can pause for a broader checkpoint | M | **DONE** |
| 52.58 | Decide Scheduling Core Pause Or Smoke Checkpoint: review appointment request/list/cancel/accept/decline/complete/reschedule, availability management, regression evidence, and remaining backend/frontend risks before choosing pause, real-device/staging smoke, or a small QA/fix slice; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.59 | Run Scheduling Core Staging Smoke Checkpoint: use a staging-configured app/backend environment to prove the existing scheduling core where available, document exact unproven paths/blockers, and do not add runtime feature behavior or fake seed data | M | **DONE** |
| 52.60 | Decide Scheduling Smoke Data Setup Or Next Surface: review the staging smoke checkpoint blockers and choose whether to create deliberate staging scheduling test data/accounts or move to another backend-completed surface; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.61 | Decide Next Backend-Completed Flutter Surface After Scheduling Smoke Blocker: review the completed backend surface map, deferred-work register, profile/verification/auth/account status, and the scheduling staging-data blocker before choosing one narrow next Flutter lane; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.62 | Define Patient Profile Settings Mapping: map the existing Settings/Profile UI to backend `GET/PUT /patients/me` fields before runtime wiring, separating patient profile fields from username, email, auth/security, public profile, verification, scheduling, and destructive account actions; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.63 | Wire Patient Profile Read To Settings Profile: call `ProfileRepository.patientMe` from Settings/Profile, show safe loading/error/empty-profile states, display backend patient name plus read-only age/location summary when available, keep local save for non-backend fields unchanged, and do not call `updatePatientMe` or create profile data | M | **DONE** |
| 52.64 | Run Patient Profile Read Regression Checkpoint: verify Settings/Profile patient profile read success, empty-profile, safe failure, no `updatePatientMe` call, local save preservation, docs/deferred-work accuracy, and absence of username/email/bio/security/verification/scheduling mutation before deciding any patient profile update slice | M | **DONE** |
| 52.65 | Decide Patient Profile Update Boundary Or Next Surface: review the patient profile read regression, Settings/Profile field mismatch, backend `PUT /patients/me` contract, and deferred account/security risks before choosing a constrained update UX or moving to another backend-completed surface; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.66 | Wire Patient Profile Name Update From Settings Profile: call `ProfileRepository.updatePatientMe` from Settings/Profile for combined first/last name only, show safe loading/success/error states, preserve local username/email/bio save behavior, and do not send age/location/user id/role/email/phone/password/security/verification/scheduling/public-profile data | M | **DONE** |
| 52.67 | Run Patient Profile Name Update Regression Checkpoint: verify name-only payload, safe failure/no false success, local username/email/bio preservation, docs/deferred-work accuracy, and absence of age/location/auth/security/verification/scheduling/destructive-account mutation before deciding the next backend-completed surface | M | **DONE** |
| 52.68 | Decide Next Backend-Completed Flutter Surface After Patient Profile Name Update: review the patient profile name update regression, completed backend surface map, deferred-work register, and current staging blockers before choosing one narrow next Flutter wiring lane; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.69 | Wire Specialist Details To Public Professional Availability: replace the local-only specialist details data path with backend public-professional/public-availability data where a backend professional id can be resolved honestly, show safe loading/error/empty states, keep the existing route, avoid local slot fallback, and do not invent a public detail endpoint, verification/admin behavior, payments, reviews, calls, calendar sync, notes, prescriptions, or staging data | M | **DONE** |
| 52.70 | Run Specialist Details Public Availability Regression Checkpoint: verify backend id resolution, safe loading/error/empty states, no local slot fallback, generated request payload, request failure behavior, Search handoff, dashboard local compatibility, docs/deferred-work accuracy, and absence of public-detail endpoint invention, verification/admin behavior, payments, reviews, calls, calendar sync, notes, prescriptions, staging data, or production claims before choosing the next surface | M | **DONE** |
| 52.71 | Decide Next Surface After Specialist Details Regression: review Specialist Details regression, Find Mentor remaining local seam, verification upload/list blockers, scheduling staging-data blocker, deferred-work map, and completed backend surfaces before choosing one narrow next Flutter lane; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.72 | Wire Find Mentor To Public Professionals: replace the backend-capable Find Mentor path with public verified professionals from `ProfileRepository.publicProfessionals`, show safe loading/error/empty states, pass backend public professional ids into `specialistDetails`, keep local mentor behavior only for local-only test/dev navigation without a repository, and do not add public detail endpoint invention, local slot fallback, verification/admin behavior, payments, reviews, calls, calendar sync, notes, prescriptions, staging data, or production claims | M | **DONE** |
| 52.73 | Run Find Mentor Public Professionals Regression Checkpoint: verify backend public listing, safe loading/error/empty states, category filtering, no local slot fallback/direct fake booking in the backend path, backend id handoff to Specialist Details, dashboard local compatibility, docs/deferred-work accuracy, and absence of public-detail endpoint invention, verification/admin behavior, payments, reviews, calls, calendar sync, notes, prescriptions, staging data, or production claims before choosing the next surface | M | **DONE** |
| 52.74 | Decide Next Backend-Completed Flutter Surface After Find Mentor Regression: review Find Mentor regression, completed backend surface map, deferred-work register, verification upload/list blockers, scheduling staging-data blocker, profile mutation gaps, and release/staging risks before choosing one narrow next Flutter lane; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.75 | Define Professional Verification Upload/List UI Boundary: review backend verification upload-init, upload-complete, owner document list, storage-readiness, private-document rules, existing app entry points, and file-picker constraints before choosing the first runtime verification implementation shape; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.76 | Add Professional Verification Repository Boundary: add verification document/upload entities, API client, repository, signed upload PUT helper, and focused tests for owner document list, upload-init, upload-complete, safe errors, and no signed URL/object-key exposure in public entities; do not wire runtime screens or admin review UI | M | **DONE** |
| 52.77 | Wire Professional Verification Documents Shell: add a Manage Profile entry and professional-owned verification document screen using `VerificationRepository.documents`, show safe loading/empty/error/status states, keep upload action scoped for a follow-up if file-picker/runtime upload UX needs another slice, and do not expose signed URLs, object keys, local paths, file previews, admin review data, public document access, payments, reviews, calls, calendar sync, notes, prescriptions, staging data, or production claims | M | **DONE** |
| 52.78 | Decide Professional Verification Upload UI And File Picker Boundary: review the existing `image_picker` dependency, PDF/JPEG/PNG requirement, upload-init/signed PUT/upload-complete repository boundary, platform implications, validation/error/progress needs, and choose the narrow next upload implementation shape; do not add runtime upload behavior or package dependencies in this decision slice | S | **DONE** |
| 52.79 | Wire Professional Verification Upload Flow: add the selected PDF-capable file picker dependency, let professionals choose `LICENSE`/`IDENTITY`/`CERTIFICATION`, select one PDF/JPEG/PNG file, enforce safe type and 10 MB size validation, call `VerificationRepository.uploadDocument`, show loading/success/safe-error states, reload owner documents after success, and do not expose signed URLs, object keys, local full paths, file previews, raw checksums, admin review data, public document access, payments, reviews, calls, calendar sync, notes, prescriptions, staging data, or production claims | M | **DONE** |
| 52.80 | Run Professional Verification Upload Regression Checkpoint: verify document list loading/empty/error, upload success with list reload, picker cancellation, invalid type, 10 MB size guard, safe backend upload failure, no signed URL/object-key/local path/raw checksum/admin/public exposure, docs/deferred-work accuracy, and absence of previews, admin review, rejection reasons, scanning claims, payments, reviews, calls, calendar sync, notes, prescriptions, staging data, or production claims before choosing the next surface | M | **DONE** |
| 52.81 | Decide Next Backend-Completed Flutter Surface After Verification Regression: review the verification upload regression, completed backend surface map, deferred-work register, scheduling staging-data blocker, remaining profile/account gaps, and release/staging risks before choosing one narrow next Flutter lane; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.82 | Define Professional Basic Profile Edit Boundary: decide whether the next runtime slice should update professional `displayName` only or `displayName`/`category`/`specialty` together, how existing professional profile fields and `bio` are preserved, whether empty-profile creation is allowed, and how `editYourName`/Manage Profile should stay separate from website, address, verification, availability, appointments, account identity, payments, reviews, calls, calendar sync, notes, prescriptions, staging data, and production claims; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.83 | Wire Professional Display Name Update From Edit Your Name: update the existing `editYourName` route to read an existing professional self profile, prefill backend `displayName`, save only the changed `displayName` through `ProfileRepository.updateProfessionalMe` while preserving existing `category`, `specialty`, and `bio`, block empty-profile saves, keep validation/loading/safe-error states honest, and do not create a profile or send website, address, account, verification, availability, appointment, payment, review, call, calendar, note, prescription, staging, or production data | M | **DONE** |
| 52.84 | Run Professional Display Name Update Regression Checkpoint: verify backend displayName prefill, display-name-only save, preservation of category/specialty/bio, empty-profile blocking, validation failure without repository update, safe backend failure without false success, docs/deferred-work accuracy, and absence of category/specialty editing, profile creation, website/address persistence, verification, availability, appointments, account identity, payments, reviews, calls, calendar sync, notes, prescriptions, staging data, or production claims before choosing any broader profile-editing surface | M | **DONE** |
| 52.85 | Decide Next Backend-Completed Flutter Surface After Display Name Regression: review the display-name regression, professional profile contract, remaining category/specialty/profile-creation gaps, patient/account gaps, verification/admin deferrals, scheduling staging-data blocker, and release/staging risks before choosing one narrow next lane; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.86 | Define Professional Category Specialty Edit Boundary: decide whether category and specialty should be edited together or separately, whether to adapt an existing route or add a constrained profile-details edit route, what validation/options apply, how existing `displayName` and `bio` are preserved, how empty professional profiles are blocked, and how this stays separate from website, address, account identity, verification, availability, appointments, payments, reviews, calls, calendar sync, notes, prescriptions, staging data, and production claims; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.87 | Wire Professional Category Specialty Update: add a constrained Manage Profile Basic edit entry/screen for professional `category` and optional `specialty`, read an existing professional self profile, prefill category/specialty, save new category and specialty through `ProfileRepository.updateProfessionalMe` while preserving existing `displayName` and `bio`, send cleared specialty as null, block empty-profile/profile-creation and empty category saves, keep validation/loading/safe-error states honest, and do not send website, address, account, verification, availability, appointment, payment, review, call, calendar, note, prescription, staging, or production data | M | **DONE** |
| 52.88 | Run Professional Category Specialty Update Regression Checkpoint: verify Manage Profile entry separation from display-name edit, backend category/specialty prefill, category-required validation, save preserving displayName/bio, clearing specialty as null, empty-profile blocking, safe backend failure, docs/deferred-work accuracy, and absence of profile creation, website/address, verification, availability, appointments, account identity, payments, reviews, calls, calendar sync, notes, prescriptions, staging data, or production claims before choosing any broader profile surface | M | **DONE** |
| 52.89 | Decide Next Backend-Completed Flutter Surface After Category Specialty Regression: review the category/specialty regression, completed backend surface map, deferred-work register, scheduling staging-data blocker, remaining profile/account gaps, verification/admin deferrals, and release/staging risks before choosing one narrow next Flutter lane; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.90 | Define Google Account Linking UI Boundary: decide where protected Google account linking belongs in the app, how it uses configured Google ID-token acquisition and `AuthRepository.googleLink`, when the action is visible/disabled, what safe errors/success states are allowed, and why Google sign-up role selection, unlinking, cross-email linking, recovery linking, recent re-auth, phone/OTP, MFA, production OAuth, release signing, iOS proof, profile creation, admin verification, payments, notifications, reviews, calls, calendar sync, notes, prescriptions, staging data, and production claims remain out of scope; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.91 | Wire Google Account Linking From Account: add a constrained Account screen Google account linking entry below Authentication, require configured `GoogleIdTokenProvider`, obtain a real Google ID token, call `AuthRepository.googleLink`, show loading/success/safe-error states, keep session/user role/status/email backend-owned, and do not add Google sign-up role selection, unlinking, cross-email linking, recovery linking, recent re-auth, phone/OTP, MFA, production OAuth, release signing, iOS proof, profile creation, admin verification, payments, notifications, reviews, calls, calendar sync, notes, prescriptions, staging data, or production claims | M | **DONE** |
| 52.92 | Run Google Account Linking Regression Checkpoint: verify Account placement below Authentication, disabled missing-config behavior, configured provider token to `AuthRepository.googleLink`, success only after repository success, provider cancellation/unavailable safe error with no repository call, backend validation/unauthorized safe errors without raw text, no session/user role/status/email mutation, docs/deferred-work accuracy, and absence of Google sign-up role selection, unlinking, cross-email/recovery linking, recent re-auth, phone/OTP, MFA, production OAuth, release signing, iOS proof, profile creation, admin verification, payments, notifications, reviews, calls, calendar sync, notes, prescriptions, staging data, or production claims before choosing any broader account/provider surface | M | **DONE** |
| 52.93 | Decide Next Backend-Completed Flutter Surface After Google Linking Regression: review the Google linking regression, completed backend surface map, deferred-work register, auth/account gaps, verification/admin deferrals, staging-data blockers, and release risks before choosing one narrow next Flutter lane; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.94 | Define Admin Verification Review Surface Boundary: decide whether the backend-completed admin verification queue, private signed-read, and approve/reject routes belong in this Flutter app, a separate admin dashboard, or another frontend surface; define role/access expectations, safe document metadata, signed-read handling, approve/reject state/error boundaries, rejection-reason deferral, and evidence required before any runtime admin UI; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.95 | Run Final Backend-Completed Mobile Surface Checkpoint: review all completed backend routes already wired or intentionally excluded from this Flutter app, verify no mobile-facing backend-completed surface is being missed, update the completed-surface map if stale, and decide whether the next mobile-app lane is milestone stabilization/regression or another scoped mobile-facing backend surface; do not implement runtime behavior in this decision/checkpoint slice | S | **DONE** |
| 52.96 | Define Mobile Backend Integration Stabilization Plan: create a focused stabilization/regression plan for the already-wired backend mobile milestone, choose grouped test suites/manual smoke checks/docs consistency checks, identify release/staging blockers, and decide whether the next slice should be grouped regression execution or targeted cleanup; do not implement runtime behavior in this planning slice | S | **DONE** |
| 52.97 | Execute Mobile Backend Integration Regression Pass: run the grouped stabilization suites for auth/session/account, profile/verification, discovery/booking, and scheduling lifecycle from `MOBILE_BACKEND_INTEGRATION_STABILIZATION_PLAN.md`, run focused analyze/docs checks, record pass/fail evidence and any targeted cleanup slices, and do not add new runtime feature behavior unless fixing a verified regression within the scoped surface | M | **DONE** |
| 52.98 | Define Mobile Milestone Handoff And Staging Data Boundary: review the passed mobile backend integration regression evidence, remaining staging-data/release/admin/product blockers, and decide whether the next lane is frontend milestone handoff package, staging seed-data/smoke setup, release-signing/app-link readiness, or another explicitly deferred product lane; do not implement runtime behavior in this decision slice | S | **DONE** |
| 52.99 | Create Mobile Backend Milestone Handoff Package: summarize the backend-completed mobile surfaces wired, grouped regression evidence, manual smoke/staging-data requirements, admin/release/deferred boundaries, and exact next-lane options so the milestone can be presented without production or full-product overclaiming; do not implement runtime behavior in this documentation slice | S | **DONE** |
| 53.1 | Define Staging Seed Data And Smoke Execution Plan: define the staging accounts, seeded verified professional/profile/availability/appointment data, verification upload storage access, cleanup/reset rules, API base URL/build configuration, and manual smoke commands needed to prove the regression-passed mobile milestone against a real backend environment; do not implement runtime app behavior in this planning slice | S | **DONE** |
| 53.2 | Execute Staging Seed Data And Mobile Smoke Pass: confirm required staging inputs from `STAGING_SEED_DATA_SMOKE_EXECUTION_PLAN.md`, build/run the app against staging, execute the manual smoke checklist for auth/account, profile/verification, discovery/booking, and scheduling lifecycle, record pass/fail evidence without secrets, and stop for project-lead input if required staging accounts/data/config are missing | M | **PAUSED** |
| APP-ID-003 | Backend Schema/API Alignment: add backend-owned Nigeria onboarding catalogs, readiness, account application status, duplicate professional registration guards, and profile setup validation for patient/professional onboarding | L | **DONE** |
| APP-ID-004 | Flutter Catalog And Readiness Repository: add Flutter entities/models/API client/repository/DI/tests for `GET /catalogs/onboarding` and `GET /account/readiness`; do not wire runtime onboarding screens yet | M | **DONE** |
| APP-ID-005 | Wire Onboarding Setup UI To Backend Catalogs And Readiness: consume backend catalogs/readiness in patient/professional setup, replace free-text country/state/profession/document choices with controlled backend-owned options, keep Google signup role flow and verification submission honest, and do not add unsupported admin/payment/review/call/note/prescription behavior | L | **DONE** |
| APP-ID-006 | Decide Onboarding Profile Payload Code Alignment: review backend APP-ID-003 profile fields, current Flutter `ProfileRepository.updatePatientMe`/`updateProfessionalMe` payload shape, catalog codes, and readiness requirements before deciding whether the next slice should send native `countryCode`/`professionCode`/`regulatorCode` fields or keep existing label-field compatibility; do not implement runtime behavior in this decision slice | S | **DONE** |
| APP-ID-007 | Align Onboarding Setup Payload Values To Backend Catalog Contract: update patient/professional setup wiring and tests so selected backend catalog values are the only values sent through the currently accepted profile DTO fields; do not invent unsupported `countryCode`/`professionCode`/`regulatorCode` request fields unless backend DTO/docs accept them | M | **DONE** |
| APP-ID-008 | Decide Production Onboarding Domain Hardening Boundary: define patient/professional onboarding UX and backend contract gaps for Nigeria launch, including role switching/duplicate account behavior, partial applications, state/city controls, profession/regulator/license requirements, required evidence guidance, profile readiness, and abuse-resistant validation before broader runtime redesign; do not implement runtime behavior in this decision slice | M | **DONE** |
| APP-ID-009 | Onboarding Readiness Resume And UX Hardening Plan: inspect current setup screens and backend readiness data, define the exact runtime UX changes for resume/progress/error handling, map backend next actions to Flutter destinations, and queue one narrow runtime slice; do not implement runtime behavior in this planning slice | M | **DONE** |
| APP-ID-010 | Add Onboarding Readiness Route Resolver: map backend `AccountReadiness.nextAction` plus role to Flutter destinations, use it after successful email/password and Google signup before choosing setup route, test every known action and safe fallback, and do not redesign setup forms or add new product modules | M | **DONE** |
| APP-ID-011 | Add Onboarding Progress And Required Evidence Guidance Plan: decide how patient/professional setup and verification screens should display backend readiness progress, required profile fields, required evidence, pending/rejected states, and safe retry copy before runtime UI implementation; do not implement runtime behavior in this planning slice | M | **DONE** |
| APP-ID-012 | Add Onboarding Readiness Progress Panel: add backend-readiness progress/status guidance to patient setup, professional setup, and professional verification documents; show required profile fields, required/missing evidence, status/retry copy, and focused tests without inventing local readiness or changing backend contracts | M | **DONE** |
| APP-ID-013 | Onboarding Regression And Phone Smoke Plan: define and run the focused proof path for the hardened onboarding/auth setup, including email/password and Google first-time signup, patient setup, professional setup, verification guidance display, safe backend failure states, and remaining blockers; do not add new product modules | M | **DONE** |
| APP-ID-014 | Onboarding Phone Smoke Execution: run the APP-ID-013 checklist against a staging-configured Android build, record pass/fail evidence and blockers, and do not add new onboarding features | M | **DONE - CHECKPOINT** |
| APP-ID-015 | Recover Auth Onboarding UX From APP-66-73: selectively restore the gateway and role-first signup UX without rolling back APP-ID backend catalog/readiness/profile/verification wiring; add regression proof | M | **DONE** |
| APP-ID-016 | Rebuild And Phone Smoke Recovered Auth Onboarding UX: install a staging-configured Android build and verify first launch, role-first signup, Google signup, email signup, and readiness routing on device | M | **DONE** |
| APP-ID-017 | Select Next Lane After PR #147 Review: after APP-ID-016 is reviewed/merged or explicitly superseded, decide the next narrow frontend/backend integration lane from current product priorities; do not start new onboarding behavior before that review | S | **DONE - Phase 1 consultation marketplace selected** |
| APP-P1-001 | Phase 1 Marketplace Scope Decision: inspect the committed broad UI, lock patient/professional navigation and product boundaries, classify every route/screen, map dependencies and preservation, define small implementation slices, and do not change runtime code | M | **DONE** |
| APP-P1-001A | Preserve Committed Broad UI Baseline: after explicit approval, create and verify `archive/pre-phase1-broad-ui-2026-07-22` and annotated tag `pre-phase1-broad-ui-2026-07-22` at exact commit `3e04d6e`; do not touch or claim to preserve existing dirty files | S | **DONE** |
| APP-P1-002 | Role-Aware Phase 1 Navigation Shell And Active Route Pruning: implement the approved four-destination patient/professional shell, header bell/avatar, active-nav pruning, and patient onboarding exit correction without deleting deferred source files | M | **DONE** |
| APP-P1-003 | Role-aware marketplace Home | M | **DONE** |
| APP-MAINT-003 | Flutter pull-request CI | S | **DONE** |
| APP-P1-004 | Canonical Find Care discovery | M | **DONE** |
| APP-P1-005 | Canonical professional detail and real booking | L | **DONE** |
| APP-P1-006 | Appointment experience and professional Schedule | L | **DONE** |
| MSG-P1-007 | Appointment-linked messaging | L | **DONE** |
| PAY-P1-008 | Paid-consultation financial authority and Flutter experience | L | **DONE** |
| CALL-P1-009 | Appointment-linked video/audio consultation | L | **DONE** |
| NOTIF-P1-010 | Durable transactional notifications | L | **DONE** |
| APP-P1-011 | Network and session startup foundation | L | **DONE** - bounded transport, atomic session, serialized refresh, deferred optional notification startup; focused resilience suite and PR #264 integration CI verified |
| APP-P1-012 | Authentication and onboarding readiness | L | **DONE** |
| APP-P1-013 | Firebase environment separation | L | **DONE** |
| APP-P1-014 | Account and route authority | L | **DONE** |
| APP-P1-015 | Backend-owned account deletion | M | **DONE** |
| APP-P1-016 | Production auth and onboarding | L | **DONE** |
| APP-P1-017 | Legal and authentication hosting links | M | **DONE** |
| APP-P1-018 | Bounded requestable-time loading | M | **DONE** |
| APP-P1-020 | Verification upload integrity | M | **DONE** |
| APP-P1-021A | Shared marketplace theme/accessibility foundation and route inventory | S | **DONE** |
| APP-P1-021B | Bounded active-route UX/accessibility repairs, focused regression tests, and recorded remaining audit limits | M+ | **DONE** |
| APP-P1-021C | Disconnect the obsolete `medicalEdit` route from seeded `UserEdit`; preserve source and prove fail-closed route plus canonical professional onboarding | S | **DONE** |
| APP-P1-021D | Add accessible Back semantics to professional name, details, and description editors with compact enlarged-text regression coverage | S | **DONE** - PR #203 merged at `5be33cb` |
| APP-P1-021E | Keep the professional Schedule editor operable at compact width and enlarged text, with semantic control regression coverage | S | **DONE** - PR #204 merged at `0105478` |
| APP-P1-021F | Announce changing Account status/error feedback and verify accessible Account actions without altering account authority | S | **DONE** - PR #205 merged |
| APP-READY-042 | Harden LiveKit adapter room/track ownership, join-grant limits, and cleanup race behavior | M | **DONE** - PR #206 merged |
| APP-READY-043 | Validate runtime environment isolation | M | **DONE** - PR #207 merged |
| APP-READY-044 | Align authentication and recovery UX | M | **DONE** - PR #208 merged |
| APP-READY-045 | Harden session/account isolation and prevent notification startup work from blocking authenticated flows | M | **DONE** - included in the current session/notification integration; mobile PR #209 merged |
| APP-READY-046 | Close notification binding handoff | S | **DONE** - PR #210 merged |
| APP-READY-047 | Make booking readiness retry safe | S | **DONE** - PR #211 merged |
| APP-READY-048 | Align auth role routing and sign-in UX | M | **DONE** - PR #212 merged |
| APP-READY-049 | Add onboarding setup retry recovery | S | **DONE** - PR #213 merged at `08478b6` |
| APP-READY-050 | Reconcile the mobile readiness handoff against merged PRs #206-#213 and record the approved next gate without changing runtime or cloud state | S | **DONE** |
| APP-READY-051 | Audit remaining approved readiness gates across mobile, backend, web, and staging; identify the next implementation slice and explicit cloud/payment/device gates without mutating providers or resources | M | **DONE** - PR #214 merged |
| APP-READY-052 | Verify professional Home identity, status, primary action, navigation, scroll, and header semantics at 320x568 with 2x text; repair only demonstrated defects and retain device limitations | S | **DONE** - PR #216 merged |
| APP-READY-053 | Verify patient Home identity, Find Care action, appointments empty/priority states, navigation, and header semantics at 320x568 with 2x text; repair only demonstrated defects | S | **DONE** - PR #217 merged, 719 tests in exact-head CI |
| APP-READY-054 | Reconcile the mobile readiness handoff with Web admin PRs #1-#4 and restate cloud-cost guardrails without runtime/provider changes | S | **DONE** - documentation-only |
| APP-READY-055 | Audit and close the remaining sign-in/sign-up visual and compact/enlarged-text UX mismatch without changing auth authority or enabling providers | M | **DONE** - PR #219 merged at `20bc085`; exact-head CI passed with 726 Flutter tests |
| APP-READY-056 | Audit the Web professional-verification review journey against its backend contract; define the smallest source/CI-only readiness step and list cloud/admin operations that remain approval-gated | S | **DONE** - Web PR #5 merged at `39cc5b4`; same-origin read guard fixed, 18 tests/lint/build pass; no hosting or admin provisioning |
| APP-READY-057 | Add browser-level tests for the admin verification journey using a mock backend: sign-in/session restore, queue pagination, document preview, decision confirmation, and recovery states; keep it source/CI-only | M | **DONE** - Web PR #6 merged at `2ec9dd7`; exact-head CI passed |
| APP-READY-058 | Audit remaining active mobile patient/professional routes for compact-width and enlarged-text usability, accessible control semantics, and honest loading/empty/error copy; close only evidenced gaps with focused tests, with no backend/provider/cloud changes | M | **DONE** - accessibility follow-up merged through PR #225 at `71fe391`; 734-test suite and release gates passed; cloud services untouched |
| APP-READY-060 | Add cost-conscious iOS staging/production schemes and simulator build validation; keep iOS signing, APNs, and device proof as separate gates | M | **DONE** - PR #226 merged at `31ed6ae`; reviewed head and integration push passed both lanes, 734 tests, and clean CocoaPods configuration |
| APP-READY-061 | Reconcile remaining pre-device readiness gates against merged mobile/backend/web changes and read-only infrastructure evidence; select the next supported repair while keeping the final Paystack confirmation and device session gated | S | **DONE** - 2026-10-13 source/control-plane evidence recorded; two bounded source defects identified; no cloud services activated |
| APP-READY-062 | Reconcile reviewed notification authority/execution and admin preview-confirmation source proofs; retain operational gates | S | **DONE** |
| APP-READY-063 | Add privacy-reviewed crash reporting/release-health metadata without credentials or health content; preserve bounded optional startup | M | **DONE** - PR #229 merged at `5955616`; final and integration CI green, 811 tests; deployment/native limitations remain |
| APP-READY-064 | Apply the approved English/Nigerian Phase 1 locale and deterministic presentation without changing backend currency, UTC/IANA time authority or business rules | M | **DONE** - source verified with 821 tests/analyzer; merge only after both unchanged CI lanes pass |
| APP-READY-065 | Reconcile historical backend Prisma index-name drift with the locked client | S | **DONE** - backend BE-P1-043/PR142 merge `431bf88`, locked zero-drift CI and subsequent deployment proof; no Flutter implementation required |
| APP-READY-066 | Reject untrusted legacy multi-key sessions and bound/dispose initial session restoration with fault/recreation coverage | M | **DONE** - PR231 merge `e63471a`,838 tests; exact-head Android/iOS and integration38907469546 green |
| APP-READY-067 | Order authentication attempts and conditional commits; bound secure-session reads without releasing native write ownership | M+ | **DONE** - PR232 merge a4a2538;911 tests; Android/iOS and integration CI passed |
| APP-READY-068 | Isolate foreground notification presentation by backend account ownership and retire late/disposed Firebase transport listeners | M+ | **DONE** - PR #233 merged at `8485672`; Android, iOS simulator, and integration CI green; 924 tests |
| APP-READY-069 | Repair evidenced authentication verification-link, booking-intent recovery, route-stack, and onboarding readiness/prefill defects | M | **DONE** - PR #234 merged at `4e3bfb3d011b112f4d4e22052448154d2dd6abf4`; post-merge CI passed |
| APP-READY-070 | Audit and classify canonical-project Google OAuth client IDs, then specify the smallest iOS Google Sign-In source/configuration repair without changing provider authority | S | **DONE - INITIAL AUDIT; ASSOCIATIONS LATER VERIFIED IN APP-READY-073** |
| APP-READY-071 | Preserve professional-verification authorization semantics: map HTTP 401 to unauthenticated and 403 to forbidden, with regression tests for safe user messaging; do not change upload/backend behavior | S | **DONE** - PR #236 merged as `d25c810`; PR and integration CI green, 928 tests |
| APP-READY-072 | Audit professional verification administration: existing backend authority, review workflow, operator access, and smallest safe admin-surface scope | S | **DONE - READ-ONLY; staging host/operator/provision/smoke gate remains open** |
| APP-READY-073 | Verify canonical Google OAuth app associations and complete the smallest flavor-specific iOS callback configuration; retain backend Web-client audience and keep provider authority unchanged | M | **DONE - PR #239 merged at `4cfe18d`; exact-head Android/iOS CI and integration runs passed** |
| APP-READY-075 | Add direct-route compact-width/enlarged-text checks for the deferred Reminder and Schedules screens; expose the schedule disclosure state accessibly without activating reminder persistence or delivery | S | **DONE - PR #240 merged at `0e0a65b`; final-head and integration CI passed 930 tests (928 + 2)** |
| APP-READY-076 | Reconcile APP-READY-073/075 merge evidence and current staging admin-console source/cloud posture without mutation | S | **DONE** - read-only reconciliation; archive/worktree state unchanged |
| APP-READY-078 | Make the existing backend email-verification request reachable from authenticated Account and render backend-owned email/status | S | **DONE** - PR #242 merged at `f8aea76`; 933-test suite and CI passed; physical-device link verification remains pending |
| APP-READY-077 | Resolve and execute the staging admin-console host/perimeter and first-operator gate only after explicit identity, role, and time-window approval; keep SQL and schedulers off outside that window | S | **DONE** - IAP-protected staging console deployed and first super-administrator provisioned; operator browser smoke pending |
| APP-READY-079 | Route ordinary sign-in and restored sessions through backend-owned account readiness without changing booking-intent or signup authority | M | **DONE** - PR #243 merged at `94f20dc`; PR and integration CI passed; 940 tests (+7) |
| APP-READY-080 | Complete a read-only staging admin browser smoke for IAP, CareNet sign-in, verification queue, safe document preview, and recovery; do not approve/reject a real professional record | S | **PARTIAL** - IAP/login/queue and one staging download were confirmed; PR191 real-PDF provider acceptance is complete. Before-preparation admin inventory: download revision `00008-cig` tagged `web-ready-011`, default `00009-4t7`, parity unverified. Browser preview and integrity of the operator's admin download remain open, not all provider download acceptance. |
| APP-READY-081 | Correct hosted auth-link certificate associations for the signed Android flavors; retain explicit Play/device gates | S | **DONE** - PR #245 merged; Hosting manifest/live-content checks passed; post-merge CI passed on integration base |
| APP-READY-082 | Continue the working Android staging pilot and cost-conscious operational gates | M | **NEXT** - Integration `0406f53` / 1,424 tests; PR #289 head `9155c587`, CI `43309919222` / exact-merge `43312643931` passed. Four files, no dependency/native changes; +1 date-only formatter test. Local APK storage-blocked; CI APK passed, no Android device/freeze/ANR resolution claimed. Pilot includes doctor posts/shorts; Paystack deferred until separate final approval, no product guard bypass. Admin login/queue/download and documented notification delivery are completed; physical push proof does not cover every flow. Backend PR191 proves real-PDF provider expiry/renewal, 412/replay and generation-pinned download; browser preview/current-default-admin parity remain open. Education bucket/IAM and zero-traffic tagged BE087 candidate from scanned main431094 are prepared with public content false; Ready=True, max instances 1/no min floor; postdeploy BE075 100%, candidate 0%, SQL STOPPED/NEVER and synthetic private-MP4 storage/access proof verified, not published shorts. No migration/public content activated. Before pilot preparation: BE075 default 100%, SQL `STOPPED/NEVER`, no education env/bucket; only backend has a Cloud SQL attachment; no positive service/revision min-instance setting; tagged revisions remain separately addressable. Messaging has an `allUsers` invoker binding; ingress abuse/cost controls remain open. SSL mode is `ENCRYPTED_ONLY`, connector enforcement required; private-network/live-connection review remains open. Nov 12 five-minute PITR cut-point `2026-11-09T23:41:46.171Z` proved, continuous RPO/SLO unproved. exact-policy email proof remains 3/14 ongoing policies; full readiness partial. Education public delivery remains disabled pending reviewer/safety/retention/abuse/device/launch gates; no Cloudflare Stream integration is configured. Exact preparation details and remaining operational/release gates are in PHASE_1_OPERATIONAL_READINESS.md. |

### APP-READY-055 implementation evidence

- Sign-in and email signup now group related fields for password managers and
  provide email, current-password, and new-password autofill hints. Signup
  keyboard actions move through the fields and submit through the existing
  validated signup method.
- Signup role-selection and credential steps use the same 480px content cap as
  the existing sign-in screens. Password-reset headings are now announced as
  semantic headers.
- Seven focused tests were added: three signup, one sign-in, two recovery, and
  one shared text-field contract. The 719-test base becomes 726; no tests were
  removed, skipped, disabled, or weakened. The four-file APP-READY-054 docs PR
  merged as `b677b50a5b1eff25a06aa2188be4ca3cd1313dce` before this slice.
- Local `flutter pub get --enforce-lockfile`, analyzer, 50 focused auth/widget
  tests, and the full 726-test suite passed. `pubspec.lock` is unchanged.
- No auth/session authority, provider configuration, cloud service, or
  deployment was changed. Manual TalkBack, keyboard, and device proof remains
  part of the later physical-device gate.

### APP-READY-056 admin-review audit and source fix

- Backend `main` is `8e5175e9ea569630eb91728e449877fafac9a530`. Its admin verification routes require an active authenticated `ADMIN` or `SUPER_ADMIN`; the review queue is paginated, document reads use short-lived signed URLs, and decisions are limited to `APPROVED`/`REJECTED`. The backend does not accept a rejection note.
- Web main is `39cc5b4dfee31f243c5584cd05afb1e2373e31d0` after PR #5. Same-origin queue and document-preview `GET`s now permit an absent `Origin` only for safe `GET` requests, reject explicit foreign origins and non-same-origin Fetch Metadata, and still require bearer authority. Login and decision `POST`s retain explicit same-origin checks.
- Web PR #5 added two integration tests (16 to 18) and passed its exact-head CI test, lint, and production build. The local npm install stalled; no lockfile or dependency files changed.
- This proves source/CI behavior only. The Web console is still not hosted, no admin identity is provisioned, and no cloud resource was changed. Keep Cloud SQL stopped and Scheduler paused; the staging API remains available with no minimum instances.
- Browser-level journey coverage is next. Hosting, first-admin provisioning, and any time-bounded database activation remain separately approval-gated.

### APP-READY-057 browser journey

- Web PR #6 merged at `2ec9dd79b5c321d29225eab341a7285ef19b492d`; reviewed head `aa54e26daf3aed03186e8f08b94058b9641d9103`.
- The Chromium journey uses synthetic administrator/document fixtures and a loopback mock backend. It covers login, HttpOnly-cookie session restoration, queue failure/retry and pagination, document preview, cancelled and confirmed decision, and authoritative queue reload.
- Browser testing exposed that the UI validated the server's privacy-projected queue with the stricter backend-input validator. Separate validators now preserve the private-field projection while accepting the browser DTO.
- Exact-head GitHub Actions run `37941457266` passed `npm ci`, Chromium setup, 19 Node tests, one browser journey, lint, and production build. It does not call cloud services or a real backend.
- The Web console remains unhosted and no administrator is provisioned. Hosting, first-admin provisioning, and any time-bounded database activation remain approval-gated.

### APP-READY-050 verification

- `git rev-parse HEAD` and `origin/feature/frontend-milestone` both resolve to
  `08478b69f95ed2745263a91266b4381953ae6b94`.
- GitHub confirms mobile PR #213 merged and its exact-head workflow passed;
  PRs #206-#212 are also merged.
- Web-Developers PR #1 merged at
  `33ab4b070e03ad4e812204d299cb472aafbb2298`; main CI passed and there are no
  GitHub deployment records.
- Read-only GCP inspection found Cloud SQL stopped/NEVER, Scheduler paused,
  and Cloud Run maxScale 3 with no configured minimum. No resource mutation
  was performed.
- Run `git diff --check` for this documentation-only change. No application
  tests are required because runtime code is unchanged.

### APP-READY-051 audit evidence

- Mobile integration is `b2d08c9e6fdcdcfd377c69c939691bc8b1ea9b2f` after
  APP-READY-050 PR #214; exact-head and post-merge CI passed.
- Backend main is `8e5175e9ea569630eb91728e449877fafac9a530`. BE-P1-037 PR #136
  and its CI/image scan passed, but the scanned digest was not deployed; Cloud
  Run remains on `carenet-backend-staging-be-p1-031-livekit`.
- Scan exception: one documented upstream high finding, `CVE-2026-85091`, has
  no available fix; no unrated unfixed findings were reported.
- Web main is `33ab4b070e03ad4e812204d299cb472aafbb2298`; CI passed, but the admin
  console remains source-only, GitHub reports zero deployments, and no admin
  identity is provisioned.
- Cloud SQL `carenet-staging-postgres` is STOPPED with activation policy NEVER;
  the notification scheduler is PAUSED. Cloud Run has no minimum instances
  and maxScale 3, but request-based traffic can still incur charges. No cloud
  resources were changed; keep SQL and Scheduler off unless the user approves
  a bounded operation.
- Staging verification upload-init returns HTTP 500. A meaningful database
  diagnosis requires an explicitly approved, time-bounded SQL activation.
  Payments remain gated on one explicit user confirmation. Physical-device
  acceptance and iOS/Apple hardware/provider proof remain open.
- Requested doctor posts and short-form video are outside the current
  consultation-marketplace boundary and need a separately approved safety,
  moderation, storage/delivery, and operating-cost scope.
- C: has no free space; Flutter package resolution stalled and was canceled.
  `pubspec.lock` is unchanged. No application tests were run for this
  read-only audit; do not claim a new local verification result.

### APP-READY-052 implementation evidence

- Added a professional-role dashboard regression at 320x568 and 2x text. It
  verifies identity and verification status, all four role-appropriate tabs,
  tap semantics for header controls and the primary Schedule shortcut,
  navigation into Schedule, scrolling to the truthful empty appointment
  state, and absence of layout exceptions.
- No production widget change was indicated by the targeted source review;
  existing flexible/wrapping layout is retained. Keyboard focus order,
  TalkBack announcement quality, and physical-device accessibility remain
  explicitly unverified.
- Local targeted Flutter execution is unavailable: package configuration is
  absent, the F: Pub cache lacks `flutter_launcher_icons`, C: has no free
  space, and online package resolution stalled. Exact-head GitHub Actions run
  `37884338724` passed on `7512536e34c3d6ac0604fc497e757ba98176efa4`:
  analyzer clean, 718 tests passed, Android debug APK and Android release lint
  passed, and release signing/environment regressions passed. The base had 717
  tests; this slice adds one test and removes or disables none. `git diff --check`
  passed.
- Manual follow-up: on an Android device at enlarged system font, inspect
  professional Home identity/status/action, traverse header and tabs with
  TalkBack, and confirm Schedule and appointment sections can be reached
  without clipped controls. This is not claimed complete by widget tests.

**AI:** Work only on the **NEXT** row. When finished, mark it **DONE**, set the following row to **NEXT**, update test steps below, **stop**, ask user to continue.

---

## Phase 0 - DONE

Spine: routing, splash 800ms, docs, tests. See `CODEBASE_STATUS.md` for remaining app-wide stubs (fixed in later tasks).

## Phase 1 - DONE

Tokens, `CarenetButton`, `CarenetTextField`, and onboarding/sign-up phone/email screen refactors are complete.

---

## Manual test (current: task 53.2 partial checkpoint)

Task `53.2` is still in progress. `STAGING_MOBILE_GATEWAY_PHONE_INSTALL_CHECKPOINT.md`
records the current staging checkpoint:

Product-owner interruption: APP-55 accepted
`ROLE_BASED_ONBOARDING_AUTH_BOUNDARY.md` from the PRD. Patient and professional
sign-up must branch before Google sign-up or broader auth expansion.
Professional onboarding must include profile/credential upload and manual
verification before public listing. This does not mark `53.2` complete and does
not change runtime behavior.

Product-owner interruption: APP-56 accepted
`ROLE_REGISTRATION_BACKEND_CONTRACT.md` defines the exact role-registration
frontend/backend contract. Backend already supports role-capable
`POST /auth/register` and `POST /auth/google/sign-in`, but the Flutter app must
add explicit patient/professional role selection before account creation is
treated as complete. Existing linked Google sign-in and authenticated Google
linking remain valid. First-time Google sign-up remains disabled until it can
send a real Google `idToken` plus the selected role and route into the correct
patient or professional onboarding destination. This does not mark `53.2`
complete and does not change runtime behavior.

Product-owner interruption: APP-57 accepted
`signUpRole` is now a registered runtime route between phone/email signup and
`finishSignUp`. Patient selection submits `PATIENT` to the backend and keeps the
existing community agreement destination. Professional selection submits
`PROFESSIONAL` and routes to the existing professional onboarding surface after
registration success. Google signup remains disabled until it can use the same
role branch with a real Google `idToken` plus selected role. This does not mark
`53.2` complete.

Product-owner interruption: APP-58 accepted
`PATIENT_PROFESSIONAL_ONBOARDING_UI_REQUIREMENTS.md` defines the next serious
patient/professional onboarding flow against backend `CAR-BE-119` fields.
Patient setup should collect backend-owned profile details, while professional
setup must collect legal name, public professional name, category, license,
licensing council/body, qualifications, experience, and practice fields before
profile creation. The current Flutter profile repository is still shallow, so
the next runtime slice should expand profile entities/models/API payloads before
building the polished multi-step onboarding UI.

Product-owner interruption: APP-59 accepted
`PROFILE_NIGERIA_ONBOARDING_CONTRACT_EXPANSION.md` records that Flutter
patient/professional profile entities, JSON models, API payloads, and
repository methods now support the backend `CAR-BE-119` onboarding fields.
Public professional listing remains limited to the safe public projection, and
the client still cannot send verification/admin/public-listing state. The next
runtime slice should build the polished patient/professional onboarding setup UI
against this expanded contract.

Product-owner interruption: APP-60 accepted
`PATIENT_PROFESSIONAL_ONBOARDING_SETUP_UI.md` records the runtime onboarding
setup implementation. Patient sign-up now routes through
`patientOnboardingSetup` to save backend patient profile fields before community
agreement. Professional sign-up now routes through a real professional
credential/practice setup form on `medicalProfessional`, saves backend
professional profile fields, and then opens verification documents. Google
sign-up, admin review, regulator validation, public listing approval, payments,
reviews, calls, notes, and prescriptions remain deferred.

Product-owner interruption: APP-61 accepted
`ONBOARDING_SETUP_REGRESSION_AND_PHONE_SMOKE.md` records the follow-up
regression checkpoint for the role-based signup and patient/professional setup
work. The grouped auth/onboarding/profile/account test run passed 116 tests,
focused analyze passed, and the staging-configured debug APK built. ADB reported
no connected Android device, so phone install/manual smoke was not completed in
APP-61 and must not be treated as passed evidence.

Product-owner interruption: APP-62 accepted
`AUTH_SIGNUP_STAGING_CONTRACT_FIX.md` records the staging contract correction
after professional setup returned `Please check details and try again`.
Backend staging was deployed to the `CAR-BE-119` Nigeria onboarding profile
schema/API, including migration `20260717143000_nigeria_onboarding_profile_schema`
and Cloud Run revision `carenet-backend-staging-00016-dw4`. Flutter
email/password signup now sends only `email`, `password`, and selected role to
registration, and local password validation matches the backend 15-character
minimum. Professional setup fields are accepted through the staging gateway.
Google first-time signup remains a real next gap and must not be treated as
fixed by APP-62; it needs a dedicated role-selection + real Google `idToken`
slice before sign-up Google is enabled.

Product-owner interruption: APP-63 accepted
`GOOGLE_FIRST_TIME_SIGNUP_ROLE_SELECTION.md` records the first-time Google
signup implementation. Configured signup Google rows now route to account-type
selection, then call backend Google auth with a real provider `idToken` plus the
selected `PATIENT` or `PROFESSIONAL` role. Patient Google signup routes to
`patientOnboardingSetup`; professional Google signup routes to
`medicalProfessional`. Google display names are not trusted as profile data, and
the setup screens remain authoritative for required patient/professional fields.
Facebook/Apple signup, Google unlink, iOS/release OAuth proof, production OAuth,
phone/OTP, MFA, admin review, payments, calls, reviews, notes, and prescriptions
remain deferred. Device/staging Google signup smoke is still pending because ADB
was not listing a connected phone after APP-62.

1. `flutter build apk --debug --dart-define=CARENET_API_BASE_URL=https://carenet-staging-mobile-gateway-2kbj9ok1.uc.gateway.dev` - passed.
2. `adb install -r build\app\outputs\flutter-apk\app-debug.apk` - passed on connected Android device `6tkvkvindaqogurk`.
3. Native Android `MainActivity` package mismatch fixed by moving it from `com.example.app_t` to `com.carenet.app`.
4. `adb shell am start -W -n com.carenet.app/.MainActivity` - returned `Status: ok` and launched `com.carenet.app/.MainActivity`.
5. `adb shell pidof com.carenet.app` - returned a running process id.
6. `flutter analyze android/app/src/main/java/com/carenet/app/MainActivity.java` - no issues found.
7. Staging-only patient/professional accounts were created through the real staging API Gateway.
8. Professional verification was seeded to `VERIFIED` through Cloud SQL Auth Proxy because the mobile app cannot approve professionals.
9. Public professional listing, public availability, and backend appointment request/accept/reschedule/cancel/complete proof passed through staging.
10. Passwords are stored only in the local file `C:\Users\asd\Desktop\carenet-staging-smoke-credentials-20260716092933.txt`; do not commit or paste them.
11. Phone UI smoke passed for patient sign-in, Account current-account display, Settings/Profile patient profile read, Search public professional listing, public availability display, real appointment request submission, patient Notifications -> Appointments own-list rendering, professional sign-in, and professional Notifications -> Appointments lifecycle actions.
12. Three phone-smoke issues were found and fixed:
    - public availability now parses the backend `availabilityWindows` envelope and treats omitted `active` as active while preserving explicit `active: false`
    - UTC availability windows now generate UTC appointment request instants instead of local instants that shift earlier when serialized with `toUtc()`
    - Android app backup/restore is disabled so stale restored secure-storage/auth state does not survive reinstall/test cycles
13. Additional phone-smoke issues were found and fixed:
    - own appointment list now parses the backend `appointments` envelope instead of treating real staging responses as empty
    - secure session save now writes fields in order before protected routes reread the session after login
14. Fresh patient phone request proof after reinstall passed:
    - rebuilt the staging APK
    - uninstalled the old app, installed the backup-disabled APK, cleared app data, and launched `com.carenet.app`
    - signed in as `app53-2-patient-20260716092933@staging.carenet.example`
    - opened Search -> `Staging Smoke Professional` -> public availability
    - selected the first generated option for `07/18 08:30`
    - observed `Request sent. Backend status: REQUESTED`
15. Fresh patient appointment-list proof passed after rebuilding with the appointment-list/session fixes:
    - cleared app data and signed in as `app53-2-patient-20260716092933@staging.carenet.example`
    - opened Notifications -> `Your appointment is booked`
    - observed `Upcoming`, `Appointment with cmrnd9w31000701s6tse0lyf1`, `REQUESTED`, `2026-07-21 - 09:30`, `Backend appointment request`, `Cancel appointment`, and `Reschedule`
    - tapping the row did not navigate to a separate detail screen, so separate appointment-detail proof remains open
16. Focused verification after the availability, UTC, appointment-list, and session-store fixes passed:
    - `flutter test test\features\home\scheduling_repository_test.dart`
    - `flutter test test\features\home\search_flow_test.dart test\features\home\specialist_details_flow_test.dart test\features\home\appointment_request_time_options_test.dart`
    - `flutter test test\features\authentication\auth_infrastructure_test.dart test\features\authentication\session_restore_guard_test.dart test\features\home\scheduling_repository_test.dart test\features\home\appointments_flow_test.dart`
    - `flutter analyze lib\features\Home\data\models\availability_window_model.dart lib\features\Home\data\services\scheduling_api_client.dart test\features\home\scheduling_repository_test.dart`
    - `flutter analyze lib\features\Home\domain\services\appointment_request_time_options.dart test\features\home\appointment_request_time_options_test.dart`
    - `flutter analyze lib\features\Authentication\data\storage\session_store.dart lib\features\Home\data\services\scheduling_api_client.dart test\features\home\scheduling_repository_test.dart lib\features\Home\presentation\pages\appointments_shell.dart test\features\home\appointments_flow_test.dart`
    - `flutter build apk --debug --dart-define=CARENET_API_BASE_URL=https://carenet-staging-mobile-gateway-2kbj9ok1.uc.gateway.dev`
17. Professional phone smoke passed:
    - cleared app data and signed in as `app53-2-professional-20260716092933@staging.carenet.example`
    - Account showed `PROFESSIONAL account - active`
    - Notifications -> `Your appointment is booked` opened Appointments with backend rows for `cmrnd9w31000701s6tse0lyf1`
    - requested rows exposed `Accept`, `Decline`, and `Reschedule`
    - accept updated a row to `ACCEPTED` with `Appointment updated. Backend status: ACCEPTED.`
    - decline updated a separate row to `DECLINED` with `Appointment updated. Backend status: DECLINED.`
    - reschedule on the accepted row loaded generated backend availability options and returned `Appointment rescheduled. Backend status: REQUESTED.`
    - recent terminal rows rendered `CANCELLED` and `COMPLETED`; the completed row did not expose duplicate `Complete`
18. Professional Account route access was fixed and proved on phone:
    - Account now shows professional-only `Manage Profile` and `Verification documents` entries for `PROFESSIONAL` current accounts
    - patient accounts do not expose those professional-only entries
    - Account -> `Manage Profile` opened `Staging Smoke Professional`, `Mental Health`, and `Stress Support`
    - Account -> `Verification documents` opened the backend-backed document screen with `Upload document`, `Choose file to upload`, and `No verification documents are submitted yet.`
19. Verification upload phone smoke is still open because staging upload-init fails server-side:
    - phone file selection returned `Service is unavailable. Please try again.`
    - direct staging API replay with the same seeded professional login succeeded for auth but failed at `POST /verification/documents/upload-init`
    - observed replay result: `upload-init=failed status=500 body={"statusCode":500,"message":"Internal server error"}`
    - signed file PUT and upload-complete were not reached
20. Full real-device phone UI smoke is not done yet. Separate appointment-detail screen proof, a fresh professional completion action if suitable accepted-past data exists, successful verification upload after backend/storage upload-init is fixed, and cleanup/reset proof remain open under 53.2.

## Manual test (last completed: APP-P1-001)

`APP-P1-001` is a docs-only product-boundary and implementation-planning slice.

1. Confirm the original checkout and unrelated dirty worktrees remain unchanged.
2. Confirm the slice branch started clean at committed baseline `3e04d6e`.
3. Confirm the Phase 1 boundary, complete route/screen classification,
   dependency map, archive plan, A-J implementation plan, unresolved decisions,
   and exactly one next runtime recommendation are recorded.
4. Run `git diff --check` for all changed docs.
5. Confirm `git diff --name-only` contains only `docs/` paths.
6. Confirm the archive branch and annotated tag resolve to exact committed
   baseline `3e04d6e`, not the APP-P1-001 documentation commit.
7. Confirm `AI_HANDOFF.md` contains exactly one `**NEXT**` task: `APP-P1-002`.

## Previous runtime manual test (APP-ID-016)

APP-ID-016 completed the recovered auth/onboarding phone-smoke checkpoint after
APP-ID-015 restored the role-first gateway UX.

1. `dart format ...` - passes.
2. `flutter test test/features/onboarding/onboarding_gateway_test.dart test/features/authentication/sign_up_flow_test.dart test/features/authentication/finish_sign_up_test.dart test/features/onboarding/onboarding_readiness_route_resolver_test.dart -r expanded` - passes.
3. `flutter analyze lib/core/constants/navigators/router.dart lib/features/Onboarding/presentation/pages/onboarding.dart lib/features/Authentication/presentation/pages/sign_up_arguments.dart lib/features/Authentication/presentation/pages/sign_up_email.dart lib/features/Authentication/presentation/pages/sign_up_phone.dart lib/features/Authentication/presentation/pages/sign_up_role_selection.dart test/features/onboarding/onboarding_gateway_test.dart test/features/authentication/sign_up_flow_test.dart` - no issues.
4. `git diff --check` - no whitespace errors.
5. APP-ID-016 phone smoke: staging APK rebuild/install passed on Android device
   `6tkvkvindaqogurk`, Google login succeeded after rebuilding with the corrected
   Web OAuth client ID, and controlled onboarding selectors loaded after backend
   staging was redeployed with `GET /catalogs/onboarding`.
6. Staging readiness recovery: public gateway `GET /health/ready` initially
   returned `503` because staging had one pending committed migration. After
   applying `20260719090000_identity_catalog_alignment` with
   `prisma migrate deploy`, `npx prisma migrate status` reported the database
   schema is up to date and public gateway `/health/ready` returned `200`.
7. Next work should start only after PR #147 is reviewed/merged or explicitly
   superseded.

## Manual test (historical: task 53.1)

Task `53.1` is a docs-only staging seed-data and smoke execution plan.

1. Confirm `STAGING_SEED_DATA_SMOKE_EXECUTION_PLAN.md` lists required environment, account, seeded domain data, verification upload, and cleanup/reset inputs.
2. Confirm the plan includes build/analyze/test commands, manual smoke checklist, evidence requirements, and blocker rules.
3. Confirm no secrets, passwords, tokens, or real client IDs are committed.
4. Confirm the staging smoke slice remains paused while the active product lane
   moves through backend-owned onboarding catalogs/readiness.
5. Confirm no runtime app code changed in task 53.1.
6. `git diff --check` - no whitespace errors.
7. Historical note only; the current `**NEXT**` row is `APP-ID-007`.

## Previous runtime manual test baseline

1. `flutter test test/features/home/home_tab_shell_test.dart test/features/home/dashboard_shell_test.dart test/features/authentication/password_recovery_flow_test.dart test/features/authentication/sign_in_flow_test.dart test/features/authentication/sign_up_flow_test.dart test/features/authentication/finish_sign_up_test.dart test/shared/widgets/auth_widget_test.dart test/shared/widgets/carenet_text_field_test.dart test/shared/widgets/carenet_button_test.dart test/core/tokens/carenet_colors_test.dart` - all pass
2. `flutter analyze lib/features/Home/presentation/pages/home_messages_tab.dart lib/features/Home/presentation/pages/dashboard.dart test/features/home/home_tab_shell_test.dart test/features/home/dashboard_shell_test.dart` - no issues
3. `flutter run` -> sign-up phone -> tap `Continue` with empty fields: country and phone show red error states and do not navigate
4. `flutter run` -> sign-up phone -> enter valid country + phone -> `Continue` routes to `finishSignUp`
5. `flutter run` -> sign-up email -> tap `Continue` empty/invalid: email shows red error state and does not navigate
6. `flutter run` -> sign-up email -> enter valid email -> `Continue` routes to `finishSignUp`
7. `flutter run` -> `finishSignUp` -> tap `Agree & continue` empty: first name, last name, birthday, email, password, and confirm password all block navigation with inline errors
8. `flutter run` -> `finishSignUp` -> enter valid birthday/email/password fields and matching passwords -> `Agree & continue` routes to `communityAgreement`
9. `flutter run` -> sign-up phone/email -> Google, Facebook, and Apple rows appear visibly disabled and do not react to taps
10. `flutter run` -> sign-up phone -> tap `Already have an account? Sign in` -> routes to `signInPhone`
11. `flutter run` -> sign-up email -> tap `Already have an account? Sign in` -> routes to `signInEmail`
12. `flutter run` -> sign-in phone -> tap `Continue` empty/invalid: country, phone, and password show inline errors and do not navigate
13. `flutter run` -> sign-in phone -> enter valid country + phone + password -> `Continue` routes to `dashboard`
14. `flutter run` -> sign-in email -> tap `Continue` empty/invalid: email and password show inline errors and do not navigate
15. `flutter run` -> sign-in email -> enter valid email + password -> `Continue` routes to `dashboard`
16. `flutter run` -> sign-in phone/email -> tap `Forgot Password?` -> routes to `enterEmail`
17. `flutter run` -> `enterEmail` -> invalid email blocks; valid email routes to `enterPassword`
18. `flutter run` -> `enterPassword` -> invalid or mismatched passwords block; valid values return to `signInEmail`
19. `flutter run` -> dashboard -> tap `Search` / `Post` / `Circles` in bottom nav -> each tab shows its own named shell screen instead of `Placeholder()`
20. `flutter run` -> dashboard -> Home tab -> tap `Messages` and `Articles` -> each inner tab shows real content instead of `Placeholder()`
21. `flutter run` -> dashboard -> bottom-nav Notifications uses a bell icon, not the phone icon
22. `flutter run` -> dashboard -> Home tab -> `Messages` -> tap `Open full inbox` or a message preview -> routes to the dedicated `messages` screen
23. `flutter run` -> dashboard -> tap `Notifications` in bottom nav -> the dedicated notifications screen opens directly and shows real notification content like "Your appointment is booked"
24. `flutter run` -> `messages` -> tap the conversation card -> routes to the dedicated `chat` screen
25. `flutter run` -> `notification` -> no fake bottom navigation row appears inside the page; only notification content remains
26. `flutter run` -> `notification` -> tap `Complete your profile` -> routes to `medicalEdit`
27. `flutter run` -> `notification` -> tap `Dr. Lagbaja has replied your message.` -> routes to `messages`
28. `flutter run` -> `notification` -> tap `You are missing updates` -> routes to `dashboard`
29. `flutter run` -> `notification` -> tap `Your appointment is booked` -> stays on notifications because appointments are not yet implemented
30. `flutter run` -> `notification` -> tap `Messages` tab -> only message-category notifications remain visible
31. `flutter run` -> `notification` -> tap `Appointment` tab -> only appointment-category notifications remain visible
32. `flutter run` -> `notification` -> tap `Events` tab -> only event-category notifications remain visible
33. `flutter run` -> `notification` -> tap `Payment` tab -> it stays visibly disabled and does not switch state
34. `flutter run` -> `messages` -> tap the conversation card -> `chat` opens with seeded conversation history, not an empty screen
35. `flutter run` -> navigate to route `message` -> it reuses the shared chat page structure as a compatibility alias with the unavailable notice instead of a separate legacy screen file
36. `flutter run` -> `notification` -> tap `Your appointment is booked` -> routes to the appointments shell screen
37. `flutter run` -> `notification` -> tap `Appointment` tab then `Update your reading, its been 5 days already` -> routes to the readings screen
38. `flutter run` -> `notification` -> `Your emergency request is approved.` still stays read-only because emergency does not have a real destination yet
39. `flutter run` -> `notification` -> tap `Events` then `Dr. Tamedu has published a new article` -> routes to the articles screen
40. Superseded by task `13.1`: podcast notifications no longer stay read-only; see step 82 for the current route behavior
41. `flutter run` -> `notification` -> tap `Your emergency request is approved.` -> routes to the emergency shell screen
42. Superseded by task `13.1`: podcast is no longer a read-only notification-backed content lane
43. Superseded by task `13.1`: the old Phase 5 deferral (`DECISIONS.md` D004) ended when the later podcast content phase added the real `podcast` route
44. `flutter run` -> route to `readings` -> tap `Add new Readings` -> routes to `manageReadings`
45. `flutter run` -> `manageReadings` -> tap `Done` -> returns to `readings`
46. `flutter run` -> `readings` -> menu icon and `Download Readings` remain visibly disabled instead of pretending to work
47. `flutter run` -> long-press or hover `Download Readings` on `readings` -> deferred export tooltip explains that export waits for the add-reading flow (`DECISIONS.md` D005)
48. `flutter run` -> `readings` -> `Add new Readings` -> select `Blood Sugar` -> `Done` routes to `addDevice`
49. `flutter run` -> `addDevice` -> tap `Continue to Blood Sugar` -> routes to `bloodSug`
50. `flutter run` -> `bloodSug` -> tap `Save reading` empty -> reading and context errors appear; nothing saves
51. `flutter run` -> `bloodSug` -> enter a numeric reading, choose a context, optionally add a note, tap `Save reading` -> `Latest local entry` summary appears with the captured values
52. `flutter run` -> after saving a blood sugar entry, back out to `readings` -> the `Blood Sugar` dashboard card updates to the saved value and a latest-entry summary appears below the grid
53. `flutter run` -> `bloodSug` -> save two readings with different values -> the history panel shows both entries and the trend text updates up/down against the previous reading
54. `flutter run` -> `bloodSug` -> delete the newest saved history row -> that row disappears, latest-entry falls back to the previous reading, and the trend summary resets if only one reading remains
55. `flutter run` -> `notification` -> tap `Your appointment is booked` -> routes to `appointments`, which shows real upcoming/recent sections
56. `flutter run` -> `appointments` -> tap `Book appointment` -> routes to `bookAppointment`
57. `flutter run` -> `bookAppointment` -> tap `Review request details` empty -> clinician, visit type, preferred date, and reason all show validation errors
58. `flutter run` -> `bookAppointment` -> enter clinician, choose visit type, enter date and reason, tap `Review request details` -> request details appear with `Backend request not sent`
59. `flutter run` -> `bookAppointment` -> after reviewing details, confirm there is no local confirm action; tap `Clear details` -> the request details disappear
60. `flutter run` -> `notification` -> tap `Your emergency request is approved.` -> routes to `emergency`, which shows current status and local update cards
61. `flutter run` -> `emergency` -> tap `Open distress call` -> routes to `distressCall`
62. `flutter run` -> `distressCall` -> tap `Save distress update` empty -> location and emergency details show validation errors
63. `flutter run` -> `distressCall` -> enter location and emergency details, tap `Save distress update` -> a latest distress update summary appears
64. `flutter run` -> `distressCall` -> after saving an update, tap `Send to dispatch` -> status changes to `Queued for dispatch`; tap `Clear update` -> the saved update summary disappears
65. `flutter run` -> `notification` -> tap `Dr. Tamedu has published a new article` -> routes to `articles`, which shows real article list content
66. `flutter run` -> `articles` -> tap `Open article` -> the route switches into a readable article detail view with local content seam note
67. `flutter run` -> `articles` -> open an article, tap `Save article`, go back -> the list shows `Saved` and the opened article label changes to `Read article`
68. No new runtime step for `9.3`: this task is a documented scope decision to stop the articles lane here and move to the next blueprint-backed route (`DECISIONS.md` D006)
69. `flutter run` -> dashboard -> tap `Circles` -> the route shows real local community content
70. `flutter run` -> `circles` -> tap `Discover communities` -> routes to `discoverCommunities`; tap `Join community` -> the button changes to `Joined locally`
71. `flutter run` -> `circles` -> tap `Discover communities` -> tap `Join community` -> go back -> the joined community appears under `My communities`
72. `flutter run` -> `circles` -> tap `Women in Medicine` -> the local community profile opens with description, member previews, articles, and event sections
73. `flutter run` -> `circles` -> tap `Create community` -> empty submit shows required-field errors; enter a name, description, and privacy -> tap `Create` -> a local owner profile opens and the new community is added into your communities state
74. No new runtime step for `10.5`: this task is the documented decision to stop the communities lane after create/view/join flows because the remaining invitation and moderation screens would require backend-backed workflows (`DECISIONS.md` D007)
75. `flutter run` -> dashboard -> tap `Post` in bottom nav -> the tab now shows a real local `Q&A feed` instead of a shell
76. `flutter run` -> `Post` / `Q&A feed` -> tap `Ask` -> empty `Send` shows validation, non-question text shows the prefix rule, valid `What/How/Why/Where` question returns to the feed and appears as `Saved locally`
77. `flutter run` -> `Post` / `Q&A feed` -> tap `Answer` -> `Answer requests` opens; tap `See tagged questions for you` -> tagged local questions list opens; tap `Answer` on a question -> `Comment` opens; submit text -> return and the answer appears under local answer drafts
78. No new runtime step for `11.3`: this task is the documented decision to stop the Q&A lane after local ask/answer flows because `q-a-post` would require real distribution and mixed feed rules (`DECISIONS.md` D008)
79. `flutter run` -> dashboard -> open drawer -> tap `Profile` -> routes to `Account`; tap `Delete account` -> empty submit shows required errors; tap `Deactivate your instead?` -> deactivation confirmation modal appears
80. `flutter run` -> dashboard -> open drawer -> tap `Profile` -> tap `Settings & Profile` -> invalid username/email show inline errors; valid edits enable `Save Changes`; save returns to `Account` and updated email/profile values appear locally
81. No new runtime step for `12.3`: this task is the documented decision to stop the account lane after local account/settings/delete flows because public profile, scheduling, auth-security, and creator-facing screens need their own backend-backed decisions (`DECISIONS.md` D009)
82. `flutter run` -> `notification` -> tap `Dr. Lakasegbe has published a new podcast` -> routes to `podcast`; tap `Watch` on an episode -> the button changes to `Watched locally`
83. No new runtime step for `13.2`: this task is the documented decision to stop the podcast lane after the local list/watch slice because creator upload, recording, comments, streaming, and content APIs need backend/media-backed workflows (`DECISIONS.md` D010)
84. `flutter run` -> dashboard -> tap `Search` -> the tab shows `Search specialists`; type `psychologist` -> results narrow to `Dr. Lakasegbe`; tap `Schedule` -> the button changes to `Requested locally`; tap `View profile` -> a local profile sheet opens
85. No new runtime step for `14.2`: this task is the documented decision to stop the search lane after local consultant discovery because the next blueprint depth enters live availability, appointment type, payment, and provider-profile API workflows (`DECISIONS.md` D011)
86. `flutter run` -> navigate to route `healthRecord` -> the screen shows `Health File`, `Your readings`, vitals cards, and the deferred `Download` button; save a blood sugar reading first and `Health Record` shows that latest local value
87. No new runtime step for `15.2`: this task is the documented decision to stop the health-record lane after the local readings summary because deeper history, report export, and synced vital types need backend/history APIs (`DECISIONS.md` D012)
88. `flutter run` -> navigate to route `savedArticles` -> the screen shows `Saved Articles`, `For you` / `Request` / `Drafts`, and `You have no saved articles`; save an article from `articles`, return to `savedArticles`, open `Read`, then `Remove saved` returns the route to the empty state
89. No new runtime step for `16.2`: this task is the documented decision to stop the saved/content-library lane after the local saved articles route because published articles, subscribers, article-story, drafts, creator publishing, account sync, analytics, comments, and content APIs need backend/content rules (`DECISIONS.md` D013)
90. `flutter run` -> navigate to route `caseStudies` -> the screen shows `Case Studies`, local case-study cards, and `All` / `Case studies` / `Best` filters; tap `Best` to narrow results; tap a case-study card to open the detail reader; back returns to the list and the card shows `Read`
91. No new runtime step for `17.2`: this task is the documented decision to stop the case-studies lane after local list/filter/detail/read-state behavior because content APIs, verified clinical review, author/publication records, comments, sharing, saved-to-account sync, and moderation need backend/content rules (`DECISIONS.md` D014)
92. `flutter run` -> navigate to route `publicProfile` -> the screen shows `Lagbaja Omo Tamedu`, professional details, articles, specializations, contact, and about sections; tap `Message` to open `messages`; return and tap `Schedule` to open `bookAppointment`; portfolio/podcast/share stay visibly disabled
93. No new runtime step for `18.2`: this task is the documented decision to stop the public-profile lane after local read-only profile content plus real message/schedule handoffs because profile APIs, creator portfolio, media/podcast profile content, sharing, provider scheduling, verified public identity, reviews/testimonies, and subscription/upgrade behavior need backend/product rules (`DECISIONS.md` D015)
94. `flutter run` -> navigate to route `ownerCircleProfile` -> the screen shows `Old People Circle`, `120 members`, owner-only `Settings`, and locked/deferred actions such as `Circle permissions`, `Add members`, `Edit circle details`, and `Delete Circle`
95. No new runtime step for `19.2`: this task is the documented decision to stop the owner-circle lane after the local owner profile and locked settings surface because permissions, member invitations, role changes, moderation, editing circle details, sharing, favourites sync, reporting, exiting, and destructive circle deletion need backend/community-management and product safety rules (`DECISIONS.md` D016)
96. `flutter run` -> navigate to route `manageProfile` -> the screen shows `Manage Profile`, `Old People Circle`, `Basic`, `About`, `Business`, and `Articles`; tap `Edit` to open `Settings & Profile`; return and tap `Message` to open `messages`; Events/Boost/Podcast/Share and Add members/Edit group details stay visibly disabled/deferred
97. No new runtime step for `20.2`: this task is the documented decision to stop the manage-profile lane after the local profile-management summary because profile update APIs, business schedule persistence, event management, ads/boosting, payment/ad-review rules, media/podcast management, sharing rules, member management, group-detail persistence, and creator verification need backend/product contracts (`DECISIONS.md` D017)
98. `flutter run` -> navigate to route `manageProfile` -> scroll to `Articles` -> tap `Manage` -> `managePortfolio` opens with `Old People Circle`, `Page` / `Circles` tabs, local portfolio content, and real `Edit` / `Message` handoffs; `Events`, `Boost`, `Podcast`, `Share`, `Add new article`, `Upload new podcast`, and `Upgrade` stay visibly disabled/deferred
99. No new runtime step for `21.2`: this task is the documented decision to stop the manage-portfolio lane after the local Page/Circles portfolio surface because article publishing, podcast upload/recording, media processing, creator portfolio APIs, ads/boosting, subscription upgrades, payment setup, moderation, analytics, and sharing need backend/product rules (`DECISIONS.md` D018)
100. `flutter run` -> dashboard -> drawer `Profile` -> tap `Authentication` -> `changeAuthentication` opens with two-step verification copy; `Change PIN`, `Turn off`, and `Learn more` stay visibly locked/deferred
101. No new runtime step for `22.2`: this task is the documented decision to stop the change-authentication lane after the local two-step verification information route because PIN creation/confirmation, disabling two-step verification, password re-authentication, secure PIN storage, device/session checks, audit logs, phone/email verification, and product-approved security help need backend/product rules (`DECISIONS.md` D019)
102. `flutter run` -> dashboard -> drawer `Profile` -> tap `Phone number` -> `addPhoneNumber` opens; empty `Prepare verification` shows a required error; valid phone shows a local ready-for-SMS-verification summary and returning to Account keeps the original phone number unchanged
103. No new runtime step for `23.2`: this task is the documented decision to stop the add-phone-number lane after the local phone-entry draft because OTP/SMS delivery, code verification, phone uniqueness checks, password re-authentication, rate limiting, account-session updates, recovery rules, and account persistence need backend/provider contracts (`DECISIONS.md` D020)
104. `flutter run` -> dashboard -> drawer `Profile` -> tap `Password` -> `password` opens with the password security copy and local password hint; `Edit password` stays visibly locked/deferred
105. No new runtime step for `24.2`: this task is the documented decision to stop the password lane after the local password security information route because password editing, current-password verification, password policy enforcement, code confirmation, session invalidation, recovery/security notifications, and account persistence need backend/provider contracts (`DECISIONS.md` D021)
106. `flutter run` -> dashboard -> drawer `Profile` -> tap `Email address` -> `addEmail` opens; empty `Prepare verification` shows a required error; invalid email shows an inline validation error; valid email shows a local ready-for-email-verification summary and returning to Account keeps the original email address unchanged
107. No new runtime step for `25.2`: this task is the documented decision to stop the add-email lane after the local email-entry draft because verification email delivery, code confirmation, email uniqueness checks, password re-authentication, rate limiting, account-session updates, recovery/security notifications, and account persistence need backend/provider contracts (`DECISIONS.md` D022)
108. `flutter run` -> dashboard -> drawer `Profile` -> tap `Email address` -> tap `Change existing email` -> `changeEmail` opens; empty/invalid/same email values show inline errors; a different valid email shows a local ready-for-code-verification summary and returning to Account keeps the original email address unchanged
109. No new runtime step for `26.2`: this task is the documented decision to stop the change-email lane after the local change-email draft because verification-code delivery, code confirmation, email uniqueness checks, password re-authentication, rate limiting, account-session updates, recovery/security notifications, and account persistence need backend/provider contracts (`DECISIONS.md` D023)
110. `flutter run` -> dashboard -> drawer `Profile` -> tap `Email address` -> tap `Review current email` -> `editEmail` opens with the current email, `Verified`, `Edit email`, locked `Remove email`, and `Edit email` hands off to `changeEmail`
111. No new runtime step for `27.2`: this task is the documented decision to stop the edit-email lane after the local current-email management route because email removal, password re-authentication, recovery rules, account-session updates, audit/security notifications, and account persistence need backend/provider contracts (`DECISIONS.md` D024)
112. `flutter run` -> dashboard -> drawer `Profile` -> tap `Email address` -> tap `Review current email` -> tap `Review password step` -> `enterPasswordToSave` opens; empty/short password values show inline errors; a valid-length password shows a local ready-for-backend-reauthentication summary without saving account changes
113. No new runtime step for `28.2`: this task is the documented decision to stop the enter-password-to-save lane after the local password-entry validation route because real password verification, session/device checks, rate limiting, audit/security notifications, account mutation unlocks, and account persistence need backend/provider contracts (`DECISIONS.md` D025)
114. `flutter run` -> dashboard -> drawer `Profile` -> tap `Phone number` -> enter a valid phone in `addPhoneNumber` -> tap `Open confirmation step` -> `confirmPhoneNumber` opens prefilled; empty/short values show validation; a valid phone shows a ready-for-backend-OTP-verification summary and returning to Account keeps the original phone unchanged
115. No new runtime step for `29.2`: this task is the documented decision to stop the confirm-phone-number lane after the local phone confirmation draft because OTP/SMS delivery, code confirmation, phone uniqueness checks, session updates, rate limiting, audit/security notifications, and account persistence need backend/provider contracts (`DECISIONS.md` D026)
116. `flutter run` -> dashboard -> drawer `Profile` -> tap `Authentication` -> tap `Review turn-on setup` -> `turnOnAuthentication` opens with two-step verification copy and a disabled `Turn on` action; no PIN/session state is created
117. No new runtime step for `30.2`: this task is the documented decision to stop the turn-on-authentication lane after the local two-step verification review route because PIN creation, secure PIN storage, session/device checks, audit/security notifications, recovery rules, and account persistence need backend/provider contracts (`DECISIONS.md` D027)
118. `flutter run` -> dashboard -> drawer `Profile` -> tap `Authentication` -> `Review turn-on setup` -> `Review PIN setup` -> `createPin` opens; empty/short PIN values show inline errors; a valid 6-digit PIN shows a ready-for-secure-backend-storage summary without saving the PIN or enabling 2FA
119. No new runtime step for `31.2`: this task is the documented decision to stop the create-pin lane after local PIN format validation because PIN confirmation, secure PIN storage, session/device checks, audit/security notifications, account persistence, and recovery rules need backend/provider contracts (`DECISIONS.md` D028)
120. `flutter run` -> dashboard -> drawer `Profile` -> tap `Authentication` -> `Review turn-on setup` -> `Review PIN setup` -> enter valid PIN -> `Review confirmation step` -> `confirmPinSave` opens; empty/short/mismatched values show inline errors; matching the route-local draft shows a ready-for-secure-backend-storage summary without saving the PIN or enabling 2FA
121. No new runtime step for `32.2`: this task is the documented decision to stop the confirm-pin-save lane after route-local confirmation because secure PIN storage, session/device checks, audit/security notifications, recovery rules, account persistence, and enabling 2FA need backend/provider contracts (`DECISIONS.md` D029)
122. `flutter run` -> dashboard -> Notifications -> tap the calendar icon in the app bar -> `reminder` opens; select another date -> the selected-date heading changes and the date-specific no-reminders state remains honest
123. No new runtime step for `33.2`: this task is the documented decision to stop the reminder lane before reminder records, persistence/API ownership, recurrence/timezone rules, notification delivery, permissions, edit/delete behavior, and failure states (`DECISIONS.md` D030)
124. `flutter run` -> dashboard -> open drawer -> tap `Schedule` -> `schedules` opens with calendar and Doctors Without Border Event for the current date; tap the event heading to collapse/expand its Frequency, Starts, and Ends details; select another date to see the honest no-local-schedule state; Add reminder and mutation actions remain disabled
125. No new runtime step for `34.2`: this task is the documented decision to stop schedules before schedule CRUD, recurrence/timezone calculations, live countdowns, persistence/API ownership, sharing/deep links, reminder delivery, permissions, and failure states (`DECISIONS.md` D031)
126. `flutter run` -> open Manage Profile -> scroll to Business -> tap `Edit hours` -> `selectedDates` opens; select a date, keep All day or choose a valid time range, tap `Prepare hours` -> a local draft-ready summary appears and explicitly says no profile schedule was saved
127. No new runtime step for `35.2`: this task is the documented decision to stop selected dates before profile/business-hours persistence, timezone/overlap rules, multiple hour sets, upgrades, server conflicts, and availability APIs (`DECISIONS.md` D032)
128. `flutter run` -> Circles -> Discover communities -> switch between `For you`, `Requests`, and `Drafts`; accept the `360 Health Club` request -> Requests becomes empty and returning to Circles shows `360 Health Club` in joined communities
129. No new runtime step for `36.2`: this task is the documented decision to stop community invitations before invitation delivery, rejection/approval workflows, draft persistence, invite permissions, moderation, and backend membership sync (`DECISIONS.md` D033)
130. `flutter run` -> dashboard drawer -> tap `Providers` -> `findMentor` opens with mentor cards and available-time chips; tap `Book Appointment` -> existing local booking form opens
131. No new runtime step for `37.2`: this task is the documented decision to stop find-mentor before live availability, mentor/profile APIs, detailed reviews, pricing/payment rules, booking confirmation, provider calendar sync, and cancellation policy (`DECISIONS.md` D034)
132. `flutter run` -> dashboard drawer -> `Providers` -> `View details` on a mentor -> `specialistDetails` opens; choose a day/time chip -> selected-slot summary updates; tap `Book appointment` -> existing local booking form opens
133. No new runtime step for `38.2`: this task is the documented decision to stop specialist-details before live availability, review details, payment/pricing enforcement, provider profile APIs, confirmed booking slots, calendar sync, and cancellation/error states (`DECISIONS.md` D035)
134. No runtime step for `39.1`: this is the documented route-triage decision after inspecting remaining blueprint routes; skip component/demo/grid/marketing routes after `/specialist-details` and resume product work at `/published-articles` (`DECISIONS.md` D036)
135. `flutter run` -> navigate to `managePortfolio` -> tap `Articles` -> `publishedArticles` opens with `Published Articles`, `For you` / `Request` / `Drafts`, local article cards, and `Open`; open an article -> detail view appears with locked Edit/Analytics/Comments/Delete controls; Request and Drafts tabs show honest deferred states
136. No new runtime step for `40.2`: this is the documented decision to stop the published-articles lane before subscribers, article-story, add-new-article, drafts, edit/publish/delete, comments, analytics, moderation, and content APIs (`DECISIONS.md` D038)
137. No runtime step for `41.1`: this is the documented route-triage decision after inspecting remaining blueprint routes; skip creator publishing, subscribers, article-story, subscription, ad, payment, media upload, and component/marketing routes, then resume product work at `/edit-your-name` (`DECISIONS.md` D039)
138. `flutter run` -> navigate to `manageProfile` -> tap `Edit` -> `editYourName` opens with `Edit your name`, `Enter a new name to continue`, and `Your name`; empty save shows `Name is required`; a valid value shows `Name draft prepared` and explicitly says no profile name was saved
139. No new runtime step for `42.2`: this is the documented decision to stop the edit-your-name lane before profile name persistence, account identity sync, verification, audit, conflict handling, and backend profile APIs (`DECISIONS.md` D041)
140. `flutter run` -> navigate to `manageProfile` -> tap `Edit website` in Basic -> `editYourWebsite` opens with `Edit your website`, `Add a website`, and `Your website`; invalid text shows `Enter a valid website`; a valid domain shows `Website draft prepared` and explicitly says no profile website was saved
141. No new runtime step for `43.2`: this is the documented decision to stop the edit-your-website lane before profile website persistence, verification, account sync, audit/security records, conflict handling, and backend profile APIs (`DECISIONS.md` D043)
142. `flutter run` -> navigate to `manageProfile` -> tap `Edit description` in About -> `addDescription` opens with `Add description`, a multiline `Description` field, and `Save`; empty/short copy shows inline errors; valid copy shows `Description draft prepared` and explicitly says no profile description was saved
143. No new runtime step for `44.2`: this is the documented decision to stop the add-description lane before profile-copy persistence, moderation/compliance review, public profile publishing, account sync, audit/security records, conflict handling, and backend profile APIs (`DECISIONS.md` D045)
144. No runtime step for `45.1`: this is the documented route-triage decision after inspecting the remaining Manage Profile blueprint routes; skip `/edit-your-email` because account/security email routes already own email verification/change behavior, skip `/add-time-and-day` because business-hours drafting is already covered by `selectedDates`, and resume product work at `/set-address` (`DECISIONS.md` D046)
145. `flutter run` -> navigate to `manageProfile` -> tap `Edit address` in Basic -> `setAddress` opens with `Set address`, `Your location`, and `Save`; empty/short address values show inline errors; valid address text shows `Address draft prepared` and explicitly says no profile address was saved
146. No new runtime step for `46.2`: this is the documented decision to stop the set-address lane before profile-address persistence, location/geocoding/map services, device-location permissions, verification, account sync, audit/security records, conflict handling, and backend profile APIs (`DECISIONS.md` D048)
147. No runtime step for `47.1`: this is the documented route-triage decision after inspecting the remaining blueprint tail; ads/payments/audience, podcast upload/recording, account verification/password/phone/email duplicates, feed/Q&A duplicates, schedule/reminder duplicates, and component/demo frames are skipped until backend/product contracts exist or are already covered (`DECISIONS.md` D049)
148. Historical 2026-06 `48.1` snapshot: 68 wired routes at that time. Later routes superseded that count; current inventory is 79 constants / 78 cases. Backend/product seams remain documented (`DECISIONS.md` D050)
149. No runtime step for `49.1`: this is the documented backend/product readiness handoff; deferred seams are grouped by contract in `DEFERRED_WORK.md` so backend work can replace local stores/repositories without rewriting completed frontend routes (`DECISIONS.md` D051)
150. Historical 2026-06 `50.1` snapshot: 68 wired routes at that time and `login` reserved. Later route additions superseded the count; route UX/accessibility review continues under APP-P1-021 (`DECISIONS.md` D052)

## Manual test (Phase 0 reference)

1. `flutter run`
2. Splash -> onboarding (~0.8s)

---

## Questions for product owner (BLOCKED tasks go here)

| ID | Question | Blocks |
|----|----------|--------|
| - | None open | - |

*(Auth backend, API URL, etc. go here when a task needs them - then `DECISIONS.md`.)*

---

## Session log (optional)

| Date | Task | Result |
|------|------|--------|
| 2026-05-15 | 0.5 | DONE - reliability hardening docs added: `ARCHITECTURE_RULES.md`, `TASK_TEMPLATE.md`; `flutter test` timed out after 5 minutes during docs-only baseline check |
| - | Phase 0 | DONE |
| 2026-05-15 | 1.1 | DONE - `CarenetColors` in `lib/core/tokens/` |
| 2026-05-15 | 1.2 | DONE - `CarenetButton` + legacy wrappers delegate |
| 2026-05-15 | 1.3 | DONE - `CarenetTextField`, semantic field colors, widget tests, focused analyze clean |
| 2026-05-15 | 1.4 | DONE - onboarding + sign-up phone/email refactored to shared button/text field components |
| 2026-05-15 | 2.1 | DONE - sign-up phone/email client-side validation + route to `finishSignUp` |
| 2026-05-15 | 2.2 | DONE - `finishSignUp` now validates required fields before routing; confirm password match enforced |
| 2026-05-15 | 2.3 | DONE - sign-up social auth rows now render explicit disabled state until backend/auth integration exists |
| 2026-05-15 | 2.4 | DONE - sign-up "Already have an account? Sign in" routes to sign-in phone/email entry screens |
| 2026-05-16 | 3.1 | DONE - sign-in phone/email validate locally and route to `dashboard` without backend auth |
| 2026-05-19 | 3.2 | DONE - password recovery flow wired: sign-in -> `enterEmail` -> `enterPassword` -> `signInEmail` |
| 2026-05-19 | 4.1 | DONE - dashboard bottom-nav placeholders replaced with named shell screens |
| 2026-05-19 | 4.2 | DONE - Home tab `Messages` and `Articles` placeholders replaced with real tab content |
| 2026-05-19 | 4.3 | DONE - dashboard Notifications icon fixed; Home Messages preview now hands off to `messages` route |
| 2026-05-19 | 5.1 | DONE - dashboard Notifications tab now uses the dedicated notifications feature screen directly |
| 2026-05-19 | 5.2 | DONE - messages list routes into chat; fake notifications bottom nav removed |
| 2026-05-19 | 5.3 | DONE - actionable notification cards now route only to real existing destinations; other cards stay read-only |
| 2026-05-19 | 5.4 | DONE - notification category tabs now use real filtering; Payment tab is explicitly disabled |
| 2026-05-19 | 5.5 | DONE - duplicate chat/message screen files consolidated into one canonical chat page; `message` route kept only as a compatibility alias |
| 2026-05-19 | 5.6 | DONE - appointments and readings notification cards now route to honest destination screens; remaining cards stay read-only |
| 2026-05-19 | 5.7 | DONE - article notifications now route to an articles destination shell; emergency and podcast remain read-only |
| 2026-05-19 | 5.8 | DONE - emergency notifications now route to an emergency destination shell; podcast remains read-only |
| 2026-05-19 | 5.9 | DONE - podcast notifications intentionally deferred to the later content phase; no shallow shell added in Phase 5 |
| 2026-05-19 | 6.1 | DONE - `readings` now routes to `manageReadings`; no-op actions in that slice were cleaned up or disabled honestly |
| 2026-05-19 | 6.2 | DONE - `Download Readings` now has an explicit deferred state; Phase 6 stays focused on add-reading/device onboarding before export |
| 2026-05-19 | 6.3 | DONE - the first guided readings lane is now wired: `manageReadings` -> `addDevice` -> `bloodSug` for Blood Sugar only |
| 2026-05-19 | 6.4 | DONE - `bloodSug` now has a real local entry form with validation, context selection, optional note, and saved-state summary |
| 2026-05-23 | 6.5 | DONE - saved `bloodSug` entries now flow back into the `readings` dashboard card and latest-entry summary |
| 2026-05-23 | 6.6 | DONE - `bloodSug` now keeps short local history and a simple trend summary based on saved readings |
| 2026-05-23 | 6.7 | DONE - blood sugar history rows can now be deleted and the local latest-entry/trend state stays consistent |
| 2026-05-23 | 7.1 | DONE - appointments now has a real frontend-ready slice with local upcoming/recent sections and a working `bookAppointment` handoff |
| 2026-05-23 | 7.2 | DONE - `bookAppointment` originally gained a local form with validation and a saved booking draft summary; local booking success was later removed in 52.35 |
| 2026-05-23 | 7.3 | DONE - appointment booking drafts now support local confirm/cancel behavior |
| 2026-05-23 | 8.1 | DONE - emergency now has a real frontend-ready slice with status/update content and a working `distressCall` form |
| 2026-05-23 | 8.2 | DONE - distress updates now support local dispatch/clear behavior as the explicit backend escalation seam |
| 2026-05-23 | 9.1 | DONE - articles now has a real local list/detail reader flow instead of a static shell |
| 2026-05-23 | 9.2 | DONE - articles now support local read/saved state on top of the reader flow |
| 2026-05-23 | 9.3 | DONE - article scope intentionally stops after local list/detail + saved/read state; next work moves to the next blueprint-backed route |
| 2026-05-23 | 10.1 | DONE - communities now has a real local circles/discover/join slice instead of a shell |
| 2026-05-27 | 10.2 | DONE - joined discovered communities now sync back into the main Circles view |
| 2026-05-27 | 10.3 | DONE - blueprint-backed local community profile route added from Circles |
| 2026-05-27 | 10.4 | DONE - blueprint-backed local create-community flow now creates owned communities and opens an owner profile handoff |
| 2026-05-27 | 10.5 | DONE - communities scope intentionally stops here before invitation acceptance and moderation workflows |
| 2026-05-27 | 11.1 | DONE - Post tab now hosts the first real local Q&A feed and ask flow |
| 2026-05-27 | 11.2 | DONE - Q&A now has a blueprint-backed local answer lane: requests -> tagged questions -> comment/answer |
| 2026-05-27 | 11.3 | DONE - Q&A scope intentionally stops before the mixed `q-a-post` composer/distribution lane |
| 2026-05-27 | 12.1 | DONE - drawer Profile now routes into a real local Account slice with delete/deactivate flow |
| 2026-05-27 | 12.2 | DONE - account now deepens into a real local Settings & Profile edit form with validation and local save |
| 2026-05-27 | 12.3 | DONE - account scope intentionally stops before public profile, scheduling, and auth-security lanes |
| 2026-05-27 | 13.1 | DONE - podcast notifications now route into a real local podcast list with watch state |
| 2026-05-27 | 13.2 | DONE - podcast scope intentionally stops before media playback/upload/comment/backend content workflows |
| 2026-05-27 | 14.1 | DONE - Search tab now has a real local consultant discovery slice with filters, profile sheet, and local request state |
| 2026-05-27 | 14.2 | DONE - search scope intentionally stops before live availability, payment, booking, and provider-profile workflows |
| 2026-05-27 | 15.1 | DONE - Health Record now has a real local readings summary route backed by the readings store |
| 2026-05-27 | 15.2 | DONE - health record scope intentionally stops before backend history/export/synced-vitals workflows |
| 2026-05-27 | 16.1 | DONE - Saved Articles now has a registered local route with empty/list/detail/remove behavior backed by the shared article store |
| 2026-05-30 | 16.2 | DONE - saved/content-library scope intentionally stops before creator publishing, subscribers, article-story, account sync, analytics, comments, and content APIs |
| 2026-05-30 | 17.1 | DONE - Case Studies now has a registered local route with list/filter/detail/read-state behavior backed by a local content store |
| 2026-05-30 | 17.2 | DONE - case studies scope intentionally stops before content APIs, verified review, author/publication records, comments, sharing, account sync, and moderation |
| 2026-05-30 | 18.1 | DONE - Public Profile now has a registered local route with read-only profile content, real message/schedule handoffs, and disabled deferred creator/media/share actions |
| 2026-05-30 | 18.2 | DONE - public profile scope intentionally stops before profile APIs, creator portfolio, media, sharing, provider scheduling, reviews, verified identity, and subscription/upgrade dependencies |
| 2026-05-30 | 19.1 | DONE - Owner Circle Profile now has a registered local route with owner content and locked/deferred owner settings actions |
| 2026-05-30 | 19.2 | DONE - owner-circle scope intentionally stops before permissions, invites, moderation, editing, sharing, reporting, exiting, and destructive community APIs |
| 2026-05-30 | 20.1 | DONE - Manage Profile now has a registered local route with profile-management sections, real settings/messages handoffs, and deferred backend-dependent controls |
| 2026-05-30 | 20.2 | DONE - manage-profile scope intentionally stops before profile update APIs, schedule persistence, events, ads/payment review, media, sharing, member management, group persistence, and creator verification |
| 2026-06-03 | 21.1 | DONE - Manage Portfolio now has a registered local route with Page/Circles tabs, local portfolio content behind a local store, real settings/messages handoffs, and deferred creator/media/payment controls |
| 2026-06-03 | 21.2 | DONE - manage-portfolio scope intentionally stops before article publishing, podcast upload/recording, media processing, creator portfolio APIs, ads/payment/subscription flows, moderation, analytics, and sharing |
| 2026-06-03 | 22.1 | DONE - Change Authentication now has a registered local two-step verification route from Account with locked/deferred PIN, disable, and help actions |
| 2026-06-03 | 22.2 | DONE - change-authentication scope intentionally stops before PIN creation, disable-2FA, password re-auth, secure storage, device/session checks, audit logs, phone/email verification, and security help copy |
| 2026-06-03 | 23.1 | DONE - Add Phone Number now has a registered local phone-entry draft route from Account with validation and a ready-for-SMS-verification summary that does not fake OTP delivery or account save |
| 2026-06-03 | 23.2 | DONE - add-phone-number scope intentionally stops before OTP/SMS delivery, code verification, phone uniqueness, password re-auth, rate limiting, auth-session updates, recovery rules, and account persistence |
| 2026-06-03 | 24.1 | DONE - Password now has a registered local security information route from Account with locked/deferred Edit password action |
| 2026-06-03 | 24.2 | DONE - password scope intentionally stops before password editing, current-password verification, password policy, code confirmation, session invalidation, recovery/security notifications, and account persistence |
| 2026-06-03 | 25.1 | DONE - Add Email now has a registered local email-entry draft route from Account with validation and a ready-for-email-verification summary that does not fake verification or account save |
| 2026-06-03 | 25.2 | DONE - add-email scope intentionally stops before verification email delivery, code confirmation, email uniqueness, password re-auth, rate limiting, auth-session updates, recovery/security notifications, and account persistence |
| 2026-06-03 | 26.1 | DONE - Change Email now has a registered local change-email draft route from Add Email with validation and a ready-for-code-verification summary that does not fake code delivery or account save |
| 2026-06-03 | 26.2 | DONE - change-email scope intentionally stops before verification-code delivery, code confirmation, email uniqueness, password re-auth, rate limiting, auth-session updates, recovery/security notifications, and account persistence |
| 2026-06-03 | 27.1 | DONE - Edit Email now has a registered local current-email management route from Add Email with verified status, change-email handoff, and locked remove-email action |
| 2026-06-03 | 27.2 | DONE - edit-email scope intentionally stops before email removal, password re-auth, recovery rules, auth-session updates, audit/security notifications, and account persistence |
| 2026-06-03 | 28.1 | DONE - Enter Password To Save now has a registered local password-entry route from Edit Email with validation and a ready-for-backend-reauthentication summary that does not fake verification or account save |
| 2026-06-03 | 28.2 | DONE - enter-password-to-save scope intentionally stops before real password verification, session/device checks, rate limiting, audit/security notifications, account mutation unlocks, and account persistence |
| 2026-06-03 | 29.1 | DONE - Confirm Phone Number now has a registered local phone confirmation route from Add Phone Number with validation and a ready-for-backend-OTP-verification summary that does not fake OTP delivery or account save |
| 2026-06-03 | 29.2 | DONE - confirm-phone-number scope intentionally stops before OTP/SMS delivery, code confirmation, phone uniqueness, session updates, rate limiting, audit/security notifications, and account persistence |
| 2026-06-03 | 30.1 | DONE - Turn On Authentication now has a registered local review route from Change Authentication with two-step verification copy and disabled backend-gated Turn on action |
| 2026-06-03 | 30.2 | DONE - turn-on-authentication scope intentionally stops before PIN creation, secure PIN storage, session/device checks, audit/security notifications, recovery rules, and account persistence |
| 2026-06-03 | 31.1 | DONE - Create PIN now has a registered local PIN-format route from Turn On Authentication with validation and a ready-for-secure-backend-storage summary that does not save PIN or enable 2FA |
| 2026-06-03 | 31.2 | DONE - create-pin scope intentionally stops before PIN confirmation, secure PIN storage, session/device checks, audit/security notifications, account persistence, and recovery rules |
| 2026-06-08 | 32.1 | DONE - Confirm PIN Save now has a registered local confirmation route from Create PIN with validation, route-local match checking, and no secure-storage/session mutation |
| 2026-06-08 | 32.2 | DONE - confirm-pin-save scope intentionally stops before secure PIN storage, session/device checks, audit/security notifications, recovery rules, account persistence, and enabling two-step verification |
| 2026-06-08 | 33.1 | DONE - Reminder now has a registered selectable-calendar route from Notifications with a date-specific empty state and no fake reminder persistence/delivery |
| 2026-06-08 | 33.2 | DONE - reminder scope intentionally stops before reminder records, persistence/API ownership, recurrence/timezone rules, notification delivery, permissions, edit/delete behavior, and failure states |
| 2026-06-08 | 34.1 | DONE - Schedules now has a registered drawer route with selectable calendar and expandable blueprint-backed read-only task-reminder details |
| 2026-06-08 | 34.2 | DONE - schedules scope intentionally stops before schedule CRUD, recurrence/timezone calculations, countdowns, persistence, sharing, reminder delivery, permissions, and failure states |
| 2026-06-08 | 35.1 | DONE - Selected Dates now has a registered Manage Profile business-hours route with date/all-day/time-range draft validation and no fake persistence |
| 2026-06-08 | 35.2 | DONE - selected-dates scope intentionally stops before profile-hours persistence, timezone/overlap rules, multiple hour sets, upgrades, server conflicts, and availability APIs |
| 2026-06-08 | 36.1 | DONE - community-invitations-discover tabs added to the existing Discover route with request acceptance feeding joined-community state |
| 2026-06-08 | 36.2 | DONE - community invitations scope intentionally stops before invitation delivery, approval/rejection, drafts persistence, permissions, moderation, and backend membership sync |
| 2026-06-08 | 37.1 | DONE - Find Mentor now has a registered drawer Providers route with local mentor cards and a real handoff to the booking form |
| 2026-06-08 | 37.2 | DONE - find-mentor scope intentionally stops before live availability, provider/profile APIs, reviews, pricing/payment, booking confirmation, calendar sync, and cancellation policy |
| 2026-06-08 | 38.1 | DONE - Specialist Details now has a registered route from Find Mentor with local provider info, day/time selection, and booking-form handoff |
| 2026-06-08 | 38.2 | DONE - specialist-details scope intentionally stops before live availability, reviews, pricing/payment enforcement, provider APIs, confirmed booking slots, calendar sync, and cancellation/error states |
| 2026-06-08 | 39.1 | DONE - remaining routes after specialist-details triaged; component/demo/grid/marketing routes skipped and `/published-articles` selected as the next product feature |
| 2026-06-08 | 40.1 | DONE - Published Articles route added from Manage Portfolio with local article list/detail review and locked creator controls |
| 2026-06-08 | 40.2 | DONE - published-articles scope intentionally stops before subscribers, article-story, add-new-article, drafts, analytics, comments, moderation, and creator content APIs |
| 2026-06-08 | 41.1 | DONE - remaining routes after the creator/content cluster triaged; backend-heavy creator/payment/media routes skipped and `/edit-your-name` selected next |
| 2026-06-08 | 42.1 | DONE - Edit Your Name route added from Manage Profile with local validation and draft-only no-persistence summary |
| 2026-06-08 | 42.2 | DONE - edit-your-name scope intentionally stops before profile persistence, account sync, verification, audit, conflict handling, and backend profile APIs |
| 2026-06-08 | 43.1 | DONE - Edit Your Website route added from Manage Profile Basic with local URL validation and draft-only no-persistence summary |
| 2026-06-08 | 43.2 | DONE - edit-your-website scope intentionally stops before profile persistence, verification, account sync, audit, conflict handling, and backend profile APIs |
| 2026-06-08 | 44.1 | DONE - Add Description route added from Manage Profile About with reusable multiline input, local validation, and draft-only no-persistence summary |
| 2026-06-09 | 44.2 | DONE - add-description scope intentionally stops before profile-copy persistence, moderation/compliance review, public profile publishing, account sync, audit, conflict handling, and backend profile APIs |
| 2026-06-09 | 45.1 | DONE - remaining Manage Profile routes triaged; account/email and scheduling duplicates skipped, `/set-address` selected as the next honest local profile-address draft |
| 2026-06-09 | 46.1 | DONE - Set Address route added from Manage Profile Basic with local address validation and draft-only no-persistence summary |
| 2026-06-09 | 46.2 | DONE - set-address scope intentionally stops before profile-address persistence, location/geocoding/maps, device-location permissions, verification, account sync, audit, conflict handling, and backend profile APIs |
| 2026-06-09 | 47.1 | DONE - remaining blueprint tail triaged; no new honest route implementation selected, frontend coverage audit queued next |
| 2026-06-09 | 48.1 | DONE - frontend coverage audit found no remaining honest frontend-only route gaps; backend/product readiness handoff queued next |
| 2026-06-09 | 49.1 | DONE - backend/product readiness handoff grouped deferred seams by contract and replacement path |
| 2026-06-09 | 50.1 | DONE - final frontend handoff review completed; route coverage is ready for backend/product contract selection |
| 2026-06-09 | 51.1 | DONE - first backend/product contract group selected: auth/session/account persistence |
| 2026-07-13 | 51.2 | DONE - auth/session/account backend contract defined before implementation; next work is infrastructure boundary only |
| 2026-07-13 | 52.1 | DONE - auth/session/account infrastructure boundary added with config, safe API client, session store, models, repositories, and focused tests; screens are not wired yet |
| 2026-07-13 | 52.2 | DONE - email sign-in now uses the auth repository boundary after local validation, with safe loading/error states and no broad auth wiring |
| 2026-07-13 | 52.3 | DONE - email sign-up completion now uses the auth repository boundary after local validation, with safe loading/error states and no broad auth wiring |
| 2026-07-13 | 52.4 | DONE - splash now restores stored sessions through the auth repository and routes usable sessions to dashboard, otherwise onboarding |
| 2026-07-13 | 52.5 | DONE - Account logout now clears the repository session and returns to onboarding while destructive account actions remain deferred |
| 2026-07-13 | 52.6 | DONE - password reset request now uses the auth repository, while final reset confirmation remains blocked until secure token/deep-link handling exists |
| 2026-07-13 | 52.7 | DONE - Account can read backend current-account display fields while local profile/security mutations remain deferred |
| 2026-07-13 | 52.8 | DONE - current-email verification request now uses the account repository, while final verification confirmation remains blocked until secure token/deep-link/code handling exists |
| 2026-07-13 | 52.9 | DONE - auth/session/account regression pass proved the integrated frontend boundary across sign-in, sign-up, restore, logout, password reset request, current account read, and email verification request |
| 2026-07-13 | 52.10 | DONE - next backend-integration lane selected: restore missing workflow guardrail docs before more runtime wiring |
| 2026-07-14 | 52.11 | DONE - missing workflow guardrail docs restored: `WORKING_AGREEMENT.md`, `TASK_TEMPLATE.md`, and `DEFINITION_OF_DONE.md` |
| 2026-07-14 | 52.12 | DONE - next integration lane selected: create a frontend/backend checkpoint before more runtime wiring |
| 2026-07-14 | 52.13 | DONE - frontend/backend integration checkpoint created with completed auth wiring, blocked items, and contract questions |
| 2026-07-14 | 52.14 | DONE - next runtime target selected: define password reset and email verification deep-link/code contract |
| 2026-07-14 | 52.15 | DONE - password reset and email verification token-confirm contract defined from backend bridge docs before runtime wiring |
| 2026-07-14 | 52.16 | DONE - reset and email verification token-confirm routes wired from the confirmed backend contract; production app-link setup remains deferred |
| 2026-07-14 | 52.17 | DONE - completed backend surface wiring map added; next lane selected as auth/account staging smoke and remaining-backend checkpoint before broader profile/verification/availability/appointment wiring |
| 2026-07-14 | 52.18 | DONE - auth/account staging checkpoint recorded developer-private proxy health/readiness evidence; Google and verification upload stay deferred; next lane is profile/public professional contract |
| 2026-07-14 | 52.19 | DONE - placeholder Android/iOS app identifiers replaced with `com.carenet.app` as the Google OAuth foundation; next lane is Google setup prerequisites |
| 2026-07-14 | 52.20 | DONE - Google OAuth prerequisites collected for `com.carenet.app`; debug SHA fingerprints recorded; next lane is staging OAuth client/config setup |
| 2026-07-14 | 52.21 | DONE - backend staging Google readiness enabled through Secret Manager/Cloud Run; `/health/ready` now reports `googleAuth: ok`; next lane is Flutter Google provider wiring |
| 2026-07-14 | 52.22 | DONE - Flutter Google provider wiring added for configured sign-in phone/email rows; backend staging now trusts the Web OAuth client ID; next lane is profile/public professional contract definition |
| 2026-07-14 | 52.23 | DONE - profile/public professional contract defined; next lane is a repository boundary without screen wiring |
| 2026-07-14 | 52.24 | DONE - profile repository/API boundary added with focused tests; next lane is professional self profile read wiring to Manage Profile |
| 2026-07-14 | 52.25 | DONE - Manage Profile now reads professional self profile through `ProfileRepository.professionalMe`, with safe loading/error/empty states and only allowed field replacement |
| 2026-07-14 | 52.26 | DONE - first safe profile mutation path selected: existing professional bio update from `addDescription` only, preserving backend-required profile fields |
| 2026-07-14 | 52.27 | DONE - Add Description now updates existing professional profile bio only, preserving required profile fields and refusing partial profile creation |
| 2026-07-14 | 52.28 | DONE - next profile/public-professional runtime lane selected: public verified professional listing into Search only |
| 2026-07-14 | 52.29 | DONE - Search now reads public verified professionals without local fallback, exposes real errors/empty states, and keeps booking/detail expansion deferred |
| 2026-07-14 | 52.30 | DONE - next backend-integration lane selected: scheduling availability and appointment contract definition before runtime wiring |
| 2026-07-14 | 52.31 | DONE - scheduling/availability/appointment frontend contract defined; next slice is repository boundary only |
| 2026-07-14 | 52.32 | DONE - scheduling repository boundary added for availability and appointment routes without UI wiring |
| 2026-07-14 | 52.33 | DONE - Search profile sheet now reads public availability without local slot fallback while booking remains deferred |
| 2026-07-14 | 52.34 | DONE - appointment request UI path selected: remove local booking success before real request wiring |
| 2026-07-14 | 52.35 | DONE - `bookAppointment` local confirmation removed; route now shows backend-required request details only |
| 2026-07-14 | 52.36 | DONE - concrete appointment request UX selected: Search availability sheet first, helper/test slice before runtime request |
| 2026-07-15 | 52.56 | DONE - Appointments now wires constrained patient/professional reschedule through generated public availability options; next slice is reschedule regression |
| 2026-07-15 | 52.57 | DONE - appointment reschedule regression strengthened terminal/empty-option proof and documented the remaining scheduling checkpoint decision |
| 2026-07-15 | 52.58 | DONE - scheduling feature expansion paused; next slice is a staging smoke checkpoint for the existing scheduling core |
| 2026-07-15 | 52.59 | DONE - scheduling staging smoke proved backend readiness, staging-configured APK build, protected route guards, and documented missing staging data blockers |
| 2026-07-15 | 52.60 | DONE - ad hoc Flutter-created scheduling staging data rejected; full scheduling smoke remains blocked on deliberate backend/staging test data setup, and the next slice will choose the next backend-completed Flutter surface |
| 2026-07-15 | 52.61 | DONE - patient self profile selected as the next backend-completed Flutter surface, with a required Settings/Profile mapping decision before runtime wiring |
| 2026-07-15 | 52.62 | DONE - Settings/Profile patient mapping defined as read-first: backend `name`, `age`, and `location` only; username, email, bio, auth/security, verification, scheduling, and destructive account actions remain separate |
| 2026-07-15 | 52.63 | DONE - Settings/Profile now reads patient profile through `ProfileRepository.patientMe`, displays backend name/age/location read-only, preserves local save, and does not call `updatePatientMe` |
| 2026-07-15 | 52.64 | DONE - patient profile read regression passed for success, empty-profile, safe failure, local save preservation, and no `updatePatientMe` mutation |
| 2026-07-15 | 52.65 | DONE - constrained patient profile update boundary selected: next runtime slice may update combined first/last name only, while username/email/bio/security/verification/scheduling data stay out of `/patients/me` |
| 2026-07-15 | 52.66 | DONE - Settings/Profile now updates backend patient profile name only, preserves local username/email/bio behavior, and blocks false success on backend name-save failure |
| 2026-07-15 | 52.67 | DONE - patient profile name update regression passed for name-only payload, safe failure/no false success, local-field preservation, and deferred-work accuracy |
| 2026-07-15 | 52.68 | DONE - selected Specialist Details public professional/availability wiring as the next narrow backend-completed Flutter surface while keeping verification/admin/staging/payments/reviews/calls/calendar out of scope |
| 2026-07-15 | 52.69 | DONE - Specialist Details can now render backend public professional detail, public availability, generated request options, and backend appointment request results without inventing a detail endpoint or falling back to local slots in the backend path |
| 2026-07-15 | 52.70 | DONE - Specialist Details public availability regression passed for backend id resolution, no local slot fallback, request payload/failure behavior, Search handoff, dashboard compatibility, and deferred-work accuracy |
| 2026-07-15 | 52.71 | DONE - selected Find Mentor public professional replacement as the next narrow surface while keeping verification/admin/staging/payments/reviews/calls/calendar out of scope |
| 2026-07-15 | 52.72 | DONE - Find Mentor now reads backend public professionals where available, routes backend ids to Specialist Details, and avoids local fallback/direct fake booking in the backend path |
| 2026-07-15 | 52.73 | DONE - Find Mentor public professionals regression passed for loading, empty, success, category filter, backend id handoff, safe failure, no local slot fallback, dashboard compatibility, and Specialist Details compatibility |
| 2026-07-15 | 52.74 | DONE - selected professional verification upload/list as the next backend-completed Flutter lane, with a required boundary decision before runtime upload/list wiring |
| 2026-07-15 | 52.75 | DONE - professional verification upload/list boundary accepted: Manage Profile entry, owner list/status plus controlled upload flow, private-document rules, and repository-boundary next |
| 2026-07-15 | 52.76 | DONE - professional verification repository/API boundary added with safe document entities, upload-init, internal signed PUT, upload-complete, bearer auth, safe error mapping, and focused tests |
| 2026-07-15 | 52.77 | DONE - Manage Profile now opens a backend-backed professional verification documents shell with safe list/status, empty/error states, and upload locked for file-picker boundary decision |
| 2026-07-15 | 52.78 | DONE - professional verification upload UI boundary selected a PDF-capable file picker path for the next runtime upload slice instead of using image-only picking |
| 2026-07-15 | 52.79 | DONE - professional verification upload flow wired with file picker, document type selection, PDF/JPEG/PNG validation, 10 MB guard, safe upload states, repository call, and list reload |
| 2026-07-15 | 52.80 | DONE - professional verification upload regression passed for list states, upload success/reload, cancellation, invalid type, size guard, safe failure, and private-data non-exposure |
| 2026-07-15 | 52.81 | DONE - selected professional basic profile field editing as the next backend-completed Flutter surface, with a required boundary decision before runtime name/category/specialty wiring |
| 2026-07-15 | 52.82 | DONE - accepted display-name-only professional profile edit boundary for `editYourName`, preserving existing category/specialty/bio and deferring profile creation plus broader profile fields |
| 2026-07-15 | 52.83 | DONE - `editYourName` now updates backend professional displayName only, preserves existing category/specialty/bio, blocks empty-profile creation, and keeps broader profile fields deferred |
| 2026-07-15 | 52.84 | DONE - professional display-name update regression passed for backend prefill, display-name-only save, category/specialty/bio preservation, empty-profile blocking, validation, safe failure, and deferred-work accuracy |
| 2026-07-15 | 52.85 | DONE - selected professional category/specialty editing as the next backend-completed Flutter surface, with a required boundary decision before runtime wiring |
| 2026-07-15 | 52.86 | DONE - accepted professional category/specialty edit boundary: new constrained edit surface, required category, optional specialty, preserve displayName/bio, and defer profile creation plus broader modules |
| 2026-07-15 | 52.87 | DONE - Manage Profile now opens a constrained category/specialty edit route that reads the existing professional profile, preserves displayName/bio, clears specialty as null, blocks empty-profile creation, and keeps broader fields deferred |
| 2026-07-15 | 52.88 | DONE - professional category/specialty update regression passed for entry separation, backend prefill, required category, displayName/bio preservation, specialty clearing as null, empty-profile blocking, safe backend failure, and deferred-work accuracy |
| 2026-07-15 | 52.89 | DONE - selected protected Google account linking as the next backend-completed Flutter surface, with a required UI boundary decision before runtime wiring |
| 2026-07-15 | 52.90 | DONE - accepted Google account linking UI boundary: Account placement, configured provider gate, `AuthRepository.googleLink`, safe states, backend-owned account/session data, and explicit deferrals |
| 2026-07-17 | APP-55 | DONE - role-based onboarding/auth boundary accepted from the PRD: patient and professional sign-up must branch before Google sign-up expansion; professional public listing requires profile, credential upload, and manual verification |
| 2026-07-17 | APP-56 | DONE - role-registration backend contract accepted: email/password and first-time Google-created accounts require explicit patient/professional role selection before runtime onboarding expansion |
| 2026-07-17 | APP-57 | DONE - role-selection onboarding wired before email/password account creation; selected patient/professional role now controls backend registration role |

---

## Rules (short)

1. One task per session.
2. Functionality + interactions before pixel-perfect UI.
3. Ask user if not in `DECISIONS.md` - do not guess.
4. See `DEFINITION_OF_DONE.md` before marking DONE.
5. Use `TASK_TEMPLATE.md` for task scope before coding.
6. Update `DOC_SYNC.md` (NEXT task + last completed).
