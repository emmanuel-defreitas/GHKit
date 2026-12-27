import GHKitCore

extension GitHubDomain {
    /// Issues, their comments, labels, milestones, timelines, and sub-issues.
    public static let issues = GitHubDomain(
        "issues",
        read: GitHubAccess(scopes: [.repo], permissions: [.init("metadata", .read), .init("issues", .read)]),
        write: GitHubAccess(permissions: [.init("issues", .write)])
    )

    /// The issue types and issue fields a user defines for their own account.
    ///
    /// Separate from `issues` because these need access to the account, which most apps that work with issues don't.
    public static let userIssueSettings = GitHubDomain(
        "user_issue_settings",
        read: GitHubAccess(scopes: [.readUser], permissions: [.init("user_issue_types", .read), .init("user_issue_fields", .read)]),
        write: GitHubAccess(scopes: [.user], permissions: [.init("user_issue_types", .write), .init("user_issue_fields", .write)])
    )

    /// Emoji reactions.
    public static let reactions = GitHubDomain(
        "reactions",
        read: GitHubAccess(scopes: [.repo], permissions: [.init("metadata", .read), .init("issues", .read)]),
        write: GitHubAccess(permissions: [.init("issues", .write), .init("pull_requests", .write)])
    )
}
