import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Instance {
    public struct Communication: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Instance {
    public var communication: Clerk.Path.Instance.Communication { .init(contract: contract) }
}

extension Clerk.Path.Instance.Communication {
    public func get() async throws(Clerk.Failure) -> Clerk.InstanceCommunication { try await self.contract.instance.communication.get() }

    public func update(blockedCountryCodes: [String]? = nil) async throws(Clerk.Failure) -> Clerk.InstanceCommunication {
        try await self.contract.instance.communication.update(ClerkContracts1.Instance.Communication.Request.Update(blockedCountryCodes: blockedCountryCodes))
    }
}
