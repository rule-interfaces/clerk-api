import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct EmailAddresses: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var emailAddresses: Clerk.Path.EmailAddresses { .init(contract: contract) }
}

extension Clerk.Path.EmailAddresses {
    public func create(
        userId: String,
        emailAddress: String,
        verified: Bool? = nil,
        primary: Bool? = nil,
        notifyPrimaryEmailAddressChanged: Bool? = nil
    ) async throws(Clerk.Failure) -> Clerk.EmailAddress {
        try await self.contract.emailAddresses.create(
            ClerkContracts1.EmailAddresses.Request.Create(
                userId: userId,
                emailAddress: emailAddress,
                verified: verified,
                primary: primary,
                notifyPrimaryEmailAddressChanged: notifyPrimaryEmailAddressChanged
            )
        )
    }
}
