public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Machine.SecretKey {
    public struct Rotate: Sendable {
        package let contract: ClerkContracts.API
        package let machineId: String
    }
}

extension Clerk.Path.Machine.SecretKey {
    public var rotate: Clerk.Path.Machine.SecretKey.Rotate { .init(contract: contract, machineId: machineId) }
}

extension Clerk.Path.Machine.SecretKey.Rotate {
    public func create(previousTokenTtl: Int64) async throws(Clerk.Failure) -> ClerkContracts1.Machines.SecretKey.Rotate.Reply.Create {
        try await self.contract.machines.secretKey.rotate.create(machineId: self.machineId, ClerkContracts1.Machines.SecretKey.Rotate.Request.Create(previousTokenTtl: previousTokenTtl))
    }
}
