public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMDirectory: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.SCIMDirectory.Object
        public var id: String
        public var name: String
        public var endpointUrl: String
        public var provider: String
        public var enabled: Bool
        public var paused: Bool
        public var groupRoleMappingEnabled: Bool
        public var attributeMapping: [String: String]
        public var createdAt: Int64
        public var updatedAt: Int64
        public var enterpriseConnectionId: String?
        public var customAttributes: [Clerk.SCIMDirectory.CustomAttributes]?
        public var apiKey: String?

        public init(
            id: String,
            name: String,
            endpointUrl: String,
            provider: String,
            enabled: Bool,
            paused: Bool,
            groupRoleMappingEnabled: Bool,
            attributeMapping: [String: String],
            createdAt: Int64,
            updatedAt: Int64,
            enterpriseConnectionId: String? = nil,
            customAttributes: [Clerk.SCIMDirectory.CustomAttributes]? = nil,
            apiKey: String? = nil
        ) {
            self.id = id
            self.name = name
            self.endpointUrl = endpointUrl
            self.provider = provider
            self.enabled = enabled
            self.paused = paused
            self.groupRoleMappingEnabled = groupRoleMappingEnabled
            self.attributeMapping = attributeMapping
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.enterpriseConnectionId = enterpriseConnectionId
            self.customAttributes = customAttributes
            self.apiKey = apiKey
            self.object = .scimDirectory
        }

        private init(
            object: Clerk.SCIMDirectory.Object,
            id: String,
            name: String,
            endpointUrl: String,
            provider: String,
            enabled: Bool,
            paused: Bool,
            groupRoleMappingEnabled: Bool,
            attributeMapping: [String: String],
            createdAt: Int64,
            updatedAt: Int64,
            enterpriseConnectionId: String?,
            customAttributes: [Clerk.SCIMDirectory.CustomAttributes]?,
            apiKey: String?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.endpointUrl = endpointUrl
            self.provider = provider
            self.enabled = enabled
            self.paused = paused
            self.groupRoleMappingEnabled = groupRoleMappingEnabled
            self.attributeMapping = attributeMapping
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.enterpriseConnectionId = enterpriseConnectionId
            self.customAttributes = customAttributes
            self.apiKey = apiKey
        }
    }
}

extension Clerk.SCIMDirectory.Object {
    public var description: String { rawValue }
}

extension Clerk.SCIMDirectory {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scimDirectory = "scim_directory"
    }
}

extension Clerk.SCIMDirectory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var key: String?
        public var ssoPath: String?
        public var scimPath: String?
        public var directoryPath: String?
        public var multiValued: Bool?

        public init(name: String? = nil, key: String? = nil, ssoPath: String? = nil, scimPath: String? = nil, directoryPath: String? = nil, multiValued: Bool? = nil) {
            self.name = name
            self.key = key
            self.ssoPath = ssoPath
            self.scimPath = scimPath
            self.directoryPath = directoryPath
            self.multiValued = multiValued
        }
    }
}
