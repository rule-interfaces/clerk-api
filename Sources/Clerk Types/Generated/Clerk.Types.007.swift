public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TotalCount: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.TotalCount.Object
        public var totalCount: Int64

        public init(totalCount: Int64) {
            self.totalCount = totalCount
            self.object = .totalCount
        }

        private init(object: Clerk.TotalCount.Object, totalCount: Int64) {
            self.object = object
            self.totalCount = totalCount
        }
    }
}

extension Clerk.TotalCount.Object {
    public var description: String { rawValue }
}

extension Clerk.TotalCount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case totalCount = "total_count"
    }
}
