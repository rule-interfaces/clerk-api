import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Webhooks {
    public struct Svix: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Webhooks {
    public var svix: Clerk.Path.Webhooks.Svix { .init(contract: contract) }
}

extension Clerk.Path.Webhooks.Svix {
    public func create() async throws(Clerk.Failure) -> Clerk.SvixURL { try await self.contract.webhooks.svix.create() }

    public func delete() async throws(Clerk.Failure) { try await self.contract.webhooks.svix.delete() }
}
