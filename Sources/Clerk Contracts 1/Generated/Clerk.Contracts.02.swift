public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ClerkContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Public: Public.Interface, Sendable {
        public protocol Interface {
            var interstitial: ClerkContracts1.Public.Interstitial { get }
        }
    }
}

extension ClerkContracts1.Public: HTTP.Interface {}
