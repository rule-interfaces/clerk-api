public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct PhoneNumber: Sendable {
        package let contract: ClerkContracts.API
        package let phoneNumberId: String
    }
}

extension Clerk.Path {
    public func phoneNumber(_ phoneNumberId: String) -> Clerk.Path.PhoneNumber { .init(contract: contract, phoneNumberId: phoneNumberId) }
}

extension Clerk.Path.PhoneNumber {
    public func get() async throws(Clerk.Failure) -> Clerk.PhoneNumber { try await self.contract.phoneNumbers.get(phoneNumberId: self.phoneNumberId) }

    public func update(verified: Bool? = nil, primary: Bool? = nil, reservedForSecondFactor: Bool? = nil) async throws(Clerk.Failure) -> Clerk.PhoneNumber {
        try await self.contract.phoneNumbers.update(
            phoneNumberId: self.phoneNumberId,
            ClerkContracts1.PhoneNumbers.Request.Update(verified: verified, primary: primary, reservedForSecondFactor: reservedForSecondFactor)
        )
    }

    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.phoneNumbers.delete(phoneNumberId: self.phoneNumberId) }

    public func prepareVerification() async throws(Clerk.Failure) -> ClerkContracts1.PhoneNumbers.Reply.PrepareVerification {
        try await self.contract.phoneNumbers.prepareVerification(phoneNumberId: self.phoneNumberId)
    }

    public func attemptVerification(verificationId: String, code: String, honorLockout: Bool? = nil) async throws(Clerk.Failure) -> ClerkContracts1.PhoneNumbers.Reply.AttemptVerification {
        try await self.contract.phoneNumbers.attemptVerification(
            phoneNumberId: self.phoneNumberId,
            ClerkContracts1.PhoneNumbers.Request.AttemptVerification(verificationId: verificationId, code: code, honorLockout: honorLockout)
        )
    }
}
