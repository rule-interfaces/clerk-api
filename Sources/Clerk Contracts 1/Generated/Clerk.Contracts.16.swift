public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ClerkContracts1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var subscription: ClerkContracts1.Users.Billing.Subscription { get }
            var credits: ClerkContracts1.Users.Billing.Credits { get }
        }
    }
}

extension ClerkContracts1.Users.Billing: HTTP.Interface {}
