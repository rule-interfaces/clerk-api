public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permission: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.Permission.Object
        public var id: String
        public var name: String
        public var key: String
        public var description: String
        public var type: String
        public var createdAt: Int64
        public var updatedAt: Int64

        public init(id: String, name: String, key: String, description: String, type: String, createdAt: Int64, updatedAt: Int64) {
            self.id = id
            self.name = name
            self.key = key
            self.description = description
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .permission
        }

        private init(object: Clerk.Permission.Object, id: String, name: String, key: String, description: String, type: String, createdAt: Int64, updatedAt: Int64) {
            self.object = object
            self.id = id
            self.name = name
            self.key = key
            self.description = description
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Clerk.Permission.Object {
    public var description: String { rawValue }
}

extension Clerk.Permission {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permission
    }
}
