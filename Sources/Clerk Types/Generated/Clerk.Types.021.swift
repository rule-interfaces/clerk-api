public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowlistIdentifier: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var invitationId: String?
        public var identifier: String?
        public var identifierType: Clerk.AllowlistIdentifier.IdentifierType?
        public var instanceId: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            object: String? = nil,
            id: String? = nil,
            invitationId: String? = nil,
            identifier: String? = nil,
            identifierType: Clerk.AllowlistIdentifier.IdentifierType? = nil,
            instanceId: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.object = object
            self.id = id
            self.invitationId = invitationId
            self.identifier = identifier
            self.identifierType = identifierType
            self.instanceId = instanceId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Clerk.AllowlistIdentifier.IdentifierType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email_address": .emailAddress
            case "phone_number": .phoneNumber
            case "web3_wallet": .web3Wallet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailAddress: "email_address"
        case .phoneNumber: "phone_number"
        case .web3Wallet: "web3_wallet"
        case .other(let value): value
        }
    }
}

extension Clerk.AllowlistIdentifier {
    public enum IdentifierType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailAddress
        case phoneNumber
        case web3Wallet
        case other(String)
    }
}
