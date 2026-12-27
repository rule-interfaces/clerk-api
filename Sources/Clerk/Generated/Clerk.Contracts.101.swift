public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User {
    public struct BackupCode: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var backupCode: Clerk.Path.User.BackupCode { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User.BackupCode {
    public func delete() async throws(Clerk.Failure) -> ClerkContracts1.Users.BackupCode.Reply.Delete { try await self.contract.users.backupCode.delete(userId: self.userId) }
}
