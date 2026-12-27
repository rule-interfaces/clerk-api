public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ClerkContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var svix: ClerkContracts1.Webhooks.Svix { get }
            var svixUrl: ClerkContracts1.Webhooks.SvixUrl { get }
        }
    }
}

extension ClerkContracts1.Webhooks: HTTP.Interface {}
