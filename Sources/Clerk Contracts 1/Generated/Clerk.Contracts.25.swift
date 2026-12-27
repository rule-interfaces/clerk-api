public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ClerkContracts1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Web3Wallets: Web3Wallets.Interface, Sendable {
        public protocol Interface {
            func delete(userId: String, web3WalletIdentificationId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
        }
    }
}

extension ClerkContracts1.Users.Web3Wallets: HTTP.Interface {}

extension ClerkContracts1.Users.Web3Wallets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users"
        \.userId
        "web3_wallets"
        \.web3WalletIdentificationId
    }
}
