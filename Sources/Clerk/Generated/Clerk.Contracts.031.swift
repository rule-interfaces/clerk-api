import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Instance {
    public struct Protect: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Instance {
    public var protect: Clerk.Path.Instance.Protect { .init(contract: contract) }
}

extension Clerk.Path.Instance.Protect {
    public func get() async throws(Clerk.Failure) -> Clerk.InstanceProtect { try await self.contract.instance.protect.get() }

    public func update(rulesEnabled: Bool? = nil) async throws(Clerk.Failure) -> Clerk.InstanceProtect {
        try await self.contract.instance.protect.update(ClerkContracts1.Instance.Protect.Request.Update(rulesEnabled: rulesEnabled))
    }
}
