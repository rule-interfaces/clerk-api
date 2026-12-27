public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogSchemaList: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [Clerk.LogSchema]
        public var totalCount: Int64

        public init(object: String, data: [Clerk.LogSchema], totalCount: Int64) {
            self.object = object
            self.data = data
            self.totalCount = totalCount
        }
    }
}
