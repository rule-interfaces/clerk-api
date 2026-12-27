public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ClerkContracts1.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var subscription: ClerkContracts1.Organizations.Billing.Subscription { get }
            var credits: ClerkContracts1.Organizations.Billing.Credits { get }
        }
    }
}

extension ClerkContracts1.Organizations.Billing: HTTP.Interface {}
