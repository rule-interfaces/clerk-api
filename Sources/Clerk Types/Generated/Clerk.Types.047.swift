public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Role: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.Role.Object
        public var id: String
        public var name: String
        public var key: String
        public var isCreatorEligible: Bool
        public var permissions: [Clerk.Permission]
        public var createdAt: Int64
        public var updatedAt: Int64
        public var description: String?

        public init(id: String, name: String, key: String, isCreatorEligible: Bool, permissions: [Clerk.Permission], createdAt: Int64, updatedAt: Int64, description: String? = nil) {
            self.id = id
            self.name = name
            self.key = key
            self.isCreatorEligible = isCreatorEligible
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.object = .role
        }

        private init(
            object: Clerk.Role.Object,
            id: String,
            name: String,
            key: String,
            isCreatorEligible: Bool,
            permissions: [Clerk.Permission],
            createdAt: Int64,
            updatedAt: Int64,
            description: String?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.key = key
            self.isCreatorEligible = isCreatorEligible
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension Clerk.Role.Object {
    public var description: String { rawValue }
}

extension Clerk.Role {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case role
    }
}
