public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryGroupMember: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.DirectoryGroupMember.Object
        public var id: String
        public var userId: String?

        public init(id: String, userId: String? = nil) {
            self.id = id
            self.userId = userId
            self.object = .directoryGroupMember
        }

        private init(object: Clerk.DirectoryGroupMember.Object, id: String, userId: String?) {
            self.object = object
            self.id = id
            self.userId = userId
        }
    }
}

extension Clerk.DirectoryGroupMember.Object {
    public var description: String { rawValue }
}

extension Clerk.DirectoryGroupMember {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryGroupMember = "directory_group_member"
    }
}
