public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Machine {
    public struct SecretKey: Sendable {
        package let contract: ClerkContracts.API
        package let machineId: String
    }
}

extension Clerk.Path.Machine {
    public var secretKey: Clerk.Path.Machine.SecretKey { .init(contract: contract, machineId: machineId) }
}

extension Clerk.Path.Machine.SecretKey {
    public func get() async throws(Clerk.Failure) -> ClerkContracts1.Machines.SecretKey.Reply.Get { try await self.contract.machines.secretKey.get(machineId: self.machineId) }
}
