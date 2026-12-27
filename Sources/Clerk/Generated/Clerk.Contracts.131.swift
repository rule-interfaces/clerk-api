import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Machine {
    public struct Scopes: Sendable {
        package let contract: ClerkContracts.API
        package let machineId: String
    }
}

extension Clerk.Path.Machine {
    public var scopes: Clerk.Path.Machine.Scopes { .init(contract: contract, machineId: machineId) }
}

extension Clerk.Path.Machine.Scopes {
    public func create(toMachineId: String) async throws(Clerk.Failure) -> Clerk.MachineScope {
        try await self.contract.machines.scopes.create(machineId: self.machineId, ClerkContracts1.Machines.Scopes.Request.Create(toMachineId: toMachineId))
    }
}
