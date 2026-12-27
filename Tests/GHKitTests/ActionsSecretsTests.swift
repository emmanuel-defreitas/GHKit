import CryptoKit
import Foundation
import Testing

@testable import GHKitActions
@testable import GHKitCore

@Suite("Actions secrets")
struct ActionsSecretsTests {
    /// The key pair GitHub would hold, and the response to a public key request.
    let recipient = Curve25519.KeyAgreement.PrivateKey()
    var publicKeyResponse: MockResponse {
        .json(#"{"key_id":"568250167242549743","key":"\#(recipient.publicKey.rawRepresentation.base64EncodedString())"}"#)
    }

    @Test func secretDecodes() throws {
        let secret = try GitHubJSON.decoder().decode(ActionsSecret.self, from: loadFixture("actions-secret"))
        #expect(secret.name == "GH_TOKEN")
        #expect(secret.id == "GH_TOKEN")
        #expect(secret.createdAt == GitHubJSON.parseDate("2019-08-10T14:59:22Z"))
        #expect(secret.updatedAt == GitHubJSON.parseDate("2020-01-10T14:59:22Z"))
    }

    @Test func repositorySecretRequests() async throws {
        let transport = Self.transport()
        let actions = makeClient(transport).actions
        #expect(try await actions.secrets("o", "r").collect().map(\.name) == ["GH_TOKEN", "GIST_ID"])
        _ = try await actions.secrets("o", "r", perPage: 10).firstPage()
        #expect(try await actions.secret("GH_TOKEN", in: "o", "r").name == "GH_TOKEN")
        #expect(try await actions.secretsPublicKey("o", "r").keyID == "012345678912345678")
        try await actions.setSecret("GH_TOKEN", to: EncryptedSecret(encryptedValue: "c2VjcmV0", keyID: "1"), in: "o", "r")
        try await actions.deleteSecret("GH_TOKEN", in: "o", "r")

        #expect(
            transport.requests.map(\.route) == [
                "GET /repos/o/r/actions/secrets", "GET /repos/o/r/actions/secrets", "GET /repos/o/r/actions/secrets/GH_TOKEN",
                "GET /repos/o/r/actions/secrets/public-key", "PUT /repos/o/r/actions/secrets/GH_TOKEN",
                "DELETE /repos/o/r/actions/secrets/GH_TOKEN",
            ])
        #expect(transport.requests[0].queryItems == ["per_page": "100"])
        #expect(transport.requests[1].queryItems == ["per_page": "10"])
        #expect(transport.requests[4].jsonBody == ["encrypted_value": "c2VjcmV0", "key_id": "1"])
    }

    @Test func environmentSecretRequests() async throws {
        let transport = Self.transport()
        let actions = makeClient(transport).actions
        #expect(try await actions.secrets(ofEnvironment: "prod", in: "o", "r").collect().map(\.name) == ["GH_TOKEN", "GIST_ID"])
        #expect(try await actions.secret("GH_TOKEN", ofEnvironment: "prod", in: "o", "r").name == "GH_TOKEN")
        #expect(try await actions.secretsPublicKey(ofEnvironment: "prod", in: "o", "r").keyID == "012345678912345678")
        let value = EncryptedSecret(encryptedValue: "c2VjcmV0", keyID: "1")
        try await actions.setSecret("GH_TOKEN", to: value, ofEnvironment: "prod", in: "o", "r")
        try await actions.deleteSecret("GH_TOKEN", ofEnvironment: "prod", in: "o", "r")

        #expect(
            transport.requests.map(\.route) == [
                "GET /repos/o/r/environments/prod/secrets", "GET /repos/o/r/environments/prod/secrets/GH_TOKEN",
                "GET /repos/o/r/environments/prod/secrets/public-key", "PUT /repos/o/r/environments/prod/secrets/GH_TOKEN",
                "DELETE /repos/o/r/environments/prod/secrets/GH_TOKEN",
            ])
        #expect(transport.requests[0].queryItems == ["per_page": "100"])
        #expect(transport.requests[3].jsonBody == ["encrypted_value": "c2VjcmV0", "key_id": "1"])
    }

    /// Environment names can hold characters that mean something in a URL.
    @Test func environmentNamesAreEscaped() async throws {
        let transport = Self.transport()
        try await makeClient(transport).actions.deleteSecret("TOKEN", ofEnvironment: "deploy/eu west", in: "o", "r")
        let url = try #require(transport.requests.first?.url?.absoluteString)
        #expect(url.hasSuffix("/repos/o/r/environments/deploy%2Feu%20west/secrets/TOKEN"))
    }

    @Test func setSecretFetchesTheKeyEncryptsAndSends() async throws {
        let key = publicKeyResponse
        let transport = MockTransport { request, _ in
            // GitHub answers 201 with an empty object for a new secret, and 204 when it replaces one.
            request.httpMethod == "GET" ? key : request.route.contains("/environments/") ? .noContent() : .json("{}", status: 201)
        }
        let actions = makeClient(transport).actions
        try await actions.setSecret("API_TOKEN", to: "hunter2", in: "o", "r")
        try await actions.setSecret("API_TOKEN", to: "pässword 🔑", ofEnvironment: "prod", in: "o", "r")

        #expect(
            transport.requests.map(\.route) == [
                "GET /repos/o/r/actions/secrets/public-key", "PUT /repos/o/r/actions/secrets/API_TOKEN",
                "GET /repos/o/r/environments/prod/secrets/public-key", "PUT /repos/o/r/environments/prod/secrets/API_TOKEN",
            ])
        for (index, value) in [(1, "hunter2"), (3, "pässword 🔑")] {
            let body = try #require(transport.requests[index].httpBody)
            let secret = try GitHubJSON.decoder().decode(EncryptedSecret.self, from: body)
            #expect(secret.keyID == "568250167242549743")
            let sealed = try #require(Data(base64Encoded: secret.encryptedValue))
            #expect(SecretSealer.open(Array(sealed), with: recipient) == Array(value.utf8))
            #expect(!String(decoding: body, as: UTF8.self).contains(value))
        }
    }

    @Test func setSecretSendsNothingWithoutAUsableKey() async throws {
        // GitHub's documentation example is a placeholder that decodes to 33 bytes.
        let invalid = MockTransport(.fixture("actions-public-key"))
        await #expect(throws: GitHubError.self) { try await makeClient(invalid).actions.setSecret("TOKEN", to: "hunter2", in: "o", "r") }
        #expect(invalid.requests.map(\.route) == ["GET /repos/o/r/actions/secrets/public-key"])

        let missing = MockTransport(.json(#"{"message":"Not Found"}"#, status: 404))
        await #expect(throws: GitHubError.self) {
            try await makeClient(missing).actions.setSecret("TOKEN", to: "hunter2", ofEnvironment: "nope", in: "o", "r")
        }
        #expect(missing.requests.map(\.route) == ["GET /repos/o/r/environments/nope/secrets/public-key"])
    }

    @Test func requestsUseTheActionsSecretsDomain() async throws {
        let key = publicKeyResponse
        let transport = MockTransport { request, _ in
            switch request.route {
            case let route where route.hasSuffix("/public-key"): key
            case let route where route.hasPrefix("GET ") && route.hasSuffix("/secrets"): .fixture("actions-secret-paginated")
            case let route where route.hasPrefix("GET "): .fixture("actions-secret")
            default: .noContent()
            }
        }
        let github = makeClient(
            transport, authenticator: .routed(default: .token("main"), domains: [.actions: .token("ci"), .actionsSecrets: .token("secrets")]))
        _ = try await github.actions.secrets("o", "r").firstPage()
        _ = try await github.actions.secret("TOKEN", in: "o", "r")
        try await github.actions.setSecret("TOKEN", to: "x", in: "o", "r")
        try await github.actions.deleteSecret("TOKEN", in: "o", "r")
        _ = try await github.actions.secrets(ofEnvironment: "prod", in: "o", "r").firstPage()
        _ = try await github.actions.secret("TOKEN", ofEnvironment: "prod", in: "o", "r")
        try await github.actions.setSecret("TOKEN", to: "x", ofEnvironment: "prod", in: "o", "r")
        try await github.actions.deleteSecret("TOKEN", ofEnvironment: "prod", in: "o", "r")
        #expect(transport.requests.count == 10)
        #expect(transport.requests.allSatisfy { $0.value(forHTTPHeaderField: "Authorization") == "Bearer secrets" })
    }

    static func transport() -> MockTransport {
        MockTransport { request, _ in
            switch request.route {
            case let route where route.hasSuffix("/public-key"): .fixture("actions-public-key")
            case let route where route.hasSuffix("/secrets"): .fixture("actions-secret-paginated")
            case let route where route.hasPrefix("GET "): .fixture("actions-secret")
            default: .noContent()
            }
        }
    }
}
