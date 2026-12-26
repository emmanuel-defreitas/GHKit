import Foundation
import Testing

@testable import GHKitActions
@testable import GHKitActivity
@testable import GHKitChecks
@testable import GHKitCore
@testable import GHKitGists
@testable import GHKitIssues
@testable import GHKitMeta
@testable import GHKitOrganizations
@testable import GHKitProjects
@testable import GHKitPullRequests
@testable import GHKitRepositories
@testable import GHKitUsers

@Suite("Domain access")
struct DomainAccessTests {
    @Test func combinesDomainsAtTheHigherLevel() {
        let access = [GitHubDomain.issues, .pullRequests].access(.write)
        #expect(access.scopes == [.repo])
        #expect(
            access.permissions.map(\.description) == [
                "contents=write", "issues=write", "metadata=read", "pull_requests=write",
            ])
        // Reading keeps the read levels.
        #expect([GitHubDomain.issues].access(.read).permissions.map(\.description) == ["issues=read", "metadata=read"])
    }

    @Test func writeIncludesReadAndDropsCoveredScopes() {
        #expect(GitHubDomain.projects.access(.read).scopeList == [.readOrg, .readProject])
        #expect(GitHubDomain.projects.access(.write).scopeList == [.project, .readOrg])
        #expect(GitHubDomain.rulesets.access(.write).scopeList == [.adminOrg, .repo])
        #expect(GitHubDomain.organizations == GitHubDomain("organizations"))
    }

    @Test func readAccessCoversReadEndpoints() {
        #expect(GitHubDomain.users.access(.read).scopeList == ["read:gpg_key", "read:public_key", .readUser, .userEmail])
        #expect(GitHubDomain.users.access(.write).scopeList == [.adminGPGKey, .adminPublicKey, .user])
        #expect(
            GitHubDomain.repositories.access(.read).permissions.map(\.description) == [
                "actions=read", "administration=read", "contents=read", "deployments=read", "metadata=read", "pages=read",
                "repository_hooks=read", "statuses=read",
            ])
        #expect(GitHubDomain.activity.access(.read).permissions.map(\.description) == ["starring=read", "watching=read"])
        #expect(GitHubDomain.gists.access(.write).permissions.map(\.description) == ["gists=write"])
        #expect(GitHubDomain.meta.access(.read).permissions.map(\.description) == ["contents=read", "metadata=read"])
        #expect(GitHubDomain.meta.access(.read).scopes.isEmpty)
        #expect(GitHubDomain.actions.access(.write).permissions.map(\.description) == ["actions=write", "deployments=write", "metadata=read"])
        #expect(GitHubDomain.actions.access(.write).scopeList == [.repo])
        #expect(GitHubDomain.checks.access(.write).permissions.map(\.description) == ["checks=write", "metadata=read"])
    }

    @Test func userIssueSettingsAskForAccountAccess() {
        let read = GitHubDomain.userIssueSettings.access(.read)
        #expect(read.scopeList == [.readUser])
        #expect(read.permissions.map(\.description) == ["user_issue_fields=read", "user_issue_types=read"])
        let write = GitHubDomain.userIssueSettings.access(.write)
        #expect(write.scopeList == [.user])
        #expect(write.permissions.map(\.description) == ["user_issue_fields=write", "user_issue_types=write"])
        // Working with issues alone doesn't ask for the account.
        #expect(GitHubDomain.issues.access(.write).scopeList == [.repo])
    }

    @Test func actionsSecretsAskForSecretsAndEnvironments() {
        let read = GitHubDomain.actionsSecrets.access(.read)
        #expect(read.scopeList == [.repo])
        #expect(read.permissions.map(\.description) == ["environments=read", "metadata=read", "secrets=read"])
        let write = GitHubDomain.actionsSecrets.access(.write)
        #expect(write.scopeList == [.repo])
        #expect(write.permissions.map(\.description) == ["environments=write", "metadata=read", "secrets=write"])
    }

    @Test func broaderScopesCoverNarrowerOnes() {
        let access = GitHubAccess(scopes: [.readOrg, .readProject, .publicRepo])
        #expect(access.missingScopes(granted: [.adminOrg, .project, .repo]).isEmpty)
        #expect(access.missingScopes(granted: [.writeOrg]) == [.readProject, .publicRepo])
    }

    @Test func tokenLinksPrefillTheForm() throws {
        let access = [GitHubDomain.issues].access(.write)
        let fine = access.fineGrainedTokenURL(name: "My App", description: "Triage", owner: "acme")
        #expect(
            fine.absoluteString
                == "https://github.com/settings/personal-access-tokens/new?name=My%20App&description=Triage&target_name=acme&issues=write&metadata=read"
        )
        let classic = [GitHubDomain.projects].access(.write).classicTokenURL(description: "My App")
        #expect(classic.absoluteString == "https://github.com/settings/tokens/new?scopes=project,read:org&description=My%20App")
        let enterprise = access.classicTokenURL(description: "x", server: .enterpriseServer(URL(string: "https://ghe.example.com")!))
        #expect(enterprise.host() == "ghe.example.com")
    }

    @Test func parsesAcceptedPermissions() {
        let sets = GitHubPermission.parseAlternatives("repository_projects=write; organization_projects=admin, members=read")
        #expect(sets.map { $0.map(\.description) } == [["repository_projects=write"], ["organization_projects=admin", "members=read"]])
        #expect(GitHubPermission("issues") == nil)
        #expect(GitHubPermission("issues=owner") == nil)
    }

    @Test func forbiddenErrorsSayWhatsMissing() async {
        let transport = MockTransport(
            .json(
                #"{"message":"Resource not accessible by personal access token"}"#, status: 403,
                headers: ["X-Accepted-GitHub-Permissions": "issues=write"]))
        do {
            _ = try await makeClient(transport).issues.issue(1, in: "acme", "app")
            Issue.record("Expected an error")
        } catch {
            let missing = error.missingAccess
            #expect(missing?.acceptedPermissions == [[GitHubPermission("issues", .write)]])
            #expect(missing?.description == "needs permissions issues=write")
        }
    }

    @Test func notFoundWithAnAcceptedScopeIsJustMissing() {
        let covered = ResponseMetadata(statusCode: 404, headers: ["x-accepted-oauth-scopes": "repo", "x-oauth-scopes": "repo, gist"])
        #expect(GitHubError.notFound(nil, covered).missingAccess == nil)

        let lacking = ResponseMetadata(statusCode: 404, headers: ["x-accepted-oauth-scopes": "repo", "x-oauth-scopes": "gist"])
        let missing = GitHubError.notFound(nil, lacking).missingAccess
        #expect(missing?.acceptedScopes == [.repo])
        #expect(missing?.description == "needs one of the scopes repo; token has gist")

        // A scope that another accepted scope includes still counts as lacking.
        let pair = ResponseMetadata(statusCode: 404, headers: ["x-accepted-oauth-scopes": "repo, public_repo", "x-oauth-scopes": "gist"])
        #expect(GitHubError.notFound(nil, pair).missingAccess?.acceptedScopes == [.repo, .publicRepo])
        let narrow = ResponseMetadata(statusCode: 404, headers: ["x-accepted-oauth-scopes": "repo, public_repo", "x-oauth-scopes": "public_repo"])
        #expect(GitHubError.notFound(nil, narrow).missingAccess == nil)

        #expect(GitHubError.forbidden(nil, ResponseMetadata(statusCode: 403, headers: [:])).missingAccess == nil)
    }

    @Test func checksClassicScopesForADomain() async throws {
        let transport = MockTransport { request, _ in
            let token = request.value(forHTTPHeaderField: "Authorization")
            let scopes = token == "Bearer org" ? "admin:org, repo" : token == "Bearer fine" ? "" : "repo"
            return .fixture("rate-limit-overview", headers: ["X-OAuth-Scopes": scopes])
        }
        let github = makeClient(
            transport, authenticator: .routed(default: .token("main"), domains: [.organizations: .token("org"), .users: .token("fine")]))
        #expect(try await github.missingScopes(for: .projects, .write) == [.project, .readOrg])
        #expect(try await github.missingScopes(for: .organizations, .write) == [.adminOrgHook])
        #expect(try await github.missingScopes(for: .issues, .write) == [])
        // Tokens that list no scopes can't be checked ahead of time.
        #expect(try await github.missingScopes(for: .users) == nil)
        #expect(transport.requests.allSatisfy { $0.path == "/rate_limit" })
    }
}
