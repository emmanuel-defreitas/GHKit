import Foundation

/// A secret that workflows can use (`actions-secret`). GitHub never returns its value.
public struct ActionsSecret: Sendable, Hashable, Codable, Identifiable {
    /// The name workflows read it by, such as `API_TOKEN` for `secrets.API_TOKEN`.
    public var name: String
    public var createdAt: Date
    /// When its value was last set.
    public var updatedAt: Date

    /// The same as ``name``, which is unique in its repository or environment.
    public var id: String { name }

    enum CodingKeys: String, CodingKey {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}
