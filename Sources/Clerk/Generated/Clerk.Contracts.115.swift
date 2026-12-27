import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User {
    public struct Web3Wallet: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
        package let web3WalletIdentificationId: String
    }
}

extension Clerk.Path.User {
    public func web3Wallet(_ web3WalletIdentificationId: String) -> Clerk.Path.User.Web3Wallet { .init(contract: contract, userId: userId, web3WalletIdentificationId: web3WalletIdentificationId) }
}

extension Clerk.Path.User.Web3Wallet {
    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject {
        try await self.contract.users.web3Wallets.delete(userId: self.userId, web3WalletIdentificationId: self.web3WalletIdentificationId)
    }
}
