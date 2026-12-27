public import Clerk_Types

extension Clerk.Path.User {
    public struct Web3Wallets: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var web3Wallets: Clerk.Path.User.Web3Wallets { .init(contract: contract, userId: userId) }
}
