public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ClerkContracts1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Password: Password.Interface, Sendable {
        public protocol Interface {
            var setCompromised: ClerkContracts1.Users.Password.SetCompromised { get }
            var unsetCompromised: ClerkContracts1.Users.Password.UnsetCompromised { get }
        }
    }
}

extension ClerkContracts1.Users.Password: HTTP.Interface {}
