public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ClerkContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var plans: ClerkContracts2.Billing.Plans { get }
            var prices: ClerkContracts2.Billing.Prices { get }
            var subscriptionItems: ClerkContracts2.Billing.SubscriptionItems { get }
            var statements: ClerkContracts2.Billing.Statements { get }
        }
    }
}

extension ClerkContracts2.Billing: HTTP.Interface {}
