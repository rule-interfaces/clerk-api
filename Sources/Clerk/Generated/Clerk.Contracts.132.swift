public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Machine {
    public struct Scope: Sendable {
        package let contract: ClerkContracts.API
        package let machineId: String
        package let otherMachineId: String
    }
}

extension Clerk.Path.Machine {
    public func scope(_ otherMachineId: String) -> Clerk.Path.Machine.Scope { .init(contract: contract, machineId: machineId, otherMachineId: otherMachineId) }
}

extension Clerk.Path.Machine.Scope {
    public func delete() async throws(Clerk.Failure) -> ClerkContracts1.Machines.Scopes.Reply.Delete {
        try await self.contract.machines.scopes.delete(machineId: self.machineId, otherMachineId: self.otherMachineId)
    }
}
