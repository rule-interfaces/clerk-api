import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct PhoneNumbers: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var phoneNumbers: Clerk.Path.PhoneNumbers { .init(contract: contract) }
}

extension Clerk.Path.PhoneNumbers {
    public func create(userId: String, phoneNumber: String, verified: Bool? = nil, primary: Bool? = nil, reservedForSecondFactor: Bool? = nil) async throws(Clerk.Failure) -> Clerk.PhoneNumber {
        try await self.contract.phoneNumbers.create(
            ClerkContracts1.PhoneNumbers.Request.Create(userId: userId, phoneNumber: phoneNumber, verified: verified, primary: primary, reservedForSecondFactor: reservedForSecondFactor)
        )
    }
}
