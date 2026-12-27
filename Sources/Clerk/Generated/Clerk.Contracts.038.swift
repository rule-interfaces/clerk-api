import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Webhooks {
    public struct SvixUrl: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Webhooks {
    public var svixUrl: Clerk.Path.Webhooks.SvixUrl { .init(contract: contract) }
}

extension Clerk.Path.Webhooks.SvixUrl {
    public func create() async throws(Clerk.Failure) -> Clerk.SvixURL { try await self.contract.webhooks.svixUrl.create() }
}
