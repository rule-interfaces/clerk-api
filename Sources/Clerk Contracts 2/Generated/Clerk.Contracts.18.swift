public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ClerkContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            var tasks: ClerkContracts2.Agents.Tasks { get }
        }
    }
}

extension ClerkContracts2.Agents: HTTP.Interface {}
