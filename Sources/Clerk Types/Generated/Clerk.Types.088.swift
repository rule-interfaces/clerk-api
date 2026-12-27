public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryGroup: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.DirectoryGroup.Object
        public var id: String
        public var displayName: String
        public var updatedAt: Int64

        public init(id: String, displayName: String, updatedAt: Int64) {
            self.id = id
            self.displayName = displayName
            self.updatedAt = updatedAt
            self.object = .directoryGroup
        }

        private init(object: Clerk.DirectoryGroup.Object, id: String, displayName: String, updatedAt: Int64) {
            self.object = object
            self.id = id
            self.displayName = displayName
            self.updatedAt = updatedAt
        }
    }
}

extension Clerk.DirectoryGroup.Object {
    public var description: String { rawValue }
}

extension Clerk.DirectoryGroup {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryGroup = "directory_group"
    }
}
