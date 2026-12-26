# ``GHKit``

The GitHub REST and GraphQL APIs for Swift apps, with async/await and typed throws.

@Metadata {
    @PageImage(purpose: icon, source: "ghkit-logo", alt: "The GHKit logo")
    @PageColor(orange)
}

## Overview

GHKit wraps GitHub's REST and GraphQL APIs in value types you call with `async`/`await`.
Start with a ``GitHubClient``, then reach each part of GitHub through an API type such as
``ProjectsAPI`` or ``RepositoriesAPI``.

```swift
import GHKit

let github = GitHubClient(token: "github_pat_…")

for try await project in github.projects(.organization("acme")).list(matching: "is:open") {
    print(project.number, project.title)
}
```

- Every call is `async` and throws ``GitHubError``, so you can `catch .notFound` or `catch .rateLimited`.
- List endpoints return ``Paginated``, an `AsyncSequence` that loads pages as you iterate.
- Personal tokens, OAuth device and web flows, and GitHub App credentials all plug into the same client.
  Expiring tokens refresh on their own.
- Secondary rate limits and transient server errors are retried, and a `401` triggers one credential refresh.
- Endpoints GHKit doesn't wrap yet are one ``GitHubRequest`` or GraphQL query away,
  with the same authentication, retries, and errors.

Each part of GitHub is also its own library, such as `GHKitIssues` or `GHKitProjects`, so an app can link
only what it uses. `GHKit` imports all of them, and every type documented here comes from one of them.

GHKit has no UI. For an observable sign-in session and ready-made SwiftUI views, add the GHKitUI library too.

## Topics

### Essentials

- <doc:GettingStarted>
- ``GitHubClient``
- ``GitHubConfiguration``
- ``GitHubServer``

### Signing in

- <doc:Authentication>
- ``Authenticator``
- ``TokenAuthenticator``
- ``AnonymousAuthenticator``
- ``BasicAuthenticator``
- ``AuthenticationStatus``
- ``RoutedAuthenticator``
- ``GitHubDomain``
- ``GitHubRequestContext``

### Access

- ``GitHubAccess``
- ``GitHubPermission``
- ``MissingAccess``

### OAuth

- ``DeviceFlow``
- ``DeviceAuthorization``
- ``OAuthWebFlow``
- ``AuthorizationRequest``
- ``PKCE``
- ``OAuthAuthenticator``
- ``OAuthCredential``
- ``OAuthScope``
- ``OAuthError``

### GitHub Apps

- ``GitHubAppCredentials``
- ``RSAPrivateKey``
- ``GitHubAppAuthenticator``
- ``InstallationAuthenticator``
- ``InstallationToken``
- ``InstallationTokenOptions``

### Credential storage

- ``CredentialStore``
- ``KeychainCredentialStore``
- ``KeychainError``
- ``InMemoryCredentialStore``

### GitHub APIs

- ``ProjectsAPI``
- ``ProjectOwner``
- ``RepositoriesAPI``
- ``RulesetsAPI``
- ``RulesetOwner``
- ``UsersAPI``
- ``OrganizationsAPI``
- ``TeamsAPI``
- ``AppsAPI``
- ``OAuthApplicationAPI``

### Issues

- ``IssuesAPI``
- ``GitHubIssue``
- ``NewIssue``
- ``IssueUpdate``
- ``IssueFilter``
- ``IssueComment``
- ``IssueLabel``
- ``Milestone``
- ``IssueEvent``
- ``IssueReference``
- ``SubIssuePosition``
- ``IssueType``
- ``IssueTypeInput``
- ``IssueField``
- ``NewIssueField``
- ``IssueFieldValue``
- ``NewIssueFieldValue``
- ``PlanningStatus``
- ``IssueSuggestion``
- ``IssueArtifact``
- ``IssueArtifactHistory``
- ``TimelineEvent``

### Pull requests

- ``PullRequestsAPI``
- ``PullRequest``
- ``NewPullRequest``
- ``PullRequestUpdate``
- ``MergeOptions``
- ``MergeResult``
- ``BackgroundMerge``
- ``PullRequestReview``
- ``NewReview``
- ``NewReview/Comment``
- ``ReviewComment``
- ``NewReviewComment``
- ``ReviewCommentLocation``
- ``ReviewRequests``
- ``PullRequestStack``

### Reactions

- ``ReactionsAPI``
- ``Reaction``
- ``ReactionContent``
- ``ReactionSubject``

### Search

- ``SearchAPI``
- ``SearchResult``
- ``SearchSummary``
- ``TextMatch``
- ``CodeFile``
- ``Topic``

### Activity

- ``ActivityAPI``
- ``GitHubEvent``
- ``EventSource``
- ``Feeds``
- ``NotificationThread``
- ``NotificationFilter``
- ``ThreadSubscription``
- ``Stargazer``
- ``StarredRepository``
- ``StarHistoryWeek``
- ``RepositorySubscription``

### Gists

- ``GistsAPI``
- ``Gist``
- ``GistCollection``
- ``NewGist``
- ``GistUpdate``
- ``GistCommit``
- ``GistComment``

### Git data

- ``GitDatabaseAPI``
- ``GitBlob``
- ``GitTree``
- ``NewGitTreeEntry``
- ``GitCommit``
- ``NewGitCommit``
- ``GitActor``
- ``GitReference``
- ``GitObject``
- ``GitTag``
- ``NewGitTag``

### Service information and rendering

- ``MetaAPI``
- ``APIRoot``
- ``GitHubMeta``
- ``License``
- ``LicenseSummary``
- ``GitignoreTemplate``
- ``CodeOfConduct``
- ``CodeOfConductSummary``
- ``MarkdownMode``

### GitHub Actions

- ``ActionsAPI``
- ``WorkflowID``
- ``Workflow``
- ``WorkflowState``
- ``WorkflowRun``
- ``WorkflowRunFilter``
- ``WorkflowDispatch``
- ``WorkflowUsage``
- ``WorkflowRunUsage``
- ``BillableTime``
- ``Job``
- ``Artifact``
- ``DeploymentReview``
- ``DeploymentReviewState``
- ``PendingDeployment``
- ``EnvironmentReference``
- ``ConcurrencyGroup``

### Checks

- ``ChecksAPI``
- ``CheckRun``
- ``NewCheckRun``
- ``CheckRunUpdate``
- ``NewCheckRunOutput``
- ``CheckRunAction``
- ``CheckRunFilter``
- ``CheckAnnotation``
- ``NewCheckAnnotation``
- ``CheckAnnotationLevel``
- ``CheckSuite``
- ``CheckSuitePreferences``
- ``CheckStatus``
- ``CheckConclusion``
- ``PullRequestReference``
- ``SimpleCommit``

### Secrets

- ``ActionsSecret``
- ``SecretSealer``
- ``SecretsPublicKey``
- ``EncryptedSecret``

### Paging through lists

- <doc:Pagination>
- ``Paginated``
- ``Page``
- ``PageCursor``
- ``LinkHeader``

### Errors and rate limits

- <doc:HandlingErrors>
- ``GitHubError``
- ``APIErrorResponse``
- ``GraphQLError``
- ``RetryPolicy``
- ``RateLimit``
- ``RateLimitOverview``
- ``ResponseMetadata``

### Custom requests

- <doc:CallingAnyEndpoint>
- ``GitHubRequest``
- ``GitHubResponse``
- ``HTTPMethod``
- ``RequestBody``
- ``NoVariables``

### Networking

- ``HTTPTransport``
- ``URLSessionTransport``

### Values

- ``JSONValue``
- ``CalendarDate``
- ``RichText``
- ``OpenEnum``
- ``GitHubJSON``
