import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct RedirectUrl: Sendable {
        package let contract: ClerkContracts.API
        package let id: String
    }
}

extension Clerk.Path {
    public func redirectUrl(_ id: String) -> Clerk.Path.RedirectUrl { .init(contract: contract, id: id) }
}

extension Clerk.Path.RedirectUrl {
    public func get() async throws(Clerk.Failure) -> Clerk.RedirectURL { try await self.contract.redirectUrls.get(id: self.id) }

    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.redirectUrls.delete(id: self.id) }
}
