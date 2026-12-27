public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User {
    public struct EmailAddress: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var emailAddress: Clerk.Path.User.EmailAddress { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User.EmailAddress {
    public func replace(
        emailAddress: String,
        identificationStatus: ClerkContracts1.Users.EmailAddress.Request.Replace.IdentificationStatus? = nil,
        notifyPrimaryEmailAddressChanged: Bool? = nil
    ) async throws(Clerk.Failure) -> Clerk.EmailAddress {
        try await self.contract.users.emailAddress.replace(
            userId: self.userId,
            ClerkContracts1.Users.EmailAddress.Request.Replace(
                emailAddress: emailAddress,
                identificationStatus: identificationStatus,
                notifyPrimaryEmailAddressChanged: notifyPrimaryEmailAddressChanged
            )
        )
    }
}
