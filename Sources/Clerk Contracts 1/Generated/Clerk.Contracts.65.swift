public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Organizations.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credits: Credits.Interface, Sendable {
        public protocol Interface {
            func get(organizationId: String) async throws(Clerk.Failure) -> Clerk.CommerceCreditBalanceResponse
            func create(organizationId: String, _ request: ClerkContracts1.Organizations.Billing.Credits.Request.Create) async throws(Clerk.Failure) -> Clerk.CommerceCreditLedgerResponse
        }
    }
}

extension ClerkContracts1.Organizations.Billing.Credits: HTTP.Interface {}

extension ClerkContracts1.Organizations.Billing.Credits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organizations"
        \.organizationId
        "billing/credits"
    }
}

extension ClerkContracts1.Organizations.Billing.Credits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organizations"
        \.organizationId
        "billing/credits"
        HTTP.Body.json(ClerkContracts1.Organizations.Billing.Credits.Request.Create.self)
    }
}

extension ClerkContracts1.Organizations.Billing.Credits {
    public enum Request {}
}

extension ClerkContracts1.Organizations.Billing.Credits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var action: ClerkContracts1.Organizations.Billing.Credits.Request.Create.Action
        public var idempotencyKey: String
        public var currency: String?
        public var note: String?

        public init(amount: Int64, action: ClerkContracts1.Organizations.Billing.Credits.Request.Create.Action, idempotencyKey: String, currency: String? = nil, note: String? = nil) {
            self.amount = amount
            self.action = action
            self.idempotencyKey = idempotencyKey
            self.currency = currency
            self.note = note
        }
    }
}

extension ClerkContracts1.Organizations.Billing.Credits.Request.Create.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "increase": .increase
            case "decrease": .decrease
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .increase: "increase"
        case .decrease: "decrease"
        case .other(let value): value
        }
    }
}

extension ClerkContracts1.Organizations.Billing.Credits.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case increase
        case decrease
        case other(String)
    }
}
