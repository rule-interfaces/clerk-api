public import Clerk_Contracts_1

extension Clerk.Path.User {
    public struct TrustedDevices: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var trustedDevices: Clerk.Path.User.TrustedDevices { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User.TrustedDevices {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Clerk.Failure) -> ClerkContracts1.Users.TrustedDevices.Reply.List { try await self.contract.users.trustedDevices.list(userId: self.userId) }
}
