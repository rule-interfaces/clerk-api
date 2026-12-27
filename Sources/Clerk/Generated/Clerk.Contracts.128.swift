public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct Machine: Sendable {
        package let contract: ClerkContracts.API
        package let machineId: String
    }
}

extension Clerk.Path {
    public func machine(_ machineId: String) -> Clerk.Path.Machine { .init(contract: contract, machineId: machineId) }
}

extension Clerk.Path.Machine {
    public func get() async throws(Clerk.Failure) -> Clerk.Machine { try await self.contract.machines.get(machineId: self.machineId) }

    public func update(name: String? = nil, defaultTokenTtl: Int64? = nil) async throws(Clerk.Failure) -> Clerk.Machine {
        try await self.contract.machines.update(machineId: self.machineId, ClerkContracts1.Machines.Request.Update(name: name, defaultTokenTtl: defaultTokenTtl))
    }

    public func delete() async throws(Clerk.Failure) -> ClerkContracts1.Machines.Reply.Delete { try await self.contract.machines.delete(machineId: self.machineId) }
}
