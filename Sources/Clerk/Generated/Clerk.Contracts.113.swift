import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User {
    public struct TrustedDevice: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
        package let trustedDeviceId: String
    }
}

extension Clerk.Path.User {
    public func trustedDevice(_ trustedDeviceId: String) -> Clerk.Path.User.TrustedDevice { .init(contract: contract, userId: userId, trustedDeviceId: trustedDeviceId) }
}

extension Clerk.Path.User.TrustedDevice {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Clerk.Failure) -> Clerk.TrustedDevice { try await self.contract.users.trustedDevices.delete(userId: self.userId, trustedDeviceId: self.trustedDeviceId) }
}
