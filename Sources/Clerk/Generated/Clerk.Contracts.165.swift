import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct Log: Sendable {
        package let contract: ClerkContracts.API
        package let eventTimeAndId: String
    }
}

extension Clerk.Path {
    public func log(_ eventTimeAndId: String) -> Clerk.Path.Log { .init(contract: contract, eventTimeAndId: eventTimeAndId) }
}

extension Clerk.Path.Log {
    public func get() async throws(Clerk.Failure) -> Clerk.LogWithPayload { try await self.contract.logs.get(eventTimeAndId: self.eventTimeAndId) }
}
