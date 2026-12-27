public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ClerkContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BetaFeatures: BetaFeatures.Interface, Sendable {
        public protocol Interface {
            var instanceSettings: ClerkContracts1.BetaFeatures.InstanceSettings { get }
            var domain: ClerkContracts1.BetaFeatures.Domain { get }
        }
    }
}

extension ClerkContracts1.BetaFeatures: HTTP.Interface {}
