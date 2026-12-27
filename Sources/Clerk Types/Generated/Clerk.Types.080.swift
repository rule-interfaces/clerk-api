public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogSchema: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var eventType: String
        public var fields: [Clerk.LogSchemaField]
        public var description: String?
        public var severity: String?
        public var docsGroup: String?
        public var matchedEventTypes: [String]?

        public init(
            object: String,
            eventType: String,
            fields: [Clerk.LogSchemaField],
            description: String? = nil,
            severity: String? = nil,
            docsGroup: String? = nil,
            matchedEventTypes: [String]? = nil
        ) {
            self.object = object
            self.eventType = eventType
            self.fields = fields
            self.description = description
            self.severity = severity
            self.docsGroup = docsGroup
            self.matchedEventTypes = matchedEventTypes
        }
    }
}
