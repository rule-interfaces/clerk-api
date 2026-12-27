import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct SignUp: Sendable {
        package let contract: ClerkContracts.API
        package let id: String
    }
}

extension Clerk.Path {
    public func signUp(_ id: String) -> Clerk.Path.SignUp { .init(contract: contract, id: id) }
}

extension Clerk.Path.SignUp {
    public func get() async throws(Clerk.Failure) -> Clerk.SignUp { try await self.contract.signUps.get(id: self.id) }

    public func update(externalId: String? = nil, customAction: Bool? = nil) async throws(Clerk.Failure) -> Clerk.SignUp {
        try await self.contract.signUps.update(id: self.id, ClerkContracts2.SignUps.Request.Update(externalId: externalId, customAction: customAction))
    }
}
