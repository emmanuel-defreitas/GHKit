import Foundation
import GHKitCore

// Repository and environment secrets.
extension ActionsAPI {
    /// The client for secrets, which need more access than workflows and runs do.
    private var secretsClient: GitHubClient { client.scoped(to: .actionsSecrets) }

    private func secretsPath(_ owner: String, _ name: String, _ rest: String = "") -> String {
        path(owner, name, "/secrets\(rest)")
    }

    private func secretsPath(ofEnvironment environment: String, _ owner: String, _ name: String, _ rest: String = "") -> String {
        "/repos/\(escape(owner))/\(escape(name))/environments/\(escape(environment))/secrets\(rest)"
    }

    // MARK: Repository secrets

    /// A repository's secrets, without their values. `GET /repos/{owner}/{repo}/actions/secrets`
    public func secrets(_ owner: String, _ name: String, perPage: Int = 100) -> Paginated<ActionsSecret> {
        secretsClient.paginate(.wrappedList(secretsPath(owner, name), key: "secrets", query: .query(("per_page", perPage))))
    }

    /// One repository secret, without its value. `GET /repos/{owner}/{repo}/actions/secrets/{secret_name}`
    public func secret(_ secretName: String, in owner: String, _ name: String) async throws(GitHubError) -> ActionsSecret {
        try await secretsClient.value(GitHubRequest(.get, secretsPath(owner, name, "/\(escape(secretName))")))
    }

    /// The key to encrypt a repository's secrets with. `setSecret` fetches it for you when you give it a plain value.
    /// `GET /repos/{owner}/{repo}/actions/secrets/public-key`
    public func secretsPublicKey(_ owner: String, _ name: String) async throws(GitHubError) -> SecretsPublicKey {
        try await secretsClient.value(GitHubRequest(.get, secretsPath(owner, name, "/public-key")))
    }

    /// Encrypts a value and saves it as a repository secret, replacing any secret with the same name.
    /// `GET /repos/{owner}/{repo}/actions/secrets/public-key`, `PUT /repos/{owner}/{repo}/actions/secrets/{secret_name}`
    ///
    ///     try await github.actions.setSecret("API_TOKEN", to: "hunter2", in: "octocat", "Hello-World")
    ///
    /// The value is encrypted on this device, so it never leaves it as plain text.
    /// - Parameters:
    ///   - secretName: Letters, digits, and underscores. It can't start with a digit or `GITHUB_`.
    ///   - value: Up to 48 KB.
    public func setSecret(_ secretName: String, to value: String, in owner: String, _ name: String) async throws(GitHubError) {
        let key = try await secretsPublicKey(owner, name)
        try await setSecret(secretName, to: SecretSealer.encrypt(value, with: key), in: owner, name)
    }

    /// Saves a value you encrypted with ``SecretSealer`` as a repository secret, replacing any secret with the same name.
    /// `PUT /repos/{owner}/{repo}/actions/secrets/{secret_name}`
    /// - Parameter value: Encrypted with the key from ``secretsPublicKey(_:_:)``.
    public func setSecret(_ secretName: String, to value: EncryptedSecret, in owner: String, _ name: String) async throws(GitHubError) {
        try await secretsClient.value(GitHubRequest<Void>(.put, secretsPath(owner, name, "/\(escape(secretName))"), body: value))
    }

    /// Deletes a repository secret. `DELETE /repos/{owner}/{repo}/actions/secrets/{secret_name}`
    public func deleteSecret(_ secretName: String, in owner: String, _ name: String) async throws(GitHubError) {
        try await secretsClient.value(GitHubRequest<Void>(.delete, secretsPath(owner, name, "/\(escape(secretName))")))
    }

    // MARK: Environment secrets

    /// An environment's secrets, without their values. `GET /repos/{owner}/{repo}/environments/{environment_name}/secrets`
    public func secrets(
        ofEnvironment environment: String, in owner: String, _ name: String, perPage: Int = 100
    ) -> Paginated<ActionsSecret> {
        secretsClient.paginate(
            .wrappedList(secretsPath(ofEnvironment: environment, owner, name), key: "secrets", query: .query(("per_page", perPage))))
    }

    /// One environment secret, without its value. `GET /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}`
    public func secret(
        _ secretName: String, ofEnvironment environment: String, in owner: String, _ name: String
    ) async throws(GitHubError) -> ActionsSecret {
        try await secretsClient.value(
            GitHubRequest(.get, secretsPath(ofEnvironment: environment, owner, name, "/\(escape(secretName))")))
    }

    /// The key to encrypt an environment's secrets with. `setSecret` fetches it for you when you give it a plain value.
    /// `GET /repos/{owner}/{repo}/environments/{environment_name}/secrets/public-key`
    public func secretsPublicKey(
        ofEnvironment environment: String, in owner: String, _ name: String
    ) async throws(GitHubError) -> SecretsPublicKey {
        try await secretsClient.value(GitHubRequest(.get, secretsPath(ofEnvironment: environment, owner, name, "/public-key")))
    }

    /// Encrypts a value and saves it as an environment secret, replacing any secret with the same name.
    /// `GET /repos/{owner}/{repo}/environments/{environment_name}/secrets/public-key`,
    /// `PUT /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}`
    ///
    /// The value is encrypted on this device, so it never leaves it as plain text. The environment must already exist.
    /// - Parameters:
    ///   - secretName: Letters, digits, and underscores. It can't start with a digit or `GITHUB_`.
    ///   - value: Up to 48 KB.
    public func setSecret(
        _ secretName: String, to value: String, ofEnvironment environment: String, in owner: String, _ name: String
    ) async throws(GitHubError) {
        let key = try await secretsPublicKey(ofEnvironment: environment, in: owner, name)
        try await setSecret(secretName, to: SecretSealer.encrypt(value, with: key), ofEnvironment: environment, in: owner, name)
    }

    /// Saves a value you encrypted with ``SecretSealer`` as an environment secret, replacing any secret with the same name.
    /// `PUT /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}`
    /// - Parameter value: Encrypted with the key from ``secretsPublicKey(ofEnvironment:in:_:)``.
    public func setSecret(
        _ secretName: String, to value: EncryptedSecret, ofEnvironment environment: String, in owner: String, _ name: String
    ) async throws(GitHubError) {
        try await secretsClient.value(
            GitHubRequest<Void>(.put, secretsPath(ofEnvironment: environment, owner, name, "/\(escape(secretName))"), body: value))
    }

    /// Deletes an environment secret. `DELETE /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}`
    public func deleteSecret(
        _ secretName: String, ofEnvironment environment: String, in owner: String, _ name: String
    ) async throws(GitHubError) {
        try await secretsClient.value(
            GitHubRequest<Void>(.delete, secretsPath(ofEnvironment: environment, owner, name, "/\(escape(secretName))")))
    }
}
