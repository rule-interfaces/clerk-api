public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ClerkContracts2.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var events: ClerkContracts2.Logs.Groups.Events { get }
        }
    }
}

extension ClerkContracts2.Logs.Groups: HTTP.Interface {}
