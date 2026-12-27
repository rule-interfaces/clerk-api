public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct EmailAddress: Sendable {
        package let contract: ClerkContracts.API
        package let emailAddressId: String
    }
}

extension Clerk.Path {
    public func emailAddress(_ emailAddressId: String) -> Clerk.Path.EmailAddress { .init(contract: contract, emailAddressId: emailAddressId) }
}

extension Clerk.Path.EmailAddress {
    public func get() async throws(Clerk.Failure) -> Clerk.EmailAddress { try await self.contract.emailAddresses.get(emailAddressId: self.emailAddressId) }

    public func update(verified: Bool? = nil, primary: Bool? = nil, notifyPrimaryEmailAddressChanged: Bool? = nil) async throws(Clerk.Failure) -> Clerk.EmailAddress {
        try await self.contract.emailAddresses.update(
            emailAddressId: self.emailAddressId,
            ClerkContracts1.EmailAddresses.Request.Update(verified: verified, primary: primary, notifyPrimaryEmailAddressChanged: notifyPrimaryEmailAddressChanged)
        )
    }

    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.emailAddresses.delete(emailAddressId: self.emailAddressId) }

    public func prepareVerification() async throws(Clerk.Failure) -> ClerkContracts1.EmailAddresses.Reply.PrepareVerification {
        try await self.contract.emailAddresses.prepareVerification(emailAddressId: self.emailAddressId)
    }

    public func attemptVerification(verificationId: String, code: String, honorLockout: Bool? = nil) async throws(Clerk.Failure) -> ClerkContracts1.EmailAddresses.Reply.AttemptVerification {
        try await self.contract.emailAddresses.attemptVerification(
            emailAddressId: self.emailAddressId,
            ClerkContracts1.EmailAddresses.Request.AttemptVerification(verificationId: verificationId, code: code, honorLockout: honorLockout)
        )
    }
}
