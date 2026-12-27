# GHKit API coverage

Tracks every GitHub REST endpoint, plus the GraphQL-only features GHKit wraps. Generated from GitHub's [OpenAPI description](https://github.com/github/rest-api-description) (version 1.1.4) on 2026-12-27 by `Scripts/generate_todo.py`.

**Legend:** ✅ done · 🚧 in progress · ⬜ to do · — nothing left to do · ~~struck~~ deprecated by GitHub

**REST progress:** 674 of 1307 endpoints (51%); 674 of the 1269 GitHub hasn't deprecated (53%)

## Milestones

| Milestone | Scope | Status |
|---|---|---|
| M1 | Authentication & Projects | ✅ Done |
| M2 | Core resources: users, organizations, teams, repositories | ✅ Done |
| M3 | Collaboration: issues, pull requests, search, activity | 🚧 In progress |
| M4 | Automation: Actions, checks, packages, app webhooks | 🚧 In progress |
| M5 | Security: code scanning, secret scanning, Dependabot | ⬜ Planned |
| M6 | Platform & admin: Copilot, Codespaces, billing, migrations | ⬜ Planned |

### Milestone 1: Authentication & Projects ✅

**Authentication**
- [x] Personal access tokens, fine-grained and classic (`TokenAuthenticator`, `GitHubClient(token:)`)
- [x] OAuth device flow, with interval and `slow_down` handling (`DeviceFlow`)
- [x] OAuth web flow with PKCE and state checking (`OAuthWebFlow`), plus `ASWebAuthenticationSession` support in GHKitUI
- [x] Expiring user tokens, refreshed automatically with one shared refresh (`OAuthAuthenticator`)
- [x] GitHub App JWTs, RS256 signed with PKCS#1 or PKCS#8 keys (`GitHubAppAuthenticator`)
- [x] Installation tokens, minted and cached (`InstallationAuthenticator`)
- [x] OAuth app token check, reset, revoke, and grant deletion (`OAuthApplicationAPI`, Basic auth)
- [x] Credential storage in the Keychain or in memory (`KeychainCredentialStore`, `InMemoryCredentialStore`)
- [x] Token scope and expiry reporting (`verifyAuthentication()`)
- [x] SwiftUI: `GitHubSession` (`@Observable`), `GitHubSignInView`, `DeviceCodeView`, `\.gitHubClient` environment value
- [ ] Scoped user tokens for GitHub Apps (`POST /applications/{client_id}/token/scoped`), moved to M4

**Projects (v2), for organizations and users**
- [x] List, get, filter projects
- [x] Fields: list, get, find by name, add (text, number, date, single select, iteration, issue field)
- [x] Items: list (with filters and field values), get, add issue or PR (by ID or by repo and number), add draft, update field values, delete
- [x] Views: create; list items in a view
- [x] GraphQL-backed: create, update, close, reopen, delete, copy, template on and off
- [x] GraphQL-backed: link to and unlink from repositories and teams; collaborators
- [x] GraphQL-backed: status updates (list, create, update, delete)
- [x] GraphQL-backed: archive, unarchive, reorder items; convert draft to issue; edit drafts
- [x] GraphQL-backed: rename fields, replace options or iterations, delete fields
- [ ] Project workflows (GraphQL `deleteProjectV2Workflow`, read-only workflow queries)
- [ ] View updates and deletion (not in the REST or GraphQL APIs yet)

Classic Projects (v1) aren't covered: GitHub removed them from the REST API.

## Categories

Totals leave out endpoints GitHub deprecated and ones deferred to another milestone.

| Category | Milestone | Done | Total | Not counted | Status |
|---|---|---:|---:|---:|---|
| [projects](#projects) | M1 | 26 | 26 |  | ✅ |
| [rate-limit](#rate-limit) | M1 | 1 | 1 |  | ✅ |
| [codes-of-conduct](#codes-of-conduct) | M2 | 2 | 2 |  | ✅ |
| [emojis](#emojis) | M2 | 1 | 1 |  | ✅ |
| [git](#git) | M2 | 13 | 13 |  | ✅ |
| [gitignore](#gitignore) | M2 | 2 | 2 |  | ✅ |
| [licenses](#licenses) | M2 | 3 | 3 |  | ✅ |
| [markdown](#markdown) | M2 | 2 | 2 |  | ✅ |
| [meta](#meta) | M2 | 5 | 5 |  | ✅ |
| [orgs](#orgs) | M2 | 99 | 99 | 17 | ✅ |
| [repos](#repos) | M2 | 202 | 202 | 2 | ✅ |
| [teams](#teams) | M2 | 16 | 16 | 16 | ✅ |
| [users](#users) | M2 | 50 | 50 | 5 | ✅ |
| [activity](#activity) | M3 | 34 | 34 |  | ✅ |
| [gists](#gists) | M3 | 20 | 20 |  | ✅ |
| [issues](#issues) | M3 | 66 | 66 |  | ✅ |
| [pulls](#pulls) | M3 | 35 | 41 |  | 🚧 |
| [reactions](#reactions) | M3 | 15 | 15 |  | ✅ |
| [search](#search) | M3 | 7 | 7 |  | ✅ |
| [actions](#actions) | M4 | 46 | 200 |  | 🚧 |
| [agent-automations](#agent-automations) | M4 | 0 | 20 |  | ⬜ |
| [agent-merge](#agent-merge) | M4 | 0 | 3 |  | ⬜ |
| [agent-tasks](#agent-tasks) | M4 | 0 | 5 |  | ⬜ |
| [agents](#agents) | M4 | 0 | 30 |  | ⬜ |
| [apps](#apps) | M1 (auth) · M4 (rest) | 17 | 37 |  | 🚧 |
| [checks](#checks) | M4 | 12 | 12 |  | ✅ |
| [hosted-compute](#hosted-compute) | M4 | 0 | 6 |  | ⬜ |
| [oidc](#oidc) | M4 | 0 | 8 |  | ⬜ |
| [packages](#packages) | M4 | 0 | 27 |  | ⬜ |
| [private-registries](#private-registries) | M4 | 0 | 6 |  | ⬜ |
| [campaigns](#campaigns) | M5 | 0 | 5 |  | ⬜ |
| [code-quality](#code-quality) | M5 | 0 | 4 |  | ⬜ |
| [code-scanning](#code-scanning) | M5 | 0 | 26 |  | ⬜ |
| [code-security](#code-security) | M5 | 0 | 20 |  | ⬜ |
| [credentials](#credentials) | M5 | 0 | 1 |  | ⬜ |
| [dependabot](#dependabot) | M5 | 0 | 30 |  | ⬜ |
| [dependency-graph](#dependency-graph) | M5 | 0 | 4 | 1 | ⬜ |
| [secret-scanning](#secret-scanning) | M5 | 0 | 23 |  | ⬜ |
| [security-advisories](#security-advisories) | M5 | 0 | 14 |  | ⬜ |
| [billing](#billing) | M6 | 0 | 13 |  | ⬜ |
| [classroom](#classroom) | M6 | 0 | 0 | 6 | — |
| [codespaces](#codespaces) | M6 | 0 | 45 | 3 | ⬜ |
| [copilot](#copilot) | M6 | 0 | 47 |  | ⬜ |
| [copilot-spaces](#copilot-spaces) | M6 | 0 | 28 |  | ⬜ |
| [interactions](#interactions) | M6 | 0 | 16 |  | ⬜ |
| [migrations](#migrations) | M6 | 0 | 14 | 8 | ⬜ |

## GraphQL-only features

GitHub offers these only through GraphQL. GHKit wraps them behind the same `ProjectsAPI` methods.

| Mutation | Status | Swift API |
|---|---|---|
| `createProjectV2` | ✅ | `create(title:repositoryNodeID:teamNodeID:)` |
| `updateProjectV2` | ✅ | `update(_:title:shortDescription:readme:isPublic:)`, `close(_:)`, `reopen(_:)` |
| `deleteProjectV2` | ✅ | `delete(_:)` |
| `copyProjectV2` | ✅ | `copy(_:title:to:includeDraftIssues:)` |
| `markProjectV2AsTemplate` / `unmarkProjectV2AsTemplate` | ✅ | `markAsTemplate(_:)`, `unmarkAsTemplate(_:)` |
| `linkProjectV2ToRepository` / `unlinkProjectV2FromRepository` | ✅ | `link(_:toRepository:)`, `unlink(_:fromRepository:)` |
| `linkProjectV2ToTeam` / `unlinkProjectV2FromTeam` | ✅ | `link(_:toTeam:)`, `unlink(_:fromTeam:)` |
| `updateProjectV2Collaborators` | ✅ | `updateCollaborators(of:_:)` |
| `createProjectV2StatusUpdate` / `update…` / `delete…` | ✅ | `createStatusUpdate(in:…)`, `updateStatusUpdate(_:…)`, `deleteStatusUpdate(_:)` |
| `ProjectV2.statusUpdates` (query) | ✅ | `statusUpdates(of:limit:)` |
| `archiveProjectV2Item` / `unarchiveProjectV2Item` | ✅ | `archive(_:in:)`, `unarchive(_:in:)` |
| `updateProjectV2ItemPosition` | ✅ | `move(_:after:in:)` |
| `convertProjectV2DraftIssueItemToIssue` | ✅ | `convertDraftToIssue(_:in:repositoryNodeID:)` |
| `updateProjectV2DraftIssue` | ✅ | `updateDraftIssue(_:title:body:assigneeNodeIDs:)` |
| `updateProjectV2Field` / `deleteProjectV2Field` | ✅ | `updateField(_:name:options:iterations:)`, `deleteField(_:)` |
| `deleteProjectV2Workflow` | ⬜ | |
| Any other query or mutation | ✅ | `github.graphQL(_:variables:as:)` |

## OAuth endpoints (github.com, outside the REST API)

| Endpoint | Status | Swift API |
|---|---|---|
| `GET /login/oauth/authorize` | ✅ | `OAuthWebFlow.makeAuthorizationRequest(login:allowSignup:)` |
| `POST /login/oauth/access_token` (code) | ✅ | `OAuthWebFlow.exchange(callbackURL:for:)`, `exchange(code:codeVerifier:)` |
| `POST /login/oauth/access_token` (refresh) | ✅ | `OAuthAuthenticator.refresh()`, `OAuthWebFlow.refresh(_:)` |
| `POST /login/device/code` | ✅ | `DeviceFlow.start()` |
| `POST /login/oauth/access_token` (device) | ✅ | `DeviceFlow.waitForAuthorization(_:)` |

## Library features

- [x] `async`/`await` everywhere, with typed throws (`throws(GitHubError)`)
- [x] `Sendable` value-type client; decoding runs off the caller's actor (`@concurrent`)
- [x] Lazy `AsyncSequence` pagination following `Link` headers (page and cursor styles), plus manual `page(_:at:)`
- [x] Rate limit parsing; automatic retry for secondary limits and server errors (`RetryPolicy`)
- [x] One automatic credential refresh and retry after a `401`
- [x] GitHub Enterprise Server and GHE.com data residency (`GitHubServer`)
- [x] Escape hatches: `GitHubRequest` for any REST endpoint, `graphQL(_:variables:as:)` for any query
- [x] Response hook for logging and rate-limit UI (`GitHubConfiguration.onResponse`)
- [ ] Conditional requests with ETag caching (`304 Not Modified` is already surfaced as `.notModified`)
- [ ] Webhook signature verification and payload models
- [ ] Typed GraphQL schema coverage beyond Projects
- [ ] Linux support (needs a swift-crypto fallback for PKCE and JWT signing)
- [ ] DocC catalog and a sample SwiftUI app

## REST endpoints

### projects

26/26 done · milestone M1

- [x] ✅ `GET /orgs/{org}/projectsV2` — List projects for organization → `projects(.organization(_)).list(matching:perPage:)`
- [x] ✅ `GET /orgs/{org}/projectsV2/{project_number}` — Get project for organization → `projects(.organization(_)).project(_:)`
- [x] ✅ `POST /orgs/{org}/projectsV2/{project_number}/drafts` — Create draft item for organization owned project → `addDraftIssue(title:body:to:)`
- [x] ✅ `GET /orgs/{org}/projectsV2/{project_number}/fields` — List project fields for organization → `fields(of:)`, `field(named:of:)`
- [x] ✅ `POST /orgs/{org}/projectsV2/{project_number}/fields` — Add a field to an organization-owned project. → `addField(_:to:)`
- [x] ✅ `GET /orgs/{org}/projectsV2/{project_number}/fields/{field_id}` — Get project field for organization → `field(_:of:)`
- [x] ✅ `GET /orgs/{org}/projectsV2/{project_number}/items` — List items for an organization owned project → `items(of:matching:fields:perPage:)`
- [x] ✅ `POST /orgs/{org}/projectsV2/{project_number}/items` — Add item to organization owned project → `addItem(_:to:)`
- [x] ✅ `GET /orgs/{org}/projectsV2/{project_number}/items/{item_id}` — Get an item for an organization owned project → `item(_:of:fields:)`
- [x] ✅ `PATCH /orgs/{org}/projectsV2/{project_number}/items/{item_id}` — Update project item for organization → `updateItem(_:in:_:)`
- [x] ✅ `DELETE /orgs/{org}/projectsV2/{project_number}/items/{item_id}` — Delete project item for organization → `deleteItem(_:from:)`
- [x] ✅ `POST /orgs/{org}/projectsV2/{project_number}/views` — Create a view for an organization-owned project → `createView(_:in:)`
- [x] ✅ `GET /orgs/{org}/projectsV2/{project_number}/views/{view_number}/items` — List items for an organization project view → `items(inView:of:fields:perPage:)`
- [x] ✅ `POST /user/{user_id}/projectsV2/{project_number}/drafts` — Create draft item for user owned project → `addDraftIssue(title:body:to:)`
- [x] ✅ `POST /users/{user_id}/projectsV2/{project_number}/views` — Create a view for a user-owned project → `createView(_:in:)`
- [x] ✅ `GET /users/{username}/projectsV2` — List projects for user → `projects(.user(_)).list(matching:perPage:)`
- [x] ✅ `GET /users/{username}/projectsV2/{project_number}` — Get project for user → `projects(.user(_)).project(_:)`
- [x] ✅ `GET /users/{username}/projectsV2/{project_number}/fields` — List project fields for user → `fields(of:)`, `field(named:of:)`
- [x] ✅ `POST /users/{username}/projectsV2/{project_number}/fields` — Add field to user owned project → `addField(_:to:)`
- [x] ✅ `GET /users/{username}/projectsV2/{project_number}/fields/{field_id}` — Get project field for user → `field(_:of:)`
- [x] ✅ `GET /users/{username}/projectsV2/{project_number}/items` — List items for a user owned project → `items(of:matching:fields:perPage:)`
- [x] ✅ `POST /users/{username}/projectsV2/{project_number}/items` — Add item to user owned project → `addItem(_:to:)`
- [x] ✅ `GET /users/{username}/projectsV2/{project_number}/items/{item_id}` — Get an item for a user owned project → `item(_:of:fields:)`
- [x] ✅ `PATCH /users/{username}/projectsV2/{project_number}/items/{item_id}` — Update project item for user → `updateItem(_:in:_:)`
- [x] ✅ `DELETE /users/{username}/projectsV2/{project_number}/items/{item_id}` — Delete project item for user → `deleteItem(_:from:)`
- [x] ✅ `GET /users/{username}/projectsV2/{project_number}/views/{view_number}/items` — List items for a user project view → `items(inView:of:fields:perPage:)`

### rate-limit

1/1 done · milestone M1

- [x] ✅ `GET /rate_limit` — Get rate limit status for the authenticated user → `github.rateLimit()`

### codes-of-conduct

2/2 done · milestone M2

- [x] ✅ `GET /codes_of_conduct` — Get all codes of conduct → `meta.codesOfConduct()`
- [x] ✅ `GET /codes_of_conduct/{key}` — Get a code of conduct → `meta.codeOfConduct(_:)`

### emojis

1/1 done · milestone M2

- [x] ✅ `GET /emojis` — Get emojis → `meta.emojis()`

### git

13/13 done · milestone M2

- [x] ✅ `POST /repos/{owner}/{repo}/git/blobs` — Create a blob → `repositories.git(_:_:).createBlob(_:)`, `createBlob(text:)`
- [x] ✅ `GET /repos/{owner}/{repo}/git/blobs/{file_sha}` — Get a blob → `repositories.git(_:_:).blob(_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/git/commits` — Create a commit → `repositories.git(_:_:).createCommit(_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/git/commits/{commit_sha}` — Get a commit object → `repositories.git(_:_:).commit(_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/git/matching-refs/{ref}` — List matching references → `repositories.git(_:_:).matchingRefs(_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/git/ref/{ref}` — Get a reference → `repositories.git(_:_:).ref(_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/git/refs` — Create a reference → `repositories.git(_:_:).createRef(_:at:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/git/refs/{ref}` — Update a reference → `repositories.git(_:_:).updateRef(_:to:force:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/git/refs/{ref}` — Delete a reference → `repositories.git(_:_:).deleteRef(_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/git/tags` — Create a tag object → `repositories.git(_:_:).createTag(_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/git/tags/{tag_sha}` — Get a tag → `repositories.git(_:_:).tag(_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/git/trees` — Create a tree → `repositories.git(_:_:).createTree(_:base:)`
- [x] ✅ `GET /repos/{owner}/{repo}/git/trees/{tree_sha}` — Get a tree → `repositories.git(_:_:).tree(_:recursive:)`

### gitignore

2/2 done · milestone M2

- [x] ✅ `GET /gitignore/templates` — Get all gitignore templates → `meta.gitignoreTemplates()`
- [x] ✅ `GET /gitignore/templates/{name}` — Get a gitignore template → `meta.gitignoreTemplate(_:)`

### licenses

3/3 done · milestone M2

- [x] ✅ `GET /licenses` — Get all commonly used licenses → `meta.licenses(featured:perPage:)`
- [x] ✅ `GET /licenses/{license}` — Get a license → `meta.license(_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/license` — Get the license for a repository → `repositories.license(_:_:ref:)`

### markdown

2/2 done · milestone M2

- [x] ✅ `POST /markdown` — Render a Markdown document → `meta.renderMarkdown(_:mode:context:)`
- [x] ✅ `POST /markdown/raw` — Render a Markdown document in raw mode → `meta.renderMarkdownRaw(_:)`

### meta

5/5 done · milestone M2

- [x] ✅ `GET /` — GitHub API Root → `meta.root()`
- [x] ✅ `GET /meta` — Get GitHub meta information → `meta.overview()`
- [x] ✅ `GET /octocat` — Get Octocat → `meta.octocat(saying:)`
- [x] ✅ `GET /versions` — Get all API versions → `meta.versions()`
- [x] ✅ `GET /zen` — Get the Zen of GitHub → `meta.zen()`

### orgs

99/99 done · milestone M2 · not counted: 4 deprecated, 13 deferred

- [x] ✅ `GET /organizations` — List organizations → `organizations.all(since:perPage:)`
- [x] ✅ `GET /orgs/{org}` — Get an organization → `organizations.organization(_:)`
- [x] ✅ `PATCH /orgs/{org}` — Update an organization → `organizations.update(_:_:)`
- [x] ✅ `DELETE /orgs/{org}` — Delete an organization → `organizations.delete(_:)`
- [ ] `POST /orgs/{org}/artifacts/metadata/deployment-record` — Create an artifact deployment record (deferred to milestone 5)
- [ ] `POST /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}` — Set cluster deployment records (deferred to milestone 5)
- [ ] `POST /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs` — Create a cluster deployment records job (deferred to milestone 5)
- [ ] `GET /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs/{job_id}` — Get cluster deployment records job status (deferred to milestone 5)
- [ ] `POST /orgs/{org}/artifacts/metadata/storage-record` — Create artifact metadata storage record (deferred to milestone 5)
- [ ] `GET /orgs/{org}/artifacts/{subject_digest}/metadata/deployment-records` — List artifact deployment records (deferred to milestone 5)
- [ ] `GET /orgs/{org}/artifacts/{subject_digest}/metadata/storage-records` — List artifact storage records (deferred to milestone 5)
- [ ] `POST /orgs/{org}/attestations/bulk-list` — List attestations by bulk subject digests (deferred to milestone 5)
- [ ] `POST /orgs/{org}/attestations/delete-request` — Delete attestations in bulk (deferred to milestone 5)
- [ ] `DELETE /orgs/{org}/attestations/digest/{subject_digest}` — Delete attestations by subject digest (deferred to milestone 5)
- [ ] `GET /orgs/{org}/attestations/repositories` — List attestation repositories (deferred to milestone 5)
- [ ] `DELETE /orgs/{org}/attestations/{attestation_id}` — Delete attestations by ID (deferred to milestone 5)
- [ ] `GET /orgs/{org}/attestations/{subject_digest}` — List attestations (deferred to milestone 5)
- [x] ✅ `GET /orgs/{org}/blocks` — List users blocked by an organization → `organizations.blockedUsers(in:perPage:)`
- [x] ✅ `GET /orgs/{org}/blocks/{username}` — Check if a user is blocked by an organization → `organizations.isBlocked(_:in:)`
- [x] ✅ `PUT /orgs/{org}/blocks/{username}` — Block a user from an organization → `organizations.block(_:in:)`
- [x] ✅ `DELETE /orgs/{org}/blocks/{username}` — Unblock a user from an organization → `organizations.unblock(_:in:)`
- [x] ✅ `GET /orgs/{org}/failed_invitations` — List failed organization invitations → `organizations.failedInvitations(of:perPage:)`
- [x] ✅ `GET /orgs/{org}/hooks` — List organization webhooks → `organizations.webhooks(of:perPage:)`
- [x] ✅ `POST /orgs/{org}/hooks` — Create an organization webhook → `organizations.createWebhook(_:in:)`
- [x] ✅ `GET /orgs/{org}/hooks/{hook_id}` — Get an organization webhook → `organizations.webhook(id:in:)`
- [x] ✅ `PATCH /orgs/{org}/hooks/{hook_id}` — Update an organization webhook → `organizations.updateWebhook(id:in:_:)`
- [x] ✅ `DELETE /orgs/{org}/hooks/{hook_id}` — Delete an organization webhook → `organizations.deleteWebhook(id:in:)`
- [x] ✅ `GET /orgs/{org}/hooks/{hook_id}/config` — Get a webhook configuration for an organization → `organizations.webhookConfiguration(id:in:)`
- [x] ✅ `PATCH /orgs/{org}/hooks/{hook_id}/config` — Update a webhook configuration for an organization → `organizations.updateWebhookConfiguration(id:in:_:)`
- [x] ✅ `GET /orgs/{org}/hooks/{hook_id}/deliveries` — List deliveries for an organization webhook → `organizations.webhookDeliveries(id:in:status:perPage:)`
- [x] ✅ `GET /orgs/{org}/hooks/{hook_id}/deliveries/{delivery_id}` — Get a webhook delivery for an organization webhook → `organizations.webhookDelivery(_:webhook:in:)`
- [x] ✅ `POST /orgs/{org}/hooks/{hook_id}/deliveries/{delivery_id}/attempts` — Redeliver a delivery for an organization webhook → `organizations.redeliver(_:webhook:in:)`
- [x] ✅ `POST /orgs/{org}/hooks/{hook_id}/pings` — Ping an organization webhook → `organizations.pingWebhook(id:in:)`
- [x] ✅ `GET /orgs/{org}/insights/api/route-stats/{actor_type}/{actor_id}` — Get route stats by actor → `organizations.apiRouteUsage(in:by:during:sortedBy:ascending:routeContaining:perPage:)`
- [x] ✅ `GET /orgs/{org}/insights/api/subject-stats` — Get subject stats → `organizations.apiSubjectUsage(in:during:sortedBy:ascending:subjectContaining:perPage:)`
- [x] ✅ `GET /orgs/{org}/insights/api/summary-stats` — Get summary stats → `organizations.apiUsageSummary(in:for:during:)`
- [x] ✅ `GET /orgs/{org}/insights/api/summary-stats/users/{user_id}` — Get summary stats by user → `organizations.apiUsageSummary(in:for:during:)`
- [x] ✅ `GET /orgs/{org}/insights/api/summary-stats/{actor_type}/{actor_id}` — Get summary stats by actor → `organizations.apiUsageSummary(in:for:during:)`
- [x] ✅ `GET /orgs/{org}/insights/api/time-stats` — Get time stats → `organizations.apiUsageOverTime(in:for:during:every:)`
- [x] ✅ `GET /orgs/{org}/insights/api/time-stats/users/{user_id}` — Get time stats by user → `organizations.apiUsageOverTime(in:for:during:every:)`
- [x] ✅ `GET /orgs/{org}/insights/api/time-stats/{actor_type}/{actor_id}` — Get time stats by actor → `organizations.apiUsageOverTime(in:for:during:every:)`
- [x] ✅ `GET /orgs/{org}/insights/api/user-stats/{user_id}` — Get user stats → `organizations.apiActorUsage(in:forUser:during:sortedBy:ascending:actorContaining:perPage:)`
- [x] ✅ `GET /orgs/{org}/installations` — List app installations for an organization → `organizations.installations(of:perPage:)`
- [x] ✅ `GET /orgs/{org}/invitations` — List pending organization invitations → `organizations.invitations(of:role:source:perPage:)`
- [x] ✅ `POST /orgs/{org}/invitations` — Create an organization invitation → `organizations.invite(_:to:)`
- [x] ✅ `DELETE /orgs/{org}/invitations/{invitation_id}` — Cancel an organization invitation → `organizations.cancelInvitation(id:in:)`
- [x] ✅ `GET /orgs/{org}/invitations/{invitation_id}/teams` — List organization invitation teams → `organizations.invitationTeams(id:in:perPage:)`
- [x] ✅ `GET /orgs/{org}/issue-fields` — List issue fields for an organization → `issues.fields(in:)`
- [x] ✅ `POST /orgs/{org}/issue-fields` — Create issue field for an organization → `issues.createField(_:in:)`
- [x] ✅ `PATCH /orgs/{org}/issue-fields/{issue_field_id}` — Update issue field for an organization → `issues.updateField(id:in:_:)`
- [x] ✅ `DELETE /orgs/{org}/issue-fields/{issue_field_id}` — Delete issue field for an organization → `issues.deleteField(id:in:)`
- [x] ✅ `GET /orgs/{org}/issue-types` — List issue types for an organization → `issues.types(in:)`
- [x] ✅ `POST /orgs/{org}/issue-types` — Create issue type for an organization → `issues.createType(_:in:)`
- [x] ✅ `PUT /orgs/{org}/issue-types/{issue_type_id}` — Update issue type for an organization → `issues.updateType(id:in:_:)`
- [x] ✅ `DELETE /orgs/{org}/issue-types/{issue_type_id}` — Delete issue type for an organization → `issues.deleteType(id:in:)`
- [x] ✅ `GET /orgs/{org}/members` — List organization members → `organizations.members(of:filter:role:perPage:)`
- [x] ✅ `GET /orgs/{org}/members/{username}` — Check organization membership for a user → `organizations.isMember(_:of:)`
- [x] ✅ `DELETE /orgs/{org}/members/{username}` — Remove an organization member → `organizations.removeMember(_:from:)`
- [x] ✅ `GET /orgs/{org}/memberships/{username}` — Get organization membership for a user → `organizations.membership(of:in:)`
- [x] ✅ `PUT /orgs/{org}/memberships/{username}` — Set organization membership for a user → `organizations.setMembership(of:in:role:)`
- [x] ✅ `DELETE /orgs/{org}/memberships/{username}` — Remove organization membership for a user → `organizations.removeMembership(of:from:)`
- [x] ✅ `GET /orgs/{org}/organization-roles` — Get all organization roles for an organization → `organizations.roles(of:)`
- [x] ✅ `DELETE /orgs/{org}/organization-roles/teams/{team_slug}` — Remove all organization roles for a team → `organizations.revokeAllRoles(fromTeam:in:)`
- [x] ✅ `PUT /orgs/{org}/organization-roles/teams/{team_slug}/{role_id}` — Assign an organization role to a team → `organizations.assignRole(_:toTeam:in:)`
- [x] ✅ `DELETE /orgs/{org}/organization-roles/teams/{team_slug}/{role_id}` — Remove an organization role from a team → `organizations.revokeRole(_:fromTeam:in:)`
- [x] ✅ `DELETE /orgs/{org}/organization-roles/users/{username}` — Remove all organization roles for a user → `organizations.revokeAllRoles(fromUser:in:)`
- [x] ✅ `PUT /orgs/{org}/organization-roles/users/{username}/{role_id}` — Assign an organization role to a user → `organizations.assignRole(_:toUser:in:)`
- [x] ✅ `DELETE /orgs/{org}/organization-roles/users/{username}/{role_id}` — Remove an organization role from a user → `organizations.revokeRole(_:fromUser:in:)`
- [x] ✅ `GET /orgs/{org}/organization-roles/{role_id}` — Get an organization role → `organizations.role(id:in:)`
- [x] ✅ `GET /orgs/{org}/organization-roles/{role_id}/teams` — List teams that are assigned to an organization role → `organizations.teams(withRole:in:perPage:)`
- [x] ✅ `GET /orgs/{org}/organization-roles/{role_id}/users` — List users that are assigned to an organization role → `organizations.users(withRole:in:perPage:)`
- [x] ✅ `GET /orgs/{org}/outside_collaborators` — List outside collaborators for an organization → `organizations.outsideCollaborators(of:filter:perPage:)`
- [x] ✅ `PUT /orgs/{org}/outside_collaborators/{username}` — Convert an organization member to outside collaborator → `organizations.convertToOutsideCollaborator(_:in:async:)`
- [x] ✅ `DELETE /orgs/{org}/outside_collaborators/{username}` — Remove outside collaborator from an organization → `organizations.removeOutsideCollaborator(_:from:)`
- [x] ✅ `GET /orgs/{org}/personal-access-token-requests` — List requests to access organization resources with fine-grained personal access tokens → `organizations.tokenRequests(in:matching:perPage:)`
- [x] ✅ `POST /orgs/{org}/personal-access-token-requests` — Review requests to access organization resources with fine-grained personal access tokens → `organizations.reviewTokenRequests(ids:in:_:reason:)`
- [x] ✅ `POST /orgs/{org}/personal-access-token-requests/{pat_request_id}` — Review a request to access organization resources with a fine-grained personal access token → `organizations.reviewTokenRequest(id:in:_:reason:)`
- [x] ✅ `GET /orgs/{org}/personal-access-token-requests/{pat_request_id}/repositories` — List repositories requested to be accessed by a fine-grained personal access token → `organizations.tokenRequestRepositories(id:in:perPage:)`
- [x] ✅ `GET /orgs/{org}/personal-access-tokens` — List fine-grained personal access tokens with access to organization resources → `organizations.tokenGrants(in:matching:perPage:)`
- [x] ✅ `POST /orgs/{org}/personal-access-tokens` — Update the access to organization resources via fine-grained personal access tokens → `organizations.revokeTokenGrants(ids:in:)`
- [x] ✅ `POST /orgs/{org}/personal-access-tokens/{pat_id}` — Update the access a fine-grained personal access token has to organization resources → `organizations.revokeTokenGrant(id:in:)`
- [x] ✅ `GET /orgs/{org}/personal-access-tokens/{pat_id}/repositories` — List repositories a fine-grained personal access token has access to → `organizations.tokenGrantRepositories(id:in:perPage:)`
- [x] ✅ `GET /orgs/{org}/properties/installations` — Get registered app installations for external custom properties → `organizations.externalPropertyInstallations(of:)`
- [x] ✅ `POST /orgs/{org}/properties/installations` — Register an app installation for external custom properties → `organizations.registerExternalPropertyInstallation(_:displayName:in:)`
- [x] ✅ `GET /orgs/{org}/properties/installations/schema` — Get all external custom properties for a GitHub App installation in an organization → `organizations.externalProperties(of:)`
- [x] ✅ `PATCH /orgs/{org}/properties/installations/values` — Create or update external custom property values for organization repositories → `organizations.setExternalPropertyValues(_:onRepositories:in:)`
- [x] ✅ `PATCH /orgs/{org}/properties/installations/values/{property_name}` — Create or update external custom property values for a property across organization repositories → `organizations.setExternalPropertyValue(_:values:in:)`
- [x] ✅ `DELETE /orgs/{org}/properties/installations/values/{property_name}` — Remove all external custom property values for a property across all organization repositories → `organizations.deleteExternalPropertyValues(_:in:)`
- [x] ✅ `GET /orgs/{org}/properties/schema` — Get all custom properties for an organization → `organizations.customProperties(of:)`
- [x] ✅ `PATCH /orgs/{org}/properties/schema` — Create or update custom properties for an organization → `organizations.setCustomProperties(_:in:)`
- [x] ✅ `GET /orgs/{org}/properties/schema/{custom_property_name}` — Get a custom property for an organization → `organizations.customProperty(_:in:)`
- [x] ✅ `PUT /orgs/{org}/properties/schema/{custom_property_name}` — Create or update a custom property for an organization → `organizations.setCustomProperty(_:in:)`
- [x] ✅ `DELETE /orgs/{org}/properties/schema/{custom_property_name}` — Remove a custom property for an organization → `organizations.deleteCustomProperty(_:in:)`
- [x] ✅ `GET /orgs/{org}/properties/values` — List custom property values for organization repositories → `organizations.customPropertyValues(in:repositoryQuery:perPage:)`
- [x] ✅ `PATCH /orgs/{org}/properties/values` — Create or update custom property values for organization repositories → `organizations.setCustomPropertyValues(_:onRepositories:in:)`
- [x] ✅ `GET /orgs/{org}/public_members` — List public organization members → `organizations.publicMembers(of:perPage:)`
- [x] ✅ `GET /orgs/{org}/public_members/{username}` — Check public organization membership for a user → `organizations.isPublicMember(_:of:)`
- [x] ✅ `PUT /orgs/{org}/public_members/{username}` — Set public organization membership for the authenticated user → `organizations.publicizeMembership(of:in:)`
- [x] ✅ `DELETE /orgs/{org}/public_members/{username}` — Remove public organization membership for the authenticated user → `organizations.concealMembership(of:in:)`
- [x] ✅ `GET /orgs/{org}/rulesets/{ruleset_id}/history` — Get organization ruleset history → `rulesets(_:).history(of:)`
- [x] ✅ `GET /orgs/{org}/rulesets/{ruleset_id}/history/{version_id}` — Get organization ruleset version → `rulesets(_:).version(_:of:)`
- [ ] ~~`GET /orgs/{org}/security-managers` — List security manager teams~~
- [ ] ~~`PUT /orgs/{org}/security-managers/teams/{team_slug}` — Add a security manager team~~
- [ ] ~~`DELETE /orgs/{org}/security-managers/teams/{team_slug}` — Remove a security manager team~~
- [x] ✅ `GET /orgs/{org}/settings/immutable-releases` — Get immutable releases settings for an organization → `organizations.immutableReleasesSettings(of:)`
- [x] ✅ `PUT /orgs/{org}/settings/immutable-releases` — Set immutable releases settings for an organization → `organizations.setImmutableReleases(_:in:)`
- [x] ✅ `GET /orgs/{org}/settings/immutable-releases/repositories` — List selected repositories for immutable releases enforcement → `organizations.immutableReleasesRepositories(of:perPage:)`
- [x] ✅ `PUT /orgs/{org}/settings/immutable-releases/repositories` — Set selected repositories for immutable releases enforcement → `organizations.setImmutableReleasesRepositories(_:in:)`
- [x] ✅ `PUT /orgs/{org}/settings/immutable-releases/repositories/{repository_id}` — Enable a selected repository for immutable releases in an organization → `organizations.enableImmutableReleases(forRepository:in:)`
- [x] ✅ `DELETE /orgs/{org}/settings/immutable-releases/repositories/{repository_id}` — Disable a selected repository for immutable releases in an organization → `organizations.disableImmutableReleases(forRepository:in:)`
- [ ] ~~`POST /orgs/{org}/{security_product}/{enablement}` — Enable or disable a security feature for an organization~~
- [x] ✅ `GET /user/memberships/orgs` — List organization memberships for the authenticated user → `organizations.memberships(state:perPage:)`
- [x] ✅ `GET /user/memberships/orgs/{org}` — Get an organization membership for the authenticated user → `organizations.membership(in:)`
- [x] ✅ `PATCH /user/memberships/orgs/{org}` — Update an organization membership for the authenticated user → `organizations.acceptInvitation(to:)`
- [x] ✅ `GET /user/orgs` — List organizations for the authenticated user → `organizations.list(perPage:)`
- [x] ✅ `GET /users/{username}/orgs` — List organizations for a user → `organizations.list(of:perPage:)`

### repos

202/202 done · milestone M2 · not counted: 2 deferred

- [x] ✅ `GET /orgs/{org}/repos` — List organization repositories → `repositories.list(in:type:sort:ascending:perPage:)`
- [x] ✅ `POST /orgs/{org}/repos` — Create an organization repository → `repositories.create(_:in:)`
- [x] ✅ `GET /orgs/{org}/rulesets` — Get all organization repository rulesets → `rulesets(_:).list(targets:includesParents:)`
- [x] ✅ `POST /orgs/{org}/rulesets` — Create an organization repository ruleset → `rulesets(_:).create(_:)`
- [x] ✅ `GET /orgs/{org}/rulesets/rule-suites` — List organization rule suites → `rulesets(_:).ruleSuites(ref:repository:period:actor:result:evaluateStatus:)`
- [x] ✅ `GET /orgs/{org}/rulesets/rule-suites/{rule_suite_id}` — Get an organization rule suite → `rulesets(_:).ruleSuite(id:includeMetadata:)`
- [x] ✅ `GET /orgs/{org}/rulesets/{ruleset_id}` — Get an organization repository ruleset → `rulesets(_:).ruleset(id:includesParents:)`
- [x] ✅ `PUT /orgs/{org}/rulesets/{ruleset_id}` — Update an organization repository ruleset → `rulesets(_:).update(id:_:)`
- [x] ✅ `DELETE /orgs/{org}/rulesets/{ruleset_id}` — Delete an organization repository ruleset → `rulesets(_:).delete(id:)`
- [x] ✅ `GET /repos/{owner}/{repo}` — Get a repository → `repositories.repository(_:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}` — Update a repository → `repositories.update(_:_:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}` — Delete a repository → `repositories.delete(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/activity` — List repository activities → `repositories.activity(_:_:matching:perPage:)`
- [ ] `POST /repos/{owner}/{repo}/attestations` — Create an attestation (deferred to milestone 5)
- [ ] `GET /repos/{owner}/{repo}/attestations/{subject_digest}` — List attestations (deferred to milestone 5)
- [x] ✅ `GET /repos/{owner}/{repo}/autolinks` — Get all autolinks of a repository → `repositories.autolinks(_:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/autolinks` — Create an autolink reference for a repository → `repositories.createAutolink(prefix:urlTemplate:alphanumeric:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/autolinks/{autolink_id}` — Get an autolink reference of a repository → `repositories.autolink(id:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/autolinks/{autolink_id}` — Delete an autolink reference from a repository → `repositories.deleteAutolink(id:from:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/automated-security-fixes` — Check if Dependabot security updates are enabled for a repository → `repositories.dependabotSecurityUpdates(_:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/automated-security-fixes` — Enable Dependabot security updates → `repositories.setDependabotSecurityUpdates(enabled:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/automated-security-fixes` — Disable Dependabot security updates → `repositories.setDependabotSecurityUpdates(enabled:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/branches` — List branches → `repositories.branches(_:_:protected:)`
- [x] ✅ `GET /repos/{owner}/{repo}/branches/{branch}` — Get a branch → `repositories.branch(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/branches/{branch}/protection` — Get branch protection → `repositories.protection(of:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/branches/{branch}/protection` — Update branch protection → `repositories.protect(_:in:_:rules:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/branches/{branch}/protection` — Delete branch protection → `repositories.removeProtection(from:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins` — Get admin branch protection → `repositories.adminEnforcement(of:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins` — Set admin branch protection → `repositories.setAdminEnforcement(_:on:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins` — Delete admin branch protection → `repositories.setAdminEnforcement(_:on:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews` — Get pull request review protection → `repositories.reviewProtection(of:in:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews` — Update pull request review protection → `repositories.updateReviewProtection(_:on:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews` — Delete pull request review protection → `repositories.removeReviewProtection(from:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures` — Get commit signature protection → `repositories.signatureRequirement(of:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures` — Create commit signature protection → `repositories.setSignatureRequirement(_:on:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures` — Delete commit signature protection → `repositories.setSignatureRequirement(_:on:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks` — Get status checks protection → `repositories.statusChecks(of:in:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks` — Update status check protection → `repositories.updateStatusChecks(on:in:_:strict:checks:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks` — Remove status check protection → `repositories.removeStatusChecks(from:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts` — Get all status check contexts → `repositories.statusCheckContexts(of:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts` — Add status check contexts → `repositories.addStatusCheckContexts(_:to:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts` — Set status check contexts → `repositories.setStatusCheckContexts(_:on:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts` — Remove status check contexts → `repositories.removeStatusCheckContexts(_:from:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions` — Get access restrictions → `repositories.pushRestrictions(of:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions` — Delete access restrictions → `repositories.removePushRestrictions(from:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps` — Get apps with access to the protected branch → `repositories.appsWithPushAccess(to:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps` — Add app access restrictions → `repositories.addPushAccess(apps:to:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps` — Set app access restrictions → `repositories.setPushAccess(apps:on:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps` — Remove app access restrictions → `repositories.removePushAccess(apps:from:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams` — Get teams with access to the protected branch → `repositories.teamsWithPushAccess(to:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams` — Add team access restrictions → `repositories.addPushAccess(teams:to:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams` — Set team access restrictions → `repositories.setPushAccess(teams:on:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams` — Remove team access restrictions → `repositories.removePushAccess(teams:from:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users` — Get users with access to the protected branch → `repositories.usersWithPushAccess(to:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users` — Add user access restrictions → `repositories.addPushAccess(users:to:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users` — Set user access restrictions → `repositories.setPushAccess(users:on:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users` — Remove user access restrictions → `repositories.removePushAccess(users:from:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/branches/{branch}/rename` — Rename a branch → `repositories.renameBranch(_:to:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/codeowners/errors` — List CODEOWNERS errors → `repositories.codeownersErrors(_:_:ref:)`
- [x] ✅ `GET /repos/{owner}/{repo}/collaborators` — List repository collaborators → `repositories.collaborators(_:_:affiliation:role:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/collaborators/{username}` — Check if a user is a repository collaborator → `repositories.isCollaborator(_:on:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/collaborators/{username}` — Add a repository collaborator → `repositories.addCollaborator(_:to:_:role:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/collaborators/{username}` — Remove a repository collaborator → `repositories.removeCollaborator(_:from:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/collaborators/{username}/permission` — Get repository permissions for a user → `repositories.permission(of:on:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/comments` — List commit comments for a repository → `repositories.commitComments(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/comments/{comment_id}` — Get a commit comment → `repositories.commitComment(id:in:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/comments/{comment_id}` — Update a commit comment → `repositories.updateCommitComment(id:in:_:body:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/comments/{comment_id}` — Delete a commit comment → `repositories.deleteCommitComment(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/commits` — List commits → `repositories.commits(_:_:ref:path:author:committer:since:until:)`
- [x] ✅ `GET /repos/{owner}/{repo}/commits/{commit_sha}/branches-where-head` — List branches for HEAD commit → `repositories.branches(withHead:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/commits/{commit_sha}/comments` — List commit comments → `repositories.comments(onCommit:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/commits/{commit_sha}/comments` — Create a commit comment → `repositories.createCommitComment(_:on:in:_:path:position:)`
- [x] ✅ `GET /repos/{owner}/{repo}/commits/{commit_sha}/pulls` — List pull requests associated with a commit → `pullRequests.pullRequests(containing:in:_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/commits/{ref}` — Get a commit → `repositories.commit(_:in:_:)` / `commitDiff(_:in:_:format:)` / `commitSHA(for:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/commits/{ref}/status` — Get the combined status for a specific reference → `repositories.combinedStatus(for:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/commits/{ref}/statuses` — List commit statuses for a reference → `repositories.statuses(for:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/community/profile` — Get community profile metrics → `repositories.communityProfile(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/compare/{basehead}` — Compare two commits → `repositories.compare(_:_:in:_:)` / `compareDiff(_:_:in:_:format:)`
- [x] ✅ `GET /repos/{owner}/{repo}/contents/{path}` — Get repository content → `repositories.contents(_:_:at:ref:)` / `rawContents(_:_:at:ref:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/contents/{path}` — Create or update file contents → `repositories.writeFile(_:to:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/contents/{path}` — Delete a file → `repositories.deleteFile(_:sha:message:in:_:branch:committer:author:)`
- [x] ✅ `GET /repos/{owner}/{repo}/contributors` — List repository contributors → `repositories.contributors(_:_:includeAnonymous:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/deployments` — List deployments → `repositories.deployments(_:_:sha:ref:task:environment:)`
- [x] ✅ `POST /repos/{owner}/{repo}/deployments` — Create a deployment → `repositories.createDeployment(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/deployments/{deployment_id}` — Get a deployment → `repositories.deployment(id:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/deployments/{deployment_id}` — Delete a deployment → `repositories.deleteDeployment(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/deployments/{deployment_id}/statuses` — List deployment statuses → `repositories.deploymentStatuses(of:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/deployments/{deployment_id}/statuses` — Create a deployment status → `repositories.createDeploymentStatus(_:on:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/deployments/{deployment_id}/statuses/{status_id}` — Get a deployment status → `repositories.deploymentStatus(id:of:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/dispatches` — Create a repository dispatch event → `repositories.dispatch(_:payload:to:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/environments` — List environments → `repositories.environments(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/environments/{environment_name}` — Get an environment → `repositories.environment(_:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/environments/{environment_name}` — Create or update an environment → `repositories.setEnvironment(_:in:_:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/environments/{environment_name}` — Delete an environment → `repositories.deleteEnvironment(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies` — List deployment branch policies → `repositories.deploymentBranchPatterns(for:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies` — Create a deployment branch policy → `repositories.addDeploymentBranchPattern(_:type:to:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}` — Get a deployment branch policy → `repositories.deploymentBranchPattern(id:for:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}` — Update a deployment branch policy → `repositories.updateDeploymentBranchPattern(id:to:for:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}` — Delete a deployment branch policy → `repositories.deleteDeploymentBranchPattern(id:for:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules` — Get all deployment protection rules for an environment → `repositories.deploymentProtectionRules(for:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules` — Create a custom deployment protection rule on an environment → `repositories.enableProtectionRule(appID:for:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/apps` — List custom deployment rule integrations available for an environment → `repositories.availableProtectionRuleApps(for:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/{protection_rule_id}` — Get a custom deployment protection rule → `repositories.deploymentProtectionRule(id:for:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/{protection_rule_id}` — Disable a custom protection rule for an environment → `repositories.disableProtectionRule(id:for:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/forks` — List forks → `repositories.forks(_:_:sort:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/forks` — Create a fork → `repositories.fork(_:_:into:as:defaultBranchOnly:)`
- [x] ✅ `GET /repos/{owner}/{repo}/hash-algorithm` — Get the hash algorithm for a repository → `repositories.hashAlgorithm(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/hooks` — List repository webhooks → `repositories.webhooks(_:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/hooks` — Create a repository webhook → `repositories.createWebhook(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/hooks/{hook_id}` — Get a repository webhook → `repositories.webhook(id:in:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/hooks/{hook_id}` — Update a repository webhook → `repositories.updateWebhook(id:in:_:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/hooks/{hook_id}` — Delete a repository webhook → `repositories.deleteWebhook(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/hooks/{hook_id}/config` — Get a webhook configuration for a repository → `repositories.webhookConfiguration(id:in:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/hooks/{hook_id}/config` — Update a webhook configuration for a repository → `repositories.updateWebhookConfiguration(id:in:_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/hooks/{hook_id}/deliveries` — List deliveries for a repository webhook → `repositories.webhookDeliveries(id:in:_:status:)`
- [x] ✅ `GET /repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}` — Get a delivery for a repository webhook → `repositories.webhookDelivery(_:webhook:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}/attempts` — Redeliver a delivery for a repository webhook → `repositories.redeliver(_:webhook:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/hooks/{hook_id}/pings` — Ping a repository webhook → `repositories.pingWebhook(id:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/hooks/{hook_id}/tests` — Test the push repository webhook → `repositories.testWebhook(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/immutable-releases` — Check if immutable releases are enabled for a repository → `repositories.immutableReleases(_:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/immutable-releases` — Enable immutable releases → `repositories.setImmutableReleases(enabled:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/immutable-releases` — Disable immutable releases → `repositories.setImmutableReleases(enabled:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/invitations` — List repository invitations → `repositories.invitations(_:_:perPage:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/invitations/{invitation_id}` — Update a repository invitation → `repositories.updateInvitation(id:on:_:permission:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/invitations/{invitation_id}` — Delete a repository invitation → `repositories.cancelInvitation(id:on:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issue-types` — List issue types for a repository → `issues.types(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/keys` — List deploy keys → `repositories.deployKeys(_:_:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/keys` — Create a deploy key → `repositories.addDeployKey(_:title:readOnly:to:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/keys/{key_id}` — Get a deploy key → `repositories.deployKey(id:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/keys/{key_id}` — Delete a deploy key → `repositories.deleteDeployKey(id:from:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/languages` — List repository languages → `repositories.languages(_:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/merge-upstream` — Sync a fork branch with the upstream repository → `repositories.syncWithUpstream(_:_:branch:)`
- [x] ✅ `POST /repos/{owner}/{repo}/merges` — Merge a branch → `repositories.merge(_:into:in:_:message:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pages` — Get a GitHub Pages site → `repositories.pagesSite(_:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/pages` — Create a GitHub Pages site → `repositories.createPagesSite(from:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/pages` — Update information about a GitHub Pages site → `repositories.updatePagesSite(_:_:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/pages` — Delete a GitHub Pages site → `repositories.deletePagesSite(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pages/builds` — List GitHub Pages builds → `repositories.pagesBuilds(_:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/pages/builds` — Request a GitHub Pages build → `repositories.requestPagesBuild(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pages/builds/latest` — Get latest Pages build → `repositories.latestPagesBuild(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pages/builds/{build_id}` — Get GitHub Pages build → `repositories.pagesBuild(id:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/pages/deployments` — Create a GitHub Pages deployment → `repositories.createPagesDeployment(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}` — Get the status of a GitHub Pages deployment → `repositories.pagesDeploymentState(id:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}/cancel` — Cancel a GitHub Pages deployment → `repositories.cancelPagesDeployment(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pages/health` — Get a DNS health check for GitHub Pages → `repositories.pagesHealthCheck(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/planning-statuses` — List planning statuses for a repository → `issues.planningStatuses(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/private-vulnerability-reporting` — Check if private vulnerability reporting is enabled for a repository → `repositories.privateVulnerabilityReportingEnabled(_:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/private-vulnerability-reporting` — Enable private vulnerability reporting for a repository → `repositories.setPrivateVulnerabilityReporting(enabled:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/private-vulnerability-reporting` — Disable private vulnerability reporting for a repository → `repositories.setPrivateVulnerabilityReporting(enabled:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/properties/values` — Get all custom property values for a repository → `repositories.customPropertyValues(_:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/properties/values` — Create or update custom property values for a repository → `repositories.setCustomPropertyValues(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/readme` — Get a repository README → `repositories.readme(_:_:in:ref:)`
- [x] ✅ `GET /repos/{owner}/{repo}/readme/{dir}` — Get a repository README for a directory → `repositories.readme(_:_:in:ref:)`
- [x] ✅ `GET /repos/{owner}/{repo}/releases` — List releases → `repositories.releases(_:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/releases` — Create a release → `repositories.createRelease(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/releases/assets/{asset_id}` — Get a release asset → `repositories.releaseAsset(id:in:_:)` / `repositories.downloadReleaseAsset(id:in:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/releases/assets/{asset_id}` — Update a release asset → `repositories.updateReleaseAsset(id:in:_:fileName:label:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/releases/assets/{asset_id}` — Delete a release asset → `repositories.deleteReleaseAsset(id:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/releases/generate-notes` — Generate release notes content for a release → `repositories.generateReleaseNotes(for:in:_:target:previousTag:configurationFile:)`
- [x] ✅ `GET /repos/{owner}/{repo}/releases/latest` — Get the latest release → `repositories.latestRelease(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/releases/tags/{tag}` — Get a release by tag name → `repositories.release(tag:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/releases/{release_id}` — Get a release → `repositories.release(id:in:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/releases/{release_id}` — Update a release → `repositories.updateRelease(id:in:_:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/releases/{release_id}` — Delete a release → `repositories.deleteRelease(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/releases/{release_id}/assets` — List release assets → `repositories.releaseAssets(of:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/releases/{release_id}/assets` — Upload a release asset → `repositories.uploadReleaseAsset(_:fileName:label:contentType:to:)`
- [x] ✅ `GET /repos/{owner}/{repo}/rules/branches/{branch}` — Get rules for a branch → `repositories.rules(for:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/rulesets` — Get all repository rulesets → `rulesets(_:).list(targets:includesParents:)`
- [x] ✅ `POST /repos/{owner}/{repo}/rulesets` — Create a repository ruleset → `rulesets(_:).create(_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/rulesets/rule-suites` — List repository rule suites → `rulesets(_:).ruleSuites(ref:repository:period:actor:result:evaluateStatus:)`
- [x] ✅ `GET /repos/{owner}/{repo}/rulesets/rule-suites/{rule_suite_id}` — Get a repository rule suite → `rulesets(_:).ruleSuite(id:includeMetadata:)`
- [x] ✅ `GET /repos/{owner}/{repo}/rulesets/{ruleset_id}` — Get a repository ruleset → `rulesets(_:).ruleset(id:includesParents:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/rulesets/{ruleset_id}` — Update a repository ruleset → `rulesets(_:).update(id:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/rulesets/{ruleset_id}` — Delete a repository ruleset → `rulesets(_:).delete(id:)`
- [x] ✅ `GET /repos/{owner}/{repo}/rulesets/{ruleset_id}/history` — Get repository ruleset history → `rulesets(_:).history(of:)`
- [x] ✅ `GET /repos/{owner}/{repo}/rulesets/{ruleset_id}/history/{version_id}` — Get repository ruleset version → `rulesets(_:).version(_:of:)`
- [x] ✅ `GET /repos/{owner}/{repo}/stats/code_frequency` — Get the weekly commit activity → `repositories.codeFrequency(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/stats/commit_activity` — Get the last year of commit activity → `repositories.commitActivity(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/stats/contributors` — Get all contributor commit activity → `repositories.contributorStatistics(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/stats/participation` — Get the weekly commit count → `repositories.participation(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/stats/punch_card` — Get the hourly commit count for each day → `repositories.punchCard(_:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/statuses/{sha}` — Create a commit status → `repositories.createStatus(_:on:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/tags` — List repository tags → `repositories.tags(_:_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/tarball/{ref}` — Download a repository archive (tar) → `repositories.archive(_:_:format:ref:)`
- [x] ✅ `GET /repos/{owner}/{repo}/teams` — List repository teams → `repositories.teams(_:_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/topics` — Get all repository topics → `repositories.topics(_:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/topics` — Replace all repository topics → `repositories.replaceTopics(_:on:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/traffic/clones` — Get repository clones → `repositories.clones(_:_:per:)`
- [x] ✅ `GET /repos/{owner}/{repo}/traffic/popular/paths` — Get top referral paths → `repositories.popularContent(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/traffic/popular/referrers` — Get top referral sources → `repositories.referrers(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/traffic/views` — Get page views → `repositories.views(_:_:per:)`
- [x] ✅ `POST /repos/{owner}/{repo}/transfer` — Transfer a repository → `repositories.transfer(_:_:to:newName:teamIDs:)`
- [x] ✅ `GET /repos/{owner}/{repo}/vulnerability-alerts` — Check if vulnerability alerts are enabled for a repository → `repositories.vulnerabilityAlertsEnabled(_:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/vulnerability-alerts` — Enable vulnerability alerts → `repositories.setVulnerabilityAlerts(enabled:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/vulnerability-alerts` — Disable vulnerability alerts → `repositories.setVulnerabilityAlerts(enabled:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/zipball/{ref}` — Download a repository archive (zip) → `repositories.archive(_:_:format:ref:)`
- [x] ✅ `POST /repos/{template_owner}/{template_repo}/generate` — Create a repository using a template → `repositories.create(_:fromTemplate:_:)`
- [x] ✅ `GET /repositories` — List public repositories → `repositories.all(since:)`
- [x] ✅ `GET /user/repos` — List repositories for the authenticated user → `repositories.list(matching:sort:ascending:perPage:)`
- [x] ✅ `POST /user/repos` — Create a repository for the authenticated user → `repositories.create(_:)`
- [x] ✅ `GET /user/repository_invitations` — List repository invitations for the authenticated user → `repositories.myInvitations(perPage:)`
- [x] ✅ `PATCH /user/repository_invitations/{invitation_id}` — Accept a repository invitation → `repositories.acceptInvitation(id:)`
- [x] ✅ `DELETE /user/repository_invitations/{invitation_id}` — Decline a repository invitation → `repositories.declineInvitation(id:)`
- [x] ✅ `GET /users/{username}/repos` — List repositories for a user → `repositories.list(of:type:sort:ascending:perPage:)`

### teams

16/16 done · milestone M2 · not counted: 16 deprecated

- [x] ✅ `GET /orgs/{org}/teams` — List teams → `teams.list(in:type:perPage:)`
- [x] ✅ `POST /orgs/{org}/teams` — Create a team → `teams.create(_:in:)`
- [x] ✅ `GET /orgs/{org}/teams/{team_slug}` — Get a team by name → `teams.team(_:in:)`
- [x] ✅ `PATCH /orgs/{org}/teams/{team_slug}` — Update a team → `teams.update(_:in:_:)`
- [x] ✅ `DELETE /orgs/{org}/teams/{team_slug}` — Delete a team → `teams.delete(_:in:)`
- [x] ✅ `GET /orgs/{org}/teams/{team_slug}/invitations` — List pending team invitations → `teams.invitations(for:in:perPage:)`
- [x] ✅ `GET /orgs/{org}/teams/{team_slug}/members` — List team members → `teams.members(of:in:role:perPage:)`
- [x] ✅ `GET /orgs/{org}/teams/{team_slug}/memberships/{username}` — Get team membership for a user → `teams.membership(of:on:in:)`
- [x] ✅ `PUT /orgs/{org}/teams/{team_slug}/memberships/{username}` — Add or update team membership for a user → `teams.setMembership(of:on:in:role:)`
- [x] ✅ `DELETE /orgs/{org}/teams/{team_slug}/memberships/{username}` — Remove team membership for a user → `teams.removeMembership(of:from:in:)`
- [x] ✅ `GET /orgs/{org}/teams/{team_slug}/repos` — List team repositories → `teams.repositories(of:in:perPage:)`
- [x] ✅ `GET /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}` — Check team permissions for a repository → `teams.repository(_:_:for:in:)`
- [x] ✅ `PUT /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}` — Add or update team repository permissions → `teams.setRepositoryRole(_:on:_:for:in:)`
- [x] ✅ `DELETE /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}` — Remove a repository from a team → `teams.removeRepository(_:_:from:in:)`
- [x] ✅ `GET /orgs/{org}/teams/{team_slug}/teams` — List child teams → `teams.childTeams(of:in:perPage:)`
- [ ] ~~`GET /teams/{team_id}` — Get a team (Legacy)~~
- [ ] ~~`PATCH /teams/{team_id}` — Update a team (Legacy)~~
- [ ] ~~`DELETE /teams/{team_id}` — Delete a team (Legacy)~~
- [ ] ~~`GET /teams/{team_id}/invitations` — List pending team invitations (Legacy)~~
- [ ] ~~`GET /teams/{team_id}/members` — List team members (Legacy)~~
- [ ] ~~`GET /teams/{team_id}/members/{username}` — Get team member (Legacy)~~
- [ ] ~~`PUT /teams/{team_id}/members/{username}` — Add team member (Legacy)~~
- [ ] ~~`DELETE /teams/{team_id}/members/{username}` — Remove team member (Legacy)~~
- [ ] ~~`GET /teams/{team_id}/memberships/{username}` — Get team membership for a user (Legacy)~~
- [ ] ~~`PUT /teams/{team_id}/memberships/{username}` — Add or update team membership for a user (Legacy)~~
- [ ] ~~`DELETE /teams/{team_id}/memberships/{username}` — Remove team membership for a user (Legacy)~~
- [ ] ~~`GET /teams/{team_id}/repos` — List team repositories (Legacy)~~
- [ ] ~~`GET /teams/{team_id}/repos/{owner}/{repo}` — Check team permissions for a repository (Legacy)~~
- [ ] ~~`PUT /teams/{team_id}/repos/{owner}/{repo}` — Add or update team repository permissions (Legacy)~~
- [ ] ~~`DELETE /teams/{team_id}/repos/{owner}/{repo}` — Remove a repository from a team (Legacy)~~
- [ ] ~~`GET /teams/{team_id}/teams` — List child teams (Legacy)~~
- [x] ✅ `GET /user/teams` — List teams for the authenticated user → `teams.mine(perPage:)`

### users

50/50 done · milestone M2 · not counted: 5 deferred

- [x] ✅ `GET /user` — Get the authenticated user → `github.users.authenticated()`, `github.verifyAuthentication()`
- [x] ✅ `PATCH /user` — Update the authenticated user → `users.updateProfile(_:)`
- [x] ✅ `GET /user/blocks` — List users blocked by the authenticated user → `users.blockedUsers()`
- [x] ✅ `GET /user/blocks/{username}` — Check if a user is blocked by the authenticated user → `users.isBlocked(_:)`
- [x] ✅ `PUT /user/blocks/{username}` — Block a user → `users.block(_:)`
- [x] ✅ `DELETE /user/blocks/{username}` — Unblock a user → `users.unblock(_:)`
- [x] ✅ `PATCH /user/email/visibility` — Set primary email visibility for the authenticated user → `users.setPrimaryEmailVisibility(_:)`
- [x] ✅ `GET /user/emails` — List email addresses for the authenticated user → `users.emails()`
- [x] ✅ `POST /user/emails` — Add an email address for the authenticated user → `users.addEmails(_:)`
- [x] ✅ `DELETE /user/emails` — Delete an email address for the authenticated user → `users.deleteEmails(_:)`
- [x] ✅ `GET /user/followers` — List followers of the authenticated user → `users.followers()`
- [x] ✅ `GET /user/following` — List the people the authenticated user follows → `users.following()`
- [x] ✅ `GET /user/following/{username}` — Check if a person is followed by the authenticated user → `users.isFollowing(_:)`
- [x] ✅ `PUT /user/following/{username}` — Follow a user → `users.follow(_:)`
- [x] ✅ `DELETE /user/following/{username}` — Unfollow a user → `users.unfollow(_:)`
- [x] ✅ `GET /user/gpg_keys` — List GPG keys for the authenticated user → `users.gpgKeys()`
- [x] ✅ `POST /user/gpg_keys` — Create a GPG key for the authenticated user → `users.addGPGKey(armoredPublicKey:name:)`
- [x] ✅ `GET /user/gpg_keys/{gpg_key_id}` — Get a GPG key for the authenticated user → `users.gpgKey(id:)`
- [x] ✅ `DELETE /user/gpg_keys/{gpg_key_id}` — Delete a GPG key for the authenticated user → `users.deleteGPGKey(id:)`
- [x] ✅ `GET /user/issue-fields` — List issue fields → `issues.fields()`
- [x] ✅ `POST /user/issue-fields` — Create an issue field → `issues.createField(_:)`
- [x] ✅ `PATCH /user/issue-fields/{issue_field_id}` — Update an issue field → `issues.updateField(id:_:)`
- [x] ✅ `DELETE /user/issue-fields/{issue_field_id}` — Delete an issue field → `issues.deleteField(id:)`
- [x] ✅ `GET /user/issue-types` — List issue types → `issues.types()`
- [x] ✅ `POST /user/issue-types` — Create an issue type → `issues.createType(_:)`
- [x] ✅ `PUT /user/issue-types/{issue_type_id}` — Update an issue type → `issues.updateType(id:_:)`
- [x] ✅ `DELETE /user/issue-types/{issue_type_id}` — Delete an issue type → `issues.deleteType(id:)`
- [x] ✅ `GET /user/keys` — List public SSH keys for the authenticated user → `users.sshKeys()`
- [x] ✅ `POST /user/keys` — Create a public SSH key for the authenticated user → `users.addSSHKey(_:title:)`
- [x] ✅ `GET /user/keys/{key_id}` — Get a public SSH key for the authenticated user → `users.sshKey(id:)`
- [x] ✅ `DELETE /user/keys/{key_id}` — Delete a public SSH key for the authenticated user → `users.deleteSSHKey(id:)`
- [x] ✅ `GET /user/public_emails` — List public email addresses for the authenticated user → `users.publicEmails()`
- [x] ✅ `GET /user/social_accounts` — List social accounts for the authenticated user → `users.socialAccounts()`
- [x] ✅ `POST /user/social_accounts` — Add social accounts for the authenticated user → `users.addSocialAccounts(_:)`
- [x] ✅ `DELETE /user/social_accounts` — Delete social accounts for the authenticated user → `users.deleteSocialAccounts(_:)`
- [x] ✅ `GET /user/ssh_signing_keys` — List SSH signing keys for the authenticated user → `users.sshSigningKeys()`
- [x] ✅ `POST /user/ssh_signing_keys` — Create a SSH signing key for the authenticated user → `users.addSSHSigningKey(_:title:)`
- [x] ✅ `GET /user/ssh_signing_keys/{ssh_signing_key_id}` — Get an SSH signing key for the authenticated user → `users.sshSigningKey(id:)`
- [x] ✅ `DELETE /user/ssh_signing_keys/{ssh_signing_key_id}` — Delete an SSH signing key for the authenticated user → `users.deleteSSHSigningKey(id:)`
- [x] ✅ `GET /user/{account_id}` — Get a user using their ID → `github.users.user(id:)`
- [x] ✅ `GET /users` — List users → `users.all(since:perPage:)`
- [x] ✅ `GET /users/{username}` — Get a user → `github.users.user(_:)`
- [ ] `POST /users/{username}/attestations/bulk-list` — List attestations by bulk subject digests (deferred to milestone 5)
- [ ] `POST /users/{username}/attestations/delete-request` — Delete attestations in bulk (deferred to milestone 5)
- [ ] `DELETE /users/{username}/attestations/digest/{subject_digest}` — Delete attestations by subject digest (deferred to milestone 5)
- [ ] `DELETE /users/{username}/attestations/{attestation_id}` — Delete attestations by ID (deferred to milestone 5)
- [ ] `GET /users/{username}/attestations/{subject_digest}` — List attestations (deferred to milestone 5)
- [x] ✅ `GET /users/{username}/followers` — List followers of a user → `users.followers(of:)`
- [x] ✅ `GET /users/{username}/following` — List the people a user follows → `users.following(of:)`
- [x] ✅ `GET /users/{username}/following/{target_user}` — Check if a user follows another user → `users.isFollowing(_:by:)`
- [x] ✅ `GET /users/{username}/gpg_keys` — List GPG keys for a user → `users.gpgKeys(of:)`
- [x] ✅ `GET /users/{username}/hovercard` — Get contextual information for a user → `users.hovercard(for:about:)`
- [x] ✅ `GET /users/{username}/keys` — List public keys for a user → `users.sshKeys(of:)`
- [x] ✅ `GET /users/{username}/social_accounts` — List social accounts for a user → `users.socialAccounts(of:)`
- [x] ✅ `GET /users/{username}/ssh_signing_keys` — List SSH signing keys for a user → `users.sshSigningKeys(of:)`

### activity

34/34 done · milestone M3

- [x] ✅ `GET /events` — List public events → `activity.events(_:perPage:)`
- [x] ✅ `GET /feeds` — Get feeds → `activity.feeds()`
- [x] ✅ `GET /networks/{owner}/{repo}/events` — List public events for a network of repositories → `activity.events(_:perPage:)`
- [x] ✅ `GET /notifications` — List notifications for the authenticated user → `activity.notifications(matching:perPage:)`
- [x] ✅ `PUT /notifications` — Mark notifications as read → `activity.markNotificationsRead(before:)`
- [x] ✅ `GET /notifications/threads/{thread_id}` — Get a thread → `activity.thread(id:)`
- [x] ✅ `PATCH /notifications/threads/{thread_id}` — Mark a thread as read → `activity.markThreadRead(id:)`
- [x] ✅ `DELETE /notifications/threads/{thread_id}` — Mark a thread as done → `activity.markThreadDone(id:)`
- [x] ✅ `GET /notifications/threads/{thread_id}/subscription` — Get a thread subscription for the authenticated user → `activity.threadSubscription(id:)`
- [x] ✅ `PUT /notifications/threads/{thread_id}/subscription` — Set a thread subscription → `activity.subscribeToThread(id:ignored:)`
- [x] ✅ `DELETE /notifications/threads/{thread_id}/subscription` — Delete a thread subscription → `activity.unsubscribeFromThread(id:)`
- [x] ✅ `GET /orgs/{org}/events` — List public organization events → `activity.events(_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/events` — List repository events → `activity.events(_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/notifications` — List repository notifications for the authenticated user → `activity.notifications(in:_:matching:perPage:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/notifications` — Mark repository notifications as read → `activity.markNotificationsRead(in:_:before:)`
- [x] ✅ `GET /repos/{owner}/{repo}/stargazers` — List stargazers → `activity.stargazers(of:_:perPage:)` and `activity.stars(on:_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/stargazers/count` — Get stargazer count → `activity.stargazerCount(of:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/stargazers/history` — Get repository star history → `activity.starHistory(of:_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/subscribers` — List watchers → `activity.watchers(of:_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/subscription` — Get a repository subscription → `activity.subscription(to:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/subscription` — Set a repository subscription → `activity.watch(_:_:ignored:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/subscription` — Delete a repository subscription → `activity.unwatch(_:_:)`
- [x] ✅ `GET /user/starred` — List repositories starred by the authenticated user → `activity.starredRepositories(by:sort:ascending:perPage:)` and `activity.stars(by:sort:ascending:perPage:)`
- [x] ✅ `GET /user/starred/{owner}/{repo}` — Check if a repository is starred by the authenticated user → `activity.isStarred(_:_:)`
- [x] ✅ `PUT /user/starred/{owner}/{repo}` — Star a repository for the authenticated user → `activity.star(_:_:)`
- [x] ✅ `DELETE /user/starred/{owner}/{repo}` — Unstar a repository for the authenticated user → `activity.unstar(_:_:)`
- [x] ✅ `GET /user/subscriptions` — List repositories watched by the authenticated user → `activity.watchedRepositories(by:perPage:)`
- [x] ✅ `GET /users/{username}/events` — List events for the authenticated user → `activity.events(_:perPage:)`
- [x] ✅ `GET /users/{username}/events/orgs/{org}` — List organization events for the authenticated user → `activity.events(_:perPage:)`
- [x] ✅ `GET /users/{username}/events/public` — List public events for a user → `activity.events(_:perPage:)`
- [x] ✅ `GET /users/{username}/received_events` — List events received by the authenticated user → `activity.events(_:perPage:)`
- [x] ✅ `GET /users/{username}/received_events/public` — List public events received by a user → `activity.events(_:perPage:)`
- [x] ✅ `GET /users/{username}/starred` — List repositories starred by a user → `activity.starredRepositories(by:sort:ascending:perPage:)` and `activity.stars(by:sort:ascending:perPage:)`
- [x] ✅ `GET /users/{username}/subscriptions` — List repositories watched by a user → `activity.watchedRepositories(by:perPage:)`

### gists

20/20 done · milestone M3

- [x] ✅ `GET /gists` — List gists for the authenticated user → `gists.list(_:since:perPage:)`
- [x] ✅ `POST /gists` — Create a gist → `gists.create(_:)`
- [x] ✅ `GET /gists/public` — List public gists → `gists.list(_:since:perPage:)`
- [x] ✅ `GET /gists/starred` — List starred gists → `gists.list(_:since:perPage:)`
- [x] ✅ `GET /gists/{gist_id}` — Get a gist → `gists.gist(id:revision:)`
- [x] ✅ `PATCH /gists/{gist_id}` — Update a gist → `gists.update(id:_:)`
- [x] ✅ `DELETE /gists/{gist_id}` — Delete a gist → `gists.delete(id:)`
- [x] ✅ `GET /gists/{gist_id}/comments` — List gist comments → `gists.comments(on:perPage:)`
- [x] ✅ `POST /gists/{gist_id}/comments` — Create a gist comment → `gists.createComment(_:on:)`
- [x] ✅ `GET /gists/{gist_id}/comments/{comment_id}` — Get a gist comment → `gists.comment(id:on:)`
- [x] ✅ `PATCH /gists/{gist_id}/comments/{comment_id}` — Update a gist comment → `gists.updateComment(id:on:body:)`
- [x] ✅ `DELETE /gists/{gist_id}/comments/{comment_id}` — Delete a gist comment → `gists.deleteComment(id:on:)`
- [x] ✅ `GET /gists/{gist_id}/commits` — List gist commits → `gists.commits(of:perPage:)`
- [x] ✅ `GET /gists/{gist_id}/forks` — List gist forks → `gists.forks(of:perPage:)`
- [x] ✅ `POST /gists/{gist_id}/forks` — Fork a gist → `gists.fork(id:)`
- [x] ✅ `GET /gists/{gist_id}/star` — Check if a gist is starred → `gists.isStarred(id:)`
- [x] ✅ `PUT /gists/{gist_id}/star` — Star a gist → `gists.star(id:)`
- [x] ✅ `DELETE /gists/{gist_id}/star` — Unstar a gist → `gists.unstar(id:)`
- [x] ✅ `GET /gists/{gist_id}/{sha}` — Get a gist revision → `gists.gist(id:revision:)`
- [x] ✅ `GET /users/{username}/gists` — List gists for a user → `gists.list(_:since:perPage:)`

### issues

66/66 done · milestone M3

- [x] ✅ `GET /issues` — List issues assigned to the authenticated user → `issues.list(_:in:matching:sort:ascending:perPage:)` with `.everywhere`
- [x] ✅ `GET /orgs/{org}/issues` — List organization issues assigned to the authenticated user → `issues.list(_:in:matching:sort:ascending:perPage:)` with `.organization(_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/assignees` — List assignees → `issues.assignees(_:_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/assignees/{assignee}` — Check if a user can be assigned → `issues.canAssign(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues` — List repository issues → `issues.list(_:_:matching:sort:ascending:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/issues` — Create an issue → `issues.create(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/comments` — List issue comments for a repository → `issues.comments(_:_:sort:ascending:updatedSince:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/comments/{comment_id}` — Get an issue comment → `issues.comment(id:in:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/issues/comments/{comment_id}` — Update an issue comment → `issues.updateComment(id:in:_:body:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/issues/comments/{comment_id}` — Delete an issue comment → `issues.deleteComment(id:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/issues/comments/{comment_id}/pin` — Pin an issue comment → `issues.pinComment(id:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/issues/comments/{comment_id}/pin` — Unpin an issue comment → `issues.unpinComment(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/events` — List issue events for a repository → `issues.events(_:_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/events/{event_id}` — Get an issue event → `issues.event(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}` — Get an issue → `issues.issue(_:in:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/issues/{issue_number}` — Update an issue → `issues.update(_:in:_:_:)`, `close(_:in:_:reason:)`, `reopen(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}/artifacts` — List issue artifacts → `issues.artifacts(on:in:_:type:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/issues/{issue_number}/artifacts` — Create an issue artifact → `issues.createArtifact(_:on:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}` — Get an issue artifact → `issues.artifact(_:on:in:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}` — Update an issue artifact → `issues.updateArtifact(_:on:in:_:name:body:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}` — Delete an issue artifact → `issues.deleteArtifact(_:on:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/issues/{issue_number}/assignees` — Add assignees to an issue → `issues.addAssignees(_:to:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/issues/{issue_number}/assignees` — Remove assignees from an issue → `issues.removeAssignees(_:from:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}/assignees/{assignee}` — Check if a user can be assigned to a issue → `issues.canAssign(_:to:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}/comments` — List issue comments → `issues.comments(on:in:_:updatedSince:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/issues/{issue_number}/comments` — Create an issue comment → `issues.createComment(_:on:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by` — List dependencies an issue is blocked by → `issues.blockers(of:in:_:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by` — Add a dependency an issue is blocked by → `issues.addBlocker(id:to:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by/{issue_id}` — Remove dependency an issue is blocked by → `issues.removeBlocker(id:from:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocking` — List dependencies an issue is blocking → `issues.blockedIssues(by:in:_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}/events` — List issue events → `issues.events(on:in:_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values` — List issue field values for an issue → `issues.fieldValues(of:in:_:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values` — Add issue field values to an issue → `issues.addFieldValues(_:to:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values` — Set issue field values for an issue → `issues.setFieldValues(_:on:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values/{issue_field_id}` — Delete an issue field value from an issue → `issues.deleteFieldValue(fieldID:from:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}/labels` — List labels for an issue → `issues.labels(on:in:_:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/issues/{issue_number}/labels` — Add labels to an issue → `issues.addLabels(_:to:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/issues/{issue_number}/labels` — Set labels for an issue → `issues.setLabels(_:on:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/issues/{issue_number}/labels` — Remove all labels from an issue → `issues.removeAllLabels(from:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/issues/{issue_number}/labels/{name}` — Remove a label from an issue → `issues.removeLabel(named:from:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/issues/{issue_number}/lock` — Lock an issue → `issues.lock(_:in:_:reason:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/issues/{issue_number}/lock` — Unlock an issue → `issues.unlock(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}/parent` — Get parent issue → `issues.parent(of:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}/relates_to` — List issues related to an issue → `issues.relatedIssues(to:in:_:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/issues/{issue_number}/relates_to` — Add a related issue → `issues.addRelatedIssue(id:to:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/issues/{issue_number}/relates_to/{issue_id}` — Remove a related issue → `issues.removeRelatedIssue(id:from:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/issues/{issue_number}/sub_issue` — Remove sub-issue → `issues.removeSubIssue(id:from:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}/sub_issues` — List sub-issues → `issues.subIssues(of:in:_:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/issues/{issue_number}/sub_issues` — Add sub-issue → `issues.addSubIssue(id:to:in:_:replaceParent:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/issues/{issue_number}/sub_issues/priority` — Reprioritize sub-issue → `issues.moveSubIssue(id:_:of:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}/suggestions` — List issue suggestions → `issues.suggestions(for:in:_:state:action:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/approve` — Approve an issue suggestion → `issues.approveSuggestion(id:on:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/dismiss` — Dismiss an issue suggestion → `issues.dismissSuggestion(id:on:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}/timeline` — List timeline events for an issue → `issues.timeline(of:in:_:excluding:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/labels` — List labels for a repository → `issues.labels(_:_:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/labels` — Create a label → `issues.createLabel(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/labels/{name}` — Get a label → `issues.label(named:in:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/labels/{name}` — Update a label → `issues.updateLabel(named:in:_:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/labels/{name}` — Delete a label → `issues.deleteLabel(named:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/milestones` — List milestones → `issues.milestones(_:_:state:sort:ascending:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/milestones` — Create a milestone → `issues.createMilestone(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/milestones/{milestone_number}` — Get a milestone → `issues.milestone(_:in:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/milestones/{milestone_number}` — Update a milestone → `issues.updateMilestone(_:in:_:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/milestones/{milestone_number}` — Delete a milestone → `issues.deleteMilestone(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/milestones/{milestone_number}/labels` — List labels for issues in a milestone → `issues.labels(inMilestone:in:_:perPage:)`
- [x] ✅ `GET /user/issues` — List user account issues assigned to the authenticated user → `issues.list(_:in:matching:sort:ascending:perPage:)` with `.personalRepositories`

### pulls

35/41 done · milestone M3

- [x] ✅ `GET /repos/{owner}/{repo}/pulls` — List pull requests → `pullRequests.list(_:_:state:head:base:sort:ascending:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/pulls` — Create a pull request → `pullRequests.create(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pulls/comments` — List review comments in a repository → `pullRequests.reviewComments(_:_:sort:ascending:updatedSince:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pulls/comments/{comment_id}` — Get a review comment for a pull request → `pullRequests.reviewComment(id:in:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/pulls/comments/{comment_id}` — Update a review comment for a pull request → `pullRequests.updateReviewComment(id:in:_:body:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/pulls/comments/{comment_id}` — Delete a review comment for a pull request → `pullRequests.deleteReviewComment(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pulls/{pull_number}` — Get a pull request → `pullRequests.pullRequest(_:in:_:)` / `diff(_:in:_:format:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/pulls/{pull_number}` — Update a pull request → `pullRequests.update(_:in:_:_:)`, `close(_:in:_:)`, `reopen(_:in:_:)`
- [ ] `GET /repos/{owner}/{repo}/pulls/{pull_number}/artifacts` — List pull request artifacts
- [ ] `GET /repos/{owner}/{repo}/pulls/{pull_number}/artifacts/{identifier}` — Get a pull request artifact
- [ ] `PUT /repos/{owner}/{repo}/pulls/{pull_number}/artifacts/{identifier}` — Create or update a pull request artifact
- [ ] `PATCH /repos/{owner}/{repo}/pulls/{pull_number}/artifacts/{identifier}` — Update a pull request artifact
- [ ] `DELETE /repos/{owner}/{repo}/pulls/{pull_number}/artifacts/{identifier}` — Delete a pull request artifact
- [x] ✅ `GET /repos/{owner}/{repo}/pulls/{pull_number}/comments` — List review comments on a pull request → `pullRequests.reviewComments(on:in:_:sort:ascending:updatedSince:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/pulls/{pull_number}/comments` — Create a review comment for a pull request → `pullRequests.createReviewComment(_:on:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/pulls/{pull_number}/comments/{comment_id}/replies` — Create a reply for a review comment → `pullRequests.replyToReviewComment(id:on:in:_:body:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pulls/{pull_number}/commits` — List commits on a pull request → `pullRequests.commits(of:in:_:perPage:)`
- [ ] `POST /repos/{owner}/{repo}/pulls/{pull_number}/copilot-code-review` — Request a Copilot code review for a pull request
- [x] ✅ `GET /repos/{owner}/{repo}/pulls/{pull_number}/files` — List pull requests files → `pullRequests.files(of:in:_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pulls/{pull_number}/merge` — Check if a pull request has been merged → `pullRequests.isMerged(_:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/pulls/{pull_number}/merge` — Merge a pull request → `pullRequests.merge(_:in:_:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/pulls/{pull_number}/merge-async` — Merge a pull request asynchronously → `pullRequests.mergeInBackground(_:in:_:_:action:bypassRules:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pulls/{pull_number}/merge-async/{uuid}` — Get the result of an asynchronous merge → `pullRequests.backgroundMerge(_:of:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers` — Get all requested reviewers for a pull request → `pullRequests.requestedReviewers(of:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers` — Request reviewers for a pull request → `pullRequests.requestReviewers(_:teams:on:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers` — Remove requested reviewers from a pull request → `pullRequests.removeRequestedReviewers(_:teams:from:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers/rerequest` — Rerequest reviewers for a pull request → `pullRequests.rerequestReviewers(_:teams:on:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pulls/{pull_number}/reviews` — List reviews for a pull request → `pullRequests.reviews(of:in:_:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/pulls/{pull_number}/reviews` — Create a review for a pull request → `pullRequests.createReview(_:on:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}` — Get a review for a pull request → `pullRequests.review(id:of:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}` — Update a review for a pull request → `pullRequests.updateReview(id:of:in:_:body:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}` — Delete a pending review for a pull request → `pullRequests.deletePendingReview(id:of:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/comments` — List comments for a pull request review → `pullRequests.comments(inReview:of:in:_:perPage:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/dismissals` — Dismiss a review for a pull request → `pullRequests.dismissReview(id:of:in:_:message:)`
- [x] ✅ `POST /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/events` — Submit a review for a pull request → `pullRequests.submitReview(id:of:in:_:event:body:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/pulls/{pull_number}/update-branch` — Update a pull request branch → `pullRequests.updateBranch(_:in:_:expectedHeadSHA:)`
- [x] ✅ `GET /repos/{owner}/{repo}/stacks` — List pull request stacks → `pullRequests.stacks(_:_:containing:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/stacks` — Create a pull request stack → `pullRequests.createStack(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/stacks/{stack_number}` — Get a pull request stack → `pullRequests.stack(_:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/stacks/{stack_number}/add` — Add pull requests to a pull request stack → `pullRequests.addToStack(_:stack:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/stacks/{stack_number}/unstack` — Remove pull requests from a pull request stack → `pullRequests.unstack(_:in:_:)`

### reactions

15/15 done · milestone M3

- [x] ✅ `GET /repos/{owner}/{repo}/comments/{comment_id}/reactions` — List reactions for a commit comment → `reactions.list(on:in:_:content:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/comments/{comment_id}/reactions` — Create reaction for a commit comment → `reactions.add(_:to:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/comments/{comment_id}/reactions/{reaction_id}` — Delete a commit comment reaction → `reactions.delete(id:from:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/comments/{comment_id}/reactions` — List reactions for an issue comment → `reactions.list(on:in:_:content:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/issues/comments/{comment_id}/reactions` — Create reaction for an issue comment → `reactions.add(_:to:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/issues/comments/{comment_id}/reactions/{reaction_id}` — Delete an issue comment reaction → `reactions.delete(id:from:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/issues/{issue_number}/reactions` — List reactions for an issue → `reactions.list(on:in:_:content:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/issues/{issue_number}/reactions` — Create reaction for an issue → `reactions.add(_:to:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/issues/{issue_number}/reactions/{reaction_id}` — Delete an issue reaction → `reactions.delete(id:from:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions` — List reactions for a pull request review comment → `reactions.list(on:in:_:content:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions` — Create reaction for a pull request review comment → `reactions.add(_:to:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions/{reaction_id}` — Delete a pull request comment reaction → `reactions.delete(id:from:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/releases/{release_id}/reactions` — List reactions for a release → `reactions.list(on:in:_:content:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/releases/{release_id}/reactions` — Create reaction for a release → `reactions.add(_:to:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/releases/{release_id}/reactions/{reaction_id}` — Delete a release reaction → `reactions.delete(id:from:in:_:)`

### search

7/7 done · milestone M3

- [x] ✅ `GET /search/code` — Search code → `search.code(_:textMatches:perPage:)`
- [x] ✅ `GET /search/commits` — Search commits → `search.commits(_:sort:ascending:textMatches:perPage:)`
- [x] ✅ `GET /search/issues` — Search issues and pull requests → `search.issues(_:sort:ascending:advanced:mode:textMatches:perPage:)`
- [x] ✅ `GET /search/labels` — Search labels → `search.labels(_:inRepository:sort:ascending:textMatches:perPage:)`
- [x] ✅ `GET /search/repositories` — Search repositories → `search.repositories(_:sort:ascending:textMatches:perPage:)`
- [x] ✅ `GET /search/topics` — Search topics → `search.topics(_:textMatches:perPage:)`
- [x] ✅ `GET /search/users` — Search users → `search.users(_:sort:ascending:textMatches:perPage:)`

### actions

46/200 done · milestone M4

- [ ] `GET /enterprises/{enterprise}/actions/cache/retention-limit` — Get GitHub Actions cache retention limit for an enterprise
- [ ] `PUT /enterprises/{enterprise}/actions/cache/retention-limit` — Set GitHub Actions cache retention limit for an enterprise
- [ ] `GET /enterprises/{enterprise}/actions/cache/storage-limit` — Get GitHub Actions cache storage limit for an enterprise
- [ ] `PUT /enterprises/{enterprise}/actions/cache/storage-limit` — Set GitHub Actions cache storage limit for an enterprise
- [ ] `GET /organizations/{org}/actions/cache/retention-limit` — Get GitHub Actions cache retention limit for an organization
- [ ] `PUT /organizations/{org}/actions/cache/retention-limit` — Set GitHub Actions cache retention limit for an organization
- [ ] `GET /organizations/{org}/actions/cache/storage-limit` — Get GitHub Actions cache storage limit for an organization
- [ ] `PUT /organizations/{org}/actions/cache/storage-limit` — Set GitHub Actions cache storage limit for an organization
- [ ] `GET /orgs/{org}/actions/cache/usage` — Get GitHub Actions cache usage for an organization
- [ ] `GET /orgs/{org}/actions/cache/usage-by-repository` — List repositories with GitHub Actions cache usage for an organization
- [ ] `GET /orgs/{org}/actions/hosted-runners` — List GitHub-hosted runners for an organization
- [ ] `POST /orgs/{org}/actions/hosted-runners` — Create a GitHub-hosted runner for an organization
- [ ] `GET /orgs/{org}/actions/hosted-runners/images/custom` — List custom images for an organization
- [ ] `GET /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}` — Get a custom image definition for GitHub Actions Hosted Runners
- [ ] `DELETE /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}` — Delete a custom image from the organization
- [ ] `GET /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions` — List image versions of a custom image for an organization
- [ ] `GET /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version}` — Get an image version of a custom image for GitHub Actions Hosted Runners
- [ ] `DELETE /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version}` — Delete an image version of custom image from the organization
- [ ] `GET /orgs/{org}/actions/hosted-runners/images/github-owned` — Get GitHub-owned images for GitHub-hosted runners in an organization
- [ ] `GET /orgs/{org}/actions/hosted-runners/images/partner` — Get partner images for GitHub-hosted runners in an organization
- [ ] `GET /orgs/{org}/actions/hosted-runners/limits` — Get limits on GitHub-hosted runners for an organization
- [ ] `GET /orgs/{org}/actions/hosted-runners/machine-sizes` — Get GitHub-hosted runners machine specs for an organization
- [ ] `GET /orgs/{org}/actions/hosted-runners/platforms` — Get platforms for GitHub-hosted runners in an organization
- [ ] `GET /orgs/{org}/actions/hosted-runners/{hosted_runner_id}` — Get a GitHub-hosted runner for an organization
- [ ] `PATCH /orgs/{org}/actions/hosted-runners/{hosted_runner_id}` — Update a GitHub-hosted runner for an organization
- [ ] `DELETE /orgs/{org}/actions/hosted-runners/{hosted_runner_id}` — Delete a GitHub-hosted runner for an organization
- [ ] `GET /orgs/{org}/actions/permissions` — Get GitHub Actions permissions for an organization
- [ ] `PUT /orgs/{org}/actions/permissions` — Set GitHub Actions permissions for an organization
- [ ] `GET /orgs/{org}/actions/permissions/artifact-and-log-retention` — Get artifact and log retention settings for an organization
- [ ] `PUT /orgs/{org}/actions/permissions/artifact-and-log-retention` — Set artifact and log retention settings for an organization
- [ ] `GET /orgs/{org}/actions/permissions/fork-pr-contributor-approval` — Get fork PR contributor approval permissions for an organization
- [ ] `PUT /orgs/{org}/actions/permissions/fork-pr-contributor-approval` — Set fork PR contributor approval permissions for an organization
- [ ] `GET /orgs/{org}/actions/permissions/fork-pr-workflows-private-repos` — Get private repo fork PR workflow settings for an organization
- [ ] `PUT /orgs/{org}/actions/permissions/fork-pr-workflows-private-repos` — Set private repo fork PR workflow settings for an organization
- [ ] `GET /orgs/{org}/actions/permissions/repositories` — List selected repositories enabled for GitHub Actions in an organization
- [ ] `PUT /orgs/{org}/actions/permissions/repositories` — Set selected repositories enabled for GitHub Actions in an organization
- [ ] `PUT /orgs/{org}/actions/permissions/repositories/{repository_id}` — Enable a selected repository for GitHub Actions in an organization
- [ ] `DELETE /orgs/{org}/actions/permissions/repositories/{repository_id}` — Disable a selected repository for GitHub Actions in an organization
- [ ] `GET /orgs/{org}/actions/permissions/selected-actions` — Get allowed actions and reusable workflows for an organization
- [ ] `PUT /orgs/{org}/actions/permissions/selected-actions` — Set allowed actions and reusable workflows for an organization
- [ ] `GET /orgs/{org}/actions/permissions/self-hosted-runners` — Get self-hosted runners settings for an organization
- [ ] `PUT /orgs/{org}/actions/permissions/self-hosted-runners` — Set self-hosted runners settings for an organization
- [ ] `GET /orgs/{org}/actions/permissions/self-hosted-runners/repositories` — List repositories allowed to use self-hosted runners in an organization
- [ ] `PUT /orgs/{org}/actions/permissions/self-hosted-runners/repositories` — Set repositories allowed to use self-hosted runners in an organization
- [ ] `PUT /orgs/{org}/actions/permissions/self-hosted-runners/repositories/{repository_id}` — Add a repository to the list of repositories allowed to use self-hosted runners in an organization
- [ ] `DELETE /orgs/{org}/actions/permissions/self-hosted-runners/repositories/{repository_id}` — Remove a repository from the list of repositories allowed to use self-hosted runners in an organization
- [ ] `GET /orgs/{org}/actions/permissions/workflow` — Get default workflow permissions for an organization
- [ ] `PUT /orgs/{org}/actions/permissions/workflow` — Set default workflow permissions for an organization
- [ ] `GET /orgs/{org}/actions/policies` — List organization Actions policies
- [ ] `POST /orgs/{org}/actions/policies` — Create an organization Actions policy
- [ ] `GET /orgs/{org}/actions/policies/{policy_id}` — Get an organization Actions policy
- [ ] `PUT /orgs/{org}/actions/policies/{policy_id}` — Update an organization Actions policy
- [ ] `DELETE /orgs/{org}/actions/policies/{policy_id}` — Delete an organization Actions policy
- [ ] `GET /orgs/{org}/actions/runner-groups` — List self-hosted runner groups for an organization
- [ ] `POST /orgs/{org}/actions/runner-groups` — Create a self-hosted runner group for an organization
- [ ] `GET /orgs/{org}/actions/runner-groups/{runner_group_id}` — Get a self-hosted runner group for an organization
- [ ] `PATCH /orgs/{org}/actions/runner-groups/{runner_group_id}` — Update a self-hosted runner group for an organization
- [ ] `DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}` — Delete a self-hosted runner group from an organization
- [ ] `GET /orgs/{org}/actions/runner-groups/{runner_group_id}/hosted-runners` — List GitHub-hosted runners in a group for an organization
- [ ] `GET /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories` — List repository access to a self-hosted runner group in an organization
- [ ] `PUT /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories` — Set repository access for a self-hosted runner group in an organization
- [ ] `PUT /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories/{repository_id}` — Add repository access to a self-hosted runner group in an organization
- [ ] `DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories/{repository_id}` — Remove repository access to a self-hosted runner group in an organization
- [ ] `GET /orgs/{org}/actions/runner-groups/{runner_group_id}/runners` — List self-hosted runners in a group for an organization
- [ ] `PUT /orgs/{org}/actions/runner-groups/{runner_group_id}/runners` — Set self-hosted runners in a group for an organization
- [ ] `PUT /orgs/{org}/actions/runner-groups/{runner_group_id}/runners/{runner_id}` — Add a self-hosted runner to a group for an organization
- [ ] `DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}/runners/{runner_id}` — Remove a self-hosted runner from a group for an organization
- [ ] `GET /orgs/{org}/actions/runners` — List self-hosted runners for an organization
- [ ] `GET /orgs/{org}/actions/runners/deprecations/{version}` — Get runner version end-of-life schedule for an organization
- [ ] `GET /orgs/{org}/actions/runners/downloads` — List runner applications for an organization
- [ ] `POST /orgs/{org}/actions/runners/generate-jitconfig` — Create configuration for a just-in-time runner for an organization
- [ ] `POST /orgs/{org}/actions/runners/registration-token` — Create a registration token for an organization
- [ ] `POST /orgs/{org}/actions/runners/remove-token` — Create a remove token for an organization
- [ ] `GET /orgs/{org}/actions/runners/{runner_id}` — Get a self-hosted runner for an organization
- [ ] `DELETE /orgs/{org}/actions/runners/{runner_id}` — Delete a self-hosted runner from an organization
- [ ] `GET /orgs/{org}/actions/runners/{runner_id}/labels` — List labels for a self-hosted runner for an organization
- [ ] `POST /orgs/{org}/actions/runners/{runner_id}/labels` — Add custom labels to a self-hosted runner for an organization
- [ ] `PUT /orgs/{org}/actions/runners/{runner_id}/labels` — Set custom labels for a self-hosted runner for an organization
- [ ] `DELETE /orgs/{org}/actions/runners/{runner_id}/labels` — Remove all custom labels from a self-hosted runner for an organization
- [ ] `DELETE /orgs/{org}/actions/runners/{runner_id}/labels/{name}` — Remove a custom label from a self-hosted runner for an organization
- [ ] `GET /orgs/{org}/actions/secrets` — List organization secrets
- [ ] `GET /orgs/{org}/actions/secrets/public-key` — Get an organization public key
- [ ] `GET /orgs/{org}/actions/secrets/{secret_name}` — Get an organization secret
- [ ] `PUT /orgs/{org}/actions/secrets/{secret_name}` — Create or update an organization secret
- [ ] `DELETE /orgs/{org}/actions/secrets/{secret_name}` — Delete an organization secret
- [ ] `GET /orgs/{org}/actions/secrets/{secret_name}/repositories` — List selected repositories for an organization secret
- [ ] `PUT /orgs/{org}/actions/secrets/{secret_name}/repositories` — Set selected repositories for an organization secret
- [ ] `PUT /orgs/{org}/actions/secrets/{secret_name}/repositories/{repository_id}` — Add selected repository to an organization secret
- [ ] `DELETE /orgs/{org}/actions/secrets/{secret_name}/repositories/{repository_id}` — Remove selected repository from an organization secret
- [ ] `GET /orgs/{org}/actions/variables` — List organization variables
- [ ] `POST /orgs/{org}/actions/variables` — Create an organization variable
- [ ] `GET /orgs/{org}/actions/variables/{name}` — Get an organization variable
- [ ] `PATCH /orgs/{org}/actions/variables/{name}` — Update an organization variable
- [ ] `DELETE /orgs/{org}/actions/variables/{name}` — Delete an organization variable
- [ ] `GET /orgs/{org}/actions/variables/{name}/repositories` — List selected repositories for an organization variable
- [ ] `PUT /orgs/{org}/actions/variables/{name}/repositories` — Set selected repositories for an organization variable
- [ ] `PUT /orgs/{org}/actions/variables/{name}/repositories/{repository_id}` — Add selected repository to an organization variable
- [ ] `DELETE /orgs/{org}/actions/variables/{name}/repositories/{repository_id}` — Remove selected repository from an organization variable
- [x] ✅ `GET /repos/{owner}/{repo}/actions/artifacts` — List artifacts for a repository → `actions.artifacts(_:_:named:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/artifacts/{artifact_id}` — Get an artifact → `actions.artifact(id:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/actions/artifacts/{artifact_id}` — Delete an artifact → `actions.deleteArtifact(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/artifacts/{artifact_id}/{archive_format}` — Download an artifact → `actions.downloadArtifact(id:in:_:)`
- [ ] `GET /repos/{owner}/{repo}/actions/cache/retention-limit` — Get GitHub Actions cache retention limit for a repository
- [ ] `PUT /repos/{owner}/{repo}/actions/cache/retention-limit` — Set GitHub Actions cache retention limit for a repository
- [ ] `GET /repos/{owner}/{repo}/actions/cache/storage-limit` — Get GitHub Actions cache storage limit for a repository
- [ ] `PUT /repos/{owner}/{repo}/actions/cache/storage-limit` — Set GitHub Actions cache storage limit for a repository
- [ ] `GET /repos/{owner}/{repo}/actions/cache/usage` — Get GitHub Actions cache usage for a repository
- [ ] `GET /repos/{owner}/{repo}/actions/caches` — List GitHub Actions caches for a repository
- [ ] `DELETE /repos/{owner}/{repo}/actions/caches` — Delete GitHub Actions caches for a repository (using a cache key)
- [ ] `DELETE /repos/{owner}/{repo}/actions/caches/{cache_id}` — Delete a GitHub Actions cache for a repository (using a cache ID)
- [ ] `GET /repos/{owner}/{repo}/actions/concurrency_groups` — List concurrency groups for a repository
- [ ] `GET /repos/{owner}/{repo}/actions/concurrency_groups/{concurrency_group_name}` — Get a concurrency group for a repository
- [x] ✅ `GET /repos/{owner}/{repo}/actions/jobs/{job_id}` — Get a job for a workflow run → `actions.job(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/jobs/{job_id}/logs` — Download job logs for a workflow run → `actions.jobLogs(id:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/actions/jobs/{job_id}/rerun` — Re-run a job from a workflow run → `actions.rerunJob(id:in:_:debugLogging:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/jobs/{job_id}/steps/{step_number}/logs` — Download step logs for a workflow run job → `actions.stepLogs(_:ofJob:in:_:)`
- [ ] `GET /repos/{owner}/{repo}/actions/oidc/customization/sub` — Get the customization template for an OIDC subject claim for a repository
- [ ] `PUT /repos/{owner}/{repo}/actions/oidc/customization/sub` — Set the customization template for an OIDC subject claim for a repository
- [ ] `GET /repos/{owner}/{repo}/actions/organization-secrets` — List repository organization secrets
- [ ] `GET /repos/{owner}/{repo}/actions/organization-variables` — List repository organization variables
- [ ] `GET /repos/{owner}/{repo}/actions/permissions` — Get GitHub Actions permissions for a repository
- [ ] `PUT /repos/{owner}/{repo}/actions/permissions` — Set GitHub Actions permissions for a repository
- [ ] `GET /repos/{owner}/{repo}/actions/permissions/access` — Get the level of access for workflows outside of the repository
- [ ] `PUT /repos/{owner}/{repo}/actions/permissions/access` — Set the level of access for workflows outside of the repository
- [ ] `GET /repos/{owner}/{repo}/actions/permissions/artifact-and-log-retention` — Get artifact and log retention settings for a repository
- [ ] `PUT /repos/{owner}/{repo}/actions/permissions/artifact-and-log-retention` — Set artifact and log retention settings for a repository
- [ ] `GET /repos/{owner}/{repo}/actions/permissions/fork-pr-contributor-approval` — Get fork PR contributor approval permissions for a repository
- [ ] `PUT /repos/{owner}/{repo}/actions/permissions/fork-pr-contributor-approval` — Set fork PR contributor approval permissions for a repository
- [ ] `GET /repos/{owner}/{repo}/actions/permissions/fork-pr-workflows-private-repos` — Get private repo fork PR workflow settings for a repository
- [ ] `PUT /repos/{owner}/{repo}/actions/permissions/fork-pr-workflows-private-repos` — Set private repo fork PR workflow settings for a repository
- [ ] `GET /repos/{owner}/{repo}/actions/permissions/selected-actions` — Get allowed actions and reusable workflows for a repository
- [ ] `PUT /repos/{owner}/{repo}/actions/permissions/selected-actions` — Set allowed actions and reusable workflows for a repository
- [ ] `GET /repos/{owner}/{repo}/actions/permissions/workflow` — Get default workflow permissions for a repository
- [ ] `PUT /repos/{owner}/{repo}/actions/permissions/workflow` — Set default workflow permissions for a repository
- [ ] `GET /repos/{owner}/{repo}/actions/policies` — List repository Actions policies
- [ ] `POST /repos/{owner}/{repo}/actions/policies` — Create a repository Actions policy
- [ ] `GET /repos/{owner}/{repo}/actions/policies/{policy_id}` — Get a repository Actions policy
- [ ] `PUT /repos/{owner}/{repo}/actions/policies/{policy_id}` — Update a repository Actions policy
- [ ] `DELETE /repos/{owner}/{repo}/actions/policies/{policy_id}` — Delete a repository Actions policy
- [ ] `GET /repos/{owner}/{repo}/actions/runners` — List self-hosted runners for a repository
- [ ] `GET /repos/{owner}/{repo}/actions/runners/deprecations/{version}` — Get runner version end-of-life schedule for a repository
- [ ] `GET /repos/{owner}/{repo}/actions/runners/downloads` — List runner applications for a repository
- [ ] `POST /repos/{owner}/{repo}/actions/runners/generate-jitconfig` — Create configuration for a just-in-time runner for a repository
- [ ] `POST /repos/{owner}/{repo}/actions/runners/registration-token` — Create a registration token for a repository
- [ ] `POST /repos/{owner}/{repo}/actions/runners/remove-token` — Create a remove token for a repository
- [ ] `GET /repos/{owner}/{repo}/actions/runners/{runner_id}` — Get a self-hosted runner for a repository
- [ ] `DELETE /repos/{owner}/{repo}/actions/runners/{runner_id}` — Delete a self-hosted runner from a repository
- [ ] `GET /repos/{owner}/{repo}/actions/runners/{runner_id}/labels` — List labels for a self-hosted runner for a repository
- [ ] `POST /repos/{owner}/{repo}/actions/runners/{runner_id}/labels` — Add custom labels to a self-hosted runner for a repository
- [ ] `PUT /repos/{owner}/{repo}/actions/runners/{runner_id}/labels` — Set custom labels for a self-hosted runner for a repository
- [ ] `DELETE /repos/{owner}/{repo}/actions/runners/{runner_id}/labels` — Remove all custom labels from a self-hosted runner for a repository
- [ ] `DELETE /repos/{owner}/{repo}/actions/runners/{runner_id}/labels/{name}` — Remove a custom label from a self-hosted runner for a repository
- [x] ✅ `GET /repos/{owner}/{repo}/actions/runs` — List workflow runs for a repository → `actions.runs(_:_:matching:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/runs/{run_id}` — Get a workflow run → `actions.run(id:attempt:in:_:excludingPullRequests:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/actions/runs/{run_id}` — Delete a workflow run → `actions.deleteRun(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/runs/{run_id}/approvals` — Get the review history for a workflow run → `actions.deploymentReviews(ofRun:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/actions/runs/{run_id}/approve` — Approve a workflow run for a fork pull request → `actions.approveRun(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/runs/{run_id}/artifacts` — List workflow run artifacts → `actions.artifacts(ofRun:in:_:named:ascending:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}` — Get a workflow run attempt → `actions.run(id:attempt:in:_:excludingPullRequests:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/jobs` — List jobs for a workflow run attempt → `actions.jobs(ofRun:attempt:in:_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/logs` — Download workflow run attempt logs → `actions.runLogs(id:attempt:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/actions/runs/{run_id}/cancel` — Cancel a workflow run → `actions.cancelRun(id:in:_:force:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/runs/{run_id}/concurrency_groups` — List concurrency groups for a workflow run → `actions.concurrencyGroups(ofRun:in:_:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/actions/runs/{run_id}/deployment_protection_rule` — Review custom deployment protection rules for a workflow run → `actions.reviewDeploymentProtectionRule(ofRun:in:_:environment:state:comment:)`
- [x] ✅ `POST /repos/{owner}/{repo}/actions/runs/{run_id}/force-cancel` — Force cancel a workflow run → `actions.cancelRun(id:in:_:force:)` with `force: true`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/runs/{run_id}/jobs` — List jobs for a workflow run → `actions.jobs(ofRun:in:_:includingEarlierAttempts:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/runs/{run_id}/logs` — Download workflow run logs → `actions.runLogs(id:attempt:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/actions/runs/{run_id}/logs` — Delete workflow run logs → `actions.deleteRunLogs(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/runs/{run_id}/pending_deployments` — Get pending deployments for a workflow run → `actions.pendingDeployments(ofRun:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/actions/runs/{run_id}/pending_deployments` — Review pending deployments for a workflow run → `actions.reviewPendingDeployments(ofRun:in:_:environmentIDs:state:comment:)`
- [x] ✅ `POST /repos/{owner}/{repo}/actions/runs/{run_id}/rerun` — Re-run a workflow → `actions.rerun(id:in:_:failedJobsOnly:debugLogging:)`
- [x] ✅ `POST /repos/{owner}/{repo}/actions/runs/{run_id}/rerun-failed-jobs` — Re-run failed jobs from a workflow run → `actions.rerun(id:in:_:failedJobsOnly:debugLogging:)` with `failedJobsOnly: true`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/runs/{run_id}/timing` — Get workflow run usage → `actions.runUsage(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/secrets` — List repository secrets → `actions.secrets(_:_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/secrets/public-key` — Get a repository public key → `actions.secretsPublicKey(_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/secrets/{secret_name}` — Get a repository secret → `actions.secret(_:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/actions/secrets/{secret_name}` — Create or update a repository secret → `actions.setSecret(_:to:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/actions/secrets/{secret_name}` — Delete a repository secret → `actions.deleteSecret(_:in:_:)`
- [ ] `GET /repos/{owner}/{repo}/actions/variables` — List repository variables
- [ ] `POST /repos/{owner}/{repo}/actions/variables` — Create a repository variable
- [ ] `GET /repos/{owner}/{repo}/actions/variables/{name}` — Get a repository variable
- [ ] `PATCH /repos/{owner}/{repo}/actions/variables/{name}` — Update a repository variable
- [ ] `DELETE /repos/{owner}/{repo}/actions/variables/{name}` — Delete a repository variable
- [x] ✅ `GET /repos/{owner}/{repo}/actions/workflows` — List repository workflows → `actions.workflows(_:_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/workflows/{workflow_id}` — Get a workflow → `actions.workflow(_:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/actions/workflows/{workflow_id}/disable` — Disable a workflow → `actions.disableWorkflow(_:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/actions/workflows/{workflow_id}/dispatches` — Create a workflow dispatch event → `actions.dispatchWorkflow(_:in:_:ref:inputs:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/actions/workflows/{workflow_id}/enable` — Enable a workflow → `actions.enableWorkflow(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/workflows/{workflow_id}/runs` — List workflow runs for a workflow → `actions.runs(of:in:_:matching:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/actions/workflows/{workflow_id}/timing` — Get workflow usage → `actions.workflowUsage(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/environments/{environment_name}/secrets` — List environment secrets → `actions.secrets(ofEnvironment:in:_:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/environments/{environment_name}/secrets/public-key` — Get an environment public key → `actions.secretsPublicKey(ofEnvironment:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}` — Get an environment secret → `actions.secret(_:ofEnvironment:in:_:)`
- [x] ✅ `PUT /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}` — Create or update an environment secret → `actions.setSecret(_:to:ofEnvironment:in:_:)`
- [x] ✅ `DELETE /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}` — Delete an environment secret → `actions.deleteSecret(_:ofEnvironment:in:_:)`
- [ ] `GET /repos/{owner}/{repo}/environments/{environment_name}/variables` — List environment variables
- [ ] `POST /repos/{owner}/{repo}/environments/{environment_name}/variables` — Create an environment variable
- [ ] `GET /repos/{owner}/{repo}/environments/{environment_name}/variables/{name}` — Get an environment variable
- [ ] `PATCH /repos/{owner}/{repo}/environments/{environment_name}/variables/{name}` — Update an environment variable
- [ ] `DELETE /repos/{owner}/{repo}/environments/{environment_name}/variables/{name}` — Delete an environment variable

### agent-automations

0/20 done · milestone M4

- [ ] `GET /agents/automations` — List automations for user
- [ ] `GET /agents/repos/{owner}/{repo}/automation-tags` — List automation tags in a repository
- [ ] `POST /agents/repos/{owner}/{repo}/automation-tags` — Create an automation tag in a repository
- [ ] `GET /agents/repos/{owner}/{repo}/automation-tags/{tag_id}` — Get an automation tag in a repository
- [ ] `PATCH /agents/repos/{owner}/{repo}/automation-tags/{tag_id}` — Update an automation tag in a repository
- [ ] `DELETE /agents/repos/{owner}/{repo}/automation-tags/{tag_id}` — Delete an automation tag in a repository
- [ ] `GET /agents/repos/{owner}/{repo}/automations` — List automations for a repository
- [ ] `POST /agents/repos/{owner}/{repo}/automations` — Create an automation for a repository
- [ ] `GET /agents/repos/{owner}/{repo}/automations/available-tools` — List available automation tools for a repository
- [ ] `GET /agents/repos/{owner}/{repo}/automations/available-triggers` — List available automation triggers for a repository
- [ ] `GET /agents/repos/{owner}/{repo}/automations/configuration` — Get repository automation configuration
- [ ] `GET /agents/repos/{owner}/{repo}/automations/{automation_id}` — Get an automation
- [ ] `PATCH /agents/repos/{owner}/{repo}/automations/{automation_id}` — Update an automation
- [ ] `DELETE /agents/repos/{owner}/{repo}/automations/{automation_id}` — Delete an automation
- [ ] `GET /agents/repos/{owner}/{repo}/automations/{automation_id}/revisions` — List revisions for an automation
- [ ] `GET /agents/repos/{owner}/{repo}/automations/{automation_id}/revisions/{revision_id}` — Get an automation revision
- [ ] `PUT /agents/repos/{owner}/{repo}/automations/{automation_id}/tags/{tag_id}` — Attach an automation tag
- [ ] `DELETE /agents/repos/{owner}/{repo}/automations/{automation_id}/tags/{tag_id}` — Detach an automation tag
- [ ] `GET /agents/repos/{owner}/{repo}/automations/{automation_id}/tasks` — List tasks for an automation in a repository
- [ ] `POST /agents/repos/{owner}/{repo}/automations/{automation_id}/tasks` — Run an automation

### agent-merge

0/3 done · milestone M4

- [ ] `GET /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge` — Get Agent Merge configuration for a pull request
- [ ] `PUT /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge` — Update Agent Merge configuration for a pull request
- [ ] `DELETE /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge` — Disable Agent Merge for a pull request

### agent-tasks

0/5 done · milestone M4

- [ ] `GET /agents/repos/{owner}/{repo}/tasks` — List tasks for repository
- [ ] `POST /agents/repos/{owner}/{repo}/tasks` — Start a task
- [ ] `GET /agents/repos/{owner}/{repo}/tasks/{task_id}` — Get a task by repo
- [ ] `GET /agents/tasks` — List tasks
- [ ] `GET /agents/tasks/{task_id}` — Get a task by ID

### agents

0/30 done · milestone M4

- [ ] `GET /orgs/{org}/agents/secrets` — List organization secrets
- [ ] `GET /orgs/{org}/agents/secrets/public-key` — Get an organization public key
- [ ] `GET /orgs/{org}/agents/secrets/{secret_name}` — Get an organization secret
- [ ] `PUT /orgs/{org}/agents/secrets/{secret_name}` — Create or update an organization secret
- [ ] `DELETE /orgs/{org}/agents/secrets/{secret_name}` — Delete an organization secret
- [ ] `GET /orgs/{org}/agents/secrets/{secret_name}/repositories` — List selected repositories for an organization secret
- [ ] `PUT /orgs/{org}/agents/secrets/{secret_name}/repositories` — Set selected repositories for an organization secret
- [ ] `PUT /orgs/{org}/agents/secrets/{secret_name}/repositories/{repository_id}` — Add selected repository to an organization secret
- [ ] `DELETE /orgs/{org}/agents/secrets/{secret_name}/repositories/{repository_id}` — Remove selected repository from an organization secret
- [ ] `GET /orgs/{org}/agents/variables` — List organization variables
- [ ] `POST /orgs/{org}/agents/variables` — Create an organization variable
- [ ] `GET /orgs/{org}/agents/variables/{name}` — Get an organization variable
- [ ] `PATCH /orgs/{org}/agents/variables/{name}` — Update an organization variable
- [ ] `DELETE /orgs/{org}/agents/variables/{name}` — Delete an organization variable
- [ ] `GET /orgs/{org}/agents/variables/{name}/repositories` — List selected repositories for an organization variable
- [ ] `PUT /orgs/{org}/agents/variables/{name}/repositories` — Set selected repositories for an organization variable
- [ ] `PUT /orgs/{org}/agents/variables/{name}/repositories/{repository_id}` — Add selected repository to an organization variable
- [ ] `DELETE /orgs/{org}/agents/variables/{name}/repositories/{repository_id}` — Remove selected repository from an organization variable
- [ ] `GET /repos/{owner}/{repo}/agents/organization-secrets` — List repository organization secrets
- [ ] `GET /repos/{owner}/{repo}/agents/organization-variables` — List repository organization variables
- [ ] `GET /repos/{owner}/{repo}/agents/secrets` — List repository secrets
- [ ] `GET /repos/{owner}/{repo}/agents/secrets/public-key` — Get a repository public key
- [ ] `GET /repos/{owner}/{repo}/agents/secrets/{secret_name}` — Get a repository secret
- [ ] `PUT /repos/{owner}/{repo}/agents/secrets/{secret_name}` — Create or update a repository secret
- [ ] `DELETE /repos/{owner}/{repo}/agents/secrets/{secret_name}` — Delete a repository secret
- [ ] `GET /repos/{owner}/{repo}/agents/variables` — List repository variables
- [ ] `POST /repos/{owner}/{repo}/agents/variables` — Create a repository variable
- [ ] `GET /repos/{owner}/{repo}/agents/variables/{name}` — Get a repository variable
- [ ] `PATCH /repos/{owner}/{repo}/agents/variables/{name}` — Update a repository variable
- [ ] `DELETE /repos/{owner}/{repo}/agents/variables/{name}` — Delete a repository variable

### apps

17/37 done · milestone M4

- [x] ✅ `GET /app` — Get the authenticated app → `apps.authenticatedApp()`
- [ ] `POST /app-manifests/{code}/conversions` — Create a GitHub App from a manifest
- [ ] `GET /app/hook/config` — Get a webhook configuration for an app
- [ ] `PATCH /app/hook/config` — Update a webhook configuration for an app
- [ ] `GET /app/hook/deliveries` — List deliveries for an app webhook
- [ ] `GET /app/hook/deliveries/{delivery_id}` — Get a delivery for an app webhook
- [ ] `POST /app/hook/deliveries/{delivery_id}/attempts` — Redeliver a delivery for an app webhook
- [ ] `GET /app/installation-requests` — List installation requests for the authenticated app
- [x] ✅ `GET /app/installations` — List installations for the authenticated app → `apps.installations()`
- [x] ✅ `GET /app/installations/{installation_id}` — Get an installation for the authenticated app → `apps.installation(id:)`
- [x] ✅ `DELETE /app/installations/{installation_id}` — Delete an installation for the authenticated app → `apps.deleteInstallation(id:)`
- [x] ✅ `POST /app/installations/{installation_id}/access_tokens` — Create an installation access token for an app → `apps.createInstallationAccessToken(installationID:options:)`, `InstallationAuthenticator`
- [x] ✅ `PUT /app/installations/{installation_id}/suspended` — Suspend an app installation → `apps.suspendInstallation(id:)`
- [x] ✅ `DELETE /app/installations/{installation_id}/suspended` — Unsuspend an app installation → `apps.unsuspendInstallation(id:)`
- [x] ✅ `DELETE /applications/{client_id}/grant` — Delete an app authorization → `oauthApplication(…).deleteGrant(_:)`
- [x] ✅ `POST /applications/{client_id}/token` — Check a token → `oauthApplication(clientID:clientSecret:).checkToken(_:)`
- [x] ✅ `PATCH /applications/{client_id}/token` — Reset a token → `oauthApplication(…).resetToken(_:)`
- [x] ✅ `DELETE /applications/{client_id}/token` — Delete an app token → `oauthApplication(…).deleteToken(_:)`
- [ ] `POST /applications/{client_id}/token/scoped` — Create a scoped access token
- [x] ✅ `GET /apps/{app_slug}` — Get an app → `apps.app(slug:)`
- [ ] `GET /installation/repositories` — List repositories accessible to the app installation
- [x] ✅ `DELETE /installation/token` — Revoke an installation access token → `apps.revokeInstallationAccessToken()`
- [ ] `GET /marketplace_listing/accounts/{account_id}` — Get a subscription plan for an account
- [ ] `GET /marketplace_listing/plans` — List plans
- [ ] `GET /marketplace_listing/plans/{plan_id}/accounts` — List accounts for a plan
- [ ] `GET /marketplace_listing/stubbed/accounts/{account_id}` — Get a subscription plan for an account (stubbed)
- [ ] `GET /marketplace_listing/stubbed/plans` — List plans (stubbed)
- [ ] `GET /marketplace_listing/stubbed/plans/{plan_id}/accounts` — List accounts for a plan (stubbed)
- [x] ✅ `GET /orgs/{org}/installation` — Get an organization installation for the authenticated app → `apps.installation(organization:)`
- [x] ✅ `GET /repos/{owner}/{repo}/installation` — Get a repository installation for the authenticated app → `apps.installation(owner:repository:)`
- [x] ✅ `GET /user/installations` — List app installations accessible to the user access token → `apps.installationsForAuthenticatedUser()`
- [ ] `GET /user/installations/{installation_id}/repositories` — List repositories accessible to the user access token
- [ ] `PUT /user/installations/{installation_id}/repositories/{repository_id}` — Add a repository to an app installation
- [ ] `DELETE /user/installations/{installation_id}/repositories/{repository_id}` — Remove a repository from an app installation
- [ ] `GET /user/marketplace_purchases` — List subscriptions for the authenticated user
- [ ] `GET /user/marketplace_purchases/stubbed` — List subscriptions for the authenticated user (stubbed)
- [x] ✅ `GET /users/{username}/installation` — Get a user installation for the authenticated app → `apps.installation(user:)`

### checks

12/12 done · milestone M4

- [x] ✅ `POST /repos/{owner}/{repo}/check-runs` — Create a check run → `checks.createRun(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/check-runs/{check_run_id}` — Get a check run → `checks.run(id:in:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/check-runs/{check_run_id}` — Update a check run → `checks.updateRun(id:in:_:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/check-runs/{check_run_id}/annotations` — List check run annotations → `checks.annotations(ofRun:in:_:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/check-runs/{check_run_id}/rerequest` — Rerequest a check run → `checks.rerequestRun(id:in:_:)`
- [x] ✅ `POST /repos/{owner}/{repo}/check-suites` — Create a check suite → `checks.createSuite(headSHA:in:_:)`
- [x] ✅ `PATCH /repos/{owner}/{repo}/check-suites/preferences` — Update repository preferences for check suites → `checks.setSuitePreferences(_:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/check-suites/{check_suite_id}` — Get a check suite → `checks.suite(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/check-suites/{check_suite_id}/check-runs` — List check runs in a check suite → `checks.runs(inSuite:in:_:matching:perPage:)`
- [x] ✅ `POST /repos/{owner}/{repo}/check-suites/{check_suite_id}/rerequest` — Rerequest a check suite → `checks.rerequestSuite(id:in:_:)`
- [x] ✅ `GET /repos/{owner}/{repo}/commits/{ref}/check-runs` — List check runs for a Git reference → `checks.runs(for:in:_:matching:appID:perPage:)`
- [x] ✅ `GET /repos/{owner}/{repo}/commits/{ref}/check-suites` — List check suites for a Git reference → `checks.suites(for:in:_:appID:checkName:perPage:)`

### hosted-compute

0/6 done · milestone M4

- [ ] `GET /orgs/{org}/settings/network-configurations` — List hosted compute network configurations for an organization
- [ ] `POST /orgs/{org}/settings/network-configurations` — Create a hosted compute network configuration for an organization
- [ ] `GET /orgs/{org}/settings/network-configurations/{network_configuration_id}` — Get a hosted compute network configuration for an organization
- [ ] `PATCH /orgs/{org}/settings/network-configurations/{network_configuration_id}` — Update a hosted compute network configuration for an organization
- [ ] `DELETE /orgs/{org}/settings/network-configurations/{network_configuration_id}` — Delete a hosted compute network configuration from an organization
- [ ] `GET /orgs/{org}/settings/network-settings/{network_settings_id}` — Get a hosted compute network settings resource for an organization

### oidc

0/8 done · milestone M4

- [ ] `GET /enterprises/{enterprise}/actions/oidc/customization/properties/repo` — List OIDC custom property inclusions for an enterprise
- [ ] `POST /enterprises/{enterprise}/actions/oidc/customization/properties/repo` — Create an OIDC custom property inclusion for an enterprise
- [ ] `DELETE /enterprises/{enterprise}/actions/oidc/customization/properties/repo/{custom_property_name}` — Delete an OIDC custom property inclusion for an enterprise
- [ ] `GET /orgs/{org}/actions/oidc/customization/properties/repo` — List OIDC custom property inclusions for an organization
- [ ] `POST /orgs/{org}/actions/oidc/customization/properties/repo` — Create an OIDC custom property inclusion for an organization
- [ ] `DELETE /orgs/{org}/actions/oidc/customization/properties/repo/{custom_property_name}` — Delete an OIDC custom property inclusion for an organization
- [ ] `GET /orgs/{org}/actions/oidc/customization/sub` — Get the customization template for an OIDC subject claim for an organization
- [ ] `PUT /orgs/{org}/actions/oidc/customization/sub` — Set the customization template for an OIDC subject claim for an organization

### packages

0/27 done · milestone M4

- [ ] `GET /orgs/{org}/docker/conflicts` — Get list of conflicting packages during Docker migration for organization
- [ ] `GET /orgs/{org}/packages` — List packages for an organization
- [ ] `GET /orgs/{org}/packages/{package_type}/{package_name}` — Get a package for an organization
- [ ] `DELETE /orgs/{org}/packages/{package_type}/{package_name}` — Delete a package for an organization
- [ ] `POST /orgs/{org}/packages/{package_type}/{package_name}/restore` — Restore a package for an organization
- [ ] `GET /orgs/{org}/packages/{package_type}/{package_name}/versions` — List package versions for a package owned by an organization
- [ ] `GET /orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}` — Get a package version for an organization
- [ ] `DELETE /orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}` — Delete package version for an organization
- [ ] `POST /orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore` — Restore package version for an organization
- [ ] `GET /user/docker/conflicts` — Get list of conflicting packages during Docker migration for authenticated-user
- [ ] `GET /user/packages` — List packages for the authenticated user's namespace
- [ ] `GET /user/packages/{package_type}/{package_name}` — Get a package for the authenticated user
- [ ] `DELETE /user/packages/{package_type}/{package_name}` — Delete a package for the authenticated user
- [ ] `POST /user/packages/{package_type}/{package_name}/restore` — Restore a package for the authenticated user
- [ ] `GET /user/packages/{package_type}/{package_name}/versions` — List package versions for a package owned by the authenticated user
- [ ] `GET /user/packages/{package_type}/{package_name}/versions/{package_version_id}` — Get a package version for the authenticated user
- [ ] `DELETE /user/packages/{package_type}/{package_name}/versions/{package_version_id}` — Delete a package version for the authenticated user
- [ ] `POST /user/packages/{package_type}/{package_name}/versions/{package_version_id}/restore` — Restore a package version for the authenticated user
- [ ] `GET /users/{username}/docker/conflicts` — Get list of conflicting packages during Docker migration for user
- [ ] `GET /users/{username}/packages` — List packages for a user
- [ ] `GET /users/{username}/packages/{package_type}/{package_name}` — Get a package for a user
- [ ] `DELETE /users/{username}/packages/{package_type}/{package_name}` — Delete a package for a user
- [ ] `POST /users/{username}/packages/{package_type}/{package_name}/restore` — Restore a package for a user
- [ ] `GET /users/{username}/packages/{package_type}/{package_name}/versions` — List package versions for a package owned by a user
- [ ] `GET /users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}` — Get a package version for a user
- [ ] `DELETE /users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}` — Delete package version for a user
- [ ] `POST /users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore` — Restore package version for a user

### private-registries

0/6 done · milestone M4

- [ ] `GET /orgs/{org}/private-registries` — List private registries for an organization
- [ ] `POST /orgs/{org}/private-registries` — Create a private registry for an organization
- [ ] `GET /orgs/{org}/private-registries/public-key` — Get private registries public key for an organization
- [ ] `GET /orgs/{org}/private-registries/{secret_name}` — Get a private registry for an organization
- [ ] `PATCH /orgs/{org}/private-registries/{secret_name}` — Update a private registry for an organization
- [ ] `DELETE /orgs/{org}/private-registries/{secret_name}` — Delete a private registry for an organization

### campaigns

0/5 done · milestone M5

- [ ] `GET /orgs/{org}/campaigns` — List campaigns for an organization
- [ ] `POST /orgs/{org}/campaigns` — Create a campaign for an organization
- [ ] `GET /orgs/{org}/campaigns/{campaign_number}` — Get a campaign for an organization
- [ ] `PATCH /orgs/{org}/campaigns/{campaign_number}` — Update a campaign
- [ ] `DELETE /orgs/{org}/campaigns/{campaign_number}` — Delete a campaign for an organization

### code-quality

0/4 done · milestone M5

- [ ] `GET /repos/{owner}/{repo}/code-quality/findings` — List code quality findings for a repository
- [ ] `GET /repos/{owner}/{repo}/code-quality/findings/{finding_number}` — Get a code quality finding
- [ ] `GET /repos/{owner}/{repo}/code-quality/setup` — Get a code quality setup configuration
- [ ] `PATCH /repos/{owner}/{repo}/code-quality/setup` — Update a code quality setup configuration

### code-scanning

0/26 done · milestone M5

- [ ] `GET /orgs/{org}/code-scanning/ai-scan` — Get the AI Scan setting for an organization
- [ ] `PATCH /orgs/{org}/code-scanning/ai-scan` — Update the AI Scan setting for an organization
- [ ] `GET /orgs/{org}/code-scanning/alerts` — List code scanning alerts for an organization
- [ ] `POST /repos/{owner}/{repo}/code-scanning/agentic-autofixes` — Send code scanning alerts to agentic autofix
- [ ] `GET /repos/{owner}/{repo}/code-scanning/ai-scan` — Get AI Scan enablement for a repository
- [ ] `PATCH /repos/{owner}/{repo}/code-scanning/ai-scan` — Update AI Scan enablement for a repository
- [ ] `GET /repos/{owner}/{repo}/code-scanning/alerts` — List code scanning alerts for a repository
- [ ] `GET /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}` — Get a code scanning alert
- [ ] `PATCH /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}` — Update a code scanning alert
- [ ] `GET /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix` — Get the status of an autofix for a code scanning alert
- [ ] `POST /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix` — Create an autofix for a code scanning alert
- [ ] `POST /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix/commits` — Commit an autofix for a code scanning alert
- [ ] `GET /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/instances` — List instances of a code scanning alert
- [ ] `GET /repos/{owner}/{repo}/code-scanning/analyses` — List code scanning analyses for a repository
- [ ] `GET /repos/{owner}/{repo}/code-scanning/analyses/{analysis_id}` — Get a code scanning analysis for a repository
- [ ] `DELETE /repos/{owner}/{repo}/code-scanning/analyses/{analysis_id}` — Delete a code scanning analysis from a repository
- [ ] `GET /repos/{owner}/{repo}/code-scanning/codeql/databases` — List CodeQL databases for a repository
- [ ] `GET /repos/{owner}/{repo}/code-scanning/codeql/databases/{language}` — Get a CodeQL database for a repository
- [ ] `DELETE /repos/{owner}/{repo}/code-scanning/codeql/databases/{language}` — Delete a CodeQL database
- [ ] `POST /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses` — Create a CodeQL variant analysis
- [ ] `GET /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses/{codeql_variant_analysis_id}` — Get the summary of a CodeQL variant analysis
- [ ] `GET /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses/{codeql_variant_analysis_id}/repos/{repo_owner}/{repo_name}` — Get the analysis status of a repository in a CodeQL variant analysis
- [ ] `GET /repos/{owner}/{repo}/code-scanning/default-setup` — Get a code scanning default setup configuration
- [ ] `PATCH /repos/{owner}/{repo}/code-scanning/default-setup` — Update a code scanning default setup configuration
- [ ] `POST /repos/{owner}/{repo}/code-scanning/sarifs` — Upload an analysis as SARIF data
- [ ] `GET /repos/{owner}/{repo}/code-scanning/sarifs/{sarif_id}` — Get information about a SARIF upload

### code-security

0/20 done · milestone M5

- [ ] `GET /enterprises/{enterprise}/code-security/configurations` — Get code security configurations for an enterprise
- [ ] `POST /enterprises/{enterprise}/code-security/configurations` — Create a code security configuration for an enterprise
- [ ] `GET /enterprises/{enterprise}/code-security/configurations/defaults` — Get default code security configurations for an enterprise
- [ ] `GET /enterprises/{enterprise}/code-security/configurations/{configuration_id}` — Retrieve a code security configuration of an enterprise
- [ ] `PATCH /enterprises/{enterprise}/code-security/configurations/{configuration_id}` — Update a custom code security configuration for an enterprise
- [ ] `DELETE /enterprises/{enterprise}/code-security/configurations/{configuration_id}` — Delete a code security configuration for an enterprise
- [ ] `POST /enterprises/{enterprise}/code-security/configurations/{configuration_id}/attach` — Attach an enterprise configuration to repositories
- [ ] `PUT /enterprises/{enterprise}/code-security/configurations/{configuration_id}/defaults` — Set a code security configuration as a default for an enterprise
- [ ] `GET /enterprises/{enterprise}/code-security/configurations/{configuration_id}/repositories` — Get repositories associated with an enterprise code security configuration
- [ ] `GET /orgs/{org}/code-security/configurations` — Get code security configurations for an organization
- [ ] `POST /orgs/{org}/code-security/configurations` — Create a code security configuration
- [ ] `GET /orgs/{org}/code-security/configurations/defaults` — Get default code security configurations
- [ ] `DELETE /orgs/{org}/code-security/configurations/detach` — Detach configurations from repositories
- [ ] `GET /orgs/{org}/code-security/configurations/{configuration_id}` — Get a code security configuration
- [ ] `PATCH /orgs/{org}/code-security/configurations/{configuration_id}` — Update a code security configuration
- [ ] `DELETE /orgs/{org}/code-security/configurations/{configuration_id}` — Delete a code security configuration
- [ ] `POST /orgs/{org}/code-security/configurations/{configuration_id}/attach` — Attach a configuration to repositories
- [ ] `PUT /orgs/{org}/code-security/configurations/{configuration_id}/defaults` — Set a code security configuration as a default for an organization
- [ ] `GET /orgs/{org}/code-security/configurations/{configuration_id}/repositories` — Get repositories associated with a code security configuration
- [ ] `GET /repos/{owner}/{repo}/code-security-configuration` — Get the code security configuration associated with a repository

### credentials

0/1 done · milestone M5

- [ ] `POST /credentials/revoke` — Revoke a list of credentials

### dependabot

0/30 done · milestone M5

- [ ] `GET /enterprises/{enterprise}/dependabot/alerts` — List Dependabot alerts for an enterprise
- [ ] `GET /enterprises/{enterprise}/dependabot/repository-access` — Lists the repositories Dependabot can access in an enterprise
- [ ] `PATCH /enterprises/{enterprise}/dependabot/repository-access` — Updates Dependabot's repository access list for an enterprise
- [ ] `PUT /enterprises/{enterprise}/dependabot/repository-access/default-level` — Set the default repository access level for Dependabot in an enterprise
- [ ] `GET /orgs/{org}/dependabot/alerts` — List Dependabot alerts for an organization
- [ ] `GET /orgs/{org}/dependabot/repository-access` — Lists the repositories Dependabot can access in an organization
- [ ] `PATCH /orgs/{org}/dependabot/repository-access` — Updates Dependabot's repository access list for an organization
- [ ] `PUT /orgs/{org}/dependabot/repository-access/default-level` — Set the default repository access level for Dependabot
- [ ] `GET /orgs/{org}/dependabot/secrets` — List organization secrets
- [ ] `GET /orgs/{org}/dependabot/secrets/public-key` — Get an organization public key
- [ ] `GET /orgs/{org}/dependabot/secrets/{secret_name}` — Get an organization secret
- [ ] `PUT /orgs/{org}/dependabot/secrets/{secret_name}` — Create or update an organization secret
- [ ] `DELETE /orgs/{org}/dependabot/secrets/{secret_name}` — Delete an organization secret
- [ ] `GET /orgs/{org}/dependabot/secrets/{secret_name}/repositories` — List selected repositories for an organization secret
- [ ] `PUT /orgs/{org}/dependabot/secrets/{secret_name}/repositories` — Set selected repositories for an organization secret
- [ ] `PUT /orgs/{org}/dependabot/secrets/{secret_name}/repositories/{repository_id}` — Add selected repository to an organization secret
- [ ] `DELETE /orgs/{org}/dependabot/secrets/{secret_name}/repositories/{repository_id}` — Remove selected repository from an organization secret
- [ ] `GET /repos/{owner}/{repo}/dependabot/alerts` — List Dependabot alerts for a repository
- [ ] `GET /repos/{owner}/{repo}/dependabot/alerts/{alert_number}` — Get a Dependabot alert
- [ ] `PATCH /repos/{owner}/{repo}/dependabot/alerts/{alert_number}` — Update a Dependabot alert
- [ ] `GET /repos/{owner}/{repo}/dependabot/runner-settings` — Get repository Dependabot runner settings
- [ ] `PUT /repos/{owner}/{repo}/dependabot/runner-settings` — Set repository Dependabot runner settings
- [ ] `GET /repos/{owner}/{repo}/dependabot/secrets` — List repository secrets
- [ ] `GET /repos/{owner}/{repo}/dependabot/secrets/public-key` — Get a repository public key
- [ ] `GET /repos/{owner}/{repo}/dependabot/secrets/{secret_name}` — Get a repository secret
- [ ] `PUT /repos/{owner}/{repo}/dependabot/secrets/{secret_name}` — Create or update a repository secret
- [ ] `DELETE /repos/{owner}/{repo}/dependabot/secrets/{secret_name}` — Delete a repository secret
- [ ] `POST /repos/{owner}/{repo}/dependabot/updates` — Trigger a Dependabot version update
- [ ] `POST /repos/{owner}/{repo}/dependabot/updates/multi-ecosystem-groups/{group_name}` — Trigger Dependabot version updates for a multi-ecosystem group
- [ ] `GET /repos/{owner}/{repo}/dependabot/updates/{update_job_id}` — Get a Dependabot version update job

### dependency-graph

0/4 done · milestone M5 · not counted: 1 deprecated

- [ ] `GET /repos/{owner}/{repo}/dependency-graph/compare/{basehead}` — Get a diff of the dependencies between commits
- [ ] ~~`GET /repos/{owner}/{repo}/dependency-graph/sbom` — Export a software bill of materials (SBOM) for a repository.~~
- [ ] `GET /repos/{owner}/{repo}/dependency-graph/sbom/fetch-report/{sbom_uuid}` — Fetch a software bill of materials (SBOM) for a repository.
- [ ] `GET /repos/{owner}/{repo}/dependency-graph/sbom/generate-report` — Request generation of a software bill of materials (SBOM) for a repository.
- [ ] `POST /repos/{owner}/{repo}/dependency-graph/snapshots` — Create a snapshot of dependencies for a repository

### secret-scanning

0/23 done · milestone M5

- [ ] `GET /orgs/{org}/secret-scanning/alerts` — List secret scanning alerts for an organization
- [ ] `GET /orgs/{org}/secret-scanning/custom-patterns` — List organization custom patterns
- [ ] `POST /orgs/{org}/secret-scanning/custom-patterns` — Bulk create organization custom patterns
- [ ] `DELETE /orgs/{org}/secret-scanning/custom-patterns` — Bulk delete organization custom patterns
- [ ] `POST /orgs/{org}/secret-scanning/custom-patterns/dry-runs` — Bulk dry run organization custom patterns
- [ ] `GET /orgs/{org}/secret-scanning/custom-patterns/dry-runs/{dry_run_id}` — Get bulk dry run status for organization custom patterns
- [ ] `DELETE /orgs/{org}/secret-scanning/custom-patterns/dry-runs/{dry_run_id}` — Cancel bulk dry run for organization custom patterns
- [ ] `PATCH /orgs/{org}/secret-scanning/custom-patterns/{pattern_id}` — Update an organization custom pattern
- [ ] `GET /orgs/{org}/secret-scanning/pattern-configurations` — List organization pattern configurations
- [ ] `PATCH /orgs/{org}/secret-scanning/pattern-configurations` — Update organization pattern configurations
- [ ] `GET /repos/{owner}/{repo}/secret-scanning/alerts` — List secret scanning alerts for a repository
- [ ] `GET /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}` — Get a secret scanning alert
- [ ] `PATCH /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}` — Update a secret scanning alert
- [ ] `GET /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}/locations` — List locations for a secret scanning alert
- [ ] `GET /repos/{owner}/{repo}/secret-scanning/custom-patterns` — List repository custom patterns
- [ ] `POST /repos/{owner}/{repo}/secret-scanning/custom-patterns` — Bulk create repository custom patterns
- [ ] `DELETE /repos/{owner}/{repo}/secret-scanning/custom-patterns` — Bulk delete repository custom patterns
- [ ] `POST /repos/{owner}/{repo}/secret-scanning/custom-patterns/dry-runs` — Bulk dry run repository custom patterns
- [ ] `GET /repos/{owner}/{repo}/secret-scanning/custom-patterns/dry-runs/{dry_run_id}` — Get bulk dry run status for repository custom patterns
- [ ] `DELETE /repos/{owner}/{repo}/secret-scanning/custom-patterns/dry-runs/{dry_run_id}` — Cancel bulk dry run for repository custom patterns
- [ ] `PATCH /repos/{owner}/{repo}/secret-scanning/custom-patterns/{pattern_id}` — Update a repository custom pattern
- [ ] `POST /repos/{owner}/{repo}/secret-scanning/push-protection-bypasses` — Create a push protection bypass
- [ ] `GET /repos/{owner}/{repo}/secret-scanning/scan-history` — Get secret scanning scan history for a repository

### security-advisories

0/14 done · milestone M5

- [ ] `GET /advisories` — List global security advisories
- [ ] `GET /advisories/{ghsa_id}` — Get a global security advisory
- [ ] `GET /orgs/{org}/security-advisories` — List repository security advisories for an organization
- [ ] `GET /repos/{owner}/{repo}/security-advisories` — List repository security advisories
- [ ] `POST /repos/{owner}/{repo}/security-advisories` — Create a repository security advisory
- [ ] `POST /repos/{owner}/{repo}/security-advisories/reports` — Privately report a security vulnerability
- [ ] `GET /repos/{owner}/{repo}/security-advisories/{ghsa_id}` — Get a repository security advisory
- [ ] `PATCH /repos/{owner}/{repo}/security-advisories/{ghsa_id}` — Update a repository security advisory
- [ ] `GET /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments` — List repository security advisory comments
- [ ] `POST /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments` — Create a repository advisory comment
- [ ] `GET /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}` — Get a repository advisory comment
- [ ] `PATCH /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}` — Update a repository advisory comment
- [ ] `POST /repos/{owner}/{repo}/security-advisories/{ghsa_id}/cve` — Request a CVE for a repository security advisory
- [ ] `POST /repos/{owner}/{repo}/security-advisories/{ghsa_id}/forks` — Create a temporary private fork

### billing

0/13 done · milestone M6

- [ ] `GET /organizations/{org}/settings/billing/ai_credit/usage` — Get billing AI credit usage report for an organization
- [ ] `GET /organizations/{org}/settings/billing/budgets` — Get all budgets for an organization
- [ ] `POST /organizations/{org}/settings/billing/budgets` — Create a budget for an organization
- [ ] `GET /organizations/{org}/settings/billing/budgets/{budget_id}` — Get a budget by ID for an organization
- [ ] `PATCH /organizations/{org}/settings/billing/budgets/{budget_id}` — Update a budget for an organization
- [ ] `DELETE /organizations/{org}/settings/billing/budgets/{budget_id}` — Delete a budget for an organization
- [ ] `GET /organizations/{org}/settings/billing/premium_request/usage` — Get billing premium request usage report for an organization
- [ ] `GET /organizations/{org}/settings/billing/usage` — Get billing usage report for an organization
- [ ] `GET /organizations/{org}/settings/billing/usage/summary` — Get billing usage summary for an organization
- [ ] `GET /users/{username}/settings/billing/ai_credit/usage` — Get billing AI credit usage report for a user
- [ ] `GET /users/{username}/settings/billing/premium_request/usage` — Get billing premium request usage report for a user
- [ ] `GET /users/{username}/settings/billing/usage` — Get billing usage report for a user
- [ ] `GET /users/{username}/settings/billing/usage/summary` — Get billing usage summary for a user

### classroom

0/0 done · milestone M6 · not counted: 6 deprecated

- [ ] ~~`GET /assignments/{assignment_id}` — Closed - Get an assignment~~
- [ ] ~~`GET /assignments/{assignment_id}/accepted_assignments` — Closed - List accepted assignments for an assignment~~
- [ ] ~~`GET /assignments/{assignment_id}/grades` — Closed - Get assignment grades~~
- [ ] ~~`GET /classrooms` — Closed - List classrooms~~
- [ ] ~~`GET /classrooms/{classroom_id}` — Closed - Get a classroom~~
- [ ] ~~`GET /classrooms/{classroom_id}/assignments` — Closed - List assignments for a classroom~~

### codespaces

0/45 done · milestone M6 · not counted: 3 deprecated

- [ ] `GET /orgs/{org}/codespaces` — List codespaces for the organization
- [ ] ~~`PUT /orgs/{org}/codespaces/access` — Manage access control for organization codespaces~~
- [ ] ~~`POST /orgs/{org}/codespaces/access/selected_users` — Add users to Codespaces access for an organization~~
- [ ] ~~`DELETE /orgs/{org}/codespaces/access/selected_users` — Remove users from Codespaces access for an organization~~
- [ ] `GET /orgs/{org}/codespaces/secrets` — List organization secrets
- [ ] `GET /orgs/{org}/codespaces/secrets/public-key` — Get an organization public key
- [ ] `GET /orgs/{org}/codespaces/secrets/{secret_name}` — Get an organization secret
- [ ] `PUT /orgs/{org}/codespaces/secrets/{secret_name}` — Create or update an organization secret
- [ ] `DELETE /orgs/{org}/codespaces/secrets/{secret_name}` — Delete an organization secret
- [ ] `GET /orgs/{org}/codespaces/secrets/{secret_name}/repositories` — List selected repositories for an organization secret
- [ ] `PUT /orgs/{org}/codespaces/secrets/{secret_name}/repositories` — Set selected repositories for an organization secret
- [ ] `PUT /orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id}` — Add selected repository to an organization secret
- [ ] `DELETE /orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id}` — Remove selected repository from an organization secret
- [ ] `GET /orgs/{org}/members/{username}/codespaces` — List codespaces for a user in organization
- [ ] `DELETE /orgs/{org}/members/{username}/codespaces/{codespace_name}` — Delete a codespace from the organization
- [ ] `POST /orgs/{org}/members/{username}/codespaces/{codespace_name}/stop` — Stop a codespace for an organization user
- [ ] `GET /repos/{owner}/{repo}/codespaces` — List codespaces in a repository for the authenticated user
- [ ] `POST /repos/{owner}/{repo}/codespaces` — Create a codespace in a repository
- [ ] `GET /repos/{owner}/{repo}/codespaces/devcontainers` — List devcontainer configurations in a repository for the authenticated user
- [ ] `GET /repos/{owner}/{repo}/codespaces/machines` — List available machine types for a repository
- [ ] `GET /repos/{owner}/{repo}/codespaces/new` — Get default attributes for a codespace
- [ ] `GET /repos/{owner}/{repo}/codespaces/permissions_check` — Check if permissions defined by a devcontainer have been accepted by the authenticated user
- [ ] `GET /repos/{owner}/{repo}/codespaces/secrets` — List repository secrets
- [ ] `GET /repos/{owner}/{repo}/codespaces/secrets/public-key` — Get a repository public key
- [ ] `GET /repos/{owner}/{repo}/codespaces/secrets/{secret_name}` — Get a repository secret
- [ ] `PUT /repos/{owner}/{repo}/codespaces/secrets/{secret_name}` — Create or update a repository secret
- [ ] `DELETE /repos/{owner}/{repo}/codespaces/secrets/{secret_name}` — Delete a repository secret
- [ ] `POST /repos/{owner}/{repo}/pulls/{pull_number}/codespaces` — Create a codespace from a pull request
- [ ] `GET /user/codespaces` — List codespaces for the authenticated user
- [ ] `POST /user/codespaces` — Create a codespace for the authenticated user
- [ ] `GET /user/codespaces/secrets` — List secrets for the authenticated user
- [ ] `GET /user/codespaces/secrets/public-key` — Get public key for the authenticated user
- [ ] `GET /user/codespaces/secrets/{secret_name}` — Get a secret for the authenticated user
- [ ] `PUT /user/codespaces/secrets/{secret_name}` — Create or update a secret for the authenticated user
- [ ] `DELETE /user/codespaces/secrets/{secret_name}` — Delete a secret for the authenticated user
- [ ] `GET /user/codespaces/secrets/{secret_name}/repositories` — List selected repositories for a user secret
- [ ] `PUT /user/codespaces/secrets/{secret_name}/repositories` — Set selected repositories for a user secret
- [ ] `PUT /user/codespaces/secrets/{secret_name}/repositories/{repository_id}` — Add a selected repository to a user secret
- [ ] `DELETE /user/codespaces/secrets/{secret_name}/repositories/{repository_id}` — Remove a selected repository from a user secret
- [ ] `GET /user/codespaces/{codespace_name}` — Get a codespace for the authenticated user
- [ ] `PATCH /user/codespaces/{codespace_name}` — Update a codespace for the authenticated user
- [ ] `DELETE /user/codespaces/{codespace_name}` — Delete a codespace for the authenticated user
- [ ] `POST /user/codespaces/{codespace_name}/exports` — Export a codespace for the authenticated user
- [ ] `GET /user/codespaces/{codespace_name}/exports/{export_id}` — Get details about a codespace export
- [ ] `GET /user/codespaces/{codespace_name}/machines` — List machine types for a codespace
- [ ] `POST /user/codespaces/{codespace_name}/publish` — Create a repository from an unpublished codespace
- [ ] `POST /user/codespaces/{codespace_name}/start` — Start a codespace for the authenticated user
- [ ] `POST /user/codespaces/{codespace_name}/stop` — Stop a codespace for the authenticated user

### copilot

0/47 done · milestone M6

- [ ] `GET /enterprises/{enterprise}/copilot/metrics/reports/enterprise-1-day` — Get Copilot enterprise usage metrics for a specific day
- [ ] `GET /enterprises/{enterprise}/copilot/metrics/reports/enterprise-28-day/latest` — Get Copilot enterprise usage metrics
- [ ] `GET /enterprises/{enterprise}/copilot/metrics/reports/repos-1-day` — Get Copilot enterprise repository report for a specific day
- [ ] `GET /enterprises/{enterprise}/copilot/metrics/reports/user-teams-1-day` — Get Copilot enterprise user-teams report for a specific day
- [ ] `GET /enterprises/{enterprise}/copilot/metrics/reports/users-1-day` — Get Copilot users usage metrics for a specific day
- [ ] `GET /enterprises/{enterprise}/copilot/metrics/reports/users-28-day/latest` — Get Copilot users usage metrics
- [ ] `GET /enterprises/{enterprise}/copilot/policies/code-review` — Get the Copilot code review policy for an enterprise
- [ ] `PUT /enterprises/{enterprise}/copilot/policies/code-review` — Set the Copilot code review policy for an enterprise
- [ ] `PUT /enterprises/{enterprise}/copilot/policies/coding_agent` — Set the coding agent policy for an enterprise
- [ ] `POST /enterprises/{enterprise}/copilot/policies/coding_agent/organizations` — Add organizations to the enterprise coding agent policy
- [ ] `DELETE /enterprises/{enterprise}/copilot/policies/coding_agent/organizations` — Remove organizations from the enterprise coding agent policy
- [ ] `PUT /enterprises/{enterprise}/copilot/policies/copilot_in_the_cloud` — Set the Copilot in the cloud policy for an enterprise
- [ ] `POST /enterprises/{enterprise}/copilot/policies/copilot_in_the_cloud/organizations` — Add organizations to the enterprise Copilot in the cloud policy
- [ ] `DELETE /enterprises/{enterprise}/copilot/policies/copilot_in_the_cloud/organizations` — Remove organizations from the enterprise Copilot in the cloud policy
- [ ] `GET /orgs/{org}/copilot/billing` — Get Copilot seat information and settings for an organization
- [ ] `GET /orgs/{org}/copilot/billing/seats` — List all Copilot seat assignments for an organization
- [ ] `POST /orgs/{org}/copilot/billing/selected_teams` — Add teams to the Copilot subscription for an organization
- [ ] `DELETE /orgs/{org}/copilot/billing/selected_teams` — Remove teams from the Copilot subscription for an organization
- [ ] `POST /orgs/{org}/copilot/billing/selected_users` — Add users to the Copilot subscription for an organization
- [ ] `DELETE /orgs/{org}/copilot/billing/selected_users` — Remove users from the Copilot subscription for an organization
- [ ] `GET /orgs/{org}/copilot/code-review/runner` — Get the Copilot code review runner configuration for an organization
- [ ] `PUT /orgs/{org}/copilot/code-review/runner` — Set the Copilot code review runner configuration for an organization
- [ ] `GET /orgs/{org}/copilot/code-review/settings` — Get Copilot code review settings for an organization
- [ ] `PATCH /orgs/{org}/copilot/code-review/settings` — Update Copilot code review settings for an organization
- [ ] `GET /orgs/{org}/copilot/coding-agent/permissions` — Get Copilot cloud agent permissions for an organization
- [ ] `PUT /orgs/{org}/copilot/coding-agent/permissions` — Set Copilot cloud agent permissions for an organization
- [ ] `GET /orgs/{org}/copilot/coding-agent/permissions/repositories` — List repositories enabled for Copilot cloud agent in an organization
- [ ] `PUT /orgs/{org}/copilot/coding-agent/permissions/repositories` — Set selected repositories for Copilot cloud agent in an organization
- [ ] `PUT /orgs/{org}/copilot/coding-agent/permissions/repositories/{repository_id}` — Enable a repository for Copilot cloud agent in an organization
- [ ] `DELETE /orgs/{org}/copilot/coding-agent/permissions/repositories/{repository_id}` — Disable a repository for Copilot cloud agent in an organization
- [ ] `GET /orgs/{org}/copilot/content_exclusion` — Get Copilot content exclusion rules for an organization
- [ ] `PUT /orgs/{org}/copilot/content_exclusion` — Set Copilot content exclusion rules for an organization
- [ ] `GET /orgs/{org}/copilot/metrics/reports/organization-1-day` — Get Copilot organization usage metrics for a specific day
- [ ] `GET /orgs/{org}/copilot/metrics/reports/organization-28-day/latest` — Get Copilot organization usage metrics
- [ ] `GET /orgs/{org}/copilot/metrics/reports/repos-1-day` — Get Copilot organization repository report for a specific day
- [ ] `GET /orgs/{org}/copilot/metrics/reports/user-teams-1-day` — Get Copilot organization user-teams report for a specific day
- [ ] `GET /orgs/{org}/copilot/metrics/reports/users-1-day` — Get Copilot organization users usage metrics for a specific day
- [ ] `GET /orgs/{org}/copilot/metrics/reports/users-28-day/latest` — Get Copilot organization users usage metrics
- [ ] `GET /orgs/{org}/copilot/policies/code-review` — Get the Copilot code review policy for an organization
- [ ] `PUT /orgs/{org}/copilot/policies/code-review` — Set the Copilot code review policy for an organization
- [ ] `GET /orgs/{org}/members/{username}/copilot` — Get Copilot seat assignment details for a user
- [ ] `GET /orgs/{org}/teams/{team_slug}/copilot/customizations` — Get Copilot customizations for a team
- [ ] `PUT /orgs/{org}/teams/{team_slug}/copilot/customizations` — Set Copilot customizations for a team
- [ ] `DELETE /orgs/{org}/teams/{team_slug}/copilot/customizations` — Delete Copilot customizations for a team
- [ ] `GET /repos/{owner}/{repo}/copilot/cloud-agent/configuration` — Get Copilot cloud agent configuration for a repository
- [ ] `GET /repos/{owner}/{repo}/copilot/code-review/settings` — Get Copilot code review settings for a repository
- [ ] `PATCH /repos/{owner}/{repo}/copilot/code-review/settings` — Update Copilot code review settings for a repository

### copilot-spaces

0/28 done · milestone M6

- [ ] `GET /orgs/{org}/copilot-spaces` — List organization Copilot Spaces
- [ ] `POST /orgs/{org}/copilot-spaces` — Create an organization Copilot Space
- [ ] `GET /orgs/{org}/copilot-spaces/{space_number}` — Get an organization Copilot Space
- [ ] `PUT /orgs/{org}/copilot-spaces/{space_number}` — Set an organization Copilot Space
- [ ] `DELETE /orgs/{org}/copilot-spaces/{space_number}` — Delete an organization Copilot Space
- [ ] `GET /orgs/{org}/copilot-spaces/{space_number}/collaborators` — List collaborators for an organization Copilot Space
- [ ] `POST /orgs/{org}/copilot-spaces/{space_number}/collaborators` — Add a collaborator to an organization Copilot Space
- [ ] `PUT /orgs/{org}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}` — Set a collaborator role for an organization Copilot Space
- [ ] `DELETE /orgs/{org}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}` — Remove a collaborator from an organization Copilot Space
- [ ] `GET /orgs/{org}/copilot-spaces/{space_number}/resources` — List resources for an organization Copilot Space
- [ ] `POST /orgs/{org}/copilot-spaces/{space_number}/resources` — Create a resource for an organization Copilot Space
- [ ] `GET /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}` — Get a resource for an organization Copilot Space
- [ ] `PUT /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}` — Set a resource for an organization Copilot Space
- [ ] `DELETE /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}` — Delete a resource from an organization Copilot Space
- [ ] `GET /users/{username}/copilot-spaces` — List Copilot Spaces for a user
- [ ] `POST /users/{username}/copilot-spaces` — Create a Copilot Space for a user
- [ ] `GET /users/{username}/copilot-spaces/{space_number}` — Get a Copilot Space for a user
- [ ] `PUT /users/{username}/copilot-spaces/{space_number}` — Set a Copilot Space for a user
- [ ] `DELETE /users/{username}/copilot-spaces/{space_number}` — Delete a Copilot Space for a user
- [ ] `GET /users/{username}/copilot-spaces/{space_number}/collaborators` — List collaborators for a Copilot Space for a user
- [ ] `POST /users/{username}/copilot-spaces/{space_number}/collaborators` — Add a collaborator to a Copilot Space for a user
- [ ] `PUT /users/{username}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}` — Set a collaborator role for a Copilot Space for a user
- [ ] `DELETE /users/{username}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}` — Remove a collaborator from a Copilot Space for a user
- [ ] `GET /users/{username}/copilot-spaces/{space_number}/resources` — List resources for a Copilot Space for a user
- [ ] `POST /users/{username}/copilot-spaces/{space_number}/resources` — Create a resource for a Copilot Space for a user
- [ ] `GET /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}` — Get a resource for a Copilot Space for a user
- [ ] `PUT /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}` — Set a resource for a Copilot Space for a user
- [ ] `DELETE /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}` — Delete a resource from a Copilot Space for a user

### interactions

0/16 done · milestone M6

- [ ] `GET /orgs/{org}/interaction-limits` — Get interaction restrictions for an organization
- [ ] `PUT /orgs/{org}/interaction-limits` — Set interaction restrictions for an organization
- [ ] `DELETE /orgs/{org}/interaction-limits` — Remove interaction restrictions for an organization
- [ ] `GET /orgs/{org}/interaction-limits/pulls/creation-cap` — Get pull request creation cap for an org
- [ ] `PATCH /orgs/{org}/interaction-limits/pulls/creation-cap` — Update pull request creation cap for an org
- [ ] `GET /repos/{owner}/{repo}/interaction-limits` — Get interaction restrictions for a repository
- [ ] `PUT /repos/{owner}/{repo}/interaction-limits` — Set interaction restrictions for a repository
- [ ] `DELETE /repos/{owner}/{repo}/interaction-limits` — Remove interaction restrictions for a repository
- [ ] `GET /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list` — Get pull request creation cap bypass list for a repository
- [ ] `PUT /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list` — Add users to the pull request creation cap bypass list for a repository
- [ ] `DELETE /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list` — Remove users from the pull request creation cap bypass list for a repository
- [ ] `GET /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap` — Get pull request creation cap for a repository
- [ ] `PATCH /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap` — Update pull request creation cap for a repository
- [ ] `GET /user/interaction-limits` — Get interaction restrictions for your public repositories
- [ ] `PUT /user/interaction-limits` — Set interaction restrictions for your public repositories
- [ ] `DELETE /user/interaction-limits` — Remove interaction restrictions from your public repositories

### migrations

0/14 done · milestone M6 · not counted: 8 deprecated

- [ ] `GET /orgs/{org}/migrations` — List organization migrations
- [ ] `POST /orgs/{org}/migrations` — Start an organization migration
- [ ] `GET /orgs/{org}/migrations/{migration_id}` — Get an organization migration status
- [ ] `GET /orgs/{org}/migrations/{migration_id}/archive` — Download an organization migration archive
- [ ] `DELETE /orgs/{org}/migrations/{migration_id}/archive` — Delete an organization migration archive
- [ ] `DELETE /orgs/{org}/migrations/{migration_id}/repos/{repo_name}/lock` — Unlock an organization repository
- [ ] `GET /orgs/{org}/migrations/{migration_id}/repositories` — List repositories in an organization migration
- [ ] ~~`GET /repos/{owner}/{repo}/import` — Get an import status~~
- [ ] ~~`PUT /repos/{owner}/{repo}/import` — Start an import~~
- [ ] ~~`PATCH /repos/{owner}/{repo}/import` — Update an import~~
- [ ] ~~`DELETE /repos/{owner}/{repo}/import` — Cancel an import~~
- [ ] ~~`GET /repos/{owner}/{repo}/import/authors` — Get commit authors~~
- [ ] ~~`PATCH /repos/{owner}/{repo}/import/authors/{author_id}` — Map a commit author~~
- [ ] ~~`GET /repos/{owner}/{repo}/import/large_files` — Get large files~~
- [ ] ~~`PATCH /repos/{owner}/{repo}/import/lfs` — Update Git LFS preference~~
- [ ] `GET /user/migrations` — List user migrations
- [ ] `POST /user/migrations` — Start a user migration
- [ ] `GET /user/migrations/{migration_id}` — Get a user migration status
- [ ] `GET /user/migrations/{migration_id}/archive` — Download a user migration archive
- [ ] `DELETE /user/migrations/{migration_id}/archive` — Delete a user migration archive
- [ ] `DELETE /user/migrations/{migration_id}/repos/{repo_name}/lock` — Unlock a user repository
- [ ] `GET /user/migrations/{migration_id}/repositories` — List repositories for a user migration
