public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommercePaymentMethodResponse: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.CommercePaymentMethodResponse.Object
        public var id: String
        public var payerId: String
        public var paymentType: Clerk.CommercePaymentMethodResponse.PaymentType
        public var gateway: String
        public var gatewayExternalId: String
        public var status: Clerk.CommercePaymentMethodResponse.Status
        public var isDefault: Bool?
        public var gatewayExternalAccountId: String?
        public var last4: String?
        public var walletType: String?
        public var cardType: String?
        public var expiryYear: Int64?
        public var expiryMonth: Int64?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var isRemovable: Bool?

        public init(
            id: String,
            payerId: String,
            paymentType: Clerk.CommercePaymentMethodResponse.PaymentType,
            gateway: String,
            gatewayExternalId: String,
            status: Clerk.CommercePaymentMethodResponse.Status,
            isDefault: Bool? = nil,
            gatewayExternalAccountId: String? = nil,
            last4: String? = nil,
            walletType: String? = nil,
            cardType: String? = nil,
            expiryYear: Int64? = nil,
            expiryMonth: Int64? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            isRemovable: Bool? = nil
        ) {
            self.id = id
            self.payerId = payerId
            self.paymentType = paymentType
            self.gateway = gateway
            self.gatewayExternalId = gatewayExternalId
            self.status = status
            self.isDefault = isDefault
            self.gatewayExternalAccountId = gatewayExternalAccountId
            self.last4 = last4
            self.walletType = walletType
            self.cardType = cardType
            self.expiryYear = expiryYear
            self.expiryMonth = expiryMonth
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.isRemovable = isRemovable
            self.object = .commercePaymentMethod
        }

        private init(
            object: Clerk.CommercePaymentMethodResponse.Object,
            id: String,
            payerId: String,
            paymentType: Clerk.CommercePaymentMethodResponse.PaymentType,
            gateway: String,
            gatewayExternalId: String,
            status: Clerk.CommercePaymentMethodResponse.Status,
            isDefault: Bool?,
            gatewayExternalAccountId: String?,
            last4: String?,
            walletType: String?,
            cardType: String?,
            expiryYear: Int64?,
            expiryMonth: Int64?,
            createdAt: Int64?,
            updatedAt: Int64?,
            isRemovable: Bool?
        ) {
            self.object = object
            self.id = id
            self.payerId = payerId
            self.paymentType = paymentType
            self.gateway = gateway
            self.gatewayExternalId = gatewayExternalId
            self.status = status
            self.isDefault = isDefault
            self.gatewayExternalAccountId = gatewayExternalAccountId
            self.last4 = last4
            self.walletType = walletType
            self.cardType = cardType
            self.expiryYear = expiryYear
            self.expiryMonth = expiryMonth
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.isRemovable = isRemovable
        }
    }
}

extension Clerk.CommercePaymentMethodResponse.Object {
    public var description: String { rawValue }
}

extension Clerk.CommercePaymentMethodResponse.PaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "card": .card
            case "link": .link
            case "payer-credits": .payerCredits
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "card"
        case .link: "link"
        case .payerCredits: "payer-credits"
        case .other(let value): value
        }
    }
}

extension Clerk.CommercePaymentMethodResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "disconnected": .disconnected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .disconnected: "disconnected"
        case .other(let value): value
        }
    }
}

extension Clerk.CommercePaymentMethodResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commercePaymentMethod = "commerce_payment_method"
    }
}

extension Clerk.CommercePaymentMethodResponse {
    public enum PaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case link
        case payerCredits
        case other(String)
    }
}

extension Clerk.CommercePaymentMethodResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disconnected
        case other(String)
    }
}
