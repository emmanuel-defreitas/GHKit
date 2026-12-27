# Changelog

All notable changes to GHKit are recorded here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and GHKit uses
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.7.0] - 2026-12-27

### Added

- `SecretSealer` in `GHKitCore`: seals a value to a `SecretsPublicKey` as a libsodium sealed box and returns an
  `EncryptedSecret`, with no third-party dependency.
- Repository and environment secrets in `GHKitActions`: list, get, set, and delete secrets, and read the public key.
  `setSecret` with a plain value encrypts it with `SecretSealer`; with an `EncryptedSecret` it only sends it.
  `GitHubDomain.actionsSecrets` declares the access these endpoints need.
- Planning statuses for a repository, and issue types and fields for the signed-in user, in `GHKitIssues`.
  `GitHubDomain.userIssueSettings` declares the account access the user endpoints need.
- The `restricted` issue field visibility.

### Changed

- `TODO.md` is regenerated from GitHub's current OpenAPI description.

## [0.6.0] - 2026-11-16

### Added

- `GHKitActions`, a new library behind `github.actions`: workflows and workflow runs, jobs, logs, artifacts, and
  deployment reviews. `GHKit` re-exports it.
- `GHKitChecks`, a new library behind `github.checks`: check runs, annotations, and check suites. `GHKit`
  re-exports it.
- `GHKitMCP` `actions` and `checks` toolsets for the new libraries. Write tools are hidden in read-only toolboxes.

### Fixed

- `GHKitMCP` summary list tools now return one page through `ToolOutput.page`.

## [0.5.0] - 2026-11-16

### Added

- Git data in `GHKitRepositories`: `github.repositories.git(_:_:)` reads and creates blobs, trees, commits,
  references, and annotated tags, and lists, updates, and deletes references.
- `GHKitMeta`, a new library behind `github.meta`: API root and service information, supported API versions,
  Zen and Octocat, emojis, licenses, `.gitignore` templates, codes of conduct, and Markdown rendering (with
  repository context for GFM). `GHKit` re-exports it.
- `GHKitMCP` `git` toolset: get trees, blobs, commits, references, and tags; create blobs, trees, commits,
  references, and tags; update and delete references. Write tools are hidden in read-only toolboxes.
- `GHKitMCP` `meta` toolset: `render_markdown`, licenses, `.gitignore` templates, codes of conduct,
  `get_github_meta`, and `list_api_versions`.

### Fixed

- Markdown rendering with a repository context now routes the request's credentials to that repository, and the
  Git tree tools document their file modes.

## [0.4.0] - 2026-11-05

### Added

- Each `GitHubDomain` declares the scopes and fine-grained permissions its endpoints need.
  `[GitHubDomain.issues, .projects].access(.write)` combines them into a `GitHubAccess`, which gives the scope list
  for device flow and OAuth, and links that open GitHub's classic or fine-grained token form already filled in.
  `GitHubSession(clientID:domains:access:)` asks for those scopes at sign-in.
- `GitHubError.missingAccess` reads the `X-Accepted-GitHub-Permissions` and `X-Accepted-OAuth-Scopes` headers of a
  `403` or `404` and says which permissions or scopes the call needed.
- `GitHubClient.missingScopes(for:_:owner:)` checks a classic or OAuth token's scopes for a domain before you use it.
- `RoutedAuthenticator` sends different credentials for some parts of GitHub or some accounts, such as an
  organization admin token for `github.organizations` or a GitHub App installation for one organization's
  repositories. Each domain module declares its `GitHubDomain` values (`.issues`, `.projects`, …), and every
  request carries a `GitHubRequestContext` with its domain and account. `Authenticator` gains
  `authenticator(for:)`, which defaults to `self`, so existing authenticators keep working.

### Changed

- **Breaking:** GHKit is split into one library per part of GitHub: `GHKitUsers`, `GHKitRepositories`,
  `GHKitIssues`, `GHKitPullRequests`, `GHKitOrganizations`, `GHKitProjects`, `GHKitActivity`, `GHKitGists`,
  `GHKitSearch`, and `GHKitApps`, on top of `GHKitCore` (client, authentication, pagination, GraphQL, and shared
  models). Apps can link only the domains they use. The `GHKit` product still imports everything, so
  `import GHKit` keeps working. Code that names the `GHKit` module explicitly, such as `GHKit.Repository`,
  now needs the module the type moved to.

### Fixed

- Requests that list endpoints hand out for the next page now keep their domain, so `RoutedAuthenticator` sends the
  right credentials when you page through results.

## [0.3.0] - 2026-11-03

### Added

- `GHKitMCP`, a new product that offers GitHub as Model Context Protocol tools, so apps can let AI assistants
  use GitHub as the signed-in user. `GitHubToolbox` lists and runs the tools, groups them into toolsets, and
  is read-only unless you pass `.readWrite`. It starts with `get_me`, `get_rate_limit`, and the
  `github_rest` and `github_graphql` tools for any endpoint. Adds the official MCP Swift SDK, for this
  product only. The package also has a `ghkit-mcp` stdio server for trying the tools on macOS.
- `GHKitMCP` repository tools, on by default: get, list, create, update, and fork repositories; read files as
  text and the README; create, update, and delete files; branches, merges, tags, commits, comparisons, commit
  status, contributors, languages, forks, topics, and releases (including generated release notes).
- `GHKitMCP` issue tools, on by default: list issues in a repository or across repositories, get an issue, its
  comments, timeline, and sub-issues; labels, milestones, assignable users, and issue types; create and update
  issues, comment, edit and delete comments, add and remove labels and assignees, create labels, and add
  sub-issues by number.
- `GHKitMCP` pull request tools, on by default: list and get pull requests, their diffs, changed files,
  commits, reviews, review comments, and requested reviewers, and find the pull requests for a commit; open,
  update, and merge pull requests, update their branch, request reviewers, review with line comments, comment
  on lines or files, and reply to review threads.
- `GHKitMCP` search tools, on by default, for code, issues and pull requests, repositories, users, and commits.
  Opt-in toolsets: `activity` (notifications, events, starred repositories, and starring), `gists` (list, get,
  create, update, delete), and `reactions` (list and add).
- `GHKitMCP` opt-in toolsets for `users` (profiles, followers, following, and following people),
  `organizations` (profiles, members, memberships, outside collaborators, and invitations), `teams` (members,
  child teams, repository access, and managing all three), and `projects` (projects, fields, items, drafts,
  field values, and status updates).
- `PageCursor(url:)`, to rebuild a cursor from a saved URL.

### Changed

- `RateLimit` and `RateLimitOverview` are `Codable`, like the other models.

### Fixed

- The read-only `github_graphql` tool lets operations named `mutation` run, and its guard scans Unicode
  scalars, as GraphQL's lexer does, so combining marks can't hide a mutation.
- The `ghkit-mcp` server reports `GHKitVersion.current` as its version.

## [0.2.0] - 2026-11-03

### Added

- Issues: list issues across repositories, in an organization, or in one repository; open, update, close,
  reopen, lock, and unlock them; manage assignees, conversation comments (including pinning), labels, and
  milestones. Issues are `GitHubIssue`, so they don't clash with Swift Testing's `Issue`.
- Issue details: issue events, sub-issues (add, remove, reorder, parent), blocking dependencies, related
  issues, custom field values, GitHub's suggestions, and artifacts. Organizations can manage issue types and
  custom issue fields, and new or updated issues can set field values.
- Pull requests: list, get (or fetch as a diff or patch), open (also from an issue), update, close, reopen,
  commits, files, and the pull requests that contain a commit. Merge directly or in the background
  (including through the merge queue), update the branch, request and re-request reviewers, create, submit,
  update, dismiss, and delete reviews, manage review comments and replies, and build pull request stacks.
- Issue timelines as `TimelineEvent`, with typed comments, commits, reviews, cross-references, and line comments.
- Reactions: list, add, and remove emoji reactions on issues, pull requests, issue comments, commit comments,
  review comments, and releases. Pick the target with `ReactionSubject`.
- Search: code, commits, issues and pull requests (including advanced and semantic search), labels,
  repositories, topics, and users. Results are `SearchResult` values that read like the matched item and add
  the score and optional text matches; `summary()` gives the total count.
- Activity: events from every source (`EventSource`), Atom feeds, notifications (list, mark read or done,
  and follow or mute threads), stars (with star dates, counts, and weekly history), and watching.
  Notifications are `NotificationThread` and events are `GitHubEvent`, so neither clashes with Foundation.
- Gists: list (yours, a user's, public, or starred), get (or an earlier revision), create, update (edit, add,
  rename, or delete files), delete, fork, star, revisions, forks, and comments.

### Fixed

- Review states in timeline events are normalized.

## [0.1.1] - 2026-11-03

### Added

- Swift Package Index configuration so the index can build and host the DocC documentation.
- DocC documentation for `GHKit` and `GHKitUI`, with getting-started, authentication, pagination, error-handling,
  and sign-in articles, published to GitHub Pages by the new Docs workflow on every release.

### Fixed

- DocC builds emit extension block symbols on every Swift version, tolerate the Xcode 26 symbol graph failure
  on the test module, and no longer rely on diagnostic flags missing from Xcode 26.
- Renamed DocC topic headings that clashed with article names.

## [0.1.0] - 2026-11-03

### Added

- `GitHubClient`: a `Sendable` client with typed throws, lazy `AsyncSequence` pagination, rate-limit handling,
  retries, GitHub Enterprise support, and escape hatches for any REST endpoint or GraphQL query.
- Authentication: personal access tokens, OAuth device flow, OAuth web flow with PKCE, automatic refresh of
  expiring tokens, GitHub App JWTs, installation tokens, OAuth token management, and Keychain storage.
- Projects (v2) for organizations and users: projects, fields, items, drafts, and views over REST, plus
  create, update, close, delete, copy, templates, links, collaborators, status updates, and item
  archiving and ordering over GraphQL.
- `GHKitUI`: `GitHubSession`, `GitHubSignInView`, `DeviceCodeView`, and the `\.gitHubClient` environment value.
- TODO.md coverage tracker generated from GitHub's OpenAPI description.
- Users: profile updates, the user directory, hovercards, followers, blocks, emails, GPG keys, SSH keys,
  SSH signing keys, and social accounts. Check endpoints such as `isFollowing(_:)` return a `Bool`.
- Organizations: profiles and settings, members, memberships, public membership, outside collaborators,
  invitations, blocks, and app installations, plus the signed-in user's memberships and invitations.
- Organization administration: webhooks with delivery history and redelivery, fine-grained organization
  roles for teams and users, and approval and revocation of fine-grained personal access tokens.
- Organization settings: custom and external repository properties, immutable releases policy, and
  API insights (request totals, usage over time, and usage per route, subject, and actor).
- Teams: create, update, nest, and delete teams; manage members and their roles; and grant, check,
  and remove repository access.
- Repositories: create (for you or an organization), get, update settings (merge options, security
  features), delete, transfer, and list; plus topics, languages, tags, teams, contributors, activity,
  community profile, and hash algorithm. `Repository` is one model for every repository payload.
- Repository contents: read files and directories (decoded or raw), write and delete files, README,
  license, CODEOWNERS errors, source archives, forks, syncing a fork, and creating from a template.
- Repository access: collaborators and their permissions, repository invitations (sent and received),
  deploy keys, and autolink references.
- Branches: list, get, rename, and merge branches, find branches by head commit, and manage every branch
  protection rule (status checks, reviews, admin enforcement, signed commits, and who can push).
- Rulesets for organizations and repositories: create, update, delete, version history, rule insights
  (rule suites), and the rules that apply to a branch. Every rule type is a typed `RepositoryRule` case.
- Releases: list, get (by ID, tag, or latest), create, update, publish, delete, and generate release notes;
  plus release assets: list, get, download, upload, rename, and delete.
- `GitHubServer.uploadsURL` for upload endpoints, set for github.com, Enterprise Server, and ghe.com.
- Commits: list (by ref, path, author, and date), get as JSON, diff, patch, or SHA, and compare two refs;
  plus commit comments and commit statuses (list, combined status, and create).
- Deployments and deployment statuses, and environments with their wait timers, required reviewers,
  deployment branch and tag patterns, and app-based protection rules. The model is `DeploymentEnvironment`
  so it doesn't clash with SwiftUI's `Environment`.
- Repository webhooks: create, update (including adding or removing single events), delete, ping, test,
  and delivery history with redelivery. Webhook types shared with organizations now live in `Webhooks.swift`.
- GitHub Pages: sites (create, update, custom domains, delete), builds, workflow artifact deployments,
  and DNS health checks.
- Traffic (views, clones, popular content, referrers) and commit statistics (code frequency, commit activity,
  contributors, participation, punch card). Statistics return `nil` while GitHub is still computing them.
- Repository security settings: check and toggle Dependabot alerts, Dependabot security updates, private
  vulnerability reporting, and immutable releases. Plus a repository's custom property values and
  `repository_dispatch` events.

### Fixed

- Redirects to another host, such as asset downloads, no longer carry the `Authorization` header.

[Unreleased]: https://github.com/emmanuel-defreitas/GHKit/compare/0.7.0...next
[0.7.0]: https://github.com/emmanuel-defreitas/GHKit/compare/0.6.0...0.7.0
[0.6.0]: https://github.com/emmanuel-defreitas/GHKit/compare/0.5.0...0.6.0
[0.5.0]: https://github.com/emmanuel-defreitas/GHKit/compare/0.4.0...0.5.0
[0.4.0]: https://github.com/emmanuel-defreitas/GHKit/compare/0.3.0...0.4.0
[0.3.0]: https://github.com/emmanuel-defreitas/GHKit/compare/0.2.0...0.3.0
[0.2.0]: https://github.com/emmanuel-defreitas/GHKit/compare/0.1.1...0.2.0
[0.1.1]: https://github.com/emmanuel-defreitas/GHKit/compare/0.1.0...0.1.1
[0.1.0]: https://github.com/emmanuel-defreitas/GHKit/releases/tag/0.1.0
