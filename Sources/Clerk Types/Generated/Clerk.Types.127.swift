public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLConnectionAttributeMapping: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var emailAddress: String
        public var firstName: String
        public var lastName: String

        public init(userId: String, emailAddress: String, firstName: String, lastName: String) {
            self.userId = userId
            self.emailAddress = emailAddress
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}
