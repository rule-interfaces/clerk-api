public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommercePayerResponse: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.CommercePayerResponse.Object
        public var id: String
        public var instanceId: String
        public var userId: String?
        public var firstName: String?
        public var lastName: String?
        public var email: String?
        public var organizationId: String?
        public var organizationName: String?
        public var imageUrl: String?
        public var creditsBalance: Clerk.CommerceMoneyResponse?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            id: String,
            instanceId: String,
            userId: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            email: String? = nil,
            organizationId: String? = nil,
            organizationName: String? = nil,
            imageUrl: String? = nil,
            creditsBalance: Clerk.CommerceMoneyResponse? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.id = id
            self.instanceId = instanceId
            self.userId = userId
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.organizationId = organizationId
            self.organizationName = organizationName
            self.imageUrl = imageUrl
            self.creditsBalance = creditsBalance
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .commercePayer
        }

        private init(
            object: Clerk.CommercePayerResponse.Object,
            id: String,
            instanceId: String,
            userId: String?,
            firstName: String?,
            lastName: String?,
            email: String?,
            organizationId: String?,
            organizationName: String?,
            imageUrl: String?,
            creditsBalance: Clerk.CommerceMoneyResponse?,
            createdAt: Int64?,
            updatedAt: Int64?
        ) {
            self.object = object
            self.id = id
            self.instanceId = instanceId
            self.userId = userId
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.organizationId = organizationId
            self.organizationName = organizationName
            self.imageUrl = imageUrl
            self.creditsBalance = creditsBalance
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Clerk.CommercePayerResponse.Object {
    public var description: String { rawValue }
}

extension Clerk.CommercePayerResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commercePayer = "commerce_payer"
    }
}
