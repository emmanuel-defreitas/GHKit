import GHKitCore

extension GitHubDomain {
    /// GitHub Actions workflows, workflow runs, jobs, and artifacts.
    ///
    /// Changing workflow files is a contents write that also needs the `workflow` scope or the `workflows`
    /// permission; these endpoints only run and manage workflows. Reviewing a run's deployments to protected
    /// environments needs `deployments=write`.
    public static let actions = GitHubDomain(
        "actions",
        read: GitHubAccess(scopes: [.repo], permissions: [.init("metadata", .read), .init("actions", .read)]),
        write: GitHubAccess(permissions: [.init("actions", .write), .init("deployments", .write)])
    )

    /// Repository and environment secrets.
    ///
    /// Separate from `actions` because most apps that work with workflows and runs don't need to manage secrets.
    /// Repository secrets need the `secrets` permission, and environment secrets need `environments`.
    public static let actionsSecrets = GitHubDomain(
        "actions_secrets",
        read: GitHubAccess(scopes: [.repo], permissions: [.init("metadata", .read), .init("secrets", .read), .init("environments", .read)]),
        write: GitHubAccess(permissions: [.init("secrets", .write), .init("environments", .write)])
    )
}
