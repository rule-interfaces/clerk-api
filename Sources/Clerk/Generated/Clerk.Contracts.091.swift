public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User {
    public struct PhoneNumber: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var phoneNumber: Clerk.Path.User.PhoneNumber { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User.PhoneNumber {
    public func replace(phoneNumber: String, identificationStatus: ClerkContracts1.Users.PhoneNumber.Request.Replace.IdentificationStatus? = nil) async throws(Clerk.Failure) -> Clerk.PhoneNumber {
        try await self.contract.users.phoneNumber.replace(userId: self.userId, ClerkContracts1.Users.PhoneNumber.Request.Replace(phoneNumber: phoneNumber, identificationStatus: identificationStatus))
    }
}
