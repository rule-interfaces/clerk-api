public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlocklistIdentifier: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var identifier: String?
        public var identifierType: Clerk.BlocklistIdentifier.IdentifierType?
        public var instanceId: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            object: String? = nil,
            id: String? = nil,
            identifier: String? = nil,
            identifierType: Clerk.BlocklistIdentifier.IdentifierType? = nil,
            instanceId: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.object = object
            self.id = id
            self.identifier = identifier
            self.identifierType = identifierType
            self.instanceId = instanceId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Clerk.BlocklistIdentifier.IdentifierType {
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

extension Clerk.BlocklistIdentifier {
    public enum IdentifierType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailAddress
        case phoneNumber
        case web3Wallet
        case other(String)
    }
}
