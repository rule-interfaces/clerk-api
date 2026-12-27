public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMUserMetadata: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var directoryName: String
        public var provider: String
        public var directoryId: String
        public var directoryEnabled: Bool
        public var enterpriseConnectionId: String?
        public var groups: [Clerk.SCIMUserMetadata.Groups]?
        public var externalId: String?

        public init(
            id: String,
            directoryName: String,
            provider: String,
            directoryId: String,
            directoryEnabled: Bool,
            enterpriseConnectionId: String? = nil,
            groups: [Clerk.SCIMUserMetadata.Groups]? = nil,
            externalId: String? = nil
        ) {
            self.id = id
            self.directoryName = directoryName
            self.provider = provider
            self.directoryId = directoryId
            self.directoryEnabled = directoryEnabled
            self.enterpriseConnectionId = enterpriseConnectionId
            self.groups = groups
            self.externalId = externalId
        }
    }
}

extension Clerk.SCIMUserMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Groups: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var displayName: String

        public init(id: String, displayName: String) {
            self.id = id
            self.displayName = displayName
        }
    }
}
