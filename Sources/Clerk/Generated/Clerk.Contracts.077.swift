public import Clerk_Types

extension Clerk.Path.Logs {
    public struct Group: Sendable {
        package let contract: ClerkContracts.API
        package let groupId: String
    }
}

extension Clerk.Path.Logs {
    public func group(_ groupId: String) -> Clerk.Path.Logs.Group { .init(contract: contract, groupId: groupId) }
}
